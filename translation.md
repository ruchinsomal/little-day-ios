# Little Day translation reference

This file is the human-readable copy reference for the app’s `.strings` catalogs. The catalogs under `LocaleBloomApp/Resources` are what the app loads at runtime. Keep the same keys in English (`en`), Spanish (`es`), and French (`fr`).

English is the meaning reference. The translated lines below are the current approved app copy; revise all three columns together when copy changes.

| Key | English (`en`) | Spanish (`es`) | French (`fr`) |
| --- | --- | --- | --- |
| `app_name` | Little Day | Un buen día | Petit jour |
| `tagline` | A softer start, every day | Empieza con calma, cada día | Un départ en douceur, chaque jour |
| `daily_moment` | YOUR DAILY MOMENT | TU MOMENTO DE HOY | VOTRE MOMENT DU JOUR |
| `welcome_title` | Make room\nfor good things. | Haz espacio\npara lo bueno. | Faites place\naux belles choses. |
| `welcome_subtitle` | Small steps count. You’re right where you need to be. | Cada paso cuenta. Estás justo donde debes estar. | Chaque petit pas compte. Vous êtes à votre place. |
| `streak_label` | 3 day check-in streak | 3 días seguidos | 3 jours de suite |
| `language_title` | Your language | Tu idioma | Votre langue |
| `language_subtitle` | A little change, a more familiar space. | Un pequeño cambio, un espacio más cercano. | Un petit changement, un espace plus familier. |
| `explore_title` | A moment for you | Un momento para ti | Un instant pour vous |
| `explore_subtitle` | Pick what feels right today. | Elige lo que te apetezca hoy. | Choisissez ce qui vous fait du bien. |
| `action_journal` | Daily notes | Notas del día | Petites notes |
| `action_journal_detail` | A few words to clear your mind | Escribe unas palabras y despeja tu mente | Quelques mots pour alléger l’esprit |
| `action_mood` | Mood check-in | ¿Cómo te sientes? | Votre humeur |
| `action_mood_detail` | Notice how you’re feeling | Presta atención a tus emociones | Prenez le temps de la remarquer |
| `tip_title` | A gentle reminder | Un recordatorio amable | Un doux rappel |
| `tip_body` | You don’t need to do it all today. One small thing is enough. | No tienes que hacerlo todo hoy. Una cosa pequeña basta. | Vous n’avez pas tout à faire aujourd’hui. Une petite chose suffit. |
| `tab_home` | Home | Inicio | Accueil |
| `tab_discover` | Explore | Explorar | Explorer |
| `tab_profile` | You | Tú | Vous |

## Adding another locale

1. Create a matching `<locale>.lproj/Localizable.strings` catalog under `LocaleBloomApp/Resources`.
2. Translate every key above and preserve intentional line breaks in `welcome_title`.
3. Add the locale to the language choices in `HomeView.swift` and to the Xcode target’s supported localizations.
4. Update the README and this reference with the new language.
