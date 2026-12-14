class Wardn < Formula
  desc "Now part of valt: shows the valt command for a wardn command"
  homepage "https://github.com/phoggy/wardn"
  url "https://github.com/phoggy/wardn/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "f93bf18861a24c6dea6a1c7f7cfb489731931946d2be5eef708d7362d4b15aa7"
  license "GPL-3.0-only"

  depends_on "bash"
  depends_on "rayvn-central/tap/rayvn"
  depends_on "rayvn-central/tap/valt"

  def install
    bin.install "bin/wardn"
    (share/"wardn").install "rayvn.pkg"
  end

  test do
    system "#{bin}/wardn", "--version"
  end
end