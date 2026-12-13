# mkcd

A tiny [fish](https://fishshell.com) function: `mkdir -p` and `cd` into the result in one step.

## Install

With [Fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install Prin-Ing/mkcd
```

Or manually:

```fish
curl -sL https://raw.githubusercontent.com/Prin-Ing/mkcd/main/functions/mkcd.fish -o ~/.config/fish/functions/mkcd.fish
```

## Usage

```fish
mkcd foo/bar/baz      # creates foo/bar/baz and cds into it
mkcd a b c            # creates a, b and c, cds into c
```

## License

MIT
