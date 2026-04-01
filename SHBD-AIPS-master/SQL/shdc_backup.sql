/*
 Navicat Premium Dump SQL

 Source Server         : shdc_backup
 Source Server Type    : MySQL
 Source Server Version : 80018 (8.0.18)
 Source Host           : 103.210.237.234:3306
 Source Schema         : shdc_backup

 Target Server Type    : MySQL
 Target Server Version : 80018 (8.0.18)
 File Encoding         : 65001

 Date: 21/08/2025 15:00:21
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for announcement
-- ----------------------------
DROP TABLE IF EXISTS `announcement`;
CREATE TABLE `announcement`  (
  `ac_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '公告表自增ID',
  `ac_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告来源',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '发布账号',
  `time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `context` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告内容',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`ac_id`) USING BTREE,
  INDEX `FK_announcement_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `FK_announcement_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '公告信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of announcement
-- ----------------------------
INSERT INTO `announcement` VALUES (1, '国家卫生健康委关于樱花多酚等11种“三新食品”的公告 (2025年第3号)', '国家卫生健康委员会', 1, 'admin', '2025-05-24 00:00:00', '根据《中华人民共和国食品安全法》规定，审评机构组织专家对樱花多酚等2种物质申请作为新食品原料，过氧化物酶等6种物质申请作为食品添加剂新品种，二十二酰胺等3种物质申请作为食品相关产品新品种的安全性评估材料进行审查并通过。\n\n特此公告。', '2025-05-24 17:13:42');
INSERT INTO `announcement` VALUES (2, '国家卫生健康委员会关于瑞士乳杆菌R0052等53种“三新食品”的公告', '国家卫生健康委', 1, 'admin', '2025-05-24 00:00:00', ' 根据《食品安全法》规定，审评机构组织专家对瑞士乳杆菌R0052等4种新食品原料、三赞胶等21种食品添加剂新品种、辛酸锌等28种食品相关产品新品种的安全性评估材料审查并通过。\n \n    特此公告。\n ', '2025-05-24 17:14:47');
INSERT INTO `announcement` VALUES (3, '认监委关于发布新版《有机产品认证实施规则》的公告', '认监委', 1, 'admin', '2025-05-24 00:00:00', '  为进一步完善有机产品认证制度，规范有机产品认证活动，保证认证活动的一致性和有效性，根据《中华人民共和国认证认可条例》和《有机产品认证管理办法》（质检总局令第155号）等规定，认监委对2014年4月23日发布的《有机产品认证实施规则》（认监委2014年第11号公告）进行了修订，现将修订后的《有机产品认证实施规则》（以下称新版《有机产品认证实施规则》）予以公布，并就有关事项公告如下：\n \n    一、新版《有机产品认证实施规则》自2020年1月1日起实施。各机构应尽快依据新版《有机产品认证实施规则》修订管理体系文件，并做好新版《有机产品认证实施规则》和GB/T 19630-2019《有机产品生产、加工、标识与管理体系要求》国家标准的宣贯。\n \n    二、自2020年1月1日起，认证机构对新申请有机产品认证企业及已获认证企业的认证活动均需依据新版《有机产品认证实施规则》执行。\n \n    三、认监委2014年第11号公告自2020年1月1日起废止。', '2025-05-24 17:15:24');

-- ----------------------------
-- Table structure for article
-- ----------------------------
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article`  (
  `article_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `upload_time` datetime NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `article_download_time` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`article_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article
-- ----------------------------

-- ----------------------------
-- Table structure for consult
-- ----------------------------
DROP TABLE IF EXISTS `consult`;
CREATE TABLE `consult`  (
  `consult_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `consult_user` bigint(20) NOT NULL,
  `consultant` bigint(20) NULL DEFAULT NULL,
  `ask_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `consultation_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `answer_time` datetime NULL DEFAULT NULL,
  `advice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`consult_id`) USING BTREE,
  INDEX `consult_user`(`consult_user` ASC) USING BTREE,
  INDEX `consultant`(`consultant` ASC) USING BTREE,
  CONSTRAINT `consult_ibfk_1` FOREIGN KEY (`consult_user`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `consult_ibfk_2` FOREIGN KEY (`consultant`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of consult
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (6, 'tb_feedbacks', '反馈表单', NULL, NULL, 'Feedback', 'crud', 'element-plus', 'com.shdc.UserService', 'UserService', 'feedback', '反馈中心', 'CaoDu', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23', NULL);
INSERT INTO `gen_table` VALUES (8, 'medical_record', '电子病历表', NULL, NULL, 'MedicalRecord', 'crud', 'element-plus', 'com.shdc.system', 'system', 'record', '电子病历', 'ruoyi', '0', '/', '{\"parentMenuId\":0}', 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58', NULL);
INSERT INTO `gen_table` VALUES (10, 'news', '新闻表', NULL, NULL, 'News', 'crud', 'element-plus', 'com.shdc', 'news', 'news', '新闻', 'ruoyi', '0', '/', '{\"parentMenuId\":2169}', 'admin', '2025-08-20 14:58:49', '', '2025-08-20 14:59:50', NULL);
INSERT INTO `gen_table` VALUES (12, 'news', '新闻表', NULL, NULL, 'News', 'crud', '', 'com.shdc.system', 'system', 'news', '新闻', 'ruoyi', '0', '/', NULL, 'admin', '2025-08-20 14:58:52', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (14, 'news', '新闻表', NULL, NULL, 'News', 'crud', '', 'com.shdc.system', 'system', 'news', '新闻', 'ruoyi', '0', '/', NULL, 'admin', '2025-08-20 14:58:54', '', NULL, NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint(20) NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 140 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (40, 6, 'fd_id', '反馈id', 'bigint', 'Long', 'fdId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (41, 6, 'fb_type', '反馈类型', 'int', 'Long', 'fbType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', 'feedback_type', 2, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (42, 6, 'fb_content', '反馈内容', 'text', 'String', 'fbContent', '0', '0', '1', '1', '1', '1', '0', 'LIKE', 'textarea', '', 3, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (43, 6, 'image', '反馈图片', 'varchar(255)', 'String', 'image', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'imageUpload', '', 4, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (44, 6, 'fb_status', '处理状态', 'int', 'Long', 'fbStatus', '0', '0', '0', '0', '0', '1', '1', 'EQ', 'radio', 'feedback_status', 5, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (45, 6, 'fb_result', '处理结果说明', 'varchar(2000)', 'String', 'fbResult', '0', '0', '0', '0', '0', '1', '0', 'LIKE', 'textarea', '', 6, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (46, 6, 'submit_time', '提交时间', 'timestamp', 'Date', 'submitTime', '0', '0', '0', '0', '0', '1', '0', 'EQ', 'datetime', '', 7, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (47, 6, 'resolve_time', '处理时间', 'timestamp', 'Date', 'resolveTime', '0', '0', '0', '0', '0', '1', '0', 'EQ', 'datetime', '', 8, 'admin', '2025-05-22 14:27:59', '', '2025-05-22 15:13:23');
INSERT INTO `gen_table_column` VALUES (51, 8, 'record_id', '病历ID', 'bigint', 'Long', 'recordId', '1', '1', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (52, 8, 'patient_name', '患者姓名', 'varchar(30)', 'String', 'patientName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (53, 8, 'doctor_name', '医生姓名', 'varchar(30)', 'String', 'doctorName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (54, 8, 'dept_name', '科室名称', 'enum(\'内科\',\'外科\',\'儿科\',\'妇产科\',\'眼科\',\'耳鼻喉科\',\'口腔科\',\'皮肤科\',\'中医科\',\'急诊科\',\'重症医学科\',\'康复科\',\'麻醉科\',\'医学影像科\',\'检验科\',\'药剂科\',\'其他\')', 'String', 'deptName', '0', '0', '1', '1', '1', '0', '1', 'LIKE', 'radio', 'dept_name', 4, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (55, 8, 'record_title', '病历标题', 'varchar(80)', 'String', 'recordTitle', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 5, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (56, 8, 'record_content', '病历详细内容', 'text', 'String', 'recordContent', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'editor', '', 6, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (57, 8, 'record_type', '病历类型', 'enum(\'门诊\',\'住院\',\'急诊\',\'体检\',\'其他\')', 'String', 'recordType', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'radio', 'record_type', 7, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (58, 8, 'visit_date', '就诊日期', 'datetime', 'Date', 'visitDate', '0', '0', '1', '1', '1', '1', '1', 'BETWEEN', 'datetime', '', 8, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (59, 8, 'diagnosis', '诊断结果', 'varchar(255)', 'String', 'diagnosis', '0', '0', '0', '1', '1', '0', '0', 'EQ', 'input', '', 9, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (60, 8, 'treatment', '治疗方案', 'varchar(255)', 'String', 'treatment', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 10, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (61, 8, 'prescription', '处方信息', 'text', 'String', 'prescription', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'textarea', '', 11, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (62, 8, 'status', '病历状态', 'enum(\'草稿\',\'正式\',\'归档\')', 'String', 'status', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'radio', 'record_status', 12, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (63, 8, 'is_encrypted', '是否加密', 'tinyint(1)', 'Integer', 'isEncrypted', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', 'is_encrypted', 13, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (64, 8, 'access_level', '访问级别', 'enum(\'仅主治医生\',\'科室可见\',\'全院可见\')', 'String', 'accessLevel', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'radio', 'access_level', 14, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (65, 8, 'created_time', '创建时间(默认当前时间)', 'datetime', 'Date', 'createdTime', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'datetime', '', 15, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (66, 8, 'updated_time', '更新时间(自动更新)', 'datetime', 'Date', 'updatedTime', '0', '0', '0', '0', '0', '1', '0', 'EQ', 'datetime', '', 16, 'admin', '2025-07-26 20:11:54', '', '2025-07-27 11:20:58');
INSERT INTO `gen_table_column` VALUES (68, 10, 'news_id', '新闻表自增ID', 'bigint(20)', 'Long', 'newsId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-08-20 14:58:50', '', '2025-08-20 14:59:50');
INSERT INTO `gen_table_column` VALUES (70, 10, 'news_title', '新闻标题', 'varchar(255)', 'String', 'newsTitle', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-08-20 14:58:51', '', '2025-08-20 14:59:51');
INSERT INTO `gen_table_column` VALUES (72, 10, 'author', '新闻作者', 'varchar(100)', 'String', 'author', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-08-20 14:58:52', '', '2025-08-20 14:59:51');
INSERT INTO `gen_table_column` VALUES (74, 12, 'news_id', '新闻表自增ID', 'bigint(20)', 'Long', 'newsId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-08-20 14:58:53', '', NULL);
INSERT INTO `gen_table_column` VALUES (76, 10, 'user_id', '用户ID', 'bigint(20)', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-08-20 14:58:53', '', '2025-08-20 14:59:51');
INSERT INTO `gen_table_column` VALUES (78, 12, 'news_title', '新闻标题', 'varchar(255)', 'String', 'newsTitle', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-08-20 14:58:53', '', NULL);
INSERT INTO `gen_table_column` VALUES (80, 10, 'username', '发布账号', 'varchar(50)', 'String', 'username', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2025-08-20 14:58:54', '', '2025-08-20 14:59:52');
INSERT INTO `gen_table_column` VALUES (82, 12, 'author', '新闻作者', 'varchar(100)', 'String', 'author', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-08-20 14:58:54', '', NULL);
INSERT INTO `gen_table_column` VALUES (84, 10, 'time', '发布时间', 'datetime', 'Date', 'time', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2025-08-20 14:58:54', '', '2025-08-20 14:59:52');
INSERT INTO `gen_table_column` VALUES (86, 14, 'news_id', '新闻表自增ID', 'bigint(20)', 'Long', 'newsId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-08-20 14:58:54', '', NULL);
INSERT INTO `gen_table_column` VALUES (88, 12, 'user_id', '用户ID', 'bigint(20)', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-08-20 14:58:55', '', NULL);
INSERT INTO `gen_table_column` VALUES (90, 10, 'context', '文章内容', 'text', 'String', 'context', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 7, 'admin', '2025-08-20 14:58:55', '', '2025-08-20 14:59:52');
INSERT INTO `gen_table_column` VALUES (92, 14, 'news_title', '新闻标题', 'varchar(255)', 'String', 'newsTitle', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-08-20 14:58:55', '', NULL);
INSERT INTO `gen_table_column` VALUES (94, 10, 'image', '封面图路径（如 /uploads/news/123.jpg）', 'varchar(255)', 'String', 'image', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'imageUpload', '', 8, 'admin', '2025-08-20 14:58:55', '', '2025-08-20 14:59:53');
INSERT INTO `gen_table_column` VALUES (96, 12, 'username', '发布账号', 'varchar(50)', 'String', 'username', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2025-08-20 14:58:56', '', NULL);
INSERT INTO `gen_table_column` VALUES (98, 14, 'author', '新闻作者', 'varchar(100)', 'String', 'author', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-08-20 14:58:56', '', NULL);
INSERT INTO `gen_table_column` VALUES (100, 10, 'area', '内容分区', 'int(11)', 'Long', 'area', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-08-20 14:58:56', '', '2025-08-20 14:59:53');
INSERT INTO `gen_table_column` VALUES (102, 12, 'time', '发布时间', 'datetime', 'Date', 'time', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2025-08-20 14:58:56', '', NULL);
INSERT INTO `gen_table_column` VALUES (104, 14, 'user_id', '用户ID', 'bigint(20)', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-08-20 14:58:57', '', NULL);
INSERT INTO `gen_table_column` VALUES (106, 12, 'context', '文章内容', 'text', 'String', 'context', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 7, 'admin', '2025-08-20 14:58:57', '', NULL);
INSERT INTO `gen_table_column` VALUES (108, 10, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-08-20 14:58:57', '', '2025-08-20 14:59:54');
INSERT INTO `gen_table_column` VALUES (110, 14, 'username', '发布账号', 'varchar(50)', 'String', 'username', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2025-08-20 14:58:57', '', NULL);
INSERT INTO `gen_table_column` VALUES (112, 12, 'image', '封面图路径（如 /uploads/news/123.jpg）', 'varchar(255)', 'String', 'image', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'imageUpload', '', 8, 'admin', '2025-08-20 14:58:57', '', NULL);
INSERT INTO `gen_table_column` VALUES (114, 14, 'time', '发布时间', 'datetime', 'Date', 'time', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2025-08-20 14:58:57', '', NULL);
INSERT INTO `gen_table_column` VALUES (116, 14, 'context', '文章内容', 'text', 'String', 'context', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 7, 'admin', '2025-08-20 14:58:58', '', NULL);
INSERT INTO `gen_table_column` VALUES (118, 12, 'area', '内容分区', 'int(11)', 'Long', 'area', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-08-20 14:58:58', '', NULL);
INSERT INTO `gen_table_column` VALUES (120, 10, 'url', NULL, 'varchar(100)', 'String', 'url', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-08-20 14:58:58', '', '2025-08-20 14:59:54');
INSERT INTO `gen_table_column` VALUES (122, 14, 'image', '封面图路径（如 /uploads/news/123.jpg）', 'varchar(255)', 'String', 'image', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'imageUpload', '', 8, 'admin', '2025-08-20 14:58:58', '', NULL);
INSERT INTO `gen_table_column` VALUES (124, 12, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-08-20 14:58:58', '', NULL);
INSERT INTO `gen_table_column` VALUES (126, 10, 'link', NULL, 'varchar(100)', 'String', 'link', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-08-20 14:58:59', '', '2025-08-20 14:59:54');
INSERT INTO `gen_table_column` VALUES (128, 12, 'url', NULL, 'varchar(100)', 'String', 'url', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-08-20 14:58:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (130, 14, 'area', '内容分区', 'int(11)', 'Long', 'area', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-08-20 14:58:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (132, 12, 'link', NULL, 'varchar(100)', 'String', 'link', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-08-20 14:58:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (134, 14, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-08-20 14:59:00', '', NULL);
INSERT INTO `gen_table_column` VALUES (136, 14, 'url', NULL, 'varchar(100)', 'String', 'url', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-08-20 14:59:00', '', NULL);
INSERT INTO `gen_table_column` VALUES (138, 14, 'link', NULL, 'varchar(100)', 'String', 'link', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-08-20 14:59:01', '', NULL);

-- ----------------------------
-- Table structure for health_data
-- ----------------------------
DROP TABLE IF EXISTS `health_data`;
CREATE TABLE `health_data`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `age_group` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `gender` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `medical_history` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `province` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `basic_info` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_age_group`(`age_group` ASC) USING BTREE,
  INDEX `gender`(`gender` ASC) USING BTREE,
  INDEX `idx_province`(`province` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 121 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_data
-- ----------------------------
INSERT INTO `health_data` VALUES (1, '1', '0', '糖尿病', '0', NULL, '2025-05-26 00:40:40');
INSERT INTO `health_data` VALUES (2, '1', '0', '心脏病', '2', NULL, '2025-07-31 07:20:44');
INSERT INTO `health_data` VALUES (3, '1', '1', '糖尿病', '0', NULL, '2025-07-23 11:20:15');
INSERT INTO `health_data` VALUES (4, '3', '1', '心脏病', '1', NULL, '2025-07-23 11:22:38');
INSERT INTO `health_data` VALUES (5, '2', '1', '心脏病', '0', NULL, '2025-07-23 11:27:13');
INSERT INTO `health_data` VALUES (6, '4', '0', '高血压，心脏病', '0', NULL, '2025-07-24 16:32:29');
INSERT INTO `health_data` VALUES (7, '4', '0', '心脏病', '19', NULL, '2025-07-24 16:50:35');
INSERT INTO `health_data` VALUES (8, '4', '1', '糖尿病', '20', NULL, '2025-07-24 16:50:35');
INSERT INTO `health_data` VALUES (9, '4', '1', '无', '10', NULL, '2025-07-24 16:50:35');
INSERT INTO `health_data` VALUES (10, '4', '0', '高血压', '2', NULL, '2025-07-24 16:50:35');
INSERT INTO `health_data` VALUES (11, '1', '0', '无', '1', NULL, '2025-01-10 09:15:22');
INSERT INTO `health_data` VALUES (12, '1', '1', '无', '2', NULL, '2025-01-12 14:30:45');
INSERT INTO `health_data` VALUES (13, '1', '0', '轻度过敏', '3', '花粉过敏', '2025-01-15 10:22:33');
INSERT INTO `health_data` VALUES (14, '1', '1', '无', '4', NULL, '2025-01-18 16:45:12');
INSERT INTO `health_data` VALUES (15, '1', '0', '哮喘', '5', '季节性发作', '2025-01-20 11:10:05');
INSERT INTO `health_data` VALUES (16, '2', '1', '高血压', '6', '家族病史', '2025-02-05 08:30:18');
INSERT INTO `health_data` VALUES (17, '2', '0', '糖尿病', '7', 'II型糖尿病', '2025-02-08 13:25:40');
INSERT INTO `health_data` VALUES (18, '2', '1', '无', '8', NULL, '2025-02-10 15:40:22');
INSERT INTO `health_data` VALUES (19, '2', '0', '心脏病', '9', '轻度冠心病', '2025-02-12 09:55:33');
INSERT INTO `health_data` VALUES (20, '2', '1', '高胆固醇', '10', '饮食控制', '2025-02-15 14:20:47');
INSERT INTO `health_data` VALUES (21, '3', '0', '高血压,糖尿病', '11', '需长期服药', '2025-03-01 10:30:55');
INSERT INTO `health_data` VALUES (22, '3', '1', '心脏病', '12', '支架手术后', '2025-03-03 16:45:30');
INSERT INTO `health_data` VALUES (23, '3', '0', '无', '13', NULL, '2025-03-05 11:20:15');
INSERT INTO `health_data` VALUES (24, '3', '1', '关节炎', '14', '膝关节问题', '2025-03-08 09:10:25');
INSERT INTO `health_data` VALUES (25, '3', '0', '哮喘', '15', '使用吸入器', '2025-03-10 14:35:40');
INSERT INTO `health_data` VALUES (26, '4', '1', '高血压', '16', '10年病史', '2025-04-02 08:45:12');
INSERT INTO `health_data` VALUES (27, '4', '0', '糖尿病,心脏病', '17', '胰岛素依赖', '2025-04-05 13:30:28');
INSERT INTO `health_data` VALUES (28, '4', '1', '骨质疏松', '18', '补钙治疗', '2025-04-08 10:15:33');
INSERT INTO `health_data` VALUES (29, '4', '0', '无', '19', NULL, '2025-04-10 15:50:47');
INSERT INTO `health_data` VALUES (30, '4', '1', '高血脂', '20', '饮食运动控制', '2025-04-12 09:25:18');
INSERT INTO `health_data` VALUES (31, '5', '0', '高血压,糖尿病,心脏病', '1', '多种并发症', '2025-05-01 11:40:22');
INSERT INTO `health_data` VALUES (32, '5', '1', '中风史', '2', '康复治疗中', '2025-05-03 16:55:10');
INSERT INTO `health_data` VALUES (33, '5', '0', '慢性肾病', '3', '定期透析', '2025-05-05 10:30:45');
INSERT INTO `health_data` VALUES (34, '5', '1', '无', '4', NULL, '2025-05-08 14:20:33');
INSERT INTO `health_data` VALUES (35, '5', '0', '肺气肿', '5', '氧疗依赖', '2025-05-10 09:45:15');
INSERT INTO `health_data` VALUES (36, '2', '1', '偏头痛', '6', '每月发作2-3次', '2025-06-01 13:10:28');
INSERT INTO `health_data` VALUES (37, '3', '0', '甲状腺功能减退', '7', '每日服药', '2025-06-03 08:35:42');
INSERT INTO `health_data` VALUES (38, '1', '1', '无', '8', NULL, '2025-06-05 15:20:17');
INSERT INTO `health_data` VALUES (39, '4', '0', '高血压,高血脂', '9', '药物控制良好', '2025-06-08 11:45:33');
INSERT INTO `health_data` VALUES (40, '5', '1', '前列腺增生', '10', '轻度症状', '2025-06-10 14:30:55');
INSERT INTO `health_data` VALUES (41, '2', '0', '抑郁症', '11', '心理咨询中', '2025-07-01 09:15:22');
INSERT INTO `health_data` VALUES (42, '3', '1', '睡眠呼吸暂停', '12', '使用CPAP', '2025-07-03 16:40:10');
INSERT INTO `health_data` VALUES (43, '1', '0', '无', '13', NULL, '2025-07-05 10:25:45');
INSERT INTO `health_data` VALUES (44, '4', '1', '痛风', '14', '饮食控制', '2025-07-08 14:50:33');
INSERT INTO `health_data` VALUES (45, '1', '1', '中耳炎', '15', '儿童常见', '2025-01-22 08:10:30');
INSERT INTO `health_data` VALUES (46, '1', '0', '手足口病', '16', '已痊愈', '2025-01-25 14:25:15');
INSERT INTO `health_data` VALUES (47, '2', '1', '慢性胃炎', '17', '幽门螺杆菌阳性', '2025-02-18 09:40:50');
INSERT INTO `health_data` VALUES (48, '2', '0', '过敏性鼻炎', '18', '春秋季加重', '2025-02-20 16:10:20');
INSERT INTO `health_data` VALUES (49, '3', '1', '腰椎间盘突出', '19', '久坐加重', '2025-03-12 11:30:40');
INSERT INTO `health_data` VALUES (50, '3', '0', '胆囊炎', '20', '饮食油腻诱发', '2025-03-15 15:50:10');
INSERT INTO `health_data` VALUES (51, '4', '1', '帕金森', '1', '早期症状', '2025-04-15 08:20:30');
INSERT INTO `health_data` VALUES (52, '4', '0', '阿尔茨海默', '2', '记忆力衰退', '2025-04-18 13:45:25');
INSERT INTO `health_data` VALUES (53, '5', '1', '肺癌', '3', '化疗中', '2025-05-12 10:15:40');
INSERT INTO `health_data` VALUES (54, '5', '0', '胃癌', '4', '术后恢复', '2025-05-15 16:30:20');
INSERT INTO `health_data` VALUES (55, '1', '1', '无', '5', '', '2025-01-28 09:50:10');
INSERT INTO `health_data` VALUES (56, '1', '0', '水痘', '6', '已接种疫苗', '2025-01-30 14:15:35');
INSERT INTO `health_data` VALUES (57, '2', '1', '偏头痛', '7', '劳累诱发', '2025-02-22 10:30:50');
INSERT INTO `health_data` VALUES (58, '2', '0', '癫痫', '8', '药物控制', '2025-02-25 15:45:20');
INSERT INTO `health_data` VALUES (59, '3', '1', '脂肪肝', '9', '轻度，饮食调整', '2025-03-18 08:20:10');
INSERT INTO `health_data` VALUES (60, '3', '0', '肾结石', '10', '已碎石', '2025-03-20 13:50:35');
INSERT INTO `health_data` VALUES (61, '4', '1', '青光眼', '11', '眼压偏高', '2025-04-20 09:15:40');
INSERT INTO `health_data` VALUES (62, '4', '0', '白内障', '12', '准备手术', '2025-04-22 14:30:20');
INSERT INTO `health_data` VALUES (63, '5', '1', '骨癌', '13', '晚期', '2025-05-18 10:45:30');
INSERT INTO `health_data` VALUES (64, '5', '0', '淋巴瘤', '14', '化疗有效', '2025-05-20 15:20:10');
INSERT INTO `health_data` VALUES (65, '1', '1', '支气管炎', '15', '急性发作', '2025-01-05 08:30:50');
INSERT INTO `health_data` VALUES (66, '1', '0', '肺炎', '16', '支原体感染', '2025-01-08 13:15:20');
INSERT INTO `health_data` VALUES (67, '2', '1', '肾炎', '17', '急性肾小球肾炎', '2025-02-01 09:45:40');
INSERT INTO `health_data` VALUES (68, '2', '0', '尿道炎', '18', '细菌感染', '2025-02-03 14:20:10');
INSERT INTO `health_data` VALUES (69, '3', '1', '腱鞘炎', '19', '长期用鼠标', '2025-03-01 10:15:30');
INSERT INTO `health_data` VALUES (70, '3', '0', '滑膜炎', '20', '膝关节', '2025-03-03 15:50:20');
INSERT INTO `health_data` VALUES (71, '4', '1', '带状疱疹', '1', '神经痛', '2025-04-05 08:20:40');
INSERT INTO `health_data` VALUES (72, '4', '0', '银屑病', '2', '皮肤局部', '2025-04-08 13:45:10');
INSERT INTO `health_data` VALUES (73, '5', '1', '糖尿病足', '3', '溃疡愈合中', '2025-05-05 09:15:20');
INSERT INTO `health_data` VALUES (74, '5', '0', '坏疽', '4', '截肢术后', '2025-05-08 14:30:50');
INSERT INTO `health_data` VALUES (75, '1', '1', '无', '5', '', '2025-01-12 10:30:10');
INSERT INTO `health_data` VALUES (76, '1', '0', '湿疹', '6', '婴儿湿疹', '2025-01-15 15:45:35');
INSERT INTO `health_data` VALUES (77, '2', '1', '荨麻疹', '7', '过敏体质', '2025-02-12 08:20:20');
INSERT INTO `health_data` VALUES (78, '2', '0', '玫瑰糠疹', '8', '自限性', '2025-02-15 13:50:40');
INSERT INTO `health_data` VALUES (79, '3', '1', '高血压', '9', '140/90mmHg', '2025-03-10 09:15:10');
INSERT INTO `health_data` VALUES (80, '3', '0', '糖尿病', '10', 'I型，胰岛素治疗', '2025-03-12 14:30:20');
INSERT INTO `health_data` VALUES (81, '4', '1', '心脏病', '11', '房颤', '2025-04-12 08:45:30');
INSERT INTO `health_data` VALUES (82, '4', '0', '冠心病', '12', '心绞痛发作', '2025-04-15 13:20:10');
INSERT INTO `health_data` VALUES (83, '5', '1', '脑梗塞', '13', '左侧肢体无力', '2025-05-12 09:50:40');
INSERT INTO `health_data` VALUES (84, '5', '0', '脑出血', '14', '高血压引发', '2025-05-15 14:15:20');
INSERT INTO `health_data` VALUES (85, '1', '1', '百日咳', '15', '疫苗预防', '2025-01-20 10:20:30');
INSERT INTO `health_data` VALUES (86, '1', '0', '猩红热', '16', '链球菌感染', '2025-01-22 15:35:10');
INSERT INTO `health_data` VALUES (87, '2', '1', '甲亢', '17', '突眼症状', '2025-02-20 08:45:40');
INSERT INTO `health_data` VALUES (88, '2', '0', '甲减', '18', '怕冷乏力', '2025-02-22 13:20:20');
INSERT INTO `health_data` VALUES (89, '3', '1', '贫血', '19', '缺铁性', '2025-03-20 09:15:30');
INSERT INTO `health_data` VALUES (90, '3', '0', '血小板减少', '20', '免疫性', '2025-03-22 14:50:10');
INSERT INTO `health_data` VALUES (91, '4', '1', '肺气肿', '1', '吸烟史', '2025-04-22 08:20:40');
INSERT INTO `health_data` VALUES (92, '4', '0', '肺心病', '2', '慢性阻塞性', '2025-04-25 13:45:20');
INSERT INTO `health_data` VALUES (93, '5', '1', '肝硬化', '3', '乙肝引发', '2025-05-22 09:15:10');
INSERT INTO `health_data` VALUES (94, '5', '0', '肝癌', '4', '晚期转移', '2025-05-25 14:30:50');
INSERT INTO `health_data` VALUES (95, '1', '1', '无', '5', '', '2025-01-02 10:30:20');
INSERT INTO `health_data` VALUES (96, '1', '0', '鹅口疮', '6', '真菌感染', '2025-01-05 15:45:40');
INSERT INTO `health_data` VALUES (97, '2', '1', '牙周炎', '7', '牙结石', '2025-02-05 08:20:10');
INSERT INTO `health_data` VALUES (98, '2', '0', '牙髓炎', '8', '根管治疗', '2025-02-08 13:50:30');
INSERT INTO `health_data` VALUES (99, '3', '1', '肩周炎', '9', '五十肩', '2025-03-05 09:15:20');
INSERT INTO `health_data` VALUES (100, '3', '0', '颈椎病', '10', '神经根型', '2025-03-08 14:30:40');
INSERT INTO `health_data` VALUES (101, '4', '1', '高血糖', '11', '糖耐量异常', '2025-04-08 08:45:30');
INSERT INTO `health_data` VALUES (102, '4', '0', '高血脂', '12', '甘油三酯偏高', '2025-04-10 13:20:10');
INSERT INTO `health_data` VALUES (103, '5', '1', '高尿酸', '13', '痛风风险', '2025-05-08 09:50:20');
INSERT INTO `health_data` VALUES (104, '5', '0', '肥胖症', '14', 'BMI>30', '2025-05-10 14:15:40');
INSERT INTO `health_data` VALUES (105, '1', '1', '小儿麻痹', '15', '疫苗接种后', '2025-01-10 10:20:30');
INSERT INTO `health_data` VALUES (106, '1', '0', '唐氏综合征', '16', '染色体异常', '2025-01-12 15:35:10');
INSERT INTO `health_data` VALUES (107, '2', '1', '抑郁症', '17', '中度，药物治疗', '2025-02-10 08:45:40');
INSERT INTO `health_data` VALUES (108, '2', '0', '焦虑症', '18', '惊恐发作', '2025-02-12 13:20:20');
INSERT INTO `health_data` VALUES (109, '3', '1', '强迫症', '19', '反复洗手', '2025-03-10 09:15:30');
INSERT INTO `health_data` VALUES (110, '3', '0', '精神分裂', '20', '偏执型', '2025-03-12 14:50:10');
INSERT INTO `health_data` VALUES (111, '4', '1', '失眠', '1', '长期入睡困难', '2025-04-12 08:20:40');
INSERT INTO `health_data` VALUES (112, '4', '0', '嗜睡', '2', '白天昏沉', '2025-04-15 13:45:20');
INSERT INTO `health_data` VALUES (113, '5', '1', '帕金森', '3', '手抖明显', '2025-05-12 09:15:10');
INSERT INTO `health_data` VALUES (114, '5', '0', '老年痴呆', '4', '认知障碍', '2025-05-15 14:30:50');
INSERT INTO `health_data` VALUES (115, '1', '1', '无', '5', '', '2025-01-28 10:30:20');
INSERT INTO `health_data` VALUES (116, '1', '0', '小儿腹泻', '6', '轮状病毒', '2025-01-30 15:45:40');
INSERT INTO `health_data` VALUES (117, '2', '1', '便秘', '7', '习惯性', '2025-02-20 08:20:10');
INSERT INTO `health_data` VALUES (118, '2', '0', '腹泻', '8', '肠炎', '2025-02-22 13:50:30');
INSERT INTO `health_data` VALUES (119, '3', '1', '痔疮', '9', '混合痔', '2025-03-20 09:15:20');
INSERT INTO `health_data` VALUES (120, '3', '0', '肛瘘', '10', '术后恢复', '2025-03-22 14:30:40');

-- ----------------------------
-- Table structure for medical_record
-- ----------------------------
DROP TABLE IF EXISTS `medical_record`;
CREATE TABLE `medical_record`  (
  `record_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '病历ID',
  `patient_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '患者姓名',
  `doctor_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '医生姓名',
  `dept_name` enum('内科','外科','儿科','妇产科','眼科','耳鼻喉科','口腔科','皮肤科','中医科','急诊科','重症医学科','康复科','麻醉科','医学影像科','检验科','药剂科','其他') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '科室名称',
  `record_title` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '病历标题',
  `record_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '病历详细内容',
  `record_type` enum('门诊','住院','急诊','体检','其他') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '病历类型',
  `visit_date` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '就诊日期',
  `diagnosis` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '诊断结果',
  `treatment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '治疗方案',
  `prescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '处方信息',
  `status` enum('草稿','正式','归档') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '草稿' COMMENT '病历状态',
  `is_encrypted` tinyint(1) NULL DEFAULT 0 COMMENT '是否加密',
  `access_level` enum('仅主治医生','科室可见','全院可见') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '仅主治医生' COMMENT '访问级别',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间(默认当前时间)',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间(自动更新)',
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_patient`(`patient_name` ASC) USING BTREE,
  INDEX `idx_doctor`(`doctor_name` ASC) USING BTREE,
  INDEX `idx_dept`(`dept_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '电子病历表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of medical_record
-- ----------------------------
INSERT INTO `medical_record` VALUES (6, '张三', '李军', '内科', '首次门诊病历 - 张三', '患者主诉：头痛、发热两天，伴有轻微咳嗽。体温38.5℃，血压正常，心率稍快。初步诊断为上呼吸道感染。', '门诊', '2025-07-24 16:00:00', '上呼吸道感染', '多休息，多饮水，服用对乙酰氨基酚退热', '对乙酰氨基酚 0.5g tid po；维生素C片 0.1g tid po', '草稿', 0, '仅主治医生', '2025-07-28 09:15:37', '2025-07-27 16:00:00');
INSERT INTO `medical_record` VALUES (7, '李四', '王浩', '外科', '术后复查记录 - 李四', '患者于两周前接受右腹股沟疝修补术，术后恢复良好，无明显疼痛，切口愈合良好。建议继续观察，避免剧烈运动。', '急诊', '2025-07-23 16:00:00', '术后恢复良好', '继续观察，避免剧烈运动', '无特殊药物', '正式', 0, '仅主治医生', '2025-07-28 09:15:37', '2025-07-27 16:00:00');
INSERT INTO `medical_record` VALUES (9, '赵六', '刘秀', '外科', '急诊病历 - 赵六', '车祸后右腿肿胀，疑似骨折。已拍X光片，显示右胫骨骨折，已进行初步固定处理，建议住院治疗。', '急诊', '2025-07-22 00:00:00', '右胫骨骨折', '右下肢石膏固定，安排住院', '无', '正式', 1, '科室可见', '2025-07-28 09:15:37', '2025-07-28 00:00:00');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `news_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '新闻表自增ID',
  `news_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻标题',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻作者',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发布账号',
  `time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `context` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文章内容',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面图路径（如 /uploads/news/123.jpg）',
  `area` int(11) NOT NULL COMMENT '内容分区',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `link` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`news_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '新闻表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (1, '山东在全国率先开展“三高共管、六病同防”医防融合试点工作', '中国卫生健康网 卫晓建', 1, 'kehan', '2025-07-15 00:00:00', '突出向乡村延伸，完善基层公共卫生体系。在村级设立公共卫生委员会，负责组织村民做好村居环境卫生和开展爱国卫生运动，协助提供村居公共卫生服务，助力实现公共卫生服务规范化、体系化和社会化水平。目前全省行政村已基本实现全覆盖，下步将重点在完善机制、发挥作用下功夫，着力提升专业服务、群众组织和健康干预能力，切实发挥群众健康服务前沿作用。\n\n　　突出“一老一小”，做好重点人群基本公共卫生服务。2022年为593万儿童、1069万65岁及以上老年人、897万高血压患者、356万糖尿病患者等重点人群开展相应的健康管理服务。8712万份电子健康档案通过市、县级开发的APP、公众号等向居民开放。探索开展“健康积分”和医防融合全科流程改造，项目实施效果、居民获得感和满意度持续提升。重点服务对象满意度达到97.9%以上。我省在国家绩效评价中，始终保持全国前列。2022年度位列全国第三，获中央奖励资金金额居全国首位。\n\n　　突出“三高六病”，着力探索县域医防融合管理模式。在全国率先开展“三高共管、六病同防”医防融合试点工作，以县域为单位建立“高血压、高血糖、高血脂”一体化服务体系，提高“三高”患者发现、治疗、管理规范化水平，建立区域冠心病、脑卒中、肾病综合征、眼底病变、周围神经病变、周围血管病变等并发症预防、筛查、治疗、康复闭环管理路径，强化中西医协同，努力实现“三高”和“六病”患者全过程、全周期健康管理。目前，全省85%以上县(市、区)开展试点，建设“三高中心”“三高基地”“三高之家”2万余家，签约高血压、糖尿病及高血脂患者1100余万人，今年以来对200万患者开展了“六病”筛查。医院、疾控和基层机构深度融合，慢性病患者全过程、全周期健康管理模式逐步形成。\n\n　　下一步，省卫生健康委将重点优化完善乡村医疗卫生体系，进一步方便城乡居民就近、便利获得基本医疗和卫生健康服务，努力提升人民群众获得感。', '/profile/upload/2025/07/15/123_20250715105316A001.jpg', 2, NULL, 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/shandong.jpg', 'https://www.163.com/dy/article/I8G2D64A0521PQUK.html');
INSERT INTO `news` VALUES (2, '彭丽媛出席2025年“爱在阳光下”夏令营开营式', '国家卫健委', 1, 'kehan', '2025-07-25 00:00:00', '7月22日，世界卫生组织结核病/艾滋病防治亲善大使彭丽媛在北京中国考古博物馆出席2025年“爱在阳光下”夏令营开营式，和小营员们一起启动夏令营。国家卫生健康委主任雷海潮，中国社会科学院院长高翔，国家卫生健康委副主任、国家疾控局局长沈洪兵出席活动。\n\n开营式上，来自山西、四川、云南等地的受艾滋病影响儿童共同表演节目，参与游戏。小营员代表分享了生活与学习情况，表达了对党和政府及社会各界关心关爱的感激之情。\n\n开营式前，彭丽媛等同小营员们一起参观主题展览，了解源远流长的中华文明和辉煌灿烂的中国历史。彭丽媛鼓励小营员们从中华优秀传统文化中汲取精神力量，增强民族自信心和自豪感，珍惜时光，勤奋学习，努力成为栋梁之才。\n\n“爱在阳光下”夏令营活动由中国性病艾滋病防治协会和中国健康教育中心于2010年发起。多年来，在各级党委和政府积极支持和社会力量广泛参与下，邀请受艾滋病影响儿童外出开阔视野，感受社会温暖，树立远大理想。\n\n有关国际组织驻华代表、红丝带健康大使等参加活动。', '/profile/upload/2025/07/25/124_20250725095458A001.jpg', 0, NULL, 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%BD%AD%E4%B8%BD%E5%AA%9B.jpg', 'https://news.gmw.cn/2024-07/20/content_37449710.htm');
INSERT INTO `news` VALUES (3, '马晓伟主任与德国联邦卫生部部长施潘通电话', '国际合作司', 1, 'kehan', '2025-07-26 00:00:00', '　7月3日，国家卫生健康委主任马晓伟和德国联邦卫生部部长施潘通话，就当前中德新冠肺炎疫情防控进展及下一步合作交换意见。\n　　马晓伟简要介绍了中国疫情防控和国际合作进展。他表示，卫生健康领域合作是中欧及中德整体合作关系的亮点之一，双方将继续坚定支持多边主义，支持世界卫生组织发挥重要作用，加强疫情信息沟通和技术交流，拓展中德及中欧全面卫生合作，携手打造人类卫生健康共同体。\n　　施潘高度评价中德在抗击疫情方面的密切沟通和协作，表示愿与中方继续加强双边卫生合作，加大支持世界卫生组织，支持两国技术机构开展对非交流合作，建设性推进中欧和中德卫生领域的全方位合作。\n　　委疾控局、国际司有关负责同志陪同参加通话。', NULL, 1, NULL, 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/shandong.jpg', 'https://www.163.com/dy/article/I8G2D64A0521PQUK.html');
INSERT INTO `news` VALUES (4, '乌方态度至关重要\" 特朗普称正筹备俄乌首脑会晤', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '我国在酒泉卫星发射中心用长征二号丙运载火箭，成功将4颗卫星送入预定轨道。', '', 4, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/1.jpg', 'https://news.china.com/international/1000/20250816/48726386.html');
INSERT INTO `news` VALUES (5, '新思想引领新征程丨中国以全面绿色转型厚植发展底色', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '2005年8月15日，时任浙江省委书记习近平同志在浙江安吉余村调研时，首次提出“绿水青山就是金山银山”的“两山”理念。党的十八大以来，在习近平生态文明思想引领下，全党全社会牢固树立和践行“绿水青山就是金山银山”的理念，在经济发展中促进绿色转型、在绿色转型中实现更大发展，为全面建设中国式现代化提供强劲的绿色发展动能。', '', 0, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/2.jpg', 'https://news.china.com/zw/news/13000776/20250816/48726622.html');
INSERT INTO `news` VALUES (6, '医保支付按病种付费 患者就诊有哪些新变化？', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '为了规范医疗行为，自2019年起，国家医保局持续推行“按病种付费”支付方式改革，即通过历史数据精准测算，根据患者的病情分组，对同组患者，确定相似的费用标准，由医保部门“打包”支付给医疗机构。医疗机构和医务人员从“多开项目获得收益”，转变为“控制成本也能获得收入”。目前“按病种付费”已覆盖全部医保统筹地区。', '', 0, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/3.jpg', 'https://news.china.com/domestic/945/20250816/48726957.html');
INSERT INTO `news` VALUES (7, '不起飞的“点火发射”怎么做到的', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '此次试验可以看作一次不起飞的“点火发射”，是火箭最接近飞行状态的大型地面试验。所谓“系留试验”就是将试验箭体牢牢固定在试验平台上点火试车，“拴住”它，不让它飞走。', '', 0, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/4.jpg', 'https://news.china.com/domestic/945/20250816/48726354.html');
INSERT INTO `news` VALUES (8, '特朗普积极推动俄乌停火 背后有何政治考量？', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '。', '', 2, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/5.jpg', 'https://news.china.com/international/1000/20250816/48725957.html');
INSERT INTO `news` VALUES (9, '杀熟！河南长垣一女子被“闺蜜”坑骗10万元', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '。', '', 2, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/6.jpg', 'https://news.china.com/social/1007/20250816/48726419.html');
INSERT INTO `news` VALUES (10, '俄称一周内控制顿涅茨克地区7个居民点', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '。', '', 2, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/7.png', 'https://news.china.com/international/1000/20250816/48725947.html');
INSERT INTO `news` VALUES (11, '突然爆炸！伤口深可见骨，这个常见保鲜品暗藏危险', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '。', '', 2, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/8.jpg', 'https://news.china.com/social/1007/20250816/48726432.html');
INSERT INTO `news` VALUES (12, '持续超两个半小时 特朗普与普京举行历史性会晤', '央视新闻', 1, 'kehan', '2024-05-01 08:30:00', '。', '', 0, '2024-05-01 09:00:00', 'https://maplebucket.oss-cn-chengdu.aliyuncs.com/%E5%9B%BE%E7%89%87/1.jpg', 'https://news.china.com/international/1000/20250816/48726051.html');
INSERT INTO `news` VALUES (13, '春节前后新冠防治工作通知', '国家卫健委', 1001, '健康中国', '2025-01-16 00:00:00', '为保障春节期间人民健康，国家卫健委发布通知要求加强新冠等重点传染病防治，包括口岸防控、疫情监测、重点人群保护等措施{insert\\_element\\_0\\_}。', '/uploads/news/health1.jpg', 1, NULL, NULL, 'https://www.ndcpa.gov.cn/jbkzzx/yqxxxw/common/content/content_1880043354440978432.html');
INSERT INTO `news` VALUES (14, '8月健康防护提示', '中国疾控中心', 1002, '疾控动态', '2025-08-07 09:14:00', '8月需重点关注基孔肯雅热、登革热、新型冠状病毒感染等传染病，同时注意高温中暑和洪涝灾害防范{insert\\_element\\_1\\_}。', '/uploads/news/health2.jpg', 1, NULL, NULL, 'http://m.163.com/dy/article/K6BLSBM6051496J4.html');
INSERT INTO `news` VALUES (15, '全国医疗机构核酸检测能力提升', '新华社', 1003, '新华视点', '2025-03-20 14:30:00', '国家卫健委宣布2025年将投入50亿元用于提升基层医疗机构核酸检测能力，覆盖全国80%以上县级医院。', '/uploads/news/health3.jpg', 1, NULL, NULL, 'https://www.xinhuanet.com/politics/2025-03/20/c_1125923456.htm');
INSERT INTO `news` VALUES (16, '公共卫生体系建设十四五规划', '国务院办公厅', 1004, '中国政府网', '2025-02-10 10:00:00', '《公共卫生体系建设十四五规划》正式发布，明确到2025年建成覆盖城乡的应急医疗救治体系。', '/uploads/news/health4.jpg', 1, NULL, NULL, 'http://www.gov.cn/zhengce/content/2025-02/10/content_1125923456.htm');
INSERT INTO `news` VALUES (17, '新冠疫苗加强针接种方案公布', '国家卫健委', 1005, '健康中国', '2025-04-01 09:00:00', '国家卫健委发布新冠疫苗加强针接种方案，优先推荐60岁以上人群和高风险岗位人员接种。', '/uploads/news/health5.jpg', 1, NULL, NULL, 'https://www.nhc.gov.cn/xcs/zhengcwj/2025-04/01/content_1125923456.htm');
INSERT INTO `news` VALUES (18, '广汉市2025年民生实事项目启动', '广汉市人民政府', 2001, '广汉发布', '2025-01-04 00:00:00', '广汉市票决确定10项民生实事，包括困难学生助学、老年人意外险、老旧小区改造等{insert\\_element\\_2\\_}。', '/uploads/news/local1.jpg', 3, NULL, NULL, 'https://www.guanghan.gov.cn/gk/xxgk/jbxxgk/gqgg/1676357.htm?slb=1');
INSERT INTO `news` VALUES (19, '三星堆考古新发现成果展', '四川省文物考古研究院', 2002, '三星堆博物馆', '2025-07-17 20:40:00', '三星堆燕家院子遗址发现大型人工土台和建筑基址，揭示古蜀文明聚落结构。', '/uploads/news/local2.jpg', 3, NULL, NULL, 'http://m.toutiao.com/group/7528029716574388772/?upstream_biz=doubao');
INSERT INTO `news` VALUES (20, '广汉市高校毕业生就业招聘会', '广汉市人社局', 2003, '广汉就业', '2025-08-11 00:00:00', '广汉市举办2025年高校毕业生就业服务攻坚行动招聘会，提供岗位3000余个{insert\\_element\\_3\\_}。', '/uploads/news/local3.jpg', 3, NULL, NULL, 'https://www.guanghan.gov.cn/info/iList.jsp?cat_id=24345&cur_page=8196&tm_id=1750');
INSERT INTO `news` VALUES (21, '广汉市多措应对高温天气', '广汉市农业农村局', 2004, '广汉三农', '2025-08-10 15:00:00', '针对持续高温，广汉市农业部门指导农户采取灌溉降温、遮阳防晒等措施保障农作物生长{insert\\_element\\_4\\_}。', '/uploads/news/local4.jpg', 3, NULL, NULL, 'https://www.guanghan.gov.cn/info/iList.jsp?cat_id=24345&cur_page=8196&tm_id=1750');
INSERT INTO `news` VALUES (22, '广汉市佛山路片区老旧小区改造', '广汉市住建局', 2005, '广汉住建', '2025-03-15 09:00:00', '佛山路西段片区老旧小区改造工程启动，涉及居民楼20栋，重点改善管网、道路和绿化设施。', '/uploads/news/local5.jpg', 3, NULL, NULL, 'https://www.guanghan.gov.cn/zfxxgk/zfxxgkml/qt/tzgg/20250315/123456.html');
INSERT INTO `news` VALUES (23, '2025全球人工智能技术大会开幕', '中国人工智能学会', 3001, 'GAITC大会', '2025-06-07 09:00:00', '2025全球人工智能技术大会在杭州举行，聚焦AI与实体经济融合，展示人形机器人、AIGC等前沿技术。', '/uploads/news/hot1.jpg', 4, NULL, NULL, 'http://m.163.com/dy/article/JU1B7FNI0511PEBT.html');
INSERT INTO `news` VALUES (24, '国足世预赛主场迎战巴林', '中国足协', 3002, '中国足球', '2025-06-10 19:35:00', '国足在重庆龙兴足球场0:2不敌巴林，无缘世界杯直通名额，将争夺附加赛资格。', '/uploads/news/hot2.jpg', 4, NULL, NULL, 'http://m.toutiao.com/group/7493140651899519528/?upstream_biz=doubao');
INSERT INTO `news` VALUES (25, '全球气候峰会达成减排协议', '联合国气候变化框架公约', 3003, '联合国新闻', '2025-03-08 13:53:00', 'COP30峰会通过历史性协议，全球2030年碳排放较2010年减少50%，发达国家承诺提供1万亿美元气候资金。', '/uploads/news/hot3.jpg', 4, NULL, NULL, 'http://m.toutiao.com/group/7479312509033054720/?upstream_biz=doubao');
INSERT INTO `news` VALUES (26, '8月电影总票房破30亿', '光明网', 3004, '光明娱乐', '2025-08-13 15:13:00', '2025年8月电影市场持续火热，总票房突破30亿，《捕风追影》《坏蛋联盟2》等新片上映。', '/uploads/news/hot4.jpg', 4, NULL, NULL, 'http://m.toutiao.com/group/7537964911549399603/?upstream_biz=doubao');
INSERT INTO `news` VALUES (27, '某新能源汽车品牌发布新款车型', '特斯拉', 3005, '特斯拉中国', '2025-08-15 14:00:00', '特斯拉发布Model 3焕新版，续航提升至620公里，搭载新一代自动驾驶系统。', '/uploads/news/hot5.jpg', 4, NULL, NULL, 'https://www.tesla.com/cn/models');

-- ----------------------------
-- Table structure for news_log
-- ----------------------------
DROP TABLE IF EXISTS `news_log`;
CREATE TABLE `news_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志表自增ID',
  `user_id` bigint(20) NOT NULL COMMENT '操作用户ID（关联sys_user表的user_id）',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作用户名',
  `news_id` bigint(20) NOT NULL COMMENT '新闻ID（关联news表的news_id）',
  `news_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻标题（冗余存储，便于日志查询）',
  `time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间（默认当前时间）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '新闻操作日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news_log
-- ----------------------------
INSERT INTO `news_log` VALUES (1, 1, 'admin', 2, '彭丽媛出席2025年“爱在阳光下”夏令营开营式', '2025-08-16 19:06:12');
INSERT INTO `news_log` VALUES (2, 1, 'admin', 2, '彭丽媛出席2025年“爱在阳光下”夏令营开营式', '2025-08-18 13:39:32');
INSERT INTO `news_log` VALUES (3, 1, 'admin', 5, '新思想引领新征程丨中国以全面绿色转型厚植发展底色', '2025-08-18 13:39:33');
INSERT INTO `news_log` VALUES (4, 1, 'admin', 5, '新思想引领新征程丨中国以全面绿色转型厚植发展底色', '2025-08-18 13:44:31');
INSERT INTO `news_log` VALUES (5, 1, 'admin', 18, '广汉市2025年民生实事项目启动', '2025-08-18 13:46:56');

-- ----------------------------
-- Table structure for policy
-- ----------------------------
DROP TABLE IF EXISTS `policy`;
CREATE TABLE `policy`  (
  `policy_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sector` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `launch_time` date NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`policy_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of policy
-- ----------------------------

-- ----------------------------
-- Table structure for qa
-- ----------------------------
DROP TABLE IF EXISTS `qa`;
CREATE TABLE `qa`  (
  `QA_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '问题自增ID',
  `questions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题内容',
  `answers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '回答',
  PRIMARY KEY (`QA_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '问答表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qa
-- ----------------------------
INSERT INTO `qa` VALUES (1, 'afaf?', 'fa');
INSERT INTO `qa` VALUES (2, '过敏怎么解决？', '过敏是机体对部分物质产生的过度免疫反应,可累及皮肤、消化道等系统,其解决办法需依据过敏症状、严重程度以及过敏原类型而定,主要包括避免接触过敏原以及调节机体免疫等多方面措施,以减轻过敏对身体的不良影响,促进身体恢复正常状态。');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint(20) NOT NULL COMMENT '触发的时间',
  `sched_time` bigint(20) NOT NULL COMMENT '定时器制定的时间',
  `priority` int(11) NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint(20) NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint(20) NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint(20) NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint(20) NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint(20) NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint(20) NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint(20) NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint(20) NOT NULL COMMENT '开始时间',
  `end_time` bigint(20) NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint(6) NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '触发器详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-05-12 14:49:21', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-05-12 14:49:21', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-05-12 14:49:21', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'false', 'Y', 'admin', '2025-05-12 14:49:21', 'admin', '2025-05-19 14:41:21', '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2025-05-12 14:49:21', 'admin', '2025-05-19 14:39:33', '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-05-12 14:49:21', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-05-12 14:49:15', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(11) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 225 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-05-12 14:49:21', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 0, '意见反馈', '0', 'feedback_type', NULL, 'default', 'N', '0', 'admin', '2025-05-19 10:03:45', 'admin', '2025-05-19 10:06:53', '意见反馈');
INSERT INTO `sys_dict_data` VALUES (101, 1, '技术支持请求', '1', 'feedback_type', NULL, 'default', 'N', '0', 'admin', '2025-05-19 10:04:29', 'admin', '2025-05-19 10:07:02', '技术支持请求');
INSERT INTO `sys_dict_data` VALUES (102, 0, '已提交', '0', 'feedback_status', NULL, 'default', 'N', '0', 'admin', '2025-05-19 11:18:18', '', NULL, '成功提交反馈，系统收到反馈');
INSERT INTO `sys_dict_data` VALUES (103, 0, '处理中', '1', 'feedback_status', NULL, 'default', 'N', '0', 'admin', '2025-05-19 11:18:48', '', NULL, '管理员已查看反馈，正在处理中');
INSERT INTO `sys_dict_data` VALUES (104, 0, '已完成', '2', 'feedback_status', NULL, 'default', 'N', '0', 'admin', '2025-05-19 11:19:14', '', NULL, '管理员已完成反馈处理');
INSERT INTO `sys_dict_data` VALUES (105, 1, '常规', '0', 'urgent', '', 'default', 'N', '0', 'admin', '2025-05-26 09:59:39', 'admin', '2025-05-26 10:02:22', NULL);
INSERT INTO `sys_dict_data` VALUES (106, 2, '加急', '1', 'urgent', '', 'default', 'N', '0', 'admin', '2025-05-26 09:59:56', 'admin', '2025-05-26 10:02:27', NULL);
INSERT INTO `sys_dict_data` VALUES (107, 3, '紧急', '2', 'urgent', '', 'default', 'N', '0', 'admin', '2025-05-26 10:00:08', 'admin', '2025-05-26 10:02:36', NULL);
INSERT INTO `sys_dict_data` VALUES (108, 0, '内科', '内科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:27:27', 'admin', '2025-07-30 16:16:02', NULL);
INSERT INTO `sys_dict_data` VALUES (109, 1, '外科', '外科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:27:41', 'admin', '2025-07-30 16:16:08', NULL);
INSERT INTO `sys_dict_data` VALUES (110, 2, '儿科', '儿科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:28:12', 'admin', '2025-07-30 16:16:15', NULL);
INSERT INTO `sys_dict_data` VALUES (111, 3, '妇产科', '妇产科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:28:23', 'admin', '2025-07-30 16:16:38', NULL);
INSERT INTO `sys_dict_data` VALUES (112, 4, '眼科', '眼科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:28:54', 'admin', '2025-07-30 16:16:44', NULL);
INSERT INTO `sys_dict_data` VALUES (113, 5, '耳鼻喉科', '耳鼻喉科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:29:09', 'admin', '2025-07-30 16:16:51', NULL);
INSERT INTO `sys_dict_data` VALUES (114, 6, '口腔科', '口腔科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:29:22', 'admin', '2025-07-30 16:16:58', NULL);
INSERT INTO `sys_dict_data` VALUES (115, 7, '皮肤科', '皮肤科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:29:44', 'admin', '2025-07-30 16:17:05', NULL);
INSERT INTO `sys_dict_data` VALUES (116, 8, '中医科', '中医科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:30:04', 'admin', '2025-07-30 16:17:11', NULL);
INSERT INTO `sys_dict_data` VALUES (117, 9, '急诊科', '急诊科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:30:21', 'admin', '2025-07-30 16:17:17', NULL);
INSERT INTO `sys_dict_data` VALUES (118, 10, '重症医学科', '重症医学科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:30:49', 'admin', '2025-07-30 16:17:27', NULL);
INSERT INTO `sys_dict_data` VALUES (119, 11, '康复科', '康复科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:31:06', 'admin', '2025-07-30 16:17:33', NULL);
INSERT INTO `sys_dict_data` VALUES (120, 12, '麻醉科', '麻醉科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:31:22', 'admin', '2025-07-30 16:17:40', NULL);
INSERT INTO `sys_dict_data` VALUES (121, 13, '医学影像科', '医学影像科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:31:43', 'admin', '2025-07-30 16:17:50', NULL);
INSERT INTO `sys_dict_data` VALUES (122, 14, '检验科', '检验科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:32:00', 'admin', '2025-07-30 16:17:57', NULL);
INSERT INTO `sys_dict_data` VALUES (123, 15, '药剂科', '药剂科', 'dept_name', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:32:15', 'admin', '2025-07-30 16:18:04', NULL);
INSERT INTO `sys_dict_data` VALUES (124, 0, '门诊', '门诊', 'record_type', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:36:35', 'admin', '2025-07-28 09:52:29', NULL);
INSERT INTO `sys_dict_data` VALUES (125, 1, '住院', '住院', 'record_type', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:36:41', 'admin', '2025-07-28 09:52:38', NULL);
INSERT INTO `sys_dict_data` VALUES (126, 2, '急诊', '急诊', 'record_type', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:36:48', 'admin', '2025-07-28 09:52:47', NULL);
INSERT INTO `sys_dict_data` VALUES (127, 3, '体检', '体检', 'record_type', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:36:58', 'admin', '2025-07-28 09:52:53', NULL);
INSERT INTO `sys_dict_data` VALUES (128, 4, '其他', '其他', 'record_type', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:37:08', 'admin', '2025-07-28 09:52:59', NULL);
INSERT INTO `sys_dict_data` VALUES (129, 0, '草稿', '草稿', 'record_status', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:38:30', 'admin', '2025-07-28 09:53:41', NULL);
INSERT INTO `sys_dict_data` VALUES (130, 1, '正式', '正式', 'record_status', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:38:39', 'admin', '2025-07-28 09:53:48', NULL);
INSERT INTO `sys_dict_data` VALUES (131, 2, '归档', '归档', 'record_status', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:38:50', 'admin', '2025-07-28 09:53:53', NULL);
INSERT INTO `sys_dict_data` VALUES (132, 0, '加密', '加密', 'is_encrypted', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:39:43', 'admin', '2025-07-28 09:54:07', NULL);
INSERT INTO `sys_dict_data` VALUES (133, 1, '不加密', '不加密', 'is_encrypted', NULL, 'default', 'N', '0', 'admin', '2025-07-26 20:39:51', 'admin', '2025-07-28 09:54:13', NULL);
INSERT INTO `sys_dict_data` VALUES (134, 0, '仅主治医生', '仅主治医生', 'access_level', NULL, 'default', 'N', '0', 'admin', '2025-07-27 11:19:29', 'admin', '2025-07-28 09:54:32', NULL);
INSERT INTO `sys_dict_data` VALUES (135, 1, '科室可见', '科室可见', 'access_level', NULL, 'default', 'N', '0', 'admin', '2025-07-27 11:19:38', 'admin', '2025-07-28 09:54:38', NULL);
INSERT INTO `sys_dict_data` VALUES (136, 2, '全院可见', '全院可见', 'access_level', NULL, 'default', 'N', '0', 'admin', '2025-07-27 11:19:50', 'admin', '2025-07-28 09:54:44', NULL);
INSERT INTO `sys_dict_data` VALUES (138, 0, '安徽省', '0', 'province', NULL, 'default', 'N', '0', 'admin', '2025-07-29 15:28:29', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (140, 2, '北京市', '2', 'province', NULL, 'default', 'N', '0', 'admin', '2025-07-29 15:28:47', 'admin', '2025-08-02 18:57:20', NULL);
INSERT INTO `sys_dict_data` VALUES (142, 3, '重庆市', '3', 'province', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:01:26', 'admin', '2025-08-02 18:59:06', NULL);
INSERT INTO `sys_dict_data` VALUES (144, 0, '10岁及以下', '0', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:02:14', 'admin', '2025-07-31 15:03:01', NULL);
INSERT INTO `sys_dict_data` VALUES (146, 1, '11-20岁', '1', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:03:16', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (148, 2, '21-30岁', '2', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:03:27', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (150, 3, '31-40岁', '3', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:03:41', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (152, 4, '41-50岁', '4', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:03:51', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (154, 5, '51-60岁', '5', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:04:08', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (156, 6, '60岁以上', '6', 'age_group', NULL, 'default', 'N', '0', 'admin', '2025-07-31 15:04:19', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (158, 1, '澳门特别行政区', '1', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 18:59:46', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (166, 4, '福建省', '4', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:05:40', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (168, 5, '甘肃省', '5', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:05:49', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (170, 6, '广东省', '6', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:06:01', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (172, 7, '广西壮族自治区', '7', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:06:13', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (174, 8, '贵州省', '8', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:06:23', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (176, 9, '海南省', '9', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:06:32', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (178, 10, '河北省', '10', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:06:41', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (180, 11, '河南省', '11', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:01', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (182, 12, '黑龙江省', '12', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:09', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (184, 13, '湖北省', '13', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:21', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (186, 14, '湖南省', '14', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:30', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (188, 15, '吉林省', '15', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:37', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (190, 16, '江苏省', '16', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:47', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (192, 17, '江西省', '17', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:07:54', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (194, 18, '辽宁省', '18', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:08:05', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (196, 19, '内蒙古自治区', '19', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:08:16', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (198, 20, '宁夏回族自治区', '20', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:08:27', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (200, 21, '青海省', '21', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:08:42', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (202, 22, '山东省', '22', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:08:50', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (204, 23, '山西省', '23', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:08:59', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (206, 24, '陕西省', '24', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:09:10', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (208, 25, '上海市', '25', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:09:19', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (210, 26, '四川省', '26', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:09:27', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (212, 27, '台湾省', '27', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:09:35', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (214, 28, '天津市', '28', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:09:44', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (216, 29, '香港特别行政区', '29', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:09:55', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (218, 30, '西藏自治区', '30', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:10:05', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (220, 31, '新疆维吾尔自治区', '31', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:10:24', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (222, 32, '云南省', '32', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:10:45', 'admin', '2025-08-02 19:11:04', NULL);
INSERT INTO `sys_dict_data` VALUES (224, 33, '浙江省', '33', 'province', NULL, 'default', 'N', '0', 'admin', '2025-08-02 19:11:14', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 111 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-05-12 14:49:20', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '反馈表类型', 'feedback_type', '0', 'admin', '2025-05-19 10:03:07', 'admin', '2025-05-19 10:03:15', NULL);
INSERT INTO `sys_dict_type` VALUES (101, '反馈处理状态', 'feedback_status', '0', 'admin', '2025-05-19 11:17:29', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (102, '紧急程度', 'urgent', '0', 'admin', '2025-05-26 09:58:53', '', NULL, '通知表用的');
INSERT INTO `sys_dict_type` VALUES (103, '科室', 'dept_name', '0', 'admin', '2025-07-26 20:26:10', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (104, '病历类型', 'record_type', '0', 'admin', '2025-07-26 20:36:19', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (105, '病历状态', 'record_status', '0', 'admin', '2025-07-26 20:38:14', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (106, '是否加密', 'is_encrypted', '0', 'admin', '2025-07-26 20:39:21', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (107, '访问级别', 'access_level', '0', 'admin', '2025-07-27 11:19:01', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (108, '省份', 'province', '0', 'admin', '2025-07-29 15:26:19', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (110, '年龄段', 'age_group', '0', 'admin', '2025-07-31 15:02:00', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-05-12 14:49:21', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-05-12 14:49:21', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-05-12 14:49:21', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 334 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 09:54:27');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 09:57:55');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 10:02:09');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 10:48:59');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-05-26 11:02:42');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 11:02:46');
INSERT INTO `sys_logininfor` VALUES (154, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 11:38:05');
INSERT INTO `sys_logininfor` VALUES (155, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2025-05-26 17:42:17');
INSERT INTO `sys_logininfor` VALUES (156, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2025-05-26 18:06:25');
INSERT INTO `sys_logininfor` VALUES (157, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2025-05-26 18:44:17');
INSERT INTO `sys_logininfor` VALUES (158, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-05-26 19:28:05');
INSERT INTO `sys_logininfor` VALUES (159, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-06-03 16:39:36');
INSERT INTO `sys_logininfor` VALUES (160, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-06-03 20:35:54');
INSERT INTO `sys_logininfor` VALUES (161, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-05 16:32:34');
INSERT INTO `sys_logininfor` VALUES (162, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-16 11:23:31');
INSERT INTO `sys_logininfor` VALUES (163, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-17 11:26:47');
INSERT INTO `sys_logininfor` VALUES (164, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-25 16:37:35');
INSERT INTO `sys_logininfor` VALUES (165, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-25 17:27:48');
INSERT INTO `sys_logininfor` VALUES (166, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-26 20:04:02');
INSERT INTO `sys_logininfor` VALUES (167, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-27 11:05:05');
INSERT INTO `sys_logininfor` VALUES (168, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-27 17:43:40');
INSERT INTO `sys_logininfor` VALUES (169, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-28 09:06:15');
INSERT INTO `sys_logininfor` VALUES (170, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-28 10:22:17');
INSERT INTO `sys_logininfor` VALUES (171, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-28 15:28:14');
INSERT INTO `sys_logininfor` VALUES (172, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-28 16:42:10');
INSERT INTO `sys_logininfor` VALUES (174, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-29 11:05:10');
INSERT INTO `sys_logininfor` VALUES (176, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-29 14:56:22');
INSERT INTO `sys_logininfor` VALUES (178, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-29 15:00:07');
INSERT INTO `sys_logininfor` VALUES (180, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 09:16:34');
INSERT INTO `sys_logininfor` VALUES (182, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 09:16:36');
INSERT INTO `sys_logininfor` VALUES (184, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 09:16:37');
INSERT INTO `sys_logininfor` VALUES (186, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 13:59:50');
INSERT INTO `sys_logininfor` VALUES (188, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 14:39:50');
INSERT INTO `sys_logininfor` VALUES (190, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 15:36:55');
INSERT INTO `sys_logininfor` VALUES (192, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 15:39:53');
INSERT INTO `sys_logininfor` VALUES (194, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-30 16:18:30');
INSERT INTO `sys_logininfor` VALUES (196, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-07-31 14:58:31');
INSERT INTO `sys_logininfor` VALUES (198, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-01 10:54:46');
INSERT INTO `sys_logininfor` VALUES (200, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2025-08-01 14:14:17');
INSERT INTO `sys_logininfor` VALUES (202, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-01 14:14:18');
INSERT INTO `sys_logininfor` VALUES (204, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2025-08-01 16:40:44');
INSERT INTO `sys_logininfor` VALUES (206, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-02 18:55:21');
INSERT INTO `sys_logininfor` VALUES (208, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-02 18:55:22');
INSERT INTO `sys_logininfor` VALUES (210, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-02 18:55:24');
INSERT INTO `sys_logininfor` VALUES (212, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-02 18:55:38');
INSERT INTO `sys_logininfor` VALUES (214, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-04 10:59:55');
INSERT INTO `sys_logininfor` VALUES (216, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-05 16:00:30');
INSERT INTO `sys_logininfor` VALUES (218, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-06 10:47:53');
INSERT INTO `sys_logininfor` VALUES (220, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-06 15:45:47');
INSERT INTO `sys_logininfor` VALUES (222, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-06 16:16:12');
INSERT INTO `sys_logininfor` VALUES (224, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 09:34:55');
INSERT INTO `sys_logininfor` VALUES (226, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 09:34:57');
INSERT INTO `sys_logininfor` VALUES (228, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 10:08:15');
INSERT INTO `sys_logininfor` VALUES (230, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 10:08:15');
INSERT INTO `sys_logininfor` VALUES (232, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 10:08:15');
INSERT INTO `sys_logininfor` VALUES (234, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 10:08:29');
INSERT INTO `sys_logininfor` VALUES (236, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 10:38:02');
INSERT INTO `sys_logininfor` VALUES (238, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 11:09:04');
INSERT INTO `sys_logininfor` VALUES (240, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 11:13:51');
INSERT INTO `sys_logininfor` VALUES (242, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 14:04:24');
INSERT INTO `sys_logininfor` VALUES (244, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 14:24:30');
INSERT INTO `sys_logininfor` VALUES (246, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 15:21:30');
INSERT INTO `sys_logininfor` VALUES (248, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 15:21:34');
INSERT INTO `sys_logininfor` VALUES (250, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:36:08');
INSERT INTO `sys_logininfor` VALUES (252, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:44:06');
INSERT INTO `sys_logininfor` VALUES (254, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:44:07');
INSERT INTO `sys_logininfor` VALUES (256, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:44:07');
INSERT INTO `sys_logininfor` VALUES (258, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:44:07');
INSERT INTO `sys_logininfor` VALUES (260, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:44:07');
INSERT INTO `sys_logininfor` VALUES (262, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-11 16:44:57');
INSERT INTO `sys_logininfor` VALUES (264, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 09:11:46');
INSERT INTO `sys_logininfor` VALUES (266, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 10:46:27');
INSERT INTO `sys_logininfor` VALUES (268, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 13:58:48');
INSERT INTO `sys_logininfor` VALUES (270, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 09:12:04');
INSERT INTO `sys_logininfor` VALUES (272, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 10:56:13');
INSERT INTO `sys_logininfor` VALUES (274, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 11:46:13');
INSERT INTO `sys_logininfor` VALUES (276, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:08:19');
INSERT INTO `sys_logininfor` VALUES (278, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 15:15:56');
INSERT INTO `sys_logininfor` VALUES (280, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 17:27:20');
INSERT INTO `sys_logininfor` VALUES (282, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 09:16:41');
INSERT INTO `sys_logininfor` VALUES (284, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 09:17:04');
INSERT INTO `sys_logininfor` VALUES (286, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 10:14:16');
INSERT INTO `sys_logininfor` VALUES (288, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-15 14:21:49');
INSERT INTO `sys_logininfor` VALUES (290, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 17:31:36');
INSERT INTO `sys_logininfor` VALUES (292, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 19:55:23');
INSERT INTO `sys_logininfor` VALUES (294, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 11:16:04');
INSERT INTO `sys_logininfor` VALUES (296, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 11:35:58');
INSERT INTO `sys_logininfor` VALUES (298, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 14:05:10');
INSERT INTO `sys_logininfor` VALUES (300, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 14:05:12');
INSERT INTO `sys_logininfor` VALUES (302, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2025-08-20 14:12:50');
INSERT INTO `sys_logininfor` VALUES (304, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 14:46:15');
INSERT INTO `sys_logininfor` VALUES (306, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 14:51:24');
INSERT INTO `sys_logininfor` VALUES (308, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:38:52');
INSERT INTO `sys_logininfor` VALUES (310, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:40:13');
INSERT INTO `sys_logininfor` VALUES (312, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-20 15:46:54');
INSERT INTO `sys_logininfor` VALUES (314, 'ming', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误', '2025-08-20 15:46:59');
INSERT INTO `sys_logininfor` VALUES (316, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:47:04');
INSERT INTO `sys_logininfor` VALUES (318, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-20 15:47:16');
INSERT INTO `sys_logininfor` VALUES (320, 'common', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:47:20');
INSERT INTO `sys_logininfor` VALUES (322, 'common', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-20 15:47:31');
INSERT INTO `sys_logininfor` VALUES (324, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:47:35');
INSERT INTO `sys_logininfor` VALUES (326, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-20 15:48:43');
INSERT INTO `sys_logininfor` VALUES (328, 'common', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:48:48');
INSERT INTO `sys_logininfor` VALUES (330, 'common', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-20 15:49:13');
INSERT INTO `sys_logininfor` VALUES (332, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-20 15:49:18');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int(11) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int(11) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2250 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 5, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-05-12 14:49:16', 'admin', '2025-08-20 14:56:11', '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 6, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-05-12 14:49:16', 'admin', '2025-08-20 14:56:24', '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '1', '0', '', 'tool', 'admin', '2025-05-12 14:49:16', 'admin', '2025-08-20 14:56:47', '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-05-12 14:49:16', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-05-12 14:49:16', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-05-12 14:49:16', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-05-12 14:49:16', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-05-12 14:49:16', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-05-12 14:49:16', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-05-12 14:49:16', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-05-12 14:49:16', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-05-12 14:49:16', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-05-12 14:49:17', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-05-12 14:49:17', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-05-12 14:49:17', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-05-12 14:49:17', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-05-12 14:49:17', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-05-12 14:49:17', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-05-12 14:49:17', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-05-12 14:49:17', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-05-12 14:49:17', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-05-12 14:49:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-05-12 14:49:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '用户服务', 0, 4, 'usercenter', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'peoples', 'admin', '2025-05-19 09:39:32', 'admin', '2025-08-20 14:56:06', '');
INSERT INTO `sys_menu` VALUES (2041, '客服服务', 2000, 3, 'sessions', NULL, NULL, '', 1, 0, 'M', '1', '1', '', 'message', 'admin', '2025-05-19 15:11:50', 'admin', '2025-08-20 14:50:39', '');
INSERT INTO `sys_menu` VALUES (2109, '反馈处理', 2000, 2, 'reslove', 'UserService/reslove/index', NULL, '', 1, 0, 'C', '0', '0', 'UserService:reslove:list', 'edit', 'admin', '2025-05-22 15:09:27', 'admin', '2025-05-23 10:00:08', '反馈处理菜单');
INSERT INTO `sys_menu` VALUES (2110, '反馈处理查询', 2109, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:reslove:query', '#', 'admin', '2025-05-22 15:09:27', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2111, '反馈处理新增', 2109, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:reslove:add', '#', 'admin', '2025-05-22 15:09:27', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2112, '反馈处理修改', 2109, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:reslove:edit', '#', 'admin', '2025-05-22 15:09:27', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2113, '反馈处理删除', 2109, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:reslove:remove', '#', 'admin', '2025-05-22 15:09:27', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2114, '反馈处理导出', 2109, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:reslove:export', '#', 'admin', '2025-05-22 15:09:27', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2115, '反馈中心', 2000, 1, 'feedback', 'UserService/feedback/index', NULL, '', 1, 0, 'C', '0', '0', 'UserService:feedback:list', 'bug', 'admin', '2025-05-22 15:14:30', 'admin', '2025-05-23 10:00:01', '反馈中心菜单');
INSERT INTO `sys_menu` VALUES (2116, '反馈中心查询', 2115, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:feedback:query', '#', 'admin', '2025-05-22 15:14:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2117, '反馈中心新增', 2115, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:feedback:add', '#', 'admin', '2025-05-22 15:14:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2118, '反馈中心修改', 2115, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:feedback:edit', '#', 'admin', '2025-05-22 15:14:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2119, '反馈中心删除', 2115, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:feedback:remove', '#', 'admin', '2025-05-22 15:14:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2120, '反馈中心导出', 2115, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'UserService:feedback:export', '#', 'admin', '2025-05-22 15:14:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2133, '公告信息', 0, 2, 'ac', 'ry-ac/ac/index', NULL, '', 1, 0, 'C', '1', '0', 'ry-ac:ac:list', 'bug', 'admin', '2025-05-26 10:59:36', 'admin', '2025-08-20 15:46:02', '公告信息菜单');
INSERT INTO `sys_menu` VALUES (2134, '公告信息查询', 2133, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'ry-ac:ac:query', '#', 'admin', '2025-05-26 10:59:36', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2135, '公告信息新增', 2133, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'ry-ac:ac:add', '#', 'admin', '2025-05-26 10:59:36', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2136, '公告信息修改', 2133, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'ry-ac:ac:edit', '#', 'admin', '2025-05-26 10:59:36', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2137, '公告信息删除', 2133, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'ry-ac:ac:remove', '#', 'admin', '2025-05-26 10:59:36', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2138, '公告信息导出', 2133, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'ry-ac:ac:export', '#', 'admin', '2025-05-26 10:59:36', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2139, '通知编辑与管理', 0, 2, 'notices', 'notice/notices/index', NULL, '', 1, 0, 'C', '1', '0', 'notice:notices:list', 'bug', 'admin', '2025-05-26 10:59:58', 'admin', '2025-08-20 15:46:09', '通知编辑与管理菜单');
INSERT INTO `sys_menu` VALUES (2140, '通知编辑与管理查询', 2139, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'notice:notices:query', '#', 'admin', '2025-05-26 10:59:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2141, '通知编辑与管理新增', 2139, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'notice:notices:add', '#', 'admin', '2025-05-26 10:59:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2142, '通知编辑与管理修改', 2139, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'notice:notices:edit', '#', 'admin', '2025-05-26 10:59:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2143, '通知编辑与管理删除', 2139, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'notice:notices:remove', '#', 'admin', '2025-05-26 10:59:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2144, '通知编辑与管理导出', 2139, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'notice:notices:export', '#', 'admin', '2025-05-26 10:59:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2151, '文章发布', 2234, 1, 'article', 'article/article/index', NULL, '', 1, 0, 'C', '0', '0', 'article:article:list', '#', 'admin', '2025-05-26 14:09:26', 'admin', '2025-08-20 14:52:56', '文章发布菜单');
INSERT INTO `sys_menu` VALUES (2152, '文章发布查询', 2151, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'article:article:query', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2153, '文章发布新增', 2151, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'article:article:add', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2154, '文章发布修改', 2151, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'article:article:edit', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2155, '文章发布删除', 2151, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'article:article:remove', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2156, '文章发布导出', 2151, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'article:article:export', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2157, '政策查询', 2234, 1, 'policy', 'policy/policy/index', NULL, '', 1, 0, 'C', '0', '0', 'policy:policy:list', '#', 'admin', '2025-05-26 14:09:26', 'admin', '2025-08-20 14:53:08', '政策查询菜单');
INSERT INTO `sys_menu` VALUES (2158, '政策查询查询', 2157, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'policy:policy:query', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2159, '政策查询新增', 2157, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'policy:policy:add', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2160, '政策查询修改', 2157, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'policy:policy:edit', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2161, '政策查询删除', 2157, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'policy:policy:remove', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2162, '政策查询导出', 2157, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'policy:policy:export', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2163, '视频发布', 2234, 1, 'video', 'video/video/index', NULL, '', 1, 0, 'C', '0', '0', 'video:video:list', '#', 'admin', '2025-05-26 14:09:26', 'admin', '2025-08-20 14:54:00', '视频发布菜单');
INSERT INTO `sys_menu` VALUES (2164, '视频发布查询', 2163, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'video:video:query', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2165, '视频发布新增', 2163, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'video:video:add', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2166, '视频发布修改', 2163, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'video:video:edit', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2167, '视频发布删除', 2163, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'video:video:remove', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2168, '视频发布导出', 2163, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'video:video:export', '#', 'admin', '2025-05-26 14:09:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2169, '门户内容管理子系统前台', 0, 2, 'desk-notices', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'component', 'admin', '2025-05-26 19:04:11', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2176, '电子病历', 0, 2, 'record', 'system/record/index', NULL, '', 1, 0, 'C', '0', '0', 'system:record:list', 'druid', 'admin', '2025-07-28 08:52:06', 'admin', '2025-08-20 15:46:12', '电子病历菜单');
INSERT INTO `sys_menu` VALUES (2177, '电子病历查询', 2176, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:record:query', '#', 'admin', '2025-07-28 08:52:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2178, '电子病历新增', 2176, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:record:add', '#', 'admin', '2025-07-28 08:52:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2179, '电子病历修改', 2176, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:record:edit', '#', 'admin', '2025-07-28 08:52:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2180, '电子病历删除', 2176, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:record:remove', '#', 'admin', '2025-07-28 08:52:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2181, '电子病历导出', 2176, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:record:export', '#', 'admin', '2025-07-28 08:52:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2182, '数据统计与分析', 0, 2, 'BigData', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'redis', 'admin', '2025-07-29 15:05:09', 'admin', '2025-08-20 15:46:16', '');
INSERT INTO `sys_menu` VALUES (2184, '健康数据统计', 2182, 1, 'healthData', 'BigData/healthData/index', NULL, '', 1, 0, 'C', '0', '0', 'system:healthData:list', 'table', 'admin', '2025-07-29 15:12:14', 'admin', '2025-08-14 10:18:32', '健康数据菜单');
INSERT INTO `sys_menu` VALUES (2186, '健康数据查询', 2184, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:healthData:query', '#', 'admin', '2025-07-29 15:12:15', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2188, '健康数据新增', 2184, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:healthData:add', '#', 'admin', '2025-07-29 15:12:15', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2190, '健康数据修改', 2184, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:healthData:edit', '#', 'admin', '2025-07-29 15:12:15', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2192, '健康数据删除', 2184, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:healthData:remove', '#', 'admin', '2025-07-29 15:12:15', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2194, '健康数据导出', 2184, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:healthData:export', '#', 'admin', '2025-07-29 15:12:15', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2196, '健康数据分析', 2182, 1, 'analyzer', 'BigData/analyzer/index', NULL, '', 1, 0, 'C', '0', '0', 'system:analyzer:list', 'chart', 'admin', '2025-08-11 09:37:00', 'admin', '2025-08-11 09:43:38', '');
INSERT INTO `sys_menu` VALUES (2198, '问答', 2234, 1, 'qa', 'qa/qa/index', NULL, '', 1, 0, 'C', '0', '0', 'qa:qa:list', '#', 'admin', '2025-08-20 14:22:27', 'admin', '2025-08-20 14:51:54', '问答菜单');
INSERT INTO `sys_menu` VALUES (2200, '问答查询', 2198, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'qa:qa:query', '#', 'admin', '2025-08-20 14:22:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2202, '问答新增', 2198, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'qa:qa:add', '#', 'admin', '2025-08-20 14:22:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2204, '问答修改', 2198, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'qa:qa:edit', '#', 'admin', '2025-08-20 14:22:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2206, '问答删除', 2198, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'qa:qa:remove', '#', 'admin', '2025-08-20 14:22:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2208, '问答导出', 2198, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'qa:qa:export', '#', 'admin', '2025-08-20 14:22:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2210, '测试信息', 2234, 1, 'tests', 'tests/tests/index', NULL, '', 1, 0, 'C', '0', '0', 'tests:tests:list', '#', 'admin', '2025-08-20 14:22:53', 'admin', '2025-08-20 14:53:18', '测试信息菜单');
INSERT INTO `sys_menu` VALUES (2212, '测试信息查询', 2210, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'tests:tests:query', '#', 'admin', '2025-08-20 14:22:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2214, '测试信息新增', 2210, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'tests:tests:add', '#', 'admin', '2025-08-20 14:22:55', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2216, '测试信息修改', 2210, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'tests:tests:edit', '#', 'admin', '2025-08-20 14:22:55', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2218, '测试信息删除', 2210, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'tests:tests:remove', '#', 'admin', '2025-08-20 14:22:55', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2220, '测试信息导出', 2210, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'tests:tests:export', '#', 'admin', '2025-08-20 14:22:55', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2222, '在线咨询', 2234, 1, 'consult', 'consult/consult/index', NULL, '', 1, 0, 'C', '0', '0', 'consult:consult:list', '#', 'admin', '2025-08-20 14:23:17', 'admin', '2025-08-20 14:53:29', '在线咨询菜单');
INSERT INTO `sys_menu` VALUES (2224, '在线咨询查询', 2222, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'consult:consult:query', '#', 'admin', '2025-08-20 14:23:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2226, '在线咨询新增', 2222, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'consult:consult:add', '#', 'admin', '2025-08-20 14:23:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2228, '在线咨询修改', 2222, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'consult:consult:edit', '#', 'admin', '2025-08-20 14:23:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2230, '在线咨询删除', 2222, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'consult:consult:remove', '#', 'admin', '2025-08-20 14:23:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2232, '在线咨询导出', 2222, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'consult:consult:export', '#', 'admin', '2025-08-20 14:23:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2234, '健康知识库', 0, 2, 'jyzxt', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'education', 'admin', '2025-08-20 14:50:35', 'admin', '2025-08-20 15:46:20', '');
INSERT INTO `sys_menu` VALUES (2238, '新闻', 0, 1, 'news', 'news/news/index', NULL, '', 1, 0, 'C', '1', '0', 'news:news:list', '#', 'admin', '2025-08-20 15:03:00', 'admin', '2025-08-20 15:04:37', '新闻菜单');
INSERT INTO `sys_menu` VALUES (2240, '新闻查询', 2238, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'news:news:query', '#', 'admin', '2025-08-20 15:03:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2242, '新闻新增', 2238, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'news:news:add', '#', 'admin', '2025-08-20 15:03:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2244, '新闻修改', 2238, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'news:news:edit', '#', 'admin', '2025-08-20 15:03:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2246, '新闻删除', 2238, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'news:news:remove', '#', 'admin', '2025-08-20 15:03:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2248, '新闻导出', 2238, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'news:news:export', '#', 'admin', '2025-08-20 15:03:05', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2025-05-12 14:49:21', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2025-05-12 14:49:21', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_notices
-- ----------------------------
DROP TABLE IF EXISTS `sys_notices`;
CREATE TABLE `sys_notices`  (
  `notice_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '通知表自增ID',
  `notice_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知标题',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知来源',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '发布账号',
  `time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `context` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知内容',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `urgent` int(11) NULL DEFAULT NULL COMMENT '紧急程度',
  PRIMARY KEY (`notice_id`) USING BTREE,
  INDEX `FK_notice_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `FK_notice_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notices
-- ----------------------------
INSERT INTO `sys_notices` VALUES (1, '四川省2025年全民营养周主题宣传活动正式启动', '省卫生健康委', 1, 'admin', NULL, '5月17日，由四川省卫生健康委员会主办，成都医学院、省营养学会、省营养师协会、四川大学华西公共卫生学院（华西第四医院）承办的四川省2025年全民营养周主题宣传活动启动仪式在成都医学院新都校区举行。省卫生健康委副主任张盛林出席启动仪式并致辞。启动仪式上，省营养学会、省营养师协会表扬了营养科普先进个人、“全民营养周”先进个人和先进集体。营养健康领域专家针对吃动平衡、科学减重、营养健康环境建设等热点话题分别做了主题报告。\n\n2025年5月17日—23日是第11届全民营养周。按照国民营养健康指导委员会办公室工作部署要求，我省卫生健康系统围绕“吃动平衡 健康体重 全民行动”的主题，计划在全省21个市（州）举办多场宣传活动，重点推广《中国居民膳食指南（2022）》及相关食养指南，倡导“减油、增豆、加奶”和“增加蔬菜水果、粗粮和水产消费”核心信息，强化宣传合理膳食和食养对促进健康的重要作用，引导民众养成“健康饮食 合理膳食”的良好习惯。\n\n省卫生健康委、省市场监管局等部门领导和专家，成都医学院师生共300余人参加活动。', '2025-05-21 16:04:57', 0);
INSERT INTO `sys_notices` VALUES (5, '四川考生顺利完成2025年住院医师规范化培训及助理全科医生培训结业专业理论考核', '省卫生健康委', 1, 'admin', '2025-05-23 00:00:00', '5月10日，四川省住院医师规范化培训及助理全科医生培训结业专业理论考核在成都开放大学、西南石油大学等4个考点顺利开考，全省5522名考生参加考核，涵盖内科、外科等34个住院医师规范化培训专业及助理全科。\n省卫生健康委高度重视住培考核工作，精心组织各考点开展考场布置、考务培训、设备调试等考前准备工作，安排医务人员、安保人员进点保障，组织8名住培基地管理人员全程巡考，运用信息化手段强化考场管理，全方位保障考生安全顺利完成考核。\n\n省卫生健康委党组成员、副主任、机关党委书记张峰带领委科教处、省医学科技教育中心、委人才服务中心等单位相关负责同志现场巡考，实地巡查考场布置、考务组织、后勤保障等工作。', '2025-05-23 18:27:56', 0);
INSERT INTO `sys_notices` VALUES (6, '国务院办公厅关于印发《深化医药卫生体制改革  2024年重点工作任务》的通知', '国办发', 1, 'admin', '2025-05-23 00:00:00', '2024年是中华人民共和国成立75周年，是实现“十四五”规划目标任务的关键一年。深化医药卫生体制改革要坚持以习近平新时代中国特色社会主义思想为指导，全面贯彻落实党的二十大精神和党中央、国务院决策部署，聚焦医保、医疗、医药协同发展和治理，推动卫生健康事业高质量发展，提高人民群众获得感幸福感安全感。\n\n一、加强医改组织领导\n\n（一）加强医改工作统筹协调。推动地方各级政府进一步落实全面深化医改责任，巩固完善改革推进工作机制，及时研究解决改革中的重大问题。探索建立医保、医疗、医药统一高效的政策协同、信息联通、监管联动机制。加强医改监测，及时总结推广地方医改经验做法。\n\n二、深入推广三明医改经验\n\n（二）因地制宜学习推广三明医改经验。各地要按照“腾空间、调结构、保衔接”的路径，结合实际加大探索，推进改革整体联动，促进服务上下协同，深化以公益性为导向的公立医院改革，推动以治病为中心转向以人民健康为中心。支持指导三明医改向纵深推进。\n\n（三）推进药品和医用耗材集中带量采购提质扩面。开展新批次国家组织药品和医用耗材集中带量采购（以下简称集采），对协议期满批次及时开展接续工作。2024年各省份至少开展一批省级（含省际联盟）药品和医用耗材集采，实现国家和省级集采药品数合计达到500个、医用耗材集采接续推进的目标。进一步加强集采执行工作，落实集采医保资金结余留用政策，完善激励约束机制，促进医疗机构如实填报采购量并合理优先使用中选产品。加强集采中选药品和医用耗材质量监管。完善提升医药集采平台功能，加强网上采购监督，提高药品和医用耗材网采率。\n\n（四）深化医疗服务价格改革。指导内蒙古、浙江、四川等3个试点省份开展深化医疗服务价格改革全省（区）试点，指导唐山、苏州、厦门、赣州、乐山等5个试点城市进一步探索建立医疗服务价格新机制。推进医疗服务价格动态调整工作，经评估符合调价条件的地区及时完成调价。\n\n（五）深化医保支付方式改革。2024年，所有统筹地区开展按疾病诊断相关分组（DRG）付费或按病种分值（DIP）付费改革，合理确定支付标准并建立动态调整机制。对紧密型医疗联合体实行医保总额付费，完善总额测算、结余留用和合理超支分担机制。开展中医优势病种付费试点。研究对创新药和先进医疗技术应用给予在DRG/DIP付费中除外支付等政策倾斜。\n\n（六）深化公立医院薪酬制度改革。研究制定关于医疗服务收入内涵与薪酬制度衔接的办法。注重医务人员稳定收入和有效激励，进一步发挥薪酬制度的保障功能。加强对医院内部分配的指导监督，严禁向科室和医务人员下达创收指标，医务人员薪酬不得与药品、卫生材料、检查、化验等业务收入挂钩。进一步落实基层医疗卫生机构工资政策。\n\n三、进一步完善医疗卫生服务体系\n\n（七）提高公共卫生服务能力。推进传染病监测预警与应急指挥能力建设。推进国家紧急医学救援基地、国家重大传染病防治基地等重点项目建设。基本公共卫生服务经费人均财政补助标准提高5元。推进基层多病共防、多病共管和医防融合服务，开展传染病防控医防协同、医防融合创新试点。推进医疗机构疾控监督员制度试点。开展探索赋予公共卫生医师处方权试点。\n\n（八）加强基层医疗卫生服务能力建设。改善基层医疗卫生机构基础设施条件，推广智慧医疗辅助信息系统。加强中心卫生院建设。组织二、三级医院通过人员下沉、远程医疗、培训、巡回医疗等方式提高基层能力。研究推进基层医疗卫生机构绩效评估工作。组织开展基层卫生健康综合试验区绩效评估，完善动态调整机制。\n\n（九）有序推进国家医学中心、国家区域医疗中心设置建设。根据规划合理设置国家医学中心和国家区域医疗中心（以下称双中心）。推进双中心建设项目实施。研究制定关于国家区域医疗中心建设的指导意见。以落实功能定位、发挥引领带动作用为重点，健全双中心管理体制、运行机制和跟踪评价机制。\n\n（十）深化紧密型医疗联合体改革。深入推进紧密型城市医疗集团建设试点，探索完善相应的管理体制和运行机制。以省份为单位全面推开紧密型县域医共体建设。加强县级医院能力建设。鼓励有条件的县级中医医院牵头组建紧密型县域医共体。开展紧密型城市医疗集团绩效考核和紧密型县域医共体建设成效监测工作。支持国有企业办医疗机构、军队医院参与各种形式的医疗联合体。\n\n（十一）推进中医药传承创新发展。推进国家中医药传承创新中心、中西医协同“旗舰”医院等建设。支持中药工业龙头企业全产业链布局，加快中药全产业链追溯体系建设。\n\n（十二）提升卫生健康人才能力。制定关于深化医教协同加快临床医学人才培养改革的意见。健全医教协同机制，推动落实以需定招要求，合理确定招生规模和结构。对住院医师规范化培训基地实行分类指导、分类管理，健全动态管理机制。规范和加强继续医学教育管理。实施医学高层次人才计划。实施卓越中医药师资培训计划。为中西部乡镇卫生院招收8000名左右农村订单定向免费本科医学生。继续实施大学生乡村医生专项计划，落实2020年以来按规定进入村卫生室的大学生村医纳入乡镇卫生院编制管理政策。进一步提高乡村医生队伍中执业（助理）医师占比。开展全国医养结合人才能力提升培训项目。\n\n（十三）开展优质高效医疗卫生服务体系改革试点。指导部分城市开展试点，探索以上下联动为重点，以人才和信息化为支撑，深化拓展体制机制改革，率先建设优质高效整合型医疗卫生服务体系。\n\n四、推动公立医院高质量发展\n\n（十四）推动各级各类公立医院高质量发展。落实公立医院党委领导下的院长负责制，坚持公益性，扩大普惠性，提高可及性。深入实施公立医院高质量发展促进行动和公立医院绩效考核。推进高水平医院提升临床研究和成果转化能力试点。推进以业财融合为重点的公立医院运营管理。加强公立医院债务风险管控，指导推动各地有序分类化解公立医院长期债务。制定关于加强护士队伍建设优化护理服务的指导性文件，扩大专业护理人才招用规模，保障护理人员待遇，合理调整提高护理服务价格，提升患者护理服务体验。制定关于医院病房改造提升的指导性文件，推进医院病房适老化、便利化改造。制定规范发展特需医疗服务的政策，满足群众多样化医疗服务需求。制定医疗机构检查检验结果互认工作指导规则。加强公立医院改革与高质量发展项目管理，新增一批项目城市。加强统筹规划和规范管理，强化支持保障，促进国有企业办医疗机构高质量发展。\n\n五、促进完善多层次医疗保障体系\n\n（十五）健全基本医疗保障制度。健全基本医保筹资和待遇调整机制，居民医保人均财政补助标准提高30元。推进基本医保省级统筹。制定村卫生室纳入医保定点管理的政策。指导地方按规定落实分类资助参加基本医保的政策，推动做到应保尽保。建立基本医疗保险基金风险预警机制。加强职工医保门诊共济保障机制建设。有条件的地方可探索参加职工医保的灵活就业人员同步参加生育保险。\n\n（十六）发展商业健康保险。制定关于规范城市定制型商业医疗保险的指导性文件。推动商业健康保险产品扩大创新药支付范围。选择部分地区开展试点，探索推进商业健康保险就医费用线上快速结算。\n\n六、深化药品领域改革创新\n\n（十七）完善药品使用和管理。推动国家基本药物目录与国家医保药品目录、药品集采、仿制药质量与疗效一致性评价协同衔接，适时优化调整国家基本药物目录。研究制定关于建立基层医疗卫生机构药品联动管理机制的政策文件。加大创新药临床综合评价力度，促进新药加快合理应用。\n\n（十八）深化药品审评审批制度改革。制定关于全链条支持创新药发展的指导性文件。加快创新药、罕见病治疗药品、临床急需药品等以及创新医疗器械、疫情防控药械审评审批。制定发布第五批鼓励研发申报儿童药品清单和第四批鼓励仿制药品目录。健全中药审评证据体系，加快古代经典名方中药复方制剂审评审批，促进医疗机构中药制剂向新药转化。支持符合要求的医疗机构制剂在国家区域医疗中心输出医院和项目医院间调剂使用。\n\n（十九）完善药品供应保障机制。建设现代药品流通体系，提升药品供应保障能力。完善短缺药品保供稳价报告机制和分级应对管理措施。推进易短缺药品生产储备、停产报告、价格异常、流通库存等信息监测预警和共享共用。完善药品使用监测工作机制。研究完善儿童用药供应保障工作机制。全面实施第三类医疗器械（含体外诊断试剂）唯一标识。\n\n七、统筹推进其他重点改革\n\n（二十）推进数字化赋能医改。深入开展全国医疗卫生机构信息互通共享攻坚行动。推动健康医疗领域公共数据资源开发利用。推进医疗服务事项“掌上办”、“网上办”。整合医疗医药数据要素资源，围绕创新药等重点领域建设成果转化交易服务平台。\n\n（二十一）深入推进“一老一小”相关改革。进一步推进婴幼儿照护服务体系建设，发展普惠托育服务。在医疗机构推广老年健康综合评估技术。深入推进医养结合，开展社区医养结合能力提升行动。\n\n（二十二）加强医药卫生领域综合监管。扎实做好全国医药领域腐败问题集中整治工作，深化体制机制改革，加强廉政建设，持续推进全链条全要素全覆盖治理。开展高费用和异常费用病例核查工作。探索运用穿透式监管，改进监管效果。研究出台医药企业防范商业贿赂合规指引。完善医保基金飞行检查工作机制，建立“回头看”机制。制定促进和规范民营医院发展的政策。', '2025-05-23 18:27:58', 1);
INSERT INTO `sys_notices` VALUES (7, '国务院办公厅关于提升中药质量  促进中医药产业高质量发展的意见', '国务院办公厅', 1, 'admin', '2025-05-23 00:00:00', '各省、自治区、直辖市人民政府，国务院各部委、各直属机构：\n\n为加快提升中药质量、促进中医药产业高质量发展，经国务院同意，现提出以下意见：\n\n一、总体要求\n\n以习近平新时代中国特色社会主义思想为指导，全面贯彻党的二十大和二十届二中、三中全会精神，以提升中药质量为基础，以科技创新为支撑，以体制机制改革为保障，实现常用中药材规范种植和稳定供给，加快构建现代化产业体系，形成传承创新并重、布局结构合理、装备制造先进、质量安全可靠、竞争能力强的中医药产业高质量发展格局，更好增进人民健康福祉和服务中国式现代化。\n\n二、加强中药资源保护利用\n\n（一）加大中药资源保护力度。编制中药资源保护和发展规划。研究修订《野生药材资源保护管理条例》，完善分级保护制度。加强药用野生动植物物种就地和迁地保护。\n\n（二）规范珍稀中药资源开发利用。严格依照法律法规保护野生动植物。建立珍稀中药资源调查机制。开展关键技术攻关，突破一批珍稀中药资源的繁育、仿生、替代技术。编制资源受限类矿物药合理使用清单。\n\n（三）推进中药资源统计监测。加强中药资源数据库建设，促进数据共享。完善中药材生产相关统计，开展常用中药材种植养殖、流通等信息统计。加强中医药、农业农村、林草、工业和信息化等部门数据互通共享，强化信息分析、应用和预警。\n\n三、提升中药材产业发展水平\n\n（四）发展中药材现代种业。研究制定中药材种子管理办法。加强中药材种质资源保护和利用，鼓励开展中药材育种攻关，完善中药材种业基地布局，结合实施现代种业提升工程等，建设高质量良种繁育基地，推广应用优质种子种苗。\n\n（五）推进中药材生态种植养殖。持续推行《中药材生产质量管理规范》，推动常用中药材规范化种植，推行订单生产、定制药园等模式。因地制宜发展林草中药材，依托符合条件的林场发展生态种植、野生抚育、仿野生栽培，健全中药材生态产品价值实现机制、拓宽实现路径。推进用于药用作物的农药登记，推行病虫害绿色防控和安全用药。加强中药材种植技术集成创新，鼓励研发推广适用于中药材生产的农机装备。鼓励中药材种植养殖基地获得国际通行的质量管理体系认证。\n\n（六）加强中药材流通和储备体系建设。指导建设一批产地加工基地，推广建设产地仓，有效缩减产区向生产、流通企业以及大型终端用户供应的中间环节。加强中药材市场管理，明确责任主体，规范中药材流通秩序，开展“丰储欠补”稳定市场供应。支持第三方检测平台建设，加大对线上线下销售中药材的质量监管力度，坚决查处掺杂掺假、以假充真等违规违法行为。完善中药材价格监管机制，严厉打击哄抬价格等违法行为。提升中药材储备和供应保障能力，指导企业在大宗中药材产地建设一批储备库。', '2025-05-23 18:27:59', 1);
INSERT INTO `sys_notices` VALUES (8, '国务院办公厅关于印发《深化医药卫生体制改革  2024年重点工作任务》的通知', '国务院办公厅', 1, 'admin', '2025-05-23 00:00:00', '2024年是中华人民共和国成立75周年，是实现“十四五”规划目标任务的关键一年。深化医药卫生体制改革要坚持以习近平新时代中国特色社会主义思想为指导，全面贯彻落实党的二十大精神和党中央、国务院决策部署，聚焦医保、医疗、医药协同发展和治理，推动卫生健康事业高质量发展，提高人民群众获得感幸福感安全感。\n\n一、加强医改组织领导\n\n（一）加强医改工作统筹协调。推动地方各级政府进一步落实全面深化医改责任，巩固完善改革推进工作机制，及时研究解决改革中的重大问题。探索建立医保、医疗、医药统一高效的政策协同、信息联通、监管联动机制。加强医改监测，及时总结推广地方医改经验做法。\n\n二、深入推广三明医改经验\n\n（二）因地制宜学习推广三明医改经验。各地要按照“腾空间、调结构、保衔接”的路径，结合实际加大探索，推进改革整体联动，促进服务上下协同，深化以公益性为导向的公立医院改革，推动以治病为中心转向以人民健康为中心。支持指导三明医改向纵深推进。\n\n（三）推进药品和医用耗材集中带量采购提质扩面。开展新批次国家组织药品和医用耗材集中带量采购（以下简称集采），对协议期满批次及时开展接续工作。2024年各省份至少开展一批省级（含省际联盟）药品和医用耗材集采，实现国家和省级集采药品数合计达到500个、医用耗材集采接续推进的目标。进一步加强集采执行工作，落实集采医保资金结余留用政策，完善激励约束机制，促进医疗机构如实填报采购量并合理优先使用中选产品。加强集采中选药品和医用耗材质量监管。完善提升医药集采平台功能，加强网上采购监督，提高药品和医用耗材网采率。\n\n（四）深化医疗服务价格改革。指导内蒙古、浙江、四川等3个试点省份开展深化医疗服务价格改革全省（区）试点，指导唐山、苏州、厦门、赣州、乐山等5个试点城市进一步探索建立医疗服务价格新机制。推进医疗服务价格动态调整工作，经评估符合调价条件的地区及时完成调价。\n\n（五）深化医保支付方式改革。2024年，所有统筹地区开展按疾病诊断相关分组（DRG）付费或按病种分值（DIP）付费改革，合理确定支付标准并建立动态调整机制。对紧密型医疗联合体实行医保总额付费，完善总额测算、结余留用和合理超支分担机制。开展中医优势病种付费试点。研究对创新药和先进医疗技术应用给予在DRG/DIP付费中除外支付等政策倾斜。\n\n（六）深化公立医院薪酬制度改革。研究制定关于医疗服务收入内涵与薪酬制度衔接的办法。注重医务人员稳定收入和有效激励，进一步发挥薪酬制度的保障功能。加强对医院内部分配的指导监督，严禁向科室和医务人员下达创收指标，医务人员薪酬不得与药品、卫生材料、检查、化验等业务收入挂钩。进一步落实基层医疗卫生机构工资政策。', '2025-05-23 18:28:01', 2);
INSERT INTO `sys_notices` VALUES (9, '关于开展“儿科和精神卫生服务年”行动（2025-2027年）的通知', '国家卫生健康委', 1, 'admin', '2025-05-23 00:00:00', '为深入贯彻落实党的二十届三中全会精神，着力解决好人民群众关心的问题，做好儿科、心理健康和精神卫生服务相关工作，满足人民群众健康服务需求，制定本方案。\n\n一、工作目标\n\n通过开展“儿科和精神卫生服务年”行动，进一步提高儿科、心理健康和精神卫生服务可及性，增强群众获得感。到2027年，儿童常见病、多发病基本在市县内得到解决，重大疾病在区域内得到救治，儿科就诊连续性、便利性进一步增强，就医感受度明显提升。精神专科医院以及规模较大的相关医疗机构普遍开设心理门诊、睡眠门诊等，医务人员普遍关注患者心理健康和精神卫生问题。心理健康科普宣传常态化开展，社会公众对常见心理问题和精神障碍的认知和自我调适能力提高，社会歧视和病耻感减轻，主动就医意识进一步增强。\n\n二、行动范围\n\n各级卫生健康行政部门（含中医药主管部门、疾控部门、军队有关单位，下同），各级各类医疗机构。\n\n三、重点任务及措施\n\n（一）儿科服务重点任务。\n\n1.增加儿科服务供给。二、三级公立综合医院及三级中医医院结合专科基础和所在地儿童就医需求，科学规划设置儿科门急诊和病房，配备儿科医疗力量，实现2025年11月底前，全国二、三级公立综合医院、三级中医医院和二、三级妇幼保健院均提供儿科服务。强化基层医疗卫生机构医生儿童常见病诊疗培训，做实0-6岁儿童健康管理服务内容，通过全科、中医科等科室医务人员提供儿科诊疗服务，鼓励基层医疗卫生机构单独设置儿科。到2025年底，乡镇卫生院和社区卫生服务中心提供儿科常见病诊疗服务比例达到90%以上。\n\n2.推进儿科医联体建设。鼓励地级市儿童医院、妇幼保健院、综合医院和中医医院儿科牵头组建儿科医联体，分区包片覆盖网格化布局的紧密型城市医疗集团。县级医院要依托紧密型县域医共体帮扶指导辖区乡镇卫生院、社区卫生服务中心提供儿科服务。强化医疗机构间的儿科协作，向基层下沉儿科医疗资源，促进儿科共建共享。到2027年，以地级市和县（市）为单位，实现儿科医联体全覆盖。国家儿童医学中心、国家儿童区域医疗中心、省级儿童医院和国家中医儿科优势专科所在医院全部牵头组建儿科医联体，辐射带动地市级和县级医院，开展儿科专业培训，强化儿童疾病标准化、同质化诊疗和管理。\n\n3.构建儿童重大疾病诊疗协作网络。围绕儿童重症、肿瘤、血液病、罕见病、感染等重大疾病诊疗需求，依托省内高水平医院牵头构建省级儿童重大疾病诊疗协作网络，覆盖所有地级市和县（市）。建立协作网络工作机制，完善儿童重大疾病管理制度，提高儿童重大疾病识别、诊疗水平。到2027年，以省为单位，实现儿童重大疾病诊疗协作网络全覆盖。发挥国家儿童医学中心、国家儿童区域医疗中心辐射带动作用，提高各区域和各省的儿童重大疾病救治水平，促进儿童重大疾病在区域内得到救治。', '2025-05-23 18:33:29', 1);
INSERT INTO `sys_notices` VALUES (10, '关于征集2025年中国生物医药领域科技成果（第一批）的通知', '计划与审计监督处', 1, 'admin', '2025-05-23 00:00:00', '为深入实施创新驱动发展战略，加速生物医药领域科技创新与成果转化，推动健康中国建设，中国生物技术发展中心现向全国各高校、科研院所、医疗卫生机构、企业等创新主体，组织征集2025年中国生物医药领域科技成果（第一批），以期全面展现我国生物医药领域的最新进展与成就。同时，为了加速科技成果向现实生产力转化，中国生物技术发展中心将择机联合地方政府，举办科技成果路演、成果需求对接会等系列活动，构建一个更加开放、高效、互动的科技成果展示与交流平台，促进创新成果的推广与应用。我们期待并欢迎各有关单位积极参与和支持，共同推动生物医药领域科技创新与成果转化事业取得新进展。\n\n一、征集范围及要求\n\n1.征集范围为生物医药领域具有转化潜力的优秀科技成果，包括但不限于合成生物学、人工智能赋能医疗、基因与细胞治疗、创新药物/疫苗研发、生物制造、诊疗装备与生物医用材料、体外诊断技术、特医食品、医疗美容等。\n\n2.项目须具有创新性、市场潜力和商业化可行性，填报的科技成果项目信息真实可靠，知识产权清晰明确，拟推广落地的科技成果，应获得专利或通过第三方科技成果评价。\n\n3.参与成果或项目基本信息应确保可面向社会公开。\n\n二、征集流程\n\n1.请于2025年3月31日前，填报2025年中国生物医药领域科技成果（第一批）（word版本）信息表（若有成果简介图片、知识产权证明及获得资助证明等佐证材料，单独打包为压缩包）并发送至邮箱：jihuachu@cncbd.org.cn。\n\n2.项目征集结束后一周内对所提交的项目进行筛选、沟通，并通知意向项目适时参加不同场次的科技成果路演、成果需求对接会等活动。\n\n三、联系人及联系方式\n\n赵一伍：010-88225108，18353119134\n\n王黎琦：010-88225062，15600911257\n\n', '2025-05-23 18:33:31', 1);
INSERT INTO `sys_notices` VALUES (11, '工业和信息化部等七部门关于印发《医药工业数智化转型实施方案（2025—2030年）》的通知', '工信部联消费', 1, 'admin', '2025-05-23 00:00:00', '医药工业数智化转型实施方案（2025—2030年）\n\n　\n　　医药工业高质量发展是推进新型工业化和建设制造强国的重要任务，是实施健康中国战略的重要支撑。为加快落实《医药工业高质量发展行动计划（2023—2025年）》《制造业数字化转型行动方案》《关于全面深化药品医疗器械监管改革促进医药产业高质量发展的意见》，深入推进人工智能赋能新型工业化，推动新一代信息技术与医药产业链深度融合，加快推进医药工业数智化转型，进一步提高企业核心竞争力，提升药品质量安全水平，增强供应保障能力，培育和发展新质生产力，促进医药工业高质量发展，制定本方案。\n　　一、总体要求\n　　以习近平新时代中国特色社会主义思想为指导，深入贯彻党的二十大和二十届二中、三中全会精神，认真落实全国新型工业化推进大会部署，以保障药品质量安全、维护人民生命健康为根本目标，以全产业链协调发展为主线，以数智化改造为主攻方向，以场景应用为牵引，坚持规划引导、问题导向、分类施策、系统推进，统筹提升医药工业数智化发展和智慧监管水平，以场景化、图谱化方式推进医药工业高端化、智能化、绿色化、融合化发展。\n　　到2027年，医药工业数智化转型取得重要进展，以数智技术驱动的医药全产业链竞争力和全生命周期质量管理水平显著提升。在数智化发展基础建设方面，突破一批医药工业数智化关键技术，制修订30项以上医药工业数智技术标准，在智能制药设备、检测仪器和制药工业软件等领域研发推广100款以上高性能产品；在数智化转型推广方面，打造100个以上医药工业数智技术应用典型场景，建成100个以上数智药械工厂，建设50家以上具有引领性的数智化转型卓越企业，推动打造5个医药数智化转型卓越园区；在支撑服务体系建设方面，建设医药工业数智化转型促进中心及分中心，建设10个以上医药大模型创新平台、数智技术应用验证与中试平台，培育30家以上医药工业数智化转型卓越服务商。\n　　到2030年，规上医药工业企业基本实现数智化转型全覆盖，数智技术融合创新能力大幅提升，医药工业全链条数据体系进一步完善，医药工业数智化转型生态体系进一步健全。', '2025-05-23 18:33:32', 0);

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int(11) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int(11) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int(11) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 396 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (1, '操作日志', 9, 'com.shdc.web.controller.monitor.SysOperlogController.clean()', 'DELETE', 1, 'admin', '研发部门', '/monitor/operlog/clean', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-23 11:13:44', 53);
INSERT INTO `sys_oper_log` VALUES (2, '登录日志', 9, 'com.shdc.web.controller.monitor.SysLogininforController.clean()', 'DELETE', 1, 'admin', '研发部门', '/monitor/logininfor/clean', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-23 11:13:47', 38);
INSERT INTO `sys_oper_log` VALUES (3, '用户管理', 3, 'com.shdc.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/2', '127.0.0.1', '内网IP', '[2]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-23 11:17:13', 17);
INSERT INTO `sys_oper_log` VALUES (4, '个人信息', 2, 'com.shdc.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '研发部门', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"admin@163.com\",\"nickName\":\"admin\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-23 11:18:27', 14);
INSERT INTO `sys_oper_log` VALUES (5, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '4', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-23 11:18:50', 15);
INSERT INTO `sys_oper_log` VALUES (6, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"紧急程度\",\"dictType\":\"urgent\",\"params\":{},\"remark\":\"通知表用的\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 09:58:53', 11);
INSERT INTO `sys_oper_log` VALUES (7, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"cssClass\":\"0\",\"default\":false,\"dictLabel\":\"常规\",\"dictSort\":0,\"dictType\":\"urgent\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 09:59:39', 16);
INSERT INTO `sys_oper_log` VALUES (8, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"cssClass\":\"0\",\"default\":false,\"dictLabel\":\"加急\",\"dictSort\":0,\"dictType\":\"urgent\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 09:59:56', 5);
INSERT INTO `sys_oper_log` VALUES (9, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"cssClass\":\"0\",\"default\":false,\"dictLabel\":\"紧急\",\"dictSort\":2,\"dictType\":\"urgent\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 10:00:09', 8);
INSERT INTO `sys_oper_log` VALUES (10, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-05-26 09:59:56\",\"cssClass\":\"0\",\"default\":false,\"dictCode\":106,\"dictLabel\":\"加急\",\"dictSort\":1,\"dictType\":\"urgent\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 10:00:12', 8);
INSERT INTO `sys_oper_log` VALUES (11, '字典类型', 9, 'com.shdc.web.controller.system.SysDictTypeController.refreshCache()', 'DELETE', 1, 'admin', '研发部门', '/system/dict/type/refreshCache', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 10:00:28', 20);
INSERT INTO `sys_oper_log` VALUES (12, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-05-26 09:59:39\",\"cssClass\":\"\",\"default\":false,\"dictCode\":105,\"dictLabel\":\"常规\",\"dictSort\":1,\"dictType\":\"urgent\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 10:02:22', 11);
INSERT INTO `sys_oper_log` VALUES (13, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-05-26 09:59:56\",\"cssClass\":\"\",\"default\":false,\"dictCode\":106,\"dictLabel\":\"加急\",\"dictSort\":2,\"dictType\":\"urgent\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 10:02:27', 9);
INSERT INTO `sys_oper_log` VALUES (14, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-05-26 10:00:08\",\"cssClass\":\"\",\"default\":false,\"dictCode\":107,\"dictLabel\":\"紧急\",\"dictSort\":3,\"dictType\":\"urgent\",\"dictValue\":\"2\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 10:02:36', 9);
INSERT INTO `sys_oper_log` VALUES (15, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"ry-ac/ac/index\",\"createTime\":\"2025-05-26 10:59:36\",\"icon\":\"bug\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2133,\"menuName\":\"公告信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"ac\",\"perms\":\"ry-ac:ac:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 11:05:45', 21);
INSERT INTO `sys_oper_log` VALUES (16, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"notice/notices/index\",\"createTime\":\"2025-05-26 10:59:58\",\"icon\":\"bug\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2139,\"menuName\":\"通知编辑与管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"notices\",\"perms\":\"notice:notices:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 11:05:52', 12);
INSERT INTO `sys_oper_log` VALUES (17, '视频发布', 1, 'com.shdc.video.controller.VideoController.add()', 'POST', 1, 'admin', '研发部门', '/video/video', '127.0.0.1', '内网IP', '{\"keywords\":\"1\",\"link\":\"11\",\"origin\":\"1\",\"params\":{},\"title\":\"1\",\"videoId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 18:53:33', 14);
INSERT INTO `sys_oper_log` VALUES (18, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"ry-ac/ac/index\",\"createTime\":\"2025-05-26 10:59:36\",\"icon\":\"bug\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2133,\"menuName\":\"公告信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"ac\",\"perms\":\"ry-ac:ac:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:02:51', 34);
INSERT INTO `sys_oper_log` VALUES (19, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"notice/notices/index\",\"createTime\":\"2025-05-26 10:59:58\",\"icon\":\"bug\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2139,\"menuName\":\"通知编辑与管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"notices\",\"perms\":\"notice:notices:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:02:55', 9);
INSERT INTO `sys_oper_log` VALUES (20, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"门户内容管理子系统前台\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"desk-notices\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:04:11', 10);
INSERT INTO `sys_oper_log` VALUES (21, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2171', '127.0.0.1', '内网IP', '2171', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:35:47', 26);
INSERT INTO `sys_oper_log` VALUES (22, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2170', '127.0.0.1', '内网IP', '2170', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', 0, NULL, '2025-05-26 19:35:48', 6);
INSERT INTO `sys_oper_log` VALUES (23, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2172', '127.0.0.1', '内网IP', '2172', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:35:49', 13);
INSERT INTO `sys_oper_log` VALUES (24, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2173', '127.0.0.1', '内网IP', '2173', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:35:51', 13);
INSERT INTO `sys_oper_log` VALUES (25, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2174', '127.0.0.1', '内网IP', '2174', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:35:52', 15);
INSERT INTO `sys_oper_log` VALUES (26, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2175', '127.0.0.1', '内网IP', '2175', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:35:53', 8);
INSERT INTO `sys_oper_log` VALUES (27, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2170', '127.0.0.1', '内网IP', '2170', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:35:55', 14);
INSERT INTO `sys_oper_log` VALUES (28, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"report/medicalRecord/index\",\"createTime\":\"2025-05-26 11:40:56\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2145,\"menuName\":\"病历管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"medicalRecord\",\"perms\":\"report:medicalRecord:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:36:14', 14);
INSERT INTO `sys_oper_log` VALUES (29, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"medicalRecord/index\",\"createTime\":\"2025-05-26 11:40:56\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2145,\"menuName\":\"病历管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"medicalRecord\",\"perms\":\"report:medicalRecord:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:40:52', 23);
INSERT INTO `sys_oper_log` VALUES (30, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"medicalRecord/index\",\"createTime\":\"2025-05-26 11:40:56\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2145,\"menuName\":\"病历管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"medicalRecord\",\"perms\":\"report:medicalRecord:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-05-26 19:43:33', 21);
INSERT INTO `sys_oper_log` VALUES (31, 'medicalRecord', 1, 'com.shdc.report.controller.MedicalRecordController.add()', 'POST', 1, 'admin', '研发部门', '/medicalRecord', '127.0.0.1', '内网IP', '{\"diagnosis\":\"11\",\"doctorId\":2,\"doctorName\":\"李四\",\"isEncrypted\":1,\"params\":{},\"patientId\":1,\"patientName\":\"张三\",\"prescription\":\"11\",\"recordContent\":\"<p>111</p>\",\"recordId\":1,\"recordTitle\":\"111\",\"treatment\":\"11\",\"visitDate\":\"2025-06-04\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-06-03 16:43:22', 25);
INSERT INTO `sys_oper_log` VALUES (32, 'medicalRecord', 3, 'com.shdc.report.controller.MedicalRecordController.remove()', 'DELETE', 1, 'admin', '研发部门', '/medicalRecord/1', '127.0.0.1', '内网IP', '[1]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-06-03 20:36:09', 9);
INSERT INTO `sys_oper_log` VALUES (33, 'medicalRecord', 1, 'com.shdc.report.controller.MedicalRecordController.add()', 'POST', 1, 'admin', '研发部门', '/medicalRecord', '127.0.0.1', '内网IP', '{\"diagnosis\":\"111\",\"doctorName\":\"李四\",\"isEncrypted\":1,\"params\":{},\"patientName\":\"张三\",\"prescription\":\"111\",\"recordContent\":\"<p>111</p>\",\"recordTitle\":\"111\",\"treatment\":\"111\",\"visitDate\":\"2025-07-13\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'patient_id\' doesn\'t have a default value\r\n### The error may exist in file [E:\\RUOYI\\shdc\\shdc-reports\\target\\classes\\mapper\\report\\MedicalRecordMapper.xml]\r\n### The error may involve com.shdc.report.mapper.MedicalRecordMapper.insertMedicalRecord-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into medical_record          ( patient_name,                          doctor_name,                          record_title,             record_content,                          visit_date,             diagnosis,             treatment,             prescription,                          is_encrypted )           values ( ?,                          ?,                          ?,             ?,                          ?,             ?,             ?,             ?,                          ? )\r\n### Cause: java.sql.SQLException: Field \'patient_id\' doesn\'t have a default value\n; Field \'patient_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'patient_id\' doesn\'t have a default value', '2025-07-25 16:47:05', 81);
INSERT INTO `sys_oper_log` VALUES (34, 'medicalRecord', 1, 'com.shdc.report.controller.MedicalRecordController.add()', 'POST', 1, 'admin', '研发部门', '/medicalRecord', '127.0.0.1', '内网IP', '{\"diagnosis\":\"11\",\"doctorName\":\"zzz\",\"isEncrypted\":11,\"params\":{},\"patientName\":\"zzz\",\"prescription\":\"11\",\"recordContent\":\"<p>111</p>\",\"recordTitle\":\"111\",\"treatment\":\"11\",\"visitDate\":\"2025-07-13\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'patient_id\' doesn\'t have a default value\r\n### The error may exist in file [E:\\RUOYI\\shdc\\shdc-reports\\target\\classes\\mapper\\report\\MedicalRecordMapper.xml]\r\n### The error may involve com.shdc.report.mapper.MedicalRecordMapper.insertMedicalRecord-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into medical_record          ( patient_name,                          doctor_name,                          record_title,             record_content,                          visit_date,             diagnosis,             treatment,             prescription,                          is_encrypted )           values ( ?,                          ?,                          ?,             ?,                          ?,             ?,             ?,             ?,                          ? )\r\n### Cause: java.sql.SQLException: Field \'patient_id\' doesn\'t have a default value\n; Field \'patient_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'patient_id\' doesn\'t have a default value', '2025-07-25 17:45:12', 95);
INSERT INTO `sys_oper_log` VALUES (35, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2145', '127.0.0.1', '内网IP', '2145', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', 0, NULL, '2025-07-26 20:05:16', 9);
INSERT INTO `sys_oper_log` VALUES (36, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2150', '127.0.0.1', '内网IP', '2150', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:05:26', 24);
INSERT INTO `sys_oper_log` VALUES (37, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2149', '127.0.0.1', '内网IP', '2149', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:05:29', 11);
INSERT INTO `sys_oper_log` VALUES (38, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2148', '127.0.0.1', '内网IP', '2148', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:05:31', 11);
INSERT INTO `sys_oper_log` VALUES (39, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2147', '127.0.0.1', '内网IP', '2147', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:05:34', 11);
INSERT INTO `sys_oper_log` VALUES (40, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2146', '127.0.0.1', '内网IP', '2146', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:05:37', 10);
INSERT INTO `sys_oper_log` VALUES (41, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2145', '127.0.0.1', '内网IP', '2145', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:05:40', 8);
INSERT INTO `sys_oper_log` VALUES (42, '代码生成', 6, 'com.shdc.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"medical_record\"}', NULL, 1, '导入失败：\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\r\n### The error may exist in file [E:\\RUOYI\\shdc\\shdc-generator\\target\\classes\\mapper\\generator\\GenTableColumnMapper.xml]\r\n### The error may involve com.shdc.generator.mapper.GenTableColumnMapper.insertGenTableColumn-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into gen_table_column (     table_id,      column_name,      column_comment,      column_type,      java_type,      java_field,      is_pk,      is_increment,      is_required,      is_insert,      is_edit,      is_list,      is_query,      query_type,                sort,      create_by,     create_time          )values(     ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,      ?,                ?,      ?,     sysdate()          )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1\n; Data truncation: Data too long for column \'column_type\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'column_type\' at row 1', '2025-07-26 20:07:19', 92);
INSERT INTO `sys_oper_log` VALUES (43, '代码生成', 6, 'com.shdc.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"medical_record\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:11:54', 51);
INSERT INTO `sys_oper_log` VALUES (44, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"科室\",\"dictType\":\"dept_name\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:26:10', 9);
INSERT INTO `sys_oper_log` VALUES (45, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"内科\",\"dictSort\":0,\"dictType\":\"dept_name\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:27:27', 10);
INSERT INTO `sys_oper_log` VALUES (46, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"外科\",\"dictSort\":0,\"dictType\":\"dept_name\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:27:41', 7);
INSERT INTO `sys_oper_log` VALUES (47, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:27:41\",\"default\":false,\"dictCode\":109,\"dictLabel\":\"外科\",\"dictSort\":1,\"dictType\":\"dept_name\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:27:50', 10);
INSERT INTO `sys_oper_log` VALUES (48, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"儿科\",\"dictSort\":2,\"dictType\":\"dept_name\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:28:12', 10);
INSERT INTO `sys_oper_log` VALUES (49, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"妇产科\",\"dictSort\":3,\"dictType\":\"dept_name\",\"dictValue\":\"3\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:28:23', 14);
INSERT INTO `sys_oper_log` VALUES (50, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"眼科\",\"dictSort\":4,\"dictType\":\"dept_name\",\"dictValue\":\"4\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:28:54', 10);
INSERT INTO `sys_oper_log` VALUES (51, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"耳鼻喉科\",\"dictSort\":5,\"dictType\":\"dept_name\",\"dictValue\":\"5\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:29:09', 9);
INSERT INTO `sys_oper_log` VALUES (52, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"口腔科\",\"dictSort\":6,\"dictType\":\"dept_name\",\"dictValue\":\"6\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:29:22', 8);
INSERT INTO `sys_oper_log` VALUES (53, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"皮肤科\",\"dictSort\":7,\"dictType\":\"dept_name\",\"dictValue\":\"7\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:29:45', 11);
INSERT INTO `sys_oper_log` VALUES (54, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"中医科\",\"dictSort\":8,\"dictType\":\"dept_name\",\"dictValue\":\"8\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:30:04', 8);
INSERT INTO `sys_oper_log` VALUES (55, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"急诊科\",\"dictSort\":9,\"dictType\":\"dept_name\",\"dictValue\":\"9\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:30:21', 11);
INSERT INTO `sys_oper_log` VALUES (56, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"重症医学科\",\"dictSort\":10,\"dictType\":\"dept_name\",\"dictValue\":\"10\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:30:49', 11);
INSERT INTO `sys_oper_log` VALUES (57, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"康复科\",\"dictSort\":11,\"dictType\":\"dept_name\",\"dictValue\":\"11\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:31:06', 9);
INSERT INTO `sys_oper_log` VALUES (58, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"麻醉科\",\"dictSort\":12,\"dictType\":\"dept_name\",\"dictValue\":\"12\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:31:22', 9);
INSERT INTO `sys_oper_log` VALUES (59, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"医学影像科\",\"dictSort\":13,\"dictType\":\"dept_name\",\"dictValue\":\"13\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:31:43', 8);
INSERT INTO `sys_oper_log` VALUES (60, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"检验科\",\"dictSort\":14,\"dictType\":\"dept_name\",\"dictValue\":\"14\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:32:00', 12);
INSERT INTO `sys_oper_log` VALUES (61, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"药剂科\",\"dictSort\":15,\"dictType\":\"dept_name\",\"dictValue\":\"15\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:32:15', 11);
INSERT INTO `sys_oper_log` VALUES (62, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"病历类型\",\"dictType\":\"record_type\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:36:19', 8);
INSERT INTO `sys_oper_log` VALUES (63, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"门诊\",\"dictSort\":0,\"dictType\":\"record_type\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:36:35', 8);
INSERT INTO `sys_oper_log` VALUES (64, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"住院\",\"dictSort\":1,\"dictType\":\"record_type\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:36:41', 6);
INSERT INTO `sys_oper_log` VALUES (65, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"急诊\",\"dictSort\":2,\"dictType\":\"record_type\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:36:48', 10);
INSERT INTO `sys_oper_log` VALUES (66, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"体检\",\"dictSort\":3,\"dictType\":\"record_type\",\"dictValue\":\"3\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:36:58', 11);
INSERT INTO `sys_oper_log` VALUES (67, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"其他\",\"dictSort\":4,\"dictType\":\"record_type\",\"dictValue\":\"4\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:37:08', 9);
INSERT INTO `sys_oper_log` VALUES (68, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"病历状态\",\"dictType\":\"record_status\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:38:14', 6);
INSERT INTO `sys_oper_log` VALUES (69, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"草稿\",\"dictSort\":0,\"dictType\":\"record_status\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:38:30', 7);
INSERT INTO `sys_oper_log` VALUES (70, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"正式\",\"dictSort\":1,\"dictType\":\"record_status\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:38:39', 7);
INSERT INTO `sys_oper_log` VALUES (71, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"归档\",\"dictSort\":2,\"dictType\":\"record_status\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:38:50', 9);
INSERT INTO `sys_oper_log` VALUES (72, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"是否加密\",\"dictType\":\"is_encrypted\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:39:21', 7);
INSERT INTO `sys_oper_log` VALUES (73, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"加密\",\"dictSort\":0,\"dictType\":\"is_encrypted\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:39:43', 7);
INSERT INTO `sys_oper_log` VALUES (74, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"不加密\",\"dictSort\":1,\"dictType\":\"is_encrypted\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-26 20:39:51', 6);
INSERT INTO `sys_oper_log` VALUES (75, '代码生成', 2, 'com.shdc.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"record\",\"className\":\"MedicalRecord\",\"columns\":[{\"capJavaField\":\"RecordId\",\"columnComment\":\"病历ID\",\"columnId\":51,\"columnName\":\"record_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"recordId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PatientName\",\"columnComment\":\"患者姓名\",\"columnId\":52,\"columnName\":\"patient_name\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"patientName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DoctorName\",\"columnComment\":\"医生姓名\",\"columnId\":53,\"columnName\":\"doctor_name\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"doctorName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DeptName\",\"columnComment\":\"科室名称\",\"columnId\":54,\"columnName\":\"dept_name\",\"columnType\":\"enum(\'内科\',\'外科\',\'儿科\',\'妇产科\',\'眼科\',\'耳鼻喉科\',\'口腔科\',\'皮肤科\',\'中医科\',\'急诊科\',\'重症医学科\',\'康复科\',\'麻醉科\',\'医学影像科\',\'检验科\',\'药剂科\',\'其他\')\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"dept_name\",\"edit\":true,\"htmlType\":\"s', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-27 11:16:27', 49);
INSERT INTO `sys_oper_log` VALUES (76, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"访问级别\",\"dictType\":\"access_level\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-27 11:19:01', 15);
INSERT INTO `sys_oper_log` VALUES (77, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"仅主治医生\",\"dictSort\":0,\"dictType\":\"access_level\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-27 11:19:29', 11);
INSERT INTO `sys_oper_log` VALUES (78, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"科室可见\",\"dictSort\":1,\"dictType\":\"access_level\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-27 11:19:38', 10);
INSERT INTO `sys_oper_log` VALUES (79, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"全院可见\",\"dictSort\":2,\"dictType\":\"access_level\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-27 11:19:50', 10);
INSERT INTO `sys_oper_log` VALUES (80, '代码生成', 2, 'com.shdc.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"record\",\"className\":\"MedicalRecord\",\"columns\":[{\"capJavaField\":\"RecordId\",\"columnComment\":\"病历ID\",\"columnId\":51,\"columnName\":\"record_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":false,\"isIncrement\":\"1\",\"isInsert\":\"0\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"recordId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-07-27 11:16:27\",\"usableColumn\":false},{\"capJavaField\":\"PatientName\",\"columnComment\":\"患者姓名\",\"columnId\":52,\"columnName\":\"patient_name\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"patientName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-07-27 11:16:27\",\"usableColumn\":false},{\"capJavaField\":\"DoctorName\",\"columnComment\":\"医生姓名\",\"columnId\":53,\"columnName\":\"doctor_name\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:11:54\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"doctorName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-07-27 11:16:27\",\"usableColumn\":false},{\"capJavaField\":\"DeptName\",\"columnComment\":\"科室名称\",\"columnId\":54,\"columnName\":\"dept_name\",\"columnType\":\"enum(\'内科\',\'外科\',\'儿科\',\'妇产科\',\'眼科\',\'耳鼻喉科\',\'口腔科\',\'皮肤科\',\'中医科\',\'急诊科\',\'重症医学科\',\'康复科\',\'麻醉科\',\'医学影像科\',\'检验科\',\'药剂科\',\'其他\'', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-27 11:20:58', 39);
INSERT INTO `sys_oper_log` VALUES (81, '代码生成', 8, 'com.shdc.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"medical_record\"}', NULL, 0, NULL, '2025-07-27 17:44:39', 47);
INSERT INTO `sys_oper_log` VALUES (82, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"0\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"内科\",\"diagnosis\":\"上呼吸道感染\",\"doctorName\":\"李医生\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"张三\",\"prescription\":\"对乙酰氨基酚 0.5g tid po；维生素C片 0.1g tid po\",\"recordContent\":\"患者主诉：头痛、发热两天，伴有轻微咳嗽。体温38.5℃，血压正常，心率稍快。初步诊断为上呼吸道感染。\",\"recordId\":6,\"recordTitle\":\"首次门诊病历 - 张三\",\"recordType\":\"0\",\"status\":\"1\",\"treatment\":\"多休息，多饮水，服用对乙酰氨基酚退热\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:16:20', 15);
INSERT INTO `sys_oper_log` VALUES (83, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"0\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"内科\",\"diagnosis\":\"上呼吸道感染\",\"doctorName\":\"李医生\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"张三\",\"prescription\":\"对乙酰氨基酚 0.5g tid po；维生素C片 0.1g tid po\",\"recordContent\":\"患者主诉：头痛、发热两天，伴有轻微咳嗽。体温38.5℃，血压正常，心率稍快。初步诊断为上呼吸道感染。\",\"recordId\":6,\"recordTitle\":\"首次门诊病历 - 张三\",\"recordType\":\"1\",\"status\":\"草稿\",\"treatment\":\"多休息，多饮水，服用对乙酰氨基酚退热\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:16:42', 9);
INSERT INTO `sys_oper_log` VALUES (84, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:36:35\",\"default\":false,\"dictCode\":124,\"dictLabel\":\"门诊\",\"dictSort\":0,\"dictType\":\"record_type\",\"dictValue\":\"门诊\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:52:29', 9);
INSERT INTO `sys_oper_log` VALUES (85, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:36:41\",\"default\":false,\"dictCode\":125,\"dictLabel\":\"住院\",\"dictSort\":1,\"dictType\":\"record_type\",\"dictValue\":\"住院\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:52:38', 13);
INSERT INTO `sys_oper_log` VALUES (86, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:36:48\",\"default\":false,\"dictCode\":126,\"dictLabel\":\"急诊\",\"dictSort\":2,\"dictType\":\"record_type\",\"dictValue\":\"急诊\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:52:47', 8);
INSERT INTO `sys_oper_log` VALUES (87, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:36:58\",\"default\":false,\"dictCode\":127,\"dictLabel\":\"体检\",\"dictSort\":3,\"dictType\":\"record_type\",\"dictValue\":\"体检\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:52:53', 12);
INSERT INTO `sys_oper_log` VALUES (88, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:37:08\",\"default\":false,\"dictCode\":128,\"dictLabel\":\"其他\",\"dictSort\":4,\"dictType\":\"record_type\",\"dictValue\":\"其他\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:52:59', 11);
INSERT INTO `sys_oper_log` VALUES (89, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:38:30\",\"default\":false,\"dictCode\":129,\"dictLabel\":\"草稿\",\"dictSort\":0,\"dictType\":\"record_status\",\"dictValue\":\"草稿\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:53:41', 9);
INSERT INTO `sys_oper_log` VALUES (90, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:38:39\",\"default\":false,\"dictCode\":130,\"dictLabel\":\"正式\",\"dictSort\":1,\"dictType\":\"record_status\",\"dictValue\":\"正式\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:53:48', 7);
INSERT INTO `sys_oper_log` VALUES (91, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:38:50\",\"default\":false,\"dictCode\":131,\"dictLabel\":\"归档\",\"dictSort\":2,\"dictType\":\"record_status\",\"dictValue\":\"归档\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:53:53', 14);
INSERT INTO `sys_oper_log` VALUES (92, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:39:43\",\"default\":false,\"dictCode\":132,\"dictLabel\":\"加密\",\"dictSort\":0,\"dictType\":\"is_encrypted\",\"dictValue\":\"加密\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:54:07', 12);
INSERT INTO `sys_oper_log` VALUES (93, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-26 20:39:51\",\"default\":false,\"dictCode\":133,\"dictLabel\":\"不加密\",\"dictSort\":1,\"dictType\":\"is_encrypted\",\"dictValue\":\"不加密\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:54:13', 8);
INSERT INTO `sys_oper_log` VALUES (94, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 11:19:29\",\"default\":false,\"dictCode\":134,\"dictLabel\":\"仅主治医生\",\"dictSort\":0,\"dictType\":\"access_level\",\"dictValue\":\"仅主治医生\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:54:32', 10);
INSERT INTO `sys_oper_log` VALUES (95, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 11:19:38\",\"default\":false,\"dictCode\":135,\"dictLabel\":\"科室可见\",\"dictSort\":1,\"dictType\":\"access_level\",\"dictValue\":\"科室可见\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:54:38', 7);
INSERT INTO `sys_oper_log` VALUES (96, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 11:19:50\",\"default\":false,\"dictCode\":136,\"dictLabel\":\"全院可见\",\"dictSort\":2,\"dictType\":\"access_level\",\"dictValue\":\"全院可见\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:54:44', 9);
INSERT INTO `sys_oper_log` VALUES (97, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"仅主治医生\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"内科\",\"diagnosis\":\"上呼吸道感染\",\"doctorName\":\"李医生\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"张三\",\"prescription\":\"对乙酰氨基酚 0.5g tid po；维生素C片 0.1g tid po\",\"recordContent\":\"患者主诉：头痛、发热两天，伴有轻微咳嗽。体温38.5℃，血压正常，心率稍快。初步诊断为上呼吸道感染。\",\"recordId\":6,\"recordTitle\":\"首次门诊病历 - 张三\",\"recordType\":\"门诊\",\"status\":\"草稿\",\"treatment\":\"多休息，多饮水，服用对乙酰氨基酚退热\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:54:54', 5);
INSERT INTO `sys_oper_log` VALUES (98, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"仅主治医生\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"内科\",\"diagnosis\":\"上呼吸道感染\",\"doctorName\":\"李军\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"张三\",\"prescription\":\"对乙酰氨基酚 0.5g tid po；维生素C片 0.1g tid po\",\"recordContent\":\"患者主诉：头痛、发热两天，伴有轻微咳嗽。体温38.5℃，血压正常，心率稍快。初步诊断为上呼吸道感染。\",\"recordId\":6,\"recordTitle\":\"首次门诊病历 - 张三\",\"recordType\":\"门诊\",\"status\":\"草稿\",\"treatment\":\"多休息，多饮水，服用对乙酰氨基酚退热\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:55:17', 7);
INSERT INTO `sys_oper_log` VALUES (99, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"仅主治医生\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"外科\",\"diagnosis\":\"术后恢复良好\",\"doctorName\":\"王浩\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"李四\",\"prescription\":\"无特殊药物\",\"recordContent\":\"患者于两周前接受右腹股沟疝修补术，术后恢复良好，无明显疼痛，切口愈合良好。建议继续观察，避免剧烈运动。\",\"recordId\":7,\"recordTitle\":\"术后复查记录 - 李四\",\"recordType\":\"住院\",\"status\":\"正式\",\"treatment\":\"继续观察，避免剧烈运动\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-24\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:55:26', 7);
INSERT INTO `sys_oper_log` VALUES (100, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"全院可见\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"儿科\",\"diagnosis\":\"病毒性感冒\",\"doctorName\":\"赵建国\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"王五\",\"prescription\":\"布洛芬混悬液 5ml prn po\",\"recordContent\":\"5岁男孩，发热、流涕、轻微咳嗽，体温38.2℃，精神状态良好，无呼吸急促。听诊肺部无明显啰音。\",\"recordId\":8,\"recordTitle\":\"儿童感冒记录 - 王五\",\"recordType\":\"门诊\",\"status\":\"草稿\",\"treatment\":\"对症治疗，多饮水\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-23\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:55:40', 6);
INSERT INTO `sys_oper_log` VALUES (101, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"科室可见\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"外科\",\"diagnosis\":\"右胫骨骨折\",\"doctorName\":\"刘秀\",\"isEncrypted\":1,\"params\":{},\"patientName\":\"赵六\",\"prescription\":\"无\",\"recordContent\":\"车祸后右腿肿胀，疑似骨折。已拍X光片，显示右胫骨骨折，已进行初步固定处理，建议住院治疗。\",\"recordId\":9,\"recordTitle\":\"急诊病历 - 赵六\",\"recordType\":\"急诊\",\"status\":\"正式\",\"treatment\":\"右下肢石膏固定，安排住院\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-22\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:55:55', 7);
INSERT INTO `sys_oper_log` VALUES (102, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"全院可见\",\"createdTime\":\"2025-07-28 09:15:37\",\"deptName\":\"内科\",\"diagnosis\":\"体检合格\",\"doctorName\":\"周树人\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"孙七\",\"prescription\":\"无\",\"recordContent\":\"体检项目包括血常规、肝功能、心电图等，各项指标基本正常，建议继续保持健康生活方式。\",\"recordId\":10,\"recordTitle\":\"年度体检报告 - 孙七\",\"recordType\":\"体检\",\"status\":\"归档\",\"treatment\":\"无异常\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-21\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 09:56:05', 8);
INSERT INTO `sys_oper_log` VALUES (103, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 10:27:32', 631);
INSERT INTO `sys_oper_log` VALUES (104, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 11:16:27', 53);
INSERT INTO `sys_oper_log` VALUES (105, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 11:17:07', 28);
INSERT INTO `sys_oper_log` VALUES (106, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 11:19:36', 33);
INSERT INTO `sys_oper_log` VALUES (107, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 11:28:59', 544);
INSERT INTO `sys_oper_log` VALUES (108, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 11:35:56', 290);
INSERT INTO `sys_oper_log` VALUES (109, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 15:28:19', 393);
INSERT INTO `sys_oper_log` VALUES (110, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 15:43:12', 525);
INSERT INTO `sys_oper_log` VALUES (111, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-28 16:44:02', 306);
INSERT INTO `sys_oper_log` VALUES (112, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/record/index\",\"createTime\":\"2025-07-28 08:52:06\",\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2176,\"menuName\":\"电子病历\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"record\",\"perms\":\"system:record:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-28 16:46:45', 15);
INSERT INTO `sys_oper_log` VALUES (114, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-29 11:05:21', 690);
INSERT INTO `sys_oper_log` VALUES (116, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"redis\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"数据统计与分析\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"BigData\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:05:09', 196);
INSERT INTO `sys_oper_log` VALUES (118, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/healthData/index\",\"createTime\":\"2025-07-29 23:12:14\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2184,\"menuName\":\"健康数据\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:14:10', 308);
INSERT INTO `sys_oper_log` VALUES (120, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/healthData/index\",\"createTime\":\"2025-07-29 23:12:14\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2184,\"menuName\":\"健康数据\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:16:12', 228);
INSERT INTO `sys_oper_log` VALUES (122, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/healthData/index\",\"createTime\":\"2025-07-29 23:12:14\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2184,\"menuName\":\"健康数据\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"BigData/healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:16:37', 441);
INSERT INTO `sys_oper_log` VALUES (124, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/healthData/index\",\"createTime\":\"2025-07-29 23:12:14\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2184,\"menuName\":\"健康数据\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:19:00', 196);
INSERT INTO `sys_oper_log` VALUES (126, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/healthData/index\",\"createTime\":\"2025-07-29 23:12:14\",\"icon\":\"table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2184,\"menuName\":\"健康数据\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:22:22', 1311);
INSERT INTO `sys_oper_log` VALUES (128, '健康数据', 2, 'com.shdc.controller.HealthDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/healthData', '127.0.0.1', '内网IP', '{\"ageGroup\":\"1\",\"createTime\":\"2025-05-26 08:40:40\",\"gender\":\"0\",\"id\":1,\"medicalHistory\":\"糖尿病\",\"params\":{},\"province\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:25:36', 300);
INSERT INTO `sys_oper_log` VALUES (130, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"省份\",\"dictType\":\"province\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:26:19', 365);
INSERT INTO `sys_oper_log` VALUES (132, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"安徽省\",\"dictSort\":0,\"dictType\":\"province\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:28:30', 203);
INSERT INTO `sys_oper_log` VALUES (134, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"北京市\",\"dictSort\":1,\"dictType\":\"province\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-29 15:28:48', 210);
INSERT INTO `sys_oper_log` VALUES (136, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-30 15:45:38', 708);
INSERT INTO `sys_oper_log` VALUES (138, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-07-30 16:11:20', 107);
INSERT INTO `sys_oper_log` VALUES (140, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"仅主治医生\",\"createdTime\":\"2025-07-28 17:15:37\",\"deptName\":\"1\",\"diagnosis\":\"上呼吸道感染\",\"doctorName\":\"李军\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"张三\",\"prescription\":\"对乙酰氨基酚 0.5g tid po；维生素C片 0.1g tid po\",\"recordContent\":\"患者主诉：头痛、发热两天，伴有轻微咳嗽。体温38.5℃，血压正常，心率稍快。初步诊断为上呼吸道感染。\",\"recordId\":6,\"recordTitle\":\"首次门诊病历 - 张三\",\"recordType\":\"门诊\",\"status\":\"草稿\",\"treatment\":\"多休息，多饮水，服用对乙酰氨基酚退热\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:14:56', 245);
INSERT INTO `sys_oper_log` VALUES (142, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:27:27\",\"default\":false,\"dictCode\":108,\"dictLabel\":\"内科\",\"dictSort\":0,\"dictType\":\"dept_name\",\"dictValue\":\"内科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:02', 184);
INSERT INTO `sys_oper_log` VALUES (144, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:27:41\",\"default\":false,\"dictCode\":109,\"dictLabel\":\"外科\",\"dictSort\":1,\"dictType\":\"dept_name\",\"dictValue\":\"外科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:09', 179);
INSERT INTO `sys_oper_log` VALUES (146, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:28:12\",\"default\":false,\"dictCode\":110,\"dictLabel\":\"儿科\",\"dictSort\":2,\"dictType\":\"dept_name\",\"dictValue\":\"儿科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:15', 188);
INSERT INTO `sys_oper_log` VALUES (148, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:28:23\",\"default\":false,\"dictCode\":111,\"dictLabel\":\"妇产科\",\"dictSort\":3,\"dictType\":\"dept_name\",\"dictValue\":\"妇产科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:38', 202);
INSERT INTO `sys_oper_log` VALUES (150, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:28:54\",\"default\":false,\"dictCode\":112,\"dictLabel\":\"眼科\",\"dictSort\":4,\"dictType\":\"dept_name\",\"dictValue\":\"眼科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:44', 189);
INSERT INTO `sys_oper_log` VALUES (152, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:29:09\",\"default\":false,\"dictCode\":113,\"dictLabel\":\"耳鼻喉科\",\"dictSort\":5,\"dictType\":\"dept_name\",\"dictValue\":\"耳鼻喉科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:51', 184);
INSERT INTO `sys_oper_log` VALUES (154, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:29:22\",\"default\":false,\"dictCode\":114,\"dictLabel\":\"口腔科\",\"dictSort\":6,\"dictType\":\"dept_name\",\"dictValue\":\"口腔科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:16:58', 175);
INSERT INTO `sys_oper_log` VALUES (156, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:29:44\",\"default\":false,\"dictCode\":115,\"dictLabel\":\"皮肤科\",\"dictSort\":7,\"dictType\":\"dept_name\",\"dictValue\":\"皮肤科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:05', 180);
INSERT INTO `sys_oper_log` VALUES (158, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:30:04\",\"default\":false,\"dictCode\":116,\"dictLabel\":\"中医科\",\"dictSort\":8,\"dictType\":\"dept_name\",\"dictValue\":\"中医科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:11', 183);
INSERT INTO `sys_oper_log` VALUES (160, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:30:21\",\"default\":false,\"dictCode\":117,\"dictLabel\":\"急诊科\",\"dictSort\":9,\"dictType\":\"dept_name\",\"dictValue\":\"急诊科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:17', 197);
INSERT INTO `sys_oper_log` VALUES (162, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:30:49\",\"default\":false,\"dictCode\":118,\"dictLabel\":\"重症医学科\",\"dictSort\":10,\"dictType\":\"dept_name\",\"dictValue\":\"重症医学科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:27', 171);
INSERT INTO `sys_oper_log` VALUES (164, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:31:06\",\"default\":false,\"dictCode\":119,\"dictLabel\":\"康复科\",\"dictSort\":11,\"dictType\":\"dept_name\",\"dictValue\":\"康复科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:33', 178);
INSERT INTO `sys_oper_log` VALUES (166, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:31:22\",\"default\":false,\"dictCode\":120,\"dictLabel\":\"麻醉科\",\"dictSort\":12,\"dictType\":\"dept_name\",\"dictValue\":\"麻醉科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:40', 176);
INSERT INTO `sys_oper_log` VALUES (168, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:31:43\",\"default\":false,\"dictCode\":121,\"dictLabel\":\"医学影像科\",\"dictSort\":13,\"dictType\":\"dept_name\",\"dictValue\":\"医学影像科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:50', 186);
INSERT INTO `sys_oper_log` VALUES (170, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:32:00\",\"default\":false,\"dictCode\":122,\"dictLabel\":\"检验科\",\"dictSort\":14,\"dictType\":\"dept_name\",\"dictValue\":\"检验科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:17:57', 176);
INSERT INTO `sys_oper_log` VALUES (172, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-27 04:32:15\",\"default\":false,\"dictCode\":123,\"dictLabel\":\"药剂科\",\"dictSort\":15,\"dictType\":\"dept_name\",\"dictValue\":\"药剂科\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-30 16:18:04', 181);
INSERT INTO `sys_oper_log` VALUES (174, '健康数据', 1, 'com.shdc.controller.HealthDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/healthData', '127.0.0.1', '内网IP', '{\"ageGroup\":\"0\",\"createTime\":\"2025-07-31 14:58:58\",\"gender\":\"0\",\"medicalHistory\":\"高血压\",\"params\":{},\"province\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 14:59:06', 477);
INSERT INTO `sys_oper_log` VALUES (176, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"重庆市\",\"dictSort\":2,\"dictType\":\"province\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:01:26', 218);
INSERT INTO `sys_oper_log` VALUES (178, '字典类型', 1, 'com.shdc.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"年龄段\",\"dictType\":\"age_group\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:02:01', 200);
INSERT INTO `sys_oper_log` VALUES (180, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"10岁以下\",\"dictSort\":0,\"dictType\":\"age_group\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:02:14', 186);
INSERT INTO `sys_oper_log` VALUES (182, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-31 23:02:14\",\"default\":false,\"dictCode\":144,\"dictLabel\":\"10岁及以下\",\"dictSort\":0,\"dictType\":\"age_group\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:03:01', 181);
INSERT INTO `sys_oper_log` VALUES (184, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"11-20岁\",\"dictSort\":1,\"dictType\":\"age_group\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:03:16', 192);
INSERT INTO `sys_oper_log` VALUES (186, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"21-30岁\",\"dictSort\":2,\"dictType\":\"age_group\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:03:27', 179);
INSERT INTO `sys_oper_log` VALUES (188, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"31-40岁\",\"dictSort\":3,\"dictType\":\"age_group\",\"dictValue\":\"3\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:03:41', 177);
INSERT INTO `sys_oper_log` VALUES (190, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"41-50岁\",\"dictSort\":4,\"dictType\":\"age_group\",\"dictValue\":\"4\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:03:51', 188);
INSERT INTO `sys_oper_log` VALUES (192, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"51-60岁\",\"dictSort\":5,\"dictType\":\"age_group\",\"dictValue\":\"5\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:04:08', 144);
INSERT INTO `sys_oper_log` VALUES (194, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"60岁以上\",\"dictSort\":6,\"dictType\":\"age_group\",\"dictValue\":\"6\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:04:19', 194);
INSERT INTO `sys_oper_log` VALUES (196, '健康数据', 1, 'com.shdc.controller.HealthDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/healthData', '127.0.0.1', '内网IP', '{\"ageGroup\":\"3\",\"createTime\":\"2025-07-31 15:05:02\",\"gender\":\"0\",\"medicalHistory\":\"心脏病\",\"params\":{},\"province\":\"2\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:05:10', 123);
INSERT INTO `sys_oper_log` VALUES (198, '健康数据', 3, 'com.shdc.controller.HealthDataController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/healthData/45', '127.0.0.1', '内网IP', '[45]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:05:16', 130);
INSERT INTO `sys_oper_log` VALUES (200, '健康数据', 1, 'com.shdc.controller.HealthDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/healthData', '127.0.0.1', '内网IP', '{\"ageGroup\":\"1\",\"createTime\":\"2025-07-31 15:20:43\",\"gender\":\"0\",\"id\":2,\"medicalHistory\":\"心脏病\",\"params\":{},\"province\":\"2\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-07-31 15:20:51', 131);
INSERT INTO `sys_oper_log` VALUES (202, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-29 23:28:47\",\"default\":false,\"dictCode\":140,\"dictLabel\":\"北京市\",\"dictSort\":2,\"dictType\":\"province\",\"dictValue\":\"2\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 18:57:20', 196);
INSERT INTO `sys_oper_log` VALUES (204, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-07-31 23:01:26\",\"default\":false,\"dictCode\":142,\"dictLabel\":\"重庆市\",\"dictSort\":3,\"dictType\":\"province\",\"dictValue\":\"3\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 18:59:07', 235);
INSERT INTO `sys_oper_log` VALUES (206, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"澳门特别行政区\",\"dictSort\":1,\"dictType\":\"province\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 18:59:46', 26137);
INSERT INTO `sys_oper_log` VALUES (208, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"澳门特别行政区\",\"dictSort\":1,\"dictType\":\"province\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', NULL, 1, 'nested exception is org.apache.ibatis.exceptions.PersistenceException: \r\n### Error querying database.  Cause: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection; nested exception is java.sql.SQLException: interrupt\r\n### The error may exist in file [E:\\备份 - 副本 - 副本\\shdc\\shdc-system\\target\\classes\\mapper\\system\\SysDictDataMapper.xml]\r\n### The error may involve com.shdc.system.mapper.SysDictDataMapper.selectDictDataByType\r\n### The error occurred while executing a query\r\n### Cause: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection; nested exception is java.sql.SQLException: interrupt', '2025-08-02 18:59:48', 13293);
INSERT INTO `sys_oper_log` VALUES (210, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"澳门特别行政区\",\"dictSort\":1,\"dictType\":\"province\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', NULL, 1, 'nested exception is org.apache.ibatis.exceptions.PersistenceException: \r\n### Error querying database.  Cause: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection; nested exception is java.sql.SQLException: interrupt\r\n### The error may exist in file [E:\\备份 - 副本 - 副本\\shdc\\shdc-system\\target\\classes\\mapper\\system\\SysDictDataMapper.xml]\r\n### The error may involve com.shdc.system.mapper.SysDictDataMapper.selectDictDataByType\r\n### The error occurred while executing a query\r\n### Cause: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection; nested exception is java.sql.SQLException: interrupt', '2025-08-02 18:59:49', 26193);
INSERT INTO `sys_oper_log` VALUES (212, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"澳门特别行政区\",\"dictSort\":1,\"dictType\":\"province\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:04:22', 393);
INSERT INTO `sys_oper_log` VALUES (214, '字典类型', 3, 'com.shdc.web.controller.system.SysDictDataController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dict/data/160', '127.0.0.1', '内网IP', '[160]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:04:27', 282);
INSERT INTO `sys_oper_log` VALUES (216, '字典类型', 3, 'com.shdc.web.controller.system.SysDictDataController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dict/data/162', '127.0.0.1', '内网IP', '[162]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:04:29', 378);
INSERT INTO `sys_oper_log` VALUES (218, '字典类型', 3, 'com.shdc.web.controller.system.SysDictDataController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dict/data/164', '127.0.0.1', '内网IP', '[164]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:04:33', 1696);
INSERT INTO `sys_oper_log` VALUES (220, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"福建省\",\"dictSort\":4,\"dictType\":\"province\",\"dictValue\":\"4\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:05:40', 274);
INSERT INTO `sys_oper_log` VALUES (222, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"甘肃省\",\"dictSort\":5,\"dictType\":\"province\",\"dictValue\":\"5\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:05:50', 413);
INSERT INTO `sys_oper_log` VALUES (224, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"广东省\",\"dictSort\":6,\"dictType\":\"province\",\"dictValue\":\"6\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:06:02', 334);
INSERT INTO `sys_oper_log` VALUES (226, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"广西壮族自治区\",\"dictSort\":7,\"dictType\":\"province\",\"dictValue\":\"7\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:06:13', 214);
INSERT INTO `sys_oper_log` VALUES (228, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"贵州省\",\"dictSort\":8,\"dictType\":\"province\",\"dictValue\":\"8\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:06:23', 209);
INSERT INTO `sys_oper_log` VALUES (230, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"海南省\",\"dictSort\":9,\"dictType\":\"province\",\"dictValue\":\"9\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:06:32', 290);
INSERT INTO `sys_oper_log` VALUES (232, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"河北省\",\"dictSort\":10,\"dictType\":\"province\",\"dictValue\":\"10\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:06:42', 302);
INSERT INTO `sys_oper_log` VALUES (234, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"河南省\",\"dictSort\":11,\"dictType\":\"province\",\"dictValue\":\"11\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:01', 219);
INSERT INTO `sys_oper_log` VALUES (236, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"黑龙江省\",\"dictSort\":12,\"dictType\":\"province\",\"dictValue\":\"12\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:09', 201);
INSERT INTO `sys_oper_log` VALUES (238, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"湖北省\",\"dictSort\":13,\"dictType\":\"province\",\"dictValue\":\"13\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:22', 1191);
INSERT INTO `sys_oper_log` VALUES (240, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"湖南省\",\"dictSort\":14,\"dictType\":\"province\",\"dictValue\":\"14\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:30', 209);
INSERT INTO `sys_oper_log` VALUES (242, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"吉林省\",\"dictSort\":15,\"dictType\":\"province\",\"dictValue\":\"15\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:38', 704);
INSERT INTO `sys_oper_log` VALUES (244, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"江苏省\",\"dictSort\":16,\"dictType\":\"province\",\"dictValue\":\"16\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:47', 181);
INSERT INTO `sys_oper_log` VALUES (246, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"江西省\",\"dictSort\":17,\"dictType\":\"province\",\"dictValue\":\"17\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:07:54', 175);
INSERT INTO `sys_oper_log` VALUES (248, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"辽宁省\",\"dictSort\":18,\"dictType\":\"province\",\"dictValue\":\"18\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:08:06', 732);
INSERT INTO `sys_oper_log` VALUES (250, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"内蒙古自治区\",\"dictSort\":19,\"dictType\":\"province\",\"dictValue\":\"19\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:08:16', 248);
INSERT INTO `sys_oper_log` VALUES (252, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"宁夏回族自治区\",\"dictSort\":20,\"dictType\":\"province\",\"dictValue\":\"20\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:08:28', 807);
INSERT INTO `sys_oper_log` VALUES (254, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"青海省\",\"dictSort\":21,\"dictType\":\"province\",\"dictValue\":\"21\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:08:42', 175);
INSERT INTO `sys_oper_log` VALUES (256, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"山东省\",\"dictSort\":22,\"dictType\":\"province\",\"dictValue\":\"22\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:08:50', 187);
INSERT INTO `sys_oper_log` VALUES (258, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"山西省\",\"dictSort\":23,\"dictType\":\"province\",\"dictValue\":\"23\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:08:59', 179);
INSERT INTO `sys_oper_log` VALUES (260, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"陕西省\",\"dictSort\":24,\"dictType\":\"province\",\"dictValue\":\"24\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:09:10', 291);
INSERT INTO `sys_oper_log` VALUES (262, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"上海市\",\"dictSort\":25,\"dictType\":\"province\",\"dictValue\":\"25\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:09:20', 1513);
INSERT INTO `sys_oper_log` VALUES (264, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"四川省\",\"dictSort\":26,\"dictType\":\"province\",\"dictValue\":\"26\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:09:28', 355);
INSERT INTO `sys_oper_log` VALUES (266, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"台湾省\",\"dictSort\":27,\"dictType\":\"province\",\"dictValue\":\"27\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:09:36', 286);
INSERT INTO `sys_oper_log` VALUES (268, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"天津市\",\"dictSort\":28,\"dictType\":\"province\",\"dictValue\":\"28\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:09:45', 829);
INSERT INTO `sys_oper_log` VALUES (270, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"香港特别行政区\",\"dictSort\":29,\"dictType\":\"province\",\"dictValue\":\"29\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:09:56', 698);
INSERT INTO `sys_oper_log` VALUES (272, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"西藏自治区\",\"dictSort\":30,\"dictType\":\"province\",\"dictValue\":\"30\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:10:06', 220);
INSERT INTO `sys_oper_log` VALUES (274, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"新疆维吾尔自治区\",\"dictSort\":31,\"dictType\":\"province\",\"dictValue\":\"31\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:10:25', 299);
INSERT INTO `sys_oper_log` VALUES (276, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"新疆维吾尔自治区\",\"dictSort\":32,\"dictType\":\"province\",\"dictValue\":\"32\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:10:45', 1494);
INSERT INTO `sys_oper_log` VALUES (278, '字典数据', 2, 'com.shdc.web.controller.system.SysDictDataController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2025-08-03 03:10:45\",\"default\":false,\"dictCode\":222,\"dictLabel\":\"云南省\",\"dictSort\":32,\"dictType\":\"province\",\"dictValue\":\"32\",\"isDefault\":\"N\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:11:04', 218);
INSERT INTO `sys_oper_log` VALUES (280, '字典数据', 1, 'com.shdc.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"浙江省\",\"dictSort\":33,\"dictType\":\"province\",\"dictValue\":\"33\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-02 19:11:14', 216);
INSERT INTO `sys_oper_log` VALUES (282, '电子病历', 1, 'com.shdc.system.controller.MedicalRecordController.add()', 'POST', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"科室可见\",\"deptName\":\"内科\",\"diagnosis\":\"慢性支气管炎\",\"doctorName\":\"陈明远\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"林夕\",\"prescription\":\"布地奈德雾化液 2ml bid\",\"recordContent\":\"患者主诉咳嗽、咳痰症状有所缓解，听诊肺部仍有轻微啰音，建议继续用药并定期复查。\\n\",\"recordId\":12,\"recordTitle\":\"慢性支气管炎复查记录\",\"recordType\":\"门诊\",\"status\":\"正式\",\"treatment\":\"雾化吸入治疗\",\"visitDate\":\"2023-08-03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-06 11:13:37', 765);
INSERT INTO `sys_oper_log` VALUES (284, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"/BigData\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:37:01', 6973);
INSERT INTO `sys_oper_log` VALUES (286, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"健康数据分析\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"/BigData\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"新增菜单\'健康数据分析\'失败，菜单名称已存在\",\"code\":500}', 0, NULL, '2025-08-11 09:37:03', 26022);
INSERT INTO `sys_oper_log` VALUES (288, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"健康数据分析\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"/BigData\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"新增菜单\'健康数据分析\'失败，菜单名称已存在\",\"code\":500}', 0, NULL, '2025-08-11 09:37:05', 26073);
INSERT INTO `sys_oper_log` VALUES (290, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-08-11 17:37:00\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2196,\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:38:58', 223);
INSERT INTO `sys_oper_log` VALUES (292, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/analyzer/index\",\"createTime\":\"2025-08-11 17:37:00\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2196,\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:40:25', 267);
INSERT INTO `sys_oper_log` VALUES (294, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/analyzer/index\",\"createTime\":\"2025-08-11 17:37:00\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2196,\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:41:36', 52098);
INSERT INTO `sys_oper_log` VALUES (296, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/analyzer/index\",\"createTime\":\"2025-08-11 17:37:00\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2196,\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:41:39', 202);
INSERT INTO `sys_oper_log` VALUES (298, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/analyzer/index\",\"createTime\":\"2025-08-11 17:37:00\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2196,\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:41:39', 52140);
INSERT INTO `sys_oper_log` VALUES (300, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/analyzer/index\",\"createTime\":\"2025-08-11 17:37:00\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2196,\"menuName\":\"健康数据分析\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"analyzer\",\"perms\":\"system:analyzer:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-11 09:43:38', 220);
INSERT INTO `sys_oper_log` VALUES (302, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"8\"}', NULL, 0, NULL, '2025-08-11 15:24:58', 663);
INSERT INTO `sys_oper_log` VALUES (304, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-08-12 10:54:49', 683);
INSERT INTO `sys_oper_log` VALUES (306, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"BigData/healthData/index\",\"createTime\":\"2025-07-29 23:12:14\",\"icon\":\"table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2184,\"menuName\":\"健康数据统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2182,\"path\":\"healthData\",\"perms\":\"system:healthData:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-14 10:18:32', 224);
INSERT INTO `sys_oper_log` VALUES (308, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"7\"}', NULL, 0, NULL, '2025-08-15 14:23:30', 546);
INSERT INTO `sys_oper_log` VALUES (310, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-08-15 14:29:46', 101);
INSERT INTO `sys_oper_log` VALUES (312, '电子病历', 2, 'com.shdc.system.controller.MedicalRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/record', '127.0.0.1', '内网IP', '{\"accessLevel\":\"仅主治医生\",\"createdTime\":\"2025-07-28 17:15:37\",\"deptName\":\"外科\",\"diagnosis\":\"术后恢复良好\",\"doctorName\":\"王浩\",\"isEncrypted\":0,\"params\":{},\"patientName\":\"李四\",\"prescription\":\"无特殊药物\",\"recordContent\":\"患者于两周前接受右腹股沟疝修补术，术后恢复良好，无明显疼痛，切口愈合良好。建议继续观察，避免剧烈运动。\",\"recordId\":7,\"recordTitle\":\"术后复查记录 - 李四\",\"recordType\":\"急诊\",\"status\":\"正式\",\"treatment\":\"继续观察，避免剧烈运动\",\"updatedTime\":\"2025-07-28\",\"visitDate\":\"2025-07-24\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 11:18:10', 138);
INSERT INTO `sys_oper_log` VALUES (314, '电子病历', 3, 'com.shdc.system.controller.MedicalRecordController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/record/12', '127.0.0.1', '内网IP', '[12]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 11:18:56', 26401);
INSERT INTO `sys_oper_log` VALUES (316, '电子病历', 3, 'com.shdc.system.controller.MedicalRecordController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/record/10', '127.0.0.1', '内网IP', '[10]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 11:18:57', 13087);
INSERT INTO `sys_oper_log` VALUES (318, '电子病历', 3, 'com.shdc.system.controller.MedicalRecordController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/record/8', '127.0.0.1', '内网IP', '[8]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 11:19:00', 276);
INSERT INTO `sys_oper_log` VALUES (320, '电子病历', 5, 'com.shdc.system.controller.MedicalRecordController.export()', 'POST', 1, 'admin', '研发部门', '/system/record/export', '127.0.0.1', '内网IP', '{\"recordId\":\"6\"}', NULL, 0, NULL, '2025-08-18 11:20:11', 582);
INSERT INTO `sys_oper_log` VALUES (322, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"qa/qa/index\",\"createTime\":\"2025-08-20 22:22:27\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2198,\"menuName\":\"问答\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"qa\",\"perms\":\"qa:qa:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:46:38', 574);
INSERT INTO `sys_oper_log` VALUES (324, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"qa/qa/index\",\"createTime\":\"2025-08-20 22:22:27\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2198,\"menuName\":\"问答\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"qa\",\"perms\":\"qa:qa:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:49:13', 379);
INSERT INTO `sys_oper_log` VALUES (326, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-05-19 17:39:32\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"用户服务\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"usercenter\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:49:25', 518);
INSERT INTO `sys_oper_log` VALUES (328, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2041', '127.0.0.1', '内网IP', '2041', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2025-08-20 14:50:32', 160);
INSERT INTO `sys_oper_log` VALUES (330, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"健康知识库与教育子系统\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"jyzxt\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:50:36', 383);
INSERT INTO `sys_oper_log` VALUES (332, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-05-19 23:11:50\",\"icon\":\"message\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2041,\"menuName\":\"客服服务\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":2000,\"path\":\"sessions\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:50:39', 345);
INSERT INTO `sys_oper_log` VALUES (334, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"qa/qa/index\",\"createTime\":\"2025-08-20 22:22:27\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2198,\"menuName\":\"问答\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2234,\"path\":\"qa\",\"perms\":\"qa:qa:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:51:55', 239);
INSERT INTO `sys_oper_log` VALUES (336, '菜单管理', 1, 'com.shdc.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"新闻管理\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":2169,\"path\":\"news\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:52:17', 458);
INSERT INTO `sys_oper_log` VALUES (338, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"article/article/index\",\"createTime\":\"2025-05-26 22:09:26\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2151,\"menuName\":\"文章发布\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2234,\"path\":\"article\",\"perms\":\"article:article:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:52:56', 228);
INSERT INTO `sys_oper_log` VALUES (340, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"policy/policy/index\",\"createTime\":\"2025-05-26 22:09:26\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2157,\"menuName\":\"政策查询\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2234,\"path\":\"policy\",\"perms\":\"policy:policy:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:53:08', 193);
INSERT INTO `sys_oper_log` VALUES (342, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"tests/tests/index\",\"createTime\":\"2025-08-20 22:22:53\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2210,\"menuName\":\"测试信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2234,\"path\":\"tests\",\"perms\":\"tests:tests:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:53:18', 465);
INSERT INTO `sys_oper_log` VALUES (344, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"consult/consult/index\",\"createTime\":\"2025-08-20 22:23:17\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2222,\"menuName\":\"在线咨询\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2234,\"path\":\"consult\",\"perms\":\"consult:consult:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:53:29', 187);
INSERT INTO `sys_oper_log` VALUES (346, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"video/video/index\",\"createTime\":\"2025-05-26 22:09:26\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2163,\"menuName\":\"视频发布\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2234,\"path\":\"video\",\"perms\":\"video:video:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:54:00', 218);
INSERT INTO `sys_oper_log` VALUES (348, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"news/index.vue\",\"createTime\":\"2025-08-20 22:52:17\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2236,\"menuName\":\"新闻管理\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":2169,\"path\":\"news\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:55:06', 587);
INSERT INTO `sys_oper_log` VALUES (350, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-08-20 22:50:35\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2234,\"menuName\":\"健康知识库\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"jyzxt\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:55:47', 183);
INSERT INTO `sys_oper_log` VALUES (352, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"news/news/index\",\"createTime\":\"2025-08-20 22:52:17\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2236,\"menuName\":\"新闻管理\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":2169,\"path\":\"news\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:55:59', 348);
INSERT INTO `sys_oper_log` VALUES (354, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-05-19 17:39:32\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"用户服务\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"usercenter\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:56:06', 282);
INSERT INTO `sys_oper_log` VALUES (356, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-05-12 22:49:16\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:56:11', 486);
INSERT INTO `sys_oper_log` VALUES (358, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-05-12 22:49:16\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":6,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:56:25', 609);
INSERT INTO `sys_oper_log` VALUES (360, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-05-12 22:49:16\",\"icon\":\"tool\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":3,\"menuName\":\"系统工具\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"tool\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:56:47', 417);
INSERT INTO `sys_oper_log` VALUES (362, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"news/news/index\",\"createTime\":\"2025-08-20 22:52:17\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2236,\"menuName\":\"新闻管理\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":2169,\"path\":\"news\",\"perms\":\"news:news:\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:57:51', 630);
INSERT INTO `sys_oper_log` VALUES (364, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"news/news/index\",\"createTime\":\"2025-08-20 22:52:17\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2236,\"menuName\":\"新闻管理\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":2169,\"path\":\"news\",\"perms\":\"news:news:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:58:15', 700);
INSERT INTO `sys_oper_log` VALUES (366, '代码生成', 6, 'com.shdc.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"news\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:58:59', 11549);
INSERT INTO `sys_oper_log` VALUES (368, '代码生成', 6, 'com.shdc.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"news\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:59:00', 8657);
INSERT INTO `sys_oper_log` VALUES (370, '代码生成', 6, 'com.shdc.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"news\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:59:01', 8503);
INSERT INTO `sys_oper_log` VALUES (372, '代码生成', 2, 'com.shdc.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"news\",\"className\":\"News\",\"columns\":[{\"capJavaField\":\"NewsId\",\"columnComment\":\"新闻表自增ID\",\"columnId\":68,\"columnName\":\"news_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-08-20 22:58:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"newsId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"NewsTitle\",\"columnComment\":\"新闻标题\",\"columnId\":70,\"columnName\":\"news_title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-08-20 22:58:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"newsTitle\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Author\",\"columnComment\":\"新闻作者\",\"columnId\":72,\"columnName\":\"author\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-08-20 22:58:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"author\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户ID\",\"columnId\":76,\"columnName\":\"user_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-08-20 22:58:53\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 14:59:55', 5481);
INSERT INTO `sys_oper_log` VALUES (374, '代码生成', 8, 'com.shdc.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"news\"}', NULL, 1, 'nested exception is org.apache.ibatis.exceptions.TooManyResultsException: Expected one result (or null) to be returned by selectOne(), but found: 3', '2025-08-20 15:00:28', 230);
INSERT INTO `sys_oper_log` VALUES (376, '代码生成', 8, 'com.shdc.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"news\"}', NULL, 1, 'nested exception is org.apache.ibatis.exceptions.TooManyResultsException: Expected one result (or null) to be returned by selectOne(), but found: 3', '2025-08-20 15:00:31', 308);
INSERT INTO `sys_oper_log` VALUES (378, '菜单管理', 3, 'com.shdc.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2236', '127.0.0.1', '内网IP', '2236', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:03:55', 795);
INSERT INTO `sys_oper_log` VALUES (380, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"news/news/index\",\"createTime\":\"2025-08-20 23:03:00\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2238,\"menuName\":\"新闻\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2169,\"path\":\"news\",\"perms\":\"news:news:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:04:17', 1509);
INSERT INTO `sys_oper_log` VALUES (382, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"news/news/index\",\"createTime\":\"2025-08-20 23:03:00\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2238,\"menuName\":\"新闻\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"news\",\"perms\":\"news:news:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:04:37', 649);
INSERT INTO `sys_oper_log` VALUES (384, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"ry-ac/ac/index\",\"createTime\":\"2025-05-26 18:59:36\",\"icon\":\"bug\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2133,\"menuName\":\"公告信息\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"ac\",\"perms\":\"ry-ac:ac:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:46:03', 320);
INSERT INTO `sys_oper_log` VALUES (386, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"notice/notices/index\",\"createTime\":\"2025-05-26 18:59:58\",\"icon\":\"bug\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2139,\"menuName\":\"通知编辑与管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"notices\",\"perms\":\"notice:notices:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:46:09', 422);
INSERT INTO `sys_oper_log` VALUES (388, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/record/index\",\"createTime\":\"2025-07-28 16:52:06\",\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2176,\"menuName\":\"电子病历\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"record\",\"perms\":\"system:record:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:46:13', 373);
INSERT INTO `sys_oper_log` VALUES (390, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-07-29 23:05:09\",\"icon\":\"redis\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2182,\"menuName\":\"数据统计与分析\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"BigData\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:46:16', 358);
INSERT INTO `sys_oper_log` VALUES (392, '菜单管理', 2, 'com.shdc.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-08-20 22:50:35\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2234,\"menuName\":\"健康知识库\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"jyzxt\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:46:20', 284);
INSERT INTO `sys_oper_log` VALUES (394, '角色管理', 2, 'com.shdc.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2025-05-12 22:49:16\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[2238,2133,2176,2182,2184,2234,2151,2157,2163,2198,2210,2222,2000,2240,2134,2169,2177,2186,2196,2152,2158,2164,2200,2212,2224,2115,2116,2117,2118,2119,2120,2041],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通用户\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-20 15:48:39', 1334);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(11) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-05-12 14:49:15', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2025-05-12 14:49:16', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2025-05-12 14:49:16', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-05-12 14:49:16', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(11) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-05-12 14:49:16', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通用户', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-05-12 14:49:16', 'admin', '2025-08-20 15:48:38', '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 2000);
INSERT INTO `sys_role_menu` VALUES (2, 2041);
INSERT INTO `sys_role_menu` VALUES (2, 2115);
INSERT INTO `sys_role_menu` VALUES (2, 2116);
INSERT INTO `sys_role_menu` VALUES (2, 2117);
INSERT INTO `sys_role_menu` VALUES (2, 2118);
INSERT INTO `sys_role_menu` VALUES (2, 2119);
INSERT INTO `sys_role_menu` VALUES (2, 2120);
INSERT INTO `sys_role_menu` VALUES (2, 2133);
INSERT INTO `sys_role_menu` VALUES (2, 2134);
INSERT INTO `sys_role_menu` VALUES (2, 2151);
INSERT INTO `sys_role_menu` VALUES (2, 2152);
INSERT INTO `sys_role_menu` VALUES (2, 2157);
INSERT INTO `sys_role_menu` VALUES (2, 2158);
INSERT INTO `sys_role_menu` VALUES (2, 2163);
INSERT INTO `sys_role_menu` VALUES (2, 2164);
INSERT INTO `sys_role_menu` VALUES (2, 2169);
INSERT INTO `sys_role_menu` VALUES (2, 2176);
INSERT INTO `sys_role_menu` VALUES (2, 2177);
INSERT INTO `sys_role_menu` VALUES (2, 2182);
INSERT INTO `sys_role_menu` VALUES (2, 2184);
INSERT INTO `sys_role_menu` VALUES (2, 2186);
INSERT INTO `sys_role_menu` VALUES (2, 2196);
INSERT INTO `sys_role_menu` VALUES (2, 2198);
INSERT INTO `sys_role_menu` VALUES (2, 2200);
INSERT INTO `sys_role_menu` VALUES (2, 2210);
INSERT INTO `sys_role_menu` VALUES (2, 2212);
INSERT INTO `sys_role_menu` VALUES (2, 2222);
INSERT INTO `sys_role_menu` VALUES (2, 2224);
INSERT INTO `sys_role_menu` VALUES (2, 2234);
INSERT INTO `sys_role_menu` VALUES (2, 2238);
INSERT INTO `sys_role_menu` VALUES (2, 2240);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 105 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', 'admin', '00', 'admin@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-08-20 07:48:54', 'admin', '2025-05-12 14:49:15', '', '2025-08-20 15:49:18', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '2', '127.0.0.1', '2025-05-12 14:49:15', 'admin', '2025-05-12 14:49:15', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (104, NULL, 'common', 'common', '00', '', '', '0', '', '$2a$10$eEiq7o8wKlApb9gbo6jCKe.ZrrFH/wdztNK5ntlFodxtw5oRKUNv.', '0', '0', '127.0.0.1', '2025-08-20 07:48:24', '', '2025-05-23 11:13:23', '', '2025-08-20 15:48:48', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (104, 2);

-- ----------------------------
-- Table structure for tb_feedbacks
-- ----------------------------
DROP TABLE IF EXISTS `tb_feedbacks`;
CREATE TABLE `tb_feedbacks`  (
  `fd_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '反馈id',
  `fb_type` int(11) NOT NULL COMMENT '反馈类型（0意见反馈1技术支持请求）',
  `fb_content` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '反馈内容',
  `image` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '反馈图片',
  `fb_status` int(11) NULL DEFAULT 0 COMMENT '处理状态（0已提交1处理中2已完成）',
  `fb_result` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '处理结果说明',
  `submit_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '提交时间',
  `resolve_time` timestamp NULL DEFAULT NULL COMMENT '处理时间',
  PRIMARY KEY (`fd_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '反馈表单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_feedbacks
-- ----------------------------
INSERT INTO `tb_feedbacks` VALUES (8, 0, '意见反馈test00111', '', 2, '已完成已完成已完成', '2025-05-19 00:00:00', '2025-05-20 00:00:00');
INSERT INTO `tb_feedbacks` VALUES (9, 1, '技术支持请求test001', '', 1, '处理中处理中处理中处理中处理中', '2025-05-19 00:00:00', NULL);
INSERT INTO `tb_feedbacks` VALUES (11, 0, '默认状态测试', '', 0, NULL, '2025-05-20 00:00:00', NULL);
INSERT INTO `tb_feedbacks` VALUES (12, 0, '长度测000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000', '', 0, NULL, '2025-05-20 00:00:00', NULL);
INSERT INTO `tb_feedbacks` VALUES (15, 0, 'p标签test', 'D:/ruoyi/uploadPath/upload/2025/05/22/%E5%B1%8F%E5%B9%95%E6%88%AA%E5%9B%BE%202025-05-21%20155637_20250522111700A001.png', 0, NULL, '2025-05-22 16:06:59', NULL);

-- ----------------------------
-- Table structure for tests
-- ----------------------------
DROP TABLE IF EXISTS `tests`;
CREATE TABLE `tests`  (
  `test_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '测试编号自增ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '测试名称',
  `amount` int(11) NOT NULL COMMENT '测试题目数量',
  `questions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目内容',
  `test_answers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目答案',
  `create_time` date NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`test_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '测试信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tests
-- ----------------------------
INSERT INTO `tests` VALUES (1, '微生物常识', 4, '1. 选择题：\n下列哪种微生物不具有细胞壁？\nA) 大肠杆菌 \nB) 金黄色葡萄球菌 \nC) 肺炎支原体 \nD) 白色念珠菌 \n\n2. 选择题：\n关于病毒的描述，哪一项是错误的？\nA) 病毒必须在活细胞内才能复制。\nB) 病毒的基本结构包括核酸和蛋白质衣壳。\nC) 所有病毒都具有包膜。\nD) 病毒的遗传物质可以是DNA或RNA。\n\n3. 简答题：\n请简述革兰氏染色的原理、主要步骤以及其在细菌分类和临床诊断中的重要意义。\n\n4. 简答题：\n什么是菌群失调？请举例说明可能导致人体正常菌群失调的原因及其可能引起的后果。', 'xbdsf', '2025-07-29');
INSERT INTO `tests` VALUES (2, '“热伤风”常识题', 5, '1. 选择题：\n“热伤风”在现代医学中最准确的解释通常是：\nA) 一种由高温直接引起的中暑症状\nB) 夏季发生的病毒性上呼吸道感染\nC) 因食用过多“热性”食物导致的上火\nD) 一种特殊的细菌性肺炎\n\n2. 判断题：\n“热伤风”是因为天气太热，“热气”侵入身体导致的。（ ）\n（请判断对错）\n\n3. 简答题：\n为什么在天气炎热的夏天，人们反而容易患上“热伤风”（即上呼吸道感染）？请列举至少两个主要原因。\n\n4. 选择题：\n以下哪项不是“热伤风”常见的症状？\nA) 发热、怕冷\nB) 鼻塞、流涕、打喷嚏\nC) 咽痛、咳嗽\nD) 皮肤出现大面积红斑和水疱\n\n5. 健康建议题：\n为了预防夏季“热伤风”，在使用空调时，您会给出哪两条最重要的建议？', '23', '2025-07-30');

-- ----------------------------
-- Table structure for video
-- ----------------------------
DROP TABLE IF EXISTS `video`;
CREATE TABLE `video`  (
  `video_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `origin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `upload_time` datetime NULL DEFAULT NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `video_download_time` bigint(20) NULL DEFAULT NULL,
  PRIMARY KEY (`video_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video
-- ----------------------------
INSERT INTO `video` VALUES (1, '1', '1', NULL, '11', '1', NULL);

SET FOREIGN_KEY_CHECKS = 1;
