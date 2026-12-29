# [Change Request] Azure ARM/Bicep Storage Spec for lantern

Production change ticket **CR-4699** requires bringing **`Azure ARM/Bicep Storage Spec for lantern`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/lantern.bicep`
- **Required state:** Must enforce **`stglanternlf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/lantern.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
