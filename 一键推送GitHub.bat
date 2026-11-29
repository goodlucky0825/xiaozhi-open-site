@echo off
chcp 65001 >nul
title 小知投研公开站 - 一键推送到 GitHub
echo ============================================
echo  小知投研公开信息站 - GitHub 推送脚本
echo  仓库: https://github.com/goodlucky0825/xiaozhi-open-site
echo ============================================
echo.
echo [步骤 1/3] 请先在浏览器打开以下地址创建新仓库（公开，不要勾选 README）：
echo   https://github.com/new
echo   仓库名：xiaozhi-open-site
echo   Owner：goodlucky0825
echo   创建后按任意键继续...
pause >nul

echo.
echo [步骤 2/3] 配置本地 Git 用户名（如已配置可跳过）
git config --global user.name "goodlucky0825"
git config --global user.email "goodlucky0825@users.noreply.github.com"

echo.
echo [步骤 3/3] 添加远程并推送
git remote remove origin 2>nul
git remote add origin https://github.com/goodlucky0825/xiaozhi-open-site.git
git branch -M main
git push -u origin main

echo.
if %ERRORLEVEL%==0 (
  echo [成功] 推送完成！
  echo   仓库地址：https://github.com/goodlucky0825/xiaozhi-open-site
  echo   下一步：在 Cloudflare Pages 连接此仓库并绑定 open.xiaozhi-axbs.cn
) else (
  echo [失败] 推送未成功。若提示登录，请使用 GitHub Desktop 或本机 Git 凭据管理器登录后再试。
  echo   也可手动执行：git push -u origin main
)
echo.
pause
