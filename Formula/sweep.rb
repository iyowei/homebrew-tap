# typed: false
# frozen_string_literal: true

class Sweep < Formula
  desc "Multi-toolchain workspace cleaner with safe trash support"
  homepage "https://github.com/iyowei/clis/tree/main/packages/sweep-cli"
  url "https://registry.npmjs.org/@iyowei/sweep-cli/-/sweep-cli-1.2.2.tgz"
  sha256 "38e931dc9219dc5e830b00fcfc91f62414bab29917e00827d26b0826386ba123"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"sweep").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="${CLIS_ENTRY_ARGV1:-$0}"
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/sweep.mjs" "$@"
    SH
    chmod 0755, bin/"sweep"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sweep --version").strip
    assert_match "Usage", shell_output("#{bin}/sweep --help --lang en")
  end
end
