class Pmxcli < Formula
  desc "Manage Proxmox VE guests and inspect cluster resources from the terminal"
  homepage "https://github.com/anibalojeda/pmxcli"
  url "https://github.com/anibalojeda/pmxcli/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "276052ca2a56eeb787ef3453d6c4799fea4f4f3cceda4e4b11cd951ef50f29ef"
  license "AGPL-3.0-or-later"

  depends_on "python@3.15"

  def install
    inreplace "pmxcli", "#!/usr/bin/python3", "#!#{Formula["python@3.15"].opt_bin}/python3.15"
    libexec.install "pmxcli", "pve-api.json"
    bin.install_symlink libexec/"pmxcli"
    generate_completions_from_executable bin/"pmxcli", "completion", shells: [:bash, :zsh, :fish]
  end

  test do
    assert_match ".pmxcli/config", shell_output("#{bin}/pmxcli config-init --help")
    assert_match "--update", shell_output("#{bin}/pmxcli fingerprint --help")
    assert_match "--connect", shell_output("#{bin}/pmxcli config-check --help")
    assert_match "network-get-interfaces", shell_output("#{bin}/pmxcli vm-ip demo --preview")
    assert_match "resources", (zsh_completion/"_pmxcli").read
    assert_match "--vmid", (bash_completion/"pmxcli").read
    assert_match "vm-status", (fish_completion/"pmxcli.fish").read
    assert_equal "pmxcli #{version}", shell_output("#{bin}/pmxcli --version").strip
    assert_match "pmxcli doctor", shell_output("#{bin}/pmxcli doctor --help")
    assert_match "--output", shell_output("#{bin}/pmxcli resources --help")
    assert_match "GET /cluster/resources", shell_output("#{bin}/pmxcli resources --preview")
    assert_match "PREVIEW ONLY", shell_output("#{bin}/pmxcli vm-stop --node lab --vmid 901 --preview")
  end
end
