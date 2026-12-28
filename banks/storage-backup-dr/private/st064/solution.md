```bash
grep -n 'LEGACY_DRIFT_ST064' /etc/mdadm/conf.d/adm.conf
sed -i 's|LEGACY_DRIFT_ST064|/dev/md/adm|g' /etc/mdadm/conf.d/adm.conf
cat /etc/mdadm/conf.d/adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
