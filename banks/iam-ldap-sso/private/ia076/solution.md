```bash
grep -n 'LEGACY_DRIFT_IA076' /etc/krb5.conf.d/bus.conf
sed -i 's|LEGACY_DRIFT_IA076|BUS.INTERNAL|g' /etc/krb5.conf.d/bus.conf
cat /etc/krb5.conf.d/bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/bus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
