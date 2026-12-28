# typed: false
# frozen_string_literal: true

# Written by the release workflow of https://github.com/JoeriDijkstra/umlx: don't edit by hand.
class Umlx < Formula
  desc "UML diagrams as JSON files, edited in a canvas editor in your browser"
  homepage "https://github.com/JoeriDijkstra/umlx"
  license "Unlicense"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.1.0/umlx_1.1.0_darwin_arm64.tar.gz"
      sha256 "11bdfd08368b865b46ad14896551aa94aad6f23af0de8ab59f538bc6d6a8070a"
    else
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.1.0/umlx_1.1.0_darwin_amd64.tar.gz"
      sha256 "fec426b171d8b48bd230f5ac413b86fbbb19acfe9ef1f1ac56b2895b38d8452a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.1.0/umlx_1.1.0_linux_arm64.tar.gz"
      sha256 "12a9efefdac57a7cd193a00cd4aa3269571402335464596835c58d7a5bf5c179"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v1.1.0/umlx_1.1.0_linux_amd64.tar.gz"
      sha256 "b2d61ed614bc93b6a1896f81fb9ae50cf4a1ea3aa43ecbeadd127af7a1e44cdb"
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
