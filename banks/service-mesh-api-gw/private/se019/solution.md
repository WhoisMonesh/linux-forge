```bash
grep -n 'legacy-se019.invalid' /opt/mesh/istio/vs-cert.yaml
sed -i 's|legacy-se019.invalid|cert.svc.cluster.local|g' /opt/mesh/istio/vs-cert.yaml
cat /opt/mesh/istio/vs-cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cert.yaml` contained a drifted/misconfigured value (`legacy-se019.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
