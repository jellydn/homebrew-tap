class FffMcp < Formula
  desc "Fast file search toolkit for AI agents (MCP server)"
  homepage "https://github.com/dmtrKovalenko/fff.nvim"
  license "MIT"

  # Homebrew reserves `version`; use a local for the release tag.
  v = "0.12.0"

  on_macos do
    on_arm do
      url "https://github.com/dmtrKovalenko/fff.nvim/releases/download/v0.12.0/fff-mcp-aarch64-apple-darwin"
      sha256 "92abf7f7b9d3621223c6860ae47e205e350a66ac2737bc21eb17468ebc17dc15"
    end

    on_intel do
      url "https://github.com/dmtrKovalenko/fff.nvim/releases/download/v0.12.0/fff-mcp-x86_64-apple-darwin"
      sha256 "e36857e172325784152532f2d75ba7816686ecb26d49b80637f0200da3ce7a0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmtrKovalenko/fff.nvim/releases/download/v0.12.0/fff-mcp-aarch64-unknown-linux-gnu"
      sha256 "ef083338331ac27caca1bac9c6724a718da252d500e0e406a9136ec377b35b77"
    end

    on_intel do
      url "https://github.com/dmtrKovalenko/fff.nvim/releases/download/v0.12.0/fff-mcp-x86_64-unknown-linux-gnu"
      sha256 "306d74fa89234076da7b541bd650886f193d96c336d6fe64c99ccaba15db6f90"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "fff-mcp-aarch64-apple-darwin" => "fff-mcp"
      elsif Hardware::CPU.intel?
        bin.install "fff-mcp-x86_64-apple-darwin" => "fff-mcp"
      end
    elsif OS.linux?
      if Hardware::CPU.arm?
        bin.install "fff-mcp-aarch64-unknown-linux-gnu" => "fff-mcp"
      elsif Hardware::CPU.intel?
        bin.install "fff-mcp-x86_64-unknown-linux-gnu" => "fff-mcp"
      end
    end
  end

  test do
    system bin/"fff-mcp", "--version"
  end
end
