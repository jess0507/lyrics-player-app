# Typography(字體設定現況)

目前 app 的字體**完全沿用 Flutter Material 3 預設值**:`AppTheme`
(`lib/shared/theme/app_theme.dart`)沒有設定 `fontFamily` 或 `textTheme`,
`pubspec.yaml` 也沒有自帶字型。要調整時改 `AppTheme._build` 一處即可(見[怎麼調整](#怎麼調整))。

- 英數字型:Roboto(Android 系統字型)
- 中文字型:系統 fallback(Android 為 Noto Sans CJK)
- Type scale:`Typography.material2021`

## 對照圖

| 淺色 | 深色 |
| --- | --- |
| ![light](typography/type-scale-light.png) | ![dark](typography/type-scale-dark.png) |

圖是用 `typography/specimen.html` 以 Roboto 字型檔、照下表數值在桌面 Chrome 畫出來的
**示意圖,不是手機截圖**,與實機有兩點差異:

- 中文字在圖中是 macOS 的 PingFang,實機是 Noto Sans CJK,筆畫粗細略有不同。
- 圖中 `w600` 以 `w700` 代替(靜態 Roboto 字型檔沒有 600);實機的 Roboto 是可變字型,
  `w600` 會介於 `w500` 與 `w700` 之間。

顏色為預設種子色 green 算出來的值;換主題色後色相會跟著變,明暗關係不變。

## Type scale

大小 / 行高單位為 dp(邏輯像素),`ls` 為字距。「使用處」是 `lib/` 內直接寫
`textTheme.xxx` 的次數,不含 Material 元件內建的套用。

| 樣式 | 大小 / 行高 | 字重 | ls | 使用處 | Material 元件預設用在 |
| --- | --- | --- | --- | --- | --- |
| `displayLarge` | 57 / 64 | w400 | -0.25 | 0 | |
| `displayMedium` | 45 / 52 | w400 | 0 | 0 | |
| `displaySmall` | 36 / 44 | w400 | 0 | 0 | |
| `headlineLarge` | 32 / 40 | w400 | 0 | 0 | |
| `headlineMedium` | 28 / 36 | w400 | 0 | 2 | |
| `headlineSmall` | 24 / 32 | w400 | 0 | 2 | `AlertDialog` 標題 |
| `titleLarge` | 22 / 28 | w400 | 0 | 5 | `AppBar` 標題 |
| `titleMedium` | 16 / 24 | w500 | 0.15 | 11 | |
| `titleSmall` | 14 / 20 | w500 | 0.1 | 5 | |
| `bodyLarge` | 16 / 24 | w400 | 0.5 | 5 | `ListTile` 標題、`TextField` 輸入文字 |
| `bodyMedium` | 14 / 20 | w400 | 0.25 | 16 | 沒指定 style 的 `Text`、`ListTile` 副標、`AlertDialog` 內文 |
| `bodySmall` | 12 / 16 | w400 | 0.4 | 12 | |
| `labelLarge` | 14 / 20 | w500 | 0.1 | 2 | 各種按鈕、`Chip`、`PopupMenuItem` |
| `labelMedium` | 12 / 16 | w500 | 0.5 | 9 | 底部導覽 label |
| `labelSmall` | 11 / 16 | w500 | 0.5 | 1 | |

## 文字顏色

| 角色 | `colorScheme` | 淺色 | 深色 |
| --- | --- | --- | --- |
| 主要文字(所有 textTheme 樣式的預設色) | `onSurface` | `#191D17` | `#E0E4DB` |
| 次要文字(`ListTile` 副標) | `onSurfaceVariant` | `#424940` | `#C2C9BD` |
| 輔助文字 / 圖示 | `outline` | `#72796F` | `#8C9388` |
| 強調 | `primary` | `#3B6939` | `#A1D39A` |
| 頁面底色 | `AppTheme.pageColor` | `#ECEFE6` | `#0B0F0A` |
| 卡片底色(半透明白疊在底色上) | `AppTheme.cardColor` | 白 70% | 白 8% |

## 個別覆寫字重 / 字級的地方

以下不是照 type scale 預設,調整全域設定後要回頭看這幾處:

| 位置 | 覆寫 |
| --- | --- |
| `shared/theme/app_theme.dart`(底部導覽選中項) | `labelMedium` + w700 |
| `shared/widgets/track_list_tile.dart` | bold |
| `shared/widgets/action_card.dart` | w600 |
| `shared/widgets/app_toast.dart` | 16 |
| `features/library/widgets/folder_card.dart` | `titleMedium` + bold |
| `features/playlists/widgets/new_playlist_card.dart` | `bodyMedium` + w600 |
| `features/mini_player/mini_player.dart` | bold |
| `features/player/widgets/lyrics_synced_view.dart` | 18(播放中 20)、w600 |
| `features/player/widgets/lyrics_unsynced_view.dart` | 18、w600 |
| `features/player/widgets/lyrics_sync_button.dart` | 16、w600 |
| `features/player/widgets/seek_step_icon.dart` | 圖示大小 × 0.34、w700 |
| `core/update/widgets/update_prompt_dialog.dart` | bold、w600 |

## 怎麼調整

全域設定都加在 `AppTheme._build` 的 `ThemeData(...)`。目前沒有這些設定,以下是範例:

```dart
final theme = ThemeData(
  colorScheme: scheme,
  useMaterial3: true,
  // 換字型:先在 pubspec.yaml 的 flutter.fonts 宣告字型檔。
  fontFamily: 'YourFont',
  // 只改想改的樣式,其餘維持 M3 預設(會與預設值合併)。
  textTheme: const TextTheme(
    bodyMedium: TextStyle(fontWeight: FontWeight.w500),
    bodySmall: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
    titleMedium: TextStyle(fontWeight: FontWeight.w600),
  ),
  // ...
);
```

- 整體放大 / 縮小:`theme.textTheme.apply(fontSizeFactor: 1.05)`。
- 只調單一畫面:在該 widget 用 `textTheme.xxx?.copyWith(...)`,不要改全域。
- 改 `bodyMedium`、`bodyLarge`、`labelLarge` 會連帶影響上表「Material 元件預設用在」的元件。

## 重新產生對照圖

改完設定後,把新數值同步到 `typography/specimen.html`(開頭的 `T` 陣列與 CSS 色碼),
用瀏覽器開啟即可預覽(`#light` / `#dark` 切換),或用 headless Chrome 輸出 PNG:

```sh
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for m in light dark; do
  "$CHROME" --headless=new --hide-scrollbars --allow-file-access-from-files \
    --force-device-scale-factor=2 --window-size=1044,1570 \
    --screenshot="$PWD/docs/typography/type-scale-$m.png" \
    "file://$PWD/docs/typography/specimen.html#$m"
done
```

`specimen.html` 的 `@font-face` 指向本機 Flutter SDK 內的 Roboto
(`<flutter>/bin/cache/artifacts/material_fonts/`),SDK 路徑不同時要改。
