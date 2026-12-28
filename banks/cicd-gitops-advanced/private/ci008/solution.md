```bash
mkdir -p /opt/gitops/gitlab/omega
cat <<'EOF' > /opt/gitops/gitlab/omega/.gitlab-ci.yml
stages: [test, build, deploy]
test_omega:
  stage: test
  script:
    - echo testing omega
EOF
```
