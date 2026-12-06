# Google Calendar account routing

複数のGoogle accountを使う環境では、Calendar APIの認証profileを推測しない。`gws-calendar-account`が利用可能なら、rawの`gws calendar ...`ではなく必ずrouterを使う。

## Profile mapping

mappingの既定パスは`~/.config/gws-calendar-profiles.tsv`。`GWS_CALENDAR_PROFILES_FILE`で別の絶対パスを指定できる。

```text
# alias<TAB>expected-user-email<TAB>absolute-gws-config-directory
work<TAB>work@example.com<TAB>/absolute/path/to/.config/gws-work
personal<TAB>person@example.com<TAB>/absolute/path/to/.config/gws-personal
```

このファイルにtoken、OAuth client secret、passwordを書かない。含めるのはalias、認証ユーザーemail、profile directoryだけ。

## Commands

対象accountのemailが分かる場合は、emailをそのまま指定するのが最も安全。

```bash
gws-calendar-account work@example.com events list \
  --params '{"calendarId":"primary","maxResults":10}'
```

aliasを固定したsymlinkも利用できる。

```bash
gws-calendar-work events list --params '{"calendarId":"primary"}'
```

利用可能なmappingと認証状態は、secretを出さずに確認できる。

```bash
gws-calendar-account resolve
gws-calendar-account status
```

## Fail-closed invariants

routerはAPI実行前に次を検証する。

- accountまたはaliasがmappingに一意に存在する
- profile directoryが存在する
- `gws auth status`のuserがmappingのexpected userと完全一致する
- access tokenとrefresh tokenが有効である
- Calendar OAuth scopeが存在する
- ambientなtoken、Service Account、OAuth client環境変数を解除し、選択したconfig directoryだけを使う

account未指定、unknown account、user不一致、token無効、scope不足では`gws calendar`を起動しない。対象accountが依頼から確定できなければユーザーに確認する。

`gws schema calendar.<resource>.<method>`は認証profileに依存しないためrawの`gws schema`で確認し、実際のCalendar API callだけrouter経由にする。
