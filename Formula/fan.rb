# typed: false
# frozen_string_literal: true

class Fan < Formula
  desc "Inspect and control Mac fan speeds via AppleSMC IOKit"
  homepage "https://github.com/iyowei/clis/tree/main/packages/fan-cli"
  url "https://registry.npmjs.org/@iyowei/fan-cli/-/fan-cli-1.13.2.tgz"
  sha256 "1648adbf1a7e84782e093142170b92c60e89f5c7c684ef85f1fd5b6b841d1a98"
  license "MIT"

  depends_on "bun"
  depends_on :macos

  def install
    libexec.install Dir["*"]
    (bin/"fan").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="$0"
      unset BUN_OPTIONS BUN_INSPECT_PRELOAD
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/fan.mjs" "$@"
    SH
    chmod 0755, bin/"fan"
  end

  def caveats
    <<~'EOS'
      fan reads AppleSMC sensors directly without sudo (zero Python / Xcode CLT dependency).
      Your first persisted write (`fan set`, `fan max`, or `fan min`) elevates once via sudo
      to install the background LaunchDaemon (`com.iyowei.fan`) for reboot and wake restore.
      To restore automatic fan control and remove the daemon before uninstalling, run:
        fan auto && fan persist uninstall
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/fan --version").strip
    assert_match "Usage", shell_output("#{bin}/fan --help --lang en")
  end
end
