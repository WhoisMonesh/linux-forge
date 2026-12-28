```bash
grep -n 'LEGACY_DRIFT_C082' /opt/helm/web-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C082|name: web-chart|g' /opt/helm/web-chart/Chart.yaml
cat /opt/helm/web-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/web-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
