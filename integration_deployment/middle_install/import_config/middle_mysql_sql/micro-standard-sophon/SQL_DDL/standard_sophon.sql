/*
 Navicat Premium Dump SQL


 Source Server Type    : MySQL
 Source Server Version : 80032 (8.0.32)

 Source Schema         : standard_sophon

 Target Server Type    : MySQL
 Target Server Version : 80032 (8.0.32)
 File Encoding         : 65001

 Date: 13/12/2024 15:44:47
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_bus_cross
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_cross`;
CREATE TABLE `t_bus_cross` (
                               `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                               `route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路号',
                               `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编号',
                               `up_down` tinyint(1) NOT NULL DEFAULT '0' COMMENT '上、下行  0上行，1下行',
                               `sort` int NOT NULL DEFAULT '0' COMMENT '序号',
                               `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               PRIMARY KEY (`id`) USING BTREE,
                               UNIQUE KEY `unique_index` (`route_id`,`cross_id`,`up_down`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='公交路口表';

-- ----------------------------
-- Table structure for t_bus_device
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_device`;
CREATE TABLE `t_bus_device` (
                                `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                `route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路号',
                                `bus_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆编号（车载设备号）',
                                `ip` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT 'ip地址',
                                `bus_length` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆长度',
                                `online` tinyint(1) NOT NULL DEFAULT '0' COMMENT '在线状态 0离线，1在线，2故障',
                                `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '启用状态  0未启用，1启用',
                                `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                PRIMARY KEY (`id`) USING BTREE,
                                UNIQUE KEY `unique_index` (`route_id`,`bus_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='公交车载设备表';

-- ----------------------------
-- Table structure for t_bus_operation_time
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_operation_time`;
CREATE TABLE `t_bus_operation_time` (
                                        `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                        `route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路编号',
                                        `week` int NOT NULL DEFAULT '0' COMMENT '星期几',
                                        `start_time` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '开始时间',
                                        `end_time` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '结束时间',
                                        `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                        PRIMARY KEY (`id`) USING BTREE,
                                        UNIQUE KEY `unique_index` (`route_id`,`week`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='公交运营时间表';

-- ----------------------------
-- Table structure for t_bus_policy
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_policy`;
CREATE TABLE `t_bus_policy` (
                                `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                `route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路号',
                                `operating_route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '运营线路编号',
                                `policy_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '策略名称',
                                `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                PRIMARY KEY (`id`) USING BTREE,
                                UNIQUE KEY `unique_index` (`operating_route_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='公交策略表';

-- ----------------------------
-- Table structure for t_bus_policy_default
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_policy_default`;
CREATE TABLE `t_bus_policy_default` (
                                        `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                        `route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '线路号',
                                        `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编码',
                                        `station_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车站名称',
                                        `is_priority_distance` tinyint(1) NOT NULL DEFAULT '0' COMMENT '车站是否优先距离内  0否，1是',
                                        `priority_distance` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '优先距离',
                                        `flow_direction` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '流向',
                                        `insertion_phase` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '插入相位',
                                        `min_green` int NOT NULL DEFAULT '0' COMMENT '最小绿（s）',
                                        `max_green` int NOT NULL DEFAULT '0' COMMENT '最大绿（s）',
                                        `extreme_max_green` int NOT NULL DEFAULT '0' COMMENT '极限最大绿（s）',
                                        `priority_mode` tinyint(1) NOT NULL DEFAULT '0' COMMENT '优先方式 0原方案相位 ，1插入相位',
                                        `priority_switch` tinyint(1) NOT NULL DEFAULT '0' COMMENT '优先开关 0未开启，1开启',
                                        `up_down` tinyint(1) NOT NULL DEFAULT '0' COMMENT '上、下行  0上行，1下行',
                                        `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                        PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='公交策略默认参数表';

-- ----------------------------
-- Table structure for t_bus_policy_detail
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_policy_detail`;
CREATE TABLE `t_bus_policy_detail` (
                                       `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                       `operating_route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '运营线路编号',
                                       `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编号',
                                       `is_priority_distance` tinyint(1) NOT NULL DEFAULT '0' COMMENT '车站是否优先距离内  0否，1是',
                                       `priority_distance` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '优先距离',
                                       `flow_direction` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '流向',
                                       `insertion_phase` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '插入相位',
                                       `min_green` int NOT NULL DEFAULT '0' COMMENT '最小绿（s）',
                                       `max_green` int NOT NULL DEFAULT '0' COMMENT '最大绿（s）',
                                       `extreme_max_green` int NOT NULL DEFAULT '0' COMMENT '极限最大绿（s）',
                                       `priority_mode` tinyint(1) NOT NULL DEFAULT '0' COMMENT '优先方式 0原方案相位 ，1插入相位',
                                       `priority_switch` tinyint(1) NOT NULL DEFAULT '0' COMMENT '优先开关 0未开启，1开启',
                                       `up_down` tinyint(1) NOT NULL DEFAULT '0' COMMENT '上、下行  0上行，1下行',
                                       `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                       `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                       PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='公交策略明细表';

-- ----------------------------
-- Table structure for t_bus_route
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_route`;
CREATE TABLE `t_bus_route` (
                               `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                               `route_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '线路号',
                               `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '路线名称',
                               `up_map_points` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '上行地图路线点位',
                               `down_map_points` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '下行地图路线点位',
                               `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '状态  0未启用，1启用',
                               `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               PRIMARY KEY (`id`) USING BTREE,
                               UNIQUE KEY `unique_index` (`route_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='公交路线表';

-- ----------------------------
-- Table structure for t_bus_scheme_phase
-- ----------------------------
DROP TABLE IF EXISTS `t_bus_scheme_phase`;
CREATE TABLE `t_bus_scheme_phase` (
                                      `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                      `route_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '线路号',
                                      `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '路口id',
                                      `scheme_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '0' COMMENT '方案编号',
                                      `phase_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '0' COMMENT '相位编号',
                                      `min_green` int NOT NULL DEFAULT '0' COMMENT '最小绿（s）',
                                      `max_green` int NOT NULL DEFAULT '0' COMMENT '最大绿（s）',
                                      `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='公交路口方案相位表';



-- ----------------------------
-- Table structure for t_cross_image
-- ----------------------------
DROP TABLE IF EXISTS `t_cross_image`;
CREATE TABLE `t_cross_image` (
                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                 `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
                                 `solution` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                                 `height` int DEFAULT NULL,
                                 `width` int DEFAULT NULL,
                                 `zoom` int DEFAULT NULL,
                                 `longitude` float(9,6) DEFAULT NULL,
  `latitude` float(9,6) DEFAULT NULL,
  `image_path` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `flag` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `aa` (`cross_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Table structure for t_cross_line
-- ----------------------------
DROP TABLE IF EXISTS `t_cross_line`;
CREATE TABLE `t_cross_line` (
                                `id` bigint NOT NULL COMMENT '主键',
                                `from_cross_id` bigint NOT NULL COMMENT '起始路口Id',
                                `to_cross_id` bigint NOT NULL COMMENT '结束路口Id',
                                `length` float(9,3) NOT NULL COMMENT '距离',
  `coordinate_blob` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路线坐标点集合',
  `flag` tinyint DEFAULT '1' COMMENT '删除标识 1 未删除 0已删除 ',
  `create_userid` int NOT NULL COMMENT '创建人Id',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_userId` int NOT NULL COMMENT '修改人Id',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  `from_direction` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `to_direction` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='路口连线';


-- ----------------------------
-- Table structure for t_cross_trunklinenode
-- ----------------------------
DROP TABLE IF EXISTS `t_cross_trunklinenode`;
CREATE TABLE `t_cross_trunklinenode` (
                                         `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                         `line_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '干线code',
                                         `cross_id` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口code',
                                         `signal_code` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '信控机编号',
                                         `cross_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路口名称',
                                         `node_type` tinyint(1) DEFAULT NULL COMMENT ' 起点为1，中间点为2，终点为3',
                                         `order` int DEFAULT NULL COMMENT '路口在干线中的节点顺序',
                                         `distance` decimal(20,2) DEFAULT NULL COMMENT '该节点到上一节点的距离，起点为0',
                                         `longitude` decimal(9,6) DEFAULT NULL COMMENT '经度',
                                         `latitude` decimal(9,6) DEFAULT NULL COMMENT '维度',
                                         `flag` tinyint(1) DEFAULT '1' COMMENT '1正常，0删除',
                                         `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                         `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
                                         `direct_id` bigint DEFAULT NULL COMMENT '正向id',
                                         `reverse_id` bigint DEFAULT NULL COMMENT '反向id',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         UNIQUE KEY `uniq_line` (`line_code`,`cross_id`,`order`) USING BTREE COMMENT '干线节点唯一'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='干线节点表';

-- ----------------------------
-- Table structure for t_device_status_record
-- ----------------------------
DROP TABLE IF EXISTS `t_device_status_record`;
CREATE TABLE `t_device_status_record` (
                                          `id` bigint NOT NULL COMMENT '主键id',
                                          `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口id',
                                          `type` int DEFAULT NULL COMMENT '故障类型',
                                          `occur_time` datetime DEFAULT NULL COMMENT '开始时间',
                                          `device_type` int DEFAULT NULL COMMENT '设备类型 1 设备 2 系统',
                                          PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='故障记录表';

-- ----------------------------
-- Table structure for t_dispatch_plan_issue_record
-- ----------------------------
DROP TABLE IF EXISTS `t_dispatch_plan_issue_record`;
CREATE TABLE `t_dispatch_plan_issue_record` (
                                                `id` bigint NOT NULL COMMENT '自增主键',
                                                `group_id` bigint DEFAULT NULL COMMENT '关联表id',
                                                `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口编号',
                                                `type` int DEFAULT NULL COMMENT '1 新值 2 旧值',
                                                `dispatch_plan_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '调度编号',
                                                `day_plan_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '执行计划编号',
                                                `dispatch_type` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '调度类型',
                                                `priority` int DEFAULT NULL COMMENT '优先级',
                                                `months` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '月份集合',
                                                `weeks` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '星期',
                                                `days` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '天数',
                                                `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                                `create_time` datetime NOT NULL COMMENT '创建时间',
                                                PRIMARY KEY (`id`) USING BTREE,
                                                KEY `uni_cross_id` (`cross_id`) USING BTREE COMMENT '路口编号唯一索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='下发调度计划表日志表';

-- ----------------------------
-- Table structure for t_eoc_cross
-- ----------------------------
DROP TABLE IF EXISTS `t_eoc_cross`;
CREATE TABLE `t_eoc_cross` (
                               `eoc_cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口编码',
                               `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口名称',
                               `region` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '所在地区',
                               `feature` int NOT NULL COMMENT '路口特征',
                               `flag` int DEFAULT NULL COMMENT '标识',
                               `is_key` int DEFAULT NULL COMMENT '是否关键路口',
                               `update_time` datetime DEFAULT NULL COMMENT '修改时间',
                               `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                               PRIMARY KEY (`eoc_cross_id`) USING BTREE,
                               UNIQUE KEY `cross_id` (`eoc_cross_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='EOC路口信息表';

-- ----------------------------
-- Table structure for t_eoc_cross_flow_direction
-- ----------------------------
DROP TABLE IF EXISTS `t_eoc_cross_flow_direction`;
CREATE TABLE `t_eoc_cross_flow_direction` (
                                              `eoc_cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'eoc编号',
                                              `lane_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '车道编号',
                                              `direction_name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                                              `turn_name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                                              `traffic_direction` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='EOC车道流向信息表';

-- ----------------------------
-- Table structure for t_eoc_lane
-- ----------------------------
DROP TABLE IF EXISTS `t_eoc_lane`;
CREATE TABLE `t_eoc_lane` (
                              `lane_id` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '车道编号',
                              `eoc_cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'eoc编号',
                              `sub_cross_id` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                              `lane_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '车道名',
                              `lane_type` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '车道类型',
                              `begin_longitude` float(9,6) NOT NULL,
  `begin_latitude` float(9,6) NOT NULL,
  `end_longitude` float(9,6) NOT NULL,
  `end_latitude` float(9,6) NOT NULL,
  `status` int NOT NULL,
  `flag` int NOT NULL,
  `gps_mode` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '1 84坐标系;2 BD - 09：百度坐标偏移标准，Baidu Map使用;3 GCJ02坐标系 火星坐标系 中国坐标偏移标准，Google Map、高德、腾讯使用;4 西安80坐标系; 5 北京54坐标',
  `remark` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '备注',
  `lane_feature_value` int NOT NULL COMMENT '车道特征:机动车道非机动车道',
  `recognition_length` int NOT NULL COMMENT '识别区长度',
  `lane_attribute_value` int NOT NULL COMMENT '车道类型：进口、出口等',
  `direction_value` int DEFAULT NULL COMMENT '分布方向',
  `direction_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '分布方向名',
  `traffic_capacity` float DEFAULT NULL COMMENT '车道通行能力',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`eoc_cross_id`,`lane_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='EOC车道信息表';

-- ----------------------------
-- Table structure for t_eoc_lane_flow_direction
-- ----------------------------
DROP TABLE IF EXISTS `t_eoc_lane_flow_direction`;
CREATE TABLE `t_eoc_lane_flow_direction` (
                                             `eoc_cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'eoc路口编号',
                                             `lane_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '车道编号',
                                             `traffic_flow_value` int NOT NULL COMMENT '流向值',
                                             `traffic_flow_name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '流向名',
                                             `flag` int NOT NULL DEFAULT '1' COMMENT '标识'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='EOC车道流向表';





-- ----------------------------
-- Table structure for t_icon_sign
-- ----------------------------
DROP TABLE IF EXISTS `t_icon_sign`;
CREATE TABLE `t_icon_sign` (
                               `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键自增id',
                               `relative_id` bigint DEFAULT NULL COMMENT '关联编号',
                               `type` int DEFAULT NULL COMMENT '类型',
                               `name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '名称',
                               `image_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图标图片',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='车道流向标识';

-- ----------------------------
-- Table structure for t_image_icon
-- ----------------------------
DROP TABLE IF EXISTS `t_image_icon`;
CREATE TABLE `t_image_icon` (
                                `id` bigint NOT NULL COMMENT '自增主键',
                                `type` int DEFAULT NULL COMMENT '类型',
                                `icon_url` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片url',
                                `flag` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '标识',
                                `sort` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '排序',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='相位图标';

-- ----------------------------
-- Table structure for t_intelligent_cabinet
-- ----------------------------
DROP TABLE IF EXISTS `t_intelligent_cabinet`;
CREATE TABLE `t_intelligent_cabinet` (
                                         `id` bigint NOT NULL COMMENT '智能机柜自增id',
                                         `intell_cab_code` bigint DEFAULT NULL COMMENT '智能机柜编号',
                                         `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '柜门名称',
                                         `status` int DEFAULT NULL COMMENT '状态',
                                         PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='智能机柜';


-- ----------------------------
-- Table structure for t_phase_inter_green_time
-- ----------------------------
DROP TABLE IF EXISTS `t_phase_inter_green_time`;
CREATE TABLE `t_phase_inter_green_time` (
                                            `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                            `cross_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路口编号',
                                            `phase_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '流向编号',
                                            `relate_phase_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关联流向编号',
                                            `inter_green_time` int DEFAULT NULL COMMENT '绿间隔时长 ,单位0.1s',
                                            `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                            `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='相位绿间隔配置表';

-- ----------------------------
-- Table structure for t_phase_lane_flow_direction_allow
-- ----------------------------
DROP TABLE IF EXISTS `t_phase_lane_flow_direction_allow`;
CREATE TABLE `t_phase_lane_flow_direction_allow` (
                                                     `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '信号机id',
                                                     `phase_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '相位编号',
                                                     `flow_direction_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '车道流向id',
                                                     PRIMARY KEY (`cross_id`,`phase_code`,`flow_direction_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='相位-车道流向许可型';

-- ----------------------------
-- Table structure for t_service_manage
-- ----------------------------
DROP TABLE IF EXISTS `t_service_manage`;
CREATE TABLE `t_service_manage` (
                                    `id` bigint NOT NULL COMMENT '主键id',
                                    `service_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '服务名称',
                                    `butt_type` int DEFAULT NULL COMMENT '对接类型',
                                    `proto_type` int DEFAULT NULL COMMENT '协议类型',
                                    `ip` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT 'ip地址',
                                    `port` int DEFAULT NULL COMMENT '端口',
                                    `max_acess_num` int DEFAULT NULL COMMENT '最大接入数',
                                    `sub_region` int DEFAULT NULL COMMENT '子区数',
                                    `on_line` int DEFAULT NULL COMMENT '信号机在线数',
                                    `off_line` int DEFAULT NULL COMMENT '信号机离线数',
                                    `local_controller_intersection` int DEFAULT NULL COMMENT '本地控制路口',
                                    `center_controller_intersection` int DEFAULT NULL COMMENT '中心控制路口',
                                    `status` int DEFAULT NULL COMMENT '服务状态',
                                    `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                    `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='服务管理';

-- ----------------------------
-- Table structure for t_service_status_record
-- ----------------------------
DROP TABLE IF EXISTS `t_service_status_record`;
CREATE TABLE `t_service_status_record` (
                                           `id` bigint NOT NULL COMMENT 'id',
                                           `service_id` bigint NOT NULL COMMENT '服务id',
                                           `service_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '服务名称',
                                           `occur_time` datetime NOT NULL COMMENT '开始时间',
                                           `end_time` datetime DEFAULT NULL COMMENT '结束时间',
                                           `duration` int NOT NULL COMMENT '持续时长',
                                           `type` int DEFAULT NULL COMMENT '故障类型',
                                           `ip` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT 'ip地址',
                                           PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='系统故障日志表';

-- ----------------------------
-- Table structure for t_signal_cross_phase
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_cross_phase`;
CREATE TABLE `t_signal_cross_phase` (
                                        `controller_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '信号机编号',
                                        `cross_sort` int NOT NULL COMMENT '路口序号',
                                        `phase_code` int NOT NULL COMMENT '相位编号',
                                        PRIMARY KEY (`controller_code`,`cross_sort`,`phase_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='信号机路口序号相位关联关系表';


-- ----------------------------
-- Table structure for t_signal_machine
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_machine`;
CREATE TABLE `t_signal_machine` (
                                    `id` bigint NOT NULL AUTO_INCREMENT COMMENT '信号机id自增长',
                                    `signal_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '控制器编号',
                                    `signal_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号机名称',
                                    `ccu_id` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '上级cuu编号',
                                    `subnetmask` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '子网掩码',
                                    `address` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '地址',
                                    `ip` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号机ip地址',
                                    `own_sub_area` bigint DEFAULT NULL COMMENT '所属子区',
                                    `gateway` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '网关',
                                    `port` int NOT NULL DEFAULT '0' COMMENT '端口',
                                    `lat` double DEFAULT NULL COMMENT '经度',
                                    `lon` double DEFAULT NULL COMMENT '纬度',
                                    `device_type` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号机型号',
                                    `communication_network` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '通讯网络',
                                    `communication_media` int DEFAULT NULL COMMENT '通讯介质',
                                    `num_intersection` int DEFAULT NULL COMMENT '控制路口数',
                                    `num_phase` int DEFAULT NULL COMMENT '相位数',
                                    `num_lane_direction` int DEFAULT NULL COMMENT '车道流向数',
                                    `num_detector` int DEFAULT NULL COMMENT '监测器数',
                                    `num_lamp` int DEFAULT NULL COMMENT '灯组数',
                                    `num_switchsign` int DEFAULT NULL COMMENT '可变标志数量',
                                    `rsu_enable` int DEFAULT NULL COMMENT '是否有车路协同设备0-无 1-有',
                                    `imon_enable` int DEFAULT NULL COMMENT '是否有独立的智能机柜控制器0-无1-有',
                                    `imon_ip` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '智能机柜控制器 IP',
                                    `comm_enable` int DEFAULT NULL COMMENT '是否具备通信条件：0-不具备（运维 or 报装…)\r\n1-具备（可以统计在线、离线、模式等）',
                                    `inte_cab_id` bigint DEFAULT NULL COMMENT '智能机柜id',
                                    `variable_lanes` int DEFAULT NULL COMMENT '可变车道数',
                                    `own_service_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '信号机服务编号',
                                    `signal_manufacturer` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号机厂商',
                                    `multi_junction` int DEFAULT NULL COMMENT '多路口控制',
                                    `cross_sort` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口序号1',
                                    `network_operator` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '网络运营商',
                                    `signal_system_cross_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信控系统路口编号',
                                    `vehice_device_ip` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT ' 车路协同设备IP ',
                                    `status` int DEFAULT '1' COMMENT '信号机状态',
                                    `region_id` int DEFAULT NULL COMMENT '行政区',
                                    `department_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '部门id',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1817659451501709165 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='信控机基础信息';

-- ----------------------------
-- Table structure for t_signal_machine_intelligent_cabinet
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_machine_intelligent_cabinet`;
CREATE TABLE `t_signal_machine_intelligent_cabinet` (
                                                        `signal_code` bigint NOT NULL COMMENT '信号机id',
                                                        `intell_cab_id` bigint NOT NULL COMMENT '智能机柜id',
                                                        PRIMARY KEY (`signal_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='智能机柜与信号机关联表';

-- ----------------------------
-- Table structure for t_signal_num
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_num`;
CREATE TABLE `t_signal_num` (
                                `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键自增',
                                `type` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '类型',
                                `num` int DEFAULT NULL COMMENT '序号',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='序号表';

-- ----------------------------
-- Table structure for t_signal_optimize_strategy
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_optimize_strategy`;
CREATE TABLE `t_signal_optimize_strategy` (
                                              `id` bigint NOT NULL COMMENT '主键id',
                                              `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口编号',
                                              `name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '策略名称',
                                              `algorithm` int NOT NULL COMMENT '优化算法',
                                              `target` int NOT NULL COMMENT '优化指标',
                                              `configuration_json` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT '参数配置',
                                              `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                              `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='信号优化策略表';

-- ----------------------------
-- Table structure for t_signal_optimize_strategy_day_plan
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_optimize_strategy_day_plan`;
CREATE TABLE `t_signal_optimize_strategy_day_plan` (
                                                       `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口编号',
                                                       `strategy_id` bigint NOT NULL COMMENT '优化策略id',
                                                       `day_plan_id` bigint NOT NULL COMMENT '方案id',
                                                       PRIMARY KEY (`day_plan_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='信号优化策略-日计划时段关联表';

-- ----------------------------
-- Table structure for t_signal_status_record
-- ----------------------------
DROP TABLE IF EXISTS `t_signal_status_record`;
CREATE TABLE `t_signal_status_record` (
                                          `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
                                          `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口id',
                                          `type` int DEFAULT NULL COMMENT '故障类型',
                                          `occur_time` datetime DEFAULT NULL COMMENT '开始时间',
                                          `device_type` int DEFAULT NULL COMMENT '设备类型 1 设备 2 系统',
                                          PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=212623 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC COMMENT='故障记录表';

-- ----------------------------
-- Table structure for t_sub_area_manage
-- ----------------------------
DROP TABLE IF EXISTS `t_sub_area_manage`;
CREATE TABLE `t_sub_area_manage` (
                                     `id` bigint NOT NULL COMMENT '主键id',
                                     `sub_area_code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '子区编号',
                                     `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '子区名称',
                                     `min_period` int DEFAULT NULL COMMENT '最小周期',
                                     `max_period` int DEFAULT NULL COMMENT '最大周期',
                                     `init_period` int DEFAULT NULL COMMENT '初始周期',
                                     `own_service` bigint DEFAULT NULL COMMENT '所属服务',
                                     `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                     `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='子区管理';

-- ----------------------------
-- Table structure for t_canalization_diagram
-- ----------------------------
DROP TABLE IF EXISTS `t_canalization_diagram`;
CREATE TABLE `t_canalization_diagram` (
                                          `id` bigint NOT NULL,
                                          `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口编号',
                                          `picture_json` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT '渠化图JSON串',
                                          `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                          `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                          PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='渠化图表';

-- ----------------------------
-- Table structure for t_optimize_strategy
-- ----------------------------
DROP TABLE IF EXISTS `t_optimize_strategy`;
CREATE TABLE `t_optimize_strategy` (
                                       `id` bigint NOT NULL AUTO_INCREMENT,
                                       `algorithm` tinyint(1) NOT NULL DEFAULT '0' COMMENT '算法枚举',
                                       `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '策略名称',
                                       `scheme_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0' COMMENT '方案编号',
                                       `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编码',
                                       `saturation_threshold` double(4,2) NOT NULL DEFAULT '0.80' COMMENT '饱和度阈值',
                                       `saturation_frequency` int NOT NULL DEFAULT '0' COMMENT '饱和度更新频率',
                                       `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                       `need_confirm` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否需要确认0=否1=是',
                                       PRIMARY KEY (`id`) USING BTREE,
                                       UNIQUE KEY `uniq_cross` (`cross_id`,`scheme_code`,`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COMMENT='单点自适应优化策略';

-- ----------------------------
-- Table structure for t_cross
-- ----------------------------
DROP TABLE IF EXISTS `t_cross`;
CREATE TABLE `t_cross` (
                           `id` bigint NOT NULL COMMENT '自增主键',
                           `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口编号',
                           `cross_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '路口名称',
                           `area_id` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                           `eoc_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'EOC路口编号',
                           `signal_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '信控机编号',
                           `address` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '地址',
                           `longitude` double(9,6) NOT NULL COMMENT '经度',
                           `latitude` double(9,6) NOT NULL COMMENT '纬度',
                           `status` int DEFAULT NULL COMMENT '状态 1展示0隐藏',
                           `gps_mode` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '1 84坐标系;2 BD - 09：百度坐标偏移标准，Baidu Map使用;3 GCJ02坐标系 火星坐标系 中国坐标偏移标准，Google Map、高德、腾讯使用;4 西安80坐标系; 5 北京54坐标',
                           `flag` int DEFAULT '1' COMMENT '删除标识 1 未删除 0已删除',
                           `remark` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '描述',
                           `spell_cross` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                           `region_id` bigint DEFAULT NULL COMMENT '区域ID',
                           `image_path` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT '' COMMENT '用户上传图片',
                           `is_key` int NOT NULL COMMENT '是否关键路口',
                           `crossing_feature_id` int NOT NULL COMMENT '路口特征ID',
                           `control_mode` int DEFAULT NULL COMMENT '控制模式',
                           `dept` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '部门编号',
                           `xkjcs` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                           `display_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                           `subarea` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '信控子区域',
                           `sync_time` datetime DEFAULT NULL COMMENT '最近同步时间',
                           `creater` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '创建者',
                           `current_phase` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '增加当前相位字段',
                           `order_no` int DEFAULT NULL COMMENT '顺序号',
                           `with3D` int DEFAULT NULL COMMENT '是否包含3D',
                           `unit` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '单位',
                           `sub_dept` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '子部门名称',
                           `department_id` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '部门Id',
                           `create_user_id` int DEFAULT NULL COMMENT '创建人Id',
                           `update_user_id` int DEFAULT NULL COMMENT '更新人Id',
                           `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                           `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                           `own_sub_area` bigint DEFAULT NULL COMMENT '所属子区',
                           `own_service_id` bigint DEFAULT NULL COMMENT '所属服务',
                           `cur_stage` int DEFAULT NULL COMMENT '当前阶路口段',
                           `region_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '区域名称',
                           `department_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '部门名称',
                           `allow_adapter` tinyint DEFAULT '0' COMMENT '是否允许开启单点自适应 1 是 0 否',
                           PRIMARY KEY (`id`) USING BTREE,
                           UNIQUE KEY `cross_id` (`cross_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='路口配置信息表';

-- ----------------------------
-- Table structure for t_diagram_direction
-- ----------------------------
DROP TABLE IF EXISTS `t_diagram_direction`;
CREATE TABLE `t_diagram_direction` (
                                       `id` bigint NOT NULL,
                                       `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口编号',
                                       `num_degree` double(20,6) NOT NULL COMMENT '度数',
                                       `direction` int DEFAULT NULL COMMENT '方向',
                                       `direction_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '方向名称',
                                       `des_coordinate_point` varchar(300) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '坐标系',
                                       `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                       `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                       PRIMARY KEY (`id`) USING BTREE,
                                       KEY `idx_crossId` (`cross_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='渠化图方向管理';

-- ----------------------------
-- Table structure for t_pedestrian_lane
-- ----------------------------
DROP TABLE IF EXISTS `t_pedestrian_lane`;
CREATE TABLE `t_pedestrian_lane` (
                                     `id` bigint NOT NULL,
                                     `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口号',
                                     `lane_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '人行车道编号',
                                     `direction` int DEFAULT NULL COMMENT '方向',
                                     `type` int DEFAULT NULL COMMENT '车道类型',
                                     `street_twice` int DEFAULT NULL COMMENT '行人2次过街',
                                     `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                     `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='人行道信息';

-- ----------------------------
-- Table structure for t_phase_green_conflict
-- ----------------------------
DROP TABLE IF EXISTS `t_phase_green_conflict`;
CREATE TABLE `t_phase_green_conflict` (
                                          `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                          `cross_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路口编号',
                                          `phase_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '流向编号',
                                          `conflict_phase_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '绿冲突流向编号',
                                          `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                          `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                          PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='相位绿冲突配置表';

-- ----------------------------
-- Table structure for t_dispatch_plan
-- ----------------------------
DROP TABLE IF EXISTS `t_dispatch_plan`;
CREATE TABLE `t_dispatch_plan` (
                                   `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                   `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口编号',
                                   `dispatch_plan_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度编号',
                                   `day_plan_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '执行计划编号',
                                   `dispatch_type` int DEFAULT NULL COMMENT '调度类型',
                                   `priority` int DEFAULT NULL COMMENT '优先级',
                                   `months` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '月份集合',
                                   `weeks` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '星期',
                                   `days` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '天数',
                                   `status` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '1',
                                   `sync_time` datetime DEFAULT NULL COMMENT '同步时间',
                                   `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                   `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                   PRIMARY KEY (`id`) USING BTREE,
                                   UNIQUE KEY `uniq_cross` (`cross_id`,`dispatch_plan_code`) USING BTREE,
                                   KEY `uni_cross_id` (`cross_id`) USING BTREE COMMENT '路口编号唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='调度计划表';

-- ----------------------------
-- Table structure for t_flow_direction_lane
-- ----------------------------
DROP TABLE IF EXISTS `t_flow_direction_lane`;
CREATE TABLE `t_flow_direction_lane` (
                                         `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增id',
                                         `cross_id` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '信号机编号',
                                         `flow_direction_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '流向编号',
                                         `flow_direction_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '流向名',
                                         `enter_exit_pedestrian` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '入口行人、出口行人',
                                         `relative_lane` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '关联车道',
                                         `relative_lane_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '关联车道名',
                                         `enter_exit_pedestrian_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '进出口车道名称',
                                         `eoc_relative_lane_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT 'eoc关联车道名',
                                         `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                         `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         UNIQUE KEY `uni_cross_flow` (`cross_id`,`flow_direction_code`) USING BTREE COMMENT '路口编号、流向编号唯一',
                                         KEY `cross_id` (`cross_id`) USING BTREE COMMENT '路口编号索引',
                                         KEY `flow_direction_code` (`flow_direction_code`) USING BTREE COMMENT '车道流向索引'
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='车道与信号组(流向)，车道与信号灯组关联表';

-- ----------------------------
-- Table structure for t_green_space
-- ----------------------------
DROP TABLE IF EXISTS `t_green_space`;
CREATE TABLE `t_green_space` (
                                 `id` bigint NOT NULL AUTO_INCREMENT COMMENT '绿间隔自增id',
                                 `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '信号机ID',
                                 `flow_direction_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '车道流向id',
                                 `green_flash_len` int DEFAULT NULL COMMENT '绿闪',
                                 `red_yellow_len` int DEFAULT NULL COMMENT '红黄',
                                 `yellow_len` int DEFAULT NULL COMMENT '黄灯',
                                 `yellow_flash_len` int DEFAULT NULL COMMENT '黄闪',
                                 `all_red_len` int DEFAULT NULL COMMENT '全红',
                                 `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                 `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                 PRIMARY KEY (`id`) USING BTREE,
                                 UNIQUE KEY `uni_cross_flow` (`cross_id`,`flow_direction_code`) USING BTREE COMMENT '路口编号、流向编号唯一',
                                 KEY `cross_id` (`cross_id`) USING BTREE COMMENT '路口编号索引',
                                 KEY `flow_direction_code` (`flow_direction_code`) USING BTREE COMMENT '车道流向索引'
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='绿间隔信息表';

-- ----------------------------
-- Table structure for t_lane_flow_direction
-- ----------------------------
DROP TABLE IF EXISTS `t_lane_flow_direction`;
CREATE TABLE `t_lane_flow_direction` (
                                         `id` bigint NOT NULL AUTO_INCREMENT COMMENT '车道流向id自增',
                                         `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '路口id',
                                         `flow_direction_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '流向编号',
                                         `name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '流向名称',
                                         `lane_sign_id` int DEFAULT NULL COMMENT '车道流向标识id',
                                         `min_green` int DEFAULT NULL COMMENT '最小绿',
                                         `max_green` int DEFAULT NULL COMMENT '最大绿',
                                         `person_release_direction` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '行人放行方向',
                                         `sync_time` datetime DEFAULT NULL COMMENT '同步时间',
                                         `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                         `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         UNIQUE KEY `uni_cross` (`cross_id`,`flow_direction_code`) USING BTREE,
                                         KEY `key_cross_id` (`cross_id`) USING BTREE COMMENT '路口编号索引'
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC COMMENT='车道流向表（信号组）';

-- ----------------------------
-- Table structure for t_optimize_plan_config
-- ----------------------------
DROP TABLE IF EXISTS `t_optimize_plan_config`;
CREATE TABLE `t_optimize_plan_config` (
                                          `id` bigint NOT NULL AUTO_INCREMENT,
                                          `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                                          `strategy_id` bigint NOT NULL DEFAULT '0',
                                          `day_plan_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0',
                                          `scheme_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0',
                                          `time_period` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                                          `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                          PRIMARY KEY (`id`) USING BTREE,
                                          UNIQUE KEY `uniq_cross` (`cross_id`,`day_plan_code`,`scheme_code`,`time_period`) USING BTREE,
                                          KEY `idx_stragety` (`strategy_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb3 COMMENT='策略与日计划方案关联';

-- ----------------------------
-- Table structure for t_optimize_phase_item
-- ----------------------------
DROP TABLE IF EXISTS `t_optimize_phase_item`;
CREATE TABLE `t_optimize_phase_item` (
                                         `id` bigint NOT NULL AUTO_INCREMENT,
                                         `strategy_id` bigint NOT NULL DEFAULT '0' COMMENT '策略id',
                                         `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '路口编码',
                                         `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=最小空放，2=最大通过量',
                                         `phase_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0' COMMENT '相位编号',
                                         `adapt_active` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否激活自适应1=是，2=不是',
                                         `fixation_green` int NOT NULL DEFAULT '0' COMMENT '固定运行绿灯时长',
                                         `ignore_flow` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '忽略检测流向',
                                         `saturation_head_time` double(4,2) NOT NULL DEFAULT '0.00' COMMENT '饱和车头时距',
                                         `min_green` int NOT NULL DEFAULT '0' COMMENT '机动车最小绿',
                                         `initial_max_green` int NOT NULL DEFAULT '0' COMMENT '初始最大绿',
                                         `unit_extension_green` int NOT NULL DEFAULT '0' COMMENT '单位延长绿',
                                         `limit_max_green` int NOT NULL DEFAULT '0' COMMENT '极限最大绿',
                                         `max_green_growth_cycle` int NOT NULL DEFAULT '0' COMMENT '最大绿增长周期',
                                         `max_green_growth_step` int NOT NULL DEFAULT '0' COMMENT '最大绿增长步长',
                                         `warn_queue` int NOT NULL DEFAULT '0' COMMENT '预警排队长度(辆)',
                                         `phase_switch_queue` int NOT NULL DEFAULT '0' COMMENT '相位切换排队长度',
                                         `step_num` tinyint NOT NULL DEFAULT '0' COMMENT '顺序',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         UNIQUE KEY `uniq_phase` (`strategy_id`,`type`,`step_num`) USING BTREE,
                                         KEY `idx_cross` (`cross_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='策略明细';
-- ----------------------------
-- Table structure for t_day_plan
-- ----------------------------
DROP TABLE IF EXISTS `t_day_plan`;
CREATE TABLE `t_day_plan` (
                              `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                              `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口id',
                              `plan_type` int NOT NULL DEFAULT '0' COMMENT '日计划类型: 1.工作日;2.非工作日;3.一般时段',
                              `day_plan_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '日计划编号',
                              `scheme_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '方案编号',
                              `time_period` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '时段',
                              `control_mode` int DEFAULT NULL COMMENT '控制方式',
                              `center_control_mode` int DEFAULT NULL COMMENT '中心控制方式',
                              `strategy` int DEFAULT NULL COMMENT '算法策略',
                              `sync_time` datetime DEFAULT NULL COMMENT '同步时间',
                              `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                              `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                              `time_period_no` int DEFAULT NULL COMMENT '时段序号',
                              `status` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '1' COMMENT '是否逻辑删除',
                              PRIMARY KEY (`id`) USING BTREE,
                              UNIQUE KEY `uniq_cross` (`cross_id`,`day_plan_code`,`time_period_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=617 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='方案日计划';

-- ----------------------------
-- Table structure for t_cross_issue_record
-- ----------------------------
DROP TABLE IF EXISTS `t_cross_issue_record`;
CREATE TABLE `t_cross_issue_record` (
                                        `id` bigint NOT NULL COMMENT '主键id',
                                        `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '下发路口id',
                                        `cross_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '下发路口名称',
                                        `region_id` int DEFAULT NULL COMMENT '区域id',
                                        `type` int DEFAULT NULL COMMENT '下发类型',
                                        `region_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '区域名称',
                                        `department_id` int DEFAULT NULL COMMENT '部门id',
                                        `department_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '部门名称',
                                        `operate_user_id` int DEFAULT NULL COMMENT '操作人id',
                                        `operate_user` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '操作人名称',
                                        `issue_time` datetime DEFAULT NULL COMMENT '下发时间',
                                        PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='方案，日计划，调度计划下发日志表';

-- ----------------------------
-- Table structure for t_scheme
-- ----------------------------
DROP TABLE IF EXISTS `t_scheme`;
CREATE TABLE `t_scheme` (
                            `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键id',
                            `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '信号机id',
                            `name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '方案名称',
                            `scheme_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '方案编号',
                            `cycle_len` int DEFAULT NULL COMMENT '周期时长',
                            `phase_diff` int DEFAULT NULL COMMENT '相位差',
                            `status` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '1' COMMENT '状态',
                            `coordinate_phase_code` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '协调相位',
                            `sync_time` datetime DEFAULT NULL COMMENT '同步时间',
                            `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                            `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                            PRIMARY KEY (`id`) USING BTREE,
                            UNIQUE KEY `uniq_cross` (`cross_id`,`scheme_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1223 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='方案信息表';

-- ----------------------------
-- Table structure for t_lane
-- ----------------------------
DROP TABLE IF EXISTS `t_lane`;
CREATE TABLE `t_lane` (
                          `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增id',
                          `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号机编号',
                          `lane_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT '' COMMENT '车道编号',
                          `lane_sign_id` int DEFAULT NULL COMMENT '车道标识id',
                          `direction` int DEFAULT NULL COMMENT '方向\r  0北\r 1东北 2东 \r3东南\r\n4南 \r5西南 \r6西\r 7西北',
                          `type` int DEFAULT NULL COMMENT '类型 1进口 2出口 9其他',
                          `movement` int DEFAULT NULL COMMENT '流向  23左右混行 24直左右混行 43左掉\r\n99 其他 21 左混行 13 右转 12 左转 \r\n22 右混行 11 直行 44 右掉 42 直掉 \r\n35左直掉 37 直右掉 36 左右掉 38 左直右掉 \r\n31 掉头',
                          `feature` int DEFAULT NULL COMMENT '特征 3 机非混合车道\r \r\n9 其他 \r2 非机动车车道\r 1 机动车车道',
                          `variable_lane` int DEFAULT NULL COMMENT '可变车道 1是 2否',
                          `bus_lane` int DEFAULT NULL COMMENT '是否公交车道  1是 2否',
                          `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '描述',
                          `sync_time` datetime DEFAULT NULL COMMENT '同步时间',
                          `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                          `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                          PRIMARY KEY (`id`) USING BTREE,
                          KEY `key_cross_id` (`cross_id`) USING BTREE COMMENT '路口编号索引',
                          KEY `uni_lane_code` (`lane_code`) USING BTREE COMMENT '车道编号唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=1817679273981641367 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='信控车道信息';

-- ----------------------------
-- Table structure for t_dic
-- ----------------------------
DROP TABLE IF EXISTS `t_dic`;
CREATE TABLE `t_dic` (
                         `id` int NOT NULL AUTO_INCREMENT,
                         `type` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典类型',
                         `code` int NOT NULL COMMENT '车道特征值',
                         `name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '车道特征名',
                         `status` int DEFAULT NULL COMMENT '是否启用',
                         `sort` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '排序',
                         `remark` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '备注',
                         PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='字典项信息表';

-- ----------------------------
-- Table structure for t_phase
-- ----------------------------
DROP TABLE IF EXISTS `t_phase`;
CREATE TABLE `t_phase` (
                           `id` bigint NOT NULL AUTO_INCREMENT COMMENT '相位自增id',
                           `cross_id` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口id',
                           `phase_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '相位编号',
                           `phase_icon_url` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '相位图标id',
                           `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '相位名称',
                           `min_green` int DEFAULT NULL COMMENT '最小绿',
                           `max_green` int DEFAULT NULL COMMENT '最大绿',
                           `green_len` int DEFAULT NULL COMMENT '绿灯时长',
                           `green_flash_len` int DEFAULT NULL COMMENT '绿闪时长',
                           `red_yellow_len` int DEFAULT NULL COMMENT '红黄时长',
                           `yellow_len` int DEFAULT NULL COMMENT '黄灯时长',
                           `yellow_flash_len` int DEFAULT NULL COMMENT '黄闪',
                           `all_red_len` int DEFAULT NULL COMMENT '全红时长',
                           `status` int DEFAULT NULL COMMENT '是否允许优先',
                           `sync_time` datetime DEFAULT NULL COMMENT '同步时间',
                           `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                           `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                           PRIMARY KEY (`id`) USING BTREE,
                           UNIQUE KEY `unique_cross` (`cross_id`,`phase_code`) USING BTREE,
                           KEY `key_cross_id` (`cross_id`) USING BTREE COMMENT '路口索引'
) ENGINE=InnoDB AUTO_INCREMENT=3544 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='相位信息表';

-- ----------------------------
-- Table structure for t_stage_time
-- ----------------------------
DROP TABLE IF EXISTS `t_stage_time`;
CREATE TABLE `t_stage_time` (
                                `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
                                `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '路口id',
                                `scheme_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '方案编号',
                                `phase_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '相位编号',
                                `time_hour` int DEFAULT NULL COMMENT '配时时长',
                                `step_num` int NOT NULL COMMENT '步骤数',
                                PRIMARY KEY (`id`) USING BTREE,
                                UNIQUE KEY `uniq_cross` (`cross_id`,`scheme_code`,`step_num`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='阶段配时';

-- ----------------------------
-- Table structure for t_control_mode_record
-- ----------------------------
DROP TABLE IF EXISTS `t_control_mode_record`;
CREATE TABLE `t_control_mode_record` (
                                         `id` bigint NOT NULL,
                                         `signal_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '信号机编号',
                                         `cross_id` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编号',
                                         `control_mode` int NOT NULL COMMENT '控制模式',
                                         `begin_time` datetime NOT NULL COMMENT '开始时间',
                                         `end_time` datetime DEFAULT NULL COMMENT '结束时间',
                                         `create_time` datetime NOT NULL COMMENT '创建时间',
                                         `duration` int DEFAULT NULL COMMENT '执行时长',
                                         `operator_user_id` bigint DEFAULT NULL COMMENT '手动控制操作人',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         KEY `idx_controltype_crossId` (`cross_id`) USING BTREE COMMENT '路口编号索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='控制方式变更日志';

-- ----------------------------
-- Table structure for t_day_plan_issue_record
-- ----------------------------
DROP TABLE IF EXISTS `t_day_plan_issue_record`;
CREATE TABLE `t_day_plan_issue_record` (
                                           `id` bigint NOT NULL,
                                           `cross_id` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '路口id',
                                           `day_plan_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '日计划编号',
                                           `scheme_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '方案编号',
                                           `control_mode` int DEFAULT NULL COMMENT '控制方式',
                                           `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                           `time_period` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '时段',
                                           `type` int DEFAULT NULL COMMENT '1 新值 2 旧值',
                                           `group_id` bigint DEFAULT NULL COMMENT '分组',
                                           `create_time` datetime NOT NULL COMMENT '创建时间',
                                           PRIMARY KEY (`id`) USING BTREE,
                                           KEY `create_time` (`create_time`) USING BTREE COMMENT '时间索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='下发日计划历史记录';

-- ----------------------------
-- Table structure for t_phase_lane_flow_direction
-- ----------------------------
DROP TABLE IF EXISTS `t_phase_lane_flow_direction`;
CREATE TABLE `t_phase_lane_flow_direction` (
                                               `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '信号机id',
                                               `phase_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '相位编号',
                                               `flow_direction_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '车道流向id',
                                               `later_start_time` int DEFAULT NULL COMMENT '早断',
                                               `early_end_time` int DEFAULT NULL COMMENT '晚放',
                                               PRIMARY KEY (`phase_code`,`flow_direction_code`,`cross_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='相位-车道流向关联(相位关联信号组)';

-- ----------------------------
-- Table structure for t_scheme_issue_record
-- ----------------------------
DROP TABLE IF EXISTS `t_scheme_issue_record`;
CREATE TABLE `t_scheme_issue_record` (
                                         `id` bigint NOT NULL COMMENT '自增主键id',
                                         `cross_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '信号机id',
                                         `name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT '' COMMENT '方案名称',
                                         `scheme_code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '方案编号',
                                         `cycle_len` int DEFAULT NULL COMMENT '周期时长',
                                         `phase_diff` int DEFAULT NULL COMMENT '相位差',
                                         `status` int DEFAULT '1',
                                         `coordinate_phase_code` int DEFAULT NULL COMMENT '协调阶段',
                                         `coordinate_phase_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                         `coordinate_phase_url` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                         `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                         `type` int DEFAULT NULL COMMENT '1新值 2旧值',
                                         `group_id` bigint DEFAULT NULL COMMENT '分组',
                                         `stage_phase_code_chain` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '阶段相位链',
                                         `stage_phase_time_chain` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '阶段相位时长链',
                                         `stage_phase_url_chain` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin,
                                         `stage_phase_name_chain` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                         `create_time` datetime NOT NULL COMMENT '创建时间',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         KEY `create_time` (`create_time`) USING BTREE COMMENT '时间索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='下发方案信息历史日志表';

-- ----------------------------
-- Table structure for t_administrative_region
-- ----------------------------
DROP TABLE IF EXISTS `t_administrative_region`;
CREATE TABLE `t_administrative_region` (
                                           `id` bigint NOT NULL AUTO_INCREMENT,
                                           `code` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '编码',
                                           `name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '名称',
                                           `full_name` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '全称',
                                           `Level` int NOT NULL COMMENT '层级',
                                           `longitude` float(9,6) NOT NULL COMMENT '经度',
  `latitude` float(9,6) NOT NULL COMMENT '纬度',
  `zoom_level` int NOT NULL COMMENT '缩放等级',
  `status` int NOT NULL COMMENT '状态',
  `parent_id` int DEFAULT NULL COMMENT '父级ID',
  `path` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '路径',
  `order_no` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `IX_tb_administrative_region_ParentId` (`parent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12313 DEFAULT CHARSET=utf8mb3 COMMENT='智子行政区域编码表';

-- ----------------------------
-- Table structure for t_scheme_cycle_record
-- ----------------------------
DROP TABLE IF EXISTS `t_scheme_cycle_record`;
CREATE TABLE `t_scheme_cycle_record` (
                                         `id` bigint NOT NULL,
                                         `controller_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '信号机编号',
                                         `cross_id` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编号',
                                         `control_mode` int NOT NULL COMMENT '控制模式',
                                         `scheme_code` int NOT NULL COMMENT '方案编号',
                                         `begin_time` datetime(3) NOT NULL COMMENT '开始时间',
                                         `end_time` datetime(3) DEFAULT NULL COMMENT '结束时间',
                                         `create_time` datetime NOT NULL COMMENT '创建时间',
                                         `duration` int DEFAULT NULL COMMENT '持续时间',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         KEY `idx_controltype_crossId` (`cross_id`) USING BTREE COMMENT '路口编码索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='运行周期日志';

-- ----------------------------
-- Table structure for t_phase_change_record
-- ----------------------------
DROP TABLE IF EXISTS `t_phase_change_record`;
CREATE TABLE `t_phase_change_record` (
                                         `id` bigint NOT NULL,
                                         `period_id` bigint DEFAULT NULL COMMENT '所属周期',
                                         `cross_id` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编号',
                                         `control_mode` int NOT NULL COMMENT '控制模式',
                                         `scheme_code` int NOT NULL COMMENT '方案编号',
                                         `phase_code` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '相位编号',
                                         `duration` int DEFAULT NULL COMMENT '持续时间',
                                         `begin_time` datetime(3) NOT NULL COMMENT '开始时间',
                                         `end_time` datetime(3) DEFAULT NULL COMMENT '结束时间',
                                         `create_time` datetime NOT NULL COMMENT '创建时间',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         KEY `idx_controltype_crossId` (`cross_id`) USING BTREE COMMENT '路口编码索引',
                                         KEY `period_id` (`period_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='相位变更日志';

SET FOREIGN_KEY_CHECKS = 1;

select `tscr`.`id` AS `period_id`,`tscr`.`cross_id` AS `cross_id`,`tscr`.`duration` AS `duration`,`tscr`.`control_mode` AS `control_mode`,`td`.`name` AS `control_mode_name`,`tscr`.`begin_time` AS `begin_time`,`tscr`.`end_time` AS `end_time`,'1' AS `table_name` from (`t_scheme_cycle_record` `tscr` left join `t_dic` `td` on(((`td`.`type` = '8') and (`tscr`.`control_mode` = `td`.`code`)))) union all select `tcmr`.`id` AS `period_id`,`tcmr`.`cross_id` AS `cross_id`,`tcmr`.`duration` AS `duration`,`tcmr`.`control_mode` AS `control_mode`,`td`.`name` AS `control_mode_name`,`tcmr`.`begin_time` AS `begin_time`,`tcmr`.`end_time` AS `end_time`,'2' AS `table_name` from (`t_control_mode_record` `tcmr` left join `t_dic` `td` on(((`td`.`type` = '8') and (`tcmr`.`control_mode` = `td`.`code`)))) where (`tcmr`.`control_mode` in ('11','12','13'))

CREATE VIEW `scheme_change_log_view` AS (select `tscr`.`id` AS `period_id`,`tscr`.`cross_id` AS `cross_id`,`tscr`.`duration` AS `duration`,`tscr`.`control_mode` AS `control_mode`,`td`.`name` AS `control_mode_name`,`tscr`.`begin_time` AS `begin_time`,`tscr`.`end_time` AS `end_time`,'1' AS `table_name` from (`standard_sophon`.`t_scheme_cycle_record` `tscr` left join `standard_sophon`.`t_dic` `td` on (`td`.`type` = '8') and (`tscr`.`control_mode` = `td`.`code`))) union  all (select `tcmr`.`id` AS `period_id`,`tcmr`.`cross_id` AS `cross_id`,`tcmr`.`duration` AS `duration`,`tcmr`.`control_mode` AS `control_mode`,`td`.`name` AS `control_mode_name`,`tcmr`.`begin_time` AS `begin_time`,`tcmr`.`end_time` AS `end_time`,'2' AS `table_name` from (`standard_sophon`.`t_control_mode_record` `tcmr` left join `standard_sophon`.`t_dic` `td` on (`td`.`type` = '8') and (`tcmr`.`control_mode` = `td`.`code`)) where (`tcmr`.`control_mode` in ('11','12','13')))