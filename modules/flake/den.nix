{
  inputs,
  den,
  lib,
  ...
}: {
  flake-file.inputs.den.url = "github:denful/den/latest";

  imports = [(inputs.den.flakeModule or {})];

  den.schema.user.classes = lib.mkDefault ["homeManager"];

  den.schema.host.includes = [
    den.batteries.hostname
    den.batteries.mutual-provider
  ];
}
