```bash
ufw allow 80/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow HTTP Web (80/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
