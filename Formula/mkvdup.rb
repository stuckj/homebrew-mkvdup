# typed: false
# frozen_string_literal: true

# Homebrew formula for mkvdup (stable)
# This file is auto-updated by the release workflow.
# To install: brew tap stuckj/mkvdup && brew install mkvdup

class Mkvdup < Formula
  desc "Storage deduplication tool for MKV files and their source media"
  homepage "https://github.com/stuckj/mkvdup"
  license "MIT"
  version "1.9.4"

  on_macos do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.4/mkvdup_darwin_arm64.tar.gz"
      sha256 "5f5c031d8f27338fc67679a3ec005371283da49aac51849ebede2ffdde7b85fa"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.4/mkvdup_darwin_amd64.tar.gz"
      sha256 "7db562d14f3cd02578b77512370289d7e37a0e69708b4dcedfb801f44fdd712a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.4/mkvdup_linux_arm64.tar.gz"
      sha256 "c76eb984ed0226da562ac20f594232e62ba09d7eae9c71e081bfe59d4872ab16"
    end
    on_intel do
      url "https://github.com/stuckj/mkvdup/releases/download/v1.9.4/mkvdup_linux_amd64.tar.gz"
      sha256 "6a841894eae0eded843b9348c916aff966c4e55f86c9a5e8805bb6571897c3c8"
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
