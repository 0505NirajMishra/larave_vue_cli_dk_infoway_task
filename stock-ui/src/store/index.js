import { createStore } from 'vuex';
import api from '../api/axios';

export default createStore({
  state: {
    auth: {
      token: localStorage.getItem('token') || null,
      user: JSON.parse(localStorage.getItem('user') || 'null'),
    }
  },
  mutations: {
    setAuth(state, { token, user }) {
      state.auth.token = token;
      state.auth.user = user;
      localStorage.setItem('token', token);
      localStorage.setItem('user', JSON.stringify(user));
    },
    clearAuth(state) {
      state.auth.token = null;
      state.auth.user = null;
      localStorage.removeItem('token');
      localStorage.removeItem('user');
    }
  },
  actions: {
    async login({ commit }, payload) {
      const res = await api.post('/login', payload);
      commit('setAuth', { token: res.data.access_token, user: res.data.user });
      return res;
    },
    async logout({ commit }) {
      await api.post('/logout').catch(()=>{});
      commit('clearAuth');
    }
  }
});
