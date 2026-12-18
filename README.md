# Homebrew tap for pmxcli

Install the [Proxmox VE command-line client](https://github.com/anibalojeda/pmxcli) with Homebrew.

```sh
brew install anibalojeda/tap/pmxcli
pmxcli --version
pmxcli resources --preview
```

Homebrew installs Python and the bundled API catalog. The two checks above run offline. Follow the [configuration guide](https://github.com/anibalojeda/pmxcli#connect-to-proxmox) before connecting to your server. Keep credentials in your private configuration file.

If you previously installed manually, use `type -a pmxcli` to check which copy your shell selects. Test the Homebrew copy directly with `"$(brew --prefix pmxcli)/bin/pmxcli" --version`.

## Update

```sh
brew update
brew upgrade pmxcli
```

## Uninstall

```sh
brew uninstall pmxcli
```

This leaves your user configuration in place. This is an independently maintained tap.
