SET NAMES utf8mb4;
START TRANSACTION;
INSERT INTO sys_role (id,role_name,role_key) VALUES (1,'演示用户','USER'),(2,'演示管理员','ADMIN');
-- Supply @demo_password in the same session, or generate a one-time random password.
SET @demo_password = COALESCE(NULLIF(@demo_password,''), HEX(RANDOM_BYTES(16)));
SET @admin_password = HEX(RANDOM_BYTES(16));
INSERT INTO sys_user (id,username,password,nickname) VALUES (1,'demo',@demo_password,'演示用户'),(2,'demo_admin',@admin_password,'演示管理员');
INSERT INTO sys_user_role (user_id,role_id) VALUES (1,1),(2,2);
INSERT INTO food_category (id,category_name) VALUES (1,'谷物'),(2,'蔬果'),(3,'豆制品');
INSERT INTO food_info (id,category_id,food_name,calories) VALUES
(1,1,'燕麦',380),(2,2,'香蕉',90),(3,1,'糙米',350),(4,2,'西兰花',34),(5,3,'豆腐',80),(6,2,'番茄',20);
INSERT INTO food_recipe (id,recipe_name,meal_type,total_calories) VALUES
(1,'香蕉燕麦碗','breakfast',280),(2,'西兰花糙米饭','lunch',384),(3,'番茄炖豆腐','dinner',180);
INSERT INTO food_recipe_item (recipe_id,food_id,amount) VALUES (1,1,50),(1,2,100),(2,3,100),(2,4,100),(3,5,200),(3,6,100);
INSERT INTO user_health_profile (user_id,height,weight,age,gender,activity_level,diet_preference,target_calories)
VALUES (1,170,65,22,1,'moderate','口味清淡',2000);
INSERT INTO recommend_record (user_id,recommend_date,source,content) VALUES
(1,CURRENT_DATE(),'AI',JSON_OBJECT(
  'breakfast',JSON_OBJECT('name','香蕉燕麦碗','foods',JSON_ARRAY('香蕉','燕麦'),'calories',280),
  'lunch',JSON_OBJECT('name','西兰花糙米饭','foods',JSON_ARRAY('西兰花','糙米'),'calories',384),
  'dinner',JSON_OBJECT('name','番茄炖豆腐','foods',JSON_ARRAY('番茄','豆腐'),'calories',180),
  'totalCalories',844,'nutritionAdvice','仅用于展示餐次与清单转换流程。'));
COMMIT;
SELECT @demo_password AS demo_password, @admin_password AS demo_admin_password;
