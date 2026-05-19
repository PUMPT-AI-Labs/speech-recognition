# FORK NOTES — PUMPT-AI-Labs / speech-recognition

**Read this before changing anything in this repo.** This file exists because the PUMPT codebase's CLAUDE.md mandates verbose context comments so future LLMs and humans can reason about why decisions were made without re-deriving them.

## What this repo is

A **temporary fork** of [`capacitor-community/speech-recognition`](https://github.com/capacitor-community/speech-recognition) v7.0.1 (2025-06-09), migrated to support **Capacitor 8**.

The fork lives at `PUMPT-AI-Labs/speech-recognition` and is consumed by PUMPT's Provider mobile SPA (`latest/code/pumpt-professionals/` in `PUMPT-AI-Labs/pumpt-qc-alt-artifacts`).

## Why the fork exists

**2026-05-20 incident chain that led here**:

1. Customer SPA (`pumpt-ai-client`) crashed on iOS Simulator — incident `97CEAB39-1D37-4F16-A2A0-B03AC13A317C`. Root cause: `@ebarooni/capacitor-calendar` v7.2.0's `ImplementationHelper.eventToJSObject(_:)` force-unwraps a nullable Swift field, fires `_assertionFailure` → `EXC_BREAKPOINT` (SIGTRAP). The trap kills the process BEFORE the JS bridge can return, so the TS `try/catch` in `NativeCalendarService` can't recover.

2. The calendar plugin's fix shipped in `@ebarooni/capacitor-calendar@8.0.1` (2025-12-26). The 8.x line requires **Capacitor 8**.

3. PUMPT's mobile SPAs were anchored to **Capacitor 7.4.x** per CLAUDE.md DLO 38 (2026-05-17 audit). DLO 38's documented reasoning ("`@capacitor-firebase/*` family peer-dep on Firebase 11") was already stale by 2026-05-20 — `@capacitor-firebase/messaging@8.0.0` shipped 2025-12-18 with Firebase 12 support.

4. CEO challenged the DLO 38 anchor decision: "Why aren't we upgrading? Is it less than 15 days old?" Capacitor 8.0.0 was released 2025-12-08 — **163 days old**, well past the dependabot `semver-major-days: 30` cooldown floor.

5. Audit of the Capacitor 8 ecosystem on 2026-05-20 found exactly ONE blocker: **`@capacitor-community/speech-recognition` had no Cap 8 release** (latest v7.0.1, upstream issue #126 open).

6. Three options considered: (a) fork + patch, (b) replace with maintained alternative, (c) drop the feature. CEO chose option (a): **fork + maintain until upstream catches up**, per the user instruction "Option A until official or popular/industry standard is available."

This fork is the result.

## Who consumes the fork

The Provider mobile SPA only. Specifically:

- `latest/code/pumpt-professionals/package.json` declares `"@capacitor-community/speech-recognition": "github:PUMPT-AI-Labs/speech-recognition#v8.0.0-pumpt.0"` (or a similar git-URL dep).
- `latest/code/pumpt-professionals/src/app/speech-to-text.service.ts` imports `import { SpeechRecognition } from '@capacitor-community/speech-recognition'`.
- The single consumer of that service is `latest/code/pumpt-professionals/src/app/dashboard/docs/docs-editor.page.ts` (press-and-hold dictation for provider job notes).
- Customer SPA does NOT consume this plugin — Customer SPA's voice surface is the ElevenLabs Concierge agent, not on-device STT.

## Why the package name stays the upstream value

The npm `name` in `package.json` is kept as `@capacitor-community/speech-recognition` even though we're forked. Reason:

- Git-URL installs resolve the dep BY THE NAME DECLARED IN THE INSTALLED PACKAGE. If the fork's package.json says `name: "@capacitor-community/speech-recognition"`, then `npm install github:PUMPT-AI-Labs/speech-recognition#v8.0.0-pumpt.0` installs it AS `@capacitor-community/speech-recognition`.
- The consuming code's `import { SpeechRecognition } from '@capacitor-community/speech-recognition'` resolves to the fork without any code change.
- Renaming the package would force code changes in every consumer + force CocoaPods cache invalidation on every dev machine + change the iOS pod name — none of which is worth it for a temporary fork.

Same reasoning for the podspec filename (`CapacitorCommunitySpeechRecognition.podspec`) and the iOS pod name (`s.name = 'CapacitorCommunitySpeechRecognition'`). All kept upstream so the fork is a true drop-in replacement.

## Migration delta from upstream v7.0.1

Minimal — everything that doesn't HAVE to change is left alone.

### `package.json`
- `version`: `7.0.1` → `8.0.0-pumpt.0` (pre-release semver so PUMPT consumers can pin exact).
- `description`: tagged as fork.
- `contributors`: added "PUMPT AI Labs (Capacitor 8 fork)".
- `repository.url`: PUMPT-AI-Labs/speech-recognition.git.
- `bugs.url`: PUMPT-AI-Labs/speech-recognition/issues.
- `keywords`: added `capacitor-8` + `pumpt-ai-labs-fork`.
- `devDependencies`: `@capacitor/{android,cli,core,ios}` from `^7.0.0` to `^8.0.0`.
- `devDependencies`: `typescript` from `4.1.5` to `~5.8.0` (matches PUMPT mobile SPA anchor).
- `peerDependencies`: `@capacitor/core` from `>=7.0.0` to `>=8.0.0`.

### `CapacitorCommunitySpeechRecognition.podspec`
- `s.ios.deployment_target` from `'14.0'` to `'15.0'` (Cap 8 baseline).
- File header expanded with fork-context block.
- Pod name + filename UNCHANGED.

### `android/build.gradle`
- `classpath 'com.android.tools.build:gradle:8.7.2'` → `8.13.0`.
- `compileSdk` from `35` to `36` (Android 16 baseline per Cap 8).
- `minSdkVersion` from `23` to `24` (Cap 8 baseline, Android 7.0+).
- `targetSdkVersion` from `35` to `36`.
- Property syntax: `=` form for `compileSdk`, `namespace`, `minifyEnabled`, `abortOnError`, `sourceCompatibility`, `targetCompatibility`, `testInstrumentationRunner` per Cap 8 migration guide deprecation of space-assignment.
- `compileOptions`: Java 21 retained.

### Native source code
- `ios/Plugin/Plugin.swift` — UNCHANGED. Uses `CAPPlugin` + `CAPPluginCall` which are source-compatible 7 → 8 per Capacitor's plugin migration docs.
- `android/src/main/java/com/getcapacitor/community/speechrecognition/*.java` — UNCHANGED. Pure Java, no Kotlin migration concerns.

## When to retire this fork

When upstream `capacitor-community/speech-recognition` ships its own Cap 8 release (currently tracked at [upstream issue #126](https://github.com/capacitor-community/speech-recognition/issues/126)):

1. PUMPT consumers update their `package.json` from `"github:PUMPT-AI-Labs/speech-recognition#v8.0.0-pumpt.0"` back to `"^X.Y.Z"` (registry).
2. Archive this fork's `master` branch (keep the repo as historical record + the migration commit serves as a reference impl for the upstream PR).
3. Update PUMPT's CLAUDE.md DLO 38 to record the upstream version + retirement of the fork.
4. Close the upstream issue #126 with thanks (and link to this fork as a reference).

## What this fork does NOT include

- **No npm publish.** Consumers install via git URL only. The `@capacitor-community/speech-recognition` package name is the upstream's; we don't squat the registry.
- **No upstream PR yet** (filed manually — requires login). The migration is small enough that the maintainers can adopt it directly when they have time.
- **No code-level improvements.** This fork is a Capacitor-version compatibility bump, nothing else. Bug fixes + features go upstream first.

## Maintenance discipline

Every change to this fork's `master` branch MUST:
1. Have a rationale in the commit message linking to either an upstream issue or a PUMPT incident ID.
2. NOT diverge from upstream beyond what's strictly necessary for Cap 8 compatibility. Larger divergence = harder to retire the fork.
3. Be tagged with a fresh `v8.0.0-pumpt.N` semver suffix so PUMPT consumers can pin exact.

## Reference links

- Upstream repo: https://github.com/capacitor-community/speech-recognition
- Upstream Cap 8 tracking issue: https://github.com/capacitor-community/speech-recognition/issues/126
- Capacitor 8 plugin migration guide: https://capacitorjs.com/docs/updating/plugins/8-0
- Capacitor 8 release notes: https://github.com/ionic-team/capacitor/releases/tag/8.0.0
- PUMPT crash incident that triggered this: `97CEAB39-1D37-4F16-A2A0-B03AC13A317C` (2026-05-20)
- PUMPT CLAUDE.md DLO 38 (framework anchors): see PUMPT repo
- PUMPT CLAUDE.md per-wave freshen audit (mandatory pre-step): see PUMPT repo
