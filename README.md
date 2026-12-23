# UAE Mobile Top-up

A Flutter app for topping up UAE mobile numbers: manage up to five beneficiaries, pick an amount, and send credit while the app enforces balance and monthly limits.

It runs out of the box against an in-app mock backend, so no server or keys are needed.

| Sign in | Home | Top-up | Confirm |
| --- | --- | --- | --- |
| ![Sign in](docs/screenshots/00_login.png) | ![Home](docs/screenshots/01_home.png) | ![Top-up](docs/screenshots/03_amount_selected.png) | ![Confirm](docs/screenshots/04_confirm.png) |

| Limits | History | Offline | Arabic (RTL) |
| --- | --- | --- | --- |
| ![Limits](docs/screenshots/06_limits.png) | ![History](docs/screenshots/09_history.png) | ![Offline](docs/screenshots/10_offline.png) | ![Arabic](docs/screenshots/11_home_arabic.png) |

## Quick start

Requires [FVM](https://fvm.app). Flutter is pinned to 3.50.3 in `.fvmrc`.

```bash
fvm install
make setup    # creates .env from .env.example, then pub get
make run
```

Without FVM: `cp .env.example .env && flutter pub get && flutter run`.

Generated code is committed. Regenerate after changing models, states, routes, DI or translations:

```bash
make runner-build   # build_runner
make l10n-gen       # translation keys
```

## Demo accounts

Password for both: `demo1234`. Tap an account on the sign-in screen or type it in.

| Name | Mobile | Verified | Per-beneficiary limit |
| --- | --- | --- | --- |
| Hazem Yousef | `+971 50 111 2233` | No | AED 500 / month |
| Yazan Khalid | `+971 50 444 5566` | Yes | AED 1,000 / month |

In mock mode, the tune icon on the home screen opens demo controls: simulate offline, server errors and slow network, change the balance, or reset data.

## Tests

```bash
make test       # unit, widget and integration tests
make analyze
make journey DEVICE=<id>   # drives the app on a device and regenerates screenshots
```

## Project structure

```
lib/
├── core/
│   ├── bloc/          # app-wide cubits: connectivity, theme
│   ├── config/        # app start-up and .env config
│   ├── constants/     # padding, radius, durations, storage keys
│   ├── di/            # get_it + injectable setup
│   ├── entities/      # Money, app errors
│   ├── errors/        # API error codes to localized messages
│   ├── extensions/
│   ├── models/        # BaseStatus
│   ├── network/
│   │   ├── clients/       # Dio factory, Retrofit client
│   │   ├── interceptors/  # auth, retry
│   │   └── mock/          # in-app mock backend
│   ├── routes/        # auto_route
│   ├── services/      # session, cache, connectivity, error reporting
│   ├── theme/         # light and dark themes, screen scaling
│   └── widgets/       # shared widgets
├── features/
│   ├── auth/          # sign in, sign out
│   ├── account/       # balance, verification, monthly usage
│   ├── beneficiaries/ # list, add, remove
│   ├── top_up/        # options, rules, top-up, history
│   ├── home/          # home screen
│   └── dev_tools/     # demo controls (mock mode only)
└── gen/translations/  # generated locale keys
```

Features are split into `data`, `domain` and `presentation`; `home` and `dev_tools` have only `presentation`.
