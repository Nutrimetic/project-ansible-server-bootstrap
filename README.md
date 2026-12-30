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


## Getting Started

### Prerequisites

- A Raspberry Pi (currently the only tested platform).
- Ubuntu Server installed on the boot media.
- Network connectivity during the initial boot.

### Boot configuration

Configure cloud-init to retrieve its seed files from this repository.
Append the following parameter to /boot/firmware/cmdline.txt:

```text
ds=nocloud;s=https://raw.githubusercontent.com/Nutrimetic/project-ansible-server-bootstrap/main/bootstrap/seed/
```

Keep the existing kernel command-line parameters. The file must remain on a single line.

### First boot

On the first boot, cloud-init retrieves the seed files and applies the initial configuration.
The bootstrap service then prepares the Ansible execution environment and retrieves the infrastructure automation repository.
Once completed, the machine is ready to act as an Ansible control node.

## Architecture

The bootstrap process is organized into four main layers, each with a clearly defined responsibility:

- **Operating system** : Provides the underlying Linux environment.
- **cloud-init** : Handles initial system provisioning using the configuration files provided by this repository.
- **Bootstrap scripts** : Uses systemd and bootstrap scripts to prepare the Ansible execution environment and retrieve the infrastructure automation repository.
- **Ansible** : Takes responsibility for server and infrastructure configuration.

![Diagramme général](img/general_diagram.png)

## Separation of responsibilities

This repository is strictly focused on preparing the system to run Ansible.

It provides the tooling, dependencies and execution environment required to bootstrap the machine. It does not contain the infrastructure configuration itself.

The Ansible playbooks, roles, inventories and related configuration are maintained separately in **[project-ansible-homelab](https://github.com/Nutrimetic/project-ansible-homelab)**.

This separation keeps the bootstrap mechanism independent from the infrastructure it initializes, making both projects easier to maintain and evolve independently.

## Future Improvements

See [ROADMAP.md](ROADMAP.md) for planned improvements and potential future developments.

## License

This project is licensed under the MIT License.
See the [LICENSE](LICENSE) file for details.
