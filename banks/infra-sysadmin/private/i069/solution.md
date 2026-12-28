```bash
ufw allow 9090/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Prometheus (9090/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
