```bash
grep -n 'LEGACY_DRIFT_C087' /opt/helm/logging-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C087|name: logging-chart|g' /opt/helm/logging-chart/Chart.yaml
cat /opt/helm/logging-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/logging-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
