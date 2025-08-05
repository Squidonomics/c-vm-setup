#!/bin/bash

# Linux VM Development Environment Setup Script
# Compatible with Debian and Ubuntu systems
# Sets up zsh, oh-my-zsh, gcc, GDB, gprof, make, pkg-config, and doxygen

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to detect OS
detect_os() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        OS=$NAME
        VERSION=$VERSION_ID
    else
        print_error "Cannot detect OS. This script requires Debian or Ubuntu."
        exit 1
    fi
    
    case $OS in
        *"Ubuntu"*|*"Debian"*)
            print_status "Detected OS: $OS $VERSION"
            ;;
        *)
            print_error "Unsupported OS: $OS. This script is designed for Debian/Ubuntu."
            exit 1
            ;;
    esac
}

# Function to update package lists
update_system() {
    print_status "Updating package lists..."
    sudo apt update
    print_success "Package lists updated"
}

# Function to install essential packages
install_essential_packages() {
    print_status "Installing essential packages..."
    
    local packages=(
        "build-essential"
        "gcc"
        "g++"
        "gdb"
        "gprof"
        "make"
        "pkg-config"
        "doxygen"
        "curl"
        "wget"
        "git"
        "zsh"
    )
    
    for package in "${packages[@]}"; do
        if dpkg -l | grep -q "^ii  $package "; then
            print_status "$package is already installed"
        else
            print_status "Installing $package..."
            sudo apt install -y "$package"
            print_success "$package installed"
        fi
    done
}

# Function to install oh-my-zsh
install_oh_my_zsh() {
    print_status "Installing Oh My Zsh..."
    
    if [ -d "$HOME/.oh-my-zsh" ]; then
        print_warning "Oh My Zsh is already installed"
        return
    fi
    
    # Download and install oh-my-zsh
    sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
    
    print_success "Oh My Zsh installed"
}

# Function to configure zsh
configure_zsh() {
    print_status "Configuring Zsh..."
    
    # Change default shell to zsh
    if [ "$SHELL" != "$(which zsh)" ]; then
        print_status "Changing default shell to zsh..."
        chsh -s $(which zsh)
        print_success "Default shell changed to zsh (will take effect on next login)"
    else
        print_status "Zsh is already the default shell"
    fi
    
    # Create basic .zshrc if oh-my-zsh didn't create one
    if [ ! -f "$HOME/.zshrc" ]; then
        print_status "Creating basic .zshrc configuration..."
        cat > "$HOME/.zshrc" << 'EOF'
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load
ZSH_THEME="robbyrussell"

# Which plugins would you like to load?
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration
export PATH=$PATH:/usr/local/bin

# Aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'

# Development aliases
alias gccw='gcc -Wall -Wextra -std=c99'
alias g++w='g++ -Wall -Wextra -std=c++17'
alias valgrind='valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes'
EOF
        print_success ".zshrc configuration created"
    fi
}

# Function to verify installations
verify_installations() {
    print_status "Verifying installations..."
    
    local tools=(
        "gcc:gcc --version"
        "g++:g++ --version"
        "gdb:gdb --version"
        "gprof:gprof --version"
        "make:make --version"
        "pkg-config:pkg-config --version"
        "doxygen:doxygen --version"
        "zsh:zsh --version"
    )
    
    local all_good=true
    
    for tool_info in "${tools[@]}"; do
        local tool_name=$(echo "$tool_info" | cut -d':' -f1)
        local tool_command=$(echo "$tool_info" | cut -d':' -f2)
        
        if command_exists "$tool_name"; then
            local version=$($tool_command 2>&1 | head -n1)
            print_success "$tool_name: $version"
        else
            print_error "$tool_name is not installed or not in PATH"
            all_good=false
        fi
    done
    
    # Check oh-my-zsh
    if [ -d "$HOME/.oh-my-zsh" ]; then
        print_success "Oh My Zsh: Installed"
    else
        print_error "Oh My Zsh: Not installed"
        all_good=false
    fi
    
    if [ "$all_good" = true ]; then
        print_success "All tools are properly installed!"
    else
        print_warning "Some tools may not be properly installed. Please check the output above."
    fi
}

# Function to display final instructions
display_final_instructions() {
    echo ""
    echo "================================================================="
    print_success "Development environment setup completed!"
    echo "================================================================="
    echo ""
    echo "Installed tools:"
    echo "  • Zsh with Oh My Zsh"
    echo "  • GCC (GNU Compiler Collection)"
    echo "  • GDB (GNU Debugger)"
    echo "  • gprof (GNU Profiler)"
    echo "  • make (Build automation tool)"
    echo "  • pkg-config (Package configuration tool)"
    echo "  • Doxygen (Documentation generator)"
    echo ""
    echo "Next steps:"
    echo "  1. Log out and log back in (or restart your terminal)"
    echo "  2. Your default shell is now zsh with Oh My Zsh"
    echo "  3. You can start using all the development tools"
    echo ""
    echo "Useful commands:"
    echo "  • Compile C: gcc -Wall -Wextra -std=c99 file.c -o output"
    echo "  • Compile C++: g++ -Wall -Wextra -std=c++17 file.cpp -o output"
    echo "  • Debug: gdb ./program"
    echo "  • Profile: gcc -pg file.c -o output && ./output && gprof output"
    echo "  • Generate docs: doxygen Doxyfile"
    echo ""
    echo "Happy coding! 🚀"
}

# Main execution
main() {
    echo "================================================================="
    echo "         Linux VM Development Environment Setup Script"
    echo "================================================================="
    echo ""
    
    # Check if running as root
    if [ "$EUID" -eq 0 ]; then
        print_error "Please do not run this script as root (sudo will be used when needed)"
        exit 1
    fi
    
    # Check for sudo access
    if ! sudo -n true 2>/dev/null; then
        print_status "This script requires sudo access. You may be prompted for your password."
        sudo -v
    fi
    
    detect_os
    update_system
    install_essential_packages
    install_oh_my_zsh
    configure_zsh
    verify_installations
    display_final_instructions
}

# Run main function
main "$@"