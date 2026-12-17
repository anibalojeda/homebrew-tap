# Homebrew tap for ProxmoxCLI

Install the [Proxmox VE command-line client](https://github.com/anibalojeda/proxmoxcli) with Homebrew.

```sh
brew install anibalojeda/tap/proxmoxcli
proxmoxcli --version
proxmoxcli resources --preview
```

Homebrew installs Python and the bundled API catalog. The two checks above run offline. Follow the [configuration guide](https://github.com/anibalojeda/proxmoxcli#connect-to-proxmox) before connecting to your server. Keep credentials in your private configuration file.

If you previously installed manually, use `type -a proxmoxcli` to check which copy your shell selects. Test the Homebrew copy directly with `"$(brew --prefix proxmoxcli)/bin/proxmoxcli" --version`.

## Update

```sh
brew update
brew upgrade proxmoxcli
```

## Uninstall

```sh
brew uninstall proxmoxcli
```

This leaves your user configuration in place. This is an independently maintained tap.
