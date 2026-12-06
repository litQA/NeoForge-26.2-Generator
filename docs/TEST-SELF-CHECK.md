# Self-check

Checks executed before delivery.

## Build

- `gradlew build` completes with no errors and no warnings that affect generation.
- `build/dist/generator-26.2.zip` is produced by `pluginZip`.
- `verifyPluginZip` reports no delivery-only entries inside the archive.

## Metadata

- `plugin.json` declares id `generator-26.2`, the 2026.3 short version `2026003`, and the exact `202600349611` build.
- The three generator entry points exist and share `buildfileversion: 26.2.0.95`.
- The NeoForge flavor imports `datapack-26.2.x`.

## Formats

- Data pack template renders `min_format` and `max_format` as 107.1.
- Resource pack template renders `min_format` and `max_format` as 88.0.

## Workspace

- The workspace template compiles with Java 25 and Gradle 9.9.3.
- Mirror selection defaults to `auto` and prints the resolved profile once per build.
- Forcing `official`, `cn`, and `ru` each select their repository set without network probes.
- An unknown profile value fails with a message naming the accepted values.

## Packaging

- The archive contains `plugin.json`, `LICENSE`, and the three generator directories.
- No documentation, changelog, source prefix, build output, or log file is packaged.
