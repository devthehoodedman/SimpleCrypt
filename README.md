# SimpleCrypt

A lightweight Bash script that simplifies the usage of GPG to encrypt and decrypt files directly from the terminal without needing to remember complex commands.

## Requirements

- GNU/Linux
- GPG (`gnupg`)

## Installation

### Step 1: Download the Script

Download the latest version from the [Releases](https://github.com/devthehoodedman/SimpleCrypt/releases) page.

### Step 2: Ensure GPG Is Installed

Open a terminal and make sure you have GPG installed on your system (it is pre-installed on most GNU/Linux distributions).

**Debian / Ubuntu:**

```bash
sudo apt install gpg
```

**Arch Linux:**

```bash
sudo pacman -S gpg
```

### Step 3: Install `simplecrypt` to Your User Bin Folder

In the folder where you downloaded `SimpleCrypt.sh` open a terminal and run:

```bash
mkdir -p ~/.local/bin && cp SimpleCrypt.sh ~/.local/bin/simplecrypt && chmod +x ~/.local/bin/simplecrypt && grep -qxF 'export PATH="$HOME/.local/bin:$PATH"' ~/.bashrc || echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
```

## Usage

### Step 1: Go to Your File's Folder

Open a terminal and move (`cd`) to the folder containing the file you want to encrypt or decrypt:

```bash
cd /path/to/your/folder
```

### Step 2: Check File Names (Optional)

Run `ls` if you want to see the exact file names in the current folder:

```bash
ls
```

### Step 3: Run `simplecrypt`

Type `simplecrypt`, follow the on-screen instructions, and voila:

```bash
simplecrypt
```

## License

This project is licensed under the **GNU General Public License v3.0 (GPLv3)**. See the [LICENSE](LICENSE) file for details.
