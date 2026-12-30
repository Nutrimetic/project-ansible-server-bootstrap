# Ansible Server Bootstrap

## Overview

This repository contains the automation and configuration required to bootstrap and prepare Ansible control nodes.
The goal is to provide a reproducible process for preparing a fresh Ubuntu Server installation and making it ready for Ansible-based configuration management.

The bootstrap process relies on:
- **cloud-init** – Initial system configuration and provisioning.
- **systemd** – Bootstrap service execution.
- **Git** – Retrieval of the Ansible configuration repository.
- **Ansible** – Final server configuration and ongoing management.

For home lab deployments using bare-metal hardware, the current target platform is:
- **Raspberry Pi Imager** –  Operating system installation and initial boot media preparation.

## Architecture

The bootstrap process is designed to prepare a fresh Ubuntu Server installation for Ansible-based configuration management.
It is organized into distinct layers, each with a clearly defined responsibility:

- **Operating system** – : Provides the underlying Linux environment.
- **cloud-init** – : Handles initial system provisioning and prepares the environment required by the bootstrap process.
- **systemd** – : Orchestrates the execution of the bootstrap service.
- **Bootstrap scripts** – : Install and configure the Ansible execution environment, retrieve the infrastructure automation repository and prepare its execution.
- **Ansible** – : Takes responsibility for the actual server and infrastructure configuration.

![Diagramme général](img/general_diagram.png)

### Separation of responsibilities

This repository is strictly focused on preparing the system to run Ansible.

It provides the tooling, dependencies and execution environment required to bootstrap the machine. It does not contain the infrastructure configuration itself.

The Ansible playbooks, roles, inventories and related configuration are maintained separately in project-ansible-homelab.

This separation keeps the bootstrap mechanism independent from the infrastructure it initializes, making both projects easier to maintain and evolve independently.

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

To use this repo, you just need to add ds=nocloud;s=https://raw.githubusercontent.com/Nutrimetic/project-ansible-server-bootstrap/main/bootstrap/seed/ to the /boot/firmware/cmdline.txt

## License

To be defined.
