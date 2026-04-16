{ pkgs, lib, config, inputs, ... }:

{
    # https://devenv.sh/basics/
    env.GREET = "devenv";

    packages = with pkgs; [
        git
        pkg-config
        openssl
        glib
        gtk3
        webkitgtk_4_1
        libsoup_3
        dbus
        cargo-tauri
        nodejs
        librsvg
        zsh
    ];

    languages.rust.enable = true;
    languages.javascript.enable = true;
    languages.javascript.corepack.enable = true;

    # https://devenv.sh/scripts/
    scripts.hello.exec = ''
        echo hello from $GREET
    '';

    # https://devenv.sh/basics/
    enterShell = ''
        exec zsh -i
    '';

    # https://devenv.sh/tasks/
    # tasks = {
    #   "myproj:setup".exec = "mytool build";
    #   "devenv:enterShell".after = [ "myproj:setup" ];
    # };

    # https://devenv.sh/tests/
    enterTest = ''
        echo "Running tests"
        git --version | grep --color=auto "${pkgs.git.version}"
    '';

    # https://devenv.sh/git-hooks/
    # git-hooks.hooks.shellcheck.enable = true;

    # See full reference at https://devenv.sh/reference/options/
    env.LD_LIBRARY_PATH = lib.makeLibraryPath config.packages;
}
