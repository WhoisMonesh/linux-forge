```bash
mkdir -p /opt/gitops/gitlab/oasis
cat <<'EOF' > /opt/gitops/gitlab/oasis/.gitlab-ci.yml
stages: [test, build, deploy]
test_oasis:
  stage: test
  script:
    - echo testing oasis
EOF
```
