import logging
import re
import os
from io import BytesIO
from base64 import b64encode
from flask import Flask, request, jsonify, send_file
from flask_cors import CORS
import matplotlib
import threading

matplotlib.use('Agg')  # 非交互式后端，适合服务器环境
import matplotlib.pyplot as plt
import seaborn as sns
import pandas as pd
from pyspark.sql import SparkSession
from pyspark.sql import functions as F
from pyspark.ml.feature import VectorAssembler, StringIndexer
from pyspark.ml.clustering import KMeans
from pyspark.ml.evaluation import ClusteringEvaluator
import config
from typing import List, Dict, Any, Tuple, Optional
from pyspark.sql import DataFrame as SparkDF

# 确保输出目录存在
os.makedirs('static/visualizations', exist_ok=True)

# 配置matplotlib中文字体支持
plt.rcParams['font.sans-serif'] = ['SimHei', 'FangSong', 'Microsoft YaHei']
plt.rcParams['axes.unicode_minus'] = False

# 配置日志
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

age_mapping = {
    0: "10岁及以下",
    1: "11 - 20岁",
    2: "21 - 30岁",
    3: "31 - 40岁",
    4: "41 - 50岁",
    5: "51 - 60岁",
    6: "60岁以上"
}

# 省份字典映射（根据提供的数据直接建立映射）
province_mapping = {
    '0': '安徽省',
    '1': '澳门特别行政区',
    '2': '北京市',
    '3': '重庆市',
    '4': '福建省', 
    '5': '甘肃省', 
    '6': '广东省', 
    '7': '广西壮族自治区',
    '8': '贵州省', 
    '9': '海南省', 
    '10': '河北省', 
    '11': '河南省', 
    '12': '黑龙江省',
    '13': '湖北省', 
    '14': '湖南省', 
    '15': '吉林省', 
    '16': '江苏省', 
    '17': '江西省',
    '18': '辽宁省', 
    '19': '内蒙古自治区', 
    '20': '宁夏回族自治区', 
    '21': '青海省', 
    '22': '山东省',
    '23': '山西省', 
    '24': '陕西省', 
    '25': '上海市', 
    '26': '四川省', 
    '27': '台湾省',
    '28': '天津市', 
    '29': '香港特别行政区', 
    '30': '西藏自治区', 
    '31': '新疆维吾尔自治区', 
    '32': '云南省', 
    '33': '浙江省'
}

# 性别字典映射（根据提供的数据直接建立映射）
gender_mapping = {
    '0': '男', 
    '1': '女', 
    '2': '未知'
}

# 初始化Flask应用
app = Flask(__name__)
CORS(app)  # 允许跨域请求

# 全局变量存储分析结果
analysis_results = {
    'status': 'not_started',  # not_started, running, completed, failed
    'progress': 0,  # 添加进度跟踪
    'current_step': '',  # 添加当前步骤信息
    'summary': None,
    'clusters': None,
    'visualizations': {}
}


class HealthDataAnalyzer:
    """健康数据分析器"""

    def __init__(self):
        self.spark = None
        self.db_config = config.DB_CONFIG
        self.init_spark()
        self.evaluator = ClusteringEvaluator(featuresCol="selected_features")
        self.analysis_results = {
            'status': 'not_started',
            'progress': 0,  # 添加进度跟踪
            'current_step': '',  # 添加当前步骤信息
            'summary': {},
            'clusters': {},
            'visualizations': {}
        }
        # 字典映射
        self.dict_mappings = {
            'province': province_mapping,
            'gender': gender_mapping
        }

    def init_spark(self) -> None:
        """初始化Spark会话"""
        logger.info("初始化Spark会话...")
        self.spark = SparkSession.builder \
            .appName(config.SPARK_CONFIG['app_name']) \
            .master(config.SPARK_CONFIG['master']) \
            .config("spark.executor.memory", config.SPARK_CONFIG.get('executor_memory', '2g')) \
            .config("spark.driver.memory", config.SPARK_CONFIG.get('driver_memory', '2g')) \
            .config("spark.jars.packages", "mysql:mysql-connector-java:8.0.33") \
            .getOrCreate()
        logger.info("Spark会话初始化完成")

    def stop_spark(self) -> None:
        """停止Spark会话"""
        if self.spark:
            self.spark.stop()
            logger.info("Spark会话已停止")

    def update_global_analysis_results(self) -> None:
        """更新全局分析结果，确保前端能获取到最新的进度信息"""
        global analysis_results
        # 深拷贝关键进度信息到全局变量
        analysis_results['status'] = self.analysis_results['status']
        analysis_results['progress'] = self.analysis_results['progress']
        analysis_results['current_step'] = self.analysis_results['current_step']
        if 'error' in self.analysis_results:
            analysis_results['error'] = self.analysis_results['error']

    def load_data_from_mysql(self, table_name: str = "health_data", sample_ratio: Optional[float] = None) -> SparkDF:
        """从MySQL数据库加载数据"""
        logger.info(f"从MySQL数据库加载表 {table_name} 的数据...")

        # 添加连接超时参数以防止超时
        jdbc_url = (f"jdbc:mysql://{self.db_config['host']}:{self.db_config['port']}/{self.db_config['database']}"
                    f"?useSSL=false&serverTimezone=UTC&connectTimeout=30000&socketTimeout=60000&autoReconnect=true")

        try:
            df = self.spark.read \
                .format("jdbc") \
                .option("url", jdbc_url) \
                .option("dbtable", table_name) \
                .option("user", self.db_config['user']) \
                .option("password", self.db_config['password']) \
                .option("driver", "com.mysql.cj.jdbc.Driver") \
                .option("numPartitions", 1) \
                .load()

            # 可选的数据采样
            if sample_ratio and 0 < sample_ratio < 1.0:
                df = df.sample(fraction=sample_ratio, seed=42)
                logger.info(f"已采样 {sample_ratio * 100}% 的数据")

            row_count = df.count()
            col_count = len(df.columns)
            logger.info(f"成功加载 {row_count} 行数据，列数: {col_count}")

            # 更新分析结果
            self.analysis_results['summary']['data_load'] = {
                'row_count': row_count,
                'column_count': col_count,
                'sample_ratio': sample_ratio
            }

            return df
        except Exception as e:
            logger.error(f"从MySQL加载数据失败: {str(e)}")
            raise

    def explore_data(self, df: SparkDF) -> None:
        """增强数据探索，重点展示省份和疾病分布"""
        logger.info("开始探索数据...")

        # 保存前5行数据
        self.analysis_results['summary']['sample_data'] = df.limit(5).toJSON().collect()

        # 保存数据结构
        schema = df.schema.jsonValue()
        self.analysis_results['summary']['schema'] = schema

        # 重点展示分类列分布
        # 省份编码分布
        province_counts = df.groupBy("province").count().orderBy(F.col("count").desc())
        province_data = []
        for row in province_counts.collect():
            province_label = row['province']
            # 应用字典映射
            if province_label is not None:
                province_label = self.dict_mappings['province'].get(str(province_label), province_label)
            province_data.append({'province': province_label, 'count': row['count']})
        self.analysis_results['summary']['province_distribution'] = province_data

        # 性别分布
        gender_counts = df.groupBy("gender").count().orderBy(F.col("count").desc())
        gender_data = []
        for row in gender_counts.collect():
            gender_label = row['gender']
            # 应用字典映射
            if gender_label is not None:
                gender_label = self.dict_mappings['gender'].get(str(gender_label), gender_label)
            gender_data.append({'gender': gender_label, 'count': row['count']})
        self.analysis_results['summary']['gender_distribution'] = gender_data

        # 主要病史分布
        diseases = df.select(F.explode(F.split(F.regexp_replace('medical_history', '，', ','), ',')).alias('disease')) \
            .withColumn('disease', F.trim('disease')) \
            .filter(F.col('disease') != '') \
            .groupBy('disease').count() \
            .orderBy(F.col('count').desc())
        self.analysis_results['summary']['disease_distribution'] = [
            {'disease': row['disease'], 'count': row['count']}
            for row in diseases.collect()[:10]  # 取前10种疾病
        ]

        # 可视化分布并保存为base64
        self._visualize_distribution(province_counts, "province_distribution", "省份分布", "province")
        self._visualize_distribution(gender_counts, "gender_distribution", "性别分布", "gender")
        self._visualize_distribution(diseases.limit(10), "disease_distribution", "疾病分布")

    def _visualize_distribution(self, df: SparkDF, name: str, title: str, dict_type: str = None) -> None:
        """可视化分布数据并保存为base64编码"""
        try:
            pdf = df.toPandas()
            x_column = pdf.columns[0]  # 获取x轴列名
            
            logger.info(f"准备生成图表: {name}, 原始数据: {pdf.head()}")
            
            # 应用字典映射（如果是省份或性别分布图）
            if dict_type and dict_type in self.dict_mappings:
                logger.info(f"应用{dict_type}字典映射: {self.dict_mappings[dict_type]}")
                pdf[x_column] = pdf[x_column].astype(str).map(
                    lambda x: self.dict_mappings[dict_type].get(x, x)
                )
                logger.info(f"映射后数据: {pdf.head()}")
            
            plt.figure(figsize=(10, 6))
            sns.barplot(x=pdf[x_column], y=pdf.columns[1], data=pdf)
            plt.title(title)
            plt.xticks(rotation=45, ha='right')
            plt.tight_layout()

            # 保存到内存缓冲区
            buffer = BytesIO()
            plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
            buffer.seek(0)

            # 转换为base64
            img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
            self.analysis_results['visualizations'][name] = img_base64

            # 同时保存到文件系统
            plt.savefig(f'static/visualizations/{name}.png', bbox_inches='tight', dpi=150)
            plt.close()

            logger.info(f"{title} 可视化已生成")
        except Exception as e:
            logger.error(f"生成可视化 {name} 失败: {str(e)}")

    def preprocess_data(self, df: SparkDF) -> SparkDF:
        """处理省份编码和多疾病"""
        logger.info("开始数据预处理...")

        # 1. 处理省份编码（分类特征）- 使用索引而不是独热编码
        if 'province' in df.columns:
            # 确保省份编码为字符串类型
            df = df.withColumn('province', F.col('province').cast('string'))
            # 字符串索引化（处理空值和未知类别）
            province_indexer = StringIndexer(inputCol='province', outputCol='province_idx', handleInvalid='keep')
            df = province_indexer.fit(df).transform(df)

        # 2. 处理gender（分类特征）- 使用索引而不是独热编码
        if 'gender' in df.columns:
            df = df.withColumn('gender', F.col('gender').cast('string'))
            gender_indexer = StringIndexer(inputCol='gender', outputCol='gender_idx', handleInvalid='keep')
            df = gender_indexer.fit(df).transform(df)

        # 3. 优化medical_history处理（多疾病标签）
        if 'medical_history' in df.columns:
            # 统一处理中文逗号和英文逗号，然后拆分
            df = df.withColumn(
                'history_split',
                F.split(
                    F.regexp_replace(F.col('medical_history'), '，', ','),  # 中文逗号转英文
                    ','
                )
            )
            # 去除每个疾病标签的前后空格
            df = df.withColumn(
                'history_split',
                F.expr("transform(history_split, x -> trim(x))")
            )

            # 获取所有不重复的疾病标签（排除空字符串）
            all_diseases = df.select(F.explode('history_split').alias('disease')) \
                .filter(F.col('disease') != '') \
                .distinct() \
                .collect()
            all_diseases = [row.disease for row in all_diseases]

            # 为每种疾病创建二进制特征（限制最大疾病数量）
            max_diseases = config.MAX_DISEASES if hasattr(config, 'MAX_DISEASES') else 50
            if len(all_diseases) > max_diseases:
                # 选择出现频率最高的疾病
                disease_counts = df.select(F.explode('history_split').alias('disease')) \
                    .filter(F.col('disease') != '') \
                    .groupBy('disease').count() \
                    .orderBy(F.col('count').desc()) \
                    .limit(max_diseases) \
                    .collect()
                all_diseases = [row.disease for row in disease_counts]
                logger.warning(f"疾病数量过多，仅保留出现频率最高的 {max_diseases} 种疾病")

            for disease in all_diseases:
                # 清理疾病名称创建有效列名
                safe_name = re.sub(r'\W+', '_', disease)
                df = df.withColumn(
                    f'disease_{safe_name}',
                    F.array_contains('history_split', disease).cast('integer')
                )

        # 4. 处理age_group（保留数值特征）
        if 'age_group' in df.columns:
            # 确保是数值类型
            df = df.withColumn('age_group', F.col('age_group').cast('integer'))
            # 填充缺失值（用众数）
            mode_val = df.select('age_group').na.drop().groupBy('age_group') \
                .count().orderBy(F.col('count').desc()).first()[0]
            df = df.fillna({'age_group': mode_val})

        # 5. 处理create_time（时间特征）
        if 'create_time' in df.columns:
            df = df.withColumn('create_time', F.to_timestamp('create_time', 'yyyy-MM-dd HH:mm:ss'))
            df = df.withColumn('month', F.month('create_time'))  # 月份
            df = df.withColumn('season', F.when(F.month('create_time').isin(3, 4, 5), 1)  # 春季
                               .when(F.month('create_time').isin(6, 7, 8), 2)  # 夏季
                               .when(F.month('create_time').isin(9, 10, 11), 3)  # 秋季
                               .otherwise(4))  # 冬季

        # 6. 处理basic_info（关键词特征）
        if 'basic_info' in df.columns:
            keywords = ['家族病史', '服药', '治疗', '过敏', '控制', '依赖', '并发症', '手术']
            for keyword in keywords:
                df = df.withColumn(
                    f'info_{keyword}',
                    F.when(F.col('basic_info').contains(keyword), 1)
                    .when(F.col('basic_info').isNull(), 0)
                    .otherwise(0)
                )

        logger.info("数据预处理完成")
        return df

    def select_features(self, df: SparkDF) -> Tuple[List[str], SparkDF]:
        """特征选择，减少维度"""
        logger.info("开始特征选择...")

        # 筛选可能的特征列
        possible_features = []
        # 省份特征
        if 'province_idx' in df.columns:
            possible_features.append('province_idx')
        # 性别特征
        if 'gender_idx' in df.columns:
            possible_features.append('gender_idx')
        # 疾病特征
        possible_features.extend([col for col in df.columns if col.startswith('disease_')])
        # 年龄组
        if 'age_group' in df.columns:
            possible_features.append('age_group')

        # 特征向量化
        assembler = VectorAssembler(inputCols=possible_features, outputCol="raw_features")
        feature_df = assembler.transform(df)

        # 使用方差过滤选择特征
        selected_features = []
        for feature in possible_features:
            # 计算每个特征的方差
            variance = feature_df.select(F.variance(feature)).first()[0]
            # 保留方差大于0的特征
            if variance is not None and variance > 0:
                selected_features.append(feature)

        # 如果选择的特征太少，使用所有特征
        if len(selected_features) < 5:
            selected_features = possible_features
            logger.warning(f"方差过滤后特征过少({len(selected_features)}个)，使用所有特征")

        logger.info(f"从 {len(possible_features)} 个特征中选择了 {len(selected_features)} 个特征")
        logger.info(f"选择的特征: {selected_features[:5]}...")

        # 保存特征选择结果
        self.analysis_results['summary']['feature_selection'] = {
            'possible_features_count': len(possible_features),
            'selected_features_count': len(selected_features),
            'selected_features': selected_features[:10] + (['...'] if len(selected_features) > 10 else [])
        }

        # 重新创建特征向量
        assembler = VectorAssembler(inputCols=selected_features, outputCol="selected_features")
        # 只选择需要的列，避免重复列
        cols_to_select = [col for col in df.columns if col not in ["raw_features", "selected_features"]]
        selected_df = assembler.transform(df.select(cols_to_select))

        return selected_features, selected_df

    def kmeans_clustering(self, df: SparkDF, k_range: Tuple[int, int] = (2, 6)) -> SparkDF:
        """聚类分析，包含特征选择和最佳K值确定"""
        logger.info(f"执行KMeans聚类分析...")

        # 特征选择
        selected_features, feature_df = self.select_features(df)

        if not selected_features:
            logger.warning("没有可用特征，无法进行聚类")
            return df

        # 确定最佳K值
        best_k, silhouette_scores = self._find_optimal_k(feature_df, k_range)
        logger.info(f"最佳K值: {best_k}，轮廓系数: {silhouette_scores[best_k - k_range[0]]:.4f}")

        # 保存K值选择结果
        self.analysis_results['summary']['k_selection'] = {
            'k_range': k_range,
            'best_k': best_k,
            'silhouette_scores': {
                k: float(score) for k, score in zip(range(k_range[0], k_range[1] + 1), silhouette_scores)
            }
        }

        # 可视化K值选择
        self._visualize_k_selection(k_range, silhouette_scores, "optimal_k_selection", "最佳K值选择")

        # KMeans聚类
        kmeans = KMeans(
            k=best_k,
            featuresCol="selected_features",
            predictionCol="cluster_id",  # 使用cluster_id作为预测列名
            seed=123
        )
        model = kmeans.fit(feature_df)
        clustered_df = model.transform(feature_df)

        # 分析聚类结果（重点包含省份和疾病关联）
        self.analyze_clusters(clustered_df, selected_features)

        return clustered_df

    def _find_optimal_k(self, df: SparkDF, k_range: Tuple[int, int]) -> Tuple[int, List[float]]:
        """使用轮廓系数确定最佳K值"""
        silhouette_scores = []
        best_k = k_range[0]
        best_score = -1

        for k in range(k_range[0], k_range[1] + 1):
            kmeans = KMeans(k=k, featuresCol="selected_features", seed=123)
            model = kmeans.fit(df)
            predictions = model.transform(df)
            score = self.evaluator.evaluate(predictions)
            silhouette_scores.append(score)

            if score > best_score:
                best_score = score
                best_k = k

            logger.info(f"K={k}，轮廓系数: {score:.4f}")

        return best_k, silhouette_scores

    def _visualize_k_selection(self, k_range: Tuple[int, int], scores: List[float], name: str, title: str) -> None:
        """可视化K值选择结果并保存为base64编码"""
        try:
            plt.figure(figsize=(10, 6))
            plt.plot(range(k_range[0], k_range[1] + 1), scores, 'bo-')
            plt.xlabel('K值')
            plt.ylabel('轮廓系数')
            plt.title(title)
            plt.grid(True)
            plt.tight_layout()

            # 保存到内存缓冲区
            buffer = BytesIO()
            plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
            buffer.seek(0)

            # 转换为base64
            img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
            self.analysis_results['visualizations'][name] = img_base64

            # 同时保存到文件系统
            plt.savefig(f'static/visualizations/{name}.png', bbox_inches='tight', dpi=150)
            plt.close()

            logger.info(f"{title} 可视化已生成")
        except Exception as e:
            logger.error(f"生成K值选择可视化失败: {str(e)}")

    def analyze_clusters(self, clustered_df: SparkDF, feature_cols: List[str]) -> None:
        """详细分析聚类结果，重点展示省份与疾病的关系"""
        logger.info("分析聚类结果...")

        # 确保clusters字典已初始化
        if 'clusters' not in self.analysis_results or self.analysis_results['clusters'] is None:
            self.analysis_results['clusters'] = {}

        # 1. 聚类基本统计
        cluster_counts = clustered_df.groupBy('cluster_id').count().toPandas()
        self.analysis_results['clusters']['cluster_counts'] = [
            {'cluster_id': int(row['cluster_id']), 'count': int(row['count'])}
            for _, row in cluster_counts.iterrows()
        ]

        # 在analyze_clusters方法中调用
        cluster_counts = clustered_df.groupBy('cluster_id').count()
        self._visualize_cluster_distribution(cluster_counts, "cluster_distribution", "聚类分布")
        # 2. 转换为Pandas进行详细分析
        # 选择分析列
        analysis_cols = ['cluster_id', 'province', 'gender', 'age_group', 'medical_history'] + feature_cols
        # 过滤掉向量列
        vector_cols = ['raw_features', 'selected_features']
        valid_cols = [col for col in analysis_cols if col in clustered_df.columns and col not in vector_cols]

        pandas_df = clustered_df.select(valid_cols).toPandas()

        # 3. 各聚类的主要特征（均值）
        numeric_cols = pandas_df.select_dtypes(include=['number']).columns.tolist()
        if 'cluster_id' in numeric_cols:
            numeric_cols.remove('cluster_id')  # 排除聚类标签列

        cluster_features = None
        if numeric_cols:
            cluster_features = pandas_df.groupby('cluster_id')[numeric_cols].mean()
            # 转换为JSON可序列化格式
            self.analysis_results['clusters']['feature_means'] = {
                str(cluster_id): {
                    col: float(value) for col, value in row.items() if col in numeric_cols[:10]  # 限制显示的特征数量
                } for cluster_id, row in cluster_features.iterrows()
            }

        # 4. 可视化：各聚类的主要疾病分布
        disease_cols = [col for col in numeric_cols if col.startswith('disease_')]
        if disease_cols and cluster_features is not None:
            plt.figure(figsize=(14, 8))
            # 简化疾病列名（去除前缀）
            simplified_cols = [col.replace('disease_', '') for col in disease_cols]
            cluster_disease_df = cluster_features[disease_cols].rename(columns=dict(zip(disease_cols, simplified_cols)))

            # 只显示患病率最高的前10种疾病
            top_diseases = cluster_disease_df.max().sort_values(ascending=False).head(10).index
            cluster_disease_df = cluster_disease_df[top_diseases]

            sns.heatmap(cluster_disease_df, annot=True, cmap='YlOrRd', fmt='.2f')
            plt.title('各聚类的主要疾病分布')
            plt.tight_layout()

            # 保存到内存缓冲区
            buffer = BytesIO()
            plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
            buffer.seek(0)

            # 转换为base64
            img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
            self.analysis_results['visualizations']['cluster_diseases'] = img_base64

            # 同时保存到文件系统
            plt.savefig('static/visualizations/cluster_diseases.png', bbox_inches='tight', dpi=150)
            plt.close()
            logger.info("聚类疾病分布热力图已生成")

            # 保存疾病分布数据供前端使用
            self.analysis_results['clusters']['disease_distribution'] = {
                str(cluster_id): {
                    str(disease): float(value) for disease, value in row.items()
                } for cluster_id, row in cluster_disease_df.iterrows()
            }

        # 5. 分析聚类与省份的关系
        if 'province' in pandas_df.columns and not pandas_df['province'].isna().all():
            province_cluster = pandas_df.groupby(['cluster_id', 'province']).size().unstack(fill_value=0)
            # 只显示样本量最大的前10个省份
            top_provinces = province_cluster.sum().sort_values(ascending=False).head(10).index
            province_cluster = province_cluster[top_provinces]
            
            # 使用字典映射替换省份编码为实际标签
            province_cluster_renamed = province_cluster.rename(columns=lambda x: self.dict_mappings['province'].get(str(x), x))
            
            plt.figure(figsize=(12, 6))
            sns.heatmap(province_cluster_renamed, annot=True, fmt='d', cmap='Blues')
            plt.title('聚类与省份分布关系')
            plt.tight_layout()

            # 保存到内存缓冲区
            buffer = BytesIO()
            plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
            buffer.seek(0)

            # 转换为base64
            img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
            self.analysis_results['visualizations']['cluster_province'] = img_base64

            # 同时保存到文件系统
            plt.savefig('static/visualizations/cluster_province.png', bbox_inches='tight', dpi=150)
            plt.close()
            logger.info("聚类与省份关系图已生成")

            # 保存省份分布数据供前端使用（使用映射后的标签）
            self.analysis_results['clusters']['province_distribution'] = {
                str(cluster_id): {
                    str(self.dict_mappings['province'].get(str(province), province)): int(count) for province, count in row.items()
                } for cluster_id, row in province_cluster.iterrows()
            }

        # 6. 分析聚类与性别的关系
        if 'gender' in pandas_df.columns and not pandas_df['gender'].isna().all():
            gender_cluster = pandas_df.groupby(['cluster_id', 'gender']).size().unstack(fill_value=0)
            
            # 使用字典映射替换性别编码为实际标签
            gender_cluster_renamed = gender_cluster.rename(columns=lambda x: self.dict_mappings['gender'].get(str(x), x))
            
            plt.figure(figsize=(12, 6))
            sns.heatmap(gender_cluster_renamed, annot=True, fmt='d', cmap='Greens')
            plt.title('聚类与性别分布关系')
            plt.tight_layout()

            # 保存到内存缓冲区
            buffer = BytesIO()
            plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
            buffer.seek(0)

            # 转换为base64
            img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
            self.analysis_results['visualizations']['cluster_gender'] = img_base64

            # 同时保存到文件系统
            plt.savefig('static/visualizations/cluster_gender.png', bbox_inches='tight', dpi=150)
            plt.close()
            logger.info("聚类与性别关系图已生成")

            # 保存性别分布数据供前端使用（使用映射后的标签）
            self.analysis_results['clusters']['gender_distribution'] = {
                str(cluster_id): {
                    str(self.dict_mappings['gender'].get(str(gender), gender)): int(count) for gender, count in row.items()
                } for cluster_id, row in gender_cluster.iterrows()
            }

        # 7. 分析聚类与年龄的关系
        if 'age_group' in pandas_df.columns:
            try:
                # 准备年龄分布数据
                age_distribution_data = []
                for cluster_id in pandas_df['cluster_id'].unique():
                    cluster_data = pandas_df[pandas_df['cluster_id'] == cluster_id]
                    age_data = cluster_data['age_group']
                    if isinstance(age_data, pd.DataFrame):
                        age_data = age_data.iloc[:, 0]
                    age_data_mapped = age_data.map(age_mapping).value_counts()
                    age_distribution_data.append({
                        'cluster_id': int(cluster_id),
                        'age_distribution': {
                            str(age_group): int(count) for age_group, count in age_data_mapped.items()
                        }
                    })
                
                # 保存年龄分布数据供前端使用
                self.analysis_results['clusters']['age_distribution'] = age_distribution_data

                age_data = pandas_df['age_group']
                if isinstance(age_data, pd.DataFrame):
                    age_data = age_data.iloc[:, 0]
                age_data_mapped = age_data.map(age_mapping)
                plt.figure(figsize=(12, 6))
                sns.violinplot(
                    x=age_data_mapped,  # x轴：年龄段（分类）
                    y='cluster_id',  # y轴：聚类ID（离散值）
                    data=pandas_df,
                    inner="quartile",  # 显示四分位线
                    orient="h"  # 横向展示，使年龄段的密度宽度更直观
                )
                plt.title('聚类与年龄分布关系')
                plt.ylabel('年龄段')
                plt.tight_layout()

                # 保存到内存缓冲区
                buffer = BytesIO()
                plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
                buffer.seek(0)

                # 转换为base64
                img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
                self.analysis_results['visualizations']['cluster_age'] = img_base64

                # 同时保存到文件系统
                plt.savefig('static/visualizations/cluster_age.png', bbox_inches='tight', dpi=150)
                plt.close()
                logger.info("聚类与年龄关系图已生成")
            except Exception as e:
                logger.warning(f"绘制年龄分布图表时出错: {str(e)}")

        # 8. 详细分析每个聚类的特征并提出建议
        cluster_details = {}
        for cluster_id in pandas_df['cluster_id'].unique():
            cluster_data = pandas_df[pandas_df['cluster_id'] == cluster_id]
            details = {
                'sample_count': len(cluster_data),
                'age_distribution': {},
                'top_diseases': [],
                'main_province': None
            }

            # 分析年龄特征
            if 'age_group' in cluster_data.columns:
                # 确保age_group是一维的
                age_data = cluster_data['age_group']
                if isinstance(age_data, pd.DataFrame):
                    # 如果是DataFrame，取第一列
                    age_series = age_data.iloc[:, 0]
                else:
                    # 如果是Series，直接使用
                    age_series = age_data

                # 映射为实际年龄段文本
                age_series_mapped = age_series.map(age_mapping)
                # 作为分类变量分析
                age_distribution = age_series_mapped.value_counts(normalize=True)
                details['age_distribution'] = {
                    age_group: float(percentage)
                    for age_group, percentage in age_distribution.items()
                }

                # 根据主要年龄组给出建议
                if not age_distribution.empty:
                    main_age_group = age_distribution.idxmax()
                    if "60岁以上" in main_age_group:
                        details['age_recommendation'] = "该聚类人群主要为老年人，建议定期进行全面体检，注意饮食均衡，适当进行轻度运动。"
                    elif "10岁及以下" in main_age_group or "11 - 20岁" in main_age_group or "21 - 30岁" in main_age_group:
                        details['age_recommendation'] = "该聚类人群主要为年轻人，建议保持良好的生活习惯，注意预防常见疾病。"



            # 修复后的疾病特征分析
            if 'disease_distribution' in self.analysis_results['clusters']:
                cluster_diseases = self.analysis_results['clusters']['disease_distribution'].get(str(cluster_id), {})

                if cluster_diseases:
                    # 将疾病分布字典转换为Series并按值排序
                    disease_series = pd.Series(cluster_diseases)
                    top_diseases = disease_series.sort_values(ascending=False).head(3)

                    # 构建疾病信息列表
                    top_diseases_list = []
                    for disease, prevalence in top_diseases.items():
                        # 确保患病率是小数形式
                        prevalence_value = prevalence / 100.0 if prevalence > 1.0 else prevalence
                        top_diseases_list.append({
                            'name': disease,
                            'prevalence': prevalence_value
                        })

                    details['top_diseases'] = top_diseases_list

                    # 根据主要疾病给出建议
                    if top_diseases_list:
                        main_disease = top_diseases_list[0]['name']
                        main_prevalence = top_diseases_list[0]['prevalence'] * 100

                        # 根据不同疾病类型给出针对性建议
                        if "高血压" in main_disease:
                            details[
                                'disease_recommendation'] = f"该聚类中高血压患病率较高({main_prevalence:.1f}%)，建议定期监测血压，控制盐分摄入。"
                        elif "无" in main_disease:
                            details[
                                'disease_recommendation'] = f"该聚类中无病史人数较高({main_prevalence:.1f}%)，建议保持健康生活。"
                        elif "糖尿病" in main_disease:
                            details[
                                'disease_recommendation'] = f"该聚类中糖尿病患病率较高({main_prevalence:.1f}%)，建议控制糖分摄入，定期检查血糖。"
                        elif "心脏病" in main_disease:
                            details[
                                'disease_recommendation'] = f"该聚类中心脏病患病率较高({main_prevalence:.1f}%)，建议避免剧烈运动，定期进行心脏检查。"
                        elif "哮喘" in main_disease:
                            details[
                                'disease_recommendation'] = f"该聚类中哮喘患病率较高({main_prevalence:.1f}%)，建议避免接触过敏源，随身携带急救药物。"
                        else:
                            details[
                                'disease_recommendation'] = f"该聚类中{main_disease}患病率较高({main_prevalence:.1f}%)，建议加强相关疾病的预防和筛查。"
            # 分析省份特征
            if 'province' in cluster_data.columns:
                province_counts = cluster_data['province'].value_counts()
                if not province_counts.empty:
                    top_province = province_counts.index[0]
                    # 应用字典映射将省份编码转换为实际名称
                    top_province_label = self.dict_mappings['province'].get(str(top_province), top_province)
                    percentage = float(province_counts.iloc[0] / len(cluster_data) * 100)
                    details['main_province'] = {
                        'name': top_province_label,
                        'percentage': percentage
                    }
                    details['province_recommendation'] = f"可在 {top_province_label} 开展针对性的健康促进活动。"

            cluster_details[int(cluster_id)] = details

        self.analysis_results['clusters']['details'] = cluster_details

        # 9. 基于聚类特征生成综合健康建议和医疗资源分配建议
        recommendations = self._generate_cluster_recommendations(cluster_details)
        self.analysis_results['clusters']['recommendations'] = recommendations

    def _generate_cluster_recommendations(self, cluster_details):
        """
        基于聚类特征生成综合健康建议和医疗资源分配建议
        
        Args:
            cluster_details: 各聚类的详细特征信息
            
        Returns:
            dict: 包含健康建议和医疗资源分配建议的字典
        """
        health_recommendations = []
        resource_allocation_recommendations = []
        
        for cluster_id, details in cluster_details.items():
            sample_count = details.get('sample_count', 0)
            if sample_count == 0:
                continue
                
            # 获取主要特征
            age_distribution = details.get('age_distribution', {})
            top_diseases = details.get('top_diseases', [])
            main_province = details.get('main_province')
            
            # 分析性别特征
            gender_distribution = {}
            # 注意：性别分布需要从原始数据中计算
            # 这里简化处理，实际应用中应从pandas_df中获取
            
            # 生成健康建议
            health_suggestions = self._generate_health_suggestions(
                cluster_id, age_distribution, top_diseases, main_province
            )
            health_recommendations.extend(health_suggestions)
            
            # 生成医疗资源分配建议
            resource_suggestions = self._generate_resource_allocation_suggestions(
                cluster_id, age_distribution, top_diseases, main_province, sample_count
            )
            resource_allocation_recommendations.extend(resource_suggestions)
            
        return {
            'health': health_recommendations,
            'resource_allocation': resource_allocation_recommendations
        }
        
    def _generate_health_suggestions(self, cluster_id, age_distribution, top_diseases, main_province):
        """生成健康建议"""
        suggestions = []
        
        # 基于年龄分布的建议
        if age_distribution:
            main_age_group = max(age_distribution, key=age_distribution.get)
            age_percentage = age_distribution[main_age_group] * 100
            
            if "60岁以上" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中老年人(60岁以上)占比最高({age_percentage:.1f}%)，建议重点关注心血管疾病、糖尿病等慢性病的预防和管理。',
                    'priority': 'high'
                })
            elif "10岁及以下" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中儿童(10岁及以下)占比最高({age_percentage:.1f}%)，建议加强儿童免疫规划和生长发育监测。',
                    'priority': 'medium'
                })
            elif "11 - 20岁" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中青少年(11-20岁)占比最高({age_percentage:.1f}%)，建议关注心理健康和营养均衡问题。',
                    'priority': 'medium'
                })
            elif "21 - 30岁" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中青年人(21-30岁)占比最高({age_percentage:.1f}%)，建议注意工作与生活平衡，定期体检。',
                    'priority': 'medium'
                })
            elif "31 - 40岁" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中青壮年(31-40岁)占比最高({age_percentage:.1f}%)，建议注意职业健康和家庭遗传病史监测。',
                    'priority': 'medium'
                })
            elif "41 - 50岁" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中中年人(41-50岁)占比最高({age_percentage:.1f}%)，建议加强慢性病筛查和健康管理。',
                    'priority': 'medium'
                })
            elif "51 - 60岁" in main_age_group:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中中老年人(51-60岁)占比最高({age_percentage:.1f}%)，建议注重心脑血管健康和癌症筛查。',
                    'priority': 'medium'
                })
            else:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}年龄分布相对均衡，建议实施全面的健康管理策略。',
                    'priority': 'low'
                })
        else:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'age',
                'description': f'聚类{cluster_id}缺乏年龄分布数据，建议收集完整的人口统计学信息以制定针对性健康策略。',
                'priority': 'low'
            })
                
        # 基于疾病分布的建议
        disease_added = False
        for disease_info in top_diseases:
            disease_name = disease_info['name']
            prevalence = disease_info['prevalence'] * 100
            
            if prevalence > 20:  # 患病率超过20%认为需要重点关注
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'disease',
                    'description': f'聚类{cluster_id}中{disease_name}患病率较高({prevalence:.1f}%)，建议加强该疾病的筛查和预防宣传。',
                    'priority': 'high' if prevalence > 30 else 'medium'
                })
                disease_added = True
            elif prevalence > 10:  # 患病率超过10%认为需要关注
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'disease',
                    'description': f'聚类{cluster_id}中{disease_name}患病率中等({prevalence:.1f}%)，建议适当关注该疾病的预防。',
                    'priority': 'medium'
                })
                disease_added = True
            else:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'disease',
                    'description': f'聚类{cluster_id}中{disease_name}患病率较低({prevalence:.1f}%)，建议保持常规关注。',
                    'priority': 'low'
                })
                disease_added = True
                
        if not disease_added and top_diseases:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'disease',
                'description': f'聚类{cluster_id}各种疾病患病率相对均衡，建议实施全面的疾病预防策略。',
                'priority': 'low'
            })
        elif not top_diseases:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'disease',
                'description': f'聚类{cluster_id}无明显疾病数据，建议实施基础的健康促进措施。',
                'priority': 'low'
            })
                
        # 基于地区的建议
        if main_province:
            province_name = main_province['name']
            province_percentage = main_province['percentage']
            
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'region',
                'description': f'聚类{cluster_id}主要集中在{province_name}({province_percentage:.1f}%)，建议在该地区加强相关健康教育和医疗服务。',
                'priority': 'medium' if province_percentage > 10 else 'low'
            })
        else:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'region',
                'description': f'聚类{cluster_id}地区分布数据不足，建议在所有服务区域均衡提供健康服务。',
                'priority': 'low'
            })
            
        return suggestions
        
    def _generate_resource_allocation_suggestions(self, cluster_id, age_distribution, top_diseases, main_province, sample_count):
        """生成医疗资源分配建议"""
        suggestions = []
        
        # 基于样本量的建议 - 调整阈值以适应实际数据规模
        if sample_count > 50:  # 大型聚类(相对)
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'scale',
                'description': f'聚类{cluster_id}包含{sample_count}个样本，属于大型聚类，建议分配更多医疗资源以满足需求。',
                'priority': 'high'
            })
        elif sample_count > 30:  # 中型聚类
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'scale',
                'description': f'聚类{cluster_id}包含{sample_count}个样本，属于中型聚类，建议合理分配医疗资源。',
                'priority': 'medium'
            })
        else:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'scale',
                'description': f'聚类{cluster_id}包含{sample_count}个样本，属于小型聚类，建议按需分配医疗资源。',
                'priority': 'low'
            })
            
        # 基于年龄分布的资源建议
        if age_distribution:
            main_age_group = max(age_distribution, key=age_distribution.get)
            age_percentage = age_distribution[main_age_group] * 100
            
            if "60岁以上" in main_age_group and age_percentage > 20:  # 降低阈值
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}老年人占比高({age_percentage:.1f}%)，建议增加慢性病管理和康复医疗资源。',
                    'priority': 'high'
                })
            elif "10岁及以下" in main_age_group and age_percentage > 20:  # 降低阈值
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}儿童占比高({age_percentage:.1f}%)，建议增加儿科和预防保健资源。',
                    'priority': 'high'
                })
            elif "41 - 50岁" in main_age_group and age_percentage > 20:  # 中年人群
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}中年人占比高({age_percentage:.1f}%)，建议增加职业病防治和健康体检资源。',
                    'priority': 'medium'
                })
            elif age_percentage <= 20:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'age',
                    'description': f'聚类{cluster_id}年龄分布相对均衡，无明显年龄特征，建议按常规配置医疗资源。',
                    'priority': 'low'
                })
                
        # 基于疾病分布的资源建议 - 调整阈值以适应实际数据
        disease_added = False
        for disease_info in top_diseases:
            disease_name = disease_info['name']
            prevalence = disease_info['prevalence'] * 100
            
            if prevalence > 8:  # 高患病率疾病(调整阈值)
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'disease',
                    'description': f'聚类{cluster_id}中{disease_name}患病率高({prevalence:.1f}%)，建议增加相关专科医疗资源和药品储备。',
                    'priority': 'high'
                })
                disease_added = True
            elif prevalence > 4:  # 中等患病率疾病(调整阈值)
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'disease',
                    'description': f'聚类{cluster_id}中{disease_name}患病率中等({prevalence:.1f}%)，建议适当增加相关医疗资源。',
                    'priority': 'medium'
                })
                disease_added = True
        
        if not disease_added and top_diseases:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'disease',
                'description': f'聚类{cluster_id}各种疾病患病率相对均衡，无明显高发疾病，建议按常规配置医疗资源。',
                'priority': 'low'
            })
        elif not top_diseases:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'disease',
                'description': f'聚类{cluster_id}无明显疾病数据，建议按常规配置医疗资源。',
                'priority': 'low'
            })
            
        # 基于地区的资源建议 - 调整阈值
        if main_province:
            province_name = main_province['name']
            province_percentage = main_province['percentage']
            
            if province_percentage > 10:  # 降低阈值
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'region',
                    'description': f'聚类{cluster_id}较集中于{province_name}({province_percentage:.1f}%)，建议在该地区增加相关医疗资源投入。',
                    'priority': 'high' if province_percentage > 15 else 'medium'
                })
            else:
                suggestions.append({
                    'cluster_id': cluster_id,
                    'type': 'region',
                    'description': f'聚类{cluster_id}在{province_name}分布比例({province_percentage:.1f}%)适中，建议按需配置医疗资源。',
                    'priority': 'low'
                })
        else:
            suggestions.append({
                'cluster_id': cluster_id,
                'type': 'region',
                'description': f'聚类{cluster_id}地区分布数据不足，建议按常规配置医疗资源。',
                'priority': 'low'
            })
            
        return suggestions

    def run_complete_analysis(self, sample_ratio: Optional[float] = None, k_range: Tuple[int, int] = (2, 10)) -> Dict[
        str, Any]:
        """运行完整的分析流程并返回结果"""
        try:
            self.analysis_results['status'] = 'running'
            self.analysis_results['progress'] = 0
            self.analysis_results['current_step'] = '开始分析'
            self.update_global_analysis_results()

            # 1. 加载数据
            self.analysis_results['current_step'] = '正在加载数据'
            self.analysis_results['progress'] = 10
            self.update_global_analysis_results()
            df = self.load_data_from_mysql(sample_ratio=sample_ratio)

            # 2. 数据探索
            self.analysis_results['current_step'] = '正在进行数据探索'
            self.analysis_results['progress'] = 30
            self.update_global_analysis_results()
            self.explore_data(df)

            # 3. 数据预处理
            self.analysis_results['current_step'] = '正在进行数据预处理'
            self.analysis_results['progress'] = 50
            self.update_global_analysis_results()
            processed_df = self.preprocess_data(df)

            # 4. 聚类分析
            self.analysis_results['current_step'] = '正在进行聚类分析'
            self.analysis_results['progress'] = 70
            self.update_global_analysis_results()
            clustered_df = self.kmeans_clustering(processed_df, k_range)

            # 5. 分析聚类结果（新增步骤）
            self.analysis_results['current_step'] = '正在分析聚类结果'
            self.analysis_results['progress'] = 80
            self.update_global_analysis_results()
            self.analyze_clusters(clustered_df, [])

            self.analysis_results['status'] = 'completed'
            self.analysis_results['progress'] = 100
            self.analysis_results['current_step'] = '分析完成'
            self.update_global_analysis_results()
            logger.info("完整数据分析流程执行完成")
            return self.analysis_results

        except Exception as e:
            logger.exception("分析流程致命错误")
            self.analysis_results['status'] = 'failed'
            self.analysis_results['progress'] = 100
            self.analysis_results['current_step'] = '分析失败'
            self.analysis_results['error'] = str(e)
            self.update_global_analysis_results()
            return self.analysis_results
        finally:
            if self.spark is not None:
                self.stop_spark()

    # 新增：聚类分布饼图
    def _visualize_cluster_distribution(self, cluster_counts, name, title):
        """可视化聚类分布"""
        try:
            pdf = cluster_counts.toPandas()
            plt.figure(figsize=(8, 8))
            plt.pie(pdf['count'], labels=pdf['cluster_id'], autopct='%1.1f%%', startangle=90)
            plt.title(title)
            plt.axis('equal')  # 保证饼图是正圆形

            # 保存到内存缓冲区
            buffer = BytesIO()
            plt.savefig(buffer, format='png', bbox_inches='tight', dpi=150)
            buffer.seek(0)

            # 转换为base64
            img_base64 = b64encode(buffer.getvalue()).decode('utf-8')
            self.analysis_results['visualizations'][name] = img_base64

            # 同时保存到文件系统
            plt.savefig(f'static/visualizations/{name}.png', bbox_inches='tight', dpi=150)
            plt.close()

            logger.info(f"{title} 可视化已生成")
        except Exception as e:
            logger.error(f"生成聚类分布可视化失败: {str(e)}")


# 全局分析器实例
analyzer = None
analysis_thread = None

# API端点
@app.route('/api/analyze', methods=['POST'])
def start_analysis():
    """触发数据分析"""
    global analyzer, analysis_results, analysis_thread

    # 重置分析结果
    analysis_results = {
        'status': 'running',
        'progress': 0,
        'current_step': '初始化分析',
        'summary': None,
        'clusters': None,
        'visualizations': {}
    }

    # 获取请求参数
    data = request.json
    sample_ratio = data.get('sample_ratio')
    k_min = data.get('k_min', 2)
    k_max = data.get('k_max', 10)

    # 验证参数
    if sample_ratio is not None:
        try:
            sample_ratio = float(sample_ratio)
            if not (0 < sample_ratio <= 1.0):
                return jsonify({'error': '样本比例必须在0到1之间'}), 400
        except ValueError:
            return jsonify({'error': '样本比例必须是有效的数字'}), 400

    try:
        k_min = int(k_min)
        k_max = int(k_max)
        if k_min < 2 or k_max <= k_min:
            return jsonify({'error': 'K值范围无效，必须满足k_min >= 2且k_max > k_min'}), 400
    except ValueError:
        return jsonify({'error': 'K值必须是有效的整数'}), 400

    # 启动分析（在实际应用中可能需要使用异步任务）
    def run_async_analysis():
        global analyzer, analysis_results
        try:
            analyzer = HealthDataAnalyzer()
            results = analyzer.run_complete_analysis(
                sample_ratio=sample_ratio,
                k_range=(k_min, k_max)
            )
            analysis_results = results  # 分析完成后更新全局状态
        except Exception as e:
            logger.error(f"分析失败: {str(e)}")
            analysis_results['status'] = 'failed'
            analysis_results['progress'] = 100
            analysis_results['current_step'] = '分析失败'
            analysis_results['error'] = str(e)
        finally:
            # 确保在分析完成后正确清理资源
            if analyzer is not None:
                try:
                    analyzer.stop_spark()
                except Exception as e:
                    logger.error(f"停止Spark会话时出错: {e}")
                analyzer = None

    analysis_thread = threading.Thread(target=run_async_analysis)
    analysis_thread.start()

    # 立即返回，告知前端任务已启动
    return jsonify({'status': 'analysis_started', 'message': '分析已启动，请等待完成'})


@app.route('/api/status', methods=['GET'])
def get_status():
    """获取分析状态"""
    return jsonify({
        'status': analysis_results['status'],
        'progress': analysis_results.get('progress', 0),
        'current_step': analysis_results.get('current_step', ''),
        'error': analysis_results.get('error')
    })


@app.route('/api/results/summary', methods=['GET'])
def get_summary():
    """获取分析摘要"""
    if analysis_results['status'] != 'completed':
        return jsonify({
            'status': analysis_results['status'],
            'message': '分析尚未完成'
        })

    return jsonify({
        'status': 'completed',
        'summary': analysis_results['summary']
    })


@app.route('/api/results/clusters', methods=['GET'])
def get_clusters():
    """获取聚类结果"""
    if analysis_results['status'] != 'completed':
        return jsonify({
            'status': analysis_results['status'],
            'message': '分析尚未完成'
        })

    return jsonify({
        'status': 'completed',
        'clusters': analysis_results['clusters']
    })


@app.route('/api/results/visualizations/<name>', methods=['GET'])
def get_visualization(name):
    """获取可视化结果"""
    if analysis_results['status'] != 'completed':
        return jsonify({
            'status': analysis_results['status'],
            'message': '分析尚未完成'
        })

    if name not in analysis_results['visualizations']:
        return jsonify({'error': '可视化结果不存在'}), 404

    # 提供两种获取方式：直接返回图片文件或返回base64编码
    format_type = request.args.get('format', 'file')
    if format_type == 'base64':
        return jsonify({
            'status': 'success',
            'image_base64': analysis_results['visualizations'][name]
        })
    else:
        # 返回图片文件
        return send_file(f'static/visualizations/{name}.png', mimetype='image/png')


@app.route('/api/results/visualization-names', methods=['GET'])
def get_visualization_names():
    """获取所有可用的可视化名称"""
    if analysis_results['status'] != 'completed':
        return jsonify({
            'status': analysis_results['status'],
            'message': '分析尚未完成'
        })

    return jsonify({
        'status': 'success',
        'visualizations': list(analysis_results['visualizations'].keys())
    })


@app.route('/api/results/echarts_data', methods=['GET'])
def get_echarts_data():
    """获取用于ECharts可视化数据"""
    if analysis_results['status'] != 'completed':
        return jsonify({
            'status': analysis_results['status'],
            'message': '分析尚未完成'
        })

    # 提取用于ECharts的数据
    echarts_data = {
        'cluster_counts': analysis_results['clusters'].get('cluster_counts', []),
        'disease_distribution': analysis_results['clusters'].get('disease_distribution', {}),
        'province_distribution': analysis_results['clusters'].get('province_distribution', {}),
        'gender_distribution': analysis_results['clusters'].get('gender_distribution', {}),
        'age_distribution': analysis_results['clusters'].get('age_distribution', []),
        'cluster_details': analysis_results['clusters'].get('details', {})
    }
    
    return jsonify({
        'status': 'completed',
        'echarts_data': echarts_data
    })


@app.route('/api/reset', methods=['POST'])
def reset_analysis():
    """重置分析状态"""
    global analysis_results, analyzer
    analysis_results = {
        'status': 'not_started',
        'progress': 0,
        'current_step': '',
        'summary': None,
        'clusters': None,
        'visualizations': {}
    }

    # 确保在analyzer不为None时才调用stop_spark
    if analyzer is not None:
        try:
            analyzer.stop_spark()
        except Exception as e:
            logger.error(f"停止Spark会话时出错: {e}")
        finally:
            analyzer = None

    return jsonify({'status': 'reset_completed'})


if __name__ == '__main__':
    # 确保静态文件目录存在
    os.makedirs('static/visualizations', exist_ok=True)
    # 启动Flask应用，默认端口5000，允许外部访问
    app.run(host='0.0.0.0', port=5000, debug=True, use_reloader=False)