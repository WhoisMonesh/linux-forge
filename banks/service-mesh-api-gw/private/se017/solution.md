```bash
grep -n 'legacy-se017.invalid' /opt/mesh/istio/vs-cart.yaml
sed -i 's|legacy-se017.invalid|cart.svc.cluster.local|g' /opt/mesh/istio/vs-cart.yaml
cat /opt/mesh/istio/vs-cart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cart.yaml` contained a drifted/misconfigured value (`legacy-se017.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
