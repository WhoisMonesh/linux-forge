```bash
ufw allow 9000/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow MinIO S3 API (9000/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
