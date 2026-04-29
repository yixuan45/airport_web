-- 用户管理表 (ticket_user_management)
CREATE TABLE `ticket_user_management` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `phone` VARCHAR(20) NOT NULL UNIQUE COMMENT '手机号',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `password` VARCHAR(255) NOT NULL COMMENT '密码加密值',
  `role` TINYINT NOT NULL DEFAULT 4 COMMENT '角色(1:管理员, 2:航司运营, 3:票务代理, 4:普通用户)',
  `dept_id` INT DEFAULT NULL COMMENT '所属部门ID',
  `status` TINYINT DEFAULT 1 COMMENT '账号状态(1:正常, 0:禁用)',
  `register_time` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  `last_login_time` TIMESTAMP NULL DEFAULT NULL COMMENT '最后登录时间',
  FOREIGN KEY (`dept_id`) REFERENCES `system_departments`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户管理表';