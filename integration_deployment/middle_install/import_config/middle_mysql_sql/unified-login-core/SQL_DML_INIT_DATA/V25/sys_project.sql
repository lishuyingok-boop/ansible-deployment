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

 Date: 20/08/2025 15:38:33
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
-- Records of sys_project
-- ----------------------------
BEGIN;
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (1, '统一权限管理平台', '0001', 'applicationManage', 'unified-login', 1, 'http://10.110.104.81:9000/tbd/common/aa5e48ea24554e6083a2e36311ba5c30.jpg', 1, '', '', 1, '2022-07-21 11:24:44', '超级管理员', 1, '2025-05-13 09:54:19', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (2, '可视化中心', '0002', 'http://10.110.104.135/visualCenter/', 'visualCenter', 1, 'http://10.110.104.81:9000/tbd/common/ce4e000a04904e4293b493de3b7ee0ca.jpg', 2, '', '', 1, '2025-05-12 18:15:55', '管理员', 1, '2025-08-20 15:14:35', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (3, '数据统计分析2.0', '0003', 'http://10.110.104.135/dataStatistical/', 'dataStatistical', 1, 'http://10.110.104.81:9000/tbd/common/942ebe21dd75405c82a1a90c7b0b4162.jpg', 2, '', '', 1, '2025-05-12 18:45:41', '王雪薇', 2, '2025-08-20 15:14:35', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (4, '统一信控平台2.1', '0004', 'http://43.144.244.4/tyxk/', 'sophon-standard', 1, 'http://10.110.104.81:9000/tbd/common/1f7455b487ce454092786414d0837405.jpg', 1, '', '', 1, '2025-05-12 18:46:32', '王雪薇', 2, '2025-08-20 15:16:55', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (5, 'YOCO 智能交通信号优化系统', '0005', 'http://43.144.244.4/YOCO/', 'YOCO', 1, 'http://10.110.104.81:9000/tbd/common/def93d2054ab48598041be20055d5d07.jpg', 1, '', '', 1, '2025-05-12 18:47:07', '王雪薇', 2, '2025-08-20 15:17:01', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (6, '配置中心', '0006', 'http://43.144.244.4/configuration/', 'pzzx', 1, 'http://10.110.104.81:9000/tbd/common/50fcf115505a4885b3bf0d6e1052cbdf.jpg', 1, '', '', 1, '2025-05-12 18:47:40', '王雪薇', 2, '2025-08-20 15:17:06', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (7, '数据统计分析1.0', '0007', 'http://10.110.104.135/dataAnalysis/', 'dataAnalysis', 1, 'http://10.110.104.81:9000/tbd/common/7e6077161690450fb6a3b465b118648e.jpg', 2, '', '', 1, '2025-05-13 15:06:49', '王雪薇', 2, '2025-08-20 15:14:30', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (8, '统一运维平台', '0008', 'http://10.110.104.135/uom/', 'uom', 1, 'http://10.110.104.81:9000/tbd/common/e438bd096dc44640ace3c763f67b100f.jpg', 2, '', '', 1, '2025-05-14 11:00:47', '王雪薇', 2, '2025-08-20 15:14:20', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (9, '违法管理平台', '0009', 'http://10.110.104.135/illegalManage/', 'imp', 1, 'http://10.110.104.81:9000/tbd/common/23015b08563d4f289d8e69c9a95bf614.jpg', 2, '', '', 1, '2025-05-14 15:56:57', '王雪薇', 2, '2025-08-20 15:14:18', '王雪薇', 2, 0);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (10, '智路视频分析平台', '0010', 'http://10.110.104.135/ivam/', 'ivam', 1, 'http://10.110.104.81:9000/tbd/common/3ee54c85bbc84217b13484e9a5719d6c.jpg', 2, '', '', 1, '2025-05-14 18:04:55', '王雪薇', 2, '2025-08-20 15:13:49', '王雪薇', 2, 1);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (11, '通感智能体', '0011', 'http://10.110.104.135/MCweb/', 'rtids', 1, 'http://10.110.104.81:9000/tbd/common/e04b1bb410834a69a78ecf19d189352f.jpg', 2, '', '', 1, '2025-05-14 18:08:04', '王雪薇', 2, '2025-08-20 15:13:51', '王雪薇', 2, 1);
INSERT INTO `sys_project` (`id`, `project_name`, `project_code`, `project_url`, `project_alias`, `project_type`, `icon`, `project_status`, `developer`, `remark`, `sort`, `create_time`, `create_user`, `create_user_id`, `update_time`, `update_user`, `update_user_id`, `del_flag`) VALUES (12, '通感智能体报警监测与管理中心', '0012', 'http://10.110.104.135/detectionCenter/', 'McWebDetectionCenter', 1, 'http://10.110.104.81:9000/tbd/common/2d57325246e2471ca96087c1fca578f2.jpg', 2, '', '', 1, '2025-05-14 18:08:27', '王雪薇', 2, '2025-08-20 15:13:54', '王雪薇', 2, 1);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
