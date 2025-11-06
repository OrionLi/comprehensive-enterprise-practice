/*
Navicat Premium Data Transfer

Source Server : localhost_3307
Source Server Type : MySQL
Source Server Version : 80019 (8.0.19)
Source Host : localhost:3307
Source Schema : deepdb

Target Server Type : MySQL
Target Server Version : 80019 (8.0.19)
File Encoding : 65001

Date: 28/10/2025 15:45:39
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for consultation
-- ----------------------------
DROP TABLE IF EXISTS `consultation`;
CREATE TABLE `consultation` (
`consultation_id` int NOT NULL AUTO_INCREMENT,
`user_id` int NULL DEFAULT NULL,
`name` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`symptom_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
`ai_diagnosis` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
`doctor_opinion` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
`status` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`creation_time` datetime NULL DEFAULT NULL,
PRIMARY KEY (`consultation_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of consultation
-- ----------------------------
INSERT INTO `consultation` VALUES (1, 1, '陈建国', '间断头痛1周, 伴头晕', '高血压待排查', '建议动态血压监测, 低盐饮食', '已复核', '2025-10-21 09:00:00');
INSERT INTO `consultation` VALUES (2, 2, '王雪梅', '咳嗽、咳痰2天, 无发热', '急性支气管炎?', '口服阿莫西林+止咳糖浆, 注意休息', '已复核', '2025-10-20 15:30:00');
INSERT INTO `consultation` VALUES (3, 3, '李浩然', '餐后上腹胀痛, 无反酸', '慢性胃炎?', '建议胃镜+Hp检测, 暂予奥美拉唑', '已复核', '2025-10-19 10:15:00');
INSERT INTO `consultation` VALUES (4, 6, '赵秀英', '晨起喷嚏、清水样涕', '过敏性鼻炎', '口服氯雷他定+鼻腔冲洗', '已复核', '2025-10-18 11:00:00');
INSERT INTO `consultation` VALUES (5, 7, '孙佳怡', '活动后心悸、手抖1月', '甲状腺功能异常?', '查甲功五项+甲状腺超声', '已复核', '2025-10-17 16:45:00');
INSERT INTO `consultation` VALUES (6, 1, '陈建国', '皮肤红疹伴瘙痒1天', '药物性皮炎', '停用可疑药物, 口服氯雷他定', '已复核', '2025-10-16 14:00:00');
INSERT INTO `consultation` VALUES (7, 4, '张丽华', '胸闷2小时, 向左肩放射', '心绞痛待排', '立即心电图+心肌酶, 必要时急诊', '已复核', '2025-10-15 20:20:00');
INSERT INTO `consultation` VALUES (8, 5, '刘子轩', '体检发现血脂偏高', '高胆固醇血症', '饮食控制+辛伐他汀20 mg qn', '已复核', '2025-10-14 08:30:00');

-- ----------------------------
-- Table structure for health
-- ----------------------------
DROP TABLE IF EXISTS `health`;
CREATE TABLE `health` (
`record_id` int NOT NULL AUTO_INCREMENT,
`name` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`user_id` int NULL DEFAULT NULL,
`birth_date` date NULL DEFAULT NULL,
`blood_type` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`chronic_disease_hist` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`allergy_history` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`genetic_risk` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
PRIMARY KEY (`record_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health
-- ----------------------------
INSERT INTO `health` VALUES (1, '陈建国', 1, '1990-05-10', 'A', '轻度高血压', '青霉素过敏', '父亲冠心病史');
INSERT INTO `health` VALUES (2, '王雪梅', 2, '1985-11-22', 'B', '无', '花粉过敏', '无');
INSERT INTO `health` VALUES (3, '李浩然', 3, '1992-03-08', 'O', '脂肪肝', '无', '母亲糖尿病史');
INSERT INTO `health` VALUES (4, '张丽华', 4, '1978-07-19', 'AB', '无', '海鲜过敏', '无');
INSERT INTO `health` VALUES (5, '刘子轩', 5, '1988-12-30', 'A', '无', '无', '无');
INSERT INTO `health` VALUES (6, '赵秀英', 6, '1995-01-14', 'B', '过敏性鼻炎', '尘螨过敏', '无');
INSERT INTO `health` VALUES (7, '孙佳怡', 7, '2000-06-06', 'O', '无', '坚果过敏', '无');
INSERT INTO `health` VALUES (8, '周国平', 8, '1983-09-25', 'A', '甲状腺功能减退', '无', '家族甲状腺病史');
INSERT INTO `health` VALUES (9, '陈晓影', 9, '1989-04-17', 'B', '2型糖尿病', '无', '父亲脑卒中史');
INSERT INTO `health` VALUES (10, '王磊', 10, '1993-10-25', 'AB', '支气管哮喘', '阿司匹林过敏', '无');
INSERT INTO `health` VALUES (11, '李静', 11, '1996-08-08', 'O', '无', '青霉素过敏', '母亲乳腺癌史');
INSERT INTO `health` VALUES (12, '张强', 12, '1984-12-12', 'A', '高脂血症、高尿酸血症', '海鲜过敏', '家族痛风史');

-- ----------------------------
-- Table structure for medicine
-- ----------------------------
DROP TABLE IF EXISTS `medicine`;
CREATE TABLE `medicine` (
`medicine_id` int NOT NULL AUTO_INCREMENT,
`generic_name` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`indication` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`contraindication` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`dosage` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`interaction` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
PRIMARY KEY (`medicine_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medicine
-- ----------------------------
INSERT INTO `medicine` VALUES (1, '阿莫西林胶囊', '敏感菌所致呼吸道感染', '青霉素过敏者禁用', '成人0.5g tid, 疗程7天', '与丙磺舒联用血药浓度升高');
INSERT INTO `medicine` VALUES (2, '硝苯地平缓释片', '高血压、心绞痛', '急性心功能不全禁用', '30 mg qd, 晨服', '与利福平联用疗效下降');
INSERT INTO `medicine` VALUES (3, '二甲双胍片', '2型糖尿病', '严重肾功能不全禁用', '起始0.5g bid, 餐中服', '与磺脲类联用易致低血糖');
INSERT INTO `medicine` VALUES (4, '奥美拉唑肠溶胶囊', '胃溃疡、反流性食管炎', '对苯并咪唑类过敏禁用', '20 mg qd, 晨起空腹', '与氯吡格雷联用降低抗血小板力');
INSERT INTO `medicine` VALUES (5, '布洛芬缓释胶囊', '缓解轻中度疼痛、炎症', '活动性消化道溃疡禁用', '0.3 g bid, 餐后', '与抗凝药合用出血风险增加');
INSERT INTO `medicine` VALUES (6, '左甲状腺素钠片', '甲状腺功能减退', '肾上腺功能不全禁用', '25-50 μg qd, 空腹', '与铁剂同服吸收减少');
INSERT INTO `medicine` VALUES (7, '氯雷他定片', '过敏性鼻炎、荨麻疹', '对本品过敏者禁用', '10 mg qd', '与酮康唑联用血药浓度升高');
INSERT INTO `medicine` VALUES (8, '辛伐他汀片', '高胆固醇血症', '活动性肝病禁用', '20 mg qn', '与红霉素联用横纹肌溶解风险增加');
INSERT INTO `medicine` VALUES (9, '头孢克肟胶囊', '敏感菌所致呼吸道、泌尿道感染', '头孢菌素类过敏禁用', '成人0.2g bid, 疗程5-10', '与氨基糖苷类联用肾毒性增加');
INSERT INTO `medicine` VALUES (10, '缬沙坦胶囊', '轻中度原发性高血压', '妊娠期禁用', '80 mg qd, 晨服', '与保钾/排钾利尿剂同用需监测');
INSERT INTO `medicine` VALUES (11, '格列美脲片', '2型糖尿病(饮食控制无效)', '严重酮症酸中毒禁用', '起始1 mg qd, 早餐前', '与β受体阻滞剂同用降血糖作用可能被掩盖');
INSERT INTO `medicine` VALUES (12, '阿托伐他汀钙片', '高胆固醇血症、冠心病二级预防', '活动性肝病或持续肝酶升高', '10-20 mg qn', '与克拉霉素联用横纹肌溶解风险增加');
INSERT INTO `medicine` VALUES (13, '莫沙必利片', '高血压', '妊娠中晚期禁用', '20 mg qd', '与利福平联用血药浓度下降');
INSERT INTO `medicine` VALUES (14, '雷贝拉唑钠肠溶片', '胃溃疡、十二指肠溃疡、反流性食管炎', '对苯并咪唑类过敏禁用', '20 mg qd, 晨起服', '与氯吡格雷联用降低抗血小板力');
INSERT INTO `medicine` VALUES (15, '西替利嗪片', '过敏性鼻炎、慢性荨麻疹', '严重肾功能不全禁用', '10 mg qd', '与镇静药同用中枢抑制增强');

-- ----------------------------
-- Table structure for physiology
-- ----------------------------
DROP TABLE IF EXISTS `physiology`;
CREATE TABLE `physiology` (
`recordId` int NOT NULL AUTO_INCREMENT,
`userId` int NULL DEFAULT NULL,
`name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`heartRate` int NULL DEFAULT NULL,
`bloodPressure` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`bodyTemperature` decimal(5, 2) NULL DEFAULT NULL,
`oxygenSaturation` decimal(5, 2) NULL DEFAULT NULL,
`weight` decimal(5, 2) NULL DEFAULT NULL,
`measurementTime` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
PRIMARY KEY (`recordId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of physiology
-- ----------------------------
INSERT INTO `physiology` VALUES (1, 1, '陈建国', 72, '125/82', 36.50, 98.20, 70.50, '2025-10-21 08:00:00');
INSERT INTO `physiology` VALUES (2, 2, '王雪梅', 68, '118/75', 36.30, 98.50, 65.00, '2025-10-20 20:10:00');
INSERT INTO `physiology` VALUES (3, 3, '李浩然', 80, '135/88', 36.70, 97.80, 78.20, '2025-10-19 07:45:00');
INSERT INTO `physiology` VALUES (4, 4, '张丽华', 75, '122/80', 36.40, 98.00, 82.00, '2025-10-18 12:30:00');
INSERT INTO `physiology` VALUES (5, 5, '刘子轩', 70, '110/70', 36.60, 99.00, 60.00, '2025-10-17 09:15:00');
INSERT INTO `physiology` VALUES (6, 6, '赵秀英', 85, '130/85', 36.80, 97.50, 75.30, '2025-10-16 22:00:00');
INSERT INTO `physiology` VALUES (7, 7, '孙佳怡', 78, '115/72', 36.20, 98.80, 55.50, '2025-10-15 07:30:00');
INSERT INTO `physiology` VALUES (8, 8, '周国平', 74, '128/83', 36.50, 98.10, 69.80, '2025-10-14 14:20:00');

-- ----------------------------
-- Table structure for prescription
-- ----------------------------
DROP TABLE IF EXISTS `prescription`;
CREATE TABLE `prescription` (
`prescriptionId` int NOT NULL AUTO_INCREMENT,
`consultationId` int NULL DEFAULT NULL,
`medicineId` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`dosage` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
`supply_day` int NULL DEFAULT NULL,
`notes` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
`creationTime` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
PRIMARY KEY (`prescriptionId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of prescription
-- ----------------------------
INSERT INTO `prescription` VALUES (1, 1, '陈建国', '2 30 mg 口服 每日1次', 30, '晨服, 监测血压', '2025-10-18');
INSERT INTO `prescription` VALUES (2, 2, '王雪梅', '1 0.5g 口服 每日3次', 7, '饭后服用, 多次', '2025-10-19');
INSERT INTO `prescription` VALUES (3, 3, '李浩然', '4 20 mg 口服 每日1次', 14, '空腹整片吞服', '2025-10-20');
INSERT INTO `prescription` VALUES (4, 4, '张丽华', '7 10 mg 口服 每日1次', 10, '睡前服, 避免驾驶', '2025-10-21');
INSERT INTO `prescription` VALUES (5, 5, '刘子轩', '6 50 mg 口服 每日1次', 30, '晨起空腹, 4周后复查肝功', '2025-10-22');
INSERT INTO `prescription` VALUES (6, 6, '赵秀英', '7 10 μg 口服 每日1次', 30, '停用可疑药物后症状再现', '2025-10-23');
INSERT INTO `prescription` VALUES (7, 7, '孙佳怡', '2 30 mg 口服 每日1次', 5, '急诊带药, 必要时随诊', '2025-10-24');
INSERT INTO `prescription` VALUES (8, 8, '周国平', '8 20 mg 口服 每晚1次', 30, '晚餐后服, 1月后复查血脂', '2025-10-25');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
`id` int NOT NULL AUTO_INCREMENT,
`username` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`password` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`name` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`sex` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`userType` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`registrationTime` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
`lastLoginTime` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'zhangsan', '123456', '陈建国', '男', '13800138001', '管理员', '2024-01-15 09:30:00', '2025-10-21 08:17:00');
INSERT INTO `user` VALUES (2, 'lisi', '123456', '王雪梅', '女', '13800138002', '医生', '2024-02-20 14:22:00', '2025-10-20 21:05:00');
INSERT INTO `user` VALUES (3, 'wangwu', '123456', '李浩然', '男', '13800138003', '医生', '2024-03-10 11:11:00', '2025-10-19 07:50:00');
INSERT INTO `user` VALUES (4, 'zhaoliu', '123456', '张丽华', '女', '13800138004', '普通用户', '2023-12-01 16:00:00', '2025-10-21 10:00:00');
INSERT INTO `user` VALUES (5, 'sunqi', '123456', '刘子轩', '男', '13800138005', '普通用户', '2023-11-30 09:00:00', '2025-10-21 09:45:00');
INSERT INTO `user` VALUES (6, 'zhouba', '123456', '赵秀英', '女', '13800138006', '普通用户', '2024-04-05 13:30:00', '2025-09-15 18:30:00');
INSERT INTO `user` VALUES (7, 'wuju', '123456', '孙佳怡', '女', '13800138007', '普通用户', '2024-05-18 20:15:00', '2025-10-01 12:00:00');
INSERT INTO `user` VALUES (8, 'zhengx', '123456', '周国平', '男', '13800138008', '普通用户', '2023-10-08 08:00:00', '2025-10-20 14:30:00');
INSERT INTO `user` VALUES (9, 'chenhx', '123456', '陈晓影', '女', '13800138009', '普通用户', '2023-10-22 11:26:38', '2025-10-22 11:26:38');
INSERT INTO `user` VALUES (10, 'wanglei', '123456', '王磊', '男', '13800138010', '普通用户', '2025-10-22 11:26:38', '2025-10-22 11:26:38');
INSERT INTO `user` VALUES (11, 'lijing', '123456', '李静', '女', '13800138011', '普通用户', '2025-10-22 11:26:38', '2025-10-22 11:26:38');
INSERT INTO `user` VALUES (12, 'zhangq', '123456', '张强', '男', '13800138012', '普通用户', '2025-10-22 11:26:38', '2025-10-22 11:26:38');
INSERT INTO `user` VALUES (17, '1', '1', '1', '男', '1', '管理员', '2025-10-28 11:10:29', '未登录');

-- ----------------------------
-- Table structure for image_analysis
-- ----------------------------
DROP TABLE IF EXISTS `image_analysis`;
CREATE TABLE `image_analysis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `model_type` varchar(255) DEFAULT NULL,
  `result` text,
  `analysis_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Table structure for chat_history
-- ----------------------------
DROP TABLE IF EXISTS `chat_history`;
CREATE TABLE `chat_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `message` text,
  `sender_type` varchar(20) DEFAULT NULL,
  `timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


SET FOREIGN_KEY_CHECKS = 1;
