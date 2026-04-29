-- 部门表 (system_departments)
CREATE TABLE `system_departments` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '部门ID',
  `dept_name` VARCHAR(50) NOT NULL COMMENT '部门名称',
  `description` VARCHAR(255) DEFAULT NULL COMMENT '部门职能描述',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='部门表';