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

 Date: 20/08/2025 15:38:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of sys_role
-- ----------------------------
BEGIN;
INSERT INTO `sys_role` (`id`, `role_name`, `role_code`, `project_ids`, `status`, `del_flag`, `create_user`, `create_user_id`, `create_time`, `update_user`, `update_user_id`, `update_time`, `remark`) VALUES (1, '统一权限全部管理员', '000100013', '[1]', 1, 0, '超级管理员', 1, '2022-09-13 10:42:59', 'cuiguangyue', 128, '2025-05-12 18:36:07', '全部菜单');
INSERT INTO `sys_role` (`id`, `role_name`, `role_code`, `project_ids`, `status`, `del_flag`, `create_user`, `create_user_id`, `create_time`, `update_user`, `update_user_id`, `update_time`, `remark`) VALUES (2, '全息路口权限', '2', '[5,7,1,6,2,4]', 1, 0, '王雪薇', 2, '2025-05-12 18:42:26', 'cuiguangyue', 128, '2025-05-14 14:21:40', '');
INSERT INTO `sys_role` (`id`, `role_name`, `role_code`, `project_ids`, `status`, `del_flag`, `create_user`, `create_user_id`, `create_time`, `update_user`, `update_user_id`, `update_time`, `remark`) VALUES (3, '信控权限', '3', '[5,1,6,4]', 1, 0, '王雪薇', 2, '2025-05-12 19:31:32', 'cuiguangyue', 128, '2025-05-13 14:27:19', '');
INSERT INTO `sys_role` (`id`, `role_name`, `role_code`, `project_ids`, `status`, `del_flag`, `create_user`, `create_user_id`, `create_time`, `update_user`, `update_user_id`, `update_time`, `remark`) VALUES (4, '全息路口补充权限', '4', '[9,8,3]', 1, 0, '王雪薇', 2, '2025-05-14 14:22:04', 'cuiguangyue', 128, '2025-05-14 17:59:57', '');
INSERT INTO `sys_role` (`id`, `role_name`, `role_code`, `project_ids`, `status`, `del_flag`, `create_user`, `create_user_id`, `create_time`, `update_user`, `update_user_id`, `update_time`, `remark`) VALUES (5, '魔盒管理员', '5', '[11,10,12]', 1, 1, '王雪薇', 2, '2025-05-14 18:10:03', '王雪薇', 5, '2025-08-20 15:10:54', '');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
