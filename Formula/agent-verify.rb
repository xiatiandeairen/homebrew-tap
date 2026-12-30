class AgentVerify < Formula
  desc "Keep project constraints and prove them before every coding agent delivery"
  homepage "https://github.com/xiatiandeairen/agent-verify"
  url "https://github.com/xiatiandeairen/agent-verify/releases/download/v0.2.0/av-0.2.0-macos.tar.gz"
  sha256 "778748fcd18bc8dfbff721d61df4c17232952b7333cbbdbb398fae8d35a41e95"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos

  def install
    bin.install "av"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/av --version")
  end
end
