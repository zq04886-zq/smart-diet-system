# 智能健康饮食系统

用户填写健康档案后，可以获取三餐建议，把想执行的方案保存为当天的饮食清单，再按餐次查看菜品和热量。管理员可以维护食材和食谱，查看推荐趋势与食材分类分布。

**由我独立完成前后端开发。** 前端使用 Vue 3、Element Plus 和 Axios，后端使用 Spring Boot、MyBatis-Plus 和 MySQL，通过 Spring AI 接入大模型。

## 从三餐推荐到当天的清单

以下截图来自实际 Vue 页面，使用模拟接口和虚构餐次数据演示同一次操作。

**1. 查看今日推荐。** 用户可以单独提交“喜欢”“不喜欢”或“已采用”的反馈。点击“生成清单”，才会将这份推荐转为饮食清单。

![今日推荐页面，展示早餐、午餐、晚餐的食材和热量，下方提供反馈与生成清单按钮](docs/screenshots/daily-recommend.png)

**2. 查看生成的清单。** 在“我的饮食清单”中，同一组早餐、午餐和晚餐按日期归档。这份清单保留了每餐的名称与热量，三餐合计 1600 kcal，可在执行后标记完成。

![饮食清单页面，显示同一组三餐、1600 kcal 总热量和进行中状态](docs/screenshots/diet-plan.png)

## 源码导读

| 想了解什么 | 实现与入口 |
| --- | --- |
| 推荐怎样生成 | 服务端读取用户档案与可选食材、食谱，组织模型输入并保存返回内容。查询今日推荐时优先读取该用户当天已有的 AI 记录。[推荐服务](backend/src/main/java/com/ndedu/backend/service/RecommendRecordService.java) |
| 点击“生成清单”后发生什么 | [推荐页面](frontend/src/views/recommend/DailyRecommend.vue) 提交记录 ID。[清单服务](backend/src/main/java/com/ndedu/backend/service/DietPlanService.java) 校验记录归属，解析三餐，汇总热量，再分别保存清单和明细。 |
| 怎样查看和完成清单 | [我的饮食清单](frontend/src/views/diet-plan/MyDietPlan.vue) 按餐次展示明细，并提供完成操作。[清单 API](frontend/src/api/dietPlan.js) 封装对应的前端请求。 |
| 管理员怎样查看统计 | [管理看板](frontend/src/views/dashboard/DashboardPage.vue) 使用 ECharts 展示近 7 天推荐趋势和食材分类分布。 |

## 仓库内容

前端位于 [frontend](frontend/)，Java 服务端位于 [backend](backend/)。本仓库用于源码与界面展示。运行后端还需要准备 MySQL 表结构、数据库连接、模型服务凭据和 JWT 配置。当前仓库未提供数据库初始化脚本。
