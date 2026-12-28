```bash
mkdir -p /opt/gitops/gitlab/kernel
cat <<'EOF' > /opt/gitops/gitlab/kernel/.gitlab-ci.yml
stages: [test, build, deploy]
test_kernel:
  stage: test
  script:
    - echo testing kernel
EOF
```
