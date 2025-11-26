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

 Date: 20/08/2025 15:37:48
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='角色和菜单关联表';

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 6);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 7);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 8);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 9);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 13);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 10);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 12);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 11);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 46);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 47);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 48);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 49);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 50);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 51);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 52);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 53);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 54);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 55);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 56);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 57);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 9);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 10);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 12);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 17);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 18);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 19);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 20);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 21);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 23);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 22);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 24);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 27);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 28);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 30);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 29);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 25);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 26);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 31);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 32);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 33);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 34);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 35);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 36);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 45);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 37);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 38);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 41);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 42);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 43);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 44);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 39);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (3, 40);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 46);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 47);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 48);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 49);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 50);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 51);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 52);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 53);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 55);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 54);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 56);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 57);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 70);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 71);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 72);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 73);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 75);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 74);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 9);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 10);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 12);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 17);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 18);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 19);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 14);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 15);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 16);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 20);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 21);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 22);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 23);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 24);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 26);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 28);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 29);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 30);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 27);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 25);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 31);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 32);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 33);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 34);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 35);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 36);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 45);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 37);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 38);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 39);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 40);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 41);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 42);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 43);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 44);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 85);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 86);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 89);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 88);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 87);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 90);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 92);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 91);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 76);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 78);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 79);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 80);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 77);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 81);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 82);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 84);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 83);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 58);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 60);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 62);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 61);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 63);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 64);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 59);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 65);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 66);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 69);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 68);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (4, 67);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
