```bash
ufw deny 11211/tcp
```

**Root cause & fix:** The host firewall lacked the required rule for `Block Insecure Memcached (11211/tcp) via UFW`. Applying the rule updates packet filtering live without dropping unrelated sessions.
