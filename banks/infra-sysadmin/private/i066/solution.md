```bash
ufw allow 3306/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow MySQL (3306/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
