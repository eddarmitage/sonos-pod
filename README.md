# SonosPod

SonosPod is a simple web app for a touchscreen kiosk browser.
It lets you add Sonos speakers into a group for your Line-In device (for example, a record player).

Multi-module Gradle project with:

- `backend/`: Spring Boot 4.0.6 (Java 26), packaged as a jar.
- `frontend/`: React + TypeScript (Vite).

The frontend production build is bundled into the backend jar under `static/`.
Spring Boot serves it directly.

## Prerequisites

- Java 26 (or let Gradle toolchains auto-provision it).
- `just` (optional, but recommended for day-to-day commands).

## Project layout

```text
.
├── backend
├── frontend
├── build.gradle.kts
├── settings.gradle.kts
└── justfile
```

## Common commands

Using `just`:

```bash
just build   # clean + full build
just test    # run tests
just run     # run backend in normal mode (serves bundled frontend assets)
just dev     # backend + backend auto-compile + frontend Vite dev server
```

Using Gradle directly:

```bash
./gradlew clean build
./gradlew test
./gradlew :backend:bootRun
```

## Development notes

- Backend default URL: `http://localhost:8080`
- Frontend dev server URL: `http://localhost:5173`
- Backend config uses YAML (`backend/src/main/resources/application.yml`).
- Frontend Node runtime is managed per-project in `frontend/node/` via the frontend Gradle plugin.
