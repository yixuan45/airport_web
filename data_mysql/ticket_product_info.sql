-- 机票产品表 (ticket_product_info)
CREATE TABLE `ticket_product_info` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '产品ID',
  `flight_id` INT NOT NULL COMMENT '关联航班ID',
  `airline_id` INT NOT NULL COMMENT '所属航司ID',
  `cabin_class` VARCHAR(20) NOT NULL COMMENT '舱位等级(如: 经济舱, 商务舱)',
  `price` DECIMAL(10, 2) NOT NULL COMMENT '票面价格',
  `fuel_surcharge` DECIMAL(10, 2) DEFAULT 0.00 COMMENT '燃油附加费',
  `refund_rule` TEXT COMMENT '退改签规则',
  `remain_seats` INT NOT NULL COMMENT '剩余座位数',
  `status` TINYINT DEFAULT 1 COMMENT '销售状态(1:在售, 0:停售)',
  `param1` VARCHAR(255) DEFAULT NULL COMMENT '预留扩展字段1',
  `param2` VARCHAR(255) DEFAULT NULL COMMENT '预留扩展字段2',
  `param3` VARCHAR(255) DEFAULT NULL COMMENT '预留扩展字段3',
  `param4` VARCHAR(255) DEFAULT NULL COMMENT '预留扩展字段4',
  `param5` VARCHAR(255) DEFAULT NULL COMMENT '预留扩展字段5',
  `param6` VARCHAR(255) DEFAULT NULL COMMENT '预留扩展字段6',
  FOREIGN KEY (`flight_id`) REFERENCES `ticket_flight_information`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`airline_id`) REFERENCES `ticket_airline_info`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='机票产品表';