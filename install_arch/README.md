# install_arch

```shell
archinstall --config-url https://raw.githubusercontent.com/terui3/dotfiles/main/install_arch/user_configuration.json
```
次を設定してインストールし reboot。
- Disk configuration
- Hostname
- Authentication

## git と github-cli のインストール
```shell
sudo pacman -S git github-cli
```
```shell
gh auth login
git clone https://github.com/terui3/dotfiles
```
