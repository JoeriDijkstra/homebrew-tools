# typed: false
# frozen_string_literal: true

# Written by the release workflow of https://github.com/JoeriDijkstra/umlx: don't edit by hand.
class Umlx < Formula
  desc "UML diagrams as JSON files, edited in a canvas editor in your browser"
  homepage "https://github.com/JoeriDijkstra/umlx"
  license "Unlicense"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.3/umlx_0.1.3_darwin_arm64.tar.gz"
      sha256 "c86f54a42e02e12c7d60e0dc84523d985f9eddda1f500ca4d68bc3fb154e91f8"
    else
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.3/umlx_0.1.3_darwin_amd64.tar.gz"
      sha256 "cdb1707c82385f0f0f5fe329cd1d0102cd68c5b893f4d0149d8eee9eaca25f19"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.3/umlx_0.1.3_linux_arm64.tar.gz"
      sha256 "90d104cbbd13424b3089a5ee01368cbb840f679529cc88dabb50f814214db0d6"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.3/umlx_0.1.3_linux_amd64.tar.gz"
      sha256 "a1c69e740038bef1dda49788755ec0339fbe5abd4844c158a44edaa9dd38e092"
    end
  end

  def install
    bin.install "umlx"
  end

  def caveats
    <<~TEXT
      Serve a folder of diagrams and open the editor:
        umlx serve [DIR]
      umlx unpacks its runtime on first run (into ~/.local/share/.burrito or
      ~/Library/Application Support/.burrito); `umlx maintenance uninstall`
      removes that again.
    TEXT
  end

  test do
    assert_match "umlx #{version}", shell_output("#{bin}/umlx --version")
    system bin/"umlx", "new", "Test", "-t", "class", "-d", testpath
    assert_path_exists testpath/"test.uml.json"
  end
end
