```bash
grep -n 'LEGACY_DRIFT_IA123' /etc/krb5.conf.d/mesh.conf
sed -i 's|LEGACY_DRIFT_IA123|MESH.INTERNAL|g' /etc/krb5.conf.d/mesh.conf
cat /etc/krb5.conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
