# Changelog

## 1.0.0

Initial Hex release of `jido_chat_telegram`.

### Features

- Adds the Telegram adapter package for `jido_chat`.
- Provides the canonical `Jido.Chat.Telegram.Adapter` implementation backed by `ExGram`.
- Supports Telegram-specific extensions, streaming responses, and ingress helpers.

<!-- changelog -->

## [v1.3.0](https://github.com/agentjido/jido_chat_telegram/compare/v1.2.1...v1.3.0) (2026-12-24)




### Features:

* stream: render safe Telegram markdown drafts (#38) by mikehostetler

* telegram: support additional inbound media types (#33) by mikehostetler

### Bug Fixes:

* deps: depend on jido_chat 1.3 from Hex (#69) by mikehostetler

* telegram: distinguish forum topics from ordinary replies (#67) by Julien

* telegram: normalize thread IDs before ExGram delivery (#58) by Jad Tarabay

* preserve incoming Telegram audio roles (#56) by Jad Tarabay

* preserve incoming Telegram reply context (#55) by mikehostetler

* deps: update Decimal to 3.1.2 for CVE-2026-97853 by mikehostetler

* deps: update Zoi and compatible Jido dependencies by mikehostetler

* deps: update mint for security advisory by mikehostetler

* telegram: infer MIME type for photos (#36) by mikehostetler

## [v1.2.1](https://github.com/agentjido/jido_chat_telegram/compare/v1.2.0...v1.2.1) (2026-08-07)




### Bug Fixes:

* remove Req dependency override by mikehostetler

## [v1.2.0](https://github.com/agentjido/jido_chat_telegram/compare/v1.1.0...v1.2.0) (2026-08-06)




### Features:

* telegram: expose fetch_media/2 and read photo captions as message text (#31) by Jad Tarabay

* telegram: add rich message support via sendRichMessage (#28) by Jad Tarabay

* support Telegram file downloads (#26) by mikehostetler

## [v1.1.0](https://github.com/agentjido/jido_chat_telegram/compare/v1.0.0...v1.1.0) (2026-05-28)




### Features:

* support Telegram ingress subscriptions by mikehostetler

### Bug Fixes:

* refresh jido_chat dependency and tests by mikehostetler

* infer telegram parse_mode from canonical format (#15) by Julien
