```bash
grep -n 'LEGACY_DRIFT_C099' /opt/helm/canary-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C099|name: canary-chart|g' /opt/helm/canary-chart/Chart.yaml
cat /opt/helm/canary-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/canary-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
