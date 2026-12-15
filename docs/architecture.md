# Architecture

## Current delivery boundary

The first delivery is an offline session recorder. A user explicitly starts, pauses, resumes, and finishes a session. GPS samples are written locally as they arrive, so loss of network access does not interrupt recording. No account is required for local sessions; cloud access remains gated on a configured authentication provider.

## Layers

- `lib/app`: app bootstrap, router, and adaptive dark theme.
- `lib/core/database`: Drift schema and local database setup.
- `lib/core/platform`: typed location and motion interfaces; the first location adapter uses Geolocator.
- `lib/features/session/domain`: immutable session/location contracts and lifecycle rules.
- `lib/features/session/data`: Drift-backed repository implementation.
- `lib/features/session/presentation`: Riverpod state and session screen.

UI code depends on session state and repository abstractions, not native APIs or SQL tables. Platform services return typed values with UTC timestamps. Session IDs are UUIDs. Raw samples are retained separately from future, versioned analysis.

## Background location

Android uses Geolocator's location foreground service and persistent notification. iOS declares only location usage descriptions and the location background mode needed for an explicitly active session. Location permission and system location services are checked before starting. A denied or insufficient permission is surfaced to the user; recording is not reported as active when the stream cannot start.

Background execution remains subject to Android vendor battery policies and iOS suspension/termination behavior. Automated CI and desktop tests do not establish device-level reliability; real-device tests are required before claiming that recording survives screen lock or process interruption.

## Local data

Drift stores session state and each raw GPS sample in SQLite. Timestamps are represented as UTC epoch microseconds to avoid local-time ambiguity. The session row and samples are not deleted when the app is offline. Schema changes must use explicit Drift migrations.

## Deferred integrations

Supabase authentication, outbox/chunk upload, maps, motion sensors, segmentation, and analytics are not part of this first slice. Cloud sync must be idempotent and preserve local data until server confirmation. It requires a Supabase project and policy design; no credentials or production data are included here.
