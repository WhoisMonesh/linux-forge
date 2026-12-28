```bash
grep -n 'LEGACY_DRIFT_IA014' /etc/ldap/ldif/bus.ldif
sed -i 's|LEGACY_DRIFT_IA014|uid=bus,ou=users|g' /etc/ldap/ldif/bus.ldif
cat /etc/ldap/ldif/bus.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/bus.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
