# dotfiles

Yet Another Dotfiles project.

## Installation

```bash
mkdir -p ~/git/pgreze
git clone --recursive git@github.com:pgreze/dotfiles.git ~/git/pgreze/dotfiles
~/git/pgreze/dotfiles/install.sh
```

### OSX 🍏

Homebrew:
```bash
# https://brew.sh/
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew doctor

# Essentials
brew install coreutils bash grep findutils curl wget gzip tree ncdu htop autojump tmux
brew install python3 latex2rtf mkvtoolnix irssi ffmpeg gcc cmake kubectx
brew install git gh git-flow git-delta # git-subrepo
brew install exa procs bat ripgrep dust bandwhich miniserve pipx zsh-autosuggestions

# Python2 https://stackoverflow.com/a/60345962/5489877
wget https://raw.githubusercontent.com/Homebrew/homebrew-core/86a44a0a552c673a05f11018459c9f5faae3becc/Formula/python@2.rb
brew install python@2.rb && rm python@2.rb
## Alternative with pyenv:
brew install pyenv && pyenv install 2.7.18

# TODO: kibi fdfind ytop licensor LINE
# brew install mas        # https://github.com/mas-cli/mas 📦 Mac App Store command line interface
brew install robotsandpencils/made/xcodes # Allowing to install/manage several XCode versions.

brew install worktrunk # https://worktrunk.dev/
```

Homebrew cask:
```bash
# Notice: lunar is not working well with my LG ultrawide
brew install --cask shifty keepassxc google-drive the-unarchiver qlmarkdown
brew install --cask obsidian rectangle bartender nordvpn telegram
brew install --cask iterm2 visual-studio-code trailer sloth
brew install --cask android-sdk jetbrains-toolbox jd-gui visualvm # intellij-idea-ce android-studio
brew install --cask transmission slack discord vlc firefox virtualbox android-file-transfer libreoffice skype electrum cyberduck
brew install --cask raspberry-pi-imager

brew install --cask raycast # spotlight alternative https://www.raycast.com/
# OR
brew trust --tap abue-ammar/tinycast && brew tap abue-ammar/tinycast
brew install --cask tinycast # spotlight alternative https://github.com/abue-ammar/tinycast

brew install --cask docker docker-machine
# OR
brew install podman podman-desktop
brew tap slp/krunkit && brew install krunkit # for Apple silicon
sudo ln -sf "$(which podman)" /usr/local/bin/docker
```

https://endoflife.date/java
```bash
# Recommended way
curl -s "https://get.sdkman.io" | bash
for i in gradle kotlin kscript; do sdk install $i;done
sdk list java | grep -E '(tem|zulu)' | grep -E '(8|11|17)'
sdk install java $version

# With homebrew
brew tap homebrew/cask-versions && brew install --cask temurin8 temurin11
```

Others:
```bash
pip3 install pyftpdlib    # python3 -m pyftpdlib (expose ftp server)
pip3 install adb-enhanced # https://github.com/ashishb/adb-enhanced
```


### Linux 🐧

```bash
sudo apt install -y bat exa autojump tree
```


## Git identity per account

Repos are stored in `~/git/<account>/<repo>`. The account folder drives the git
identity (name, email, signing key):

- Each account keeps its own identity next to its repos, in
  `~/git/<account>/.gitconfig`, following the convention `name = <account>`,
  `email = <account address>`, `signingkey = the SSH key of the account`.
- `~/.gitconfig.local` (machine specific, not tracked by this repo) holds an
  `includeIf` block per account, and is included **last** by `~/.gitconfig`:
  ```gitconfig
  [includeIf "gitdir:~/git/<account>/**"]
      path = ~/git/<account>/.gitconfig
  ```
- A repo's own `.git/config` overrides everything.

So the precedence is: repo `.git/config` > `~/.gitconfig.local` >
`~/git/<account>/.gitconfig` > `~/.gitconfig` defaults.

There is **no global identity**: `user.useConfigOnly = true` stops git from
guessing one, so a repo that belongs to no account fails with *"Author identity
unknown"* instead of committing with a random identity.

Worktrees are covered without any extra rule: a linked worktree
(`git worktree add`) keeps its git directory in `<repo>/.git/worktrees/<name>`,
inside the account folder, so it inherits the identity of the account. A clone
or a bare repo living in `~/git/worktrees` needs its own `includeIf` block.

Every commit is signed (`commit.gpgsign = true`, `gpg.format = ssh`) and the
signatures are verified against `~/.ssh/allowed_signers`, which lists the
public key of each account. The setting is global, the file is machine
specific:

```gitconfig
[gpg "ssh"]
	allowedSignersFile = ~/.ssh/allowed_signers
```

So `git log --show-signature` reports a *Good* signature, and `%G?` returns
`G`. A commit with no identity, or with a key that is not allowed, fails.

The allowed signers file is generated from the identities of the accounts, so
it always lists the key each account signs with:

```bash
git-allowed-signers          # regenerate ~/.ssh/allowed_signers
git-allowed-signers --check  # exit 1 if the file is out of date
```

Add an account with `git-identity --init <account>`, then add the printed
`includeIf` block to `~/.gitconfig.local`.

```bash
git-identity             # show the identity in effect and where it comes from
git-identity --account   # print the account folder of the current repo
git-identity --clean     # drop repo local user.* overrides
git-identity --init <account>  # create the identity file of a new account
```


## SSH keys

After enabling *remote login* in *Sharing* preferences,
enable cross auto-login between old and new PCs:

```bash
# On previous PC
ssh user@new_pc mkdir .ssh
scp ~/.ssh/config ~/.ssh/id_rsa* user@new_pc:.ssh
ssh-copy-id -i ~/.ssh/id_rsa.pub user@new_pc
# On new PC
ssh-copy-id -i ~/.ssh/id_rsa.pub user@old_pc
```


## References

- [the-art-of-command-line](https://github.com/jlevy/the-art-of-command-line) for all shiny tools.
- ![[twitter](https://twitter.com/jesusprubio/status/1237752138069094400/photo/1)](https://user-images.githubusercontent.com/14812354/77229554-236ef580-6bd2-11ea-8293-8c611a64a507.png) featuring:
  - https://github.com/ogham/exa
  - https://github.com/dalance/procs
  - https://github.com/sharkdp/bat
  - https://github.com/BurntSushi/ripgrep
  - https://github.com/ilai-deutel/kibi
  - https://github.com/sharkdp/fd
  - https://github.com/bootandy/dust
  - https://github.com/sharkdp/hyperfine
  - https://github.com/cjbassi/ytop
  - https://github.com/imsnif/bandwhich
  - https://github.com/svenstaro/miniserve
  - https://github.com/raftario/licensor

## OSX Tips

### Stop display this annoying terminal when pressing Cmd+Shift+A

[Manual operation](https://intellij-support.jetbrains.com/hc/en-us/articles/360005137400-Cmd-Shift-A-hotkey-opens-Terminal-with-apropos-search-instead-of-the-Find-Action-dialog)
or [script based](https://gist.github.com/mrmanc/72eb1712472242e8962661f59ea60ca8)

### How to Enable Key Repeating

See [this article for details](https://www.howtogeek.com/267463/how-to-enable-key-repeating-in-macos/):
```
defaults write -g ApplePressAndHoldEnabled -bool false
```


### Change screenshots location

Before:
```
defaults write com.apple.screencapture location "/Users/pgreze/Drive/Screenshots/"
killall SystemUIServer
```

Now press Command+Shift+5 and change it in screenshot app:
![](https://www.howtogeek.com/wp-content/uploads/2019/01/img_5c521fdaac323.jpg.pagespeed.ce.WG_Ijkk6kr.jpg)
