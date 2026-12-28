# typed: false
# frozen_string_literal: true

# Written by the release workflow of https://github.com/JoeriDijkstra/umlx: don't edit by hand.
class Umlx < Formula
  desc "UML diagrams as JSON files, edited in a canvas editor in your browser"
  homepage "https://github.com/JoeriDijkstra/umlx"
  license "Unlicense"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.2.0/umlx_1.2.0_darwin_arm64.tar.gz"
      sha256 "797632cc7291cf4001169492555c2c5f804c60dddbdd41208087a5af668b0946"
    else
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.2.0/umlx_1.2.0_darwin_amd64.tar.gz"
      sha256 "e43a6c26713cb2d0db902e140e16cc6941a06849a82126514c1e818aea0ab49a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.2.0/umlx_1.2.0_linux_arm64.tar.gz"
      sha256 "5410be6d53fea5b1e6855072cf1a649ce3754727bf1392ca39ecfc51d9afdb47"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.2.0/umlx_1.2.0_linux_amd64.tar.gz"
      sha256 "bdc034f5bdb6a3aa52a5f5ae93993a47616552af6e03c1e0ba21bc3374ca619b"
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
