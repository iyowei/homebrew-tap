# typed: false
# frozen_string_literal: true

class Wake < Formula
  desc "Subnet-aware Wake-on-LAN CLI with ordered SSH relay failover"
  homepage "https://github.com/iyowei/clis/tree/main/packages/wake-cli"
  url "https://registry.npmjs.org/@iyowei/wake-cli/-/wake-cli-1.0.0.tgz"
  sha256 "5fa9e71d48b34cc7bf096b852146e7725c5d5b267b17b9c01fbea785884cc913"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"wake").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="${CLIS_ENTRY_ARGV1:-$0}"
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/wake.mjs" "$@"
    SH
    chmod 0755, bin/"wake"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wake --version").strip
    assert_match "Usage", shell_output("#{bin}/wake --help --lang en")
  end
end
