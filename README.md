# X_X-FILE UAP Map / 米政府 UAP・Blue Book 統合地図

[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-公開中-0969da?style=flat-square&logo=github)](https://matrix9neonebuchadnezzar2199-sketch.github.io/x-xfile-map/)
[![HTML5](https://img.shields.io/badge/HTML5-単一ファイル-E34F26?style=flat-square&logo=html5&logoColor=white)](index.html)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=flat-square)](LICENSE)
[![UAP](https://img.shields.io/badge/topic-UAP-8250df?style=flat-square)](https://github.com/topics/uap)
[![UFO](https://img.shields.io/badge/topic-UFO-1a7f37?style=flat-square)](https://github.com/topics/ufo)
[![Project Blue Book](https://img.shields.io/badge/topic-project--blue--book-0969da?style=flat-square)](https://github.com/topics/project-blue-book)
[![Leaflet](https://img.shields.io/badge/地図-Leaflet-199900?style=flat-square&logo=leaflet&logoColor=white)](https://leafletjs.com/)
[![i18n](https://img.shields.io/badge/UI-日本語%20%7C%20English-blue?style=flat-square)](#機能)

**Project Blue Book・米政府 UAP 公開資料・オープンデータを 1 枚の地図に重ねる、自己完結型の静的 Web アプリです。**

**公開サイト:** https://matrix9neonebuchadnezzar2199-sketch.github.io/x-xfile-map/

ヘッダー右上の **EN / 日本語** ボタンで、地図タブの UI（フィルタ・凡例・ポップアップ・統計）を切り替えられます。Blue Book 本文タブなどの埋め込みテキストは日本語のままです。

---

## 目次

- [機能](#機能)
- [データレイヤー](#データレイヤー)
- [リポジトリ構成](#リポジトリ構成)
- [ローカルで開く](#ローカルで開く)
- [GitHub Pages へのデプロイ](#github-pages-へのデプロイ)
- [データの更新手順](#データの更新手順)
- [GitHub Topics（タグ）](#github-topicsタグ)
- [免責事項](#免責事項)
- [ライセンス](#ライセンス)
- [English summary](#english-summary)

## 機能

| 機能 | 説明 |
|------|------|
| **世界地図** | [Leaflet](https://leafletjs.com/) + OpenStreetMap / CARTO ダークタイル。ズーム・パン・クラスタ表示 |
| **複数ソースフィルタ** | 左サイドバー（折りたたみ可）。データソースごとのチェックボックス複数選択 |
| **年・地域** | 年範囲、地域プリセット（日本周辺・米大陸・欧州など）で絞り込み |
| **凡例ブックマーク** | 各レイヤ横のブックマークアイコンで資料解説を展開 |
| **ポップアップ** | マーカーに FILE#・場所・形状・結論・要約（ソースにより項目が異なる） |
| **タブ** | 地図 / Blue Book 索引 1,589 件 / Release 1・2 カタログ / 章索引 / 空軍教科書 Ch.33 |
| **テーマ** | 地図タイルのライト・ダーク（OS 連動または手動） |
| **i18n** | 地図 UI の **日本語 ⇄ English**（`localStorage` に言語を保存） |
| **オフライン寄り** | 地点 JSON・索引を `index.html` に内蔵（約 7 MB）。API キー不要 |

### 地図 UI の操作イメージ

1. **地図**タブを開く → 左の **フィルタ** でソース・年・地域を選び **適用**
2. 凡例で色の意味を確認し、ブックマークアイコンで各データセットの出典・注意点を読む
3. マーカーをクリックして個別レコードのメタデータを表示
4. モバイルではサイドバーを折り、右下付近の **☰ フィルタ** で再表示

## データレイヤー

地点は都市名・州名・本文中の座標などから **ヒューリスティックにジオコーディング** しています。精度はソースにより異なります。

| レイヤ ID | 色 | 内容 |
|-----------|-----|------|
| `bluebook` | 青 | 米空軍 **Project Blue Book** 事件インデックス（1940–60 年代・約 1,400 件） |
| `release1` | 緑 | **米 UAP Release 1**（国防省任務報告・FBI 62-HQ-83894・NASA 会話録など） |
| `release2` | 橙 | **米 UAP Release 2**（CIA サリ・シャガン IIR・DOE Pantex・Sandia・ODNI USPER など） |
| `drone_wave2024` | 紫 | 2024 年米国ドローン / UAP 報告オーバーレイ（公開・報道ベース） |
| `missing411` | 桃 | *Missing 411* 参考地点（直接の UFO 記録ではない） |
| `missing11` | 赤 | 行方不明科学者 11 名の参考プロット |
| `txf_tv` | 灰 | TV『**X-ファイル**』**劇中**の事件地点（実録とは別レイヤ） |
| `now_declassified` | 紺 | 「Now Declassified」系オープン資料からの地点 |
| `geipan` | 青 | フランス **GEIPAN** / CNES PAN 事例 |
| `nuclear_uap` | 橙 | 核・ミサイル施設周辺 UAP の公開整理 |
| `ufosint_overlay` | 緑 | UFOSINT コミュニティ overlay |
| `narcap` | 水色 | **NARCAP** 航空 UAP レポート |
| `uk_mod_ufo` | 灰 | 英国 **MOD** UFO ファイル公開分 |
| `antarctic_anomaly` | 氷青 | **南極異変** — 基地・探検・地質異常・UAP 報告・都市伝説（32 地点） |

内蔵テキスト（Blue Book 本文・Release 表）は参照用タブで **日本語** のままです。

## リポジトリ構成

```
x-xfile-map/
├── index.html              # GitHub Pages エントリ（単一 HTML アプリ）
├── README.md               # 本ファイル
├── LICENSE                 # MIT
└── update-from-vault.ps1   # Obsidian マスター → index.html コピー
```

再生成のマスター: Obsidian `X_X-FILE/BlueBookMap.html`（ローカル vault）

## ローカルで開く

地図データは `<script id="embed-map-data">` に埋め込まれており、`fetch` は不要です。`file://` でも動作しますが、ブラウザ差異を避けるなら簡易サーバー推奨です。

```powershell
cd H:\CURSOR\x-xfile-bluebook-map
python -m http.server 8080
```

ブラウザで http://localhost:8080/ を開きます。

## GitHub Pages へのデプロイ

1. 本リポジトリを GitHub に push（public）
2. **Settings → Pages → Build and deployment**
   - Source: **Deploy from a branch**
   - Branch: **`main`** / **`/ (root)`**
3. 数分後: `https://<ユーザー名>.github.io/x-xfile-map/`

キャッシュが残る場合は **Ctrl+F5** でハードリロードしてください。

## データの更新手順

vault 側の `BlueBookMap.html` を編集したあと:

```powershell
cd H:\CURSOR\x-xfile-bluebook-map
.\update-from-vault.ps1
git add index.html
git commit -m "docs: refresh embedded map data"
git push
```

地図側だけ先に直した場合は、逆方向で vault に `index.html` をコピーして整合を取ってください。

## GitHub Topics（タグ）

リポジトリ **Settings → Topics** に以下を登録すると検索されやすくなります（コピー用）:

```
ufo
uap
unidentified-aerial-phenomena
project-blue-book
blue-book
leaflet
visualization
github-pages
open-data
geospatial
history
cold-war
foia
japanese
i18n
html5
obsidian
x-files
declassified
```

## 免責事項

- **研究・教育目的** のインデックス／可視化です。米政府・DoD・CIA・NASA 等の公式見解ではありません。
- 地点は **おおよその位置** です。航行・法務・安全判断に使用しないでください。
- *X-Files TV* 等は **フィクション** で、UI 上も実録レイヤと区別しています。
- 公式文書は改竄・欠落がある場合があります。要約は索引テキストに基づき、全文 PDF の監査ではありません。
- 地図タイル © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors

## ライセンス

MIT — [LICENSE](LICENSE) を参照。内蔵データの **原文・画像の権利** は各出典に帰属し、本リポジトリは索引・可視化のラッパーです。

---

## English summary

**Interactive map of UAP / UFO-related records** — Project Blue Book, U.S. government UAP releases, and curated open datasets — in one self-contained HTML file (~7 MB).

| Item | Detail |
|------|--------|
| **Live** | https://matrix9neonebuchadnezzar2199-sketch.github.io/x-xfile-map/ |
| **Stack** | Leaflet, embedded JSON, no API key |
| **i18n** | Map chrome toggles **日本語 / EN** (header button); reference tabs stay Japanese |
| **Deploy** | GitHub Pages from `main` / root `index.html` |

See [Features](#機能) and [Data layers](#データレイヤー) tables above for layer IDs and behavior. Issues and PRs welcome for UI/i18n; bulk data edits should go through the vault export pipeline.
