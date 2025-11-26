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

 Date: 20/08/2025 15:39:33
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
-- Records of sys_login_background
-- ----------------------------
BEGIN;
INSERT INTO `sys_login_background` (`project_id`, `project_name`, `icon_url`, `background_picture_url`) VALUES ('unified_login', '统一权限管理平台', 'http://10.110.104.81:9000/tbd/common/cde70967cf1c4168bac5e06de7db56b6.jpg', 'http://10.110.104.70:9002/pictures/background.png');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
