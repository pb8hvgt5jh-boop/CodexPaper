![Codex Paper · 为 Codex 换一张壁纸](docs/cover.png)

<p align="center">
  <a href="https://github.com/pb8hvgt5jh-boop/CodexPaper/releases/latest"><strong>下载 Windows x64 便携版</strong></a>　·　
  <a href="docs/guide.md">使用说明</a>　·　
  <a href="docs/testing.md">窗口切换测试</a>
</p>

Codex Paper 为 Windows 版 Codex 提供独立壁纸。拖入一张图片、一段视频，或从 Wallpaper Engine 中选取场景，壁纸就能跟随窗口移动和缩放。

**2.4.1 改进了动态壁纸的跟随表现。** 本地视频和引擎视频项目优先使用嵌入式播放。关闭选图面板后壁纸继续显示，勾选「登录后自动恢复」可在下次登录后自动等待 Codex 打开。

![银发龙娘狂拳突袭 · Codex Paper 2.4 自动铺满取景预览](docs/panel.png)

<p align="center"><sub>展示壁纸《银发龙娘狂拳突袭》 · 便携包内含三张山景示例</sub></p>

## 快速开始

1. 打开 Microsoft Store 版 Codex。解压便携版，双击 `CodexPaper.exe`。
2. 拖入一张图片，或点击「导入文件」。可以先试试 [潮汐之夜](examples/潮汐之夜.png)、[雾紫山谷](examples/雾紫山谷.png) 和 [琥珀落日](examples/琥珀落日.png)。
3. 如果人物在宽屏上被裁掉，点击「原图定焦」，在眼睛附近点一下。拖动预览可平移，滚轮可缩放。
4. 点击「应用到 Codex」，按 × 将面板收至托盘。双击薄荷绿色的叠层图标重新选图，右键可以退出。按 Esc 移除壁纸后，工具会记住暂停状态。

从 2.3 升级时，先退出旧版，再将新版程序解压到原目录。保留同目录下的 `CodexPaper.local.txt`，即可沿用之前的素材和取景设置。

| 素材 | 支持方式 |
| --- | --- |
| PNG、JPG、JPEG、BMP | 自动铺满、居中铺满、完整、柔边四种布局 |
| MP4、M4V、WMV | 静音循环，最小化时暂停。推荐 H.264 MP4 |
| Wallpaper Engine | 浏览本机已下载的创意工坊与内置项目，支持导入标准场景和视频项目。场景需先运行引擎 |

## 设计与取舍

**构图随窗口变化。** 预览与实际壁纸共用 [Layout.cs](src/Layout.cs) 的裁切计算。自动铺满按原始比例缩放，在窗口变宽时为竖图下半部留出更多空间。默认焦点由画幅估算，可手动指定。

**切换应用时保持稳定。** [Playback.cs](src/Playback.cs) 用独立 STA 线程处理壁纸显示。[VideoFrame.cs](src/VideoFrame.cs) 将视频放在原生透明子窗口内，单纯移动时由 Windows 维持相对位置。图片和无法嵌入的视频采用独立叠层。[Follow.cs](src/Follow.cs) 监听窗口变化。外部场景保留 Wallpaper Engine 的窗口管理方式。

**使用边界。** 这是独立的非官方工具。它使用可点击穿透的透明叠层，无需修改 Codex 安装文件。叠层也会影响文字对比度，长时间阅读可从 12%–16% 开始调节。窗口由系统分别合成，不能保证所有显卡、桌面切换或第三方场景都完全无闪烁。Codex 的打包结构或窗口类名变化也可能影响识别。

**本地设置。** 工具把上次使用的文件路径和取景参数保存在程序旁的 `CodexPaper.local.txt`。该文件已被 Git 忽略。仅打开可信的本地素材，分享项目时请勿附带个人设置。程序未签名，可自行从源码构建。

## 从源码构建

适用于 Windows x64，需安装 .NET Framework 4.x 和 WPF。脚本直接调用系统的 C# 编译器，无需还原 NuGet 包。

```powershell
git clone https://github.com/pb8hvgt5jh-boop/CodexPaper.git
Set-Location CodexPaper
.\Compile.ps1
.\bin\CodexPaper.exe
```

使用 `.\Compile.ps1 -Test` 运行布局和跨进程窗口测试。需要交互式 Windows 桌面，测试期间会短暂切换两个纯色窗口。

[完整操作说明与常见问题](docs/guide.md)

可选的视频回归测试会在专用测试窗口检查嵌入、移动、缩放和最小化还原。传入一个本地 MP4 文件即可，命令为 `.\Compile.ps1 -Video '.\sample.mp4'`。
