# Simple Paper + Playit test

This repository is a clean, temporary test setup. It does not modify the Nebula Network repository.

## Start in a GitHub Codespace

1. Open this repository and create a Codespace on `main`.
2. Open the Codespace terminal.
3. Run:

```bash
chmod +x start-test-server.sh
./start-test-server.sh
```

The script checks for Java 21 and Python 3, downloads Paper for Minecraft 1.21.11, and installs the official Playit Linux agent if needed. It asks you to confirm the Minecraft EULA before starting the server.

## Startup order

1. The script runs `playit setup`; open the claim URL shown in the terminal and approve the agent.
2. In your Playit dashboard, create a **Minecraft Java (TCP)** tunnel to local port **25565**.
3. Copy the public hostname and port from the dashboard and paste it into the terminal when prompted.
4. The script starts Paper and then runs Playit. Keep the terminal running.

For a later Simple Voice Chat test, configure a separate UDP tunnel to the voice-chat port used by the mod. The public Minecraft address and voice-chat address are separate.

Codespaces are temporary development environments, not dependable 24/7 hosting. Server files are stored in `~/minecraft-test` inside the Codespace, not in Git. Back up anything you want to keep before deleting the Codespace.

## Stop the server

In another terminal:

```bash
cd ~/minecraft-test
kill "$(cat server.pid)" 2>/dev/null || true
```

Playit can be stopped with Ctrl+C in its terminal.
