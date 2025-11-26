-- 修改 sort 字段：非空且默认值为0
ALTER TABLE t_phase
    ADD COLUMN sort int(11) NOT NULL DEFAULT 0 COMMENT '排序号';

-- 修改 is_locked 字段：非空且默认值为0（0未锁定1锁定）
ALTER TABLE t_phase
    ADD COLUMN is_locked int(11) NOT NULL DEFAULT 0 COMMENT '是否锁定（0未锁定1锁定）';

ALTER TABLE t_plan_priority
    ADD COLUMN backup_flow_direction_code varchar(10) NULL COMMENT '备用信号组编码' AFTER coordinate_blob,
ADD COLUMN backup_flow_direction_name varchar(20) NULL COMMENT '备用信号组名称' AFTER backup_flow_direction_code,
ADD COLUMN backup_phase_code varchar(10) NULL COMMENT '备用相位编码' AFTER backup_flow_direction_name,
ADD COLUMN backup_phase_name varchar(20) NULL COMMENT '备用相位名称' AFTER backup_phase_code,
ADD COLUMN video_code varchar(10) NULL COMMENT '视频流向编码' AFTER backup_flow_direction_name,
ADD COLUMN status tinyint(1) NULL  DEFAULT 1 COMMENT '是否启用 1 启用 0 未启用' AFTER video_code;

UPDATE t_dic SET name='指定相位', en_name='Specified phase', status=1, sort='001', remark='优先控制类型' WHERE type='30' AND code=1;
UPDATE t_dic SET name='方案相位', en_name='Scheme phase', status=2, sort='002', remark='优先控制类型' WHERE type='30' AND code=2;
UPDATE t_dic SET name='单进口', en_name='Single import', status=2, sort='003', remark='优先控制类型' WHERE type='30' AND code=3;
UPDATE t_dic SET name='单信号组', en_name='Single signal group', status=2, sort='004', remark='优先控制类型' WHERE type='30' AND code=4;

ALTER TABLE t_holographic_trunk_phase_item ADD COLUMN pedestrian_min_green int NULL COMMENT '行人最小绿' AFTER step_num
