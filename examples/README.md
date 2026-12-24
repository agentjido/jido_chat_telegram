# Examples

These scripts run against the real Telegram Bot API and leave messages in the
test chat so you can inspect them in Telegram Desktop. Each one refuses to run
unless `RUN_LIVE_TELEGRAM_TESTS=true` is set.

Both read `TELEGRAM_BOT_TOKEN` and `TELEGRAM_TEST_CHAT_ID` from the environment
or from `.env` at the project root. See `.env.example`.

| Script | What it sends |
| --- | --- |
| [`live_proof.exs`](live_proof.exs) | A Jido Flow that sends a summary message, a photo and a poll through the Telegram Actions. |
| [`text_api_proof.exs`](text_api_proof.exs) | `Jido.Chat.send_text/4` and `Jido.Chat.stream_text/4` with draft and edit streaming. |

Run one from the project root:

```sh
MIX_ENV=test RUN_LIVE_TELEGRAM_TESTS=true mix run examples/live_proof.exs
```
