```bash
grep -n 'LEGACY_DRIFT_SE298' /etc/apisix/upstreams/iam.yaml
sed -i 's|LEGACY_DRIFT_SE298|id: iam-up|g' /etc/apisix/upstreams/iam.yaml
cat /etc/apisix/upstreams/iam.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
