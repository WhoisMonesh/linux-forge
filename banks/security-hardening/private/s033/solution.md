```bash
ufw deny 512/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure rexec (512/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
