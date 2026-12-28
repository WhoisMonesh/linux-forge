```bash
grep -n 'LEGACY_DRIFT_ST095' /etc/mdadm/conf.d/evt.conf
sed -i 's|LEGACY_DRIFT_ST095|/dev/md/evt|g' /etc/mdadm/conf.d/evt.conf
cat /etc/mdadm/conf.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
