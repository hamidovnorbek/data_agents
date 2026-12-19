# Hermes Userbot Platform — Multi-Agent Team Qurilishi Reja

**Status:** Boshlanishdan oldin, chuqur reja
**Yaratilgan:** 2026-12-19 01:15
**Taxminiy vaqt:** 1-2 hafta aniq ishlaguncha

## Maqsad

3 ta haqiqiy Telegram foydalanuvchi hisobi (userbot) sifatida ishlaydigan, **to'liq Hermes-powered** agentlar:

1. **Shef (Hermes)** — `+998 20 034 33 69` — rahbar, routing, voice call, deep debug
2. **Muslima** — `+998 99 048 74 77` — kotiba, kalendar, email, odatlar
3. **Jasur** — `+998 99 762 04 17` — dasturchi aka, coding, deploy, git

Har agent **to'liq Hermes imkoniyatlariga ega**: 100+ skills, memory, session management, context compression, MCP tools, multi-LLM routing, dashboard monitoring, autonomy policy, delegate_task subagentlar.

## Hozirgi holat (2026-12-19 bitgan)

- ✅ 3 ta Telethon session login qilingan va saqlangan:
  - `/root/Apps/agents/leo/norbek_tl.session` (Shef, uid 9273866642)
  - `/root/Apps/agents/muslima/muslima.session` (Muslima, uid 8189241600, name: ICESOFT — rename kerak)
  - `/root/Apps/agents/sam/sam.session` (Jasur, uid 1688715508, name: Norbek Hamidov — rename kerak)
- ✅ Obsidian vault shared memory
- ✅ Shef voice call ishlaydi (`jarvis_call.py`) — alohida kod, Hermes'siz
- ✅ Eski bot (@norbek_coder_bot, @norbek_daily_bot) hamon faol — vaqtincha fallback
- ✅ Message bus (`/root/Apps/agents/archive/hermes-team-bus/bus.sqlite`) — vaqtincha ishlaydi
- ❌ **Hermes telegram_platform plugin faqat bot token qo'llaydi** — userbot (Telethon) qo'llamaydi

## Katta ishlar (ketma-ket)

### 1-bosqich: Hermes kodini chuqur o'rganish (1-2 kun)
- `/usr/local/lib/hermes-agent/hermes_plugins/telegram_platform/adapter.py` o'rganish
- Bot token bilan ulanish mexanizmini tushunish
- Gateway orchestration: sessions, routing, inbound/outbound flow
- Platform interface kontrakti (abstract class)
- Pydantic schemalar, config loader

### 2-bosqich: `telegram_userbot_platform` plugin yozish (3-5 kun)
- Yangi plugin paketi: `/usr/local/lib/hermes-agent/hermes_plugins/telegram_userbot_platform/`
- Telethon'ga adapter (bot token o'rniga session + api_id/hash)
- Core features:
  - [ ] Session loader (config orqali, re-login qilmaydi)
  - [ ] Group update handler (NewMessage event)
  - [ ] DM handler
  - [ ] Mention routing (`@username`, ism, broadcast patterns)
  - [ ] Message sender (userbot nomidan)
  - [ ] Reply, forward, edit support
  - [ ] Media (photo, video, voice) support
  - [ ] Reaction, sticker
- Platform contract bilan mos: `BasePlatform` interface
- Pydantic config schema
- Unit test + integration test

### 3-bosqich: Hermes profillarini sozlash (1 kun)
- `hermes profile create muslima --clone` → `~/.hermes/profiles/muslima/`
- `hermes profile create jasur --clone`
- Shef uchun: hozirgi `default` profilni ishlatish yoki alohida `shef` yaratish
- Har profil uchun:
  - `config.yaml` — userbot platform aktivlashtirish, session path, api credentials
  - `.env` — ANTHROPIC_API_KEY, NEURONAI_API_KEY, boshqa tool keys
  - `SOUL.md` — persona (allaqachon bor, yangilash)
  - `CLAUDE.md` — project memory

### 4-bosqich: Gateway integration (1-2 kun)
- Gateway userbot platform plugin'ni avtomatik yuklaydi
- Multi-platform gateway: har profil o'z portida ishlaydi
- Health check, metrics
- Dashboard'da userbot sessions ko'rinadi

### 5-bosqich: Shef integration (2-3 kun)
- `jarvis_call.py` **Hermes profiliga ko'chirish**:
  - Voice call Hermes gateway orqali ishlaydi
  - Tool loop Hermes'niki (barcha 100+ tool)
  - Memory Hermes-managed
  - Session compression
- O'rtacha ehtiyot: `jarvis_call.py`'ni backup qilib, parallel rivojlantirish

### 6-bosqich: Muslima & Jasur agent qurish (2 kun)
- Har profilga skillarni tanlab yuklash
- Muslima skillari: email-reading, gmail, calendar, reminders
- Jasur skillari: claude-code, git, docker, requesting-code-review
- Persona matnlari aniqlab, tuning qilib
- Test har biriga: DM va guruh

### 7-bosqich: Inter-agent communication (1 kun)
- Hermes ichida agent-to-agent protocol:
  - Delegate_task'ga o'xshash, lekin alohida gateway'lar orasida
  - HTTP yoki shared bus (SQLite)
  - Har xabar Obsidian transcriptiga
- Siz guruhda chaqirsangiz: Shef → Jasur → Muslima zanjirlar
- Siz telefonda chaqirsangiz: har agent alohida call'ga javob beradi

### 8-bosqich: Voice call har agent uchun (2-3 kun)
- `jarvis_call.py`'ni kutubxona qilib yasash: `hermes-telegram-voice`
- Har profil uni ishlatadi
- Muslima call: kotiba ovoz (NeuronAI `madina`)
- Jasur call: `jasur` ovozi
- Shef call: `kamron` (hozirgi)
- `schedule_callback` tool har biriga (bir-biriga qo'ng'iroq qilish)

### 9-bosqich: Dashboard va monitoring (1 kun)
- Hermes dashboard'da 3 agent profil ko'rinadi
- Har biri uchun: session status, memory size, recent calls
- Centralized logging
- Alert'lar (Telegram ban, API down, etc.)

### 10-bosqich: Eski kodni tozalash (1 kun)
- Bot (@norbek_coder_bot, @norbek_daily_bot) ni deprecate
- `hermes-team-bus` o'chirish
- `bot-relay` o'chirish
- Documentation yangilash

## Risk va cheklovlar

| Risk | Yumshatish |
|---|---|
| **Telegram ToS ban** (userbot spam) | Rate limit, hop cap, faqat shaxsiy ishlatish |
| **3 account bir IP** anti-fraud | Imkon bo'lsa, residential proxy har biriga |
| **Hermes code o'zgarishi** (plugin rejected) | Fork qilib, upstream'ga PR yuborish |
| **Session expiration** | Re-login yo'q bo'lsin — Telethon auto-renews |
| **2FA parolni unutish** | Barcha 2FA passwordlar Obsidian secure note'da |

## Fayllar va joylashuv

```
/root/Apps/
├── userbot/              # Hozirgi jarvis_call.py — vaqtincha
├── muslima-agent/        # Vaqtincha login session
├── jasur-agent/          # Vaqtincha login session
├── hermes-team-bus/      # Vaqtincha bus — keyin o'chadi

/usr/local/lib/hermes-agent/hermes_plugins/
├── telegram_platform/    # Hozirgi bot token plugin (saqlanadi)
└── telegram_userbot_platform/   # YANGI yoziladi

~/.hermes/
├── config.yaml           # Shef (default)
└── profiles/
    ├── muslima/
    │   ├── config.yaml
    │   ├── .env
    │   ├── SOUL.md
    │   └── skills/
    ├── jasur/
    │   ├── config.yaml
    │   ├── .env
    │   ├── SOUL.md
    │   └── skills/
    └── shef/   # ehtimol
```

## Birinchi qadam — Ertalab

1. **Hermes `telegram_platform` plugin kodini o'rganish** (asosiy entry point)
2. **Architecture decision record** (ADR) yozish — userbot plugin'ning aniq interfeysi
3. **Prototip: Muslima userbot** 1 ta guruh xabariga javob beradi (Claude Haiku)
4. **Test**: ishlaydimi? Keyingi qadam.

## Bajarilgach — Final holat

- Siz guruhda `"Jasur, yagona commit qil"` deysiz → Jasur **haqiqiy odam sifatida** javob beradi, kod yozadi, deploy qiladi
- Siz telefon qilasiz Shef'ga → Shef voice bilan muloqot qiladi, barcha Hermes tool'laridan foydalanadi
- Muslima kundalik eslatmalar yuboradi, reminders
- Hamma suhbat shared memory'da
- Siz bitta "jamoa rahbari"siz, 3 ta agent sizning qo'l ostingizda

---

**Boshlaymiz:** 2026-12-19 ertalab (~10:00 Asia/Tashkent)
