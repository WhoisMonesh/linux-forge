```bash
sed -i 's|wrong-label|cart|g' /opt/k8s-fix/svc-cart.yaml
cat /opt/k8s-fix/svc-cart.yaml
```

**Why:** Replacing `wrong-label` with `cart` restores valid configuration (`app: cart`) without duplicating keys or corrupting the file.
