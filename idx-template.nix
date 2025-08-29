# idx-template.nix
# No user-configurable params in this minimal example
{ pkgs, ... }: {
  bootstrap = ''
    # Copy everything from this template repo to the new workspace
    cp -rf ${./.} "$out"
    chmod -R +w "$out"

    # Remove template files and git history
    rm -rf "$out/.git" "$out/idx-template".{nix,json}
  '';
}
