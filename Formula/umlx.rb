# typed: false
# frozen_string_literal: true

# Written by the release workflow of https://github.com/JoeriDijkstra/umlx: don't edit by hand.
class Umlx < Formula
  desc "UML diagrams as JSON files, edited in a canvas editor in your browser"
  homepage "https://github.com/JoeriDijkstra/umlx"
  version "0.1.0"
  license "Unlicense"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.0/umlx_0.1.0_darwin_arm64.tar.gz"
      sha256 "ac24032cac226768a9e23bdf51baa790daa358c2fa45e30d5fc59ceb136a50f1"
    else
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.0/umlx_0.1.0_darwin_amd64.tar.gz"
      sha256 "7db6427e86c1b12cc263c994a554e0d2f028b39462284925d27c3104ce1fafaa"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.0/umlx_0.1.0_linux_arm64.tar.gz"
      sha256 "a3e1586b94de46fb7a3874d405f13fcefbe0d809c0d67516f4df2daa2806d5bc"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/JoeriDijkstra/umlx/releases/download/v0.1.0/umlx_0.1.0_linux_amd64.tar.gz"
      sha256 "644e37f1155c730d28b32a42e5513cd8eb763617a4fbbd0d69fcdf046aca5475"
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
