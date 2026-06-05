@echo off
chcp 65001 >nul
title 喵汪星 - 部署到 Render 云端

cd /d %~dp0

echo ========================================
echo      喵汪星 ☁️ 部署到 Render
echo     好友点链接就能用，无需安装
echo ========================================
echo.
echo ════════════════════════════════════════
echo  你需要做 3 件事（共10分钟）：
echo ════════════════════════════════════════
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  📌 第 1 步：安装 Git（如果没装过）
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 下载: https://git-scm.com/download/win
echo 安装: 一直点 Next 就行
echo.
pause
echo.

echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  📌 第 2 步：上传代码到 GitHub
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo  ⑴ 打开 https://github.com/new
echo     仓库名填: meow-woof-nebula
echo     点 "Create repository"（不要改其他选项）
echo.
start https://github.com/new
pause
echo.
echo  ⑵ 回到这个窗口，按回车执行上传👇

set /p GIT_USER="你的 GitHub 用户名: "
if "%GIT_USER%"=="" (
    echo ❌ 用户名不能为空
    pause
    exit /b 1
)

echo.
echo 正在初始化 Git 并上传...
echo.

:: 删除旧的 .git（如果有的话）
if exist ".git" rmdir /s /q .git >nul 2>&1

git init
git add .
git commit -m "喵汪星初版"

git branch -M main
git remote add origin https://github.com/%GIT_USER%/meow-woof-nebula.git

echo.
echo 上传到 GitHub...
echo ⚠️  接下来会弹出 GitHub 登录窗口，按提示登录
git push -u origin main

if errorlevel 1 (
    echo.
    echo ❌ 上传失败。可能原因：
    echo   - GitHub 用户名填错了
    echo   - 仓库名不是 meow-woof-nebula
    echo   - 没有在 https://github.com/new 创建仓库
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ 上传成功！
echo.

pause
echo.

echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  📌 第 3 步：在 Render 部署
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo  ⑴ 打开 Render 部署页面:
echo     https://dashboard.render.com/select-repo
echo.
start https://dashboard.render.com/select-repo
echo.
echo  ⑵ 找到并点击你的 meow-woof-nebula 仓库
echo.
echo  ⑶ 填写以下信息：
echo.
echo     ┌─────────────────────────────────────┐
echo     │  Name:       meow-woof-nebula       │
echo     │  Runtime:    Node                    │
echo     │  Region:     Singapore （新加坡）     │
echo     │  Branch:     main                    │
echo     │  Build:      npm install ^&^& npx vite build │
echo     │  Start:      npx tsx server.ts       │
echo     │  Plan:       Free                    │
echo     └─────────────────────────────────────┘
echo.
echo  ⑷ 点 "Create Web Service"
echo.
echo  ⑸ 等 5 分钟，部署完成后会显示：
echo     https://meow-woof-nebula.onrender.com
echo.
echo  ⚠️  注意：Free 计划如果 15 分钟没人访问会休眠
echo        再有人访问时会自动唤醒（等 30 秒）
echo.

echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  🎉 部署完成！分享给微信好友
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo  复制这个链接发给好友，微信里点开即用：
echo.
echo   https://meow-woof-nebula.onrender.com
echo.
echo  好友不需要装任何东西！
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo  🔄 以后更新代码
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo  每次改完代码，运行以下命令即可同步：
echo.
echo  双击这个👇（以后不用再敲命令）
echo  我已经帮你创建好了！
echo.
echo ===================================================
pause

:: 创建一键更新脚本
cd /d %~dp0
> git-push.bat (
echo @echo off
echo chcp 65001 ^>nul
echo title 喵汪星 - 上传更新
echo cd /d %%~dp0
echo.
echo git add .
echo git commit -m "自动更新 %%date%% %%time%%"
echo git push
echo.
echo pause
)

echo ✅ 已创建 git-push.bat（以后双击它就能一键上传更新）
echo.
echo 部署完毕！去分享给你的好友吧 🎉
pause
