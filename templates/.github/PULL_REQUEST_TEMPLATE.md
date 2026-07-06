## What does this PR do?
<!-- One sentence description -->

## Type of change
- [ ] Bug fix
- [ ] New feature
- [ ] Refactor
- [ ] Config / infrastructure change

## Code checklist
- [ ] Route files are thin; no business logic inside routes
- [ ] No Prisma or DB imports directly in route files
- [ ] Every new route has a matching service file
- [ ] No hardcoded secrets, API keys, or passwords
- [ ] .env not committed; only .env.example with fake values
- [ ] All user inputs are validated before use
- [ ] Auth middleware applied to all protected routes
- [ ] Error messages do not expose internal system details

## Testing checklist
- [ ] New service functions have tests (happy path + at least one failure)
- [ ] New routes have tests (200, 401, 400 cases)
- [ ] All tests passing (Actions tab is green)
- [ ] Coverage has not dropped below threshold
- [ ] External services are mocked; no real API calls in tests

## Quality checklist
- [ ] No console.log left in code
- [ ] No commented-out dead code
- [ ] Functions and files have clear names and comments
- [ ] PR only touches files within my agreed scope

## Test evidence
<!-- Paste test output or screenshot of green CI -->
