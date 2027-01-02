#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/lunar
cat <<'EOF' > /opt/gitops/gitlab/lunar/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-lunar | cicd-gitops-advanced/ci045)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing lunar
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
