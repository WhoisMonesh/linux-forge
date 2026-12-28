```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-boot.yaml
sed -i 's|wrong-label|boot|g' /opt/k8s-fix/svc-boot.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `boot` restores valid configuration (`app: boot`) without duplicating keys or corrupting the file.
