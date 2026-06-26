#!/usr/bin/env python3
"""
translate.py - PathOfBuilding 日本語化スクリプト
asaitetsuya-oss/PathOfBuilding-ja

動作:
  src/i18n/ja.lua の翻訳辞書を読み込んで
  src/Classes/*.lua / src/Modules/*.lua の UI 文字列を一括置換する。

  翻訳をソースに直書きせず "後付け置換" にすることで
  upstream の変更に追従しやすくしている。

使い方:
  python translate.py            # 通常実行
  python translate.py --dry-run  # 置換件数だけ確認（ファイル書き込みなし）
  python translate.py --report   # 未翻訳文字列候補をスキャン
"""

import re
import sys
import argparse
from pathlib import Path

# ── 設定 ──────────────────────────────────────────────
DICT_FILE    = Path("src/i18n/ja.lua")
TARGET_DIRS  = [Path("src/Classes"), Path("src/Modules")]
ENCODING     = "utf-8"

# 置換対象にしない文字列パターン（誤爆防止）
EXCLUDE_PREFIXES = (
    "-- ",   # Lua コメント行
    "local ", # ローカル変数名
)
# ─────────────────────────────────────────────────────


def load_dict(path: Path) -> dict[str, str]:
    """
    src/i18n/ja.lua を読み込んで {英語: 日本語} の dict を返す。
    フォーマット:
        ["英語文字列"] = "日本語文字列",
    """
    if not path.exists():
        print(f"[ERROR] 翻訳辞書が見つかりません: {path}", file=sys.stderr)
        sys.exit(1)

    d: dict[str, str] = {}
    text = path.read_text(encoding=ENCODING)

    # シンプルな正規表現でパース
    # ["..."] = "...", の形式にマッチ
    pattern = re.compile(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*"((?:[^"\\]|\\.)*)"')
    for m in pattern.finditer(text):
        en, ja = m.group(1), m.group(2)
        d[en] = ja

    return d


def translate_file(path: Path, translations: dict[str, str], dry_run: bool) -> int:
    """
    1 ファイルを翻訳して書き込む。
    戻り値: 置換した件数
    """
    original = path.read_text(encoding=ENCODING)
    text = original
    count = 0

    for en, ja in translations.items():
        # ダブルクォートで囲まれた完全一致のみ置換
        old = f'"{en}"'
        new = f'"{ja}"'
        if old in text:
            text = text.replace(old, new)
            count += text.count(new) - original.count(new)
            # ↑ replace の戻り値だと多重カウントになるので差分で計算
            count = original.count(old)  # シンプルに元の出現回数

    if count > 0 and not dry_run:
        path.write_text(text, encoding=ENCODING)

    return count


def scan_untranslated(targets: list[Path], translations: dict[str, str]) -> list[str]:
    """
    翻訳辞書にない英語文字列候補をスキャンして返す。
    （完全網羅ではなく、よく使われるパターンのみ）
    """
    pattern = re.compile(r'(?:new\("[A-Z][^"]+Control"[^,]*,\s*[^,]*,\s*[^,]*,\s*[^,]*,\s*)"([^"]+)"')
    found: set[str] = set()

    for path in targets:
        text = path.read_text(encoding=ENCODING)
        for m in pattern.finditer(text):
            s = m.group(1)
            if s not in translations and len(s) > 2:
                found.add(s)

    return sorted(found)


def main():
    parser = argparse.ArgumentParser(description="POB 日本語化スクリプト")
    parser.add_argument("--dry-run", action="store_true", help="ファイルを書き込まずに件数だけ表示")
    parser.add_argument("--report",  action="store_true", help="未翻訳候補をスキャン")
    args = parser.parse_args()

    # 辞書ロード
    translations = load_dict(DICT_FILE)
    print(f"[translate.py] 翻訳辞書: {len(translations)} 件 ({DICT_FILE})")

    # 対象ファイル収集
    targets: list[Path] = []
    for d in TARGET_DIRS:
        if d.exists():
            targets.extend(d.glob("*.lua"))

    print(f"[translate.py] 対象ファイル: {len(targets)} 件")

    if args.report:
        untranslated = scan_untranslated(targets, translations)
        print(f"\n[未翻訳候補] {len(untranslated)} 件:")
        for s in untranslated:
            print(f'    ["{s}"] = "",')
        return

    # 翻訳実行
    total_files = 0
    total_replacements = 0

    for path in sorted(targets):
        count = translate_file(path, translations, dry_run=args.dry_run)
        if count > 0:
            mode = "(dry-run)" if args.dry_run else ""
            print(f"  {path}  +{count} {mode}")
            total_files += 1
            total_replacements += count

    mode = " [DRY RUN]" if args.dry_run else ""
    print(f"\n[translate.py] 完了{mode}: {total_files} ファイル, {total_replacements} 箇所置換")


if __name__ == "__main__":
    main()
