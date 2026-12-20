# 把 todo-api 上传到 GitHub

目标：拿到一个能贴进简历的仓库链接，比如 `github.com/你的用户名/todo-api`。

现状（已确认）：

- 本地有 4 次提交，工作区干净
- 分支名 master
- 还没关联远程仓库
- 网络能连 GitHub

---

## 第 0 步：有没有 GitHub 账号

- **有** → 直接看方案 A。
- **没有** → 先去 github.com 注册：邮箱 → 密码 → 用户名 → 验证邮箱。  
  用户名建议用英文小写 + 数字（如 `yves-lee`），因为会出现在简历链接里。

---

## 方案 A（推荐）：GitHub Desktop —— 图形界面，不用记命令

### A1. 下载安装

1. 浏览器打开 `desktop.github.com`
2. 点 **Download for Windows**（Windows 版）
3. 下载完双击 `.exe`，一路 Next 装完

### A2. 登录

1. 打开 GitHub Desktop
2. 点 **Sign in to GitHub.com**
3. 浏览器会弹出授权页 → 点 **Authorize desktop**（授权）
4. 回到 Desktop，显示你的用户名 = 登录成功

### A3. 把本地项目加进来

1. Desktop 里点 **File → Add Local Repository**（添加本地仓库）
2. 点 **Choose...**（选择文件夹）
3. 粘贴这个路径：
   ```
   D:\workbuddy\2026-12-17-20-47-48\todo-api
   ```
4. 点 **Add Repository**

### A4. 发布到 GitHub

1. 点顶部 **Publish repository**（发布仓库）
2. 填仓库名：`todo-api`
3. Description 可填：`Spring Boot REST API with CRUD, JPA persistence and validation`
4. **Keep this code private** 这个勾去掉（取消勾选）——让它变成公开仓库，简历链接别人才能点开
5. 点 **Publish repository**

### A5. 成功标志

- Desktop 左侧能看到 4 次提交记录
- 浏览器打开 `github.com/你的用户名/todo-api`
- 能看到 README.md、src 文件夹、那些 `.md` 和 `.bat` 文件

拿到这个链接，就完成了。

---

## 方案 B（备选）：命令行 + Token

如果不想装 Desktop，用这个。注意 GitHub 现在**不用密码**，要用 Token（个人访问令牌）。

### B1. 网页创建空仓库

1. 打开 github.com → 右上角 **+** → **New repository**
2. Repository name 填 `todo-api`
3. Description 随便填一句
4. 选 **Public**
5. **不要勾** "Add a README file"、".gitignore"、"license" —— 让仓库是空的（重要，勾了会冲突）
6. 点 **Create repository**
7. 复制页面上的仓库地址，形如 `https://github.com/你的用户名/todo-api.git`

### B2. 生成 Token（GitHub 的"密码"）

1. GitHub 右上角头像 → **Settings**
2. 最底部 **Developer settings** → **Personal access tokens** → **Tokens (classic)**
3. 点 **Generate new token (classic)**
4. Note 填 `todo-api`
5. Expiration 选 **No expiration**（或 90 days）
6. 勾选 **repo** 这一项（展开后全选子项）
7. 拉到底点 **Generate token**
8. **立刻复制那串 token**（只显示这一次，关掉就没了）

### B3. 本地推送

在 IDEA 终端（`Alt+F12`）依次输入，每行回车（把地址换成你自己的）：

```
D:\Git\cmd\git.exe remote add origin https://github.com/你的用户名/todo-api.git
D:\Git\cmd\git.exe push -u origin master
```

弹出登录框时：

- Username 填你的 GitHub 用户名
- Password 填 **B2 复制的 token**（不是 GitHub 密码）

### B4. 成功标志

- 终端出现 `master -> master` 和 `Everything up-to-date` 之类的输出
- 刷新 GitHub 仓库页面，能看到所有文件

---

## 常见卡点

| 现象                             | 原因                    | 怎么办                             |
| ------------------------------ | --------------------- | ------------------------------- |
| push 报 `Authentication failed` | 用了 GitHub 密码而不是 Token | 密码框改填 Token                     |
| push 报 `repository not found`  | 仓库地址填错 / 仓库是私有的       | 核对地址；确认仓库存在                     |
| 卡住不动 / 超时                      | 网络波动                  | 重试，或换手机热点                       |
| GitHub 仓库里有 README 但本地也有       | 创建时勾了 README          | 方案 B 里别勾；已勾的话删掉远程 README 再 push |
| 看到 `target/` 或 `data/` 被传上去    | 不会，`.gitignore` 已排除   | 无需处理                            |

---

## 简历上怎么写

仓库链接形如：

```
https://github.com/你的用户名/todo-api
```

放在简历"项目经历"那一条下面。面试官点开能看到 README（已写好实测返回）、源码、4 次提交记录——证明你真的从头做过。
