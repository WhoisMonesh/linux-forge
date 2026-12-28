```bash
grep -n 'ListenStream=19999' /etc/systemd/system/sock-acct.socket
sed -i 's|ListenStream=19999|ListenStream=9400|g' /etc/systemd/system/sock-acct.socket
cat /etc/systemd/system/sock-acct.socket
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/sock-acct.socket` contained a drifted/misconfigured value (`ListenStream=19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
