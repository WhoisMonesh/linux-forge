```bash
grep -n 'LEGACY_DRIFT_IA094' /etc/krb5.conf.d/etl.conf
sed -i 's|LEGACY_DRIFT_IA094|ETL.INTERNAL|g' /etc/krb5.conf.d/etl.conf
cat /etc/krb5.conf.d/etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
