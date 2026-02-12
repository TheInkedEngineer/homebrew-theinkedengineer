class AppleNotesMcp < Formula
  desc "MCP server for Apple Notes"
  homepage "https://github.com/TheInkedEngineer/apple-notes-mcp"
  version "1.0.0"
  license "MIT"

  url "https://github.com/TheInkedEngineer/apple-notes-mcp/releases/download/#{version}/apple-notes-mcp_darwin_arm64.tar.gz"
  sha256 "8c2b4995c02b89f0f71c57892d25ed07e9f04d7f04e0140e6f5ab37fc69ac148"

  def install
    bin.install "apple-notes-mcp"
  end

  test do
    assert_predicate bin/"apple-notes-mcp", :exist?
  end
end
