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

It conflicts with Homebrew's own `yt-dlp` formula, which installs the same command. If you
have that one, run `brew unlink yt-dlp` first. Unlinking keeps it installed for formulae that
need it, such as `mpv`, where `brew uninstall yt-dlp` would refuse.

## License

Released into the public domain under the [Unlicense](LICENSE).
