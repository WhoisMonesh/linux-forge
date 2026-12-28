```bash
grep -n 'LEGACY_DRIFT_ST103' /etc/mdadm/conf.d/fw.conf
sed -i 's|LEGACY_DRIFT_ST103|/dev/md/fw|g' /etc/mdadm/conf.d/fw.conf
cat /etc/mdadm/conf.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
