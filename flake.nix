{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      systems = [ "x86_64-linux" ];
      mkHost =
        host:
        {
          system ? "x86_64-linux",
          users ? [ "evalyn" ],
          extraModules ? [
            ./module/desktop
            ./module/gaming
            ./module/development
          ],
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./host/${host}
            ./module/base
            {
              networking.hostName = "${host}";
              nix.settings.experimental-features = [
                "flakes"
                "nix-command"
              ];
            }
          ]
          ++ builtins.concatMap (user: [ ./user/${user} ]) (users ++ [ "root" ])
          ++ extraModules;
        };
    in
    {
      formatter = nixpkgs.lib.genAttrs systems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);

      nixosConfigurations = {
        z3desktop = mkHost "z3desktop" { };
        thinkpad = mkHost "thinkpad" { };
        zeph14 = mkHost "zeph14" { };

        haswellsrv = mkHost "haswellsrv" {
          extraModules = [ ./module/server ];
        };
        n100minipc = mkHost "n100minipc" {
          extraModules = [ ./module/server ];
        };
        n150minipc = mkHost "n150minipc" {
          extraModules = [ ./module/server ];
        };

        boss = mkHost "boss" {
          extraModules = [
            ./module/desktop
            ./module/development
          ];
          users = [ "nana" ];
        };
      };
    };
}
