```bash
grep -n 'LEGACY_DRIFT_C051' /opt/k8s/deployment-payments.yaml
sed -i 's|LEGACY_DRIFT_C051|kind: Deployment|g' /opt/k8s/deployment-payments.yaml
cat /opt/k8s/deployment-payments.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/deployment-payments.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
