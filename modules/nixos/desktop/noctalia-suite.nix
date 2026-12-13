{
  inputs,
  config,
  lib,
  ...
}:
{
  imports = with inputs; [
    noctalia.nixosModules.default
    noctalia-greeter.nixosModules.default
    luciole.nixosModules.default
  ];
  config = lib.mkIf config.programs.noctalia.enable {
    preservation.preserveAt."/persist".users.cl.directories = [
      ".cache/noctalia"
      ".local/state/noctalia"
    ];
  };
}
