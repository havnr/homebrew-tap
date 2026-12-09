class Havnr < Formula
  desc "Stateless SSH connector, local proxy, and MCP bridge for Havnr Core"
  homepage "https://havnr.dev"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/havnr/havnr-cli/releases/download/v1.0.0/havnr-aarch64-apple-darwin.tar.xz"
      sha256 "a72f6d9cc61b50b3829623bc157497af0cdd499d12b36b3b51f77d8036399513"
    end
    on_intel do
      url "https://github.com/havnr/havnr-cli/releases/download/v1.0.0/havnr-x86_64-apple-darwin.tar.xz"
      sha256 "10ddc3d4e6e338649256fc2f303ceb907b54f5787c8b5bd5c9fdc8f9e26348cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/havnr/havnr-cli/releases/download/v1.0.0/havnr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e5013e0ff8d6fce63417871f53780ab28489250582a0c5387650f9b39771dba2"
    end
    on_intel do
      url "https://github.com/havnr/havnr-cli/releases/download/v1.0.0/havnr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2bd7d98d6aed05d3ba278ec5aba817af21b50951f02c5a56f015826ff46d0015"
    end
  end

  def install
    bin.install "havnr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/havnr --version")
  end
end
