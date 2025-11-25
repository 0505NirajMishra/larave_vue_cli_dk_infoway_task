import { createRouter, createWebHistory } from 'vue-router';
import Login from '../views/Login.vue';
import ListStocks from '../views/ListStocks.vue';
import BulkStock from '../views/BulkStock.vue';
import store from '../store';

const routes = [
  { path: '/login', component: Login },
  { path: '/', component: ListStocks, meta: { requiresAuth: true } },
  { path: '/bulk', component: BulkStock, meta: { requiresAuth: true } },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

router.beforeEach((to, from, next) => {
  if (to.meta.requiresAuth && !store.state.auth.token) {
    return next('/login');
  }
  next();
});

export default router;
