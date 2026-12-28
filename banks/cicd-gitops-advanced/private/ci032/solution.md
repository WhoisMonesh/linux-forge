```bash
mkdir -p /opt/gitops/gitlab/granite
cat <<'EOF' > /opt/gitops/gitlab/granite/.gitlab-ci.yml
stages: [test, build, deploy]
test_granite:
  stage: test
  script:
    - echo testing granite
EOF
```
