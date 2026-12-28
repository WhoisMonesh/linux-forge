```bash
grep -n 'LEGACY_DRIFT_ST020' /etc/zfs/conf.d/chat.conf
sed -i 's|LEGACY_DRIFT_ST020|tank/chat|g' /etc/zfs/conf.d/chat.conf
cat /etc/zfs/conf.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
