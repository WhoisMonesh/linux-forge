```bash
grep -n 'restart_policy_never' /etc/systemd/system/watch-batch.path
sed -i 's|restart_policy_never|PathChanged=/opt/watch/batch|g' /etc/systemd/system/watch-batch.path
cat /etc/systemd/system/watch-batch.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-batch.path` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
