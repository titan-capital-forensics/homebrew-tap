# SPDX-FileCopyrightText: 2026 TITAN Capital Forensics LLC
# SPDX-License-Identifier: Apache-2.0

class TitanStatutoryCli < Formula
  desc "Zero-dependency statutory applicability diagnostics CLI by TITAN Capital Forensics LLC"
  homepage "https://github.com/titan-capital-forensics/titan-statutory-cli"
  url "https://registry.npmjs.org/@titan-capital-forensics/statutory-cli/-/statutory-cli-0.2.1.tgz"
  sha256 "ac63b74d0d77e85cda7633a70963cfa3ac9c13057ada3be514e4ef76b04f0861"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"titan-statutory").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/cli.js" "$@"
    EOS
  end

  test do
    output = shell_output("#{bin}/titan-statutory --help")
    assert_match "TITAN", output
  end
end
