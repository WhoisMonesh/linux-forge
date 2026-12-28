```bash
grep -n 'LEGACY_DRIFT_RH106' /etc/systemd/system/watch-gql.path
sed -i 's|LEGACY_DRIFT_RH106|PathChanged=/opt/watch/gql|g' /etc/systemd/system/watch-gql.path
cat /etc/systemd/system/watch-gql.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-gql.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
