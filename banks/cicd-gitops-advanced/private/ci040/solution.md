```bash
mkdir -p /opt/gitops/gitlab/kite
cat <<'EOF' > /opt/gitops/gitlab/kite/.gitlab-ci.yml
stages: [test, build, deploy]
test_kite:
  stage: test
  script:
    - echo testing kite
EOF
```
