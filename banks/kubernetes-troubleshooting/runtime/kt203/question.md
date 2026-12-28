# Fix Service Selector Mismatch (cart)

Service **`cart-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cart.yaml` points to `wrong-label` instead of `cart`.

Update the selector so it reads `app: cart`.
