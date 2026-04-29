<template>
  <el-card shadow="never">
    <el-tabs v-model="activeTab">
      <el-tab-pane label="全部订单" name="all"></el-tab-pane>
      <el-tab-pane label="待支付" name="unpaid"></el-tab-pane>
      <el-tab-pane label="已出票" name="ticketed"></el-tab-pane>
      <el-tab-pane label="退改签处理" name="refund"></el-tab-pane>
    </el-tabs>

    <el-table :data="orderData" border style="width: 100%; margin-top: 15px">
      <el-table-column prop="orderNo" label="订单编号" width="180" />
      <el-table-column prop="user" label="预订用户" width="120" />
      <el-table-column prop="flight" label="关联航班" width="120" />
      <el-table-column prop="amount" label="订单金额" width="100">
        <template #default="{ row }">¥{{ row.amount }}</template>
      </el-table-column>
      <el-table-column prop="createTime" label="创建时间" width="160" />
      <el-table-column prop="status" label="订单状态" width="120">
        <template #default="{ row }">
          <el-tag :type="getStatusType(row.status)">{{ row.status }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" min-width="150">
        <template #default="{ row }">
          <el-button size="small" link type="primary">详情</el-button>
          <el-button
            v-if="row.status === '退款审核中'"
            size="small"
            link
            type="warning"
            >审核退款</el-button
          >
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup lang="ts">
import { ref } from "vue";

const activeTab = ref("all");

const orderData = ref([
  {
    orderNo: "ORD20260501001",
    user: "张三",
    flight: "MU5511",
    amount: 850,
    createTime: "2026-05-01 09:12",
    status: "已出票",
  },
  {
    orderNo: "ORD20260501002",
    user: "李四",
    flight: "CZ3099",
    amount: 1200,
    createTime: "2026-05-01 10:05",
    status: "待支付",
  },
  {
    orderNo: "ORD20260501003",
    user: "王五",
    flight: "CA1831",
    amount: 950,
    createTime: "2026-05-01 11:30",
    status: "退款审核中",
  },
]);

const getStatusType = (status: string) => {
  const map: Record<string, string> = {
    已出票: "success",
    待支付: "info",
    退款审核中: "warning",
  };
  return map[status] || "info";
};
</script>
