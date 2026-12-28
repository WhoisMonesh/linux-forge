```bash
grep -n 'LEGACY_DRIFT_CL102' /opt/cloud/aws/s3/lattice-lifecycle.json
sed -i 's|LEGACY_DRIFT_CL102|expire-lattice|g' /opt/cloud/aws/s3/lattice-lifecycle.json
cat /opt/cloud/aws/s3/lattice-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/lattice-lifecycle.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
