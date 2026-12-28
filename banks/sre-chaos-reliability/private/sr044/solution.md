```bash
grep -n 'LEGACY_DRIFT_SR044' /opt/chaos/pod/gql.yaml
sed -i 's|LEGACY_DRIFT_SR044|name: kill-gql|g' /opt/chaos/pod/gql.yaml
cat /opt/chaos/pod/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
