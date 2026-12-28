```bash
grep -n 'LEGACY_DRIFT_O060' /opt/cicd/.github/workflows/sbom-syft.yml
sed -i 's|LEGACY_DRIFT_O060|name: sbom-syft|g' /opt/cicd/.github/workflows/sbom-syft.yml
cat /opt/cicd/.github/workflows/sbom-syft.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/sbom-syft.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
