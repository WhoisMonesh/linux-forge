```bash
ufw allow 5432/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow PostgreSQL (5432/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
