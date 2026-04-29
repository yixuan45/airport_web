<template>
  <div class="register-container">
    <div class="overlay"></div>

    <el-card class="register-card" shadow="hover">
      <template #header>
        <div class="card-header">
          <!-- 飞机起飞图标 -->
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
          <h2>加入星际航空</h2>
          <p class="subtitle">注册成为尊贵会员</p>
        </div>
      </template>

      <el-form :model="registerForm" :rules="rules" ref="formRef" size="large">
        <el-form-item prop="username">
          <el-input
            v-model="registerForm.username"
            placeholder="请设置用户名"
            prefix-icon="User"
            class="custom-input"
          />
        </el-form-item>

        <el-form-item prop="phone">
          <el-input
            v-model="registerForm.phone"
            placeholder="请输入联系手机号"
            prefix-icon="Iphone"
            class="custom-input"
          />
        </el-form-item>

        <el-form-item prop="password">
          <el-input
            v-model="registerForm.password"
            type="password"
            placeholder="请设置密码"
            prefix-icon="Lock"
            show-password
            class="custom-input"
          />
        </el-form-item>

        <el-form-item prop="confirmPassword">
          <el-input
            v-model="registerForm.confirmPassword"
            type="password"
            placeholder="请再次输入密码确认"
            prefix-icon="CircleCheck"
            show-password
            class="custom-input"
          />
        </el-form-item>

        <!-- 新增：注册身份选择 -->
        <el-form-item prop="role">
          <el-radio-group v-model="registerForm.role" class="role-group">
            <el-radio :label="4">普通用户</el-radio>
            <el-radio :label="3">票务代理</el-radio>
            <el-radio :label="2">航司运营</el-radio>
            <el-radio :label="1">管理员</el-radio>
          </el-radio-group>
        </el-form-item>

        <div class="form-actions">
          <el-button
            type="primary"
            class="submit-btn"
            :loading="isLoading"
            @click="handleRegister"
          >
            {{ isLoading ? "正在为您注册..." : "提交注册信息" }}
          </el-button>
          <div class="action-links">
            <span class="text-muted">已有航空账号？</span>
            <el-button type="primary" link @click="goToLogin"
              >返回值机 (登录)</el-button
            >
          </div>
        </div>
      </el-form>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from "vue";
import { useRouter } from "vue-router";
import { ElMessage } from "element-plus";
import axios from "axios";

const router = useRouter();
const formRef = ref();

// 加载状态控制
const isLoading = ref(false);

const registerForm = reactive({
  username: "",
  phone: "",
  password: "",
  confirmPassword: "",
  role: 4, // 新增：默认选中角色为 4 (普通用户)
});

// 自定义密码一致性校验
const validateConfirmPassword = (rule: any, value: string, callback: any) => {
  if (value === "") {
    callback(new Error("请再次输入密码"));
  } else if (value !== registerForm.password) {
    callback(new Error("两次输入的密码不一致!"));
  } else {
    callback();
  }
};

const rules = {
  username: [
    { required: true, message: "请输入用户名", trigger: "blur" },
    { min: 3, max: 20, message: "长度在 3 到 20 个字符", trigger: "blur" },
  ],
  phone: [
    { required: true, message: "请输入手机号", trigger: "blur" },
    {
      pattern: /^1[3-9]\d{9}$/,
      message: "请输入有效的手机号码",
      trigger: "blur",
    },
  ],
  password: [
    { required: true, message: "请设置密码", trigger: "blur" },
    { min: 6, message: "密码长度不能小于 6 位", trigger: "blur" },
  ],
  confirmPassword: [
    { required: true, validator: validateConfirmPassword, trigger: "blur" },
  ],
};

const handleRegister = () => {
  formRef.value.validate(async (valid: boolean) => {
    if (valid) {
      isLoading.value = true;
      try {
        // 向 Flask 后端发送真实的注册请求，包含 role 字段
        await axios.post("http://localhost:8000/api/register/", {
          username: registerForm.username,
          phone: registerForm.phone,
          password: registerForm.password,
          role: registerForm.role, // 将用户选中的身份传递给后端
        });

        ElMessage.success("注册成功！即将为您跳转到登录页面...");

        // 延迟跳转，让用户看清成功提示
        setTimeout(() => {
          router.push("/login");
        }, 1500);
      } catch (error: any) {
        // 捕获后端的 409 或 400 报错并展示
        if (error.response) {
          ElMessage.error(
            error.response.data.message || "注册失败，请检查填写内容",
          );
        } else {
          ElMessage.error("网络异常或服务器未响应，请稍后再试");
        }
      } finally {
        isLoading.value = false;
      }
    }
  });
};

const goToLogin = () => {
  router.push("/login"); // 假设您的登录页路由是 /login，可根据实际情况修改
};
</script>

<style scoped>
.register-container {
  position: relative;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  /* 保持一致的高质量航空背景 */
  background-image: url("https://images.unsplash.com/photo-1436491865332-7a61a109cc05?q=80&w=1920&auto=format&fit=crop");
  background-size: cover;
  background-position: center;
  overflow: hidden;
}

.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(15, 32, 55, 0.4);
  z-index: 1;
}

.register-card {
  position: relative;
  z-index: 2;
  width: 440px;
  border: none;
  border-radius: 16px;
  background: rgba(255, 255, 255, 0.85);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  box-shadow: 0 12px 40px rgba(0, 0, 0, 0.2);
  animation: slideUpFade 0.6s ease-out;
}

.card-header {
  text-align: center;
  padding: 10px 0 0;
}

.plane-icon {
  width: 42px;
  height: 42px;
  color: #1890ff;
  margin-bottom: 10px;
  animation: float 3s ease-in-out infinite;
}

.card-header h2 {
  margin: 0 0 8px;
  color: #1e3a8a;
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

/* 角色选择框居中样式 */
.role-group {
  width: 100%;
  display: flex;
  justify-content: center;
  margin-top: -5px;
}

.form-actions {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin-top: 10px;
}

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

.action-links {
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 14px;
}

.text-muted {
  color: #64748b;
  margin-right: 4px;
}

:deep(.el-input__wrapper) {
  border-radius: 8px;
  box-shadow: 0 0 0 1px #e2e8f0 inset;
}
:deep(.el-input__wrapper.is-focus) {
  box-shadow: 0 0 0 1px #1890ff inset;
}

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
