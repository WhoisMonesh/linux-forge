```bash
grep -n 'LEGACY_DRIFT_CI015' /opt/gitops/gitlab/cipher/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI015|test_cipher:|g' /opt/gitops/gitlab/cipher/.gitlab-ci.yml
cat /opt/gitops/gitlab/cipher/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/cipher/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
