-- 航班信息表 (ticket_flight_information)
CREATE TABLE `ticket_flight_information` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '航班ID',
  `flight_number` VARCHAR(20) NOT NULL COMMENT '航班号',
  `airline_id` INT NOT NULL COMMENT '关联航司ID',
  `dep_airport` VARCHAR(100) NOT NULL COMMENT '起飞机场',
  `arr_airport` VARCHAR(100) NOT NULL COMMENT '降落机场',
  `dep_time` DATETIME NOT NULL COMMENT '起飞时间',
  `arr_time` DATETIME NOT NULL COMMENT '到达时间',
  `distance` INT DEFAULT NULL COMMENT '航段里程(km)',
  `aircraft_type` VARCHAR(50) DEFAULT NULL COMMENT '机型',
  `total_seats` INT NOT NULL COMMENT '总座位数',
  `status` TINYINT DEFAULT 1 COMMENT '航班状态(1:计划, 2:起飞, 3:到达, 4:延误, 5:取消)',
  `flight_date` DATE NOT NULL COMMENT '执行日期',
  FOREIGN KEY (`airline_id`) REFERENCES `ticket_airline_info`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='航班信息表';