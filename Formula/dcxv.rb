class Dcxv < Formula
  desc "Manage DCXV servers, orders and payments from the terminal"
  homepage "https://dcxv.com/cli"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.14.0/dcxv-macos-arm64"
      sha256 "bf048e50a21e75daff8757a2b7fe72a547d973d7f4a07fb01c8d39f095de239b"

      def install
        bin.install "dcxv-macos-arm64" => "dcxv"
      end
    end
    on_intel do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.14.0/dcxv-macos-x64"
      sha256 "2c72fa8fc545dab7e2255b473d083fcf782fb2190c69f97c6a756ac7e0acc44d"

      def install
        bin.install "dcxv-macos-x64" => "dcxv"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcxv version")
  end
end
