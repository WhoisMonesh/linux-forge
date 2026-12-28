```bash
ufw allow 3100/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Loki Logs (3100/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
