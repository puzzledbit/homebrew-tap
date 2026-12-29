class Raccoon < Formula
  desc "Review disk usage, large personal files, and cache cleanup"
  homepage "https://github.com/puzzledbit/raccoon"
  url "https://github.com/puzzledbit/raccoon/releases/download/v0.3.0/raccoon-0.3.0-source.tar.gz"
  version "0.3.0"
  sha256 "18660f69abf6726bb868aefacbc4c8278d98c1a6f155f39a6b38c59158a52578"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix,
           "--path", "crates/raccoon-cli", "--no-default-features", "--features", "web"
    doc.install "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    assert_equal "raccoon #{version}", shell_output("#{bin}/raccoon --version").strip
    ENV["RACCOON_HOME"] = testpath
    system bin/"raccoon", "explore", testpath
    assert_match "Open the views", shell_output("#{bin}/raccoon web --help")
  end
end
