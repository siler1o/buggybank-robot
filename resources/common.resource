*** Settings ***
Documentation    Shared settings. Pick the environment with -v ENV:prod|local
...              and the bug mode with -v MODE:buggy|clean.
Variables        ../config/${ENV}.py

*** Variables ***
${ENV}        prod
${MODE}       buggy
${BROWSER}    headlesschrome
