class YtDlpDocker < Formula
  desc "Always-latest yt-dlp, run in Docker"
  homepage "https://github.com/rwz/yt-dlp-docker"
  url "https://github.com/rwz/yt-dlp-docker/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "9710813c2f0a4900a70e46db8d4b5ceed401e606d7690079bee7baf5f4edb423"
  license "Unlicense"
  head "https://github.com/rwz/yt-dlp-docker.git", branch: "main"

  conflicts_with "yt-dlp", because: "both install a `yt-dlp` executable"

  def install
    bin.install "shell/yt-dlp-docker.sh" => "yt-dlp"
    bin.install_symlink "yt-dlp" => "yt-dlp-scoped"
  end

  def caveats
    # ORIGINAL_PATHS is the user's own PATH. Brew's install environment
    # leaves out folders like ~/.orbstack/bin and ~/.docker/bin, so a plain
    # `which` would warn on machines that do have Docker.
    return if which("docker", ORIGINAL_PATHS)

    <<~EOS
      yt-dlp runs in Docker, but `docker` isn't on your PATH.
      Install and start Docker Desktop, OrbStack or Colima (macOS),
      or Docker Engine (Linux), then run yt-dlp again.
    EOS
  end

  test do
    ENV["YTDLP_DOCKER_DRY_RUN"] = "1"
    assert_match "ghcr.io/rwz/yt-dlp-docker:nightly",
                 shell_output("#{bin}/yt-dlp --version")
    assert_match "--no-config", shell_output("#{bin}/yt-dlp-scoped --version")
  end
end
