cask "claude-code" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.355"
  sha256 arm:          "6242fc4c883d615fa49ad051efe64b5879bc8d580252cf5e85ebb6860ee64853",
         x86_64:       "fe99e8b15d56c7411accf28e98ad0d72975520690b4f609ff44e0438d7347ec9",
         x86_64_linux: "74c5538dddbdbacc701f55ada9b49f5b28790929678fcefe7e2e0c0331e48eb2",
         arm64_linux:  "9122e782be1afe2477fc686d38ef821670a92d5a9ae1b7a24835bf924b4d9947"

  url "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/#{version}/#{os}-#{arch}/claude"
  name "Claude Code"
  desc "Terminal-based AI coding assistant"
  homepage "https://www.anthropic.com/claude-code"

  livecheck do
    url "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "claude"

  zap trash: [
        "~/.cache/claude",
        "~/.claude.json*",
        "~/.config/claude",
        "~/.local/bin/claude",
        "~/.local/share/claude",
        "~/.local/state/claude",
        "~/Library/Caches/claude-cli-nodejs",
      ],
      rmdir: "~/.claude"
end
