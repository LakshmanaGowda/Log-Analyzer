#!/bin/bash

INPUT_LOG="$1"
GREEN="\e[32m"
YELLOW="\e[33m"
RED="\e[31m"
BLUE="\e[34m"
CYAN="\e[36m"
RESET="\e[0m"

if [ -z "$INPUT_LOG" ]
then
    echo "Usage: $0 <log_file>"
    exit 1
fi

if [ ! -f "$INPUT_LOG" ]
then
    echo "Error: File '$INPUT_LOG' does not exist."
    exit 1
fi

LOG_DIR="logs"
LOG_FILE="${LOG_DIR}/log_analysis_$(date +%Y%m%d_%H%M%S).log"
mkdir -p "$LOG_DIR"

log() {
    echo -e "$@" | tee -a "$LOG_FILE"
}


header() {
    log "========================================"
    log "${CYAN}Log Analyzer Report${RESET}"
    log "========================================"
    log ""
    log "Log File : $INPUT_LOG"
    log "Date     : $(date)"
}

count_log_levels() {

    info_count=$(grep -c "INFO" "$INPUT_LOG")
    warning_count=$(grep -c "WARNING" "$INPUT_LOG")
    error_count=$(grep -c "ERROR" "$INPUT_LOG")

    log ""
    log "----------------------------------------"
    log "${BLUE}Summary${RESET}"
    log "----------------------------------------"
    log ""

    log "${GREEN}INFO Entries     : $info_count${RESET}"
    log "${YELLOW}WARNING Entries : $warning_count${RESET}"
    log "${RED}ERROR Entries      : $error_count${RESET}"
}

top_errors() {
    log ""
    log "----------------------------------------"
    log "${BLUE}Top Errors${RESET}"
    log "----------------------------------------"

    grep "ERROR" "$INPUT_LOG" \
    | cut -d' ' -f4- \
    | sort \
    | uniq -c \
    | sort -nr \
    | tee -a "$LOG_FILE"
}

footer() {
    log ""
    log "----------------------------------------"
    log "${CYAN}Analysis Completed Successfully.${RESET}"
    log "----------------------------------------"
}

main() {
    header
    count_log_levels
    top_errors
    footer
}

main