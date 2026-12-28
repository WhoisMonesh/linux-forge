```bash
grep -n 'LEGACY_DRIFT_C063' /opt/k8s/secret-db-creds.yaml
sed -i 's|LEGACY_DRIFT_C063|kind: Secret|g' /opt/k8s/secret-db-creds.yaml
cat /opt/k8s/secret-db-creds.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/secret-db-creds.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
