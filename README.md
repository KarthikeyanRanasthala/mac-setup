# Mac setup

This repository sets up a personal macOS development environment. Each full run clears pinned apps and stacks from the Dock and restarts it.

## Run the setup

With Homebrew and mise installed and available in your terminal, run this from the repository root:

```sh
./setup.sh
```

The script runs these steps in order.

1. **Configure developer tools.** It checks for `brew` and `mise`, then uses mise to install Node.js LTS, stable Rust, and the latest versions of pnpm, uv, and LiteLLM with its proxy dependencies for your user account.
2. **Apply the Mac and shell settings.** Mise creates `~/workspace/personal` and `~/workspace/lottiefiles` for projects. It creates `~/Documents/screenshots` for screenshots and sets the Chrome and Brave download defaults to `~/Downloads/Chrome` and `~/Downloads/Brave`. It also configures the Dock, Finder, trackpad, Git, and the Starship prompt for zsh. See [mise.toml](mise.toml) and the [dotfiles](dotfiles/).
3. **Install apps and utilities.** Homebrew installs the packages listed in the [Brewfile](Brewfile), including the browsers, terminal tools, and desktop apps.

If setup opens the Xcode Command Line Tools installer, finish the installation and rerun `./setup.sh` to complete the remaining steps.

## Manual steps

**Pin the workspace in Finder.** Open Finder and press **Shift–Command–H** to open your home folder. Drag the `workspace` folder into **Favorites** in the left sidebar. If the sidebar is hidden, choose **View → Show Sidebar**. [Apple’s Finder sidebar guide](https://support.apple.com/guide/mac-help/mchl83c9e8b8/mac)
