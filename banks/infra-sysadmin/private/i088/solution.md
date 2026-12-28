```bash
ufw allow 9001/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow MinIO Console (9001/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
