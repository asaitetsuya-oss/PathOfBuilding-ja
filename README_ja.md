# PathOfBuilding 日本語版

[![Build & Release](https://github.com/asaitetsuya-oss/PathOfBuilding-ja/actions/workflows/release.yml/badge.svg)](https://github.com/asaitetsuya-oss/PathOfBuilding-ja/actions/workflows/release.yml)
[![Sync upstream](https://github.com/asaitetsuya-oss/PathOfBuilding-ja/actions/workflows/sync.yml/badge.svg)](https://github.com/asaitetsuya-oss/PathOfBuilding-ja/actions/workflows/sync.yml)

[PathOfBuildingCommunity/PathOfBuilding](https://github.com/PathOfBuildingCommunity/PathOfBuilding) の非公式日本語化フォークです。

> **注意**: これは個人が管理するファンプロジェクトです。本家とは無関係です。

## 概要

- UI テキスト（ボタン・ラベル）を日本語に翻訳
- upstream (本家) に週次で自動追従
- GitHub Releases から ZIP をダウンロードするだけで使用可能

## ダウンロード

[Releases ページ](https://github.com/asaitetsuya-oss/PathOfBuilding-ja/releases/latest) から最新の `PathOfBuilding-ja-*.zip` をダウンロードしてください。

## インストール

1. 本家 PathOfBuilding をインストールしてある場合はフォルダをバックアップ
2. ZIP を展開し、既存のフォルダに上書き
3. `runtime/Path of Building.exe` を実行

> **自動更新について**  
> ゲーム内アップデーターは本家英語版に向いているため、自動更新後に日本語が消えることがあります。  
> その場合は本リリースの ZIP で再上書きしてください。

## 翻訳状況

| エリア | 状態 |
|--------|------|
| キャラクターインポート | ✅ 対応済 |
| ビルド画面・サイドバー | ✅ 対応済 |
| アイテムタブ | ✅ 対応済 |
| スキルタブ | ✅ 対応済 |
| パッシブツリータブ | ✅ 対応済 |
| 計算タブ | ✅ 対応済 |
| スキル名・アイテム名 | 🔧 準備中 |
| ツールチップ詳細 | 🔧 準備中 |

## 翻訳に貢献する

翻訳の追加・修正は `src/i18n/ja.lua` を編集して PR を送ってください。

```lua
-- 例: 新しい翻訳を追加
["English text"] = "日本語テキスト",
```

## ライセンス

本プロジェクトは元のリポジトリのライセンス (MIT) に従います。  
翻訳部分 (`src/i18n/`, `translate.py`) も MIT ライセンスです。

## 関連リンク

- 本家: [PathOfBuildingCommunity/PathOfBuilding](https://github.com/PathOfBuildingCommunity/PathOfBuilding)
- 管理者: [asaitetsuya-oss](https://github.com/asaitetsuya-oss)
