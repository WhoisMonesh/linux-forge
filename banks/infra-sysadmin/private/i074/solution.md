```bash
ufw allow 5601/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Kibana (5601/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
