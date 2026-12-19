# typed: false
# frozen_string_literal: true

class Rim < Formula
  desc "All-in-one black-box website audit and release gate CLI"
  homepage "https://github.com/iyowei/clis/tree/main/packages/rim-cli"
  url "https://github.com/iyowei/clis/releases/download/%40iyowei/rim-cli%401.1.2/rim-homebrew-1.1.2.tar.gz"
  sha256 "57b2a2032790cfa983d85994e40c03755315ef0bdf48374cda9f13c8aae82c10"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"rim").write <<~SH
      #!/bin/sh
      export CLIS_ENTRY_ARGV1="$0"
      unset BUN_OPTIONS BUN_INSPECT_PRELOAD
      export CLIS_BUN_ISOLATED=1
      if [ "${1:-}" = "--" ]; then
        set -- -- "$@"
      fi
      exec "#{Formula["bun"].opt_bin}/bun" --config="#{libexec}/bin/bunfig.toml" --no-env-file "#{libexec}/bin/rim.mjs" "$@"
    SH
    chmod 0755, bin/"rim"
  end

  def caveats
    <<~'EOS'
      rim bundles lighthouse and axe-core for offline use with zero extra CLI installs.
      Browser-based probes (perf, quality smoke/axe, H2/H3) reuse your local Chrome / Chromium / Edge.
      Run `rim doctor` anytime to inspect runtime, browser, and optional external tools.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/rim --version").strip
    assert_match "Usage", shell_output("#{bin}/rim --help --lang en")
  end
end
