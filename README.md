# mkcd

`mkdir -p` and `cd` in one step.

```sh
mkcd projects/new-thing   # creates projects/new-thing and moves into it
mkcd a b c                # creates a, b and c, moves into c
```

- Works in **fish**, **bash**, **zsh**, any POSIX `sh`, and **PowerShell**
- Creates missing parent directories
- Tab-completes directory names (fish, bash, zsh)
- Lands in the directory it just created even when `CDPATH` is set
- Handles spaces and names that start with `-`

> `mkcd` has to be a shell function, not a program: a separate process can't change your shell's working directory. So you install it into your shell config instead of through npm/pip.

## Install

### fish

With [Fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install Prin-Ing/mkcd
```

Without Fisher:

```fish
curl -sL --create-dirs https://raw.githubusercontent.com/Prin-Ing/mkcd/main/functions/mkcd.fish -o ~/.config/fish/functions/mkcd.fish
curl -sL --create-dirs https://raw.githubusercontent.com/Prin-Ing/mkcd/main/completions/mkcd.fish -o ~/.config/fish/completions/mkcd.fish
```

### bash / zsh

```sh
curl -sL https://raw.githubusercontent.com/Prin-Ing/mkcd/main/mkcd.sh -o ~/.mkcd.sh
echo '. ~/.mkcd.sh' >> ~/.bashrc   # or ~/.zshrc
```

Open a new terminal (or run `. ~/.mkcd.sh`) to start using it.

### zsh plugin managers

| Manager | |
|---|---|
| [oh-my-zsh](https://ohmyz.sh) | `git clone https://github.com/Prin-Ing/mkcd ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/mkcd`, then add `mkcd` to `plugins=(...)` in `~/.zshrc` |
| [zinit](https://github.com/zdharma-continuum/zinit) | `zinit light Prin-Ing/mkcd` |
| [antidote](https://github.com/mattmc3/antidote) | add `Prin-Ing/mkcd` to `~/.zsh_plugins.txt` |

### PowerShell (Windows / macOS / Linux)

```powershell
$dest = Join-Path (Split-Path $PROFILE) 'mkcd.ps1'
New-Item -ItemType Directory -Force (Split-Path $PROFILE) | Out-Null
Invoke-WebRequest https://raw.githubusercontent.com/Prin-Ing/mkcd/main/mkcd.ps1 -OutFile $dest
Add-Content $PROFILE ". `"$dest`""
```

## Uninstall

- fish: `fisher remove Prin-Ing/mkcd`, or delete the two `mkcd.fish` files
- bash/zsh: delete `~/.mkcd.sh` and the `. ~/.mkcd.sh` line from your rc file
- PowerShell: delete `mkcd.ps1` next to your profile and its line in `$PROFILE`

## Development

```sh
./tests/run.sh   # runs the tests in every supported shell installed on this machine
```

## License

MIT
