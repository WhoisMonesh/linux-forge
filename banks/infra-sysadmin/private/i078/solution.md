```bash
ufw allow 8500/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Allow Consul HTTP (8500/tcp) in UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
