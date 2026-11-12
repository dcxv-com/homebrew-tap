class Dcxv < Formula
  desc "Manage DCXV servers, orders and payments from the terminal"
  homepage "https://dcxv.com/cli"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.8.2/dcxv-macos-arm64"
      sha256 "5d899175882661cc816062f4e6a0bcf2bd5639dd99df674e332c6c209339e1bd"

      def install
        bin.install "dcxv-macos-arm64" => "dcxv"
      end
    end
    on_intel do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.8.2/dcxv-macos-x64"
      sha256 "7bdc8b78d3af8061194855a5e133edd1514536317abe86bfceb2a6ad28244abd"

      def install
        bin.install "dcxv-macos-x64" => "dcxv"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcxv version")
  end
end
