# perfect-clear-tools-flake
❄️ A Nix flake containing common perfect clear tools for use with NixOS

## Usage
Add the following to your `flake.nix`:
```nix
inputs = {
    perfect-clear-tools-flake = {
        url = "github:jimwang/perfect-clear-tools-flake";
        inputs.nixpkgs.follows = "nixpkgs";
    };
};
```

## Tools
- [solution finder](https://github.com/knewjade/solution-finder) by [knewjade](https://github.com/knewjade), [docs](https://solution-finder.readthedocs.io/)
- more to come!
