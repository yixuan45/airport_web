<template>
  <div>
    <el-row :gutter="20">
      <el-col :span="6">
        <el-card shadow="hover" class="data-card">
          <div class="title">今日新增订单</div>
          <div class="value">1,245</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover" class="data-card">
          <div class="title">航班延误预警</div>
          <div class="value text-danger">12</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover" class="data-card">
          <div class="title">异常订单识别</div>
          <div class="value text-warning">3</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover" class="data-card">
          <div class="title">系统访问量</div>
          <div class="value">8,932</div>
        </el-card>
      </el-col>
    </el-row>

    <el-card shadow="never" style="margin-top: 20px">
      <template #header>
        <div style="font-weight: bold">
          热门航线机票价格时序预测 (基于循环神经网络模型)
        </div>
      </template>
      <div ref="chartRef" style="height: 400px; width: 100%"></div>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";
import * as echarts from "echarts";

const chartRef = ref<HTMLElement | null>(null);

onMounted(() => {
  if (chartRef.value) {
    const myChart = echarts.init(chartRef.value);
    const option = {
      tooltip: { trigger: "axis" },
      legend: { data: ["实际价格", "模型预测价格", "预警阈值"] },
      xAxis: {
        type: "category",
        data: [
          "1天前",
          "2天前",
          "3天前",
          "4天前",
          "5天前",
          "未来1天",
          "未来2天",
        ],
      },
      yAxis: { type: "value", name: "价格 (元)" },
      series: [
        {
          name: "实际价格",
          type: "line",
          data: [800, 850, 920, 1100, 1050, null, null],
          smooth: true,
        },
        {
          name: "模型预测价格",
          type: "line",
          data: [null, null, null, null, 1050, 1300, 1500],
          lineStyle: { type: "dashed" },
          itemStyle: { color: "#E6A23C" },
          smooth: true,
        },
        {
          name: "预警阈值",
          type: "line",
          data: [1400, 1400, 1400, 1400, 1400, 1400, 1400],
          lineStyle: { color: "#F56C6C", type: "dotted" },
        },
      ],
    };
    myChart.setOption(option);
    window.addEventListener("resize", () => myChart.resize());
  }
});
</script>

<style scoped>
.data-card {
  text-align: center;
  padding: 10px 0;
}
.title {
  font-size: 14px;
  color: #909399;
  margin-bottom: 10px;
}
.value {
  font-size: 28px;
  font-weight: bold;
  color: #303133;
}
.text-danger {
  color: #f56c6c;
}
.text-warning {
  color: #e6a23c;
}
</style>
