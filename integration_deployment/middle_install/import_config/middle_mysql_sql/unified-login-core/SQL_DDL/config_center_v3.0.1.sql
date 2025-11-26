/*
 Navicat Premium Dump SQL

 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : 10.110.104.61:3306
 Source Schema         : config_center

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 16/05/2025 09:45:47
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_login_background
-- ----------------------------
DROP TABLE IF EXISTS `sys_login_background`;
CREATE TABLE `sys_login_background` (
                                        `project_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '项目ID',
                                        `project_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '项目名称',
                                        `icon_url` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '登录首页-icon图标地址',
                                        `background_picture_url` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '登录首页-背景图片地址'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='登录页图标及背景图片地址信息';

-- ----------------------------
-- Table structure for t_cross_lane_position
-- ----------------------------
DROP TABLE IF EXISTS `t_cross_lane_position`;
CREATE TABLE `t_cross_lane_position` (
                                         `lane_id` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车道ID',
                                         `cross_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口ID',
                                         `turn_direction` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '转向',
                                         `out_in_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '进出口类型，枚举值in/out',
                                         `position` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '方向',
                                         `lane_length` int DEFAULT NULL COMMENT '车道长度，单位米'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='大数据暂用勿删';

-- ----------------------------
-- Table structure for t_gz_berth
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_berth`;
CREATE TABLE `t_gz_berth` (
                              `id` bigint NOT NULL AUTO_INCREMENT,
                              `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
                              `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '编码',
                              `device_id` bigint NOT NULL COMMENT '设备id',
                              `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                              `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='泊位表';

-- ----------------------------
-- Table structure for t_gz_device
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_device`;
CREATE TABLE `t_gz_device` (
                               `id` bigint NOT NULL AUTO_INCREMENT,
                               `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备名称',
                               `type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备类型1=停车摄像头，2=机动车违停，3=非机动车违法，4=诱导屏，5=全息路口',
                               `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备编码',
                               `pole_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '杆号',
                               `lng` double(10,6) DEFAULT NULL COMMENT '经度',
                               `lat` double(10,6) DEFAULT NULL COMMENT '纬度',
                               `online_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '在线状态，1=在线，0=离线',
                               `direction` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '方向',
                               `video_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
                               `nvr_ip` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '监控设备ip',
                               `nvr_port` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '监控设备端口号',
                               `nvr_tcp_port` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备私有服务协议port',
                               `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户名',
                               `nvr_pwd` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '监控设备密码',
                               `nvr_user` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '监控用户名',
                               `dev_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '监控设备设备厂商类型 HK，DH',
                               `park_id` bigint NOT NULL DEFAULT '0' COMMENT '所属车场id',
                               `road_id` bigint NOT NULL DEFAULT '0' COMMENT '所属道路id',
                               `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='设备表';

-- ----------------------------
-- Table structure for t_gz_non_motor_illegal_record
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_non_motor_illegal_record`;
CREATE TABLE `t_gz_non_motor_illegal_record` (
                                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                                 `road_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '道路编码',
                                                 `device_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备号',
                                                 `pole_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '杆号',
                                                 `plate` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车牌号',
                                                 `plate_color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车牌颜色',
                                                 `car_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车辆类型',
                                                 `car_color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车辆颜色',
                                                 `car_brand` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车辆品牌',
                                                 `illegal_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '违法类型\r\n201 非机动车逆行\r\n204 非机动车未佩戴头盔\r\n206 非机动车占用机动车道\r\n',
                                                 `illegal_enterprise` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '违法企业',
                                                 `illegal_date_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '违法抓拍时间',
                                                 `record_date_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '记录时间',
                                                 `opr_num` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'oprNum',
                                                 `day_key` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '日期key,ps:20220804',
                                                 `hour_key` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '小时key,ps:14',
                                                 `province` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '省份编码',
                                                 `city` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '市编码',
                                                 `district` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '区编码',
                                                 PRIMARY KEY (`id`) USING BTREE,
                                                 UNIQUE KEY `uniq_opr` (`opr_num`) USING BTREE,
                                                 KEY `idx_key` (`day_key`,`hour_key`,`road_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1753969292193404282 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='非机动车违法记录';

-- ----------------------------
-- Table structure for t_gz_park_record
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_park_record`;
CREATE TABLE `t_gz_park_record` (
                                    `id` bigint NOT NULL AUTO_INCREMENT,
                                    `park_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车场编码',
                                    `road_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '道路编码',
                                    `berth_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '泊位号',
                                    `device_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备号',
                                    `pole_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '杆号',
                                    `plate` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车牌号',
                                    `plate_color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车牌颜色',
                                    `car_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆类型',
                                    `car_color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆颜色',
                                    `car_brand` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆品牌',
                                    `entry_opr_num` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '入场oprNum',
                                    `entry_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '入场时间',
                                    `out_opr_num` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '出厂oprNum',
                                    `out_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '出厂时间',
                                    `is_timeout` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否超时，0=否，1=是，生成超时违法记录时更新',
                                    `park_duration` int DEFAULT NULL COMMENT '停车分钟数',
                                    `beyond_time` int DEFAULT NULL COMMENT '超出分钟数',
                                    `day_key` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '日期key,ps:20220804',
                                    `hour_key` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '小时key,ps:14',
                                    `day_of_week` tinyint(1) NOT NULL DEFAULT '0' COMMENT '周几',
                                    `province` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '省份编码',
                                    `city` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '市编码',
                                    `district` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '区编码',
                                    PRIMARY KEY (`id`) USING BTREE,
                                    UNIQUE KEY `uniq_entry_opr` (`entry_opr_num`) USING BTREE,
                                    KEY `idx_day` (`day_key`,`hour_key`,`road_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1740623365 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='停车记录';

-- ----------------------------
-- Table structure for t_gz_parking_road
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_parking_road`;
CREATE TABLE `t_gz_parking_road` (
                                     `id` bigint NOT NULL AUTO_INCREMENT,
                                     `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
                                     `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '编码',
                                     `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '类型，1=车场，2=道路',
                                     `lng` double(10,6) DEFAULT NULL COMMENT '经度',
                                     `lat` double(10,6) DEFAULT NULL COMMENT '纬度',
                                     `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                     `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='车场、道路表';

-- ----------------------------
-- Table structure for t_gz_pull_date
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_pull_date`;
CREATE TABLE `t_gz_pull_date` (
                                  `id` bigint NOT NULL AUTO_INCREMENT,
                                  `pull_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '拉取类型，1=违法数据，2=停车数据',
                                  `pull_date` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '拉取时间戳',
                                  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for t_gz_report_error
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_report_error`;
CREATE TABLE `t_gz_report_error` (
                                     `id` bigint NOT NULL AUTO_INCREMENT,
                                     `record_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=违法，2=预警',
                                     `road_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '道路编码',
                                     `device_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '设备编码',
                                     `park_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车场编码',
                                     `hpzl` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '号牌种类',
                                     `berth_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '泊位编码',
                                     `plate` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车牌号',
                                     `plate_color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车牌颜色',
                                     `road_no` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车道号',
                                     `car_type` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆类型',
                                     `car_color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆颜色',
                                     `car_brand` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆品牌',
                                     `car_model` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车型',
                                     `illegal_type` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '违法类型',
                                     `illegal_date_time` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '违法时间',
                                     `warn_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '预警id',
                                     `opr_num` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT 'oprnum',
                                     `zqmj` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '执勤民警',
                                     `clfl` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆分类',
                                     `illUrl` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '图片url',
                                     `pole_code` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '杆号',
                                     `wfdz` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '违法地址',
                                     `wrong_time` int NOT NULL DEFAULT '0' COMMENT '错误次数',
                                     `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='上报交警失败数据';

-- ----------------------------
-- Table structure for t_gz_vehicle_illegal_record
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_vehicle_illegal_record`;
CREATE TABLE `t_gz_vehicle_illegal_record` (
                                               `id` bigint NOT NULL AUTO_INCREMENT,
                                               `road_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '道路编码',
                                               `park_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车场编码',
                                               `device_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备号',
                                               `pole_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '杆号',
                                               `berth_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '泊位号',
                                               `plate` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车牌号',
                                               `plate_color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车牌颜色',
                                               `road_no` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车道号',
                                               `car_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车辆类型',
                                               `car_color` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车辆颜色',
                                               `car_brand` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车辆品牌',
                                               `car_model` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车型',
                                               `illegal_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '违法类型',
                                               `sub_illegal_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '违法类型补充',
                                               `illegal_date_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '违法抓拍时间',
                                               `record_date_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '记录时间',
                                               `opr_num` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'oprNum',
                                               `day_key` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '日期key,ps:20220804',
                                               `hour_key` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '小时key,ps:14',
                                               `province` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '省份编码',
                                               `city` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '市编码',
                                               `district` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '区编码',
                                               PRIMARY KEY (`id`) USING BTREE,
                                               UNIQUE KEY `uniq_opr` (`opr_num`) USING BTREE,
                                               KEY `idx_day` (`day_key`,`hour_key`,`road_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1759059304015556620 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='机动车违法记录';

-- ----------------------------
-- Table structure for t_gz_warning_record
-- ----------------------------
DROP TABLE IF EXISTS `t_gz_warning_record`;
CREATE TABLE `t_gz_warning_record` (
                                       `id` bigint NOT NULL AUTO_INCREMENT,
                                       `road_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '道路编码',
                                       `park_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车场编码',
                                       `device_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '设备编号',
                                       `pole_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '杆号',
                                       `berth_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '泊位号',
                                       `plate` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车牌号',
                                       `plate_color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车牌颜色',
                                       `road_no` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车道号',
                                       `car_type` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆类型',
                                       `car_color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆颜色',
                                       `car_brand` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车辆品牌',
                                       `car_model` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车型',
                                       `illegal_type` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '违法类型',
                                       `illegal_date_time` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '违法抓拍时间',
                                       `record_date_time` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '记录时间',
                                       `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=未违法，2=已违法',
                                       `opr_num` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT 'oprNum',
                                       `day_key` varchar(8) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0' COMMENT '日期key',
                                       `hour_key` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0' COMMENT '小时key',
                                       `province` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '省',
                                       `city` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '市',
                                       `district` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '区',
                                       PRIMARY KEY (`id`) USING BTREE,
                                       UNIQUE KEY `uniq_opr` (`opr_num`) USING BTREE,
                                       KEY `indx_day` (`day_key`,`hour_key`,`road_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1746193173074543709 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='预警记录表';

-- ----------------------------
-- Table structure for t_phase_flow
-- ----------------------------
DROP TABLE IF EXISTS `t_phase_flow`;
CREATE TABLE `t_phase_flow` (
                                `id` bigint NOT NULL AUTO_INCREMENT,
                                `cross_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '路口编码',
                                `phase_code` int NOT NULL DEFAULT '0' COMMENT '相位编码',
                                `traffic_flow` tinyint(1) NOT NULL DEFAULT '1' COMMENT '车道流向，1=直，2=左，3=右',
                                `direction` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '东，南，西，北',
                                `type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0,1,2',
                                `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                `create_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建人id',
                                `create_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '创建人姓名',
                                PRIMARY KEY (`id`) USING BTREE,
                                UNIQUE KEY `uniq_phase` (`cross_code`,`phase_code`,`traffic_flow`,`direction`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='相位对应车道流向';

-- ----------------------------
-- Table structure for t_wf_wftc_msg_temp
-- ----------------------------
DROP TABLE IF EXISTS `t_wf_wftc_msg_temp`;
CREATE TABLE `t_wf_wftc_msg_temp` (
                                      `id` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
                                      `sbbh` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `hpzl` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `hpys` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `hphm` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfdz` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `ypsj` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfxw` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `fxjg` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `bj` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for t_wf_wftc_xlq_temp
-- ----------------------------
DROP TABLE IF EXISTS `t_wf_wftc_xlq_temp`;
CREATE TABLE `t_wf_wftc_xlq_temp` (
                                      `id` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
                                      `sbbh` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zqmj` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `clfl` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `hpzl` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `hphm` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `xzqh` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfdd` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `lddm` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `ddms` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfdz` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfsj` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfsj1` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfxw` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `scz` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `bzz` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpsl` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpwjm` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpstr1` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpstr2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpstr3` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `wfspdz` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `fxjg` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `tpfs` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpurl1` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpurl2` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `zpurl3` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `tzsh` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `tzrq` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `scxh` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      `msg_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
                                      PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for sys_organ_flag
-- ----------------------------
DROP TABLE IF EXISTS `sys_organ_flag`;
CREATE TABLE `sys_organ_flag` (
                                  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
                                  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                  `create_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '创建人',
                                  `create_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建人id',
                                  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                  `update_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '更新人',
                                  `update_user_id` bigint NOT NULL DEFAULT '0' COMMENT '更新人id',
                                  `del_flag` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='机构标签';

-- ----------------------------
-- Table structure for t_eoc_event_detector_category_trans
-- ----------------------------
DROP TABLE IF EXISTS `t_eoc_event_detector_category_trans`;
CREATE TABLE `t_eoc_event_detector_category_trans` (
                                                       `id` bigint NOT NULL AUTO_INCREMENT,
                                                       `lane_attribute` tinyint(1) NOT NULL COMMENT '1=进口，2=出口',
                                                       `detector_type` tinyint(1) NOT NULL COMMENT '1=近，2=远',
                                                       `detector_category` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '识别区类型',
                                                       PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='eoc识别区类型转换';

-- ----------------------------
-- Table structure for t_event_detector_category
-- ----------------------------
DROP TABLE IF EXISTS `t_event_detector_category`;
CREATE TABLE `t_event_detector_category` (
                                             `id` int NOT NULL AUTO_INCREMENT,
                                             `name` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '分类名称',
                                             `code` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '分类编码',
                                             `flag` int NOT NULL,
                                             `create_time` datetime DEFAULT NULL,
                                             `update_time` datetime DEFAULT NULL,
                                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='检测区类型';

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
                            `id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
                            `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '角色名称',
                            `role_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '角色编码',
                            `project_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '所属应用集合',
                            `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '角色状态（1启用 2禁用）',
                            `del_flag` tinyint(1) NOT NULL DEFAULT '0' COMMENT '删除标志（0代表存在 1代表删除）',
                            `create_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '创建者',
                            `create_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建者id',
                            `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                            `update_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '更新者',
                            `update_user_id` bigint NOT NULL DEFAULT '0' COMMENT '更新者id',
                            `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                            `remark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '描述',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='角色信息表';

-- ----------------------------
-- Table structure for sys_safe_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_safe_config`;
CREATE TABLE `sys_safe_config` (
                                   `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                   `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=会话超时策略，2=账号锁定策略，3=集成页跳转策略，4=密码策略',
                                   `safe_config` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '内容',
                                   `update_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '创建人',
                                   `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
                                   `update_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建人id',
                                   PRIMARY KEY (`id`) USING BTREE,
                                   UNIQUE KEY `uniq_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=347 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='安全设置';

-- ----------------------------
-- Table structure for sys_organ
-- ----------------------------
DROP TABLE IF EXISTS `sys_organ`;
CREATE TABLE `sys_organ` (
                             `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                             `organ_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '机构名称',
                             `organ_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '机构编码',
                             `organ_type` tinyint DEFAULT NULL COMMENT '1-机构 2-职位',
                             `organ_label` bigint NOT NULL DEFAULT '0' COMMENT '机构标签',
                             `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '上级机构id',
                             `principal` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '负责人',
                             `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
                             `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                             `create_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '创建人',
                             `create_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建人id',
                             `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
                             `update_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '更新人',
                             `update_user_id` bigint NOT NULL COMMENT '更新人id',
                             `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注',
                             `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '省',
                             `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '市',
                             `district` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '区',
                             `del_flag` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除，0=否，1=是',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='机构';

-- ----------------------------
-- Table structure for sys_project
-- ----------------------------
DROP TABLE IF EXISTS `sys_project`;
CREATE TABLE `sys_project` (
                               `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                               `project_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '工程名称',
                               `project_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '工程编码',
                               `project_url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '工程地址',
                               `project_alias` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '别名',
                               `project_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '应用类型，1=内部应用，2=外部应用',
                               `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '应用图表',
                               `project_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '应用状态，1=启用，2=禁用',
                               `developer` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '开发单位',
                               `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '描述',
                               `sort` int NOT NULL DEFAULT '1' COMMENT '排序',
                               `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `create_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '创建人',
                               `create_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建人id',
                               `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               `update_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '更新人',
                               `update_user_id` bigint NOT NULL DEFAULT '0' COMMENT '更新人id',
                               `del_flag` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除，0=否，1=是',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='应用';

-- ----------------------------
-- Table structure for t_cross_trunkline
-- ----------------------------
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
                                     `key_cross_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
                                     `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                     `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='干线表';

-- ----------------------------
-- Table structure for t_eoc_cross
-- ----------------------------
DROP TABLE IF EXISTS `t_eoc_cross`;
CREATE TABLE `t_eoc_cross` (
                               `id` int NOT NULL AUTO_INCREMENT,
                               `intersection_guid` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT 'guid',
                               `code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口编码',
                               `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口名称',
                               `region` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '所在地区',
                               `feature` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口特征',
                               `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                               `update_time` datetime DEFAULT NULL COMMENT '修改时间',
                               `flag` int DEFAULT NULL,
                               `is_key` int DEFAULT NULL COMMENT '是否关键路口',
                               `longitude` double(18,15) DEFAULT NULL,
                               `latitude` double(18,15) DEFAULT NULL,
                               PRIMARY KEY (`id`) USING BTREE,
                               UNIQUE KEY `uniq_code` (`code`) USING BTREE,
                               UNIQUE KEY `uniq_guid` (`intersection_guid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=474 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='eoc路口';

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
                            `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
                            `login_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '登录账号',
                            `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户昵称',
                            `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户邮箱',
                            `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '手机号码',
                            `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '头像路径',
                            `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '密码',
                            `salt` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '盐加密',
                            `status` tinyint(1) DEFAULT '1' COMMENT '帐号状态（1正常 2停用）',
                            `del_flag` tinyint(1) DEFAULT '0' COMMENT '删除标志（0代表存在 1代表删除）',
                            `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '最后登录IP',
                            `login_date` timestamp NULL DEFAULT NULL COMMENT '最后登录时间',
                            `pwd_update_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '密码最后更新时间',
                            `update_first_pwd` tinyint(1) NOT NULL DEFAULT '2' COMMENT '是否修改了初始密码，1=是，2=否',
                            `manager_flag` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '管理员标识',
                            `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '图片url',
                            `data_authority_type` tinyint DEFAULT NULL COMMENT '数据权限 1-全组织数据 2-所在部门数据 3-所在部门及其下属部门数据 4-本人数据',
                            `token_version` tinyint DEFAULT '1' COMMENT 'tocken版本',
                            `create_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
                            `create_user_id` bigint DEFAULT NULL COMMENT '创建者id',
                            `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                            `update_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
                            `update_user_id` bigint DEFAULT NULL COMMENT '更新者id',
                            `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户信息表';

-- ----------------------------
-- Table structure for sys_user_organ
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_organ`;
CREATE TABLE `sys_user_organ` (
                                  `user_id` bigint NOT NULL COMMENT '用户id',
                                  `organ_id` bigint NOT NULL COMMENT '机构id'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户关联机构';

-- ----------------------------
-- Table structure for t_device
-- ----------------------------
DROP TABLE IF EXISTS `t_device`;
CREATE TABLE `t_device` (
                            `id` bigint NOT NULL AUTO_INCREMENT,
                            `code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备编号',
                            `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '设备名称',
                            `uniq_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '唯一编码',
                            `cross_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '路口编码',
                            `lng` double(17,14) DEFAULT NULL COMMENT '经度',
                            `lat` double(17,14) DEFAULT NULL COMMENT '纬度',
                            `high` double(12,9) DEFAULT NULL COMMENT '高度',
                            `type` tinyint(1) DEFAULT NULL COMMENT '设备类型\r\n1:全场景感知摄像机（多目）\r\n2:全息感知设备（雷视）\r\n3:信号控制机\r\n4:行人检测相机\r\n5:卡口相机\r\n6:智能人行灯杆\r\n7:主控机',
                            `video_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '实时视频url',
                            `nvr_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '监控设备ip',
                            `nvr_port` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '监控设备端口号',
                            `nvr_tcp_port` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '设备私有服务协议port',
                            `user_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户名',
                            `nvr_pwd` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '监控设备密码',
                            `nvr_user` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '监控用户名',
                            `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                            `dev_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '监控设备厂商类型',
                            `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                            `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '设备状态 0在线 1离线',
                            `jurisdiction` bigint NOT NULL DEFAULT '0' COMMENT '管辖单位id',
                            `jurisdiction_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '管辖单位名称',
                            `manufacturer` bigint NOT NULL DEFAULT '0' COMMENT '设备厂商id',
                            `manufacturer_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备厂商名称',
                            `maintenance` bigint NOT NULL DEFAULT '0' COMMENT '维保单位id',
                            `maintenance_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '维保单位名称',
                            `principal` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '负责人',
                            `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '负责人电话',
                            `net_operator` tinyint(1) NOT NULL DEFAULT '1' COMMENT '网络运营商',
                            PRIMARY KEY (`id`) USING BTREE,
                            UNIQUE KEY `uniq_code` (`code`,`cross_code`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=679 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='设备表';

-- ----------------------------
-- Table structure for t_cross_trunklinenode
-- ----------------------------
DROP TABLE IF EXISTS `t_cross_trunklinenode`;
CREATE TABLE `t_cross_trunklinenode` (
                                         `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                         `line_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '干线code',
                                         `cross_code` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路口code',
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
                                         `direct_phases_id` bigint DEFAULT NULL COMMENT '正向相位id',
                                         `reverse_phases_id` bigint DEFAULT NULL COMMENT '反向相位id',
                                         PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='干线节点表';

-- ----------------------------
-- Table structure for t_event_detector
-- ----------------------------
DROP TABLE IF EXISTS `t_event_detector`;
CREATE TABLE `t_event_detector` (
                                    `id` bigint NOT NULL AUTO_INCREMENT,
                                    `guid` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'guid',
                                    `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '检测区属性名称',
                                    `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '类型，1=近，2=远',
                                    `isenable` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否启用，1=启用，2=关闭，无效',
                                    `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态，1=已设，2=未设',
                                    `detection_way` tinyint(1) NOT NULL DEFAULT '1' COMMENT '检测方式，1=触发检测，2=占用检测',
                                    `detection_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '检测区类型，1=多边形检测区，2=线条型检测区',
                                    `coordinate_set` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '经纬度坐标集合',
                                    `cross_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '路口编码',
                                    `lane_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '车道编码',
                                    `direction` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '方向',
                                    `event_category` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '识别区类型',
                                    PRIMARY KEY (`id`) USING BTREE,
                                    UNIQUE KEY `uniq_guid` (`guid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2961 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='车道事件检测区';

-- ----------------------------
-- Table structure for t_dic
-- ----------------------------
DROP TABLE IF EXISTS `t_dic`;
CREATE TABLE `t_dic` (
                         `id` bigint NOT NULL AUTO_INCREMENT,
                         `type` tinyint(1) NOT NULL COMMENT '1=控制模式，2=路口类型，3=车道进出口，4=车道属性，5=车道流向',
                         `value` int NOT NULL COMMENT '值',
                         `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名称',
                         PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='属性字典';

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
                                 `user_id` bigint NOT NULL COMMENT '用户ID',
                                 `role_id` bigint NOT NULL COMMENT '角色ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户和角色关联表';

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
                            `id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
                            `menu_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '菜单code',
                            `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
                            `parent_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '父级菜单code',
                            `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父级菜单id',
                            `project_id` bigint NOT NULL DEFAULT '0' COMMENT '所属项目',
                            `sort` int NOT NULL DEFAULT '0' COMMENT '显示顺序',
                            `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '图标',
                            `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '请求地址',
                            `menu_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '菜单类型（1菜单 2按钮）',
                            `sub_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '子类型，0=无，1=外链',
                            `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '菜单状态（1启用 2禁用）',
                            `create_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '创建者',
                            `create_user_id` bigint NOT NULL COMMENT '创建者id',
                            `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                            `update_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '更新者',
                            `update_user_id` bigint NOT NULL COMMENT '更新者id',
                            `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                            `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注',
                            `del_flag` tinyint(1) NOT NULL DEFAULT '0' COMMENT '删除标记',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=139 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='菜单表';

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
                                 `role_id` bigint NOT NULL COMMENT '角色ID',
                                 `menu_id` bigint NOT NULL COMMENT '菜单ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='角色和菜单关联表';

-- ----------------------------
-- Table structure for t_cross
-- ----------------------------
DROP TABLE IF EXISTS `t_cross`;
CREATE TABLE `t_cross` (
                           `id` int NOT NULL AUTO_INCREMENT,
                           `area_id` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                           `cross_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '路口编号',
                           `eoc_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT 'EOC路口编号',
                           `signal_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '信控机编号',
                           `cross_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '路口名称',
                           `address` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                           `longitude` float(12,9) NOT NULL COMMENT '经度',
  `latitude` float(12,9) NOT NULL COMMENT '纬度',
  `status` int DEFAULT NULL,
  `gps_mode` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '1 84坐标系;2 BD - 09：百度坐标偏移标准，Baidu Map使用;3 GCJ02坐标系 火星坐标系 中国坐标偏移标准，Google Map、高德、腾讯使用;4 西安80坐标系; 5 北京54坐标',
  `flag` int NOT NULL DEFAULT '1',
  `remark` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `spell_cross` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `administrative_region_id` int NOT NULL COMMENT '区域ID',
  `image_path` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `key_intersection` int NOT NULL COMMENT '是否关键路口',
  `cross_mode` int NOT NULL COMMENT '路口特征ID',
  `control_mode` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `dept` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '部门编号',
  `Xkjcs` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `sub_area` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '信控子区域',
  `sync_time` datetime DEFAULT NULL COMMENT '最近同步时间',
  `creater` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '创建者',
  `createTime` datetime NOT NULL COMMENT '创建时间',
  `unit` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '单位',
  `sub_dept` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '子部门名称',
  `department_id` int DEFAULT NULL COMMENT '部门Id',
  `create_user_id` int DEFAULT NULL COMMENT '创建人Id',
  `update_user_id` int DEFAULT NULL COMMENT '更新人Id',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `current_phase` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '增加当前相位字段',
  `display_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `order_no` int DEFAULT NULL COMMENT '顺序号',
  `with3D` int DEFAULT NULL COMMENT '是否包含3D',
  `own_service_id` bigint DEFAULT NULL COMMENT '所属系统ID',
  `signal_system_cross_code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '信控系统路口编号',
  `altitude` float DEFAULT '0' COMMENT '路口海拔高度（米）',
  `own_region_id` varchar(128) DEFAULT NULL COMMENT '所属区域ID',
  `own_region_name` varchar(100) DEFAULT NULL COMMENT '所属区域名称',
  `own_sub_region_id` varchar(128) DEFAULT NULL COMMENT '所属子区ID',
  `own_sub_region_name` varchar(100) DEFAULT NULL COMMENT '所属子区名称',
  `grade` int DEFAULT NULL COMMENT '路口等级',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2794 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='路口表';

-- ----------------------------
-- Table structure for t_lane_event_detector
-- ----------------------------
DROP TABLE IF EXISTS `t_lane_event_detector`;
CREATE TABLE `t_lane_event_detector` (
                                         `id` bigint NOT NULL AUTO_INCREMENT,
                                         `lane_id` bigint NOT NULL DEFAULT '0' COMMENT '车道表Id',
                                         `category_id` bigint NOT NULL DEFAULT '0' COMMENT '车道检测器分类表Id',
                                         `code` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '编码',
                                         `points` varchar(2000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '点集合',
                                         `shape` tinyint(1) NOT NULL DEFAULT '0' COMMENT '形状',
                                         `flag` tinyint(1) NOT NULL DEFAULT '1',
                                         `create_time` datetime NOT NULL COMMENT '创建时间',
                                         `update_time` datetime NOT NULL COMMENT '修改时间',
                                         `create_user_id` bigint DEFAULT NULL COMMENT '创建人Id',
                                         `update_user_id` bigint DEFAULT NULL COMMENT '修改人Id',
                                         PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=351 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='车道事件检测区';

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log` (
                           `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                           `login_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '登录账号',
                           `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '姓名',
                           `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '操作名称',
                           `project_alias` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '操作别名',
                           `opt_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '操作类型',
                           `opt_result` tinyint(1) NOT NULL DEFAULT '1' COMMENT '操作结果',
                           `opt_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '操作时间',
                           `ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'ip地址',
                           `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
                           `menu_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
                           PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=287 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for t_crossing_line
-- ----------------------------
DROP TABLE IF EXISTS `t_crossing_line`;
CREATE TABLE `t_crossing_line` (
                                   `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                                   `from_crossing_id` bigint NOT NULL DEFAULT '0' COMMENT '起始路口Id',
                                   `to_crossing_id` bigint NOT NULL DEFAULT '0' COMMENT '结束路口Id',
                                   `length` double(9,3) NOT NULL DEFAULT '0.000',
                                   `coordinate_blob` blob NOT NULL COMMENT '路线坐标点集合',
                                   `flag` tinyint(1) DEFAULT '1',
                                   `create_user_id` bigint NOT NULL DEFAULT '0' COMMENT '创建人Id',
                                   `create_time` datetime NOT NULL COMMENT '创建时间',
                                   `update_user_id` bigint NOT NULL DEFAULT '0' COMMENT '修改人Id',
                                   `update_time` datetime NOT NULL COMMENT '修改时间',
                                   `from_crossing_direction` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                                   `to_crossing_direction` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                                   PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1678235833775296589 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for t_lane
-- ----------------------------
DROP TABLE IF EXISTS `t_lane`;
CREATE TABLE `t_lane` (
                          `id` int NOT NULL AUTO_INCREMENT,
                          `eoc_cross_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT 'eoc路口编码',
                          `guid` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT 'guid',
                          `lane_id` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '车道编号',
                          `lane_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                          `begin_longitude` double(9,6) NOT NULL,
                          `begin_latitude` double(9,6) NOT NULL,
                          `end_longitude` double(9,6) NOT NULL,
                          `end_latitude` double(9,6) NOT NULL,
                          `status` int NOT NULL DEFAULT '0',
                          `flag` int NOT NULL DEFAULT '1',
                          `remark` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                          `lane_feature_value` int NOT NULL COMMENT '车道特征:1:机动车车道,2 非机动车车道,3机非混合车道,4：应急车道，9其他',
                          `recognition_length` int NOT NULL COMMENT '识别区长度',
                          `lane_attribute_value` int NOT NULL COMMENT '车道类型：1:进口,2:出口,3进/出口，9:其它',
                          `direction` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '分布方向',
                          `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          PRIMARY KEY (`id`) USING BTREE,
                          UNIQUE KEY `uniq_guid` (`guid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12745 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='车道表';

-- ----------------------------
-- Table structure for t_lane_flow
-- ----------------------------
DROP TABLE IF EXISTS `t_lane_flow`;
CREATE TABLE `t_lane_flow` (
                               `id` int NOT NULL AUTO_INCREMENT,
                               `cross_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                               `lane_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                               `flow_id` int NOT NULL DEFAULT '0' COMMENT '车道流向 1=直行，2=左转，3=右转，4=左掉头，5=向左合流，6=向右合流，7=右掉头',
                               `flag` int DEFAULT '1',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14145 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for sys_region
-- ----------------------------
DROP TABLE IF EXISTS `sys_region`;
CREATE TABLE `sys_region` (
                              `id` bigint NOT NULL AUTO_INCREMENT,
                              `region_code` varchar(8) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                              `region_name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                              `parent_code` varchar(8) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
                              `region_sort` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3534 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Table structure for t_administrative_region
-- ----------------------------
DROP TABLE IF EXISTS `t_administrative_region`;
CREATE TABLE `t_administrative_region` (
                                           `Id` int NOT NULL AUTO_INCREMENT,
                                           `code` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '编码',
                                           `name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '名称',
                                           `full_name` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '全称',
                                           `level` int NOT NULL COMMENT '层级',
                                           `longitude` double(9,6) NOT NULL COMMENT '经度',
                                           `latitude` double(9,6) NOT NULL COMMENT '纬度',
                                           `zoom_level` int NOT NULL COMMENT '缩放等级',
                                           `status` int NOT NULL COMMENT '状态',
                                           `parent_id` int DEFAULT NULL COMMENT '父级ID',
                                           `path` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '路径',
                                           `order_no` int NOT NULL COMMENT '排序',
                                           PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12312 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='行政区域';

SET FOREIGN_KEY_CHECKS = 1;
