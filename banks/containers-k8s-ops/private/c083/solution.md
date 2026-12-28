```bash
grep -n 'LEGACY_DRIFT_C083' /opt/helm/worker-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C083|name: worker-chart|g' /opt/helm/worker-chart/Chart.yaml
cat /opt/helm/worker-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/worker-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
