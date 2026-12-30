class Mrld < Formula
  version "0.1.18"
  on_macos do
    on_arm do
      url "https://github.com/phoggy/mrld/releases/download/v0.1.18/mrld-aarch64-apple-darwin.tar.xz"
      sha256 "f34792b41f3b341a145f53de9e52355ddae48b108ce3601e5c5a86b8349819d5"
    end
    on_intel do
      url "https://github.com/phoggy/mrld/releases/download/v0.1.18/mrld-x86_64-apple-darwin.tar.xz"
      sha256 "c9387d4c39ae4aa86b1fc3b2b809b1ee12ff669a0627b5b95b4bd44e07e1b388"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/phoggy/mrld/releases/download/v0.1.18/mrld-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b2776051f38e0645fa0c0c0a5451d081e5da7ac89b7609b856ad52ce22e01df5"
    end
    on_intel do
      url "https://github.com/phoggy/mrld/releases/download/v0.1.18/mrld-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8ef0098dcaab25e651afa0e0cbd1a99c4d6a01ae8b1d0c83af880fa39c64e0c5"
    end
  end

  def install
    on_macos do
      on_arm do
        bin.install "mrld"
      end
    end
    on_macos do
      on_intel do
        bin.install "mrld"
      end
    end
    on_linux do
      on_arm do
        bin.install "mrld"
      end
    end
    on_linux do
      on_intel do
        bin.install "mrld"
      end
    end

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install *leftover_contents unless leftover_contents.empty?
  end
end
