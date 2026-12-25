class RacewayCheck < Formula
  desc "Find shared Xcode schemes and print build and test commands offline"
  homepage "https://raceway.sh/raceway-check"
  url "https://raceway.sh/downloads/raceway-check-1.0.0.zip"
  sha256 "eb819dab48fc85f8e4884b2b69d35a30901ef808731d8a49eef826a71de8c411"
  license "MIT"

  depends_on "python@3.14"

  def install
    libexec.install "raceway_check.py"
    (bin/"raceway-check").write_env_script Formula["python@3.14"].opt_bin/"python3.14",
                                         ["-I", %("#{libexec}/raceway_check.py")], {}
  end

  test do
    (testpath/"Package.swift").write <<~SWIFT
      // swift-tools-version: 5.9
      import PackageDescription
      let package = Package(name: "Demo", targets: [.testTarget(name: "DemoTests")])
    SWIFT
    report = JSON.parse(shell_output("#{bin}/raceway-check . --json"))
    assert_equal ["DemoTests"], report.fetch("containers").first.fetch("test_targets")
  end
end
