# Windows Installation Guide / Windows 安装指南

Since this repository only provides source code, you need to build the application yourself. We have provided two methods to do this: using GitHub Actions (cloud-based, no setup required) or building locally.

由于本仓库仅提供源代码，您需要自行编译应用程序。我们提供了两种方法：使用 GitHub Actions（云端构建，无需配置环境）或本地构建。

---

## Method 1: Use GitHub Actions (Recommended) / 方法 1：使用 GitHub Actions（推荐）

This method allows you to generate an installer (`.exe`) using GitHub's servers. You do not need to install any software on your computer.

此方法允许您使用 GitHub 的服务器生成安装程序 (`.exe`)。您无需在电脑上安装任何开发软件。

### Steps / 步骤:

1.  **Fork this repository / Fork 本仓库**:
    - Click the "Fork" button at the top right of this page to create a copy of this repo in your own GitHub account.
    - 点击本页右上角的 "Fork" 按钮，将此仓库复制到您的 GitHub 账户中。

2.  **Enable Actions / 启用 Actions**:
    - Go to the **Actions** tab in your forked repository.
    - Click "I understand my workflows, go ahead and enable them" (if prompted).
    - 前往您 Fork 的仓库中的 **Actions** 标签页。
    - 点击 "I understand my workflows, go ahead and enable them"（如果出现提示）。

3.  **Run the Workflow / 运行工作流**:
    - In the left sidebar, click on **Windows Release**.
    - Click the **Run workflow** dropdown button on the right side.
    - Click the green **Run workflow** button.
    - 在左侧边栏中，点击 **Windows Release**。
    - 点击右侧的 **Run workflow** 下拉按钮。
    - 点击绿色的 **Run workflow** 按钮。

4.  **Download the Installer / 下载安装包**:
    - Wait for the build to complete (it may take 5-10 minutes).
    - Click on the completed run (it will have a green checkmark).
    - Scroll down to the **Artifacts** section.
    - Click on **SimpleLiveApp-Installer** to download the installation setup.
    - Alternatively, you can download **SimpleLiveApp-Release** for a portable version (just unzip and run).
    - 等待构建完成（可能需要 5-10 分钟）。
    - 点击已完成的运行记录（带有绿色勾号）。
    - 向下滚动到 **Artifacts** 部分。
    - 点击 **SimpleLiveApp-Installer** 下载安装程序。
    - 或者，您可以下载 **SimpleLiveApp-Release** 获取绿色便携版（解压即用）。

5.  **Install / 安装**:
    - Run the downloaded `.exe` file and follow the instructions to install Simple Live on your Windows 11 PC.
    - 运行下载的 `.exe` 文件，按照提示在您的 Windows 11 电脑上安装 Simple Live。

---

## Method 2: Build Locally / 方法 2：本地构建

If you are a developer or have the Flutter environment set up, you can build it on your machine.

如果您是开发者或已配置 Flutter 环境，可以在本地机器上构建。

### Prerequisites / 前置要求:

- **Operating System**: Windows 10 or 11.
- **Flutter SDK**: Installed and added to PATH.
- **Visual Studio**: 2019 or later with "Desktop development with C++" workload installed.

### Steps / 步骤:

1.  **Clone the repository / 克隆仓库**:
    ```powershell
    git clone https://github.com/xiaoyaocz/dart_simple_live.git
    cd dart_simple_live
    ```

2.  **Run the build script / 运行构建脚本**:
    Open PowerShell in the root directory and run:
    在根目录下打开 PowerShell 并运行：

    ```powershell
    ./build_windows.ps1
    ```

3.  **Run the App / 运行应用**:
    - Once the script finishes, a `Release` folder will be created in the root directory.
    - Open the `Release` folder and run `simple_live_app.exe`.
    - 脚本运行结束后，根目录下会生成一个 `Release` 文件夹。
    - 打开 `Release` 文件夹并运行 `simple_live_app.exe`。

---

## Troubleshooting / 故障排除

- **Script execution disabled**: If you get an error running the script, try running this command first: `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`.
- **Flutter not found**: Ensure Flutter is in your system PATH.

- **脚本无法运行**: 如果运行脚本时报错，请尝试先运行此命令：`Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`。
- **找不到 Flutter**: 请确保 Flutter 已添加到系统环境变量 PATH 中。
