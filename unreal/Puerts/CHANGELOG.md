# Changelog

This plugin is exported from `unreal/Puerts` in the `kbrizov/puerts` fork of Tencent's PuerTS by a
deterministic `git subtree split`. Nothing is committed to `ll-puerts-ue-plugin` directly: every
change, including entries here, is a commit in the fork.

## 1.0.5-ll.1 - 2026-09-28

First export. Fork `master` at `9be8e2f4`: `heitara/puerts` master `636b9548` (Tencent `b13e7537`
plus PRs #2364, #2365, #2366) and the Lunar Lizard override commit, which selects V8 11.8.172 in
`JsEnv.Build.cs` and adds a plugin-local `.clang-format`.

Requires the V8 11.8.172 backend from release `v8-11.8.172-ll.1` on this repository, unpacked to
`ThirdParty/v8_11.8.172/`: Windows libraries from the stock `puerts/backend-v8` release
`V8_11.8.172_with_new_wrap_241205`; Linux `libwee8.a` from the corrected `kbrizov/backend-v8` build
(upstream PR `puerts/backend-v8#30`).
