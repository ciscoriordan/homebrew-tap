class Storescreens < Formula
  desc "Set up simulators, run XCUITests, and collect raw screenshots"
  homepage "https://github.com/ciscoriordan/storescreens-cli"
  url "https://github.com/ciscoriordan/storescreens-cli/releases/download/v4.2.0/storescreens-v4.2.0-macos.tar.gz"
  sha256 "7e0b582b4ca39e401114004da1d42a8b86cdd7b1c65c58172d24c1c7ace66aa3"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"storescreens"
    bin.write_exec_script libexec/"storescreens-mcp"
  end

  test do
    assert_match "4.2.0", shell_output("#{bin}/storescreens --version")
    assert_match "XCTAttachment", shell_output("#{bin}/storescreens setup --print-template")
    assert_match "laurels:", shell_output("#{bin}/storescreens laurels --print-template")
  end
end
