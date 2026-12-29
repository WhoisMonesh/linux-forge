# [Change Request] Azure ARM/Bicep Storage Spec for node

Production change ticket **CR-5940** requires bringing **`Azure ARM/Bicep Storage Spec for node`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/node.bicep`
- **Required state:** Must enforce **`stgnodelf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/node.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
