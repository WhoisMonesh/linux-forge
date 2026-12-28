```bash
grep -n 'LEGACY_DRIFT_ST118' /etc/mdadm/conf.d/key.conf
sed -i 's|LEGACY_DRIFT_ST118|/dev/md/key|g' /etc/mdadm/conf.d/key.conf
cat /etc/mdadm/conf.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/key.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
