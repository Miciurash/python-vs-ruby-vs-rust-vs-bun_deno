#!/bin/bash -e
source versions.sh

echo "=== Installing Python versions ==="
if [ "$(which venv/bin/uv)" == "" ]; then
    python -m venv venv
    venv/bin/pip install uv
fi
venv/bin/uv python install $PY_VERSIONS

echo ""
echo "=== Installing Node.js ==="
export NVM_DIR="$HOME/.nvm"
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
    echo "Installing NVM..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.0/install.sh | bash
    export NVM_DIR="$HOME/.nvm"
fi
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm install $NODE_VERSION
echo "Node.js $(node --version) installed"

echo ""
echo "=== Installing Deno ==="
# Install Deno
if ! command -v deno &> /dev/null; then
    echo "Installing Deno..."
    curl -fsSL https://deno.land/install.sh | sh
    export PATH="$HOME/.deno/bin:$PATH"
fi
# Install specific Deno version if different from current
if [ "$(deno --version 2>/dev/null | head -n1 | awk '{print $2}')" != "$DENO_VERSION" ]; then
    deno upgrade --version $DENO_VERSION 2>/dev/null || echo "Could not upgrade to Deno $DENO_VERSION, using installed version"
fi
echo "Deno $(deno --version 2>/dev/null | head -n1) installed"

echo ""
echo "=== Installing Bun ==="
# Install Bun
if ! command -v bun &> /dev/null; then
    echo "Installing Bun..."
    curl -fsSL https://bun.sh/install | bash
    export PATH="$HOME/.bun/bin:$PATH"
fi
# Install specific Bun version if different from current
if [ "$(bun --version 2>/dev/null)" != "$BUN_VERSION" ]; then
    bun upgrade --version $BUN_VERSION 2>/dev/null || echo "Could not upgrade to Bun $BUN_VERSION, using installed version"
fi
echo "Bun $(bun --version) installed"

echo ""
echo "=== Installing Ruby ==="
# Install Ruby using rbenv if not present
if ! command -v ruby &> /dev/null; then
    if command -v brew &> /dev/null; then
        echo "Installing Ruby via Homebrew..."
        brew install ruby
    elif command -v apt-get &> /dev/null; then
        echo "Installing Ruby via apt..."
        sudo apt-get update
        sudo apt-get install -y ruby-full
    else
        echo "Warning: Could not auto-install Ruby. Please install manually:"
        echo "  macOS: brew install ruby"
        echo "  Ubuntu/Debian: sudo apt-get install ruby-full"
        echo "  Or use rbenv/rvm for version management"
    fi
else
    echo "Ruby $(ruby --version) is already installed"
fi

echo ""
echo "=== Installing PHP ==="
# Install PHP if not present
if ! command -v php &> /dev/null; then
    if command -v brew &> /dev/null; then
        echo "Installing PHP via Homebrew..."
        brew install php
    elif command -v apt-get &> /dev/null; then
        echo "Installing PHP via apt..."
        sudo apt-get update
        sudo apt-get install -y php-cli
    else
        echo "Warning: Could not auto-install PHP. Please install manually:"
        echo "  macOS: brew install php"
        echo "  Ubuntu/Debian: sudo apt-get install php-cli"
    fi
else
    echo "PHP $(php --version | head -n1) is already installed"
fi

echo ""
echo "=== Installing Go ==="
# Install Go if not present
if ! command -v go &> /dev/null; then
    if command -v brew &> /dev/null; then
        echo "Installing Go via Homebrew..."
        brew install go
    elif command -v apt-get &> /dev/null; then
        echo "Installing Go via apt..."
        sudo apt-get update
        sudo apt-get install -y golang
    else
        echo "Warning: Could not auto-install Go. Please install manually:"
        echo "  macOS: brew install go"
        echo "  Ubuntu/Debian: sudo apt-get install golang"
        echo "  Or download from: https://golang.org/dl/"
    fi
else
    echo "Go $(go version) is already installed"
fi

echo ""
echo "=== Installing C# (.NET) ==="
# Install .NET SDK if not present
if ! command -v dotnet &> /dev/null; then
    if command -v brew &> /dev/null; then
        echo "Installing .NET SDK via Homebrew..."
        brew install dotnet
    elif command -v apt-get &> /dev/null; then
        echo "Installing .NET SDK via apt..."
        wget https://packages.microsoft.com/config/ubuntu/$(lsb_release -rs)/packages-microsoft-prod.deb -O /tmp/packages-microsoft-prod.deb
        sudo dpkg -i /tmp/packages-microsoft-prod.deb
        sudo apt-get update
        sudo apt-get install -y dotnet-sdk-9.0
        rm /tmp/packages-microsoft-prod.deb
    else
        echo "Warning: Could not auto-install .NET SDK. Please install manually:"
        echo "  macOS: brew install dotnet"
        echo "  Linux: https://learn.microsoft.com/en-us/dotnet/core/install/linux"
        echo "  Or download from: https://dotnet.microsoft.com/download"
    fi
else
    echo ".NET SDK $(dotnet --version) is already installed"
fi

echo ""
echo "=== Installing Java ==="
# Install Java if not present
if ! command -v java &> /dev/null; then
    if command -v brew &> /dev/null; then
        echo "Installing Java (OpenJDK) via Homebrew..."
        brew install openjdk
    elif command -v apt-get &> /dev/null; then
        echo "Installing Java (OpenJDK) via apt..."
        sudo apt-get update
        sudo apt-get install -y default-jdk
    else
        echo "Warning: Could not auto-install Java. Please install manually:"
        echo "  macOS: brew install openjdk"
        echo "  Ubuntu/Debian: sudo apt-get install default-jdk"
        echo "  Or download from: https://adoptium.net/"
    fi
else
    echo "Java $(java -version 2>&1 | head -n1) is already installed"
fi

echo ""
echo "=== Installing Rust ==="
# Install Rust if not present
if ! command -v rustc &> /dev/null; then
    echo "Installing Rust..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    export PATH="$HOME/.cargo/bin:$PATH"
    source "$HOME/.cargo/env"
else
    rustup update
    echo "Rust $(rustc --version) updated"
fi

echo ""
echo "=== Installing Zig ==="
# Install Zig
if ! command -v zig &> /dev/null; then
    if command -v brew &> /dev/null; then
        echo "Installing Zig via Homebrew..."
        brew install zig
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "Downloading Zig for Linux..."
        ZIG_TARBALL="zig-linux-x86_64-${ZIG_VERSION}.tar.xz"
        wget "https://ziglang.org/download/${ZIG_VERSION}/${ZIG_TARBALL}" -P /tmp
        tar -xf "/tmp/${ZIG_TARBALL}" -C "$HOME"
        mkdir -p "$HOME/.zig"
        mv "$HOME/zig-linux-x86_64-${ZIG_VERSION}"/* "$HOME/.zig/"
        rm -rf "$HOME/zig-linux-x86_64-${ZIG_VERSION}" "/tmp/${ZIG_TARBALL}"
        echo "Zig installed to $HOME/.zig"
        echo "Add $HOME/.zig to your PATH"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        echo "Downloading Zig for macOS..."
        ZIG_TARBALL="zig-macos-aarch64-${ZIG_VERSION}.tar.xz"
        if [[ $(uname -m) == "x86_64" ]]; then
            ZIG_TARBALL="zig-macos-x86_64-${ZIG_VERSION}.tar.xz"
        fi
        curl -L "https://ziglang.org/download/${ZIG_VERSION}/${ZIG_TARBALL}" -o "/tmp/${ZIG_TARBALL}"
        tar -xf "/tmp/${ZIG_TARBALL}" -C "$HOME"
        mkdir -p "$HOME/.zig"
        mv "$HOME"/zig-macos-*-${ZIG_VERSION}/* "$HOME/.zig/"
        rm -rf "$HOME"/zig-macos-*-${ZIG_VERSION} "/tmp/${ZIG_TARBALL}"
        echo "Zig installed to $HOME/.zig"
        echo "Add $HOME/.zig to your PATH"
    else
        echo "Warning: Could not auto-install Zig. Please install manually from:"
        echo "  https://ziglang.org/download/"
        echo "  Or use: brew install zig (on macOS)"
    fi
else
    echo "Zig $(zig version) is already installed"
fi

echo ""
echo "=== Installation Complete ==="
echo ""
echo "Installed versions:"
echo "  Python: $PY_VERSIONS"
echo "  Node.js: $(node --version 2>/dev/null || echo 'not found')"
echo "  Deno: $(deno --version 2>/dev/null | head -n1 || echo 'not found')"
echo "  Bun: $(bun --version 2>/dev/null || echo 'not found')"
echo "  Ruby: $(ruby --version 2>/dev/null || echo 'not found')"
echo "  PHP: $(php --version 2>/dev/null | head -n1 || echo 'not found')"
echo "  Go: $(go version 2>/dev/null || echo 'not found')"
echo "  C# (.NET): $(dotnet --version 2>/dev/null || echo 'not found')"
echo "  Java: $(java -version 2>&1 | head -n1 || echo 'not found')"
echo "  Rust: $(rustc --version 2>/dev/null || echo 'not found')"
echo "  Zig: $(zig version 2>/dev/null || echo 'not found')"
echo ""
echo "You may need to restart your shell or run:"
echo "  source ~/.bashrc  # or ~/.zshrc"
echo "  export PATH=\$HOME/.deno/bin:\$HOME/.bun/bin:\$HOME/.cargo/bin:\$HOME/.zig:\$PATH"

