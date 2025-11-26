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

 Date: 20/08/2025 15:38:40
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of sys_organ
-- ----------------------------
BEGIN;
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (1, '互通', '21305', NULL, 1, 0, '', 1, '2023-08-04 18:06:43', '超级管理员', 1, '2023-08-04 18:06:43', '超级管理员', 1, '', '110000', '110100', '110108', 0);
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (2, '软件', '2130501', NULL, 1, 1, '', 1, '2025-05-12 18:29:05', '管理员', 1, '2025-05-12 18:29:05', '管理员', 1, '', '110000', '110100', '110108', 0);
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (3, '前端', '213050101', NULL, 1, 2, '', 1, '2025-05-12 18:32:32', '管理员', 1, '2025-05-12 18:32:32', '管理员', 1, '', '110000', '110100', '110108', 0);
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (4, '后端', '213050102', NULL, 1, 2, '', 1, '2025-05-12 19:32:08', '王雪薇', 2, '2025-05-12 19:33:12', '王雪薇', 2, '', '110000', '110100', '110108', 0);
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (5, '互通1', '21306', NULL, 1, 0, '', 1, '2025-05-13 09:58:42', '管理员', 1, '2025-05-13 10:02:13', '管理员', 1, '', '110000', '110100', '110101', 1);
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (6, '产品', '2130502', NULL, 1, 1, '', 1, '2025-05-13 10:08:43', '王雪薇', 2, '2025-05-13 10:08:43', '王雪薇', 2, '', '110000', '110100', '110108', 0);
INSERT INTO `sys_organ` (`id`, `organ_name`, `organ_code`, `organ_type`, `organ_label`, `parent_id`, `principal`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `remark`, `province`, `city`, `district`, `del_flag`) VALUES (7, '测试', '2130503', NULL, 1, 1, '', 1, '2025-05-14 09:48:30', '王雪薇', 2, '2025-05-14 09:48:30', '王雪薇', 2, '', '110000', '110100', '110108', 0);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
