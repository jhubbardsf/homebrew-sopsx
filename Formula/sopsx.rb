class Sopsx < Formula
  desc "SOPS wrapper that automatically sets AWS_PROFILE based on KMS keys"
  homepage "https://github.com/jhubbardsf/sopsx"
  url "https://github.com/jhubbardsf/sopsx/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "59371780af2f4845d3de39a7a1636cfa6b84f3c61e2f1e2fdd55bb2efcc1cba2"
  license "MIT"
  head "https://github.com/jhubbardsf/sopsx.git", branch: "master"

  depends_on "bash" => "4.0"
  depends_on "sops"
  depends_on "awscli"

  def install
    bin.install "bin/sopsx"
  end

  def caveats
    <<~EOS
      To use sopsx, just replace `sops` with `sopsx`:
        sopsx -d secrets.enc.yaml     # Decrypt (auto-detects AWS profile)
        sopsx secrets.enc.yaml        # Edit encrypted file

      For git diff integration, add to ~/.gitconfig:
        [diff "sopsdiffer"]
            textconv = sopsx -d

      And to your repo's .gitattributes:
        *.enc.yaml diff=sopsdiffer

      Debug mode:
        SOPSX_DEBUG=1 sopsx -d secrets.enc.yaml
    EOS
  end

  test do
    assert_match "sopsx version", shell_output("#{bin}/sopsx --version")
  end
end
