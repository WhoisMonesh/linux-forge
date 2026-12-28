```bash
grep -n 'LEGACY_DRIFT_IA106' /etc/krb5.conf.d/gql.conf
sed -i 's|LEGACY_DRIFT_IA106|GQL.INTERNAL|g' /etc/krb5.conf.d/gql.conf
cat /etc/krb5.conf.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
