import 'package:flutter/material.dart';

/// 可供使用者選擇的主題種子色。
///
/// 參考 Flutter 官方 material_3_demo 的 `ColorSeed`：每個種子色經
/// [ColorScheme.fromSeed] 推導出完整的 Material 3 配色。
enum AppColorSeed {
  green('Green', Colors.green),
  teal('Teal', Colors.teal),
  blue('Blue', Colors.blue),
  indigo('Indigo', Color(0xFF3D5AFE)),
  purple('Purple', Colors.purple),
  pink('Pink', Colors.pink),
  red('Red', Colors.red),
  deepOrange('Deep Orange', Colors.deepOrange),
  brown('Brown', Colors.brown),
  orange('Orange', Colors.orange),
  yellow('Yellow', Colors.yellow),

  /// 單色主題:淺色模式主色為灰、深色模式主色為近白,隨亮度翻轉。
  mono('Grey', Color(0xFF5F6368), isMono: true);

  const AppColorSeed(this.label, this.color, {this.isMono = false});

  final String label;
  final Color color;

  /// 是否為單色(灰 / 白)主題,需特殊建構而非走 [ColorScheme.fromSeed]。
  final bool isMono;

  /// 預設種子色（沿用改版前的藍色）。
  static const AppColorSeed defaultSeed = AppColorSeed.green;

  static AppColorSeed fromName(String? name) {
    return values.firstWhere((s) => s.name == name, orElse: () => defaultSeed);
  }
}

/// 集中管理深 / 淺色主題。
class AppTheme {
  AppTheme._();

  /// 頁面底色:比卡片低一階,讓卡片浮在上面
  /// (淺色為淺灰底、深色為近黑底)。全 app 的 Scaffold / AppBar 共用。
  static Color pageColor(ColorScheme scheme) =>
      scheme.brightness == Brightness.light
      ? scheme.surfaceContainer
      : scheme.surfaceContainerLowest;

  /// 卡片底色:半透明的白,疊在底色上提亮(淺色接近白、深色為深灰)。
  ///
  /// 刻意不用不透明的 surface 色:底色會隨主題色帶色相,也可能不是
  /// [pageColor],半透明才能跟著底下的顏色走,不會出現色差。
  static Color cardColor(ColorScheme scheme) => Colors.white.withValues(
    alpha: scheme.brightness == Brightness.light ? 0.7 : 0.08,
  );

  /// 帶主題色調的不透明底色:把主色淡淡疊在 surface 上
  /// (淺色為淡彩、深色為帶色相的深色)。給 mini player 這類需要
  /// 從頁面底色與卡片中跳出來的漂浮元件使用。
  static Color tintedSurface(ColorScheme scheme) =>
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.16), scheme.surface);

  static ThemeData light(AppColorSeed seed) => _build(Brightness.light, seed);
  static ThemeData dark(AppColorSeed seed) => _build(Brightness.dark, seed);

  static ThemeData _build(Brightness brightness, AppColorSeed seed) {
    final scheme = seed.isMono
        ? _monoScheme(brightness)
        : ColorScheme.fromSeed(seedColor: seed.color, brightness: brightness);
    final theme = ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      scaffoldBackgroundColor: pageColor(scheme),
      // 卡片底色半透明,有陰影會從卡片底下透出來,故 elevation 歸零。
      cardTheme: CardThemeData(color: cardColor(scheme), elevation: 0),
      // 捲動時不讓 AppBar 疊上 surfaceTint 色調:elevation 歸零、tint 透明。
      // 否則內容捲到 AppBar 下方時頂部會出現變色帶,與 body 的純色 / 漸層
      // 背景產生分界(尤其播放頁的透明 AppBar 疊在漸層上會被切斷)。
      appBarTheme: AppBarTheme(
        centerTitle: false,
        // 返回鍵佔 56px 寬、箭頭置中,右側已留 16px;預設 titleSpacing 再加
        // 16px 會讓箭頭與標題離太遠。改為 0;分頁根頁以 AppLogoLeading 佔同一個位置,間距一致。
        titleSpacing: 0,
        backgroundColor: pageColor(scheme),
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      // 返回鍵全 app 改用圓角的「<」(chevron),取代預設的長箭頭;
      // 20dp 比預設 24 小一號,粗細與標題字重相稱。
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) =>
            const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
      ),
      // FAB 仿 VLC 播放鍵:圓形、56dp,顏色用 M3 預設;icon 放大到 36dp,
      // play_arrow 的三角形在 24 格內約佔 13 格高,放大後約 20dp,
      // 與 VLC 圖形約佔直徑 38% 的比例一致。
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        shape: CircleBorder(),
        sizeConstraints: BoxConstraints.tightFor(width: 56, height: 56),
        iconSize: 36,
      ),
    );
    // ThemeData.textTheme 本身只有顏色與字型,字級要等 Theme.of(context)
    // 依語系 localize 後才補上;這裡先併入字級,否則 dialog 文字會退回 14。
    final textTheme = theme.typography.englishLike.merge(theme.textTheme);
    return theme.copyWith(
      // 頂欄標題:字級刻意自訂成 18(介於 titleMedium 16 與 titleLarge 22
      // 之間)、字重 w500,對照參考截圖——比預設的 22 / w400 小而紮實。
      appBarTheme: theme.appBarTheme.copyWith(
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: scheme.onSurface,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      navigationBarTheme: _navigationBarTheme(scheme),
      dialogTheme: _dialogTheme(scheme, textTheme),
    );
  }

  /// 對話框:大圓角、粗體標題、偏淡的內文,寬度撐到接近螢幕寬。
  /// 全 app 的 AlertDialog 共用,各 dialog 不必再自己指定;
  /// 底部按鈕用 `DialogActionButton`。
  static DialogThemeData _dialogTheme(ColorScheme scheme, TextTheme textTheme) {
    return DialogThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      // 左右只留 36;AlertDialog 預設會縮到內容的最小寬度(280),看起來偏窄,
      // 這裡把最小寬度拉到上限,實際寬度就是「螢幕寬 − 邊距」,最寬 560。
      insetPadding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
      constraints: const BoxConstraints(minWidth: 560, maxWidth: 560),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      // 字級刻意自訂成 20:介於 titleMedium(16)與 titleLarge(22)之間,
      // 對照參考截圖的比例(標題只比內文、按鈕大一點)。
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: scheme.onSurface,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: textTheme.bodyLarge?.copyWith(
        color: scheme.onSurfaceVariant,
      ),
    );
  }

  /// 底部導覽:只顯示 icon,選中項不畫指示器底色。未選中用偏淡的灰
  /// (`outline`),選中用 `onSurface`(主題色陰影由 `NavSelectedIcon` 疊上)。
  /// theme 的 iconTheme 會整個取代預設值、不會合併,所以停用狀態也得寫回。
  static NavigationBarThemeData _navigationBarTheme(ColorScheme scheme) {
    return NavigationBarThemeData(
      indicatorColor: Colors.transparent,
      // 沒有指示器,按壓 / hover 的膠囊形色塊也一併拿掉。
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 28,
          color: states.contains(WidgetState.disabled)
              ? scheme.outline.withValues(alpha: 0.38)
              : states.contains(WidgetState.selected)
              ? scheme.onSurface
              : scheme.outline,
        ),
      ),
    );
  }

  /// 灰 / 白單色配色:淺色模式主色為灰、深色模式主色為近白。
  ///
  /// 使用 [DynamicSchemeVariant.monochrome] 產生完全無色相的灰階配色,
  /// 避免一般 `fromSeed` 對 grey 種子仍殘留的藍綠色調(會反映在 NavigationBar
  /// 指示器等 container 色上),再把強調色覆寫為偏好的灰 / 近白。
  static ColorScheme _monoScheme(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final accent = isLight ? const Color(0xFF5F6368) : const Color(0xFFE8EAED);
    final onAccent = isLight ? Colors.white : Colors.black;
    final base = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5F6368),
      brightness: brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
    );
    return base.copyWith(
      primary: accent,
      onPrimary: onAccent,
      secondary: accent,
      onSecondary: onAccent,
      tertiary: accent,
      onTertiary: onAccent,
      inversePrimary: onAccent,
      primaryContainer: isLight ? accent.withAlpha(120) : accent.withAlpha(120),
    );
  }
}
