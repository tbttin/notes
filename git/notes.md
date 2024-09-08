# Dotfiles

## Initialization

1. Initialize a bare repo:

   ```bash
   git init --bare "$HOME/.config/dotfiles.git"
   ```

2. Create `config` alias:

   ```bash
   echo "alias config='/usr/bin/git \
     --git-dir=\$HOME/.config/dotfiles.git \
     --work-tree=\$HOME'" >> ~/.bashrc
   source ~/.bashrc
   ```

3. Config `dotfiles.git` to not show *untracked files*:

   ```bash
   config config --local -- status.showUntrackedFiles no
   ```

## Usages

- Add -- commit -- push:

  ```bash
  config add ~/.bashrc
  config commit -m "Add 'bashrc'"
  config remote add origin 'https://host/path/to/repo.git'
  config push --set-upstream origin
  ```

## Re-installation

- Clone dotfile repo:

  ```bash
  config clone --bare 'https://host/path/to/repo.git' \
    "$HOME/.config/dotfiles.git"
  ```

- Checkout dotfiles to home (logged out and backed up conflict files):

  ```bash
  config checkout
  ```

- Or

  ```bash
  curl --silent --location 'https://shortened-url-script' |
    /usr/bin/bash
  ```

## Miscellany

- List all tracked files in a bare repository:

  ```bash
  config ls-tree --full-tree --name-only -r HEAD
  ```

# Submodules

## Add submodules

- `cd` to project directory.

- `git submodule add <url> <dir>`

## Remove submodules

```bash
git rm <path-to-submodule>
rm -rf .git/modules/<path-to-submodule>
git config --remove-section submodule.<path-to-submodule>
```

# Miscellany

- Git `log` track moved files:

  ```bash
  git log --follow [--patch] -- <filenames>
  ```
- Create remote repository:

  ```bash
  mkdir my-git.git
  cd my-git.git
  GIT_DIR=. git init # or
  git init --bare /path/to/my-git.git
  ```

- Git branching strategies vs. trunk-based development?

- *Symbolic ref* is a ref that point to another ref.

  A symbolic ref is a regular file that stores a string that begins with
  `ref: refs/`.

- How to mange remotes, add tracking branches??

  + `origin` is an **alias** to a remote repository.

  + `git push <branch> <remote>/<branch>`

