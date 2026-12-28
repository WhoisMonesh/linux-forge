```bash
ufw allow 8080/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow App Gateway (8080/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
