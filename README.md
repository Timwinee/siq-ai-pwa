# SIQ-AI 3.0 — Mutolaa & Bozor (PWA)

**O'zbek tilida mutolaa madaniyati va sotsial intellekt rivojlantirish platformasi**

## 🚀 Live Demo

**Havola:** http://8000-ib8oz6weska0e1qqoro5q.e2b.app

## ✨ Asosiy imkoniyatlar

### 🤖 AGI Chat
- AI yordamchi (Ollama yoki WebLLM)
- Sotsial intellekt bo'yicha maslahatlar
- O'zbek tilida muloqot
- Chat tarixini saqlash

### 📚 Mutolaa jurnali
- Kitoblarni qayd qilish
- Sahifalar sonini kuzatish
- Refleksiya yozish
- AI tavsiyalari
- O'chirish va tahrirlash
- Import/Export (JSON)

### 🛒 Kitob bozori - SmartSwap
- 4 xil savdo turi:
  - 🔄 Almashish
  - 🎁 Hadya
  - ⏳ Vaqtincha (lend)
  - 💰 Sotish
- Filtrlash va qidiruv
- QR kod orqali almashish
- Kontakt ma'lumotlari
- E'lonlarni o'chirish

### 📊 Analytics
- **Sotsial intellekt radar**: 5 ko'rsatkich
  - Empatiya
  - Tinglash
  - Muloqot
  - Nazorat
  - Hamkorlik
- **Haftalik progress**: 7 kunlik grafik
- **DSI (Daily Social Intelligence)**: Kunlik ball

### 🌙 Qo'shimcha
- Dark/Light mode
- Offline ishlash (PWA)
- Ma'lumotlarni eksport/import
- Responsive dizayn
- Keyboard shortcuts (Ctrl+S)

## 🛠️ Texnologiyalar

- **Frontend**: HTML5, CSS3, JavaScript (ES6+)
- **Styling**: Tailwind CSS
- **Charts**: Chart.js
- **QR**: QRCode.js + html5-qrcode
- **AI**: Ollama / WebLLM
- **Storage**: LocalStorage
- **PWA**: Service Worker

## 📱 O'rnatish

### 1. Brauzerda ochish
```
http://8000-ib8oz6weska0e1qqoro5q.e2b.app
```

### 2. PWA sifatida o'rnatish
1. Saytga kiring
2. "📱 O'rnatish" tugmasini bosing
3. Yoki brauzer menyusidan "Add to Home Screen"

### 3. Lokal ishga tushirish
```bash
cd siq-ai-pwa
python3 -m http.server 8000
# yoki
npx http-server -p 8000
```

## 📖 Qo'llanma

### Chat bilan ishlash
1. Savolingizni yozing
2. "📨 Yuborish" tugmasini bosing yoki Enter tugmasini bosing
3. AI javobini oling
4. Chat tarixingiz avtomatik saqlanadi

### Jurnal yuritish
1. Kitob nomini kiriting
2. O'qigan sahifalar sonini kiriting
3. Refleksiya yozing (ixtiyoriy)
4. "💾 Saqlash" tugmasini bosing
5. AI tavsiya olish uchun "✨ AI Tavsiya" tugmasini bosing

### Bozorda e'lon qo'shish
1. "➕ E'lon qo'shish" tugmasini bosing
2. Ma'lumotlarni to'ldiring:
   - Kitob nomi (majburiy)
   - Savdo turi
   - Joylashuv
   - Aloqa (telefon/Telegram)
   - Narx (sotish uchun)
   - Muddat (vaqtincha uchun)
3. "💾 Saqlash" tugmasini bosing

### Ma'lumotlarni saqlash
- **Eksport**: Barcha ma'lumotlarni JSON faylga saqlash
- **Import**: JSON fayldan ma'lumotlarni yuklash
- **QR**: E'lonlarni QR kod orqali ulashish

## 🔑 Klaviatura yorliqlari

- `Enter` - Chat xabarini yuborish
- `Ctrl+S` - Barcha ma'lumotlarni eksport qilish

## 🎨 Dizayn xususiyatlari

- Zamonaviy UI/UX
- Smooth animatsiyalar
- Hover effektlari
- Dark mode support
- Mobile responsive
- Icon'lar (emoji)

## 💾 Ma'lumotlar saqlash

Barcha ma'lumotlar brauzer LocalStorage'ida saqlanadi:
- Chat tarixi (oxirgi 50 ta)
- Mutolaa jurnali
- Bozor e'lonlari
- Sotsial intellekt ko'rsatkichlari
- Timeline statistikasi

## 🔧 Muammolarni hal qilish

### AI ishlamayapti?
- Ollama o'rnatilgan bo'lsa, `http://localhost:11434` ishlab turganini tekshiring
- Yoki WebLLM internet orqali yuklanadi (bir necha daqiqa vaqt oladi)

### PWA o'rnatilmayapti?
- HTTPS yoki localhost'da ishlatilishi kerak
- Service Worker'ni brauzer qo'llab-quvvatlashi kerak
- Chrome/Edge/Safari'da ishlaydi

### Ma'lumotlar yo'qoldi?
- LocalStorage tozalangan bo'lishi mumkin
- Backup oling (Eksport funksiyasi)
- Import qiling

## 👨‍💻 Muallif

**Kushbakov Kamolidin Baxromovich**

## 📄 License

© 2025 SIQ-AI

## 🤝 Hissa qo'shish

Loyihani yaxshilash uchun:
1. Fork qiling
2. O'zgartirishlar kiriting
3. Pull request yuboring

## 📞 Aloqa

Savollar va takliflar uchun issue oching.

---

**SIQ-AI 3.0** - O'zbek yoshlarining mutolaa madaniyati va sotsial intellektini rivojlantirish uchun!

Made with ❤️ in Uzbekistan
