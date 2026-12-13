# Features
This directory holds all of the features I might want to reuse across hosts.
All `*.nix` files in the root of this directory organize a group of features.
All `default.nix` files in a subdirectory create a stand-alone feature,
typically acessible as a package through `nix shell .#<feature>` and other such methods.

# base.nix
All features assume this is imported by the host.

# shell.nix
Creates a interactive shell that includes all my wrapped programs.

# desktop.nix
Responsible for configuring the entire desktop environment. Includes configuration for:
the display manager, compositor, desktop shell, and others.
