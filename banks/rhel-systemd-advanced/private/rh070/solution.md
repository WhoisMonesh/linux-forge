```bash
grep -n 'restart_policy_never' /etc/systemd/system/watch-auto.path
sed -i 's|restart_policy_never|PathChanged=/opt/watch/auto|g' /etc/systemd/system/watch-auto.path
cat /etc/systemd/system/watch-auto.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-auto.path` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
