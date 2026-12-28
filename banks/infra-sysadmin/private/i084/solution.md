```bash
ufw allow 8443/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Alt HTTPS (8443/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
