```bash
grep -n 'deprecated_k8s_val' /opt/k8s/service-payments-svc.yaml
sed -i 's|deprecated_k8s_val|kind: Service|g' /opt/k8s/service-payments-svc.yaml
cat /opt/k8s/service-payments-svc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/service-payments-svc.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
