# typed: false
# frozen_string_literal: true

# Written by the release workflow of https://github.com/JoeriDijkstra/umlx: don't edit by hand.
class Umlx < Formula
  desc "UML diagrams as JSON files, edited in a canvas editor in your browser"
  homepage "https://github.com/JoeriDijkstra/umlx"
  license "Unlicense"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.1/umlx_0.1.1_darwin_arm64.tar.gz"
      sha256 "c3eac2f854c9fc6901ad8bce4cf0656913f26fe0de19e7b81266f404d895e2da"
    else
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.1/umlx_0.1.1_darwin_amd64.tar.gz"
      sha256 "d806f4658e686ad9ec78f3e0aca3b6cc293d37aab2aa800f71a5457fac10a519"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.1/umlx_0.1.1_linux_arm64.tar.gz"
      sha256 "1409b8384a659e2ea880a633c0070ba2d9a4e59dc0944f95d99db4ef831e7b16"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.1/umlx_0.1.1_linux_amd64.tar.gz"
      sha256 "92c9c6d949b21197c8cd1c57910407ed00eb1e35b1b020f3015b7fabc589bef2"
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
