# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.11.2"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.2/mkvdup_darwin_arm64.tar.gz"
      sha256 "135e89037f1a12b32c428382fc0e6835c690b27ba5ac2e6d9d685c912ac4b672"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.2/mkvdup_darwin_amd64.tar.gz"
      sha256 "cce9a47883c2a90b1bc53d1a3fa447cb71359f2cf4d34009fcf54391fcf00dfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.2/mkvdup_linux_arm64.tar.gz"
      sha256 "0f1a9569a8eed282052fdb8ed87d2d3f44661c199f7ac66b6a8512b2f761c64c"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.2/mkvdup_linux_amd64.tar.gz"
      sha256 "20ff63dec43b5810751255a25e43985e0c5f3f10653045042a79cdfc8f4d4ad4"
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
