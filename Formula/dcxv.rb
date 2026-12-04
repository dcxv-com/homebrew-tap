class Dcxv < Formula
  desc "Manage DCXV servers, orders and payments from the terminal"
  homepage "https://dcxv.com/cli"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.15.0/dcxv-macos-arm64"
      sha256 "6ab64868d8e50190352e34a3dbd566c3356120b926f1ff6c644344cab4f6d8c2"

      def install
        bin.install "dcxv-macos-arm64" => "dcxv"
      end
    end
    on_intel do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.15.0/dcxv-macos-x64"
      sha256 "d20fcaca0a9920e6253daac6d58538a5bdbef40c9c978a9ad6a50f3171d47d08"

      def install
        bin.install "dcxv-macos-x64" => "dcxv"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcxv version")
  end
end
