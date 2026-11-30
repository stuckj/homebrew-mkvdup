# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.9.5"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.5/mkvdup_darwin_arm64.tar.gz"
      sha256 "843473f1de5c1048c2a4e4db6f1dc33ba49cbead1edcd9315c41d5ec6a78393d"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.5/mkvdup_darwin_amd64.tar.gz"
      sha256 "60935a4d0f4f8605e5a3dd0a3643c65a0a1ada7e213eaa578757bc2db80c874e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.5/mkvdup_linux_arm64.tar.gz"
      sha256 "768cb1ccdf8ae7dfcb38589d4ee5ca05008d84f0f357fb71b9feb485f459f7c1"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.5/mkvdup_linux_amd64.tar.gz"
      sha256 "8b140cc950411b5c97a3566c0cef2fe76c6227bc58d72c1673b8ec35649c54b5"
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
