```bash
grep -n 'LEGACY_DRIFT_ST087' /etc/mdadm/conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_ST087|/dev/md/crm|g' /etc/mdadm/conf.d/crm.conf
cat /etc/mdadm/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
