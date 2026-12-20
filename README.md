# Todo API — 第一个后端项目

一个用 Java + Spring Boot 写的待办事项 REST API。
目标不是"大"，是"完整"：能增删改查、数据持久化、参数校验、打包独立运行。

**技术栈**：Java 21 · Spring Boot 3.3 · Spring Data JPA · H2 · Maven · Validation

---

## 接口一览

| 方法 | 路径 | 作用 |
| --- | --- | --- |
| GET | /api/todos | 列出全部 |
| GET | /api/todos/{id} | 查一条（不存在返回 404） |
| POST | /api/todos | 新建（空标题返回 400） |
| PUT | /api/todos/{id} | 更新（不存在返回 404） |
| DELETE | /api/todos/{id} | 删除（不存在返回 404） |

---

## 实测返回（真实结果，非示例）

以下命令均在 Windows 下用 curl 实测通过。

**新增一条** — `POST /api/todos` body `{"title":"learn backend","done":false}`
```
HTTP 200
{"id":1,"title":"learn backend","done":false}
```

**查全部** — `GET /api/todos`
```
[{"id":1,"title":"learn backend","done":false}]
```

**更新** — `PUT /api/todos/1` body `{"title":"learn backend","done":true}`
```
{"id":1,"title":"learn backend","done":true}
```

**删除** — `DELETE /api/todos/1`
```
HTTP 204（无内容）
```

**空标题被拦** — `POST /api/todos` body `{"title":""}`
```
HTTP 400
{"status":400,"error":"Bad Request","path":"/api/todos"}
```

**不存在的 id** — `GET/PUT/DELETE /api/todos/99999`
```
HTTP 404
```

---

## 持久化验证

数据库为文件型 H2，数据在 `data/todo.mv.db`，程序重启不丢。

验证过程（`PERSIST.bat` 自动化）：
1. 启动服务，新增一条 `PERSIST-CHECK`
2. 杀掉服务进程（HTTP 变为 000，确认程序已关）
3. 重新启动服务
4. 再次查询 → `PERSIST-CHECK` 仍在

结果：重启后数据完整保留，持久化成立。

---

## 一键验证脚本

Windows 下按 `Win + R`，粘贴脚本完整路径回车即可运行。

| 脚本 | 作用 |
| --- | --- |
| `CRUD.bat` | 自动跑增删改查 5 步 |
| `PERSIST.bat` | 自动验证重启后数据不丢（独立端口 8090） |
| `EDGE.bat` | 自动验证 400 / 404 边界（用 8080 上已运行的服务） |

---

## 运行方式

```bash
# 打包
mvn clean package

# 独立运行（不依赖 IDEA）—— Windows 下双击 RUN_JAR.bat 最省事
# 手动敲命令时务必先 cd 到项目目录，否则 H2 相对路径会找不到数据库：
cd D:\workbuddy\2026-12-17-20-47-48\todo-api
java -jar target/todo-api-0.0.1-SNAPSHOT.jar

# 访问
http://localhost:8080/api/todos
```

H2 控制台：`http://localhost:8080/h2-console`
JDBC URL `jdbc:h2:file:./data/todo`，用户 `sa`，密码空。

---

## 对应岗位能力

- 增删改查 → 订单/流水接口的日常动作
- 参数校验 → 防止脏数据进系统
- 持久化 → 所有业务系统的地基
- 400/404 → 明确的错误契约，调用方能正确处理
- 打包独立运行 → 从"我电脑能跑"到"别人能用"

简历可写：**独立开发 Spring Boot REST API，实现 CRUD、数据持久化与参数校验，完成边界异常处理与打包部署。**
