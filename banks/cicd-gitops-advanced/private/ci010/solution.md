```bash
mkdir -p /opt/gitops/gitlab/atlas
cat <<'EOF' > /opt/gitops/gitlab/atlas/.gitlab-ci.yml
stages: [test, build, deploy]
test_atlas:
  stage: test
  script:
    - echo testing atlas
EOF
```
