class YareDoctor < Formula
  desc "See if your coding agents get in each other's way, and what they run"
  homepage "https://github.com/Yare-Org/yare-doctor"
  url "https://github.com/Yare-Org/yare-doctor/releases/download/v0.4.0/yare-doctor.sh"
  sha256 "b33e3c19d60bea280249c018124daccc5d9b385c4fb567b38f1890174eff80b6"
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
