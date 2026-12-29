```bash
grep -n 'deprecated_ci_target' /opt/gitops/gitlab/meadow/.gitlab-ci.yml
sed -i 's|deprecated_ci_target|test_meadow:|g' /opt/gitops/gitlab/meadow/.gitlab-ci.yml
cat /opt/gitops/gitlab/meadow/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/meadow/.gitlab-ci.yml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
