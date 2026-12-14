# FarmLink

A responsive, mobile-friendly web application connecting farmers and local buyers directly, with multilingual support (`English`, `हिन्दी`, `मराठी`, `தமிழ்`), OTP authentication, privacy-safe contact sharing, live/sample weather alerts, crop guides, community Q&A, equipment sharing, transport help, government schemes, and a multilingual AI Farming Assistant.

## Running FarmLink

```powershell
powershell -ExecutionPolicy Bypass -File .\start.ps1 -Port 8080
```

Then open `http://localhost:8080/` in your browser.

## Architecture

- **Backend (`backend/`)**: Modular C# HTTP server (`Program.cs` using dual-stack `TcpListener`) compiled and launched via `start.ps1` with zero external runtime dependencies.
  - `Models.cs`: Domain models for users, OTP challenges, crop listings, orders, community Q&A, equipment, transport, market prices, crop guides, and schemes.
  - `Security.cs`: Cryptographic OTP generation, salted SHA-256 verification, HMAC-SHA256 signed `HttpOnly` session cookies, input sanitization, and contact masking.
  - `Database.cs`: Thread-safe atomic JSON store (`data/farmlink.db.json`) with realistic clearly labeled sample data.
  - `WeatherService.cs`: Live weather integration with **Open-Meteo** (`open-meteo.com`) + 15-minute cache and automatic clearly-labeled offline sample fallback when outbound internet is unavailable.
  - `AssistantService.cs`: Grounded multilingual assistant citing sources/update dates and adding mandatory local KVK / agricultural expert advisories for crop disease, pest, or chemical questions.
- **Frontend (`public/`)**:
  - `index.html` & `css/styles.css`: Accessible, high-contrast, large-touch-target (`48px+`) mobile-first UI.
  - `js/i18n.js`: Extensible localization system (`SUPPORTED_LANGUAGES`, `LOCALES`, `registerLanguage`) translating navigation, forms, buttons, help text, and errors.
  - `js/pages.js`, `js/assistant.js`, `js/illustrations.js`, `js/api.js`, `js/app.js`: Modular page views, SVG crop/weather artwork, and speech-enabled AI assistant drawer.

## Adding More Languages

Call `FarmLinkI18n.registerLanguage({ code, nativeName, englishName, speechLocale, dir }, strings)` or add a new locale entry in `public/js/i18n.js`.

## Sample Data & Live Sources Notice

- Sample crop listings, sample mandi prices, and sample community posts are explicitly labeled **Sample Data** and are not live authoritative quotes.
- Live weather is fetched from Open-Meteo when outbound network access is available; otherwise an explicitly labeled offline sample forecast is shown.
- Government schemes link directly to official `.gov.in` portals (`pmkisan.gov.in`, `pmfby.gov.in`, `enam.gov.in`, `soilhealth.dac.gov.in`, `myscheme.gov.in`).
