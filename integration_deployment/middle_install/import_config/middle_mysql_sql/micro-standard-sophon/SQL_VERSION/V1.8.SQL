

-- v1.8 新增表结构
DROP TABLE IF EXISTS `t_control_mode_log`;
CREATE TABLE `t_control_mode_log` (
                                      `id` bigint NOT NULL,
                                      `phaseName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属周期',
                                      `crossId` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编号',
                                      `controlMode` int NOT NULL COMMENT '控制模式',
                                      `reason` varchar(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '方案编号',
                                      `issueTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '相位编号',
                                      PRIMARY KEY (`id`) USING BTREE,
                                      KEY `idx_controltype_crossId` (`crossId`) USING BTREE COMMENT '路口编码索引',
                                      KEY `period_id` (`phaseName`) USING BTREE,
                                      KEY `idx_time` (`issueTime`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='相位变更日志';


#t_cross_focus
DROP TABLE IF EXISTS `t_cross_focus`;
CREATE TABLE `t_cross_focus` (
                                 `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                 `user_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路号',
                                 `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编号',
                                 PRIMARY KEY (`id`) USING BTREE,
                                 KEY `idx_userid` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1087 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='用户关注路口表';


#t_cross_trunkline
DROP TABLE IF EXISTS `t_cross_trunkline`;
CREATE TABLE `t_cross_trunkline` (
                                     `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                     `line_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '干线code',
                                     `region_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '区域code',
                                     `line_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '干线名称',
                                     `line_type` varchar(126) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '干线类型',
                                     `control_mode` tinyint(1) DEFAULT NULL COMMENT '干线控制方式',
                                     `direction_type` tinyint(1) DEFAULT NULL COMMENT '流向类型1、单向；2、双向',
                                     `status` tinyint(1) DEFAULT NULL COMMENT '启用状态（启用为1，未启用为0）',
                                     `flag` tinyint(1) DEFAULT '1' COMMENT '是否删除（正常为1，删除为0）',
                                     `key_cross_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关键路口',
                                     `coordinate_blob` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '干线坐标点集合',
                                     `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                     `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=263 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='干线表';


#t_exception_log
DROP TABLE IF EXISTS `t_exception_log`;
CREATE TABLE `t_exception_log` (
                                   `id` bigint NOT NULL,
                                   `phaseName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属周期',
                                   `crossId` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编号',
                                   `controlMode` int NOT NULL COMMENT '控制模式',
                                   `reason` int NOT NULL COMMENT '方案编号',
                                   `issueTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '相位编号',
                                   `typeDesc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
                                   PRIMARY KEY (`id`) USING BTREE,
                                   KEY `idx_controltype_crossId` (`crossId`) USING BTREE COMMENT '路口编码索引',
                                   KEY `period_id` (`phaseName`) USING BTREE,
                                   KEY `idx_time` (`issueTime`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='单点日志';


#t_holographic_trunk_phase_item
DROP TABLE IF EXISTS `t_holographic_trunk_phase_item`;
CREATE TABLE `t_holographic_trunk_phase_item` (
                                                  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '自增 id',
                                                  `strategy_id` bigint unsigned NOT NULL COMMENT '策略id',
                                                  `cross_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路口编码',
                                                  `phase_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '相位编号',
                                                  `phase_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '相位名称',
                                                  `ignore_flow` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '忽略检测流向',
                                                  `saturation_head_time` double(4,2) DEFAULT NULL COMMENT '饱和车头时距',
                                                  `adapt_active` int unsigned DEFAULT NULL COMMENT '激活自适应',
                                                  `fixation_green` int unsigned DEFAULT NULL COMMENT '固定绿灯时长',
                                                  `min_green` int unsigned DEFAULT NULL COMMENT '最小绿',
                                                  `max_green` int unsigned DEFAULT NULL COMMENT '最大绿',
                                                  PRIMARY KEY (`id`) USING BTREE,
                                                  UNIQUE KEY `uniq_id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='全息干线策略明细';


#t_holographic_trunk_plan_config
DROP TABLE IF EXISTS `t_holographic_trunk_plan_config`;
CREATE TABLE `t_holographic_trunk_plan_config` (
                                                   `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '自增 id',
                                                   `strategy_id` bigint unsigned NOT NULL COMMENT '策略id',
                                                   `cross_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路口编码',
                                                   `day_plan_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '日计划编号',
                                                   `scheme_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '方案编号',
                                                   `time_period` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '时段',
                                                   `day_plan_type` int DEFAULT NULL COMMENT '日计划类型: 1.工作日;2.非工作日;3.一般时段',
                                                   `day_plan_strategy_switch` int DEFAULT NULL,
                                                   `cross_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路口名称',
                                                   `scheme_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '策略名称',
                                                   PRIMARY KEY (`id`) USING BTREE,
                                                   UNIQUE KEY `uniq_cross` (`cross_id`,`day_plan_code`,`scheme_code`,`time_period`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1045 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='全息干线策略与日计划方案关联';


#t_holographic_trunk_strategy
DROP TABLE IF EXISTS `t_holographic_trunk_strategy`;
CREATE TABLE `t_holographic_trunk_strategy` (
                                                `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '自增 id',
                                                `algorithm` tinyint(1) NOT NULL DEFAULT '0' COMMENT '算法枚举',
                                                `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '策略名称',
                                                `scheme_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '方案编号',
                                                `cross_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路口编码',
                                                `scheme_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '方案名称',
                                                `cross_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路口名称',
                                                `need_confirm` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否需要确认0=否1=是',
                                                PRIMARY KEY (`id`) USING BTREE,
                                                UNIQUE KEY `uniq_cross` (`cross_id`,`scheme_code`,`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='全息干线优化策略';


#t_line_green_wave
DROP TABLE IF EXISTS `t_line_green_wave`;
CREATE TABLE `t_line_green_wave` (
                                     `id` bigint NOT NULL COMMENT 'id',
                                     `line_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '干线code',
                                     `cross_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '干线路口code',
                                     `forward_speed` decimal(20,2) NOT NULL DEFAULT '0.00' COMMENT '正向速度',
                                     `reverse_speed` decimal(20,2) NOT NULL DEFAULT '0.00' COMMENT '反向速度',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='干线绿波时距图';



#t_signal_lock
DROP TABLE IF EXISTS `t_signal_lock`;
CREATE TABLE `t_signal_lock` (
                                 `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                 `lock_name` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路号',
                                 `locked_by` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编号',
                                 `locked_at` timestamp NOT NULL  ON UPDATE CURRENT_TIMESTAMP,
                                 PRIMARY KEY (`id`) USING BTREE,
                                 UNIQUE KEY `idx_lock` (`lock_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=671093 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='数据库锁';

DROP TABLE IF EXISTS `t_signal_machine_log`;
CREATE TABLE `t_signal_machine_log` (
                                        `id` bigint NOT NULL AUTO_INCREMENT,
                                        `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属周期',
                                        `cross_id` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编号',
                                        `log_type` int NOT NULL COMMENT '控制模式',
                                        `trace_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '方案编号',
                                        `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '相位编号',
                                        `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                        `process` int NOT NULL COMMENT '处理状态0未处理1已处理',
                                        PRIMARY KEY (`id`) USING BTREE,
                                        KEY `idx_trace_cross_time` (`create_time` DESC,`cross_id` DESC,`trace_id` DESC) USING BTREE COMMENT '路口编码索引',
                                        KEY `idx_create_time_cross_id_log_type` (`create_time` DESC,`cross_id` DESC,`log_type` DESC) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1884 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='单点日志';


-- 增加的表字段
ALTER TABLE t_control_mode_record ADD COLUMN serialNum VARCHAR(255) DEFAULT NULL;

ALTER TABLE t_cross ADD COLUMN phase_diff_type VARCHAR(255) DEFAULT '1' COMMENT '相位差类别1.首相位相位差;2.协调相位相位差';

-- 为 t_phase_change_record 表添加 serialNum 字段
ALTER TABLE t_phase_change_record ADD COLUMN serialNum VARCHAR(255) DEFAULT NULL;

-- 为 t_scheme_cycle_record 表添加 serialNum 字段
ALTER TABLE t_scheme_cycle_record ADD COLUMN serialNum VARCHAR(255) DEFAULT NULL;

-- 为 t_holographic_trunk_phase_item 表添加 unit_extend_green 和 step_num 字段
ALTER TABLE t_holographic_trunk_phase_item ADD COLUMN unit_extend_green VARCHAR(255) DEFAULT NULL COMMENT '单位延长绿', ADD COLUMN step_num INT DEFAULT NULL COMMENT '相位顺序';

-- 为 t_optimize_phase_item 表添加 pedestrian_min_green 字段
ALTER TABLE t_optimize_phase_item ADD COLUMN pedestrian_min_green VARCHAR(255) DEFAULT '0' COMMENT '行人最小绿';


