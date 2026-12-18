class BeamerWeb < Formula
  desc "Turn a Beamer PDF and its movies into one offline HTML presentation"
  homepage "https://github.com/pu-shd/beamer-web"
  url "https://github.com/pu-shd/beamer-web/releases/download/v0.4.1/beamer-web.tar.gz"
  version "0.4.1"
  sha256 "645b2a25c1566eac72bc8b7817b9c16e15b970dd1087ddef2246b5662a4f299b"

  depends_on :macos

  def install
    bin.install "bin/beamer-web"
    libexec.install "libexec/beamer-web.js"
  end

  def caveats
    <<~EOS
      Export a compiled talk with:
        beamer-web talk.pdf
      Update and remove with brew upgrade and brew uninstall.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beamer-web --version")
    assert_match "Homebrew", shell_output("#{bin}/beamer-web update 2>&1", 1)
  end
end
