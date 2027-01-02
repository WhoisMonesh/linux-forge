```bash
grep -n 'restart_policy_never' /etc/systemd/system/watch-db.path
sed -i 's|restart_policy_never|PathChanged=/opt/watch/db|g' /etc/systemd/system/watch-db.path
cat /etc/systemd/system/watch-db.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-db.path` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
