

DROP TABLE IF EXISTS `t_cross_cycle`;
CREATE TABLE `t_cross_cycle` (
                                 `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                 `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                                 `start_time` varchar(20) NOT NULL COMMENT '周期开始时间',
                                 `last_cycle_len` int NOT NULL COMMENT '上周期时长（秒）',
                                 `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                 `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                 PRIMARY KEY (`id`),
                                 KEY `idx_cross_id` (`cross_id`),
                                 CONSTRAINT `t_cross_cycle_chk_1` CHECK ((`last_cycle_len` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=7619 DEFAULT CHARSET=utf8mb3 COMMENT='路口周期表，记录各路口的信号周期信息';


ALTER TABLE t_cross
    ADD `signal_system_cross_code` VARCHAR ( 100 ) DEFAULT NULL COMMENT '信控系统路口编号',
    ADD `own_region_id` bigint DEFAULT NULL COMMENT '所属区域ID',
    ADD `own_region_name` VARCHAR ( 100 ) DEFAULT NULL COMMENT '所属区域名称',
    ADD `own_sub_region_name` VARCHAR ( 100 ) DEFAULT NULL COMMENT '所属子区名称';

ALTER TABLE  `t_cross`
    ADD COLUMN `altitude` varchar(9) NULL COMMENT '海拔高度，单位米' AFTER `latitude`,
    ADD COLUMN `crossing_grade` int(0) NULL COMMENT '路口等级ID  11 一级 12 二级 13 三级 21 四级 22 五级 31 六级 99 其他' AFTER `crossing_feature_id`,
    ADD COLUMN `green_conflict_matrix` varchar(255) NULL COMMENT '绿冲突矩阵' AFTER `phase_diff_type`;


DROP TABLE IF EXISTS `t_cross_state`;
CREATE TABLE `t_cross_state` (
                                 `id` int NOT NULL AUTO_INCREMENT,
                                 `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                                 `status` int NOT NULL COMMENT '路口状态: 1 Online(在线), 2 Offline(脱机，离线), 3 Error(异常故障)',
                                 `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '状态更新时间',
                                 `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                 `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                 PRIMARY KEY (`id`),
                                 KEY `idx_cross_id` (`cross_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4818 DEFAULT CHARSET=utf8mb3 COMMENT='路口状态表，记录路口的实时状态';

DROP TABLE IF EXISTS `t_cross_traffic_data`;
CREATE TABLE `t_cross_traffic_data` (
                                        `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                        `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                                        `end_time` varchar(20) NOT NULL COMMENT '统计截止时间',
                                        `time_interval` int NOT NULL COMMENT '时间间隔(秒)',
                                        `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                        PRIMARY KEY (`id`),
                                        KEY `idx_cross_id` (`cross_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb3 COMMENT='路口交通流数据表，存储每个路口的交通统计信息';


ALTER TABLE t_dispatch_plan
    ADD `dispatch_plan_name` VARCHAR ( 50 ) DEFAULT NULL COMMENT '调度计划名称';
ALTER TABLE t_day_plan
    ADD `day_plan_name` VARCHAR ( 50 ) DEFAULT NULL COMMENT '调度计划名称';


DROP TABLE IF EXISTS `t_detector`;
CREATE TABLE `t_detector` (
                              `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                              `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                              `detector_no` int NOT NULL COMMENT '检测器序号',
                              `type` tinyint NOT NULL COMMENT '检测器类型: 1(线圈), 2(视频), 3(地磁), 4(微波), 5(RFID), 6(雷视一体), 9(其他)',
                              `position` tinyint NOT NULL COMMENT '检测位置: 1(进口), 2(出口), 9(其他)',
                              `target` varchar(24) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '检测对象 1:机动车 2:非机动车 3:行人',
                              `target_agreement` char(3) DEFAULT NULL COMMENT '检测对象协议同步使用字段 (机动车/非机动车/行人): 例如 110(机动车+非机动车)',
                              `distance` int NOT NULL COMMENT '距停车线距离(厘米)',
                              `lane_code` varchar(255) DEFAULT NULL COMMENT '检测车道序号',
                              `pedestrian_lane_code` varchar(255) DEFAULT NULL COMMENT '检测车道序号',
                              `req_mandatory_stage` varchar(64) DEFAULT NULL COMMENT '强制有请求时段',
                              `no_req_mandatory_stage` varchar(64) DEFAULT NULL COMMENT '强制无请求时段',
                              `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                              `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                              PRIMARY KEY (`id`),
                              KEY `idx_cross_id` (`cross_id`),
                              KEY `idx_detector_no` (`detector_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb3 COMMENT='检测器参数表，存储各路口检测器的配置';


ALTER TABLE t_flow_direction_lane
    ADD `lamp_group_code` VARCHAR ( 100 ) DEFAULT NULL COMMENT '关联信号灯组编号';

DROP TABLE IF EXISTS `t_lamp_group`;
CREATE TABLE `t_lamp_group` (
                                `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                                `flow_direction_code` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '所属信号组',
                                `lamp_group_no` int NOT NULL COMMENT '信号灯组编号',
                                `direction` int NOT NULL COMMENT '控制方向枚举值',
                                `type` int NOT NULL COMMENT '灯组类型枚举值',
                                `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                PRIMARY KEY (`id`),
                                KEY `idx_cross_id` (`cross_id`) USING BTREE,
                                KEY `idx_flow_id` (`flow_direction_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3 COMMENT='信号灯组参数表，存储各路口的信号灯组配置';


ALTER TABLE `t_lane_flow_direction`
    ADD COLUMN `green_flash_len` int(0) NULL COMMENT '绿闪时长' AFTER `max_green`;


ALTER TABLE `t_lane`
    ADD COLUMN `waiting_area` int(0) NULL COMMENT '0 无待行区 1 有待行区' AFTER `bus_lane`,
    ADD COLUMN `azimuth` int(0) NULL COMMENT '以地理正北方向为起点顺时针旋转到进口行驶方向所旋转的角度，单位为度（°），取值 0～359' AFTER `waiting_area`,
    ADD COLUMN `var_movement_list` varchar(60) NULL COMMENT '如果非空（适用可变车道），则包含至少两个转向, 转向之间,分隔' AFTER `azimuth`,
    ADD COLUMN `lane_function` int DEFAULT NULL COMMENT '车道功能',
    ADD COLUMN `detector_no` int(0) NULL COMMENT '关联检测器序号';


ALTER TABLE `t_lane`
    ADD INDEX `idx_detector_no`(`detector_no`);

DROP TABLE IF EXISTS `t_lane_stage_traffic_data`;
CREATE TABLE `t_lane_stage_traffic_data` (
                                             `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                             `stage_traffic_id` int NOT NULL COMMENT '关联阶段交通流数据ID',
                                             `lane_code` int NOT NULL COMMENT '车道序号',
                                             `vehicle_num` int NOT NULL COMMENT '过车数量(辆)',
                                             `pcu` decimal(5,2) NOT NULL COMMENT '小客车当量(pcu/h)',
                                             `head_time` decimal(5,2) NOT NULL COMMENT '平均车头时距(s/辆)',
                                             `saturation` decimal(5,2) NOT NULL COMMENT '饱和度(%)，取值0~100',
                                             `queue_length` decimal(5,2) NOT NULL COMMENT '阶段结束时排队长度(米)',
                                             `occupancy` decimal(5,2) NOT NULL COMMENT '占有率(%)，取值0~100',
                                             `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                             `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                             PRIMARY KEY (`id`),
                                             KEY `idx_traffic_id` (`stage_traffic_id`),
                                             KEY `idx_lane_code` (`lane_code`)
) ENGINE=InnoDB AUTO_INCREMENT=9729 DEFAULT CHARSET=utf8mb3 COMMENT='车道阶段交通流数据表，存储各车道的阶段流量数据';


ALTER TABLE `t_phase`
    ADD COLUMN `attribute` int(0) NULL COMMENT '阶段特征: 0(一般), 1(感应)';

DROP TABLE IF EXISTS `t_region`;
CREATE TABLE `t_region` (
                            `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                            `admin_region_id` int DEFAULT NULL COMMENT '行政区id',
                            `region_id` varchar(16) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '区域编号，取值6位行政区划代码+3位数字',
                            `region_name` varchar(50) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '区域名称',
                            `min_period` int DEFAULT NULL COMMENT '最小周期',
                            `max_period` int DEFAULT NULL COMMENT '最大周期',
                            `init_period` int DEFAULT NULL COMMENT '初始周期',
                            `own_service` bigint DEFAULT NULL COMMENT '所属系统',
                            `area_region_id` bigint DEFAULT NULL COMMENT '信号控制系统区域编号',
                            `area_region_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号控制系统区域名称',
                            `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                            `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='区域';


DROP TABLE IF EXISTS `t_region_relative`;
CREATE TABLE `t_region_relative` (
                                     `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                     `region_id` bigint DEFAULT NULL COMMENT '区域id',
                                     `type` int DEFAULT NULL COMMENT '类型 1:区域 2:子区 3:线路 4:路口 5:信号机设备',
                                     `relative_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '对应id',
                                     `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                     PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3;

DROP TABLE IF EXISTS `t_route`;
CREATE TABLE `t_route` (
                           `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                           `route_id` varchar(16) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '线路编号，取值6位行政区划代码+5位数字',
                           `route_name` varchar(50) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '线路名称',
                           `type` int DEFAULT NULL COMMENT '线路类型 1:协调干线;2:公交优先线路;3:特勤线路;4:有轨电车线路;5:快速路(沿线匝道路口);9:其他',
                           `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                           `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                           PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='线路';

DROP TABLE IF EXISTS `t_route_ctrl_info`;
CREATE TABLE `t_route_ctrl_info` (
                                     `id` int NOT NULL AUTO_INCREMENT,
                                     `route_id` varchar(50) NOT NULL COMMENT '线路编号',
                                     `ctrl_mode` varchar(20) NOT NULL COMMENT '干线控制方式: 00(未进行协调), 11(固定方案协调), 12(自适应协调)',
                                     `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                     `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     PRIMARY KEY (`id`),
                                     KEY `idx_route_id` (`route_id`)
) ENGINE=InnoDB AUTO_INCREMENT=179223 DEFAULT CHARSET=utf8mb3 COMMENT='干线控制方式表，存储干线的协调控制模式';


DROP TABLE IF EXISTS `t_route_relative`;
CREATE TABLE `t_route_relative` (
                                    `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                    `route_id` varchar(16) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '线路编号，取值6位行政区划代码+5位数字',
                                    `type` int DEFAULT NULL COMMENT '类型 2:子区 4:路口',
                                    `relative_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '相应id',
                                    `distance` decimal(20,2) DEFAULT NULL COMMENT '距离',
                                    `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='线路路口';

DROP TABLE IF EXISTS `t_route_section_speed`;
CREATE TABLE `t_route_section_speed` (
                                         `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                         `route_id` varchar(50) NOT NULL COMMENT '线路编号',
                                         `up_cross_id` varchar(50) NOT NULL COMMENT '上游路口编号',
                                         `down_cross_id` varchar(50) NOT NULL COMMENT '下游路口编号',
                                         `recommend_speed` decimal(5,2) NOT NULL COMMENT '推荐车速(km/h)',
                                         `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                         `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                         PRIMARY KEY (`id`),
                                         KEY `idx_route_id` (`route_id`)
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb3 COMMENT='干线路段推荐车速表，记录不同路段的推荐车速';


DROP TABLE IF EXISTS `t_signal_controller_door_status`;
CREATE TABLE `t_signal_controller_door_status` (
                                                   `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                                   `signal_code` varchar(50) NOT NULL COMMENT '信号机设备编号',
                                                   `time` datetime NOT NULL COMMENT '状态更新时间',
                                                   `door_no` tinyint NOT NULL COMMENT '机柜门序号，取值1~20',
                                                   `door_name` varchar(50) NOT NULL COMMENT '机柜门名称，最大长度50',
                                                   `door_status` tinyint NOT NULL COMMENT '机柜门当前状态: 0(关闭), 1(打开), 9(未知)',
                                                   `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                                   `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                                   PRIMARY KEY (`id`),
                                                   KEY `idx_code` (`signal_code`)
) ENGINE=InnoDB AUTO_INCREMENT=9855 DEFAULT CHARSET=utf8mb3 COMMENT='信号机柜门状态表，记录信号机的机柜门开启/关闭情况';


ALTER TABLE `t_signal_machine`
    ADD COLUMN   `has_door_status` int DEFAULT NULL COMMENT '是否有柜门状态检测 0 无 1 有',
    ADD COLUMN   `identity_code` varchar(16)  DEFAULT NULL COMMENT '识别码',
    ADD COLUMN   `comm_mode` int DEFAULT NULL COMMENT '10：以太网；11：TCP Client；12：TCP Server；13：UDP；20：串口；99：其他';


DROP TABLE IF EXISTS `t_stage_time_adjust`;
CREATE TABLE `t_stage_time_adjust` (
                                       `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                       `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口编号',
                                       `scheme_code` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '方案编号',
                                       `phase_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '相位编号',
                                       `flow_direction_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '车道流向编码(信号组序号)',
                                       `oper` int DEFAULT NULL COMMENT '类型 1:迟开 2:早闭',
                                       `len` int DEFAULT NULL COMMENT '调整时长 单位秒',
                                       `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                       PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='配时方案迟开早闭配置信息';

DROP TABLE IF EXISTS `t_stage_traffic_data`;
CREATE TABLE `t_stage_traffic_data` (
                                        `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                        `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                                        `stage_no` int NOT NULL COMMENT '阶段号',
                                        `start_time` varchar(20) NOT NULL COMMENT '阶段开始时间',
                                        `end_time` varchar(20) NOT NULL COMMENT '阶段结束时间',
                                        `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                        PRIMARY KEY (`id`),
                                        KEY `idx_cross_id` (`cross_id`),
                                        KEY `idx_stage_no` (`stage_no`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3 COMMENT='阶段交通流数据表，存储各路口各阶段的交通流统计信息';


DROP TABLE IF EXISTS `t_sub_region`;
CREATE TABLE `t_sub_region` (
                                `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                `sub_region_id` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '区域编号，取值6位行政区划代码+3位数字',
                                `sub_region_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '区域名称',
                                `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='区域';


DROP TABLE IF EXISTS `t_sub_region_relative`;
CREATE TABLE `t_sub_region_relative` (
                                         `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                         `sub_region_id` bigint DEFAULT NULL COMMENT '子区id',
                                         `relative_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '路口id',
                                         `key` int DEFAULT NULL COMMENT '是否是关键路口 0:否 1:是',
                                         `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                         PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3;

ALTER TABLE `t_sub_area_manage` ADD `region_id` INT DEFAULT NULL COMMENT '行政区域id',
ADD `sub_region_id` bigint DEFAULT NULL COMMENT '信号控制系统子区编号',
ADD `sub_region_name` varchar(255) DEFAULT NULL COMMENT '信号控制系统子区名称';


DROP TABLE IF EXISTS `t_sys_info`;
CREATE TABLE `t_sys_info` (
                              `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                              `sys_name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '系统名称',
                              `sys_version` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '系统版本号',
                              `supplier` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '供应商',
                              `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                              `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='系统';

DROP TABLE IF EXISTS `t_sys_info_relative`;
CREATE TABLE `t_sys_info_relative` (
                                       `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                       `sys_info_id` bigint DEFAULT NULL COMMENT '系统信息id',
                                       `type` int DEFAULT NULL COMMENT '1:区域 2:子区 3:线路 4:路口,5:信号机设备',
                                       `relative_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '对应类型id',
                                       `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                       PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb3;

DROP TABLE IF EXISTS `t_sys_state`;
CREATE TABLE `t_sys_state` (
                               `id` int NOT NULL AUTO_INCREMENT,
                               `sys_id` int DEFAULT NULL COMMENT '系统id',
                               `status` int NOT NULL COMMENT '系统运行状态: 1 Online(在线), 2 Offline(脱机，离线), 3 Error(异常故障)',
                               `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '系统当前时间',
                               `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               PRIMARY KEY (`id`),
                               KEY `idx_sys_id` (`sys_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb3 COMMENT='系统状态表，记录整个系统的运行状态';

DROP TABLE IF EXISTS `t_var_lane_status`;
CREATE TABLE `t_var_lane_status` (
                                     `id` int NOT NULL AUTO_INCREMENT,
                                     `cross_id` varchar(50) NOT NULL COMMENT '路口编号',
                                     `lane_code` int NOT NULL COMMENT '车道编号',
                                     `cur_movement` varchar(20) NOT NULL COMMENT '当前转向: Left(左转), Straight(直行), Right(右转)',
                                     `cur_mode` varchar(20) NOT NULL COMMENT '车道控制方式: Fixed(固定), Dynamic(动态调整)',
                                     `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                     `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     PRIMARY KEY (`id`),
                                     KEY `idx_cross_id` (`cross_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3 COMMENT='可变导向车道状态表，记录动态导向车道的运行情况';

ALTER TABLE `t_service_manage` ADD `region` INT DEFAULT NULL COMMENT '区域数',
ADD `sys_version` VARCHAR ( 100 ) DEFAULT NULL COMMENT '系统版本',
ADD `supplier` VARCHAR ( 100 ) DEFAULT NULL COMMENT '供应商';


INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 1, '线圈', 1, '001', '检测器类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 2, '视频', 1, '002', '检测器类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 3, '地磁', 1, '003', '检测器类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 4, '微波', 1, '004', '检测器类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 5, 'RFID', 1, '005', '检测器类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 6, '雷视一体', 1, '006', '检测器类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('38', 9, '其他', 1, '007', '检测器类型');

INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('39', 1, '机动车', 1, '001', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('39', 2, '非机动车', 1, '002', '检测对象');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('39', 3, '行人', 1, '003', '检测对象');


INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 10, '机动车信号灯', 1, '001', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 21, '机动车方向指示信号灯-直行', 1, '002', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 22, '机动车方向指示信号灯-左转', 1, '003', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 23, '机动车方向指示信号灯-右转', 1, '004', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 30, '非机动车信号灯', 1, '005', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 32, '非机动车信号灯-左转', 1, '006', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 40, '人行横道信号灯', 1, '007', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 41, '人行横道信号灯-进口', 1, '008', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 42, '人行横道信号灯-出口', 1, '009', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 50, '车道信号灯', 1, '010', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 61, '有轨电车信号灯-直行', 1, '011', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 62, '有轨电车信号灯-左转', 1, '012', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 63, '有轨电车信号灯-右转', 1, '013', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 70, '公交信号灯', 1, '014', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 80, '掉头信号灯', 1, '015', '信号灯组类型');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('40', 99, '其他', 1, '016', '信号灯组类型');


ALTER TABLE  `t_stage_time`
    ADD COLUMN `max_green` int(0) NULL COMMENT '感应/自适应控制最大绿时长' AFTER `appear_type`,
    ADD COLUMN `min_green` int(0) NULL COMMENT '感应/自适应控制最小绿时长' AFTER `max_green`;


INSERT INTO `t_dic`(`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('9', 4, '星期（时间段）', 1, '002', '调度类型');
update t_dic set name = '自定义时段' where type = 9 and `code` = 3;


Delete from t_dic where type = 29 or type = 28;

INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '29', 1, '算法异常', 1, '001', '异常切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '29', 2, '超最大绿', 1, '002', '异常切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '29', 3, '系统异常', 1, '003', '异常切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '29', 4, '通信异常', 1, '004', '异常切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('29', 5, '服务异常', 1, '005', '异常切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '29', 0, '超时异常', 1, '000', '异常切换原因');

INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '28', 1, 'Gap Out（车辆稀疏）', 1, '001', '切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '28', 2, 'Max Out（超过最大绿灯时间）', 1, '002', '切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '28', 3, 'Next Queue（下一相位排队超过预警）', 1, '003', '切换原因');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '28', 4, 'Warning Queue（预警相位（间隔相位）超过阈值）', 1, '004', '切换原因');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '28', 5, 'Fixed Time（达到固定配时时长时）', 1, '005', '切换原因');
INSERT INTO `t_dic` (`type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '28', 6, 'Pedestrian Call（行人平均等候时长达到阈值）', 1, '006', '切换原因');

INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (11, '3','GA/T 1049.2-2024', 1,003, '协议类型');
INSERT INTO `t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (11, '4', 'laisi',1,004, '协议类型');

INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '43', 1, '可变车道', 1, '001', '车道功能');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '43', 2, '公交车道', 1, '002', '车道功能');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '43', 3, '潮汐车道', 1, '003', '车道功能');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 11, '直行', 1, '001', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 12, '左转', 1, '002', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 13, '右转', 1, '003', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 21, '直左混行', 1, '004', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 22, '直右混行', 1, '005', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 23, '左右混行', 1, '006', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 24, '直左右混行', 1, '007', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 31, '掉头', 1, '008', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 32, '掉头加左转', 1, '009', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ('44', 33, '掉头加直行', 1, '010', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 34, '掉头加右转', 1, '011', '车道功能列表');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '44', 99, '其他', 1, '012', '车道功能列表');

INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 10, '灯输出故障', 1, '001');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 11, '绿冲突故障', 1, '002');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 12, '红绿冲突故障', 1, '003');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 13, '红灯故障', 1, '004');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 14, '黄灯故障', 1, '005');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 15, '绿灯故障', 1, '006');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 20, '电源故障', 1, '007');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 30, '时钟故障', 1, '008');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 40, '运行故障', 1, '009');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 50, '配置故障', 1, '010');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 51, '方案错误', 1, '011');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 60, '通信故障', 1, '012');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 70, '自检故障', 1, '013');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 81, '检测器故障', 1, '014');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 82, '继电器故障', 1, '015');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 83, '存储器故障', 1, '016');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 84, '主板故障', 1, '017');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 85, '相位板故障', 1, '018');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 86, '检测板故障', 1, '019');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 88, '控制器响应故障', 1, '020');
INSERT INTO `standard_sophon`.`t_dic` (`type`, `code`, `name`, `status`, `sort`) VALUES ('45', 99, '其他错误', 1, '021');


-- 2.1版本删除没用的日志表
-- DROP TABLE IF EXISTS `t_signal_machine_log`;
-- DROP TABLE IF EXISTS `t_point_adapter_log`;
-- DROP TABLE IF EXISTS `t_signal_num`;


ALTER TABLE `standard_sophon`.`t_signal_status_record`
    ADD COLUMN `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '记录时间';


ALTER TABLE `standard_sophon`.`t_phase_change_record`
    MODIFY COLUMN `control_mode` int(11) NULL COMMENT '控制模式',
    MODIFY COLUMN `scheme_code` int(11) NULL COMMENT '方案编号';

ALTER TABLE `standard_sophon`.`t_scheme_cycle_record`
    CHANGE COLUMN `controller_id` `signal_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '信号机编号';


ALTER TABLE `standard_sophon`.`t_optimize_phase_item_pedestrian`
    ADD COLUMN `pedestrian_phase_step` int NOT NULL COMMENT '行人相序',
    ADD COLUMN `vehicle_phase_step` int NOT NULL COMMENT '车相序' ;

INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '8', 26, '中心定周期', 1, '011', '全量控制模式');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '8', 34, '中心干线协调控制', 1, '012', '全量控制模式');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '25', 34, '中心干线协调控制', 1, '003', '中心控制方式');
INSERT INTO `standard_sophon`.`t_dic` ( `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES ( '25', 26, '中心定周期控制', 1, '004', '中心控制方式');

-- CREATE INDEX idx_t_phase_change_record_serialnum
--     ON t_phase_change_record(serialNum);

CREATE INDEX idx_cross_end_duration_begin
    ON t_scheme_cycle_record (cross_id, end_time, duration, begin_time);

ALTER TABLE `t_district_issue_backup` CHANGE `strategy_id` `strategy_id` bigint(20) NOT NULL COMMENT '策略id 或者路口Id',
    ADD COLUMN `switch_flag` tinyint NULL DEFAULT '0' COMMENT '路口中心控制 开启状态';
DROP TABLE IF EXISTS `t_line_green_wave_time`;
CREATE TABLE `t_line_green_wave_time` (
                                          `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                          `line_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '干线code',
                                          `cross_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '干线路口code',
                                          `forward_speed` decimal(20,2) NOT NULL DEFAULT '0.00' COMMENT '正向速度',
                                          `reverse_speed` decimal(20,2) NOT NULL DEFAULT '0.00' COMMENT '反向速度',
                                          `date_range` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '时间区间（年月日）',
                                          `time_range` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '时段区间（时分秒）',
                                          `plan_type` int DEFAULT NULL COMMENT '日计划类型',
                                          PRIMARY KEY (`id`) USING BTREE,
                                          KEY `idx_line_code` (`line_code`) USING BTREE COMMENT '干线id'
) ENGINE=InnoDB AUTO_INCREMENT=285 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='干线绿波时距图';