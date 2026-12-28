```bash
grep -n 'LEGACY_DRIFT_IA073' /etc/krb5.conf.d/bill.conf
sed -i 's|LEGACY_DRIFT_IA073|BILL.INTERNAL|g' /etc/krb5.conf.d/bill.conf
cat /etc/krb5.conf.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
