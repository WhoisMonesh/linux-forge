```bash
grep -n 'LEGACY_DRIFT_C064' /opt/k8s/secret-api-keys.yaml
sed -i 's|LEGACY_DRIFT_C064|kind: Secret|g' /opt/k8s/secret-api-keys.yaml
cat /opt/k8s/secret-api-keys.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/secret-api-keys.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
