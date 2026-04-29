<template>
  <el-card shadow="never">
    <div class="toolbar">
      <el-form :inline="true">
        <el-form-item label="航班号">
          <el-input v-model="searchForm.flightNo" placeholder="请输入航班号" />
        </el-form-item>
        <el-form-item label="航司">
          <el-select
            v-model="searchForm.airline"
            placeholder="选择航司"
            style="width: 150px"
          >
            <el-option label="全部" value="" />
            <el-option label="东方航空" value="mu" />
            <el-option label="南方航空" value="cz" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="Search">查询</el-button>
          <el-button type="success" icon="Plus">新增航班</el-button>
          <el-button type="warning" icon="Upload">批量导入</el-button>
        </el-form-item>
      </el-form>
    </div>

    <el-table :data="tableData" border style="width: 100%">
      <el-table-column prop="flightNo" label="航班号" width="100" />
      <el-table-column prop="airline" label="所属航司" width="120" />
      <el-table-column prop="departure" label="起飞机场" />
      <el-table-column prop="arrival" label="降落机场" />
      <el-table-column prop="depTime" label="起飞时间" width="160" />
      <el-table-column prop="price" label="基础票价" width="100">
        <template #default="{ row }">¥{{ row.price }}</template>
      </el-table-column>
      <el-table-column prop="status" label="航班状态" width="100">
        <template #default="{ row }">
          <el-tag :type="row.status === '正常' ? 'success' : 'danger'">{{
            row.status
          }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="180" fixed="right">
        <template #default>
          <el-button size="small" type="primary" link>编辑</el-button>
          <el-button size="small" type="primary" link>排班</el-button>
          <el-button size="small" type="danger" link>删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <div style="margin-top: 20px; display: flex; justify-content: flex-end">
      <el-pagination background layout="prev, pager, next" :total="50" />
    </div>
  </el-card>
</template>

<script setup lang="ts">
import { reactive, ref } from "vue";

const searchForm = reactive({ flightNo: "", airline: "" });

const tableData = ref([
  {
    flightNo: "MU5511",
    airline: "东方航空",
    departure: "上海虹桥(SHA)",
    arrival: "北京大兴(PKX)",
    depTime: "2026-05-01 08:30",
    price: 850,
    status: "正常",
  },
  {
    flightNo: "CZ3099",
    airline: "南方航空",
    departure: "广州白云(CAN)",
    arrival: "北京首都(PEK)",
    depTime: "2026-05-01 10:15",
    price: 1200,
    status: "正常",
  },
  {
    flightNo: "CA1831",
    airline: "中国国航",
    departure: "北京首都(PEK)",
    arrival: "上海浦东(PVG)",
    depTime: "2026-05-01 14:00",
    price: 950,
    status: "延误",
  },
]);
</script>
