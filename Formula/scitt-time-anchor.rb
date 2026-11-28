# SPDX-FileCopyrightText: 2026 TITAN Capital Forensics LLC
# SPDX-License-Identifier: Apache-2.0

class ScittTimeAnchor < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency verifier for IETF SCITT Time-Anchor (draft-fassbender-scitt-time-anchor-08)"
  homepage "https://shady-ismail-titan.github.io/scitt-time-anchor-ietf127/"
  url "https://files.pythonhosted.org/packages/61/68/127f96b58cb3832381284438eec6504264f2868756f0c85e19870bbec316/scitt_time_anchor-2.0.0.tar.gz"
  sha256 "6aa5f2bb86e091b1a9b2f69b7646812e7641cca292e84154a59acb02a2b45676"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    output = shell_output("#{bin}/scitt-time-anchor --help")
    assert_match "draft08", output
  end
end
