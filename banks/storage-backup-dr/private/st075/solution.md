```bash
grep -n 'LEGACY_DRIFT_ST075' /etc/mdadm/conf.d/boot.conf
sed -i 's|LEGACY_DRIFT_ST075|/dev/md/boot|g' /etc/mdadm/conf.d/boot.conf
cat /etc/mdadm/conf.d/boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
