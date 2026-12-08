class Wardn < Formula
  desc "Encrypted Bitwarden vault backup and restore using Age encryption"
  homepage "https://github.com/phoggy/wardn"
  url "https://github.com/phoggy/wardn/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "06dd17369e409890132436be2f8a58e4605a219c69d892892ca7bb0c2fcfc8a7"
  license "GPL-3.0-only"

  depends_on "bash"
  depends_on "rayvn-central/tap/rayvn"
  depends_on "rayvn-central/tap/valt"
  depends_on "jq"
  depends_on "age"
  depends_on "gawk"
  depends_on "gnu-sed"
  depends_on "rayvn-central/tap/minisign"
  depends_on "pdfcpu"
  depends_on "bitwarden-cli"

  def install
    bin.install "bin/wardn"
    (share/"wardn"/"lib").install Dir["lib/*.sh"]
    (share/"wardn"/"etc").install Dir["etc/*"]
    (share/"wardn").install "rayvn.pkg"
  end

  test do
    system "#{bin}/wardn", "--version"
  end
end