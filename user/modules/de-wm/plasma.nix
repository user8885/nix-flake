{ config, ... }:

let
    configDir = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-flake/config/plasma/";
in 
{
    home.file = {
        ".icons".source = "${configDir}/.icons";
        ".local/share/icons".source = "${configDir}/share/icons";
        ".local/share/aurorae".source = "${configDir}/share/aurorae";
        ".local/share/color-schemes".source = "${configDir}/share/color-schemes";
        ".local/share/plasma".source = "${configDir}/share/plasma";
        ".local/share/wallpapers".source = "${configDir}/share/wallpapers";
    };

    xdg.configFile = { 
        "akonadi".source = "${configDir}/.config/akonadi";
        "gtk-2.0".source = "${configDir}/.config/gtk-2.0";
        "gtk-3.0".source = "${configDir}/.config/gtk-3.0";
        "gtk-4.0".source = "${configDir}/.config/gtk-4.0";
        "kdedefaults".source = "${configDir}/.config/kdedefaults";
        "plasma-workspace".source = "${configDir}/.config/plasma-workspace";
        "xsettingsd".source = "${configDir}/.config/xsettingsd";
        "akonadi-firstrunrc".source = "${configDir}/.config/akonadi-firstrunrc";
        "akonadi_contacts_resource_0rc".source = "${configDir}/.config/akonadi_contacts_resource_0rc";
        "akonadi_ical_resource_0rc".source = "${configDir}/.config/akonadi_ical_resource_0rc";
        "akonadi_indexing_agentrc".source = "${configDir}/.config/akonadi_indexing_agentrc";
        "akonadi_maildir_resource_0rc".source = "${configDir}/.config/akonadi_maildir_resource_0rc";
        "baloofileinformationrc".source = "${configDir}/.config/baloofileinformationrc";
        "baloofilerc".source = "${configDir}/.config/baloofilerc";
        "dolphinrc".source = "${configDir}/.config/dolphinrc";
        "emaildefaults".source = "${configDir}/.config/emaildefaults";
        "emailidentities".source = "${configDir}/.config/emailidentities";
        "kaccessrc".source = "${configDir}/.config/kaccessrc";
        "kactivitymanagerd-statsrc".source = "${configDir}/.config/kactivitymanagerd-statsrc";
        "kactivitymanagerdrc".source = "${configDir}/.config/kactivitymanagerdrc";
        "kcminputrc".source = "${configDir}/.config/kcminputrc";
        "kconf_updaterc".source = "${configDir}/.config/kconf_updaterc";
        "kded5rc".source = "${configDir}/.config/kded5rc";
        "kded6rc".source = "${configDir}/.config/kded6rc";
        "kdeglobals".source = "${configDir}/.config/kdeglobals";
        "kglobalshortcutsrc".source = "${configDir}/.config/kglobalshortcutsrc";
        "kiorc".source = "${configDir}/.config/kiorc";
        "krdpserverrc".source = "${configDir}/.config/krdpserverrc";
        "kscreenlockerrc".source = "${configDir}/.config/kscreenlockerrc";
        "ktimezonedrc".source = "${configDir}/.config/ktimezonedrc";
        "kwalletrc".source = "${configDir}/.config/kwalletrc";
        "kwinoutputconfig.json".source = "${configDir}/.config/kwinoutputconfig.json";
        "kwinrc".source = "${configDir}/.config/kwinrc";
        "kxkbrc".source = "${configDir}/.config/kxkbrc";
        "plasma-localerc".source = "${configDir}/.config/plasma-localerc";
        "plasma-org.kde.plasma.desktop-appletsrc".source = "${configDir}/.config/plasma-org.kde.plasma.desktop-appletsrc";
        "plasmanotifyrc".source = "${configDir}/.config/plasmanotifyrc";
        "plasmarc".source = "${configDir}/.config/plasmarc";
        "plasmashellrc".source = "${configDir}/.config/plasmashellrc";
        "powerdevilrc".source = "${configDir}/.config/powerdevilrc";
        "powermanagementprofilesrc".source = "${configDir}/.config/powermanagementprofilesrc";
        "trashrc".source = "${configDir}/.config/trashrc";
    };
}
