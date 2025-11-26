# Automated Git Monitor & Notification System

## 📌 Overview
This project is an automated Bash script designed to streamline collaborative development workflows. It continuously monitors a specific file or directory for modifications. When a change is detected, it automatically commits the changes to Git, pushes them to a remote repository, and sends a real-time email notification to collaborators using the SendGrid API.

## 🚀 Features
*   **Change Detection**: Uses SHA-256 checksums to detect file modifications instantly.
*   **Auto-Commit & Push**: Automatically stages, commits, and pushes changes to GitHub without user intervention.
*   **Email Notifications**: Integrates with SendGrid to notify the team whenever an update is pushed.
*   **Configurable**: Easy setup via a separate configuration file (`config.cfg`).

## 🛠 Prerequisites
Before running the script, ensure you have the following installed/configured:

1.  **Operating System**: Linux (Ubuntu, Debian, Kali, etc.) or macOS.
2.  **Tools**:
    *   `git`
    *   `curl`
    *   `sha256sum` (usually included in coreutils)
3.  **Accounts**:
    *   A **GitHub** repository with **SSH Keys** configured (so `git push` works without a password).
    *   A **SendGrid** account with a verified Sender Identity and an API Key.

## ⚙️ Configuration
1.  **Clone the repository**:
    ```bash
    git clone <your-repo-url>
    cd <your-repo-folder>
    ```

2.  **Edit the Configuration File**:
    The file `config.cfg` contains the settings. Open it and update the values:
    ```bash
    nano config.cfg
    ```
    *   `REPO_PATH`: Full path to your local repository.
    *   `MONITOR_TARGET`: The file or folder name to watch (e.g., `monitor_me.txt`).
    *   `SENDGRID_API_KEY`: **Replace the placeholder with your actual SendGrid API Key.**
    *   `SENDER_EMAIL`: The email address verified on SendGrid.
    *   `COLLABORATOR_EMAILS`: Email address(es) to receive notifications.

    > ⚠️ **Security Warning**: Never commit your actual API Key to GitHub. Use a placeholder in the remote repo and edit the file locally.

## ▶️ Usage

### 1. Make the script executable
```bash
chmod +x monitor_and_push.sh
