# typed: false
# frozen_string_literal: true

# ottdy-tools/cli 모노레포 prebuilt 바이너리. release-please.yml 의 GoReleaser
# 가 4종 tar.gz + checksums.txt 를 GitHub Release 에 첨부하고, 그 후속 step 의
# scripts/update-homebrew-formula.py 가 version + sha256 라인을 자동 갱신한다.
# URL 에 #{version} 인터폴레이션 사용 — 스크립트는 version 만 교체하면 URL 도 자동 추적.
class GitUpdateDefault < Formula
  desc "Switch the current repo to the latest remote default branch"
  homepage "https://github.com/ottdy-tools/cli/tree/main/apps/git-update-default"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ottdy-tools/cli/releases/download/git-update-default/v#{version}/git-update-default-v#{version}-darwin-arm64.tar.gz"
      sha256 "60ccd17c87944d10c054a75463474bd2350eece4a135da762be4c95d573648e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ottdy-tools/cli/releases/download/git-update-default/v#{version}/git-update-default-v#{version}-darwin-amd64.tar.gz"
      sha256 "455fb77a2c4b5e834ec50eee4d1b206e4c2d8a44dcb011c450a57c352fc27947"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/ottdy-tools/cli/releases/download/git-update-default/v#{version}/git-update-default-v#{version}-linux-amd64.tar.gz"
      sha256 "d1348d8c2e8097b75973d419053f350b426366a69a76fadb17dd8ce8d5146766"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ottdy-tools/cli/releases/download/git-update-default/v#{version}/git-update-default-v#{version}-linux-arm64.tar.gz"
      sha256 "077a03ef230918c115faa48cbac57f2d7120bf1dfe64ae84d5d1079081f370ef"
    end
  end

  def install
    bin.install "git-update-default"
    zsh_completion.install "completions/_git-update-default"
    bash_completion.install "completions/git-update-default.bash" => "git-update-default"
  end

  def post_install
    state_dir = var/"silee-tools"/"git-update-default"
    state_dir.mkpath
    state_file = state_dir/"active-channel"
    temp_file = state_dir/"active-channel.tmp-#{Process.pid}"
    temp_file.write <<~EOS
      channel=release
    EOS
    temp_file.rename state_file
  end

  test do
    assert_match "git-update-default", shell_output("#{bin}/git-update-default --help 2>&1")
  end
end
