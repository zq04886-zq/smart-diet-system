# 智能健康饮食系统

用户填写健康档案后，可以获取三餐建议，把想执行的方案保存为当天的饮食清单，再按餐次查看菜品和热量。管理员可以维护食材和食谱，查看推荐趋势与食材分类分布。

**由我独立完成前后端开发。** 前端使用 Vue 3、Element Plus 和 Axios，后端使用 Spring Boot、MyBatis-Plus 和 MySQL，通过 Spring AI 接入大模型。

## 从三餐推荐到当天的清单

以下截图来自本地运行的 Vue 页面、Spring Boot 后端和独立 MySQL 演示库。截图使用预置的虚构餐次数据；真实模型调用已另行验证，返回的推荐可以保存到数据库。

**1. 查看今日推荐。** 用户可以单独提交“喜欢”“不喜欢”或“已采用”的反馈。点击“生成清单”，才会将这份推荐转为饮食清单。

![今日推荐页面，展示早餐、午餐、晚餐的食材和热量，下方提供反馈与生成清单按钮](docs/screenshots/daily-recommend.png)

**2. 查看生成的清单。** 在“我的饮食清单”中，同一组早餐、午餐和晚餐按日期归档。这份清单保留了每餐的名称与热量，三餐合计 844 kcal，可在执行后标记完成。

![饮食清单页面，显示同一组三餐、844 kcal 总热量和进行中状态](docs/screenshots/diet-plan.png)

## 管理员看板

管理员可以查看食材和食谱数量、近 7 天推荐趋势，以及各类食材的占比。下图使用同一演示库中的 6 种食材和 3 份食谱。

![管理员看板，包括推荐趋势与食材分类分布](docs/screenshots/admin-dashboard.png)

## 源码导读

| 想了解什么 | 实现与入口 |
| --- | --- |
| 推荐怎样生成 | 服务端读取用户档案与可选食材、食谱，组织模型输入并保存返回内容。查询今日推荐时优先读取该用户当天已有的 AI 记录。[推荐服务](backend/src/main/java/com/ndedu/backend/service/RecommendRecordService.java) |
| 点击“生成清单”后发生什么 | [推荐页面](frontend/src/views/recommend/DailyRecommend.vue) 提交记录 ID。[清单服务](backend/src/main/java/com/ndedu/backend/service/DietPlanService.java) 校验记录归属，解析三餐，汇总热量，再分别保存清单和明细。 |
| 怎样查看和完成清单 | [我的饮食清单](frontend/src/views/diet-plan/MyDietPlan.vue) 按餐次展示明细，并提供完成操作。[清单 API](frontend/src/api/dietPlan.js) 封装对应的前端请求。 |
| 管理员怎样查看统计 | [管理看板](frontend/src/views/dashboard/DashboardPage.vue) 使用 ECharts 展示近 7 天推荐趋势和食材分类分布。 |

## 用项目原始食材和食谱登录体验

[下载真实业务数据版 SQL](database/hr-experience.sql)。脚本包含与项目库一致的 17 张表结构，以及从本项目 MySQL 数据库导出的 31 个食材分类、34 种食材、21 份食谱和 65 条食谱用料明细。每次导入都会创建独立的普通用户 `hr_demo`，为它生成随机密码和一份虚构的体验档案。原库的用户、登录记录和个人健康档案均未导出。图片字段保留原项目的相对路径，仓库未分发对应的上传文件。

在 MySQL 客户端执行下面三行，替换最后一行的绝对路径。请选择一个**全新的空库**，只导入这一个 SQL 文件。

```sql
CREATE DATABASE smart_diet_hr CHARACTER SET utf8mb4;
USE smart_diet_hr;
SOURCE D:/path/to/smart-diet-system/database/hr-experience.sql
```

记下脚本最后显示的登录名和密码。按下文第 2、3 步启动服务，将 JDBC 地址中的数据库名改为 `smart_diet_hr`，并在后端配置模型服务。打开本地网页，以 `hr_demo` 登录，进入“AI 推荐”，即可使用这份食材库生成推荐，再保存为饮食清单。此版本首次查看今日推荐时会调用模型。现有 GitHub 链接用于查看项目，交互式登录在启动后的应用中进行。

## 使用小型样例库在本机体验

需要 MySQL 8、JDK 17 或更高版本，以及前端 Vite 支持的 Node.js 版本（如 Node.js 22.12+）。以下命令以 Windows PowerShell 为例。在仓库根目录打开终端。

### 1. 初始化独立演示库

使用有建库权限的账号进入 MySQL 客户端。在一个全新的数据库中执行以下命令。将示例路径替换为本仓库的绝对路径，使用正斜杠。

```sql
CREATE DATABASE smart_diet_demo CHARACTER SET utf8mb4;
USE smart_diet_demo;
SOURCE D:/path/to/smart-diet-system/database/schema.sql
SOURCE D:/path/to/smart-diet-system/database/demo-data.sql
```

最后一行查询会显示本次随机生成的两组登录密码。普通用户名为 `demo`，管理员为 `demo_admin`。演示数据包括虚构健康档案、食材、食谱和一条日期为初始化当天的三餐推荐。应用连接数据库时，使用对此演示库具有查询、新增、修改、删除权限的 MySQL 账号。

### 2. 启动后端

在第一个终端中设置本次会话的环境变量。两个交互提示分别用于输入 MySQL 用户名和密码。

```powershell
$env:SPRING_PROFILES_ACTIVE = 'demo'
$env:DEMO_DB_URL = 'jdbc:mysql://127.0.0.1:3306/smart_diet_demo?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Shanghai'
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

### 3. 打开网页

在仓库根目录打开第二个终端，运行前端，然后打开终端显示的本机地址。Vite 会把 API 请求转发到本机 5500 端口。

```powershell
cd frontend
npm.cmd ci
npm.cmd run dev
```

使用 `demo` 登录后，依次打开 **AI 推荐 → 生成清单 → 饮食清单**。刷新页面即可查看保存在 MySQL 中的三餐明细。使用 `demo_admin` 登录可查看管理看板。当前配置面向本机演示，后端默认只监听回环地址。
