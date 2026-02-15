# Capability Evolver Skill Notes

This document contains safety rules and constraints for the `capability-evolver` skill to ensure safe self-evolution.

## Purpose

The capability-evolver skill enables OpenClaw to:
- Review and improve its own code
- Update documentation
- Suggest architectural improvements
- Evolve capabilities incrementally

## Critical Safety Rules

### 1. Never Modify These Files/Directories

- `.env` files (any location)
- `*.key`, `*.pem`, `*.secret` files
- `credentials/` directories
- Production configuration files
- Files in `~/.openclaw/credentials/`

### 2. Never Commit Secrets

- API keys
- Passwords
- Tokens
- Private keys
- Database credentials

### 3. Never Touch Production Configs

- Production environment variables
- Production database configurations
- Production API endpoints
- Live service configurations

### 4. Always Use Isolated Sessions

- Create new isolated session for each evolution
- Never modify running service configurations
- Test changes in isolated environment first

### 5. Log All Changes

- Every modification must be logged
- Include reason for change
- Include timestamp and session ID
- Log to `~/.openclaw/logs/evolution.log`

## Allowed Operations

The capability-evolver skill CAN:
- Update documentation files (`.md` files)
- Improve code comments
- Refactor non-critical code
- Add new utility functions
- Update test files
- Improve error messages
- Optimize non-security-critical code

## Evolution Process

1. **Review**: Analyze current codebase and identify improvements
2. **Plan**: Create a plan for changes (document in evolution log)
3. **Isolate**: Create isolated session for testing
4. **Implement**: Make changes in isolated environment
5. **Verify**: Test changes don't break functionality
6. **Log**: Document all changes in evolution log
7. **Propose**: Suggest changes to user for review (if significant)

## File Patterns to Avoid

```regex
.*\.env$
.*\.key$
.*\.pem$
.*\.secret$
.*credentials.*
.*production.*
.*prod\.config.*
```

## Example Safe Evolution

✅ **Safe**: Update `README.md` with better documentation
✅ **Safe**: Improve error messages in utility functions
✅ **Safe**: Add comments to clarify code logic
✅ **Safe**: Refactor helper functions for better readability

❌ **Unsafe**: Modify `.env` file to add new variables
❌ **Unsafe**: Change production API endpoints
❌ **Unsafe**: Update credentials in config files
❌ **Unsafe**: Modify security-critical authentication code

## Evolution Log Format

Each evolution entry should include:
- Timestamp
- Session ID
- Files modified
- Reason for change
- Impact assessment
- User approval status (if required)

## User Review Threshold

Changes requiring user review:
- Modifications to core service files
- Changes affecting API contracts
- Database schema changes
- Security-related modifications
- Changes affecting external integrations

## Emergency Stop

If evolution goes wrong:
1. Stop the evolution session immediately
2. Review evolution log
3. Revert changes if necessary
4. Report incident to user
5. Update safety rules if needed
