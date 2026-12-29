# [Change Request] Azure ARM/Bicep Storage Spec for cobalt

Production change ticket **CR-4712** requires bringing **`Azure ARM/Bicep Storage Spec for cobalt`** back into baseline compliance.

- **Target config:** `/opt/cloud/azure/cobalt.bicep`
- **Required state:** Must enforce **`stgcobaltlf`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/azure/cobalt.bicep` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
