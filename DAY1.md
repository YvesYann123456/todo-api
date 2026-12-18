# 第 1 天操作清单（Windows 版）

目标：让项目在你电脑上跑起来，浏览器打开能看到 `[]`。  
预计耗时：40–70 分钟（第一次装环境慢，正常）。

每一个小节都有「怎么知道这步成功了」。步子做到成功再往下走。

---

## 步骤 0 · 检查你的 Java（2 分钟）

1. 按键盘 `Win + R`，输入 `cmd`，回车。弹出黑色窗口。
2. 在黑窗口输入 `java -version`，回车。
3. 看到类似 `java version "21.0.12"` 就对了。

**成功标志**：显示了 java version 字样。  
**结论**：你的电脑已经装好 Java，不用再装。Spring Boot 支持 21，直接用。

> 如果显示"不是内部或外部命令"，说明 Java 没配好，先停下来告诉我，别往下走。

---

## 步骤 1 · 安装 IntelliJ IDEA 社区版（20–30 分钟）

1. 浏览器打开 `https://www.jetbrains.com/idea/download/`
2. 找到 **Community**（社区版，免费），点 **Download**。别下成 Ultimate（付费）。
3. 下载完，双击安装包。
4. 安装向导一路点 **Next**。路径用默认的 `C:\Program Files\JetBrains\...`。
5. 其中一步有 `Add launchers dir to PATH`，建议勾上（以后命令行能直接打开 IDEA）。
6. 点 **Install**，等完成，点 **Finish**。
7. 首次打开 IDEA：
   - 弹 `Import settings` → 选 **Do not import settings** → OK。
   - 主题选深色浅色都行（Dark 护眼）。
   - 一路到欢迎界面。

**成功标志**：你能看到 IDEA 的欢迎窗口。

---

## 步骤 2 · 安装 Git（10 分钟）

1. 浏览器打开 ，自动开始下载。
2. 双击安装包，一路点 **Next**，全部用默认选项。
3. 装完后，重新开一个 `cmd` 黑窗口，输入 `git --version`，回车。
4. 看到 `git version 2.xx.x` 就对了。

**成功标志**：显示 git version。

---

## 步骤 3 · 用 IDEA 打开项目（5 分钟）

1. 在 IDEA 欢迎窗口点 **Open**。
2. 在路径框粘贴这个地址，回车：  
   `D:\workbuddy\2026-12-17-20-47-48\todo-api`  
   （如果打不开，就手动一层层点进去，选中 `todo-api` 这个文件夹，点 OK。）
3. 弹出 `Trust this project?` → 点 **Trust Project**。
4. 右下角弹出 `Maven projects need to be imported` → 点 **Load Maven Projects**。
   - 如果没弹，手动操作：左侧找到 `pom.xml`，右键 → **Maven** → **Reload Project**。
5. 现在 IDEA 会在后台下载依赖。**第一次要 2–10 分钟**，看网速。
   - 看底部状态栏有没有在转圈、右下角有没有下载进度。
6. 怎么知道下载完了：`pom.xml` 文件上不再有红色波浪线，底部不再转圈。

**成功标志**：左侧目录树能展开，且 `pom.xml` 没有红色报错。  
**如果卡住**：把报错文字复制给我，别自己死磕超过 20 分钟。

---

## 步骤 4 · 运行程序（3 分钟）

1. 左侧依次展开：`src` → `main` → `java` → `com.example.todoapi`。
2. 双击打开 `TodoApiApplication.java`。
3. 找到 `public static void main` 那一行，行号左边有个**绿色三角形 ▶**。
4. 点这个绿色三角 → 菜单里选 **Run 'TodoApiApplication.main()'**。
5. 底部出现 **Console** 窗口，开始刷日志。
6. 等到出现这一行（最后一两条）：  
   `Started TodoApiApplication in 3.xx seconds`  
   还有 `Tomcat started on port 8080`。

**成功标志**：Console 里出现 `Started TodoApiApplication`。  
**注意**：这个黑窗口别关，关了服务就停了。要停服务，点 IDEA 上方的红色方块 ■。

---

## 步骤 5 · 浏览器验证（1 分钟）

1. 打开浏览器（Chrome / Edge 都行）。
2. 地址栏输入：`http://localhost:8080/api/todos`
3. 回车。

**成功标志**：页面显示一对方括号 `[]`。

`[]` 的意思是"列表是空的"，因为还没数据。这是**正常的成功**——说明你的接口通了，程序在正确响应。

---

## 步骤 6 · 第一次 Git 存档（5 分钟）

1. 在 IDEA 底部靠左，找到 **Terminal** 标签，点开（一个命令行窗口）。
2. 依次输入下面三行，**每输一行按一次回车**：
   ```
   git init
   git add .
   git commit -m "day1: boot app runs"
   ```
3. 第三行回车后，看到类似 `[master (root-commit) 8f3a2c1] day1: boot app runs` 就成功了。

**成功标志**：出现 `[master (root-commit) ...]` 字样。

> 如果报 `Author identity unknown`（没设名字邮箱），告诉我，我给你两条配置命令。

---

## 第 1 天验收清单

- [ ] `java -version` 显示版本号
- [ ] IDEA 装好并能打开项目
- [ ] Git 装好（`git --version` 有输出）
- [ ] 程序跑起来，Console 出现 `Started TodoApiApplication`
- [ ] 浏览器 `http://localhost:8080/api/todos` 显示 `[]`
- [ ] Git 完成第一次 commit

**六个框全打勾，第 1 天就过关了。** 明天做增删改查。

---

## 常见报错速查

| 现象                                          | 原因             | 处理                                                                    |
| ------------------------------------------- | -------------- | --------------------------------------------------------------------- |
| 端口 8080 被占用 / `Port 8080 is already in use` | 别的程序占了端口       | 打开 `application.properties`，末尾加一行 `server.port=8081`，重新运行，浏览器改访问 8081 |
| `pom.xml` 一直红、依赖下不下来                        | 网络问题           | 换网络重试；右键 `pom.xml` → Maven → Reload Project                           |
| `invalid target release: 17`                | JDK 没被 IDEA 认到 | File → Project Structure → Project SDK 选你装的 21                        |
| Console 一闪就停、有红色 Exception                  | 代码或配置问题        | 把红色那几行复制给我                                                            |
| 浏览器显示"无法访问此网站"                              | 服务没启动或被关掉      | 回 IDEA 看 Console 是否在跑，重新点绿色三角                                         |

遇到表里没有的情况，直接把报错原文发我。
