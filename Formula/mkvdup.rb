# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.11.0"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.0/mkvdup_darwin_arm64.tar.gz"
      sha256 "8d72662d5ba60836b77ac78feaf75a4a48bc9e3cf84fda1a0963ac7788fa9c3c"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.0/mkvdup_darwin_amd64.tar.gz"
      sha256 "492287b26318071d6b91574c904fc8534742f5324778d68b44df3d8e29577905"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.0/mkvdup_linux_arm64.tar.gz"
      sha256 "aa886290a2ca61792fe9406df20c59928ad7a6da9e22034d2ff2e609a1ea07a7"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.11.0/mkvdup_linux_amd64.tar.gz"
      sha256 "f993b577a82fc27d5febc121e7c73a41537fff04c107f909dd8c93799febb348"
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
