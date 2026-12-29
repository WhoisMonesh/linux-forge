# [Change Request] TF Security Group: Private Redis SG

Production change ticket **CR-1811** requires bringing **`TF Security Group: Private Redis SG`** back into baseline compliance.

- **Target config:** `/opt/terraform/security/sg_redis_priv.tf`
- **Required state:** Must enforce **`from_port = 6379`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/security/sg_redis_priv.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
