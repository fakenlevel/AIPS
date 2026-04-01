# 数据库配置
DB_CONFIG = {
    'host': '103.210.237.234',
    'port': 3306,
    'database': 'shdc_backup',
    'user': '688821bcd2d4343829:lzx_123',
    'password': 'Huadee123',
    'pool_size': 5,              # 连接池大小
    'max_overflow': 2,           # 最大溢出连接数
    'pool_timeout': 30,          # 连接获取超时时间(秒)
    'pool_recycle': 1800,        # 连接回收时间(秒)
    'connect_timeout': 10,       # 连接超时时间(秒)
    'read_timeout': 30,          # 读取超时时间(秒)
    'write_timeout': 30          # 写入超时时间(秒)
}

# Spark配置
SPARK_CONFIG = {
    'app_name': 'HealthDataAnalysis',
    'master': 'local[*]',
    'executor_memory': '2g',
    'driver_memory': '2g'
}

# 默认分析参数
SAMPLE_RATIO = None  # None表示使用全部数据
K_RANGE = (2, 10)    # K值搜索范围
MAX_DISEASES = 50    # 最大疾病特征数量