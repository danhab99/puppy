{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    (flake-utils.lib.eachSystem flake-utils.lib.defaultSystems (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        lib = pkgs.lib;
      in
      {
        packages = {
          default = pkgs.buildGoModule {
            pname = "puppy";
            version = "1.0";
            src = self;
            vendorHash = "sha256-90huRha5c6AZgKMrlnI3pmZsm6s4Ij59D4U8Ht3FT6E=";
            subPackages = [ "." ];

            env.CGO_ENABLED = "0";
            trimpath = true;
            ldflags = [ "-s" "-w" ];

            GO_PATH = "${self.outPath}/.go";
            CGO_CFLAGS = "-U_FORTIFY_SOURCE";
            CGO_CPPFLAGS = "-U_FORTIFY_SOURCE";
          };
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            go
            gopls
            delve
            just
          ];

          CGO_CFLAGS = "-U_FORTIFY_SOURCE";
          CGO_CPPFLAGS = "-U_FORTIFY_SOURCE";
        };
      }
    ));
}
