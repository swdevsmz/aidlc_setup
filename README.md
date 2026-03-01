# AIDLC Setup

AIDLC (AI-Driven Development Life Cycle) セットアップスクリプトです。このスクリプトは、`aidlc-workflows` リポジトリをクローンし、選択した開発環境に合わせたプロジェクトディレクトリを自動的に作成します。

## 概要

このスクリプトを実行することで、以下の処理が自動化されます：

1. **parent directory作成**: `project_setup` ディレクトリを作成
2. **リポジトリクローン**: `awslabs/aidlc-workflows` をGitHubからクローン
3. **プロジェクト名入力**: ユーザーが新規プロジェクトの名前を入力
4. **開発環境選択**: 使用する開発環境を対話形式で選択
5. **環境別セットアップ**: 選択した環境に合わせて必要なファイルと設定をコピー

## 使い方

### 実行方法

```bash
bash ./aidlc_setup.sh
```

### セットアップの流れ

1. スクリプトを実行すると、プロジェクト名の入力を求められます
   ```
   プロジェクト名を入力してください: myproject
   ```

2. 開発環境を選択します
   ```
   開発環境を選択してください:
   1) Kiro
   2) AmazonQ
   3) Cursor
   4) Cline
   5) Claude
   6) GithubCopilot
   7) Other
   ```

3. 選択した環境に応じて自動的にセットアップが完了します

## 対応する開発環境

### Kiro
自動セットアップされる構成：
- `.kiro/steering/` - 規則ファイルをコピー
- `.kiro/aws-aidlc-rule-details/` - 規則詳細ファイルをコピー

### AmazonQ
自動セットアップされる構成：
- `.amazonq/rules/` - 規則ファイルをコピー
- `.amazonq/aws-aidlc-rule-details/` - 規則詳細ファイルをコピー

### Cursor
自動セットアップされる構成：
- `.cursor/rules/ai-dlc-workflow.mdc` - frontmatter付きのワークフロー定義ファイル
- `.aidlc-rule-details/` - 規則詳細ファイルをコピー

### Cline
自動セットアップされる構成：
- `.clinerules/` - コアワークフロー定義ファイルをコピー
- `.aidlc-rule-details/` - 規則詳細ファイルをコピー

### Claude
自動セットアップされる構成：
- `CLAUDE.md` - コアワークフロー定義ファイルをコピー
- `.aidlc-rule-details/` - 規則詳細ファイルをコピー

### GitHub Copilot
自動セットアップされる構成：
- `.github/copilot-instructions.md` - コアワークフロー定義ファイルをコピー
- `.aidlc-rule-details/` - 規則詳細ファイルをコピー

### Other
手動でセットアップが必要です。README を参照して必要なファイルを配置してください。

## セットアップ後の構成

スクリプト実行後、以下のディレクトリ構成が作成されます：

```
project_setup/
├── aidlc-workflows/          # クローンされたリポジトリ
└── <プロジェクト名>/
    ├── <環境固有の設定ファイル>
    └── .aidlc-rule-details/  # 規則詳細（ほとんどの環境で作成）
```

## 必要な環境

- **Git**: リポジトリクローンに必要
- **Bash**: スクリプト実行に必要
- **インターネット接続**: GitHubからのクローンに必要

## トラブルシューティング

### スクリプト実行時にエラーが発生した場合

1. Gitが正しくインストールされているか確認してください
2. インターネット接続を確認してください
3. GitHubへのアクセス権限があるか確認してください

### 参考資料

- [AIDLC Workflows Repository](https://github.com/awslabs/aidlc-workflows)
