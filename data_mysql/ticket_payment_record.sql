-- 支付记录表 (ticket_payment_record)
CREATE TABLE `ticket_payment_record` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '支付流水ID',
  `order_id` INT NOT NULL COMMENT '关联订单ID',
  `transaction_no` VARCHAR(100) UNIQUE COMMENT '第三方支付流水号',
  `pay_method` VARCHAR(50) COMMENT '支付方式(如: 微信, 支付宝, 信用卡)',
  `amount` DECIMAL(10, 2) NOT NULL COMMENT '支付金额',
  `status` TINYINT DEFAULT 0 COMMENT '支付状态(0:处理中, 1:成功, 2:失败)',
  `pay_time` TIMESTAMP NULL DEFAULT NULL COMMENT '支付时间',
  `callback_info` TEXT COMMENT '回调信息',
  FOREIGN KEY (`order_id`) REFERENCES `ticket_order_info`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付记录表';