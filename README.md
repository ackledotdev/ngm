# ngm - Node Git Manager

Node Git Manager is a simple tool to manage your local Git repositories.
It allows you to run batch commands on all your repositories simultaneously.

Run batch actions on repos, such as `fetch`, `pull`, `status`, and more.

**NOTE: This project is no longer being actively maintained. See the successor [`lgm`](https://github.com/ackledotdev/lgm), written in Rust.**

## Contributing

Contributions are welcome! Please read the [contributing guidelines](CONTRIBUTING.md).

## Installation

Install `node-git-manager` globally with your preferred Node.js package manager.

### Bash helper setup

Add to shell startup file:

```bash
eval "$(ngm-shell-init <alias> <cd-command>)"
```

Available bash helpers:

```bash
ngmcd <nickname> # automatically changes directory to the target repository
<alias> <nickname> # if you configured an alias
```
