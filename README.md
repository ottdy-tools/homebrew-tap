![ottdy; — Open Terminal. Today. / Open Throttle. Today.](.github/assets/ottdy-banner.png)

# homebrew-tap

Homebrew formulae for ottdy projects.

## Usage

```sh
brew tap ottdy-tools/tap
brew install dia-tabs-cli
brew install git-tidy
brew install git-update-default
brew install jg
brew install totp
```

`totp` uses macOS Keychain and is available on macOS only.
`dia-tabs-cli` controls Dia browser tabs through a bundled helper app and is available on macOS only (macOS 14 Sonoma or later).

### Moving from the previous tap name

Homebrew keeps an installed tap under the name it was added with. If you tapped this repository under its previous organization name, uninstall its formulae, remove that tap, and install them again from `ottdy-tools/tap`. List the tap names with `brew tap` and the installed formulae with `brew list --full-name`.

```sh
brew uninstall <previous-tap>/<formula>
brew untrust --tap <previous-tap>
brew untap <previous-tap>
brew tap ottdy-tools/tap
brew trust --tap ottdy-tools/tap
brew install ottdy-tools/tap/<formula>
```

## Local verification

Run the repository hygiene check before changing formulae or tap metadata:

```sh
mise run lint
```

If `mise` is not available, run both underlying scripts directly:

```sh
sh scripts/check-editorconfig-hygiene.sh
sh scripts/check-runtime-channel-contract.sh
```

GitHub Actions checks repository text hygiene, Formula syntax, and the runtime channel contract whenever Formula files, either check script, `.editorconfig`, `.gitattributes`, the mise task, or the workflow changes.

## Shell integration

`jg` requires an explicit setup command after installation. This matches the formula caveats shown by Homebrew:

```sh
jg setup
```

Restart your shell after running the setup command for the tool you installed.

## Formulae

| Formula | Description |
|---------|-------------|
| dia-tabs-cli | Read and tidy open Dia browser tabs through a helper app (macOS only) |
| git-tidy | Safely deletes local branches whose upstream is gone |
| git-update-default | Switch the current repo to the latest remote default branch |
| jg | A frecency-based CLI for quickly jumping to Git repositories |
| totp | macOS Keychain-backed TOTP code generator |
