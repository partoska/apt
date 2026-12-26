# Partoska Laboratory APT Repository

Official APT repository for [Partoska Laboratory](https://lab.partoska.com) tools, for Ubuntu 24.04, Debian 13 and newer (amd64, arm64, armhf).

## Install

Add the repository once:

```bash
curl -fsSL https://partoska.github.io/apt/setup.sh | sudo sh
```

[The script](web/setup.sh) adds the signing key and the repository, and installs nothing. To do the same by hand:

```bash
curl -fsSL https://partoska.github.io/apt/partoska.gpg \
  | sudo tee /usr/share/keyrings/partoska.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/partoska.gpg]" \
  "https://partoska.github.io/apt ./" \
  | sudo tee /etc/apt/sources.list.d/partoska.list
sudo apt update
```

Then install what you need:

```bash
sudo apt install p6a dpal bikini cisivi liteblob
# Optional: Storage plugins for LiteBlob
sudo apt install liteblob-s3 liteblob-webdav
```

## Packages

| Package | Description | Source |
|---------|-------------|--------|
| [`p6a`](https://partoska.com/p6a) | Command-line tool to manage and sync your event photos from Partoska | [p6a-cmd](https://github.com/partoska/p6a-cmd) |
| [`dpal`](https://lab.partoska.com/dpal) | Compact user-space tool for process management (Daemon Pal) | [dpal](https://github.com/partoska/dpal) |
| [`bikini`](https://lab.partoska.com/bikini) | Query and edit INI files from the command line | [bikini](https://github.com/partoska/bikini) |
| [`cisivi`](https://lab.partoska.com/cisivi) | Query and edit CSV files from the command line | [cisivi](https://github.com/partoska/cisivi) |
| [`liteblob`](https://lab.partoska.com/liteblob) | Simple, streaming object storage | [liteblob](https://github.com/partoska/liteblob) |
| [`liteblob-s3`](https://github.com/partoska/liteblob-s3) | S3 storage plugin for LiteBlob | [liteblob-s3](https://github.com/partoska/liteblob-s3) |
| [`liteblob-webdav`](https://github.com/partoska/liteblob-webdav) | WebDAV storage plugin for LiteBlob | [liteblob-webdav](https://github.com/partoska/liteblob-webdav) |

Please report problems in the issues of the tool's own repository.

## Updating

New versions arrive with your regular system updates:

```bash
sudo apt update && sudo apt upgrade
```

## Signing key

The package index is signed. The fingerprint of the key is:

```
45C7 DBBC A290 7B60 0C2A  0756 8DE0 867F 9AA1 983A
```

To check the key you downloaded:

```bash
gpg --show-keys --with-fingerprint /usr/share/keyrings/partoska.gpg
```

## Removing

```bash
curl -fsSL https://partoska.github.io/apt/setup.sh | sudo sh -s -- --remove
```

Or by hand:

```bash
sudo rm /etc/apt/sources.list.d/partoska.list \
  /usr/share/keyrings/partoska.gpg
sudo apt update
```

Installed tools stay until you remove them with `sudo apt remove`.

## Links

- [Web page of this repository](https://partoska.github.io/apt/) with the current versions
- [Partoska Laboratory](https://lab.partoska.com) and [its products](https://lab.partoska.com/en/products)
- [Partoska](https://www.partoska.com)
- Also available through [Homebrew](https://github.com/partoska/homebrew-tap) and [Scoop](https://github.com/partoska/scoop-bucket)
