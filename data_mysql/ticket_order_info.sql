-- 订单信息表 (ticket_order_info)
CREATE TABLE `ticket_order_info` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '订单ID',
  `order_no` VARCHAR(50) NOT NULL UNIQUE COMMENT '订单编号',
  `user_id` INT NOT NULL COMMENT '关联用户ID',
  `flight_id` INT NOT NULL COMMENT '关联航班ID',
  `product_id` INT NOT NULL COMMENT '关联机票产品ID',
  `total_amount` DECIMAL(10, 2) NOT NULL COMMENT '订单总金额',
  `payment_status` TINYINT DEFAULT 0 COMMENT '支付状态(0:待支付, 1:已支付, 2:已退款)',
  `order_status` TINYINT DEFAULT 0 COMMENT '订单状态(0:待支付, 1:已支付待出票, 2:已出票, 3:已完成, 4:已取消)',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `expire_time` TIMESTAMP NULL DEFAULT NULL COMMENT '支付超时时间',
  `ticket_issue_time` TIMESTAMP NULL DEFAULT NULL COMMENT '出票时间',
  `remark` TEXT COMMENT '备注信息',
  FOREIGN KEY (`user_id`) REFERENCES `ticket_user_management`(`id`),
  FOREIGN KEY (`flight_id`) REFERENCES `ticket_flight_information`(`id`),
  FOREIGN KEY (`product_id`) REFERENCES `ticket_product_info`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单信息表';