```bash
ufw deny 28017/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Mongo Web (28017/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
