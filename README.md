# sakana-shell

\><>

My custom quickshell

Slopped with free claude cause idk qml

```nix
# flake.nix
inputs.sakana-shell = {
  url = "github:bodholtt/sakana-shell";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

```nix
# home.nix
{
    imports = [ inputs.sakana-shell.homeManagerModules.default ];
    programs.sakana-shell.enable = true;
}
```