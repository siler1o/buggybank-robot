# BuggyBank Robot Framework tests

[![Regression](https://github.com/siler1o/buggybank-robot/actions/workflows/regression.yml/badge.svg)](https://github.com/siler1o/buggybank-robot/actions/workflows/regression.yml)

**Latest report:** https://siler1o.github.io/buggybank-robot/

Automated UI and API tests for [BuggyBank](https://buggybank.pages.dev), a fake online bank with 15 seeded bugs, built for QA practice.

## Layout

```
config/       Base URL per environment (prod, local)
resources/    Shared keywords: API session, demo user, browser login
tests/api/    API tests (RequestsLibrary)
tests/ui/     UI tests (SeleniumLibrary)
```

## Run

```
python -m venv .venv
.venv\Scripts\activate          # Windows; use source .venv/bin/activate on macOS/Linux
pip install -r requirements.txt
robot -d results tests/
```

Options:

| Option | Values | Default |
|---|---|---|
| `-v ENV:` | `prod`, `local` | `prod` |
| `-v MODE:` | `buggy`, `clean` | `buggy` |
| `-v BROWSER:` | any SeleniumLibrary browser, e.g. `chrome`, `headlessedge` | `headlesschrome` |

## Bug mode

BuggyBank can switch its seeded bugs on or off for each request. These tests send the mode as the `X-BuggyBank-Mode` header on API calls and as the `bb_mode` cookie in the browser.

- A test that **fails** in `buggy` mode and **passes** in `clean` mode has found a real bug.
- A test that passes in both modes either checks correct behaviour, or missed the bug.

## Credentials

There are none to manage. Each UI test creates a throwaway user through `POST /api/auth/demo` and logs in with it. No passwords are stored in this repo or in CI secrets.

## CI

`.github/workflows/regression.yml` runs the suite on every push to `main`, on weekdays at 09:00 Manila time, and on demand, where you can choose the bug mode. The Robot log and report are uploaded as an artifact and published to GitHub Pages, even when tests fail. The Pages report always shows the most recent run.

To check that the tests themselves work, open **Actions > Regression > Run workflow** and choose `clean`. With the bugs off, every test should pass. A test that fails in `clean` mode is a broken test, not a BuggyBank bug.
