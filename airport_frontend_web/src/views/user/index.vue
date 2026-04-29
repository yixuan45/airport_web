<template>
  <el-card shadow="never">
    <div style="margin-bottom: 20px">
      <el-button type="primary" icon="Plus">添加系统用户</el-button>
    </div>
    <el-table :data="userData" border style="width: 100%">
      <el-table-column prop="id" label="用户ID" width="80" />
      <el-table-column prop="username" label="用户名" width="120" />
      <el-table-column prop="role" label="角色权限" width="150">
        <template #default="{ row }">
          <el-tag :type="row.role === '系统管理员' ? 'danger' : 'success'">{{
            row.role
          }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="department" label="所属部门" />
      <el-table-column prop="lastLogin" label="最后登录时间" width="180" />
      <el-table-column prop="status" label="账号状态" width="100">
        <template #default="{ row }">
          <el-switch
            v-model="row.status"
            active-value="正常"
            inactive-value="停用"
          />
        </template>
      </el-table-column>
      <el-table-column label="操作" width="150">
        <template #default>
          <el-button size="small" type="primary" link>权限配置</el-button>
          <el-button size="small" type="danger" link>重置密码</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup lang="ts">
import { ref } from "vue";

const userData = ref([
  {
    id: 1,
    username: "admin",
    role: "系统管理员",
    department: "信息技术部",
    lastLogin: "2026-05-01 08:00:00",
    status: "正常",
  },
  {
    id: 2,
    username: "operator1",
    role: "航司运营人员",
    department: "票务运营部",
    lastLogin: "2026-04-30 15:22:10",
    status: "正常",
  },
  {
    id: 3,
    username: "agent_lee",
    role: "票务代理人员",
    department: "分销渠道组",
    lastLogin: "2026-04-29 11:10:05",
    status: "停用",
  },
]);
</script>
