```bash
grep -n 'LEGACY_DRIFT_ST082' /etc/mdadm/conf.d/chat.conf
sed -i 's|LEGACY_DRIFT_ST082|/dev/md/chat|g' /etc/mdadm/conf.d/chat.conf
cat /etc/mdadm/conf.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
