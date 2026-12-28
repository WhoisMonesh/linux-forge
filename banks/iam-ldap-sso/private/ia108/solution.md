```bash
grep -n 'LEGACY_DRIFT_IA108' /etc/krb5.conf.d/gw.conf
sed -i 's|LEGACY_DRIFT_IA108|GW.INTERNAL|g' /etc/krb5.conf.d/gw.conf
cat /etc/krb5.conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
