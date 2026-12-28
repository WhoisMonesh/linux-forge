```bash
grep -n 'LEGACY_DRIFT_ED044' /etc/postfix/maps/gql.cf
sed -i 's|LEGACY_DRIFT_ED044|gql.corp.internal|g' /etc/postfix/maps/gql.cf
cat /etc/postfix/maps/gql.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/gql.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
