# Simple Paper + Playit test

This repository is a clean, temporary test setup. It does not modify the Nebula Network repository.

## Start in a GitHub Codespace

1. Open this repository and create a Codespace in the South Asia region if offered.
2. Open the Codespace terminal.
3. Ensure Java 21 and Python 3 are installed.
4. Run:

```bash
chmod +x start-test-server.sh
./start-test-server.sh
```

The script downloads the latest Paper build for Minecraft 1.21.11, accepts the Minecraft EULA, starts the test server, installs the official Playit Linux agent if needed, and launches Playit.

## Playit setup

- Claim the agent using the link shown in the terminal.
- Create a **Minecraft Java (TCP)** tunnel to local port **25565**.
- For a later Simple Voice Chat test, create a **UDP** tunnel to local port **24454** and configure the mod to use the matching public UDP address/port.

Keep this Codespace running while testing. Codespaces are temporary development environments and are not 24/7 hosting.

## Stop

In another terminal:

```bash
cd ~/minecraft-test
kill "$(cat server.pid)" 2>/dev/null || true
``

Playit can be stopped with Ctrl+C in its terminal.

Server files are stored in `~/minecraft-test` inside the Codespace, not in Git. Back up anything you want to keep before deleting the Codespace.
