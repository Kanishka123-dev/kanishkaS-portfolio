# Kanishka S — Flutter Web Portfolio

A portfolio site built as a real Flutter Web app, designed around your own
craft: the page reads like a Dart `build()` method typing itself into
existence, with sections named after their own widget constructors
(`AboutSection()`, `ExperienceSection()`...). Dark IDE-style background,
warm amber accent, teal secondary accent, monospace labels for anything
code-flavoured.

## Run it locally

1. Install the Flutter SDK if you don't have it: https://docs.flutter.dev/get-started/install
2. Unzip this project, then from the project folder run:
   ```
   flutter pub get
   flutter run -d chrome
   ```
   This opens the site in Chrome with hot reload.

## Build for deployment

```
flutter build web --release
```
This outputs a static site to `build/web/`. Deploy that folder to any
static host — GitHub Pages, Netlify, Vercel, or Firebase Hosting all work
well and are free for a portfolio site.

## Editing your content

All resume content — name, about text, jobs, education, skills, tools,
contact info — lives in **one file**: `lib/data/portfolio_data.dart`.
Edit that file and nothing else to update the site with new roles,
projects, or details.

## Project structure

```
lib/
  main.dart                    – app entry point, assembles all sections
  theme/app_theme.dart         – colors, type styles, responsive breakpoints
  data/portfolio_data.dart     – all your resume content (edit this)
  widgets/
    nav_bar.dart               – top navigation
    hero_section.dart          – animated "typing code" hero
    section_header.dart        – shared section title component
    about_section.dart
    experience_section.dart
    education_section.dart
    skills_section.dart
    contact_footer.dart
```

## Notes

- Fully responsive: mobile, tablet, and desktop layouts are handled via
  breakpoints in `app_theme.dart`.
- Uses `google_fonts` (Sora for display, Inter for body, JetBrains Mono
  for code-styled labels) and `url_launcher` for the email/phone/LinkedIn
  links in the footer.
- To swap the accent colors, edit `AppColors.signal` (amber) and
  `AppColors.teal` in `lib/theme/app_theme.dart` — every other file
  references these tokens, so the whole site updates from one place.
