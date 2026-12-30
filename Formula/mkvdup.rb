# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.11.1"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.1/mkvdup_darwin_arm64.tar.gz"
      sha256 "95725b4659d880a0e1ecb7ec9d327fd3ca8cbd2ca240a2dbbe3bbaa857c9d033"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.1/mkvdup_darwin_amd64.tar.gz"
      sha256 "ccc5da60195bb3798870391929303b21991ac7391feafa216f3a09d3761cbbda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.1/mkvdup_linux_arm64.tar.gz"
      sha256 "b349c63ffdbcf479b0145db9a67ecf25cd3fad6c5b589ec124a1703ba5b7d8c8"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.1/mkvdup_linux_amd64.tar.gz"
      sha256 "111587a1ba992468d069f77543a6c44918f60fd6806d1c1b2d63d3fa74639c0a"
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
