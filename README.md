# Cashbook Flutter (Adaptive Native UI)

## Run locally

1. Install Flutter SDK and set up iOS/Android toolchains.
2. From this folder:
```
flutter pub get
# optional: create platform folders if missing
flutter create .
flutter run
```

## Environment

Create a `.env` file in this folder:
```
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_ANON_KEY=your_anon_key_here
```

The app reads `.env` on startup and initializes Supabase if keys are present.
