class Pmxcli < Formula
  desc "Manage Proxmox VE guests and inspect cluster resources from the terminal"
  homepage "https://github.com/anibalojeda/pmxcli"
  url "https://github.com/anibalojeda/pmxcli/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "006894f345cadcd923de2042c46adbda4a29b4db39a9a10e4d8fc1262576bc2f"
  license "AGPL-3.0-or-later"

  depends_on "python@3.15"

  def install
    inreplace "pmxcli", "#!/usr/bin/python3", "#!#{Formula["python@3.15"].opt_bin}/python3.15"
    libexec.install "pmxcli", "pve-api.json"
    bin.install_symlink libexec/"pmxcli"
    generate_completions_from_executable bin/"pmxcli", "completion", shells: [:bash, :zsh, :fish]
  end

  test do
    assert_match "network-get-interfaces", shell_output("#{bin}/pmxcli vm-ip demo --preview")
    assert_match "resources", (zsh_completion/"_pmxcli").read
    assert_match "--vmid", (bash_completion/"pmxcli").read
    assert_match "vm-status", (fish_completion/"pmxcli.fish").read
    assert_equal "pmxcli #{version}", shell_output("#{bin}/pmxcli --version").strip
    assert_match "GET /cluster/resources", shell_output("#{bin}/pmxcli resources --preview")
    assert_match "PREVIEW ONLY", shell_output("#{bin}/pmxcli vm-stop --node lab --vmid 901 --preview")
  end
end
