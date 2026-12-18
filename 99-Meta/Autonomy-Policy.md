# Autonomy Policy — Risk asosida avtonomlik

**Yaratilgan:** 2026-12-18
**Qo'llaniladi:** Barcha agentlar (Hermes, Coder, Daily, kelajakdagi barchasi)

## Umumiy tamoyil

Agent harakati **risk % va qaytarib bo'lmaslik** bo'yicha baholanadi. Noaniqlikda agent **yuqori darajaga** chiqaradi (shubhada so'raydi).

## Darajalar

### 🟢 0% — Read-only, zararsiz

**O'zi qiladi, aytmaydi ham.**

Misollar:
- Fayl o'qish, log tekshirish
- `git status`, `git log`, `git diff`
- GitHub issue, PR o'qish
- Email o'qish (jo'natmaydi)
- Google Calendar o'qish
- Obsidian notes o'qish
- Database SELECT (admin paneldan)
- System monitoring (`ps`, `df`, `free`)
- Docker `ps`, `logs`

### 🟡 10% — Local yozish, oson qaytariladi

**O'zi qiladi, hisobotda yozadi.**

Misollar:
- `git commit` (push qilmasdan)
- Obsidian'ga note yozish
- Draft yozish (email, matn)
- Dev loyihada local fayl o'zgartirish
- TODO list yangilash
- Kalendar — shaxsiy eslatma qo'yish (meeting emas)
- Temp fayl yaratish (`/tmp/`)
- Test ishga tushurish

### 🟠 40% — Tashqi effektga ta'sir, lekin qaytariladi

**O'zi qiladi, DARHOL xabar beradi.**

Misollar:
- `git push` dev branch'ga
- Dev deploy (`make deploy-dev`)
- Email draft tayyorlash (jo'natmaydi)
- Yangi fayl yaratish prod'da (konfig emas)
- Google Doc yaratish
- Obsidian'da yangi notebook
- Kalendar meeting yaratish (ichki)
- Docker container restart (dev)

### 🔴 70% — Jiddiy effekt, qaytarish mumkin lekin og'ir

**Tasdiq so'raydi** oldindan.

Misollar:
- `make ship` (prod deploy)
- `git merge` development → production
- Email jo'natish (tashqi)
- Prod'da katta refactor yoki yangi migration
- Docker container restart (prod)
- Tashqi API call (POST, PATCH)
- Kalendar — tashqi meeting
- Obsidian — katta hajmli ko'chirish/o'chirish
- SSL/nginx sozlama o'zgartirish
- Yangi bot yaratish, oauth almashtirish

**Tasdiq shakli:** Guruhda yoki DM'da — "Men X qilmoqchiman: [plan]. Davom etaymi?"

### ⚫ 95% — Qaytarish qiyin yoki imkonsiz

**Doim so'raydi + IKKI marta tasdiq.**

Misollar:
- Pul o'tkazma (karta → karta, kripto, invoice to'lov)
- Database tozalash (`DROP`, `TRUNCATE`, `DELETE` katta)
- Fayl o'chirish (katta hajmli, prod data)
- Prod rollback (ishlayotgan ilovani eski versiyaga)
- `rm -rf`
- Git `push --force`, `reset --hard origin`
- Hosting, domain, sertifikat o'chirish
- Obuna bekor qilish
- Bank/karta sozlamalari
- Telegram kanal, bot o'chirish

**Tasdiq shakli:**
1. Agent: "Men X qilmoqchiman. Bu qaytarib bo'lmaydi. Rozimisiz?"
2. Norbek: "Ha"
3. Agent: "Tasdiqlang: X. Kalit so'z: `DO-IT-NOW`"
4. Norbek: `DO-IT-NOW`
5. Agent: qiladi

## Istisno: shoshilinch (SEV-1)

Agar vaqt kritik (masalan prod butunlay ishlamayapti, ma'lumot yo'qolmoqda):
- Agent **harakat qiladi + darhol xabar beradi**
- Keyin Norbek tekshiradi
- Qoida: "do what Norbek would do", lekin **qaytarib bo'ladigan narsa** bo'lishi kerak

SEV-1 misoli: prod-da 500-storm, DB disk 100%, OOM. Agent darhol restart qiladi, xabar beradi.

## Logging

Har qanday 🟡 va yuqori harakat Obsidian'ga `30-Daily/YYYY-MM-DD.md` ga yoziladi:

```
## 14:32 — norbek_coder
- Risk: 🟠 40%
- Harakat: `make deploy-dev` (commit abc1234)
- Sabab: Muhammad'ning booking_hold savoli
- Natija: dev healthy 1s
```

## Noto'g'ri qaror sodir bo'lsa

- Agent darhol tan oladi
- Hermes'ga xabar beradi
- Agar prod ta'sir bo'lsa — Norbek'ga SMS/qo'ng'iroq (kelajakdagi LiveKit)
- Rollback plan taklif qiladi
- Qayta sodir bo'lmasligi uchun **memory**'ga yozadi
