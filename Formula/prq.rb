class Prq < Formula
  desc "Minimalist CLI to see your GitHub PR queue at a glance"
  homepage "https://github.com/AleenaSA/prq"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AleenaSA/prq/releases/download/v0.2.0/prq_darwin_arm64.tar.gz"
      sha256 "3a7e1a3a2da7ebf63c7bb83c248d681fbc5cbff1fd0bf1629e472f20dedbb19c"
    end

    on_intel do
      url "https://github.com/AleenaSA/prq/releases/download/v0.2.0/prq_darwin_amd64.tar.gz"
      sha256 "bd66d3febcb42e776a7b377411fcb966a5f814cde97e50e4e59c2dfa416c0980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AleenaSA/prq/releases/download/v0.2.0/prq_linux_arm64.tar.gz"
      sha256 "1d74d71049392961303901b19e52a6e028eeef10978ed1fe82dfe5ec6a3db948"
    end

    on_intel do
      url "https://github.com/AleenaSA/prq/releases/download/v0.2.0/prq_linux_amd64.tar.gz"
      sha256 "84ad77b56978d90789d71d8d6be07ecfe4d13cccb129a685615e1c9edf873730"
    end
  end

  def install
    bin.install "prq"
  end

  test do
    assert_match "no GitHub token found", shell_output("#{bin}/prq 2>&1", 1)
  end
end
