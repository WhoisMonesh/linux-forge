```bash
mkdir -p /opt/gitops/gitlab/meadow
cat <<'EOF' > /opt/gitops/gitlab/meadow/.gitlab-ci.yml
stages: [test, build, deploy]
test_meadow:
  stage: test
  script:
    - echo testing meadow
EOF
```
