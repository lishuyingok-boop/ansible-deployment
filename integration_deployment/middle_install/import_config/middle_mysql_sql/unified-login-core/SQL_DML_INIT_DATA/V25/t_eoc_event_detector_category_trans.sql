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

 Date: 20/08/2025 15:39:03
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of t_eoc_event_detector_category_trans
-- ----------------------------
BEGIN;
INSERT INTO `t_eoc_event_detector_category_trans` (`id`, `lane_attribute`, `detector_type`, `detector_category`) VALUES (1, 1, 1, '002');
INSERT INTO `t_eoc_event_detector_category_trans` (`id`, `lane_attribute`, `detector_type`, `detector_category`) VALUES (2, 1, 2, '001');
INSERT INTO `t_eoc_event_detector_category_trans` (`id`, `lane_attribute`, `detector_type`, `detector_category`) VALUES (3, 2, 1, '003');
INSERT INTO `t_eoc_event_detector_category_trans` (`id`, `lane_attribute`, `detector_type`, `detector_category`) VALUES (4, 2, 2, '004');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
