# Obsidian Sync (headless) on the VPS

1. Install [Obsidian CLI](https://obsidian.md/help/cli) on this host.
2. Follow [Headless Sync](https://obsidian.md/help/sync/headless): sign in, `ob sync-setup`, then run `ob sync` on a schedule.
3. Example systemd unit (adjust paths and user):

```ini
[Unit]
Description=Obsidian Sync for Onto-IQ vault
After=network-online.target

[Service]
Type=oneshot
ExecStart=/usr/local/bin/ob sync --vault /root/obsidian/Onto-IQ
User=root

[Install]
WantedBy=multi-user.target
```

Use a timer to run every few minutes if you do not use the recommended interval from Obsidian.

4. After Obsidian Sync is stable, remove this vault from Syncthing on all devices to avoid conflicts.
