<template>
  <div class="login-container">
    <!-- 增加一层暗色遮罩，让表单更突出 -->
    <div class="overlay"></div>

    <el-card class="login-card" shadow="hover">
      <template #header>
        <div class="card-header">
          <!-- 添加了一个飞机矢量图标 -->
          <svg
            class="plane-icon"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            stroke-width="2"
            stroke-linecap="round"
            stroke-linejoin="round"
          >
            <path
              d="M17.8 19.2 16 11l3.5-3.5C21 6 21.5 4 21 3c-1-.5-3 0-4.5 1.5L13 8 4.8 6.2c-.5-.1-.9.2-1.1.6L3 8l6 5.5L6 17l-3.5-1-1.5 1.5 5.5 1.5 1.5 5.5 1.5-1.5-1-3.5 3.5-3 7.5 6c.4-.2.7-.6.6-1.1z"
            />
          </svg>
          <h2>航空预订系统</h2>
          <p class="subtitle">您的专属飞行管家</p>
        </div>
      </template>

      <el-form :model="loginForm" :rules="rules" ref="formRef" size="large">
        <el-form-item prop="username">
          <el-input
            v-model="loginForm.username"
            placeholder="请输入您的账号/手机号"
            prefix-icon="User"
            class="custom-input"
          />
        </el-form-item>
        <el-form-item prop="password">
          <el-input
            v-model="loginForm.password"
            type="password"
            placeholder="请输入服务密码"
            prefix-icon="Lock"
            show-password
            class="custom-input"
          />
        </el-form-item>
        <el-form-item class="action-item">
          <!-- 登录按钮 -->
          <el-button
            type="primary"
            class="submit-btn"
            :loading="isLoading"
            @click="handleLogin"
          >
            {{ isLoading ? "正在登机..." : "开启旅程 (登 录)" }}
          </el-button>

          <!-- 新增：注册链接/按钮 -->
          <div class="extra-actions">
            <span class="hint-text">还没有账号？</span>
            <el-button link type="primary" @click="handleRegister">
              立即注册
            </el-button>
          </div>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from "vue";
import { useRouter } from "vue-router";
import { useUserStore } from "../../store/user";
import { ElMessage } from "element-plus";
import axios from "axios"; // 新增引入 axios

const router = useRouter();
const userStore = useUserStore();
const formRef = ref();

// 新增：防抖与加载状态控制
const isLoading = ref(false);

const loginForm = reactive({
  username: "",
  password: "",
});

const rules = {
  username: [{ required: true, message: "请输入用户名", trigger: "blur" }],
  password: [{ required: true, message: "请输入密码", trigger: "blur" }],
};

const handleLogin = () => {
  formRef.value.validate(async (valid: boolean) => {
    if (valid) {
      isLoading.value = true; // 开启 loading 状态
      try {
        // 请求 Flask 后端
        const response = await axios.post("http://localhost:8000/api/login/", {
          username: loginForm.username,
          password: loginForm.password,
        });

        const token = response.data.token;
        const admin_type = response.data.role;
        userStore.setToken(token);

        ElMessage.success("欢迎登机，登录成功");
        if (admin_type == 4) {
          router.push("/home");
        } else {
          router.push("/admin");
        }
      } catch (error: any) {
        // 处理各种后端返回的错误状态
        if (error.response) {
          if (error.response.status === 401) {
            ElMessage.error(error.response.data.message || "账号或密码错误");
          } else if (error.response.status === 403) {
            ElMessage.warning(error.response.data.message || "账号异常");
          } else {
            ElMessage.error(error.response.data.message || "请求失败");
          }
        } else {
          ElMessage.error("网络异常或服务器未响应，请稍后再试");
        }
      } finally {
        isLoading.value = false; // 无论成功失败，重置 loading 状态
      }
    }
  });
};

// 新增：处理注册跳转逻辑
const handleRegister = () => {
  // 假设您的注册页面路由路径为 /register，请根据实际路由配置调整
  router.push("/registration");
};
</script>

<style scoped>
/* 容器设置：高清航空背景 */
.login-container {
  position: relative;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  /* 使用高质量的航空/天空背景图 */
  background-image: url("https://images.unsplash.com/photo-1436491865332-7a61a109cc05?q=80&w=1920&auto=format&fit=crop");
  background-size: cover;
  background-position: center;
  overflow: hidden;
}

/* 黑色半透明遮罩，保证文字和卡片可读性 */
.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(15, 32, 55, 0.4);
  z-index: 1;
}

/* 毛玻璃质感登录卡片 */
.login-card {
  position: relative;
  z-index: 2;
  width: 420px;
  border: none;
  border-radius: 16px;
  background: rgba(255, 255, 255, 0.85); /* 半透明白色 */
  backdrop-filter: blur(12px); /* 毛玻璃模糊效果 */
  -webkit-backdrop-filter: blur(12px);
  box-shadow: 0 12px 40px rgba(0, 0, 0, 0.2);
  animation: slideUpFade 0.6s ease-out;
}

/* 头部样式优化 */
.card-header {
  text-align: center;
  padding: 10px 0 0;
}

.plane-icon {
  width: 42px;
  height: 42px;
  color: #1890ff;
  margin-bottom: 10px;
  animation: float 3s ease-in-out infinite; /* 图标悬浮动画 */
}

.card-header h2 {
  margin: 0 0 8px;
  color: #1e3a8a; /* 沉稳的航空深蓝 */
  font-size: 24px;
  font-weight: 600;
  letter-spacing: 1px;
}

.subtitle {
  margin: 0;
  font-size: 14px;
  color: #64748b;
  letter-spacing: 2px;
}

/* 修改：强制表单项内容换行，以便容纳底部的注册链接 */
:deep(.action-item .el-form-item__content) {
  flex-wrap: wrap;
}

/* 按钮美化 */
.submit-btn {
  width: 100%;
  height: 44px;
  font-size: 16px;
  font-weight: 500;
  border-radius: 8px;
  background: linear-gradient(135deg, #1890ff 0%, #0050b3 100%);
  border: none;
  transition: all 0.3s;
}

.submit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(24, 144, 255, 0.4);
}

/* 新增：底部附加操作区（注册链接）样式 */
.extra-actions {
  width: 100%;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  margin-top: 12px;
  font-size: 14px;
}

.hint-text {
  color: #64748b;
  margin-right: 4px;
}

/* 输入框圆角微调 */
:deep(.el-input__wrapper) {
  border-radius: 8px;
  box-shadow: 0 0 0 1px #e2e8f0 inset;
}
:deep(.el-input__wrapper.is-focus) {
  box-shadow: 0 0 0 1px #1890ff inset;
}

/* 动画定义 */
@keyframes slideUpFade {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes float {
  0% {
    transform: translateY(0px);
  }
  50% {
    transform: translateY(-8px);
  }
  100% {
    transform: translateY(0px);
  }
}
</style>
