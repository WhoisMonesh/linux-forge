#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/granite
cat <<'EOF' > /opt/gitops/gitlab/granite/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-grani | cicd-gitops-advanced/ci032)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing granite
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
