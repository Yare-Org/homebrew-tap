class YareDoctor < Formula
  desc "See if your coding agents get in each other's way, and what they run"
  homepage "https://github.com/Yare-Org/yare-doctor"
  url "https://github.com/Yare-Org/yare-doctor/releases/download/v0.4.0/yare-doctor.sh"
  sha256 "1365b05abe591ac86eb98b18469293b04f754275b3a9a288eb895acc1484cdc0"
  license "MIT"
  head "https://github.com/Yare-Org/yare-doctor.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "yare-doctor.sh" => "yare-doctor"
  end

  test do
    assert_match "yare-doctor #{version}", shell_output("#{bin}/yare-doctor --version") unless build.head?
    assert_match "What counts as a coding agent", shell_output("#{bin}/yare-doctor --rules --no-color")
  end
end
