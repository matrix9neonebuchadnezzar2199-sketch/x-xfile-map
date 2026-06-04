# X_X-FILE Blue Book Map（GitHub Pages 用）

このフォルダは **1 ファイルだけ** を GitHub Pages で公開するための最小構成です。

| ファイル | 説明 |
|----------|------|
| `index.html` | `ObsidianVault/X_X-FILE/BlueBookMap.html` のコピー（データ内蔵・約 7MB） |

公開 URL の例: `https://<ユーザー名>.github.io/<リポジトリ名>/`

## 初回セットアップ

### 1. GitHub で空リポジトリを作る

例: リポジトリ名 `x-xfile-bluebook-map`（Public）

### 2. このフォルダから push

```powershell
cd H:\CURSOR\x-xfile-bluebook-map
git init
git add index.html README.md
git commit -m "docs: add Blue Book map single-page site for GitHub Pages"
git branch -M main
git remote add origin https://github.com/<あなたのユーザー名>/x-xfile-bluebook-map.git
git push -u origin main
```

### 3. GitHub Pages を有効化

リポジトリ → **Settings** → **Pages**

- **Source**: Deploy from a branch
- **Branch**: `main` / **`/ (root)`**
- Save

1〜3 分後: `https://<ユーザー名>.github.io/x-xfile-bluebook-map/`

## 更新するとき

Obsidian 側の `BlueBookMap.html` を更新したら:

```powershell
Copy-Item -Force "D:\マイドライブ\00_Obsidian\AI_ONLY\ObsidianVault\X_X-FILE\BlueBookMap.html" "H:\CURSOR\x-xfile-bluebook-map\index.html"
cd H:\CURSOR\x-xfile-bluebook-map
git add index.html
git commit -m "docs: update map data"
git push
```

## 注意

- Vault 全体は push しない（このフォルダだけ別リポジトリ推奨）
- 地図タイルは OpenStreetMap（閲覧者のネット接続が必要）
- リポジトリが **Private** だと無料 Pages は制限あり（Public 推奨）
