# Changelog

This plugin is `unreal/Puerts` of the `kbrizov/puerts` fork of Tencent's PuerTS. Each version is one
commit here that holds that folder as it was on the fork's `master`, made by the fork's export
script; the versions up to `1.0.5-ll.2` carry the folder's commit history as well. Nothing is
committed to `ll-puerts-ue-plugin` directly: every change, including entries here, is a commit in
the fork.

## 1.0.5-ll.3 - 2026-12-03

Fork `master` at `499be589`. No change to the plugin's code: this version differs from `1.0.5-ll.2`
in this file alone.

It is the first version made by the fork's export script as it is since `499be589`: one commit that
holds `unreal/Puerts` as it is on the fork's `master`, on top of what was here. Up to `1.0.5-ll.2` an
export rebuilt the folder's whole commit history from the fork's.

Requires the same V8 11.8.172 backend as `1.0.5-ll.1`, from release `v8-11.8.172-ll.1`.

## 1.0.5-ll.2 - 2026-12-03

Fork `master` at `80f29a36`. Since `1.0.5-ll.1`:

- **Tencent's `unreal-2.0.x` up to `96ead7ec` (2026-11-12) is merged** (`bde4a4e9`). For the plugin
  that is 21 fixes, among them: `Puerts.Gen` no longer generates the editor's dynamic types twice on
  UE 5.8; the bindings of a recompiled Blueprint or an edited user defined struct are refreshed in
  the editor; a crash on garbage collection in mixin; an unbound delegate throws where it asserted;
  an argument of the wrong type throws in several places where it was read unchecked; module loading
  and timers behave more like Node's; the C# build helper's output path no longer depends on how the
  plugin's folder is reached.
- **Fixed: no `Failed to bind native function` warnings for a TypeScript class that inherits an Unreal
  class** (`af70a6b9`). When the engine duplicated such a class for reinstancing, the copy logged
  one warning for each function of the class; the copy's functions are no longer marked native.
- The Lunar Lizard changes of `1.0.5-ll.1` are unchanged: V8 11.8.172 selected in
  `JsEnv.Build.cs`, the plugin-local `.clang-format`, TypeScript reserved words escaped in generated
  declarations.

Checked on this tree: it builds for the UE 5.8 editor with V8 11.8.172, Tencent's `Puerts.Functional`
tests pass there (19), and `unreal/Puerts/Source` passes upstream's format check.

Requires the same V8 11.8.172 backend as `1.0.5-ll.1`, from release `v8-11.8.172-ll.1`.

## 1.0.5-ll.1 - 2026-09-28

First export. Fork `master` at `9be8e2f4`: `heitara/puerts` master `636b9548` (Tencent `b13e7537`
plus PRs #2364, #2365, #2366) and the Lunar Lizard override commit, which selects V8 11.8.172 in
`JsEnv.Build.cs` and adds a plugin-local `.clang-format`.

Requires the V8 11.8.172 backend from release `v8-11.8.172-ll.1` on this repository, unpacked to
`ThirdParty/v8_11.8.172/`: Windows libraries from the stock `puerts/backend-v8` release
`V8_11.8.172_with_new_wrap_241205`; Linux `libwee8.a` from the corrected `kbrizov/backend-v8` build
(upstream PR `puerts/backend-v8#30`).
