# typed: false
# frozen_string_literal: true

# Written by the release workflow of https://github.com/JoeriDijkstra/umlx: don't edit by hand.
class Umlx < Formula
  desc "UML diagrams as JSON files, edited in a canvas editor in your browser"
  homepage "https://github.com/JoeriDijkstra/umlx"
  license "Unlicense"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.2/umlx_0.1.2_darwin_arm64.tar.gz"
      sha256 "c5ccccb5ff4194ae9ec3077abae7b54bfa79121f688edb40cb13e5c7a60708a5"
    else
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.2/umlx_0.1.2_darwin_amd64.tar.gz"
      sha256 "fa7e12299f9afe62c62bef7e3ab4212c1a1b638bde4c4574d4444463aba81cae"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.2/umlx_0.1.2_linux_arm64.tar.gz"
      sha256 "95856dff45effc543802922304b53ae0c70be49747477ab21623d71d9124b759"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.2/umlx_0.1.2_linux_amd64.tar.gz"
      sha256 "bc0ccb4e213cfdcc8edf49d3cf6eb71ac5f852eb85e598da52524aff9f90b82d"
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
