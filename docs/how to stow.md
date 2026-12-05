# Commands 

Sync everything / create symlinks

```
cd dotfiles/stow_(machine name)/
stow . --adopt -t ~ 
```

Delete all symlinks created by stow

```
cd ~
find ~ -type l -lname "*dotfiles/stow_*"
```
