class Storescreens < Formula
  desc "Set up simulators, run XCUITests, and collect raw screenshots"
  homepage "https://github.com/ciscoriordan/storescreens-cli"
  url "https://github.com/ciscoriordan/storescreens-cli/releases/download/v4.2.1/storescreens-v4.2.1-macos.tar.gz"
  sha256 "f4e1031e0e4a666c7f8984c5a91cd469e5729ebdd2f61dcf00fc2a8c38cce240"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"storescreens"
    bin.write_exec_script libexec/"storescreens-mcp"
  end

  test do
    assert_match "4.2.1", shell_output("#{bin}/storescreens --version")
    assert_match "XCTAttachment", shell_output("#{bin}/storescreens setup --print-template")
    assert_match "laurels:", shell_output("#{bin}/storescreens laurels --print-template")
  end
end
