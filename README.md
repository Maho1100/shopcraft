# ちいさなお店の物語 (CozyStore) 🏠

のんびり遊べる経営シミュレーションゲーム。素材を集め、商品を作り、お客さまに売って店を大きくしましょう。

- **Web (PWA)**: ブラウザでそのまま遊べる、ホーム画面追加可
- **iOS** (予定): Capacitor 経由でネイティブアプリ化可能

## 技術スタック

- Vite + TypeScript + React 18
- Phaser 3 — 店内・採集の描画レイヤー
- Zustand — 状態管理 (localStorage 自動セーブ)
- Tailwind CSS — UI
- vite-plugin-pwa — PWA (オフライン動作 / ホーム画面追加)
- Capacitor 6 — iOS アプリ化

## セットアップ

    npm install

## 開発

    npm run dev

ブラウザで `http://localhost:5173/shopcraft/` を開いてください。横向き推奨。

## ビルド

    npm run build
    npm run preview

`dist/` 以下に静的ファイルが出力されます。

## PWA 動作確認

1. `npm run build && npm run preview` で配信
2. Chrome / Safari でアクセスし「ホーム画面に追加」
3. 機内モードで起動してオフライン動作を確認

## iOS アプリ化 (Mac 必須)

    npm run build
    npx cap add ios          # 初回のみ
    npx cap sync ios
    npx cap open ios         # Xcode が起動

`appId` は `capacitor.config.ts` で `com.example.cozystore` (仮) を指定。

## デプロイ (GitHub Pages)

- `main` ブランチにプッシュすると `.github/workflows/deploy.yml` が自動実行
- リポジトリの **Settings → Pages → Source** を **GitHub Actions** に設定
- 公開 URL: `https://<user>.github.io/shopcraft/`

## データを増やす

すべてのゲームコンテンツは `src/data/*.json` に定義されています。エントリを追加すれば自動で反映されます。

| ファイル | 追加できるもの |
| --- | --- |
| `materials.json` | 採集できる素材 |
| `recipes.json` | 商品レシピ |
| `customers.json` | 客タイプ |
| `upgrades.json` | アップグレード |

## ディレクトリ構成

    src/
    ├── game/        # Phaser のゲーム本体
    │   ├── scenes/      # ShopScene, GatheringScene
    │   ├── entities/    # Customer, MaterialNode
    │   └── systems/     # economy, spawning
    ├── ui/          # React 製 UI
    │   ├── screens/     # Title, ShopUI, Craft, Display, Upgrade, OfflineReport
    │   └── components/  # HUD, MaterialBadges, Modal
    ├── store/       # Zustand store + localStorage 永続化
    ├── data/        # JSON ゲームデータ
    ├── types/       # TypeScript 型定義
    └── utils/

## 操作

- タップ / クリックで全操作（横向き推奨）
- 画面下のタブ: 🏠 お店 / 🌳 採集
- ボタン: 🛠️ 作る / 🪟 並べる / ⭐ 強化

## オフライン進行

- ブラウザを閉じている間も棚の在庫がある分だけ売上が発生（最大 8 時間）
- 素材採集はオフラインでは進みません
