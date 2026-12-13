Setup (assumes from base of graphical install of plasma)

[INFO] This just serves to just get started and install this config

And you also need to replace hardware-configuration.nix with the new one

``` sh
git clone https://github.com/mrscallion90/nixos-config . # in home folder or root
nixos-rebuild --upgrade switch -I ./nixos-config/configuration.nix
```

Afterwards, to edit and rebuild just (run "type" for these aliases if needed)
``` sh
nixos-config # edit nixos-config
nixos-rebuild-shortcut # "--upgrade" to update packages, "build-vm" to run it in virtual machine
```

Dont forget to commit and push :)
```sh
lg # lazygit
```

To switch release (Refer: https://nixos.wiki/wiki/Nix_channels)
```sh
nix-channel --add https://nixos.org/channels/nixos-26.11 nixos # See "nix-channel --list"
```


To clean, run: 
```sh
nix-collect-garbage -d
```
