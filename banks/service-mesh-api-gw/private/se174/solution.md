```bash
grep -n 'LEGACY_DRIFT_SE174' /etc/envoy/clusters/iam.yaml
sed -i 's|LEGACY_DRIFT_SE174|name: iam_cluster|g' /etc/envoy/clusters/iam.yaml
cat /etc/envoy/clusters/iam.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
