# [Change Request] GitHub Actions Workflow: canary-rollout

Production change ticket **CR-4632** requires bringing **`GitHub Actions Workflow: canary-rollout`** back into baseline compliance.

- **Target config:** `/opt/cicd/.github/workflows/canary-rollout.yml`
- **Required state:** Must enforce **`name: canary-rollout`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cicd/.github/workflows/canary-rollout.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
