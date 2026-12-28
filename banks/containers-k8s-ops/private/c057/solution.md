```bash
grep -n 'LEGACY_DRIFT_C057' /opt/k8s/service-payments-svc.yaml
sed -i 's|LEGACY_DRIFT_C057|kind: Service|g' /opt/k8s/service-payments-svc.yaml
cat /opt/k8s/service-payments-svc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/service-payments-svc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
