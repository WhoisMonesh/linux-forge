```bash
sed -i 's|wrong-label|dns|g' /opt/k8s-fix/svc-dns.yaml
cat /opt/k8s-fix/svc-dns.yaml
```

**Why:** Replacing `wrong-label` with `dns` restores valid configuration (`app: dns`) without duplicating keys or corrupting the file.
