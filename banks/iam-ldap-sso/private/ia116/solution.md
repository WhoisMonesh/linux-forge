```bash
grep -n 'LEGACY_DRIFT_IA116' /etc/krb5.conf.d/inv.conf
sed -i 's|LEGACY_DRIFT_IA116|INV.INTERNAL|g' /etc/krb5.conf.d/inv.conf
cat /etc/krb5.conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
