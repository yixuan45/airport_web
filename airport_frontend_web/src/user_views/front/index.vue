<template>
  <div class="page-container">
    <nav class="navbar">
      <div class="nav-left">
        <div class="logo">AeroTicket</div>
        <div class="nav-links">
          <a href="#">首页</a>
          <a href="#" class="active">机票</a>
          <a href="#">酒店</a>
          <a href="#">动态</a>
        </div>
      </div>
      <div class="nav-right">
        <span>当前用户：普通旅客</span>
        <el-button color="#ffffff" plain round size="small" @click="logout"
          >退出登录</el-button
        >
      </div>
    </nav>

    <div class="hero-section">
      <div class="hero-content">
        <h1 class="hero-title">查找特惠机票</h1>
        <p class="hero-subtitle">下一趟旅程，从这里出发</p>

        <div class="search-card">
          <div class="trip-type-selector">
            <el-radio-group v-model="searchForm.tripType">
              <el-radio label="round">往返</el-radio>
              <el-radio label="single">单程</el-radio>
              <el-radio label="multi">多程</el-radio>
            </el-radio-group>
            <el-checkbox
              v-model="searchForm.directFlight"
              class="direct-flight-checkbox"
              >仅看直飞</el-checkbox
            >
          </div>

          <div class="search-form-row">
            <div class="city-input-group">
              <el-input
                v-model="searchForm.departure"
                placeholder="出发地"
                clearable
              ></el-input>
              <div class="swap-btn" @click="swapCities">
                <el-icon :size="18" color="#409eff"><Switch /></el-icon>
              </div>
              <el-input
                v-model="searchForm.destination"
                placeholder="目的地"
                clearable
              ></el-input>
            </div>

            <div class="date-picker-group">
              <el-date-picker
                v-model="searchForm.dateRange"
                type="daterange"
                range-separator="—"
                start-placeholder="出发日期"
                end-placeholder="返回日期"
                format="YYYY-MM-DD"
                style="width: 100%"
              ></el-date-picker>
            </div>

            <div class="passenger-group">
              <el-select
                v-model="searchForm.passengerCabin"
                placeholder="成人1名 · 经济舱"
                style="width: 100%"
              >
                <el-option label="成人1名 · 经济舱" value="1_eco"></el-option>
                <el-option label="成人2名 · 经济舱" value="2_eco"></el-option>
                <el-option label="成人1名 · 商务舱" value="1_biz"></el-option>
              </el-select>
            </div>

            <div class="search-btn-group">
              <el-button
                type="primary"
                class="submit-btn"
                @click="handleSearch"
              >
                <el-icon class="mr-1"><Search /></el-icon> 搜索
              </el-button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="recommendation-section">
      <h2 class="section-title">热门航线推荐</h2>
      <div class="card-grid">
        <div v-for="i in 4" :key="i" class="flight-card">
          <img
            :src="`https://images.unsplash.com/photo-1548983965-4d6c0b370192?q=80&w=600&auto=format&fit=crop&sig=${i}`"
            alt="City"
            class="card-img"
          />
          <div class="card-info">
            <div class="card-header">
              <span class="route">北京 ⇌ 上海</span>
              <span class="price"
                >¥580<span class="price-suffix">起</span></span
              >
            </div>
            <p class="date-info">5月1日 出发</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { reactive } from "vue";
import { useRouter } from "vue-router";
import { ElMessage } from "element-plus";
import { Switch, Search } from "@element-plus/icons-vue";

const router = useRouter();

// 表单数据
const searchForm = reactive({
  tripType: "round",
  directFlight: false,
  departure: "北京 (BJS)",
  destination: "上海 (SHA)",
  dateRange: "",
  passengerCabin: "1_eco",
});

// 城市互换逻辑
const swapCities = () => {
  const temp = searchForm.departure;
  searchForm.departure = searchForm.destination;
  searchForm.destination = temp;
};

// 搜索逻辑
const handleSearch = () => {
  if (!searchForm.departure || !searchForm.destination) {
    ElMessage.warning("请填写出发地和目的地");
    return;
  }
  ElMessage.success(
    `正在搜索从 ${searchForm.departure} 到 ${searchForm.destination} 的航班...`,
  );
};

// 退出逻辑
const logout = () => {
  ElMessage.success("已退出登录");
  router.push("/login");
};
</script>

<style scoped>
/* 页面基础 */
.page-container {
  min-height: 100vh;
  background-color: #f3f4f6;
  font-family:
    -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue",
    Arial, sans-serif;
  margin: 0;
  padding: 0;
}

/* 导航栏 */
.navbar {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  box-sizing: border-box;
  color: white;
  z-index: 10;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 1.2rem 3rem;
  background: transparent;
}
.nav-left {
  display: flex;
  align-items: center;
  gap: 3rem;
}
.logo {
  font-size: 1.5rem;
  font-weight: bold;
  letter-spacing: 0.05em;
}
.nav-links {
  display: flex;
  gap: 2rem;
  font-weight: 500;
}
.nav-links a {
  color: white;
  text-decoration: none;
  font-size: 1rem;
}
.nav-links a:hover {
  color: #bfdbfe;
}
.nav-links a.active {
  border-bottom: 2px solid white;
  padding-bottom: 4px;
}
.nav-right {
  display: flex;
  align-items: center;
  gap: 1rem;
  font-size: 0.9rem;
}

/* 头图区域 */
.hero-section {
  background-image:
    linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.2)),
    url("https://images.unsplash.com/photo-1436491865332-7a61a109cc05?q=80&w=2074&auto=format&fit=crop");
  background-size: cover;
  background-position: center;
  height: 500px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 0 1.5rem;
}
.hero-content {
  width: 100%;
  max-width: 1152px;
  margin-top: 4rem;
}
.hero-title {
  font-size: 2.5rem;
  color: white;
  font-weight: bold;
  margin-bottom: 0.5rem;
  margin-top: 0;
}
.hero-subtitle {
  color: white;
  font-size: 1.125rem;
  margin-bottom: 2rem;
  margin-top: 0;
}

/* 搜索面板 */
.search-card {
  background: white;
  border-radius: 8px;
  padding: 1.5rem;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}
.trip-type-selector {
  display: flex;
  align-items: center;
  gap: 1.5rem;
  margin-bottom: 1.2rem;
}
.direct-flight-checkbox {
  margin-left: auto !important;
}

/* 核心表单布局 */
.search-form-row {
  display: flex;
  gap: 1rem;
  align-items: center;
  width: 100%;
}
.city-input-group {
  display: flex;
  position: relative;
  flex: 2;
}
.date-picker-group {
  flex: 1.5;
}
.passenger-group {
  flex: 1.2;
}
.search-btn-group {
  flex: 0.8;
}

/* 城市互换按钮 */
.swap-btn {
  position: absolute;
  left: 50%;
  top: 50%;
  transform: translate(-50%, -50%);
  z-index: 10;
  background: white;
  border-radius: 50%;
  cursor: pointer;
  border: 1px solid #dcdfe6;
  width: 28px;
  height: 28px;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}
.swap-btn:hover {
  background: #f3f4f6;
}

/* 推荐航线卡片 */
.recommendation-section {
  max-width: 1152px;
  margin: 0 auto;
  padding: 3rem 1.5rem;
}
.section-title {
  font-size: 1.5rem;
  font-weight: bold;
  margin-bottom: 1.5rem;
  color: #1f2937;
  margin-top: 0;
}
.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
}
.flight-card {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  cursor: pointer;
  transition:
    transform 0.2s,
    box-shadow 0.2s;
}
.flight-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.1);
}
.card-img {
  height: 140px;
  width: 100%;
  object-fit: cover;
  display: block;
}
.card-info {
  padding: 1rem;
}
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 0.5rem;
}
.route {
  font-weight: bold;
  color: #1f2937;
}
.price {
  color: #f97316;
  font-weight: bold;
  font-size: 1.125rem;
}
.price-suffix {
  font-size: 0.75rem;
  color: #6b7280;
  font-weight: normal;
}
.date-info {
  font-size: 0.875rem;
  color: #6b7280;
  margin: 0;
}

/* Element Plus 样式覆盖 */
:deep(.el-input__wrapper) {
  height: 48px;
  border-radius: 4px;
  box-shadow: 0 0 0 1px #dcdfe6 inset !important;
}
:deep(.el-input__wrapper.is-focus) {
  box-shadow: 0 0 0 1px #409eff inset !important;
}
:deep(.submit-btn) {
  width: 100%;
  height: 48px;
  font-size: 16px;
  font-weight: bold;
  border-radius: 4px;
}
.mr-1 {
  margin-right: 4px;
}
</style>
