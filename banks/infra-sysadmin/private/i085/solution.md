```bash
ufw allow 2222/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Custom SSH Bastion (2222/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
