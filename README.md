# seek_player

## Builder
```
dart run build_runner build
```

產生 drift 資料庫程式碼(`lib/core/storage/app_database.g.dart`)與 asset 引用
(`lib/gen/`)。`lib/core/storage/legacy_isar/` 下的 `*.isar.dart` 是凍結的
Isar 產物,不會重新產生,也不要手動修改。

## SHA fingerprint（Firebase / Google 登入用）

Firebase Android app（含 Google 登入）需要在 Firebase Console 登記 SHA-1 / SHA-256，
登記後記得重新下載 `google-services.json`。
