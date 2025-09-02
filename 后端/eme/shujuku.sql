/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50726
 Source Host           : localhost:3306
 Source Schema         : ycoinex

 Target Server Type    : MySQL
 Target Server Version : 50726
 File Encoding         : 65001

 Date: 09/06/2022 02:20:52
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for account_log
-- ----------------------------
DROP TABLE IF EXISTS `account_log`;
CREATE TABLE `account_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `value` decimal(20, 8) NOT NULL DEFAULT 0.00000000,
  `created_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `info` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `type` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `currency` int(10) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `account_log_user_id_index`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '用户操作日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of account_log
-- ----------------------------

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `currency` int(11) NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `nettype` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '帐号所在网络类型',
  `notes` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'haha123' COMMENT '提币地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户钱包地址表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address
-- ----------------------------

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `password` varchar(40) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `role_id` tinyint(4) NOT NULL DEFAULT 0,
  `google` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '谷歌验证码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '后台管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', '6e20b1394f05e1f9188ffff90147b4eb', 1, NULL);
INSERT INTO `admin` VALUES (2, 'system', '36aadeacd5a9359ccb3d7d8b769709a5', 1, NULL);

-- ----------------------------
-- Table structure for admin_module
-- ----------------------------
DROP TABLE IF EXISTS `admin_module`;
CREATE TABLE `admin_module`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `module` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '后台模块表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_module
-- ----------------------------
INSERT INTO `admin_module` VALUES (1, '基础', 'base');
INSERT INTO `admin_module` VALUES (2, '设置', 'setting');
INSERT INTO `admin_module` VALUES (3, '用户', 'user');
INSERT INTO `admin_module` VALUES (4, '钱包', 'wallet');
INSERT INTO `admin_module` VALUES (5, '管理员', 'manager');
INSERT INTO `admin_module` VALUES (6, '新闻', 'news');
INSERT INTO `admin_module` VALUES (7, '投拆建议', 'feedback');
INSERT INTO `admin_module` VALUES (8, '币种管理', 'currency');
INSERT INTO `admin_module` VALUES (9, '法币交易', 'legal');
INSERT INTO `admin_module` VALUES (10, 'C2C交易', 'c2c');
INSERT INTO `admin_module` VALUES (11, '合约交易', 'lever');
INSERT INTO `admin_module` VALUES (12, '记录查看', 'record');

-- ----------------------------
-- Table structure for admin_module_action
-- ----------------------------
DROP TABLE IF EXISTS `admin_module_action`;
CREATE TABLE `admin_module_action`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `admin_module_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `action` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `level` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 111 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '后台功能模块路由表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_module_action
-- ----------------------------
INSERT INTO `admin_module_action` VALUES (1, 1, '后台首页', 'winadmin/index', 0);
INSERT INTO `admin_module_action` VALUES (2, 2, '基础设置', 'admin/setting/index', 0);
INSERT INTO `admin_module_action` VALUES (3, 2, '保存设置', 'admin/setting/postadd', 0);
INSERT INTO `admin_module_action` VALUES (4, 3, '用户查看', 'admin/user/user_index', 0);
INSERT INTO `admin_module_action` VALUES (5, 3, '用户列表', 'admin/user/list', 0);
INSERT INTO `admin_module_action` VALUES (6, 3, '用户导出', 'admin/user/csv', 0);
INSERT INTO `admin_module_action` VALUES (7, 3, '用户删除', 'admin/user/del', 0);
INSERT INTO `admin_module_action` VALUES (8, 3, '用户锁定', 'admin/user/lock', 0);
INSERT INTO `admin_module_action` VALUES (9, 3, '糖果调整', 'admin/user/candy_conf/{id}', 0);
INSERT INTO `admin_module_action` VALUES (10, 3, '提币地址', 'admin/user/address', 0);
INSERT INTO `admin_module_action` VALUES (11, 3, '修改提币地址', 'admin/user/address_edit', 0);
INSERT INTO `admin_module_action` VALUES (12, 3, '编辑用户', 'admin/user/edit', 0);
INSERT INTO `admin_module_action` VALUES (13, 3, '实名管理', 'admin/user/real_index', 0);
INSERT INTO `admin_module_action` VALUES (14, 3, '实名列表', 'admin/user/real_list', 0);
INSERT INTO `admin_module_action` VALUES (15, 3, '实名信息', 'admin/user/real_info', 0);
INSERT INTO `admin_module_action` VALUES (16, 3, '删除实名', 'admin/user/real_del', 0);
INSERT INTO `admin_module_action` VALUES (17, 3, '实名认证', 'admin/user/real_auth', 0);
INSERT INTO `admin_module_action` VALUES (18, 4, '提币查看', 'admin/cashb', 0);
INSERT INTO `admin_module_action` VALUES (19, 4, '提币列表', 'admin/cashb_list', 0);
INSERT INTO `admin_module_action` VALUES (20, 4, '提币详情', 'admin/cashb_show', 0);
INSERT INTO `admin_module_action` VALUES (21, 4, '提币通过', 'admin/cashb_done', 0);
INSERT INTO `admin_module_action` VALUES (22, 4, '提币驳回', 'admin/cashb_back', 0);
INSERT INTO `admin_module_action` VALUES (23, 4, '提币导出', 'admin/cashb/csv', 0);
INSERT INTO `admin_module_action` VALUES (24, 4, '用户钱包查看', 'admin/user/users_wallet', 0);
INSERT INTO `admin_module_action` VALUES (25, 4, '钱包列表', 'admin/user/walletList', 0);
INSERT INTO `admin_module_action` VALUES (26, 4, '钱包锁定', 'admin/user/wallet_lock', 0);
INSERT INTO `admin_module_action` VALUES (27, 4, '删除钱包', 'admin/user/delw', 0);
INSERT INTO `admin_module_action` VALUES (28, 4, '钱包调整', 'admin/user/conf', 0);
INSERT INTO `admin_module_action` VALUES (29, 5, '后台用户查看', 'admin/manager/manager_index', 0);
INSERT INTO `admin_module_action` VALUES (30, 5, '后台用户列表', 'admin/manager/users', 0);
INSERT INTO `admin_module_action` VALUES (31, 5, '添加用户', 'admin/manager/add', 0);
INSERT INTO `admin_module_action` VALUES (32, 5, '删除用户', 'admin/manager/delete', 0);
INSERT INTO `admin_module_action` VALUES (33, 5, '角色管理', 'admin/manager/manager_roles', 0);
INSERT INTO `admin_module_action` VALUES (34, 5, '角色列表', 'admin/manager/manager_roles_api', 0);
INSERT INTO `admin_module_action` VALUES (35, 5, '添加角色', 'admin/manager/role_add', 0);
INSERT INTO `admin_module_action` VALUES (36, 5, '删除角色', 'admin/manager/role_delete', 0);
INSERT INTO `admin_module_action` VALUES (37, 5, '角色权限管理', 'admin/manager/role_permission', 0);
INSERT INTO `admin_module_action` VALUES (38, 6, '新闻查看', 'admin/news_index', 0);
INSERT INTO `admin_module_action` VALUES (39, 6, '新闻添加', 'admin/news_add', 0);
INSERT INTO `admin_module_action` VALUES (40, 6, '编辑新闻', 'admin/news_edit/{id}', 0);
INSERT INTO `admin_module_action` VALUES (41, 6, '删除新闻', 'admin/news_del/{id}/{togetherDel?}', 0);
INSERT INTO `admin_module_action` VALUES (42, 6, '分类管理', 'admin/news_cate_index', 0);
INSERT INTO `admin_module_action` VALUES (43, 6, '添加分类', 'admin/news_cate_add', 0);
INSERT INTO `admin_module_action` VALUES (44, 6, '分类列表', 'admin/news_cate_list', 0);
INSERT INTO `admin_module_action` VALUES (45, 6, '编辑分类', 'admin/news_cate_edit/{id}', 0);
INSERT INTO `admin_module_action` VALUES (46, 6, '删除分类', 'admin/news_cate_del/{id}', 0);
INSERT INTO `admin_module_action` VALUES (47, 7, '详情', 'admin/feedback/detail', 0);
INSERT INTO `admin_module_action` VALUES (48, 7, '删除', 'admin/feedback/del', 0);
INSERT INTO `admin_module_action` VALUES (49, 7, '回复', 'admin/feedback/reply', 0);
INSERT INTO `admin_module_action` VALUES (50, 7, '查看', 'admin/feedback/index', 0);
INSERT INTO `admin_module_action` VALUES (51, 7, '列表', 'admin/feedback/list', 0);
INSERT INTO `admin_module_action` VALUES (52, 7, '导出', 'admin/feedback/csv', 0);
INSERT INTO `admin_module_action` VALUES (53, 8, '币种查看', 'admin/currency', 0);
INSERT INTO `admin_module_action` VALUES (54, 8, '添加币种', 'admin/currency_add', 0);
INSERT INTO `admin_module_action` VALUES (55, 8, '币种列表', 'admin/currency_list', 0);
INSERT INTO `admin_module_action` VALUES (56, 8, '删除币种', 'admin/currency_del', 0);
INSERT INTO `admin_module_action` VALUES (57, 8, '币种显示', 'admin/currency_display', 0);
INSERT INTO `admin_module_action` VALUES (58, 8, '上币', 'admin/currency_execute', 0);
INSERT INTO `admin_module_action` VALUES (59, 8, '交易对查看', 'admin/currency/match/{legal_id}', 0);
INSERT INTO `admin_module_action` VALUES (60, 8, '交易对列表', 'admin/currency/match_list/{legal_id}', 0);
INSERT INTO `admin_module_action` VALUES (61, 8, '交易对添加', 'admin/currency/match_add/{legal_id}', 0);
INSERT INTO `admin_module_action` VALUES (62, 8, '编辑交易对', 'admin/currency/match_edit/{id}', 0);
INSERT INTO `admin_module_action` VALUES (63, 8, '删除交易对', 'admin/currency/match_del/{id}', 0);
INSERT INTO `admin_module_action` VALUES (64, 9, '取消用户交易', 'admin/admin_legal_pay_cancel', 0);
INSERT INTO `admin_module_action` VALUES (65, 9, '确认商家收款 ', 'admin/legal_deal_admin_sure', 0);
INSERT INTO `admin_module_action` VALUES (66, 9, '确认用户收款', 'admin/legal_deal_admin_user_sure', 0);
INSERT INTO `admin_module_action` VALUES (67, 9, '法币交易需求查看', 'admin/legal', 0);
INSERT INTO `admin_module_action` VALUES (68, 9, '法币交易需求列表', 'admin/legal/list', 0);
INSERT INTO `admin_module_action` VALUES (69, 9, '法币交易信息查看', 'admin/legal_deal', 0);
INSERT INTO `admin_module_action` VALUES (70, 9, '法币交易信息查看', 'admin/legal_deal/list', 0);
INSERT INTO `admin_module_action` VALUES (71, 9, '商家管理', 'admin/seller', 0);
INSERT INTO `admin_module_action` VALUES (72, 9, '商家列表', 'admin/seller_list', 0);
INSERT INTO `admin_module_action` VALUES (73, 9, '添加商家', 'admin/seller_add', 0);
INSERT INTO `admin_module_action` VALUES (74, 9, '删除商家', 'admin/seller_del', 0);
INSERT INTO `admin_module_action` VALUES (75, 9, '撤回发布', 'admin/send/back', 0);
INSERT INTO `admin_module_action` VALUES (76, 9, '删除发布', 'admin/send/del', 0);
INSERT INTO `admin_module_action` VALUES (77, 9, '下架', 'admin/send/is_shelves', 0);
INSERT INTO `admin_module_action` VALUES (78, 10, '交易需求查看', 'admin/c2c', 0);
INSERT INTO `admin_module_action` VALUES (79, 10, '交易需求列表', 'admin/c2c/list', 0);
INSERT INTO `admin_module_action` VALUES (80, 10, '撤回发布', 'admin/c2c/send/back', 0);
INSERT INTO `admin_module_action` VALUES (81, 10, '交易信息查看', 'admin/c2c_deal', 0);
INSERT INTO `admin_module_action` VALUES (82, 10, '交易信息列表', 'admin/c2c_deal/list', 0);
INSERT INTO `admin_module_action` VALUES (83, 11, '用户交易查看', 'admin/hazard/index', 0);
INSERT INTO `admin_module_action` VALUES (84, 11, '用户交易列表', 'admin/hazard/lists', 0);
INSERT INTO `admin_module_action` VALUES (85, 11, '风险率查看', 'admin/hazard/total', 0);
INSERT INTO `admin_module_action` VALUES (86, 11, '风险率列表', 'admin/hazard/total_lists', 0);
INSERT INTO `admin_module_action` VALUES (87, 11, '交易价格处理', 'admin/hazard/handle', 0);
INSERT INTO `admin_module_action` VALUES (88, 11, '杠杆查看', 'admin/lever/index', 0);
INSERT INTO `admin_module_action` VALUES (89, 11, '杠杆列表', 'admin/lever/lists', 0);
INSERT INTO `admin_module_action` VALUES (90, 11, '代理商管理', 'admin/agent', 0);
INSERT INTO `admin_module_action` VALUES (91, 11, '倍数手数查看', 'admin/levermultiple/index', 0);
INSERT INTO `admin_module_action` VALUES (92, 11, '倍数手数列表', 'admin/levermultiple/list', 0);
INSERT INTO `admin_module_action` VALUES (93, 11, '倍数手数删除', 'admin/levermultiple/del', 0);
INSERT INTO `admin_module_action` VALUES (94, 11, '倍数手数编辑', 'admin/levermultiple/edit', 0);
INSERT INTO `admin_module_action` VALUES (95, 11, '倍数手数添加', 'admin/levermultiple/add', 0);
INSERT INTO `admin_module_action` VALUES (96, 11, '杠杆币划转法币查看', 'admin/levertolegal/index', 0);
INSERT INTO `admin_module_action` VALUES (97, 11, '杠杆币划转法币列表', 'admin/levertolegal/list', 0);
INSERT INTO `admin_module_action` VALUES (98, 11, '杠杆币划转法币审核', 'admin/levertolegal/addshow', 0);
INSERT INTO `admin_module_action` VALUES (99, 11, '杠杆币划转法币审核通过', 'admin/levertolegal/postAddyes', 0);
INSERT INTO `admin_module_action` VALUES (100, 11, '杠杆币划转法币审核失败', 'admin/levertolegal/postAddno', 0);
INSERT INTO `admin_module_action` VALUES (101, 11, '合约交易管理', 'admin/Leverdeals/Leverdeals_show', 0);
INSERT INTO `admin_module_action` VALUES (102, 11, '合约交易列表', 'admin/Leverdeals/list', 0);
INSERT INTO `admin_module_action` VALUES (103, 11, '合约交易导出', 'admin/Leverdeals/csv', 0);
INSERT INTO `admin_module_action` VALUES (104, 12, '日志查看', 'admin/account/account_index', 0);
INSERT INTO `admin_module_action` VALUES (105, 12, '日志列表', 'admin/account/list', 0);
INSERT INTO `admin_module_action` VALUES (106, 12, '奖励查看', 'admin/prizepool/index', 0);
INSERT INTO `admin_module_action` VALUES (107, 12, '奖励列表', 'admin/prizepool/lists', 0);
INSERT INTO `admin_module_action` VALUES (108, 12, '奖励统计', 'admin/prizepool/count', 0);
INSERT INTO `admin_module_action` VALUES (109, 0, '机器人', '/admin/robot/list', 0);
INSERT INTO `admin_module_action` VALUES (110, 0, '币币列表', 'admin/coin_trade/index', 0);

-- ----------------------------
-- Table structure for admin_role
-- ----------------------------
DROP TABLE IF EXISTS `admin_role`;
CREATE TABLE `admin_role`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `is_super` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '管理员角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_role
-- ----------------------------
INSERT INTO `admin_role` VALUES (1, '超级管理员', 1);
INSERT INTO `admin_role` VALUES (3, '统计', 1);
INSERT INTO `admin_role` VALUES (4, '管理员', 0);
INSERT INTO `admin_role` VALUES (5, '总监号', 1);
INSERT INTO `admin_role` VALUES (8, '代理', 0);

-- ----------------------------
-- Table structure for admin_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `admin_role_permission`;
CREATE TABLE `admin_role_permission`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL DEFAULT 0,
  `module` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `action` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2562 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '管理员角色权限' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_role_permission
-- ----------------------------
INSERT INTO `admin_role_permission` VALUES (1, 0, 'user', 'admin/user/user_index');
INSERT INTO `admin_role_permission` VALUES (718, 2, 'base', 'winadmin/index');
INSERT INTO `admin_role_permission` VALUES (719, 2, 'user', 'admin/user/user_index');
INSERT INTO `admin_role_permission` VALUES (720, 2, 'user', 'admin/user/list');
INSERT INTO `admin_role_permission` VALUES (721, 2, 'user', 'admin/user/csv');
INSERT INTO `admin_role_permission` VALUES (722, 2, 'user', 'admin/user/del');
INSERT INTO `admin_role_permission` VALUES (723, 2, 'user', 'admin/user/lock');
INSERT INTO `admin_role_permission` VALUES (724, 2, 'user', 'admin/user/candy_conf/{id}');
INSERT INTO `admin_role_permission` VALUES (725, 2, 'user', 'admin/user/address');
INSERT INTO `admin_role_permission` VALUES (726, 2, 'user', 'admin/user/address_edit');
INSERT INTO `admin_role_permission` VALUES (727, 2, 'user', 'admin/user/edit');
INSERT INTO `admin_role_permission` VALUES (728, 2, 'user', 'admin/user/real_index');
INSERT INTO `admin_role_permission` VALUES (729, 2, 'user', 'admin/user/real_list');
INSERT INTO `admin_role_permission` VALUES (730, 2, 'user', 'admin/user/real_info');
INSERT INTO `admin_role_permission` VALUES (731, 2, 'user', 'admin/user/real_del');
INSERT INTO `admin_role_permission` VALUES (732, 2, 'user', 'admin/user/real_auth');
INSERT INTO `admin_role_permission` VALUES (733, 2, 'wallet', 'admin/cashb');
INSERT INTO `admin_role_permission` VALUES (734, 2, 'wallet', 'admin/cashb_list');
INSERT INTO `admin_role_permission` VALUES (735, 2, 'wallet', 'admin/cashb_show');
INSERT INTO `admin_role_permission` VALUES (736, 2, 'wallet', 'admin/cashb_done');
INSERT INTO `admin_role_permission` VALUES (737, 2, 'wallet', 'admin/cashb_back');
INSERT INTO `admin_role_permission` VALUES (738, 2, 'wallet', 'admin/cashb/csv');
INSERT INTO `admin_role_permission` VALUES (739, 2, 'wallet', 'admin/user/users_wallet');
INSERT INTO `admin_role_permission` VALUES (740, 2, 'wallet', 'admin/user/walletList');
INSERT INTO `admin_role_permission` VALUES (741, 2, 'wallet', 'admin/user/wallet_lock');
INSERT INTO `admin_role_permission` VALUES (742, 2, 'wallet', 'admin/user/delw');
INSERT INTO `admin_role_permission` VALUES (743, 2, 'wallet', 'admin/user/conf');
INSERT INTO `admin_role_permission` VALUES (744, 2, 'manager', 'admin/manager/manager_index');
INSERT INTO `admin_role_permission` VALUES (745, 2, 'manager', 'admin/manager/manager_roles');
INSERT INTO `admin_role_permission` VALUES (746, 2, 'news', 'admin/news_index');
INSERT INTO `admin_role_permission` VALUES (747, 2, 'news', 'admin/news_add');
INSERT INTO `admin_role_permission` VALUES (748, 2, 'news', 'admin/news_edit/{id}');
INSERT INTO `admin_role_permission` VALUES (749, 2, 'news', 'admin/news_del/{id}/{togetherDel?}');
INSERT INTO `admin_role_permission` VALUES (750, 2, 'news', 'admin/news_cate_index');
INSERT INTO `admin_role_permission` VALUES (751, 2, 'news', 'admin/news_cate_add');
INSERT INTO `admin_role_permission` VALUES (752, 2, 'news', 'admin/news_cate_list');
INSERT INTO `admin_role_permission` VALUES (753, 2, 'news', 'admin/news_cate_edit/{id}');
INSERT INTO `admin_role_permission` VALUES (754, 2, 'news', 'admin/news_cate_del/{id}');
INSERT INTO `admin_role_permission` VALUES (755, 2, 'feedback', 'admin/feedback/detail');
INSERT INTO `admin_role_permission` VALUES (756, 2, 'feedback', 'admin/feedback/del');
INSERT INTO `admin_role_permission` VALUES (757, 2, 'feedback', 'admin/feedback/reply');
INSERT INTO `admin_role_permission` VALUES (758, 2, 'feedback', 'admin/feedback/index');
INSERT INTO `admin_role_permission` VALUES (759, 2, 'feedback', 'admin/feedback/list');
INSERT INTO `admin_role_permission` VALUES (760, 2, 'feedback', 'admin/feedback/csv');
INSERT INTO `admin_role_permission` VALUES (761, 2, 'currency', 'admin/currency');
INSERT INTO `admin_role_permission` VALUES (762, 2, 'currency', 'admin/currency_add');
INSERT INTO `admin_role_permission` VALUES (763, 2, 'currency', 'admin/currency_list');
INSERT INTO `admin_role_permission` VALUES (764, 2, 'currency', 'admin/currency_del');
INSERT INTO `admin_role_permission` VALUES (765, 2, 'currency', 'admin/currency_display');
INSERT INTO `admin_role_permission` VALUES (766, 2, 'currency', 'admin/currency_execute');
INSERT INTO `admin_role_permission` VALUES (767, 2, 'currency', 'admin/currency/match/{legal_id}');
INSERT INTO `admin_role_permission` VALUES (768, 2, 'currency', 'admin/currency/match_list/{legal_id}');
INSERT INTO `admin_role_permission` VALUES (769, 2, 'currency', 'admin/currency/match_add/{legal_id}');
INSERT INTO `admin_role_permission` VALUES (770, 2, 'currency', 'admin/currency/match_edit/{id}');
INSERT INTO `admin_role_permission` VALUES (771, 2, 'currency', 'admin/currency/match_del/{id}');
INSERT INTO `admin_role_permission` VALUES (772, 2, 'legal', 'admin/admin_legal_pay_cancel');
INSERT INTO `admin_role_permission` VALUES (773, 2, 'legal', 'admin/legal_deal_admin_sure');
INSERT INTO `admin_role_permission` VALUES (774, 2, 'legal', 'admin/legal_deal_admin_user_sure');
INSERT INTO `admin_role_permission` VALUES (775, 2, 'legal', 'admin/legal');
INSERT INTO `admin_role_permission` VALUES (776, 2, 'legal', 'admin/legal/list');
INSERT INTO `admin_role_permission` VALUES (777, 2, 'legal', 'admin/legal_deal');
INSERT INTO `admin_role_permission` VALUES (778, 2, 'legal', 'admin/legal_deal/list');
INSERT INTO `admin_role_permission` VALUES (779, 2, 'legal', 'admin/seller');
INSERT INTO `admin_role_permission` VALUES (780, 2, 'legal', 'admin/seller_list');
INSERT INTO `admin_role_permission` VALUES (781, 2, 'legal', 'admin/seller_add');
INSERT INTO `admin_role_permission` VALUES (782, 2, 'legal', 'admin/seller_del');
INSERT INTO `admin_role_permission` VALUES (783, 2, 'legal', 'admin/send/back');
INSERT INTO `admin_role_permission` VALUES (784, 2, 'legal', 'admin/send/del');
INSERT INTO `admin_role_permission` VALUES (785, 2, 'legal', 'admin/send/is_shelves');
INSERT INTO `admin_role_permission` VALUES (786, 2, 'c2c', 'admin/c2c');
INSERT INTO `admin_role_permission` VALUES (787, 2, 'c2c', 'admin/c2c/list');
INSERT INTO `admin_role_permission` VALUES (788, 2, 'c2c', 'admin/c2c/send/back');
INSERT INTO `admin_role_permission` VALUES (789, 2, 'c2c', 'admin/c2c_deal');
INSERT INTO `admin_role_permission` VALUES (790, 2, 'c2c', 'admin/c2c_deal/list');
INSERT INTO `admin_role_permission` VALUES (791, 2, 'lever', 'admin/hazard/index');
INSERT INTO `admin_role_permission` VALUES (792, 2, 'lever', 'admin/hazard/lists');
INSERT INTO `admin_role_permission` VALUES (793, 2, 'lever', 'admin/hazard/total');
INSERT INTO `admin_role_permission` VALUES (794, 2, 'lever', 'admin/hazard/total_lists');
INSERT INTO `admin_role_permission` VALUES (795, 2, 'lever', 'admin/hazard/handle');
INSERT INTO `admin_role_permission` VALUES (796, 2, 'lever', 'admin/lever/index');
INSERT INTO `admin_role_permission` VALUES (797, 2, 'lever', 'admin/lever/lists');
INSERT INTO `admin_role_permission` VALUES (798, 2, 'lever', 'admin/agent');
INSERT INTO `admin_role_permission` VALUES (799, 2, 'lever', 'admin/levermultiple/index');
INSERT INTO `admin_role_permission` VALUES (800, 2, 'lever', 'admin/levermultiple/list');
INSERT INTO `admin_role_permission` VALUES (801, 2, 'lever', 'admin/levermultiple/del');
INSERT INTO `admin_role_permission` VALUES (802, 2, 'lever', 'admin/levermultiple/edit');
INSERT INTO `admin_role_permission` VALUES (803, 2, 'lever', 'admin/levermultiple/add');
INSERT INTO `admin_role_permission` VALUES (804, 2, 'lever', 'admin/levertolegal/index');
INSERT INTO `admin_role_permission` VALUES (805, 2, 'lever', 'admin/levertolegal/list');
INSERT INTO `admin_role_permission` VALUES (806, 2, 'lever', 'admin/levertolegal/addshow');
INSERT INTO `admin_role_permission` VALUES (807, 2, 'lever', 'admin/levertolegal/postAddyes');
INSERT INTO `admin_role_permission` VALUES (808, 2, 'lever', 'admin/levertolegal/postAddno');
INSERT INTO `admin_role_permission` VALUES (809, 2, 'lever', 'admin/Leverdeals/Leverdeals_show');
INSERT INTO `admin_role_permission` VALUES (810, 2, 'lever', 'admin/Leverdeals/list');
INSERT INTO `admin_role_permission` VALUES (811, 2, 'lever', 'admin/Leverdeals/csv');
INSERT INTO `admin_role_permission` VALUES (812, 2, 'record', 'admin/account/account_index');
INSERT INTO `admin_role_permission` VALUES (813, 2, 'record', 'admin/account/list');
INSERT INTO `admin_role_permission` VALUES (814, 2, 'record', 'admin/prizepool/index');
INSERT INTO `admin_role_permission` VALUES (815, 2, 'record', 'admin/prizepool/lists');
INSERT INTO `admin_role_permission` VALUES (816, 2, 'record', 'admin/prizepool/count');
INSERT INTO `admin_role_permission` VALUES (925, 4, 'base', 'winadmin/index');
INSERT INTO `admin_role_permission` VALUES (1726, 5, 'base', 'winadmin/index');
INSERT INTO `admin_role_permission` VALUES (1727, 5, 'user', 'admin/user/user_index');
INSERT INTO `admin_role_permission` VALUES (1728, 5, 'user', 'admin/user/list');
INSERT INTO `admin_role_permission` VALUES (1729, 5, 'user', 'admin/user/lock');
INSERT INTO `admin_role_permission` VALUES (1730, 5, 'user', 'admin/user/address');
INSERT INTO `admin_role_permission` VALUES (1731, 5, 'user', 'admin/user/real_index');
INSERT INTO `admin_role_permission` VALUES (1732, 5, 'user', 'admin/user/real_list');
INSERT INTO `admin_role_permission` VALUES (1733, 5, 'user', 'admin/user/real_info');
INSERT INTO `admin_role_permission` VALUES (1734, 5, 'user', 'admin/user/real_auth');
INSERT INTO `admin_role_permission` VALUES (1735, 5, 'wallet', 'admin/cashb');
INSERT INTO `admin_role_permission` VALUES (1736, 5, 'wallet', 'admin/cashb_list');
INSERT INTO `admin_role_permission` VALUES (1737, 5, 'wallet', 'admin/cashb_show');
INSERT INTO `admin_role_permission` VALUES (1738, 5, 'wallet', 'admin/user/users_wallet');
INSERT INTO `admin_role_permission` VALUES (1739, 5, 'wallet', 'admin/user/walletList');
INSERT INTO `admin_role_permission` VALUES (1740, 5, 'wallet', 'admin/user/wallet_lock');
INSERT INTO `admin_role_permission` VALUES (1741, 5, 'wallet', 'admin/user/conf');
INSERT INTO `admin_role_permission` VALUES (1742, 5, 'manager', 'admin/manager/role_permission');
INSERT INTO `admin_role_permission` VALUES (1743, 5, 'feedback', 'admin/feedback/detail');
INSERT INTO `admin_role_permission` VALUES (1744, 5, 'feedback', 'admin/feedback/del');
INSERT INTO `admin_role_permission` VALUES (1745, 5, 'feedback', 'admin/feedback/reply');
INSERT INTO `admin_role_permission` VALUES (1746, 5, 'feedback', 'admin/feedback/index');
INSERT INTO `admin_role_permission` VALUES (1747, 5, 'feedback', 'admin/feedback/list');
INSERT INTO `admin_role_permission` VALUES (1748, 5, 'feedback', 'admin/feedback/csv');
INSERT INTO `admin_role_permission` VALUES (1749, 5, 'legal', 'admin/admin_legal_pay_cancel');
INSERT INTO `admin_role_permission` VALUES (1750, 5, 'legal', 'admin/legal_deal_admin_sure');
INSERT INTO `admin_role_permission` VALUES (1751, 5, 'legal', 'admin/legal_deal_admin_user_sure');
INSERT INTO `admin_role_permission` VALUES (1752, 5, 'legal', 'admin/legal');
INSERT INTO `admin_role_permission` VALUES (1753, 5, 'legal', 'admin/legal/list');
INSERT INTO `admin_role_permission` VALUES (1754, 5, 'legal', 'admin/legal_deal');
INSERT INTO `admin_role_permission` VALUES (1755, 5, 'legal', 'admin/legal_deal/list');
INSERT INTO `admin_role_permission` VALUES (1756, 5, 'legal', 'admin/seller');
INSERT INTO `admin_role_permission` VALUES (1757, 5, 'legal', 'admin/seller_list');
INSERT INTO `admin_role_permission` VALUES (1758, 5, 'legal', 'admin/seller_add');
INSERT INTO `admin_role_permission` VALUES (1759, 5, 'legal', 'admin/seller_del');
INSERT INTO `admin_role_permission` VALUES (1760, 5, 'legal', 'admin/send/back');
INSERT INTO `admin_role_permission` VALUES (1761, 5, 'legal', 'admin/send/del');
INSERT INTO `admin_role_permission` VALUES (1762, 5, 'legal', 'admin/send/is_shelves');
INSERT INTO `admin_role_permission` VALUES (1763, 5, 'lever', 'admin/hazard/index');
INSERT INTO `admin_role_permission` VALUES (1764, 5, 'lever', 'admin/hazard/lists');
INSERT INTO `admin_role_permission` VALUES (1765, 5, 'record', 'admin/account/account_index');
INSERT INTO `admin_role_permission` VALUES (1766, 5, 'record', 'admin/account/list');
INSERT INTO `admin_role_permission` VALUES (1767, 5, 'record', 'admin/prizepool/index');
INSERT INTO `admin_role_permission` VALUES (1768, 5, 'record', 'admin/prizepool/lists');
INSERT INTO `admin_role_permission` VALUES (1769, 5, 'record', 'admin/prizepool/count');
INSERT INTO `admin_role_permission` VALUES (2356, 6, 'base', 'winadmin/index');
INSERT INTO `admin_role_permission` VALUES (2357, 6, 'setting', 'admin/setting/index');
INSERT INTO `admin_role_permission` VALUES (2358, 6, 'record', 'admin/account/account_index');
INSERT INTO `admin_role_permission` VALUES (2359, 6, 'record', 'admin/account/list');
INSERT INTO `admin_role_permission` VALUES (2360, 6, 'record', 'admin/prizepool/index');
INSERT INTO `admin_role_permission` VALUES (2361, 6, 'record', 'admin/prizepool/lists');
INSERT INTO `admin_role_permission` VALUES (2362, 6, 'record', 'admin/prizepool/count');
INSERT INTO `admin_role_permission` VALUES (2430, 1, 'base', 'winadmin/index');
INSERT INTO `admin_role_permission` VALUES (2431, 1, 'setting', 'admin/setting/index');
INSERT INTO `admin_role_permission` VALUES (2432, 1, 'setting', 'admin/setting/postadd');
INSERT INTO `admin_role_permission` VALUES (2433, 1, 'user', 'admin/user/user_index');
INSERT INTO `admin_role_permission` VALUES (2434, 1, 'user', 'admin/user/list');
INSERT INTO `admin_role_permission` VALUES (2435, 1, 'user', 'admin/user/csv');
INSERT INTO `admin_role_permission` VALUES (2436, 1, 'user', 'admin/user/del');
INSERT INTO `admin_role_permission` VALUES (2437, 1, 'user', 'admin/user/lock');
INSERT INTO `admin_role_permission` VALUES (2438, 1, 'user', 'admin/user/candy_conf/{id}');
INSERT INTO `admin_role_permission` VALUES (2439, 1, 'user', 'admin/user/address');
INSERT INTO `admin_role_permission` VALUES (2440, 1, 'user', 'admin/user/address_edit');
INSERT INTO `admin_role_permission` VALUES (2441, 1, 'user', 'admin/user/edit');
INSERT INTO `admin_role_permission` VALUES (2442, 1, 'user', 'admin/user/real_index');
INSERT INTO `admin_role_permission` VALUES (2443, 1, 'user', 'admin/user/real_list');
INSERT INTO `admin_role_permission` VALUES (2444, 1, 'user', 'admin/user/real_info');
INSERT INTO `admin_role_permission` VALUES (2445, 1, 'user', 'admin/user/real_del');
INSERT INTO `admin_role_permission` VALUES (2446, 1, 'user', 'admin/user/real_auth');
INSERT INTO `admin_role_permission` VALUES (2447, 1, 'wallet', 'admin/cashb');
INSERT INTO `admin_role_permission` VALUES (2448, 1, 'wallet', 'admin/cashb_list');
INSERT INTO `admin_role_permission` VALUES (2449, 1, 'wallet', 'admin/cashb_show');
INSERT INTO `admin_role_permission` VALUES (2450, 1, 'wallet', 'admin/cashb_done');
INSERT INTO `admin_role_permission` VALUES (2451, 1, 'wallet', 'admin/cashb_back');
INSERT INTO `admin_role_permission` VALUES (2452, 1, 'wallet', 'admin/cashb/csv');
INSERT INTO `admin_role_permission` VALUES (2453, 1, 'wallet', 'admin/user/users_wallet');
INSERT INTO `admin_role_permission` VALUES (2454, 1, 'wallet', 'admin/user/walletList');
INSERT INTO `admin_role_permission` VALUES (2455, 1, 'wallet', 'admin/user/wallet_lock');
INSERT INTO `admin_role_permission` VALUES (2456, 1, 'wallet', 'admin/user/delw');
INSERT INTO `admin_role_permission` VALUES (2457, 1, 'wallet', 'admin/user/conf');
INSERT INTO `admin_role_permission` VALUES (2458, 1, 'manager', 'admin/manager/manager_index');
INSERT INTO `admin_role_permission` VALUES (2459, 1, 'manager', 'admin/manager/users');
INSERT INTO `admin_role_permission` VALUES (2460, 1, 'manager', 'admin/manager/add');
INSERT INTO `admin_role_permission` VALUES (2461, 1, 'manager', 'admin/manager/delete');
INSERT INTO `admin_role_permission` VALUES (2462, 1, 'manager', 'admin/manager/manager_roles');
INSERT INTO `admin_role_permission` VALUES (2463, 1, 'manager', 'admin/manager/manager_roles_api');
INSERT INTO `admin_role_permission` VALUES (2464, 1, 'manager', 'admin/manager/role_add');
INSERT INTO `admin_role_permission` VALUES (2465, 1, 'manager', 'admin/manager/role_delete');
INSERT INTO `admin_role_permission` VALUES (2466, 1, 'manager', 'admin/manager/role_permission');
INSERT INTO `admin_role_permission` VALUES (2467, 1, 'news', 'admin/news_index');
INSERT INTO `admin_role_permission` VALUES (2468, 1, 'news', 'admin/news_add');
INSERT INTO `admin_role_permission` VALUES (2469, 1, 'news', 'admin/news_edit/{id}');
INSERT INTO `admin_role_permission` VALUES (2470, 1, 'news', 'admin/news_del/{id}/{togetherDel?}');
INSERT INTO `admin_role_permission` VALUES (2471, 1, 'news', 'admin/news_cate_index');
INSERT INTO `admin_role_permission` VALUES (2472, 1, 'news', 'admin/news_cate_add');
INSERT INTO `admin_role_permission` VALUES (2473, 1, 'news', 'admin/news_cate_list');
INSERT INTO `admin_role_permission` VALUES (2474, 1, 'news', 'admin/news_cate_edit/{id}');
INSERT INTO `admin_role_permission` VALUES (2475, 1, 'news', 'admin/news_cate_del/{id}');
INSERT INTO `admin_role_permission` VALUES (2476, 1, 'feedback', 'admin/feedback/detail');
INSERT INTO `admin_role_permission` VALUES (2477, 1, 'feedback', 'admin/feedback/del');
INSERT INTO `admin_role_permission` VALUES (2478, 1, 'feedback', 'admin/feedback/reply');
INSERT INTO `admin_role_permission` VALUES (2479, 1, 'feedback', 'admin/feedback/index');
INSERT INTO `admin_role_permission` VALUES (2480, 1, 'feedback', 'admin/feedback/list');
INSERT INTO `admin_role_permission` VALUES (2481, 1, 'feedback', 'admin/feedback/csv');
INSERT INTO `admin_role_permission` VALUES (2482, 1, 'currency', 'admin/currency');
INSERT INTO `admin_role_permission` VALUES (2483, 1, 'currency', 'admin/currency_add');
INSERT INTO `admin_role_permission` VALUES (2484, 1, 'currency', 'admin/currency_list');
INSERT INTO `admin_role_permission` VALUES (2485, 1, 'currency', 'admin/currency_del');
INSERT INTO `admin_role_permission` VALUES (2486, 1, 'currency', 'admin/currency_display');
INSERT INTO `admin_role_permission` VALUES (2487, 1, 'currency', 'admin/currency_execute');
INSERT INTO `admin_role_permission` VALUES (2488, 1, 'currency', 'admin/currency/match/{legal_id}');
INSERT INTO `admin_role_permission` VALUES (2489, 1, 'currency', 'admin/currency/match_list/{legal_id}');
INSERT INTO `admin_role_permission` VALUES (2490, 1, 'currency', 'admin/currency/match_add/{legal_id}');
INSERT INTO `admin_role_permission` VALUES (2491, 1, 'currency', 'admin/currency/match_edit/{id}');
INSERT INTO `admin_role_permission` VALUES (2492, 1, 'currency', 'admin/currency/match_del/{id}');
INSERT INTO `admin_role_permission` VALUES (2493, 1, 'legal', 'admin/admin_legal_pay_cancel');
INSERT INTO `admin_role_permission` VALUES (2494, 1, 'legal', 'admin/legal_deal_admin_sure');
INSERT INTO `admin_role_permission` VALUES (2495, 1, 'legal', 'admin/legal_deal_admin_user_sure');
INSERT INTO `admin_role_permission` VALUES (2496, 1, 'legal', 'admin/legal');
INSERT INTO `admin_role_permission` VALUES (2497, 1, 'legal', 'admin/legal/list');
INSERT INTO `admin_role_permission` VALUES (2498, 1, 'legal', 'admin/legal_deal');
INSERT INTO `admin_role_permission` VALUES (2499, 1, 'legal', 'admin/legal_deal/list');
INSERT INTO `admin_role_permission` VALUES (2500, 1, 'legal', 'admin/seller');
INSERT INTO `admin_role_permission` VALUES (2501, 1, 'legal', 'admin/seller_list');
INSERT INTO `admin_role_permission` VALUES (2502, 1, 'legal', 'admin/seller_add');
INSERT INTO `admin_role_permission` VALUES (2503, 1, 'legal', 'admin/seller_del');
INSERT INTO `admin_role_permission` VALUES (2504, 1, 'legal', 'admin/send/back');
INSERT INTO `admin_role_permission` VALUES (2505, 1, 'legal', 'admin/send/del');
INSERT INTO `admin_role_permission` VALUES (2506, 1, 'legal', 'admin/send/is_shelves');
INSERT INTO `admin_role_permission` VALUES (2507, 1, 'c2c', 'admin/c2c');
INSERT INTO `admin_role_permission` VALUES (2508, 1, 'c2c', 'admin/c2c/list');
INSERT INTO `admin_role_permission` VALUES (2509, 1, 'c2c', 'admin/c2c/send/back');
INSERT INTO `admin_role_permission` VALUES (2510, 1, 'c2c', 'admin/c2c_deal');
INSERT INTO `admin_role_permission` VALUES (2511, 1, 'c2c', 'admin/c2c_deal/list');
INSERT INTO `admin_role_permission` VALUES (2512, 1, 'lever', 'admin/hazard/index');
INSERT INTO `admin_role_permission` VALUES (2513, 1, 'lever', 'admin/hazard/lists');
INSERT INTO `admin_role_permission` VALUES (2514, 1, 'lever', 'admin/hazard/total');
INSERT INTO `admin_role_permission` VALUES (2515, 1, 'lever', 'admin/hazard/total_lists');
INSERT INTO `admin_role_permission` VALUES (2516, 1, 'lever', 'admin/hazard/handle');
INSERT INTO `admin_role_permission` VALUES (2517, 1, 'lever', 'admin/lever/index');
INSERT INTO `admin_role_permission` VALUES (2518, 1, 'lever', 'admin/lever/lists');
INSERT INTO `admin_role_permission` VALUES (2519, 1, 'lever', 'admin/agent');
INSERT INTO `admin_role_permission` VALUES (2520, 1, 'lever', 'admin/levermultiple/index');
INSERT INTO `admin_role_permission` VALUES (2521, 1, 'lever', 'admin/levermultiple/list');
INSERT INTO `admin_role_permission` VALUES (2522, 1, 'lever', 'admin/levermultiple/del');
INSERT INTO `admin_role_permission` VALUES (2523, 1, 'lever', 'admin/levermultiple/edit');
INSERT INTO `admin_role_permission` VALUES (2524, 1, 'lever', 'admin/levermultiple/add');
INSERT INTO `admin_role_permission` VALUES (2525, 1, 'lever', 'admin/levertolegal/index');
INSERT INTO `admin_role_permission` VALUES (2526, 1, 'lever', 'admin/levertolegal/list');
INSERT INTO `admin_role_permission` VALUES (2527, 1, 'lever', 'admin/levertolegal/addshow');
INSERT INTO `admin_role_permission` VALUES (2528, 1, 'lever', 'admin/levertolegal/postAddyes');
INSERT INTO `admin_role_permission` VALUES (2529, 1, 'lever', 'admin/levertolegal/postAddno');
INSERT INTO `admin_role_permission` VALUES (2530, 1, 'lever', 'admin/Leverdeals/Leverdeals_show');
INSERT INTO `admin_role_permission` VALUES (2531, 1, 'lever', 'admin/Leverdeals/list');
INSERT INTO `admin_role_permission` VALUES (2532, 1, 'lever', 'admin/Leverdeals/csv');
INSERT INTO `admin_role_permission` VALUES (2533, 1, 'record', 'admin/account/account_index');
INSERT INTO `admin_role_permission` VALUES (2534, 1, 'record', 'admin/account/list');
INSERT INTO `admin_role_permission` VALUES (2535, 1, 'record', 'admin/prizepool/index');
INSERT INTO `admin_role_permission` VALUES (2536, 1, 'record', 'admin/prizepool/lists');
INSERT INTO `admin_role_permission` VALUES (2537, 1, 'record', 'admin/prizepool/count');
INSERT INTO `admin_role_permission` VALUES (2538, 8, 'base', 'winadmin/index');
INSERT INTO `admin_role_permission` VALUES (2539, 8, 'user', 'admin/user/user_index');
INSERT INTO `admin_role_permission` VALUES (2540, 8, 'user', 'admin/user/list');
INSERT INTO `admin_role_permission` VALUES (2541, 8, 'lever', 'admin/hazard/index');
INSERT INTO `admin_role_permission` VALUES (2542, 8, 'lever', 'admin/hazard/lists');
INSERT INTO `admin_role_permission` VALUES (2543, 8, 'lever', 'admin/hazard/total');
INSERT INTO `admin_role_permission` VALUES (2544, 8, 'lever', 'admin/hazard/total_lists');
INSERT INTO `admin_role_permission` VALUES (2545, 8, 'lever', 'admin/hazard/handle');
INSERT INTO `admin_role_permission` VALUES (2546, 8, 'lever', 'admin/lever/index');
INSERT INTO `admin_role_permission` VALUES (2547, 8, 'lever', 'admin/lever/lists');
INSERT INTO `admin_role_permission` VALUES (2548, 8, 'lever', 'admin/agent');
INSERT INTO `admin_role_permission` VALUES (2549, 8, 'lever', 'admin/levermultiple/index');
INSERT INTO `admin_role_permission` VALUES (2550, 8, 'lever', 'admin/levermultiple/list');
INSERT INTO `admin_role_permission` VALUES (2551, 8, 'lever', 'admin/levermultiple/del');
INSERT INTO `admin_role_permission` VALUES (2552, 8, 'lever', 'admin/levermultiple/edit');
INSERT INTO `admin_role_permission` VALUES (2553, 8, 'lever', 'admin/levermultiple/add');
INSERT INTO `admin_role_permission` VALUES (2554, 8, 'lever', 'admin/levertolegal/index');
INSERT INTO `admin_role_permission` VALUES (2555, 8, 'lever', 'admin/levertolegal/list');
INSERT INTO `admin_role_permission` VALUES (2556, 8, 'lever', 'admin/levertolegal/addshow');
INSERT INTO `admin_role_permission` VALUES (2557, 8, 'lever', 'admin/levertolegal/postAddyes');
INSERT INTO `admin_role_permission` VALUES (2558, 8, 'lever', 'admin/levertolegal/postAddno');
INSERT INTO `admin_role_permission` VALUES (2559, 8, 'lever', 'admin/Leverdeals/Leverdeals_show');
INSERT INTO `admin_role_permission` VALUES (2560, 8, 'lever', 'admin/Leverdeals/list');
INSERT INTO `admin_role_permission` VALUES (2561, 8, 'lever', 'admin/Leverdeals/csv');

-- ----------------------------
-- Table structure for agent
-- ----------------------------
DROP TABLE IF EXISTS `agent`;
CREATE TABLE `agent`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) UNSIGNED NOT NULL COMMENT '用户id',
  `username` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '登录代理商后台的帐号',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '登录代理商后台的密码',
  `parent_agent_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父级代理商ID，0表示该用户是一级代理商',
  `level` tinyint(5) UNSIGNED NOT NULL DEFAULT 0 COMMENT '代理商等级,0:超级管理员； 1：一级代理商；2:二级代理商；3:三级代理商；4:四级代理商',
  `agent_path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '0' COMMENT '代理商关系，用,拼接成字符串',
  `is_admin` tinyint(3) NOT NULL DEFAULT 0 COMMENT '是否为超级管理员',
  `is_lock` tinyint(3) NOT NULL DEFAULT 0 COMMENT '该代理商是否锁定',
  `is_addson` tinyint(3) NOT NULL DEFAULT 1 COMMENT '是否拥有开设下级代理商的权限',
  `pro_loss` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '头寸比例',
  `pro_ser` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '手续费比例',
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '1正常用户',
  `reg_time` int(11) NOT NULL DEFAULT 0 COMMENT '代理商注册时间',
  `lock_time` int(11) NOT NULL DEFAULT 0 COMMENT '代理商锁定时间',
  `money` decimal(20, 8) NULL DEFAULT 0.00000000 COMMENT '代理商帐户',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '代理用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent
-- ----------------------------
INSERT INTO `agent` VALUES (1, 1, 'admin', '0fa9b2cdfc8fc29224dd491c57b3b3fd', 0, 0, '1', 1, 0, 1, 100.00, 100.00, 1, 0, 0, 0.00000000);

-- ----------------------------
-- Table structure for agent_admin
-- ----------------------------
DROP TABLE IF EXISTS `agent_admin`;
CREATE TABLE `agent_admin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `agent_id` int(11) NOT NULL,
  `username` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `role_id` tinyint(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '代理商后台管理员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent_admin
-- ----------------------------

-- ----------------------------
-- Table structure for agent_log
-- ----------------------------
DROP TABLE IF EXISTS `agent_log`;
CREATE TABLE `agent_log`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `agent_id` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '代理商ID',
  `type` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '类型',
  `value` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '操作值',
  `info` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '操作详情',
  `relate_id` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '关联id',
  `add_time` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '日志添加时间',
  `status` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `agent_id`(`agent_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent_log
-- ----------------------------

-- ----------------------------
-- Table structure for agent_money_log
-- ----------------------------
DROP TABLE IF EXISTS `agent_money_log`;
CREATE TABLE `agent_money_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `agent_id` int(11) NOT NULL DEFAULT 0 COMMENT '所属代理商',
  `type` tinyint(4) NOT NULL DEFAULT 1 COMMENT '类型。1.代理商头寸，2代理商手续费',
  `relate_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '关联id。比如订单id等',
  `before` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '原余额',
  `change` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '本次变动',
  `after` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '现余额',
  `memo` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '备注',
  `created_time` int(11) NOT NULL COMMENT '变动时间',
  `son_user_id` int(11) NOT NULL DEFAULT 0 COMMENT '贡献收益的用户id',
  `status` tinyint(4) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否体现',
  `legal_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '法币id',
  `updated_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '提现到账时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent_money_log
-- ----------------------------

-- ----------------------------
-- Table structure for agent_role
-- ----------------------------
DROP TABLE IF EXISTS `agent_role`;
CREATE TABLE `agent_role`  (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `agent_id` int(10) NOT NULL,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `is_super` tinyint(3) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '代理商角色' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent_role
-- ----------------------------

-- ----------------------------
-- Table structure for agent_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `agent_role_permission`;
CREATE TABLE `agent_role_permission`  (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `agent_id` int(10) NOT NULL,
  `role_id` int(11) NOT NULL DEFAULT 0,
  `module` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `action` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent_role_permission
-- ----------------------------

-- ----------------------------
-- Table structure for algebra
-- ----------------------------
DROP TABLE IF EXISTS `algebra`;
CREATE TABLE `algebra`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `algebra` int(25) NOT NULL DEFAULT 0 COMMENT '代数',
  `rate` decimal(25, 4) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员代理层级表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of algebra
-- ----------------------------
INSERT INTO `algebra` VALUES (2, '一代', 1, 0.0000);
INSERT INTO `algebra` VALUES (3, '二代', 2, 0.0000);
INSERT INTO `algebra` VALUES (4, '三代', 3, 0.0000);
INSERT INTO `algebra` VALUES (5, '四代', 4, 0.0000);
INSERT INTO `algebra` VALUES (6, '五代', 5, 0.0000);
INSERT INTO `algebra` VALUES (7, '六代', 6, 0.0000);
INSERT INTO `algebra` VALUES (8, '七代', 7, 0.0000);
INSERT INTO `algebra` VALUES (9, '八代', 8, 0.0000);
INSERT INTO `algebra` VALUES (10, '九代', 9, 0.0000);
INSERT INTO `algebra` VALUES (11, '十代', 10, 0.0000);

-- ----------------------------
-- Table structure for area_code
-- ----------------------------
DROP TABLE IF EXISTS `area_code`;
CREATE TABLE `area_code`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `lang` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `area_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1854 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '国家区号' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of area_code
-- ----------------------------
INSERT INTO `area_code` VALUES (1, '阿富汗', 'cht', '93');
INSERT INTO `area_code` VALUES (2, '阿尔巴尼亚', 'cht', '355');
INSERT INTO `area_code` VALUES (3, '阿尔及利亚', 'cht', '213');
INSERT INTO `area_code` VALUES (4, '美属萨摩亚', 'cht', '1684');
INSERT INTO `area_code` VALUES (5, '安道尔共和国', 'cht', '376');
INSERT INTO `area_code` VALUES (6, '安哥拉', 'cht', '244');
INSERT INTO `area_code` VALUES (7, '安圭拉岛', 'cht', '1264');
INSERT INTO `area_code` VALUES (8, '安提瓜和巴布达	', 'cht', '1268');
INSERT INTO `area_code` VALUES (9, '阿根廷', 'cht', '54');
INSERT INTO `area_code` VALUES (10, '亚美尼亚', 'cht', '374');
INSERT INTO `area_code` VALUES (11, '阿鲁巴', 'cht', '297');
INSERT INTO `area_code` VALUES (12, '澳大利亚', 'cht', '61');
INSERT INTO `area_code` VALUES (13, '奥地利', 'cht', '43');
INSERT INTO `area_code` VALUES (14, '阿塞拜疆共和国', 'cht', '994');
INSERT INTO `area_code` VALUES (15, '巴哈马', 'cht', '1242');
INSERT INTO `area_code` VALUES (16, '巴林', 'cht', '973');
INSERT INTO `area_code` VALUES (17, '孟加拉共和国', 'cht', '880');
INSERT INTO `area_code` VALUES (18, '巴巴多斯', 'cht', '1246');
INSERT INTO `area_code` VALUES (19, '白俄罗斯', 'cht', '375');
INSERT INTO `area_code` VALUES (20, '比利时', 'cht', '32');
INSERT INTO `area_code` VALUES (21, '伯利兹', 'cht', '501');
INSERT INTO `area_code` VALUES (22, '贝宁共和国', 'cht', '229');
INSERT INTO `area_code` VALUES (23, '百慕大群岛', 'cht', '1441');
INSERT INTO `area_code` VALUES (24, '不丹', 'cht', '975');
INSERT INTO `area_code` VALUES (25, '玻利维亚', 'cht', '591');
INSERT INTO `area_code` VALUES (26, '博内尔岛、圣尤斯特歇斯岛和萨巴岛', 'cht', '599');
INSERT INTO `area_code` VALUES (27, '波斯尼亚和黑塞哥维那', 'cht', '387');
INSERT INTO `area_code` VALUES (28, '博茨瓦纳', 'cht', '267');
INSERT INTO `area_code` VALUES (29, '巴西', 'cht', '55');
INSERT INTO `area_code` VALUES (30, '文莱', 'cht', '673');
INSERT INTO `area_code` VALUES (31, '保加利亚', 'cht', '359');
INSERT INTO `area_code` VALUES (32, '布基纳法索', 'cht', '226');
INSERT INTO `area_code` VALUES (33, '布隆迪', 'cht', '257');
INSERT INTO `area_code` VALUES (34, '柬埔寨', 'cht', '855');
INSERT INTO `area_code` VALUES (35, '喀麦隆', 'cht', '237');
INSERT INTO `area_code` VALUES (36, '加拿大', 'cht', '1');
INSERT INTO `area_code` VALUES (37, '佛得角', 'cht', '238');
INSERT INTO `area_code` VALUES (38, '开曼群岛', 'cht', '1345');
INSERT INTO `area_code` VALUES (39, '中非共和国	', 'cht', '236');
INSERT INTO `area_code` VALUES (40, '乍得', 'cht', '235');
INSERT INTO `area_code` VALUES (41, '智利', 'cht', '56');
INSERT INTO `area_code` VALUES (42, '中国', 'cht', '86');
INSERT INTO `area_code` VALUES (43, '哥伦比亚', 'cht', '57');
INSERT INTO `area_code` VALUES (44, '科摩罗', 'cht', '269');
INSERT INTO `area_code` VALUES (45, '库克群岛', 'cht', '682');
INSERT INTO `area_code` VALUES (46, '哥斯达黎加', 'cht', '506');
INSERT INTO `area_code` VALUES (47, '克罗地亚', 'cht', '385');
INSERT INTO `area_code` VALUES (48, '古巴', 'cht', '53');
INSERT INTO `area_code` VALUES (49, '库拉索', 'cht', '599');
INSERT INTO `area_code` VALUES (50, '塞浦路斯', 'cht', '357');
INSERT INTO `area_code` VALUES (51, '捷克共和国', 'cht', '420');
INSERT INTO `area_code` VALUES (52, '刚果民主共和国', 'cht', '243');
INSERT INTO `area_code` VALUES (53, '丹麦', 'cht', '45');
INSERT INTO `area_code` VALUES (54, '迪戈加西亚岛', 'cht', '246');
INSERT INTO `area_code` VALUES (55, '吉布提', 'cht', '253');
INSERT INTO `area_code` VALUES (56, '多米尼克', 'cht', '1767');
INSERT INTO `area_code` VALUES (57, '多米尼加', 'cht', '1809');
INSERT INTO `area_code` VALUES (60, '东帝汶', 'cht', '670');
INSERT INTO `area_code` VALUES (61, '厄瓜多尔', 'cht', '593');
INSERT INTO `area_code` VALUES (62, '埃及', 'cht', '20');
INSERT INTO `area_code` VALUES (63, '萨尔瓦多', 'cht', '503');
INSERT INTO `area_code` VALUES (64, '赤道几内亚', 'cht', '240');
INSERT INTO `area_code` VALUES (65, '厄立特里亚', 'cht', '291');
INSERT INTO `area_code` VALUES (66, '爱沙尼亚', 'cht', '372');
INSERT INTO `area_code` VALUES (67, '埃塞俄比亚', 'cht', '251');
INSERT INTO `area_code` VALUES (68, '福克兰群岛', 'cht', '500');
INSERT INTO `area_code` VALUES (69, '法罗群岛', 'cht', '298');
INSERT INTO `area_code` VALUES (70, '斐济', 'cht', '679');
INSERT INTO `area_code` VALUES (71, '芬兰', 'cht', '358');
INSERT INTO `area_code` VALUES (72, '法国', 'cht', '33');
INSERT INTO `area_code` VALUES (73, '法属圭亚那', 'cht', '594');
INSERT INTO `area_code` VALUES (74, '法属波利尼西亚', 'cht', '689');
INSERT INTO `area_code` VALUES (75, '加蓬', 'cht', '241');
INSERT INTO `area_code` VALUES (76, '冈比亚', 'cht', '220');
INSERT INTO `area_code` VALUES (77, '格鲁吉亚', 'cht', '995');
INSERT INTO `area_code` VALUES (78, '德国', 'cht', '49');
INSERT INTO `area_code` VALUES (79, '加纳', 'cht', '233');
INSERT INTO `area_code` VALUES (80, '直布罗陀', 'cht', '350');
INSERT INTO `area_code` VALUES (81, '希腊', 'cht', '30');
INSERT INTO `area_code` VALUES (82, '格陵兰岛', 'cht', '299');
INSERT INTO `area_code` VALUES (83, '格林纳达', 'cht', '1473');
INSERT INTO `area_code` VALUES (84, '瓜德罗普岛', 'cht', '590');
INSERT INTO `area_code` VALUES (85, '关岛', 'cht', '1671');
INSERT INTO `area_code` VALUES (86, '危地马拉', 'cht', '502');
INSERT INTO `area_code` VALUES (87, '巴布亚新几内亚', 'cht', '224');
INSERT INTO `area_code` VALUES (88, '几内亚比绍共和国', 'cht', '245');
INSERT INTO `area_code` VALUES (89, '圭亚那', 'cht', '592');
INSERT INTO `area_code` VALUES (90, '海地', 'cht', '509');
INSERT INTO `area_code` VALUES (91, '洪都拉斯', 'cht', '504');
INSERT INTO `area_code` VALUES (92, '中国香港', 'cht', '852');
INSERT INTO `area_code` VALUES (93, '匈牙利', 'cht', '36');
INSERT INTO `area_code` VALUES (94, '冰岛', 'cht', '354');
INSERT INTO `area_code` VALUES (95, '印度', 'cht', '91');
INSERT INTO `area_code` VALUES (96, '印度尼西亚', 'cht', '62');
INSERT INTO `area_code` VALUES (97, '伊朗', 'cht', '98');
INSERT INTO `area_code` VALUES (98, '伊拉克', 'cht', '964');
INSERT INTO `area_code` VALUES (99, '爱尔兰', 'cht', '353');
INSERT INTO `area_code` VALUES (100, '以色列', 'cht', '972');
INSERT INTO `area_code` VALUES (101, '意大利', 'cht', '39');
INSERT INTO `area_code` VALUES (102, '科特迪瓦', 'cht', '225');
INSERT INTO `area_code` VALUES (104, '牙买加', 'cht', '1876');
INSERT INTO `area_code` VALUES (105, '日本', 'cht', '81');
INSERT INTO `area_code` VALUES (106, '约旦', 'cht', '962');
INSERT INTO `area_code` VALUES (107, '哈萨克斯坦', 'cht', '7');
INSERT INTO `area_code` VALUES (108, '肯尼亚', 'cht', '254');
INSERT INTO `area_code` VALUES (109, '基里巴斯', 'cht', '686');
INSERT INTO `area_code` VALUES (110, '朝鲜(民主人民共和国)', 'cht', '850');
INSERT INTO `area_code` VALUES (111, '科索沃', 'cht', '383');
INSERT INTO `area_code` VALUES (112, '科威特', 'cht', '965');
INSERT INTO `area_code` VALUES (113, '吉尔吉斯', 'cht', '996');
INSERT INTO `area_code` VALUES (114, '老挝', 'cht', '856');
INSERT INTO `area_code` VALUES (115, '拉脱维亚', 'cht', '371');
INSERT INTO `area_code` VALUES (116, '黎巴嫩', 'cht', '961');
INSERT INTO `area_code` VALUES (117, '莱索托', 'cht', '266');
INSERT INTO `area_code` VALUES (118, '利比里亚', 'cht', '231');
INSERT INTO `area_code` VALUES (119, '利比亚', 'cht', '218');
INSERT INTO `area_code` VALUES (120, '列支敦士登', 'cht', '423');
INSERT INTO `area_code` VALUES (121, '立陶宛', 'cht', '370');
INSERT INTO `area_code` VALUES (122, '卢森堡', 'cht', '352');
INSERT INTO `area_code` VALUES (123, '中国澳门', 'cht', '853');
INSERT INTO `area_code` VALUES (124, '马其顿共和国', 'cht', '389');
INSERT INTO `area_code` VALUES (125, '马达加斯加', 'cht', '261');
INSERT INTO `area_code` VALUES (126, '马拉维', 'cht', '265');
INSERT INTO `area_code` VALUES (127, '马来西亚', 'cht', '60');
INSERT INTO `area_code` VALUES (128, '马尔代夫', 'cht', '960');
INSERT INTO `area_code` VALUES (129, '马里', 'cht', '223');
INSERT INTO `area_code` VALUES (130, '马耳他', 'cht', '356');
INSERT INTO `area_code` VALUES (131, '马绍尔群岛(共和国)', 'cht', '692');
INSERT INTO `area_code` VALUES (132, '马提尼克岛', 'cht', '596');
INSERT INTO `area_code` VALUES (133, '毛里塔尼亚', 'cht', '222');
INSERT INTO `area_code` VALUES (134, '毛里求斯', 'cht', '230');
INSERT INTO `area_code` VALUES (135, '马约特', 'cht', '262');
INSERT INTO `area_code` VALUES (136, '墨西哥', 'cht', '52');
INSERT INTO `area_code` VALUES (137, '密克罗尼西亚', 'cht', '691');
INSERT INTO `area_code` VALUES (138, '摩尔多瓦', 'cht', '373');
INSERT INTO `area_code` VALUES (139, '摩纳哥', 'cht', '377');
INSERT INTO `area_code` VALUES (140, '蒙古', 'cht', '976');
INSERT INTO `area_code` VALUES (141, '黑山共和国', 'cht', '382');
INSERT INTO `area_code` VALUES (142, '蒙特塞拉特岛', 'cht', '1664');
INSERT INTO `area_code` VALUES (143, '摩洛哥', 'cht', '212');
INSERT INTO `area_code` VALUES (144, '莫桑比克', 'cht', '258');
INSERT INTO `area_code` VALUES (145, '缅甸', 'cht', '95');
INSERT INTO `area_code` VALUES (146, '纳米比亚', 'cht', '264');
INSERT INTO `area_code` VALUES (147, '瑙鲁', 'cht', '674');
INSERT INTO `area_code` VALUES (148, '尼泊尔', 'cht', '977');
INSERT INTO `area_code` VALUES (149, '荷兰', 'cht', '31');
INSERT INTO `area_code` VALUES (150, '新喀里多尼亚', 'cht', '687');
INSERT INTO `area_code` VALUES (151, '新西兰', 'cht', '64');
INSERT INTO `area_code` VALUES (152, '尼加拉瓜', 'cht', '505');
INSERT INTO `area_code` VALUES (153, '尼日尔', 'cht', '227');
INSERT INTO `area_code` VALUES (154, '尼日利亚', 'cht', '234');
INSERT INTO `area_code` VALUES (155, '纽埃', 'cht', '683');
INSERT INTO `area_code` VALUES (156, '北马里亚纳群岛(联邦)', 'cht', '1670');
INSERT INTO `area_code` VALUES (157, '挪威', 'cht', '47');
INSERT INTO `area_code` VALUES (158, '阿曼', 'cht', '968');
INSERT INTO `area_code` VALUES (159, '巴基斯坦', 'cht', '92');
INSERT INTO `area_code` VALUES (160, '帕劳', 'cht', '680');
INSERT INTO `area_code` VALUES (161, '巴勒斯坦', 'cht', '970');
INSERT INTO `area_code` VALUES (162, '巴拿马', 'cht', '507');
INSERT INTO `area_code` VALUES (163, '巴布亚新几内亚', 'cht', '675');
INSERT INTO `area_code` VALUES (164, '巴拉圭', 'cht', '595');
INSERT INTO `area_code` VALUES (165, '秘鲁', 'cht', '51');
INSERT INTO `area_code` VALUES (166, '菲律宾', 'cht', '63');
INSERT INTO `area_code` VALUES (167, '波兰', 'cht', '48');
INSERT INTO `area_code` VALUES (168, '葡萄牙', 'cht', '351');
INSERT INTO `area_code` VALUES (169, '波多黎各', 'cht', '1787');
INSERT INTO `area_code` VALUES (171, '卡塔尔', 'cht', '974');
INSERT INTO `area_code` VALUES (172, '刚果', 'cht', '242');
INSERT INTO `area_code` VALUES (173, '留尼旺岛', 'cht', '262');
INSERT INTO `area_code` VALUES (174, '罗马尼亚', 'cht', '40');
INSERT INTO `area_code` VALUES (175, '俄罗斯', 'cht', '7');
INSERT INTO `area_code` VALUES (176, '卢旺达', 'cht', '250');
INSERT INTO `area_code` VALUES (179, '圣基茨和尼维斯', 'cht', '1869');
INSERT INTO `area_code` VALUES (180, '圣卢西亚', 'cht', '1758');
INSERT INTO `area_code` VALUES (181, '圣皮埃尔和密克隆', 'cht', '508');
INSERT INTO `area_code` VALUES (182, '圣文森特和格林纳丁斯', 'cht', '1784');
INSERT INTO `area_code` VALUES (183, '萨摩亚群岛', 'cht', '685');
INSERT INTO `area_code` VALUES (184, '圣马力诺共和国', 'cht', '378');
INSERT INTO `area_code` VALUES (185, '圣多美和普林西比', 'cht', '239');
INSERT INTO `area_code` VALUES (186, '沙特阿拉伯', 'cht', '966');
INSERT INTO `area_code` VALUES (187, '塞内加尔', 'cht', '221');
INSERT INTO `area_code` VALUES (188, '塞尔维亚', 'cht', '381');
INSERT INTO `area_code` VALUES (189, '塞舌尔', 'cht', '248');
INSERT INTO `area_code` VALUES (190, '塞拉利昂', 'cht', '232');
INSERT INTO `area_code` VALUES (191, '新加坡', 'cht', '65');
INSERT INTO `area_code` VALUES (192, '圣马丁(荷兰）', 'cht', '1721');
INSERT INTO `area_code` VALUES (193, '斯洛伐克', 'cht', '421');
INSERT INTO `area_code` VALUES (194, '斯洛文尼亚', 'cht', '386');
INSERT INTO `area_code` VALUES (195, '所罗门群岛', 'cht', '677');
INSERT INTO `area_code` VALUES (196, '索马里', 'cht', '252');
INSERT INTO `area_code` VALUES (197, '南非', 'cht', '27');
INSERT INTO `area_code` VALUES (198, '韩国', 'cht', '82');
INSERT INTO `area_code` VALUES (199, '南苏丹', 'cht', '211');
INSERT INTO `area_code` VALUES (200, '西班牙', 'cht', '34');
INSERT INTO `area_code` VALUES (201, '斯里兰卡', 'cht', '94');
INSERT INTO `area_code` VALUES (202, '苏丹', 'cht', '249');
INSERT INTO `area_code` VALUES (203, '苏里南', 'cht', '597');
INSERT INTO `area_code` VALUES (204, '斯威士兰', 'cht', '268');
INSERT INTO `area_code` VALUES (205, '瑞典', 'cht', '46');
INSERT INTO `area_code` VALUES (206, '瑞士', 'cht', '41');
INSERT INTO `area_code` VALUES (207, '叙利亚', 'cht', '963');
INSERT INTO `area_code` VALUES (208, '中国台湾', 'cht', '886');
INSERT INTO `area_code` VALUES (209, '塔吉克斯坦', 'cht', '992');
INSERT INTO `area_code` VALUES (210, '坦桑尼亚', 'cht', '255');
INSERT INTO `area_code` VALUES (211, '泰国', 'cht', '66');
INSERT INTO `area_code` VALUES (212, '多哥', 'cht', '228');
INSERT INTO `area_code` VALUES (213, '托克劳群岛', 'cht', '690');
INSERT INTO `area_code` VALUES (214, '汤加', 'cht', '676');
INSERT INTO `area_code` VALUES (215, '特立尼达和多巴哥', 'cht', '1868');
INSERT INTO `area_code` VALUES (216, '突尼斯', 'cht', '216');
INSERT INTO `area_code` VALUES (217, '土耳其', 'cht', '90');
INSERT INTO `area_code` VALUES (218, '土库曼斯坦', 'cht', '993');
INSERT INTO `area_code` VALUES (219, '特克斯和凯科斯群岛', 'cht', '1649');
INSERT INTO `area_code` VALUES (220, '图瓦卢', 'cht', '688');
INSERT INTO `area_code` VALUES (221, '乌干达', 'cht', '256');
INSERT INTO `area_code` VALUES (222, '乌克兰', 'cht', '380');
INSERT INTO `area_code` VALUES (223, '阿拉伯联合酋长国', 'cht', '971');
INSERT INTO `area_code` VALUES (224, '英国', 'cht', '44');
INSERT INTO `area_code` VALUES (225, '美国', 'cht', '1');
INSERT INTO `area_code` VALUES (226, '美国维尔京群岛', 'cht', '1340');
INSERT INTO `area_code` VALUES (227, '乌拉圭', 'cht', '598');
INSERT INTO `area_code` VALUES (228, '乌兹别克斯坦', 'cht', '998');
INSERT INTO `area_code` VALUES (229, '瓦努阿图', 'cht', '678');
INSERT INTO `area_code` VALUES (230, '梵蒂冈城国', 'cht', '379');
INSERT INTO `area_code` VALUES (231, '委内瑞拉', 'cht', '58');
INSERT INTO `area_code` VALUES (232, '越南', 'cht', '84');
INSERT INTO `area_code` VALUES (233, '维尔京群岛 英国', 'cht', '1284');
INSERT INTO `area_code` VALUES (234, '瓦利斯和富图纳群岛', 'cht', '681');
INSERT INTO `area_code` VALUES (235, '也门', 'cht', '967');
INSERT INTO `area_code` VALUES (236, '赞比亚', 'cht', '260');
INSERT INTO `area_code` VALUES (237, '津巴布韦', 'cht', '263');
INSERT INTO `area_code` VALUES (238, 'Afghanistan', 'en', '93');
INSERT INTO `area_code` VALUES (239, 'Albania', 'en', '355');
INSERT INTO `area_code` VALUES (240, 'Algeria', 'en', '213');
INSERT INTO `area_code` VALUES (241, 'American Samoa', 'en', '1684');
INSERT INTO `area_code` VALUES (242, 'Republic of Andorra', 'en', '376');
INSERT INTO `area_code` VALUES (243, 'Angola', 'en', '244');
INSERT INTO `area_code` VALUES (244, 'Anguilla', 'en', '1264');
INSERT INTO `area_code` VALUES (245, 'Antigua and Barbuda', 'en', '1268');
INSERT INTO `area_code` VALUES (246, 'Argentina', 'en', '54');
INSERT INTO `area_code` VALUES (247, 'Armenia', 'en', '374');
INSERT INTO `area_code` VALUES (248, 'Aruba', 'en', '297');
INSERT INTO `area_code` VALUES (249, 'Australia', 'en', '61');
INSERT INTO `area_code` VALUES (250, 'Austria', 'en', '43');
INSERT INTO `area_code` VALUES (251, 'Republic of Azerbaijan', 'en', '994');
INSERT INTO `area_code` VALUES (252, 'Bahamas', 'en', '1242');
INSERT INTO `area_code` VALUES (253, 'Bahrain', 'en', '973');
INSERT INTO `area_code` VALUES (254, 'Bangladesh', 'en', '880');
INSERT INTO `area_code` VALUES (255, 'Barbados', 'en', '1246');
INSERT INTO `area_code` VALUES (256, 'Belarus', 'en', '375');
INSERT INTO `area_code` VALUES (257, 'Belgium', 'en', '32');
INSERT INTO `area_code` VALUES (258, 'Belize', 'en', '501');
INSERT INTO `area_code` VALUES (259, 'Republic of Benin', 'en', '229');
INSERT INTO `area_code` VALUES (260, 'Bermuda Islands', 'en', '1441');
INSERT INTO `area_code` VALUES (261, 'Bhutan', 'en', '975');
INSERT INTO `area_code` VALUES (262, 'Bolivia', 'en', '591');
INSERT INTO `area_code` VALUES (263, 'Bonaire, Sint Eustatius and Saba', 'en', '599');
INSERT INTO `area_code` VALUES (264, 'Bosnia and Herzegovina', 'en', '387');
INSERT INTO `area_code` VALUES (265, 'Botswana', 'en', '267');
INSERT INTO `area_code` VALUES (266, 'Brazil', 'en', '55');
INSERT INTO `area_code` VALUES (267, 'Brunei', 'en', '673');
INSERT INTO `area_code` VALUES (268, 'Bulgaria', 'en', '359');
INSERT INTO `area_code` VALUES (269, 'Burkina Faso', 'en', '226');
INSERT INTO `area_code` VALUES (270, 'Burundi', 'en', '257');
INSERT INTO `area_code` VALUES (271, 'Cambodia', 'en', '855');
INSERT INTO `area_code` VALUES (272, 'Cameroon', 'en', '237');
INSERT INTO `area_code` VALUES (273, 'Canada', 'en', '1');
INSERT INTO `area_code` VALUES (274, 'Cape Verde', 'en', '238');
INSERT INTO `area_code` VALUES (275, 'Cayman Islands', 'en', '1345');
INSERT INTO `area_code` VALUES (276, 'Central African Republic', 'en', '236');
INSERT INTO `area_code` VALUES (277, 'Chad', 'en', '235');
INSERT INTO `area_code` VALUES (278, 'Chile', 'en', '56');
INSERT INTO `area_code` VALUES (279, 'China', 'en', '86');
INSERT INTO `area_code` VALUES (280, 'Colombia', 'en', '57');
INSERT INTO `area_code` VALUES (281, 'Comoros', 'en', '269');
INSERT INTO `area_code` VALUES (282, 'Cook Islands', 'en', '682');
INSERT INTO `area_code` VALUES (283, 'Costa Rica', 'en', '506');
INSERT INTO `area_code` VALUES (284, 'Croatia', 'en', '385');
INSERT INTO `area_code` VALUES (285, 'Cuba', 'en', '53');
INSERT INTO `area_code` VALUES (286, 'Curaçao', 'en', '599');
INSERT INTO `area_code` VALUES (287, 'Cyprus', 'en', '357');
INSERT INTO `area_code` VALUES (288, 'Czech Republic', 'en', '420');
INSERT INTO `area_code` VALUES (289, 'Democratic Republic of the Congo', 'en', '243');
INSERT INTO `area_code` VALUES (290, 'Denmark', 'en', '45');
INSERT INTO `area_code` VALUES (291, 'Digo Garcia Island', 'en', '246');
INSERT INTO `area_code` VALUES (292, 'Djibouti', 'en', '253');
INSERT INTO `area_code` VALUES (293, 'Dominic', 'en', '1767');
INSERT INTO `area_code` VALUES (294, 'Dominica', 'en', '1809');
INSERT INTO `area_code` VALUES (295, 'East Timor', 'en', '670');
INSERT INTO `area_code` VALUES (296, 'Ecuador', 'en', '593');
INSERT INTO `area_code` VALUES (297, 'Egypt', 'en', '20');
INSERT INTO `area_code` VALUES (298, 'El Salvador', 'en', '503');
INSERT INTO `area_code` VALUES (299, 'Equatorial Guinea', 'en', '240');
INSERT INTO `area_code` VALUES (300, 'Eritrea', 'en', '291');
INSERT INTO `area_code` VALUES (301, 'Estonia', 'en', '372');
INSERT INTO `area_code` VALUES (302, 'Ethiopia', 'en', '251');
INSERT INTO `area_code` VALUES (303, 'Falkland Islands', 'en', '500');
INSERT INTO `area_code` VALUES (304, 'Faroe Islands', 'en', '298');
INSERT INTO `area_code` VALUES (305, 'Fiji', 'en', '679');
INSERT INTO `area_code` VALUES (306, 'Finland', 'en', '358');
INSERT INTO `area_code` VALUES (307, 'France', 'en', '33');
INSERT INTO `area_code` VALUES (308, 'French Guiana', 'en', '594');
INSERT INTO `area_code` VALUES (309, 'French Polynesia', 'en', '689');
INSERT INTO `area_code` VALUES (310, 'Gabon', 'en', '241');
INSERT INTO `area_code` VALUES (311, 'Gambia', 'en', '220');
INSERT INTO `area_code` VALUES (312, 'Georgia', 'en', '995');
INSERT INTO `area_code` VALUES (313, 'Germany', 'en', '49');
INSERT INTO `area_code` VALUES (314, 'Ghana', 'en', '233');
INSERT INTO `area_code` VALUES (315, 'Gibraltar', 'en', '350');
INSERT INTO `area_code` VALUES (316, 'Greece', 'en', '30');
INSERT INTO `area_code` VALUES (317, 'Greenland', 'en', '299');
INSERT INTO `area_code` VALUES (318, 'Grenada', 'en', '1473');
INSERT INTO `area_code` VALUES (319, 'Guadeloupe', 'en', '590');
INSERT INTO `area_code` VALUES (320, 'Guam', 'en', '1671');
INSERT INTO `area_code` VALUES (321, 'Guatemala', 'en', '502');
INSERT INTO `area_code` VALUES (322, 'Papua New Guinea', 'en', '224');
INSERT INTO `area_code` VALUES (323, 'Guinea-Bissau', 'en', '245');
INSERT INTO `area_code` VALUES (324, 'Guyana', 'en', '592');
INSERT INTO `area_code` VALUES (325, 'Haiti', 'en', '509');
INSERT INTO `area_code` VALUES (326, 'Honduras', 'en', '504');
INSERT INTO `area_code` VALUES (327, 'Hong Kong, China', 'en', '852');
INSERT INTO `area_code` VALUES (328, 'Hungary', 'en', '36');
INSERT INTO `area_code` VALUES (329, 'Iceland', 'en', '354');
INSERT INTO `area_code` VALUES (330, 'India', 'en', '91');
INSERT INTO `area_code` VALUES (331, 'Indonesia', 'en', '62');
INSERT INTO `area_code` VALUES (332, 'Iran', 'en', '98');
INSERT INTO `area_code` VALUES (333, 'Iraq', 'en', '964');
INSERT INTO `area_code` VALUES (334, 'Ireland', 'en', '353');
INSERT INTO `area_code` VALUES (335, 'Israel', 'en', '972');
INSERT INTO `area_code` VALUES (336, 'Italy', 'en', '39');
INSERT INTO `area_code` VALUES (337, 'Cote d\'Ivoire', 'en', '225');
INSERT INTO `area_code` VALUES (338, 'Jamaica', 'en', '1876');
INSERT INTO `area_code` VALUES (339, 'Japan', 'en', '81');
INSERT INTO `area_code` VALUES (340, 'Jordan', 'en', '962');
INSERT INTO `area_code` VALUES (341, 'Kazakhstan', 'en', '7');
INSERT INTO `area_code` VALUES (342, 'Kenya', 'en', '254');
INSERT INTO `area_code` VALUES (343, 'Kiribati', 'en', '686');
INSERT INTO `area_code` VALUES (344, 'North Korea', 'en', '850');
INSERT INTO `area_code` VALUES (345, 'Kosovo', 'en', '383');
INSERT INTO `area_code` VALUES (346, 'Kuwait', 'en', '965');
INSERT INTO `area_code` VALUES (347, 'Kyrgyz', 'en', '996');
INSERT INTO `area_code` VALUES (348, 'Laos', 'en', '856');
INSERT INTO `area_code` VALUES (349, 'Latvia', 'en', '371');
INSERT INTO `area_code` VALUES (350, 'Lebanon', 'en', '961');
INSERT INTO `area_code` VALUES (351, 'Lesotho', 'en', '266');
INSERT INTO `area_code` VALUES (352, 'Liberia', 'en', '231');
INSERT INTO `area_code` VALUES (353, 'Libya', 'en', '218');
INSERT INTO `area_code` VALUES (354, 'Liechtenstein', 'en', '423');
INSERT INTO `area_code` VALUES (355, 'Lithuania', 'en', '370');
INSERT INTO `area_code` VALUES (356, 'Luxembourg', 'en', '352');
INSERT INTO `area_code` VALUES (357, 'Macao China', 'en', '853');
INSERT INTO `area_code` VALUES (358, 'Republic of Macedonia', 'en', '389');
INSERT INTO `area_code` VALUES (359, 'Madagascar', 'en', '261');
INSERT INTO `area_code` VALUES (360, 'Malawi', 'en', '265');
INSERT INTO `area_code` VALUES (361, 'Malaysia', 'en', '60');
INSERT INTO `area_code` VALUES (362, 'Maldives', 'en', '960');
INSERT INTO `area_code` VALUES (363, 'Mali', 'en', '223');
INSERT INTO `area_code` VALUES (364, 'Malta', 'en', '356');
INSERT INTO `area_code` VALUES (365, 'Marshall Islands (Republic)', 'en', '692');
INSERT INTO `area_code` VALUES (366, 'Martinique', 'en', '596');
INSERT INTO `area_code` VALUES (367, 'Mauritania', 'en', '222');
INSERT INTO `area_code` VALUES (368, 'Mauritius', 'en', '230');
INSERT INTO `area_code` VALUES (369, 'Mayotte', 'en', '262');
INSERT INTO `area_code` VALUES (370, 'Mexico', 'en', '52');
INSERT INTO `area_code` VALUES (371, 'Micronesia', 'en', '691');
INSERT INTO `area_code` VALUES (372, 'Moldova', 'en', '373');
INSERT INTO `area_code` VALUES (373, 'Monaco', 'en', '377');
INSERT INTO `area_code` VALUES (374, 'Mongolia', 'en', '976');
INSERT INTO `area_code` VALUES (375, 'Montenegro', 'en', '382');
INSERT INTO `area_code` VALUES (376, 'Montserrat', 'en', '1664');
INSERT INTO `area_code` VALUES (377, 'Morocco', 'en', '212');
INSERT INTO `area_code` VALUES (378, 'Mozambique', 'en', '258');
INSERT INTO `area_code` VALUES (379, 'Myanmar', 'en', '95');
INSERT INTO `area_code` VALUES (380, 'Namibia', 'en', '264');
INSERT INTO `area_code` VALUES (381, 'Nauru', 'en', '674');
INSERT INTO `area_code` VALUES (382, 'Nepal', 'en', '977');
INSERT INTO `area_code` VALUES (383, 'Netherlands', 'en', '31');
INSERT INTO `area_code` VALUES (384, 'New Caledonia', 'en', '687');
INSERT INTO `area_code` VALUES (385, 'New Zealand', 'en', '64');
INSERT INTO `area_code` VALUES (386, 'Nicaragua', 'en', '505');
INSERT INTO `area_code` VALUES (387, 'Niger', 'en', '227');
INSERT INTO `area_code` VALUES (388, 'Nigeria', 'en', '234');
INSERT INTO `area_code` VALUES (389, 'Niue', 'en', '683');
INSERT INTO `area_code` VALUES (390, 'Northern Mariana Islands (Federal)', 'en', '1670');
INSERT INTO `area_code` VALUES (391, 'Norway', 'en', '47');
INSERT INTO `area_code` VALUES (392, 'Aman', 'en', '968');
INSERT INTO `area_code` VALUES (393, 'Pakistan', 'en', '92');
INSERT INTO `area_code` VALUES (394, 'Palau', 'en', '680');
INSERT INTO `area_code` VALUES (395, 'Palestine', 'en', '970');
INSERT INTO `area_code` VALUES (396, 'Panama', 'en', '507');
INSERT INTO `area_code` VALUES (397, 'Papua New Guinea', 'en', '675');
INSERT INTO `area_code` VALUES (398, 'Paraguay', 'en', '595');
INSERT INTO `area_code` VALUES (399, 'Peru', 'en', '51');
INSERT INTO `area_code` VALUES (400, 'Philippines', 'en', '63');
INSERT INTO `area_code` VALUES (401, 'Poland', 'en', '48');
INSERT INTO `area_code` VALUES (402, 'Portugal', 'en', '351');
INSERT INTO `area_code` VALUES (403, 'Puerto Rico', 'en', '1787');
INSERT INTO `area_code` VALUES (404, 'Qatar', 'en', '974');
INSERT INTO `area_code` VALUES (405, 'Congo', 'en', '242');
INSERT INTO `area_code` VALUES (406, 'Reunion Island', 'en', '262');
INSERT INTO `area_code` VALUES (407, 'Romania', 'en', '40');
INSERT INTO `area_code` VALUES (408, 'Russia', 'en', '7');
INSERT INTO `area_code` VALUES (409, 'Rwanda', 'en', '250');
INSERT INTO `area_code` VALUES (410, 'Saint Kitts and Nevis', 'en', '1869');
INSERT INTO `area_code` VALUES (411, 'Saint Lucia', 'en', '1758');
INSERT INTO `area_code` VALUES (412, 'Saint Pierre and Miquelon', 'en', '508');
INSERT INTO `area_code` VALUES (413, 'Saint Vincent and the Grenadines', 'en', '1784');
INSERT INTO `area_code` VALUES (414, 'Samoa Islands', 'en', '685');
INSERT INTO `area_code` VALUES (415, 'Republic of San Marino', 'en', '378');
INSERT INTO `area_code` VALUES (416, 'Sao Tome and Principe', 'en', '239');
INSERT INTO `area_code` VALUES (417, 'Saudi Arabia', 'en', '966');
INSERT INTO `area_code` VALUES (418, 'Senegal', 'en', '221');
INSERT INTO `area_code` VALUES (419, 'Serbia', 'en', '381');
INSERT INTO `area_code` VALUES (420, 'Seychelles', 'en', '248');
INSERT INTO `area_code` VALUES (421, 'Sierra Leone', 'en', '232');
INSERT INTO `area_code` VALUES (422, 'Singapore', 'en', '65');
INSERT INTO `area_code` VALUES (423, 'Saint Martin (Netherlands)', 'en', '1721');
INSERT INTO `area_code` VALUES (424, 'Slovakia', 'en', '421');
INSERT INTO `area_code` VALUES (425, 'Slovenia', 'en', '386');
INSERT INTO `area_code` VALUES (426, 'Solomon Islands', 'en', '677');
INSERT INTO `area_code` VALUES (427, 'Somali', 'en', '252');
INSERT INTO `area_code` VALUES (428, 'South Africa', 'en', '27');
INSERT INTO `area_code` VALUES (429, 'Korea', 'en', '82');
INSERT INTO `area_code` VALUES (430, 'South Sudan', 'en', '211');
INSERT INTO `area_code` VALUES (431, 'Spain', 'en', '34');
INSERT INTO `area_code` VALUES (432, 'Sri Lanka', 'en', '94');
INSERT INTO `area_code` VALUES (433, 'Sudan', 'en', '249');
INSERT INTO `area_code` VALUES (434, 'Suriname', 'en', '597');
INSERT INTO `area_code` VALUES (435, 'Swaziland', 'en', '268');
INSERT INTO `area_code` VALUES (436, 'Sweden', 'en', '46');
INSERT INTO `area_code` VALUES (437, 'Switzerland', 'en', '41');
INSERT INTO `area_code` VALUES (438, 'Syria', 'en', '963');
INSERT INTO `area_code` VALUES (439, 'China Taiwan', 'en', '886');
INSERT INTO `area_code` VALUES (440, 'Tajikistan', 'en', '992');
INSERT INTO `area_code` VALUES (441, 'Tanzania', 'en', '255');
INSERT INTO `area_code` VALUES (442, 'Thailand', 'en', '66');
INSERT INTO `area_code` VALUES (443, 'Togo', 'en', '228');
INSERT INTO `area_code` VALUES (444, 'Tokelau Islands', 'en', '690');
INSERT INTO `area_code` VALUES (445, 'Tonga', 'en', '676');
INSERT INTO `area_code` VALUES (446, 'Trinidad and Tobago', 'en', '1868');
INSERT INTO `area_code` VALUES (447, 'Tunisia', 'en', '216');
INSERT INTO `area_code` VALUES (448, 'Turkey', 'en', '90');
INSERT INTO `area_code` VALUES (449, 'Turkmenistan', 'en', '993');
INSERT INTO `area_code` VALUES (450, 'Turks and Caicos Islands', 'en', '1649');
INSERT INTO `area_code` VALUES (451, 'Tuvalu', 'en', '688');
INSERT INTO `area_code` VALUES (452, 'Uganda', 'en', '256');
INSERT INTO `area_code` VALUES (453, 'Ukraine', 'en', '380');
INSERT INTO `area_code` VALUES (454, 'United Arab Emirates', 'en', '971');
INSERT INTO `area_code` VALUES (455, 'United Kingdom', 'en', '44');
INSERT INTO `area_code` VALUES (456, 'United States', 'en', '1');
INSERT INTO `area_code` VALUES (457, 'U.S. Virgin Islands', 'en', '1340');
INSERT INTO `area_code` VALUES (458, 'Uruguay', 'en', '598');
INSERT INTO `area_code` VALUES (459, 'Uzbekistan', 'en', '998');
INSERT INTO `area_code` VALUES (460, 'Vanuatu', 'en', '678');
INSERT INTO `area_code` VALUES (461, 'Vatican City State', 'en', '379');
INSERT INTO `area_code` VALUES (462, 'Venezuela', 'en', '58');
INSERT INTO `area_code` VALUES (463, 'Vietnam', 'en', '84');
INSERT INTO `area_code` VALUES (464, 'Virgin Islands United Kingdom', 'en', '1284');
INSERT INTO `area_code` VALUES (465, 'Wallis and Futuna Islands', 'en', '681');
INSERT INTO `area_code` VALUES (466, 'Yemen', 'en', '967');
INSERT INTO `area_code` VALUES (467, 'Zambia', 'en', '260');
INSERT INTO `area_code` VALUES (468, 'Zimbabwe', 'en', '263');
INSERT INTO `area_code` VALUES (469, '阿富汗', 'zh', '93');
INSERT INTO `area_code` VALUES (470, '阿尔巴尼亚', 'zh', '355');
INSERT INTO `area_code` VALUES (471, '阿尔及利亚', 'zh', '213');
INSERT INTO `area_code` VALUES (472, '美属萨摩亚', 'zh', '1684');
INSERT INTO `area_code` VALUES (473, '安道尔共和国', 'zh', '376');
INSERT INTO `area_code` VALUES (474, '安哥拉', 'zh', '244');
INSERT INTO `area_code` VALUES (475, '安圭拉岛', 'zh', '1264');
INSERT INTO `area_code` VALUES (476, '安提瓜和巴布达	', 'zh', '1268');
INSERT INTO `area_code` VALUES (477, '阿根廷', 'zh', '54');
INSERT INTO `area_code` VALUES (478, '亚美尼亚', 'zh', '374');
INSERT INTO `area_code` VALUES (479, '阿鲁巴', 'zh', '297');
INSERT INTO `area_code` VALUES (480, '澳大利亚', 'zh', '61');
INSERT INTO `area_code` VALUES (481, '奥地利', 'zh', '43');
INSERT INTO `area_code` VALUES (482, '阿塞拜疆共和国', 'zh', '994');
INSERT INTO `area_code` VALUES (483, '巴哈马', 'zh', '1242');
INSERT INTO `area_code` VALUES (484, '巴林', 'zh', '973');
INSERT INTO `area_code` VALUES (485, '孟加拉共和国', 'zh', '880');
INSERT INTO `area_code` VALUES (486, '巴巴多斯', 'zh', '1246');
INSERT INTO `area_code` VALUES (487, '白俄罗斯', 'zh', '375');
INSERT INTO `area_code` VALUES (488, '比利时', 'zh', '32');
INSERT INTO `area_code` VALUES (489, '伯利兹', 'zh', '501');
INSERT INTO `area_code` VALUES (490, '贝宁共和国', 'zh', '229');
INSERT INTO `area_code` VALUES (491, '百慕大群岛', 'zh', '1441');
INSERT INTO `area_code` VALUES (492, '不丹', 'zh', '975');
INSERT INTO `area_code` VALUES (493, '玻利维亚', 'zh', '591');
INSERT INTO `area_code` VALUES (494, '博内尔岛、圣尤斯特歇斯岛和萨巴岛', 'zh', '599');
INSERT INTO `area_code` VALUES (495, '波斯尼亚和黑塞哥维那', 'zh', '387');
INSERT INTO `area_code` VALUES (496, '博茨瓦纳', 'zh', '267');
INSERT INTO `area_code` VALUES (497, '巴西', 'zh', '55');
INSERT INTO `area_code` VALUES (498, '文莱', 'zh', '673');
INSERT INTO `area_code` VALUES (499, '保加利亚', 'zh', '359');
INSERT INTO `area_code` VALUES (500, '布基纳法索', 'zh', '226');
INSERT INTO `area_code` VALUES (501, '布隆迪', 'zh', '257');
INSERT INTO `area_code` VALUES (502, '柬埔寨', 'zh', '855');
INSERT INTO `area_code` VALUES (503, '喀麦隆', 'zh', '237');
INSERT INTO `area_code` VALUES (504, '加拿大', 'zh', '1');
INSERT INTO `area_code` VALUES (505, '佛得角', 'zh', '238');
INSERT INTO `area_code` VALUES (506, '开曼群岛', 'zh', '1345');
INSERT INTO `area_code` VALUES (507, '中非共和国	', 'zh', '236');
INSERT INTO `area_code` VALUES (508, '乍得', 'zh', '235');
INSERT INTO `area_code` VALUES (509, '智利', 'zh', '56');
INSERT INTO `area_code` VALUES (510, '中国', 'zh', '86');
INSERT INTO `area_code` VALUES (511, '哥伦比亚', 'zh', '57');
INSERT INTO `area_code` VALUES (512, '科摩罗', 'zh', '269');
INSERT INTO `area_code` VALUES (513, '库克群岛', 'zh', '682');
INSERT INTO `area_code` VALUES (514, '哥斯达黎加', 'zh', '506');
INSERT INTO `area_code` VALUES (515, '克罗地亚', 'zh', '385');
INSERT INTO `area_code` VALUES (516, '古巴', 'zh', '53');
INSERT INTO `area_code` VALUES (517, '库拉索', 'zh', '599');
INSERT INTO `area_code` VALUES (518, '塞浦路斯', 'zh', '357');
INSERT INTO `area_code` VALUES (519, '捷克共和国', 'zh', '420');
INSERT INTO `area_code` VALUES (520, '刚果民主共和国', 'zh', '243');
INSERT INTO `area_code` VALUES (521, '丹麦', 'zh', '45');
INSERT INTO `area_code` VALUES (522, '迪戈加西亚岛', 'zh', '246');
INSERT INTO `area_code` VALUES (523, '吉布提', 'zh', '253');
INSERT INTO `area_code` VALUES (524, '多米尼克', 'zh', '1767');
INSERT INTO `area_code` VALUES (525, '多米尼加', 'zh', '1809');
INSERT INTO `area_code` VALUES (526, '东帝汶', 'zh', '670');
INSERT INTO `area_code` VALUES (527, '厄瓜多尔', 'zh', '593');
INSERT INTO `area_code` VALUES (528, '埃及', 'zh', '20');
INSERT INTO `area_code` VALUES (529, '萨尔瓦多', 'zh', '503');
INSERT INTO `area_code` VALUES (530, '赤道几内亚', 'zh', '240');
INSERT INTO `area_code` VALUES (531, '厄立特里亚', 'zh', '291');
INSERT INTO `area_code` VALUES (532, '爱沙尼亚', 'zh', '372');
INSERT INTO `area_code` VALUES (533, '埃塞俄比亚', 'zh', '251');
INSERT INTO `area_code` VALUES (534, '福克兰群岛', 'zh', '500');
INSERT INTO `area_code` VALUES (535, '法罗群岛', 'zh', '298');
INSERT INTO `area_code` VALUES (536, '斐济', 'zh', '679');
INSERT INTO `area_code` VALUES (537, '芬兰', 'zh', '358');
INSERT INTO `area_code` VALUES (538, '法国', 'zh', '33');
INSERT INTO `area_code` VALUES (539, '法属圭亚那', 'zh', '594');
INSERT INTO `area_code` VALUES (540, '法属波利尼西亚', 'zh', '689');
INSERT INTO `area_code` VALUES (541, '加蓬', 'zh', '241');
INSERT INTO `area_code` VALUES (542, '冈比亚', 'zh', '220');
INSERT INTO `area_code` VALUES (543, '格鲁吉亚', 'zh', '995');
INSERT INTO `area_code` VALUES (544, '德国', 'zh', '49');
INSERT INTO `area_code` VALUES (545, '加纳', 'zh', '233');
INSERT INTO `area_code` VALUES (546, '直布罗陀', 'zh', '350');
INSERT INTO `area_code` VALUES (547, '希腊', 'zh', '30');
INSERT INTO `area_code` VALUES (548, '格陵兰岛', 'zh', '299');
INSERT INTO `area_code` VALUES (549, '格林纳达', 'zh', '1473');
INSERT INTO `area_code` VALUES (550, '瓜德罗普岛', 'zh', '590');
INSERT INTO `area_code` VALUES (551, '关岛', 'zh', '1671');
INSERT INTO `area_code` VALUES (552, '危地马拉', 'zh', '502');
INSERT INTO `area_code` VALUES (553, '巴布亚新几内亚', 'zh', '224');
INSERT INTO `area_code` VALUES (554, '几内亚比绍共和国', 'zh', '245');
INSERT INTO `area_code` VALUES (555, '圭亚那', 'zh', '592');
INSERT INTO `area_code` VALUES (556, '海地', 'zh', '509');
INSERT INTO `area_code` VALUES (557, '洪都拉斯', 'zh', '504');
INSERT INTO `area_code` VALUES (558, '中国香港', 'zh', '852');
INSERT INTO `area_code` VALUES (559, '匈牙利', 'zh', '36');
INSERT INTO `area_code` VALUES (560, '冰岛', 'zh', '354');
INSERT INTO `area_code` VALUES (561, '印度', 'zh', '91');
INSERT INTO `area_code` VALUES (562, '印度尼西亚', 'zh', '62');
INSERT INTO `area_code` VALUES (563, '伊朗', 'zh', '98');
INSERT INTO `area_code` VALUES (564, '伊拉克', 'zh', '964');
INSERT INTO `area_code` VALUES (565, '爱尔兰', 'zh', '353');
INSERT INTO `area_code` VALUES (566, '以色列', 'zh', '972');
INSERT INTO `area_code` VALUES (567, '意大利', 'zh', '39');
INSERT INTO `area_code` VALUES (568, '科特迪瓦', 'zh', '225');
INSERT INTO `area_code` VALUES (569, '牙买加', 'zh', '1876');
INSERT INTO `area_code` VALUES (570, '日本', 'zh', '81');
INSERT INTO `area_code` VALUES (571, '约旦', 'zh', '962');
INSERT INTO `area_code` VALUES (572, '哈萨克斯坦', 'zh', '7');
INSERT INTO `area_code` VALUES (573, '肯尼亚', 'zh', '254');
INSERT INTO `area_code` VALUES (574, '基里巴斯', 'zh', '686');
INSERT INTO `area_code` VALUES (575, '朝鲜(民主人民共和国)', 'zh', '850');
INSERT INTO `area_code` VALUES (576, '科索沃', 'zh', '383');
INSERT INTO `area_code` VALUES (577, '科威特', 'zh', '965');
INSERT INTO `area_code` VALUES (578, '吉尔吉斯', 'zh', '996');
INSERT INTO `area_code` VALUES (579, '老挝', 'zh', '856');
INSERT INTO `area_code` VALUES (580, '拉脱维亚', 'zh', '371');
INSERT INTO `area_code` VALUES (581, '黎巴嫩', 'zh', '961');
INSERT INTO `area_code` VALUES (582, '莱索托', 'zh', '266');
INSERT INTO `area_code` VALUES (583, '利比里亚', 'zh', '231');
INSERT INTO `area_code` VALUES (584, '利比亚', 'zh', '218');
INSERT INTO `area_code` VALUES (585, '列支敦士登', 'zh', '423');
INSERT INTO `area_code` VALUES (586, '立陶宛', 'zh', '370');
INSERT INTO `area_code` VALUES (587, '卢森堡', 'zh', '352');
INSERT INTO `area_code` VALUES (588, '中国澳门', 'zh', '853');
INSERT INTO `area_code` VALUES (589, '马其顿共和国', 'zh', '389');
INSERT INTO `area_code` VALUES (590, '马达加斯加', 'zh', '261');
INSERT INTO `area_code` VALUES (591, '马拉维', 'zh', '265');
INSERT INTO `area_code` VALUES (592, '马来西亚', 'zh', '60');
INSERT INTO `area_code` VALUES (593, '马尔代夫', 'zh', '960');
INSERT INTO `area_code` VALUES (594, '马里', 'zh', '223');
INSERT INTO `area_code` VALUES (595, '马耳他', 'zh', '356');
INSERT INTO `area_code` VALUES (596, '马绍尔群岛(共和国)', 'zh', '692');
INSERT INTO `area_code` VALUES (597, '马提尼克岛', 'zh', '596');
INSERT INTO `area_code` VALUES (598, '毛里塔尼亚', 'zh', '222');
INSERT INTO `area_code` VALUES (599, '毛里求斯', 'zh', '230');
INSERT INTO `area_code` VALUES (600, '马约特', 'zh', '262');
INSERT INTO `area_code` VALUES (601, '墨西哥', 'zh', '52');
INSERT INTO `area_code` VALUES (602, '密克罗尼西亚', 'zh', '691');
INSERT INTO `area_code` VALUES (603, '摩尔多瓦', 'zh', '373');
INSERT INTO `area_code` VALUES (604, '摩纳哥', 'zh', '377');
INSERT INTO `area_code` VALUES (605, '蒙古', 'zh', '976');
INSERT INTO `area_code` VALUES (606, '黑山共和国', 'zh', '382');
INSERT INTO `area_code` VALUES (607, '蒙特塞拉特岛', 'zh', '1664');
INSERT INTO `area_code` VALUES (608, '摩洛哥', 'zh', '212');
INSERT INTO `area_code` VALUES (609, '莫桑比克', 'zh', '258');
INSERT INTO `area_code` VALUES (610, '缅甸', 'zh', '95');
INSERT INTO `area_code` VALUES (611, '纳米比亚', 'zh', '264');
INSERT INTO `area_code` VALUES (612, '瑙鲁', 'zh', '674');
INSERT INTO `area_code` VALUES (613, '尼泊尔', 'zh', '977');
INSERT INTO `area_code` VALUES (614, '荷兰', 'zh', '31');
INSERT INTO `area_code` VALUES (615, '新喀里多尼亚', 'zh', '687');
INSERT INTO `area_code` VALUES (616, '新西兰', 'zh', '64');
INSERT INTO `area_code` VALUES (617, '尼加拉瓜', 'zh', '505');
INSERT INTO `area_code` VALUES (618, '尼日尔', 'zh', '227');
INSERT INTO `area_code` VALUES (619, '尼日利亚', 'zh', '234');
INSERT INTO `area_code` VALUES (620, '纽埃', 'zh', '683');
INSERT INTO `area_code` VALUES (621, '北马里亚纳群岛(联邦)', 'zh', '1670');
INSERT INTO `area_code` VALUES (622, '挪威', 'zh', '47');
INSERT INTO `area_code` VALUES (623, '阿曼', 'zh', '968');
INSERT INTO `area_code` VALUES (624, '巴基斯坦', 'zh', '92');
INSERT INTO `area_code` VALUES (625, '帕劳', 'zh', '680');
INSERT INTO `area_code` VALUES (626, '巴勒斯坦', 'zh', '970');
INSERT INTO `area_code` VALUES (627, '巴拿马', 'zh', '507');
INSERT INTO `area_code` VALUES (628, '巴布亚新几内亚', 'zh', '675');
INSERT INTO `area_code` VALUES (629, '巴拉圭', 'zh', '595');
INSERT INTO `area_code` VALUES (630, '秘鲁', 'zh', '51');
INSERT INTO `area_code` VALUES (631, '菲律宾', 'zh', '63');
INSERT INTO `area_code` VALUES (632, '波兰', 'zh', '48');
INSERT INTO `area_code` VALUES (633, '葡萄牙', 'zh', '351');
INSERT INTO `area_code` VALUES (634, '波多黎各', 'zh', '1787');
INSERT INTO `area_code` VALUES (635, '卡塔尔', 'zh', '974');
INSERT INTO `area_code` VALUES (636, '刚果', 'zh', '242');
INSERT INTO `area_code` VALUES (637, '留尼旺岛', 'zh', '262');
INSERT INTO `area_code` VALUES (638, '罗马尼亚', 'zh', '40');
INSERT INTO `area_code` VALUES (639, '俄罗斯', 'zh', '7');
INSERT INTO `area_code` VALUES (640, '卢旺达', 'zh', '250');
INSERT INTO `area_code` VALUES (641, '圣基茨和尼维斯', 'zh', '1869');
INSERT INTO `area_code` VALUES (642, '圣卢西亚', 'zh', '1758');
INSERT INTO `area_code` VALUES (643, '圣皮埃尔和密克隆', 'zh', '508');
INSERT INTO `area_code` VALUES (644, '圣文森特和格林纳丁斯', 'zh', '1784');
INSERT INTO `area_code` VALUES (645, '萨摩亚群岛', 'zh', '685');
INSERT INTO `area_code` VALUES (646, '圣马力诺共和国', 'zh', '378');
INSERT INTO `area_code` VALUES (647, '圣多美和普林西比', 'zh', '239');
INSERT INTO `area_code` VALUES (648, '沙特阿拉伯', 'zh', '966');
INSERT INTO `area_code` VALUES (649, '塞内加尔', 'zh', '221');
INSERT INTO `area_code` VALUES (650, '塞尔维亚', 'zh', '381');
INSERT INTO `area_code` VALUES (651, '塞舌尔', 'zh', '248');
INSERT INTO `area_code` VALUES (652, '塞拉利昂', 'zh', '232');
INSERT INTO `area_code` VALUES (653, '新加坡', 'zh', '65');
INSERT INTO `area_code` VALUES (654, '圣马丁(荷兰）', 'zh', '1721');
INSERT INTO `area_code` VALUES (655, '斯洛伐克', 'zh', '421');
INSERT INTO `area_code` VALUES (656, '斯洛文尼亚', 'zh', '386');
INSERT INTO `area_code` VALUES (657, '所罗门群岛', 'zh', '677');
INSERT INTO `area_code` VALUES (658, '索马里', 'zh', '252');
INSERT INTO `area_code` VALUES (659, '南非', 'zh', '27');
INSERT INTO `area_code` VALUES (660, '韩国', 'zh', '82');
INSERT INTO `area_code` VALUES (661, '南苏丹', 'zh', '211');
INSERT INTO `area_code` VALUES (662, '西班牙', 'zh', '34');
INSERT INTO `area_code` VALUES (663, '斯里兰卡', 'zh', '94');
INSERT INTO `area_code` VALUES (664, '苏丹', 'zh', '249');
INSERT INTO `area_code` VALUES (665, '苏里南', 'zh', '597');
INSERT INTO `area_code` VALUES (666, '斯威士兰', 'zh', '268');
INSERT INTO `area_code` VALUES (667, '瑞典', 'zh', '46');
INSERT INTO `area_code` VALUES (668, '瑞士', 'zh', '41');
INSERT INTO `area_code` VALUES (669, '叙利亚', 'zh', '963');
INSERT INTO `area_code` VALUES (670, '中国台湾', 'zh', '886');
INSERT INTO `area_code` VALUES (671, '塔吉克斯坦', 'zh', '992');
INSERT INTO `area_code` VALUES (672, '坦桑尼亚', 'zh', '255');
INSERT INTO `area_code` VALUES (673, '泰国', 'zh', '66');
INSERT INTO `area_code` VALUES (674, '多哥', 'zh', '228');
INSERT INTO `area_code` VALUES (675, '托克劳群岛', 'zh', '690');
INSERT INTO `area_code` VALUES (676, '汤加', 'zh', '676');
INSERT INTO `area_code` VALUES (677, '特立尼达和多巴哥', 'zh', '1868');
INSERT INTO `area_code` VALUES (678, '突尼斯', 'zh', '216');
INSERT INTO `area_code` VALUES (679, '土耳其', 'zh', '90');
INSERT INTO `area_code` VALUES (680, '土库曼斯坦', 'zh', '993');
INSERT INTO `area_code` VALUES (681, '特克斯和凯科斯群岛', 'zh', '1649');
INSERT INTO `area_code` VALUES (682, '图瓦卢', 'zh', '688');
INSERT INTO `area_code` VALUES (683, '乌干达', 'zh', '256');
INSERT INTO `area_code` VALUES (684, '乌克兰', 'zh', '380');
INSERT INTO `area_code` VALUES (685, '阿拉伯联合酋长国', 'zh', '971');
INSERT INTO `area_code` VALUES (686, '英国', 'zh', '44');
INSERT INTO `area_code` VALUES (687, '美国', 'zh', '1');
INSERT INTO `area_code` VALUES (688, '美国维尔京群岛', 'zh', '1340');
INSERT INTO `area_code` VALUES (689, '乌拉圭', 'zh', '598');
INSERT INTO `area_code` VALUES (690, '乌兹别克斯坦', 'zh', '998');
INSERT INTO `area_code` VALUES (691, '瓦努阿图', 'zh', '678');
INSERT INTO `area_code` VALUES (692, '梵蒂冈城国', 'zh', '379');
INSERT INTO `area_code` VALUES (693, '委内瑞拉', 'zh', '58');
INSERT INTO `area_code` VALUES (694, '越南', 'zh', '84');
INSERT INTO `area_code` VALUES (695, '维尔京群岛 英国', 'zh', '1284');
INSERT INTO `area_code` VALUES (696, '瓦利斯和富图纳群岛', 'zh', '681');
INSERT INTO `area_code` VALUES (697, '也门', 'zh', '967');
INSERT INTO `area_code` VALUES (698, '赞比亚', 'zh', '260');
INSERT INTO `area_code` VALUES (699, '津巴布韦', 'zh', '263');
INSERT INTO `area_code` VALUES (700, 'Afghanistan', 'vnm', '93');
INSERT INTO `area_code` VALUES (701, 'Albania', 'vnm', '355');
INSERT INTO `area_code` VALUES (702, 'Algeria', 'vnm', '213');
INSERT INTO `area_code` VALUES (703, 'American Samoa', 'vnm', '1684');
INSERT INTO `area_code` VALUES (704, 'Cộng hòa Andorra', 'vnm', '376');
INSERT INTO `area_code` VALUES (705, 'Angola', 'vnm', '244');
INSERT INTO `area_code` VALUES (706, 'Anguilla', 'vnm', '1264');
INSERT INTO `area_code` VALUES (707, 'Antigua và Barbuda', 'vnm', '1268');
INSERT INTO `area_code` VALUES (708, 'Argentina', 'vnm', '54');
INSERT INTO `area_code` VALUES (709, 'Armenia', 'vnm', '374');
INSERT INTO `area_code` VALUES (710, 'Aruba', 'vnm', '297');
INSERT INTO `area_code` VALUES (711, 'Úc', 'vnm', '61');
INSERT INTO `area_code` VALUES (712, 'Áo', 'vnm', '43');
INSERT INTO `area_code` VALUES (713, 'Cộng hòa Azerbaijan', 'vnm', '994');
INSERT INTO `area_code` VALUES (714, 'Bahamas', 'vnm', '1242');
INSERT INTO `area_code` VALUES (715, 'Bahrain', 'vnm', '973');
INSERT INTO `area_code` VALUES (716, 'Bangladesh', 'vnm', '880');
INSERT INTO `area_code` VALUES (717, 'Barbados', 'vnm', '1246');
INSERT INTO `area_code` VALUES (718, 'Belarus', 'vnm', '375');
INSERT INTO `area_code` VALUES (719, 'Bỉ', 'vnm', '32');
INSERT INTO `area_code` VALUES (720, 'Belize', 'vnm', '501');
INSERT INTO `area_code` VALUES (721, 'Cộng hòa Benin', 'vnm', '229');
INSERT INTO `area_code` VALUES (722, 'Quần đảo Bermuda', 'vnm', '1441');
INSERT INTO `area_code` VALUES (723, 'Bhutan', 'vnm', '975');
INSERT INTO `area_code` VALUES (724, 'Bolivia', 'vnm', '591');
INSERT INTO `area_code` VALUES (725, 'Bonaire, Sint Eustatius và Saba', 'vnm', '599');
INSERT INTO `area_code` VALUES (726, 'Bosnia và Herzegovina', 'vnm', '387');
INSERT INTO `area_code` VALUES (727, 'Botswana', 'vnm', '267');
INSERT INTO `area_code` VALUES (728, 'Brazil', 'vnm', '55');
INSERT INTO `area_code` VALUES (729, 'Brunei', 'vnm', '673');
INSERT INTO `area_code` VALUES (730, 'Bungari', 'vnm', '359');
INSERT INTO `area_code` VALUES (731, 'Burkina Faso', 'vnm', '226');
INSERT INTO `area_code` VALUES (732, 'Burundi', 'vnm', '257');
INSERT INTO `area_code` VALUES (733, 'Campuchia', 'vnm', '855');
INSERT INTO `area_code` VALUES (734, 'Cameroon', 'vnm', '237');
INSERT INTO `area_code` VALUES (735, 'Canada', 'vnm', '1');
INSERT INTO `area_code` VALUES (736, 'Cape Verde', 'vnm', '238');
INSERT INTO `area_code` VALUES (737, 'Quần đảo Cayman', 'vnm', '1345');
INSERT INTO `area_code` VALUES (738, 'Cộng hòa Trung Phi', 'vnm', '236');
INSERT INTO `area_code` VALUES (739, 'Chad', 'vnm', '235');
INSERT INTO `area_code` VALUES (740, 'Chile', 'vnm', '56');
INSERT INTO `area_code` VALUES (741, 'Trung Quốc', 'vnm', '86');
INSERT INTO `area_code` VALUES (742, 'Colombia', 'vnm', '57');
INSERT INTO `area_code` VALUES (743, 'Comoros', 'vnm', '269');
INSERT INTO `area_code` VALUES (744, 'Quần đảo Cook', 'vnm', '682');
INSERT INTO `area_code` VALUES (745, 'Costa Rica', 'vnm', '506');
INSERT INTO `area_code` VALUES (746, 'Croatia', 'vnm', '385');
INSERT INTO `area_code` VALUES (747, 'Cuba', 'vnm', '53');
INSERT INTO `area_code` VALUES (748, 'Curaçao', 'vnm', '599');
INSERT INTO `area_code` VALUES (749, 'Síp', 'vnm', '357');
INSERT INTO `area_code` VALUES (750, 'Cộng hòa Séc', 'vnm', '420');
INSERT INTO `area_code` VALUES (751, 'Cộng hòa Dân chủ Congo', 'vnm', '243');
INSERT INTO `area_code` VALUES (752, 'Đan Mạch', 'vnm', '45');
INSERT INTO `area_code` VALUES (753, 'Đảo Digo Garcia', 'vnm', '246');
INSERT INTO `area_code` VALUES (754, 'Djibouti', 'vnm', '253');
INSERT INTO `area_code` VALUES (755, 'Dominic', 'vnm', '1767');
INSERT INTO `area_code` VALUES (756, 'Dominica', 'vnm', '1809');
INSERT INTO `area_code` VALUES (757, 'Đông Timor', 'vnm', '670');
INSERT INTO `area_code` VALUES (758, 'Ecuador', 'vnm', '593');
INSERT INTO `area_code` VALUES (759, 'Ai Cập', 'vnm', '20');
INSERT INTO `area_code` VALUES (760, 'El Salvador', 'vnm', '503');
INSERT INTO `area_code` VALUES (761, 'Guinea Xích đạo', 'vnm', '240');
INSERT INTO `area_code` VALUES (762, 'Eritrea', 'vnm', '291');
INSERT INTO `area_code` VALUES (763, 'Estonia', 'vnm', '372');
INSERT INTO `area_code` VALUES (764, 'Ethiopia', 'vnm', '251');
INSERT INTO `area_code` VALUES (765, 'Quần đảo Falkland', 'vnm', '500');
INSERT INTO `area_code` VALUES (766, 'Quần đảo Faroe', 'vnm', '298');
INSERT INTO `area_code` VALUES (767, 'Fiji', 'vnm', '679');
INSERT INTO `area_code` VALUES (768, 'Phần Lan', 'vnm', '358');
INSERT INTO `area_code` VALUES (769, 'Pháp', 'vnm', '33');
INSERT INTO `area_code` VALUES (770, 'Guiana thuộc Pháp', 'vnm', '594');
INSERT INTO `area_code` VALUES (771, 'Polynesia thuộc Pháp', 'vnm', '689');
INSERT INTO `area_code` VALUES (772, 'Gabon', 'vnm', '241');
INSERT INTO `area_code` VALUES (773, 'Gambia', 'vnm', '220');
INSERT INTO `area_code` VALUES (774, 'Georgia', 'vnm', '995');
INSERT INTO `area_code` VALUES (775, 'Đức', 'vnm', '49');
INSERT INTO `area_code` VALUES (776, 'Ghana', 'vnm', '233');
INSERT INTO `area_code` VALUES (777, 'Gibraltar', 'vnm', '350');
INSERT INTO `area_code` VALUES (778, 'Hy Lạp', 'vnm', '30');
INSERT INTO `area_code` VALUES (779, 'Greenland', 'vnm', '299');
INSERT INTO `area_code` VALUES (780, 'Grenada', 'vnm', '1473');
INSERT INTO `area_code` VALUES (781, 'Guadeloupe', 'vnm', '590');
INSERT INTO `area_code` VALUES (782, 'Guam', 'vnm', '1671');
INSERT INTO `area_code` VALUES (783, 'Guatemala', 'vnm', '502');
INSERT INTO `area_code` VALUES (784, 'Papua New Guinea', 'vnm', '224');
INSERT INTO `area_code` VALUES (785, 'Cộng hòa Guinea-Bissau', 'vnm', '245');
INSERT INTO `area_code` VALUES (786, 'Guyana', 'vnm', '592');
INSERT INTO `area_code` VALUES (787, 'Haiti', 'vnm', '509');
INSERT INTO `area_code` VALUES (788, 'Honduras', 'vnm', '504');
INSERT INTO `area_code` VALUES (789, 'Hồng Kông, Trung Quốc', 'vnm', '852');
INSERT INTO `area_code` VALUES (790, 'Hungary', 'vnm', '36');
INSERT INTO `area_code` VALUES (791, 'Iceland', 'vnm', '354');
INSERT INTO `area_code` VALUES (792, 'Ấn Độ', 'vnm', '91');
INSERT INTO `area_code` VALUES (793, 'Indonesia', 'vnm', '62');
INSERT INTO `area_code` VALUES (794, 'Iran', 'vnm', '98');
INSERT INTO `area_code` VALUES (795, 'Iraq', 'vnm', '964');
INSERT INTO `area_code` VALUES (796, 'Ireland', 'vnm', '353');
INSERT INTO `area_code` VALUES (797, 'Israel', 'vnm', '972');
INSERT INTO `area_code` VALUES (798, 'Ý', 'vnm', '39');
INSERT INTO `area_code` VALUES (799, 'Côte d\'Ivoire', 'vnm', '225');
INSERT INTO `area_code` VALUES (800, 'Jamaica', 'vnm', '1876');
INSERT INTO `area_code` VALUES (801, 'Nhật Bản', 'vnm', '81');
INSERT INTO `area_code` VALUES (802, 'Jordan', 'vnm', '962');
INSERT INTO `area_code` VALUES (803, 'Kazakhstan', 'vnm', '7');
INSERT INTO `area_code` VALUES (804, 'Kenya', 'vnm', '254');
INSERT INTO `area_code` VALUES (805, 'Kiribati', 'vnm', '686');
INSERT INTO `area_code` VALUES (806, 'Bắc Triều Tiên (Cộng hòa Dân chủ Nhân dân)', 'vnm', '850');
INSERT INTO `area_code` VALUES (807, 'Kosovo', 'vnm', '383');
INSERT INTO `area_code` VALUES (808, 'Kuwait', 'vnm', '965');
INSERT INTO `area_code` VALUES (809, 'Kyrgyzstan', 'vnm', '996');
INSERT INTO `area_code` VALUES (810, 'Lào', 'vnm', '856');
INSERT INTO `area_code` VALUES (811, 'Latvia', 'vnm', '371');
INSERT INTO `area_code` VALUES (812, 'Lebanon', 'vnm', '961');
INSERT INTO `area_code` VALUES (813, 'Lesotho', 'vnm', '266');
INSERT INTO `area_code` VALUES (814, 'Liberia', 'vnm', '231');
INSERT INTO `area_code` VALUES (815, 'Libya', 'vnm', '218');
INSERT INTO `area_code` VALUES (816, 'Liechtenstein', 'vnm', '423');
INSERT INTO `area_code` VALUES (817, 'Lithuania', 'vnm', '370');
INSERT INTO `area_code` VALUES (818, 'Luxembourg', 'vnm', '352');
INSERT INTO `area_code` VALUES (819, 'Macao Trung Quốc', 'vnm', '853');
INSERT INTO `area_code` VALUES (820, 'Cộng hòa Macedonia', 'vnm', '389');
INSERT INTO `area_code` VALUES (821, 'Madagascar', 'vnm', '261');
INSERT INTO `area_code` VALUES (822, 'Malawi', 'vnm', '265');
INSERT INTO `area_code` VALUES (823, 'Malaysia', 'vnm', '60');
INSERT INTO `area_code` VALUES (824, 'Maldives', 'vnm', '960');
INSERT INTO `area_code` VALUES (825, 'Mali', 'vnm', '223');
INSERT INTO `area_code` VALUES (826, 'Malta', 'vnm', '356');
INSERT INTO `area_code` VALUES (827, 'Quần đảo Marshall (Cộng hòa)', 'vnm', '692');
INSERT INTO `area_code` VALUES (828, 'Martinique', 'vnm', '596');
INSERT INTO `area_code` VALUES (829, 'Mauritania', 'vnm', '222');
INSERT INTO `area_code` VALUES (830, 'Mauritius', 'vnm', '230');
INSERT INTO `area_code` VALUES (831, 'Mayotte', 'vnm', '262');
INSERT INTO `area_code` VALUES (832, 'Mexico', 'vnm', '52');
INSERT INTO `area_code` VALUES (833, 'Micronesia', 'vnm', '691');
INSERT INTO `area_code` VALUES (834, 'Moldova', 'vnm', '373');
INSERT INTO `area_code` VALUES (835, 'Monaco', 'vnm', '377');
INSERT INTO `area_code` VALUES (836, 'Mông Cổ', 'vnm', '976');
INSERT INTO `area_code` VALUES (837, 'Montenegro', 'vnm', '382');
INSERT INTO `area_code` VALUES (838, 'Montserrat', 'vnm', '1664');
INSERT INTO `area_code` VALUES (839, 'Maroc', 'vnm', '212');
INSERT INTO `area_code` VALUES (840, 'Mozambique', 'vnm', '258');
INSERT INTO `area_code` VALUES (841, 'Myanmar', 'vnm', '95');
INSERT INTO `area_code` VALUES (842, 'Namibia', 'vnm', '264');
INSERT INTO `area_code` VALUES (843, 'Nauru', 'vnm', '674');
INSERT INTO `area_code` VALUES (844, 'Nepal', 'vnm', '977');
INSERT INTO `area_code` VALUES (845, 'Hà Lan', 'vnm', '31');
INSERT INTO `area_code` VALUES (846, 'New Caledonia', 'vnm', '687');
INSERT INTO `area_code` VALUES (847, 'New Zealand', 'vnm', '64');
INSERT INTO `area_code` VALUES (848, 'Nicaragua', 'vnm', '505');
INSERT INTO `area_code` VALUES (849, 'Niger', 'vnm', '227');
INSERT INTO `area_code` VALUES (850, 'Nigeria', 'vnm', '234');
INSERT INTO `area_code` VALUES (851, 'Niue', 'vnm', '683');
INSERT INTO `area_code` VALUES (852, 'Quần đảo Bắc Mariana (Liên bang)', 'vnm', '1670');
INSERT INTO `area_code` VALUES (853, 'Na Uy', 'vnm', '47');
INSERT INTO `area_code` VALUES (854, 'Aman', 'vnm', '968');
INSERT INTO `area_code` VALUES (855, 'Pakistan', 'vnm', '92');
INSERT INTO `area_code` VALUES (856, 'Palau', 'vnm', '680');
INSERT INTO `area_code` VALUES (857, 'Palestine', 'vnm', '970');
INSERT INTO `area_code` VALUES (858, 'Panama', 'vnm', '507');
INSERT INTO `area_code` VALUES (859, 'Papua New Guinea', 'vnm', '675');
INSERT INTO `area_code` VALUES (860, 'Paraguay', 'vnm', '595');
INSERT INTO `area_code` VALUES (861, 'Peru', 'vnm', '51');
INSERT INTO `area_code` VALUES (862, 'Philippines', 'vnm', '63');
INSERT INTO `area_code` VALUES (863, 'Ba Lan', 'vnm', '48');
INSERT INTO `area_code` VALUES (864, 'Bồ Đào Nha', 'vnm', '351');
INSERT INTO `area_code` VALUES (865, 'Puerto Rico', 'vnm', '1787');
INSERT INTO `area_code` VALUES (866, 'Qatar', 'vnm', '974');
INSERT INTO `area_code` VALUES (867, 'Congo', 'vnm', '242');
INSERT INTO `area_code` VALUES (868, 'Đảo Reunion', 'vnm', '262');
INSERT INTO `area_code` VALUES (869, 'Romania', 'vnm', '40');
INSERT INTO `area_code` VALUES (870, 'Nga', 'vnm', '7');
INSERT INTO `area_code` VALUES (871, 'Rwanda', 'vnm', '250');
INSERT INTO `area_code` VALUES (872, 'Saint Kitts và Nevis', 'vnm', '1869');
INSERT INTO `area_code` VALUES (873, 'Saint Lucia', 'vnm', '1758');
INSERT INTO `area_code` VALUES (874, 'Saint Pierre và Miquelon', 'vnm', '508');
INSERT INTO `area_code` VALUES (875, 'Saint Vincent and the Grenadines', 'vnm', '1784');
INSERT INTO `area_code` VALUES (876, 'Quần đảo Samoa', 'vnm', '685');
INSERT INTO `area_code` VALUES (877, 'Cộng hòa San Marino', 'vnm', '378');
INSERT INTO `area_code` VALUES (878, 'Sao Tome và Principe', 'vnm', '239');
INSERT INTO `area_code` VALUES (879, 'Ả Rập Xê Út', 'vnm', '966');
INSERT INTO `area_code` VALUES (880, 'Senegal', 'vnm', '221');
INSERT INTO `area_code` VALUES (881, 'Serbia', 'vnm', '381');
INSERT INTO `area_code` VALUES (882, 'Seychelles', 'vnm', '248');
INSERT INTO `area_code` VALUES (883, 'Sierra Leone', 'vnm', '232');
INSERT INTO `area_code` VALUES (884, 'Singapore', 'vnm', '65');
INSERT INTO `area_code` VALUES (885, 'Saint Martin (Hà Lan)', 'vnm', '1721');
INSERT INTO `area_code` VALUES (886, 'Slovakia', 'vnm', '421');
INSERT INTO `area_code` VALUES (887, 'Slovenia', 'vnm', '386');
INSERT INTO `area_code` VALUES (888, 'Quần đảo Solomon', 'vnm', '677');
INSERT INTO `area_code` VALUES (889, 'Tiếng Somali', 'vnm', '252');
INSERT INTO `area_code` VALUES (890, 'Nam Phi', 'vnm', '27');
INSERT INTO `area_code` VALUES (891, 'Hàn Quốc', 'vnm', '82');
INSERT INTO `area_code` VALUES (892, 'Nam Sudan', 'vnm', '211');
INSERT INTO `area_code` VALUES (893, 'Tây Ban Nha', 'vnm', '34');
INSERT INTO `area_code` VALUES (894, 'Sri Lanka', 'vnm', '94');
INSERT INTO `area_code` VALUES (895, 'Sudan', 'vnm', '249');
INSERT INTO `area_code` VALUES (896, 'Suriname', 'vnm', '597');
INSERT INTO `area_code` VALUES (897, 'Swaziland', 'vnm', '268');
INSERT INTO `area_code` VALUES (898, 'Thụy Điển', 'vnm', '46');
INSERT INTO `area_code` VALUES (899, 'Thụy Sĩ', 'vnm', '41');
INSERT INTO `area_code` VALUES (900, 'Syria', 'vnm', '963');
INSERT INTO `area_code` VALUES (901, 'Đài Loan Trung Quốc', 'vnm', '886');
INSERT INTO `area_code` VALUES (902, 'Tajikistan', 'vnm', '992');
INSERT INTO `area_code` VALUES (903, 'Tanzania', 'vnm', '255');
INSERT INTO `area_code` VALUES (904, 'Thái Lan', 'vnm', '66');
INSERT INTO `area_code` VALUES (905, 'Togo', 'vnm', '228');
INSERT INTO `area_code` VALUES (906, 'Quần đảo Tokelau', 'vnm', '690');
INSERT INTO `area_code` VALUES (907, 'Tonga', 'vnm', '676');
INSERT INTO `area_code` VALUES (908, 'Trinidad và Tobago', 'vnm', '1868');
INSERT INTO `area_code` VALUES (909, 'Tunisia', 'vnm', '216');
INSERT INTO `area_code` VALUES (910, 'Thổ Nhĩ Kỳ', 'vnm', '90');
INSERT INTO `area_code` VALUES (911, 'Turkmenistan', 'vnm', '993');
INSERT INTO `area_code` VALUES (912, 'Quần đảo Turks và Caicos', 'vnm', '1649');
INSERT INTO `area_code` VALUES (913, 'Tuvalu', 'vnm', '688');
INSERT INTO `area_code` VALUES (914, 'Uganda', 'vnm', '256');
INSERT INTO `area_code` VALUES (915, 'Ukraina', 'vnm', '380');
INSERT INTO `area_code` VALUES (916, 'Các Tiểu vương quốc Ả Rập Thống nhất', 'vnm', '971');
INSERT INTO `area_code` VALUES (917, 'Vương quốc Anh', 'vnm', '44');
INSERT INTO `area_code` VALUES (918, 'Hoa Kỳ', 'vnm', '1');
INSERT INTO `area_code` VALUES (919, 'Quần đảo Virgin thuộc Hoa Kỳ', 'vnm', '1340');
INSERT INTO `area_code` VALUES (920, 'Uruguay', 'vnm', '598');
INSERT INTO `area_code` VALUES (921, 'Uzbekistan', 'vnm', '998');
INSERT INTO `area_code` VALUES (922, 'Vanuatu', 'vnm', '678');
INSERT INTO `area_code` VALUES (923, 'Nhà nước Thành phố Vatican', 'vnm', '379');
INSERT INTO `area_code` VALUES (924, 'Venezuela', 'vnm', '58');
INSERT INTO `area_code` VALUES (925, 'Việt Nam', 'vnm', '84');
INSERT INTO `area_code` VALUES (926, 'Quần đảo Virgin thuộc Vương quốc Anh', 'vnm', '1284');
INSERT INTO `area_code` VALUES (927, 'Quần đảo Wallis và Futuna', 'vnm', '681');
INSERT INTO `area_code` VALUES (928, 'Yemen', 'vnm', '967');
INSERT INTO `area_code` VALUES (929, 'Zambia', 'vnm', '260');
INSERT INTO `area_code` VALUES (930, 'Zimbabwe', 'vnm', '263');
INSERT INTO `area_code` VALUES (931, '231', 'th', '11');
INSERT INTO `area_code` VALUES (932, '阿富汗', 'hk', '93');
INSERT INTO `area_code` VALUES (933, '阿爾巴尼亞', 'hk', '355');
INSERT INTO `area_code` VALUES (934, '阿爾及利亞', 'hk', '213');
INSERT INTO `area_code` VALUES (935, '美屬薩摩亞', 'hk', '1684');
INSERT INTO `area_code` VALUES (936, '安道爾共和國', 'hk', '376');
INSERT INTO `area_code` VALUES (937, '安哥拉', 'hk', '244');
INSERT INTO `area_code` VALUES (938, '安圭拉島', 'hk', '1264');
INSERT INTO `area_code` VALUES (939, '安堤瓜及巴爾布達	', 'hk', '1268');
INSERT INTO `area_code` VALUES (940, '阿根廷', 'hk', '54');
INSERT INTO `area_code` VALUES (941, '亞美尼亞', 'hk', '374');
INSERT INTO `area_code` VALUES (942, '阿魯巴', 'hk', '297');
INSERT INTO `area_code` VALUES (943, '澳大利亞', 'hk', '61');
INSERT INTO `area_code` VALUES (944, '奧地利', 'hk', '43');
INSERT INTO `area_code` VALUES (945, '阿塞拜疆共和國', 'hk', '994');
INSERT INTO `area_code` VALUES (946, '巴哈馬', 'hk', '1242');
INSERT INTO `area_code` VALUES (947, '巴林', 'hk', '973');
INSERT INTO `area_code` VALUES (948, '孟加拉共和國', 'hk', '880');
INSERT INTO `area_code` VALUES (949, '巴巴多斯', 'hk', '1246');
INSERT INTO `area_code` VALUES (950, '白俄羅斯', 'hk', '375');
INSERT INTO `area_code` VALUES (951, '比利時', 'hk', '32');
INSERT INTO `area_code` VALUES (952, '貝裡斯', 'hk', '501');
INSERT INTO `area_code` VALUES (953, '貝南共和國', 'hk', '229');
INSERT INTO `area_code` VALUES (954, '百慕大群島', 'hk', '1441');
INSERT INTO `area_code` VALUES (955, '不丹', 'hk', '975');
INSERT INTO `area_code` VALUES (956, '玻利維亞', 'hk', '591');
INSERT INTO `area_code` VALUES (957, '博內爾島、聖尤斯特歇斯島和薩巴島', 'hk', '599');
INSERT INTO `area_code` VALUES (958, '波士尼亞和黑塞哥維那', 'hk', '387');
INSERT INTO `area_code` VALUES (959, '波劄那', 'hk', '267');
INSERT INTO `area_code` VALUES (960, '巴西', 'hk', '55');
INSERT INTO `area_code` VALUES (961, '汶萊', 'hk', '673');
INSERT INTO `area_code` VALUES (962, '保加利亞', 'hk', '359');
INSERT INTO `area_code` VALUES (963, '伯基納法索', 'hk', '226');
INSERT INTO `area_code` VALUES (964, '布隆迪', 'hk', '257');
INSERT INTO `area_code` VALUES (965, '高棉', 'hk', '855');
INSERT INTO `area_code` VALUES (966, '喀麥隆', 'hk', '237');
INSERT INTO `area_code` VALUES (967, '加拿大', 'hk', '1');
INSERT INTO `area_code` VALUES (968, '佛得角', 'hk', '238');
INSERT INTO `area_code` VALUES (969, '開曼群島', 'hk', '1345');
INSERT INTO `area_code` VALUES (970, '中非共和國	', 'hk', '236');
INSERT INTO `area_code` VALUES (971, '查德', 'hk', '235');
INSERT INTO `area_code` VALUES (972, '智利', 'hk', '56');
INSERT INTO `area_code` VALUES (973, '中國', 'hk', '86');
INSERT INTO `area_code` VALUES (974, '哥倫比亞', 'hk', '57');
INSERT INTO `area_code` VALUES (975, '科摩羅', 'hk', '269');
INSERT INTO `area_code` VALUES (976, '科克群島', 'hk', '682');
INSERT INTO `area_code` VALUES (977, '哥斯大黎加', 'hk', '506');
INSERT INTO `area_code` VALUES (978, '克羅地亞', 'hk', '385');
INSERT INTO `area_code` VALUES (979, '古巴', 'hk', '53');
INSERT INTO `area_code` VALUES (980, '庫拉索', 'hk', '599');
INSERT INTO `area_code` VALUES (981, '賽普勒斯', 'hk', '357');
INSERT INTO `area_code` VALUES (982, '捷克共和國', 'hk', '420');
INSERT INTO `area_code` VALUES (983, '剛果民主共和國', 'hk', '243');
INSERT INTO `area_code` VALUES (984, '丹麥', 'hk', '45');
INSERT INTO `area_code` VALUES (985, '迪戈加西亞島', 'hk', '246');
INSERT INTO `area_code` VALUES (986, '吉布提', 'hk', '253');
INSERT INTO `area_code` VALUES (987, '多明尼克', 'hk', '1767');
INSERT INTO `area_code` VALUES (988, '多明尼加', 'hk', '1809');
INSERT INTO `area_code` VALUES (989, '東帝汶', 'hk', '670');
INSERT INTO `area_code` VALUES (990, '厄瓜多', 'hk', '593');
INSERT INTO `area_code` VALUES (991, '埃及', 'hk', '20');
INSERT INTO `area_code` VALUES (992, '薩爾瓦多', 'hk', '503');
INSERT INTO `area_code` VALUES (993, '赤道幾內亞', 'hk', '240');
INSERT INTO `area_code` VALUES (994, '厄利垂亞', 'hk', '291');
INSERT INTO `area_code` VALUES (995, '愛沙尼亞', 'hk', '372');
INSERT INTO `area_code` VALUES (996, '衣索比亞', 'hk', '251');
INSERT INTO `area_code` VALUES (997, '福克蘭群島', 'hk', '500');
INSERT INTO `area_code` VALUES (998, '法羅群島', 'hk', '298');
INSERT INTO `area_code` VALUES (999, '斐濟', 'hk', '679');
INSERT INTO `area_code` VALUES (1000, '芬蘭', 'hk', '358');
INSERT INTO `area_code` VALUES (1001, '法國', 'hk', '33');
INSERT INTO `area_code` VALUES (1002, '法屬圭亞那', 'hk', '594');
INSERT INTO `area_code` VALUES (1003, '法屬波利尼西亞', 'hk', '689');
INSERT INTO `area_code` VALUES (1004, '加蓬', 'hk', '241');
INSERT INTO `area_code` VALUES (1005, '岡比亞', 'hk', '220');
INSERT INTO `area_code` VALUES (1006, '格魯吉亞', 'hk', '995');
INSERT INTO `area_code` VALUES (1007, '德國', 'hk', '49');
INSERT INTO `area_code` VALUES (1008, '加納', 'hk', '233');
INSERT INTO `area_code` VALUES (1009, '直布羅陀', 'hk', '350');
INSERT INTO `area_code` VALUES (1010, '希臘', 'hk', '30');
INSERT INTO `area_code` VALUES (1011, '格陵蘭島', 'hk', '299');
INSERT INTO `area_code` VALUES (1012, '格林伍德', 'hk', '1473');
INSERT INTO `area_code` VALUES (1013, '瓜德羅普島', 'hk', '590');
INSERT INTO `area_code` VALUES (1014, '關島', 'hk', '1671');
INSERT INTO `area_code` VALUES (1015, '瓜地馬拉', 'hk', '502');
INSERT INTO `area_code` VALUES (1016, '巴布亞新磯內亞', 'hk', '224');
INSERT INTO `area_code` VALUES (1017, '幾內亞比索共和國', 'hk', '245');
INSERT INTO `area_code` VALUES (1018, '蓋亞那', 'hk', '592');
INSERT INTO `area_code` VALUES (1019, '海地', 'hk', '509');
INSERT INTO `area_code` VALUES (1020, '洪都拉斯', 'hk', '504');
INSERT INTO `area_code` VALUES (1021, '中國香港', 'hk', '852');
INSERT INTO `area_code` VALUES (1022, '匈牙利', 'hk', '36');
INSERT INTO `area_code` VALUES (1023, '冰島', 'hk', '354');
INSERT INTO `area_code` VALUES (1024, '印度', 'hk', '91');
INSERT INTO `area_code` VALUES (1025, '印尼', 'hk', '62');
INSERT INTO `area_code` VALUES (1026, '伊朗', 'hk', '98');
INSERT INTO `area_code` VALUES (1027, '伊拉克', 'hk', '964');
INSERT INTO `area_code` VALUES (1028, '愛爾蘭', 'hk', '353');
INSERT INTO `area_code` VALUES (1029, '以色列', 'hk', '972');
INSERT INTO `area_code` VALUES (1030, '義大利', 'hk', '39');
INSERT INTO `area_code` VALUES (1031, '象牙海岸', 'hk', '225');
INSERT INTO `area_code` VALUES (1032, '牙買加', 'hk', '1876');
INSERT INTO `area_code` VALUES (1033, '日本', 'hk', '81');
INSERT INTO `area_code` VALUES (1034, '約旦', 'hk', '962');
INSERT INTO `area_code` VALUES (1035, '哈薩克共和國', 'hk', '7');
INSERT INTO `area_code` VALUES (1036, '肯雅', 'hk', '254');
INSERT INTO `area_code` VALUES (1037, '吉裡巴斯', 'hk', '686');
INSERT INTO `area_code` VALUES (1038, '朝鮮（民主人民共和國)', 'hk', '850');
INSERT INTO `area_code` VALUES (1039, '科索沃', 'hk', '383');
INSERT INTO `area_code` VALUES (1040, '科威特', 'hk', '965');
INSERT INTO `area_code` VALUES (1041, '吉爾吉斯', 'hk', '996');
INSERT INTO `area_code` VALUES (1042, '老撾', 'hk', '856');
INSERT INTO `area_code` VALUES (1043, '拉脫維亞', 'hk', '371');
INSERT INTO `area_code` VALUES (1044, '黎巴嫩', 'hk', '961');
INSERT INTO `area_code` VALUES (1045, '萊索托', 'hk', '266');
INSERT INTO `area_code` VALUES (1046, '賴比瑞亞', 'hk', '231');
INSERT INTO `area_code` VALUES (1047, '利比亞', 'hk', '218');
INSERT INTO `area_code` VALUES (1048, '列支敦士登', 'hk', '423');
INSERT INTO `area_code` VALUES (1049, '立陶宛', 'hk', '370');
INSERT INTO `area_code` VALUES (1050, '盧森堡', 'hk', '352');
INSERT INTO `area_code` VALUES (1051, '中國澳門', 'hk', '853');
INSERT INTO `area_code` VALUES (1052, '馬其頓共和國', 'hk', '389');
INSERT INTO `area_code` VALUES (1053, '馬拉加西', 'hk', '261');
INSERT INTO `area_code` VALUES (1054, '馬拉威', 'hk', '265');
INSERT INTO `area_code` VALUES (1055, '馬來西亞', 'hk', '60');
INSERT INTO `area_code` VALUES (1056, '瑪律地夫', 'hk', '960');
INSERT INTO `area_code` VALUES (1057, '馬利', 'hk', '223');
INSERT INTO `area_code` VALUES (1058, '馬爾他', 'hk', '356');
INSERT INTO `area_code` VALUES (1059, '馬紹爾群島(共和國)', 'hk', '692');
INSERT INTO `area_code` VALUES (1060, '馬提尼克島', 'hk', '596');
INSERT INTO `area_code` VALUES (1061, '茅利塔尼亞', 'hk', '222');
INSERT INTO `area_code` VALUES (1062, '模裡西斯', 'hk', '230');
INSERT INTO `area_code` VALUES (1063, '馬約特', 'hk', '262');
INSERT INTO `area_code` VALUES (1064, '墨西哥', 'hk', '52');
INSERT INTO `area_code` VALUES (1065, '密克羅尼西亞', 'hk', '691');
INSERT INTO `area_code` VALUES (1066, '莫爾達瓦', 'hk', '373');
INSERT INTO `area_code` VALUES (1067, '摩納哥', 'hk', '377');
INSERT INTO `area_code` VALUES (1068, '蒙古', 'hk', '976');
INSERT INTO `area_code` VALUES (1069, '黑山共和國', 'hk', '382');
INSERT INTO `area_code` VALUES (1070, '蒙特塞拉特島', 'hk', '1664');
INSERT INTO `area_code` VALUES (1071, '摩洛哥', 'hk', '212');
INSERT INTO `area_code` VALUES (1072, '莫三比克', 'hk', '258');
INSERT INTO `area_code` VALUES (1073, '緬甸', 'hk', '95');
INSERT INTO `area_code` VALUES (1074, '納米比亞', 'hk', '264');
INSERT INTO `area_code` VALUES (1075, '瑙魯', 'hk', '674');
INSERT INTO `area_code` VALUES (1076, '尼泊爾', 'hk', '977');
INSERT INTO `area_code` VALUES (1077, '荷蘭', 'hk', '31');
INSERT INTO `area_code` VALUES (1078, '新赫里多尼亞', 'hk', '687');
INSERT INTO `area_code` VALUES (1079, '紐西蘭', 'hk', '64');
INSERT INTO `area_code` VALUES (1080, '尼加拉瓜', 'hk', '505');
INSERT INTO `area_code` VALUES (1081, '尼日', 'hk', '227');
INSERT INTO `area_code` VALUES (1082, '奈及利亞', 'hk', '234');
INSERT INTO `area_code` VALUES (1083, '紐埃', 'hk', '683');
INSERT INTO `area_code` VALUES (1084, '北馬利安納群島（聯邦)', 'hk', '1670');
INSERT INTO `area_code` VALUES (1085, '挪威', 'hk', '47');
INSERT INTO `area_code` VALUES (1086, '阿曼', 'hk', '968');
INSERT INTO `area_code` VALUES (1087, '巴基斯坦', 'hk', '92');
INSERT INTO `area_code` VALUES (1088, '帕勞', 'hk', '680');
INSERT INTO `area_code` VALUES (1089, '巴勒斯坦', 'hk', '970');
INSERT INTO `area_code` VALUES (1090, '巴拿馬', 'hk', '507');
INSERT INTO `area_code` VALUES (1091, '巴布亞新磯內亞', 'hk', '675');
INSERT INTO `area_code` VALUES (1092, '巴拉圭', 'hk', '595');
INSERT INTO `area_code` VALUES (1093, '秘魯', 'hk', '51');
INSERT INTO `area_code` VALUES (1094, '菲律賓', 'hk', '63');
INSERT INTO `area_code` VALUES (1095, '波蘭', 'hk', '48');
INSERT INTO `area_code` VALUES (1096, '葡萄牙', 'hk', '351');
INSERT INTO `area_code` VALUES (1097, '波多黎各', 'hk', '1787');
INSERT INTO `area_code` VALUES (1098, '卡塔爾', 'hk', '974');
INSERT INTO `area_code` VALUES (1099, '剛果', 'hk', '242');
INSERT INTO `area_code` VALUES (1100, '留尼旺島', 'hk', '262');
INSERT INTO `area_code` VALUES (1101, '羅馬尼亞', 'hk', '40');
INSERT INTO `area_code` VALUES (1102, '俄羅斯', 'hk', '7');
INSERT INTO `area_code` VALUES (1103, '盧安達', 'hk', '250');
INSERT INTO `area_code` VALUES (1104, '聖基茨和尼維斯', 'hk', '1869');
INSERT INTO `area_code` VALUES (1105, '聖盧西亞', 'hk', '1758');
INSERT INTO `area_code` VALUES (1106, '聖皮爾和密克隆', 'hk', '508');
INSERT INTO `area_code` VALUES (1107, '聖文森特和格林納丁斯群島', 'hk', '1784');
INSERT INTO `area_code` VALUES (1108, '薩摩亞群島', 'hk', '685');
INSERT INTO `area_code` VALUES (1109, '聖馬利諾共和國', 'hk', '378');
INSERT INTO `area_code` VALUES (1110, '聖多美及普林西比島', 'hk', '239');
INSERT INTO `area_code` VALUES (1111, '沙烏地阿拉伯', 'hk', '966');
INSERT INTO `area_code` VALUES (1112, '塞內加爾', 'hk', '221');
INSERT INTO `area_code` VALUES (1113, '塞爾維亞', 'hk', '381');
INSERT INTO `area_code` VALUES (1114, '塞舌耳', 'hk', '248');
INSERT INTO `area_code` VALUES (1115, '塞拉里昂', 'hk', '232');
INSERT INTO `area_code` VALUES (1116, '新加坡', 'hk', '65');
INSERT INTO `area_code` VALUES (1117, '聖馬丁(荷蘭)', 'hk', '1721');
INSERT INTO `area_code` VALUES (1118, '斯洛伐克', 'hk', '421');
INSERT INTO `area_code` VALUES (1119, '斯洛文尼亞', 'hk', '386');
INSERT INTO `area_code` VALUES (1120, '所羅門群島', 'hk', '677');
INSERT INTO `area_code` VALUES (1121, '索馬利亞', 'hk', '252');
INSERT INTO `area_code` VALUES (1122, '南非', 'hk', '27');
INSERT INTO `area_code` VALUES (1123, '韓國', 'hk', '82');
INSERT INTO `area_code` VALUES (1124, '南蘇丹', 'hk', '211');
INSERT INTO `area_code` VALUES (1125, '西班牙', 'hk', '34');
INSERT INTO `area_code` VALUES (1126, '斯里蘭卡', 'hk', '94');
INSERT INTO `area_code` VALUES (1127, '蘇丹', 'hk', '249');
INSERT INTO `area_code` VALUES (1128, '蘇利南', 'hk', '597');
INSERT INTO `area_code` VALUES (1129, '史瓦濟蘭', 'hk', '268');
INSERT INTO `area_code` VALUES (1130, '瑞典', 'hk', '46');
INSERT INTO `area_code` VALUES (1131, '瑞士', 'hk', '41');
INSERT INTO `area_code` VALUES (1132, '敘利亞', 'hk', '963');
INSERT INTO `area_code` VALUES (1133, '中國臺灣', 'hk', '886');
INSERT INTO `area_code` VALUES (1134, '塔吉克共和國', 'hk', '992');
INSERT INTO `area_code` VALUES (1135, '坦尚尼亞', 'hk', '255');
INSERT INTO `area_code` VALUES (1136, '泰國', 'hk', '66');
INSERT INTO `area_code` VALUES (1137, '多哥', 'hk', '228');
INSERT INTO `area_code` VALUES (1138, '托克勞群島', 'hk', '690');
INSERT INTO `area_code` VALUES (1139, '東加', 'hk', '676');
INSERT INTO `area_code` VALUES (1140, '千裡達托貝哥', 'hk', '1868');
INSERT INTO `area_code` VALUES (1141, '突尼斯', 'hk', '216');
INSERT INTO `area_code` VALUES (1142, '土耳其', 'hk', '90');
INSERT INTO `area_code` VALUES (1143, '土庫曼共和國', 'hk', '993');
INSERT INTO `area_code` VALUES (1144, '特克斯和凱科斯群島', 'hk', '1649');
INSERT INTO `area_code` VALUES (1145, '吐瓦魯', 'hk', '688');
INSERT INTO `area_code` VALUES (1146, '烏干達', 'hk', '256');
INSERT INTO `area_code` VALUES (1147, '烏克蘭', 'hk', '380');
INSERT INTO `area_code` VALUES (1148, '阿拉伯聯合大公國', 'hk', '971');
INSERT INTO `area_code` VALUES (1149, '英國', 'hk', '44');
INSERT INTO `area_code` VALUES (1150, '美國', 'hk', '1');
INSERT INTO `area_code` VALUES (1151, '美國維京群島', 'hk', '1340');
INSERT INTO `area_code` VALUES (1152, '烏拉圭', 'hk', '598');
INSERT INTO `area_code` VALUES (1153, '烏茲別克', 'hk', '998');
INSERT INTO `area_code` VALUES (1154, '瓦努阿圖', 'hk', '678');
INSERT INTO `area_code` VALUES (1155, '梵蒂岡城國', 'hk', '379');
INSERT INTO `area_code` VALUES (1156, '委內瑞拉', 'hk', '58');
INSERT INTO `area_code` VALUES (1157, '越南', 'hk', '84');
INSERT INTO `area_code` VALUES (1158, '維京群島英國', 'hk', '1284');
INSERT INTO `area_code` VALUES (1159, '瓦利斯和富圖納群島', 'hk', '681');
INSERT INTO `area_code` VALUES (1160, '葉門', 'hk', '967');
INSERT INTO `area_code` VALUES (1161, '尚比亞', 'hk', '260');
INSERT INTO `area_code` VALUES (1162, '辛巴威', 'hk', '263');
INSERT INTO `area_code` VALUES (1269, '朝鮮(民主人民共和國)', 'hk', '850');
INSERT INTO `area_code` VALUES (1315, '北馬利安納群島(聯邦)', 'hk', '1670');
INSERT INTO `area_code` VALUES (1348, '聖馬丁（荷蘭)', 'hk', '1721');
INSERT INTO `area_code` VALUES (1394, 'Afganistán', 'esp', '93');
INSERT INTO `area_code` VALUES (1395, 'Albania', 'esp', '355');
INSERT INTO `area_code` VALUES (1396, 'Argelia', 'esp', '213');
INSERT INTO `area_code` VALUES (1397, 'Samoa Americana', 'esp', '1684');
INSERT INTO `area_code` VALUES (1398, 'República de Andorra', 'esp', '376');
INSERT INTO `area_code` VALUES (1399, 'Angola', 'esp', '244');
INSERT INTO `area_code` VALUES (1400, 'Anguila', 'esp', '1264');
INSERT INTO `area_code` VALUES (1401, 'Antigua y Barbuda	', 'esp', '1268');
INSERT INTO `area_code` VALUES (1402, 'Argentina', 'esp', '54');
INSERT INTO `area_code` VALUES (1403, 'Armenia', 'esp', '374');
INSERT INTO `area_code` VALUES (1404, 'Aruba', 'esp', '297');
INSERT INTO `area_code` VALUES (1405, 'Australia', 'esp', '61');
INSERT INTO `area_code` VALUES (1406, 'Austria', 'esp', '43');
INSERT INTO `area_code` VALUES (1407, 'República de Azerbaiyán', 'esp', '994');
INSERT INTO `area_code` VALUES (1408, 'Bahamas', 'esp', '1242');
INSERT INTO `area_code` VALUES (1409, 'Bahréin', 'esp', '973');
INSERT INTO `area_code` VALUES (1410, 'Bangladesh', 'esp', '880');
INSERT INTO `area_code` VALUES (1411, 'Barbados', 'esp', '1246');
INSERT INTO `area_code` VALUES (1412, 'Bielorrusia', 'esp', '375');
INSERT INTO `area_code` VALUES (1413, 'Bélgica', 'esp', '32');
INSERT INTO `area_code` VALUES (1414, 'Belice', 'esp', '501');
INSERT INTO `area_code` VALUES (1415, 'República de Benin', 'esp', '229');
INSERT INTO `area_code` VALUES (1416, 'islas Bermudas', 'esp', '1441');
INSERT INTO `area_code` VALUES (1417, 'Bután', 'esp', '975');
INSERT INTO `area_code` VALUES (1418, 'Bolivia', 'esp', '591');
INSERT INTO `area_code` VALUES (1419, 'Bonaire, Sint Eustatius y Saba', 'esp', '599');
INSERT INTO `area_code` VALUES (1420, 'Bosnia y Herzegovina', 'esp', '387');
INSERT INTO `area_code` VALUES (1421, 'Botswana', 'esp', '267');
INSERT INTO `area_code` VALUES (1422, 'Brasil', 'esp', '55');
INSERT INTO `area_code` VALUES (1423, 'Brunei', 'esp', '673');
INSERT INTO `area_code` VALUES (1424, 'Bulgaria', 'esp', '359');
INSERT INTO `area_code` VALUES (1425, 'Burkina Faso', 'esp', '226');
INSERT INTO `area_code` VALUES (1426, 'Burundi', 'esp', '257');
INSERT INTO `area_code` VALUES (1427, 'Camboya', 'esp', '855');
INSERT INTO `area_code` VALUES (1428, 'Camerún', 'esp', '237');
INSERT INTO `area_code` VALUES (1429, 'Canadá', 'esp', '1');
INSERT INTO `area_code` VALUES (1430, 'Cabo Verde', 'esp', '238');
INSERT INTO `area_code` VALUES (1431, 'Islas Caimán', 'esp', '1345');
INSERT INTO `area_code` VALUES (1432, 'República Centroafricana', 'esp', '236');
INSERT INTO `area_code` VALUES (1433, 'Chad', 'esp', '235');
INSERT INTO `area_code` VALUES (1434, 'Chile', 'esp', '56');
INSERT INTO `area_code` VALUES (1435, 'porcelana', 'esp', '86');
INSERT INTO `area_code` VALUES (1436, 'Colombia', 'esp', '57');
INSERT INTO `area_code` VALUES (1437, 'Comoras', 'esp', '269');
INSERT INTO `area_code` VALUES (1438, 'Islas Cook', 'esp', '682');
INSERT INTO `area_code` VALUES (1439, 'Costa Rica', 'esp', '506');
INSERT INTO `area_code` VALUES (1440, 'Croacia', 'esp', '385');
INSERT INTO `area_code` VALUES (1441, 'Cuba', 'esp', '53');
INSERT INTO `area_code` VALUES (1442, 'Curazao', 'esp', '599');
INSERT INTO `area_code` VALUES (1443, 'Chipre', 'esp', '357');
INSERT INTO `area_code` VALUES (1444, 'República Checa', 'esp', '420');
INSERT INTO `area_code` VALUES (1445, 'República Democrática del Congo', 'esp', '243');
INSERT INTO `area_code` VALUES (1446, 'Dinamarca', 'esp', '45');
INSERT INTO `area_code` VALUES (1447, 'Diego García', 'esp', '246');
INSERT INTO `area_code` VALUES (1448, 'Djibouti', 'esp', '253');
INSERT INTO `area_code` VALUES (1449, 'Timor Oriental', 'esp', '670');
INSERT INTO `area_code` VALUES (1450, 'Ecuador', 'esp', '593');
INSERT INTO `area_code` VALUES (1451, 'Egipto', 'esp', '20');
INSERT INTO `area_code` VALUES (1452, 'el Salvador', 'esp', '503');
INSERT INTO `area_code` VALUES (1453, 'Guinea Ecuatorial', 'esp', '240');
INSERT INTO `area_code` VALUES (1454, 'Eritrea', 'esp', '291');
INSERT INTO `area_code` VALUES (1455, 'Estonia', 'esp', '372');
INSERT INTO `area_code` VALUES (1456, 'Etiopía', 'esp', '251');
INSERT INTO `area_code` VALUES (1457, 'Islas Malvinas', 'esp', '500');
INSERT INTO `area_code` VALUES (1458, 'Islas Faroe', 'esp', '298');
INSERT INTO `area_code` VALUES (1459, 'Fiyi', 'esp', '679');
INSERT INTO `area_code` VALUES (1460, 'Finlandia', 'esp', '358');
INSERT INTO `area_code` VALUES (1461, 'Francia', 'esp', '33');
INSERT INTO `area_code` VALUES (1462, 'Guayana Francesa', 'esp', '594');
INSERT INTO `area_code` VALUES (1463, 'Polinesia francés', 'esp', '689');
INSERT INTO `area_code` VALUES (1464, 'Gabón', 'esp', '241');
INSERT INTO `area_code` VALUES (1465, 'Gambia', 'esp', '220');
INSERT INTO `area_code` VALUES (1466, 'Georgia', 'esp', '995');
INSERT INTO `area_code` VALUES (1467, 'Alemania', 'esp', '49');
INSERT INTO `area_code` VALUES (1468, 'Ghana', 'esp', '233');
INSERT INTO `area_code` VALUES (1469, 'Gibraltar', 'esp', '350');
INSERT INTO `area_code` VALUES (1470, 'Grecia', 'esp', '30');
INSERT INTO `area_code` VALUES (1471, 'Groenlandia', 'esp', '299');
INSERT INTO `area_code` VALUES (1472, 'Granada', 'esp', '1473');
INSERT INTO `area_code` VALUES (1473, 'Guadalupe', 'esp', '590');
INSERT INTO `area_code` VALUES (1474, 'Guam', 'esp', '1671');
INSERT INTO `area_code` VALUES (1475, 'Guatemala', 'esp', '502');
INSERT INTO `area_code` VALUES (1476, 'Papúa Nueva Guinea', 'esp', '224');
INSERT INTO `area_code` VALUES (1477, 'Guinea-Bissau', 'esp', '245');
INSERT INTO `area_code` VALUES (1478, 'Guayana', 'esp', '592');
INSERT INTO `area_code` VALUES (1479, 'Haití', 'esp', '509');
INSERT INTO `area_code` VALUES (1480, 'Honduras', 'esp', '504');
INSERT INTO `area_code` VALUES (1481, 'Hong Kong, China', 'esp', '852');
INSERT INTO `area_code` VALUES (1482, 'Hungría', 'esp', '36');
INSERT INTO `area_code` VALUES (1483, 'Islandia', 'esp', '354');
INSERT INTO `area_code` VALUES (1484, 'India', 'esp', '91');
INSERT INTO `area_code` VALUES (1485, 'Indonesia', 'esp', '62');
INSERT INTO `area_code` VALUES (1486, 'Iran', 'esp', '98');
INSERT INTO `area_code` VALUES (1487, 'Irak', 'esp', '964');
INSERT INTO `area_code` VALUES (1488, 'Irlanda', 'esp', '353');
INSERT INTO `area_code` VALUES (1489, 'Israel', 'esp', '972');
INSERT INTO `area_code` VALUES (1490, 'Italia', 'esp', '39');
INSERT INTO `area_code` VALUES (1491, 'Costa de Marfil', 'esp', '225');
INSERT INTO `area_code` VALUES (1492, 'Jamaica', 'esp', '1876');
INSERT INTO `area_code` VALUES (1493, 'Japón', 'esp', '81');
INSERT INTO `area_code` VALUES (1494, 'Jordán', 'esp', '962');
INSERT INTO `area_code` VALUES (1495, 'Kazajstán', 'esp', '7');
INSERT INTO `area_code` VALUES (1496, 'Kenia', 'esp', '254');
INSERT INTO `area_code` VALUES (1497, 'Kiribati', 'esp', '686');
INSERT INTO `area_code` VALUES (1498, 'Corea del Norte(República Popular Democrática)', 'esp', '850');
INSERT INTO `area_code` VALUES (1499, 'Kosovo', 'esp', '383');
INSERT INTO `area_code` VALUES (1500, 'Kuwait', 'esp', '965');
INSERT INTO `area_code` VALUES (1501, 'Kirguís', 'esp', '996');
INSERT INTO `area_code` VALUES (1502, 'Laos', 'esp', '856');
INSERT INTO `area_code` VALUES (1503, 'Letonia', 'esp', '371');
INSERT INTO `area_code` VALUES (1504, 'Líbano', 'esp', '961');
INSERT INTO `area_code` VALUES (1505, 'Lesoto', 'esp', '266');
INSERT INTO `area_code` VALUES (1506, 'Liberia', 'esp', '231');
INSERT INTO `area_code` VALUES (1507, 'Libia', 'esp', '218');
INSERT INTO `area_code` VALUES (1508, 'Liechtenstein', 'esp', '423');
INSERT INTO `area_code` VALUES (1509, 'Lituania', 'esp', '370');
INSERT INTO `area_code` VALUES (1510, 'Luxemburgo', 'esp', '352');
INSERT INTO `area_code` VALUES (1511, 'Macao,China', 'esp', '853');
INSERT INTO `area_code` VALUES (1512, 'República de Macedonia', 'esp', '389');
INSERT INTO `area_code` VALUES (1513, 'Madagascar', 'esp', '261');
INSERT INTO `area_code` VALUES (1514, 'Malawi', 'esp', '265');
INSERT INTO `area_code` VALUES (1515, 'Malasia', 'esp', '60');
INSERT INTO `area_code` VALUES (1516, 'Maldivas', 'esp', '960');
INSERT INTO `area_code` VALUES (1517, 'Mali', 'esp', '223');
INSERT INTO `area_code` VALUES (1518, 'Malta', 'esp', '356');
INSERT INTO `area_code` VALUES (1519, 'Islas Marshall (República)', 'esp', '692');
INSERT INTO `area_code` VALUES (1520, 'Martinica', 'esp', '596');
INSERT INTO `area_code` VALUES (1521, 'Mauritania', 'esp', '222');
INSERT INTO `area_code` VALUES (1522, 'Mauricio', 'esp', '230');
INSERT INTO `area_code` VALUES (1523, 'Mayotte', 'esp', '262');
INSERT INTO `area_code` VALUES (1524, 'México', 'esp', '52');
INSERT INTO `area_code` VALUES (1525, 'Micronesia', 'esp', '691');
INSERT INTO `area_code` VALUES (1526, 'Moldavia', 'esp', '373');
INSERT INTO `area_code` VALUES (1527, 'Mónaco', 'esp', '377');
INSERT INTO `area_code` VALUES (1528, 'Mongolia', 'esp', '976');
INSERT INTO `area_code` VALUES (1529, 'Montenegro', 'esp', '382');
INSERT INTO `area_code` VALUES (1530, 'Montserrat', 'esp', '1664');
INSERT INTO `area_code` VALUES (1531, 'Marruecos', 'esp', '212');
INSERT INTO `area_code` VALUES (1532, 'Mozambique', 'esp', '258');
INSERT INTO `area_code` VALUES (1533, 'Myanmar', 'esp', '95');
INSERT INTO `area_code` VALUES (1534, 'Namibia', 'esp', '264');
INSERT INTO `area_code` VALUES (1535, 'Nauru', 'esp', '674');
INSERT INTO `area_code` VALUES (1536, 'Nepal', 'esp', '977');
INSERT INTO `area_code` VALUES (1537, 'Países Bajos', 'esp', '31');
INSERT INTO `area_code` VALUES (1538, 'Nueva Caledonia', 'esp', '687');
INSERT INTO `area_code` VALUES (1539, 'Nueva Zelanda', 'esp', '64');
INSERT INTO `area_code` VALUES (1540, 'Nicaragua', 'esp', '505');
INSERT INTO `area_code` VALUES (1541, 'Níger', 'esp', '227');
INSERT INTO `area_code` VALUES (1542, 'Nigeria', 'esp', '234');
INSERT INTO `area_code` VALUES (1543, 'Niue', 'esp', '683');
INSERT INTO `area_code` VALUES (1544, 'Islas Marianas del Norte (Federación)', 'esp', '1670');
INSERT INTO `area_code` VALUES (1545, 'Noruega', 'esp', '47');
INSERT INTO `area_code` VALUES (1546, 'Omán', 'esp', '968');
INSERT INTO `area_code` VALUES (1547, 'Pakistán', 'esp', '92');
INSERT INTO `area_code` VALUES (1548, 'Palau', 'esp', '680');
INSERT INTO `area_code` VALUES (1549, 'Palestina', 'esp', '970');
INSERT INTO `area_code` VALUES (1550, 'Panamá', 'esp', '507');
INSERT INTO `area_code` VALUES (1551, 'Papúa Nueva Guinea', 'esp', '675');
INSERT INTO `area_code` VALUES (1552, 'Paraguay', 'esp', '595');
INSERT INTO `area_code` VALUES (1553, 'Perú', 'esp', '51');
INSERT INTO `area_code` VALUES (1554, 'filipino', 'esp', '63');
INSERT INTO `area_code` VALUES (1555, 'Polonia', 'esp', '48');
INSERT INTO `area_code` VALUES (1556, 'Portugal', 'esp', '351');
INSERT INTO `area_code` VALUES (1557, 'Puerto Rico', 'esp', '1787');
INSERT INTO `area_code` VALUES (1558, 'Katar', 'esp', '974');
INSERT INTO `area_code` VALUES (1559, 'Congo', 'esp', '242');
INSERT INTO `area_code` VALUES (1560, 'Reunión', 'esp', '262');
INSERT INTO `area_code` VALUES (1561, 'Rumania', 'esp', '40');
INSERT INTO `area_code` VALUES (1562, 'Rusia', 'esp', '7');
INSERT INTO `area_code` VALUES (1563, 'Ruanda', 'esp', '250');
INSERT INTO `area_code` VALUES (1564, 'Saint Kitts y Nevis', 'esp', '1869');
INSERT INTO `area_code` VALUES (1565, 'Santa Lucía', 'esp', '1758');
INSERT INTO `area_code` VALUES (1566, 'San Pedro y Miquelón', 'esp', '508');
INSERT INTO `area_code` VALUES (1567, 'San Vicente y las Granadinas', 'esp', '1784');
INSERT INTO `area_code` VALUES (1568, 'Samoa', 'esp', '685');
INSERT INTO `area_code` VALUES (1569, 'República de San Marino', 'esp', '378');
INSERT INTO `area_code` VALUES (1570, 'Santo Tomé y Príncipe', 'esp', '239');
INSERT INTO `area_code` VALUES (1571, 'Arabia Saudita', 'esp', '966');
INSERT INTO `area_code` VALUES (1572, 'Senegal', 'esp', '221');
INSERT INTO `area_code` VALUES (1573, 'Serbia', 'esp', '381');
INSERT INTO `area_code` VALUES (1574, 'Seychelles', 'esp', '248');
INSERT INTO `area_code` VALUES (1575, 'Sierra Leona', 'esp', '232');
INSERT INTO `area_code` VALUES (1576, 'Singapur', 'esp', '65');
INSERT INTO `area_code` VALUES (1577, 'San Martín(Holanda)', 'esp', '1721');
INSERT INTO `area_code` VALUES (1578, 'Eslovaquia', 'esp', '421');
INSERT INTO `area_code` VALUES (1579, 'Eslovenia', 'esp', '386');
INSERT INTO `area_code` VALUES (1580, 'Islas Salomón', 'esp', '677');
INSERT INTO `area_code` VALUES (1581, 'Somalia', 'esp', '252');
INSERT INTO `area_code` VALUES (1582, 'Sudáfrica', 'esp', '27');
INSERT INTO `area_code` VALUES (1583, 'Corea del Sur', 'esp', '82');
INSERT INTO `area_code` VALUES (1584, 'Sudán del Sur', 'esp', '211');
INSERT INTO `area_code` VALUES (1585, 'España', 'esp', '34');
INSERT INTO `area_code` VALUES (1586, 'Sri Lanka', 'esp', '94');
INSERT INTO `area_code` VALUES (1587, 'Sudán', 'esp', '249');
INSERT INTO `area_code` VALUES (1588, 'Surinam', 'esp', '597');
INSERT INTO `area_code` VALUES (1589, 'Swazilandia', 'esp', '268');
INSERT INTO `area_code` VALUES (1590, 'Suecia', 'esp', '46');
INSERT INTO `area_code` VALUES (1591, 'Suiza', 'esp', '41');
INSERT INTO `area_code` VALUES (1592, 'Siria', 'esp', '963');
INSERT INTO `area_code` VALUES (1593, 'Taiwán, China', 'esp', '886');
INSERT INTO `area_code` VALUES (1594, 'Tayikistán', 'esp', '992');
INSERT INTO `area_code` VALUES (1595, 'Tanzania', 'esp', '255');
INSERT INTO `area_code` VALUES (1596, 'Tailandia', 'esp', '66');
INSERT INTO `area_code` VALUES (1597, 'Ir', 'esp', '228');
INSERT INTO `area_code` VALUES (1598, 'Tokelau', 'esp', '690');
INSERT INTO `area_code` VALUES (1599, 'Tonga', 'esp', '676');
INSERT INTO `area_code` VALUES (1600, 'Trinidad y Tobago', 'esp', '1868');
INSERT INTO `area_code` VALUES (1601, 'Túnez', 'esp', '216');
INSERT INTO `area_code` VALUES (1602, 'pavo', 'esp', '90');
INSERT INTO `area_code` VALUES (1603, 'Turkmenistán', 'esp', '993');
INSERT INTO `area_code` VALUES (1604, 'Islas Turcas y Caicos', 'esp', '1649');
INSERT INTO `area_code` VALUES (1605, 'Tuvalu', 'esp', '688');
INSERT INTO `area_code` VALUES (1606, 'Uganda', 'esp', '256');
INSERT INTO `area_code` VALUES (1607, 'Ucrania', 'esp', '380');
INSERT INTO `area_code` VALUES (1608, 'Emiratos Árabes Unidos', 'esp', '971');
INSERT INTO `area_code` VALUES (1609, 'Reino Unido', 'esp', '44');
INSERT INTO `area_code` VALUES (1610, 'NOSOTROS', 'esp', '1');
INSERT INTO `area_code` VALUES (1611, 'Islas Vírgenes de EE.UU', 'esp', '1340');
INSERT INTO `area_code` VALUES (1612, 'Uruguay', 'esp', '598');
INSERT INTO `area_code` VALUES (1613, 'Uzbekistan', 'esp', '998');
INSERT INTO `area_code` VALUES (1614, 'Vanuatu', 'esp', '678');
INSERT INTO `area_code` VALUES (1615, 'Estado de la Ciudad del Vaticano', 'esp', '379');
INSERT INTO `area_code` VALUES (1616, 'Venezuela', 'esp', '58');
INSERT INTO `area_code` VALUES (1617, 'Vietnam', 'esp', '84');
INSERT INTO `area_code` VALUES (1618, 'Islas Vírgenes Reino Unido', 'esp', '1284');
INSERT INTO `area_code` VALUES (1619, 'Islas Wallis y Futuna', 'esp', '681');
INSERT INTO `area_code` VALUES (1620, 'Yemen', 'esp', '967');
INSERT INTO `area_code` VALUES (1621, 'Zambia', 'esp', '260');
INSERT INTO `area_code` VALUES (1622, 'Zimbabue', 'esp', '263');
INSERT INTO `area_code` VALUES (1623, 'アフガニスタン', 'jp', '93');
INSERT INTO `area_code` VALUES (1624, 'アルバニア', 'jp', '355');
INSERT INTO `area_code` VALUES (1625, 'アルジェリア', 'jp', '213');
INSERT INTO `area_code` VALUES (1626, 'アメリカ領サモア', 'jp', '1684');
INSERT INTO `area_code` VALUES (1627, 'アンドラ共和国', 'jp', '376');
INSERT INTO `area_code` VALUES (1628, 'アンゴラ', 'jp', '244');
INSERT INTO `area_code` VALUES (1629, 'アンギラ', 'jp', '1264');
INSERT INTO `area_code` VALUES (1630, 'アンティグアバーブーダ	', 'jp', '1268');
INSERT INTO `area_code` VALUES (1631, 'アルゼンチン', 'jp', '54');
INSERT INTO `area_code` VALUES (1632, 'アルメニア', 'jp', '374');
INSERT INTO `area_code` VALUES (1633, 'アルバ', 'jp', '297');
INSERT INTO `area_code` VALUES (1634, 'オーストラリア', 'jp', '61');
INSERT INTO `area_code` VALUES (1635, 'オーストリア', 'jp', '43');
INSERT INTO `area_code` VALUES (1636, 'アゼルバイジャン共和国', 'jp', '994');
INSERT INTO `area_code` VALUES (1637, 'バハマ', 'jp', '1242');
INSERT INTO `area_code` VALUES (1638, 'バーレーン', 'jp', '973');
INSERT INTO `area_code` VALUES (1639, 'バングラデシュ', 'jp', '880');
INSERT INTO `area_code` VALUES (1640, 'バルバドス', 'jp', '1246');
INSERT INTO `area_code` VALUES (1641, 'ベラルーシ', 'jp', '375');
INSERT INTO `area_code` VALUES (1642, 'ベルギー', 'jp', '32');
INSERT INTO `area_code` VALUES (1643, 'ベリーズ', 'jp', '501');
INSERT INTO `area_code` VALUES (1644, 'ベナン共和国', 'jp', '229');
INSERT INTO `area_code` VALUES (1645, 'バミューダ', 'jp', '1441');
INSERT INTO `area_code` VALUES (1646, 'ブータン', 'jp', '975');
INSERT INTO `area_code` VALUES (1647, 'ボリビア', 'jp', '591');
INSERT INTO `area_code` VALUES (1648, 'ボネール、シントユースタティウス、サバ', 'jp', '599');
INSERT INTO `area_code` VALUES (1649, 'ボスニア・ヘルツェゴビナ', 'jp', '387');
INSERT INTO `area_code` VALUES (1650, 'ボツワナ', 'jp', '267');
INSERT INTO `area_code` VALUES (1651, 'ブラジル', 'jp', '55');
INSERT INTO `area_code` VALUES (1652, 'ブルネイ', 'jp', '673');
INSERT INTO `area_code` VALUES (1653, 'ブルガリア', 'jp', '359');
INSERT INTO `area_code` VALUES (1654, 'ブルキナファソ', 'jp', '226');
INSERT INTO `area_code` VALUES (1655, 'ブルンジ', 'jp', '257');
INSERT INTO `area_code` VALUES (1656, 'カンボジア', 'jp', '855');
INSERT INTO `area_code` VALUES (1657, 'カメルーン', 'jp', '237');
INSERT INTO `area_code` VALUES (1658, 'カナダ', 'jp', '1');
INSERT INTO `area_code` VALUES (1659, 'カーボベルデ', 'jp', '238');
INSERT INTO `area_code` VALUES (1660, 'ケイマン諸島', 'jp', '1345');
INSERT INTO `area_code` VALUES (1661, '中央アフリカ共和国	', 'jp', '236');
INSERT INTO `area_code` VALUES (1662, 'チャド', 'jp', '235');
INSERT INTO `area_code` VALUES (1663, 'チリ', 'jp', '56');
INSERT INTO `area_code` VALUES (1664, '中国', 'jp', '86');
INSERT INTO `area_code` VALUES (1665, 'コロンビア', 'jp', '57');
INSERT INTO `area_code` VALUES (1666, 'コモロ', 'jp', '269');
INSERT INTO `area_code` VALUES (1667, '小島', 'jp', '682');
INSERT INTO `area_code` VALUES (1668, 'コスタリカ', 'jp', '506');
INSERT INTO `area_code` VALUES (1669, 'クロアチア', 'jp', '385');
INSERT INTO `area_code` VALUES (1670, '古巴', 'jp', '53');
INSERT INTO `area_code` VALUES (1671, 'キュラソー', 'jp', '599');
INSERT INTO `area_code` VALUES (1672, 'キプロス', 'jp', '357');
INSERT INTO `area_code` VALUES (1673, 'チェコ共和国', 'jp', '420');
INSERT INTO `area_code` VALUES (1674, 'コンゴ民主共和国', 'jp', '243');
INSERT INTO `area_code` VALUES (1675, 'デンマーク', 'jp', '45');
INSERT INTO `area_code` VALUES (1676, 'ディエゴガルシア', 'jp', '246');
INSERT INTO `area_code` VALUES (1677, 'ジブチ', 'jp', '253');
INSERT INTO `area_code` VALUES (1678, 'ドミニカ', 'jp', '1767');
INSERT INTO `area_code` VALUES (1679, 'ドミニカ', 'jp', '1809');
INSERT INTO `area_code` VALUES (1680, '東ティモール', 'jp', '670');
INSERT INTO `area_code` VALUES (1681, 'エクアドル', 'jp', '593');
INSERT INTO `area_code` VALUES (1682, 'エジプト', 'jp', '20');
INSERT INTO `area_code` VALUES (1683, 'サルバドール', 'jp', '503');
INSERT INTO `area_code` VALUES (1684, '赤道ギニア', 'jp', '240');
INSERT INTO `area_code` VALUES (1685, 'エリトリア', 'jp', '291');
INSERT INTO `area_code` VALUES (1686, 'エストニア', 'jp', '372');
INSERT INTO `area_code` VALUES (1687, 'エチオピア', 'jp', '251');
INSERT INTO `area_code` VALUES (1688, 'フォークランド諸島', 'jp', '500');
INSERT INTO `area_code` VALUES (1689, 'フェロー諸島', 'jp', '298');
INSERT INTO `area_code` VALUES (1690, 'フィジー', 'jp', '679');
INSERT INTO `area_code` VALUES (1691, 'フィンランド', 'jp', '358');
INSERT INTO `area_code` VALUES (1692, 'フランス', 'jp', '33');
INSERT INTO `area_code` VALUES (1693, 'フランス領ギアナ', 'jp', '594');
INSERT INTO `area_code` VALUES (1694, 'フランス領ポリネシア', 'jp', '689');
INSERT INTO `area_code` VALUES (1695, 'ガボン', 'jp', '241');
INSERT INTO `area_code` VALUES (1696, 'ガンビア', 'jp', '220');
INSERT INTO `area_code` VALUES (1697, 'ジョージア', 'jp', '995');
INSERT INTO `area_code` VALUES (1698, 'ドイツ', 'jp', '49');
INSERT INTO `area_code` VALUES (1699, 'ガーナ', 'jp', '233');
INSERT INTO `area_code` VALUES (1700, 'ジブラルタル', 'jp', '350');
INSERT INTO `area_code` VALUES (1701, 'ギリシャ', 'jp', '30');
INSERT INTO `area_code` VALUES (1702, 'グリーンランド', 'jp', '299');
INSERT INTO `area_code` VALUES (1703, 'グレナダ', 'jp', '1473');
INSERT INTO `area_code` VALUES (1704, 'グアドループ', 'jp', '590');
INSERT INTO `area_code` VALUES (1705, 'グアム', 'jp', '1671');
INSERT INTO `area_code` VALUES (1706, 'グアテマラ', 'jp', '502');
INSERT INTO `area_code` VALUES (1707, 'パプアニューギニア', 'jp', '224');
INSERT INTO `area_code` VALUES (1708, 'ギニアビサウ', 'jp', '245');
INSERT INTO `area_code` VALUES (1709, 'ガイアナ', 'jp', '592');
INSERT INTO `area_code` VALUES (1710, 'ハイチ', 'jp', '509');
INSERT INTO `area_code` VALUES (1711, 'ホンジュラス', 'jp', '504');
INSERT INTO `area_code` VALUES (1712, '中国香港', 'jp', '852');
INSERT INTO `area_code` VALUES (1713, 'ハンガリー', 'jp', '36');
INSERT INTO `area_code` VALUES (1714, 'アイスランド', 'jp', '354');
INSERT INTO `area_code` VALUES (1715, 'インド', 'jp', '91');
INSERT INTO `area_code` VALUES (1716, 'インドネシア', 'jp', '62');
INSERT INTO `area_code` VALUES (1717, 'イラン', 'jp', '98');
INSERT INTO `area_code` VALUES (1718, 'イラク', 'jp', '964');
INSERT INTO `area_code` VALUES (1719, 'アイルランド', 'jp', '353');
INSERT INTO `area_code` VALUES (1720, 'イスラエル', 'jp', '972');
INSERT INTO `area_code` VALUES (1721, 'イタリア', 'jp', '39');
INSERT INTO `area_code` VALUES (1722, 'コートジボワール', 'jp', '225');
INSERT INTO `area_code` VALUES (1723, 'ジャマイカ', 'jp', '1876');
INSERT INTO `area_code` VALUES (1724, '日本', 'jp', '81');
INSERT INTO `area_code` VALUES (1725, 'ヨルダン', 'jp', '962');
INSERT INTO `area_code` VALUES (1726, 'カザフスタン', 'jp', '7');
INSERT INTO `area_code` VALUES (1727, 'ケニア', 'jp', '254');
INSERT INTO `area_code` VALUES (1728, 'キリバス', 'jp', '686');
INSERT INTO `area_code` VALUES (1729, '北朝鮮（民主人民共和国）', 'jp', '850');
INSERT INTO `area_code` VALUES (1730, 'コソボ', 'jp', '383');
INSERT INTO `area_code` VALUES (1731, 'クウェート', 'jp', '965');
INSERT INTO `area_code` VALUES (1732, 'キルギス', 'jp', '996');
INSERT INTO `area_code` VALUES (1733, 'ラオス', 'jp', '856');
INSERT INTO `area_code` VALUES (1734, 'ラトビア', 'jp', '371');
INSERT INTO `area_code` VALUES (1735, 'レバノン', 'jp', '961');
INSERT INTO `area_code` VALUES (1736, 'レソト', 'jp', '266');
INSERT INTO `area_code` VALUES (1737, 'リベリア', 'jp', '231');
INSERT INTO `area_code` VALUES (1738, 'リビア', 'jp', '218');
INSERT INTO `area_code` VALUES (1739, 'リヒテンシュタイン', 'jp', '423');
INSERT INTO `area_code` VALUES (1740, 'リトアニア', 'jp', '370');
INSERT INTO `area_code` VALUES (1741, 'ルクセンブルク', 'jp', '352');
INSERT INTO `area_code` VALUES (1742, '中国、マカオ', 'jp', '853');
INSERT INTO `area_code` VALUES (1743, 'マケドニア共和国', 'jp', '389');
INSERT INTO `area_code` VALUES (1744, 'マダガスカル', 'jp', '261');
INSERT INTO `area_code` VALUES (1745, 'マラウイ', 'jp', '265');
INSERT INTO `area_code` VALUES (1746, 'マレーシア', 'jp', '60');
INSERT INTO `area_code` VALUES (1747, 'モルディブ', 'jp', '960');
INSERT INTO `area_code` VALUES (1748, 'マリ', 'jp', '223');
INSERT INTO `area_code` VALUES (1749, 'マルタ', 'jp', '356');
INSERT INTO `area_code` VALUES (1750, 'マーシャル諸島（共和国）', 'jp', '692');
INSERT INTO `area_code` VALUES (1751, 'マルティニーク', 'jp', '596');
INSERT INTO `area_code` VALUES (1752, 'モーリタニア', 'jp', '222');
INSERT INTO `area_code` VALUES (1753, 'モーリシャス', 'jp', '230');
INSERT INTO `area_code` VALUES (1754, 'マヨット', 'jp', '262');
INSERT INTO `area_code` VALUES (1755, 'メキシコ', 'jp', '52');
INSERT INTO `area_code` VALUES (1756, 'ミクロネシア', 'jp', '691');
INSERT INTO `area_code` VALUES (1757, 'モルドバ', 'jp', '373');
INSERT INTO `area_code` VALUES (1758, 'モナコ', 'jp', '377');
INSERT INTO `area_code` VALUES (1759, 'モンゴル', 'jp', '976');
INSERT INTO `area_code` VALUES (1760, 'モンテネグロ', 'jp', '382');
INSERT INTO `area_code` VALUES (1761, 'モントセラト', 'jp', '1664');
INSERT INTO `area_code` VALUES (1762, 'モロッコ', 'jp', '212');
INSERT INTO `area_code` VALUES (1763, 'モザンビーク', 'jp', '258');
INSERT INTO `area_code` VALUES (1764, 'ミャンマー', 'jp', '95');
INSERT INTO `area_code` VALUES (1765, 'ナミビア', 'jp', '264');
INSERT INTO `area_code` VALUES (1766, 'ナウル', 'jp', '674');
INSERT INTO `area_code` VALUES (1767, 'ネパール', 'jp', '977');
INSERT INTO `area_code` VALUES (1768, 'オランダ', 'jp', '31');
INSERT INTO `area_code` VALUES (1769, 'ニューカレドニア', 'jp', '687');
INSERT INTO `area_code` VALUES (1770, 'ニュージーランド', 'jp', '64');
INSERT INTO `area_code` VALUES (1771, 'ニカラグア', 'jp', '505');
INSERT INTO `area_code` VALUES (1772, 'ニジェール', 'jp', '227');
INSERT INTO `area_code` VALUES (1773, 'ナイジェリア', 'jp', '234');
INSERT INTO `area_code` VALUES (1774, 'ニウエ', 'jp', '683');
INSERT INTO `area_code` VALUES (1775, '北マリアナ諸島（連邦）', 'jp', '1670');
INSERT INTO `area_code` VALUES (1776, 'ノルウェー', 'jp', '47');
INSERT INTO `area_code` VALUES (1777, 'オマーン', 'jp', '968');
INSERT INTO `area_code` VALUES (1778, 'パキスタン', 'jp', '92');
INSERT INTO `area_code` VALUES (1779, 'パラオ', 'jp', '680');
INSERT INTO `area_code` VALUES (1780, 'パレスチナ', 'jp', '970');
INSERT INTO `area_code` VALUES (1781, 'パナマ', 'jp', '507');
INSERT INTO `area_code` VALUES (1782, 'パプアニューギニア', 'jp', '675');
INSERT INTO `area_code` VALUES (1783, 'パラグアイ', 'jp', '595');
INSERT INTO `area_code` VALUES (1784, 'ペルー', 'jp', '51');
INSERT INTO `area_code` VALUES (1785, 'フィリピン', 'jp', '63');
INSERT INTO `area_code` VALUES (1786, 'ポーランド', 'jp', '48');
INSERT INTO `area_code` VALUES (1787, 'ポルトガル', 'jp', '351');
INSERT INTO `area_code` VALUES (1788, 'プエルトリコ', 'jp', '1787');
INSERT INTO `area_code` VALUES (1789, 'カタール', 'jp', '974');
INSERT INTO `area_code` VALUES (1790, 'コンゴ', 'jp', '242');
INSERT INTO `area_code` VALUES (1791, '再会', 'jp', '262');
INSERT INTO `area_code` VALUES (1792, 'ルーマニア', 'jp', '40');
INSERT INTO `area_code` VALUES (1793, 'ロシア', 'jp', '7');
INSERT INTO `area_code` VALUES (1794, 'ルワンダ', 'jp', '250');
INSERT INTO `area_code` VALUES (1795, 'セントクリストファーネイビス', 'jp', '1869');
INSERT INTO `area_code` VALUES (1796, 'セントルシア', 'jp', '1758');
INSERT INTO `area_code` VALUES (1797, 'サンピエール島とミクロン島', 'jp', '508');
INSERT INTO `area_code` VALUES (1798, 'セントビンセントおよびグレナディーン諸島', 'jp', '1784');
INSERT INTO `area_code` VALUES (1799, 'サモア', 'jp', '685');
INSERT INTO `area_code` VALUES (1800, 'サンマリノ共和国', 'jp', '378');
INSERT INTO `area_code` VALUES (1801, 'サントメ・プリンシペ', 'jp', '239');
INSERT INTO `area_code` VALUES (1802, 'サウジアラビア', 'jp', '966');
INSERT INTO `area_code` VALUES (1803, 'セネガル', 'jp', '221');
INSERT INTO `area_code` VALUES (1804, 'セルビア', 'jp', '381');
INSERT INTO `area_code` VALUES (1805, 'セイシェル', 'jp', '248');
INSERT INTO `area_code` VALUES (1806, 'シエラレオネ', 'jp', '232');
INSERT INTO `area_code` VALUES (1807, 'シンガポール', 'jp', '65');
INSERT INTO `area_code` VALUES (1808, 'セントマーチン（オランダ）', 'jp', '1721');
INSERT INTO `area_code` VALUES (1809, 'スロバキア', 'jp', '421');
INSERT INTO `area_code` VALUES (1810, 'スロベニア', 'jp', '386');
INSERT INTO `area_code` VALUES (1811, 'ソロモン諸島', 'jp', '677');
INSERT INTO `area_code` VALUES (1812, 'ソマリア', 'jp', '252');
INSERT INTO `area_code` VALUES (1813, '南アフリカ', 'jp', '27');
INSERT INTO `area_code` VALUES (1814, '韓国', 'jp', '82');
INSERT INTO `area_code` VALUES (1815, '南スーダン', 'jp', '211');
INSERT INTO `area_code` VALUES (1816, 'スペイン', 'jp', '34');
INSERT INTO `area_code` VALUES (1817, 'スリランカ', 'jp', '94');
INSERT INTO `area_code` VALUES (1818, 'スーダン', 'jp', '249');
INSERT INTO `area_code` VALUES (1819, 'スリナム', 'jp', '597');
INSERT INTO `area_code` VALUES (1820, 'スワジランド', 'jp', '268');
INSERT INTO `area_code` VALUES (1821, 'スウェーデン', 'jp', '46');
INSERT INTO `area_code` VALUES (1822, 'スイス', 'jp', '41');
INSERT INTO `area_code` VALUES (1823, 'シリア', 'jp', '963');
INSERT INTO `area_code` VALUES (1824, '台湾、中国', 'jp', '886');
INSERT INTO `area_code` VALUES (1825, 'タジキスタン', 'jp', '992');
INSERT INTO `area_code` VALUES (1826, 'タンザニア', 'jp', '255');
INSERT INTO `area_code` VALUES (1827, 'タイ', 'jp', '66');
INSERT INTO `area_code` VALUES (1828, 'トーゴ', 'jp', '228');
INSERT INTO `area_code` VALUES (1829, 'トケラウ', 'jp', '690');
INSERT INTO `area_code` VALUES (1830, 'トンガ', 'jp', '676');
INSERT INTO `area_code` VALUES (1831, 'トリニダード・トバゴ', 'jp', '1868');
INSERT INTO `area_code` VALUES (1832, 'チュニジア', 'jp', '216');
INSERT INTO `area_code` VALUES (1833, '七面鳥', 'jp', '90');
INSERT INTO `area_code` VALUES (1834, 'トルクメニスタン', 'jp', '993');
INSERT INTO `area_code` VALUES (1835, 'タークス・カイコス諸島', 'jp', '1649');
INSERT INTO `area_code` VALUES (1836, 'ツバル', 'jp', '688');
INSERT INTO `area_code` VALUES (1837, 'ウガンダ', 'jp', '256');
INSERT INTO `area_code` VALUES (1838, 'ウクライナ', 'jp', '380');
INSERT INTO `area_code` VALUES (1839, 'アラブ首長国連邦', 'jp', '971');
INSERT INTO `area_code` VALUES (1840, 'イギリス', 'jp', '44');
INSERT INTO `area_code` VALUES (1841, 'アメリカ', 'jp', '1');
INSERT INTO `area_code` VALUES (1842, 'アメリカ領バージン諸島', 'jp', '1340');
INSERT INTO `area_code` VALUES (1843, 'ウルグアイ', 'jp', '598');
INSERT INTO `area_code` VALUES (1844, 'ウズベキスタン', 'jp', '998');
INSERT INTO `area_code` VALUES (1845, 'バヌアツ', 'jp', '678');
INSERT INTO `area_code` VALUES (1846, 'バチカン市国', 'jp', '379');
INSERT INTO `area_code` VALUES (1847, 'ベネズエラ', 'jp', '58');
INSERT INTO `area_code` VALUES (1848, 'ベトナム', 'jp', '84');
INSERT INTO `area_code` VALUES (1849, 'バージン諸島イギリス', 'jp', '1284');
INSERT INTO `area_code` VALUES (1850, 'ウォリス・フツナ諸島', 'jp', '681');
INSERT INTO `area_code` VALUES (1851, 'イエメン', 'jp', '967');
INSERT INTO `area_code` VALUES (1852, 'ザンビア', 'jp', '260');
INSERT INTO `area_code` VALUES (1853, 'ジンバブエ', 'jp', '263');

-- ----------------------------
-- Table structure for auto_list
-- ----------------------------
DROP TABLE IF EXISTS `auto_list`;
CREATE TABLE `auto_list`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `buy_user_id` int(11) NOT NULL DEFAULT 0 COMMENT '买方user_id',
  `sell_user_id` int(11) NOT NULL DEFAULT 0 COMMENT '卖方user_id',
  `currency_id` int(11) NOT NULL DEFAULT 0 COMMENT '币种id',
  `legal_id` int(11) NOT NULL DEFAULT 0 COMMENT '法币id',
  `min_price` decimal(20, 5) NOT NULL DEFAULT 0.00000 COMMENT '最低',
  `max_price` decimal(20, 5) NOT NULL DEFAULT 0.00000 COMMENT '最高',
  `min_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `max_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `need_second` int(11) NOT NULL DEFAULT 0,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `is_start` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auto_list
-- ----------------------------
INSERT INTO `auto_list` VALUES (1, 1085536, 1085535, 1, 3, 9000.00000, 9500.00000, 0.01000, 0.10000, 10, 1595609154, 1);

-- ----------------------------
-- Table structure for bank
-- ----------------------------
DROP TABLE IF EXISTS `bank`;
CREATE TABLE `bank`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `lang` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL COMMENT '语言',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '银行列表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bank
-- ----------------------------
INSERT INTO `bank` VALUES (1, '中国工商银行', 'zh');
INSERT INTO `bank` VALUES (2, '中国建设银行', 'zh');
INSERT INTO `bank` VALUES (3, '交通银行', 'zh');
INSERT INTO `bank` VALUES (4, '农村商业银行', 'zh');
INSERT INTO `bank` VALUES (5, '中国银行', 'zh');
INSERT INTO `bank` VALUES (6, '招商银行', 'zh');
INSERT INTO `bank` VALUES (7, '中国农业银行', 'zh');
INSERT INTO `bank` VALUES (8, '民生银行', 'zh');
INSERT INTO `bank` VALUES (9, '中国邮政储蓄银行', 'zh');
INSERT INTO `bank` VALUES (10, '华夏银行', 'zh');
INSERT INTO `bank` VALUES (11, '广发银行', 'zh');

-- ----------------------------
-- Table structure for boss_account
-- ----------------------------
DROP TABLE IF EXISTS `boss_account`;
CREATE TABLE `boss_account`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `p_uid` int(11) NULL DEFAULT NULL COMMENT '父亲id',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态，1已申请 2:已激活',
  `invite_code` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邀请码',
  `total_invited` mediumint(9) NULL DEFAULT 0 COMMENT '邀请成为boss用户数',
  `total_active` mediumint(9) NULL DEFAULT 0 COMMENT '下线激活总人数',
  `total_profit` decimal(25, 8) NULL DEFAULT 0.00000000 COMMENT '总收益',
  `balance` decimal(25, 8) NULL DEFAULT 0.00000000 COMMENT '账户余额',
  `parent_id_array` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'json 祖宗uid数组 从父亲开始',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of boss_account
-- ----------------------------

-- ----------------------------
-- Table structure for boss_account_log
-- ----------------------------
DROP TABLE IF EXISTS `boss_account_log`;
CREATE TABLE `boss_account_log`  (
  `id` int(11) UNSIGNED NOT NULL,
  `boss_account_id` int(11) NULL DEFAULT NULL,
  `key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `amount` decimal(25, 8) NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `created_at` datetime NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of boss_account_log
-- ----------------------------

-- ----------------------------
-- Table structure for boss_account_relation
-- ----------------------------
DROP TABLE IF EXISTS `boss_account_relation`;
CREATE TABLE `boss_account_relation`  (
  `id` int(11) UNSIGNED NOT NULL,
  `uid` int(11) UNSIGNED NULL DEFAULT NULL,
  `relatived_uid` int(11) UNSIGNED NULL DEFAULT NULL,
  `type` tinyint(1) UNSIGNED NULL DEFAULT NULL COMMENT '1:parent 2:child',
  `generation` tinyint(2) UNSIGNED NULL DEFAULT NULL COMMENT '第几代关系，父子为第一代',
  `created_at` datetime NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of boss_account_relation
-- ----------------------------

-- ----------------------------
-- Table structure for boss_account_return_fail
-- ----------------------------
DROP TABLE IF EXISTS `boss_account_return_fail`;
CREATE TABLE `boss_account_return_fail`  (
  `id` int(11) NOT NULL,
  `account_id` int(11) NULL DEFAULT NULL,
  `fail_type` tinyint(1) NULL DEFAULT NULL COMMENT '1:未激活，2:拉不够人',
  `relative_account_id` int(11) NULL DEFAULT NULL,
  `generation` tinyint(4) NULL DEFAULT NULL COMMENT '冗余字段，方便处理',
  `amount` decimal(25, 8) NULL DEFAULT NULL COMMENT '反佣数',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '1:未处理，2:已处理',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of boss_account_return_fail
-- ----------------------------

-- ----------------------------
-- Table structure for c2c_deal
-- ----------------------------
DROP TABLE IF EXISTS `c2c_deal`;
CREATE TABLE `c2c_deal`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `legal_deal_send_id` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `seller_id` int(11) NOT NULL DEFAULT 0 COMMENT '发布方用户id',
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `is_sure` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 未完成 1 已完成  2取消  3已付款',
  `create_time` int(11) NOT NULL DEFAULT 0,
  `update_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of c2c_deal
-- ----------------------------

-- ----------------------------
-- Table structure for c2c_deal_send
-- ----------------------------
DROP TABLE IF EXISTS `c2c_deal_send`;
CREATE TABLE `c2c_deal_send`  (
  `id` int(10) UNSIGNED NOT NULL,
  `seller_id` int(11) NOT NULL DEFAULT 0 COMMENT '发布方用户id',
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `type` enum('buy','sell') CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'sell',
  `way` enum('bank','we_chat','ali_pay') CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'bank',
  `price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `total_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `surplus_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `min_number` decimal(20, 5) NOT NULL DEFAULT 0.00000 COMMENT '最小购买量',
  `is_done` tinyint(4) NOT NULL DEFAULT 0 COMMENT ' 0 未完成  1完成    2 24小时未交易取消',
  `create_time` int(11) NOT NULL DEFAULT 0
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of c2c_deal_send
-- ----------------------------

-- ----------------------------
-- Table structure for candy_transfer
-- ----------------------------
DROP TABLE IF EXISTS `candy_transfer`;
CREATE TABLE `candy_transfer`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `from_user_id` int(10) UNSIGNED NOT NULL COMMENT '转出用户id',
  `to_user_id` int(10) UNSIGNED NOT NULL COMMENT '转入用户id',
  `transfer_qty` decimal(20, 6) UNSIGNED NOT NULL COMMENT '转账数量',
  `transfer_rate` decimal(20, 2) UNSIGNED NOT NULL COMMENT '手续费率(百分比)',
  `transfer_fee` decimal(20, 6) UNSIGNED NOT NULL COMMENT '手续费',
  `create_time` int(10) UNSIGNED NOT NULL COMMENT '转账时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '糖果转账' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of candy_transfer
-- ----------------------------

-- ----------------------------
-- Table structure for chain_hashes
-- ----------------------------
DROP TABLE IF EXISTS `chain_hashes`;
CREATE TABLE `chain_hashes`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '币种代码',
  `txid` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '链上交易hash',
  `amount` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '转账金额',
  `sender` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '转出地址',
  `recipient` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '转入地址',
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '钱包链哈希表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chain_hashes
-- ----------------------------

-- ----------------------------
-- Table structure for charge_req
-- ----------------------------
DROP TABLE IF EXISTS `charge_req`;
CREATE TABLE `charge_req`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NOT NULL,
  `amount` decimal(15, 8) NOT NULL COMMENT '金额数量',
  `user_account` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `status` tinyint(4) NOT NULL COMMENT '状态：1未审核 2已完成加钱 3已拒绝 4完成不加钱',
  `currency_id` int(11) NOT NULL COMMENT '币ID',
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '备注',
  `created_at` datetime NOT NULL COMMENT '提交时间',
  `updated_at` datetime NOT NULL COMMENT '审核时间',
  `is_bank` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1银行卡充值  0币充值',
  `daozhang_num` decimal(20, 8) NOT NULL COMMENT '到账金额',
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `warn` int(11) NOT NULL DEFAULT 0 COMMENT '充值提醒',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `id`(`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '充值记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of charge_req
-- ----------------------------

-- ----------------------------
-- Table structure for chat_log
-- ----------------------------
DROP TABLE IF EXISTS `chat_log`;
CREATE TABLE `chat_log`  (
  `id` int(10) UNSIGNED NOT NULL,
  `type` tinyint(3) NOT NULL DEFAULT 1 COMMENT '1,文字 2,图片 3,视频,4,日期',
  `content` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `from_user` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '发送人',
  `to_user` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '接收人',
  `created_at` timestamp NULL DEFAULT NULL COMMENT '发送时间',
  `updated_at` timestamp NULL DEFAULT NULL,
  `trade_type` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '交易类型0.c2c',
  `trade_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '交易的id',
  `readed` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否已读0,未读。1，已读'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'im聊天记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_log
-- ----------------------------

-- ----------------------------
-- Table structure for coin_trade
-- ----------------------------
DROP TABLE IF EXISTS `coin_trade`;
CREATE TABLE `coin_trade`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `u_id` int(11) UNSIGNED NULL DEFAULT NULL,
  `currency_id` int(11) NULL DEFAULT NULL,
  `legal_id` int(11) NULL DEFAULT NULL,
  `type` tinyint(4) UNSIGNED NULL DEFAULT NULL COMMENT '1:buy 2:sell',
  `target_price` decimal(20, 8) NULL DEFAULT NULL COMMENT '目标价格',
  `trade_price` decimal(20, 8) NULL DEFAULT NULL COMMENT '交易当前价格',
  `trade_amount` decimal(20, 8) NULL DEFAULT NULL COMMENT '币数量',
  `charge_fee` decimal(10, 6) NULL DEFAULT NULL COMMENT '手续费',
  `status` tinyint(4) UNSIGNED NULL DEFAULT 1 COMMENT '状态 1 交易中 2 已完成',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '钱包兑换表' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of coin_trade
-- ----------------------------

-- ----------------------------
-- Table structure for conversion
-- ----------------------------
DROP TABLE IF EXISTS `conversion`;
CREATE TABLE `conversion`  (
  `id` int(11) UNSIGNED NOT NULL,
  `form_currency_id` int(11) NOT NULL,
  `to_currency_id` int(11) NOT NULL,
  `num` decimal(20, 4) NOT NULL,
  `fee` decimal(20, 4) NOT NULL,
  `sj_num` decimal(20, 4) NOT NULL,
  `create_time` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of conversion
-- ----------------------------

-- ----------------------------
-- Table structure for currency
-- ----------------------------
DROP TABLE IF EXISTS `currency`;
CREATE TABLE `currency`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '币ID，9999为银行卡',
  `name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `get_address` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `sort` int(11) NOT NULL DEFAULT 0,
  `logo` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `is_display` tinyint(4) NOT NULL DEFAULT 0,
  `min_number` decimal(23, 8) NOT NULL DEFAULT 0.00000000 COMMENT '最小提币数量',
  `max_number` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '最大提币数量',
  `rate` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '费率',
  `is_lever` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否杠杆币 0否 1是',
  `is_legal` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否法币 0否 1是',
  `is_match` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否撮合交易 0否 1是',
  `is_micro` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否微交易 0.否1是',
  `insurancable` tinyint(4) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否可买保险',
  `show_legal` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否显示法币商家 0否 1是',
  `type` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '基于哪个区块链',
  `black_limt` int(11) NOT NULL DEFAULT 0 COMMENT '币种黑名单限制数量',
  `key` varchar(1024) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `contract_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `total_account` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `collect_account` varchar(300) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '0' COMMENT '归拢地址',
  `currency_decimals` int(11) NULL DEFAULT NULL,
  `rmb_relation` decimal(23, 2) NOT NULL DEFAULT 0.00 COMMENT '折合人民币比例',
  `decimal_scale` int(11) NOT NULL DEFAULT 18 COMMENT '发布小数点',
  `chain_fee` decimal(20, 8) NOT NULL DEFAULT 0.00000000,
  `price` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '价值(美元)',
  `micro_trade_fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '微交易手续费%',
  `micro_min` decimal(20, 0) NULL DEFAULT 0 COMMENT '最小下单数量',
  `micro_max` decimal(20, 0) NULL DEFAULT 0 COMMENT '最大下单数量',
  `micro_holdtrade_max` int(11) NOT NULL DEFAULT 0 COMMENT '最大持仓笔数',
  `create_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `name`(`name`) USING BTREE,
  INDEX `name_2`(`name`, `is_display`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10000 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '币种表 ' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of currency
-- ----------------------------
INSERT INTO `currency` VALUES (1, 'BTC', '', 12, '/xm/1613786496962262.png', 1, 0.00001000, 10.00000000, 0.0100, 1, 1, 1, 0, 1, 1, 'btc', 0, '0', '{\"BTC\":\"3J714Z3h9PBDBDzPjBN5fkNn7xKxrubNr3\",\"ERC20\":\"testaaaaaaaaaaaa\",\"HEC0\":\"testnnnnnnnnnnnnnnn\"}', '0', '0', 8, 6.49, 8, 0.00005000, 38627.73000000, 1.00, 100, 1000, 10, 0);
INSERT INTO `currency` VALUES (2, 'ETH', '', 3, '/xm/1613786513998262.png', 1, 0.01000000, 100000.00000000, 1.0000, 1, 1, 1, 0, 1, 1, 'eth', 0, '0', '{\"ETH\":\"0x1A151eb8981dBe90f154Ee0128653501c747024A\",\"HEC0\":null}', '0', '0', 18, 6.49, 18, 0.00100000, 2824.82000000, 0.00, 0, 0, 10, 0);
INSERT INTO `currency` VALUES (3, 'USDT', '', 0, '/xm/1633932293311453.png', 1, 100.00000000, 1000000.00000000, 1.0000, 1, 1, 1, 1, 1, 1, 'usdt', 0, '0', '{\"ERC20\":\"0x1A151eb8981dBe90f154Ee0128653501c747024A\",\"OMNI\":\"3J714Z3h9PBDBDzPjBN5fkNn7xKxrubNr3\",\"TRC20\":\"TVjBae3qQD4q2yTeWvZ49EUBC2NWRsQHtq\"}', '0', '0', 8, 6.49, 8, 0.00005000, 1.00000000, 0.00, 10, 10000000, 10, 0);
INSERT INTO `currency` VALUES (5, 'XRP', '', 0, '/xm/5f87391dce40926.png', 1, 0.00000000, 0.00000000, 0.0000, 0, 0, 0, 0, 0, 0, 'xrp', 0, '1', '0', '1', '0', 6, 7.09, 6, 0.00000000, 0.62040000, 0.00, 0, 0, 0, 1543390528);
INSERT INTO `currency` VALUES (6, 'LTC', '', 0, '/xm/5f87397132a8b02.png', 1, 1.00000000, 100000.00000000, 0.0100, 0, 0, 1, 0, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 7.09, 18, 0.00100000, 100.74000000, 0.00, 0, 0, 10, 1543390777);
INSERT INTO `currency` VALUES (8, 'EOS', '', 0, '/xm/5f8738fd439bc57.png', 1, 0.00000001, 0.00000000, 1.0000, 1, 0, 1, 1, 0, 0, 'erc20', 0, '1', '{\"EOS\":\"a65a5v1a655v6a6a65a5665\"}', '1', '0', 18, 6.37, 18, 0.00000000, 2.26300000, 0.00, 0, 0, 0, 1543390917);
INSERT INTO `currency` VALUES (10, 'BCH', '', 0, '/xm/5fc.png', 1, 50.00000000, 100.00000000, 1.0000, 0, 0, 1, 0, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 7.09, 18, 0.00100000, 295.70000000, 1.00, 0, 0, 0, 1558431228);
INSERT INTO `currency` VALUES (11, 'ETC', '', 0, '/xm/5f87382.png', 1, 0.00000000, 0.00000000, 0.0500, 0, 0, 1, 0, 0, 0, 'erc20', 0, '0', '1CNYJKynh2VztXMEiaU88Wv58RuJw7Hhkn', '1', '0', 18, 7.09, 18, 0.00100000, 29.18990000, 0.00, 1000, 50000, 1000, 1558489545);
INSERT INTO `currency` VALUES (12, 'DF', '', 0, '/xm/1587541168534941.png', 1, 0.00000000, 0.00000000, 0.0500, 0, 0, 1, 0, 0, 0, 'btc', 0, '0', '0', '1', '0', 18, 7.09, 18, 0.00100000, 0.20280000, 0.00, 1, 50000, 1000, 1558489545);
INSERT INTO `currency` VALUES (14, 'QTUM', '', 0, '/xm/1613786371999791.png', 1, 0.01000000, 10.00000000, 0.0005, 0, 0, 1, 0, 0, 0, 'erc20', 0, '0', '', '0', '0', 8, 7.09, 8, 0.00005000, 5.90450000, 1.00, 1, 500000, 500000, 0);
INSERT INTO `currency` VALUES (15, 'IOTA', '', 0, '/xm/1594057379245582.png', 1, 0.01000000, 10.00000000, 0.0005, 0, 0, 1, 0, 0, 0, 'erc20', 0, '0', '', '0', '0', 8, 7.09, 8, 0.00005000, 0.57340000, 1.00, 1, 500000, 500000, 0);
INSERT INTO `currency` VALUES (16, 'NEO', '', 0, '/xm/1613790589852490.png', 1, 50.00000000, 100.00000000, 1.0000, 0, 0, 1, 0, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 7.09, 18, 0.00100000, 18.22000000, 1.00, 1, 0, 0, 1558431228);
INSERT INTO `currency` VALUES (19, 'NAS', '', 0, '/xm/1613791148984962.png', 1, 50.00000000, 100.00000000, 1.0000, 0, 0, 0, 0, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 7.09, 18, 0.00100000, 0.18630000, 1.00, 1, 0, 0, 1558431228);
INSERT INTO `currency` VALUES (21, 'ELA', '', 0, '/xm/1613791952263794.png', 1, 50.00000000, 100.00000000, 1.0000, 0, 0, 0, 0, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 7.09, 18, 0.00100000, 2.82460000, 1.00, 1, 0, 0, 1558431228);
INSERT INTO `currency` VALUES (23, 'SNT', '', 0, '/xm/1613791517116091.png', 1, 50.00000000, 100.00000000, 1.0000, 1, 1, 1, 1, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 6.37, 18, 0.00100000, 0.05614400, 1.00, 10, 10000, 0, 1558431228);
INSERT INTO `currency` VALUES (27, 'WICC', '', 9, '/xm/1613789996866324.png', 1, 50.00000000, 100.00000000, 1.0000, 0, 0, 0, 0, 0, 0, 'erc20', 0, '0', '0', '1', '0', 18, 6.59, 18, 0.00100000, 0.12020000, 1.00, 1, 0, 0, 1558431228);
INSERT INTO `currency` VALUES (29, 'LINK', '', 10, '/xm/1594057337689924.png', 1, 10.00000000, 100.00000000, 0.0000, 0, 0, 0, 0, 0, 0, 'btc', 0, '', '', '', '0', NULL, 7.09, 18, 0.00000000, 33.94260000, 0.00, 0, 0, 10, 0);
INSERT INTO `currency` VALUES (30, 'CBK', '', 1, '/xm/1597666452893325.png', 1, 20.00000000, 100.00000000, 1.0000, 1, 0, 1, 0, 0, 0, 'erc20', 0, '', '', '', '0', NULL, 7.09, 18, 0.00000000, 0.50000000, 0.00, 10, 100, 0, 0);
INSERT INTO `currency` VALUES (33, 'kkt', '', 1, '', 1, 10.00000000, 10000.00000000, 2.0000, 1, 0, 1, 1, 0, 0, 'erc20', 0, '', '', '', '0', NULL, 6.37, 18, 0.00000000, 5.00000000, 0.00, 1, 100, 1000, 0);
INSERT INTO `currency` VALUES (34, 'ACT', '', 0, '', 1, 0.00000000, 0.00000000, 0.0500, 0, 0, 1, 0, 0, 0, 'erc20', 0, '', '0', '', '0', NULL, 6.37, 18, 0.00100000, 0.00633800, 0.00, 1000, 50000, 1000, 0);
INSERT INTO `currency` VALUES (9999, 'bank', '', 0, '/xm/1633932293311453.png', 1, 0.00000000, 0.00000000, 0.0500, 0, 0, 1, 0, 0, 0, 'erc20', 0, '', '0', '', '0', NULL, 6.37, 18, 0.00100000, 0.00633800, 0.00, 1000, 50000, 1000, 0);

-- ----------------------------
-- Table structure for currency_deposit
-- ----------------------------
DROP TABLE IF EXISTS `currency_deposit`;
CREATE TABLE `currency_deposit`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `currency_id` int(11) NOT NULL,
  `day` smallint(6) NULL DEFAULT NULL,
  `save_min` decimal(20, 8) NULL DEFAULT 0.00000000,
  `total_interest_rate` tinyint(4) NULL DEFAULT NULL COMMENT '百分比',
  `created_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'usdt理财表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of currency_deposit
-- ----------------------------
INSERT INTO `currency_deposit` VALUES (11, 3, 90, 100000.00000000, 12, '2021-03-11 23:01:25');
INSERT INTO `currency_deposit` VALUES (12, 3, 60, 50000.00000000, 9, '2021-03-11 23:01:44');
INSERT INTO `currency_deposit` VALUES (13, 3, 30, 30000.00000000, 7, '2021-03-11 23:02:12');
INSERT INTO `currency_deposit` VALUES (14, 3, 15, 20000.00000000, 5, '2021-03-11 23:02:38');
INSERT INTO `currency_deposit` VALUES (15, 3, 7, 5000.00000000, 4, '2021-03-11 23:03:12');

-- ----------------------------
-- Table structure for currency_deposit_order
-- ----------------------------
DROP TABLE IF EXISTS `currency_deposit_order`;
CREATE TABLE `currency_deposit_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `u_id` int(11) NOT NULL,
  `currency_id` int(11) NOT NULL,
  `amount` decimal(20, 8) NOT NULL COMMENT '存款数量',
  `day_rate` decimal(10, 4) NOT NULL COMMENT '日利率',
  `total_rate` decimal(10, 4) NULL DEFAULT NULL,
  `total_interest` decimal(20, 8) NULL DEFAULT 0.00000000 COMMENT '总利息',
  `last_settle_time` date NULL DEFAULT NULL COMMENT '上次结息时间',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `end_at` date NULL DEFAULT NULL COMMENT '结束日期',
  `start_at` date NULL DEFAULT NULL COMMENT '开始时间',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '1:进行中 2：已结束',
  `is_cancel` tinyint(1) NULL DEFAULT NULL COMMENT '是否毁约',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of currency_deposit_order
-- ----------------------------

-- ----------------------------
-- Table structure for currency_matches
-- ----------------------------
DROP TABLE IF EXISTS `currency_matches`;
CREATE TABLE `currency_matches`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `legal_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '法币id',
  `currency_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '币种id',
  `is_display` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否显示',
  `market_from` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0.无,1.交易所,2.火币接口',
  `open_transaction` tinyint(4) NOT NULL DEFAULT 0 COMMENT '开启撮合交易',
  `open_lever` tinyint(4) NOT NULL DEFAULT 0 COMMENT '开启合约交易',
  `open_microtrade` tinyint(4) NOT NULL DEFAULT 0 COMMENT '开启微交易',
  `open_coin_trade` tinyint(4) NOT NULL COMMENT '开启币币交易',
  `sort` int(11) NOT NULL DEFAULT 0 COMMENT '排序',
  `micro_trade_fee` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '微交易手续费(百分比)',
  `lever_share_num` decimal(20, 8) NOT NULL DEFAULT 1.00000000 COMMENT '每手折合数量',
  `spread` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '点差',
  `overnight` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '隔夜费',
  `lever_trade_fee` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '交易手续费(百分比)',
  `lever_min_share` int(11) UNSIGNED NOT NULL DEFAULT 1 COMMENT '合约交易最低手数',
  `lever_max_share` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '合约交易最高手数',
  `fluctuate_min` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '行情波动最小值',
  `fluctuate_max` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '行情波动最大值',
  `risk_group_result` tinyint(4) NOT NULL DEFAULT 0 COMMENT '群控结果',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = ' 币种关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of currency_matches
-- ----------------------------
INSERT INTO `currency_matches` VALUES (2, 3, 1, 1, 2, 1, 1, 1, 1, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 100000, 0.01000000, 0.09000000, 0, 1621870968);
INSERT INTO `currency_matches` VALUES (3, 3, 2, 1, 2, 1, 1, 1, 1, 0, 0.00, 0.20000000, 0.5000, 0.0000, 0.0000, 1, 2500, 15.00100000, 45.00900000, 0, 1621870983);
INSERT INTO `currency_matches` VALUES (5, 3, 5, 1, 2, 1, 1, 1, 0, 0, 0.00, 100.00000000, 0.1000, 0.0000, 0.0000, 1, 5000, 0.03000000, 0.09600000, 0, 1621870992);
INSERT INTO `currency_matches` VALUES (6, 3, 6, 1, 2, 1, 1, 1, 1, 0, 0.00, 2.00000000, 0.3000, 0.0000, 0.0000, 1, 1000, 0.00100000, 0.00900000, 0, 1621871001);
INSERT INTO `currency_matches` VALUES (8, 3, 8, 1, 2, 1, 1, 1, 0, 0, 0.00, 10.00000000, 0.1000, 0.0000, 0.0000, 1, 3000, 0.61000000, 0.99000000, 0, 1621871012);
INSERT INTO `currency_matches` VALUES (9, 3, 9, 0, 0, 0, 0, 0, 0, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 0, 0.00000000, 0.00000000, 0, 1555681832);
INSERT INTO `currency_matches` VALUES (10, 3, 10, 1, 2, 0, 1, 1, 0, 0, 0.00, 0.50000000, 0.5000, 0.0000, 0.0000, 1, 1000, 10.00100000, 35.00900000, 0, 1621871030);
INSERT INTO `currency_matches` VALUES (11, 3, 11, 1, 2, 0, 1, 1, 1, 0, 0.00, 10.00000000, 0.1000, 0.0000, 0.0000, 1, 1500, 0.00100000, 0.00900000, 0, 1621871049);
INSERT INTO `currency_matches` VALUES (14, 3, 14, 1, 2, 1, 1, 0, 1, 0, 0.00, 50.00000000, 0.8300, 0.0010, 0.0960, 1, 1000000, 0.07800000, 0.09000000, 0, 1621513793);
INSERT INTO `currency_matches` VALUES (16, 3, 15, 1, 2, 0, 1, 0, 1, 0, 0.00, 1.00000000, 0.2300, 0.0010, 0.0800, 1, 100, 1.00000000, 0.00000000, 0, 1594056372);
INSERT INTO `currency_matches` VALUES (17, 3, 16, 1, 2, 1, 1, 1, 1, 0, 0.00, 1.00000000, 0.2300, 0.0000, 0.0000, 1, 100, 1.00000000, 0.00000000, 0, 1621513835);
INSERT INTO `currency_matches` VALUES (19, 3, 19, 1, 2, 1, 1, 1, 1, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 0, 1.00000000, 0.00000000, 1, 1621513847);
INSERT INTO `currency_matches` VALUES (21, 3, 21, 1, 2, 1, 1, 0, 1, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 0, 1.00000000, 0.00000000, 0, 1621513858);
INSERT INTO `currency_matches` VALUES (23, 3, 23, 1, 2, 1, 1, 0, 1, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 10, 1.00000000, 0.00000000, 0, 1621513873);
INSERT INTO `currency_matches` VALUES (24, 3, 27, 1, 2, 1, 1, 1, 1, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 0, 1.00000000, 0.00000000, 0, 1621513885);
INSERT INTO `currency_matches` VALUES (25, 23, 3, 1, 2, 1, 1, 1, 0, 0, 0.00, 1.00000000, 0.0000, 0.0000, 0.0000, 1, 50, 0.00100000, 0.00500000, 0, 1654158070);

-- ----------------------------
-- Table structure for currency_quotation
-- ----------------------------
DROP TABLE IF EXISTS `currency_quotation`;
CREATE TABLE `currency_quotation`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `match_id` int(11) NOT NULL DEFAULT 0 COMMENT '交易对id',
  `legal_id` int(11) NOT NULL DEFAULT 0,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `change` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '涨跌幅 带+ - 号',
  `volume` decimal(20, 5) NOT NULL DEFAULT 0.00000 COMMENT '成交量',
  `now_price` decimal(20, 5) NOT NULL DEFAULT 0.00000 COMMENT '当前价位',
  `add_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '币种价格表' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of currency_quotation
-- ----------------------------
INSERT INTO `currency_quotation` VALUES (1, 2, 3, 1, '+3.66', 9568.16187, 40406.58000, 1650967044);
INSERT INTO `currency_quotation` VALUES (2, 3, 3, 2, '+4.41', 104265.79970, 2995.97000, 1650967044);
INSERT INTO `currency_quotation` VALUES (3, 5, 3, 5, '+1.87', 33256023.35938, 0.68034, 1650967044);
INSERT INTO `currency_quotation` VALUES (4, 6, 3, 6, '+2.50', 56535.33258, 104.42000, 1650967044);
INSERT INTO `currency_quotation` VALUES (5, 8, 3, 8, '+4.67', 2394193.41830, 2.40720, 1650967044);
INSERT INTO `currency_quotation` VALUES (6, 9, 3, 9, '+1.28', 312020.86152, 54.46170, 1636649752);
INSERT INTO `currency_quotation` VALUES (7, 10, 3, 10, '+4.29', 5391.85016, 320.94000, 1650967044);
INSERT INTO `currency_quotation` VALUES (8, 11, 3, 11, '+3.23', 106934.62471, 33.35030, 1650967044);
INSERT INTO `currency_quotation` VALUES (9, 12, 3, 12, '+2.12', 2291397.09044, 1.27390, 1636649752);
INSERT INTO `currency_quotation` VALUES (10, 13, 3, 13, '+7.80', 123934.19019, 48.91000, 1636383401);
INSERT INTO `currency_quotation` VALUES (11, 14, 3, 14, '+2.38', 38946.08236, 6.48620, 1650967044);
INSERT INTO `currency_quotation` VALUES (12, 15, 1, 2, '+0.15', 7410.62940, 0.02569, 1594056590);
INSERT INTO `currency_quotation` VALUES (13, 16, 3, 15, '+2.27', 178326.38238, 0.64300, 1650967044);
INSERT INTO `currency_quotation` VALUES (14, 17, 3, 16, '+4.02', 5502.00785, 20.19000, 1650967044);
INSERT INTO `currency_quotation` VALUES (15, 18, 3, 17, '-0.59', 158481.37356, 0.16830, 1636383405);
INSERT INTO `currency_quotation` VALUES (16, 19, 3, 19, '+2.77', 340893.19846, 0.19630, 1650967044);
INSERT INTO `currency_quotation` VALUES (17, 20, 3, 20, '0.00', 81265.50399, 0.05230, 1594058397);
INSERT INTO `currency_quotation` VALUES (18, 21, 3, 21, '+11.44', 44987.43414, 2.94560, 1650967044);
INSERT INTO `currency_quotation` VALUES (19, 22, 3, 22, '+0.22', 61323.08943, 25.31610, 1636649752);
INSERT INTO `currency_quotation` VALUES (20, 23, 3, 23, '+1.94', 929908.43945, 0.06159, 1650967044);
INSERT INTO `currency_quotation` VALUES (21, 24, 3, 27, '+1.32', 2751574.21960, 0.13020, 1650967044);
INSERT INTO `currency_quotation` VALUES (22, 25, 3, 28, '+0.30', 106810969.46131, 0.10462, 1636649752);
INSERT INTO `currency_quotation` VALUES (23, 0, 3, 4, '+2.92', 110075771.95406, 1.24878, 1636383375);
INSERT INTO `currency_quotation` VALUES (24, 0, 3, 18, '+5.72', 1201104.59274, 33.99190, 1636383335);
INSERT INTO `currency_quotation` VALUES (25, 0, 3, 24, '-1.09', 106011.49199, 52.39180, 1636649752);
INSERT INTO `currency_quotation` VALUES (26, 0, 3, 25, '+0.55', 158049.48475, 12.02810, 1636649752);
INSERT INTO `currency_quotation` VALUES (27, 0, 3, 26, '+0.46', 38447394048656.74000, 0.00000, 1636649752);
INSERT INTO `currency_quotation` VALUES (28, 0, 3, 29, '-0.34', 105433.21318, 17.18560, 1636649752);
INSERT INTO `currency_quotation` VALUES (29, 25, 23, 3, '', 0.00000, 0.00000, 1654156879);

-- ----------------------------
-- Table structure for exception_log
-- ----------------------------
DROP TABLE IF EXISTS `exception_log`;
CREATE TABLE `exception_log`  (
  `id` int(11) NOT NULL,
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `message` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `created_at` datetime NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of exception_log
-- ----------------------------

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs`  (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of failed_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for false_data
-- ----------------------------
DROP TABLE IF EXISTS `false_data`;
CREATE TABLE `false_data`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `price` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT 'log',
  `time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of false_data
-- ----------------------------

-- ----------------------------
-- Table structure for feedback
-- ----------------------------
DROP TABLE IF EXISTS `feedback`;
CREATE TABLE `feedback`  (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `content` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `create_time` int(11) NOT NULL DEFAULT 0,
  `reply_time` int(11) NOT NULL DEFAULT 0,
  `reply_content` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `is_reply` tinyint(4) NOT NULL DEFAULT 0
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of feedback
-- ----------------------------

-- ----------------------------
-- Table structure for flash_against
-- ----------------------------
DROP TABLE IF EXISTS `flash_against`;
CREATE TABLE `flash_against`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `left_currency_id` int(11) NOT NULL,
  `right_currency_id` int(11) NOT NULL,
  `num` decimal(25, 8) NOT NULL,
  `fee` decimal(25, 8) NULL DEFAULT NULL,
  `absolute_quantity` decimal(25, 8) NOT NULL,
  `market_price` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '当时的行情价格',
  `price` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '用户输入的兑换价格价格',
  `status` tinyint(2) NOT NULL DEFAULT 0 COMMENT '状态 0 审核中 ：1成功 ：2 失败',
  `review_time` int(11) NULL DEFAULT NULL,
  `create_time` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flash_against
-- ----------------------------

-- ----------------------------
-- Table structure for gd_order
-- ----------------------------
DROP TABLE IF EXISTS `gd_order`;
CREATE TABLE `gd_order`  (
  `id` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `gd_user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `value` int(11) NOT NULL,
  `day_max_value` int(11) NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gd_order
-- ----------------------------

-- ----------------------------
-- Table structure for gd_user
-- ----------------------------
DROP TABLE IF EXISTS `gd_user`;
CREATE TABLE `gd_user`  (
  `id` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `total_profit_rate` decimal(10, 2) NOT NULL,
  `three_week_profit` decimal(10, 2) NOT NULL,
  `total_day` mediumint(9) NOT NULL,
  `trade_count` mediumint(9) NOT NULL,
  `total_follower` int(11) NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gd_user
-- ----------------------------

-- ----------------------------
-- Table structure for historical_data
-- ----------------------------
DROP TABLE IF EXISTS `historical_data`;
CREATE TABLE `historical_data`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `start_time` int(11) NOT NULL DEFAULT 0,
  `end_time` int(11) NOT NULL DEFAULT 0,
  `data` varchar(500) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of historical_data
-- ----------------------------
INSERT INTO `historical_data` VALUES (1, 'day', 1585324800, 1585411200, '{\"timestamp\":1585324800,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (2, 'day', 1585411200, 1585497600, '{\"timestamp\":1585411200,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (3, 'week', 1584892800, 1585555506, '{\"timestamp\":1584892800,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (4, 'day', 1585411200, 1585497600, '{\"timestamp\":1585411200,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (5, 'week', 1584892800, 1585563708, '{\"timestamp\":1584892800,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (6, 'day', 1620597600, 1620684000, '{\"timestamp\":1620597600,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (7, 'day', 1620597600, 1620684000, '{\"timestamp\":1620597600,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (8, 'day', 1620597600, 1620684000, '{\"timestamp\":1620597600,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (9, 'day', 1620597600, 1620684000, '{\"timestamp\":1620597600,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');
INSERT INTO `historical_data` VALUES (10, 'day', 1620684000, 1620770400, '{\"timestamp\":1620684000,\"open\":0,\"hight\":0,\"low\":0,\"close\":0,\"volume\":0}');

-- ----------------------------
-- Table structure for huobi_symbols
-- ----------------------------
DROP TABLE IF EXISTS `huobi_symbols`;
CREATE TABLE `huobi_symbols`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `base-currency` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `quote-currency` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `price-precision` int(11) NOT NULL DEFAULT 0,
  `amount-precision` int(11) NOT NULL DEFAULT 0,
  `symbol-partition` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `symbol` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 411 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '火币币代码' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of huobi_symbols
-- ----------------------------
INSERT INTO `huobi_symbols` VALUES (1, 'btc', 'usdt', 2, 4, 'main', 'btcusdt');
INSERT INTO `huobi_symbols` VALUES (2, 'bch', 'usdt', 2, 4, 'main', 'bchusdt');
INSERT INTO `huobi_symbols` VALUES (3, 'eth', 'usdt', 2, 4, 'main', 'ethusdt');
INSERT INTO `huobi_symbols` VALUES (4, 'etc', 'usdt', 4, 4, 'main', 'etcusdt');
INSERT INTO `huobi_symbols` VALUES (5, 'SHH\r\n', 'usdt', 2, 4, 'main', 'ltcusdt');
INSERT INTO `huobi_symbols` VALUES (6, 'eos', 'usdt', 4, 4, 'main', 'eosusdt');
INSERT INTO `huobi_symbols` VALUES (7, 'xrp', 'usdt', 4, 2, 'main', 'xrpusdt');
INSERT INTO `huobi_symbols` VALUES (8, 'omg', 'usdt', 4, 4, 'main', 'omgusdt');
INSERT INTO `huobi_symbols` VALUES (9, 'dash', 'usdt', 2, 4, 'main', 'dashusdt');
INSERT INTO `huobi_symbols` VALUES (10, 'zec', 'usdt', 2, 4, 'main', 'zecusdt');
INSERT INTO `huobi_symbols` VALUES (11, 'ada', 'usdt', 6, 4, 'main', 'adausdt');
INSERT INTO `huobi_symbols` VALUES (12, 'steem', 'usdt', 4, 4, 'innovation', 'steemusdt');
INSERT INTO `huobi_symbols` VALUES (13, 'iota', 'usdt', 4, 4, 'main', 'iotausdt');
INSERT INTO `huobi_symbols` VALUES (14, 'ocn', 'usdt', 8, 4, 'innovation', 'ocnusdt');
INSERT INTO `huobi_symbols` VALUES (15, 'soc', 'usdt', 4, 2, 'innovation', 'socusdt');
INSERT INTO `huobi_symbols` VALUES (16, 'ctxc', 'usdt', 4, 4, 'innovation', 'ctxcusdt');
INSERT INTO `huobi_symbols` VALUES (17, 'act', 'usdt', 4, 2, 'innovation', 'actusdt');
INSERT INTO `huobi_symbols` VALUES (18, 'btm', 'usdt', 4, 2, 'innovation', 'btmusdt');
INSERT INTO `huobi_symbols` VALUES (19, 'bts', 'usdt', 4, 2, 'innovation', 'btsusdt');
INSERT INTO `huobi_symbols` VALUES (20, 'ont', 'usdt', 4, 4, 'innovation', 'ontusdt');
INSERT INTO `huobi_symbols` VALUES (21, 'iost', 'usdt', 6, 4, 'innovation', 'iostusdt');
INSERT INTO `huobi_symbols` VALUES (22, 'ht', 'usdt', 4, 2, 'main', 'htusdt');
INSERT INTO `huobi_symbols` VALUES (23, 'trx', 'usdt', 6, 2, 'innovation', 'trxusdt');
INSERT INTO `huobi_symbols` VALUES (24, 'dta', 'usdt', 8, 4, 'innovation', 'dtausdt');
INSERT INTO `huobi_symbols` VALUES (25, 'neo', 'usdt', 2, 4, 'innovation', 'neousdt');
INSERT INTO `huobi_symbols` VALUES (26, 'qtum', 'usdt', 2, 4, 'innovation', 'qtumusdt');
INSERT INTO `huobi_symbols` VALUES (27, 'smt', 'usdt', 6, 4, 'innovation', 'smtusdt');
INSERT INTO `huobi_symbols` VALUES (28, 'ela', 'usdt', 4, 2, 'innovation', 'elausdt');
INSERT INTO `huobi_symbols` VALUES (29, 'ven', 'usdt', 4, 4, 'innovation', 'venusdt');
INSERT INTO `huobi_symbols` VALUES (30, 'theta', 'usdt', 4, 4, 'innovation', 'thetausdt');
INSERT INTO `huobi_symbols` VALUES (31, 'snt', 'usdt', 6, 4, 'innovation', 'sntusdt');
INSERT INTO `huobi_symbols` VALUES (32, 'zil', 'usdt', 6, 4, 'innovation', 'zilusdt');
INSERT INTO `huobi_symbols` VALUES (33, 'xem', 'usdt', 4, 4, 'innovation', 'xemusdt');
INSERT INTO `huobi_symbols` VALUES (34, 'nas', 'usdt', 4, 4, 'innovation', 'nasusdt');
INSERT INTO `huobi_symbols` VALUES (35, 'ruff', 'usdt', 6, 4, 'innovation', 'ruffusdt');
INSERT INTO `huobi_symbols` VALUES (36, 'hc', 'usdt', 4, 4, 'innovation', 'hcusdt');
INSERT INTO `huobi_symbols` VALUES (37, 'let', 'usdt', 6, 4, 'innovation', 'letusdt');
INSERT INTO `huobi_symbols` VALUES (38, 'mds', 'usdt', 6, 2, 'innovation', 'mdsusdt');
INSERT INTO `huobi_symbols` VALUES (39, 'storj', 'usdt', 4, 4, 'innovation', 'storjusdt');
INSERT INTO `huobi_symbols` VALUES (40, 'elf', 'usdt', 4, 4, 'innovation', 'elfusdt');
INSERT INTO `huobi_symbols` VALUES (41, 'itc', 'usdt', 4, 4, 'innovation', 'itcusdt');
INSERT INTO `huobi_symbols` VALUES (42, 'cvc', 'usdt', 4, 2, 'innovation', 'cvcusdt');
INSERT INTO `huobi_symbols` VALUES (43, 'gnt', 'usdt', 4, 4, 'innovation', 'gntusdt');
INSERT INTO `huobi_symbols` VALUES (44, 'xmr', 'btc', 6, 4, 'main', 'xmrbtc');
INSERT INTO `huobi_symbols` VALUES (45, 'bch', 'btc', 6, 4, 'main', 'bchbtc');
INSERT INTO `huobi_symbols` VALUES (46, 'eth', 'btc', 6, 4, 'main', 'ethbtc');
INSERT INTO `huobi_symbols` VALUES (47, 'ltc', 'btc', 6, 4, 'main', 'ltcbtc');
INSERT INTO `huobi_symbols` VALUES (48, 'etc', 'btc', 6, 4, 'main', 'etcbtc');
INSERT INTO `huobi_symbols` VALUES (49, 'eos', 'btc', 8, 2, 'main', 'eosbtc');
INSERT INTO `huobi_symbols` VALUES (50, 'omg', 'btc', 6, 4, 'main', 'omgbtc');
INSERT INTO `huobi_symbols` VALUES (51, 'xrp', 'btc', 8, 0, 'main', 'xrpbtc');
INSERT INTO `huobi_symbols` VALUES (52, 'dash', 'btc', 6, 4, 'main', 'dashbtc');
INSERT INTO `huobi_symbols` VALUES (53, 'zec', 'btc', 6, 4, 'main', 'zecbtc');
INSERT INTO `huobi_symbols` VALUES (54, 'ada', 'btc', 8, 2, 'main', 'adabtc');
INSERT INTO `huobi_symbols` VALUES (55, 'steem', 'btc', 8, 2, 'innovation', 'steembtc');
INSERT INTO `huobi_symbols` VALUES (56, 'iota', 'btc', 8, 2, 'main', 'iotabtc');
INSERT INTO `huobi_symbols` VALUES (57, 'poly', 'btc', 8, 2, 'innovation', 'polybtc');
INSERT INTO `huobi_symbols` VALUES (58, 'kan', 'btc', 10, 2, 'innovation', 'kanbtc');
INSERT INTO `huobi_symbols` VALUES (59, 'lba', 'btc', 8, 2, 'innovation', 'lbabtc');
INSERT INTO `huobi_symbols` VALUES (60, 'wan', 'btc', 8, 2, 'innovation', 'wanbtc');
INSERT INTO `huobi_symbols` VALUES (61, 'bft', 'btc', 8, 2, 'innovation', 'bftbtc');
INSERT INTO `huobi_symbols` VALUES (62, 'btm', 'btc', 8, 2, 'innovation', 'btmbtc');
INSERT INTO `huobi_symbols` VALUES (63, 'ont', 'btc', 8, 4, 'innovation', 'ontbtc');
INSERT INTO `huobi_symbols` VALUES (64, 'iost', 'btc', 10, 2, 'innovation', 'iostbtc');
INSERT INTO `huobi_symbols` VALUES (65, 'ht', 'btc', 8, 2, 'main', 'htbtc');
INSERT INTO `huobi_symbols` VALUES (66, 'trx', 'btc', 10, 2, 'innovation', 'trxbtc');
INSERT INTO `huobi_symbols` VALUES (67, 'smt', 'btc', 8, 0, 'innovation', 'smtbtc');
INSERT INTO `huobi_symbols` VALUES (68, 'ela', 'btc', 8, 2, 'innovation', 'elabtc');
INSERT INTO `huobi_symbols` VALUES (69, 'wicc', 'btc', 8, 2, 'innovation', 'wiccbtc');
INSERT INTO `huobi_symbols` VALUES (70, 'ocn', 'btc', 10, 2, 'innovation', 'ocnbtc');
INSERT INTO `huobi_symbols` VALUES (71, 'zla', 'btc', 8, 2, 'innovation', 'zlabtc');
INSERT INTO `huobi_symbols` VALUES (72, 'abt', 'btc', 8, 2, 'innovation', 'abtbtc');
INSERT INTO `huobi_symbols` VALUES (73, 'mtx', 'btc', 8, 2, 'innovation', 'mtxbtc');
INSERT INTO `huobi_symbols` VALUES (74, 'nas', 'btc', 8, 4, 'innovation', 'nasbtc');
INSERT INTO `huobi_symbols` VALUES (75, 'ven', 'btc', 8, 2, 'innovation', 'venbtc');
INSERT INTO `huobi_symbols` VALUES (76, 'dta', 'btc', 10, 2, 'innovation', 'dtabtc');
INSERT INTO `huobi_symbols` VALUES (77, 'neo', 'btc', 6, 4, 'innovation', 'neobtc');
INSERT INTO `huobi_symbols` VALUES (78, 'wax', 'btc', 8, 4, 'innovation', 'waxbtc');
INSERT INTO `huobi_symbols` VALUES (79, 'bts', 'btc', 8, 2, 'innovation', 'btsbtc');
INSERT INTO `huobi_symbols` VALUES (80, 'zil', 'btc', 10, 2, 'innovation', 'zilbtc');
INSERT INTO `huobi_symbols` VALUES (81, 'theta', 'btc', 8, 2, 'innovation', 'thetabtc');
INSERT INTO `huobi_symbols` VALUES (82, 'ctxc', 'btc', 8, 2, 'innovation', 'ctxcbtc');
INSERT INTO `huobi_symbols` VALUES (83, 'srn', 'btc', 8, 2, 'innovation', 'srnbtc');
INSERT INTO `huobi_symbols` VALUES (84, 'xem', 'btc', 8, 2, 'innovation', 'xembtc');
INSERT INTO `huobi_symbols` VALUES (85, 'icx', 'btc', 8, 4, 'innovation', 'icxbtc');
INSERT INTO `huobi_symbols` VALUES (86, 'dgd', 'btc', 6, 4, 'innovation', 'dgdbtc');
INSERT INTO `huobi_symbols` VALUES (87, 'chat', 'btc', 8, 2, 'innovation', 'chatbtc');
INSERT INTO `huobi_symbols` VALUES (88, 'wpr', 'btc', 8, 2, 'innovation', 'wprbtc');
INSERT INTO `huobi_symbols` VALUES (89, 'lun', 'btc', 6, 4, 'innovation', 'lunbtc');
INSERT INTO `huobi_symbols` VALUES (90, 'swftc', 'btc', 10, 2, 'innovation', 'swftcbtc');
INSERT INTO `huobi_symbols` VALUES (91, 'snt', 'btc', 8, 0, 'innovation', 'sntbtc');
INSERT INTO `huobi_symbols` VALUES (92, 'meet', 'btc', 10, 2, 'innovation', 'meetbtc');
INSERT INTO `huobi_symbols` VALUES (93, 'yee', 'btc', 10, 2, 'innovation', 'yeebtc');
INSERT INTO `huobi_symbols` VALUES (94, 'elf', 'btc', 8, 0, 'innovation', 'elfbtc');
INSERT INTO `huobi_symbols` VALUES (95, 'let', 'btc', 10, 2, 'innovation', 'letbtc');
INSERT INTO `huobi_symbols` VALUES (96, 'qtum', 'btc', 6, 4, 'innovation', 'qtumbtc');
INSERT INTO `huobi_symbols` VALUES (97, 'lsk', 'btc', 6, 4, 'innovation', 'lskbtc');
INSERT INTO `huobi_symbols` VALUES (98, 'itc', 'btc', 8, 0, 'innovation', 'itcbtc');
INSERT INTO `huobi_symbols` VALUES (99, 'soc', 'btc', 10, 2, 'innovation', 'socbtc');
INSERT INTO `huobi_symbols` VALUES (100, 'qash', 'btc', 8, 4, 'innovation', 'qashbtc');
INSERT INTO `huobi_symbols` VALUES (101, 'mds', 'btc', 8, 0, 'innovation', 'mdsbtc');
INSERT INTO `huobi_symbols` VALUES (102, 'eko', 'btc', 10, 2, 'innovation', 'ekobtc');
INSERT INTO `huobi_symbols` VALUES (103, 'topc', 'btc', 10, 2, 'innovation', 'topcbtc');
INSERT INTO `huobi_symbols` VALUES (104, 'mtn', 'btc', 8, 2, 'innovation', 'mtnbtc');
INSERT INTO `huobi_symbols` VALUES (105, 'act', 'btc', 8, 2, 'innovation', 'actbtc');
INSERT INTO `huobi_symbols` VALUES (106, 'hc', 'btc', 8, 4, 'innovation', 'hcbtc');
INSERT INTO `huobi_symbols` VALUES (107, 'stk', 'btc', 8, 2, 'innovation', 'stkbtc');
INSERT INTO `huobi_symbols` VALUES (108, 'storj', 'btc', 8, 2, 'innovation', 'storjbtc');
INSERT INTO `huobi_symbols` VALUES (109, 'gnx', 'btc', 8, 0, 'innovation', 'gnxbtc');
INSERT INTO `huobi_symbols` VALUES (110, 'dbc', 'btc', 10, 2, 'innovation', 'dbcbtc');
INSERT INTO `huobi_symbols` VALUES (111, 'snc', 'btc', 8, 2, 'innovation', 'sncbtc');
INSERT INTO `huobi_symbols` VALUES (112, 'cmt', 'btc', 8, 2, 'innovation', 'cmtbtc');
INSERT INTO `huobi_symbols` VALUES (113, 'tnb', 'btc', 10, 0, 'innovation', 'tnbbtc');
INSERT INTO `huobi_symbols` VALUES (114, 'ruff', 'btc', 10, 2, 'innovation', 'ruffbtc');
INSERT INTO `huobi_symbols` VALUES (115, 'qun', 'btc', 10, 2, 'innovation', 'qunbtc');
INSERT INTO `huobi_symbols` VALUES (116, 'zrx', 'btc', 8, 2, 'innovation', 'zrxbtc');
INSERT INTO `huobi_symbols` VALUES (117, 'knc', 'btc', 8, 0, 'innovation', 'kncbtc');
INSERT INTO `huobi_symbols` VALUES (118, 'blz', 'btc', 8, 2, 'innovation', 'blzbtc');
INSERT INTO `huobi_symbols` VALUES (119, 'propy', 'btc', 8, 2, 'innovation', 'propybtc');
INSERT INTO `huobi_symbols` VALUES (120, 'phx', 'btc', 8, 2, 'innovation', 'phxbtc');
INSERT INTO `huobi_symbols` VALUES (121, 'appc', 'btc', 8, 2, 'innovation', 'appcbtc');
INSERT INTO `huobi_symbols` VALUES (122, 'aidoc', 'btc', 10, 2, 'innovation', 'aidocbtc');
INSERT INTO `huobi_symbols` VALUES (123, 'powr', 'btc', 8, 0, 'innovation', 'powrbtc');
INSERT INTO `huobi_symbols` VALUES (124, 'cvc', 'btc', 8, 0, 'innovation', 'cvcbtc');
INSERT INTO `huobi_symbols` VALUES (125, 'pay', 'btc', 8, 2, 'innovation', 'paybtc');
INSERT INTO `huobi_symbols` VALUES (126, 'qsp', 'btc', 8, 0, 'innovation', 'qspbtc');
INSERT INTO `huobi_symbols` VALUES (127, 'dat', 'btc', 10, 2, 'innovation', 'datbtc');
INSERT INTO `huobi_symbols` VALUES (128, 'rdn', 'btc', 8, 0, 'innovation', 'rdnbtc');
INSERT INTO `huobi_symbols` VALUES (129, 'mco', 'btc', 6, 4, 'innovation', 'mcobtc');
INSERT INTO `huobi_symbols` VALUES (130, 'rcn', 'btc', 10, 0, 'innovation', 'rcnbtc');
INSERT INTO `huobi_symbols` VALUES (131, 'mana', 'btc', 8, 0, 'innovation', 'manabtc');
INSERT INTO `huobi_symbols` VALUES (132, 'utk', 'btc', 8, 2, 'innovation', 'utkbtc');
INSERT INTO `huobi_symbols` VALUES (133, 'tnt', 'btc', 10, 0, 'innovation', 'tntbtc');
INSERT INTO `huobi_symbols` VALUES (134, 'gas', 'btc', 6, 4, 'innovation', 'gasbtc');
INSERT INTO `huobi_symbols` VALUES (135, 'bat', 'btc', 8, 0, 'innovation', 'batbtc');
INSERT INTO `huobi_symbols` VALUES (136, 'ost', 'btc', 8, 2, 'innovation', 'ostbtc');
INSERT INTO `huobi_symbols` VALUES (137, 'link', 'btc', 8, 4, 'innovation', 'linkbtc');
INSERT INTO `huobi_symbols` VALUES (138, 'gnt', 'btc', 8, 2, 'innovation', 'gntbtc');
INSERT INTO `huobi_symbols` VALUES (139, 'mtl', 'btc', 8, 4, 'innovation', 'mtlbtc');
INSERT INTO `huobi_symbols` VALUES (140, 'evx', 'btc', 8, 2, 'innovation', 'evxbtc');
INSERT INTO `huobi_symbols` VALUES (141, 'req', 'btc', 8, 1, 'innovation', 'reqbtc');
INSERT INTO `huobi_symbols` VALUES (142, 'adx', 'btc', 8, 2, 'innovation', 'adxbtc');
INSERT INTO `huobi_symbols` VALUES (143, 'ast', 'btc', 8, 0, 'innovation', 'astbtc');
INSERT INTO `huobi_symbols` VALUES (144, 'eng', 'btc', 8, 2, 'innovation', 'engbtc');
INSERT INTO `huobi_symbols` VALUES (145, 'salt', 'btc', 8, 4, 'innovation', 'saltbtc');
INSERT INTO `huobi_symbols` VALUES (146, 'edu', 'btc', 10, 2, 'innovation', 'edubtc');
INSERT INTO `huobi_symbols` VALUES (147, 'xvg', 'btc', 10, 2, 'innovation', 'xvgbtc');
INSERT INTO `huobi_symbols` VALUES (148, 'wtc', 'btc', 8, 2, 'innovation', 'wtcbtc');
INSERT INTO `huobi_symbols` VALUES (149, 'bifi', 'btc', 8, 4, 'bifurcation', 'bifibtc');
INSERT INTO `huobi_symbols` VALUES (150, 'bcx', 'btc', 8, 4, 'bifurcation', 'bcxbtc');
INSERT INTO `huobi_symbols` VALUES (151, 'bcd', 'btc', 6, 4, 'bifurcation', 'bcdbtc');
INSERT INTO `huobi_symbols` VALUES (152, 'sbtc', 'btc', 6, 4, 'bifurcation', 'sbtcbtc');
INSERT INTO `huobi_symbols` VALUES (153, 'btg', 'btc', 6, 4, 'bifurcation', 'btgbtc');
INSERT INTO `huobi_symbols` VALUES (154, 'xmr', 'eth', 6, 4, 'main', 'xmreth');
INSERT INTO `huobi_symbols` VALUES (155, 'eos', 'eth', 8, 2, 'main', 'eoseth');
INSERT INTO `huobi_symbols` VALUES (156, 'omg', 'eth', 6, 4, 'main', 'omgeth');
INSERT INTO `huobi_symbols` VALUES (157, 'iota', 'eth', 6, 4, 'main', 'iotaeth');
INSERT INTO `huobi_symbols` VALUES (158, 'ada', 'eth', 6, 4, 'main', 'adaeth');
INSERT INTO `huobi_symbols` VALUES (159, 'steem', 'eth', 6, 4, 'innovation', 'steemeth');
INSERT INTO `huobi_symbols` VALUES (160, 'poly', 'eth', 6, 4, 'innovation', 'polyeth');
INSERT INTO `huobi_symbols` VALUES (161, 'kan', 'eth', 8, 2, 'innovation', 'kaneth');
INSERT INTO `huobi_symbols` VALUES (162, 'lba', 'eth', 6, 4, 'innovation', 'lbaeth');
INSERT INTO `huobi_symbols` VALUES (163, 'wan', 'eth', 6, 4, 'innovation', 'waneth');
INSERT INTO `huobi_symbols` VALUES (164, 'bft', 'eth', 8, 4, 'innovation', 'bfteth');
INSERT INTO `huobi_symbols` VALUES (165, 'zrx', 'eth', 8, 2, 'innovation', 'zrxeth');
INSERT INTO `huobi_symbols` VALUES (166, 'ast', 'eth', 8, 2, 'innovation', 'asteth');
INSERT INTO `huobi_symbols` VALUES (167, 'knc', 'eth', 8, 2, 'innovation', 'knceth');
INSERT INTO `huobi_symbols` VALUES (168, 'ont', 'eth', 8, 4, 'innovation', 'onteth');
INSERT INTO `huobi_symbols` VALUES (169, 'ht', 'eth', 8, 2, 'main', 'hteth');
INSERT INTO `huobi_symbols` VALUES (170, 'btm', 'eth', 8, 2, 'innovation', 'btmeth');
INSERT INTO `huobi_symbols` VALUES (171, 'iost', 'eth', 8, 2, 'innovation', 'iosteth');
INSERT INTO `huobi_symbols` VALUES (172, 'smt', 'eth', 8, 0, 'innovation', 'smteth');
INSERT INTO `huobi_symbols` VALUES (173, 'ela', 'eth', 8, 2, 'innovation', 'elaeth');
INSERT INTO `huobi_symbols` VALUES (174, 'trx', 'eth', 8, 2, 'innovation', 'trxeth');
INSERT INTO `huobi_symbols` VALUES (175, 'abt', 'eth', 8, 2, 'innovation', 'abteth');
INSERT INTO `huobi_symbols` VALUES (176, 'nas', 'eth', 6, 4, 'innovation', 'naseth');
INSERT INTO `huobi_symbols` VALUES (177, 'ocn', 'eth', 8, 2, 'innovation', 'ocneth');
INSERT INTO `huobi_symbols` VALUES (178, 'wicc', 'eth', 8, 2, 'innovation', 'wicceth');
INSERT INTO `huobi_symbols` VALUES (179, 'zil', 'eth', 8, 2, 'innovation', 'zileth');
INSERT INTO `huobi_symbols` VALUES (180, 'ctxc', 'eth', 8, 2, 'innovation', 'ctxceth');
INSERT INTO `huobi_symbols` VALUES (181, 'zla', 'eth', 8, 2, 'innovation', 'zlaeth');
INSERT INTO `huobi_symbols` VALUES (182, 'wpr', 'eth', 8, 2, 'innovation', 'wpreth');
INSERT INTO `huobi_symbols` VALUES (183, 'dta', 'eth', 8, 2, 'innovation', 'dtaeth');
INSERT INTO `huobi_symbols` VALUES (184, 'mtx', 'eth', 8, 2, 'innovation', 'mtxeth');
INSERT INTO `huobi_symbols` VALUES (185, 'theta', 'eth', 8, 2, 'innovation', 'thetaeth');
INSERT INTO `huobi_symbols` VALUES (186, 'srn', 'eth', 8, 2, 'innovation', 'srneth');
INSERT INTO `huobi_symbols` VALUES (187, 'ven', 'eth', 8, 2, 'innovation', 'veneth');
INSERT INTO `huobi_symbols` VALUES (188, 'bts', 'eth', 8, 2, 'innovation', 'btseth');
INSERT INTO `huobi_symbols` VALUES (189, 'wax', 'eth', 6, 4, 'innovation', 'waxeth');
INSERT INTO `huobi_symbols` VALUES (190, 'hc', 'eth', 6, 4, 'innovation', 'hceth');
INSERT INTO `huobi_symbols` VALUES (191, 'icx', 'eth', 6, 4, 'innovation', 'icxeth');
INSERT INTO `huobi_symbols` VALUES (192, 'mtn', 'eth', 8, 2, 'innovation', 'mtneth');
INSERT INTO `huobi_symbols` VALUES (193, 'act', 'eth', 8, 2, 'innovation', 'acteth');
INSERT INTO `huobi_symbols` VALUES (194, 'blz', 'eth', 8, 2, 'innovation', 'blzeth');
INSERT INTO `huobi_symbols` VALUES (195, 'qash', 'eth', 6, 4, 'innovation', 'qasheth');
INSERT INTO `huobi_symbols` VALUES (196, 'ruff', 'eth', 8, 2, 'innovation', 'ruffeth');
INSERT INTO `huobi_symbols` VALUES (197, 'cmt', 'eth', 8, 2, 'innovation', 'cmteth');
INSERT INTO `huobi_symbols` VALUES (198, 'elf', 'eth', 8, 0, 'innovation', 'elfeth');
INSERT INTO `huobi_symbols` VALUES (199, 'meet', 'eth', 8, 2, 'innovation', 'meeteth');
INSERT INTO `huobi_symbols` VALUES (200, 'soc', 'eth', 8, 2, 'innovation', 'soceth');
INSERT INTO `huobi_symbols` VALUES (201, 'qtum', 'eth', 6, 4, 'innovation', 'qtumeth');
INSERT INTO `huobi_symbols` VALUES (202, 'itc', 'eth', 8, 0, 'innovation', 'itceth');
INSERT INTO `huobi_symbols` VALUES (203, 'swftc', 'eth', 8, 2, 'innovation', 'swftceth');
INSERT INTO `huobi_symbols` VALUES (204, 'yee', 'eth', 8, 2, 'innovation', 'yeeeth');
INSERT INTO `huobi_symbols` VALUES (205, 'lsk', 'eth', 6, 4, 'innovation', 'lsketh');
INSERT INTO `huobi_symbols` VALUES (206, 'lun', 'eth', 6, 4, 'innovation', 'luneth');
INSERT INTO `huobi_symbols` VALUES (207, 'let', 'eth', 8, 2, 'innovation', 'leteth');
INSERT INTO `huobi_symbols` VALUES (208, 'gnx', 'eth', 8, 0, 'innovation', 'gnxeth');
INSERT INTO `huobi_symbols` VALUES (209, 'chat', 'eth', 8, 2, 'innovation', 'chateth');
INSERT INTO `huobi_symbols` VALUES (210, 'eko', 'eth', 8, 2, 'innovation', 'ekoeth');
INSERT INTO `huobi_symbols` VALUES (211, 'topc', 'eth', 8, 2, 'innovation', 'topceth');
INSERT INTO `huobi_symbols` VALUES (212, 'dgd', 'eth', 6, 4, 'innovation', 'dgdeth');
INSERT INTO `huobi_symbols` VALUES (213, 'stk', 'eth', 8, 2, 'innovation', 'stketh');
INSERT INTO `huobi_symbols` VALUES (214, 'mds', 'eth', 8, 0, 'innovation', 'mdseth');
INSERT INTO `huobi_symbols` VALUES (215, 'dbc', 'eth', 8, 2, 'innovation', 'dbceth');
INSERT INTO `huobi_symbols` VALUES (216, 'snc', 'eth', 8, 2, 'innovation', 'snceth');
INSERT INTO `huobi_symbols` VALUES (217, 'pay', 'eth', 8, 2, 'innovation', 'payeth');
INSERT INTO `huobi_symbols` VALUES (218, 'qun', 'eth', 8, 2, 'innovation', 'quneth');
INSERT INTO `huobi_symbols` VALUES (219, 'aidoc', 'eth', 8, 2, 'innovation', 'aidoceth');
INSERT INTO `huobi_symbols` VALUES (220, 'tnb', 'eth', 8, 0, 'innovation', 'tnbeth');
INSERT INTO `huobi_symbols` VALUES (221, 'appc', 'eth', 6, 4, 'innovation', 'appceth');
INSERT INTO `huobi_symbols` VALUES (222, 'rdn', 'eth', 8, 0, 'innovation', 'rdneth');
INSERT INTO `huobi_symbols` VALUES (223, 'utk', 'eth', 8, 2, 'innovation', 'utketh');
INSERT INTO `huobi_symbols` VALUES (224, 'powr', 'eth', 8, 0, 'innovation', 'powreth');
INSERT INTO `huobi_symbols` VALUES (225, 'bat', 'eth', 8, 0, 'innovation', 'bateth');
INSERT INTO `huobi_symbols` VALUES (226, 'propy', 'eth', 8, 2, 'innovation', 'propyeth');
INSERT INTO `huobi_symbols` VALUES (227, 'mana', 'eth', 8, 0, 'innovation', 'manaeth');
INSERT INTO `huobi_symbols` VALUES (228, 'req', 'eth', 8, 1, 'innovation', 'reqeth');
INSERT INTO `huobi_symbols` VALUES (229, 'cvc', 'eth', 8, 0, 'innovation', 'cvceth');
INSERT INTO `huobi_symbols` VALUES (230, 'qsp', 'eth', 8, 0, 'innovation', 'qspeth');
INSERT INTO `huobi_symbols` VALUES (231, 'evx', 'eth', 8, 2, 'innovation', 'evxeth');
INSERT INTO `huobi_symbols` VALUES (232, 'dat', 'eth', 8, 2, 'innovation', 'dateth');
INSERT INTO `huobi_symbols` VALUES (233, 'mco', 'eth', 6, 4, 'innovation', 'mcoeth');
INSERT INTO `huobi_symbols` VALUES (234, 'gnt', 'eth', 8, 2, 'innovation', 'gnteth');
INSERT INTO `huobi_symbols` VALUES (235, 'gas', 'eth', 6, 4, 'innovation', 'gaseth');
INSERT INTO `huobi_symbols` VALUES (236, 'ost', 'eth', 8, 2, 'innovation', 'osteth');
INSERT INTO `huobi_symbols` VALUES (237, 'link', 'eth', 8, 2, 'innovation', 'linketh');
INSERT INTO `huobi_symbols` VALUES (238, 'rcn', 'eth', 8, 0, 'innovation', 'rcneth');
INSERT INTO `huobi_symbols` VALUES (239, 'tnt', 'eth', 8, 0, 'innovation', 'tnteth');
INSERT INTO `huobi_symbols` VALUES (240, 'eng', 'eth', 6, 4, 'innovation', 'engeth');
INSERT INTO `huobi_symbols` VALUES (241, 'salt', 'eth', 6, 4, 'innovation', 'salteth');
INSERT INTO `huobi_symbols` VALUES (242, 'adx', 'eth', 8, 2, 'innovation', 'adxeth');
INSERT INTO `huobi_symbols` VALUES (243, 'edu', 'eth', 10, 2, 'innovation', 'edueth');
INSERT INTO `huobi_symbols` VALUES (244, 'xvg', 'eth', 8, 2, 'innovation', 'xvgeth');
INSERT INTO `huobi_symbols` VALUES (245, 'wtc', 'eth', 6, 4, 'innovation', 'wtceth');
INSERT INTO `huobi_symbols` VALUES (246, 'xrp', 'ht', 6, 4, 'main', 'xrpht');
INSERT INTO `huobi_symbols` VALUES (247, 'iost', 'ht', 8, 4, 'innovation', 'iostht');
INSERT INTO `huobi_symbols` VALUES (248, 'dash', 'ht', 6, 4, 'main', 'dashht');
INSERT INTO `huobi_symbols` VALUES (249, 'wicc', 'usdt', 4, 4, 'innovation', 'wiccusdt');
INSERT INTO `huobi_symbols` VALUES (250, 'eos', 'ht', 6, 4, 'main', 'eosht');
INSERT INTO `huobi_symbols` VALUES (251, 'bch', 'ht', 6, 4, 'main', 'bchht');
INSERT INTO `huobi_symbols` VALUES (252, 'ltc', 'ht', 6, 4, 'main', 'ltcht');
INSERT INTO `huobi_symbols` VALUES (253, 'etc', 'ht', 6, 4, 'main', 'etcht');
INSERT INTO `huobi_symbols` VALUES (254, 'waves', 'btc', 6, 4, 'innovation', 'wavesbtc');
INSERT INTO `huobi_symbols` VALUES (255, 'waves', 'eth', 6, 4, 'innovation', 'waveseth');
INSERT INTO `huobi_symbols` VALUES (256, 'hb10', 'usdt', 4, 4, 'main', 'hb10usdt');
INSERT INTO `huobi_symbols` VALUES (257, 'cmt', 'usdt', 4, 4, 'innovation', 'cmtusdt');
INSERT INTO `huobi_symbols` VALUES (258, 'dcr', 'btc', 6, 4, 'innovation', 'dcrbtc');
INSERT INTO `huobi_symbols` VALUES (259, 'dcr', 'eth', 6, 4, 'innovation', 'dcreth');
INSERT INTO `huobi_symbols` VALUES (260, 'pai', 'btc', 8, 2, 'innovation', 'paibtc');
INSERT INTO `huobi_symbols` VALUES (261, 'pai', 'eth', 6, 4, 'innovation', 'paieth');
INSERT INTO `huobi_symbols` VALUES (262, 'box', 'btc', 10, 2, 'innovation', 'boxbtc');
INSERT INTO `huobi_symbols` VALUES (263, 'box', 'eth', 8, 2, 'innovation', 'boxeth');
INSERT INTO `huobi_symbols` VALUES (264, 'dgb', 'btc', 10, 2, 'innovation', 'dgbbtc');
INSERT INTO `huobi_symbols` VALUES (265, 'dgb', 'eth', 8, 2, 'innovation', 'dgbeth');
INSERT INTO `huobi_symbols` VALUES (266, 'gxc', 'btc', 8, 2, 'innovation', 'gxsbtc');
INSERT INTO `huobi_symbols` VALUES (267, 'gxc', 'eth', 6, 4, 'innovation', 'gxseth');
INSERT INTO `huobi_symbols` VALUES (268, 'xlm', 'btc', 8, 2, 'innovation', 'xlmbtc');
INSERT INTO `huobi_symbols` VALUES (269, 'xlm', 'eth', 6, 4, 'innovation', 'xlmeth');
INSERT INTO `huobi_symbols` VALUES (270, 'bix', 'btc', 8, 2, 'innovation', 'bixbtc');
INSERT INTO `huobi_symbols` VALUES (271, 'bix', 'eth', 6, 4, 'innovation', 'bixeth');
INSERT INTO `huobi_symbols` VALUES (272, 'bix', 'usdt', 6, 4, 'innovation', 'bixusdt');
INSERT INTO `huobi_symbols` VALUES (273, 'hit', 'btc', 10, 2, 'innovation', 'hitbtc');
INSERT INTO `huobi_symbols` VALUES (274, 'hit', 'eth', 8, 2, 'innovation', 'hiteth');
INSERT INTO `huobi_symbols` VALUES (275, 'pai', 'usdt', 6, 4, 'innovation', 'paiusdt');
INSERT INTO `huobi_symbols` VALUES (276, 'bt1', 'btc', 6, 4, 'bifurcation', 'bt1btc');
INSERT INTO `huobi_symbols` VALUES (277, 'bt2', 'btc', 6, 4, 'bifurcation', 'bt2btc');
INSERT INTO `huobi_symbols` VALUES (278, 'xzc', 'btc', 6, 4, 'innovation', 'xzcbtc');
INSERT INTO `huobi_symbols` VALUES (279, 'xzc', 'eth', 6, 4, 'innovation', 'xzceth');
INSERT INTO `huobi_symbols` VALUES (280, 'vet', 'usdt', 6, 4, 'innovation', 'vetusdt');
INSERT INTO `huobi_symbols` VALUES (281, 'vet', 'eth', 8, 2, 'innovation', 'veteth');
INSERT INTO `huobi_symbols` VALUES (282, 'vet', 'btc', 10, 2, 'innovation', 'vetbtc');
INSERT INTO `huobi_symbols` VALUES (283, 'ncash', 'eth', 8, 2, 'innovation', 'ncasheth');
INSERT INTO `huobi_symbols` VALUES (284, 'ncash', 'btc', 10, 2, 'innovation', 'ncashbtc');
INSERT INTO `huobi_symbols` VALUES (285, 'grs', 'btc', 8, 2, 'innovation', 'grsbtc');
INSERT INTO `huobi_symbols` VALUES (286, 'grs', 'eth', 6, 4, 'innovation', 'grseth');
INSERT INTO `huobi_symbols` VALUES (287, 'rccc', 'eth', 6, 4, 'innovation', 'rccceth');
INSERT INTO `huobi_symbols` VALUES (288, 'egcc', 'eth', 10, 2, 'innovation', 'egcceth');
INSERT INTO `huobi_symbols` VALUES (289, 'iic', 'eth', 10, 2, 'innovation', 'iiceth');
INSERT INTO `huobi_symbols` VALUES (290, 'she', 'eth', 10, 2, 'innovation', 'sheeth');
INSERT INTO `huobi_symbols` VALUES (291, 'rccc', 'btc', 8, 2, 'innovation', 'rcccbtc');
INSERT INTO `huobi_symbols` VALUES (292, 'mex', 'eth', 10, 2, 'innovation', 'mexeth');
INSERT INTO `huobi_symbols` VALUES (293, 'ekt', 'eth', 6, 4, 'innovation', 'ekteth');
INSERT INTO `huobi_symbols` VALUES (294, 'bkbt', 'eth', 8, 2, 'innovation', 'bkbteth');
INSERT INTO `huobi_symbols` VALUES (295, 'gtc', 'eth', 8, 2, 'innovation', 'gtceth');
INSERT INTO `huobi_symbols` VALUES (296, 'hot', 'eth', 8, 2, 'innovation', 'hoteth');
INSERT INTO `huobi_symbols` VALUES (297, 'fti', 'eth', 8, 2, 'innovation', 'ftieth');
INSERT INTO `huobi_symbols` VALUES (298, 'gsc', 'eth', 8, 2, 'innovation', 'gsceth');
INSERT INTO `huobi_symbols` VALUES (299, 'pc', 'eth', 8, 4, 'innovation', 'pceth');
INSERT INTO `huobi_symbols` VALUES (300, 'xmx', 'eth', 8, 2, 'innovation', 'xmxeth');
INSERT INTO `huobi_symbols` VALUES (301, 'lym', 'eth', 8, 2, 'innovation', 'lymeth');
INSERT INTO `huobi_symbols` VALUES (302, 'cnn', 'eth', 10, 2, 'innovation', 'cnneth');
INSERT INTO `huobi_symbols` VALUES (303, 'man', 'eth', 6, 4, 'innovation', 'maneth');
INSERT INTO `huobi_symbols` VALUES (304, 'uc', 'eth', 10, 2, 'innovation', 'uceth');
INSERT INTO `huobi_symbols` VALUES (305, 'aac', 'eth', 8, 2, 'innovation', 'aaceth');
INSERT INTO `huobi_symbols` VALUES (306, 'fair', 'eth', 8, 2, 'innovation', 'faireth');
INSERT INTO `huobi_symbols` VALUES (307, 'seele', 'eth', 8, 2, 'innovation', 'seeleeth');
INSERT INTO `huobi_symbols` VALUES (308, 'uip', 'eth', 8, 2, 'innovation', 'uipeth');
INSERT INTO `huobi_symbols` VALUES (309, 'lxt', 'eth', 8, 2, 'innovation', 'lxteth');
INSERT INTO `huobi_symbols` VALUES (310, 'datx', 'eth', 8, 2, 'innovation', 'datxeth');
INSERT INTO `huobi_symbols` VALUES (311, 'get', 'eth', 8, 2, 'innovation', 'geteth');
INSERT INTO `huobi_symbols` VALUES (312, 'ae', 'eth', 6, 4, 'innovation', 'aeeth');
INSERT INTO `huobi_symbols` VALUES (313, 'uuu', 'eth', 10, 2, 'innovation', 'uuueth');
INSERT INTO `huobi_symbols` VALUES (314, 'ycc', 'eth', 8, 2, 'innovation', 'ycceth');
INSERT INTO `huobi_symbols` VALUES (315, 'cdc', 'eth', 8, 2, 'innovation', 'cdceth');
INSERT INTO `huobi_symbols` VALUES (316, 'but', 'eth', 8, 2, 'innovation', 'buteth');
INSERT INTO `huobi_symbols` VALUES (317, 'portal', 'eth', 8, 2, 'innovation', 'portaleth');
INSERT INTO `huobi_symbols` VALUES (318, 'ssp', 'eth', 8, 2, 'innovation', 'sspeth');
INSERT INTO `huobi_symbols` VALUES (319, 'ren', 'eth', 6, 4, 'innovation', 'reneth');
INSERT INTO `huobi_symbols` VALUES (320, 'mt', 'eth', 8, 2, 'innovation', 'mteth');
INSERT INTO `huobi_symbols` VALUES (321, 'rte', 'btc', 10, 2, 'innovation', 'rtebtc');
INSERT INTO `huobi_symbols` VALUES (322, 'fti', 'btc', 10, 2, 'innovation', 'ftibtc');
INSERT INTO `huobi_symbols` VALUES (323, 'ekt', 'btc', 8, 2, 'innovation', 'ektbtc');
INSERT INTO `huobi_symbols` VALUES (324, 'ren', 'btc', 8, 2, 'innovation', 'renbtc');
INSERT INTO `huobi_symbols` VALUES (325, 'zjlt', 'eth', 8, 2, 'innovation', 'zjlteth');
INSERT INTO `huobi_symbols` VALUES (326, 'tos', 'btc', 10, 2, 'innovation', 'tosbtc');
INSERT INTO `huobi_symbols` VALUES (327, 'get', 'btc', 10, 2, 'innovation', 'getbtc');
INSERT INTO `huobi_symbols` VALUES (328, 'ssp', 'btc', 10, 2, 'innovation', 'sspbtc');
INSERT INTO `huobi_symbols` VALUES (329, 'musk', 'btc', 10, 2, 'innovation', 'muskbtc');
INSERT INTO `huobi_symbols` VALUES (330, 'cnn', 'btc', 10, 2, 'innovation', 'cnnbtc');
INSERT INTO `huobi_symbols` VALUES (331, 'tos', 'eth', 8, 2, 'innovation', 'toseth');
INSERT INTO `huobi_symbols` VALUES (332, 'gve', 'eth', 8, 2, 'innovation', 'gveeth');
INSERT INTO `huobi_symbols` VALUES (333, 'ae', 'btc', 8, 2, 'innovation', 'aebtc');
INSERT INTO `huobi_symbols` VALUES (334, 'ncc', 'btc', 10, 2, 'innovation', 'nccbtc');
INSERT INTO `huobi_symbols` VALUES (335, 'kcash', 'eth', 8, 2, 'innovation', 'kcasheth');
INSERT INTO `huobi_symbols` VALUES (336, 'ycc', 'btc', 10, 2, 'innovation', 'yccbtc');
INSERT INTO `huobi_symbols` VALUES (337, '18c', 'eth', 8, 2, 'innovation', '18ceth');
INSERT INTO `huobi_symbols` VALUES (338, 'pnt', 'eth', 8, 2, 'innovation', 'pnteth');
INSERT INTO `huobi_symbols` VALUES (339, 'cvcoin', 'eth', 6, 4, 'innovation', 'cvcoineth');
INSERT INTO `huobi_symbols` VALUES (340, 'ncc', 'eth', 8, 2, 'innovation', 'ncceth');
INSERT INTO `huobi_symbols` VALUES (341, 'bcv', 'btc', 10, 2, 'innovation', 'bcvbtc');
INSERT INTO `huobi_symbols` VALUES (342, 'uip', 'btc', 10, 2, 'innovation', 'uipbtc');
INSERT INTO `huobi_symbols` VALUES (343, 'pnt', 'btc', 10, 2, 'innovation', 'pntbtc');
INSERT INTO `huobi_symbols` VALUES (344, 'dac', 'eth', 8, 2, 'innovation', 'daceth');
INSERT INTO `huobi_symbols` VALUES (345, 'trio', 'eth', 10, 2, 'innovation', 'trioeth');
INSERT INTO `huobi_symbols` VALUES (346, 'seele', 'btc', 10, 2, 'innovation', 'seelebtc');
INSERT INTO `huobi_symbols` VALUES (347, 'hot', 'btc', 10, 2, 'innovation', 'hotbtc');
INSERT INTO `huobi_symbols` VALUES (348, 'bcv', 'eth', 8, 2, 'innovation', 'bcveth');
INSERT INTO `huobi_symbols` VALUES (349, 'musk', 'eth', 8, 2, 'innovation', 'musketh');
INSERT INTO `huobi_symbols` VALUES (350, 'gtc', 'btc', 10, 2, 'innovation', 'gtcbtc');
INSERT INTO `huobi_symbols` VALUES (351, 'bkbt', 'btc', 10, 2, 'innovation', 'bkbtbtc');
INSERT INTO `huobi_symbols` VALUES (352, 'man', 'btc', 8, 2, 'innovation', 'manbtc');
INSERT INTO `huobi_symbols` VALUES (353, 'aac', 'btc', 8, 2, 'innovation', 'aacbtc');
INSERT INTO `huobi_symbols` VALUES (354, 'uc', 'btc', 10, 2, 'innovation', 'ucbtc');
INSERT INTO `huobi_symbols` VALUES (355, 'she', 'btc', 10, 2, 'innovation', 'shebtc');
INSERT INTO `huobi_symbols` VALUES (356, 'but', 'btc', 10, 2, 'innovation', 'butbtc');
INSERT INTO `huobi_symbols` VALUES (357, 'idt', 'eth', 8, 2, 'innovation', 'idteth');
INSERT INTO `huobi_symbols` VALUES (358, 'mex', 'btc', 10, 2, 'innovation', 'mexbtc');
INSERT INTO `huobi_symbols` VALUES (359, 'idt', 'btc', 10, 2, 'innovation', 'idtbtc');
INSERT INTO `huobi_symbols` VALUES (360, 'datx', 'btc', 10, 2, 'innovation', 'datxbtc');
INSERT INTO `huobi_symbols` VALUES (361, 'zjlt', 'btc', 10, 2, 'innovation', 'zjltbtc');
INSERT INTO `huobi_symbols` VALUES (362, 'fair', 'btc', 10, 2, 'innovation', 'fairbtc');
INSERT INTO `huobi_symbols` VALUES (363, 'iic', 'btc', 10, 2, 'innovation', 'iicbtc');
INSERT INTO `huobi_symbols` VALUES (364, 'rte', 'eth', 8, 2, 'innovation', 'rteeth');
INSERT INTO `huobi_symbols` VALUES (365, 'cdc', 'btc', 10, 2, 'innovation', 'cdcbtc');
INSERT INTO `huobi_symbols` VALUES (366, 'pc', 'btc', 10, 2, 'innovation', 'pcbtc');
INSERT INTO `huobi_symbols` VALUES (367, 'dac', 'btc', 10, 2, 'innovation', 'dacbtc');
INSERT INTO `huobi_symbols` VALUES (368, 'egcc', 'btc', 10, 2, 'innovation', 'egccbtc');
INSERT INTO `huobi_symbols` VALUES (369, 'xmx', 'btc', 10, 2, 'innovation', 'xmxbtc');
INSERT INTO `huobi_symbols` VALUES (370, 'gsc', 'btc', 10, 2, 'innovation', 'gscbtc');
INSERT INTO `huobi_symbols` VALUES (371, 'lxt', 'btc', 10, 2, 'innovation', 'lxtbtc');
INSERT INTO `huobi_symbols` VALUES (372, 'portal', 'btc', 10, 2, 'innovation', 'portalbtc');
INSERT INTO `huobi_symbols` VALUES (373, 'lym', 'btc', 10, 2, 'innovation', 'lymbtc');
INSERT INTO `huobi_symbols` VALUES (374, 'uuu', 'btc', 10, 2, 'innovation', 'uuubtc');
INSERT INTO `huobi_symbols` VALUES (375, 'trio', 'btc', 8, 2, 'innovation', 'triobtc');
INSERT INTO `huobi_symbols` VALUES (376, 'kcash', 'btc', 10, 2, 'innovation', 'kcashbtc');
INSERT INTO `huobi_symbols` VALUES (377, 'mt', 'ht', 6, 4, 'innovation', 'mtht');
INSERT INTO `huobi_symbols` VALUES (378, 'mt', 'btc', 10, 2, 'innovation', 'mtbtc');
INSERT INTO `huobi_symbols` VALUES (379, 'kcash', 'ht', 6, 4, 'innovation', 'kcashht');
INSERT INTO `huobi_symbols` VALUES (380, '18c', 'btc', 10, 2, 'innovation', '18cbtc');
INSERT INTO `huobi_symbols` VALUES (381, 'gve', 'btc', 10, 2, 'innovation', 'gvebtc');
INSERT INTO `huobi_symbols` VALUES (382, 'cvcoin', 'btc', 8, 2, 'innovation', 'cvcoinbtc');
INSERT INTO `huobi_symbols` VALUES (383, 'ardr', 'btc', 8, 2, 'innovation', 'ardrbtc');
INSERT INTO `huobi_symbols` VALUES (384, 'ardr', 'eth', 6, 4, 'innovation', 'ardreth');
INSERT INTO `huobi_symbols` VALUES (385, 'hpt', 'usdt', 6, 4, 'innovation', 'hptusdt');
INSERT INTO `huobi_symbols` VALUES (386, 'hpt', 'btc', 10, 2, 'innovation', 'hptbtc');
INSERT INTO `huobi_symbols` VALUES (387, 'hpt', 'ht', 6, 4, 'innovation', 'hptht');
INSERT INTO `huobi_symbols` VALUES (388, 'xlm', 'usdt', 6, 4, 'innovation', 'xlmusdt');
INSERT INTO `huobi_symbols` VALUES (389, 'nano', 'eth', 6, 4, 'innovation', 'nanoeth');
INSERT INTO `huobi_symbols` VALUES (390, 'nano', 'btc', 6, 2, 'innovation', 'nanobtc');
INSERT INTO `huobi_symbols` VALUES (391, 'usdt', 'husd', 6, 4, 'main', 'usdthusd');
INSERT INTO `huobi_symbols` VALUES (392, 'btc', 'husd', 2, 4, 'main', 'btchusd');
INSERT INTO `huobi_symbols` VALUES (393, 'zen', 'eth', 6, 4, 'innovation', 'zeneth');
INSERT INTO `huobi_symbols` VALUES (394, 'zen', 'btc', 8, 2, 'innovation', 'zenbtc');
INSERT INTO `huobi_symbols` VALUES (395, 'eos', 'husd', 4, 4, 'main', 'eoshusd');
INSERT INTO `huobi_symbols` VALUES (396, 'eth', 'husd', 2, 4, 'main', 'ethhusd');
INSERT INTO `huobi_symbols` VALUES (397, 'xmr', 'usdt', 2, 4, 'main', 'xmrusdt');
INSERT INTO `huobi_symbols` VALUES (398, 'hit', 'usdt', 2, 4, 'innovation', 'hitusdt');
INSERT INTO `huobi_symbols` VALUES (399, 'link', 'usdt', 2, 4, 'innovation', 'linkusdt');
INSERT INTO `huobi_symbols` VALUES (400, 'shib', 'usdt', 2, 4, 'main', 'shibusdt');
INSERT INTO `huobi_symbols` VALUES (401, 'uni', 'usdt', 2, 4, 'main', 'uniusdt');
INSERT INTO `huobi_symbols` VALUES (402, 'nft', 'usdt', 2, 4, 'main', 'nftusdt');
INSERT INTO `huobi_symbols` VALUES (403, 'doge', 'usdt', 2, 4, 'main', 'dogeusdt');
INSERT INTO `huobi_symbols` VALUES (404, 'fil', 'usdt', 2, 4, 'main', 'filusdt');
INSERT INTO `huobi_symbols` VALUES (405, 'dot', 'usdt', 2, 4, 'main', 'dotusdt');
INSERT INTO `huobi_symbols` VALUES (406, 'sushi', 'usdt', 2, 4, 'main', 'sushiusdt');
INSERT INTO `huobi_symbols` VALUES (407, 'dydx', 'usdt', 2, 4, 'main', 'dydxusdt');
INSERT INTO `huobi_symbols` VALUES (408, 'cbk', 'usdt', 2, 4, 'main', 'cbkusdt');
INSERT INTO `huobi_symbols` VALUES (409, 'ydk', 'usdt', 2, 4, 'main', 'ydkusdt');
INSERT INTO `huobi_symbols` VALUES (410, 'df', 'usdt', 2, 4, 'main', 'dfusdt');

-- ----------------------------
-- Table structure for ieo_record
-- ----------------------------
DROP TABLE IF EXISTS `ieo_record`;
CREATE TABLE `ieo_record`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_at` int(10) UNSIGNED NOT NULL,
  `updated_at` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(25, 8) NOT NULL,
  `scount` decimal(25, 8) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ieo_record
-- ----------------------------

-- ----------------------------
-- Table structure for insurance_claim_applies
-- ----------------------------
DROP TABLE IF EXISTS `insurance_claim_applies`;
CREATE TABLE `insurance_claim_applies`  (
  `id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL COMMENT '用户id',
  `user_insurance_id` int(10) UNSIGNED NOT NULL COMMENT '用户保险单',
  `insurance_type` tinyint(1) UNSIGNED NOT NULL COMMENT '保险类型',
  `apply_status` tinyint(2) UNSIGNED NOT NULL DEFAULT 0 COMMENT '赔付状态。0，申请中，1，已赔付。2，已拒绝',
  `compensate` float(10, 2) NOT NULL DEFAULT 0.00 COMMENT '赔付金额',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `operator` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '操作人,auto,自动。',
  `refuse_reason` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '拒绝理由'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of insurance_claim_applies
-- ----------------------------

-- ----------------------------
-- Table structure for insurance_rules
-- ----------------------------
DROP TABLE IF EXISTS `insurance_rules`;
CREATE TABLE `insurance_rules`  (
  `id` int(11) NOT NULL,
  `insurance_type_id` smallint(5) UNSIGNED NOT NULL COMMENT '险种id',
  `amount` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '金额',
  `place_an_order_max` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '下单最大金额限制',
  `existing_number` smallint(5) UNSIGNED NOT NULL DEFAULT 0 COMMENT '可同时存在最大订单数'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '不同金额保险的不同规则。' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of insurance_rules
-- ----------------------------

-- ----------------------------
-- Table structure for insurance_types
-- ----------------------------
DROP TABLE IF EXISTS `insurance_types`;
CREATE TABLE `insurance_types`  (
  `id` int(11) NOT NULL,
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `currency_id` smallint(5) UNSIGNED NOT NULL COMMENT '币种',
  `type` tinyint(2) UNSIGNED NOT NULL DEFAULT 1 COMMENT '保险类型1，正向。2，反向。',
  `min_amount` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '最低购买额',
  `max_amount` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '最大购买额',
  `insurance_assets` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '保险资产占比%',
  `profit_termination_condition` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '盈利比例解约条件%',
  `defective_claims_condition` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '亏损比例理赔条件%（正向）',
  `defective_claims_condition2` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '亏损理赔条件2(反向)',
  `claims_times_daily` tinyint(2) UNSIGNED NOT NULL DEFAULT 0 COMMENT '每日赔付次数',
  `auto_claim` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '自动赔付0，否。1，是',
  `claim_rate` float(10, 2) UNSIGNED NOT NULL DEFAULT 100.00 COMMENT '赔付比例',
  `claim_direction` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '赔付去向。1，受保资产。2，可用资产。',
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态1，开启.0，关闭',
  `is_t_add_1` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否T加1，1，是。0，不是。'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '险种的类型。' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of insurance_types
-- ----------------------------

-- ----------------------------
-- Table structure for ip_whiltlist
-- ----------------------------
DROP TABLE IF EXISTS `ip_whiltlist`;
CREATE TABLE `ip_whiltlist`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipadder` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'ip地址',
  `type` tinyint(255) NULL DEFAULT NULL COMMENT '类型0=IP，1=代理',
  `status` tinyint(255) NULL DEFAULT NULL COMMENT '状态0=可用，1=禁用',
  `ctime` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `utime` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'ip白名单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ip_whiltlist
-- ----------------------------

-- ----------------------------
-- Table structure for jobs
-- ----------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs`  (
  `id` int(11) NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED NULL DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jobs
-- ----------------------------

-- ----------------------------
-- Table structure for js_news
-- ----------------------------
DROP TABLE IF EXISTS `js_news`;
CREATE TABLE `js_news`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `summary` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `published_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of js_news
-- ----------------------------

-- ----------------------------
-- Table structure for lbx_hashes
-- ----------------------------
DROP TABLE IF EXISTS `lbx_hashes`;
CREATE TABLE `lbx_hashes`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `wallet_id` int(11) NOT NULL COMMENT '钱包id',
  `txid` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '链上交易hash',
  `type` tinyint(4) NOT NULL DEFAULT 0 COMMENT '业务类型:0.归拢,1.提币 2.打入手续费',
  `amount` decimal(20, 8) NOT NULL COMMENT '数量',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 未处理  1处理成功   2处理失败',
  `created_at` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lbx_hashes
-- ----------------------------

-- ----------------------------
-- Table structure for legal_deal
-- ----------------------------
DROP TABLE IF EXISTS `legal_deal`;
CREATE TABLE `legal_deal`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `legal_deal_send_id` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `seller_id` int(11) NOT NULL DEFAULT 0,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `is_sure` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0未确认 1已确认 2已取消 3已付款',
  `pay_orders_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL COMMENT '付款凭证',
  `create_time` int(11) NOT NULL DEFAULT 0,
  `update_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of legal_deal
-- ----------------------------

-- ----------------------------
-- Table structure for legal_deal_send
-- ----------------------------
DROP TABLE IF EXISTS `legal_deal_send`;
CREATE TABLE `legal_deal_send`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller_id` int(11) NOT NULL DEFAULT 0,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `type` enum('buy','sell') CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'sell',
  `way` enum('bank','we_chat','ali_pay') CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT 'bank',
  `price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `total_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `surplus_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `min_number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `max_number` decimal(20, 5) NULL DEFAULT 0.00000,
  `is_done` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0  1已完成  2撤回',
  `create_time` int(11) NOT NULL DEFAULT 0,
  `is_shelves` int(4) NULL DEFAULT 1 COMMENT '1:上架   2下架',
  `is_sendback` int(11) NULL DEFAULT 1 COMMENT '1:未撤回  2：撤回',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of legal_deal_send
-- ----------------------------

-- ----------------------------
-- Table structure for legal_order
-- ----------------------------
DROP TABLE IF EXISTS `legal_order`;
CREATE TABLE `legal_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '买家ID',
  `status` int(1) NOT NULL DEFAULT 0 COMMENT '-1超时关闭 0等待付款 1已经付款 2订单完成',
  `created_at` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '购买时间',
  `updated_at` datetime(6) NULL DEFAULT NULL COMMENT '更新时间',
  `amount` decimal(10, 2) NULL DEFAULT NULL,
  `usdt_amount` decimal(10, 6) NULL DEFAULT NULL,
  `rate` decimal(10, 2) NULL DEFAULT NULL,
  `pay_way` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'wechat alipay bank',
  `pay_account` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付款到账号',
  `pay_time` datetime(6) NULL DEFAULT NULL COMMENT '付款时间',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `type` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'buy' COMMENT '订单类型',
  `store_id` int(10) NULL DEFAULT NULL COMMENT '店铺ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `type`(`type`) USING BTREE,
  INDEX `storeid`(`store_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of legal_order
-- ----------------------------

-- ----------------------------
-- Table structure for legal_store
-- ----------------------------
DROP TABLE IF EXISTS `legal_store`;
CREATE TABLE `legal_store`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商家名称',
  `bank_name` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商家银行名',
  `bank_account` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '银行账号',
  `bank_user` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '开户人',
  `bank_subname` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '开户行',
  `alipay_account` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '支付宝账户',
  `alipay_qrcode` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '支付宝二维码',
  `wechat_account` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '微信账号',
  `wechat_qrcode` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '微信二维码',
  `min_num` decimal(10, 2) NOT NULL COMMENT '最小充值数量',
  `max_num` decimal(10, 2) NOT NULL COMMENT '最大充值数量',
  `min_num_wid` decimal(10, 2) NULL DEFAULT NULL COMMENT '最小提现数量',
  `max_num_wid` decimal(10, 2) NULL DEFAULT NULL COMMENT '最小提现数量',
  `rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '充值手续费',
  `rate_sell` decimal(10, 2) NULL DEFAULT NULL COMMENT '提现手续费',
  `updated_at` int(10) UNSIGNED NULL DEFAULT NULL,
  `created_at` int(10) UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of legal_store
-- ----------------------------
INSERT INTO `legal_store` VALUES (1, '诚信商家', '工商银行', '62210098909921322', '李八月', '西城支行', 'ss', 'd', 'd', 'd', 100.00, 10000.00, 100.00, 10000.00, 6.58, 6.56, 2021, 2021);

-- ----------------------------
-- Table structure for level
-- ----------------------------
DROP TABLE IF EXISTS `level`;
CREATE TABLE `level`  (
  `id` int(11) NOT NULL,
  `name` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `fill_currency` decimal(25, 4) NOT NULL DEFAULT 0.0000 COMMENT '充币数量',
  `direct_drive_count` int(11) NOT NULL DEFAULT 0 COMMENT '直推数量',
  `direct_drive_price` decimal(25, 4) NOT NULL DEFAULT 0.0000 COMMENT '直推金额',
  `max_algebra` int(20) NOT NULL DEFAULT 0 COMMENT '最大代数',
  `level` int(25) NOT NULL DEFAULT 0 COMMENT '级别'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of level
-- ----------------------------

-- ----------------------------
-- Table structure for lever_multiple
-- ----------------------------
DROP TABLE IF EXISTS `lever_multiple`;
CREATE TABLE `lever_multiple`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` int(11) NULL DEFAULT 1 COMMENT '1倍数  2手数',
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `currency_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 361 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '币种合约杠杆数' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lever_multiple
-- ----------------------------
INSERT INTO `lever_multiple` VALUES (192, 1, '100', 1);
INSERT INTO `lever_multiple` VALUES (194, 1, '5', 2);
INSERT INTO `lever_multiple` VALUES (195, 1, '10', 2);
INSERT INTO `lever_multiple` VALUES (196, 1, '20', 2);
INSERT INTO `lever_multiple` VALUES (197, 1, '50', 2);
INSERT INTO `lever_multiple` VALUES (198, 1, '100', 2);
INSERT INTO `lever_multiple` VALUES (199, 1, '150', 2);
INSERT INTO `lever_multiple` VALUES (200, 1, '5', 3);
INSERT INTO `lever_multiple` VALUES (201, 1, '10', 3);
INSERT INTO `lever_multiple` VALUES (202, 1, '20', 3);
INSERT INTO `lever_multiple` VALUES (203, 1, '50', 3);
INSERT INTO `lever_multiple` VALUES (204, 1, '100', 3);
INSERT INTO `lever_multiple` VALUES (205, 1, '150', 3);
INSERT INTO `lever_multiple` VALUES (206, 1, '5', 4);
INSERT INTO `lever_multiple` VALUES (207, 1, '10', 4);
INSERT INTO `lever_multiple` VALUES (208, 1, '20', 4);
INSERT INTO `lever_multiple` VALUES (209, 1, '50', 4);
INSERT INTO `lever_multiple` VALUES (210, 1, '100', 4);
INSERT INTO `lever_multiple` VALUES (211, 1, '150', 4);
INSERT INTO `lever_multiple` VALUES (212, 1, '5', 5);
INSERT INTO `lever_multiple` VALUES (213, 1, '10', 5);
INSERT INTO `lever_multiple` VALUES (214, 1, '20', 5);
INSERT INTO `lever_multiple` VALUES (215, 1, '50', 5);
INSERT INTO `lever_multiple` VALUES (216, 1, '100', 5);
INSERT INTO `lever_multiple` VALUES (217, 1, '150', 5);
INSERT INTO `lever_multiple` VALUES (218, 1, '5', 6);
INSERT INTO `lever_multiple` VALUES (219, 1, '10', 6);
INSERT INTO `lever_multiple` VALUES (220, 1, '20', 6);
INSERT INTO `lever_multiple` VALUES (221, 1, '50', 6);
INSERT INTO `lever_multiple` VALUES (222, 1, '100', 6);
INSERT INTO `lever_multiple` VALUES (223, 1, '150', 6);
INSERT INTO `lever_multiple` VALUES (224, 1, '5', 7);
INSERT INTO `lever_multiple` VALUES (225, 1, '10', 7);
INSERT INTO `lever_multiple` VALUES (226, 1, '20', 7);
INSERT INTO `lever_multiple` VALUES (227, 1, '50', 7);
INSERT INTO `lever_multiple` VALUES (228, 1, '100', 7);
INSERT INTO `lever_multiple` VALUES (229, 1, '150', 7);
INSERT INTO `lever_multiple` VALUES (230, 1, '5', 8);
INSERT INTO `lever_multiple` VALUES (231, 1, '10', 8);
INSERT INTO `lever_multiple` VALUES (232, 1, '20', 8);
INSERT INTO `lever_multiple` VALUES (233, 1, '50', 8);
INSERT INTO `lever_multiple` VALUES (234, 1, '100', 8);
INSERT INTO `lever_multiple` VALUES (235, 1, '150', 8);
INSERT INTO `lever_multiple` VALUES (236, 1, '5', 9);
INSERT INTO `lever_multiple` VALUES (237, 1, '10', 9);
INSERT INTO `lever_multiple` VALUES (238, 1, '20', 9);
INSERT INTO `lever_multiple` VALUES (239, 1, '50', 9);
INSERT INTO `lever_multiple` VALUES (240, 1, '100', 9);
INSERT INTO `lever_multiple` VALUES (241, 1, '150', 9);
INSERT INTO `lever_multiple` VALUES (242, 1, '5', 10);
INSERT INTO `lever_multiple` VALUES (243, 1, '10', 10);
INSERT INTO `lever_multiple` VALUES (244, 1, '20', 10);
INSERT INTO `lever_multiple` VALUES (245, 1, '50', 10);
INSERT INTO `lever_multiple` VALUES (246, 1, '100', 10);
INSERT INTO `lever_multiple` VALUES (247, 1, '150', 10);
INSERT INTO `lever_multiple` VALUES (248, 1, '5', 11);
INSERT INTO `lever_multiple` VALUES (249, 1, '10', 11);
INSERT INTO `lever_multiple` VALUES (250, 1, '20', 11);
INSERT INTO `lever_multiple` VALUES (251, 1, '50', 11);
INSERT INTO `lever_multiple` VALUES (252, 1, '100', 11);
INSERT INTO `lever_multiple` VALUES (253, 1, '150', 11);
INSERT INTO `lever_multiple` VALUES (254, 1, '5', 13);
INSERT INTO `lever_multiple` VALUES (255, 1, '10', 13);
INSERT INTO `lever_multiple` VALUES (256, 1, '20', 13);
INSERT INTO `lever_multiple` VALUES (257, 1, '50', 13);
INSERT INTO `lever_multiple` VALUES (258, 1, '100', 13);
INSERT INTO `lever_multiple` VALUES (259, 1, '150', 13);
INSERT INTO `lever_multiple` VALUES (260, 1, '5', 14);
INSERT INTO `lever_multiple` VALUES (261, 1, '10', 14);
INSERT INTO `lever_multiple` VALUES (262, 1, '20', 14);
INSERT INTO `lever_multiple` VALUES (263, 1, '50', 14);
INSERT INTO `lever_multiple` VALUES (264, 1, '100', 14);
INSERT INTO `lever_multiple` VALUES (265, 1, '150', 14);
INSERT INTO `lever_multiple` VALUES (269, 1, '50', 1);
INSERT INTO `lever_multiple` VALUES (270, 1, '20', 1);
INSERT INTO `lever_multiple` VALUES (271, 1, '5', 15);
INSERT INTO `lever_multiple` VALUES (272, 1, '10', 15);
INSERT INTO `lever_multiple` VALUES (273, 1, '20', 15);
INSERT INTO `lever_multiple` VALUES (274, 1, '50', 15);
INSERT INTO `lever_multiple` VALUES (275, 1, '100', 15);
INSERT INTO `lever_multiple` VALUES (276, 1, '150', 15);
INSERT INTO `lever_multiple` VALUES (277, 1, '5', 16);
INSERT INTO `lever_multiple` VALUES (278, 1, '10', 16);
INSERT INTO `lever_multiple` VALUES (279, 1, '20', 16);
INSERT INTO `lever_multiple` VALUES (280, 1, '50', 16);
INSERT INTO `lever_multiple` VALUES (281, 1, '100', 16);
INSERT INTO `lever_multiple` VALUES (282, 1, '150', 16);
INSERT INTO `lever_multiple` VALUES (283, 1, '5', 17);
INSERT INTO `lever_multiple` VALUES (284, 1, '10', 17);
INSERT INTO `lever_multiple` VALUES (285, 1, '20', 17);
INSERT INTO `lever_multiple` VALUES (286, 1, '50', 17);
INSERT INTO `lever_multiple` VALUES (287, 1, '100', 17);
INSERT INTO `lever_multiple` VALUES (288, 1, '150', 17);
INSERT INTO `lever_multiple` VALUES (289, 1, '5', 18);
INSERT INTO `lever_multiple` VALUES (290, 1, '10', 18);
INSERT INTO `lever_multiple` VALUES (291, 1, '20', 18);
INSERT INTO `lever_multiple` VALUES (292, 1, '50', 18);
INSERT INTO `lever_multiple` VALUES (293, 1, '100', 18);
INSERT INTO `lever_multiple` VALUES (294, 1, '150', 18);
INSERT INTO `lever_multiple` VALUES (295, 1, '5', 19);
INSERT INTO `lever_multiple` VALUES (296, 1, '10', 19);
INSERT INTO `lever_multiple` VALUES (297, 1, '20', 19);
INSERT INTO `lever_multiple` VALUES (298, 1, '50', 19);
INSERT INTO `lever_multiple` VALUES (299, 1, '100', 19);
INSERT INTO `lever_multiple` VALUES (300, 1, '150', 19);
INSERT INTO `lever_multiple` VALUES (301, 1, '5', 20);
INSERT INTO `lever_multiple` VALUES (302, 1, '10', 20);
INSERT INTO `lever_multiple` VALUES (303, 1, '20', 20);
INSERT INTO `lever_multiple` VALUES (304, 1, '50', 20);
INSERT INTO `lever_multiple` VALUES (305, 1, '100', 20);
INSERT INTO `lever_multiple` VALUES (306, 1, '150', 20);
INSERT INTO `lever_multiple` VALUES (307, 1, '5', 21);
INSERT INTO `lever_multiple` VALUES (308, 1, '10', 21);
INSERT INTO `lever_multiple` VALUES (309, 1, '20', 21);
INSERT INTO `lever_multiple` VALUES (310, 1, '50', 21);
INSERT INTO `lever_multiple` VALUES (311, 1, '100', 21);
INSERT INTO `lever_multiple` VALUES (312, 1, '150', 21);
INSERT INTO `lever_multiple` VALUES (313, 1, '5', 22);
INSERT INTO `lever_multiple` VALUES (314, 1, '10', 22);
INSERT INTO `lever_multiple` VALUES (315, 1, '20', 22);
INSERT INTO `lever_multiple` VALUES (316, 1, '50', 22);
INSERT INTO `lever_multiple` VALUES (317, 1, '100', 22);
INSERT INTO `lever_multiple` VALUES (318, 1, '150', 22);
INSERT INTO `lever_multiple` VALUES (319, 1, '5', 23);
INSERT INTO `lever_multiple` VALUES (320, 1, '10', 23);
INSERT INTO `lever_multiple` VALUES (321, 1, '20', 23);
INSERT INTO `lever_multiple` VALUES (322, 1, '50', 23);
INSERT INTO `lever_multiple` VALUES (323, 1, '100', 23);
INSERT INTO `lever_multiple` VALUES (324, 1, '150', 23);
INSERT INTO `lever_multiple` VALUES (325, 1, '5', 24);
INSERT INTO `lever_multiple` VALUES (326, 1, '10', 24);
INSERT INTO `lever_multiple` VALUES (327, 1, '20', 24);
INSERT INTO `lever_multiple` VALUES (328, 1, '50', 24);
INSERT INTO `lever_multiple` VALUES (329, 1, '100', 24);
INSERT INTO `lever_multiple` VALUES (330, 1, '150', 24);
INSERT INTO `lever_multiple` VALUES (331, 1, '5', 25);
INSERT INTO `lever_multiple` VALUES (332, 1, '10', 25);
INSERT INTO `lever_multiple` VALUES (333, 1, '20', 25);
INSERT INTO `lever_multiple` VALUES (334, 1, '50', 25);
INSERT INTO `lever_multiple` VALUES (335, 1, '100', 25);
INSERT INTO `lever_multiple` VALUES (336, 1, '150', 25);
INSERT INTO `lever_multiple` VALUES (337, 1, '5', 26);
INSERT INTO `lever_multiple` VALUES (338, 1, '10', 26);
INSERT INTO `lever_multiple` VALUES (339, 1, '20', 26);
INSERT INTO `lever_multiple` VALUES (340, 1, '50', 26);
INSERT INTO `lever_multiple` VALUES (341, 1, '100', 26);
INSERT INTO `lever_multiple` VALUES (342, 1, '150', 26);
INSERT INTO `lever_multiple` VALUES (343, 1, '5', 27);
INSERT INTO `lever_multiple` VALUES (344, 1, '10', 27);
INSERT INTO `lever_multiple` VALUES (345, 1, '20', 27);
INSERT INTO `lever_multiple` VALUES (346, 1, '50', 27);
INSERT INTO `lever_multiple` VALUES (347, 1, '100', 27);
INSERT INTO `lever_multiple` VALUES (348, 1, '150', 27);
INSERT INTO `lever_multiple` VALUES (349, 1, '5', 28);
INSERT INTO `lever_multiple` VALUES (350, 1, '10', 28);
INSERT INTO `lever_multiple` VALUES (351, 1, '20', 28);
INSERT INTO `lever_multiple` VALUES (352, 1, '50', 28);
INSERT INTO `lever_multiple` VALUES (353, 1, '100', 28);
INSERT INTO `lever_multiple` VALUES (354, 1, '150', 28);
INSERT INTO `lever_multiple` VALUES (355, 1, '5', 29);
INSERT INTO `lever_multiple` VALUES (356, 1, '10', 29);
INSERT INTO `lever_multiple` VALUES (357, 1, '20', 29);
INSERT INTO `lever_multiple` VALUES (358, 1, '50', 29);
INSERT INTO `lever_multiple` VALUES (359, 1, '100', 29);
INSERT INTO `lever_multiple` VALUES (360, 1, '150', 29);

-- ----------------------------
-- Table structure for lever_tolegal
-- ----------------------------
DROP TABLE IF EXISTS `lever_tolegal`;
CREATE TABLE `lever_tolegal`  (
  `id` int(11) NOT NULL,
  `user_id` int(11) NULL DEFAULT NULL,
  `number` decimal(11, 5) NULL DEFAULT NULL COMMENT '杠杆转c2c数量',
  `add_time` int(11) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT 1 COMMENT '1:c2c转杠杆  2杠杆转c2c',
  `status` int(11) NULL DEFAULT 1 COMMENT '1:未审核   2：审核通过 3:审核不通过'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '杠杆账户转c2c账户后台审核' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lever_tolegal
-- ----------------------------

-- ----------------------------
-- Table structure for lever_transaction
-- ----------------------------
DROP TABLE IF EXISTS `lever_transaction`;
CREATE TABLE `lever_transaction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` tinyint(4) UNSIGNED NOT NULL DEFAULT 0 COMMENT '买卖类型:1.买入,2.卖出',
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `currency` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '交易id',
  `legal` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '法币id',
  `origin_price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '原始价格',
  `price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '开仓价格(点差处理之后)',
  `update_price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '当前价格',
  `target_profit_price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '止盈价格',
  `stop_loss_price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '止亏价格',
  `share` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '手数',
  `number` decimal(20, 5) UNSIGNED NOT NULL DEFAULT 0.00000 COMMENT '手数换算数量(非放大的)',
  `multiple` tinyint(4) UNSIGNED NOT NULL DEFAULT 0 COMMENT '倍数',
  `origin_caution_money` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '初始保证金',
  `caution_money` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '当前可用保证金',
  `fact_profits` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '最终盈亏',
  `trade_fee` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '交易手续费',
  `overnight` decimal(20, 4) UNSIGNED NOT NULL DEFAULT 0.0000 COMMENT '隔夜费率,百分比',
  `overnight_money` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '隔夜费金额',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '交易状态:0.挂单中,1.交易中,2.平仓中,3.已平仓,4.已撤单',
  `settled` tinyint(4) NOT NULL DEFAULT 0 COMMENT '结算状态:0.未结算,1.已结算',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '下单时间',
  `transaction_time` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '交易时间',
  `update_time` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '价格刷新时间(毫秒级)',
  `handle_time` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '平仓时间',
  `complete_time` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '完成时间',
  `agent_path` varchar(2048) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '1' COMMENT '代理商关系',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '合约交易记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lever_transaction
-- ----------------------------

-- ----------------------------
-- Table structure for lh_bank_account
-- ----------------------------
DROP TABLE IF EXISTS `lh_bank_account`;
CREATE TABLE `lh_bank_account`  (
  `id` int(11) NOT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `p_uid` int(11) NULL DEFAULT NULL,
  `df_balance` decimal(25, 8) NULL DEFAULT 0.00000000,
  `usdt_balance` decimal(25, 8) NULL DEFAULT 0.00000000,
  `total_profit` decimal(25, 8) NULL DEFAULT 0.00000000,
  `total_deposit_amount` decimal(25, 8) NULL DEFAULT NULL,
  `team_deposit_amount` decimal(25, 8) NULL DEFAULT NULL COMMENT '团队存款总量',
  `m_level` tinyint(4) NULL DEFAULT 0 COMMENT '直推级别',
  `vip_level` tinyint(4) NULL DEFAULT 0 COMMENT '团队级别',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '1:正常',
  `updated_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `vip_log` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_bank_account
-- ----------------------------

-- ----------------------------
-- Table structure for lh_bank_account_log
-- ----------------------------
DROP TABLE IF EXISTS `lh_bank_account_log`;
CREATE TABLE `lh_bank_account_log`  (
  `id` int(11) NOT NULL,
  `account_id` int(11) NULL DEFAULT NULL,
  `type` tinyint(1) NULL DEFAULT NULL COMMENT '1:usdt账户 2:df-one',
  `amount` decimal(25, 8) NULL DEFAULT NULL COMMENT '数量',
  `description` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_bank_account_log
-- ----------------------------

-- ----------------------------
-- Table structure for lh_bank_team_member
-- ----------------------------
DROP TABLE IF EXISTS `lh_bank_team_member`;
CREATE TABLE `lh_bank_team_member`  (
  `id` int(11) NOT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `leader_uid` int(11) NULL DEFAULT NULL,
  `generation` int(11) NULL DEFAULT NULL COMMENT '第几代团队',
  `created_at` datetime NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_bank_team_member
-- ----------------------------

-- ----------------------------
-- Table structure for lh_deposit_config
-- ----------------------------
DROP TABLE IF EXISTS `lh_deposit_config`;
CREATE TABLE `lh_deposit_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `currency_id` int(11) NOT NULL,
  `interest_rate` decimal(10, 4) NOT NULL,
  `save_min` decimal(20, 8) NOT NULL DEFAULT 0.00000000,
  `day` int(10) NOT NULL,
  `created_at` datetime NOT NULL,
  `faxing` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否新币发行',
  `faxing_name` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '新币名称',
  `faxing_begin` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '开始日期',
  `faxing_end` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '结束日期',
  `faxing_num` int(11) NOT NULL COMMENT '发行数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '理财产品' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lh_deposit_config
-- ----------------------------
INSERT INTO `lh_deposit_config` VALUES (11, 3, 1.8000, 100.00000000, 5, '2021-03-21 19:43:02', 0, '', '', '', 0);
INSERT INTO `lh_deposit_config` VALUES (12, 3, 7.6800, 10000.00000000, 15, '2021-03-21 19:44:19', 0, '', '', '', 0);
INSERT INTO `lh_deposit_config` VALUES (13, 3, 16.0300, 50000.00000000, 30, '2021-03-21 19:44:58', 0, '', '', '', 0);
INSERT INTO `lh_deposit_config` VALUES (15, 3, 41.6000, 100000.00000000, 60, '2021-03-21 19:46:34', 0, '', '', '', 0);

-- ----------------------------
-- Table structure for lh_deposit_order
-- ----------------------------
DROP TABLE IF EXISTS `lh_deposit_order`;
CREATE TABLE `lh_deposit_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  `currency_id` int(11) NOT NULL,
  `amount` int(11) NOT NULL COMMENT '解冻数量',
  `day_rate` decimal(10, 5) NOT NULL COMMENT '日利率',
  `total_interest` decimal(20, 8) NULL DEFAULT 0.00000000 COMMENT '总利息',
  `last_settle_time` date NULL DEFAULT NULL COMMENT '上次结息时间',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `end_at` date NULL DEFAULT NULL COMMENT '结束日期',
  `start_at` date NULL DEFAULT NULL COMMENT '开始时间',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '1:进行中 2：已结束',
  `is_return_reward` tinyint(1) NULL DEFAULT 0 COMMENT '是否执行反佣逻辑',
  `is_cancel` tinyint(1) NULL DEFAULT 0 COMMENT '是否毁约',
  `config_id` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '理财订单' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_deposit_order
-- ----------------------------

-- ----------------------------
-- Table structure for lh_deposit_order_log
-- ----------------------------
DROP TABLE IF EXISTS `lh_deposit_order_log`;
CREATE TABLE `lh_deposit_order_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `interest_amount` decimal(25, 8) NULL DEFAULT NULL COMMENT '利息数',
  `lh_order_id` int(11) NULL DEFAULT NULL,
  `user_id` int(11) NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL COMMENT '什么时候结的',
  `interest_day` date NULL DEFAULT NULL COMMENT '哪天的利息',
  `currency_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `orderIndex`(`lh_order_id`, `interest_day`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_deposit_order_log
-- ----------------------------

-- ----------------------------
-- Table structure for lh_loan_order
-- ----------------------------
DROP TABLE IF EXISTS `lh_loan_order`;
CREATE TABLE `lh_loan_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bank_account_id` int(11) NULL DEFAULT NULL,
  `amount` int(11) NOT NULL COMMENT '存款数量',
  `day_rate` decimal(10, 5) NOT NULL COMMENT '日利率',
  `total_interest` decimal(20, 8) NULL DEFAULT 0.00000000 COMMENT '总利息',
  `total_return` decimal(20, 8) NULL DEFAULT NULL COMMENT '总还款数',
  `last_settle_time` date NULL DEFAULT NULL COMMENT '上次结息时间',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `end_at` date NULL DEFAULT NULL COMMENT '结束日期',
  `start_at` date NULL DEFAULT NULL COMMENT '开始时间',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '1:进行中 2：已还清',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_loan_order
-- ----------------------------

-- ----------------------------
-- Table structure for lh_sending_check
-- ----------------------------
DROP TABLE IF EXISTS `lh_sending_check`;
CREATE TABLE `lh_sending_check`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户邮箱',
  `config_id` int(11) NULL DEFAULT NULL COMMENT '新币id',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '审核状态 1为未审核 2已审核',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '新币申购审核' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lh_sending_check
-- ----------------------------

-- ----------------------------
-- Table structure for lh_sending_config
-- ----------------------------
DROP TABLE IF EXISTS `lh_sending_config`;
CREATE TABLE `lh_sending_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `new_currency_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '新币名称',
  `currency_id` int(11) NOT NULL COMMENT '申购兑换币',
  `change_rate` decimal(10, 4) NOT NULL COMMENT '兑换率',
  `interest_rate` decimal(10, 4) NOT NULL COMMENT '收益率',
  `predict_rate` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '预计收益率',
  `num` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '申购总数量',
  `buy_num` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '最小购买数量',
  `day` int(11) NULL DEFAULT 0 COMMENT '锁仓时间',
  `send_start` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申购开始时间',
  `online_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '预计上线时间',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '编辑时间',
  `introduction` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '介绍',
  `last_num` decimal(20, 4) NULL DEFAULT NULL COMMENT '剩余库存',
  `is_recommend` tinyint(1) NULL DEFAULT 2 COMMENT '是否推荐',
  `recommend_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '推荐标题',
  `recommend_content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '推荐内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lh_sending_config
-- ----------------------------
INSERT INTO `lh_sending_config` VALUES (1, 'TMC', 3, 1.3500, 500.0000, '500%', 20000000.0000, 20000.0000, 20, '2022-04-05 00:00:00', '2022-04-26 00:00:00', '2022-04-03 23:59:47', '2022-04-04 00:01:55', 'TMC is an erc-20 vault token that represents NFT assets within the NFTX vault. Vault tokens allow NFTX to be a platform to create a liquid market for illiquid NFTs.', 1219259.2598, 2, 'New Coin TMC release announcement', 'Dear users, Hello! New Coin TMC was officially applied for through the exchange on April 4, 2022, New York time. The subscription period is: April 4, 2022 to April 26, 2022.');

-- ----------------------------
-- Table structure for lh_sending_order
-- ----------------------------
DROP TABLE IF EXISTS `lh_sending_order`;
CREATE TABLE `lh_sending_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `currency_id` int(11) NOT NULL,
  `day` int(11) NOT NULL COMMENT '锁仓时间',
  `amount` decimal(20, 4) NOT NULL COMMENT '购买币数量',
  `change_rate` decimal(20, 4) NOT NULL COMMENT '兑换率',
  `new_currency_num` decimal(20, 4) NOT NULL COMMENT '新币数量',
  `interest` decimal(20, 4) NOT NULL DEFAULT 0.0000 COMMENT '收益',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(4) NULL DEFAULT NULL COMMENT '1申购中 2赎回中 3已完成',
  `config_id` int(11) NOT NULL,
  `original_interest` decimal(20, 4) NULL DEFAULT NULL COMMENT '原币收益',
  `exam_status` tinyint(1) NULL DEFAULT 3 COMMENT '1审核通过  2审核不通过 3待审核',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of lh_sending_order
-- ----------------------------

-- ----------------------------
-- Table structure for market
-- ----------------------------
DROP TABLE IF EXISTS `market`;
CREATE TABLE `market`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `symbol` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `website_slug` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `rank` int(11) NOT NULL DEFAULT 0,
  `circulating_supply` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `total_supply` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `max_supply` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `quotes` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `last_updated` int(10) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of market
-- ----------------------------
INSERT INTO `market` VALUES (1, 'Bitcoin', 'BTC', '', 1, 18930300, 18930300, 21000000, 'a:1:{s:3:\"USD\";a:13:{s:5:\"price\";d:43340.03857196392;s:10:\"volume_24h\";d:18448845037.03032;s:17:\"volume_change_24h\";d:-22.1692;s:17:\"percent_change_1h\";d:-0.52612362;s:18:\"percent_change_24h\";d:0.02055955;s:17:\"percent_change_7d\";d:3.6521687;s:18:\"percent_change_30d\";d:-9.98105749;s:18:\"percent_change_60d\";d:-28.39226632;s:18:\"percent_change_90d\";d:-28.41006992;s:10:\"market_cap\";d:820439932178.8486;s:20:\"market_cap_dominance\";d:39.5588;s:24:\"fully_diluted_market_cap\";d:910140810011.24;s:12:\"last_updated\";s:24:\"2022-01-15T21:59:00.000Z\";}}', 2022);
INSERT INTO `market` VALUES (2, 'Litecoin', 'LTC', '', 22, 69421157, 84000000, 84000000, 'a:1:{s:3:\"USD\";a:13:{s:5:\"price\";d:147.9978753775052;s:10:\"volume_24h\";d:1005808622.3592908;s:17:\"volume_change_24h\";d:-17.0569;s:17:\"percent_change_1h\";d:-0.49548725;s:18:\"percent_change_24h\";d:1.83946483;s:17:\"percent_change_7d\";d:13.82970403;s:18:\"percent_change_30d\";d:-2.36676995;s:18:\"percent_change_60d\";d:-36.67178273;s:18:\"percent_change_90d\";d:-18.6176573;s:10:\"market_cap\";d:10274183741.48423;s:20:\"market_cap_dominance\";d:0.4952;s:24:\"fully_diluted_market_cap\";d:12431821531.71;s:12:\"last_updated\";s:24:\"2022-01-15T21:59:00.000Z\";}}', 2022);

-- ----------------------------
-- Table structure for market_day
-- ----------------------------
DROP TABLE IF EXISTS `market_day`;
CREATE TABLE `market_day`  (
  `id` int(11) NOT NULL,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `legal_id` int(11) NOT NULL DEFAULT 0,
  `start_price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `end_price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `highest` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `mminimum` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `times` varchar(36) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `mar_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `type` int(11) NOT NULL DEFAULT 0
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of market_day
-- ----------------------------

-- ----------------------------
-- Table structure for market_hour
-- ----------------------------
DROP TABLE IF EXISTS `market_hour`;
CREATE TABLE `market_hour`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `legal_id` int(11) NOT NULL DEFAULT 0,
  `start_price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `end_price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `highest` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `mminimum` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `day_time` int(11) NOT NULL DEFAULT 0,
  `type` tinyint(4) NOT NULL DEFAULT 0,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `mar_id` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `period` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `sign` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `currency_id`(`currency_id`, `legal_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '小时市场行情' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of market_hour
-- ----------------------------

-- ----------------------------
-- Table structure for micro_numbers
-- ----------------------------
DROP TABLE IF EXISTS `micro_numbers`;
CREATE TABLE `micro_numbers`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `currency_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '币种id',
  `number` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '数量',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of micro_numbers
-- ----------------------------
INSERT INTO `micro_numbers` VALUES (44, 3, 1000.00000000, '2020-03-18 15:21:52', '2020-07-26 15:33:30');
INSERT INTO `micro_numbers` VALUES (45, 3, 100.00000000, '2020-03-18 15:21:56', '2020-03-25 22:08:18');
INSERT INTO `micro_numbers` VALUES (46, 3, 500.00000000, '2020-03-18 15:22:00', '2020-03-18 15:22:00');
INSERT INTO `micro_numbers` VALUES (47, 3, 200.00000000, '2020-04-29 06:25:05', '2020-07-26 15:32:55');
INSERT INTO `micro_numbers` VALUES (48, 3, 100000.00000000, '2020-12-30 19:46:44', '2020-12-30 19:46:44');
INSERT INTO `micro_numbers` VALUES (49, 3, 0.00000000, '2021-05-11 04:49:04', '2021-05-11 04:49:04');
INSERT INTO `micro_numbers` VALUES (50, 3, 5.00000000, '2021-11-30 21:20:29', '2021-11-30 21:20:29');

-- ----------------------------
-- Table structure for micro_orders
-- ----------------------------
DROP TABLE IF EXISTS `micro_orders`;
CREATE TABLE `micro_orders`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `match_id` int(11) UNSIGNED NOT NULL COMMENT '交易对id',
  `currency_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '支付的币种',
  `type` tinyint(4) NOT NULL DEFAULT 0 COMMENT '买卖类型1.买涨,2.买跌',
  `is_insurance` tinyint(4) NOT NULL DEFAULT 0 COMMENT '订单险种:0.无,1.正向，2反向。',
  `seconds` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '秒数',
  `number` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '下单数量',
  `open_price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '开仓价',
  `end_price` decimal(20, 8) UNSIGNED NOT NULL DEFAULT 0.00000000 COMMENT '收盘价',
  `fee` decimal(20, 8) UNSIGNED NOT NULL COMMENT '手续费',
  `profit_ratio` decimal(20, 2) UNSIGNED NOT NULL COMMENT '收益率',
  `fact_profits` decimal(20, 8) NOT NULL COMMENT '最终收益',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '状态:1.交易中,2.平仓中,3.已平仓',
  `pre_profit_result` tinyint(4) NOT NULL DEFAULT 0 COMMENT '预设盈利状态:-1.亏损,0.未设置,1.盈利',
  `profit_result` tinyint(4) NOT NULL DEFAULT 0 COMMENT '盈利结果:-1.亏损,0.平,1.盈利',
  `created_at` timestamp NULL DEFAULT NULL COMMENT '提交日期',
  `updated_at` timestamp NULL DEFAULT NULL COMMENT '更新日期',
  `handled_at` timestamp NULL DEFAULT NULL COMMENT '平仓时间',
  `complete_at` timestamp NULL DEFAULT NULL COMMENT '完成时间',
  `return_at` timestamp NULL DEFAULT NULL COMMENT '返还手续费的时间',
  `agent_path` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '代理商关系',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '秒合约订单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of micro_orders
-- ----------------------------

-- ----------------------------
-- Table structure for micro_seconds
-- ----------------------------
DROP TABLE IF EXISTS `micro_seconds`;
CREATE TABLE `micro_seconds`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seconds` int(11) UNSIGNED NOT NULL COMMENT '秒数',
  `min_num` int(11) NOT NULL DEFAULT 0 COMMENT '最小下注限制（0）不限',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '状态:0.禁用,1.启用',
  `profit_ratio` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '收益率',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '秒合约秒数配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of micro_seconds
-- ----------------------------
INSERT INTO `micro_seconds` VALUES (1, 30, 5, 1, 40.00, '2019-04-01 00:00:00', '2021-12-18 02:19:33');
INSERT INTO `micro_seconds` VALUES (3, 60, 300, 1, 50.00, NULL, '2021-12-16 04:54:20');
INSERT INTO `micro_seconds` VALUES (4, 120, 1000, 1, 60.00, '2021-05-10 00:46:44', '2021-12-16 04:48:15');
INSERT INTO `micro_seconds` VALUES (5, 180, 5000, 1, 70.00, '2021-05-10 00:50:14', '2021-12-16 04:49:15');
INSERT INTO `micro_seconds` VALUES (6, 240, 10000, 1, 80.00, '2021-05-10 00:51:12', '2021-12-16 04:49:22');
INSERT INTO `micro_seconds` VALUES (7, 300, 30000, 1, 90.00, '2021-05-10 00:56:58', '2021-12-16 04:50:10');

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int(11) NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
-- ----------------------------

-- ----------------------------
-- Table structure for mining_list
-- ----------------------------
DROP TABLE IF EXISTS `mining_list`;
CREATE TABLE `mining_list`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `price` decimal(10, 2) NOT NULL,
  `sort` int(1) NOT NULL DEFAULT 1,
  `cycle` int(8) NOT NULL,
  `max_exchange` int(5) NOT NULL,
  `cl_sum` decimal(10, 2) NOT NULL,
  `cl_h` decimal(10, 2) NOT NULL,
  `buy_type` int(5) NOT NULL DEFAULT 1,
  `create_time` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '矿机产品表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mining_list
-- ----------------------------
INSERT INTO `mining_list` VALUES (2, '大型矿机', 100000.00, 1, 8640, 999, 200000.00, 23.00, 3, 1509027150);
INSERT INTO `mining_list` VALUES (3, '小型矿机', 10000.00, 1, 2160, 999, 12000.00, 5.50, 3, 1509027150);
INSERT INTO `mining_list` VALUES (5, '微型矿机', 150.00, 1, 720, 999, 300.00, 2.40, 2, 0);
INSERT INTO `mining_list` VALUES (6, '微型云矿机', 100.00, 2, 1440, 3, 200.00, 8.32, 1, 0);
INSERT INTO `mining_list` VALUES (7, '小型云矿机', 500.00, 2, 27720, 3, 1500.00, 5000.00, 1, 0);
INSERT INTO `mining_list` VALUES (8, '中型云矿机', 1000.00, 2, 27720, 3, 4000.00, 0.14, 1, 0);
INSERT INTO `mining_list` VALUES (9, '大中型云矿机', 5000.00, 2, 27720, 3, 25000.00, 0.90, 1, 0);

-- ----------------------------
-- Table structure for my_mining
-- ----------------------------
DROP TABLE IF EXISTS `my_mining`;
CREATE TABLE `my_mining`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kj_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `prcie` decimal(10, 2) NOT NULL,
  `zhouqi` int(5) NOT NULL,
  `ok_zhouqi` int(10) NOT NULL DEFAULT 0,
  `xs_shouyi` int(11) NOT NULL,
  `ok_shouyi` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `shouyi` decimal(10, 2) NOT NULL,
  `addtime` int(11) NOT NULL,
  `update_time` int(11) NOT NULL,
  `status` int(1) NOT NULL,
  `sort` int(2) NULL DEFAULT 1,
  `yest_shouyi` decimal(10, 2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of my_mining
-- ----------------------------

-- ----------------------------
-- Table structure for myquotation
-- ----------------------------
DROP TABLE IF EXISTS `myquotation`;
CREATE TABLE `myquotation`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `open` decimal(25, 8) NULL DEFAULT NULL COMMENT '开',
  `high` decimal(25, 8) NULL DEFAULT NULL COMMENT '高',
  `low` decimal(25, 8) NULL DEFAULT NULL COMMENT '低',
  `close` decimal(25, 8) NULL DEFAULT NULL COMMENT '收',
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易对名称 BTC/USDT',
  `base` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '基础币种BTC',
  `target` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易币种USDT',
  `itime` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '时间戳',
  `updated_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `vol` decimal(25, 8) UNSIGNED NULL DEFAULT 0.00000000 COMMENT '交易量',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `symbol`(`symbol`) USING BTREE,
  INDEX `base`(`base`) USING BTREE,
  INDEX `itime`(`itime`, `base`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of myquotation
-- ----------------------------

-- ----------------------------
-- Table structure for myquotation_sum
-- ----------------------------
DROP TABLE IF EXISTS `myquotation_sum`;
CREATE TABLE `myquotation_sum`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `open` decimal(25, 8) NULL DEFAULT NULL COMMENT '开',
  `high` decimal(25, 8) NULL DEFAULT NULL COMMENT '高',
  `low` decimal(25, 8) NULL DEFAULT NULL COMMENT '低',
  `close` decimal(25, 8) NULL DEFAULT NULL COMMENT '收',
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易对名称 BTC/USDT',
  `base` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '基础币种BTC',
  `target` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易币种USDT',
  `itime` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '时间戳',
  `updated_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `ktype` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '5' COMMENT 'k线分类 5 15 30 60 1day 1week 1mon',
  `vol` decimal(25, 8) UNSIGNED NULL DEFAULT 0.00000000 COMMENT '交易量',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `symbol`(`symbol`) USING BTREE,
  INDEX `ktype`(`ktype`) USING BTREE,
  INDEX `base`(`base`) USING BTREE,
  INDEX `itime`(`itime`, `base`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of myquotation_sum
-- ----------------------------

-- ----------------------------
-- Table structure for needle
-- ----------------------------
DROP TABLE IF EXISTS `needle`;
CREATE TABLE `needle`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `open` decimal(25, 8) NULL DEFAULT NULL COMMENT '开',
  `high` decimal(25, 8) NULL DEFAULT NULL COMMENT '高',
  `low` decimal(25, 8) NULL DEFAULT NULL COMMENT '低',
  `close` decimal(25, 8) NULL DEFAULT NULL COMMENT '收',
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易对名称 BTC/USDT',
  `base` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '基础币种BTC',
  `target` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易币种USDT',
  `itime` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '精确到秒的时间戳',
  `updated_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of needle
-- ----------------------------

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `c_id` int(11) NOT NULL DEFAULT 0,
  `lang` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL COMMENT '语言类型',
  `title` varchar(128) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `recommend` tinyint(4) NOT NULL DEFAULT 0,
  `audit` tinyint(4) NOT NULL DEFAULT 0,
  `display` tinyint(4) NOT NULL DEFAULT 0,
  `discuss` tinyint(4) NOT NULL DEFAULT 0,
  `author` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `browse_grant` tinyint(4) NOT NULL DEFAULT 0,
  `keyword` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `abstract` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `views` int(11) NOT NULL DEFAULT 0,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `update_time` int(11) NOT NULL DEFAULT 0,
  `thumbnail` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `cover` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `sorts` int(11) NOT NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 290 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '新闻' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (1, 23, 'zh', '关于我们', 0, 0, 0, 0, '简体-关于-关于我们', 0, '关于我们', '关于我们', '<p>《YCoin平台反洗錢和反恐怖融資用戶指引》</p><p>&nbsp;</p><p><br/></p><p>第一條：制定的目的和依據 鑑於洗錢活動將嚴重危害數字資產交易的發展，助長和滋生腐敗、敗壞社會風氣，損害用戶的正當權益，破壞數字資產交易平台穩健經營的基礎，加大數字資產交易平台的法律和運營風險，YCoin 為預防洗錢和恐怖融資活動，全面履行反洗錢和反恐融資法律的相關規定，根據《YCoin 反洗錢規則》、《客戶協議》、《大額交易管理辦法》等公司規定，制定本指引。</p><p><br/></p><p>第二條：適用範圍 本指引適用於在YCoin平台交易的所有用戶。用戶應當在遵循其所在地國家或地區反洗錢和反恐融資方面的法律規定，在用戶所在地區法律規定的範圍內，執行本指引之規定。用戶所在國家或者地區有更嚴格要求的，遵守其規定。</p><p><br/></p><p>第三條：反洗錢和反恐怖融資 是指為了防範不法分子通過YCoin平台進行交易從而掩飾、隱瞞毒品犯罪、黑社會性質的組織犯罪、恐怖活動犯罪、走私犯罪、貪污賄賂犯罪、金融詐騙犯罪、破壞金融管理秩序犯罪等違法所得及其收益的來源和性質的洗錢活動，依照相關法律和 YCoin反洗錢相關規定採取相關措施的行為。</p><p><br/></p><p>第四條：YCoin反洗錢相關規定 YCoin 的反洗錢（包括反恐怖融資，下同）相關規則包括《 YCoin 反洗錢規則》、《用戶協議》中反洗錢的部分、《大額交易管理辦法》與本指引。若本指引中規定的內容與其它規則相衝突，則本指引優先適用。</p><p><br/></p><p>第五條：YCoin平台反洗錢基本原則 YCoin平台按照以下原則開展客戶風險監控工作：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;全面性原則。 YCoin平台會綜合考慮客戶可能涉嫌洗錢的各類風險因素，採取合理方式對所有客戶進行風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;審慎性原則。 YCoin平台會在充分了解客戶的基礎上，提高對客戶身份的識別能力，審慎進行客戶風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;持續性原則。 YCoin平台會對客戶風險進行持續關注，根據實際情況適做出應對。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;保密性原則。 YCoin平台所掌握的客戶身份信息、交易信息和風險等級信息等予以嚴格保密，非依法律規定和監管要求，不會向任何單位和個人提供。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;分級管理原則。 YCoin平台根據客戶的風險等級，定期審核所保存的客戶基本信息，對風險等級較高客戶的審核應當嚴於對風險等級較低客戶的審核。</p><p><br/></p><p>第六條：個人用戶文件之提交YCoin個人用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;個人姓名；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第七條：機構用戶文件之提交 YCoin機構用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司名稱；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司註冊辦公地址；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人住所地；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司營業執照；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第八條：用戶文件之審查 YCoin平台會依據 YCoin 反洗錢相關規定中的客戶識別制度對客戶所提交的相關信息進行核實和記錄，若YCoin平台對於客戶所提交的資料有疑問時，有權向相關主管機構或部門進行核實。</p><p><br/></p><p>第九條：低風險用戶之監測 YCoin平台會根據 YCoin 反洗錢規定的具體要求對低風險用戶進行檢測，YCoin平台保留對低風險用戶進行調級的權利。</p><p><br/></p><p>第十條：高風險用戶之監測 YCoin平台對於高風險類別的客戶，會於每半年進行一次審核，更新客戶身份基本信息並了解其資金來源、資金用途、經濟狀況或者經營狀況等信息。</p><p><br/></p><p>第十一條：用戶文件之保存 YCoin平台會依法採取必要措施將客戶身份資料和交易信息保存一定期限。參照國際通行規則，用戶身份資料自業務關係結束後，客戶交易信息自交易結束後，應至少保存五年。</p><p><br/></p><p>第十二條：用戶之注意 YCoin用戶應當注意以下事項：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止將用戶本人的賬號出借給他人使用；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借用戶本人身份證件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借、透露用戶本人的賬戶、銀行卡、存摺、密碼等重要個人財產信息；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;用戶應當主動配合YCoin平台進行客戶身份識別；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;在YCoin平台進行交易時，選擇並使用安全可靠的第三方金融機構進行支付活動。</p><p><br/></p><p>第十三條：可疑行為之報告 若YCoin平台用戶在平台交易時發現任何賬戶可能從事洗錢或恐怖融資活動，用戶可以向YCoin平台進行報告。</p><p><br/></p><p>第十四條：指引之解釋 本指引由YCoin平台進行解釋。</p><p><br/></p><p>第十五條：生效期 本指引自發布之日起實施。</p><p><br/></p>', 0, 1635652800, 1640196492, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (2, 23, 'zh', '法律声明', 0, 0, 0, 0, '简体-关于-法律声明', 0, '法律声明', '法律声明', '<p>《YCoin平台反洗錢和反恐怖融資用戶指引》</p><p>&nbsp;</p><p><br/></p><p>第一條：制定的目的和依據 鑑於洗錢活動將嚴重危害數字資產交易的發展，助長和滋生腐敗、敗壞社會風氣，損害用戶的正當權益，破壞數字資產交易平台穩健經營的基礎，加大數字資產交易平台的法律和運營風險，YCoin 為預防洗錢和恐怖融資活動，全面履行反洗錢和反恐融資法律的相關規定，根據《YCoin 反洗錢規則》、《客戶協議》、《大額交易管理辦法》等公司規定，制定本指引。</p><p><br/></p><p>第二條：適用範圍 本指引適用於在 YCoin平台交易的所有用戶。用戶應當在遵循其所在地國家或地區反洗錢和反恐融資方面的法律規定，在用戶所在地區法律規定的範圍內，執行本指引之規定。用戶所在國家或者地區有更嚴格要求的，遵守其規定。</p><p><br/></p><p>第三條：反洗錢和反恐怖融資 是指為了防範不法分子通過YCoin平台進行交易從而掩飾、隱瞞毒品犯罪、黑社會性質的組織犯罪、恐怖活動犯罪、走私犯罪、貪污賄賂犯罪、金融詐騙犯罪、破壞金融管理秩序犯罪等違法所得及其收益的來源和性質的洗錢活動，依照相關法律和 IDEX 反洗錢相關規定採取相關措施的行為。</p><p><br/></p><p>第四條：YCoin 反洗錢相關規定YCoin 的反洗錢（包括反恐怖融資，下同）相關規則包括《 YCoin 反洗錢規則》、《用戶協議》中反洗錢的部分、《大額交易管理辦法》與本指引。若本指引中規定的內容與其它規則相衝突，則本指引優先適用。</p><p><br/></p><p>第五條：YCoin平台反洗錢基本原則 YCoin平台按照以下原則開展客戶風險監控工作：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;全面性原則。 YCoin平台會綜合考慮客戶可能涉嫌洗錢的各類風險因素，採取合理方式對所有客戶進行風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;審慎性原則。 YCoin平台會在充分了解客戶的基礎上，提高對客戶身份的識別能力，審慎進行客戶風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;持續性原則。 YCoin平台會對客戶風險進行持續關注，根據實際情況適做出應對。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;保密性原則。 YCoin平台所掌握的客戶身份信息、交易信息和風險等級信息等予以嚴格保密，非依法律規定和監管要求，不會向任何單位和個人提供。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;分級管理原則。 YCoin平台根據客戶的風險等級，定期審核所保存的客戶基本信息，對風險等級較高客戶的審核應當嚴於對風險等級較低客戶的審核。</p><p><br/></p><p>第六條：個人用戶文件之提交 YCoin個人用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;個人姓名；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第七條：機構用戶文件之提交 YCoin機構用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司名稱；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司註冊辦公地址；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人住所地；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司營業執照；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第八條：用戶文件之審查 YCoin平台會依據 YCoin 反洗錢相關規定中的客戶識別制度對客戶所提交的相關信息進行核實和記錄，若YCoin平台對於客戶所提交的資料有疑問時，有權向相關主管機構或部門進行核實。</p><p><br/></p><p>第九條：低風險用戶之監測 YCoin平台會根據 YCoin 反洗錢規定的具體要求對低風險用戶進行檢測，YCoin平台保留對低風險用戶進行調級的權利。</p><p><br/></p><p>第十條：高風險用戶之監測 YCoin平台對於高風險類別的客戶，會於每半年進行一次審核，更新客戶身份基本信息並了解其資金來源、資金用途、經濟狀況或者經營狀況等信息。</p><p><br/></p><p>第十一條：用戶文件之保存 YCoin平台會依法採取必要措施將客戶身份資料和交易信息保存一定期限。參照國際通行規則，用戶身份資料自業務關係結束後，客戶交易信息自交易結束後，應至少保存五年。</p><p><br/></p><p>第十二條：用戶之注意 YCoin用戶應當注意以下事項：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止將用戶本人的賬號出借給他人使用；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借用戶本人身份證件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借、透露用戶本人的賬戶、銀行卡、存摺、密碼等重要個人財產信息；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;用戶應當主動配合YCoin平台進行客戶身份識別；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;在YCoin平台進行交易時，選擇並使用安全可靠的第三方金融機構進行支付活動。</p><p><br/></p><p>第十三條：可疑行為之報告 若YCoin平台用戶在平台交易時發現任何賬戶可能從事洗錢或恐怖融資活動，用戶可以向YCoin平台進行報告。</p><p><br/></p><p>第十四條：指引之解釋 本指引由YCoin平台進行解釋。</p><p><br/></p><p>第十五條：生效期 本指引自發布之日起實施。</p><p><br/></p>', 0, 1635652800, 1640196881, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (231, 19, 'hk', '隱私條列', 0, 0, 0, 0, '繁体-条款说明-隱私條列', 0, '隱私條列', '隱私條列', '<p>第一條&nbsp;</p><p>本網站的宗旨是在不違反美利堅共和國相關法律法規的前提下，盡可能地為全球廣大數字資產愛好者及用戶提供專業、安全、可信賴的數字資產交易及資產管理服務。但您所在國家或地區屬於監管明確禁止數字資產交易的法域或屬於被列入相關受制裁國家名單的，您應禁止使用本網站項下的服務。</p><p>第二條&nbsp;</p><p>本平台致力於為用戶創建一個合規、安全、可靠的數字資產交易環境，禁止用戶使用本網站從事洗錢、走私、商業賄賂、惡意操縱市場等一切非法交易活動或違法行為。為此我們盡最大努力製定嚴格的反洗錢反恐怖方案及採取有效的安全風險控制措施，以最大限度地保障用戶的合法權益，並使平台自身維持著一個良好的品牌聲譽。</p><p>第三條&nbsp;</p><p>當有權機關出示相應的調查文件要求本網站配合對指定用戶進行調查時， 或對用戶賬戶採取查封、凍結或者劃轉等措施時，本網站將在核查司法文件的有效性和真實性後，按照經平台判定的有權機關的要求協助提供相應的用戶數據，或進行相應的操作，因此造成的用戶隱私洩露、賬戶不能操作及由此給用戶所造成的其他損失等，本網站不承擔任何責任。</p><p>第四條&nbsp;</p><p>凡使用本網站服務的用戶，在交易前均應知悉：數字資產不以任何政府或中央銀行為後盾支持，且數字資產價格波動大，持有或使用數字資產具有較高的風險。在作出交易決策前，您應理性審慎自身的財務狀況以判斷是否適合您。</p><p>第五條</p><p>本網站使用者因為違反本聲明的規定而觸犯美利堅共和國相關法律的，本網站作為服務的提供方，有義務對平台的規則及服務進行完善， 但本站並無觸犯美利堅共和國相關法律的動機和事實，對使用者的行為不承擔任何連帶責任。</p><p>第六條</p><p>凡以任何方式登錄本網站或直接、間接使用本網站服務者，視為自願接受本網站聲明的約束。</p><p>第七條</p><p>本聲明未涉及的問題參見美利堅共和國有關法律法規，當本聲明與美利堅共和國相關法律法規衝突時，以美利堅共和國相關法律法規為準。</p><p><br/></p>', 0, 1635696000, 1638954836, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (232, 19, 'hk', '用戶協議', 0, 0, 0, 0, '繁体-条款说明-用戶協議', 0, '用戶協議', '用戶協議', '<p>《YCoin平台反洗錢和反恐怖融資用戶指引》</p><p>&nbsp;</p><p><br/></p><p>第一條：制定的目的和依據 鑑於洗錢活動將嚴重危害數字資產交易的發展，助長和滋生腐敗、敗壞社會風氣，損害用戶的正當權益，破壞數字資產交易平台穩健經營的基礎，加大數字資產交易平台的法律和運營風險，YCoin 為預防洗錢和恐怖融資活動，全面履行反洗錢和反恐融資法律的相關規定，根據《YCoin 反洗錢規則》、《客戶協議》、《大額交易管理辦法》等公司規定，制定本指引。</p><p><br/></p><p>第二條：適用範圍 本指引適用於在 YCoin平台交易的所有用戶。用戶應當在遵循其所在地國家或地區反洗錢和反恐融資方面的法律規定，在用戶所在地區法律規定的範圍內，執行本指引之規定。用戶所在國家或者地區有更嚴格要求的，遵守其規定。</p><p><br/></p><p>第三條：反洗錢和反恐怖融資 是指為了防範不法分子通過YCoin平台進行交易從而掩飾、隱瞞毒品犯罪、黑社會性質的組織犯罪、恐怖活動犯罪、走私犯罪、貪污賄賂犯罪、金融詐騙犯罪、破壞金融管理秩序犯罪等違法所得及其收益的來源和性質的洗錢活動，依照相關法律和 YCoin 反洗錢相關規定採取相關措施的行為。</p><p><br/></p><p>第四條：YCoin 反洗錢相關規定 YCoin的反洗錢（包括反恐怖融資，下同）相關規則包括《YCoin 反洗錢規則》、《用戶協議》中反洗錢的部分、《大額交易管理辦法》與本指引。若本指引中規定的內容與其它規則相衝突，則本指引優先適用。</p><p><br/></p><p>第五條：YCoin平台反洗錢基本原則 YCoin平台按照以下原則開展客戶風險監控工作：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;全面性原則。 YCoin平台會綜合考慮客戶可能涉嫌洗錢的各類風險因素，採取合理方式對所有客戶進行風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;審慎性原則。 YCoin平台會在充分了解客戶的基礎上，提高對客戶身份的識別能力，審慎進行客戶風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;持續性原則。YCoin平台會對客戶風險進行持續關注，根據實際情況適做出應對。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;保密性原則。YCoin平台所掌握的客戶身份信息、交易信息和風險等級信息等予以嚴格保密，非依法律規定和監管要求，不會向任何單位和個人提供。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;分級管理原則。 YCoin平台根據客戶的風險等級，定期審核所保存的客戶基本信息，對風險等級較高客戶的審核應當嚴於對風險等級較低客戶的審核。</p><p><br/></p><p>第六條：個人用戶文件之提交 YCoin個人用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;個人姓名；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第七條：機構用戶文件之提交 YCoin機構用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司名稱；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司註冊辦公地址；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人住所地；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司營業執照；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第八條：用戶文件之審查 YCoin平台會依據 YCoin 反洗錢相關規定中的客戶識別制度對客戶所提交的相關信息進行核實和記錄，若YCoin平台對於客戶所提交的資料有疑問時，有權向相關主管機構或部門進行核實。</p><p><br/></p><p>第九條：低風險用戶之監測 YCoin平台會根據 YCoin 反洗錢規定的具體要求對低風險用戶進行檢測，YCoin平台保留對低風險用戶進行調級的權利。</p><p><br/></p><p>第十條：高風險用戶之監測 YCoin平台對於高風險類別的客戶，會於每半年進行一次審核，更新客戶身份基本信息並了解其資金來源、資金用途、經濟狀況或者經營狀況等信息。</p><p><br/></p><p>第十一條：用戶文件之保存 YCoin平台會依法採取必要措施將客戶身份資料和交易信息保存一定期限。參照國際通行規則，用戶身份資料自業務關係結束後，客戶交易信息自交易結束後，應至少保存五年。</p><p><br/></p><p>第十二條：用戶之注意 YCoin用戶應當注意以下事項：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止將用戶本人的賬號出借給他人使用；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借用戶本人身份證件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借、透露用戶本人的賬戶、銀行卡、存摺、密碼等重要個人財產信息；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;用戶應當主動配合YCoin平台進行客戶身份識別；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;在YCoin平台進行交易時，選擇並使用安全可靠的第三方金融機構進行支付活動。</p><p><br/></p><p>第十三條：可疑行為之報告 若YCoin平台用戶在平台交易時發現任何賬戶可能從事洗錢或恐怖融資活動，用戶可以向YCoin平台進行報告。</p><p><br/></p><p>第十四條：指引之解釋 本指引由YCoin平台進行解釋。</p><p><br/></p><p>第十五條：生效期 本指引自發布之日起實施。</p><p><br/></p>', 0, 1635652800, 1640197030, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (234, 19, 'en', 'Privacy policy', 0, 0, 0, 0, 'YCoin', 0, 'Privacy policy', 'Privacy policy', '<p>YCoin&nbsp;Privacy Policy</p><p>Last updated: December&nbsp;15, 2021.</p><p>This Privacy Policy describes how YCoin&nbsp;collects and processes your personal information through the YCoin&nbsp;websites and applications that reference this Privacy Notice. YCoin&nbsp;refers to an ecosystem comprising YCoin&nbsp;websites (whose domain names include but are not limited tohttps://jys.usdts.cloud/&nbsp;), mobile applications, clients, applets and other applications that are developed to offer YCoin&nbsp;Services, and includes independently-operated platforms, websites and clients within the ecosystem (e.g., YCoin’s Open Platform, YCoin&nbsp;Launchpad, YCoin&nbsp;Labs, YCoin&nbsp;Charity, YCoin&nbsp;DEX, YCoin&nbsp;X, JEX, Trust Wallet, and fiat gateways). “YCoin&nbsp;Operators” refer to all parties that run YCoin, including but not limited to legal persons, unincorporated organizations and teams that provide YCoin&nbsp;Services and are responsible for such services. “YCoin” as used in this Policy includes YCoin&nbsp;Operators.</p><p>This Privacy Policy applies to all platforms, websites, and departments of YCoin&nbsp;and YCoin&nbsp;Operators. By using YCoin&nbsp;Services, you are consenting to the collection, storage, processing and transfer of your personal information as described in this Privacy Policy.</p><p>YCoin&nbsp;UAB, (legal entity code: 305595206, registered office address: Didžioji str. 18, Vilnius, the Republic of Lithuania) is the Data Controller for personal information collected and processed in connection with provision of YCoin&nbsp;Services.</p><h3>1. What Personal Information About Users Does YCoin&nbsp;Collect?</h3><p>YCoin&nbsp;collects your personal information in order to provide and continually improve our products and services.</p><p>Here are the types of personal information we collect:</p><p>Information you give us: we receive and store any information you provide in relation to YCoin. You can choose not to provide certain information but then you might not be able to use some YCoin&nbsp;Services. Examples of information that you give us include:</p><p>·&nbsp;</p><p>email address</p><p>·&nbsp;</p><p>·&nbsp;</p><p>name</p><p>·&nbsp;</p><p>·&nbsp;</p><p>gender</p><p>·&nbsp;</p><p>·&nbsp;</p><p>date of birth</p><p>·&nbsp;</p><p>·&nbsp;</p><p>home address</p><p>·&nbsp;</p><p>·&nbsp;</p><p>nationality</p><p>·&nbsp;</p><p>·&nbsp;</p><p>country code</p><p>·&nbsp;</p><p>·&nbsp;</p><p>other information to help us identify you</p><p>·&nbsp;</p><p>Automatically Collected information: we automatically collect and store certain types of information about your use of YCoin&nbsp;Services including your interaction with content and services available through YCoin&nbsp;Services. Like many websites, we use cookies and other unique identifiers and we obtain certain types of information when your web browser or device accesses YCoin&nbsp;Services. Examples of the information we collect and analyse include:</p><p>·&nbsp;</p><p>the Internet protocol (IP) address used to connect your computer to the Internet,</p><p>·&nbsp;</p><p>·&nbsp;</p><p>login, e-mail address, password and location of your device or computer;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>YCoin&nbsp;Services metrics (e.g., the occurrences of technical errors, your interactions with service features and content, and your settings preferences);</p><p>·&nbsp;</p><p>·&nbsp;</p><p>version and time zone settings;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>transaction history.</p><p>·&nbsp;</p><p>Information from other sources: we may receive information about you from other sources such as credit history information from credit bureaus, which we use to help prevent and detect fraud.</p><h3>2. Can Children Use YCoin&nbsp;Services?</h3><p>YCoin&nbsp;does not allow anyone under the age of 18 to use YCoin&nbsp;Services.</p><h3>3. For What Purposes Does YCoin&nbsp;Process My Personal Information?</h3><p>We process your personal information to operate, provide, and improve the YCoin&nbsp;Services that we offer our users. These purposes include:</p><p>·&nbsp;</p><p>Transaction services. We use your personal information to take and handle orders, process payments, and communicate with you about orders and services, and promotional offers.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Provide, troubleshoot, and improve YCoin&nbsp;Services. We use your personal information to provide functionality, analyse performance, fix errors, and improve the usability and effectiveness of YCoin&nbsp;Services.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Recommendations and personalisation. We use your personal information to recommend features and services that might be of interest to you, identify your preferences, and personalise your experience with YCoin&nbsp;Services.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Comply with legal obligations. In certain cases, we collect and use your personal information to comply with laws and regulations. For instance, we collect bank account information for identity verification and other purposes.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Communicate with you. We use your personal information to communicate with you in relation to YCoin&nbsp;Services.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Fraud prevention and credit risks. We process personal information to prevent and detect fraud and abuse in order to protect the security of our users, YCoin&nbsp;Services and others. We may also use scoring methods to assess and manage credit risks.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Purposes for which we seek your consent. We may also ask for your consent to process your personal information for a specific purpose that we communicate to you. When you consent to our processing your personal information for a specified purpose, you may withdraw your consent at any time and we will stop processing of your data for that purpose.</p><p>·&nbsp;</p><h3>4. What About Cookies and Other Identifiers?</h3><p>We use cookies and similar tools to enhance your user experience, provide our services, and understand how customers use our services so we can make improvements. To enable our systems to recognise your browser or device and to provide YCoin&nbsp;Services to you, we use cookies.</p><p>We use operational cookies and similar tools (collectively, &quot;cookies&quot;) to provide our services, for example:</p><p>·&nbsp;</p><p>Recognising you when you sign-in to use our services.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Providing customised features and services.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Displaying features and services which might be of interest to you, including ads on our services.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Preventing fraudulent activity.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Improving security.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Keeping track of your preferences such as currency and language.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>We also use cookies to understand how users use our services so we can make improvements.</p><p>·&nbsp;</p><p>The settings on your browser will tell you how to prevent your browser from accepting new cookies, how to have the browser notify you when you receive a new cookie, how to disable and remove cookies, and when cookies will expire.</p><p>Operational cookies allow you to take advantage of some of YCoin&#39;s essential features. If you block or otherwise reject operational cookies through your browser settings some features and services may not work.</p><h3>5. Does YCoin&nbsp;Share My Personal Information?</h3><p>Information about our users is an important part of our business and we are not in the business of selling our users&#39; personal information to others. &nbsp; YCoin&nbsp;shares users&#39; personal information only as described below and with the subsidiaries or affiliates of YCoin&nbsp;that are either subject to this Privacy Notice or follow practices at least as protective as those described in this Privacy Notice.</p><p>Third party service providers: We employ other companies and individuals to perform functions on our behalf.&nbsp; Examples include analysing data, providing marketing assistance, processing payments, transmitting content, and assessing and managing credit risk.&nbsp; These third-party service providers have access to personal information needed to perform their functions, but may not use it for other purposes. Further, they must process the personal information in accordance with this Privacy Notice and as only permitted by applicable data protection laws.</p><p>Business transfers: As we continue to develop our business, we might sell or buy other businesses or services. In such transactions, user information generally is one of the transferred business assets but remains subject to the promises made in any pre-existing Privacy Notice (unless, of course, the user consents otherwise). Also, in the unlikely event that YCoin&nbsp;or substantially all of its assets are acquired, user information will be one of the transferred assets.</p><p>Protection of YCoin&nbsp;and others: We release account and other personal information when we believe release is appropriate to comply with the law or with our regulatory obligations; enforce or apply our Terms of Use and other agreements; or protect the rights, property or safety of YCoin, our users or others. This includes exchanging information with other companies and organisations for fraud protection and credit risk reduction.</p><h3>6. International transfers of personal data</h3><p>YCoin&nbsp;may transfer your data outside of the European Economic Area (“EEA”). YCoin&nbsp;puts in place suitable safeguards to ensure that such transfer is carried out in compliance with applicable data protection rules, except where the country to which the data is transferred has already been determined by the European Commission to provide an adequate level of protection.</p><p>Where YCoin&nbsp;transfers personal data to affiliates or service providers, YCoin&nbsp;relies on the standard contractual clauses approved by the European Commission.</p><h3>7. How Secure is My Information?</h3><p>We design our systems with your security and privacy in mind.&nbsp; We work to protect the security of your personal information during transmission by using encryption protocols and software.</p><p>We maintain physical, electronic and procedural safeguards in connection with the collection, storage and disclosure of your personal information. Our security procedures mean that we may ask you to verify your identity before we disclose personal information to you.</p><p>It is important for you to protect against unauthorised access to your account password. We recommend using a unique password for your YCoin&nbsp;account that is not utilized for other online accounts. Be sure to sign off when you finish using a shared computer.</p><h3>8. What About Advertising?</h3><p>We may share your personal information with our marketing partners for the purposes of targeting, modeling, and/or analytics as well as marketing and advertising.</p><h3>9. What Information Can I Access?</h3><p>You can access your information, including your name, address, payment options, profile information, and transaction history in the &quot;Your Account&quot; section of the website.</p><h3>10. What Choices Do I Have?</h3><p>If you have any questions or objection as to how we collect and process your personal information, please contact dpo@YCoin.com.</p><p>When you consent to our processing your personal information for a specified purpose, you may withdraw your consent at any time and we will stop any further processing of your data for that purpose.</p><p>In addition, subject to applicable law, you have the right to request access to, correct, and delete your personal data, and to ask for data portability. You may also object to our processing of your personal data or ask that we restrict the processing of your personal data in certain instances. If you wish to do any of these things, please contact dpo@YCoin.com.</p><h3>11. How Long Does YCoin&nbsp;Keep My Personal Information?</h3><p>We keep your personal information to enable your continued use of YCoin&nbsp;Services, for as long as it is required in order to fulfil the relevant purposes described in this Privacy Notice, as may be required by law such as for tax and accounting purposes, or as otherwise communicated to you.</p><h3>12. EU GDPR and UK Data Protection Laws - Legal Basis</h3><p>The EU GDPR and UK data protection laws require a legal basis for our use of personal information. Our basis varies depending on the specific purpose for which we use personal information. We rely on:</p><p>·&nbsp;</p><p>Performance of a contract when we provide you with products or services, or communicate with you about them. This includes when we use your personal information to take and handle orders, and process payments.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Our legitimate business interests and the interests of our users when we detect and prevent fraud and abuse in order to protect the security of our users, ourselves, or others.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Your consent when we ask for your consent to process your personal information for a specific purpose that we communicate to you. When you consent to our processing your personal information for a specified purpose, you may withdraw your consent at any time and we will stop processing of your data for that purpose.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Compliance with a legal obligation when we use your personal information to comply with laws. For instance, we collect bank account information for identity verification purposes.</p><p>·&nbsp;</p><p>·&nbsp;</p><p>These and other legal bases depending on the purpose for which we use personal information.</p><p>·&nbsp;</p><h3>13. Contact Information</h3><p>Our data protection officer can be contacted at dpo@YCoin.com, and will work to address any questions or issues that you have with respect to the collection and processing of your personal information.</p><h3>14. Conditions of Use, Notices and Revisions</h3><p>If you choose to use YCoin&nbsp;Services, your use and any dispute over privacy is subject to this Notice and our Terms of Use. If you have any concerns about privacy at YCoin, please contact us with a thorough description, and we will try to resolve it. You also have the right to contact your local Data Protection Authority.</p><p>Our business changes constantly, and our Privacy Notice will change also. You should check our websites frequently to see recent changes. If you do not agree with the revised content, you shall stop accessing YCoin&nbsp;immediately. When an updated version of the Privacy Policy is released, your continued access to YCoin&nbsp;means that you agree to the updated content and agree to abide by the updated Privacy Policy. Unless stated otherwise, our current Privacy Notice applies to all information that we have about you and your account.</p><p>&nbsp;</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1649816293, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (235, 19, 'en', 'User Agreement', 0, 0, 1, 0, 'YCoin', 0, 'User Agreement', 'User Agreement', '<p>YCoin&nbsp;Terms of Use</p><p>Last revised: 27 September, 2021</p><p>These YCoin&nbsp;Terms of Use is entered into between you (hereinafter referred to as “you” or “your”) and YCoin&nbsp;operators (as defined below). By accessing, downloading, using or clicking on “I agree” to accept any YCoin&nbsp;Services (as defined below) provided by YCoin&nbsp;(as defined below), you agree that you have read, understood and accepted all of the terms and conditions stipulated in these Terms of Use (hereinafter referred to as “these Terms”) as well as our Privacy Policy at.&nbsp;<a href=\"https://jys.usdts.cloud/\" target=\"_self\">https://jys.usdts.cloud/</a>.In addition, when using some features of the Services, you may be subject to specific additional terms and conditions applicable to those features.</p><p>Please read the terms carefully as they govern your use of YCoin&nbsp;Services.THESE TERMS CONTAIN IMPORTANT PROVISIONS INCLUDING AN ARBITRATION PROVISION THAT REQUIRES ALL CLAIMS TO BE RESOLVED BY WAY OF LEGALLY BINDING ARBITRATION.The terms of the arbitration provision are set forth in Article 10, “Resolving Disputes: Forum, Arbitration, Class Action Waiver”, hereunder. As with any asset, the values of Digital Currencies (as defined below) may fluctuate significantly and there is a substantial risk of economic losses when purchasing, selling, holding or investing in Digital Currencies and their derivatives.BY MAKING USE OF YCoin&nbsp;SERVICES, YOU ACKNOWLEDGE AND AGREE THAT: (1) YOU ARE AWARE OF THE RISKS ASSOCIATED WITH TRANSACTIONS OF DIGITAL CURRENCIES AND THEIR DERIVATIVES; (2) YOU SHALL ASSUME ALL RISKS RELATED TO THE USE OF YCoin&nbsp;SERVICES AND TRANSACTIONS OF DIGITAL CURRENCIES AND THEIR DERIVATIVES; AND (3) YCoin&nbsp;SHALL NOT BE LIABLE FOR ANY SUCH RISKS OR ADVERSE OUTCOMES.</p><p>By accessing, using or attempting to use YCoin&nbsp;Services in any capacity, you acknowledge that you accept and agree to be bound by these Terms. If you do not agree, do not access YCoin&nbsp;or utilize YCoin&nbsp;services.</p><h3>I. Definitions</h3><p>1. YCoin&nbsp;refers to an ecosystem comprising YCoin&nbsp;websites (whose domain names include but are not limited tohttps://jys.usdts.cloud/), mobile applications, clients, applets and other applications that are developed to offer YCoin&nbsp;Services, and includes independently-operated platforms, websites and clients within the ecosystem (e.g. YCoin’s Open Platform, YCoin&nbsp;Launchpad, YCoin&nbsp;Labs, YCoin&nbsp;Charity, YCoin&nbsp;DEX, YCoin&nbsp;X, JEX, Trust Wallet, and fiat gateways). In case of any inconsistency between relevant terms of use of the above platforms and the contents of these Terms, the respective applicable terms of such platforms shall prevail.</p><p>2. YCoin&nbsp;Operators&nbsp;：refer to all parties that run YCoin, including but not limited to legal persons (including YCoin&nbsp;UAB), unincorporated organizations and teams that provide YCoin&nbsp;Services and are responsible for such services. For convenience, unless otherwise stated, references to “YCoin” and “we” in these Terms specifically mean YCoin&nbsp;Operators.&nbsp;UNDER THESE TERMS, YCoin&nbsp;OPERATORS MAY CHANGE AS YCoin’S BUSINESS ADJUSTS, IN WHICH CASE, THE CHANGED OPERATORS SHALL PERFORM THEIR OBLIGATIONS UNDER THESE TERMS WITH YOU AND PROVIDE SERVICES TO YOU, AND SUCH CHANGE DOES NOT AFFECT YOUR RIGHTS AND INTERESTS UNDER THESE TERMS. ADDITIONALLY, THE SCOPE OF YCoin&nbsp;OPERATORS MAY BE EXPANDED DUE TO THE PROVISION OF NEW YCoin&nbsp;SERVICES, IN WHICH CASE, IF YOU CONTINUE TO USE YCoin&nbsp;SERVICES, IT IS DEEMED THAT YOU HAVE AGREED TO JOINTLY EXECUTE THESE TERMS WITH THE NEWLY ADDED YCoin&nbsp;OPERATORS. IN CASE OF A DISPUTE, YOU SHALL DETERMINE THE ENTITIES BY WHICH THESE TERMS ARE PERFORMED WITH YOU AND THE COUNTERPARTIES OF THE DISPUTE, DEPENDING ON THE SPECIFIC SERVICES YOU USE AND THE PARTICULAR ACTIONS THAT AFFECT YOUR RIGHTS OR INTERESTS.</p><p>3. YCoin&nbsp;Services&nbsp;refer to various services provided to you by YCoin&nbsp;that are based on Internet and/or blockchain technologies and offered via YCoin&nbsp;websites, mobile applications, clients and other forms (including new ones enabled by future technological development). YCoin&nbsp;Services include but are not limited to such YCoin&nbsp;ecosystem components as Digital Asset Trading Platforms, the financing sector, YCoin&nbsp;Labs, YCoin&nbsp;Academy, YCoin&nbsp;Charity, YCoin&nbsp;Info, YCoin&nbsp;Launchpad, YCoin&nbsp;Research, YCoin&nbsp;Chain, YCoin&nbsp;X, YCoin&nbsp;Fiat Gateway, existing services offered by Trust Wallet and novel services to be provided by YCoin.</p><p>4. YCoin&nbsp;Platform Rules&nbsp;refer to all rules, interpretations, announcements, statements, letters of consent and other contents that have been and will be subsequently released by YCoin, as well as all regulations, implementation rules, product process descriptions, and announcements published in the Help Center or within products or service processes.</p><p>5. Users&nbsp;refer to all individuals, institutions or organizations that access, download or use YCoin&nbsp;or YCoin&nbsp;Services and who meet the criteria and conditions stipulated by YCoin. If there exist other agreements for such entities as developers, distributors, market makers, and Digital Currencies exchanges, such agreements shall be followed.</p><p>6. Digital Currencies&nbsp;refer to encrypted or digital tokens or cryptocurrencies with a certain value that are based on blockchain and cryptography technologies and are issued and managed in a decentralized form.</p><p>7. Digital Assets&nbsp;refer to Digital Currencies, their derivatives or other types of digitalized assets with a certain value.</p><p>8. YCoin&nbsp;Accounts&nbsp;refer to the foundational virtual accounts, including main accounts and subaccounts, which are opened by YCoin&nbsp;for Users to record on YCoin&nbsp;their usage of YCoin&nbsp;Services, transactions, asset changes and basic information. YCoin&nbsp;Accounts serve as the basis for Users to enjoy and exercise their rights on YCoin.</p><p>9. Crypto-to-crypto Trading&nbsp;refers to spot transactions in which one digital currency is exchanged for another digital currency.</p><p>10. Fiat Trading&nbsp;refers to spot transactions in which Digital Currencies are exchanged for fiat currencies or vice versa.</p><p>11. Collateral Accounts&nbsp;refer to special accounts opened by Users on YCoin&nbsp;to deposit and withdraw collateral (such as margins) in accordance with these Terms (including the YCoin&nbsp;Contract Services Agreement and YCoin&nbsp;Platform Rules), as required for contract transactions, leveraged trading and/or currency borrowing services.</p><p>12. Loan/Lending&nbsp;refers to YCoin’s lending of Digital Currencies to Users at an interest collected in certain ways (in the form of Digital Currencies), including but not limited to the leveraged trading and currency lending services currently offered, and other forms of loan/lending services to be launched by YCoin.</p><h3>II. General Provisions</h3><p>1. About These Terms</p><p>a. Contractual Relationship</p><p>These Terms constitute a legal agreement and create a binding contract between you and YCoin&nbsp;Operators.</p><p>b. Supplementary Terms</p><p>Due to the rapid development of Digital Currencies and YCoin, these Terms between you and YCoin&nbsp;Operators do not enumerate or cover all rights and obligations of each party, and do not guarantee full alignment with needs arising from future development. Therefore,THE PRIVACY POLICY (（）), YCoin&nbsp;PLATFORM RULES, AND ALL OTHER AGREEMENTS ENTERED INTO SEPARATELY BETWEEN YOU AND YCoin&nbsp;ARE DEEMED SUPPLEMENTARY TERMS THAT ARE AN INTEGRAL PART OF THESE TERMS AND SHALL HAVE THE SAME LEGAL EFFECT. YOUR USE OF YCoin&nbsp;SERVICES IS DEEMED YOUR ACCEPTANCE OF THE ABOVE SUPPLEMENTARY TERMS.</p><p>c. Changes to These Terms</p><p>YCoin&nbsp;reserves the right to change or modify these Terms in its discretion at any time. YCoin&nbsp;will notify such changes by updating the terms on its website () and modifying the [Last revised] date displayed on this page.。ANY AND ALL MODIFICATIONS OR CHANGES TO THESE TERMS WILL BECOME EFFECTIVE UPON PUBLICATION ON THE WEBSITE OR RELEASE TO USERS. THEREFORE, YOUR CONTINUED USE OF YCoin&nbsp;SERVICES IS DEEMED YOUR ACCEPTANCE OF THE MODIFIED AGREEMENT AND RULES. IF YOU DO NOT AGREE TO ANY CHANGES TO THESE TERMS, YOU MUST STOP USING YCoin&nbsp;SERVICES IMMEDIATELY. YOU ARE RECOMMENDED TO FREQUENTLY REVIEW THESE TERMS TO ENSURE YOUR UNDERSTANDING OF THE TERMS AND CONDITIONS THAT APPLY TO YOUR ACCESS TO AND USE OF YCoin&nbsp;SERVICES.</p><p>d. Prohibition of Use</p><p>BY ACCESSING AND USING YCoin&nbsp;SERVICES, YOU REPRESENT AND WARRANT THAT YOU HAVE NOT BEEN INCLUDED IN ANY TRADE EMBARGOES OR ECONOMIC SANCTIONS LIST (SUCH AS THE UNITED NATIONS SECURITY COUNCIL SANCTIONS LIST), THE LIST OF SPECIALLY DESIGNATED NATIONALS MAINTAINED BY OFAC (THE OFFICE OF FOREIGN ASSETS CONTROL OF THE U.S. DEPARTMENT OF THE TREASURY), OR THE DENIED PERSONS OR ENTITY LIST OF THE U.S. DEPARTMENT OF COMMERCE. YCoin&nbsp;RESERVES THE RIGHT TO CHOOSE MARKETS AND JURISDICTIONS TO CONDUCT BUSINESS, AND MAY RESTRICT OR REFUSE, IN ITS DISCRETION, THE PROVISION OF YCoin&nbsp;SERVICES IN CERTAIN COUNTRIES OR REGIONS.</p><p>2. About YCoin</p><p>As an important part of the YCoin&nbsp;Ecosystem, YCoin&nbsp;mainly serves as a global online platform for Digital Assets trading, and provides Users with a trading platform, financing services, technical services and other Digital Assets-related services. As further detailed in Article 3 below, Users must register and open an account with YCoin, and deposit Digital Assets into their account prior to trading. Users may, subject to the restrictions set forth in these Terms, apply for the withdrawal of Digital Assets.</p><p>Although YCoin&nbsp;has been committed to maintaining the accuracy of the information provided through YCoin&nbsp;Services, YCoin&nbsp;cannot and does not guarantee its accuracy, applicability, reliability, integrity, performance or appropriateness, nor shall YCoin&nbsp;be liable for any loss or damage that may be caused directly or indirectly by your use of these contents. The information about YCoin&nbsp;Services may change without notice, and the main purpose of providing such information is to help Users make independent decisions. YCoin&nbsp;does not provide investment or consulting advice of any kind, and is not responsible for the use or interpretation of information on YCoin&nbsp;or any other communication medium. All Users of YCoin&nbsp;Services must understand the risks involved in Digital Assets trading, and are recommended to exercise prudence and trade responsibly within their own capabilities.</p><p>3. YCoin&nbsp;Account Registration and Requirements</p><p>a. Registration</p><p>All Users must apply for a YCoin&nbsp;Account at (https://accounts.YCoin.com/en/register) before using YCoin&nbsp;Services. When you register a YCoin&nbsp;Account, you must provide your real name, email address and password, and accept these Terms, the Privacy Policy, and other YCoin&nbsp;Platform Rules. YCoin&nbsp;may refuse, in its discretion, to open a YCoin&nbsp;Account for you. You agree to provide complete and accurate information when opening a YCoin&nbsp;Account, and agree to timely update any information you provide to YCoin&nbsp;to maintain the integrity and accuracy of the information. Only one User can be registered at a time, but each individual User (including any User that is a business or legal entity) may maintain only one main account at any given time. Institutional Users (including Users that are businesses and other legal entities) can open one or more subaccounts under the main account with the consent of YCoin. For certain YCoin&nbsp;Services, you may be required to set up a special account independent from your YCoin&nbsp;Account, based on the provisions of these Terms or the Supplementary Terms. The registration, use, protection and management of such trading accounts are equally governed by the provisions of this article and article 6, unless otherwise stated in these Terms or the Supplementary Terms.</p><p>b. Eligibility</p><p>By registering to use a YCoin&nbsp;Account, you represent and warrant that (i) as an individual, you are at least 18 or are of legal age to form a binding contract under applicable laws; (ii) as an individual, legal person, or other organization, you have full legal capacity and sufficient authorizations to enter into these Terms; (iii) you have not been previously suspended or removed from using YCoin&nbsp;Services; (iv) you do not currently have a YCoin&nbsp;Account; (v) you are neither a United States user, a Malaysia user, a Singapore-based user, or an Ontario (Canada)-based user; nor are you acting on behalf of a United States user, a Malaysia user, a Singapore-based user, or an Ontario (Canada)-based user. If you act as an employee or agent of a legal entity, and enter into these Terms on their behalf, you represent and warrant that you have all the necessary rights and authorizations to bind such legal entity; (vi) your use of YCoin&nbsp;Services will not violate any and all laws and regulations applicable to you, including but not limited to regulations on anti-money laundering, anti-corruption, and counter-terrorist financing.</p><p>Please note that some products and services may not be available in certain jurisdictions or regions or to certain users. YCoin&nbsp;reserves the right to change, modify or impose additional restrictions at its discretion at any time.</p><p>Futures and Derivatives Products.&nbsp;USDⓈ-M Futures, Coin-M Futures, Margin, YCoin&nbsp;Options, Vanilla Options and Leveraged Tokens (“Futures and Derivatives Products”) will not be available to all users of the Netherlands, Germany, Italy, Australia and Hong Kong, and retail users of the United Kingdom.</p><p>Crypto Tokens.&nbsp;Privacy tokens (XMR, ZEC, DASH, XVG, XZC, KMD, ZEN, PIVX and GRS) will not be available to users of Australia with PayID associated with the YCoin&nbsp;accounts.</p><p>c. User Identity Verification</p><p>Your registration of an account with YCoin&nbsp;will be deemed your agreement to provide required personal information for identity verification. Such information will be used to verify Users’ identity, identify traces of money laundering, terrorist financing, fraud and other financial crimes through YCoin, or for other lawful purposes stated by YCoin. We will collect, use and share such information in accordance with our Privacy Policy. In addition to providing such information, you agree to allow us to keep a record of that information during the period for which your account is active and within five (5) years after your account is closed, in compliance with global industry standards on data storage. You also authorize us to conduct necessary investigations directly or through a third party to verify your identity or protect you and/or us from financial crimes, such as fraud. The information we require to verify your identity may include, but is not limited to, your name, email address, contact information, phone number, username, government-issued ID, date of birth, and other information collected during account registration. When providing the required information, you confirm it is true and accurate.AFTER REGISTRATION, YOU MUST ENSURE THAT THE INFORMATION IS TRUE, COMPLETE, AND TIMELY UPDATED WHEN CHANGED. IF THERE ARE ANY GROUNDS FOR BELIEVING THAT ANY OF THE INFORMATION YOU PROVIDED IS INCORRECT, FALSE, OUTDATED OR INCOMPLETE, YCoin&nbsp;RESERVES THE RIGHT TO SEND YOU A NOTICE TO DEMAND CORRECTION, DIRECTLY DELETE THE RELEVANT INFORMATION, AND, AS THE CASE MAY BE, TERMINATE ALL OR PART OF YCoin&nbsp;SERVICES WE PROVIDE FOR YOU. IF WE ARE UNABLE TO REACH YOU WITH THE CONTACT INFORMATION YOU PROVIDED, YOU SHALL BE FULLY LIABLE FOR ANY LOSS OR EXPENSE CAUSED TO YCoin&nbsp;DURING YOUR USE OF YCoin&nbsp;SERVICES. YOU HEREBY ACKNOWLEDGE AND AGREE THAT YOU HAVE THE OBLIGATION TO UPDATE ALL THE INFORMATION IF THERE IS ANY CHANGE.BY REGISTERING AN ACCOUNT, YOU HEREBY AUTHORIZE YCoin&nbsp;TO CONDUCT INVESTIGATIONS THAT YCoin&nbsp;CONSIDERS NECESSARY, EITHER DIRECTLY OR THROUGH A THIRD PARTY, TO VERIFY YOUR IDENTITY OR PROTECT YOU, OTHER USERS AND/OR YCoin&nbsp;FROM FRAUD OR OTHER FINANCIAL CRIMES, AND TO TAKE NECESSARY ACTIONS BASED ON THE RESULTS OF SUCH INVESTIGATIONS. YOU ALSO ACKNOWLEDGE AND AGREE THAT YOUR PERSONAL INFORMATION MAY BE DISCLOSED TO CREDIT BUREAUS AND AGENCIES FOR FRAUD PREVENTION OR FINANCIAL CRIME PREVENTION, WHICH MAY RESPOND TO OUR INVESTIGATIONS IN FULL.</p><p>d. Account Usage Requirements</p><p>The YCoin&nbsp;Account can only be used by the account registrant. YCoin&nbsp;reserves the right to suspend, freeze or cancel the use of YCoin&nbsp;Accounts by persons other than account registrant. If you suspect or become aware of any unauthorized use of your username and password, you should notify YCoin&nbsp;immediately. YCoin&nbsp;assumes no liability for any loss or damage arising from the use of YCoin&nbsp;Account by you or any third party with or without your authorization.</p><p>e. Account Security</p><p>YCoin&nbsp;has been committed to maintaining the security of User entrusted funds, and has implemented industry standard protection for YCoin&nbsp;Services. However, the actions of individual Users may pose risks. You shall agree to treat your access credentials (such as username and password) as confidential information, and not to disclose such information to any third party. You also agree to be solely responsible for taking the necessary security measures to protect your YCoin&nbsp;Account and personal information.</p><p>You should be solely responsible for keeping safe of your YCoin&nbsp;Account and password, and be responsible for all the transactions under your YCoin&nbsp;Account. YCoin&nbsp;assumes no liability for any loss or consequences caused by authorized or unauthorized use of your account credentials, including but not limited to information disclosure, information release, consent or submission of various rules and agreements by clicking on the website, online agreement renewal, etc.</p><p>By creating a YCoin&nbsp;Account, you hereby agree that:</p><p>1.&nbsp;</p><p>you will notify YCoin&nbsp;immediately if you are aware of any unauthorized use of your YCoin&nbsp;Account and password or any other violation of security rules;</p><p>2.&nbsp;</p><p>3.&nbsp;</p><p>you will strictly abide by all mechanisms or procedures of YCoin&nbsp;regarding security, authentication, trading, charging, and withdrawal; and</p><p>4.&nbsp;</p><p>5.&nbsp;</p><p>you will take appropriate steps to logout from YCoin&nbsp;at the end of each visit.</p><p>6.&nbsp;</p><p>f. Personal Data</p><p>Your personal data will be properly protected and kept confidential, but YCoin&nbsp;has the right to collect, process, use or disclose your personal data in accordance with the Terms (including the Privacy Policy) or applicable laws. Depending on the products or services concerned, your personal data may be disclosed to the following third parties:</p><p>1.&nbsp;</p><p>your transaction counterparty;</p><p>2.&nbsp;</p><p>3.&nbsp;</p><p>YCoin&nbsp;Operators, and the shareholders, partners, investors, directors, supervisors, senior managers and employees of such entities;</p><p>4.&nbsp;</p><p>5.&nbsp;</p><p>our joint ventures, alliance partners and business partners;</p><p>6.&nbsp;</p><p>7.&nbsp;</p><p>our agents, contractors, suppliers, third-party service providers and professional advisers, including the parties who have been contracted to provide us with administrative, financial, research, operations, IT and other services, in such areas as telecommunications, information technology, payroll, information processing, training, market research, storage and archival;</p><p>8.&nbsp;</p><p>9.&nbsp;</p><p>third-party business partners who provide goods and services or sponsor contests or other promotional activities, whether or not in cooperation with us;</p><p>10.&nbsp;</p><p>11.&nbsp;</p><p>insurance companies or insurance investigators and credit providers;</p><p>12.&nbsp;</p><p>13.&nbsp;</p><p>credit bureaus, or any debt collection agencies or dispute resolution centers in the event of violation or dispute;</p><p>14.&nbsp;</p><p>15.&nbsp;</p><p>business partners, investors, trustees or assignees (actual or expected) that promote business asset transactions (which can be broadened to include any merger, acquisition or asset sale) of YCoin&nbsp;Operators;</p><p>16.&nbsp;</p><p>17.&nbsp;</p><p>professional consultants such as auditors and lawyers;</p><p>18.&nbsp;</p><p>19.&nbsp;</p><p>relevant government regulatory agencies or law enforcement agencies to comply with laws or regulations formulated by government authorities;</p><p>20.&nbsp;</p><p>21.&nbsp;</p><p>assignees of our rights and obligations;</p><p>22.&nbsp;</p><p>23.&nbsp;</p><p>banks, credit card companies and their respective service providers;</p><p>24.&nbsp;</p><p>25.&nbsp;</p><p>persons with your consent as determined by you or the applicable contract.</p><p>26.&nbsp;</p><h3>III. YCoin&nbsp;Services</h3><p>Upon completion of the registration and identity verification for your YCoin&nbsp;Account, you may use various YCoin&nbsp;Services, including but not limited to, Crypto-to-crypto Trading, Fiat Trading, contract trading, leveraged trading, YCoin&nbsp;Savings services, staking, acquiring market-related data, research and other information released by YCoin, participating in User activities held by YCoin, etc., in accordance with the provisions of these Terms (including YCoin&nbsp;Platform Rules and other individual agreements). YCoin&nbsp;has the right to:</p><p>·&nbsp;</p><p>Provide, modify or terminate, in its discretion, any YCoin&nbsp;Services based on its development plan; and</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Allow or prohibit some Users’ use of any YCoin&nbsp;Services in accordance with relevant YCoin&nbsp;Platform Rules.</p><p>·&nbsp;</p><h3>1. Service Usage Guidelines</h3><p>a. License</p><p>Provided that you constantly comply with the express terms and conditions stated in these Terms, YCoin&nbsp;grants you a revocable, limited, royalty-free, non-exclusive, non-transferable, and non-sublicensable license to access and use YCoin&nbsp;Services through your computer or Internet compatible devices for your personal/internal purposes. You are prohibited to use YCoin&nbsp;Services for resale or commercial purposes, including transactions on behalf of other persons or entities. All the above actions are expressly prohibited and constitute a material violation of these Terms. The content layout, format, function and access rights regarding YCoin&nbsp;Services should be stipulated in the discretion of YCoin. YCoin&nbsp;reserves all rights not expressly granted in these Terms. Therefore, you are hereby prohibited from using YCoin&nbsp;Services in any way not expressly authorized by these Terms.</p><p>These Terms only grant a limited license to access and use YCoin&nbsp;Services. Therefore, you hereby agree that when you use YCoin&nbsp;Services, YCoin&nbsp;does not transfer YCoin&nbsp;Services or the ownership or intellectual property rights of any YCoin&nbsp;intellectual property to you or anyone else. All the text, graphics, user interfaces, visual interface, photos, sounds, process flow diagrams, computer code (including html code), programs, software, products, information and documents, as well as the design, structure, selection, coordination, expression, look and feel, and layout of any content included in the services or provided through YCoin&nbsp;Services, are exclusively owned, controlled and/or licensed by YCoin&nbsp;Operators or its members, parent companies, licensors or affiliates.</p><p>YCoin&nbsp;owns any feedback, suggestions, ideas, or other information or materials (hereinafter collectively referred to as “Feedback”) about YCoin&nbsp;or YCoin&nbsp;Services that you provide through email, YCoin&nbsp;Services, or other ways. You hereby transfer all rights, ownership and interests of the Feedback and all related intellectual property rights to YCoin. You have no right and hereby waive any request for acknowledgment or compensation based on any Feedback, or any modifications based on any Feedback.</p><p>b. Restriction</p><p>When you use YCoin&nbsp;Services, you agree and undertake to comply with the following provisions:</p><p>1.&nbsp;</p><p>During the use of YCoin&nbsp;Services, all activities you carry out should comply with the requirements of applicable laws and regulations, these Terms, and various guidelines of YCoin;</p><p>2.&nbsp;</p><p>3.&nbsp;</p><p>Your use of YCoin&nbsp;Services should not violate public interests, public morals, or the legitimate interests of others, including any actions that would interfere with, disrupt, negatively affect, or prohibit other Users from using YCoin&nbsp;Services;</p><p>4.&nbsp;</p><p>5.&nbsp;</p><p>You agree not to use the services for market manipulation (such as pump and dump schemes, wash trading, self-trading, front running, quote stuffing, and spoofing or layering, regardless of whether prohibited by law);</p><p>6.&nbsp;</p><p>7.&nbsp;</p><p>Without written consent from YCoin, the following commercial uses of YCoin&nbsp;data are prohibited:</p><p>8.&nbsp;</p><p>1) Trading services that make use of YCoin&nbsp;quotes or market bulletin board information.</p><p>9.&nbsp;</p><p>2) Data feeding or streaming services that make use of any market data of YCoin.</p><p>10.&nbsp;</p><p>3) Any other websites/apps/services that charge for or otherwise profit from (including through advertising or referral fees) market data obtained from YCoin.</p><p>11.&nbsp;</p><p>12.&nbsp;</p><p>Without prior written consent from YCoin, you may not modify, replicate, duplicate, copy, download, store, further transmit, disseminate, transfer, disassemble, broadcast, publish, remove or alter any copyright statement or label, or license, sub-license, sell, mirror, design, rent, lease, private label, grant security interests in the properties or any part of the properties, or create their derivative works or otherwise take advantage of any part of the properties.</p><p>13.&nbsp;</p><p>14.&nbsp;</p><p>You may not (i) use any deep linking, web crawlers, bots, spiders or other automatic devices, programs, scripts, algorithms or methods, or any similar or equivalent manual processes to access, obtain, copy or monitor any part of the properties, or replicate or bypass the navigational structure or presentation of YCoin&nbsp;Services in any way, in order to obtain or attempt to obtain any materials, documents or information in any manner not purposely provided through YCoin&nbsp;Services; (ii) attempt to access any part or function of the properties without authorization, or connect to YCoin&nbsp;Services or any YCoin&nbsp;servers or any other systems or networks of any YCoin&nbsp;Services provided through the services by hacking, password mining or any other unlawful or prohibited means; (iii) probe, scan or test the vulnerabilities of YCoin&nbsp;Services or any network connected to the properties, or violate any security or authentication measures on YCoin&nbsp;Services or any network connected to YCoin&nbsp;Services; (iv) reverse look-up, track or seek to track any information of any other Users or visitors of YCoin&nbsp;Services; (v) take any actions that imposes an unreasonable or disproportionately large load on the infrastructure of systems or networks of YCoin&nbsp;Services or YCoin, or the infrastructure of any systems or networks connected to YCoin&nbsp;services; (vi) use any devices, software or routine programs to interfere with the normal operation of YCoin&nbsp;Services or any transactions on YCoin&nbsp;Services, or any other person’s use of YCoin&nbsp;Services; (vii) forge headers, impersonate, or otherwise manipulate identification, to disguise your identity or the origin of any messages or transmissions you send to YCoin, or (viii) use YCoin&nbsp;Services in an illegal way.</p><p>15.&nbsp;</p><p>By accessing YCoin&nbsp;Services, you agree that YCoin&nbsp;has the right to investigate any violation of these Terms, unilaterally determine whether you have violated these Terms, and take actions under relevant regulations without your consent or prior notice. Examples of such actions include, but are not limited to:</p><p>·&nbsp;</p><p>Blocking and closing order requests;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Freezing your account;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Reporting the incident to the authorities;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Publishing the alleged violations and actions that have been taken;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>Deleting any information you published that are found to be violations.</p><p>·&nbsp;</p><h3>2. Crypto-to-crypto Trading</h3><p>Upon completion of the registration and identity verification for your YCoin&nbsp;Account, you may conduct Crypto-to-crypto Trading on YCoin&nbsp;in accordance with the provisions of these Terms and YCoin&nbsp;Platform Rules.</p><p>a. Orders</p><p>Upon sending an instruction of using YCoin&nbsp;Services for Crypto-to-crypto Trading (an “Order”), your account will be immediately updated to reflect the open Orders, and your Orders will be included in YCoin’s order book to match other users’ Orders. If one of your Orders fully or partially matches another user’s Order, YCoin&nbsp;will execute an exchange (a “Transaction”). Once the Transaction is executed, your account will be updated to reflect that the Order has been fully executed and closed, or the Order has been partially executed. The Order will remain uncompleted until it is fully executed or cancelled under paragraph (b) below. To conclude a Transaction, you authorize YCoin&nbsp;to temporarily control the Digital Currencies involved in your Transaction.</p><p>b. Cancellation</p><p>For Orders initiated through YCoin&nbsp;Services, you may only cancel them before they have been matched with other Users’ Orders. Once your Order has been matched with another user’s Order, you may not change, revoke or cancel YCoin’s authorization to complete the Order. For any partially matched Order, you may cancel the unmatched part of the Order unless such portion has been matched. YCoin&nbsp;reserves the right to reject any cancellation request related to the Order you have submitted. If your account does not have sufficient amount of Digital Currencies to execute an Order, YCoin&nbsp;may cancel the entire Order, or execute part of the Order with the amount of Digital Currencies you have in your account (in each case, any Transaction related fees payable to YCoin&nbsp;are deducted as stated in paragraph (c) below).</p><p>c. Fees</p><p>You agree to pay YCoin&nbsp;the fees specified in&nbsp;<a href=\"https://jys.usdts.cloud/\" target=\"_self\">https://jys.usdts.cloud/</a>.YCoin&nbsp;may, in its discretion, update the fees at any time. Any updated fees will apply to any sales or other Transactions that occur following the effective date of the updated fees. You authorize YCoin&nbsp;to deduct from your account any applicable fees that you owe under these Terms.</p><p>d. Other Types of Crypto-to-crypto Trading</p><p>In addition to the Crypto-to-crypto Trading that allows users to directly place orders as mentioned in paragraph (a) above, YCoin&nbsp;may, in its discretion, provide technical and platform services for other types of Crypto-to-crypto Trading under its separately formulated YCoin&nbsp;Platform Rules, such as One Cancels the Other (OCO) and block trade.</p><h3>3. Fiat Trading</h3><p>Prior to conducting Fiat Trading, in accordance with type of fiat trading, you shall separately read and agree User Agreements with various YCoin&nbsp;partnered OTC platforms, and comply with the Legal Statement, Privacy Policy, P2P User Transaction Policy (<a href=\"https://jys.usdts.cloud/\" target=\"_self\">zh-TC/support/faq/360041066751</a>) and other specific YCoin&nbsp;Platform Rules related to Fiat Trading as well as the business rules of such partners, and open an account on such YCoin&nbsp;OTC platforms, following the completion of the registration and identity verification for your YCoin&nbsp;Account, if applicable.&nbsp;a. Fiat Payments.&nbsp;If you choose to utilise the Fiat Trading, you agree that YCoin&nbsp;UAB (registration number: 305595206) having its registered office at Didžioji g. 18, Vilnius, Lithuania shall be the main YCoin&nbsp;Operator responsible for the transaction (including for the purpose of refunds and cancellations). YCoin&nbsp;UAB is the YCoin&nbsp;Operator responsible for the transactions processed by MasterCard. The activities of YCoin&nbsp;UAB defined herein are governed by the laws of the Republic of Lithuania.</p><h3>4. Futures Trading</h3><p>Unless otherwise specified by YCoin, to conduct Futures Trading, you must conclude with YCoin&nbsp;a separate YCoin&nbsp;Futures Service Agreement (<a href=\"https://jys.usdts.cloud/\" target=\"_self\">https://jys.usdts.cloud/</a>) and open a special Collateral Account, following the completion of registration and identity verification for your YCoin&nbsp;Account. You acknowledge and agree that:</p><p>a. You fully understand the high risks of Futures Trading, including but not limited to the risk of major fluctuations of Digital Assets in Futures Trading, and the risk of exacerbated adverse outcome when leverage is used;</p><p>b. You have sufficient investment knowledge and experience and the capacity to take risks arising from Futures Trading, and agree to independently assume all the risks arising from the investment of Futures Trading;</p><p>c. Before performing Futures Trading, you have read and understood all the contents of the YCoin&nbsp;Futures Service Agreement and the relevant YCoin&nbsp;Platform Rules, and have consulted relevant professionals to make informed decisions on whether and how to complete Futures Trading according to their recommendations and your own reasonable judgment;</p><p>d. You agree and authorize YCoin&nbsp;to take various reasonable measures in its discretion (including but not limited to forced liquidation and forced position reduction under specific circumstances) in accordance with the YCoin&nbsp;Futures Service Agreement and the relevant YCoin&nbsp;Platform Rules to protect the legitimate interests of you, YCoin&nbsp;and other Users.</p><h3>5. Options Trading</h3><p>You acknowledge and agree that:</p><p>a. You fully understand the high risks of Options Trading, including but not limited to the risk of major fluctuations of Digital Assets in Options Trading, and the risk of exacerbated adverse outcome when leverage is used;</p><p>b. You have sufficient investment knowledge and experience and the capacity to take risks arising from Options Trading, and agree to independently assume all the risks arising from the investment of Options Trading;</p><p>c. Before performing Options Trading, you have read and understood all the relevant YCoin&nbsp;Platform Rules, and have consulted relevant professionals to make informed decisions on whether and how to complete Options Trading according to their recommendations and your own reasonable judgment;</p><p>d. You agree and authorize YCoin&nbsp;to take various reasonable measures in its discretion (including but not limited to forced liquidation and forced position reduction under specific circumstances) in accordance with the relevant YCoin&nbsp;Platform Rules to protect the legitimate interests of you, YCoin&nbsp;and other Users.</p><h3>6. Margins Trading</h3><p>Unless otherwise specified by YCoin, prior to conducting Margins Trading, you must open a special Collateral Account and/or complete other related procedures, following the completion of registration and identity verification for your YCoin&nbsp;Account.</p><p>a. Risks of Margins Trading</p><p>Margins Trading is highly risky. As a leveraged trader, you acknowledge and agree that you access and use Margins Trading and borrowing services at your own risk, which include but are not limited to:</p><p>1.&nbsp;</p><p>The liquidity, market depth and dynamics of the trading market fluctuate violently and change rapidly. The use of leverage may work to your advantage or disadvantage, which may result in major gains or losses as the case may be.</p><p>2.&nbsp;</p><p>3.&nbsp;</p><p>You are not eligible to receive forked currencies split from any blockchain assets in your Collateral Account, even if you have not engaged in any Margins Trading or borrowing at all.</p><p>4.&nbsp;</p><p>5.&nbsp;</p><p>Loans carry risk, and the value of your blockchain assets may decline. If the value of your assets drops to a certain level, you are responsible for dealing with these market circumstances.</p><p>6.&nbsp;</p><p>7.&nbsp;</p><p>In some market situations, you may find it difficult or impossible to liquidate a position. This may occur, for example, as a result of insufficient market liquidity or technical issues on YCoin.</p><p>8.&nbsp;</p><p>9.&nbsp;</p><p>Placing contingent Orders does not necessarily limit your losses to the expected amount, as market conditions may prevent you from executing such orders.</p><p>10.&nbsp;</p><p>11.&nbsp;</p><p>Margins Trading does not have guaranteed measures against losses. As a borrower, you may suffer losses that exceed the amount you deposited into your Collateral Account.</p><p>12.&nbsp;</p><p>b. To start Margins Trading:</p><p>1.&nbsp;</p><p>You represent and warrant that you are neither from the U.S. nor on any list of trade embargoes or economic sanctions, such as the Specially Designated National by OFAC (The Office of Foreign Assets Control of the U.S. Department of the Treasury).</p><p>2.&nbsp;</p><p>3.&nbsp;</p><p>You should fully understand the risks associated with Margins Trading and Lending, and be fully responsible for any trading and non-trading activities under your YCoin&nbsp;Account and Collateral Account. You should not engage in Transactions or invest in funds that are beyond your financial capacities;</p><p>4.&nbsp;</p><p>5.&nbsp;</p><p>You are fully responsible for knowing the true status of any position, even if YCoin&nbsp;may present it incorrectly at any time;</p><p>6.&nbsp;</p><p>7.&nbsp;</p><p>You agree to keep enough Digital Assets in your Collateral Account, as required by YCoin&nbsp;for Users’ engagement in Margins Trading, and promptly repay your loan in full. Failure to keep enough assets or to timely repay the outstanding loan may result in forced liquidation of the assets in your Collateral Account;</p><p>8.&nbsp;</p><p>9.&nbsp;</p><p>Even if with the ability to forcefully liquidate any position, YCoin&nbsp;cannot guarantee to stop losses. If your assets are insufficient to repay the outstanding loan after the liquidation of your position, you are still liable for any further shortfall of assets;</p><p>10.&nbsp;</p><p>11.&nbsp;</p><p>YCoin&nbsp;may take measures, in its discretion and on your behalf, to reduce your potential losses, including but not limited to, transferring assets from your Collateral Account into your YCoin&nbsp;Account and/or vice versa;</p><p>12.&nbsp;</p><p>13.&nbsp;</p><p>During YCoin&nbsp;system maintenance, you agree to be fully responsible for managing your Collateral Account under risks, including but not limited to, closing positions and repaying your loan.</p><p>14.&nbsp;</p><p>15.&nbsp;</p><p>You agree to conduct all Transactions, Margins Trading and/or borrowing on your own, and be fully responsible for your activities. YCoin&nbsp;assumes no liability for any loss or damage caused by your use of any YCoin&nbsp;services or your unawareness of the risks associated with the use of Digital Assets or with your use of YCoin&nbsp;Services.</p><p>16.&nbsp;</p><h3>7. Lending Services</h3><p>Unless otherwise provided by YCoin, to borrow currencies, you must conclude with YCoin&nbsp;a separate Lending Services User Agreement and open a special Collateral Account and/or finish other relevant procedures, following the completion of registration and identity verification for your YCoin&nbsp;Account. You understand and agree that:</p><p>a. There are considerable risks involved in Lending Services, which include without limitation to risks of fluctuation of the borrowed Digital Assets’ value, derivative risks and technical risks. You shall carefully consider and exercise clear judgment to evaluate your financial situation and the aforesaid risks to make any decision on using Lending Services, and you shall be responsible for all losses arising therefrom;</p><p>b. you shall cooperate to provide the information and materials related to identity verification and Lending Services as required by YCoin, and be solely responsible for taking necessary security measures to protect the security of your Collateral Account and personal information;</p><p>c. you shall carefully read relevant YCoin&nbsp;Platform Rules before using Lending Services, and be aware of, understand and observe the specific information and rules regarding the operations of Lending Services, and you undertake that the use of the assets borrowed shall conform to requirements of these Terms and related laws and regulations;</p><p>d. YCoin&nbsp;has the full right to manage your Collateral Account and collateral during the period in which Lending Services are offered, and reserves the right, under the circumstances specified in the Lending Services User Agreement or these Terms, to implement various risk control measures, which include but are not limited to forced liquidation. Such steps may cause major losses to you and you shall be solely responsible for the outcomes of such measures;</p><p>e. YCoin&nbsp;has the right to temporarily or permanently prohibit you from using Lending Services when it deems it necessary or reasonable, and to the maximum extent permitted by law, without liability of any kind to you.</p><h3>8. YCoin&nbsp;Savings Service</h3><p>YCoin&nbsp;offers YCoin&nbsp;Savings, a service to provide Users with value-added services for their idle Digital Assets. To use YCoin&nbsp;Savings service, you must conclude with YCoin&nbsp;a separate YCoin&nbsp;Savings Service User Agreement (&nbsp;<a href=\"https://jys.usdts.cloud/\" target=\"_self\" title=\"https://jys.usdts.cloud/\">https://jys.usdts.cloud/ </a>and open a special YCoin&nbsp;Savings service account, following the completion of registration and identity verification for your YCoin&nbsp;Account. When using YCoin&nbsp;Savings service, you should note that:</p><p>a. YCoin&nbsp;Savings assets will be used in cryptocurrency leveraged borrowing and other businesses.</p><p>b. When you use YCoin&nbsp;Savings service, you will unconditionally authorize YCoin&nbsp;to distribute and grant the leveraged interest according to YCoin&nbsp;Platform Rules.</p><p>c. You shall abide by relevant laws and regulations to ensure that the sources of Digital Assets are legitimate and compliant when using YCoin&nbsp;Savings service.</p><p>d. When you use YCoin&nbsp;Savings service, you should fully recognize the risks of investing in Digital Assets and operate cautiously.</p><p>e. You agree that all investment operations conducted on YCoin&nbsp;represent your true investment intentions and that unconditionally accept the potential risks and benefits of your investment decisions.</p><p>f. YCoin&nbsp;reserves the right to suspend or terminate YCoin&nbsp;Savings service. If necessary, YCoin&nbsp;can suspend and terminate YCoin&nbsp;Savings service at any time.</p><p>g. Due to network delay, computer system failures and other force majeure, which may lead to delay, suspension, termination or deviation of execution of YCoin&nbsp;Savings service, YCoin&nbsp;will use reasonable effort to ensure but not promise that YCoin&nbsp;Savings service execution system runs stably and effectively. YCoin&nbsp;does not take any responsibility if the final execution fails to match your expectations due to the above factors.</p><h3>9. Staking Programs</h3><p>YCoin&nbsp;will from time to time launch Staking Programs for specific types of Digital Currencies to reward, as per certain rules, users who hold such Digital Currencies in their YCoin&nbsp;Accounts. When participating in Staking Programs, you should note that:</p><p>a. Unless otherwise stipulated by YCoin, Staking Programs are free of charge and Users may trade during the staking period;</p><p>b. YCoin&nbsp;does not guarantee Users’ proceeds under any Staking Program;</p><p>c. YCoin&nbsp;has the right to initiate or terminate Staking Program for any Digital Currencies or modify rules on such programs in its sole discretion;</p><p>d. Users shall ensure that sources of the Digital Currencies they hold in YCoin&nbsp;Accounts are legal and compliant and undertake to observe related laws and regulations. Otherwise, YCoin&nbsp;has the right to take necessary steps in accordance with these Terms or YCoin&nbsp;Platform Rules, including, without limitation, freezing YCoin&nbsp;Accounts or deducting the Digital Currencies awarded to Users who violate the rules of respective Staking Programs.</p><h3>10. YCoin&nbsp;POS Service Agreement</h3><p>a. YCoin.com launched YCoin&nbsp;POS service for YCoin.com users to gain proceeds through idle cryptocurrency assets.</p><p>b. YCoin&nbsp;POS assets will be used in cryptocurrency staking to gain proceeds and other businesses.</p><p>c. When you use YCoin&nbsp;POS service, you will unconditionally authorize YCoin.com to distribute the staking interest according to the rules of the platform.</p><p>d. You shall abide by the relevant laws of the State to ensure that the sources of assets are legitimate and compliant when using YCoin&nbsp;POS service.</p><p>e. When you use YCoin&nbsp;POS service, you should fully recognize the risks of investment in cryptocurrency and operate cautiously.</p><p>f. You agree that all investment operations conducted on YCoin.com represent your true investment intentions and that unconditionally accept the potential risks and benefits of your investment decisions.</p><p>g. YCoin.com reserves the right to suspend or terminate YCoin&nbsp;POS service. If necessary, YCoin.com can suspend and terminate YCoin&nbsp;POS service at any time.</p><p>h. Due to network delay, computer system failures and other force majeure, which may lead to delay, suspension or deviation of YCoin&nbsp;POS service execution, YCoin.com will use commercially reasonable effort to ensure but not promise that YCoin&nbsp;POS service execution system run stably and effectively. YCoin.com does not take any responsibility if the final execution doesn’t match your expectations due to the above factors.</p><h3>IV. Liabilities</h3><h3>1. Disclaimer of Warranties</h3><p>TO THE MAXIMUM EXTENT PERMITTED UNDER APPLICABLE LAW, YCoin&nbsp;SERVICES, YCoin&nbsp;MATERIALS AND ANY PRODUCT, SERVICE OR OTHER ITEM PROVIDED BY OR ON BEHALF OF YCoin&nbsp;ARE OFFERED ON AN “AS IS” AND “AS AVAILABLE” BASIS, AND YCoin&nbsp;EXPRESSLY DISCLAIMS, AND YOU WAIVE, ANY AND ALL OTHER WARRANTIES OF ANY KIND, WHETHER EXPRESS OR IMPLIED, INCLUDING, WITHOUT LIMITATION, WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, TITLE OR NON-INFRINGEMENT OR WARRANTIES ARISING FROM COURSE OF PERFORMANCE, COURSE OF DEALING OR USAGE IN TRADE. WITHOUT LIMITING THE FOREGOING, YCoin&nbsp;DOES NOT REPRESENT OR WARRANT THAT THE SITE, YCoin&nbsp;SERVICES OR YCoin&nbsp;MATERIALS ARE ACCURATE, COMPLETE, RELIABLE, CURRENT, ERROR-FREE, OR FREE OF VIRUSES OR OTHER HARMFUL COMPONENTS. YCoin&nbsp;DOES NOT GUARANTEE THAT ANY ORDER WILL BE EXECUTED, ACCEPTED, RECORDED OR REMAIN OPEN. EXCEPT FOR THE EXPRESS STATEMENTS, AGREEMENTS AND RULES SET FORTH IN THESE TERMS, YOU HEREBY ACKNOWLEDGE AND AGREE THAT YOU HAVE NOT RELIED UPON ANY OTHER STATEMENT OR AGREEMENT, WHETHER WRITTEN OR ORAL, WITH RESPECT TO YOUR USE AND ACCESS OF YCoin&nbsp;SERVICES. WITHOUT LIMITING THE FOREGOING, YOU HEREBY UNDERSTAND AND AGREE THAT YCoin&nbsp;WILL NOT BE LIABLE FOR ANY LOSSES OR DAMAGES ARISING OUT OF OR RELATING TO: (A) ANY INACCURACY, DEFECT OR OMISSION OF DIGITAL ASSETS PRICE DATA, (B) ANY ERROR OR DELAY IN THE TRANSMISSION OF SUCH DATA, (C) INTERRUPTION IN ANY SUCH DATA, (D) REGULAR OR UNSCHEDULED MAINTENANCE CARRIED OUT BY YCoin&nbsp;AND SERVICE INTERRUPTION AND CHANGE RESULTING FROM SUCH MAINTENANCE, (E) ANY DAMAGES INCURRED BY OTHER USERS’ ACTIONS, OMISSIONS OR VIOLATION OF THESE TERMS, (F) ANY DAMAGE CAUSED BY ILLEGAL ACTIONS OF OTHER THIRD PARTIES OR ACTIONS WITHOUT AUTHORIZED BY YCoin; AND (G) OTHER EXEMPTIONS MENTIONED IN DISCLAIMERS AND PLATFORM RULES ISSUED BY YCoin.</p><p>THE DISCLAIMER OF IMPLIED WARRANTIES CONTAINED HEREIN MAY NOT APPLY IF AND TO THE EXTENT IT IS PROHIBITED BY APPLICABLE LAW OF THE JURISDICTION IN WHICH YOU RESIDE.</p><h3>2. Disclaimer of Damages and Limitation of Liability</h3><p>TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT WILL YCoin, ITS AFFILIATES AND THEIR RESPECTIVE SHAREHOLDERS, MEMBERS, DIRECTORS, OFFICERS, EMPLOYEES, ATTORNEYS, AGENTS, REPRESENTATIVES, SUPPLIERS OR CONTRACTORS BE LIABLE FOR ANY INCIDENTAL, INDIRECT, SPECIAL, PUNITIVE, CONSEQUENTIAL OR SIMILAR DAMAGES OR LIABILITIES WHATSOEVER (INCLUDING, WITHOUT LIMITATION, DAMAGES FOR LOSS OF DATA, INFORMATION, REVENUE, PROFITS OR OTHER BUSINESSES OR FINANCIAL BENEFITS) ARISING OUT OF YCoin&nbsp;SERVICES, ANY PERFORMANCE OR NON-PERFORMANCE OF YCoin&nbsp;SERVICES, OR ANY OTHER PRODUCT, SERVICE OR OTHER ITEM PROVIDED BY OR ON BEHALF OF YCoin&nbsp;AND ITS AFFILIATES, WHETHER UNDER CONTRACT, STATUTE, STRICT LIABILITY OR OTHER THEORY EVEN IF YCoin&nbsp;HAS BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES EXCEPT TO THE EXTENT OF A FINAL JUDICIAL DETERMINATION THAT SUCH DAMAGES WERE A RESULT OF YCoin’S GROSS NEGLIGENCE, FRAUD, WILLFUL MISCONDUCT OR INTENTIONAL VIOLATION OF LAW. SOME JURISDICTIONS DO NOT ALLOW THE EXCLUSION OR LIMITATION OF INCIDENTAL OR CONSEQUENTIAL DAMAGES, SO THE ABOVE LIMITATION MAY NOT APPLY TO YOU.</p><p>NOTWITHSTANDING THE FOREGOING, IN NO EVENT WILL THE LIABILITY OF YCoin, ITS AFFILIATES AND THEIR RESPECTIVE SHAREHOLDERS, MEMBERS, DIRECTORS, OFFICERS, EMPLOYEES, ATTORNEYS, AGENTS, REPRESENTATIVES, SUPPLIERS OR CONTRACTORS ARISING OUT OF SERVICES OFFERED BY OR ON BEHALF OF YCoin&nbsp;AND ITS AFFILIATES, ANY PERFORMANCE OR NON-PERFORMANCE OF YCoin&nbsp;SERVICES, OR ANY OTHER PRODUCT, SERVICE OR OTHER ITEM, WHETHER UNDER CONTRACT, STATUTE, STRICT LIABILITY OR OTHER THEORY, EXCEED THE AMOUNT OF THE FEES PAID BY YOU TO YCoin&nbsp;UNDER THESE TERMS IN THE TWELVE-MONTH PERIOD IMMEDIATELY PRECEDING THE EVENT GIVING RISE TO THE CLAIM FOR LIABILITY.</p><h3>3. Indemnification</h3><p>You agree to indemnify and hold harmless YCoin&nbsp;Operators, their affiliates, contractors, licensors, and their respective directors, officers, employees and agents from and against any claims, actions, proceedings, investigations, demands, suits, costs, expenses and damages (including attorneys’ fees, fines or penalties imposed by any regulatory authority) arising out of or related to (i) your use of, or conduct in connection with, YCoin&nbsp;Services, (ii) your breach or our enforcement of these Terms, or (iii) your violation of any applicable law, regulation, or rights of any third party during your use of YCoin&nbsp;Services. If you are obligated to indemnify YCoin&nbsp;Operators, their affiliates, contractors, licensors, and their respective directors, officers, employees or agents pursuant to these Terms, YCoin&nbsp;will have the right, in its sole discretion, to control any action or proceeding and to determine whether YCoin&nbsp;wishes to settle, and if so, on what terms.</p><h3>V. Announcements</h3><p>Please be aware that all official announcements, news, promotions, competitions and airdrops will be listed onhttps://direct.lc.chat/13353816/&nbsp;.&nbsp;USERS UNDERTAKE TO REFER TO THESE MATERIALS REGULARLY AND PROMPTLY. YCoin&nbsp;WILL NOT BE HELD LIABLE OR RESPONSIBLE IN ANY MANNER OF COMPENSATION SHOULD USERS INCUR PERSONAL LOSSES ARISING FROM IGNORANCE OR NEGLIGENCE OF THE ANNOUNCEMENTS.</p><h3>VI. Termination of Agreement</h3><h3>1. Suspension of YCoin&nbsp;Accounts</h3><p>You agree that YCoin&nbsp;shall have the right to immediately suspend your YCoin&nbsp;Account (and any accounts beneficially owned by related entities or affiliates), freeze or lock the Digital Assets or funds in all such accounts, and suspend your access to YCoin&nbsp;for any reason including if YCoin&nbsp;suspects any such accounts to be in violation of these Terms, our Privacy Policy, or any applicable laws and regulations. You agree that YCoin&nbsp;shall not be liable to you for any permanent or temporary modification of your YCoin&nbsp;Account, or suspension or termination of your access to all or any portion of YCoin&nbsp;Services. YCoin&nbsp;shall reserve the right to keep and use the transaction data or other information related to such YCoin&nbsp;Accounts. The above account controls may also be applied in the following cases:</p><p>·&nbsp;</p><p>The YCoin&nbsp;Account is subject to a governmental proceeding, criminal investigation or other pending litigation;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>We detect unusual activities in the YCoin&nbsp;Account;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>We detect unauthorized access to the YCoin&nbsp;Account;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>We are required to do so by a court order or command by a regulatory/government authority.</p><p>·&nbsp;</p><h3>2. Cancellation of YCoin&nbsp;Accounts</h3><p>In case of any of the following events, YCoin&nbsp;shall have the right to directly terminate these Terms by cancelling your YCoin&nbsp;Account, and shall enjoy the right but not the obligation to permanently freeze (cancel) the authorizations of your YCoin&nbsp;Account on YCoin&nbsp;and withdraw the corresponding YCoin&nbsp;Account thereof:</p><p>·&nbsp;</p><p>after YCoin&nbsp;terminates services to you;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>you allegedly register or register in any other person’s name as a YCoin&nbsp;User again, directly or indirectly;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>the information that you have provided is untruthful, inaccurate, outdated or incomplete;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>when these Terms are amended, you state your unwillingness to accept the amended Terms by applying for cancellation of your YCoin&nbsp;Account or by other means;</p><p>·&nbsp;</p><p>·&nbsp;</p><p>you request that YCoin&nbsp;Services be terminated; and</p><p>·&nbsp;</p><p>·&nbsp;</p><p>any other circumstances where YCoin&nbsp;deems it should terminate YCoin&nbsp;Services.</p><p>·&nbsp;</p><p>Should your YCoin&nbsp;Account be terminated, the account and transactional information that meet data retention standards will be securely stored for 5 years. In addition, if a transaction is unfinished during the account termination process, YCoin&nbsp;shall have the right to notify your counterparty of the situation at that time. You acknowledge that a user-initiated account exit (right to erasure under GDPR or other equivalent regulations) will also be subjected to the termination protocol stated above.</p><p>If YCoin&nbsp;is informed that any Digital Assets or funds held in your YCoin&nbsp;Account are stolen or otherwise are not lawfully possessed by you, YCoin&nbsp;may, but has no obligation to, place an administrative hold on the affected funds and your YCoin&nbsp;Account. If YCoin&nbsp;does lay down an administrative hold on some or all of your funds or YCoin&nbsp;Account, YCoin&nbsp;may continue such hold until such time as the dispute has been resolved and evidence of the resolution acceptable to YCoin&nbsp;has been provided to YCoin&nbsp;in a form acceptable to YCoin. YCoin&nbsp;will not involve itself in any such dispute or the resolution of the dispute. You agree that YCoin&nbsp;will have no liability or responsibility for any such hold, or for your inability to withdraw Digital Assets or funds or execute trades during the period of any such hold.</p><h3>3. Remaining Funds After YCoin&nbsp;Account Termination</h3><p>Except as set forth in paragraph 4 below, once a YCoin&nbsp;Account is closed/withdrawn, all remaining account balance (which includes charges and liabilities owed to YCoin) will be payable immediately to YCoin. Upon payment of all outstanding charges to YCoin&nbsp;(if any), Users will have 5 business days to withdraw all Digital Assets or funds from the account.</p><h3>4. Remaining Funds After YCoin&nbsp;Account Termination Due to Fraud, Violation of Law, or Violation of These Terms</h3><p>YCoin&nbsp;maintains full custody of the Digital Assets, funds and User data/information which may be turned over to governmental authorities in the event of YCoin&nbsp;Accounts’ suspension/closure arising from fraud investigations, investigations of violation of law or violation of these Terms.</p><h3>VII. No Financial Advice</h3><p>YCoin&nbsp;is not your broker, intermediary, agent, or advisor and has no fiduciary relationship or obligation to you in connection with any trades or other decisions or activities effected by you using YCoin&nbsp;Services. No communication or information provided to you by YCoin&nbsp;is intended as, or shall be considered or construed as, investment advice, financial advice, trading advice, or any other sort of advice. Unless otherwise specified in these Terms, all trades are executed automatically, based on the parameters of your order instructions and in accordance with posted trade execution procedures, and you are solely responsible for determining whether any investment, investment strategy or related transaction is appropriate for you according to your personal investment objectives, financial circumstances and risk tolerance, and you shall be solely responsible for any loss or liability therefrom. You should consult legal or tax professionals regarding your specific situation. YCoin&nbsp;does not recommend that any Digital Asset should be bought, earned, sold, or held by you. Before making the decision to buy, sell or hold any Digital Asset, you should conduct your own due diligence and consult your financial advisors prior to making any investment decision. YCoin&nbsp;will not be held responsible for the decisions you make to buy, sell, or hold Digital Asset based on the information provided by YCoin.</p><h3>VIII. Compliance with Local Laws</h3><p>It is Users’ responsibility to abide by local laws in relation to the legal usage of YCoin&nbsp;Services in their local jurisdiction as well as other laws and regulations applicable to Users. Users must also factor, to the extent of their local laws all aspects of taxation, the withholding, collection, reporting and remittance to their appropriate tax authorities.ALL USERS OF YCoin&nbsp;SERVICES ACKNOWLEDGE AND DECLARE THAT THEIR FUNDS COME FROM LEGITIMATE SOURCES AND DO NOT ORIGINATE FROM ILLEGAL ACTIVITIES; USERS AGREE THAT YCoin&nbsp;WILL REQUIRE THEM TO PROVIDE OR OTHERWISE COLLECT THE NECESSARY INFORMATION AND MATERIALS AS PER RELEVANT LAWS OR GOVERNMENT ORDERS TO VERIFY THE LEGALITY OF THE SOURCES AND USE OF THEIR FUNDS.&nbsp;YCoin&nbsp;maintains a stance of cooperation with law enforcement authorities globally and will not hesitate to seize, freeze, terminate Users’ accounts and funds which are flagged out or investigated by legal mandate.</p><h3>IX. Privacy Policy</h3><p>Access to YCoin&nbsp;Services will require the submission of certain personally identifiable information. Please review YCoin’s Privacy Policy at&nbsp;for a summary of YCoin’s guidelines regarding the collection and use of personally identifiable information.</p><h3>X. Resolving Disputes: Forum, Arbitration, Class Action Waiver</h3><p>PLEASE READ THIS SECTION CAREFULLY, AS IT INVOLVES A WAIVER OF CERTAIN RIGHTS TO BRING LEGAL PROCEEDINGS, INCLUDING AS A CLASS ACTION.</p><p>1. Notice of Claim and Dispute Resolution Period.&nbsp;Please contact YCoin&nbsp;first! YCoin&nbsp;wants to address your concerns without resorting to formal legal proceedings, if possible. If you have a dispute with YCoin, then you should https://jys.usdts.cloud/h5/#/pages/help/center/detail?id=270&amp;title=%E9%9A%90%E7%A7%81%E6%9D%A1%E4%BE%8Bcontact YCoin&nbsp;and a ticket number will be assigned. YCoin&nbsp;will attempt to resolve your dispute internally as soon as possible. The parties agree to negotiate in good faith to resolve the dispute (which discussions shall remain confidential and be subject to applicable rules protecting settlement discussions from use as evidence in any legal proceeding).</p><p>In the event the dispute cannot be resolved satisfactorily, and you wish to assert a legal claim against YCoin, then you agree to set forth the basis of such claim in writing in a “Notice of Claim,” as a form of prior notice to YCoin. The Notice of Claim must (1) describe the nature and basis of the claim or dispute, (2) set forth the specific relief sought, (3) provide the original ticket number, and (4) include your YCoin&nbsp;account email. The Notice of Claim should be submitted to an email address or hyperlink provided in your correspondence with YCoin. After you have provided the Notice of Claim to YCoin, the dispute referenced in the Notice of Claim may be submitted by either YCoin&nbsp;or you to arbitration in accordance with paragraph 2 of this Section, below. For the avoidance of doubt, the submission of a dispute to YCoin&nbsp;for resolution internally and the delivery of a Notice of Claim to YCoin&nbsp;are prerequisites to commencement of an arbitration proceeding (or any other legal proceeding). During the arbitration, the amount of any settlement offer made by you or YCoin&nbsp;shall not be disclosed to the arbitrator.</p><p>2. Agreement to Arbitrate and Governing Law.&nbsp;&nbsp;You and YCoin&nbsp;Operators agree that, subject to paragraph 1 above, any dispute, claim, or controversy between you and YCoin&nbsp;(and/or YCoin&nbsp;Operators) arising in connection with or relating in any way to these Terms or to your relationship with YCoin&nbsp;(and/or YCoin&nbsp;Operators) as a user of YCoin&nbsp;Services (whether based in contract, tort, statute, fraud, misrepresentation, or any other legal theory, and whether the claims arise during or after the termination of these Terms) will be determined by mandatory final and binding individual (not class) arbitration, except as set forth below under Exceptions to Agreement to Arbitrate. You and YCoin&nbsp;Operators further agree that the arbitrator shall have the exclusive power to rule on his or her own jurisdiction, including without limitation any objections with respect to the existence, scope or validity of the Agreement to Arbitrate, or to the arbitrability of any claim or counterclaim. Arbitration is more informal than a lawsuit in court. THERE IS NO JUDGE OR JURY IN ARBITRATION, AND COURT REVIEW OF AN ARBITRATION AWARD IS LIMITED. There may be more limited discovery than in court. The arbitrator must follow this agreement and can award the same damages and relief as a court (including, if applicable, attorney fees), except that the arbitrator may not award declaratory or injunctive relief in favour of anyone but the parties to the arbitration. The arbitration provisions set forth in this Section will survive termination of these Terms. Arbitration Rules. The arbitration shall be subject to the HKIAC Administered Arbitration Rules (HKIAC. Rules) in force when the Notice of Arbitration is submitted, as modified by this Section X. The arbitration will be administered by the Hong Kong International Arbitration Centre (HKIAC). Unless the parties agree otherwise, there shall be only one arbitrator appointed in accordance with the HKIAC Rules. Any arbitration will be conducted in the English language. Regardless of the manner in which the arbitration is conducted, the arbitrator shall issue a reasoned written decision sufficient to explain the essential findings and conclusions on which the decision and award, if any, are based. JUDGMENT ON ANY ARBITRAL AWARD MAY BE GIVEN IN ANY COURT HAVING JURISDICTION OVER THE PARTY (OR OVER THE ASSETS OF THE PARTY) AGAINST WHOM SUCH AN AWARD IS RENDERED. Time for Filing: ANY ARBITRATION AGAINST YCoin&nbsp;OPERATORS MUST BE COMMENCED BY FILING A REQUEST FOR ARBITRATION WITHIN ONE (1) YEAR, AFTER THE DATE THE PARTY ASSERTING THE CLAIM FIRST KNOWS OR REASONABLY SHOULD KNOW OF THE ACT, OMISSION OR DEFAULT GIVING RISE TO THE CLAIM; AND THERE SHALL BE NO RIGHT TO ANY REMEDY FOR ANY CLAIM NOT ASSERTED WITHIN THAT TIME PERIOD. THIS ONE YEAR LIMITATION PERIOD IS INCLUSIVE OF THE INTERNAL DISPUTE RESOLUTION PROCEDURE SET FORTH IN PARAGRAPH 1 OF THIS SECTION, ABOVE. THERE SHALL BE NO RIGHT TO ANY REMEDY FOR ANY CLAIM NOT ASSERTED WITHIN THAT TIME PERIOD. If applicable law prohibits a one-year limitation period for asserting claims, any claim must be asserted within the shortest time period permitted by applicable law. Process; Notice: The party who intends to seek arbitration after the expiration of the Dispute Resolution Period set forth in paragraph 1, above, must submit a request to the HKIAC in accordance with the HKIAC Rules. If we request arbitration against you, we will give you notice at the email address or mailing address you have provided. You agree that any notice sent to this email or mailing address shall be deemed effective for all purposes, including without limitation to determinations of adequacy of service. It is your obligation to ensure that the email address and/or mailing address on file with YCoin&nbsp;is up-to-date and accurate. Seat of Arbitration: The seat of the arbitration shall be Hong Kong. Place of Hearing: The location of any in-person arbitration hearing shall be Hong Kong, unless otherwise agreed to by the parties. Governing Law: These Terms (including this arbitration agreement) shall be governed by, and construed in accordance with, the laws of Hong Kong. Confidentiality. The parties agree that the arbitration shall be kept confidential. The existence of the arbitration, any nonpublic information provided in the arbitration, and any submissions, orders or awards made in the arbitration (together, the “Confidential Information”) shall not be disclosed to any non-party except the tribunal, the HKIAC, the parties, their counsel, experts, witnesses, accountants and auditors, insurers and reinsurers, and any other person necessary to the conduct of the arbitration. Notwithstanding the foregoing, a party may disclose Confidential Information to the extent that disclosure may be required to fulfill a legal duty, protect or pursue a legal right, or enforce or challenge an award in bona fide legal proceedings. This confidentiality provision shall survive termination of these Terms and of any arbitration brought pursuant to these Terms.</p><p>3. Class Action Waiver.&nbsp;&nbsp;You and YCoin&nbsp;agree that any claims relating to these Terms or to your relationship with YCoin&nbsp;as a user of YCoin&nbsp;Services (whether based in contract, tort, statute, fraud, misrepresentation, or any other legal theory, and whether the claims arise during or after the termination of these Terms) shall be brought against the other party in an arbitration on an individual basis only and not as a plaintiff or class member in a purported class or representative action. You and YCoin&nbsp;further agree to waive any right for such claims to be brought, heard, or arbitrated as a class, collective, representative, or private attorney general action, to the extent permissible by applicable law. Combining or consolidating individual arbitrations into a single arbitration is not permitted without the consent of all parties, including YCoin.</p><p>4. Modifications.&nbsp;YCoin&nbsp;reserves the right to update, modify, revise, suspend, or make any future changes to Section X regarding the parties’ Agreement to Arbitrate, subject to applicable law. You hereby consent and agree that it is your responsibility to ensure that your understanding of this Section is up to date. Subject to the applicable law, your continued use of your YCoin&nbsp;account shall be deemed to be your acceptance of any modifications to Section X regarding the parties’ Agreement to Arbitrate. You agree that if you object to the modifications to Section X, YCoin&nbsp;may block access to your account pending closure of your account. In such circumstances, the Terms of Use prior to modification shall remain in full force and effect pending closure of your account.</p><p>5. Severability.&nbsp;If any portion of these Terms are adjudged to be invalid or unenforceable for any reason or to any extent, the remainder of these Terms will remain valid and enforceable and the invalid or unenforceable portion will be given effect to the greatest extent permitted by law. pending closure of your account.</p><h3>XI. Miscellaneous</h3><p>1. Independent Parties.&nbsp;YCoin&nbsp;is an independent contractor but not an agent of you in the performance of these Terms. These Terms shall not be interpreted as facts or evidence of an association, joint venture, partnership, or franchise between the parties.</p><p>2. Entire Agreement.&nbsp;These Terms constitute the entire agreement between the parties regarding use of YCoin&nbsp;Services and will supersede all prior written or oral agreements between the parties. No usage of trade or other regular practice or method of dealing between the parties will be used to modify, interpret, supplement, or alter the terms herein.</p><p>3. Interpretation and Revision.&nbsp;YCoin&nbsp;reserves the right to alter, revise, modify, and/or change these Terms at any time. All changes will take effect immediately upon being published on YCoin&nbsp;websites. It is your responsibility to regularly check relevant pages on our websites/applications to confirm the latest version of these Terms. If you do not agree to any such modifications, your only remedy is to terminate your usage of YCoin&nbsp;Services and cancel your account. You agree that, unless otherwise expressly provided in these Terms, YCoin&nbsp;will not be responsible for any modification or termination of YCoin&nbsp;Services by you or any third party, or suspension or termination of your access to YCoin&nbsp;Services.</p><p>4. Force Majeure.&nbsp;YCoin&nbsp;will not be liable for any delay or failure to perform as required by these Terms because of any cause or condition beyond YCoin’s reasonable control.</p><p>5. Severability.&nbsp;If any portion of these Terms is held invalid or unenforceable, such invalidity or enforceability will not affect the other provisions of these Terms, which will remain in full force and effect, and the invalid or unenforceable portion will be given effect to the greatest extent possible.</p><p>6. Assignment.&nbsp;You may not assign or transfer any right to use YCoin&nbsp;Services or any of your rights or obligations under these Terms without prior written consent from YCoin, including any right or obligation related to the enforcement of laws or the change of control. YCoin&nbsp;may assign or transfer any or all of its rights or obligations under these Terms, in whole or in part, without notice or obtaining your consent or approval.</p><p>7. Waiver.&nbsp;The failure of one party to require performance of any provision will not affect that party’s right to require performance at any time thereafter. At the same time, the waiver of one party to seek recovery for the other party’s violation of these Terms or any provision of applicable terms shall not constitute a waiver by that party of any subsequent breach or violation by the other party or of the provision itself.</p><p>8. Third-Party Website Disclaimer.&nbsp;&nbsp;Any links to third-party websites from YCoin&nbsp;Services does not imply endorsement by YCoin&nbsp;of any product, service, information or disclaimer presented therein, nor does YCoin&nbsp;guarantee the accuracy of the information contained on them. If you suffer loss from using such third-party product and service, YCoin&nbsp;will not be liable for such loss. In addition, since YCoin&nbsp;has no control over the terms of use or privacy policies of third-party websites, you should read and understand those policies carefully.</p><p>9. Matters Related to Apple Inc.&nbsp;If you use any device manufactured by Apple Inc. to participate in any commercial activities or reward programs through YCoin&nbsp;Services, such activities and programs are provided by YCoin&nbsp;and are not associated with Apple Inc. in any manner.</p><p>10. Contact Information.&nbsp;&nbsp;For more information on YCoin, you may refer to the company and license information found on YCoin&nbsp;websites. If you have questions regarding these Terms, please feel free to contact YCoin&nbsp;for clarification via our Customer Support team at &nbsp;&nbsp;10. Contact Information.&nbsp;For more information on YCoin, you may refer to the company and license information found on YCoin&nbsp;websites. If you have questions regarding these Terms, please feel free to contact YCoin&nbsp;for clarification via our Customer Support team at https://direct.lc.chat/13353816/.&nbsp;&nbsp;</p><p><br/></p>', 0, 1635652800, 1649819509, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (244, 5, 'hk', '轮播图1', 0, 0, 0, 0, '管理员', 0, '1', '1', '<p>1</p>', 0, 1635652800, 1640660153, 'https://jys.usdts.cloud/upload/1640660144190515.png', 'https://jys.usdts.cloud/upload/1640660150158129.png', 1);
INSERT INTO `news` VALUES (252, 5, 'en', '轮播图1', 0, 0, 0, 0, '管理员', 0, '1', '1', '<p>1</p>', 0, 1635652800, 1640660072, 'https://jys.usdts.cloud/upload/1640660055830536.png', 'https://jys.usdts.cloud/upload/1640660062733887.png', 1);
INSERT INTO `news` VALUES (259, 5, 'jp', '轮播图1', 0, 0, 0, 0, '管理员', 0, '4', '1', '<p>1</p>', 0, 1635652800, 1640660130, 'https://jys.usdts.cloud/upload/1640660109220339.png', 'https://jys.usdts.cloud/upload/1640660127225400.png', 1);
INSERT INTO `news` VALUES (260, 23, 'en', 'DEX', 0, 0, 0, 0, '管理员', 0, 'DEX', 'DEX', '<p>DEX</p>', 0, 1636646400, 1638953347, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (261, 5, 'zh', '轮播图1', 0, 0, 0, 0, '管理员', 0, '1', '1', '<p>1</p>', 0, 1635652800, 1640659512, 'https://jys.usdts.cloud/upload/1640659502395887.png', 'https://jys.usdts.cloud/upload/1640659508155533.png', 1);
INSERT INTO `news` VALUES (264, 5, 'en', '轮播图2', 0, 0, 0, 0, '管理员', 0, '2', '2', '<p>2</p>', 0, 1638162000, 1640660093, 'https://jys.usdts.cloud/upload/1640660083120674.png', 'https://jys.usdts.cloud/upload/1640660090567518.png', 2);
INSERT INTO `news` VALUES (265, 5, 'zh', '轮播图2', 0, 0, 0, 0, '管理员', 0, '2', '2', '<p>2</p>', 0, 1638162000, 1640659530, 'https://jys.usdts.cloud/upload/1640659523394624.png', 'https://jys.usdts.cloud/upload/164065952769378.png', 2);
INSERT INTO `news` VALUES (266, 5, 'hk', '轮播图2', 0, 0, 0, 0, '管理员', 0, '2', '2', '<p>2</p>', 0, 1638162000, 1640660172, 'https://jys.usdts.cloud/upload/1640660163671328.png', 'https://jys.usdts.cloud/upload/1640660169641276.png', 2);
INSERT INTO `news` VALUES (268, 5, 'kor', '轮播图1', 0, 0, 0, 0, '管理员', 0, '1', '1', '<p>1<br/></p>', 0, 1638467247, 1638467247, 'https://www.jys.usdts.cloud/upload/1638467236682525.png', 'https://www.jys.usdts.cloud/upload/1638467242664582.png', 1);
INSERT INTO `news` VALUES (270, 19, 'zh', '隐私条例', 0, 0, 0, 0, '简体-条款说明-隐私条例', 0, '隐私条例', '隐私条例', '<p>第一條&nbsp;</p><p>本網站的宗旨是在不違反美利堅共和國相關法律法規的前提下，盡可能地為全球廣大數字資產愛好者及用戶提供專業、安全、可信賴的數字資產交易及資產管理服務。但您所在國家或地區屬於監管明確禁止數字資產交易的法域或屬於被列入相關受制裁國家名單的，您應禁止使用本網站項下的服務。</p><p>第二條&nbsp;</p><p>本平台致力於為用戶創建一個合規、安全、可靠的數字資產交易環境，禁止用戶使用本網站從事洗錢、走私、商業賄賂、惡意操縱市場等一切非法交易活動或違法行為。為此我們盡最大努力製定嚴格的反洗錢反恐怖方案及採取有效的安全風險控制措施，以最大限度地保障用戶的合法權益，並使平台自身維持著一個良好的品牌聲譽。</p><p>第三條&nbsp;</p><p>當有權機關出示相應的調查文件要求本網站配合對指定用戶進行調查時， 或對用戶賬戶採取查封、凍結或者劃轉等措施時，本網站將在核查司法文件的有效性和真實性後，按照經平台判定的有權機關的要求協助提供相應的用戶數據，或進行相應的操作，因此造成的用戶隱私洩露、賬戶不能操作及由此給用戶所造成的其他損失等，本網站不承擔任何責任。</p><p>第四條&nbsp;</p><p>凡使用本網站服務的用戶，在交易前均應知悉：數字資產不以任何政府或中央銀行為後盾支持，且數字資產價格波動大，持有或使用數字資產具有較高的風險。在作出交易決策前，您應理性審慎自身的財務狀況以判斷是否適合您。</p><p>第五條</p><p>本網站使用者因為違反本聲明的規定而觸犯美利堅共和國相關法律的，本網站作為服務的提供方，有義務對平台的規則及服務進行完善， 但本站並無觸犯美利堅共和國相關法律的動機和事實，對使用者的行為不承擔任何連帶責任。</p><p>第六條</p><p>凡以任何方式登錄本網站或直接、間接使用本網站服務者，視為自願接受本網站聲明的約束。</p><p>第七條</p><p>本聲明未涉及的問題參見美利堅共和國有關法律法規，當本聲明與美利堅共和國相關法律法規衝突時，以美利堅共和國相關法律法規為準。</p><p><br/></p>', 0, 1635696000, 1638954452, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (271, 19, 'zh', '用户协议', 0, 0, 0, 0, '简体-条款说明-用户协议', 0, '用户协议', '用户协议', '<p>《YCoin平台反洗錢和反恐怖融資用戶指引》</p><p>&nbsp;</p><p><br/></p><p>第一條：制定的目的和依據 鑑於洗錢活動將嚴重危害數字資產交易的發展，助長和滋生腐敗、敗壞社會風氣，損害用戶的正當權益，破壞數字資產交易平台穩健經營的基礎，加大數字資產交易平台的法律和運營風險，YCoin為預防洗錢和恐怖融資活動，全面履行反洗錢和反恐融資法律的相關規定，根據《YCoin 反洗錢規則》、《客戶協議》、《大額交易管理辦法》等公司規定，制定本指引。</p><p><br/></p><p>第二條：適用範圍 本指引適用於在 YCoin平台交易的所有用戶。用戶應當在遵循其所在地國家或地區反洗錢和反恐融資方面的法律規定，在用戶所在地區法律規定的範圍內，執行本指引之規定。用戶所在國家或者地區有更嚴格要求的，遵守其規定。</p><p><br/></p><p>第三條：反洗錢和反恐怖融資 是指為了防範不法分子通過YCoin平台進行交易從而掩飾、隱瞞毒品犯罪、黑社會性質的組織犯罪、恐怖活動犯罪、走私犯罪、貪污賄賂犯罪、金融詐騙犯罪、破壞金融管理秩序犯罪等違法所得及其收益的來源和性質的洗錢活動，依照相關法律和 YCoin 反洗錢相關規定採取相關措施的行為。</p><p><br/></p><p>第四條：YCoin 反洗錢相關規定 YCoin 的反洗錢（包括反恐怖融資，下同）相關規則包括《 YCoin反洗錢規則》、《用戶協議》中反洗錢的部分、《大額交易管理辦法》與本指引。若本指引中規定的內容與其它規則相衝突，則本指引優先適用。</p><p><br/></p><p>第五條：YCoin平台反洗錢基本原則 YCoin平台按照以下原則開展客戶風險監控工作：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;全面性原則。 YCoin平台會綜合考慮客戶可能涉嫌洗錢的各類風險因素，採取合理方式對所有客戶進行風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;審慎性原則。 YCoin平台會在充分了解客戶的基礎上，提高對客戶身份的識別能力，審慎進行客戶風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;持續性原則。 YCoin平台會對客戶風險進行持續關注，根據實際情況適做出應對。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;保密性原則。 YCoin平台所掌握的客戶身份信息、交易信息和風險等級信息等予以嚴格保密，非依法律規定和監管要求，不會向任何單位和個人提供。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;分級管理原則。 YCoin平台根據客戶的風險等級，定期審核所保存的客戶基本信息，對風險等級較高客戶的審核應當嚴於對風險等級較低客戶的審核。</p><p><br/></p><p>第六條：個人用戶文件之提交 YCoin個人用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;個人姓名；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第七條：機構用戶文件之提交 YCoin機構用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司名稱；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司註冊辦公地址；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人住所地；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司營業執照；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第八條：用戶文件之審查 YCoin平台會依據 YCoin 反洗錢相關規定中的客戶識別制度對客戶所提交的相關信息進行核實和記錄，若YCoin平台對於客戶所提交的資料有疑問時，有權向相關主管機構或部門進行核實。</p><p><br/></p><p>第九條：低風險用戶之監測 YCoin平台會根據 YCoin 反洗錢規定的具體要求對低風險用戶進行檢測，YCoin平台保留對低風險用戶進行調級的權利。</p><p><br/></p><p>第十條：高風險用戶之監測 YCoin平台對於高風險類別的客戶，會於每半年進行一次審核，更新客戶身份基本信息並了解其資金來源、資金用途、經濟狀況或者經營狀況等信息。</p><p><br/></p><p>第十一條：用戶文件之保存 YCoin平台會依法採取必要措施將客戶身份資料和交易信息保存一定期限。參照國際通行規則，用戶身份資料自業務關係結束後，客戶交易信息自交易結束後，應至少保存五年。</p><p><br/></p><p>第十二條：用戶之注意 YCoin用戶應當注意以下事項：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止將用戶本人的賬號出借給他人使用；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借用戶本人身份證件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借、透露用戶本人的賬戶、銀行卡、存摺、密碼等重要個人財產信息；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;用戶應當主動配合YCoin平台進行客戶身份識別；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;在YCoin平台進行交易時，選擇並使用安全可靠的第三方金融機構進行支付活動。</p><p><br/></p><p>第十三條：可疑行為之報告 若YCoin平台用戶在平台交易時發現任何賬戶可能從事洗錢或恐怖融資活動，用戶可以向YCoin平台進行報告。</p><p><br/></p><p>第十四條：指引之解釋 本指引由YCoin平台進行解釋。</p><p><br/></p><p>第十五條：生效期 本指引自發布之日起實施。</p><p><br/></p>', 0, 1635652800, 1640194658, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (274, 19, 'jp', 'ユーザー規約', 0, 0, 0, 0, '日-条款说明-用户协议', 0, 'ユーザー規約', 'ユーザー規約', '<p>ycoinプラットフォームマネーロンダリングぼーし防止およびはん反テロしきん資金ちょーたつ調達ユーザーガイド</p><p>&nbsp;</p><p>&nbsp;</p><p>1つめ目:マネーロンダリングかつどー活動のもくてき目的とこんきょ根拠は、デジタルしさん資産とりひき取引のはってん発展にしんこく深刻なそんがい損害をもたらし、ふはい腐敗とふはい腐敗したしゃかい社会こーい行為のえずけ餌付けとおんしょー温床、ユーザーのごーほー合法てき的なけんえき権益をはかい破壊し、デジタルしさん資産とりひき取引プラットフォームのきばん基盤をはかい破壊するあんてー安定したうんえー運営、デジタルしさん資産のリスクをたかめる高めるとりひき取引プラットフォーム、ycoinのほーりつ法律およびぎょーむ業務マネーロンダリングおよびテロしきん資金ちょーたつ調達かつどー活動をふせぐ防ぐために、ガイドラインはycoinのマネーロンダリングぼーし防止きそく規則、こきゃく顧客けーやく契約、だい大きぼ規模なとりひき取引かんり管理そち措置およびそのた他のきせー規制にしたがっ従ってさくてー策定されています。</p><p>このガイドラインは、ycoinプラットフォームでとりひき取引するすべてのユーザーにてきよー適用されます。ユーザーは、マネーロンダリングたいさく対策およびテロたいさく対策しきん資金ちょーたつ調達にかんし関して、ユーザーがしょざい所在するくに国またはちいき地域のほーりつ法律にしたがい従い、かつ、ユーザーがしょざい所在するちいき地域のほーりつ法律がさだめる定めるはんい範囲で、ほん本ガイドのきてー規定にしたがう従うものとします。ユーザーのしょざい所在するくに国またはちいき地域でよりきびしー厳しいよーけん要件があるばあい場合は、そのようなきせー規制にしたがう従うものとします。</p><p>だい第3じょー条マネーロンダリングぼーし防止およびテロたいさく対策しきん資金ちょーたつ調達は、ycoinプラットフォームをかいし介してとりひき取引されたはんざい犯罪しゃ者がひ非ひょーじ表示にするのをふせぐ防ぐために、まやく麻薬はんざい犯罪、あんこく暗黒がい街のざいさん財産そしき組織はんざい犯罪およびテロはんざい犯罪、みつゆ密輸、おーりょー横領およびぞーしゅーわい贈収賄ざい罪、きんゆー金融さぎ詐欺ざい罪、ざいむ財務かんり管理めーれー命令をはき破棄するはんざい犯罪といほー違法なしゅーにゅー収入とそのしきん資金せんじょー洗浄のみなもと源とせーしつ性質へのりえき利益、かんれん関連するほーりつ法律およびycoinのマネーロンダリングぼーし防止きそく規則にしたがっ従ってかんれん関連するそち措置をとる。</p><p>だい第4じょー条:ycoinマネーロンダリングたいさく対策ycoinマネーロンダリングたいさく対策(テロしきん資金たいさく対策をふくむ含む。いか以下おなじ同じ)にかんれん関連するきてー規定には、ycoinマネーロンダリングたいさく対策きそく規則、ユーザーけーやく契約のマネーロンダリングたいさく対策ぶぶん部分、おーぐち大口とりひき取引かんり管理たいさく対策およびほん本ガイドラインがふくま含まれます。ほん本ガイドラインのきてー規定とほか他のきそく規則とのあいだ間にむじゅん矛盾があるばあい場合は、ほん本ガイドラインがゆーせん優先されます。</p><p>だい第5じょー条:マネーロンダリングぼーし防止ycoinプラットフォームのきほん基本げんそく原則ycoinプラットフォームは、いか以下のげんそく原則にしたがっ従ってこきゃく顧客リスクかんし監視をじっし実施します。</p><p>・ほーかつ包括しゅぎ主義。ycoinプラットフォームは、こきゃく顧客がマネーロンダリングにかんよ関与しているかのー可能せー性のあるさまざまなリスクよーいん要因をこーりょ考慮し、すべてのこきゃく顧客のリスクをかんし監視するためのごーり合理てき的なほーほー方法をさいよー採用します。</p><p>・しんちょー慎重のげんそく原則。こきゃく顧客をかんぜん完全にりかい理解することにもとずい基づいて、ycoinプラットフォームはこきゃく顧客のアイデンティティをしきべつ識別するのーりょく能力をこーじょー向上させ、こきゃく顧客のリスクをしんちょー慎重にかんし監視します。</p><p>・れんぞく連続せー性のげんそく原則。ycoinプラットフォームは、こきゃく顧客のリスクにめ目をくばり配り、じっさい実際のじょーきょー状況にてきせつ適切にたいおー対応します。</p><p>・しゅひ守秘げんそく原則がありますので。ycoinプラットフォームによってしゅとく取得されたこきゃく顧客しきべつ識別じょーほー情報、とりひき取引じょーほー情報、およびリスクレベルじょーほー情報はげんみつ厳密にきみつ機密にたもた保たれ、ほーりつ法律およびきせー規制によってよーきゅー要求されないかぎり限り、いかなるエンティティまたはこじん個人にもてーきょー提供されません。</p><p>・かいそー階層かんり管理のげんそく原則。ycoinプラットフォームは、リスクレベルにおーじ応じてこきゃく顧客のきほん基本じょーほー情報をてーき定期てき的にかんさ監査します。リスクレベルのたかい高いこきゃく顧客のかんさ監査は、リスクレベルのひくい低いこきゃく顧客のかんさ監査よりもきびしー厳しいものとする。</p><p>だい第6じょー条こじん個人ユーザーしょるい書類のてーしゅつ提出こじん個人ユーザーは、ycoinのマネーロンダリングぼーし防止きそく規則にしたがっ従って、つぎ次のじょーほー情報およびデータをてーしゅつ提出しなければなりません。</p><p>・いみな諱;</p><p>・みぶん身分しょーめー証明しょ書またはパスポートのコピー;</p><p>・よーきゅー要求におーじ応じてycoinがてーきょー提供すべきそのた他のじょーほー情報やぶんしょ文書。</p><p>だい第7じょー条きかん機関りよー利用しゃ者のしょるい書類てーしゅつ提出きかん機関りよー利用しゃ者は、ycoinのマネーロンダリングぼーし防止にかんする関するかんれん関連きてー規定にしたがっ従って、つぎ次のじょーほー情報およびしりょー資料をてーしゅつ提出しなければなりません。</p><p>・しゃめー社名;</p><p>・かいしゃ会社のとーき登記じょー上のじゅーしょ住所;</p><p>&nbsp;</p><p>ほーりつ法律じょー上・だいひょー代表であり</p><p>・かいしゃ会社のだいひょー代表しゃ者のじゅーしょ住所;</p><p>・かいしゃ会社のえーぎょー営業きょか許可しょー証;</p><p>・かいしゃ会社のほーてー法定だいひょー代表しゃ者のみぶん身分しょーめー証明しょ書またはパスポートのコピー;</p><p>・よーきゅー要求におーじ応じてycoinがてーきょー提供すべきそのた他のじょーほー情報やぶんしょ文書。</p><p>だい第8じょー条:ユーザーぶんしょ文書のかくにん確認ycoinプラットフォームは、ycoinマネーロンダリングぼーし防止きせー規制にきてー規定されているこきゃく顧客しきべつ識別システムにしたがっ従って、こきゃく顧客からてーしゅつ提出されたかんれん関連じょーほー情報をかくにん確認し、きろく記録します。ycoinプラットフォームがこきゃく顧客からてーしゅつ提出されたじょーほー情報にぎもん疑問があるばあい場合は、かんれん関連するかんかつ管轄とーきょく当局またはぶもん部門とかくにん確認するけんり権利があります。</p><p>だい第9じょー条:てー低リスクユーザーのかんし監視ycoinプラットフォームは、ycoinのマネーロンダリングぼーし防止きせー規制のとくてー特定のよーけん要件にしたがっ従って、てー低リスクユーザーをテストします。ycoinプラットフォームは、てー低リスクのユーザーをぶんるい分類するけんり権利をりゅーほ留保します。</p><p>だい第10じょー条:こー高リスクユーザーのかんし監視ycoinプラットフォームは、こー高リスクのこきゃく顧客にたいし対して6かげつヶ月ごとにかんさ監査をじっし実施し、きほん基本てき的なidじょーほー情報をこーしん更新し、しきん資金げん源、しきん資金のよーと用途、けーざい経済じょーきょー状況またはけーえー経営じょーきょー状況などをりかい理解します。</p><p>だい第11じょー条:ユーザーファイルのほぞん保存ycoinプラットフォームは、ほーりつ法律にしたがっ従っていってー一定きかん期間、こきゃく顧客しきべつ識別じょーほー情報およびとりひき取引じょーほー情報をほぞん保存するためにひつよー必要なそち措置をこーじ講じます。こくさい国際きょーつー共通きそく規則によると、ユーザーしきべつ識別じょーほー情報とこきゃく顧客とりひき取引じょーほー情報は、ビジネスかんけー関係がしゅーりょー終了したあと後、すくなく少なくとも5ねんかん年間ほぞん保存するひつよー必要があります。</p><p>ycoinのユーザーは、いか以下のてん点にちゅーい注意するひつよー必要があります。</p><p>・ユーザーアカウントをたにん他人にかす貸すことをきんし禁止する。</p><p>・みぶん身分しょーめー証明しょ書のかしだし貸し出しきんし禁止。</p><p>・りよー利用しゃ者のこーざ口座、ぎんこー銀行カード、つーちょー通帳、あんしょー暗証ばんごー番号などのじゅーよー重要なこじん個人ざいさん財産じょーほー情報をたいよ貸与、たいよ貸与、かいじ開示することをきんし禁止する。</p><p>・ユーザーはこきゃく顧客しきべつ識別のためにycoinプラットフォームとせっきょく積極てき的にきょーりょく協力すべきである。</p><p>・ycoinプラットフォームでとりひき取引をおこなう行うばあい場合、しはらい支払いかつどー活動にあんぜん安全でしんらい信頼せー性のたかい高いだい第さん三しゃ者きんゆー金融きかん機関をせんたく選択してしよー使用します。</p><p>&nbsp;</p><p>だい第xiiiじょー条:ふしん不審なこーどー行動のほーこく報告ycoinプラットフォームのユーザーが、プラットフォームじょー上のとりひき取引ちゅー中にアカウントがマネーロンダリングまたはテロしきん資金ちょーたつ調達かつどー活動にじゅーじ従事しているかのー可能せー性があることをはっけん発見したばあい場合、ユーザーはycoinプラットフォームにほーこく報告することができます。</p><p>だい第14じょー条:ガイドラインのかいしゃく解釈このガイドラインはycoinプラットフォームによってかいしゃく解釈されます。</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640201212, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (275, 19, 'jp', 'プライバシーポリシー', 0, 0, 0, 0, '日-条款说明-隐私条例', 0, 'プライバシーポリシー', 'プライバシーポリシー', '<p>第1じょー条aをふし付して</p><p>このウェブサイトのもくてき目的は、べーこく米国のかんれん関連ほーれー法令にいはん違反することなく、せかい世界ちゅー中のぼーだい膨大なかず数のデジタルしさん資産あいこー愛好か家とユーザーに、せんもん専門てき的であんぜん安全でしんらい信頼せー性のたかい高いデジタルしさん資産とりひき取引としさん資産かんり管理サービスをかのー可能なかぎり限りてーきょー提供することです。ただし、おきゃく客さま様のくに国またはちいき地域がデジタルしさん資産のとりひき取引をめーじ明示てき的にきんし禁止しているかんかつ管轄くいき区域にあるばあい場合、またはせーさい制裁たいしょー対象こく国のかんれん関連リストにふくま含まれているばあい場合は、ほん本ウェブサイトのもと下でのサービスのしよー使用をきんし禁止するものとします。</p><p>だい第2じょー条</p><p>このプラットフォームは、コンプライアンスにじゅんきょ準拠したあんぜん安全でしんらい信頼せー性のたかい高いデジタルしさん資産とりひき取引かんきょー環境をユーザーにてーきょー提供することをやくそく約束し、ユーザーがウェブサイトをしよー使用してマネーロンダリング、みつゆ密輸、しょーぎょー商業ぞーしゅーわい贈収賄、あくい悪意のあるしじょー市場そーさ操作およびそのた他のいほー違法とりひき取引かつどー活動またはいほー違法こーい行為にじゅーじ従事することをきんし禁止します。したがって、われわれ我々はユーザーのせーとー正当なけんり権利とりえき利益のほご保護をさいだい最大か化し、プラットフォームじたい自体のよい良いブランドのひょーばん評判をいじ維持するために、げんかく厳格なマネーロンダリングとテロたいさく対策プログラムをさくせー作成し、こーか効果てき的なセキュリティリスクかんり管理そち措置をとる取るためにさいぜん最善をつくし尽くしています。</p><p>だい第さんじょー三條ないかく内閣</p><p>そーさ捜査しりょー資料にたいおー対応するせーさん生産するときとのけんい権威にけんり権利をよーきゅー要求しこのサイトをしてー指定するユーザのかてー過程でそーさ捜査またはユーザ・アカウントにそち措置をとる取るなど、ぼっしゅー没収のとーけつ凍結やじょーと譲渡、このホームページのけんしょー検証にこーりょく効力やしんぎ真偽たあと後がハッキングされるしほー司法ぶんしょ文書3.项によりホームのけんい権威にけんり権利はんじ判事、たいおー対応するユーザデータをてーきょー提供するをほさ補佐するやく役や、それはきちんととっ取ってあります。オペたいおー対応をはこぶ運ぶサイトにはいかなる责にん任をひきうけ引き受けませんがひつよー必要のユーザプライバシーのこーかい公開は、こーざ口座のinoperabilityなどそんしつ損失ユーザにてーきょー提供します</p><p>だい大にっぽん日本てーこく帝国けんぽー憲法だい第4じょー条</p><p>ほん本ウェブサイトのサービスをりよー利用するユーザーは、デジタルしさん資産がいかなるせーふ政府やちゅーおー中央ぎんこー銀行によってもうらずけ裏付けられておらず、デジタルしさん資産のかかく価格はひじょー非常にふ不あんてー安定であり、デジタルしさん資産をほゆー保有またはしよー使用することはひじょー非常にきけん危険であることをとりひき取引まえ前ににんしき認識するひつよー必要があります。こーかん交換のけってー決定をするまえ前に、それがあなたのためにみぎ右であるかどうかさだめる定めるためにあなたのざいせー財政のいち位置のごーり合理てき的ないっけん一見をとる取るべきである。</p><p>だい第ご五じょー条。</p><p>このサイトユーザーの规さだめ定に违はんし反しどー同陈述书ほー法いはん違反、ちゅーごく中国れんごー連合このサイトサービス・プロバイダーとしてはかんぺき完璧するぎむ義務があるホームとサービスのルールでもこのサイトはほーりつ法律にいはん違反しアメリカがっしゅー合衆こく国だいかん大韓みんこく民国のどーき動機じじつ事実につつま包まれていましたがユーザーのこーい行為にたいし対して、いかなるれんたい連帯せきにん責任もおわ負わないものとします。</p><p>だい第6じょー条。</p><p>ほん本ウェブサイトになん何らかのほーほー方法でログインしたり、ちょくせつ直接またはかんせつ間接てき的にほん本ウェブサイトのサービスをしよー使用するひと人は、ほん本ウェブサイトのせーめー声明のせーやく制約をじはつ自発てき的にうけいれ受け入れたものとみなされます。</p><p>だい第7じょー条。</p><p>ほん本せーめー声明のたいしょー対象がい外となるじこー事項については、べーこく米国のかんれん関連ほーれー法令をごさんしょー参照ください。ほん本せーめー声明とアメリカがっしゅー合衆こく国のかんれん関連ほーれー法令とのあいだ間にむじゅん矛盾があるばあい場合には、アメリカがっしゅー合衆こく国のかんれん関連ほーれー法令がゆーせん優先するものとします。</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640201267, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (276, 19, 'kr', '사용자 계약', 0, 0, 0, 0, '한국-이용약관-이용약관', 0, '사용자 계약', '사용자 계약', '<p>제1조</p><p>이 웹사이트의 목적은 미국의 관련 법과 규정을 위반하지 않고 가능한 한 전 세계의 수많은 디지털 자산 애호가 및 사용자를 위해 전문적이고 안전하며 신뢰할 수 있는 디지털 자산 거래 및 자산 관리 서비스를 제공하는 것입니다.그러나 귀하의 국가 또는 지역이 디지털 자산의 거래를 명시적으로 금지하는 관할권에 있거나 허가된 관련 국가 목록에 포함된 경우, 귀하는 본 웹사이트에 따른 서비스의 사용을 금지해야 합니다.</p><p>제2조:</p><p>이 플랫폼은 사용자를 위해 준수하며 안전하며 신뢰할 수 있는 디지털 자산 거래 환경을 조성하는 데 최선을 다하고 있으며, 사용자가 웹사이트를 사용하여 자금 세탁, 밀수, 상업 뇌물 수수, 악의적인 시장 조작 및 기타 불법 거래 활동 또는 불법 활동에 관여하는 것을 금지합니다.따라서 엄격한 자금 세탁 방지 및 테러 방지 프로그램을 만들고 효과적인 보안 위험 통제 조치를 취하여 사용자의 합법적인 권리와 이익의 보호를 극대화하고 플랫폼 자체의 좋은 브랜드 명성을 유지하기 위해 최선을 다하고 있습니다.</p><p>제3조</p><p>해당 조사 문서를 제작할 때 조사 과정에서 사용자를 지정하거나 압수, 동결 또는 이송 등의 조치를 취하기 위해 사용자 계정에이 웹 사이트와 권한 요구 사항에 대한 권리를 가질 때,이 웹 사이트는 사법 문서의 유효성 및 진위 확인 후,플랫폼 판사의 요구 사항에 따라 해당 사용자 데이터를 제공하도록 돕거나, 해당 운영을 진행할 수 있도록 권한을 가질 권리를 가지며, 웹사이트는 사용자 개인정보 공개, 계정 비작동 및 사용자에게 야기된 기타 손실에 대해 어떠한 책임도 지지 않습니다.</p><p>제4조.</p><p>이 웹사이트의 서비스를 이용하는 사용자는 거래 전에 디지털 자산이 정부나 중앙은행의 지원을 받지 않고, 디지털 자산의 가격은 매우 변동성이 크며, 디지털 자산을 보유하거나 사용하는 것은 매우 위험하다는 것을 인지해야 합니다.트레이딩 결정을 내리기 전에 재무 상태를 합리적으로 살펴 자신에게 맞는지 판단해야 합니다.</p><p>기사 5.</p><p>본 성명 법률의 규정을 위반하여 본 웹 사이트 사용자는 통일 공화국을 위반한다, 서비스 제공자로서 본 웹 사이트는 플랫폼과 서비스의 규칙을 완벽화할 의무가 있지만, 본 사이트는 연합 동기와 사실의 공화국의 법률을 위반하지 않습니다,사용자의 행위에 대하여 어떠한 공동 및 여러 가지 책임도 부담하지 않습니다.</p><p>제6조.</p><p>어떤 방식으로든 본 웹사이트에 로그인하거나 본 웹사이트의 서비스를 직접 또는 간접적으로 사용하는 사람은 본 웹사이트 성명의 제약 조건을 자발적으로 수락하는 것으로 간주합니다.</p><p>제7조.</p><p>본 성명에 포함되지 않는 문제에 대해서는 미합중국의 관련 법률 및 규정을 참조하십시오.본 성명과 미합중국의 관련 법률 및 규정이 상충되는 경우, 미합중국의 관련 법률 및 규정이 우선합니다.</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640201059, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (277, 19, 'kr', '개인 정보 정책', 0, 0, 0, 0, '한국-이용약관-개인정보취급방침', 0, '개인 정보 정책', '개인 정보 정책', '<p>YCoin 플랫폼 자금세탁방지 및 테러방지금융 사용자 가이드</p><p>&nbsp;</p><p>첫 번 째:자금세탁 활동으로 설정된 목적과 근거는 부패와 부패한 사회적 행위를 위한 먹이와 온상, 디지털 자산 거래의 발전에 심각한 피해를 초래하고, 사용자의 정당한 권리와 이익을 손상시키며, 디지털 자산 거래 플랫폼 안정적 운영의 기반을 파괴하며,자금 세탁 및 테러 자금 조달 활동을 방지하기 위해 YCoin은 디지털 자산 법률 및 거래 플랫폼의 운영의 위험을 증가 가이드라인은 YCoin 자금 세탁 방지 규칙, 고객 계약, 대규모 거래 관리 조치 및 회사의 기타 규정에 따라 작성됩니다.</p><p>이 지침은 YCoin 플랫폼에서 거래하는 모든 사용자에게 적용됩니다.사용자는 자금 세탁 방지 및 테러 방지 자금 조달과 관련하여 소재하는 국가 또는 지역의 법률에 따라, 그리고 소재하는 지역의 법률이 제공하는 범위 내에서 본 가이드의 규정을 따라야 합니다.사용자가 위치한 국가 또는 지역에 더 엄격한 요구 사항이 있는 경우 이러한 규정을 따라야 합니다.</p><p>제3조:돈세탁 방지 및 대테러 금융은이 코인 플랫폼을 통해 거래되는 범죄자들이 숨는 것을 방지하기 위해 지적하는 것으로, 마약 범죄, 지하 세계 재산 조직 범죄 및 테러 범죄, 밀수, 횡령 및 뇌물 범죄, 금융 사기 범죄,금융관리질서범죄와 자금세탁의 원천과 성질에 대한 불법소득 및 그 리익을 파괴하여 관련 법률과 이코인 자금세탁방지규정에 따라 관련 조치를 취한다.</p><p>제4조:이코인 자금세탁방지 관련 규정 (테러자금조달방지 포함, 이하 동일)에는 이코인 자금세탁방지 규칙, 사용자 계약의 자금세탁방지 부분, 대규모 거래 관리 조치 및 본 가이드라인이 포함됩니다.이 지침과 다른 규칙의 규정이 상충될 경우에는이 지침이 우선한다.</p><p>제5조:자금세탁방지 이코인 플랫폼의 기본 원칙 이코인 플랫폼은 다음 원칙에 따라 고객 리스크 모니터링을 수행한다:</p><p>포괄성 · 원칙.YCoin 플랫폼은 고객이 자금세탁에 연루될 수 있는 다양한 위험 요소를 고려하고, 모든 고객의 위험을 모니터링할 수 있는 합리적인 방법을 채택할 것입니다.</p><p>신중함의 원칙 · Principle of prudence.고객을 충분히 이해하는 기반 위에서 YCoin 플랫폼은 고객의 신원을 식별하고 고객의 위험을 신중하게 모니터링하는 능력을 향상시킬 것입니다.</p><p>연속성의 원리 (Principle of continuity)이코인 플랫폼은 고객의 리스크를 주시하며 실제 상황에 적절히 대응할 것입니다.</p><p>· 비밀보장 원칙.YCoin platform이 획득한 고객 신원 정보, 거래 정보 및 위험 수준 정보는 엄격히 기밀로 유지되며, 법률 및 규정에 의해 요구되지 않는 한 어떠한 기관이나 개인에게도 제공되지 않습니다.</p><p>위계적 관리 · 원칙.YCoin 플랫폼은 고객의 위험 수준에 따라 고객의 기본 정보를 주기적으로 감사해야 합니다.위험수준이 높은 고객에 대한 감사는 위험수준이 낮은 고객에 대한 감사보다 엄격해야 한다.</p><p>제6조 개별 사용자 문서 제출 YCoin 개별 사용자는 YCoin 자금세탁방지 규정에 따라 다음과 같은 정보와 데이터를 제출해야 합니다:</p><p>개인 이름 (Personal name;</p><p>신분증 · 신분증 또는 여권 사본;</p><p>· 요청시 YCoin에서 제공해야 하는 기타 정보 또는 문서.</p><p>제7조 기관 사용자를 위한 서류 제출 YCoin 기관 사용자는 자금세탁방지에 관한 YCoin 관련 규정에 따라 다음과 같은 정보와 자료를 제출해야 합니다:</p><p>· 회사명;</p><p>회사의 등기 · 사무소 주소;</p><p>· 법정대리인;</p><p>다만, 회사의 법정대표자의 거주지;</p><p>· 회사 영업 허가증;</p><p>· 회사의 법정대리인의 신분증 또는 여권 사본;</p><p>· 요청시 YCoin에서 제공해야 하는 기타 정보 또는 문서.</p><p>제8조:사용자 문서 검토 YCoin 플랫폼은 YCoin 자금세탁방지 규정에 규정한 고객 식별 시스템에 따라 고객이 제출한 관련 정보를 확인하고 기록합니다.YCoin 플랫폼은 고객이 제출한 정보에 대해 의심이 있는 경우 관련 관할 기관 또는 부서와 함께 이를 확인할 권리가 있습니다.</p><p>제9조:저위험 사용자 모니터링 YCoin 플랫폼은 YCoin의 자금 세탁 방지 규정의 특정 요구 사항에 따라 저위험 사용자를 테스트합니다.YCoin 플랫폼은 저위험 사용자를 분류할 권리를 보유합니다.</p><p>제11조:사용자 파일의 저장 YCoin 플랫폼은 법에 따라 일정기간 동안 고객 신원 정보 및 거래 정보를 저장하기 위해 필요한 조치를 취합니다.국제 공통 규칙에 따르면 사용자 신원 정보와 고객 거래 정보는 비즈니스 관계 종료 후 최소 5년간 보관해야 합니다.</p><p>YCoin 사용자는 다음 사항에 유의해야 합니다:</p><p>또한, 사용자의 계정을 타인에게 대여하는 것은 금지되어 있습니다;</p><p>또한 사용자의 신분증명서를 대여하거나 빌려주는 것은 금지된다;</p><p>또한 사용자의 계좌, 은행카드, 통장, 비밀번호 및 기타 중요한 개인재산정보를 임대, 대여하거나 공개하는것을 금지한다;</p><p>또한 사용자는 고객 식별을 위해 YCoin platform에 적극적으로 협력해야 합니다;</p><p>또한 YCoin 플랫폼에서 거래를 수행할 때 결제 활동을 위해 안전하고 신뢰할 수 있는 제3의 금융기관을 선택하여 사용합니다.</p><p>제 xiII 조:의심스러운 행동 보고 만약 이코인 플랫폼 사용자가 플랫폼에서의 거래 중 어떤 계정이 자금 세탁 또는 테러 자금 조달 활동에 관여할 수 있음을 발견하면, 사용자는 이코인 플랫폼에 신고할 수 있다.</p><p>제14조:지침의 해석 본 지침은 YCoin Platform에서 해석합니다.</p><p>&nbsp;</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640201441, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (280, 23, 'jp', '私たちに関しては', 0, 0, 0, 0, '日-关于-关于我们', 0, '私たちに関しては', '私たちに関しては', '<p>ycoinプラットフォームマネーロンダリングぼーし防止およびはん反テロしきん資金ちょーたつ調達ユーザーガイド</p><p>&nbsp;</p><p>&nbsp;</p><p>1つめ目:マネーロンダリングかつどー活動のもくてき目的とこんきょ根拠は、デジタルしさん資産とりひき取引のはってん発展にしんこく深刻なそんがい損害をもたらし、ふはい腐敗とふはい腐敗したしゃかい社会こーい行為のえずけ餌付けとおんしょー温床、ユーザーのごーほー合法てき的なけんえき権益をはかい破壊し、デジタルしさん資産とりひき取引プラットフォームのきばん基盤をはかい破壊するあんてー安定したうんえー運営、デジタルしさん資産のリスクをたかめる高めるとりひき取引プラットフォーム、ycoinのほーりつ法律およびぎょーむ業務マネーロンダリングおよびテロしきん資金ちょーたつ調達かつどー活動をふせぐ防ぐために、ガイドラインはycoinのマネーロンダリングぼーし防止きそく規則、こきゃく顧客けーやく契約、だい大きぼ規模なとりひき取引かんり管理そち措置およびそのた他のきせー規制にしたがっ従ってさくてー策定されています。</p><p>このガイドラインは、ycoinプラットフォームでとりひき取引するすべてのユーザーにてきよー適用されます。ユーザーは、マネーロンダリングたいさく対策およびテロたいさく対策しきん資金ちょーたつ調達にかんし関して、ユーザーがしょざい所在するくに国またはちいき地域のほーりつ法律にしたがい従い、かつ、ユーザーがしょざい所在するちいき地域のほーりつ法律がさだめる定めるはんい範囲で、ほん本ガイドのきてー規定にしたがう従うものとします。ユーザーのしょざい所在するくに国またはちいき地域でよりきびしー厳しいよーけん要件があるばあい場合は、そのようなきせー規制にしたがう従うものとします。</p><p>だい第3じょー条マネーロンダリングぼーし防止およびテロたいさく対策しきん資金ちょーたつ調達は、ycoinプラットフォームをかいし介してとりひき取引されたはんざい犯罪しゃ者がひ非ひょーじ表示にするのをふせぐ防ぐために、まやく麻薬はんざい犯罪、あんこく暗黒がい街のざいさん財産そしき組織はんざい犯罪およびテロはんざい犯罪、みつゆ密輸、おーりょー横領およびぞーしゅーわい贈収賄ざい罪、きんゆー金融さぎ詐欺ざい罪、ざいむ財務かんり管理めーれー命令をはき破棄するはんざい犯罪といほー違法なしゅーにゅー収入とそのしきん資金せんじょー洗浄のみなもと源とせーしつ性質へのりえき利益、かんれん関連するほーりつ法律およびycoinのマネーロンダリングぼーし防止きそく規則にしたがっ従ってかんれん関連するそち措置をとる。</p><p>だい第4じょー条:ycoinマネーロンダリングたいさく対策ycoinマネーロンダリングたいさく対策(テロしきん資金たいさく対策をふくむ含む。いか以下おなじ同じ)にかんれん関連するきてー規定には、ycoinマネーロンダリングたいさく対策きそく規則、ユーザーけーやく契約のマネーロンダリングたいさく対策ぶぶん部分、おーぐち大口とりひき取引かんり管理たいさく対策およびほん本ガイドラインがふくま含まれます。ほん本ガイドラインのきてー規定とほか他のきそく規則とのあいだ間にむじゅん矛盾があるばあい場合は、ほん本ガイドラインがゆーせん優先されます。</p><p>だい第5じょー条:マネーロンダリングぼーし防止ycoinプラットフォームのきほん基本げんそく原則ycoinプラットフォームは、いか以下のげんそく原則にしたがっ従ってこきゃく顧客リスクかんし監視をじっし実施します。</p><p>・ほーかつ包括しゅぎ主義。ycoinプラットフォームは、こきゃく顧客がマネーロンダリングにかんよ関与しているかのー可能せー性のあるさまざまなリスクよーいん要因をこーりょ考慮し、すべてのこきゃく顧客のリスクをかんし監視するためのごーり合理てき的なほーほー方法をさいよー採用します。</p><p>・しんちょー慎重のげんそく原則。こきゃく顧客をかんぜん完全にりかい理解することにもとずい基づいて、ycoinプラットフォームはこきゃく顧客のアイデンティティをしきべつ識別するのーりょく能力をこーじょー向上させ、こきゃく顧客のリスクをしんちょー慎重にかんし監視します。</p><p>・れんぞく連続せー性のげんそく原則。ycoinプラットフォームは、こきゃく顧客のリスクにめ目をくばり配り、じっさい実際のじょーきょー状況にてきせつ適切にたいおー対応します。</p><p>・しゅひ守秘げんそく原則がありますので。ycoinプラットフォームによってしゅとく取得されたこきゃく顧客しきべつ識別じょーほー情報、とりひき取引じょーほー情報、およびリスクレベルじょーほー情報はげんみつ厳密にきみつ機密にたもた保たれ、ほーりつ法律およびきせー規制によってよーきゅー要求されないかぎり限り、いかなるエンティティまたはこじん個人にもてーきょー提供されません。</p><p>・かいそー階層かんり管理のげんそく原則。ycoinプラットフォームは、リスクレベルにおーじ応じてこきゃく顧客のきほん基本じょーほー情報をてーき定期てき的にかんさ監査します。リスクレベルのたかい高いこきゃく顧客のかんさ監査は、リスクレベルのひくい低いこきゃく顧客のかんさ監査よりもきびしー厳しいものとする。</p><p>だい第6じょー条こじん個人ユーザーしょるい書類のてーしゅつ提出こじん個人ユーザーは、ycoinのマネーロンダリングぼーし防止きそく規則にしたがっ従って、つぎ次のじょーほー情報およびデータをてーしゅつ提出しなければなりません。</p><p>・いみな諱;</p><p>・みぶん身分しょーめー証明しょ書またはパスポートのコピー;</p><p>・よーきゅー要求におーじ応じてycoinがてーきょー提供すべきそのた他のじょーほー情報やぶんしょ文書。</p><p>だい第7じょー条きかん機関りよー利用しゃ者のしょるい書類てーしゅつ提出きかん機関りよー利用しゃ者は、ycoinのマネーロンダリングぼーし防止にかんする関するかんれん関連きてー規定にしたがっ従って、つぎ次のじょーほー情報およびしりょー資料をてーしゅつ提出しなければなりません。</p><p>・しゃめー社名;</p><p>・かいしゃ会社のとーき登記じょー上のじゅーしょ住所;</p><p>&nbsp;</p><p>ほーりつ法律じょー上・だいひょー代表であり</p><p>・かいしゃ会社のだいひょー代表しゃ者のじゅーしょ住所;</p><p>・かいしゃ会社のえーぎょー営業きょか許可しょー証;</p><p>・かいしゃ会社のほーてー法定だいひょー代表しゃ者のみぶん身分しょーめー証明しょ書またはパスポートのコピー;</p><p>・よーきゅー要求におーじ応じてycoinがてーきょー提供すべきそのた他のじょーほー情報やぶんしょ文書。</p><p>だい第8じょー条:ユーザーぶんしょ文書のかくにん確認ycoinプラットフォームは、ycoinマネーロンダリングぼーし防止きせー規制にきてー規定されているこきゃく顧客しきべつ識別システムにしたがっ従って、こきゃく顧客からてーしゅつ提出されたかんれん関連じょーほー情報をかくにん確認し、きろく記録します。ycoinプラットフォームがこきゃく顧客からてーしゅつ提出されたじょーほー情報にぎもん疑問があるばあい場合は、かんれん関連するかんかつ管轄とーきょく当局またはぶもん部門とかくにん確認するけんり権利があります。</p><p>だい第9じょー条:てー低リスクユーザーのかんし監視ycoinプラットフォームは、ycoinのマネーロンダリングぼーし防止きせー規制のとくてー特定のよーけん要件にしたがっ従って、てー低リスクユーザーをテストします。ycoinプラットフォームは、てー低リスクのユーザーをぶんるい分類するけんり権利をりゅーほ留保します。</p><p>だい第10じょー条:こー高リスクユーザーのかんし監視ycoinプラットフォームは、こー高リスクのこきゃく顧客にたいし対して6かげつヶ月ごとにかんさ監査をじっし実施し、きほん基本てき的なidじょーほー情報をこーしん更新し、しきん資金げん源、しきん資金のよーと用途、けーざい経済じょーきょー状況またはけーえー経営じょーきょー状況などをりかい理解します。</p><p>だい第11じょー条:ユーザーファイルのほぞん保存ycoinプラットフォームは、ほーりつ法律にしたがっ従っていってー一定きかん期間、こきゃく顧客しきべつ識別じょーほー情報およびとりひき取引じょーほー情報をほぞん保存するためにひつよー必要なそち措置をこーじ講じます。こくさい国際きょーつー共通きそく規則によると、ユーザーしきべつ識別じょーほー情報とこきゃく顧客とりひき取引じょーほー情報は、ビジネスかんけー関係がしゅーりょー終了したあと後、すくなく少なくとも5ねんかん年間ほぞん保存するひつよー必要があります。</p><p>ycoinのユーザーは、いか以下のてん点にちゅーい注意するひつよー必要があります。</p><p>・ユーザーアカウントをたにん他人にかす貸すことをきんし禁止する。</p><p>・みぶん身分しょーめー証明しょ書のかしだし貸し出しきんし禁止。</p><p>・りよー利用しゃ者のこーざ口座、ぎんこー銀行カード、つーちょー通帳、あんしょー暗証ばんごー番号などのじゅーよー重要なこじん個人ざいさん財産じょーほー情報をたいよ貸与、たいよ貸与、かいじ開示することをきんし禁止する。</p><p>・ユーザーはこきゃく顧客しきべつ識別のためにycoinプラットフォームとせっきょく積極てき的にきょーりょく協力すべきである。</p><p>・ycoinプラットフォームでとりひき取引をおこなう行うばあい場合、しはらい支払いかつどー活動にあんぜん安全でしんらい信頼せー性のたかい高いだい第さん三しゃ者きんゆー金融きかん機関をせんたく選択してしよー使用します。</p><p>&nbsp;</p><p>だい第xiiiじょー条:ふしん不審なこーどー行動のほーこく報告ycoinプラットフォームのユーザーが、プラットフォームじょー上のとりひき取引ちゅー中にアカウントがマネーロンダリングまたはテロしきん資金ちょーたつ調達かつどー活動にじゅーじ従事しているかのー可能せー性があることをはっけん発見したばあい場合、ユーザーはycoinプラットフォームにほーこく報告することができます。</p><p>だい第14じょー条:ガイドラインのかいしゃく解釈このガイドラインはycoinプラットフォームによってかいしゃく解釈されます。</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640649190, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (281, 23, 'jp', 'ほーてき法的せーめー声明。', 0, 0, 0, 0, '日-关于-法律声明', 0, '法的通知', '法的通知', '<p>第1じょー条aをふし付して</p><p>このウェブサイトのもくてき目的は、べーこく米国のかんれん関連ほーれー法令にいはん違反することなく、せかい世界ちゅー中のぼーだい膨大なかず数のデジタルしさん資産あいこー愛好か家とユーザーに、せんもん専門てき的であんぜん安全でしんらい信頼せー性のたかい高いデジタルしさん資産とりひき取引としさん資産かんり管理サービスをかのー可能なかぎり限りてーきょー提供することです。ただし、おきゃく客さま様のくに国またはちいき地域がデジタルしさん資産のとりひき取引をめーじ明示てき的にきんし禁止しているかんかつ管轄くいき区域にあるばあい場合、またはせーさい制裁たいしょー対象こく国のかんれん関連リストにふくま含まれているばあい場合は、ほん本ウェブサイトのもと下でのサービスのしよー使用をきんし禁止するものとします。</p><p>だい第2じょー条</p><p>このプラットフォームは、コンプライアンスにじゅんきょ準拠したあんぜん安全でしんらい信頼せー性のたかい高いデジタルしさん資産とりひき取引かんきょー環境をユーザーにてーきょー提供することをやくそく約束し、ユーザーがウェブサイトをしよー使用してマネーロンダリング、みつゆ密輸、しょーぎょー商業ぞーしゅーわい贈収賄、あくい悪意のあるしじょー市場そーさ操作およびそのた他のいほー違法とりひき取引かつどー活動またはいほー違法こーい行為にじゅーじ従事することをきんし禁止します。したがって、われわれ我々はユーザーのせーとー正当なけんり権利とりえき利益のほご保護をさいだい最大か化し、プラットフォームじたい自体のよい良いブランドのひょーばん評判をいじ維持するために、げんかく厳格なマネーロンダリングとテロたいさく対策プログラムをさくせー作成し、こーか効果てき的なセキュリティリスクかんり管理そち措置をとる取るためにさいぜん最善をつくし尽くしています。</p><p>だい第さんじょー三條ないかく内閣</p><p>そーさ捜査しりょー資料にたいおー対応するせーさん生産するときとのけんい権威にけんり権利をよーきゅー要求しこのサイトをしてー指定するユーザのかてー過程でそーさ捜査またはユーザ・アカウントにそち措置をとる取るなど、ぼっしゅー没収のとーけつ凍結やじょーと譲渡、このホームページのけんしょー検証にこーりょく効力やしんぎ真偽たあと後がハッキングされるしほー司法ぶんしょ文書3.项によりホームのけんい権威にけんり権利はんじ判事、たいおー対応するユーザデータをてーきょー提供するをほさ補佐するやく役や、それはきちんととっ取ってあります。オペたいおー対応をはこぶ運ぶサイトにはいかなる责にん任をひきうけ引き受けませんがひつよー必要のユーザプライバシーのこーかい公開は、こーざ口座のinoperabilityなどそんしつ損失ユーザにてーきょー提供します</p><p>だい大にっぽん日本てーこく帝国けんぽー憲法だい第4じょー条</p><p>ほん本ウェブサイトのサービスをりよー利用するユーザーは、デジタルしさん資産がいかなるせーふ政府やちゅーおー中央ぎんこー銀行によってもうらずけ裏付けられておらず、デジタルしさん資産のかかく価格はひじょー非常にふ不あんてー安定であり、デジタルしさん資産をほゆー保有またはしよー使用することはひじょー非常にきけん危険であることをとりひき取引まえ前ににんしき認識するひつよー必要があります。こーかん交換のけってー決定をするまえ前に、それがあなたのためにみぎ右であるかどうかさだめる定めるためにあなたのざいせー財政のいち位置のごーり合理てき的ないっけん一見をとる取るべきである。</p><p>だい第ご五じょー条。</p><p>このサイトユーザーの规さだめ定に违はんし反しどー同陈述书ほー法いはん違反、ちゅーごく中国れんごー連合このサイトサービス・プロバイダーとしてはかんぺき完璧するぎむ義務があるホームとサービスのルールでもこのサイトはほーりつ法律にいはん違反しアメリカがっしゅー合衆こく国だいかん大韓みんこく民国のどーき動機じじつ事実につつま包まれていましたがユーザーのこーい行為にたいし対して、いかなるれんたい連帯せきにん責任もおわ負わないものとします。</p><p>だい第6じょー条。</p><p>ほん本ウェブサイトになん何らかのほーほー方法でログインしたり、ちょくせつ直接またはかんせつ間接てき的にほん本ウェブサイトのサービスをしよー使用するひと人は、ほん本ウェブサイトのせーめー声明のせーやく制約をじはつ自発てき的にうけいれ受け入れたものとみなされます。</p><p>だい第7じょー条。</p><p>ほん本せーめー声明のたいしょー対象がい外となるじこー事項については、べーこく米国のかんれん関連ほーれー法令をごさんしょー参照ください。ほん本せーめー声明とアメリカがっしゅー合衆こく国のかんれん関連ほーれー法令とのあいだ間にむじゅん矛盾があるばあい場合には、アメリカがっしゅー合衆こく国のかんれん関連ほーれー法令がゆーせん優先するものとします。</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640649339, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (282, 23, 'en', 'Legal Notices', 0, 0, 0, 0, '英-关于-法律声明', 0, 'Legal Notices', 'Legal Notices', '<p><br/></p><p>1. All decisions related to the services provided by the company shall be approved by the user. The company shall not be responsible for the damage caused by the transaction. By accepting this agreement, user acknowledges that it has fully read and understood the possible risks associated with the implementation of trade in the financial markets and the risks of any form of investment activities available to users using the company&#39;s appropriate services.</p><p><br/></p><p>2. The user confirms that the risks associated with the transaction and execution of the trading application are acceptable in the system, taking into account the user&#39;s objectives and financial capabilities.</p><p><br/></p><p>3. Users acknowledge that transaction operations, real or virtual, and virtual currencies involve significant risks. Interest rates can fluctuate on any day. Due to the fluctuation of exchange rate, users may gain or lose the value of assets at any time. Any currency can be affected by large fluctuations in its value, or even become worthless. Cryptocurrency transactions have special risks and are not usually shared with official currencies or commodities or commodities on the market. Unlike most currencies backed by governments or other legal entities or commodities such as gold or silver, cryptocurrency is a unique currency backed by technology and trust. In a crisis, no central bank can take corrective measures to protect the value of cryptocurrency or issue more money.</p><p><br/></p><p>4. The user acknowledges and agrees that the company does not act as a financial consultant and does not provide investment consulting services, and any communication between users and the company can not be regarded as suggestions.</p><p><br/></p><p>5. Any unsupported cryptocurrency, token or by-product of hard fork, soft fork or any other type of abnormal network function, without an explicit acceptance agreement, will become the property of the company, and any and all rights, claims or causes of action of any kind are hereby waived by maintaining an account in the system customer.</p><p><br/></p><p>6. The user understands and acknowledges that, for various reasons, the user account and the balance in the account may be suspended and the user may not be able to access it. User agrees to treat company as harmless and waives any right, claim or cause of action in connection with any damage caused by such action.</p><p><br/></p><p>7. The user acknowledges and agrees to bear the risk of accessing and using&nbsp; LmaxGlobalex&nbsp; There may be additional risks which have not been disclosed in this agreement. Each user must carefully assess whether his financial status and risk tolerance are suitable for purchasing, selling or trading cryptocurrencies.</p><p><br/></p>', 0, 1635696000, 1638953581, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (283, 23, 'en', 'about us', 0, 0, 0, 0, '英-关于-关于我们', 0, 'about us', 'about us', '<p><br/></p><p>About&nbsp; &nbsp;YCoin</p><p><br/></p><p>YCoin is a technology commonweal alliance headquartered in Singapore. Hokiecoin brings together the world&#39;s outstanding blockchain technical talents and volunteers to participate in the research and development of blockchain technology. At present, it is mainly engaged in blockchain services and financial information services, aiming to provide a safe and reliable one-stop blockchain service platform for blockchain enthusiasts and investors in the market. Adopt a completely transparent financial system to publicize the development status and financial status, so as to ensure the rights and healthy development of the members of the organization.</p><p><br/></p>', 0, 1635652800, 1640193764, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (286, 23, 'kr', '우리에 대해', 0, 0, 0, 0, '韩-关于-法律声明', 0, '우리에 대해', '우리에 대해', '<p>제1조</p><p>이 웹사이트의 목적은 미국의 관련 법과 규정을 위반하지 않고 가능한 한 전 세계의 수많은 디지털 자산 애호가 및 사용자를 위해 전문적이고 안전하며 신뢰할 수 있는 디지털 자산 거래 및 자산 관리 서비스를 제공하는 것입니다.그러나 귀하의 국가 또는 지역이 디지털 자산의 거래를 명시적으로 금지하는 관할권에 있거나 허가된 관련 국가 목록에 포함된 경우, 귀하는 본 웹사이트에 따른 서비스의 사용을 금지해야 합니다.</p><p>제2조:</p><p>이 플랫폼은 사용자를 위해 준수하며 안전하며 신뢰할 수 있는 디지털 자산 거래 환경을 조성하는 데 최선을 다하고 있으며, 사용자가 웹사이트를 사용하여 자금 세탁, 밀수, 상업 뇌물 수수, 악의적인 시장 조작 및 기타 불법 거래 활동 또는 불법 활동에 관여하는 것을 금지합니다.따라서 엄격한 자금 세탁 방지 및 테러 방지 프로그램을 만들고 효과적인 보안 위험 통제 조치를 취하여 사용자의 합법적인 권리와 이익의 보호를 극대화하고 플랫폼 자체의 좋은 브랜드 명성을 유지하기 위해 최선을 다하고 있습니다.</p><p>제3조</p><p>해당 조사 문서를 제작할 때 조사 과정에서 사용자를 지정하거나 압수, 동결 또는 이송 등의 조치를 취하기 위해 사용자 계정에이 웹 사이트와 권한 요구 사항에 대한 권리를 가질 때,이 웹 사이트는 사법 문서의 유효성 및 진위 확인 후,플랫폼 판사의 요구 사항에 따라 해당 사용자 데이터를 제공하도록 돕거나, 해당 운영을 진행할 수 있도록 권한을 가질 권리를 가지며, 웹사이트는 사용자 개인정보 공개, 계정 비작동 및 사용자에게 야기된 기타 손실에 대해 어떠한 책임도 지지 않습니다.</p><p>제4조.</p><p>이 웹사이트의 서비스를 이용하는 사용자는 거래 전에 디지털 자산이 정부나 중앙은행의 지원을 받지 않고, 디지털 자산의 가격은 매우 변동성이 크며, 디지털 자산을 보유하거나 사용하는 것은 매우 위험하다는 것을 인지해야 합니다.트레이딩 결정을 내리기 전에 재무 상태를 합리적으로 살펴 자신에게 맞는지 판단해야 합니다.</p><p>기사 5.</p><p>본 성명 법률의 규정을 위반하여 본 웹 사이트 사용자는 통일 공화국을 위반한다, 서비스 제공자로서 본 웹 사이트는 플랫폼과 서비스의 규칙을 완벽화할 의무가 있지만, 본 사이트는 연합 동기와 사실의 공화국의 법률을 위반하지 않습니다,사용자의 행위에 대하여 어떠한 공동 및 여러 가지 책임도 부담하지 않습니다.</p><p>제6조.</p><p>어떤 방식으로든 본 웹사이트에 로그인하거나 본 웹사이트의 서비스를 직접 또는 간접적으로 사용하는 사람은 본 웹사이트 성명의 제약 조건을 자발적으로 수락하는 것으로 간주합니다.</p><p>제7조.</p><p>본 성명에 포함되지 않는 문제에 대해서는 미합중국의 관련 법률 및 규정을 참조하십시오.본 성명과 미합중국의 관련 법률 및 규정이 상충되는 경우, 미합중국의 관련 법률 및 규정이 우선합니다.</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640648884, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (287, 23, 'kr', '법적 고지', 0, 0, 0, 0, '韩-关于-关于我们', 0, '법적 고지', '법적 고지', '<p>YCoin 플랫폼 자금세탁방지 및 테러방지금융 사용자 가이드</p><p>&nbsp;</p><p>첫 번 째:자금세탁 활동으로 설정된 목적과 근거는 부패와 부패한 사회적 행위를 위한 먹이와 온상, 디지털 자산 거래의 발전에 심각한 피해를 초래하고, 사용자의 정당한 권리와 이익을 손상시키며, 디지털 자산 거래 플랫폼 안정적 운영의 기반을 파괴하며,자금 세탁 및 테러 자금 조달 활동을 방지하기 위해 YCoin은 디지털 자산 법률 및 거래 플랫폼의 운영의 위험을 증가 가이드라인은 YCoin 자금 세탁 방지 규칙, 고객 계약, 대규모 거래 관리 조치 및 회사의 기타 규정에 따라 작성됩니다.</p><p>이 지침은 YCoin 플랫폼에서 거래하는 모든 사용자에게 적용됩니다.사용자는 자금 세탁 방지 및 테러 방지 자금 조달과 관련하여 소재하는 국가 또는 지역의 법률에 따라, 그리고 소재하는 지역의 법률이 제공하는 범위 내에서 본 가이드의 규정을 따라야 합니다.사용자가 위치한 국가 또는 지역에 더 엄격한 요구 사항이 있는 경우 이러한 규정을 따라야 합니다.</p><p>제3조:돈세탁 방지 및 대테러 금융은이 코인 플랫폼을 통해 거래되는 범죄자들이 숨는 것을 방지하기 위해 지적하는 것으로, 마약 범죄, 지하 세계 재산 조직 범죄 및 테러 범죄, 밀수, 횡령 및 뇌물 범죄, 금융 사기 범죄,금융관리질서범죄와 자금세탁의 원천과 성질에 대한 불법소득 및 그 리익을 파괴하여 관련 법률과 이코인 자금세탁방지규정에 따라 관련 조치를 취한다.</p><p>제4조:이코인 자금세탁방지 관련 규정 (테러자금조달방지 포함, 이하 동일)에는 이코인 자금세탁방지 규칙, 사용자 계약의 자금세탁방지 부분, 대규모 거래 관리 조치 및 본 가이드라인이 포함됩니다.이 지침과 다른 규칙의 규정이 상충될 경우에는이 지침이 우선한다.</p><p>제5조:자금세탁방지 이코인 플랫폼의 기본 원칙 이코인 플랫폼은 다음 원칙에 따라 고객 리스크 모니터링을 수행한다:</p><p>포괄성 · 원칙.YCoin 플랫폼은 고객이 자금세탁에 연루될 수 있는 다양한 위험 요소를 고려하고, 모든 고객의 위험을 모니터링할 수 있는 합리적인 방법을 채택할 것입니다.</p><p>신중함의 원칙 · Principle of prudence.고객을 충분히 이해하는 기반 위에서 YCoin 플랫폼은 고객의 신원을 식별하고 고객의 위험을 신중하게 모니터링하는 능력을 향상시킬 것입니다.</p><p>연속성의 원리 (Principle of continuity)이코인 플랫폼은 고객의 리스크를 주시하며 실제 상황에 적절히 대응할 것입니다.</p><p>· 비밀보장 원칙.YCoin platform이 획득한 고객 신원 정보, 거래 정보 및 위험 수준 정보는 엄격히 기밀로 유지되며, 법률 및 규정에 의해 요구되지 않는 한 어떠한 기관이나 개인에게도 제공되지 않습니다.</p><p>위계적 관리 · 원칙.YCoin 플랫폼은 고객의 위험 수준에 따라 고객의 기본 정보를 주기적으로 감사해야 합니다.위험수준이 높은 고객에 대한 감사는 위험수준이 낮은 고객에 대한 감사보다 엄격해야 한다.</p><p>제6조 개별 사용자 문서 제출 YCoin 개별 사용자는 YCoin 자금세탁방지 규정에 따라 다음과 같은 정보와 데이터를 제출해야 합니다:</p><p>개인 이름 (Personal name;</p><p>신분증 · 신분증 또는 여권 사본;</p><p>· 요청시 YCoin에서 제공해야 하는 기타 정보 또는 문서.</p><p>제7조 기관 사용자를 위한 서류 제출 YCoin 기관 사용자는 자금세탁방지에 관한 YCoin 관련 규정에 따라 다음과 같은 정보와 자료를 제출해야 합니다:</p><p>· 회사명;</p><p>회사의 등기 · 사무소 주소;</p><p>· 법정대리인;</p><p>다만, 회사의 법정대표자의 거주지;</p><p>· 회사 영업 허가증;</p><p>· 회사의 법정대리인의 신분증 또는 여권 사본;</p><p>· 요청시 YCoin에서 제공해야 하는 기타 정보 또는 문서.</p><p>제8조:사용자 문서 검토 YCoin 플랫폼은 YCoin 자금세탁방지 규정에 규정한 고객 식별 시스템에 따라 고객이 제출한 관련 정보를 확인하고 기록합니다.YCoin 플랫폼은 고객이 제출한 정보에 대해 의심이 있는 경우 관련 관할 기관 또는 부서와 함께 이를 확인할 권리가 있습니다.</p><p>제9조:저위험 사용자 모니터링 YCoin 플랫폼은 YCoin의 자금 세탁 방지 규정의 특정 요구 사항에 따라 저위험 사용자를 테스트합니다.YCoin 플랫폼은 저위험 사용자를 분류할 권리를 보유합니다.</p><p>제11조:사용자 파일의 저장 YCoin 플랫폼은 법에 따라 일정기간 동안 고객 신원 정보 및 거래 정보를 저장하기 위해 필요한 조치를 취합니다.국제 공통 규칙에 따르면 사용자 신원 정보와 고객 거래 정보는 비즈니스 관계 종료 후 최소 5년간 보관해야 합니다.</p><p>YCoin 사용자는 다음 사항에 유의해야 합니다:</p><p>또한, 사용자의 계정을 타인에게 대여하는 것은 금지되어 있습니다;</p><p>또한 사용자의 신분증명서를 대여하거나 빌려주는 것은 금지된다;</p><p>또한 사용자의 계좌, 은행카드, 통장, 비밀번호 및 기타 중요한 개인재산정보를 임대, 대여하거나 공개하는것을 금지한다;</p><p>또한 사용자는 고객 식별을 위해 YCoin platform에 적극적으로 협력해야 합니다;</p><p>또한 YCoin 플랫폼에서 거래를 수행할 때 결제 활동을 위해 안전하고 신뢰할 수 있는 제3의 금융기관을 선택하여 사용합니다.</p><p>제 xiII 조:의심스러운 행동 보고 만약 이코인 플랫폼 사용자가 플랫폼에서의 거래 중 어떤 계정이 자금 세탁 또는 테러 자금 조달 활동에 관여할 수 있음을 발견하면, 사용자는 이코인 플랫폼에 신고할 수 있다.</p><p>제14조:지침의 해석 본 지침은 YCoin Platform에서 해석합니다.</p><p>&nbsp;</p><p>&nbsp;</p><p><br/></p>', 0, 1635652800, 1640648839, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (288, 23, 'hk', '關於我們', 0, 0, 0, 0, '繁体-关于-关于我们', 0, '關於我們', '關於我們', '<p>第一條&nbsp;</p><p>本網站的宗旨是在不違反美利堅共和國相關法律法規的前提下，盡可能地為全球廣大數字資產愛好者及用戶提供專業、安全、可信賴的數字資產交易及資產管理服務。但您所在國家或地區屬於監管明確禁止數字資產交易的法域或屬於被列入相關受制裁國家名單的，您應禁止使用本網站項下的服務。</p><p>第二條&nbsp;</p><p>本平台致力於為用戶創建一個合規、安全、可靠的數字資產交易環境，禁止用戶使用本網站從事洗錢、走私、商業賄賂、惡意操縱市場等一切非法交易活動或違法行為。為此我們盡最大努力製定嚴格的反洗錢反恐怖方案及採取有效的安全風險控制措施，以最大限度地保障用戶的合法權益，並使平台自身維持著一個良好的品牌聲譽。</p><p>第三條&nbsp;</p><p>當有權機關出示相應的調查文件要求本網站配合對指定用戶進行調查時， 或對用戶賬戶採取查封、凍結或者劃轉等措施時，本網站將在核查司法文件的有效性和真實性後，按照經平台判定的有權機關的要求協助提供相應的用戶數據，或進行相應的操作，因此造成的用戶隱私洩露、賬戶不能操作及由此給用戶所造成的其他損失等，本網站不承擔任何責任。</p><p>第四條&nbsp;</p><p>凡使用本網站服務的用戶，在交易前均應知悉：數字資產不以任何政府或中央銀行為後盾支持，且數字資產價格波動大，持有或使用數字資產具有較高的風險。在作出交易決策前，您應理性審慎自身的財務狀況以判斷是否適合您。</p><p>第五條</p><p>本網站使用者因為違反本聲明的規定而觸犯美利堅共和國相關法律的，本網站作為服務的提供方，有義務對平台的規則及服務進行完善， 但本站並無觸犯美利堅共和國相關法律的動機和事實，對使用者的行為不承擔任何連帶責任。</p><p>第六條</p><p>凡以任何方式登錄本網站或直接、間接使用本網站服務者，視為自願接受本網站聲明的約束。</p><p>第七條</p><p>本聲明未涉及的問題參見美利堅共和國有關法律法規，當本聲明與美利堅共和國相關法律法規衝突時，以美利堅共和國相關法律法規為準。</p><p><br/></p>', 0, 1635696000, 1638953756, '/images/zwtp.png', '/images/zwtp.png', 0);
INSERT INTO `news` VALUES (289, 23, 'hk', '法律聲明', 0, 0, 0, 0, '繁体-关于-法律声明', 0, '法律聲明', '法律聲明', '<p>《YCoin平台反洗錢和反恐怖融資用戶指引》</p><p>&nbsp;</p><p><br/></p><p>第一條：制定的目的和依據 鑑於洗錢活動將嚴重危害數字資產交易的發展，助長和滋生腐敗、敗壞社會風氣，損害用戶的正當權益，破壞數字資產交易平台穩健經營的基礎，加大數字資產交易平台的法律和運營風險，YCoin 為預防洗錢和恐怖融資活動，全面履行反洗錢和反恐融資法律的相關規定，根據《YCoin 反洗錢規則》、《客戶協議》、《大額交易管理辦法》等公司規定，制定本指引。</p><p><br/></p><p>第二條：適用範圍 本指引適用於在 YCoin 平台（以下簡稱“YCoin平台”）交易的所有用戶。用戶應當在遵循其所在地國家或地區反洗錢和反恐融資方面的法律規定，在用戶所在地區法律規定的範圍內，執行本指引之規定。用戶所在國家或者地區有更嚴格要求的，遵守其規定。</p><p><br/></p><p>第三條：反洗錢和反恐怖融資 是指為了防範不法分子通過YCoin平台進行交易從而掩飾、隱瞞毒品犯罪、黑社會性質的組織犯罪、恐怖活動犯罪、走私犯罪、貪污賄賂犯罪、金融詐騙犯罪、破壞金融管理秩序犯罪等違法所得及其收益的來源和性質的洗錢活動，依照相關法律和 IDEX 反洗錢相關規定採取相關措施的行為。</p><p><br/></p><p>第四條：YCoin 反洗錢相關規定 YCoin的反洗錢（包括反恐怖融資，下同）相關規則包括《 YCoin 反洗錢規則》、《用戶協議》中反洗錢的部分、《大額交易管理辦法》與本指引。若本指引中規定的內容與其它規則相衝突，則本指引優先適用。</p><p><br/></p><p>第五條：YCoin平台反洗錢基本原則 YCoin平台按照以下原則開展客戶風險監控工作：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;全面性原則。 YCoin平台會綜合考慮客戶可能涉嫌洗錢的各類風險因素，採取合理方式對所有客戶進行風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;審慎性原則。 YCoin平台會在充分了解客戶的基礎上，提高對客戶身份的識別能力，審慎進行客戶風險監控。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;持續性原則。 YCoin平台會對客戶風險進行持續關注，根據實際情況適做出應對。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;保密性原則。 YCoin平台所掌握的客戶身份信息、交易信息和風險等級信息等予以嚴格保密，非依法律規定和監管要求，不會向任何單位和個人提供。</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;分級管理原則。 YCoin平台根據客戶的風險等級，定期審核所保存的客戶基本信息，對風險等級較高客戶的審核應當嚴於對風險等級較低客戶的審核。</p><p><br/></p><p>第六條：個人用戶文件之提交YCoin個人用戶應當依據YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;個人姓名；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第七條：機構用戶文件之提交 YCoin機構用戶應當依據 YCoin 反洗錢相關規定提交以下信息和資料：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司名稱；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司註冊辦公地址；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人住所地；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司營業執照；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;公司法定代表人身份證或護照複印件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;其它應YCoin要求應當提供之信息或文件。</p><p><br/></p><p>第八條：用戶文件之審查 YCoin平台會依據 YCoin 反洗錢相關規定中的客戶識別制度對客戶所提交的相關信息進行核實和記錄，若YCoin平台對於客戶所提交的資料有疑問時，有權向相關主管機構或部門進行核實。</p><p><br/></p><p>第九條：低風險用戶之監測 YCoin平台會根據 YCoin 反洗錢規定的具體要求對低風險用戶進行檢測，YCoin平台保留對低風險用戶進行調級的權利。</p><p><br/></p><p>第十條：高風險用戶之監測 YCoin平台對於高風險類別的客戶，會於每半年進行一次審核，更新客戶身份基本信息並了解其資金來源、資金用途、經濟狀況或者經營狀況等信息。</p><p><br/></p><p>第十一條：用戶文件之保存 YCoin平台會依法採取必要措施將客戶身份資料和交易信息保存一定期限。參照國際通行規則，用戶身份資料自業務關係結束後，客戶交易信息自交易結束後，應至少保存五年。</p><p><br/></p><p>第十二條：用戶之注意 YCoin用戶應當注意以下事項：</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止將用戶本人的賬號出借給他人使用；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借用戶本人身份證件；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;禁止出租、出借、透露用戶本人的賬戶、銀行卡、存摺、密碼等重要個人財產信息；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;用戶應當主動配合YCoin平台進行客戶身份識別；</p><p><br/></p><p>·&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;在YCoin平台進行交易時，選擇並使用安全可靠的第三方金融機構進行支付活動。</p><p><br/></p><p>第十三條：可疑行為之報告 若YCoin平台用戶在平台交易時發現任何賬戶可能從事洗錢或恐怖融資活動，用戶可以向OTC平台進行報告。</p><p><br/></p><p>第十四條：指引之解釋 本指引由YCoin平台進行解釋。</p><p><br/></p><p>第十五條：生效期 本指引自發布之日起實施。</p><p><br/></p>', 0, 1635652800, 1640194328, '/images/zwtp.png', '/images/zwtp.png', 0);

-- ----------------------------
-- Table structure for news_category
-- ----------------------------
DROP TABLE IF EXISTS `news_category`;
CREATE TABLE `news_category`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `sorts` int(11) NOT NULL DEFAULT 0,
  `is_show` tinyint(4) NOT NULL DEFAULT 0,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `update_time` int(11) NOT NULL DEFAULT 0,
  `site_id` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '新闻栏目表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news_category
-- ----------------------------
INSERT INTO `news_category` VALUES (5, 'PC和wap-首页banner', 0, 1, 1542691316, 1636704315, 1);
INSERT INTO `news_category` VALUES (19, 'PC首页底部-条款说明', 0, 1, 1552047211, 1636704116, 0);
INSERT INTO `news_category` VALUES (23, 'PC首页底部-关于', 0, 1, 1567492228, 1636703950, 0);
INSERT INTO `news_category` VALUES (30, 'PC首页底部-用户支持', 0, 1, 1596542943, 1636703933, 0);
INSERT INTO `news_category` VALUES (31, 'pc和wap端注册页面隐私协议', 0, 1, 1636704761, 1636704761, 0);

-- ----------------------------
-- Table structure for prize_pool
-- ----------------------------
DROP TABLE IF EXISTS `prize_pool`;
CREATE TABLE `prize_pool`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `scene` int(11) NOT NULL DEFAULT 0 COMMENT '奖励场景',
  `reward_type` tinyint(4) NOT NULL DEFAULT 0 COMMENT '奖励类型:0.糖果,1.数字货币',
  `reward_currency` int(11) NOT NULL DEFAULT 0 COMMENT '奖励币种,不是数字货币传0',
  `currency_type` int(11) NOT NULL DEFAULT 0 COMMENT '货币类型:1.法币,2.币币交易,3.合约交易',
  `reward_qty` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '奖励数量',
  `from_user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '触发用户',
  `to_user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '受奖励用户',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '状态:[0.未领取,1.已领取,2.已过期]',
  `sign` int(11) NOT NULL DEFAULT 0 COMMENT '扩展标识,与奖励类型配合使用,用于区分具体的奖励,非必填项',
  `extra_data` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '附加数据',
  `memo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '备注',
  `create_time` int(11) NULL DEFAULT NULL COMMENT '奖励时间',
  `expire_time` int(11) NULL DEFAULT NULL COMMENT '过期时间',
  `receive_time` int(11) NULL DEFAULT NULL COMMENT '领取时间',
  `error_info` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '错误信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '奖金池' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of prize_pool
-- ----------------------------

-- ----------------------------
-- Table structure for robot
-- ----------------------------
DROP TABLE IF EXISTS `robot`;
CREATE TABLE `robot`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `legal_id` int(11) NOT NULL DEFAULT 0,
  `buy_user_id` int(11) NOT NULL DEFAULT 0,
  `sell_user_id` int(11) NOT NULL DEFAULT 0,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `second` int(11) NOT NULL DEFAULT 0,
  `sell` int(11) NOT NULL DEFAULT 0,
  `buy` int(11) NOT NULL DEFAULT 0,
  `number_max` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `number_min` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `float_number_down` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `float_number_up` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '机器人表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of robot
-- ----------------------------
INSERT INTO `robot` VALUES (1, 1, 3, 1085505, 1085504, 1595609477, 1, 10, 1, 1, 0.10000, 0.01000, 5.00000, 15.00000);
INSERT INTO `robot` VALUES (2, 2, 3, 1085538, 1085537, 1595615160, 1, 5, 1, 1, 100.00000, 0.10000, 1.00000, 10.00000);
INSERT INTO `robot` VALUES (3, 33, 3, 1085515, 1085516, 1595616146, 1, 10, 1, 1, 100.00000, 1.00000, 1.00000, 10.00000);
INSERT INTO `robot` VALUES (4, 23, 3, 100004, 100003, 1609558559, 1, 1, 1, 1, 100.00000, 1.00000, 1.00000, 10.00000);
INSERT INTO `robot` VALUES (5, 3, 3, 1085505, 1085505, 1610798339, 1, 1, 1, 1, 1.00000, 1.00000, 1.00000, 1.00000);

-- ----------------------------
-- Table structure for robot_exchange
-- ----------------------------
DROP TABLE IF EXISTS `robot_exchange`;
CREATE TABLE `robot_exchange`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `legal_id` int(11) NOT NULL DEFAULT 0,
  `buy_user_id` int(11) NOT NULL DEFAULT 0,
  `sell_user_id` int(11) NOT NULL DEFAULT 0,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `second` int(11) NOT NULL DEFAULT 0,
  `sell` int(11) NOT NULL DEFAULT 0,
  `buy` int(11) NOT NULL DEFAULT 0,
  `currency_ids` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `max` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `min` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `mult` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '机器人交易' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of robot_exchange
-- ----------------------------
INSERT INTO `robot_exchange` VALUES (4, 0, 3, 0, 0, 1627457222, 0, 3, 1, 1, '1,2,5,6,8,10,11,12,13,15,16,17,30', 0.10000, 0.10000, '0');

-- ----------------------------
-- Table structure for robot_plan
-- ----------------------------
DROP TABLE IF EXISTS `robot_plan`;
CREATE TABLE `robot_plan`  (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `itime` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '生效时间',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `base` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '基础比种',
  `target` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '引用币种',
  `float_down` decimal(10, 6) NULL DEFAULT NULL COMMENT '浮动上限',
  `float_up` decimal(10, 6) NULL DEFAULT NULL COMMENT '浮动下限',
  `max_price` decimal(10, 6) NULL DEFAULT NULL COMMENT '最高价',
  `min_price` decimal(10, 6) NULL DEFAULT NULL COMMENT '最低价',
  `rid` int(10) NULL DEFAULT NULL COMMENT '机器人ID',
  `etime` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '结束时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 266 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '机器人计划表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of robot_plan
-- ----------------------------
INSERT INTO `robot_plan` VALUES (257, 1624088820, '没有描述', '', '', 0.000000, 2.690000, 0.000000, 0.000000, 2, 1626624000);

-- ----------------------------
-- Table structure for seller
-- ----------------------------
DROP TABLE IF EXISTS `seller`;
CREATE TABLE `seller`  (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `seller_balance` decimal(20, 5) NULL DEFAULT 0.00000,
  `lock_seller_balance` decimal(20, 5) NULL DEFAULT 0.00000,
  `wechat_nickname` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `wechat_account` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `ali_nickname` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `ali_account` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `bank_id` int(11) NULL DEFAULT 0,
  `bank_account` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `bank_address` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `create_time` int(11) NOT NULL DEFAULT 0,
  `currency_id` int(11) NOT NULL DEFAULT 0,
  `mobile` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `alipay_qr_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `wechat_qr_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `status` int(2) NOT NULL DEFAULT 0 COMMENT '审核状态0：未通过  1：通过',
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of seller
-- ----------------------------
INSERT INTO `seller` VALUES (0, 1, '商家1', 0.00000, 0.00000, '', '', 'dasdfas', '', 0, '8888888888888888888888', '', 1654157520, 23, '123123123', '', '', 1);

-- ----------------------------
-- Table structure for settings
-- ----------------------------
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `key` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `value` varchar(1000) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `notes` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `key`(`key`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 148 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of settings
-- ----------------------------
INSERT INTO `settings` VALUES (1, 'version', '1.0', '版本号');
INSERT INTO `settings` VALUES (2, 'chain_option', 'a:13:{s:16:\"calculate_switch\";s:1:\"1\";s:21:\"convertPowerpackRatio\";s:3:\"100\";s:19:\"reward_initial_time\";s:10:\"2018-08-18\";s:11:\"trade_limit\";s:6:\"a:0:{}\";s:20:\"calculate_off_prompt\";s:64:\"收益暂未开始，预计2018年8月18日上线，敬请关注\";s:22:\"powerpack_static_ratio\";s:373:\"a:5:{i:0;a:3:{s:3:\"min\";s:1:\"1\";s:3:\"max\";s:2:\"11\";s:5:\"ratio\";s:3:\"0.1\";}i:1;a:3:{s:3:\"min\";s:2:\"11\";s:3:\"max\";s:3:\"101\";s:5:\"ratio\";s:3:\"0.2\";}i:2;a:3:{s:3:\"min\";s:3:\"101\";s:3:\"max\";s:4:\"1001\";s:5:\"ratio\";s:3:\"0.3\";}i:3;a:3:{s:3:\"min\";s:4:\"1001\";s:3:\"max\";s:5:\"10001\";s:5:\"ratio\";s:4:\"0.35\";}i:4;a:3:{s:3:\"min\";s:5:\"10001\";s:3:\"max\";s:6:\"100001\";s:5:\"ratio\";s:4:\"0.38\";}}\";s:16:\"hold_reawrd_send\";s:1:\"1\";s:17:\"share_reawrd_send\";s:1:\"0\";s:16:\"team_reawrd_send\";s:1:\"0\";s:21:\"prizepool_expire_time\";s:2:\"48\";s:13:\"decline_ratio\";s:2:\"50\";s:22:\"decline_compensate_day\";s:3:\"100\";s:24:\"compensation_reawrd_send\";s:1:\"1\";}', '');
INSERT INTO `settings` VALUES (3, 'ExRate', '1', 'PB汇率');
INSERT INTO `settings` VALUES (4, 'change_rate', '10', '交易手续费');
INSERT INTO `settings` VALUES (5, 'USDTRate', '6.37', 'USDT汇率');
INSERT INTO `settings` VALUES (6, 'overnight_fee', '25', '过夜费');
INSERT INTO `settings` VALUES (7, 'give_virtual_account', '0', '赠送虚拟账户');
INSERT INTO `settings` VALUES (8, 'lever_position', '100', '头寸');
INSERT INTO `settings` VALUES (9, 'point_number', '0', '点差');
INSERT INTO `settings` VALUES (10, 'lever_fee', '0', '杠杆手续费');
INSERT INTO `settings` VALUES (11, 'phpMailer_username', 'txme@gmail.com', '');
INSERT INTO `settings` VALUES (12, 'phpMailer_password', 'sgdbpuddzonqzagw', '');
INSERT INTO `settings` VALUES (13, 'phpMailer_port', '465', '');
INSERT INTO `settings` VALUES (14, 'phpMailer_host', 'smtp.gmail.com', '');
INSERT INTO `settings` VALUES (15, 'smsBao_username', 'yanghe155', '');
INSERT INTO `settings` VALUES (16, 'password', 'yanghe1554', '');
INSERT INTO `settings` VALUES (17, 'currency_1', '1', '');
INSERT INTO `settings` VALUES (18, 'currency_2', '1', '');
INSERT INTO `settings` VALUES (19, 'currency_3', '1', '');
INSERT INTO `settings` VALUES (20, 'currency_4', '1', '');
INSERT INTO `settings` VALUES (21, 'lever_share_num', '10', '杠杆每手数量');
INSERT INTO `settings` VALUES (22, 'currency_15', '1', '');
INSERT INTO `settings` VALUES (23, 'lever_burst_hazard_rate', '5', '');
INSERT INTO `settings` VALUES (24, 'dojie', '0', '');
INSERT INTO `settings` VALUES (25, 'user_set_stopprice', '1', '允许用户设置止盈止亏价');
INSERT INTO `settings` VALUES (26, 'open_lever_entrust', '1', '打开合约交易委托功能');
INSERT INTO `settings` VALUES (27, 'is_open_CTbi', '1', '');
INSERT INTO `settings` VALUES (28, 'candy_tousdt', '0', '糖果兑换usdt比例');
INSERT INTO `settings` VALUES (29, 'lever_fee_reward_ratio', '8,2,5', '合约交易每级手续费结算比例');
INSERT INTO `settings` VALUES (30, 'profit_loss_release', '0', '历史盈亏释放比例');
INSERT INTO `settings` VALUES (31, 'lever_fee_need_trades', '1,2,3', '');
INSERT INTO `settings` VALUES (32, 'real_name_candy', '0', '实名认证奖励糖果数量');
INSERT INTO `settings` VALUES (33, 'zhitui2_number', '3', '');
INSERT INTO `settings` VALUES (34, 'zhitui2_candy', '0', '');
INSERT INTO `settings` VALUES (35, 'zhitui3_number', '5', '');
INSERT INTO `settings` VALUES (36, 'zhitui3_real_teamnumber', '15', '');
INSERT INTO `settings` VALUES (37, 'zhitui3_top_upnumber', '100', '');
INSERT INTO `settings` VALUES (38, 'zhitui3_candy', '0', '');
INSERT INTO `settings` VALUES (39, 'zhitui4_number', '10', '');
INSERT INTO `settings` VALUES (40, 'zhitui4_real_teamnumber', '50', '');
INSERT INTO `settings` VALUES (41, 'zhitui4_top_upnumber', '1000', '');
INSERT INTO `settings` VALUES (42, 'zhitui4_candy', '0', '');
INSERT INTO `settings` VALUES (43, 'zhitui5_number', '30', '');
INSERT INTO `settings` VALUES (44, 'zhitui5_real_teamnumber', '100', '');
INSERT INTO `settings` VALUES (45, 'zhitui5_top_upnumber', '10000', '');
INSERT INTO `settings` VALUES (46, 'zhitui5_candy', '0', '');
INSERT INTO `settings` VALUES (47, 'zhitui6_number', '50', '');
INSERT INTO `settings` VALUES (48, 'zhitui6_real_teamnumber', '200', '');
INSERT INTO `settings` VALUES (49, 'zhitui6_top_upnumber', '100000', '');
INSERT INTO `settings` VALUES (50, 'zhitui6_candy', '0', '');
INSERT INTO `settings` VALUES (51, 'lever_fee_options', 'a:3:{i:0;a:3:{s:10:\"generation\";s:1:\"1\";s:12:\"reward_ratio\";s:1:\"0\";s:15:\"need_has_trades\";s:1:\"0\";}i:1;a:3:{s:10:\"generation\";s:1:\"2\";s:12:\"reward_ratio\";s:1:\"0\";s:15:\"need_has_trades\";s:1:\"0\";}i:2;a:3:{s:10:\"generation\";s:1:\"3\";s:12:\"reward_ratio\";s:1:\"0\";s:15:\"need_has_trades\";s:1:\"0\";}}', '合约交易手续费结算设置');
INSERT INTO `settings` VALUES (52, 'atelier_reward_day_limit', '1000', '工作室每日奖励上限');
INSERT INTO `settings` VALUES (53, 'atelier_reward_day_must_trade', '1', '工作室每日最低交易量');
INSERT INTO `settings` VALUES (54, 'atelier_reward_ratio', '0', '奖励比例(百分比)');
INSERT INTO `settings` VALUES (55, 'upgrade_atelier_must_has_son', '5000', '升级工作室最小直推实名人数');
INSERT INTO `settings` VALUES (56, 'upgrade_atelier_must_team_son', '20000', '升级工作室团队人数');
INSERT INTO `settings` VALUES (57, 'upgrade_atelier_must_team_recharge', '1000000', '升级工作室团队充值业绩');
INSERT INTO `settings` VALUES (58, 'sms_signature', '【Tebiglobal】', '');
INSERT INTO `settings` VALUES (59, 'transfer_candy_rate', '1', '通证转账收取卖家手续费百分比');
INSERT INTO `settings` VALUES (60, 'is_open_transfer_candy', '0', '是否开启通证转账功能1：开启  0：关闭');
INSERT INTO `settings` VALUES (61, 'transfer_candy_min', '2', '通证转账最小值');
INSERT INTO `settings` VALUES (62, 'transfer_candy_max', '100', '通证转账最大值');
INSERT INTO `settings` VALUES (63, 'tobe_seller_lockusdt', '3000', '成为商家锁定usdt值');
INSERT INTO `settings` VALUES (64, 'currency_to_usdt_fee', '10', '资产兑换手续费百分比');
INSERT INTO `settings` VALUES (65, 'userLegalDealCancel', '3', 'c2c一天最大取消次数');
INSERT INTO `settings` VALUES (66, 'userLegalDealCancel_time', '30', 'c2c待付款时间分钟数');
INSERT INTO `settings` VALUES (67, 'risk_min_value', '100', '风控影响的最小金额');
INSERT INTO `settings` VALUES (68, 'currency_to_usdt_bmb', '1', 'usdt兑换BMB');
INSERT INTO `settings` VALUES (69, 'currency_to_usdt_bmb_fee', '1', 'usdt兑换BMB手续费');
INSERT INTO `settings` VALUES (70, 'currency_to_bmb_usdt_fee', '1', '');
INSERT INTO `settings` VALUES (71, 'currency_to_bmb_usdt', '1', '');
INSERT INTO `settings` VALUES (72, 'use_chain_api', '1', '提币时使用链上接口');
INSERT INTO `settings` VALUES (73, 'risk_mode', '1', '0.无,1.点控，2.群控，3.金额，4.单控，5.概率');
INSERT INTO `settings` VALUES (74, 'risk_group_result', '-1', '-1.亏损,0.无,1.盈利');
INSERT INTO `settings` VALUES (75, 'risk_end_ago_min', '5', '受风控影响最小秒数');
INSERT INTO `settings` VALUES (76, 'risk_end_ago_max', '5', '受风控影响最大秒数');
INSERT INTO `settings` VALUES (77, 'risk_profit_probability', '58', '概率控盈利概率');
INSERT INTO `settings` VALUES (78, 'risk_money_profit_probability', '10-30:0|500-1000:0', '按金额进行概率控制');
INSERT INTO `settings` VALUES (79, 'risk_probability_switch', '1', '');
INSERT INTO `settings` VALUES (80, 'insurance_start', '00:00', '受保时间开始');
INSERT INTO `settings` VALUES (81, 'insurance_end', '00:00', '受保时间结束');
INSERT INTO `settings` VALUES (82, 'insurance_money_rate', '1', '持险生币比例');
INSERT INTO `settings` VALUES (83, 'insurance_money_rate_', '1', '');
INSERT INTO `settings` VALUES (84, 'currency_9', '0', '');
INSERT INTO `settings` VALUES (85, 'currency_10', '0', '');
INSERT INTO `settings` VALUES (86, 'currency_11', '1', '');
INSERT INTO `settings` VALUES (87, 'submail_appid', 'yayr6ueu', '');
INSERT INTO `settings` VALUES (88, 'submail_appkay', '8986f17df2e35772bf754db7ff3d69d6', '');
INSERT INTO `settings` VALUES (89, 'submail_template', 'XXXX', '');
INSERT INTO `settings` VALUES (90, 'submail_overseas_appid', '', '');
INSERT INTO `settings` VALUES (91, 'submail_overseas_appkey', '', '');
INSERT INTO `settings` VALUES (92, 'submail_overseas_template', '', '');
INSERT INTO `settings` VALUES (93, 'submail_appkey', '5KiiiMWM', '');
INSERT INTO `settings` VALUES (94, 'submail_from_name', 'CoinShares', '');
INSERT INTO `settings` VALUES (95, 'currency_8', '0', '');
INSERT INTO `settings` VALUES (96, 'currency_6', '0', '');
INSERT INTO `settings` VALUES (97, 'currency_5', '1', '');
INSERT INTO `settings` VALUES (98, 'JOIN_BOSS_COST', '30', 'boss 入会费');
INSERT INTO `settings` VALUES (99, 'CANCEL_DEPOSIT_ORDER_COST', '20', '毁约费。 百分比');
INSERT INTO `settings` VALUES (100, 'BOSS_FEE_REWARD_RATE_1', '15', '第一代反佣比例');
INSERT INTO `settings` VALUES (101, 'BOSS_FEE_REWARD_RATE_2', '5', '第二代反佣比例');
INSERT INTO `settings` VALUES (102, 'BOSS_FEE_REWARD_RATE_3', '5', '第三代反佣比例');
INSERT INTO `settings` VALUES (103, 'BOSS_FEE_REWARD_RATE_4', '5', '第四代反佣比例');
INSERT INTO `settings` VALUES (104, 'BOSS_FEE_REWARD_RATE_5', '5', '第五代反佣比例');
INSERT INTO `settings` VALUES (105, 'BOSS_FEE_REWARD_RATE_6', '5', '第六代反佣比例');
INSERT INTO `settings` VALUES (106, 'BOSS_FEE_REWARD_RATE_7', '5', '第七代反佣比例');
INSERT INTO `settings` VALUES (107, 'BOSS_FEE_REWARD_RATE_8', '5', '第八代反佣比例');
INSERT INTO `settings` VALUES (108, 'BOSS_FEE_REWARD_RATE_9', '5', '第九代反佣比例');
INSERT INTO `settings` VALUES (109, 'BOSS_FEE_REWARD_RATE_10', '5', '第十代反佣比例');
INSERT INTO `settings` VALUES (110, 'LH_DEPOSIT_LEVEL_M1', '100', 'M1等级存币要求');
INSERT INTO `settings` VALUES (111, 'LH_DEPOSIT_LEVEL_M2', '1000', 'M2等级存币要求');
INSERT INTO `settings` VALUES (112, 'LH_DEPOSIT_LEVEL_M3', '4999', 'M3等级存币要求');
INSERT INTO `settings` VALUES (113, 'LH_DEPOSIT_LEVEL_M4', '9999', 'M4等级存币要求');
INSERT INTO `settings` VALUES (114, 'currency_13', '1', '');
INSERT INTO `settings` VALUES (115, 'DfRate', '1.511', '');
INSERT INTO `settings` VALUES (116, 'COIN_TRADE_FEE', '0.0002', '');
INSERT INTO `settings` VALUES (117, 'register_validate_code', '0', '');
INSERT INTO `settings` VALUES (118, 'invite_code_must', '0', '');
INSERT INTO `settings` VALUES (119, 'mail_type', '0', '');
INSERT INTO `settings` VALUES (120, 'phpMailer_from_name', 'Laravel', '');
INSERT INTO `settings` VALUES (121, 'phpmailer_secure', 'ssl', '');
INSERT INTO `settings` VALUES (122, 'registered_jump', '', '');
INSERT INTO `settings` VALUES (123, 'uid_begin_value', '0', '');
INSERT INTO `settings` VALUES (124, 'agent_max_level', '4', '');
INSERT INTO `settings` VALUES (125, 'currency_28', '1', '');
INSERT INTO `settings` VALUES (126, 'SHHmoney', '0.01', '');
INSERT INTO `settings` VALUES (127, 'SHHnum', '8000', '');
INSERT INTO `settings` VALUES (128, 'SHHzf', '1.32', '');
INSERT INTO `settings` VALUES (129, 'USDT_TO_RMB', '7.1', '');
INSERT INTO `settings` VALUES (130, 'BANK_NAME', 'ธนาคาร กสิกรไทย', '银行名称');
INSERT INTO `settings` VALUES (131, 'BANK_USERNAME', 'ชื่อบัญชี วนิดา พรมยาลี', '开户姓名');
INSERT INTO `settings` VALUES (132, 'BANK_CODE', '096-3-62551-0', '银行卡号');
INSERT INTO `settings` VALUES (133, 'currency_{id}', '1', '');
INSERT INTO `settings` VALUES (134, 'currency_33', '1', '');
INSERT INTO `settings` VALUES (135, 'currency_29', '1', '');
INSERT INTO `settings` VALUES (136, 'currency_27', '1', '');
INSERT INTO `settings` VALUES (137, 'customer_url', 'https://direct.lc.chat/13353816/', '客服链接');
INSERT INTO `settings` VALUES (138, 'title_Name', 'YCoin', '');
INSERT INTO `settings` VALUES (139, 'file', '', '');
INSERT INTO `settings` VALUES (140, 'cover', 'https://jys.usdts.cloud/upload/1652816349876281.png', 'logo');
INSERT INTO `settings` VALUES (141, 'share_url', 'http://localhost:8080/h5/#/pages/user/login/register', '');
INSERT INTO `settings` VALUES (142, 'partner_ratio_lv1', '5', '');
INSERT INTO `settings` VALUES (143, 'partner_ratio_lv2', '4', '');
INSERT INTO `settings` VALUES (144, 'partner_ratio_lv3', '3', '');
INSERT INTO `settings` VALUES (145, 'kefu_url', 'https://direct.lc.chat/13353816/', '');
INSERT INTO `settings` VALUES (146, 'currency_34', '1', '');
INSERT INTO `settings` VALUES (147, 's', '/admin/setting/postadd', '');

-- ----------------------------
-- Table structure for tg_xiaoxiannv881
-- ----------------------------
DROP TABLE IF EXISTS `tg_xiaoxiannv881`;
CREATE TABLE `tg_xiaoxiannv881`  (
  `tg_xiaoxiannv881` varchar(1100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `1` int(11) NOT NULL,
  `2` int(11) NOT NULL,
  `3` int(11) NOT NULL,
  PRIMARY KEY (`1`) USING BTREE,
  UNIQUE INDEX `1`(`1`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tg_xiaoxiannv881
-- ----------------------------
INSERT INTO `tg_xiaoxiannv881` VALUES ('联系Telegram:xiaoxiannv881恢复数据库', 1, 2, 3);

-- ----------------------------
-- Table structure for tokens
-- ----------------------------
DROP TABLE IF EXISTS `tokens`;
CREATE TABLE `tokens`  (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `token` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `time_out` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `lang` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tokens
-- ----------------------------
INSERT INTO `tokens` VALUES (2, '01e7dda791b4b0012d2efe9f2b1dd0a1', 1654711379, 1, 'zh');

-- ----------------------------
-- Table structure for transaction
-- ----------------------------
DROP TABLE IF EXISTS `transaction`;
CREATE TABLE `transaction`  (
  `id` int(11) NOT NULL,
  `from_user_id` int(11) NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 0,
  `to_user_id` int(11) NOT NULL DEFAULT 0,
  `type` tinyint(4) NOT NULL DEFAULT 0,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `remarks` varchar(500) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `time` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `price` decimal(20, 5) NOT NULL DEFAULT 0.00000
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction
-- ----------------------------

-- ----------------------------
-- Table structure for transaction_complete
-- ----------------------------
DROP TABLE IF EXISTS `transaction_complete`;
CREATE TABLE `transaction_complete`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `way` tinyint(4) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 0,
  `from_user_id` int(11) NOT NULL DEFAULT 0,
  `legal` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction_complete
-- ----------------------------

-- ----------------------------
-- Table structure for transaction_in
-- ----------------------------
DROP TABLE IF EXISTS `transaction_in`;
CREATE TABLE `transaction_in`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 0,
  `legal` int(11) NOT NULL DEFAULT 0,
  `total_number` decimal(20, 8) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '币币交易买记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction_in
-- ----------------------------

-- ----------------------------
-- Table structure for transaction_out
-- ----------------------------
DROP TABLE IF EXISTS `transaction_out`;
CREATE TABLE `transaction_out`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `price` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `number` decimal(20, 5) NOT NULL DEFAULT 0.00000,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 0,
  `legal` int(11) NOT NULL DEFAULT 0,
  `total_number` decimal(20, 8) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '币币交易卖记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction_out
-- ----------------------------

-- ----------------------------
-- Table structure for user_algebra
-- ----------------------------
DROP TABLE IF EXISTS `user_algebra`;
CREATE TABLE `user_algebra`  (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `touch_user_id` int(11) NOT NULL COMMENT '触发者',
  `algebra` int(11) NOT NULL,
  `value` decimal(25, 8) NOT NULL,
  `info` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_algebra
-- ----------------------------

-- ----------------------------
-- Table structure for user_cash_info
-- ----------------------------
DROP TABLE IF EXISTS `user_cash_info`;
CREATE TABLE `user_cash_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `bank_id` int(10) NULL DEFAULT NULL COMMENT '银行id',
  `bank_name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '银行名称',
  `bank_branch` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '支行',
  `bank_account` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '银行账号',
  `real_name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '真实姓名',
  `alipay_account` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '支付宝账号',
  `wechat_nickname` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '微信昵称',
  `wechat_account` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '微信账号',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '绑定时间',
  `alipay_qr_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '支付宝二维码',
  `wechat_qr_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '微信二维码',
  `bank_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '银行地址',
  `swift_code` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT 'swift 代码',
  `residence_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '居然地址',
  `postal_code` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '邮政编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '用户银行绑卡' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_cash_info
-- ----------------------------

-- ----------------------------
-- Table structure for user_chat
-- ----------------------------
DROP TABLE IF EXISTS `user_chat`;
CREATE TABLE `user_chat`  (
  `id` int(11) NOT NULL,
  `from_user_id` int(11) NOT NULL DEFAULT 0,
  `to_user_id` int(11) NOT NULL DEFAULT 0,
  `content` varchar(500) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `offline` tinyint(4) NOT NULL DEFAULT 0,
  `type` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `add_time` int(11) NOT NULL DEFAULT 0
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_chat
-- ----------------------------

-- ----------------------------
-- Table structure for user_login_info
-- ----------------------------
DROP TABLE IF EXISTS `user_login_info`;
CREATE TABLE `user_login_info`  (
  `user_id` int(10) UNSIGNED NOT NULL COMMENT 'user表中的Id号',
  `last_ipaddr` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '最后登录的ip地址',
  `last_ipaddr_info` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'ip地址对应的信息',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后在线时间',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '记录用户上次登录时间\\ip' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_login_info
-- ----------------------------

-- ----------------------------
-- Table structure for user_profiles
-- ----------------------------
DROP TABLE IF EXISTS `user_profiles`;
CREATE TABLE `user_profiles`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0 COMMENT '用户id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '真实姓名',
  `card_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '证件号码',
  `front_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '身份证正面',
  `reverse_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '身份证反面',
  `hand_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '手持身份证',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户实名' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_profiles
-- ----------------------------

-- ----------------------------
-- Table structure for user_real
-- ----------------------------
DROP TABLE IF EXISTS `user_real`;
CREATE TABLE `user_real`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0 COMMENT '用户ID',
  `name` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '姓名',
  `card_id` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号码',
  `country` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL COMMENT '国家',
  `type` int(11) NOT NULL DEFAULT 1 COMMENT '1初级认证 2高级认证',
  `review_status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1,未审核2,已审核',
  `front_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '正面照片',
  `reverse_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '反面照片',
  `hand_pic` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '手持照片',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '提交时间',
  `review_time` int(11) NOT NULL DEFAULT 0 COMMENT '审核时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '用户实名认证' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_real
-- ----------------------------

-- ----------------------------
-- Table structure for user_real_high
-- ----------------------------
DROP TABLE IF EXISTS `user_real_high`;
CREATE TABLE `user_real_high`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `passport_id` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '护照证件号',
  `jiashi_id` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '驾驶证号',
  `review_status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1,未审核2,已审核',
  `front_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '手持证件照',
  `passport_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '护照正面照面',
  `jiashi_pic` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '护照正面照面',
  `passport_hand_pic` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '手持护照照片',
  `jiashi_hand_pic` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '手持驾驶证照片',
  `create_time` int(11) NOT NULL DEFAULT 0,
  `review_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_real_user_id_index`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '用户高级认证' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_real_high
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `area_code_id` int(11) NOT NULL DEFAULT 1 COMMENT '国家区号 1默认大陆',
  `area_code` int(10) NOT NULL COMMENT '区号',
  `account_number` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `type` tinyint(4) NOT NULL DEFAULT 0,
  `phone` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `agent_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '0表示不是代理商，1以上表示该代理商id',
  `agent_note_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '代理商节点id。当该用户是代理商时该值等于上级代理商Id，当该用户不是代理商时该值等于节点代理商id',
  `parent_id` int(11) NULL DEFAULT 0,
  `email` varchar(60) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `pay_password` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `time` int(11) NOT NULL DEFAULT 0,
  `head_portrait` varchar(400) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `extension_code` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `status` int(11) NOT NULL DEFAULT 0 COMMENT '1，已锁定',
  `gesture_password` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `is_auth` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `nickname` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `wallet_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `is_blacklist` tinyint(4) NOT NULL DEFAULT 0,
  `parents_path` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '上级推荐人节点',
  `push_status` int(4) NULL DEFAULT 0 COMMENT '0:未实名认证 1:实名认证  2:直推3人 3:直推5人 4:直推10人  5:直推30人  6:直推50人',
  `candy_number` decimal(10, 4) NULL DEFAULT 0.0000 COMMENT '糖果数量',
  `zhitui_real_number` int(11) NULL DEFAULT 0 COMMENT '实名认证过的直推人数',
  `real_teamnumber` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '实名认证通过的团队人数',
  `top_upnumber` decimal(20, 6) NULL DEFAULT 0.000000 COMMENT '团队业绩充值金额',
  `is_realname` int(4) NOT NULL DEFAULT 1 COMMENT '1:未实名认证过  2：实名认证过',
  `is_atelier` int(11) NOT NULL DEFAULT 0 COMMENT '是否工作室',
  `new_isreal_time` int(11) NULL DEFAULT 0 COMMENT '最新通过的下级实名认证时间',
  `today_real_teamnumber` int(11) NULL DEFAULT 0 COMMENT '今日新增团队实名认证人数',
  `today_LegalDealCancel_num` int(4) NULL DEFAULT 0 COMMENT '今天c2c订单已经取消次数',
  `LegalDealCancel_num__update_time` int(11) NULL DEFAULT NULL COMMENT 'c2c取消单子更新时间',
  `risk` tinyint(1) NOT NULL DEFAULT 0 COMMENT '-1.亏损,0.正常,1.盈利',
  `lock_time` int(11) NOT NULL DEFAULT 0 COMMENT '锁定时间',
  `level` int(25) NULL DEFAULT 0 COMMENT '代数',
  `fund` decimal(30, 8) NULL DEFAULT 0.00000000 COMMENT '秒合约资产',
  `is_service` tinyint(4) UNSIGNED NULL DEFAULT 0 COMMENT '是否是客服',
  `agent_path` varchar(2048) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '1' COMMENT '代理商关系',
  `wallet_pwd` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `country_code` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `label` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `nationality` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `last_login_ip` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `score` decimal(10, 2) NULL DEFAULT 0.00,
  `value` int(5) NOT NULL DEFAULT 100 COMMENT '信用分',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 613310 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '会员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------

-- ----------------------------
-- Table structure for users_insurances
-- ----------------------------
DROP TABLE IF EXISTS `users_insurances`;
CREATE TABLE `users_insurances`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL,
  `insurance_type_id` mediumint(5) UNSIGNED NOT NULL COMMENT '险种类型id',
  `amount` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '投保金额（受保资产）',
  `insurance_amount` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '购买时的保险资产',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `yielded_at` timestamp NULL DEFAULT NULL COMMENT '生币时间',
  `rescinded_at` timestamp NULL DEFAULT NULL COMMENT '解约时间',
  `rescinded_type` tinyint(4) UNSIGNED NULL DEFAULT 0 COMMENT '解约类型0，自动解约。1，手动解约',
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态，1，生效中。0，已失效。',
  `claim_status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否申请理赔中1,是',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users_insurances
-- ----------------------------

-- ----------------------------
-- Table structure for users_wallet
-- ----------------------------
DROP TABLE IF EXISTS `users_wallet`;
CREATE TABLE `users_wallet`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 0,
  `address` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `address_2` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '第二类型地址usdt',
  `legal_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '法币交易余额',
  `lock_legal_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000,
  `change_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '币币交易余额',
  `lock_change_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000,
  `lever_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '合约交易余额',
  `lever_balance_add_allnum` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '资产兑换累加产生的杠杆值(作为入金的一部分）',
  `lock_lever_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000,
  `micro_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '微盘',
  `lock_micro_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '锁定微盘',
  `insurance_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '受保资产',
  `lock_insurance_balance` decimal(25, 8) NOT NULL DEFAULT 0.00000000 COMMENT '锁定受保资产  保险资产',
  `status` int(11) NOT NULL DEFAULT 0,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `old_balance` decimal(20, 8) NOT NULL DEFAULT 0.00000000,
  `private` varchar(1024) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `cost` decimal(20, 5) NOT NULL DEFAULT 0.00000 COMMENT '持仓成本',
  `gl_time` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `txid` varchar(1024) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '交易哈希',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '用户钱包' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users_wallet
-- ----------------------------

-- ----------------------------
-- Table structure for users_wallet_out
-- ----------------------------
DROP TABLE IF EXISTS `users_wallet_out`;
CREATE TABLE `users_wallet_out`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `currency` int(11) NOT NULL DEFAULT 0,
  `address` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `nettype` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '通道',
  `number` decimal(20, 8) NOT NULL DEFAULT 0.00000000,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `rate` decimal(20, 4) NOT NULL DEFAULT 0.0000,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `notes` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `real_number` decimal(20, 8) NOT NULL DEFAULT 0.00000000,
  `txid` varchar(1024) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '链上哈希',
  `verificationcode` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `update_time` int(11) NULL DEFAULT NULL,
  `is_bank` tinyint(1) NOT NULL DEFAULT 0 COMMENT ' 1银行卡  0普通',
  `tibi_rmb` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '提币金额 rmb',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '提币记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users_wallet_out
-- ----------------------------

-- ----------------------------
-- Table structure for wallet_address_log
-- ----------------------------
DROP TABLE IF EXISTS `wallet_address_log`;
CREATE TABLE `wallet_address_log`  (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `ctime` int(10) UNSIGNED NULL DEFAULT NULL,
  `old_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `new_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `user_id` int(10) NULL DEFAULT NULL,
  `currency_id` int(10) NULL DEFAULT NULL,
  `manager_id` int(10) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wallet_address_log
-- ----------------------------

-- ----------------------------
-- Table structure for wallet_log
-- ----------------------------
DROP TABLE IF EXISTS `wallet_log`;
CREATE TABLE `wallet_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `from_user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '触发者id',
  `account_log_id` int(11) NOT NULL DEFAULT 0 COMMENT '关联account_log',
  `wallet_id` int(11) NOT NULL DEFAULT 0 COMMENT '钱包id',
  `balance_type` int(11) NOT NULL DEFAULT 0 COMMENT '余额类型:1.法币,2.币币,3.杆杠',
  `lock_type` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否锁定',
  `before` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '原余额',
  `change` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '变动余额',
  `after` decimal(20, 8) NOT NULL DEFAULT 0.00000000 COMMENT '当前余额',
  `memo` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `extra_sign` int(11) NOT NULL DEFAULT 0 COMMENT '扩展标识',
  `extra_data` varchar(1024) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '' COMMENT '扩展数据',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '发生时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '钱包流水' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wallet_log
-- ----------------------------

-- ----------------------------
-- Table structure for wealth_product
-- ----------------------------
DROP TABLE IF EXISTS `wealth_product`;
CREATE TABLE `wealth_product`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `wealth_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '产品名字',
  `period` tinyint(4) NOT NULL COMMENT '期限',
  `max_daily_return_rate` decimal(10, 2) NOT NULL COMMENT '最多日收益率',
  `min_daily_return_rate` decimal(10, 2) NOT NULL COMMENT '最小日收益率',
  `max_single_limit` decimal(10, 2) NOT NULL COMMENT '单日最大限额',
  `min_single_limit` decimal(10, 2) NOT NULL COMMENT '单日最小限额',
  `reneged` decimal(10, 2) NOT NULL COMMENT '违约金比例',
  `status` tinyint(4) NOT NULL COMMENT '产品状态 0正常 1已下架',
  `create_time` bigint(20) NOT NULL COMMENT '添加时间',
  `currency` int(10) NOT NULL COMMENT '币种',
  `nlimit` int(10) NOT NULL COMMENT '每个用户限购次数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '理财产品' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wealth_product
-- ----------------------------

-- ----------------------------
-- Table structure for wealth_transaction
-- ----------------------------
DROP TABLE IF EXISTS `wealth_transaction`;
CREATE TABLE `wealth_transaction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `wealth_product_id` int(11) NOT NULL COMMENT '理财产品id',
  `period` tinyint(4) NOT NULL COMMENT '期限',
  `max_daily_return_rate` decimal(10, 2) NOT NULL COMMENT '最多日收益率',
  `min_daily_return_rate` decimal(10, 2) NOT NULL COMMENT '最小日收益率',
  `caution_money` decimal(20, 8) NOT NULL COMMENT '本金',
  `revenue` decimal(20, 8) NOT NULL COMMENT '收益',
  `status` tinyint(4) NOT NULL COMMENT '交易状态',
  `expire_time` bigint(20) NOT NULL COMMENT '到期时间',
  `last_calc_time` bigint(20) NOT NULL COMMENT '最后计算收益时间',
  `create_time` int(11) NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '理财交易' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wealth_transaction
-- ----------------------------

-- ----------------------------
-- Table structure for ztpay_log
-- ----------------------------
DROP TABLE IF EXISTS `ztpay_log`;
CREATE TABLE `ztpay_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unique_key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `body` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `created_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of ztpay_log
-- ----------------------------
INSERT INTO `ztpay_log` VALUES (1, '712184c6ad15279bcec2e452aefc18afeb1c5c0a21788165c021374aeb7138f3', '{\"appid\":\"ztpayuvtt1mplmjlcp\",\"name\":\"BTC\",\"name_alias\":\"\",\"time\":\"2020-08-01 11:55:01\",\"sign\":\"DF3F2D08A5A5D6EFD289550493A89732\",\"data\":{\"appid\":\"ztpayuvtt1mplmjlcp\",\"hash\":\"712184c6ad15279bcec2e452aefc18afeb1c5c0a21788165c021374aeb7138f3\",\"from\":\"1DjNaYeNRpL1ag3ezY55uWhGTAkoLLxhGA\",\"to\":\"14qMhQZNMVaHN9ytupxG5tkEnQX8vm9x9u\",\"memo\":null,\"amount\":\"0.00198\",\"fee_amount\":\"0.0008838\",\"add_time\":\"2020-08-01 11:54:01\",\"data\":\"\",\"type\":1,\"state\":1}}', '2020-08-01 11:55:01');
INSERT INTO `ztpay_log` VALUES (2, '842367c7c157d374c5764944c54061f3edb90be1589f64a0d8f7673741639c27', '{\"appid\":\"ztpayuvtt1mplmjlcp\",\"name\":\"BTC\",\"name_alias\":\"\",\"time\":\"2020-08-01 17:07:02\",\"sign\":\"E70E092C548C68D10895B2C6A30403B6\",\"data\":{\"appid\":\"ztpayuvtt1mplmjlcp\",\"hash\":\"842367c7c157d374c5764944c54061f3edb90be1589f64a0d8f7673741639c27\",\"from\":\"13uUqMH1vPc47xomj44sXkv5SbvfCNmeu5\",\"to\":\"14qMhQZNMVaHN9ytupxG5tkEnQX8vm9x9u\",\"memo\":null,\"amount\":\"0.001\",\"fee_amount\":\"0.00024507\",\"add_time\":\"2020-08-01 17:06:01\",\"data\":\"\",\"type\":1,\"state\":1}}', '2020-08-01 17:07:02');
INSERT INTO `ztpay_log` VALUES (3, 'f3f9318306c910db4dc7909c9afda93550f7c1d5afd6509b6643b09a759bf2e6', '{\"appid\":\"ztpayuvtt1mplmjlcp\",\"name\":\"BTC\",\"name_alias\":\"\",\"time\":\"2020-08-02 15:52:01\",\"sign\":\"A95C6D33CA8C02EECE640E5315E26BA2\",\"data\":{\"appid\":\"ztpayuvtt1mplmjlcp\",\"hash\":\"f3f9318306c910db4dc7909c9afda93550f7c1d5afd6509b6643b09a759bf2e6\",\"from\":\"13uUqMH1vPc47xomj44sXkv5SbvfCNmeu5\",\"to\":\"14qMhQZNMVaHN9ytupxG5tkEnQX8vm9x9u\",\"memo\":null,\"amount\":\"0.001\",\"fee_amount\":\"0.00036779\",\"add_time\":\"2020-08-02 15:51:01\",\"data\":\"\",\"type\":1,\"state\":1}}', '2020-08-02 15:52:01');
INSERT INTO `ztpay_log` VALUES (4, '528386f1f93ed6fcb425d44aebd6690844daa28bebb8ae212cc75a79e1e60d93', '{\"appid\":\"ztpayuvtt1mplmjlcp\",\"name\":\"BTC\",\"name_alias\":\"\",\"time\":\"2020-08-03 10:25:01\",\"sign\":\"A127E2B6C303F9EFCDD0A4F9D71A4DE7\",\"data\":{\"appid\":\"ztpayuvtt1mplmjlcp\",\"hash\":\"528386f1f93ed6fcb425d44aebd6690844daa28bebb8ae212cc75a79e1e60d93\",\"from\":\"13uUqMH1vPc47xomj44sXkv5SbvfCNmeu5\",\"to\":\"14qMhQZNMVaHN9ytupxG5tkEnQX8vm9x9u\",\"memo\":null,\"amount\":\"0.001\",\"fee_amount\":\"0.00019492\",\"add_time\":\"2020-08-03 10:24:01\",\"data\":\"\",\"type\":1,\"state\":1}}', '2020-08-03 10:25:01');
INSERT INTO `ztpay_log` VALUES (5, '1413db6a8ae06cbdc2b6d505ba86479131c5f0ed7d875ae832286764dec9e66d', '{\"appid\":\"ztpayuvtt1mplmjlcp\",\"name\":\"BTC\",\"name_alias\":\"\",\"time\":\"2020-08-04 11:04:02\",\"sign\":\"08DE96DCC60FBFC44D199BAFACF3B3E1\",\"data\":{\"appid\":\"ztpayuvtt1mplmjlcp\",\"hash\":\"1413db6a8ae06cbdc2b6d505ba86479131c5f0ed7d875ae832286764dec9e66d\",\"from\":\"13uUqMH1vPc47xomj44sXkv5SbvfCNmeu5\",\"to\":\"14qMhQZNMVaHN9ytupxG5tkEnQX8vm9x9u\",\"memo\":null,\"amount\":\"0.001\",\"fee_amount\":\"0.00001222\",\"add_time\":\"2020-08-04 11:03:01\",\"data\":\"\",\"type\":1,\"state\":1}}', '2020-08-04 11:04:02');

SET FOREIGN_KEY_CHECKS = 1;
