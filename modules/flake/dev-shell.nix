{inputs, ...}: {
  perSystem = {
    pkgs,
    system,
    ...
  }: {
    devShells.default = pkgs.mkShell {
      packages = with pkgs; [
        inputs.agenix.packages.${system}.default
        stylua
        lua-language-server
        just
        nixd
        alejandra
      ];
    };
  };
}
