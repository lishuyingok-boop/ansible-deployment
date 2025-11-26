

-- v1.9



-- 有计划控制优先表：
DROP TABLE IF EXISTS `t_plan_priority`;
CREATE TABLE `t_plan_priority` (
                                   `id` bigint(20) unsigned zerofill NOT NULL AUTO_INCREMENT,
                                   `duty_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '任务id',
                                   `duty_name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '任务名称',
                                   `duty_level` int NOT NULL COMMENT '任务等级',
                                   `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口id',
                                   `cross_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '0' COMMENT '路口名称',
                                   `sort` int NOT NULL COMMENT '线路顺序',
                                   `priority_flow_direction_code` int DEFAULT NULL COMMENT '优先信号组编码',
                                   `priority_flow_direction_name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '优先信号组名称',
                                   `priority_type` int NOT NULL COMMENT '优先类型',
                                   `priority_phase_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '优先相位',
                                   `priority_phase_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '优先相位名称',
                                   `update_time` datetime NOT NULL COMMENT '更新时间',
                                   `create_time` datetime NOT NULL COMMENT '创建时间',
                                   `d` int NOT NULL COMMENT '0正常1删除',
                                   `coordinate_blob` text COLLATE utf8mb3_bin COMMENT '坐标集合',
                                   PRIMARY KEY (`id`),
                                   KEY `idx_duty_name` (`duty_name`) USING BTREE COMMENT '任务',
                                   KEY `idx_cross_name` (`cross_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=163 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='有计划控制优先';


-- 添加优先控制类型
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (155, '30', 1, '方案中放行此流向阶段', 1, '001', '优先控制类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (156, '30', 2, '单个进口方向放行', 1, '002', '优先控制类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (157, '30', 3, '只放行此流向', 1, '003', '优先控制类型');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (158, '33', 1, '一级', 1, '001', '任务等级');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (159, '33', 2, '二级', 1, '002', '任务等级');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (160, '33', 3, '三级', 1, '003', '任务等级');
INSERT INTO `t_dic` (`id`, `type`, `code`, `name`, `status`, `sort`, `remark`) VALUES (161, '30', 4, '任一阶段', 1, '004', '优先控制类型');


ALTER TABLE `t_stage_time` ADD COLUMN `appear_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '出现方式 1 固定出现 2 按需出现' AFTER `step_num`;


ALTER TABLE `t_lane_flow_direction`
    ADD COLUMN `entry_direction_code` int(2) NULL COMMENT '控制进口方向' AFTER `person_release_direction`,
    ADD COLUMN `exit_direction_code` int(2) NULL COMMENT '控制出口方向' AFTER `entry_direction_code`;


ALTER TABLE `t_cross_trunkline`
    ADD COLUMN `reverse_coordinate_blob` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '干线反向坐标点集合' AFTER `coordinate_blob`;


ALTER TABLE `t_signal_machine_log` ADD COLUMN `reason` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '错误原因';
