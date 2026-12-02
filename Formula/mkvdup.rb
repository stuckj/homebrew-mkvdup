# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.10.0"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.0/mkvdup_darwin_arm64.tar.gz"
      sha256 "333a25fc25ec3e15caa65994d529d5bac6dc02a866922f6109262384d62d6477"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.0/mkvdup_darwin_amd64.tar.gz"
      sha256 "c5dec480eefee554baf71d16ad9442861ac43e2092e765dee1aaacad44460008"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.0/mkvdup_linux_arm64.tar.gz"
      sha256 "7d8f95ea34f368756f8c54c54eeefbdd79bf244fa4182eb42a887fd8e370c6f8"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.0/mkvdup_linux_amd64.tar.gz"
      sha256 "e314cc71b027f47ce8689779266d4c39c6ba32014fd7851500fdd154b36bce94"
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
