```bash
grep -n 'legacy-se034.invalid' /opt/mesh/istio/vs-exp.yaml
sed -i 's|legacy-se034.invalid|exp.svc.cluster.local|g' /opt/mesh/istio/vs-exp.yaml
cat /opt/mesh/istio/vs-exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-exp.yaml` contained a drifted/misconfigured value (`legacy-se034.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
