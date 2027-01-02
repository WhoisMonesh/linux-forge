#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/crown
cat <<'EOF' > /opt/gitops/gitlab/crown/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-crown | cicd-gitops-advanced/ci020)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing crown
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
