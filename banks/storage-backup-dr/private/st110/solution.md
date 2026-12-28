```bash
grep -n 'LEGACY_DRIFT_ST110' /etc/mdadm/conf.d/hook.conf
sed -i 's|LEGACY_DRIFT_ST110|/dev/md/hook|g' /etc/mdadm/conf.d/hook.conf
cat /etc/mdadm/conf.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/hook.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
