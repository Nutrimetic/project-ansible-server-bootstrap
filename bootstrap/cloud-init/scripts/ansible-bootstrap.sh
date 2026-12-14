#!/bin/sh

set -eu

VENV_PATH="/opt/ansible-venv"
REPO_PATH="/opt/ansible-homelab"
REPO_URL="https://github.com/Nutrimetic/project-ansible-homelab.git"
ANSIBLE_VERSION="2.21.7"

# Create the Python virtual environment 
if [ ! -x "$VENV_PATH/bin/python" ]; then
    if ! python3 -m venv "$VENV_PATH"; then
        echo "ERROR: Unable to create virtual environment" >&2
        exit 1
    fi
fi
# Verify that the venv environment is working
if ! "$VENV_PATH/bin/python" -c 'import sys; sys.exit(sys.prefix == sys.base_prefix)'; then
    echo "ERROR: The python venv has not been created properly" >&2
    exit 1
fi

# Install Ansible
if ! "$VENV_PATH/bin/python" -m pip install --upgrade pip; then
    echo "ERROR: Unable to update pip" >&2
    exit 1
fi
if ! "$VENV_PATH/bin/python" -m pip install ansible-core=="$ANSIBLE_VERSION"; then
    echo "ERROR: Unable to install ansible" >&2
    exit 1
fi

if [ ! -x "$VENV_PATH/bin/ansible-playbook" ]; then
    echo "ERROR: ansible-playbook is not available" >&2
    exit 1
fi

# Clone the Ansible repository
if [ ! -d "$REPO_PATH/.git" ]; then
    if ! git clone --branch main "$REPO_URL" "$REPO_PATH"; then
        echo "ERROR: Unable to clone the git repository" >&2
        exit 1
    fi
else
    # Verify the repository origin
    if ! REMOTE_URL=$(git -C "$REPO_PATH" remote get-url origin); then
        echo "ERROR: Unable to retrieve the repository origin" >&2
        exit 1
    fi

    if [ "$REMOTE_URL" != "$REPO_URL" ]; then
        echo "ERROR: Unexpected repository origin: $REMOTE_URL" >&2
        exit 1
    fi

    if ! CURRENT_BRANCH=$(git -C "$REPO_PATH" branch --show-current); then
        echo "ERROR: Unable to get the current branch name" >&2
        exit 1
    fi

    if [ "$CURRENT_BRANCH" != 'main' ]; then
        echo "ERROR: The git branch is not main" >&2
        exit 1
    fi

    if ! git -C "$REPO_PATH" fetch origin; then
        echo "ERROR: Unable to fetch the latest changes within git repository" >&2
        exit 1
    fi
        
    if ! git -C "$REPO_PATH" merge --ff-only origin/main; then
        echo "ERROR: Unable to update the local git repository" >&2
        exit 1
    fi
fi

if [ ! -f "$REPO_PATH/playbooks/bootstrap/bootstrap.yaml" ]; then
    echo "ERROR: Bootstrap playbook not found" >&2
    exit 1
fi

cd "$REPO_PATH"

# Execute the bootstrap playbook
if ! "$VENV_PATH/bin/ansible-playbook" \
    "$REPO_PATH/playbooks/bootstrap/bootstrap.yaml"; then
    echo "ERROR: Unable to execute ansible on bootstrap playbook" >&2
    exit 1
fi
