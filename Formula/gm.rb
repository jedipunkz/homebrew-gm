# typed: false
# frozen_string_literal: true

# Written by .github/workflows/formula.yaml from the latest gm release.
# DO NOT EDIT.
class Gm < Formula
  desc "ghq-style repository manager with a built-in fuzzy finder"
  homepage "https://github.com/jedipunkz/gm"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.8/gm_0.2.8_darwin_amd64.tar.gz"
      sha256 "05e509ee1cdd47bd00fdc323209028d687a545dd283fc9691b2b641ee813273b"
    end
    on_arm do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.8/gm_0.2.8_darwin_arm64.tar.gz"
      sha256 "13b04b2bd2d349b18171cffbde11cfd679e4213f8c8660a4b7cfa97c38a50311"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.8/gm_0.2.8_linux_amd64.tar.gz"
      sha256 "f01f8ef3f9ab9fb894e262bd1690ce8680b64613ea86c59e2346a46ce18e41db"
    end
    on_arm do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.8/gm_0.2.8_linux_arm64.tar.gz"
      sha256 "3fc3da227f357c7174ce33986da63acc9e59b865d4e6fb6bc9d66cf96bfc8c8e"
    end
  end

  def install
    bin.install "gm"
  end

  test do
    assert_match "gm", shell_output("#{bin}/gm version")
  end
end
