# Changelog

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.

## [8.0.0-pumpt.0](https://github.com/PUMPT-AI-Labs/speech-recognition) (2026-05-20) — PUMPT-AI-Labs fork

PUMPT-AI-Labs fork of upstream v7.0.1, migrated to Capacitor 8. Will be retired when upstream ships a Cap 8 release ([upstream issue #126](https://github.com/capacitor-community/speech-recognition/issues/126)).

### Breaking Changes

- Renamed npm package to `@pumpt-ai-labs/capacitor-speech-recognition`.
- Renamed podspec to `PumptCapacitorSpeechRecognition.podspec`.
- Peer dep `@capacitor/core` raised to `>=8.0.0`. Existing Capacitor 7 consumers cannot install this fork — stay on upstream v7.0.1.
- iOS deployment target 14.0 → 15.0 (per Capacitor 8 baseline).
- Android: AGP 8.7.2 → 8.13.0, `compileSdk` 35 → 36, `minSdkVersion` 23 → 24, `targetSdkVersion` 35 → 36, Java 21.

### Notes

- Plugin Swift + Java source code is unchanged from upstream v7.0.1 (the Capacitor plugin API is source-compatible 7→8 for our usage).
- TypeScript bumped to `~5.8.0` to align with PUMPT mobile SPA anchor.

### [7.0.1](https://github.com/capacitor-community/speech-recognition/compare/v7.0.0...v7.0.1) (2025-06-09)


### Bug Fixes

* gracefully handle AVAudioSession conflict when mic is busy ([#116](https://github.com/capacitor-community/speech-recognition/issues/116)) ([36cc033](https://github.com/capacitor-community/speech-recognition/commit/36cc0333c69ab676eb057f81cec2e9be22398cc9))

## [7.0.0](https://github.com/capacitor-community/speech-recognition/compare/v6.0.1...v7.0.0) (2025-03-25)


### ⚠ BREAKING CHANGES

* This plugin now only supports Capacitor 7.

### Features

* update to Capacitor 7 ([#114](https://github.com/capacitor-community/speech-recognition/issues/114)) ([bb13bee](https://github.com/capacitor-community/speech-recognition/commit/bb13beec20410b6d3b2e4192cf9fa14cc55c3360))

### [6.0.1](https://github.com/capacitor-community/speech-recognition/compare/v6.0.0...v6.0.1) (2024-06-28)


### Bug Fixes

* **ios:** proper isListening return ([#103](https://github.com/capacitor-community/speech-recognition/issues/103)) ([daf40a7](https://github.com/capacitor-community/speech-recognition/commit/daf40a73fda9b1caa5e84df41bf15ff687617742))

## [6.0.0](https://github.com/capacitor-community/speech-recognition/compare/v5.1.0...v6.0.0) (2024-06-07)


### ⚠ BREAKING CHANGES

* Remove deprecated permission methods (#94)
* Update to Capacitor 6 (#86)
* use correct name on rollup (#93)

### Features

* Remove deprecated permission methods ([#94](https://github.com/capacitor-community/speech-recognition/issues/94)) ([77d89b8](https://github.com/capacitor-community/speech-recognition/commit/77d89b86117a9e1adc88abfafc8c9327ea5fef8d))
* Update to Capacitor 6 ([#86](https://github.com/capacitor-community/speech-recognition/issues/86)) ([8e2f62b](https://github.com/capacitor-community/speech-recognition/commit/8e2f62b5ed37fdb8acf33c31b4e7157d03a47739))


### Bug Fixes

* correct since for isListening and listeningState ([#92](https://github.com/capacitor-community/speech-recognition/issues/92)) ([8b9445c](https://github.com/capacitor-community/speech-recognition/commit/8b9445caf09093422d761c6b3f91ed330d273047))
* **ios:** add missing listeningState stopped cases ([#95](https://github.com/capacitor-community/speech-recognition/issues/95)) ([19f98d1](https://github.com/capacitor-community/speech-recognition/commit/19f98d13b6a9454373a7d1af57e83f49fa823174))
* use correct name on rollup ([#93](https://github.com/capacitor-community/speech-recognition/issues/93)) ([d8fefbc](https://github.com/capacitor-community/speech-recognition/commit/d8fefbc13594c7949e3bc687355c7308d9f90d8d))

## [5.1.0](https://github.com/capacitor-community/speech-recognition/compare/v5.0.0...v5.1.0) (2024-03-27)


### Features

* add `isListening` method and `listeningState` listener ([#83](https://github.com/capacitor-community/speech-recognition/issues/83)) ([5a9b532](https://github.com/capacitor-community/speech-recognition/commit/5a9b532f316df7585b94e65bff77b642df5eb32e))

# Changelog

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.
