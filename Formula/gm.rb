# typed: false
# frozen_string_literal: true

# Written by .github/workflows/formula.yaml from the latest gm release.
# DO NOT EDIT.
class Gm < Formula
  desc "ghq-style repository manager with a built-in fuzzy finder"
  homepage "https://github.com/jedipunkz/gm"
  version "0.2.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.9/gm_0.2.9_darwin_amd64.tar.gz"
      sha256 "9538969720c7fa6d6e61ddc6af60485bc03b9c30e4fced6fe33d92aa96f33319"
    end
    on_arm do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.9/gm_0.2.9_darwin_arm64.tar.gz"
      sha256 "cfa19219dc62242ae326b642ef0cd1db29ad5443dc9f8f4062a2b710ae9cca67"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.9/gm_0.2.9_linux_amd64.tar.gz"
      sha256 "6b23c2a770e1874cbd973854393dc614cefce95d7dcda30a1e6582c9f4bc934a"
    end
    on_arm do
      url "https://github.com/jedipunkz/gm/releases/download/v0.2.9/gm_0.2.9_linux_arm64.tar.gz"
      sha256 "b21b777681d335b6002b08cbc91ee6fec17f48efc399974a38c938a2167b881d"
    end
  end

  def install
    bin.install "gm"
  end

  test do
    assert_match "gm", shell_output("#{bin}/gm version")
  end
end
