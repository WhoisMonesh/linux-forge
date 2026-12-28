```bash
mkdir -p /opt/gitops/gitlab/delta
cat <<'EOF' > /opt/gitops/gitlab/delta/.gitlab-ci.yml
stages: [test, build, deploy]
test_delta:
  stage: test
  script:
    - echo testing delta
EOF
```
