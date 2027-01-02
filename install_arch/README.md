# install_arch

```shell
archinstall --config-url https://raw.githubusercontent.com/terui3/dotfiles/main/install_arch/user_configuration.json
```
次を設定してインストールし reboot。
- Disk configuration
- Hostname
- Authentication

## git をインストールしてリポジトリを clone する
```shell
sudo pacman -S git
git clone https://github.com/terui3/dotfiles
```

## push する必要があれば github-cli をインストール
```shell
sudo pacman -S github-cli
gh auth login
```
