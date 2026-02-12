class AppleNotesMcp < Formula
  desc "MCP server for Apple Notes"
  homepage "https://github.com/theinkedengineer/apple-notes-mcp"
  version "1.0.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/theinkedengineer/apple-notes-mcp/releases/download/v#{version}/apple-notes-mcp_darwin_arm64.tar.gz"
    sha256 "REPLACE_ARM64_SHA256"
  else
    url "https://github.com/theinkedengineer/apple-notes-mcp/releases/download/v#{version}/apple-notes-mcp_darwin_amd64.tar.gz"
    sha256 "REPLACE_AMD64_SHA256"
  end

  def install
    bin.install "apple-notes-mcp"
  end

  test do
    assert_predicate bin/"apple-notes-mcp", :exist?
  end
end
