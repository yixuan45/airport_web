-- 权限表 (system_permission)
CREATE TABLE `system_permission` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '权限ID',
  `perm_name` VARCHAR(50) NOT NULL COMMENT '权限名称',
  `perm_code` VARCHAR(50) NOT NULL UNIQUE COMMENT '权限代码(如: edit, delete)',
  `description` VARCHAR(255) DEFAULT NULL COMMENT '权限描述'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='权限表';