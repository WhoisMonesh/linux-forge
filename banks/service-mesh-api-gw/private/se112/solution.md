```bash
grep -n 'LEGACY_DRIFT_SE112' /opt/mesh/mtls/pa-iam.yaml
sed -i 's|LEGACY_DRIFT_SE112|name: iam-strict|g' /opt/mesh/mtls/pa-iam.yaml
cat /opt/mesh/mtls/pa-iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
