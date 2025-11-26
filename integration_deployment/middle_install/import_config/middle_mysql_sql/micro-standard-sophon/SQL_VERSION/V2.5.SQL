-- 新加视频管理表

CREATE TABLE `t_video_device` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `master_controller_id` varchar(50) DEFAULT NULL COMMENT '主控机ID',
  `master_controller_name` varchar(100) DEFAULT NULL COMMENT '主控机名称',
  `cross_id` varchar(50) DEFAULT NULL COMMENT '关联路口ID',
  `cross_name` varchar(100) DEFAULT NULL COMMENT '关联路口名称',
  `cross_status` tinyint DEFAULT NULL COMMENT '关联路口状态(0未关联,1已关联)',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_cross` (`cross_id`,`cross_name`) USING BTREE,
  KEY `idx_controller` (`master_controller_id`,`master_controller_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COMMENT='主控设备表';


CREATE TABLE `t_video_monitor` (
   `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
   `monitor_name` varchar(100) NOT NULL COMMENT '监控名称',
   `monitor_code` varchar(50) NOT NULL COMMENT '监控编号',
   `direction` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '方向（北/南/东/西）',
   `master_controller_id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '主控机ID',
   `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
   `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
   PRIMARY KEY (`id`),
   KEY `idx_controller_id` (`master_controller_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COMMENT='监控设备表';

ALTER TABLE `t_cross`
    ADD COLUMN `cross_label_value` varchar(100) DEFAULT NULL  COMMENT '路口标签';

ALTER TABLE `t_signal_status_record`
    ADD COLUMN `confirm` tinyint(1) DEFAULT 0 COMMENT '是否确认 0 未确认，1已确认',
		ADD COLUMN  `send_time` datetime DEFAULT NULL COMMENT '推送时间',
		ADD COLUMN  `send` tinyint(1) DEFAULT 0 COMMENT '是否推送 0 未推送，1已推送',
		ADD COLUMN  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
        ADD COLUMN `del` tinyint(1) DEFAULT 0 COMMENT '是否删除 0 未删除，1已删除';
ALTER TABLE t_detector
    ADD COLUMN switch_status tinyint(1) NOT NULL DEFAULT 1 COMMENT '检测器开关 1 开启 0 关闭' AFTER no_req_mandatory_stage;
ALTER TABLE `t_detector`
    MODIFY COLUMN `detector_no` varchar(11) NOT NULL COMMENT '检测器序号' AFTER `cross_id`;