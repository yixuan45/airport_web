import { createRouter, createWebHistory } from "vue-router";
import Layout from "../layout/index.vue";

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    // 1. 默认根路径：一打开网站就重定向到登录页
    {
      path: "/",
      redirect: "/login",
    },

    // 2. 登录与注册页面
    {
      path: "/login",
      name: "Login",
      component: () => import("../views/login/index.vue"),
      meta: { title: "登录" },
    },
    {
      path: "/registration",
      name: "Registration",
      component: () => import("../views/registration/index.vue"),
      meta: { title: "注册页面" },
    },

    // 3. 用户端前台首页 (你刚才在 Canvas 中预览的界面)
    {
      path: "/home",
      name: "Home",
      component: () => import("../user_views/front/index.vue"),
      meta: { title: "机票查询" },
    },

    // 4. 管理端后台路由 (增加 /admin 前缀以与前台区分)
    {
      path: "/admin",
      component: Layout,
      redirect: "/admin/dashboard",
      meta: { title: "管理后台", requiresAdmin: true },
      children: [
        {
          path: "dashboard",
          name: "Dashboard",
          component: () => import("../views/dashboard/index.vue"),
          meta: { title: "预警与看板" },
        },
        {
          path: "flight",
          name: "Flight",
          component: () => import("../views/flight/index.vue"),
          meta: { title: "航班管理" },
        },
        {
          path: "order",
          name: "Order",
          component: () => import("../views/order/index.vue"),
          meta: { title: "订单管理" },
        },
        {
          path: "report",
          name: "Report",
          component: () => import("../views/report/index.vue"),
          meta: { title: "报表管理" },
        },
        {
          path: "user",
          name: "User",
          component: () => import("../views/user/index.vue"),
          meta: { title: "用户管理" },
        },
      ],
    },
  ],
});

// 全局路由守卫
router.beforeEach((to, from, next) => {
  // 设置网页标题
  document.title = `${to.meta.title} - 机票预订系统`;

  // 仅获取 Token 用于判断是否登录
  const token = localStorage.getItem("token");

  // 定义无需登录即可访问的白名单路径
  const whiteList = ["/login", "/registration"];

  if (token) {
    // 只要有 Token 就直接放行。
    // 具体的角色判断和页面分流完全交由 login/index.vue 内部自行处理。
    next();
  } else {
    // 如果没有 Token (未登录)
    if (whiteList.includes(to.path)) {
      next(); // 如果访问的是白名单页面（如登录页），正常放行
    } else {
      next("/login"); // 否则，一律强制拦截并跳转到登录页
    }
  }
});

export default router;
