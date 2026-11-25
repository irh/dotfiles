#!/bin/zsh

uv python install --default

uv tool install ipython
uv tool install tldr

# https://llm.datasette.io/en/stable/
uv tool install llm
llm install llm-openai-codex
