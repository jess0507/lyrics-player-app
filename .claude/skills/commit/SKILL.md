---
name: commit
description: 把目前的變更整理成多個 commit:翻譯(lib/l10n)與實作分開,實作再依目的拆成數個獨立 commit;還沒 push 的舊 commit 可一併整理,把同一件事的改動併回去;最後把這次的改動記進 Changelog.md 並 commit。當使用者說「commit」「幫我 commit」「/commit」時使用。不 push、不切 branch、不打 tag。
---

# Commit 流程

目標:把 working tree 的變更拆成**數個各自只做一件事**的 commit,
翻譯永遠獨立且排在最前面;同時把**還沒 push** 的舊 commit 一併整理,
讓同一件事只留下一個 commit;最後把還沒 push 的改動記進 `Changelog.md`。規範以專案 `CLAUDE.md` 的「Commit 慣例」為準,
本 skill 是其可執行版本,兩邊有變動時要同步。

使用者在 `/commit` 後面帶的文字視為額外指示(例如「只 commit 更新 dialog 的部分」
「這些合成一個就好」),優先於下面的預設拆法。

## 1. 盤點變更

一次跑完:

- `git status --short`(含 untracked)
- `git diff` 與 `git diff --cached`
- `git log --oneline -10`(對齊近期的訊息風格與 scope 命名)
- `git log --oneline @{u}..HEAD`(還沒 push 的 commit,第 6 步整理的範圍;
  沒有 upstream 時這個指令會失敗,視為沒有可整理的 commit)

沒有任何變更、也沒有還沒 push 的 commit 時,回覆「沒有可 commit 的變更」並結束。
只是沒有 working tree 變更、但有還沒 push 的 commit 時,跳到第 6、7 步。
使用者已經自己 stage 了一部分時,只處理已 stage 的內容,其餘不動,並在回報中說明。

## 2. 提交前檢查

任何一項不通過就**停下來回報,不要 commit**:

- **示範 / 暫時性程式碼**:diff 中出現 `DEMO`、`TODO(demo)`、暫時的 `debugPrint`、
  強制顯示 dialog 之類的測試用程式碼 → 列出位置,問使用者要移除還是保留。
- **機密檔**:`.env`、`key.properties`、`*.jks`、`google-services.json` 以外的憑證、
  `.claude/settings.local.json` 等 → 不 commit,提醒使用者。
- **靜態檢查**:有 Dart 變更時跑 `fvm flutter analyze`,有 error / warning 就停下。
  **不要跑測試**(使用者會在 push 前自己跑)。
- **l10n 產物同步**:`.arb` 有改但 `app_localizations*.dart` 沒有對應變更時,
  先跑 `fvm flutter gen-l10n` 再繼續。

## 3. 分組

### 3.1 翻譯(永遠第一個 commit)

- 範圍:`lib/l10n/` 下的 `.arb` 與重新產生的 `app_localizations*.dart`,只有這些。
- 訊息:`feat(l10n): ...`(純修正既有譯文用 `fix(l10n): ...`)。
- 排在最前面,讓後面的實作 commit 用到的 key 已經存在。
- 多個不相干功能的字串一起改時,仍合成一個 l10n commit,訊息列出涵蓋的功能。
- 沒有翻譯變更就跳過這一步。

### 3.2 實作(盡量拆開)

其餘變更依「目的」分組,一組一個 commit。判斷準則:

- **type 不同就分開**:`feat` / `fix` / `refactor` / `docs` / `ci` / `chore` / `test`
  不混在同一個 commit。
- **scope 不同就分開**:不同 feature 目錄(`player`、`lyrics`、`update`、`audio`…)
  的變更各自成 commit;為了同一個目的而跨目錄的改動才放一起。
- **同一 scope 內,能獨立說明的也分開**:例如「新增分析事件」與「重做 dialog 版面」、
  「修 bug」與「順手的重構」。
- **該放一起的**:測試跟著它測的實作;provider 跟著第一個使用它的功能;
  檔案改名 / 搬移與因此修改的 import;文件若只是描述這次的改動,跟著該改動。
- **順序**:被依賴的先 commit(定義事件 → 使用事件;共用 widget → 使用它的頁面),
  讓每個 commit 單獨 checkout 時都不缺東西。
- **同一個檔案含兩個目的的改動**:用 `git diff <file>` 取出 patch,編輯成只含該目的的
  hunk 後以 `git apply --cached` 分次 stage(不要用互動式的 `git add -p`)。
  若兩者交錯到拆不乾淨,就合成一個 commit,並在回報中說明沒有拆的原因,不要硬拆。

不確定某個改動屬於哪一組、或拆法會影響使用者的意圖時,先列出打算的分組再問一次;
其餘情況直接執行。

## 4. 訊息格式

- `type(scope): summary`,英文、小寫開頭、祈使句、不加句號,盡量 ≤ 72 字。
- scope 用 feature 名稱(看 `git log` 既有用法:`lyrics`、`player`、`update`、`audio`、
  `l10n`、`patch`、`changelog`…);沒有合適的 scope 可省略(`ci: ...`)。
- 需要說明「為什麼」或有行為變化時加 body,一兩句即可;不要複述 diff。
- 版本號一律帶 `v`(`v1.2.18`)。
- 結尾的 attribution 依當下 session 的規定加上。

## 5. 執行

- 逐組 `git add <明確的路徑>`(不要用 `git add -A` / `git add .`)後 `git commit`。
- 每個 commit 完成後確認 `git status`,最後應該是乾淨的(除了刻意排除的檔案)。
- **不要**:push、切 branch、打 tag、`--no-verify`。使用者明確要求時才做。
- `--amend`、rebase 只能用在**還沒 push** 的 commit,而且只依第 6 步的規則使用;
  已經 push 的 commit 一律不改寫。

## 6. 整理還沒 push 的 commit

新的 commit 建好之後,回頭看 `@{u}..HEAD` 範圍內的 commit(含剛建立的),
把**在做同一件事**的併在一起。只動這個範圍,已經 push 的 commit 一律不碰。

### 6.1 什麼情況要合併

- **後面的 commit 是在修正 / 調整 / 還原前面的 commit**:同一個 widget、同一項樣式
  反覆改(「加了 padding」→「拿掉 padding」、「換圖示」→「再換一次」)→ 併回前面那個,
  訊息改成描述**最終結果**。前後抵銷到沒有任何 diff 的,整個消掉。
- **同一個目的被拆在多個 commit**:例如漏掉的檔案後來才補上、同一組資產分兩次加入。
- **訊息與內容不符**的 commit:併入正確的那個,或改寫訊息。

不合併的情況:

- type 或 scope 不同(`feat` 與 `refactor`、`player` 與 `playlists`)。
- 翻譯 commit 與實作 commit(翻譯永遠獨立)。
- 只是碰到同一個檔案,但目的不同、各自能獨立說明。
- 合併後 summary 會需要「and」連接兩件不相干的事。

拿不準時不合併,在回報中列為「可以考慮合併」讓使用者決定。

### 6.2 怎麼做

- 動手前確認 working tree 乾淨,並記下 `git rev-parse HEAD`(改寫前的位置)。
- 只併最新一個 commit 時用 `git commit --amend`;其他情況用非互動的 rebase:
  `GIT_SEQUENCE_EDITOR=<改寫 todo 的 script> git rebase -i <範圍的前一個 commit>`,
  在 todo 裡調整順序並標成 `fixup` / `squash` / `reword`
  (不要開互動式編輯器)。rebase 的起點不可早於 `@{u}`。
- 被依賴的仍排在前面:合併後每個 commit 單獨 checkout 都要能編譯。
- 發生衝突、或調整順序會讓中間的 commit 壞掉時:`git rebase --abort` 回到原狀,
  放棄這一組合併並在回報中說明,不要硬解。
- 完成後驗證:
  - `git diff <改寫前的 HEAD> HEAD` 必須是**空的**(只整理歷史,不改內容);
    不是空的就 `git reset --hard <改寫前的 HEAD>` 還原並回報。
  - 再跑一次 `fvm flutter analyze`。
- 沒有 upstream、或範圍內沒有可合併的 commit 時跳過這一步。

## 7. 更新 Changelog

每次 `/commit` 的最後都要更新根目錄的 `Changelog.md`,不需要使用者另外要求。
排在第 6 步之後,這樣記的是整理過的 commit。

### 7.1 內容

依 `.claude/skills/changelog/SKILL.md` 的第 1–5 步執行(蒐集 `@{u}..HEAD`、篩選合併、
分類、格式、只改 `## develop` 區塊),撰寫規則完全沿用,不在這裡另訂一套:

- 繁體中文,**每行盡量短**(約 30 字內)。
- **一行講不完就換成下一層的子條列**,不要寫成長句;子條列同樣每行約 30 字內,
  還是太長就再往下拆一層。
- 分 `feature` / `enhancement` / `analysis` 三類,沒有項目的類別省略。
- 同一件事已經在 `## develop` 裡時改寫原本那一行,不重複加。

範圍內的 commit 全部屬於略過的類型(`docs` / `ci` / `chore` / `refactor` / `test`)、
`Changelog.md` 不需要任何變動時,跳過這一步,並在回報中說明。

### 7.2 Commit

- 只 `git add Changelog.md`,訊息 `docs(changelog): ...`,排在所有 commit 的最後。
- **還沒 push 的範圍內最多一個 `docs(changelog)` commit**:已經有一個時不另開新的,
  把這次的更新併進去,訊息改成涵蓋全部內容——
  - 它就是 `HEAD` 時用 `git commit --amend`;
  - 不是時依 6.2 的非互動 rebase 把它移到最後再併入,同樣要通過 6.2 的驗證
    (改寫前後的 `git diff` 只能差在 `Changelog.md` 這次的更新)。
- 已經 push 的 `docs(changelog)` commit 不改寫,直接開新的。
- 第 2 步的檢查沒通過而停下來時,這一步也不做。

## 8. 回報

列出這次建立的 commit(hash + 訊息),一行一個,依建立順序。另外說明:

- `Changelog.md` 這次新增 / 改寫的行;沒有更新時說明原因。

- 第 6 步合併 / 改寫了哪些既有的 commit(原本的 hash 與訊息 → 併到哪一個),
  以及看起來可以合併但沒有動的。
- 沒有 commit 的檔案及原因。
- 沒有拆開的改動及原因。
- 目前領先遠端幾個 commit(提醒尚未 push)。
