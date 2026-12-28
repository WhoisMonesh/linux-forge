```bash
mkdir -p /opt/gitops/gitlab/beta
cat <<'EOF' > /opt/gitops/gitlab/beta/.gitlab-ci.yml
stages: [test, build, deploy]
test_beta:
  stage: test
  script:
    - echo testing beta
EOF
```
