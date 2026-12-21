# Changelog

All notable changes to `k-codec-msgpack` follow [SemVer 2.0.0](https://semver.org/) and the K ecosystem versioning policy.

## [0.3.0] - 2026-12-22

### Added
- Added `write_int`, `write_nil`, `write_bool`, `write_str`, `write_bin`, `write_array_header`, and `write_map_header` encoders.
- Extended `decode_value` to decode signed `int8`/`int16`/`int32` (`0xd0..0xd2`) and 16/32-bit array/map headers (`0xdc..0xdf`).

### Changed
- Unrolled width decoding and encoding paths in `decode_value` and `write_uint`.

## [0.2.2] - 2026-12-21

### Performance & Verification
- Extreme pure-K performance optimization pass (`inline fn` hot-path inlining, `as!` zero-overhead casts, branchless/hoisted arithmetic, and bounds-check elimination).
- Upgraded `k.kcl` build & CI profile to native LTO (`k build -O3 --lto --cpu=native --offline --locked`) and native `-O3` E2E task (`k test --build -O3 --offline --locked`).
- Verified **100.00%** real `clang --coverage` + `llvm-cov` `.k` E2E line coverage and dual-bound TLC 1.7.4 formal verification (`PASS x2`).
- Verified Apple M6 head-to-head benchmark: **1.16× faster** than maximally-optimized Rust (`rustc -C opt-level=3 -C target-cpu=native -C lto=fat -C codegen-units=1 -C panic=abort`) with bit-identical `acc = 239704780778862272`.

## [0.2.1] - 2026-12-20

### Changed
- Achieved **100.00% E2E `.k` source-line coverage** (28/28 executable lines via `clang --coverage` + `llvm-cov`).
- Added complete bilingual documentation (`README.md` in English + `README.zh-CN.md` in Simplified Chinese) under the MIT License.
- Re-verified `k task ci`, dual-bound TLC 1.7.4 formal proofs, source mutation counterexample, and consumer SemVer installation on K `>=0.8.5`.

## [0.2.0] - 2026-12-20

### Changed
- Upgraded package toolchain baseline to pure K `>=0.8.5` (`edition = "2026"`).
- Added declarative `tasks` (`fmt`, `check`, `test`, `verify`, `build`, `ci`) in `k.kcl`.
- Re-verified E2E tests, finite-domain oracle, dual-bound TLC 1.7.4 proofs, source mutation counterexample, and consumer `k add` installation.
- Tagged historical `v0.1.0` (`87b04b5ea677`) and release `v0.2.0` for SemVer version evolution.

## [0.1.0] - 2026-12-12

### Added
- Initial verified pure-K implementation (`87b04b5ea677`) with E2E test and bounded TLC contract verification.
