# Docker Setup for Ubuntu (WSL2)

This guide helps you install and configure Docker on Ubuntu running in WSL2 (Windows Subsystem for Linux).

## Prerequisites

- Windows 10 version 2004+ (Build 19041+) or Windows 11
- WSL2 installed and enabled
- Ubuntu distribution installed in WSL2
- Administrative privileges on Windows

## Installation Steps

### 1. Enable systemd in WSL2

Systemd is required for Docker to run properly in WSL2.

1. Create or edit the WSL configuration file:
   ```bash
   sudo nano /etc/wsl.conf
   ```

2. Add the following configuration:
   ```ini
   [boot]
   systemd=true
   ```

3. Save the file and exit the editor

4. Restart WSL from PowerShell/Command Prompt:
   ```powershell
   wsl --shutdown
   ```

5. Reopen your Ubuntu distribution and verify systemd is running:
   ```bash
   systemctl --version
   ```

### 2. Install Docker

Run the automated installation script:

```bash
chmod +x docker-autoconf.sh
./docker-autoconf.sh
```

#### What the script does:

1. **Installs required dependencies** - ca-certificates, curl, gnupg, lsb-release
2. **Adds Docker's official GPG key** - Ensures package authenticity
3. **Configures Docker repository** - Adds official Docker apt repository
4. **Installs Docker components**:
   - Docker Engine (docker-ce)
   - Docker CLI (docker-ce-cli)
   - containerd runtime
   - Docker Buildx plugin
   - Docker Compose plugin (v2)
5. **Enables Docker service** - Configures Docker to start automatically
6. **Adds user to docker group** - Allows running Docker without sudo

### 3. Finalize Installation

After the script completes:

1. **Close your WSL session completely**

2. **Shutdown WSL from PowerShell/Command Prompt:**
   ```powershell
   wsl --shutdown
   ```

3. **Reopen your Ubuntu distribution**

4. **Verify Docker installation:**
   ```bash
   docker --version
   docker compose version
   ```

5. **Test Docker with hello-world:**
   ```bash
   docker run hello-world
   ```

## Verification

If Docker is working correctly, you should see:
- Docker version information displayed
- The hello-world container runs successfully
- No permission errors when running Docker commands

## Usage Examples

### Basic Docker Commands

```bash
# Check Docker status
systemctl status docker

# List running containers
docker ps

# List all containers (including stopped)
docker ps -a

# List images
docker images

# Pull an image
docker pull ubuntu:latest

# Run a container
docker run -it ubuntu:latest bash

# Run a container in detached mode
docker run -d -p 80:80 nginx
```

### Docker Compose

Docker Compose v2 is installed as a Docker plugin:

```bash
# Run compose file
docker compose up

# Run in detached mode
docker compose up -d

# Stop services
docker compose down

# View logs
docker compose logs
```

## Troubleshooting

### Docker daemon not running

If you see "Cannot connect to the Docker daemon":

```bash
# Check Docker service status
sudo systemctl status docker

# Start Docker service
sudo systemctl start docker

# Enable Docker to start on boot
sudo systemctl enable docker
```

### Permission denied errors

If you get permission errors after installation:

1. Verify you're in the docker group:
   ```bash
   groups
   ```

2. If "docker" is not listed, add yourself:
   ```bash
   sudo usermod -aG docker $USER
   ```

3. Log out and log back in (or restart WSL completely):
   ```powershell
   wsl --shutdown
   ```

### systemd not available

If systemd is not starting:

1. Ensure you're running WSL2 (not WSL1):
   ```powershell
   wsl -l -v
   ```

2. If using WSL1, upgrade to WSL2:
   ```powershell
   wsl --set-version Ubuntu 2
   ```

3. Verify Windows version supports systemd (Windows 11 or Windows 10 with recent updates)

### Slow performance

For better Docker performance in WSL2:

1. Store project files in the Linux filesystem (not `/mnt/c/`)
2. Configure Docker memory limits if needed
3. Consider using Docker Desktop for Windows as an alternative

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [WSL2 Documentation](https://docs.microsoft.com/en-us/windows/wsl/)
- [Docker on WSL2 Best Practices](https://docs.docker.com/desktop/wsl/)

## Uninstalling Docker

If you need to remove Docker:

```bash
# Stop Docker service
sudo systemctl stop docker

# Remove Docker packages
sudo apt remove docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Remove Docker data (optional - this deletes all containers, images, volumes)
sudo rm -rf /var/lib/docker
sudo rm -rf /var/lib/containerd

# Remove repository
sudo rm /etc/apt/sources.list.d/docker.list
sudo rm /etc/apt/keyrings/docker.gpg
```

## Notes

- This installation uses Docker Engine (native Linux installation), not Docker Desktop
- Docker Compose v2 is installed as a plugin (use `docker compose` instead of `docker-compose`)
- The installation follows Docker's official Ubuntu installation guide
- systemd must be enabled for Docker to function properly in WSL2