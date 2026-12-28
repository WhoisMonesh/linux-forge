```bash
grep -n 'LEGACY_DRIFT_IA093' /etc/krb5.conf.d/edge.conf
sed -i 's|LEGACY_DRIFT_IA093|EDGE.INTERNAL|g' /etc/krb5.conf.d/edge.conf
cat /etc/krb5.conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
