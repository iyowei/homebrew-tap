# typed: false
# frozen_string_literal: true

class Codd < Formula
  desc "Template-driven MongoDB 9.0 provisioning generator for Podman and Helm"
  homepage "https://github.com/iyowei/clis/tree/main/packages/codd-cli"
  url "https://registry.npmjs.org/@iyowei/codd-cli/-/codd-cli-1.7.0.tgz"
  sha256 "8a8fd8068017ddbe506d1cad95de9f32c8d19ae94bc091a84b2f1fb870749611"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"codd").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="${CLIS_ENTRY_ARGV1:-$0}"
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/codd.mjs" "$@"
    SH
    chmod 0755, bin/"codd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/codd --version").strip
    assert_match "Usage", shell_output("#{bin}/codd --help --lang en")
  end
end
