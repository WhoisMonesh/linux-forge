```bash
ufw allow 5000/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Container Registry (5000/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
