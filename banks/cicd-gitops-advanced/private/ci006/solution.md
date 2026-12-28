```bash
mkdir -p /opt/gitops/gitlab/zeta
cat <<'EOF' > /opt/gitops/gitlab/zeta/.gitlab-ci.yml
stages: [test, build, deploy]
test_zeta:
  stage: test
  script:
    - echo testing zeta
EOF
```
