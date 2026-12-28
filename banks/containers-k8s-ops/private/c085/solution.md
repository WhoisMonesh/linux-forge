```bash
grep -n 'LEGACY_DRIFT_C085' /opt/helm/ingress-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C085|name: ingress-chart|g' /opt/helm/ingress-chart/Chart.yaml
cat /opt/helm/ingress-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/ingress-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
