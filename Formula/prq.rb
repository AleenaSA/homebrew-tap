class Prq < Formula
  desc "Minimalist CLI to see your GitHub PR queue at a glance"
  homepage "https://github.com/AleenaSA/prq"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AleenaSA/prq/releases/download/v0.1.0/prq_darwin_arm64.tar.gz"
      sha256 "152bba80733d3f0f945ad4fa308aa768060b88ef1bc3ab5eec4551d0a96a46c1"
    end

    on_intel do
      url "https://github.com/AleenaSA/prq/releases/download/v0.1.0/prq_darwin_amd64.tar.gz"
      sha256 "4298358b534fc61a44c66611661869b57706384c53542b1702842378142abc64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AleenaSA/prq/releases/download/v0.1.0/prq_linux_arm64.tar.gz"
      sha256 "33689acb105cdb6736e92b4e9791a0f4466c330385c9a5cda8e27f978b69d63e"
    end

    on_intel do
      url "https://github.com/AleenaSA/prq/releases/download/v0.1.0/prq_linux_amd64.tar.gz"
      sha256 "b65e7b78023aed3e1c72cb3dcf8de4f255ac3aa4b5ff699f94200c65b5dbd9da"
    end
  end

  def install
    bin.install "prq"
  end

  test do
    assert_match "no GitHub token found", shell_output("#{bin}/prq 2>&1", 1)
  end
end
