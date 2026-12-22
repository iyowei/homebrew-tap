# typed: false
# frozen_string_literal: true

class Redd < Formula
  desc "Template-driven Redis 8 provisioning generator for Podman and Helm"
  homepage "https://github.com/iyowei/clis/tree/main/packages/redd-cli"
  url "https://registry.npmjs.org/@iyowei/redd-cli/-/redd-cli-1.1.2.tgz"
  sha256 "d1d8c20e3733cb8ff9057590af5828bd0cd2c13baa5ab401a0ac24523be0516a"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"redd").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="$0"
      unset BUN_OPTIONS BUN_INSPECT_PRELOAD
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/redd.mjs" "$@"
    SH
    chmod 0755, bin/"redd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/redd --version").strip
    assert_match "Usage", shell_output("#{bin}/redd --help --lang en")
  end
end
