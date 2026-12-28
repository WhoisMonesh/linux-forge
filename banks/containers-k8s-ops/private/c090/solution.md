```bash
grep -n 'LEGACY_DRIFT_C090' /opt/helm/cert-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C090|name: cert-chart|g' /opt/helm/cert-chart/Chart.yaml
cat /opt/helm/cert-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/cert-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
