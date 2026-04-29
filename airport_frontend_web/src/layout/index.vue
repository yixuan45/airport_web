<template>
  <el-container class="layout-container">
    <el-aside width="220px" class="aside">
      <div class="logo">
        <el-icon :size="24" color="#fff" style="margin-right: 8px"
          ><Position
        /></el-icon>
        机票预订系统
      </div>
      <el-menu
        :default-active="route.path"
        class="el-menu-vertical"
        background-color="#304156"
        text-color="#bfcbd9"
        active-text-color="#409EFF"
        router
      >
        <el-menu-item index="/dashboard">
          <el-icon><Odometer /></el-icon>
          <span>预警与看板</span>
        </el-menu-item>
        <el-menu-item index="/flight">
          <el-icon><Guide /></el-icon>
          <span>航班管理</span>
        </el-menu-item>
        <el-menu-item index="/order">
          <el-icon><List /></el-icon>
          <span>订单管理</span>
        </el-menu-item>
        <el-menu-item index="/report">
          <el-icon><DataLine /></el-icon>
          <span>报表管理</span>
        </el-menu-item>
        <el-menu-item index="/user">
          <el-icon><User /></el-icon>
          <span>用户管理</span>
        </el-menu-item>
      </el-menu>
    </el-aside>

    <el-container>
      <el-header class="header">
        <div class="header-left">
          <span style="font-weight: bold; font-size: 16px">{{
            route.meta.title
          }}</span>
        </div>
        <div class="header-right">
          <el-avatar
            size="small"
            src="[https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png](https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png)"
          />
          <span class="username"
            >{{ userStore.userInfo.username }} ({{
              userStore.userInfo.role
            }})</span
          >
          <el-button type="danger" link @click="handleLogout"
            >退出登录</el-button
          >
        </div>
      </el-header>
      <el-main class="main-content">
        <router-view />
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup lang="ts">
import { useRoute, useRouter } from "vue-router";
import { useUserStore } from "../store/user";

const route = useRoute();
const router = useRouter();
const userStore = useUserStore();

const handleLogout = () => {
  userStore.logout();
  router.push("/login");
};
</script>

<style scoped>
.layout-container {
  height: 100vh;
}
.aside {
  background-color: #304156;
  box-shadow: 2px 0 6px rgba(0, 21, 41, 0.35);
  z-index: 10;
}
.logo {
  height: 60px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  font-size: 18px;
  font-weight: bold;
  background-color: #2b3643;
}
.el-menu-vertical {
  border-right: none;
}
.header {
  background-color: #fff;
  box-shadow: 0 1px 4px rgba(0, 21, 41, 0.08);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
}
.header-right {
  display: flex;
  align-items: center;
}
.username {
  margin: 0 15px 0 8px;
  font-size: 14px;
  color: #333;
}
.main-content {
  padding: 20px;
  box-sizing: border-box;
}
</style>
