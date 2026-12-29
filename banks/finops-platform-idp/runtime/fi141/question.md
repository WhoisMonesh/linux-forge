# [Change Request] KEDA ScaledObject: cart (keda)

Production change ticket **CR-2325** requires bringing **`KEDA ScaledObject: cart (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/cart.yaml`
- **Required state:** Must enforce **`name: cart-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/cart.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
