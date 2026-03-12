class Husky < Formula
  desc "Local-first job scheduler with dependency graphs"
  homepage "https://github.com/husky-scheduler/husky"
  version "0.1.0-alpha.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/husky-scheduler/husky/releases/download/v#{version}/husky_darwin_arm64.tar.gz"
      sha256 "3ceee194d29e94d262686857aba5d21e4e53d543c277ceb5506f7dbae6241056"
    else
      url "https://github.com/husky-scheduler/husky/releases/download/v#{version}/husky_darwin_amd64.tar.gz"
      sha256 "d8e18341207fc427775e13e80aa56ec9b1164464061744f50ce0503f8d378955"
    end
  end

  def install
    bin.install "husky"
  end

  service do
    run [opt_bin/"husky", "daemon", "run"]
    keep_alive true
    working_dir var
    log_path var/"log/huskyd.log"
    error_log_path var/"log/huskyd.error.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/husky version")
  end
end
