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

 Date: 20/08/2025 15:39:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of sys_organ_flag
-- ----------------------------
BEGIN;
INSERT INTO `sys_organ_flag` (`id`, `name`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (1, '标签1', '2022-07-20 16:24:43', '超级管理员', 1, '2022-07-20 16:24:43', '超级管理员', 1, 0);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
