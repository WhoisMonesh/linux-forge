```bash
grep -n 'legacy-se029.invalid' /opt/mesh/istio/vs-dns.yaml
sed -i 's|legacy-se029.invalid|dns.svc.cluster.local|g' /opt/mesh/istio/vs-dns.yaml
cat /opt/mesh/istio/vs-dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-dns.yaml` contained a drifted/misconfigured value (`legacy-se029.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
