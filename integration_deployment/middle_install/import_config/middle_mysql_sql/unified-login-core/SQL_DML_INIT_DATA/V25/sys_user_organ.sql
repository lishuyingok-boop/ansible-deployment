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

 Date: 20/08/2025 15:38:17
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_user_organ
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_organ`;
CREATE TABLE `sys_user_organ` (
  `user_id` bigint NOT NULL COMMENT '用户id',
  `organ_id` bigint NOT NULL COMMENT '机构id'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户关联机构';

-- ----------------------------
-- Records of sys_user_organ
-- ----------------------------
BEGIN;
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (1, 1);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (3, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (4, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (7, 6);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (8, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (14, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (15, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (16, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (17, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (23, 1);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (24, 73);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (25, 73);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (26, 73);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (27, 73);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (28, 73);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (29, 73);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (33, 7);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (34, 7);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (5, 3);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (9, 3);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (2, 3);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (6, 6);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (12, 3);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (18, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (20, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (21, 2);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (31, 4);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (32, 7);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (11, 3);
INSERT INTO `sys_user_organ` (`user_id`, `organ_id`) VALUES (13, 3);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
