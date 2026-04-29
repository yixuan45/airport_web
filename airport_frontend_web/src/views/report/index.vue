<template>
  <el-card shadow="never">
    <template #header>
      <div
        style="
          display: flex;
          justify-content: space-between;
          align-items: center;
        "
      >
        <span>业务报表生成与导出</span>
        <el-button type="success" icon="Download">导出 Excel</el-button>
      </div>
    </template>

    <el-form :inline="true">
      <el-form-item label="报表类型">
        <el-select v-model="reportType" style="width: 150px">
          <el-option label="财务营收日报" value="daily" />
          <el-option label="航班运营周报" value="weekly" />
          <el-option label="订单统计月报" value="monthly" />
        </el-select>
      </el-form-item>
      <el-form-item label="时间范围">
        <el-date-picker
          type="daterange"
          range-separator="至"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary">生成报表</el-button>
      </el-form-item>
    </el-form>

    <el-table
      :data="reportData"
      border
      show-summary
      style="width: 100%; margin-top: 15px"
    >
      <el-table-column prop="date" label="统计日期" width="150" />
      <el-table-column prop="orderCount" label="新增订单数" />
      <el-table-column prop="ticketCount" label="出票数量" />
      <el-table-column prop="refundCount" label="退改签数量" />
      <el-table-column prop="revenue" label="总营收 (元)" />
    </el-table>
  </el-card>
</template>

<script setup lang="ts">
import { ref } from "vue";

const reportType = ref("daily");

const reportData = ref([
  {
    date: "2026-04-28",
    orderCount: 320,
    ticketCount: 310,
    refundCount: 15,
    revenue: 256000,
  },
  {
    date: "2026-04-29",
    orderCount: 350,
    ticketCount: 345,
    refundCount: 10,
    revenue: 289500,
  },
]);
</script>
