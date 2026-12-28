```bash
ufw deny 27017/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Unauth MongoDB (27017/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
