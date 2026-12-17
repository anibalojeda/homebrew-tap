class Proxmoxcli < Formula
  desc "Manage Proxmox VE guests and inspect cluster resources from the terminal"
  homepage "https://github.com/anibalojeda/proxmoxcli"
  url "https://github.com/anibalojeda/proxmoxcli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9b82a505fe0bbd5b2863b2abefc3fb8ba98f9999993c489d1cc4163d04409589"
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
