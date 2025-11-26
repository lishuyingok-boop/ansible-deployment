ALTER TABLE `t_cross`
    ADD COLUMN `cross_label_value` varchar(100) DEFAULT NULL  COMMENT '路口标签';


ALTER TABLE sys_project
    ADD COLUMN language_default VARCHAR(10)  NOT NULL DEFAULT 'zh-CN' COMMENT '语言' AFTER sort;
ALTER TABLE sys_project
    ADD COLUMN language_support VARCHAR(100)  NOT NULL DEFAULT '["en-US","zh-CN"]' COMMENT '支持语言列表' AFTER sort;