# Todo API — 你的第一个后端项目

一个用 Java + Spring Boot 写的待办事项 REST API。5 天做出来的目标不是"大"，是"完整"：
能增、删、改、查、连数据库、打包、上线。

技术栈：Java 17 · Spring Boot 3.3 · Spring Data JPA · H2 数据库 · Maven

---

## 环境准备（第 1 天上午，不超过半天）

1. 装 **JDK 17**（不要装 21，先求稳）。验证：`java -version`。
2. 装 **IntelliJ IDEA 社区版**（免费）或 VS Code + Java 插件。
3. 装 **Git**。验证：`git --version`。
4. 确认 Maven 可用：IDEA 自带，或 `mvn -version`。

卡住超过 1 小时就跳过，先用在线环境（如 Gitpod）跑，别和环境死磕。

---

## 5 天逐日计划

### 第 1 天 · 跑起来
- 用 IDEA 打开本项目，等 Maven 下载依赖（第一次慢，正常）。
- 运行 `TodoApiApplication.main()`。看到控制台 `Started TodoApiApplication` 即成功。
- 浏览器打开 `http://localhost:8080/api/todos`，返回 `[]` 就对了。
- `git init` → `git add .` → `git commit -m "day1: boot app runs"`。
- **验收**：电脑浏览器能看到 `[]`。

### 第 2 天 · 增删改查
- 看懂 `TodoController` 的 5 个接口：list / get / create / update / delete。
- 用 Postman（或 curl）逐个调用：
  - `POST /api/todos`， body `{"title":"learn backend"}`，应返回带 id 的对象。
  - `GET /api/todos`，应看到刚加的那条。
  - `PUT /api/todos/1`，body `{"title":"...","done":true}`。
  - `DELETE /api/todos/1`。
- 每个接口成功后再 commit 一次。
- **验收**：四条接口全部按预期返回，不靠猜。

### 第 3 天 · 接数据库
- 打开 `application.properties`，看 `spring.datasource.url` 指向 `./data/todo`。
- 访问 `http://localhost:8080/h2-console`，JDBC URL 填 `jdbc:h2:file:./data/todo`，用户 `sa`，空密码。
- 加一条 todo → 重启程序 → 再 `GET`，数据还在 = 持久化成功。
- **验收**：重启后数据不丢。

### 第 4 天 · 收口
- `Todo.title` 上的 `@NotBlank`：用 `POST` 发 `{"title":""}`，应返回 400 报错。
- 把 README 里的接口列表补成你实际测过的结果（贴返回示例）。
- 处理一个边界：GET 不存在的 id 应返回 404（代码已写好，验证它）。
- **验收**：空标题被拦、404 正确、README 有真实截图或返回样例。

### 第 5 天 · 变成作品
- `mvn clean package` 打 jar，`java -jar target/todo-api-0.0.1-SNAPSHOT.jar` 能跑。
- 整理 commit：历史清晰，每条说明做了什么。
- 可选：部署到 Render / Railway 免费层，拿一个公网链接写进 README。
- **验收**：换一台电脑（或手机）能访问你的接口。

---

## 接口一览

| 方法 | 路径 | 作用 |
| --- | --- | --- |
| GET | /api/todos | 列出全部 |
| GET | /api/todos/{id} | 查一条 |
| POST | /api/todos | 新建 |
| PUT | /api/todos/{id} | 更新 |
| DELETE | /api/todos/{id} | 删除 |

---

## 这 5 天对应的岗位能力

你写的每个接口，都对应真实后端岗的日常动作：
- 增删改查 → 国际支付工程师写订单/流水接口
- 参数校验 → 防止脏数据进系统
- 连数据库 → 所有业务系统的地基
- 打包部署 → 从"我电脑能跑"到"别人能用"

做完这个项目，你简历上就有一句真话可写："独立开发 Spring Boot REST API，实现 CRUD 与持久化。"
