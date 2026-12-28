```bash
mkdir -p /opt/gitops/gitlab/mercury
cat <<'EOF' > /opt/gitops/gitlab/mercury/.gitlab-ci.yml
stages: [test, build, deploy]
test_mercury:
  stage: test
  script:
    - echo testing mercury
EOF
```
