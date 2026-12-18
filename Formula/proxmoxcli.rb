class Proxmoxcli < Formula
  desc "Manage Proxmox VE guests and inspect cluster resources from the terminal"
  homepage "https://github.com/anibalojeda/proxmoxcli"
  url "https://github.com/anibalojeda/proxmoxcli/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "839498effd6686b647834ee81268a278eeb92247bb7fb759cecf445e93545cdf"
  license "AGPL-3.0-or-later"

  depends_on "python@3.15"

  def install
    inreplace "proxmoxcli", "#!/usr/bin/python3", "#!#{Formula["python@3.15"].opt_bin}/python3.15"
    libexec.install "proxmoxcli", "pve-api.json"
    bin.install_symlink libexec/"proxmoxcli"
  end

  test do
    assert_equal "proxmoxcli #{version}", shell_output("#{bin}/proxmoxcli --version").strip
    assert_match "GET /cluster/resources", shell_output("#{bin}/proxmoxcli resources --preview")
    assert_match "PREVIEW ONLY", shell_output("#{bin}/proxmoxcli vm-stop --node lab --vmid 901 --preview")
  end
end
