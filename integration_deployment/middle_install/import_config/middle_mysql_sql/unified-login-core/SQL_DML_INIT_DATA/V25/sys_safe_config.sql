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

 Date: 20/08/2025 15:38:47
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of sys_safe_config
-- ----------------------------
BEGIN;
INSERT INTO `sys_safe_config` (`id`, `type`, `safe_config`, `update_user`, `update_time`, `update_user_id`) VALUES (1, 1, '{\"time\":6,\"timeUnit\":4}', '王雪薇', '2024-06-25 16:49:21', 105);
INSERT INTO `sys_safe_config` (`id`, `type`, `safe_config`, `update_user`, `update_time`, `update_user_id`) VALUES (2, 2, '{\"lockMinute\":1,\"section\":10,\"wrongTime\":9}', '王雪薇', '2024-06-25 16:49:21', 105);
INSERT INTO `sys_safe_config` (`id`, `type`, `safe_config`, `update_user`, `update_time`, `update_user_id`) VALUES (3, 3, '{\"jumpType\":2}', '王雪薇', '2024-06-25 16:49:21', 105);
INSERT INTO `sys_safe_config` (`id`, `type`, `safe_config`, `update_user`, `update_time`, `update_user_id`) VALUES (4, 4, '{\"charCheck\":[4,2],\"length\":4,\"limit\":1,\"needUpdateFirstPwd\":1,\"periodType\":1,\"timeUnit\":3}', '王雪薇', '2024-06-25 16:49:21', 105);
INSERT INTO `sys_safe_config` (`id`, `type`, `safe_config`, `update_user`, `update_time`, `update_user_id`) VALUES (5, 5, '{\"section\":10,\"wrongTime\":3}', '王雪薇', '2024-06-25 16:49:21', 105);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
