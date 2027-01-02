#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/orbit
cat <<'EOF' > /opt/gitops/gitlab/orbit/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-orbit | cicd-gitops-advanced/ci057)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing orbit
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
