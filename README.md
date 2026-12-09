# Tell-Tail for Homebrew

Install the [Tell-Tail](https://tell-tail.dev/) local monitor on Apple Silicon
(macOS 14+) or Linux (x86_64 and ARM64).

```sh
brew install zuchka/tell-tail/tell-tail
tell-tail .
```

Choose logs and agents with the arrow keys and Space. Enter saves your
selection for the next launch. Upgrade with `brew upgrade zuchka/tell-tail/tell-tail`.

The formula uses the checksummed native archives from
[GitHub Releases](https://github.com/zuchka/tell-tail/releases).

Maintainers can reimport an existing stable release with
`gh workflow run tell-tail.yml -R zuchka/homebrew-tell-tail -f tag=v0.7.0`.
The workflow checks the tag, source commit, manifest and archive digests,
then installs and tests on Apple Silicon and Linux x86_64 and ARM64.
Only the final job can write the tested formula to this repository.
