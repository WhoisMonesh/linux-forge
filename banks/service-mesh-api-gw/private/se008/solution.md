```bash
grep -n 'legacy-se008.invalid' /opt/mesh/istio/vs-auto.yaml
sed -i 's|legacy-se008.invalid|auto.svc.cluster.local|g' /opt/mesh/istio/vs-auto.yaml
cat /opt/mesh/istio/vs-auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-auto.yaml` contained a drifted/misconfigured value (`legacy-se008.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
