# typed: strict
# frozen_string_literal: true

# Homebrew formula for the SmashFile command line and MCP server, installed from npm on Homebrew's
# Node (D-70). A template: packaging/homebrew/render-npm.mjs fills in the version, the npm tarball
# URLs and their checksums. (smashfile.rb.in is the later formula for the single executables.)
class Smashfile < Formula
  desc "PDF command-line tool and local MCP server on the SmashFile engine"
  homepage "https://toolkit.smashfile.com/"
  url "https://registry.npmjs.org/@smashfile/pdf-cli/-/pdf-cli-0.1.2.tgz"
  sha256 "bb60fc7f447dac466526a2051a7041d749307ecda87c1e217d1eae91d7e7f6fd"
  license "Apache-2.0"

  depends_on "node"

  resource "smashfile-mcp" do
    url "https://registry.npmjs.org/@smashfile/pdf-mcp/-/pdf-mcp-0.1.2.tgz"
    sha256 "dbf35f65f2bb1d8990f7f2c19ba2ef9bec0ca0c41425ec8c36385eb74074be8f"
  end

  def install
    system "npm", "install", *std_npm_args
    resource("smashfile-mcp").stage { system "npm", "install", *std_npm_args }
    bin.install_symlink libexec/"bin/smf", libexec/"bin/smashfile-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/smf --version")
    assert_match version.to_s, shell_output("#{bin}/smashfile-mcp --version 2>&1")
  end
end
