```bash
grep -n 'legacy-se016.invalid' /opt/mesh/istio/vs-calc.yaml
sed -i 's|legacy-se016.invalid|calc.svc.cluster.local|g' /opt/mesh/istio/vs-calc.yaml
cat /opt/mesh/istio/vs-calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-calc.yaml` contained a drifted/misconfigured value (`legacy-se016.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
