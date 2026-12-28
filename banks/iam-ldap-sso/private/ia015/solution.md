```bash
grep -n 'LEGACY_DRIFT_IA015' /etc/ldap/ldif/cache.ldif
sed -i 's|LEGACY_DRIFT_IA015|uid=cache,ou=users|g' /etc/ldap/ldif/cache.ldif
cat /etc/ldap/ldif/cache.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/cache.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
