# [Change Request] Kong Declarative Route: cart (kong)

Production change ticket **CR-4078** requires bringing **`Kong Declarative Route: cart (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/cart.yaml`
- **Required state:** Must enforce **`name: cart-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/cart.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
