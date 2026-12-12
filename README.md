# overture.nix

A nix-darwin setup used for development. Includes programs, home manager, and system configurations.

## Commands

The repository includes a `Justfile` which provides utility commands for various Nix tasks. Run each of these with the root of the overture repository set as the CWD.

### Reload config

```bash
just
```

### Update external inputs

```bash
just update
```

### Delete previous generations and unreachable store paths

```bash
just gc
```
### Check flake for correctness

```bash
just check
```
