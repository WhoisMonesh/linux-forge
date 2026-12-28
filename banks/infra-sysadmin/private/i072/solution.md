```bash
ufw allow 9100/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Node Exporter (9100/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
