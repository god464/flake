{ inputs, ... }:
{
  imports = with inputs; [
    noctalia.nixosModules.default
    noctalia-greeter.nixosModules.default
    luciole.nixosModules.default
  ];
}
