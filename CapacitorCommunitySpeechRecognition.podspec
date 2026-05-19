# ==============================================================================
# CapacitorCommunitySpeechRecognition.podspec — PUMPT-AI-Labs fork (2026-05-20).
#
# WHY THIS FORK EXISTS:
#   Upstream `@capacitor-community/speech-recognition` shipped v7.0.1 (2025-06-09)
#   and has not released a Capacitor 8 build. PUMPT's two mobile SPAs
#   (`pumpt-ai-client` + `pumpt-professionals`) need Capacitor 8 to pick up
#   ~5 months of ecosystem fixes including a Swift force-unwrap crash in
#   `@ebarooni/capacitor-calendar` v7.2.0 (incident 97CEAB39-1D37-4F16-A2A0-
#   B03AC13A317C, 2026-05-20). Without this fork the Pro SPA blocks the
#   whole-org Cap 8 upgrade because no other plugin in its dependency tree
#   lacks a Cap 8 release. Upstream tracking: https://github.com/capacitor-
#   community/speech-recognition/issues/126.
#
# WHY THE POD NAME + FILENAME STAY THE UPSTREAM VALUE:
#   We deliberately keep `s.name = 'CapacitorCommunitySpeechRecognition'`
#   and the upstream filename so this fork is a drop-in replacement for
#   consumers. The `import { SpeechRecognition } from '@capacitor-community/
#   speech-recognition'` statements in PUMPT's SpeechToTextService never
#   change. `cap sync ios` resolves the pod via the package.json's
#   `capacitor.ios.src` block, finds this podspec at the package root, and
#   adds the pod entry with the upstream name. Renaming would force a code
#   change in every consumer + force CocoaPods cache invalidation on every
#   dev machine — not worth it for a temporary fork.
#
# THE ONLY MEANINGFUL DELTA HERE vs upstream v7.0.1:
#   - `s.ios.deployment_target` raised from '14.0' to '15.0' per Capacitor 8
#     baseline (https://capacitorjs.com/docs/updating/plugins/8-0). iOS 15
#     was released September 2021 — covers ~99% of the iOS install base in
#     2026 per Apple's published numbers.
#   - Plugin Swift source (ios/Plugin/Plugin.swift) is UNCHANGED. The
#     CAPPlugin / CAPPluginCall API is source-compatible 7 -> 8 for our
#     usage. No native code migration required.
#
# WHEN TO RETIRE THIS FORK:
#   When upstream issue #126 ships (= when upstream publishes its own Cap 8
#   release), update PUMPT's package.json dep back to the upstream package
#   on the registry, delete this fork's master branch (keep the repo as
#   historical record), update DLO 38 if the per-wave freshen audit notes
#   the upstream version.
# ==============================================================================
require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))

Pod::Spec.new do |s|
  s.name = 'CapacitorCommunitySpeechRecognition'
  s.version = package['version']
  s.summary = package['description']
  s.license = package['license']
  s.homepage = package['repository']['url']
  s.author = package['author']
  s.source = { :git => package['repository']['url'], :tag => s.version.to_s }
  s.source_files = 'ios/Plugin/**/*.{swift,h,m,c,cc,mm,cpp}'
  # Bumped 14.0 -> 15.0 per Capacitor 8 plugin baseline. See file header.
  s.ios.deployment_target = '15.0'
  s.dependency 'Capacitor'
  s.swift_version = '5.1'
end
