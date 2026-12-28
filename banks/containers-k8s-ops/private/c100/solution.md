```bash
grep -n 'LEGACY_DRIFT_C100' /opt/helm/gateway-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C100|name: gateway-chart|g' /opt/helm/gateway-chart/Chart.yaml
cat /opt/helm/gateway-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/gateway-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
