```bash
grep -n 'LEGACY_DRIFT_C081' /opt/helm/api-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C081|name: api-chart|g' /opt/helm/api-chart/Chart.yaml
cat /opt/helm/api-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/api-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
