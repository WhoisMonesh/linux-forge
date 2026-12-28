```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-dns.yaml
sed -i 's|wrong-label|dns|g' /opt/k8s-fix/svc-dns.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `dns` restores valid configuration (`app: dns`) without duplicating keys or corrupting the file.
