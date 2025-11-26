

DROP TABLE IF EXISTS `t_cross_area_details`;
CREATE TABLE `t_cross_area_details` (
                                        `id` bigint NOT NULL AUTO_INCREMENT,
                                        `area_code` varchar(255) NOT NULL COMMENT '区域编码',
                                        `cross_id_or_trunk_id` varchar(255) NOT NULL COMMENT '路口编码或干线编码',
                                        `id_type` tinyint DEFAULT NULL COMMENT '0为路口，crossIdOrTrunkId中是crossID，1为干线',
                                        PRIMARY KEY (`id`) USING BTREE,
                                        UNIQUE KEY `unique_area` (`area_code`,`cross_id_or_trunk_id`,`id_type`)
) ENGINE=InnoDB AUTO_INCREMENT=10141 DEFAULT CHARSET=utf8mb3 COMMENT='路口区域详情表';

DROP TABLE IF EXISTS `t_cross_area`;
CREATE TABLE `t_cross_area` (
                                `id` bigint NOT NULL AUTO_INCREMENT,
                                `area_code` varchar(255) NOT NULL COMMENT '区域编码',
                                `area_name` varchar(255) NOT NULL COMMENT '区域名称',
                                `coordinate_blob` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '坐标集',
                                `status` tinyint DEFAULT '0' COMMENT '启用状态,启用为1，未启用为0',
                                `is_key_area` tinyint DEFAULT '0' COMMENT '区域类型,重点区域为1，优化区域为0',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10038 DEFAULT CHARSET=utf8mb3 COMMENT='路口区域主表';

DROP TABLE IF EXISTS `t_district_issue_backup`;
CREATE TABLE `t_district_issue_backup` (
                                           `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键id',
                                           `strategy_id` bigint NOT NULL COMMENT '策略id',
                                           `business_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '下发任务编号',
                                           `scheme_buckup` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
                                           `stage_time_buckup` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
                                           `day_plan_buckup` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
                                           `dispatch_plan_buckup` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
                                           `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态',
                                           `error_log` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
                                           `update_time` datetime NOT NULL COMMENT '更新时间',
                                           `create_time` datetime NOT NULL COMMENT '创建时间',
                                           PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='区域下发备份表';


DROP TABLE IF EXISTS `t_district_opt_condition_relations`;
CREATE TABLE `t_district_opt_condition_relations` (
                                                      `id` bigint NOT NULL AUTO_INCREMENT,
                                                      `strategy_id` bigint NOT NULL COMMENT '策略id',
                                                      `IdType` int DEFAULT NULL COMMENT '0为路口，1为干线',
                                                      `cross_line_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '干线或者路口id',
                                                      `condition_desc` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '中文描述',
                                                      `condition_types` int NOT NULL COMMENT '条件类型（0或,1且,且或该条件是否需要必须满足还是不必要）',
                                                      `indicator_condition_types` int NOT NULL COMMENT '指标条件类型（0或,1且,且或该条件是否需要必须满足还是不必要）',
                                                      `indicator_types` int unsigned NOT NULL COMMENT '指标类型（1、饱和度；2、停车次数；3、排队长度；4、平均行驶时间；5、平均速度；6、平均停车速度）',
                                                      `warning_conditional_relationship` int NOT NULL COMMENT '预警阈值逻辑关系(0大于等于,1小于)',
                                                      `restore_conditional_relationship` int NOT NULL COMMENT '恢复阈值逻辑关系(0大于等于,1小于)',
                                                      `indicator_restore_threshold` double NOT NULL COMMENT '指标恢复阈值',
                                                      `indicator_warning_threshold` double NOT NULL COMMENT '指标预警阈值',
                                                      `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
                                                      `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
                                                      `del_flag` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '逻辑删除字段，是否删除，0=否，1=是',
                                                      PRIMARY KEY (`id`) USING BTREE,
                                                      KEY `idx_statey_id` (`strategy_id`)
) ENGINE=InnoDB AUTO_INCREMENT=138 DEFAULT CHARSET=utf8mb3 COMMENT='区域策略触发条件关系信息';

DROP TABLE IF EXISTS `t_district_opt_strategy`;
CREATE TABLE `t_district_opt_strategy` (
                                           `id` bigint NOT NULL,
                                           `area_code` varchar(50) DEFAULT NULL COMMENT '区域code',
                                           `strategy_name` varchar(255) DEFAULT NULL COMMENT '策略名称',
                                           `optimization_target` varchar(255) DEFAULT NULL COMMENT '优化目标',
                                           `description` text COMMENT '描述',
                                           `status` tinyint(1) DEFAULT NULL COMMENT '开关',
                                           `issue_status` tinyint(1) DEFAULT NULL COMMENT '状态（1：下发成功（执行中）；0：未下发）',
                                           `is_warn` tinyint(1) unsigned zerofill NOT NULL COMMENT '是否预警（1：是；0：否）',
                                           `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
                                           `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
                                           PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='区域优化策略基本信息';

DROP TABLE IF EXISTS `t_district_opt_strategy_plan`;
CREATE TABLE `t_district_opt_strategy_plan` (
                                                `id` bigint NOT NULL AUTO_INCREMENT,
                                                `strategy_id` varchar(20) NOT NULL COMMENT '策略id',
                                                `cross_code` varchar(50) NOT NULL,
                                                `cross_name` varchar(50) NOT NULL COMMENT '路口名称',
                                                `signal_code` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '信号机code',
                                                `line_code` varchar(50) DEFAULT NULL COMMENT '干线code，在干线时有值',
                                                `line_name` varchar(50) DEFAULT NULL COMMENT '干线名称，在干线时有值',
                                                `forward_bandwidth` varchar(10) DEFAULT '' COMMENT '正向带宽',
                                                `reverse_bandwidth` varchar(10) DEFAULT '' COMMENT '反向带宽',
                                                `forward_speed` decimal(20,2) DEFAULT NULL COMMENT '正向速度',
                                                `reverse_speed` decimal(20,2) DEFAULT NULL COMMENT '反向速度',
                                                `distance` decimal(20,2) DEFAULT NULL COMMENT '距离',
                                                `id_type` tinyint(1) NOT NULL COMMENT '0为路口，1为干线',
                                                `phase_nums` int DEFAULT NULL COMMENT '相位数量',
                                                `cycle` int DEFAULT NULL COMMENT '周期时长',
                                                `array_phase` varchar(50) DEFAULT NULL COMMENT '相位集',
                                                `array_phase_len` varchar(50) DEFAULT NULL COMMENT '相位时长集',
                                                `plan_code` varchar(40) DEFAULT NULL COMMENT '方案编号',
                                                `phase_difference` int DEFAULT '0' COMMENT '相位差',
                                                `coordinated_phase` int DEFAULT '0' COMMENT '协调相位',
                                                `control_mode` int DEFAULT NULL COMMENT '控制方式',
                                                `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
                                                `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
                                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1435 DEFAULT CHARSET=utf8mb3 COMMENT='区域优化策略方案';

DROP TABLE IF EXISTS `t_optimize_phase_item_pedestrian`;
CREATE TABLE `t_optimize_phase_item_pedestrian` (
                                                    `id` bigint unsigned NOT NULL AUTO_INCREMENT,
                                                    `strategy_id` bigint NOT NULL DEFAULT '0' COMMENT '策略id',
                                                    `cross_id` varchar(20) NOT NULL DEFAULT '' COMMENT '路口编码',
                                                    `pedestrian_phase_code` varchar(40) NOT NULL COMMENT '行人相位编号',
                                                    `vehicle_phase_code` varchar(40) NOT NULL DEFAULT '0' COMMENT '机动车相位编号',
                                                    `adapt_active` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否激活自适应1=是，2=不是',
                                                    `wait_time` int NOT NULL COMMENT '行人平均等候总时长',
                                                    `pedestrian_fixation_green` int NOT NULL DEFAULT '0' COMMENT '行人相位固定运行绿灯时长',
                                                    `saturation_head_time` decimal(4,2) NOT NULL DEFAULT '0.00' COMMENT '饱和车头时距',
                                                    `vehicle_min_green` int NOT NULL DEFAULT '0' COMMENT '机动车最小绿',
                                                    `vehicle_max_green` int NOT NULL DEFAULT '0' COMMENT '机动车最大绿',
                                                    `coordinate_cross_one_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '协调路口编码1',
                                                    `coordinate_cross_two_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '协调路口编码2',
                                                    `coordinate_cross_phase_one_code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '协调路口1协调相位,支持多个以,隔开',
                                                    `coordinate_cross_phase_two_code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '协调路口2协调相位,支持多个以,隔开',
                                                    PRIMARY KEY (`id`) USING BTREE,
                                                    UNIQUE KEY `uniq_strategy` (`strategy_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1430 DEFAULT CHARSET=utf8mb3 COMMENT='行人过街策略明细';



INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (162, '31', 0, '或', 1, '001', '策略条件类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (163, '31', 1, '且', 1, '002', '策略条件类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (164, '32', 0, '或', 1, '001', '策略指标条件类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (165, '32', 1, '且', 1, '002', '策略指标条件类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (166, '35', 1, '饱和度(%)', 1, '001', '路口策略指标类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (167, '35', 2, '停车次数(次)', 1, '002', '路口策略指标类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (168, '35', 3, '排队长度(米)', 1, '003', '路口策略指标类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (169, '37', 1, '平均行程时间', 1, '004', '干线策略指标类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (170, '37', 2, '平均速度', 1, '005', '干线策略指标类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (171, '37', 3, '平均停车次数', 1, '006', '干线策略指标类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (172, '34', 0, '大于等于', 1, '001', '策略阈值逻辑关系 ');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (173, '34', 1, '小于', 1, '002', '策略阈值逻辑关系 ');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (174, '36', 1, '最少停车次数', 1, '001', '优化目标');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (175, '36', 2, '最低延误', 1, '002', '优化目标');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (176, '36', 3, '最大流量', 1, '003', '优化目标');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (177, '36', 4, '过饱和策略', 1, '004', '优化目标');
