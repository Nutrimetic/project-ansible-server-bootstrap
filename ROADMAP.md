# Roadmap

This document outlines potential improvements and future developments for the project.

The roadmap is indicative and does not represent a fixed development schedule. Items may evolve as the project progresses.

## Reliability

- [ ] Validate the complete bootstrap workflow on a clean Ubuntu Server installation.
- [ ] Improve error handling and diagnostic capabilities.
- [ ] Verify bootstrap behavior after reboots and interrupted executions.

## Reproducibility and Recovery

- [ ] Validate the bootstrap process across multiple independent installations.
- [ ] Investigate a recovery and re-execution mechanism to allow the bootstrap process to be restarted after a failure without reinstalling the operating system.
- [ ] Document recovery and re-execution procedures.

## Compatibility

- [ ] Investigate support for hardware platforms beyond the currently tested Raspberry Pi.
- [ ] Identify and document hardware-specific and operating-system dependencies.

## Testing and Documentation

- [ ] Add automated tests for bootstrap scripts.
- [ ] Document the provisioning workflow and systemd orchestration mechanisms.

## Continuous Integration

- [ ] Set up GitHub Actions to run ShellCheck on bootstrap scripts.
- [ ] Add automated shell script formatting checks using shfmt.
- [ ] Validate systemd unit files using systemd-analyze verify.
- [ ] Run CI checks on every push and pull request targeting `main`.