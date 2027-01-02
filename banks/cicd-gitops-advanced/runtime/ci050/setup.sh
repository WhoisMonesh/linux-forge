#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/meteor
cat <<'EOF' > /opt/gitops/gitlab/meteor/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-meteo | cicd-gitops-advanced/ci050)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing meteor
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
