#!/bin/bash


# aidlc-workflows セットアップスクリプト
# このスクリプトは aidlc-workflows リポジトリをクローンし、新しいプロジェクトディレクトリを作成します。

set -e

# プロジェクトセットアップ用の親ディレクトリを作成
mkdir -p "project_setup"
cd "project_setup"

# 3. aidlc-workflows リポジトリをクローン
AIDLC_WORKFLOWS_DIR="aidlc-workflows"
REPO_URL="https://github.com/awslabs/${AIDLC_WORKFLOWS_DIR}.git"
git clone "$REPO_URL"


# 1. プロジェクト名を入力で取得
read -p "プロジェクト名を入力してください: " PROJECT_NAME

# 2. プロジェクトディレクトリを作成し移動
mkdir -p "$PROJECT_NAME"

# 5. 開発環境を選択
PS3="開発環境を選択してください: "
options=("Kiro" "AmazonQ" "Cursor" "Cline" "Claude" "GithubCopilot" "Other")
select ENV in "${options[@]}"; do
    case $ENV in
        "Kiro")
            echo "Kiro 用のセットアップを実行します..."
            mkdir -p "${PROJECT_NAME}/.kiro/steering"
            mkdir -p "${PROJECT_NAME}/.kiro/aws-aidlc-rule-details"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rules" "${PROJECT_NAME}/.kiro/steering/"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rule-details" "${PROJECT_NAME}/.kiro/"
            break
            ;;
        "AmazonQ")
            echo "Amazon Q Developer IDE Plugin 用のセットアップを実行します..."
            mkdir -p "${PROJECT_NAME}/.amazonq/rules"
            mkdir -p "${PROJECT_NAME}/.amazonq/aws-aidlc-rule-details"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rules" "${PROJECT_NAME}/.amazonq/rules/"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rule-details" "${PROJECT_NAME}/.amazonq/"
            break
            ;;
        "Cursor")
            echo "Cursor IDE 用のセットアップを実行します..."
            mkdir -p "${PROJECT_NAME}/.cursor/rules"
            # frontmatter追加は手動で案内
            cat > "${PROJECT_NAME}/.cursor/rules/ai-dlc-workflow.mdc" << 'EOF'
---
description: "AI-DLC (AI-Driven Development Life Cycle) adaptive workflow for software development"
alwaysApply: true
---

EOF
            cat "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rules/core-workflow.md" >> "${PROJECT_NAME}/.cursor/rules/ai-dlc-workflow.mdc"
            mkdir -p "${PROJECT_NAME}/.aidlc-rule-details"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rule-details/"* "${PROJECT_NAME}/.aidlc-rule-details/"
            break
            ;;
        "Cline")
            echo "Cline 用のセットアップを実行します..."
            mkdir -p "${PROJECT_NAME}/.clinerules"
            cp "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rules/core-workflow.md" "${PROJECT_NAME}/.clinerules/"
            mkdir -p "${PROJECT_NAME}/.aidlc-rule-details"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rule-details/"* "${PROJECT_NAME}/.aidlc-rule-details/"
            break
            ;;
        "Claude")
            echo "Claude Code 用のセットアップを実行します..."
            cp "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rules/core-workflow.md" "${PROJECT_NAME}/CLAUDE.md"
            mkdir -p "${PROJECT_NAME}/.aidlc-rule-details"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rule-details/"* "${PROJECT_NAME}/.aidlc-rule-details/"
            break
            ;;
        "GithubCopilot")
            echo "GitHub Copilot 用のセットアップを実行します..."
            mkdir -p "${PROJECT_NAME}/.github"
            cp "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rules/core-workflow.md" "${PROJECT_NAME}/.github/copilot-instructions.md"
            mkdir -p "${PROJECT_NAME}/.aidlc-rule-details"
            cp -R "${AIDLC_WORKFLOWS_DIR}/aidlc-rules/aws-aidlc-rule-details/"* "${PROJECT_NAME}/.aidlc-rule-details/"
            break
            ;;
        "Other")
            echo "README を参照し手動でセットアップしてください。"
            break
            ;;
        *)
            echo "無効な選択肢です。正しい環境を選択してください。"
            continue
            ;;
    esac

done

echo "セットアップが完了しました。"
