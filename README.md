Setup (assumes from base of graphical install of plasma)

[INFO] This just serves to just get started and install this config.
See [DOCS.md](./DOCS.md) for full bootstrap, disko, multi-host, DSH, OpenCode, and audio documentation.

Disk layout is managed by `disko.nix` (adjust it if your disk isn't `/dev/nvme0n1`,
or see [DOCS.md](./DOCS.md#bootstrap-a-new-machine) for a fresh disko install).

``` sh
git clone https://github.com/mrscallion90/nixos-config . # in home folder or root
sudo nixos-rebuild switch --flake .#the-greatest-larp-machine-known-to-man
```

Afterwards, to edit and rebuild just (run "type" for these functions if needed)
``` sh
nixos-config # edit nixos-config
nixos-rebuild-shortcut # rebuild the system
nixos-rebuild-shortcut-upgrade # update flake inputs, then rebuild
```

Dont forget to commit and push :)
```sh
lg # lazygit
```

To update flake inputs (nixpkgs, home-manager, etc.)
```sh
nix flake update
```


To clean, run:
```sh
nix-collect-garbage -d
```
