# Linux Break/Fix Checklist
- Always inspect `/etc/fstab.d/*`, `/etc/ssh/sshd_config.d/*`, `/etc/sysctl.d/*`, and `/etc/cron.d/*`!
- Verify with `mount -a`, `sysctl -p`, and `systemctl status`.
