# VS Code Server with Mise

This project provides a Docker Compose setup for [linuxserver/code-server](https://hub.docker.com/r/linuxserver/code-server) with integrated support for [mise](https://mise.jdx.dev/). Programming languages and tools installed via `mise` are persistent across container restarts and updates.

With `mise`, you can easily install and manage multiple versions of virtually any language or tool, including:
- **Node.js**
- **Python**
- **Go**
- **Rust**
- **Ruby**, **Java**, **PHP**, and many others (anything supported by `asdf` or `mise` plugins).

## Structure

- `docker-compose.yml`: Container configuration.
- `.env`: Environment variables for configuration.
- `.env.example`: Template for environment variables.
- `.gitignore`: Git ignore rules for sensitive and data files.
- `install_mise.sh`: Script to install and activate `mise` within the container.
- `config/`: Persistent storage for VS Code settings and extensions.
- `mise_data/`: Persistent storage for `mise` (tools, plugins, and shims).

## Quick Start

1. **Prepare configuration:**
   The setup automatically creates a `.env` file from `.env.example` if it doesn't exist. You can manually copy it:
   ```bash
   cp .env.example .env
   ```

2. **Start the container:**
   ```bash
   docker compose up -d
   ```

3. **Access VS Code:**
   Open your browser at `http://localhost:8443` (or the port defined in `.env`).
   The default password is `password`.

4. **Install Mise:**
   Open the terminal inside VS Code and run:
   ```bash
   source ~/install_mise.sh
   ```

## Configuration

Edit the `.env` file to customize your setup:

- **PASSWORD**: The login password for the VS Code web interface.
- **PORT**: The host port to access VS Code (default: `8443`).
- **PUID/PGID**: User and Group IDs to match your host user for permission consistency.
- **TZ**: Timezone setting (e.g., `Europe/London`).