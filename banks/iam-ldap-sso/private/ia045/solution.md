```bash
grep -n 'LEGACY_DRIFT_IA045' /etc/ldap/ldif/grpc.ldif
sed -i 's|LEGACY_DRIFT_IA045|uid=grpc,ou=users|g' /etc/ldap/ldif/grpc.ldif
cat /etc/ldap/ldif/grpc.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/grpc.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
