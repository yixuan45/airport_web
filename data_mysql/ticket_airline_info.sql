-- 航司信息表 (ticket_airline_info)
CREATE TABLE `ticket_airline_info` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '航司ID',
  `airline_name` VARCHAR(100) NOT NULL COMMENT '航司名称',
  `airline_code` CHAR(2) NOT NULL UNIQUE COMMENT '航司二字码',
  `airline_type` VARCHAR(50) DEFAULT NULL COMMENT '航司类型',
  `status` TINYINT DEFAULT 1 COMMENT '运营状态(1:正常, 0:停运)',
  `contact` VARCHAR(50) DEFAULT NULL COMMENT '联系方式',
  `address` VARCHAR(255) DEFAULT NULL COMMENT '地址'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='航司信息表';