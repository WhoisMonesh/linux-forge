```bash
grep -n 'LEGACY_DRIFT_C098' /opt/helm/runner-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C098|name: runner-chart|g' /opt/helm/runner-chart/Chart.yaml
cat /opt/helm/runner-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/runner-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
