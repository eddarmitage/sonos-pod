set shell := ["bash", "-cu"]

default:
    @just --list

build:
    ./gradlew clean build

test:
    ./gradlew test

run:
    ./gradlew --console=plain :backend:bootRun

dev:
    @trap 'kill $$BACKEND_PID $$COMPILE_PID $$FRONTEND_PID' EXIT INT TERM; \
    ./gradlew --console=plain :frontend:installFrontend; \
    ./gradlew --console=plain :backend:bootRun & BACKEND_PID=$$!; \
    ./gradlew --console=plain --continuous :backend:compileJava & COMPILE_PID=$$!; \
    (cd frontend && ./node/bin/node ./node_modules/vite/bin/vite.js) & FRONTEND_PID=$$!; \
    wait
