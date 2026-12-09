/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diet_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '清单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `plan_date` date NOT NULL COMMENT '计划日期',
  `plan_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'day' COMMENT '计划类型（day/week）',
  `total_calories` decimal(10,2) DEFAULT '0.00' COMMENT '总热量',
  `total_protein` decimal(10,2) DEFAULT '0.00' COMMENT '总蛋白质',
  `total_fat` decimal(10,2) DEFAULT '0.00' COMMENT '总脂肪',
  `total_carbohydrate` decimal(10,2) DEFAULT '0.00' COMMENT '总碳水',
  `match_score` decimal(5,2) DEFAULT NULL COMMENT '匹配度评分',
  `source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'manual' COMMENT '来源（manual/recommend）',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0进行中 1已完成）',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_plan_date` (`plan_date`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='饮食清单表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diet_plan_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `plan_id` bigint NOT NULL COMMENT '清单ID',
  `meal_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '餐次（breakfast/lunch/dinner/snack）',
  `food_id` bigint DEFAULT NULL COMMENT '食材ID',
  `recipe_id` bigint DEFAULT NULL COMMENT '食谱ID',
  `food_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食物名称',
  `amount` decimal(10,2) DEFAULT '0.00' COMMENT '用量',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'g' COMMENT '单位',
  `calories` decimal(10,2) DEFAULT '0.00' COMMENT '热量',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_plan_id` (`plan_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='饮食清单明细表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `parent_id` bigint DEFAULT '0' COMMENT '父分类ID',
  `category_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图标',
  `sort` int DEFAULT '0' COMMENT '排序',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1禁用）',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='食材分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '食材ID',
  `category_id` bigint DEFAULT NULL COMMENT '分类ID',
  `food_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '食材名称',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图片',
  `calories` decimal(10,2) DEFAULT '0.00' COMMENT '热量（千卡/100g）',
  `protein` decimal(10,2) DEFAULT '0.00' COMMENT '蛋白质（g/100g）',
  `fat` decimal(10,2) DEFAULT '0.00' COMMENT '脂肪（g/100g）',
  `carbohydrate` decimal(10,2) DEFAULT '0.00' COMMENT '碳水化合物（g/100g）',
  `vitamin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维生素含量描述',
  `mineral` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '矿物质含量描述',
  `cooking_method` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '烹饪方法',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '食材描述',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1禁用）',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category_id` (`category_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='食材信息表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_recipe` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '食谱ID',
  `recipe_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '食谱名称',
  `meal_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '餐次类型（breakfast/lunch/dinner/snack）',
  `total_calories` decimal(10,2) DEFAULT '0.00' COMMENT '总热量',
  `suitable_crowd` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '适合人群',
  `cooking_steps` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '烹饪步骤',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食谱图片',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '描述',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1禁用）',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='食谱表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_recipe_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `recipe_id` bigint NOT NULL COMMENT '食谱ID',
  `food_id` bigint NOT NULL COMMENT '食材ID',
  `amount` decimal(10,2) DEFAULT '0.00' COMMENT '用量',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'g' COMMENT '单位',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_recipe_id` (`recipe_id`) USING BTREE,
  KEY `idx_food_id` (`food_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='食谱食材关联表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommend_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `recommend_date` date NOT NULL COMMENT '推荐日期',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '推荐内容（JSON）',
  `source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'AI' COMMENT '来源（RULE/AI）',
  `feedback` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户反馈（like/dislike/adopted/ignored）',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1已过期）',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_recommend_date` (`recommend_date`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='推荐记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommend_rule` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '规则ID',
  `rule_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '规则名称',
  `condition_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '匹配条件（JSON）',
  `priority` int DEFAULT '0' COMMENT '优先级',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0启用 1禁用）',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规则描述',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='推荐规则表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_backup` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '备份ID',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '备份文件名',
  `file_size` bigint DEFAULT '0' COMMENT '文件大小（字节）',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文件路径',
  `operator` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作人',
  `status` int DEFAULT '0' COMMENT '状态（0成功 1失败）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='数据备份记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `log_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'USER' COMMENT '日志类型（USER/ADMIN/SYSTEM）',
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作模块',
  `operation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作类型',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '返回结果',
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP地址',
  `duration` bigint DEFAULT NULL COMMENT '耗时（毫秒）',
  `user_id` bigint DEFAULT NULL COMMENT '操作用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作用户名',
  `status` int DEFAULT '0' COMMENT '操作状态（0成功 1失败）',
  `error_msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '错误信息',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_log_type` (`log_type`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单名称',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '路由路径',
  `component` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '组件路径',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '菜单图标',
  `sort` int DEFAULT '0' COMMENT '排序',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'M' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '权限标识',
  `visible` int DEFAULT '0' COMMENT '是否可见（0可见 1隐藏）',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1禁用）',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='菜单权限表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '公告内容',
  `notice_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'notice' COMMENT '公告类型（notice通知/feature新功能/tip提示/warning警告）',
  `status` tinyint DEFAULT '0' COMMENT '状态（0正常 1关闭）',
  `sort` int DEFAULT '0' COMMENT '排序',
  `deleted` tinyint DEFAULT '0' COMMENT '删除标志（0正常 1删除）',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='系统公告';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色标识',
  `sort` int DEFAULT '0' COMMENT '排序',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1禁用）',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_role_key` (`role_key`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_role_id` (`role_id`) USING BTREE,
  KEY `idx_menu_id` (`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色菜单关联表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码（明文）',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `gender` tinyint DEFAULT '0' COMMENT '性别（0未知 1男 2女）',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态（0正常 1禁用）',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除（0未删 1已删）',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_username` (`username`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_role_id` (`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户角色关联表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_health_profile` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `height` decimal(5,1) DEFAULT NULL COMMENT '身高（cm）',
  `weight` decimal(5,1) DEFAULT NULL COMMENT '体重（kg）',
  `bmi` decimal(5,2) DEFAULT NULL COMMENT 'BMI指数',
  `age` int DEFAULT NULL COMMENT '年龄',
  `gender` tinyint DEFAULT '0' COMMENT '性别（0未知 1男 2女）',
  `activity_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'moderate' COMMENT '活动量（sedentary/light/moderate/active/very_active）',
  `diet_preference` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '饮食偏好',
  `allergens` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '过敏源',
  `disease_history` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '疾病史',
  `target_calories` decimal(10,2) DEFAULT NULL COMMENT '每日目标热量',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户健康档案表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (1,0,'谷薯类',NULL,1,'谷物、薯类及其制品',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (2,0,'蔬菜类',NULL,2,'各类蔬菜',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (3,0,'水果类',NULL,3,'各类水果',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (4,0,'肉禽类',NULL,4,'猪肉、牛肉、鸡肉等',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (5,0,'水产类',NULL,5,'鱼、虾、蟹等水产品',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (6,0,'蛋奶类',NULL,6,'蛋类和奶制品',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (7,0,'豆类',NULL,7,'各类豆制品',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (8,0,'坚果类',NULL,8,'各类坚果和种子',0,0,'2026-04-22 09:15:12','2026-04-22 09:15:12');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (11,1,'大米/面粉',NULL,1,'稻米、小麦粉及其制品',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (12,1,'薯类',NULL,2,'红薯、土豆等薯类',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (13,1,'杂粮类',NULL,3,'燕麦、玉米等杂粮',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (21,2,'叶菜类',NULL,1,'菠菜、白菜、生菜等',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (22,2,'根茎类',NULL,2,'胡萝卜、白萝卜等',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (23,2,'瓜果类',NULL,3,'黄瓜、番茄、茄子等',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (24,2,'花菜类',NULL,4,'西兰花、花菜等',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (31,3,'浆果类',NULL,1,'草莓、蓝莓等',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (32,3,'柑橘类',NULL,2,'橙子、柠檬、柚子等',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (33,3,'热带水果',NULL,3,'香蕉、芒果等热带水果',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (41,4,'猪肉',NULL,1,'猪肉及其制品',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (42,4,'牛肉',NULL,2,'牛肉及其制品',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (43,4,'鸡鸭肉',NULL,3,'鸡肉、鸭肉等禽类',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (51,5,'鱼类',NULL,1,'淡水鱼、海水鱼',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (52,5,'虾蟹类',NULL,2,'虾、蟹等甲壳类',0,0,'2026-04-22 19:16:26','2026-04-22 19:16:26');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (53,1,'12','',5,'',0,1,'2026-04-22 19:18:37','2026-04-22 19:18:44');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (54,0,'test01','',0,'03',0,1,'2026-11-19 20:18:45','2026-11-19 21:06:15');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (55,55,'test子类01','',1,'test02',0,0,'2026-11-19 20:20:06','2026-11-19 20:20:06');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (56,55,'test子类02','',1,'test02',0,0,'2026-11-19 20:20:51','2026-11-19 20:20:51');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (57,0,'test01','',0,'03',0,1,'2026-11-19 20:23:29','2026-11-19 21:05:43');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (58,0,'test01','',0,'03',0,1,'2026-11-19 20:24:42','2026-11-19 21:05:47');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (59,0,'test','',10,'test01',0,1,'2026-11-23 21:00:46','2026-11-23 21:12:42');
INSERT INTO `food_category` (`id`, `parent_id`, `category_name`, `icon`, `sort`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (60,59,'test子类01','',10,'test子类01',0,1,'2026-11-23 21:01:21','2026-11-23 21:12:35');

INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (1,11,'大米','/uploads/food_rice.png',346.00,7.40,0.80,77.90,'维B1 0.11mg、维B2 0.05mg','钙 13mg、铁 2.3mg、锌 1.7mg','蒸煮为主，可做米饭、粥、炒饭','大米是最常见的主食，富含碳水化合物，是人体能量的主要来源',0,0,'2026-04-22 19:16:26','2026-04-24 12:05:08');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (2,11,'面粉','/uploads/food_flour.png',366.00,11.20,1.50,73.60,'维B1 0.28mg、维E 1.82mg','钙 31mg、铁 3.5mg、硒 7.8μg','可制作面条、馒头、饺子、面包等','小麦粉蛋白质含量较高，是北方地区的主要主食原料',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (3,12,'红薯','/uploads/food_sweet_potato.png',99.00,1.10,0.20,23.10,'维A 125μg、维C 26mg、维E 0.28mg','钙 23mg、钾 130mg、磷 39mg','蒸、烤、煮均可，也可做红薯粥','红薯富含膳食纤维和维生素A，有助于消化和视力保护',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (4,12,'土豆','/uploads/food_potato.png',76.00,2.00,0.20,16.50,'维C 27mg、维B6 0.30mg','钾 342mg、磷 40mg、镁 20mg','炒、炖、蒸、炸均可','土豆是世界第四大粮食作物，富含钾元素和维生素C',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (5,21,'菠菜','/uploads/food_spinach.png',24.00,2.60,0.30,3.60,'维A 487μg、维C 32mg、维K 483μg','铁 2.9mg、钙 73mg、镁 58mg','焯水后凉拌、炒食、做汤','菠菜铁含量丰富，含有大量叶酸，适合孕妇食用',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (6,21,'生菜','/uploads/food_lettuce.png',13.00,1.30,0.30,1.30,'维A 25μg、维C 13mg、维K 126μg','钙 18mg、钾 141mg、铁 0.9mg','生吃、做沙拉、包饭','生菜水分充足热量极低，是减脂饮食的理想选择',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (7,22,'胡萝卜','/uploads/food_carrot.png',32.00,1.00,0.20,7.70,'维A 688μg、维C 6mg、维K 13μg','钾 237mg、钙 27mg、磷 26mg','生吃、炒食、炖汤、榨汁','胡萝卜富含β-胡萝卜素，对眼睛和皮肤有益',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (8,23,'番茄','/uploads/food_tomato.png',15.00,0.90,0.20,2.50,'维C 14mg、维A 42μg、维K 8μg','钾 237mg、磷 24mg、镁 11mg','生吃、炒蛋、做汤、做酱','番茄含有丰富的番茄红素，具有抗氧化作用',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (9,23,'黄瓜','/uploads/food_cucumber.png',15.00,0.70,0.10,2.90,'维C 2.8mg、维K 16μg','钾 147mg、镁 13mg、磷 24mg','生吃、凉拌、炒食','黄瓜水分含量高达96%，是夏季消暑解渴的好食材',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (10,31,'草莓','/uploads/food_strawberry.png',32.00,0.70,0.30,5.70,'维C 59mg、叶酸 24μg','钾 153mg、磷 24mg、钙 16mg','直接食用、做果酱、搭配酸奶','草莓维C含量高于柑橘，口感酸甜，营养丰富',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (11,32,'橙子','/uploads/food_orange.png',47.00,0.90,0.10,8.50,'维C 53mg、叶酸 30μg、维A 11μg','钾 181mg、钙 40mg、磷 14mg','直接食用、榨汁','橙子是维C的优质来源，常吃有助于增强免疫力',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (12,41,'猪瘦肉','/uploads/food_lean_pork.png',143.00,20.30,6.20,1.50,'维B1 0.54mg、维B2 0.10mg','铁 3.0mg、锌 2.99mg、硒 9.5μg','炒、炖、蒸、红烧','猪瘦肉蛋白质含量高，是常见的优质蛋白来源',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (13,42,'牛腱肉','/uploads/food_beef_shank.png',106.00,20.10,2.00,1.20,'维B12 2.6μg、维B6 0.37mg','铁 2.8mg、锌 4.7mg、硒 10.6μg','卤、炖、涮火锅','牛肉低脂高蛋白，富含肌酸，适合健身人群',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (14,43,'鸡胸肉','/uploads/food_chicken_breast.png',133.00,31.00,3.60,0.00,'维B3 8.9mg、维B6 0.53mg','硒 27.6μg、磷 196mg、钾 256mg','煎、烤、水煮','鸡胸肉是高蛋白低脂肪的代表食材，健身减脂首选',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (15,51,'三文鱼','/uploads/food_salmon.png',208.00,20.40,13.40,0.00,'维D 11μg、维B12 3.2μg、维E 1.1mg','硒 36.5μg、磷 240mg、钾 363mg','刺身、煎、烤、蒸','三文鱼富含Omega-3脂肪酸，有益心血管健康',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (16,52,'虾仁','/uploads/food_shrimp.png',93.00,20.10,0.70,0.70,'维E 2.79mg、维B12 1.1μg','硒 33.7μg、钙 62mg、磷 228mg','白灼、炒、蒸、做饺子馅','虾仁高蛋白低脂肪，富含硒元素和优质蛋白',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (17,6,'鸡蛋','/uploads/food_egg.png',144.00,13.30,8.80,2.80,'维A 234μg、维D 2μg、维B2 0.32mg','铁 2.0mg、锌 1.1mg、硒 14.3μg','煮、煎、蒸、炒','鸡蛋被誉为完美蛋白质来源，氨基酸组成最接近人体需求',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (18,6,'牛奶','/uploads/food_milk.png',54.00,3.00,3.20,3.40,'维A 24μg、维D 0.6μg、维B2 0.14mg','钙 104mg、磷 73mg、钾 132mg','直接饮用、做酸奶、搭配麦片','牛奶是钙的最佳来源之一，每天一杯有助骨骼健康',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (19,7,'豆腐','/uploads/food_tofu.png',73.00,7.40,3.50,2.80,'维E 2.72mg、维K 2μg','钙 164mg、铁 1.9mg、镁 30mg','煎、炖、红烧、做汤','豆腐由大豆制成，富含植物蛋白和钙质，适合素食者',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (20,7,'黄豆','/uploads/food_soybean.png',390.00,35.10,16.00,25.30,'维E 18.9mg、维B1 0.41mg','钙 191mg、铁 8.2mg、锌 3.3mg','泡发后煮、做豆浆、做豆腐','黄豆蛋白质含量堪比肉类，是植物蛋白之王',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (21,8,'核桃','/uploads/food_walnut.png',654.00,15.20,65.20,13.70,'维E 43.2mg、维B6 0.54mg','镁 158mg、磷 346mg、锌 3.1mg','直接食用、碾碎拌菜、做糕点','核桃富含不饱和脂肪酸和维E，有益大脑健康',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (22,8,'杏仁','/uploads/food_almond.png',579.00,21.20,49.90,19.70,'维E 25.6mg、维B2 1.01mg','钙 269mg、镁 270mg、铁 3.7mg','直接食用、做杏仁露、烘焙','杏仁钙含量丰富，是坚果中的补钙好选择',0,0,'2026-04-22 19:16:26','2026-04-24 11:56:40');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (23,2,'1','/uploads/6613634e196f417393ae841c62e247df.jpg',1.00,1.00,1.00,1.00,'2','2','2','2',0,1,'2026-04-22 19:18:14','2026-04-22 19:18:30');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (24,24,'西兰花','/uploads/food_broccoli.png',34.00,4.30,0.40,4.04,'维C 89mg、维K 101μg、叶酸 63μg','钙 47mg、铁 0.7mg、钾 316mg','焯水、清炒、蒸、做沙拉','西兰花被称为蔬菜皇冠，维C含量丰富，含有抗氧化物质萝卜硫素',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (25,21,'紫甘蓝','/uploads/food_purple_cabbage.png',28.00,1.40,0.10,5.27,'维C 57mg、维K 38μg、维A 56μg','钙 45mg、钾 243mg、铁 0.8mg','凉拌、做沙拉、清炒','紫甘蓝富含花青素，抗氧化能力强，颜色鲜艳适合做沙拉配菜',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (26,22,'山药','/uploads/food_yam.png',57.00,1.90,0.20,12.40,'维C 5mg、维B1 0.05mg','钾 213mg、磷 34mg、镁 14mg','蒸、煮粥、炖汤、清炒','山药是药食同源食材，含有黏液蛋白，有助于健脾养胃',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (27,13,'玉米','/uploads/food_corn.png',112.00,4.00,1.20,22.80,'维B1 0.16mg、维C 7mg、叶酸 46μg','钾 218mg、磷 89mg、镁 37mg','煮、蒸、烤、炒','玉米是粗粮代表，富含膳食纤维和叶黄素，对眼睛有保护作用',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (28,13,'燕麦','/uploads/food_oats.png',389.00,16.90,6.90,66.30,'维B1 0.76mg、维E 3.4mg','铁 4.7mg、锌 3.6mg、镁 177mg','煮粥、泡牛奶、做烘焙、做能量棒','燕麦是低GI粗粮，富含β-葡聚糖，有助于降低胆固醇和血糖',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (29,33,'苹果','/uploads/food_apple.png',52.00,0.30,0.20,11.40,'维C 4.6mg、维K 2.2μg','钾 107mg、磷 11mg、钙 6mg','直接食用、榨汁、做沙拉、烤苹果','苹果富含果胶和多酚类物质，每天一个苹果有助于维持健康',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (30,33,'香蕉','/uploads/food_banana.png',89.00,1.10,0.30,22.80,'维C 8.7mg、维B6 0.37mg','钾 358mg、镁 27mg、磷 22mg','直接食用、做奶昔、搭配燕麦、做面包','香蕉是运动前后的理想食物，富含钾元素，能快速补充能量',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (31,51,'鳕鱼','/uploads/food_cod.png',82.00,17.80,0.70,0.00,'维D 1μg、维B12 0.9μg、维E 0.6mg','硒 28μg、磷 203mg、钾 340mg','清蒸、煎、烤、炖','鳕鱼肉质细嫩，高蛋白低脂肪，DHA含量丰富，适合各年龄段食用',0,0,'2026-04-24 11:17:14','2026-04-24 11:17:14');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (32,1,'黄心土豆12','/uploads/92033a05745f4f62b1c48804f2dc7ba2.png',76.00,2.00,0.20,16.00,'维c 27mg,维B6 0.30mg','镁20mg......','炒......','土豆',0,1,'2026-11-23 19:57:49','2026-11-23 22:00:04');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (33,1,'黄心土豆','/uploads/92033a05745f4f62b1c48804f2dc7ba2.png',76.00,2.00,0.20,16.00,'维c 27mg,维B6 0.30mg','镁20mg......','炒......','土豆',0,1,'2026-11-23 20:08:13','2026-11-23 20:10:22');
INSERT INTO `food_info` (`id`, `category_id`, `food_name`, `image`, `calories`, `protein`, `fat`, `carbohydrate`, `vitamin`, `mineral`, `cooking_method`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (34,1,'黄心土豆','',1.00,1.00,0.00,0.00,'','','','',0,0,'2026-11-23 21:43:15','2026-11-23 21:43:15');

INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (1,'元气满满早餐碗','breakfast',420.00,'上班族、学生','1. 大米淘洗干净煮成白粥\n2. 鸡蛋煮至全熟，剥壳对半切开\n3. 牛奶倒入杯中微波加热1分钟\n4. 核桃仁取几颗放在粥上点缀\n5. 搭配一起食用','/uploads/recipe_breakfast_bowl.png','经典中式早餐组合，碳水蛋白质搭配均衡，简单快手适合工作日早晨',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (2,'全麦鸡蛋三明治','breakfast',380.00,'减脂人群、白领','1. 面粉制成的全麦吐司两片放入烤面包机\n2. 鸡蛋打散加盐煎成薄蛋饼\n3. 生菜洗净沥干铺在吐司上\n4. 放上蛋饼、番茄片，盖上另一片吐司\n5. 对角切开装盘，搭配牛奶','/uploads/recipe_egg_sandwich.png','西式轻食早餐，低脂高蛋白，膳食纤维丰富，饱腹感强',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (3,'红薯燕麦牛奶杯','breakfast',310.00,'养生人群、老年人','1. 红薯洗净切小块蒸熟\n2. 牛奶倒入碗中\n3. 放入蒸好的红薯块，轻轻压碎一部分\n4. 撒上杏仁碎\n5. 可根据喜好加少许蜂蜜','/uploads/recipe_sweet_potato_milk.png','软糯香甜的早餐选择，红薯富含膳食纤维促进消化，适合肠胃不好的人',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (4,'番茄鸡蛋盖浇饭','lunch',520.00,'大众人群','1. 大米淘洗后煮成米饭\n2. 番茄切十字花刀用开水烫去皮切块\n3. 鸡蛋打散炒至凝固盛出\n4. 锅中留底油炒番茄出汁，加少许糖和盐\n5. 倒入鸡蛋翻炒均匀\n6. 浇在米饭上即可','/uploads/recipe_tomato_egg_rice.png','家常味道的经典盖浇饭，番茄红素搭配优质蛋白，酸甜开胃又营养',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (5,'鸡胸肉蔬菜沙拉','lunch',350.00,'健身人群、减脂人群','1. 鸡胸肉用盐和黑胡椒腌制15分钟\n2. 平底锅少油煎至两面金黄切片\n3. 生菜撕成小块铺底\n4. 黄瓜切片、番茄切块摆放\n5. 胡萝卜切丝点缀\n6. 淋上橄榄油和柠檬汁拌匀','/uploads/recipe_chicken_salad.png','高蛋白低碳水的健身餐，蔬菜种类丰富维生素全面，饱腹不长胖',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (6,'菠菜豆腐汤配米饭','lunch',450.00,'素食者、老年人','1. 大米煮成白米饭\n2. 豆腐切成小方块\n3. 菠菜焯水切段\n4. 锅中加清水烧开放入豆腐煮3分钟\n5. 加入菠菜段、盐和香油调味\n6. 搭配米饭食用','/uploads/recipe_spinach_tofu_soup.png','清淡养胃的午餐搭配，植物蛋白和铁质丰富，适合不喜油腻的人群',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (7,'土豆炖牛肉套餐','lunch',580.00,'体力劳动者、青少年','1. 牛腱肉切块焯水去血沫\n2. 土豆去皮切滚刀块\n3. 胡萝卜切块备用\n4. 热锅加油炒香姜蒜，放入牛肉翻炒\n5. 加酱油、料酒和足量水炖40分钟\n6. 放入土豆和胡萝卜继续炖20分钟\n7. 调味收汁，搭配米饭','/uploads/recipe_beef_potato_stew.png','经典家常硬菜，牛肉补充蛋白和铁质，土豆饱腹感强，适合需要体力的人',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (8,'三文鱼蔬菜餐','dinner',400.00,'白领、注重心血管健康人群','1. 三文鱼用盐和柠檬汁腌制10分钟\n2. 平底锅少油煎至两面微焦\n3. 菠菜焯水后挤干水分摆盘\n4. 胡萝卜切丝用橄榄油快炒\n5. 三文鱼切块放在蔬菜上\n6. 淋上酱油和少许芥末','/uploads/recipe_salmon_veggie.png','富含Omega-3的健康晚餐，搭配绿色蔬菜维生素丰富，清淡不负担',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (9,'虾仁炒蛋配时蔬','dinner',380.00,'大众人群、孕妇','1. 虾仁洗净加料酒腌制\n2. 鸡蛋打散加少许盐\n3. 锅中油热先炒鸡蛋盛出\n4. 再炒虾仁至变色加入鸡蛋\n5. 另起锅炒菠菜作为配菜\n6. 搭配少量米饭食用','/uploads/recipe_shrimp_egg.png','两道小菜搭配的轻食晚餐，虾仁和鸡蛋都是优质蛋白，清爽不油腻',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (10,'清炒时蔬拼盘','dinner',280.00,'减脂人群、素食主义者','1. 菠菜焯水切段\n2. 黄瓜切片\n3. 胡萝卜切丝\n4. 豆腐切片煎至两面金黄\n5. 分别将蔬菜快炒调味\n6. 摆盘搭配在一起','/uploads/recipe_veggie_platter.png','低卡高纤维的晚餐选择，多种蔬菜搭配营养均衡，适合减脂期间食用',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (11,'水果酸奶杯','snack',180.00,'女性、儿童、办公室人群','1. 草莓洗净切半\n2. 橙子剥皮取果肉切块\n3. 牛奶（可换成酸奶效果更好）倒入杯中\n4. 放入水果块\n5. 撒上杏仁碎作为点缀','/uploads/recipe_fruit_yogurt.png','营养丰富的下午茶选择，维C含量高有助于增强免疫力，酸甜可口',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (12,'坚果能量小食','snack',250.00,'上班族、学生、健身人群','1. 核桃取仁掰成小块\n2. 杏仁取适量\n3. 黄豆提前炒熟\n4. 三种混合在一起装入小碗\n5. 每次取一小把作为加餐','/uploads/recipe_nut_snack.png','天然能量补给站，坚果和豆类富含优质脂肪和植物蛋白，少量即可补充能量',0,0,'2026-04-23 08:14:48','2026-04-24 11:56:40');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (13,'1','breakfast',0.00,'1','1','/uploads/b42e59a54c4d4b7980f30bf0676d6050.jpg','11',0,1,'2026-04-23 08:50:06','2026-04-23 08:50:16');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (14,'水果燕麦早餐碗','breakfast',380.00,'白领、学生、养生人群','1. 燕麦片倒入碗中，加入热牛奶浸泡5分钟\n2. 香蕉切片摆在燕麦上\n3. 苹果切小丁点缀\n4. 撒上少许杏仁碎\n5. 可淋上少许蜂蜜调味','/uploads/recipe_fruit_oatmeal.png','营养全面的快手早餐，燕麦提供持久饱腹感，水果补充维生素和天然甜味',0,0,'2026-04-24 11:20:49','2026-04-24 11:20:49');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (15,'山药小米养胃粥','breakfast',290.00,'肠胃不好人群、老年人、儿童','1. 大米和小米混合淘洗干净\n2. 山药去皮切小丁\n3. 锅中加水烧开放入米和山药\n4. 大火煮开转小火熬30分钟\n5. 出锅前加少许枸杞点缀','/uploads/recipe_yam_congee.png','健脾养胃的经典粥品，山药绵软香甜，搭配小米温和易消化',0,0,'2026-04-24 11:20:49','2026-04-24 11:20:49');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (16,'西兰花鸡胸肉便当','lunch',420.00,'健身人群、减脂人群、上班族','1. 鸡胸肉切块用生抽和黑胡椒腌制15分钟\n2. 西兰花掰成小朵焯水断生\n3. 锅中少油炒鸡胸肉至变色\n4. 加入西兰花翻炒，调入蚝油和盐\n5. 搭配少量米饭装入便当盒','/uploads/recipe_broccoli_chicken.png','高蛋白低脂肪的健身便当，西兰花和鸡胸肉搭配是经典的增肌减脂组合',0,0,'2026-04-24 11:20:49','2026-04-24 11:20:49');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (17,'玉米排骨汤套餐','lunch',550.00,'大众人群、儿童、老年人','1. 排骨焯水去血沫\n2. 玉米切段，胡萝卜切块\n3. 砂锅加水放入排骨大火烧开\n4. 转小火加入玉米和胡萝卜炖40分钟\n5. 加盐调味，搭配米饭食用','/uploads/recipe_corn_rib_soup.png','清甜滋补的家常汤品，玉米的甜味融入汤中，排骨补充蛋白质和钙质',0,0,'2026-04-24 11:20:49','2026-04-24 11:20:49');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (18,'清蒸鳕鱼配时蔬','dinner',350.00,'白领、孕妇、老年人','1. 鳕鱼解冻后用葱姜料酒腌制10分钟\n2. 盘底铺一层葱丝和姜片\n3. 鳕鱼放上，大火蒸8分钟\n4. 淋上蒸鱼豉油，撒葱丝\n5. 搭配焯水的西兰花和胡萝卜','/uploads/recipe_cod_steamed.png','清淡营养的晚餐选择，鳕鱼肉质嫩滑，富含DHA和优质蛋白',0,0,'2026-04-24 11:20:49','2026-04-24 11:20:49');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (19,'缤纷蔬果沙拉','dinner',260.00,'减脂人群、素食者、女性','1. 紫甘蓝切细丝\n2. 玉米粒煮熟沥水\n3. 黄瓜切片，番茄切块\n4. 所有食材混合放入大碗\n5. 淋上橄榄油和柠檬汁拌匀','/uploads/recipe_purple_salad.png','低卡高纤维的轻食晚餐，色彩缤纷食欲满满，紫甘蓝花青素抗氧化',0,0,'2026-04-24 11:20:49','2026-04-24 11:20:49');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (20,'土豆3','lunch',0.00,'......','......','','......',0,1,'2026-11-24 18:10:33','2026-11-24 18:34:28');
INSERT INTO `food_recipe` (`id`, `recipe_name`, `meal_type`, `total_calories`, `suitable_crowd`, `cooking_steps`, `image`, `description`, `status`, `deleted`, `create_time`, `update_time`) VALUES (21,'红薯菠菜汤','lunch',0.00,'......','.......','','......',0,1,'2026-11-24 20:11:22','2026-11-24 20:35:04');

INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (1,1,1,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (2,1,17,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (3,1,18,250.00,'ml');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (4,1,21,15.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (5,2,2,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (6,2,17,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (7,2,6,30.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (8,2,8,50.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (9,2,18,200.00,'ml');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (10,3,3,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (11,3,18,200.00,'ml');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (12,3,22,10.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (13,4,1,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (14,4,8,200.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (15,4,17,120.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (16,5,14,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (17,5,6,50.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (18,5,9,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (19,5,8,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (20,5,7,30.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (21,6,1,120.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (22,6,19,200.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (23,6,5,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (24,7,13,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (25,7,4,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (26,7,7,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (27,7,1,130.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (28,8,15,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (29,8,5,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (30,8,7,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (31,9,16,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (32,9,17,120.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (33,9,5,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (34,9,1,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (35,10,5,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (36,10,9,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (37,10,7,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (38,10,19,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (39,11,10,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (40,11,11,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (41,11,18,150.00,'ml');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (42,11,22,10.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (48,12,21,15.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (49,12,22,15.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (50,12,20,10.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (51,14,28,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (52,14,18,200.00,'ml');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (53,14,30,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (54,14,29,50.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (55,14,22,10.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (56,15,1,50.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (57,15,26,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (58,16,14,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (59,16,24,150.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (60,16,1,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (61,17,27,200.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (62,17,7,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (63,17,1,120.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (64,18,31,200.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (65,18,24,100.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (66,18,7,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (67,19,25,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (68,19,27,60.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (69,19,9,80.00,'g');
INSERT INTO `food_recipe_item` (`id`, `recipe_id`, `food_id`, `amount`, `unit`) VALUES (70,19,8,60.00,'g');
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


SET NAMES utf8mb4;
START TRANSACTION;
SET @hr_password=HEX(RANDOM_BYTES(12));
INSERT INTO sys_role (id,role_name,role_key) VALUES (1,'体验用户','USER');
INSERT INTO sys_user (id,username,password,nickname) VALUES (1,'hr_demo',@hr_password,'招聘体验用户');
INSERT INTO sys_user_role (user_id,role_id) VALUES (1,1);
INSERT INTO user_health_profile (user_id,height,weight,age,gender,activity_level,diet_preference,target_calories)
VALUES (1,170,65,24,1,'moderate','清淡口味',2000);
COMMIT;
SELECT 'hr_demo' AS login_name,@hr_password AS initial_password;
