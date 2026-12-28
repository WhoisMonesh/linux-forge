```bash
mkdir -p /opt/gitops/gitlab/forge
cat <<'EOF' > /opt/gitops/gitlab/forge/.gitlab-ci.yml
stages: [test, build, deploy]
test_forge:
  stage: test
  script:
    - echo testing forge
EOF
```
