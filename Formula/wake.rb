# typed: false
# frozen_string_literal: true

class Wake < Formula
  desc "Subnet-aware Wake-on-LAN CLI with ordered SSH relay failover"
  homepage "https://github.com/iyowei/clis/tree/main/packages/wake-cli"
  url "https://registry.npmjs.org/@iyowei/wake-cli/-/wake-cli-1.1.3.tgz"
  sha256 "acb81cd99b0db64235cf5b9a7737a181965651137771ffea4db33ee8c82b5457"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"wake").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="$0"
      unset BUN_OPTIONS BUN_INSPECT_PRELOAD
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
