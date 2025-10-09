#!/bin/bash

source .env

read -p "Your GitHub username: " GITHUB_USER

echo $GHCR_TOKEN | docker login ghcr.io -u $GITHUB_USER --password-stdin

