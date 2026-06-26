-- src/i18n/ja.lua
-- PathOfBuilding 日本語化辞書
-- asaitetsuya-oss/PathOfBuilding-ja
--
-- フォーマット:
--   ["英語文字列"] = "日本語文字列",
--
-- ルール:
--   ・ ^7 ^1 などのカラーコードはそのまま保持すること
--   ・ %s %d などの書式指定子はそのまま保持すること
--   ・ \n は改行なのでそのまま保持すること
--   ・ 翻訳しないほうがよい固有名詞（スキル名など）は空のままにする
--
-- ファイル構成:
--   ja.lua          ← このファイル（UI テキスト）
--   skills_ja.lua   ← スキル名・アイテム名（別管理）

return {

-- ============================================================
-- ImportTab.lua / キャラクターインポート
-- ============================================================

    ["Character Import"]        = "キャラクターインポート",
    ["Build Sharing"]           = "ビルド共有",

    -- ステータス
    ["^7Character import status: "] = "^7インポート状態: ",
    ["Idle"]                    = "待機中",
    ["Retrieving character list..."] = "キャラクターリスト取得中...",
    ["Retrieving character passive tree..."] = "パッシブツリー取得中...",
    ["Retrieving character items..."]        = "アイテム取得中...",
    ["^7Character list successfully retrieved."] = "^7キャラクターリスト取得完了",

    -- アカウント入力フェーズ
    ["^7To start importing a character, enter the character's account name:"] =
        "^7キャラクターをインポートするにはアカウント名を入力してください:",
    ["^7Note: if the account name contains non-ASCII characters it must be pasted into the textbox,\nnot typed manually."] =
        "^7注意: アカウント名に非ASCII文字が含まれる場合は手入力ではなくペーストしてください",
    ["^1Missing discriminator e.g. #1234"] = "^1識別子が不足しています（例: #1234）",
    ["Missing discriminator e.g. "] = "識別子が不足しています（例: ",

    -- ボタン
    ["Start"]           = "開始",
    ["Retry"]           = "再試行",
    ["Cancel"]          = "キャンセル",
    ["Privacy Settings"] = "プライバシー設定",
    ["Go"]              = "実行",
    ["Close"]           = "閉じる",
    ["Generate"]        = "コード生成",
    ["Copy"]            = "コピー",
    ["Share"]           = "共有",
    ["Import"]          = "インポート",

    -- キャラクター選択フェーズ
    ["^7Choose character to import data from:"] = "^7インポートするキャラクターを選択:",
    ["^7League:"] = "^7リーグ:",
    ["^7Import:"] = "^7インポート:",
    ["Passive Tree and Jewels"] = "パッシブツリーとジュエル",
    ["Items and Skills"]        = "アイテムとスキル",
    ["Delete jewels:"]          = "ジュエル削除:",
    ["Delete skills:"]          = "スキル削除:",
    ["Delete equipment:"]       = "装備削除:",
    ["Ignore weapon swap:"]     = "武器スワップ無視:",
    ["^7Tip: After you finish importing a character, make sure you update the bandit choice,\nas it cannot be imported."] =
        "^7ヒント: インポート後はバンディットの選択を手動で設定してください（インポート不可）",

    -- ビルド共有
    ["^7Generate a code to share this build with other Path of Building users:"] =
        "^7このビルドを他のユーザーと共有するコードを生成します:",
    ["Export Support"]  = "サポートをエクスポート",
    ["^7Note: this code can be very long; you can use 'Share' to shrink it."] =
        "^7注意: コードは非常に長くなる場合があります。「共有」を使うと短縮できます",
    ["^7To import a build, enter URL or code here:"] = "^7ビルドをインポートするには URL またはコードを入力:",
    ["Import to this build"]    = "このビルドに上書きインポート",
    ["Import to a new build"]   = "新しいビルドとしてインポート",
    ["Import as comparison"]    = "比較用ビルドとしてインポート",
    ["Creating link..."]        = "リンク作成中...",
    ["Retrieving paste.."]      = "取得中..",

    -- エラーメッセージ
    ["^1Sign-in is required."]              = "^1サインインが必要です",
    ["^1Account profile is private."]       = "^1アカウントプロフィールが非公開です",
    ["^1Account name is incorrect."]        = "^1アカウント名が正しくありません",
    ["^1The account has no characters to import."] = "^1インポートできるキャラクターがありません",
    ["^1Failed to retrieve character data, try again."] = "^1キャラクターデータの取得に失敗しました。再試行してください",
    ["^2Passive tree and jewels successfully imported."] = "^2パッシブツリーとジュエルのインポート完了",
    ["^2Items and skills successfully imported."]        = "^2アイテムとスキルのインポート完了",

    -- 確認ダイアログ
    ["Character Import"] = "キャラクターインポート",
    ["Importing the passive tree will overwrite your current tree."] =
        "パッシブツリーをインポートすると現在のツリーが上書きされます",
    ["Build Import"] = "ビルドインポート",
    ["Import Error"] = "インポートエラー",
    ["Failed to import build for comparison."] = "比較用ビルドのインポートに失敗しました",

-- ============================================================
-- Build.lua / メイン画面・サイドバー
-- ============================================================

    -- スキル設定ラベル
    ["^7Skill:"]         = "^7スキル:",
    ["^7Skill part:"]    = "^7スキルパート:",
    ["^7Stages:"]        = "^7ステージ数:",
    ["^7Active Mines:"]  = "^7設置マイン数:",
    ["^7Minion:"]        = "^7ミニオン:",
    ["^7Minion skill:"]  = "^7ミニオンスキル:",
    ["Manage Spectres..."] = "スペクターを管理...",

    -- ステータス表示
    ["Unreserved Life"]         = "未リザーブ ライフ",
    ["Unreserved Mana"]         = "未リザーブ マナ",
    ["Unreserved Energy Shield"] = "未リザーブ エナジーシールド",
    ["Life"]            = "ライフ",
    ["Mana"]            = "マナ",
    ["Energy Shield"]   = "エナジーシールド",
    ["Ward"]            = "ウォード",
    ["Evasion"]         = "回避",
    ["Armour"]          = "アーマー",
    ["Resistances"]     = "耐性",

    -- キャラクタータブ
    ["^7Character:"]     = "^7キャラクター:",
    ["^7Level:"]         = "^7レベル:",
    ["^7Class:"]         = "^7クラス:",
    ["^7Bandit:"]        = "^7バンディット:",
    ["^7Ascendancy:"]    = "^7アセンダンシー:",
    ["^7Pantheon:"]      = "^7パンテオン:",
    ["None"]             = "なし",
    ["Kill All"]         = "全員倒す",

-- ============================================================
-- ItemsTab.lua / アイテムタブ
-- ============================================================

    ["Items"]           = "アイテム",
    ["Item Sets"]       = "アイテムセット",
    ["New Item Set"]    = "新しいアイテムセット",
    ["Delete Item Set"] = "アイテムセット削除",
    ["Rename Item Set"] = "アイテムセット名変更",

    -- スロット名
    ["Helmet"]          = "ヘルメット",
    ["Body Armour"]     = "ボディアーマー",
    ["Gloves"]          = "グローブ",
    ["Boots"]           = "ブーツ",
    ["Amulet"]          = "アミュレット",
    ["Ring 1"]          = "リング 1",
    ["Ring 2"]          = "リング 2",
    ["Belt"]            = "ベルト",
    ["Weapon 1"]        = "武器 1",
    ["Weapon 2"]        = "武器 2",
    ["Weapon 1 Swap"]   = "武器 1 スワップ",
    ["Weapon 2 Swap"]   = "武器 2 スワップ",

    -- アイテム操作
    ["Paste item"]      = "アイテムを貼り付け",
    ["Add item"]        = "アイテムを追加",
    ["Delete item"]     = "アイテムを削除",
    ["Copy item"]       = "アイテムをコピー",
    ["Craft item"]      = "アイテムをクラフト",
    ["Find similar items on trade"] = "トレードで類似アイテムを検索",
    ["Quality:"]        = "品質:",
    ["Item Level:"]     = "アイテムレベル:",
    ["Corrupted"]       = "腐敗済み",
    ["Mirrored"]        = "ミラー済み",
    ["Fractured"]       = "断片化",
    ["Synthesised"]     = "合成済み",

-- ============================================================
-- SkillsTab.lua / スキルタブ
-- ============================================================

    ["Skills"]          = "スキル",
    ["Add skill group"] = "スキルグループを追加",
    ["Delete skill group"] = "スキルグループを削除",
    ["Label:"]          = "ラベル:",
    ["Slot:"]           = "スロット:",
    ["Enabled"]         = "有効",
    ["Include in Full DPS"] = "全DPSに含める",
    ["Count:"]          = "数:",

-- ============================================================
-- TreeTab.lua / パッシブツリータブ
-- ============================================================

    ["Tree"]            = "ツリー",
    ["Reset tree"]      = "ツリーをリセット",
    ["Import tree"]     = "ツリーをインポート",
    ["Export tree"]     = "ツリーをエクスポート",
    ["Nodes allocated:"] = "割り当てノード数:",
    ["Points used:"]    = "使用ポイント:",
    ["Ascendancy points used:"] = "アセンダンシーポイント使用数:",
    ["Show node power"] = "ノードパワーを表示",
    ["Compare tree"]    = "ツリーを比較",
    ["Search:"]         = "検索:",

-- ============================================================
-- CalcTab.lua / 計算タブ
-- ============================================================

    ["Calcs"]           = "計算",
    ["Configuration"]   = "設定",
    ["Config"]          = "設定",

    -- 設定項目
    ["Enemy Level:"]    = "敵レベル:",
    ["Enemy is a Boss:"] = "敵はボス:",
    ["Sirus"]           = "サイラス",
    ["Guardian/Pinnacle"] = "ガーディアン/ピナクル",
    ["Uber Pinnacle"]   = "ウーバーピナクル",
    ["Player is the Culprit"] = "プレイヤーが犯人",
    ["Totem is the Culprit"]  = "トーテムが犯人",

    ["Multipliers:"]    = "乗数:",
    ["Charges:"]        = "チャージ:",
    ["Endurance Charges:"] = "エンデュランスチャージ:",
    ["Frenzy Charges:"]    = "フレンジーチャージ:",
    ["Power Charges:"]     = "パワーチャージ:",

    -- フラグ
    ["Are you Leeching?"]  = "ライフリーチ中？",
    ["Are you Ignited?"]   = "炎上中？",
    ["Are you Bleeding?"]  = "出血中？",
    ["Are you Poisoned?"]  = "毒状態？",
    ["Are you on Full Life?"]  = "ライフが満タン？",
    ["Are you on Low Life?"]   = "ライフが低い？",
    ["Are you on Full Energy Shield?"] = "ESが満タン？",
    ["Have you been Hit Recently?"]    = "最近攻撃を受けた？",
    ["Have you Killed Recently?"]      = "最近キルした？",
    ["Is the Enemy Rare or Unique?"]   = "敵はレアまたはユニーク？",
    ["Is the Enemy Slowed?"]           = "敵は鈍化中？",
    ["Is the Enemy Burning?"]          = "敵は燃焼中？",
    ["Is the Enemy Chilled?"]          = "敵は冷却中？",
    ["Is the Enemy Frozen?"]           = "敵は凍結中？",
    ["Is the Enemy Shocked?"]          = "敵はショック中？",
    ["Is the Enemy Bleeding?"]         = "敵は出血中？",
    ["Is the Enemy Poisoned?"]         = "敵は毒状態？",
    ["Is the Enemy Cursed?"]           = "敵は呪い中？",

-- ============================================================
-- NotesTab.lua / ノートタブ
-- ============================================================

    ["Notes"]           = "ノート",

-- ============================================================
-- CompareTab.lua / 比較タブ
-- ============================================================

    ["Compare"]         = "比較",

-- ============================================================
-- PartyTab.lua / パーティータブ
-- ============================================================

    ["Party"]           = "パーティー",

-- ============================================================
-- 共通 UI 要素
-- ============================================================

    -- 共通ボタン・ラベル
    ["OK"]              = "OK",
    ["Yes"]             = "はい",
    ["No"]              = "いいえ",
    ["Done"]            = "完了",
    ["Apply"]           = "適用",
    ["Reset"]           = "リセット",
    ["Save"]            = "保存",
    ["Load"]            = "読み込み",
    ["New"]             = "新規",
    ["Delete"]          = "削除",
    ["Rename"]          = "名前変更",
    ["Search"]          = "検索",
    ["Clear"]           = "クリア",
    ["Sort"]            = "ソート",
    ["Filter"]          = "フィルター",
    ["Enable"]          = "有効化",
    ["Disable"]         = "無効化",
    ["Show"]            = "表示",
    ["Hide"]            = "非表示",
    ["More info"]       = "詳細情報",

    -- セクションヘッダー
    ["Offence"]         = "攻撃",
    ["Defence"]         = "防御",
    ["Misc"]            = "その他",
    ["Auras"]           = "オーラ",
    ["Curses"]          = "呪い",
    ["Minions"]         = "ミニオン",
    ["Totems"]          = "トーテム",
    ["Traps"]           = "トラップ",
    ["Mines"]           = "マイン",

    -- ツールチップ汎用
    ["^7Tip: "]         = "^7ヒント: ",
    ["^8Tip: "]         = "^8ヒント: ",

-- ============================================================
-- Main.lua / メインウィンドウ
-- ============================================================

    ["Path of Building"] = "Path of Building (日本語版)",
    ["New build"]        = "新しいビルド",
    ["Open build"]       = "ビルドを開く",
    ["Save build"]       = "ビルドを保存",
    ["Save build as"]    = "名前を付けてビルドを保存",
    ["Import/Export build"] = "ビルドのインポート/エクスポート",
    ["Close build"]      = "ビルドを閉じる",
    ["Exit"]             = "終了",
    ["Settings"]         = "設定",
    ["Check for update"] = "アップデートを確認",
    ["About"]            = "このソフトウェアについて",

    -- 更新関連
    ["Checking for update..."] = "アップデートを確認中...",
    ["Applying update..."]     = "アップデートを適用中...",
    ["Update available!"]      = "アップデートがあります！",
    ["Up to date!"]            = "最新バージョンです",
    ["Update"]                 = "アップデート",

-- ============================================================
-- Launch.lua / 起動・更新
-- ============================================================

    ["Initialising..."]  = "初期化中...",
    ["Checking..."]      = "確認中...",
    ["Downloading..."]   = "ダウンロード中...",
    ["Installing..."]    = "インストール中...",
    ["Updating..."]      = "更新中...",

}
