# homebrew-flint

Homebrew tap for [flint](https://github.com/KonstantinAxt/notes/tree/main/packages/flint) — a P2P encrypted shell pipe. Connect to a remote terminal from anywhere, no SSH server needed.

## Install

```bash
brew tap KonstantinAxt/flint
brew install flint
```

## Usage

```
flint server               # start — prints a one-time pairing ticket
flint connect <ticket>     # first connection — pair with the ticket
flint connect              # all future connections — no ticket needed
flint send <file>          # send a file to the server
flint pull <remote-path>   # pull a file from the server
```

## How it works

Uses [iroh](https://iroh.computer) for P2P transport — direct hole-punch when possible, relay fallback when not. Works through NAT and firewalls with no port forwarding or static IP.

## License

MIT OR Apache-2.0
