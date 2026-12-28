```bash
grep -n 'ListenStream=19999' /etc/systemd/system/sock-bak.socket
sed -i 's|ListenStream=19999|ListenStream=9408|g' /etc/systemd/system/sock-bak.socket
cat /etc/systemd/system/sock-bak.socket
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/sock-bak.socket` contained a drifted/misconfigured value (`ListenStream=19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
