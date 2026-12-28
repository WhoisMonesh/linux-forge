```bash
mkdir -p /opt/gitops/gitlab/onyx
cat <<'EOF' > /opt/gitops/gitlab/onyx/.gitlab-ci.yml
stages: [test, build, deploy]
test_onyx:
  stage: test
  script:
    - echo testing onyx
EOF
```
