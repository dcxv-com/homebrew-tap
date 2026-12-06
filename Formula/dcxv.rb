class Dcxv < Formula
  desc "Manage DCXV servers, orders and payments from the terminal"
  homepage "https://dcxv.com/cli"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.15.1/dcxv-macos-arm64"
      sha256 "eb27e47c50b3f7443fd3c20c60227ff5c1530e21ac11b3e7af9627d6afaa50ed"

      def install
        bin.install "dcxv-macos-arm64" => "dcxv"
      end
    end
    on_intel do
      url "https://github.com/dcxv-com/dcxv-cli/releases/download/v0.15.1/dcxv-macos-x64"
      sha256 "f9aae618bb2be828142a9e39bc4294959d5520c20c5aae284be40a767794c13c"

      def install
        bin.install "dcxv-macos-x64" => "dcxv"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dcxv version")
  end
end
