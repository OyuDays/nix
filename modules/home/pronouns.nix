{
    lib,
    config,
    ...
}: let
    inherit (lib) mkOption types;
    cfg = config.pronouns;
in {
    options.pronouns = mkOption {
        type = types.str;
        default = "";
    };

    config = {
        assertions = [ {
            assertion = cfg != "";
            message = "please set your pronouns";
        } ];
        environment.sessionVariables.XDG_PRONOUNS = cfg;
    };
}
