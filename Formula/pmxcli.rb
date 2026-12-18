class Pmxcli < Formula
  desc "Manage Proxmox VE guests and inspect cluster resources from the terminal"
  homepage "https://github.com/anibalojeda/pmxcli"
  url "https://github.com/anibalojeda/pmxcli/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "cee0fbc42883359a50d359200a40cd322d4d017999fb1a462cab95f9a8c27682"
  license "AGPL-3.0-or-later"

  depends_on "python@3.15"

  def install
    inreplace "pmxcli", "#!/usr/bin/python3", "#!#{Formula["python@3.15"].opt_bin}/python3.15"
    libexec.install "pmxcli", "pve-api.json"
    bin.install_symlink libexec/"pmxcli"
  end

  test do
    assert_equal "pmxcli #{version}", shell_output("#{bin}/pmxcli --version").strip
    assert_match "GET /cluster/resources", shell_output("#{bin}/pmxcli resources --preview")
    assert_match "PREVIEW ONLY", shell_output("#{bin}/pmxcli vm-stop --node lab --vmid 901 --preview")
  end
end
