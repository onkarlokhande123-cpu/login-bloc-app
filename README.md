# Flutter Login Form — BLoC State Management

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State%20Management-BLoC-4A47B1)
![License](https://img.shields.io/badge/license-MIT-green)

A login screen built to demonstrate how BLoC manages **form submission, async
loading, success, and error states** — without a single `setState` call. The
form itself is dumb; every decision (is this valid? is it loading? did it
succeed?) is made in one place and expressed as a distinct state.

## Features

- Email + password fields with a Login button
- Client-side validation: both fields required, email must contain `@`,
  password must be at least 6 characters
- A real loading state — the button becomes a spinner and disables itself
  while the (simulated) login request is in flight
- SnackBar feedback for both success and every validation/error case

## Architecture — the BLoC flow

```
Login Button (tap)
    │  dispatches
    ▼
Event    LoginSubmitted(email, password)
    │  handled by
    ▼
LoginBloc    validates → LoginLoading → simulated call → LoginSuccess / LoginError
    │  emits
    ▼
State    LoginInitial | LoginLoading | LoginSuccess | LoginError(message)
    │  rebuilds
    ▼
UI
```

Unlike a counter, a login form has states that mean fundamentally different
things — "loading" isn't just a flag on a value, it changes what the entire
screen looks like. So `LoginState` is modeled as **four separate classes**
rather than one class with a status enum: `LoginError` is the only state that
carries a `message`, `LoginLoading` is the only one that means "show a
spinner." The UI uses Dart's `is` checks (`state is LoginLoading`) to decide
what to render, and never touches validation logic directly.

## Tech stack

- [Flutter](https://flutter.dev) (Dart)
- [flutter_bloc](https://pub.dev/packages/flutter_bloc) — state management
- [equatable](https://pub.dev/packages/equatable) — value equality for events/states

## Project structure

```
lib/
├── main.dart                   # entry point, wires up BlocProvider
├── bloc/
│   ├── login_event.dart        # LoginSubmitted(email, password)
│   ├── login_state.dart        # Initial / Loading / Success / Error
│   └── login_bloc.dart         # validation + simulated login call
├── screens/
│   └── login_screen.dart       # BlocListener (SnackBars) + BlocBuilder (spinner)
└── widgets/
    └── app_text_field.dart     # shared styled TextField for email/password
```

## Getting started

```bash
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
flutter pub get
flutter run
```

## Screenshots

| Empty form | Loading | Error | Success |
|---|---|---|---|
| ![Empty](docs/screenshots/empty.png) | ![Loading](docs/screenshots/loading.png) | ![Error](docs/screenshots/error.png) | ![Success](docs/screenshots/success.png) |

_Add your screenshots to `docs/screenshots/` and update the paths above._

## What I learned

- Modeling state as a closed set of classes instead of one class with flags —
  and why that makes invalid combinations (e.g. "loading" *and* "has an
  error message") impossible to represent by construction
- Handling an async operation inside a BLoC event handler (`await` before
  the final `emit`) without blocking the UI thread
- Keeping `TextEditingController`s in the widget layer while keeping all
  decision-making in the bloc — the bloc never touches `BuildContext`

## Possible improvements

- Replace the simulated delay with a real authentication API call
- Add unit tests for `LoginBloc` using the `bloc_test` package, covering
  every validation branch
- Add a "remember me" / persisted session state
- Real-time field validation as the user types, instead of only on submit

## License

This project is available under the MIT License.
