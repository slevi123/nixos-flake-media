{
  outputs = toplevel@{ self, flake-parts, nixpkgs, ... }:
    flake-parts.lib.mkFlake { inputs = toplevel; } (
      { ... }: {
        systems = [
          "x86_64-linux"
        ];

        perSystem = { pkgs, ... }:
        {
          packages = {
            lockscreen = pkgs.runCommand "media-lockscreen" {} ''
              cp -r ${self}/lockscreen $out
            '';
            
            wallpaper = pkgs.runCommand "media-wallpaper" {} ''
              cp -r ${self}/wallpaper $out
            '';

            CharmOSLogo = pkgs.runCommand "media-charmos-logo" {} ''
              cp -r ${self}/CharmOSLogo $out
            '';
          };
        };
      }
  );
  
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
}