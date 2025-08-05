# Linux VM Development Environment Setup

This repository contains a shell script that automatically sets up a complete development environment on a fresh Debian or Ubuntu Linux VM. The script installs and configures essential development tools including zsh, oh-my-zsh, GCC, GDB, gprof, make, pkg-config, and Doxygen.

## What Gets Installed

- **Zsh** - Modern shell with Oh My Zsh framework
- **Oh My Zsh** - Framework for managing Zsh configuration
- **GCC/G++** - GNU Compiler Collection for C/C++
- **GDB** - GNU Debugger
- **gprof** - GNU Profiler for performance analysis
- **make** - Build automation tool
- **pkg-config** - Package configuration tool
- **Doxygen** - Documentation generator
- **Additional utilities** - curl, wget, git, build-essential

## Prerequisites

- Fresh Debian or Ubuntu Linux VM
- SSH access to the VM
- User account with sudo privileges
- Internet connection on the VM

## Installation Methods

### Method 1: Direct Download (Recommended)

If your VM has internet access, you can download and run the script directly:

```bash
# SSH into your VM
ssh username@your-vm-ip

# Download the script
curl -O https://raw.githubusercontent.com/Squidonomics/c-vm-setup/main/setup.sh

# Make it executable
chmod +x setup.sh

# Run the script
./setup.sh
```

### Method 2: Copy via SCP

If you have the script locally and want to transfer it via SCP:

```bash
# From your local machine, copy the script to the VM
scp setup.sh username@your-vm-ip:~/

# SSH into your VM
ssh username@your-vm-ip

# Make the script executable
chmod +x setup.sh

# Run the script
./setup.sh
```

### Method 3: Copy and Paste

If you prefer to copy the script content manually:

```bash
# SSH into your VM
ssh username@your-vm-ip

# Create the script file
nano setup.sh

# Copy and paste the entire content of setup.sh from this repository
# Save and exit (Ctrl+X, then Y, then Enter in nano)

# Make it executable
chmod +x setup.sh

# Run the script
./setup.sh
```

### Method 4: Git Clone

If git is already available on your VM:

```bash
# SSH into your VM
ssh username@your-vm-ip

# Clone this repository
git clone https://github.com/Squidonomics/c-vm-setup.git

# Navigate to the directory
cd c-vm-setup

# Make the script executable
chmod +x setup.sh

# Run the script
./setup.sh
```

## Usage

1. **Connect to your VM**:
   ```bash
   ssh username@your-vm-ip
   ```

2. **Transfer the script** using one of the methods above

3. **Run the script**:
   ```bash
   ./setup.sh
   ```

4. **Follow the prompts**:
   - The script will ask for your sudo password when needed
   - It will automatically detect if you're running Debian or Ubuntu
   - Installation progress will be displayed with colored output

5. **After completion**:
   - Log out and log back in (or restart your terminal)
   - Your default shell will now be zsh with Oh My Zsh
   - All development tools will be ready to use

## What the Script Does

1. **System Detection** - Verifies you're running Debian/Ubuntu
2. **Package Updates** - Updates the package list
3. **Essential Packages** - Installs all required development tools
4. **Oh My Zsh Setup** - Downloads and configures Oh My Zsh
5. **Shell Configuration** - Sets zsh as default shell and creates .zshrc
6. **Verification** - Checks that all tools are properly installed
7. **Instructions** - Displays helpful commands and next steps

## Sample Output

```
=================================================================
         Linux VM Development Environment Setup Script
=================================================================

[INFO] Detected OS: Ubuntu 22.04.3 LTS
[INFO] Updating package lists...
[SUCCESS] Package lists updated
[INFO] Installing essential packages...
[SUCCESS] gcc installed
[SUCCESS] g++ installed
[SUCCESS] gdb installed
...
[SUCCESS] Development environment setup completed!
```

## Useful Commands After Setup

Once the script completes, you'll have access to these commands:

### Compilation
```bash
# Compile C with warnings
gcc -Wall -Wextra -std=c99 file.c -o output

# Compile C++ with warnings  
g++ -Wall -Wextra -std=c++17 file.cpp -o output

# Quick compilation aliases (added to .zshrc)
gccw file.c -o output    # gcc with warnings
g++w file.cpp -o output  # g++ with warnings
```

### Debugging
```bash
# Debug a program
gdb ./program

# Common GDB commands:
# (gdb) break main      - Set breakpoint at main
# (gdb) run             - Start program
# (gdb) next            - Step to next line
# (gdb) print variable  - Print variable value
# (gdb) quit            - Exit GDB
```

### Profiling
```bash
# Compile with profiling enabled
gcc -pg file.c -o output

# Run the program (generates gmon.out)
./output

# View profiling results
gprof output
```

### Documentation
```bash
# Generate documentation (requires Doxyfile)
doxygen Doxyfile
```

### Build Automation
```bash
# Use make with Makefile
make

# Clean build artifacts
make clean
```

## Troubleshooting

### Permission Issues
If you get permission errors:
```bash
# Make sure the script is executable
chmod +x setup.sh

# Ensure your user has sudo privileges
sudo -v
```

### Network Issues
If downloads fail:
- Check internet connectivity: `ping google.com`
- Try using a different mirror or wait and retry

### Shell Not Changing
If zsh doesn't become your default shell:
```bash
# Manually change shell
chsh -s $(which zsh)

# Or start zsh manually
zsh
```

### Oh My Zsh Issues
If Oh My Zsh doesn't install properly:
```bash
# Manual installation
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

## Customization

The script creates a basic `.zshrc` configuration. You can customize it further:

```bash
# Edit your zsh configuration
nano ~/.zshrc

# Add more plugins
plugins=(git docker node npm)

# Change theme
ZSH_THEME="agnoster"

# Add custom aliases
alias myalias="my command"

# Reload configuration
source ~/.zshrc
```

## Support

If you encounter issues:

1. Check that you're running a supported OS (Debian/Ubuntu)
2. Ensure you have sudo privileges
3. Verify internet connectivity
4. Check the script output for specific error messages
5. Try running individual commands manually to isolate issues

## Contributing

Feel free to submit issues or pull requests to improve this setup script!

## License

This project is open source and available under the MIT License.
