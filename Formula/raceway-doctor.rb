class RacewayDoctor < Formula
  desc "Diagnose Xcode and Simulator errors in local CI build logs"
  homepage "https://raceway.sh/raceway-doctor"
  url "https://raceway.sh/downloads/raceway-doctor-1.0.0.zip"
  sha256 "1e6f8f5a869b5d77cddd9d0b2fc263258e857b14d3f5cd2f10f12d57bf01a344"
  license "MIT"

  depends_on "python@3.14"

  def install
    libexec.install "raceway_doctor.py"
    pkgshare.install "example.log"
    (bin/"raceway-doctor").write_env_script Formula["python@3.14"].opt_bin/"python3.14",
                                          ["-I", %("#{libexec}/raceway_doctor.py")], {}
  end

  test do
    report = JSON.parse(shell_output("#{bin}/raceway-doctor --json #{pkgshare}/example.log"))
    assert_equal %w[destination runtime], report.fetch("findings").map { |item| item.fetch("code") }
    (testpath/"empty.log").write "Build succeeded"
    assert_match "No known failure", shell_output("#{bin}/raceway-doctor empty.log", 1)
  end
end
