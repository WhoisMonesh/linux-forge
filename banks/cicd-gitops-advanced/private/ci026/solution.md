```bash
mkdir -p /opt/gitops/gitlab/fiber
cat <<'EOF' > /opt/gitops/gitlab/fiber/.gitlab-ci.yml
stages: [test, build, deploy]
test_fiber:
  stage: test
  script:
    - echo testing fiber
EOF
```
