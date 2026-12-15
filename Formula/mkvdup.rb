# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.10.1"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.1/mkvdup_darwin_arm64.tar.gz"
      sha256 "99e653236371066042de9028ff444505b23cb7f90c6e206e25aeab321b59e5de"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.1/mkvdup_darwin_amd64.tar.gz"
      sha256 "fd9baa6cb124348af7e1051c95d892fe1c32904b28f7ff69cb8cae498c334f57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.1/mkvdup_linux_arm64.tar.gz"
      sha256 "1dd76b3eb8cd3ca787240d583dfc578fff9fce39f244e8e089066eacc17def25"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.10.1/mkvdup_linux_amd64.tar.gz"
      sha256 "a9ce6559f2e09ad37029fea2d0d5952ca8a9bf5e73498f500578bb99427a568a"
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
