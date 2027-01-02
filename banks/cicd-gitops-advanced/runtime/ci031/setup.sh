#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/glide
cat <<'EOF' > /opt/gitops/gitlab/glide/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-glide | cicd-gitops-advanced/ci031)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing glide
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
