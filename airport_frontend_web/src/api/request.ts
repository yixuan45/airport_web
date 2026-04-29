import axios from "axios";
import { ElMessage } from "element-plus";

const request = axios.create({
  baseURL: "/api", // 对应 Django 后端接口前缀
  timeout: 10000,
});

// 请求拦截器
request.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem("token");
    if (token) {
      config.headers["Authorization"] = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error),
);

// 响应拦截器
request.interceptors.response.use(
  (response) => {
    const res = response.data;
    // 根据后端约定的状态码进行调整
    if (res.code !== 200) {
      ElMessage.error(res.message || "请求失败");
      return Promise.reject(new Error(res.message || "Error"));
    }
    return res.data;
  },
  (error) => {
    ElMessage.error(error.message || "网络异常");
    return Promise.reject(error);
  },
);

export default request;
