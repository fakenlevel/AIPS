import axios from 'axios';

// API基础URL
const API_BASE_URL = 'http://localhost:5000/api';

// 创建axios实例，添加重试机制
const apiClient = axios.create({
  timeout: 10000 // 10秒超时
});

// 添加重试机制的请求拦截器
apiClient.interceptors.response.use(undefined, (error) => {
  // 如果是网络错误或超时错误，可以考虑重试
  if (!error.response && (error.code === 'ECONNABORTED' || error.message.includes('timeout'))) {
    return Promise.reject(new Error('请求超时，请检查网络连接'));
  }
  return Promise.reject(error);
});

/**
 * 健康数据分析服务
 */
const AnalyzerService = {
  /**
   * 开始数据分析
   * @param {Object} params - 分析参数
   * @param {number} params.sample_ratio - 样本比例
   * @param {number} params.k_min - K值范围最小值
   * @param {number} params.k_max - K值范围最大值
   * @returns {Promise}
   */
  startAnalysis: (params) => {
    return apiClient.post(`${API_BASE_URL}/analyze`, params);
  },

  /**
   * 获取分析状态
   * @returns {Promise}
   */
  getAnalysisStatus: () => {
    return apiClient.get(`${API_BASE_URL}/status`);
  },

  /**
   * 获取分析摘要
   * @returns {Promise}
   */
  getAnalysisSummary: () => {
    return apiClient.get(`${API_BASE_URL}/results/summary`);
  },

  /**
   * 获取聚类结果
   * @returns {Promise}
   */
  getClusteringResults: () => {
    return apiClient.get(`${API_BASE_URL}/results/clusters`);
  },

  /**
   * 获取可视化结果列表
   * @returns {Promise}
   */
  getVisualizationNames: () => {
    return apiClient.get(`${API_BASE_URL}/results/visualization-names`);
  },

  /**
   * 获取可视化结果URL
   * @param {string} name - 可视化名称
   * @returns {string} 可视化图片URL
   */
  getVisualizationUrl: (name) => {
    return `${API_BASE_URL}/results/visualizations/${name}?t=${new Date().getTime()}`;
  },

  /**
   * 获取用于ECharts可视化的数据
   * @returns {Promise}
   */
  getEChartsData: () => {
    return apiClient.get(`${API_BASE_URL}/results/echarts_data`);
  },

  /**
   * 重置分析
   * @returns {Promise}
   */
  resetAnalysis: () => {
    return apiClient.post(`${API_BASE_URL}/reset`);
  },

  /**
   * 轮询分析状态，直到分析完成或失败
   * @param {Function} onProgress - 进度更新回调
   * @returns {Promise}
   */
  pollAnalysisStatus: (onProgress) => {
    return new Promise((resolve, reject) => {
      const checkStatus = () => {
        AnalyzerService.getAnalysisStatus()
          .then(response => {
            const status = response.data.status;
            
            // 调用进度回调
            onProgress(status, response.data);
            
            if (status === 'running') {
              // 继续轮询
              setTimeout(checkStatus, 2000);
            } else if (status === 'completed') {
              // 分析完成
              resolve(response.data);
            } else if (status === 'failed') {
              // 分析失败
              reject(new Error(response.data.error || '分析失败'));
            }
          })
          .catch(error => {
            // 处理网络错误或其他异常
            onProgress('failed', { error: '无法连接到分析服务' });
            reject(new Error('无法连接到分析服务'));
          });
      };
      
      // 开始轮询
      checkStatus();
    });
  }
};

export default AnalyzerService;