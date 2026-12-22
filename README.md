# AXORA Machinery Trading LLC – Website (Flutter Web)

A premium industrial corporate website and product catalogue built with
Flutter Web, Provider and GoRouter. The design takes its cues from large
industrial-manufacturer sites (full-bleed machinery photography, bold
condensed uppercase headlines, image-led product divisions, restrained
navigation). The layout, wording and code are original.

---

## 1. Features

| Area | What's included |
|---|---|
| Pages | Home, Products, Product details (`/products/:id`), Category (`/categories/:categoryId`), About Us, Our Services, Contact, 404 |
| Catalogue | 19 demo products in 6 categories, each with ID, name, category, short and detailed description, photo, technical specifications, availability, optional price and a featured flag |
| Search & filters | Keyword search (all words must match), category chips, availability filter, result count, clear filters. The category page has its own search |
| WhatsApp | Icon on **every** product card, plus CTAs on product pages, the nav bar, a floating button and the contact page. Product enquiries carry the product name automatically |
| Navigation | GoRouter named routes, deep links, browser back/forward, clean URLs (no `#`), refresh-safe pages, 404 page, breadcrumbs |
| State | `ProductProvider`, `CategoryProvider`, `ContactProvider` (ChangeNotifier), using `Consumer`/`watch`, `Selector` and `select` |
| Responsive | Desktop full nav and 3–4 column grid · tablet compact nav and 2–3 columns · mobile hamburger drawer and 1–2 columns |
| UX states | Loading, error (with retry), empty results, product or category not found |

---

## 2. Brand and design system (taken from the logo)

| Role | Colour | Where it comes from |
|---|---|---|
| Primary: graphite steel | `#353C47` (dark `#1F242B`, deep `#15191E`) | "AXORA" wordmark |
| Secondary: copper | `#A85F2C` (bright `#C47A3D`) | Gear half and the "MACHINERY TRADING LLC" line |
| Accent: brushed silver | `#B9BBBD` | Left gear half |
| Neutrals | `#FFFFFF`, `#F4F5F6`, `#E1E3E6` | Clean industrial backgrounds |
| WhatsApp | `#25D366` / `#128C7E` | Used only on WhatsApp actions |

The copper is slightly darkened from the logo so that white button text meets
4.8:1 contrast.

* **Type:** *Barlow Condensed* for headlines (bold, uppercase, matches the
  squared logo lettering) and *Barlow* for body text, via `google_fonts`.
* **Shapes:** square buttons, cards and inputs with no large rounded corners.
  Thin borders, hover lift and image zoom.
* All theme code lives in `lib/core/theme/` (`app_colors.dart`,
  `app_theme.dart`).

Logo files in `assets/images/`:
* `logo.png` is the full logo with a transparent background (nav bar).
* `logo_mark.png` is the gear mark only. The footer shows it next to a typeset
  wordmark, because the graphite letters would disappear on a dark background.

---

## 3. Project structure

```
lib/
  main.dart                    # path URL strategy + runApp
  app.dart                     # MultiProvider + MaterialApp.router
  core/
    constants/app_constants.dart   # company details, WhatsApp number, links
    theme/                         # colours, ThemeData, text styles
    routes/                        # GoRouter config, route names/paths
    services/whatsapp_service.dart # ALL WhatsApp logic
    services/link_service.dart     # phone, email, map, social links
    utils/                         # responsive breakpoints, validators, formatters, image URLs
    widgets/                       # reusable UI (WhatsApp button, image, headers…)
  data/
    models/                        # Product, ProductCategory, ContactEnquiry
    repositories/                  # interfaces + demo implementations
    demo_data/                     # demo products, categories, company copy
  providers/                       # Product / Category / Contact providers
  features/
    home/ products/ categories/ about/ services/ contact/   (pages + widgets)
  shared/
    layouts/                       # SiteShell (nav + drawer + FAB), PageScroll
    widgets/                       # nav bar, footer, banner, breadcrumbs, CTA, 404
web/                               # index.html (splash), manifest, icons, rewrite files
test/core_logic_test.dart          # WhatsApp, filtering, data and validator tests
```

---

## 4. Getting started

You already created the project at `D:\Vineeth\Projects\axoramt_website`.

1. Copy these folders and files into that folder, replacing the generated ones:
   `lib/`, `assets/`, `web/`, `test/`, `pubspec.yaml`,
   `analysis_options.yaml`, `README.md`.
2. **Delete `test/widget_test.dart`** if it is still there. The default test
   refers to `MyApp`, which no longer exists, and would fail.
3. Install packages and check the code:
   ```bash
   flutter pub get
   dart format lib test
   flutter analyze
   flutter test
   ```
   If `pub get` reports a version conflict with your Flutter SDK, run
   `flutter pub upgrade --major-versions`. The code needs Flutter 3.27 or
   newer (Dart 3.6 or newer).
4. Run it:
   ```bash
   flutter run -d chrome --dart-define=WHATSAPP_NUMBER=9715XXXXXXXX
   ```

---

## 5. Configuration (do this before going live)

All placeholder company data is marked **DEMO** in
`lib/core/constants/app_constants.dart`.

| Setting | How |
|---|---|
| **WhatsApp number** | Pass `--dart-define=WHATSAPP_NUMBER=<country code + number, digits only>` to `flutter run` / `flutter build`, or change the `defaultValue`. Until you do, the demo value `000000000000` makes WhatsApp report an invalid number. |
| Phone, email, address, hours | `AppConstants` |
| Social links | `AppConstants.linkedInUrl` etc. |
| Products | `lib/data/demo_data/demo_products.dart`. Ids must be unique and URL-safe (they appear in `/products/<id>`) |
| Categories | `lib/data/demo_data/demo_categories.dart`. `isMajorDivision: true` puts a category in the homepage divisions (the first 4 are shown) |
| About, services, statistics, history | `lib/data/demo_data/company_content.dart`. The figures (15+ years, 500+ machines, the timeline) are **placeholders**: replace them with real facts |
| Prices | Optional `price` on a product. `null` shows "Price on request". Prices use Indian digit grouping with the symbol from `AppConstants.currencySymbol` |

### Images
All photos are bundled in `assets/images/` (demo photos from Unsplash, free
licence), so nothing depends on an outside image server. To use your own,
replace a file under the same name. Page photo paths are listed in
`lib/core/utils/image_urls.dart` and `lib/core/constants/app_constants.dart`.
`AppNetworkImage` still accepts an Unsplash photo id too.

### Home hero video
The hero plays `assets/videos/hero.mp4` (`hero_mobile.mp4` on phones), muted and
looping. `assets/images/hero_poster.jpg` shows until it starts. To use AXORA's
own footage, replace those three files under the same names (H.264 MP4, no audio,
ideally under 5 MB). Current clips: Mixkit 4010, 4125 and 2250 (Stock Video Free
License, commercial use allowed).

The footer says "Product images are illustrative". Remove that line once
you're showing real product photos.

### Contact form
`DemoEnquiryRepository` **only simulates** sending. The form validates and
shows a success state, but nothing is delivered anywhere. Before launch:
* implement `EnquiryRepository` with a call to your own backend or a form
  service, and
* **never** put API keys or SMTP passwords in Flutter code, because everything
  in a web build can be read by visitors. Keep secrets on the server.

Until then, visitors can use **Send via WhatsApp**, which opens WhatsApp
with the filled-in form. That works now, with no backend.

### Map
`MapPlaceholder` shows a styled placeholder and an "Open in Google Maps"
button for the address. You can replace it with an embedded map once the
address is final.

---

## 6. WhatsApp integration

`lib/core/services/whatsapp_service.dart` is the **only** place that builds
WhatsApp links. Widgets use `WhatsAppEnquiryButton`, which calls:

| Method | Purpose |
|---|---|
| `openGeneralEnquiry()` | Generic "I'd like to know more" chat |
| `openProductEnquiry(Product product)` | Chat prefilled with the product name and ID |
| `generateMessage(Product product)` | `Hello, I am interested in your <Product>. Please share more details, pricing and availability.` |
| `generateWhatsAppUrl(String message)` | `https://wa.me/<digits>?text=<Uri.encodeComponent(message)>` |

`wa.me` opens the WhatsApp app on phones and WhatsApp Web or Desktop on
computers. Links open in a new tab, so the website stays open.

---

## 7. Build and deploy

```bash
flutter build web --release --dart-define=WHATSAPP_NUMBER=9715XXXXXXXX
```
Upload the contents of `build/web/`.

**Clean URLs need one server rule:** every unknown path must return
`index.html`. Otherwise refreshing `/products/ax-ce-001` gives a 404.

* **Apache / cPanel:** `web/.htaccess` is included and is copied into
  `build/web` automatically.
* **Netlify:** `web/_redirects` is included.
* **Firebase Hosting** (`firebase.json`):
  ```json
  { "hosting": { "public": "build/web",
      "rewrites": [ { "source": "**", "destination": "/index.html" } ] } }
  ```
* **Vercel** (`vercel.json`, output directory `build/web`):
  ```json
  { "rewrites": [ { "source": "/(.*)", "destination": "/index.html" } ] }
  ```
* **Nginx:** `location / { try_files $uri $uri/ /index.html; }`
* **Sub-folder hosting** (e.g. `example.com/site/`): build with
  `--base-href /site/` and adjust the rewrite base.
* **Static host with no rewrites at all:** in `lib/main.dart`, replace
  `usePathUrlStrategy()` with nothing (Flutter's default hash URLs, `/#/products/...`).

---

## 8. Go-live checklist

- [ ] Real WhatsApp number set via `--dart-define`
- [ ] Phone, email, address, hours and social links updated
- [ ] Demo statistics and history replaced with real facts
- [ ] Real products, specifications and photos added
- [ ] Contact form connected to a real backend
- [ ] Server rewrite rule in place (test a refresh on a product page)
- [ ] `flutter analyze` and `flutter test` pass
