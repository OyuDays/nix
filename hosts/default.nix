{
    self,
    inputs,
    lib,
    ...
}: let
    hostNames = [ "litterbox" ];
in
lib.genAttrs hostNames (hostName: inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit self inputs lib; };
    modules = [
        self.nixosModules.default
        ./${hostName}
    ];
})

