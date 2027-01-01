{ config, pkgs, system, inputs, ... }:

let 
    theme-name = "catppuccin-mocha-flamingo-standard+default";
in 
{
    config = {
        home = {
            packages = [ 
                inputs.catppuccin.packages.${system}.default
                pkgs.qt6Packages.qtstyleplugin-kvantum 
                pkgs.qt6Packages.qt6ct
            ];
            sessionVariables.GTK_THEME = theme-name;

            pointerCursor = {
                enable = true;
                gtk.enable = true;
                name = "DMZ-Black";
                size = 24;
                package = pkgs.vanilla-dmz;
            };
        };

        gtk = {
            enable = true;
            gtk4.theme = config.gtk.theme;

            theme = {
                name = theme-name;
            };

            font = {
                name = "JetBrainsMono Nerd Font";
                size = 11;
            };

            iconTheme = {
                name = "Papirus-Dark";
                package = pkgs.papirus-icon-theme;
            };

            gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
            gtk4.extraConfig.gtk-application-prefer-dark-theme = true;

        };

        fonts.fontconfig = {
            enable = true;
            defaultFonts = {
                serif     = [ "JetBrainsMono Nerd Font" ];
                sansSerif = [ "JetBrainsMono Nerd Font" ];
                monospace = [ "JetBrainsMono Nerd Font" ];
            };
        };

        home.file = {
            ".config/Kvantum/kvantum.kvconfig".text = ''
                [General]
                theme=catppuccin-mocha-flamingo
            '';

            ".config/qt6ct/qt6ct.conf".text = ''
                [Appearance]
                custom_palette=false
                    icon_theme=Papirus-Dark
                    standard_dialogs=default
                    style=kvantum-dark

                    [Fonts]
                    fixed="JetBrainsMono Nerd Font,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular"
                        general="JetBrainsMono Nerd Font,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular"

                        [Interface]
                        activate_item_on_single_click=1
                            buttonbox_layout=0
                            cursor_flash_time=1000
                            dialog_buttons_have_icons=1
                            double_click_interval=400
                            gui_effects=@Invalid()
                            keyboard_scheme=2
                            menus_have_icons=true
                            show_shortcuts_in_context_menus=true
                            stylesheets=@Invalid()
                            toolbutton_style=4
                            underline_shortcut=1
                            wheel_scroll_lines=3

                            [SettingsWindow]
                            geometry=@ByteArray(\x1\xd9\xd0\xcb\0\x3\0\0\0\0\0\0\0\0\0\0\0\0\x3\xa1\0\0\x3\xd0\0\0\0\0\0\0\0\0\0\0\x3\xa1\0\0\x3\xd0\0\0\0\0\x2\0\0\0\a\x80\0\0\0\0\0\0\0\0\0\0\x3\xa1\0\0\x3\xd0)

                                [Troubleshooting]
                                force_raster_widgets=1
                                    ignored_applications=@Invalid()
                                    '';
        };

        qt = {
            enable = true;
            platformTheme.name = "qt6ct";
        };
    };
}
