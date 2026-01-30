# 画像変換ツール - Vintage & SFC Style Converter

FFMPEGを使用した画像変換ツール。画像を白黒やヴィンテージ風、SFC（スーパーファミコン）風のピクセルアートスタイルに変換します。

![バージョン](https://img.shields.io/badge/version-1.0-blue)
![FFMPEG](https://img.shields.io/badge/ffmpeg-required-green)

## 📸 変換スタイル

このツールは1枚の画像から**4つのスタイル**を生成します：

| スタイル | 説明 | 特徴 |
|---------|------|------|
| **普通の白黒** (`_bw.png`) | シンプルなグレースケール | 明るさ: 0.5, コントラスト: 1.3 |
| **昔の白黒** (`_vintage.png`) | ヴィンテージ風で古い感じ | ノイズ多め(60), 映画の粒子感, ビネット効果 |
| **SFC風白黒** (`_sfc_bw.png`) | スーパーファミコン風の白黒 | ピクセル化, ノイズ(50), レトロゲーム感 |
| **SFC風カラー** (`_sfc_color.png`) | スーパーファミコン風のカラー | ピクセル化, 高彩度(2.5), 鮮やかな色 |

## 🚀 使い方

### バッチ変換（すべての画像を一括変換）

```bash
bash batch_convert_all.sh
```

カレントディレクトリのすべての画像（`.jpg`, `.jpeg`, `.png`, `.webp`）を変換し、`converted_images/` ディレクトリに保存します。

### 個別変換（パラメータ調整可能）

```bash
bash convert_vintage_bw.sh <入力画像> <出力画像> <縮小率> <ノイズ量> <コントラスト>

# 例：画像を変換
bash convert_vintage_bw.sh input.png output.png 0.2 40 1.3
```

**パラメータ:**
- `縮小率`: 0.1-0.5（低いほどピクセルが大きい、デフォルト: 0.25）
- `ノイズ量`: 10-100（高いほど粒子が粗い、デフォルト: 30）
- `コントラスト`: 0.8-2.0（デフォルト: 1.2）

### 上級変換（プリセットスタイル）

```bash
bash convert_vintage_bw_advanced.sh <入力画像> <出力画像> <スタイル>

# 例：ヘビーなヴィンテージスタイルで変換
bash convert_vintage_bw_advanced.sh input.png output.png heavy
```

**スタイル:**
- `standard` - バランスの取れたヴィンテージ効果
- `heavy` - 強いヴィンテージ/粒子感
- `light` - 控えめなヴィンテージ効果
- `brutal` - 極端にラフ/ピクセル化

## 📋 必要条件

- **FFMPEG**（インストールされている必要があります）

### FFMPEGのインストール

```bash
# Ubuntu/Debian
sudo apt update && sudo apt install ffmpeg

# macOS
brew install ffmpeg

# Arch Linux
sudo pacman -S ffmpeg
```

## 🎨 適用されるエフェクト

### 1. グレースケール変換
すべての色を白黒に変換します。

### 2. 輝度・コントラスト調整
- 暗めの設定（明るさ: 0.45-0.5）
- 高コントラスト（1.2-1.4）で濃淡を強調

### 3. ノイズ・グレイン
- 昔の白黒: ノイズ量 60
- SFC風白黒: ノイズ量 50
- **完全にモノクロのノイズ**（色ノイズなし）

### 4. ピクセル化（SFCスタイル）
- 画像を25%に縮小してから、元のサイズに拡大
- 最近傍法（nearest-neighbor）で鮮明なピクセルを保持

### 5. ビネット効果
画像の四隅を暗くして、奥行きと雰囲気を演出

## 📁 出力ファイル

```
元の画像: photo.jpg

生成されるファイル:
- photo_bw.png          (普通の白黒)
- photo_vintage.png     (昔の白黒)
- photo_sfc_bw.png      (SFC風白黒)
- photo_sfc_color.png   (SFC風カラー)

出力先: converted_images/
```

## 🛠️ スクリプト説明

### `batch_convert_all.sh`
すべての画像を一括変換するメインスクリプト。4つのスタイルを自動生成します。

### `convert_vintage_bw.sh`
パラメータ調整可能な単体変換スクリプト。

### `convert_vintage_bw_advanced.sh`
プリセットスタイル付きの上級変換スクリプト。

## 🎯 使用例

```bash
# カレントディレクトリのすべての画像を変換
bash batch_convert_all.sh

# 1枚の画像を変換（パラメータ調整）
bash convert_vintage_bw.sh myphoto.png myphoto_vintage.png 0.2 50 1.4

# プリセットスタイルで変換
bash convert_vintage_bw_advanced.sh myphoto.png myphoto_heavy.png heavy
```

## 📝 注意事項

- 出力はすべてPNG形式で保存されます
- 元の画像は変更されません
- `converted_images/` ディレクトリが自動的に作成されます
- 既に変換済みの画像（`_bw`, `_vintage`, `_sfc_bw`, `_sfc_color` で終わるファイル）はスキップされます

## 🎮 ゲーム開発への応用

このツールは以下の用途に最適です：

- **プロトタイプ画像の作成** - レトロゲーム風の素材作成
- **UIデザイン** - ピクセルアート風のUI要素
- **アート制作** - ヴィンテージ風の画像加工
- **ゲームアセット** - SFC風の背景やキャラクター画像

## 📄 ライセンス

MIT License

## 🤝 貢献

バグ報告や機能要望はIssueにお願いします。

---

**Made with FFMPEG** ❤️
