# Contributing Guide

## Before you start
- Read the architecture docs in the docs repo
- Check the open issues before starting new work
- Discuss significant changes in an issue before writing code

## Branch naming
- feature/short-description
- fix/short-description
- chore/short-description

## Commit messages
- feat: add device activation endpoint
- fix: correct session timeout calculation
- chore: update dependencies

## Pull requests
- One PR per feature or fix; no bundling unrelated changes
- Fill in the PR template completely
- All CI checks must be green before requesting review
- Do not request review with failing tests

## Code standards
- Routes are thin; call service, return response only
- All business logic lives in service files
- No database calls directly in route files
- Every new function needs at least one test
