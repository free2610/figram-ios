# FiGram for iOS

Norasmiy Telegram klienti — rasmiy [Telegram-iOS](https://github.com/TelegramMessenger/Telegram-iOS) kodi asosida (GPL-2.0).
**Telegram rasmiy ilovasi emas.** O'z `api_id` ingiz bilan ishlaydi.

Unofficial Telegram client based on the official Telegram-iOS source (GPL-2.0). Not affiliated with Telegram.

## Tarkib
- `TELEGRAM_IOS_COMMIT` — asos qilingan Telegram-iOS versiyasi (13.0.1, Xcode 26.6)
- `figram-ios.patch` — FiGram o'zgarishlari
- `assets/` — FiGram ikonkasi va boshqa resurslar
- `.github/workflows/build.yml` — GitHub macOS serverida IPA yig'ish

## Build
1. Repo **Settings → Secrets and variables → Actions** ga `TG_API_ID` va `TG_API_HASH` qo'shing
   ([my.telegram.org](https://my.telegram.org/apps)).
2. `main` ga push yoki **Actions → Build FiGram iOS → Run workflow**.
3. Natija **Releases** da: `FiGram-iOS.zip` (paroli — `TG_API_HASH`). Ichidagi `FiGram.ipa` ni
   Sideloadly bilan o'z Apple ID ingiz orqali imzolab o'rnating.

## FiGram o'zgarishlari (`figram-ios.patch`)
| Funksiya | Fayl |
|---|---|
| Nom "FiGram", ikonka (`assets/`) | `Telegram/BUILD`, `InfoPlist.strings` |
| Interfeysda "Telegram" → "FiGram" (Premium/Stars/Business o'zgarmaydi) | `build-system/GenerateStrings/GenerateStrings.py` |
| 🗑 O'chirilgan xabarlarni saqlash | `TelegramCore/.../AccountStateManagementUtils.swift`, `FiGram/FiGram.swift`, `StringForMessageTimestampStatus.swift` |
| 🔥 Bir martalik va taymerli xabarlarni saqlash | `StoreMessage_Telegram.swift`, `ProcessSecretChatIncomingDecryptedOperations.swift` |
| 👻 Ghost rejim | `TelegramCore/.../Network.swift` |
| Sozlamalar → FiGram | `SettingsUI/Sources/FiGramSettingsScreen.swift`, `PeerInfoScreen*` |
