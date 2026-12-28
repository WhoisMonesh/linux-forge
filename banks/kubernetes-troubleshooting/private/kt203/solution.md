```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cart.yaml
sed -i 's|wrong-label|cart|g' /opt/k8s-fix/svc-cart.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cart` restores valid configuration (`app: cart`) without duplicating keys or corrupting the file.
