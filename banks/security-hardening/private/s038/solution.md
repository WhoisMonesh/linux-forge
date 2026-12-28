```bash
ufw deny 2049/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure NFS (2049/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
