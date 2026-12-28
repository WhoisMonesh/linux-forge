```bash
ufw allow 6379/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Redis (6379/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
