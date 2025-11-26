
ALTER TABLE `t_dic`
    ADD COLUMN `en_name` varchar(128) NOT NULL DEFAULT '' COMMENT '英文名称' ;

ALTER TABLE `t_green_space`
    ADD COLUMN `lost_green_flash_len` int NOT NULL COMMENT '绿闪',
    ADD COLUMN `lost_red_yellow_len` int NOT NULL COMMENT '红黄',
    ADD COLUMN `lost_yellow_len` int NOT NULL COMMENT '黄灯',
    ADD COLUMN `lost_yellow_flash_len` int NOT NULL COMMENT '黄闪',
    ADD COLUMN `lost_all_red_len` int NOT NULL COMMENT '全红' ;
