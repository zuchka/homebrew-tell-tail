# Tell-Tail for Homebrew

Install the [Tell-Tail](https://tell-tail.dev/) local monitor on Apple Silicon
(macOS 14+) or Linux (x86_64 and ARM64).

```sh
brew install zuchka/tell-tail/tell-tail
tt .
```

Run `tt .` from your project directory to watch local agent activity. Codex
works without a plugin or exporter configuration.

Upgrade with `brew upgrade zuchka/tell-tail/tell-tail`. If you're coming from 0.7,
see the [migration guide](https://github.com/zuchka/tell-tail/blob/v0.8.0/docs/guides/migrating-from-0.7.md).

The formula uses the checksummed native archives from
[GitHub Releases](https://github.com/zuchka/tell-tail/releases).

To reimport an existing stable release, set `TAG` to its published tag and run
`gh workflow run tell-tail.yml -R zuchka/homebrew-tell-tail -f tag="$TAG"`.
The workflow checks the tag, source commit, manifest and archive digests,
then installs and tests on Apple Silicon and Linux x86_64 and ARM64.
Only the final job can write the tested formula to this repository.
