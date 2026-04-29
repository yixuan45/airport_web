-- 退改签申请表 (ticket_refund_apply)
CREATE TABLE `ticket_refund_apply` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '申请ID',
  `order_id` INT NOT NULL COMMENT '关联订单ID',
  `apply_type` TINYINT NOT NULL COMMENT '申请类型(1:退票, 2:改签)',
  `reason` VARCHAR(255) NOT NULL COMMENT '申请原因',
  `apply_amount` DECIMAL(10, 2) DEFAULT 0.00 COMMENT '申请金额',
  `audit_status` TINYINT DEFAULT 0 COMMENT '审核状态(0:待审核, 1:通过, 2:拒绝)',
  `processor_id` INT DEFAULT NULL COMMENT '处理人ID',
  `process_time` TIMESTAMP NULL DEFAULT NULL COMMENT '处理时间',
  `process_result` TEXT COMMENT '处理结果说明',
  `refund_amount` DECIMAL(10, 2) DEFAULT 0.00 COMMENT '实际退款金额',
  FOREIGN KEY (`order_id`) REFERENCES `ticket_order_info`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`processor_id`) REFERENCES `ticket_user_management`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='退改签申请表';