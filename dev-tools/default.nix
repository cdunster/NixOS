# The tools required for specific development projects and companies
{ ... }: {
  imports = [
    ./cpp.nix
    ./dart.nix
    ./go.nix
    ./godot.nix
    ./holochain.nix
    ./lua.nix
    ./nix.nix
    ./python.nix
    ./rust.nix
    ./typst.nix
    ./web.nix
  ];
}
