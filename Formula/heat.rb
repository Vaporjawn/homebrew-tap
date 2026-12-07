class Heat < Formula
  desc "Why is my Mac hot? Thermal pressure, fans and the process tree causing it"
  homepage "https://github.com/Vaporjawn/heat"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Vaporjawn/heat/releases/download/v0.1.0/heat-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "445a6507802dce5c7e13131ce976bf7f79cec94e1915d75cf69224dff7c1808c"
    end
    on_intel do
      url "https://github.com/Vaporjawn/heat/releases/download/v0.1.0/heat-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f64fe65d3b9d0e84d6ce9fb07af142e22d96e20b00ac703aec9fa0a675fbf576"
    end
  end

  def install
    bin.install "heat"
    generate_completions_from_executable(bin/"heat", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heat --version")
    assert_match "pressure", shell_output("#{bin}/heat --json --sample 300")
  end
end
