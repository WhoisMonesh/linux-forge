```bash
ufw deny 9200/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Unauth Elastic (9200/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
