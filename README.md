# antfrog Homebrew tap

Install [tgrep](https://github.com/antfrog/tgrep) to search source documents and compare their translations.

```sh
brew install antfrog/tap/tgrep
```

Homebrew downloads the native executable from GitHub Releases for macOS or Linux on ARM64 or x86_64. To upgrade an existing installation, run `brew update` and then `brew upgrade antfrog/tap/tgrep`.

## Updating the formula

After a stable tgrep release, update the version and the four archive checksums in `Formula/tgrep.rb` using that release’s `SHA256SUMS` file. Open a pull request to test installation and a translated-document search on each supported platform. [tgrep releases](https://github.com/antfrog/tgrep/releases)
