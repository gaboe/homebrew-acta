class Acta < Formula
  desc "Local meeting recorder and transcriber"
  homepage "https://acta-diurna.gaboe.xyz"
  url "https://github.com/gaboe/homebrew-acta/releases/download/v0.1.40/acta-0.1.40-arm64.tar.gz"
  version "0.1.40"
  # Regenerate this whenever the binary changes: `cargo xtask release` prints it, and both the
  # binary and the archive are reproducible, so the same commit always gives the same value.
  # The archive only became reproducible once the script stopped letting gzip stamp the time of
  # compression into its header — until then a rebuild of one commit gave a new SHA every time,
  # and the mismatch would have surfaced as a failed install rather than as an error at release.
  sha256 "43f87846b75af5657a35145046549c2951705e1d780400851e0ae899417efa06"
  depends_on "ffmpeg"
  depends_on arch: :arm64

  def install
    bin.install "acta"
    bin.install "acta-live"
    libexec.install Dir["libexec/*"]
  end

  def caveats
    <<~EOS
      Finish setup with:

        acta setup
        acta serve --install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acta --version")
  end
end
