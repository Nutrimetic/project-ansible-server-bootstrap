#!/bin/sh

set -eu

VENV_PATH="/opt/ansible-venv"
REPO_PATH="/opt/ansible-bootstrap"
REPO_URL="https://github.com/Nutrimetic/project-ansible-homelab.git"

# Create the Python virtual environment 
if [ ! -x "$VENV_PATH/bin/python" ]; then
    if ! python3 -m venv "$VENV_PATH"; then
        echo "ERROR: Unable to create virtual environment" >&2
        exit 1
    fi
fi

# Install Ansible
if ! "$VENV_PATH/bin/python" -m pip install --upgrade pip; then
    echo "ERROR: Unable to update pip" >&2
    exit 1
fi
if ! "$VENV_PATH/bin/python" -m pip install ansible; then
    echo "ERROR: Unable to install ansible" >&2
    exit 1
fi

# Clone the Ansible repository
if [ ! -d "$REPO_PATH/.git" ]; then
    if ! git clone "$REPO_URL" "$REPO_PATH"; then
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
        
    if ! git -C "$REPO_PATH" pull --ff-only; then
        echo "ERROR: Unable to update the local git repository" >&2
        exit 1
    fi
fi

# Execute the bootstrap playbook
if ! "$VENV_PATH/bin/ansible-playbook" \
    "$REPO_PATH/playbooks/bootstrap/bootstrap.yaml"; then
    echo "ERROR: Unable to execute ansible on bootstrap playbook" >&2
    exit 1
fi
