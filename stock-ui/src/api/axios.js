import axios from 'axios';
import store from '../store';

const api = axios.create({
  baseURL: 'http://127.0.0.1:8000/api', // change to your Laravel URL
  timeout: 10000,
});

// attach token
api.interceptors.request.use(config => {
  const token = store.state.auth.token;
  if (token) config.headers.Authorization = `Bearer ${token}`;
  return config;
}, err => Promise.reject(err));

export default api;
