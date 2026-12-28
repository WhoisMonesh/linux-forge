```bash
ufw allow 3000/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Grafana (3000/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
