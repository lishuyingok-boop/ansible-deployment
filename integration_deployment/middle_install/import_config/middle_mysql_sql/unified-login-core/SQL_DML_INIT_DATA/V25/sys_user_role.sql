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

 Date: 20/08/2025 15:38:03
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户和角色关联表';

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
BEGIN;
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (1, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (3, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (4, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (7, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (7, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (8, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (14, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (14, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (15, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (16, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (17, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (33, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (34, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (5, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (5, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (5, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (5, 4);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (9, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (9, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (9, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (9, 4);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (2, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (2, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (2, 4);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (6, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (6, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (6, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (6, 4);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (12, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (12, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (18, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (18, 4);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (20, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (21, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (21, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (31, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (31, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (32, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (32, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (11, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (11, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (11, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (13, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (13, 2);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (13, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (13, 4);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
