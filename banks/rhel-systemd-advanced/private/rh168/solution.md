```bash
grep -n 'LEGACY_DRIFT_RH168' /etc/systemd/system/app-gql.slice
sed -i 's|LEGACY_DRIFT_RH168|Description=Slice gql|g' /etc/systemd/system/app-gql.slice
cat /etc/systemd/system/app-gql.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-gql.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
