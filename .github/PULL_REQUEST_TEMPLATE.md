## Summary
- What does this PR change and why?
- Related issue (if any): `#`

## Scope
- [ ] Single focused change (no unrelated refactors or stray files)
- [ ] No secrets, tokens, or personal data included

## Verification
- [ ] `python3 scripts/validate_banks.py` passes (if touching `banks/`)
- [ ] `go vet ./...` and `go test -count=1 ./internal/...` pass (if touching Go code)
- [ ] `cd web && npx tsc --noEmit && npm run build` passes (if touching UI)
- [ ] Tested locally against linux-forge
- [ ] Screenshots attached (for UI changes)

> **Note:** All PRs require passing CI, resolved review comments, and `@WhoisMonesh` approval before merging.
