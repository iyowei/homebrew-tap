# typed: false
# frozen_string_literal: true

class Codd < Formula
  desc "Template-driven MongoDB 9.0 provisioning generator for Podman and Helm"
  homepage "https://github.com/iyowei/clis/tree/main/packages/codd-cli"
  url "https://registry.npmjs.org/@iyowei/codd-cli/-/codd-cli-1.11.1.tgz"
  sha256 "174e5c26404771aa75f6570c5fe461eacc99b6fc207d7d83960a69582569b934"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"codd").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="$0"
      unset BUN_OPTIONS BUN_INSPECT_PRELOAD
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
