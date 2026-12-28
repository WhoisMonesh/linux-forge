```bash
ufw allow 443/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow HTTPS TLS (443/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
