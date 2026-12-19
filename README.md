# Cconrad Tap

## Formulae

| Formula | Description |
| --- | --- |
| `passage` | [passage](https://github.com/FiloSottile/passage), the fork of password-store that uses age instead of GnuPG. Pulls in `gnu-getopt` on macOS and hardcodes its path, fixing `getopt: No such file or directory`. |

## How do I install packages?

`brew install cconrad/tap/<package>`

You can also run `brew tap cconrad/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "cconrad/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
