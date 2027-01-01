# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.12.0"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.12.0/mkvdup_darwin_arm64.tar.gz"
      sha256 "97356040854c8404a39caa1cc7d6e902cf0ae1c2a25bf35d924624457cb6d036"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.12.0/mkvdup_darwin_amd64.tar.gz"
      sha256 "bee606ad5841e59fa0943d7df4400f7836640a7ef5ade7d9bd66c8dbfb14a178"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.12.0/mkvdup_linux_arm64.tar.gz"
      sha256 "59caa8e3d692ac4389414c037363158121bf5b8917bfa4e106290c72bb38c9e8"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.12.0/mkvdup_linux_amd64.tar.gz"
      sha256 "254a3abdb3dd47dfc51918da13b1300cc23c250c4622e1aa5b56814d390eee9c"
    end
  end

  # Build from source when formula hasn't been updated yet
  head "https://github.com/stuckj/mkvdup.git", branch: "main"

  depends_on "go" => :build if build.head?

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/mkvdup"
      man1.install "docs/mkvdup.1"
      doc.install "README.md", "DESIGN.md", "LICENSE"
      doc.install Dir["docs/*.md"]
      bash_completion.install "scripts/mkvdup-completion.bash" => "mkvdup"
      zsh_completion.install "scripts/mkvdup-completion.zsh" => "_mkvdup"
      fish_completion.install "scripts/mkvdup.fish"
    else
      bin.install "mkvdup"
      man1.install "mkvdup.1"
      doc.install "README.md", "DESIGN.md", "LICENSE"
      doc.install Dir["docs/*"]
      bash_completion.install "mkvdup-completion.bash" => "mkvdup"
      zsh_completion.install "mkvdup-completion.zsh" => "_mkvdup"
      fish_completion.install "mkvdup.fish"
    end
  end

  test do
    if build.head?
      assert_match "mkvdup", shell_output("#{bin}/mkvdup --help")
    else
      assert_match version.to_s, shell_output("#{bin}/mkvdup --version")
    end
  end
end
