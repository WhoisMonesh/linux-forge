```bash
grep -n 'restart_policy_never' /etc/systemd/system/watch-alert.path
sed -i 's|restart_policy_never|PathChanged=/opt/watch/alert|g' /etc/systemd/system/watch-alert.path
cat /etc/systemd/system/watch-alert.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-alert.path` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
