# typed: false
# frozen_string_literal: true

# dia-tabs-cli 는 Dia 에 Apple Event 를 보내는 DiaTabsCLI.app(Swift)을 함께 싣는 macOS 전용 도구다.
# release-please.yml 의 GoReleaser 가 darwin amd64/arm64 2종 prebuilt 를 첨부하고,
# 두 아카이브에는 arm64·x86_64 를 합쳐 ad-hoc 서명한 같은 앱이 들어 있다.
class DiaTabsCli < Formula
  desc "Read and tidy open Dia browser tabs through a helper app that holds the Automation permission"
  homepage "https://github.com/ottdy-tools/cli/tree/main/apps/dia-tabs-cli"
  version "0.1.0"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/ottdy-tools/cli/releases/download/dia-tabs-cli/v#{version}/dia-tabs-cli-v#{version}-darwin-arm64.tar.gz"
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end
  on_intel do
    url "https://github.com/ottdy-tools/cli/releases/download/dia-tabs-cli/v#{version}/dia-tabs-cli-v#{version}-darwin-amd64.tar.gz"
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "dia-tabs-cli"
    bin.install_symlink "dia-tabs-cli" => "dia-tabs-browser"
    libexec.install "DiaTabsCLI.app"
    zsh_completion.install "completions/_dia-tabs-cli"
    bash_completion.install "completions/dia-tabs-cli.bash" => "dia-tabs-cli"
  end

  def post_install
    state_dir = var/"silee-tools"/"dia-tabs-cli"
    state_dir.mkpath
    state_file = state_dir/"active-channel"
    temp_file = state_dir/"active-channel.tmp-#{Process.pid}"
    temp_file.write <<~EOS
      channel=release
    EOS
    temp_file.rename state_file
  end

  def caveats
    <<~EOS
      처음 실행할 때 「DiaTabsCLI이(가) Dia을(를) 제어하려고 합니다」 권한 창이 뜨면 허용합니다.
      링크를 계정별 Dia 프로필로 열려면 셸 설정에서 BROWSER 를 dia-tabs-browser 로 둡니다.
    EOS
  end

  test do
    assert_match "dia-tabs-cli v#{version}", shell_output("#{bin}/dia-tabs-cli --version")
    assert_predicate libexec/"DiaTabsCLI.app/Contents/MacOS/DiaTabsCLI", :executable?
  end
end
