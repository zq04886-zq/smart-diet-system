# 智能健康饮食系统

我独立开发了用户端、管理端及 Java 后端。用户填写健康档案后，可以获取三餐建议、评价推荐，并将选中的方案保存为当天的饮食清单。管理员维护食材和食谱，通过看板查看推荐趋势。

[查看使用过程](#从三餐推荐到当天的清单) · [阅读核心源码](#源码导读) · [在本机登录体验](#在本机登录体验)

**技术栈**　Vue 3、Element Plus、Axios、ECharts / Java、Spring Boot、MyBatis-Plus、MySQL、Spring AI

## 从三餐推荐到当天的清单

**查看建议。** 三张餐次卡展示菜品、食材和热量。“喜欢”和“已采用”会更新反馈；“生成清单”会创建一条可再次查看的饮食记录。

![三餐推荐页，三张餐次卡下方有反馈和生成清单按钮](docs/screenshots/daily-recommend.png)

**保存并重新打开。** 后端检查推荐记录是否属于当前用户，再拆出三餐明细并累加热量。图中三餐分别为 280、384、180 kcal，清单合计 844 kcal。浏览器刷新后，页面从 MySQL 重新读取这份清单。

![已保存的清单，显示与推荐页一致的三餐和总热量](docs/screenshots/diet-plan.png)

**查看管理数据。** 管理端汇总食材、食谱和推荐记录，用折线图展示近 7 天推荐趋势，用环形图展示食材分类。三张截图均来自本机运行的应用，使用小型样例库中的预置数据。真实模型调用和推荐入库已另行验证。

![管理看板，展示食材和食谱数量、推荐趋势及分类分布](docs/screenshots/admin-dashboard.png)

## 源码导读

| 业务动作 | 实现 |
| --- | --- |
| 获取今日三餐 | 后端按用户、日期和来源查询已有推荐。需要生成时，将健康档案、候选食材和食谱名称加入提示词，通过 Spring AI 获取结果并保存。[推荐服务](backend/src/main/java/com/ndedu/backend/service/RecommendRecordService.java) |
| 把推荐转成清单 | [Vue 页面](frontend/src/views/recommend/DailyRecommend.vue) 提交推荐记录 ID。[清单服务](backend/src/main/java/com/ndedu/backend/service/DietPlanService.java) 校验归属，解析早、中、晚三餐，写入清单主表和餐次明细表。 |
| 计算食谱热量 | 根据食材用量与每百克热量折算各项贡献，使用 BigDecimal 汇总并保留两位小数。[食谱服务](backend/src/main/java/com/ndedu/backend/service/FoodRecipeService.java) |
| 查看执行情况 | 用户可在[饮食清单页](frontend/src/views/diet-plan/MyDietPlan.vue)查看和完成清单。管理员在[数据看板](frontend/src/views/dashboard/DashboardPage.vue)查看汇总与趋势。 |

## 在本机登录体验

准备 MySQL 8、JDK 17 或更高版本，以及 Node.js 22.12+。以下命令适用于 Windows PowerShell。**交互登录在本地启动的应用中进行。** 两种数据库方案任选一种，均从空库开始，导入结束时记下脚本输出的随机登录密码。

| 体验目标 | 数据与账号 | 模型配置 |
| --- | --- | --- |
| 使用项目原始食材、食谱生成推荐 | 17 张表结构，31 个分类、34 种食材、21 份食谱、65 条用料明细。使用独立普通账号 `hr_demo` 和虚构体验档案。 | 首次查看今日推荐需要可用的模型 API |
| 快速体验用户端与管理端 | 6 种食材、3 份食谱、当天的预置推荐。普通账号 `demo`，管理员账号 `demo_admin`。 | 初始化当天可直接体验预置推荐转清单；重新生成或自定义推荐需要模型 API |

### 用项目原始食材和食谱登录体验

在 MySQL 客户端执行以下命令，将路径替换为本地仓库的实际位置。[项目数据脚本](database/hr-experience.sql) 包含完整建表语句和四张业务表的数据。图片字段保留原路径，上传目录中的图片未随库分发。

```sql
CREATE DATABASE smart_diet_hr CHARACTER SET utf8mb4;
USE smart_diet_hr;
SOURCE D:/path/to/smart-diet-system/database/hr-experience.sql
```

### 使用小型样例库

依次导入[表结构](database/schema.sql)和[演示记录](database/demo-data.sql)。

```sql
CREATE DATABASE smart_diet_demo CHARACTER SET utf8mb4;
USE smart_diet_demo;
SOURCE D:/path/to/smart-diet-system/database/schema.sql
SOURCE D:/path/to/smart-diet-system/database/demo-data.sql
```

### 启动 Spring Boot 服务

在第一个终端中设置本次会话的环境变量。先填写刚才创建的数据库名（smart_diet_hr 或 smart_diet_demo），再输入对该库具有查询、新增、修改、删除权限的 MySQL 用户名和密码。

```powershell
$env:SPRING_PROFILES_ACTIVE = 'demo'
$demoDatabase = Read-Host '刚才创建的数据库名'
$env:DEMO_DB_URL = "jdbc:mysql://127.0.0.1:3306/${demoDatabase}?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Shanghai"
$env:DEMO_DB_USER = Read-Host 'MySQL 用户名'
$env:DEMO_DB_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host 'MySQL 密码' -AsSecureString)).Password
$env:DEMO_JWT_SECRET = [Guid]::NewGuid().ToString('N') + [Guid]::NewGuid().ToString('N')
```

要体验真实 AI 生成，在**同一个终端、启动后端之前**再设置以下三项。填写提供商的 OpenAI 兼容服务根地址和已开通的模型 ID。若只体验初始化当天的预置推荐与清单转换，可以跳过这三项。改天首次打开“今日推荐”时，服务会尝试调用模型。

```powershell
$env:DEMO_AI_BASE_URL = Read-Host '模型服务根地址'
$env:DEMO_AI_MODEL = Read-Host '模型 ID'
$env:DEMO_AI_API_KEY = [System.Net.NetworkCredential]::new('', (Read-Host '模型 API Key' -AsSecureString)).Password
```

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

### 启动 Vue 前端

在仓库根目录打开第二个终端，运行前端，然后打开终端显示的本机地址。Vite 会把 API 请求转发到本机 5500 端口。

```powershell
cd frontend
npm.cmd ci
npm.cmd run dev
```

使用所选库对应的账号登录，依次打开 **AI 推荐 → 生成清单 → 饮食清单**。小型样例库还可使用管理员账号查看看板。演示配置默认仅监听本机回环地址。
