{
    description = "the config";

    outputs = {self}: let
        inputs = import ./.tack;
        lib = inputs.nixpkgs.lib;
    in {
        nixosModules.default = {
            imports = [ ./modules ./users ];
        };
        nixosConfigurations = import ./hosts {
            inherit self inputs lib;
        };
    };
}
