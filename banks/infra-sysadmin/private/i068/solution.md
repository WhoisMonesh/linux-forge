```bash
ufw allow 27017/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow MongoDB (27017/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
