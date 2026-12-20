#!/bin/sh

set -eu

VENV_PATH="/opt/ansible-venv"
REPO_PATH="/opt/ansible-homelab"
REPO_URL="https://github.com/Nutrimetic/project-ansible-homelab.git"
PLAYBOOK_PATH="$REPO_PATH/playbooks/bootstrap/bootstrap.yaml"
ANSIBLE_VERSION="2.21.7"

# Allow journald to identify the type of level directly
log_info() {
    printf '<6>%s\n' "$*"
}
log_warning() {
    printf '<4>%s\n' "$*" >&2
}
log_error() {
    printf '<3>%s\n' "$*" >&2
}

log_info "Starting Ansible bootstrap"

# Create the Python virtual environment
log_info "Creating Python virtual environment"
if [ ! -x "$VENV_PATH/bin/python" ]; then
    if ! python3 -m venv "$VENV_PATH"; then
        log_error "Unable to create virtual environment"
        exit 1
    fi
fi
# Verify that the venv environment is working
if ! "$VENV_PATH/bin/python" -c 'import sys; sys.exit(sys.prefix == sys.base_prefix)'; then
    log_error "The python venv has not been created properly"
    exit 1
fi

# Create ansible log dir
if ! install -d -m 0750 /var/log/ansible; then
    log_error "Cannot create the /var/log/ansible directory"
    exit 1
fi

# Install Ansible
log_info "Installing Ansible Core"
if ! "$VENV_PATH/bin/python" -m pip install --upgrade pip; then
    log_error "Unable to update pip"
    exit 1
fi
if ! "$VENV_PATH/bin/python" -m pip install ansible-core=="$ANSIBLE_VERSION"; then
    log_error "Unable to install ansible"
    exit 1
fi

if [ ! -x "$VENV_PATH/bin/ansible-playbook" ]; then
    log_error "ansible-playbook is not available"
    exit 1
fi

# Clone the Ansible repository
log_info "Cloning Ansible repository"
if [ ! -d "$REPO_PATH/.git" ]; then
    if [ -e "$REPO_PATH" ]; then
        log_error "Repository path exists but is not a git repository"
        exit 1
    fi

    if ! git clone --branch main "$REPO_URL" "$REPO_PATH"; then
        log_error "Unable to clone the git repository"
        exit 1
    fi
else
    # Verify the repository origin
    if ! REMOTE_URL=$(git -C "$REPO_PATH" remote get-url origin); then
        log_error "Unable to retrieve the repository origin"
        exit 1
    fi

    if [ "$REMOTE_URL" != "$REPO_URL" ]; then
        log_error "Unexpected repository origin: $REMOTE_URL"
        exit 1
    fi

    if ! CURRENT_BRANCH=$(git -C "$REPO_PATH" branch --show-current); then
        log_error "Unable to get the current branch name"
        exit 1
    fi

    if [ "$CURRENT_BRANCH" != 'main' ]; then
        log_error "The git branch is not main"
        exit 1
    fi

    if ! git -C "$REPO_PATH" fetch origin; then
        log_error "Unable to fetch the latest changes within git repository"
        exit 1
    fi
        
    if ! git -C "$REPO_PATH" merge --ff-only origin/main; then
        log_error "Unable to update the local git repository"
        exit 1
    fi
fi

if [ ! -f "$PLAYBOOK_PATH" ]; then
    log_error "Bootstrap playbook not found"
    exit 1
fi

# Downloading the required dependency
log_info "Installing Ansible collections"
if ! "$VENV_PATH/bin/ansible-galaxy" collection install -r "$REPO_PATH/requirements.yml"; then
    log_error "Unable to install Ansible collections"
    exit 1
fi

log_info "Ansible bootstrap completed successfully"
