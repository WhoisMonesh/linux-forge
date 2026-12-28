```bash
grep -n 'LEGACY_DRIFT_C088' /opt/helm/tracing-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C088|name: tracing-chart|g' /opt/helm/tracing-chart/Chart.yaml
cat /opt/helm/tracing-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/tracing-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
