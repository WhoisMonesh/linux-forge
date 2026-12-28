```bash
mkdir -p /opt/gitops/gitlab/core
cat <<'EOF' > /opt/gitops/gitlab/core/.gitlab-ci.yml
stages: [test, build, deploy]
test_core:
  stage: test
  script:
    - echo testing core
EOF
```
