#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/peak
cat <<'EOF' > /opt/gitops/gitlab/peak/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-peak | cicd-gitops-advanced/ci060)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing peak
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
