# typed: false
# frozen_string_literal: true

# Written by .github/workflows/formula.yaml from the latest gm release.
# DO NOT EDIT.
class Gm < Formula
  desc "ghq-style repository manager with a built-in fuzzy finder"
  homepage "https://github.com/jedipunkz/gm"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.7/gm_0.2.7_darwin_amd64.tar.gz"
      sha256 "e0da79995381d7e54f1c2809af84c05f0085d201b19c62d421a2d9b19eeea724"
    end
    on_arm do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.7/gm_0.2.7_darwin_arm64.tar.gz"
      sha256 "6f4109e20419347f2920f945281d384098ec89620a81d03fca4653b9a1613943"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.7/gm_0.2.7_linux_amd64.tar.gz"
      sha256 "d25a64726a7d5641b368e9bd7aab41259bee640f899c591aa1750d9859c4a430"
    end
    on_arm do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.7/gm_0.2.7_linux_arm64.tar.gz"
      sha256 "21c9b0a1dcc924b41278654c5ba79750441d32dbc8d00775d026a36837992c2d"
    end
  end

  def install
    bin.install "gm"
  end

  test do
    assert_match "gm", shell_output("#{bin}/gm version")
  end
end
