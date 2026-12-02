# typed: false
# frozen_string_literal: true

class Fan < Formula
  desc "Inspect and control Mac fan speeds via AppleSMC IOKit"
  homepage "https://github.com/iyowei/clis/tree/main/packages/fan-cli"
  url "https://registry.npmjs.org/@iyowei/fan-cli/-/fan-cli-1.9.0.tgz"
  sha256 "f21634279fe6c30c74a766b78517a2476012e88089409b85a8f942d1c10d62a6"
  license "MIT"

  depends_on "bun"
  depends_on :macos

  def install
    libexec.install Dir["*"]
    (bin/"fan").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="${CLIS_ENTRY_ARGV1:-$0}"
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/fan.mjs" "$@"
    SH
    chmod 0755, bin/"fan"
  end

  def caveats
    <<~EOS
      fan reads AppleSMC sensors directly without sudo.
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
