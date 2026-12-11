# Ansible Server Bootstrap

## Overview

This repository contains the automation and configuration required to bootstrap and initially provision Ansible servers.

The goal is to provide a reproducible process for preparing a fresh Ubuntu Server installation on Raspberry Pi hardware and making it ready for Ansible-based configuration management.

The bootstrap process relies on:

- **Raspberry Pi Imager** – Operating system installation.
- **cloud-init** – Initial system configuration and provisioning.
- **systemd** – Bootstrap service execution.
- **Git** – Retrieval of the Ansible configuration repository.
- **Ansible** – Final server configuration and ongoing management.

## Architecture

The bootstrap process is divided into four main phases:

1. **Prepare boot media**
   - Write the Ubuntu Server image using Raspberry Pi Imager.
   - Provide the cloud-init configuration files.

2. **Cloud-init initialization**
   - Configure the initial bootstrap account.
   - Configure SSH access.
   - Install Git and Ansible.
   - Retrieve the Ansible configuration repository.
   - Install and enable the bootstrap systemd service.

3. **Ansible bootstrap**
   - Execute the initial Ansible playbook.
   - Create permanent user accounts.
   - Configure SSH and system settings.
   - Validate the configuration.
   - Remove or disable the temporary bootstrap account.

4. **Normal operation**
   - Hand over server management to Ansible.
   - Apply configuration changes through the Ansible repository.

## Repository Structure

```text
project-ansible-server-bootstrap/
├── cloud-init/
│   ├── user-data
│   └── meta-data
│
├── systemd/
│   └── ansible-bootstrap.service
│
├── scripts/
│   └── prepare-raspberry.sh
│
├── docs/
│
├── .gitignore
└── README.md
```

The structure may evolve as the bootstrap process is implemented.

## Related Repository

The bootstrap process retrieves the operational Ansible configuration from:

**[project-ansible-homelab](https://github.com/Nutrimetic/project-ansible-homelab)**

This separation keeps the initial provisioning mechanism independent from the server configuration it deploys.

## Design Principles

The project follows a few fundamental principles:

- **Reproducibility:** A fresh server should be deployable using a documented and repeatable process.
- **Automation:** Minimize manual intervention during initial provisioning.
- **Separation of responsibilities:** cloud-init handles initial provisioning, while Ansible manages the server configuration.
- **Idempotency:** Ansible configuration should be safe to execute repeatedly.
- **Security:** Avoid storing private keys, passwords or sensitive credentials in the repository.
- **Maintainability:** Keep the bootstrap mechanism simple, modular and easy to troubleshoot.

## Security Considerations

The repository may contain public configuration files required for initial provisioning.

Sensitive information must never be committed to Git, including:

- SSH private keys.
- Passwords.
- Personal access tokens.
- Other authentication credentials.

Public SSH keys and non-sensitive configuration values may be stored in the repository.

## Status

**Work in progress**

The bootstrap architecture is currently being designed and implemented.

Features and documentation will be updated as the provisioning workflow becomes operational.

## License

To be defined.
