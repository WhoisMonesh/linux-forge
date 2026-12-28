```bash
mkdir -p /opt/gitops/gitlab/mesh
cat <<'EOF' > /opt/gitops/gitlab/mesh/.gitlab-ci.yml
stages: [test, build, deploy]
test_mesh:
  stage: test
  script:
    - echo testing mesh
EOF
```
