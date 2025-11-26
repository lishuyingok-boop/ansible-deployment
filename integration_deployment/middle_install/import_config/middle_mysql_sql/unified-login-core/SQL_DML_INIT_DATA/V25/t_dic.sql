/*
 Navicat Premium Dump SQL

 Source Server         : 腾讯云
 Source Server Type    : MySQL
 Source Server Version : 80037 (8.0.37)
 Source Host           : 62.234.199.196:3306
 Source Schema         : standard_config_center

 Target Server Type    : MySQL
 Target Server Version : 80037 (8.0.37)
 File Encoding         : 65001

 Date: 20/08/2025 15:38:10
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of t_dic
-- ----------------------------
BEGIN;
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (1, 1, 21, '单点多时段定时控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (2, 1, 13, '特殊控制-全部黄闪');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (3, 1, 12, '特殊控制-全红');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (4, 1, 11, '特殊控制-关灯');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (5, 1, 31, '线协调控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (6, 1, 52, '干预控制-锁定阶段控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (7, 1, 51, '干预控制-手动控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (8, 1, 53, '干预控制-指定方案');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (9, 1, -1, '无模式');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (10, 1, 22, '单点感应控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (11, 1, 41, '区域协调控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (12, 1, 23, '单点自适应控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (13, 1, 24, '单点全息自适应控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (14, 1, 54, '干预控制-指定相位');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (15, 1, 99, '脱机');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (16, 1, 32, '全息线协调控制');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (17, 2, 42, '斜交路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (18, 2, 51, '多路路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (19, 2, 41, '十字形路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (20, 2, 34, '错位Y形路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (21, 2, 32, 'Y形路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (22, 2, 31, 'T形路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (23, 2, 21, '路段');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (25, 2, 0, '环形交叉口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (26, 2, 99, '其它');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (27, 2, 33, '错位T形路口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (28, 3, 1, '进口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (29, 3, 9, '其它');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (30, 3, 2, '出口');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (31, 4, 3, '机非混合车道');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (32, 4, 9, '其他');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (33, 4, 2, '非机动车车道');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (34, 4, 1, '机动车车道');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (35, 5, 23, '左右混行');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (36, 5, 24, '直左右混行');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (37, 5, 4, '左掉头');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (38, 5, 99, '其他');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (39, 5, 21, '直左混行');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (40, 5, 3, '右转');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (41, 5, 2, '左转');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (42, 5, 22, '直右混行');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (43, 5, 1, '直行');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (44, 5, 5, '向左合流');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (45, 5, 6, '向右合流');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (46, 5, 7, '右掉头');
INSERT INTO `t_dic` (`id`, `type`, `value`, `name`) VALUES (47, 2, 11, '匝道，出入口');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
