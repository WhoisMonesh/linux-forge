```bash
ufw allow 25/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow SMTP Relay (25/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
