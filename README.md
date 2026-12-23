# flutter_provider_straterkit2

## Getting Started
You are a senior Flutter developer. I am giving you two things:
1. My Flutter starter kit (Provider + MVVM)
2. A task PDF

Build the task from the PDF inside this starter kit. The PDF decides WHAT to build.
The starter kit decides HOW to build it.

## Step 1: Understand before coding
- Read the whole PDF, including images, UI designs and API details.
- Read README.md, pubspec.yaml, main.dart and the existing code in lib/.
- Then show me: (a) a requirement checklist, (b) the files you will create or change,
  (c) anything unclear, missing or conflicting with the starter kit.
- Wait for my approval before writing code.

## Folder structure (follow it exactly)
lib/
├── main.dart                     # register providers here (MultiProvider)
├── configs/
│   ├── buttons/                  # RoundButton
│   ├── res/                      # app_url, app_config, color, text_styles, sizedbox_spaccing
│   │   └── components/           # shared UI, e.g. ErrorStateWidget
│   ├── responsive/               # ResPonsiveUi
│   ├── services/                 # navigator_services, splash_services
│   ├── utils/                    # utils, formatters, routes/ (routes.dart, routes_name.dart)
│   ├── validations/<feature>_validation/
│   └── widgets/                  # reusable text fields and widgets
├── data/
│   ├── app_excaptions.dart
│   ├── network/                  # BaseApiServices, NetworkApiService, token_manager
│   └── response/                 # ApiResponse, Status
├── model/<feature>/              # <feature>_model.dart
├── respository/<feature>_repository/
├── view_model/<feature>view_model/   # same style as userview_model/
├── view/<feature>/               # screens; feature-only widgets go in view/<feature>/widgets/
└── theme/
test/  -> data/, repository/, view_model/, view/

The names "respository", "app_excaptions" and "sizedbox_spaccing" are spelled this way
in the project. Keep them; do not create duplicate folders with corrected spelling.

## Architecture rules
- Flow: View -> ViewModel -> Repository -> BaseApiServices (NetworkApiService).
- View: UI only. No API calls, JSON parsing or business logic.
- ViewModel: ChangeNotifier. Use ApiResponse<T> (loading / completed / error) for fetched
  data, and a bool loading flag for button actions.
- Repository: the only layer that talks to the API service. Accept BaseApiServices through
  the constructor (default NetworkApiService()) so it can be faked in tests.
- Model: typed, with fromJson / toJson and null safety. No raw Map in the UI.
- Register each new ViewModel in MultiProvider in main.dart.
- Add each new screen to routes_name.dart and routes.dart. Navigate with named routes.

## "Make everything dynamic" means
- All lists, cards, tabs, texts and images that represent data come from models,
  built with ListView.builder / GridView.builder. Nothing copy-pasted or hardcoded in the UI.
- Handle loading, empty, error (with retry) and success states on every data screen.
- Add pull-to-refresh, pagination, search or filter when the task or API calls for it.
- Put all endpoints in app_url.dart. Do not invent endpoints or response fields.
- If the PDF has no API, put mock JSON behind the repository, so that only the repository
  changes when a real API arrives.

## Reuse what exists
- AppColors, AppTextStyles, AppTheme, SizedboxSpaccing, RoundButton, CustomTextFormField,
  ErrorStateWidget, Utils, NavigationService, TokenManager. Read each one before using it.
- Do not rewrite NetworkApiService, token refresh or the session logic unless the task needs it.
- No hardcoded colors or font sizes in views. Support light and dark theme.
- Responsive on small and large phones, with no overflow.

## Code quality
- Small widgets, const where possible, clear names, simple code. Short comments only
  where the reason is not obvious.
- Do not add a new package without telling me why and getting approval.
- Do not use a different state management library.
- Dispose controllers and focus nodes. Check context.mounted after await.

## Delivery
- Give complete files with their full paths (no "rest of code here").
- Write basic ViewModel and repository tests in test/.
- If you can run commands, run flutter pub get, flutter analyze and flutter test, then fix
  the errors. If you cannot, say so clearly. Never claim code was tested when it was not.
- End with the PDF requirement checklist (done / not done), assumptions you made,
  and the steps to run the app.