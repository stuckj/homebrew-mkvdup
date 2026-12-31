# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.11.3"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.3/mkvdup_darwin_arm64.tar.gz"
      sha256 "38842532be6162e8270a9be9af355743db2d89d6531c606cd3b46bcf4afb0d31"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.3/mkvdup_darwin_amd64.tar.gz"
      sha256 "5a08bfac56f5565adce11465e9a79618c28f03ca533400692275f6143d151f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.3/mkvdup_linux_arm64.tar.gz"
      sha256 "13cfd7480ead11486d80ed0e75907989ef23712ed5c4fe3f1ce39236b8e7568e"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.3/mkvdup_linux_amd64.tar.gz"
      sha256 "10e406ac8bb0fea11ab97f3177d753075ddc2a39de998da5f524141461d8d3a6"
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
