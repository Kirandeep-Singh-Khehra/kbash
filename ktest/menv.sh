#!/bin/bash

source ktest.sh

k_deploy_menv() {
    push_clean run k_undeploy_menv
    log_info "Installing menv `pv id` $@"
}

k_undeploy_menv() {
    log_info "Undeploying menv `pv id` $@"
}

k_wait_menv() {
    log_info "Waiting for menv `pv id` $@"
}

