# rwz/tap

Homebrew formulae for [rwz](https://github.com/rwz)'s tools.

## yt-dlp-docker

A transparent, always-latest [yt-dlp](https://github.com/yt-dlp/yt-dlp) that runs in
Docker: [rwz/yt-dlp-docker](https://github.com/rwz/yt-dlp-docker).

```sh
brew install rwz/tap/yt-dlp-docker
```

This installs `yt-dlp` and `yt-dlp-scoped`, on macOS and Linux. Docker must already be
installed and running (Docker Desktop, OrbStack or Colima on macOS; Docker Engine on
Linux); the formula doesn't install it, and warns if it can't find `docker` on your PATH.

It conflicts with Homebrew's own `yt-dlp` formula, which installs the same command.
Run `brew uninstall yt-dlp` first if you have it.

## License

Released into the public domain under the [Unlicense](LICENSE).
