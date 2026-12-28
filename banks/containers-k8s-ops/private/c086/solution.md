```bash
grep -n 'LEGACY_DRIFT_C086' /opt/helm/monitoring-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C086|name: monitoring-chart|g' /opt/helm/monitoring-chart/Chart.yaml
cat /opt/helm/monitoring-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/monitoring-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
