```bash
ufw allow 587/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow SMTP Submission (587/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
