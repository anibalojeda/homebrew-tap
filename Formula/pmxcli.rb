class Pmxcli < Formula
  desc "Manage Proxmox VE guests and inspect cluster resources from the terminal"
  homepage "https://github.com/anibalojeda/pmxcli"
  url "https://github.com/anibalojeda/pmxcli/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "7013fb2469c6e3f32747fe4a2b9be4930c5563bd6ffac0828e93fcd6a0fc2943"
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
