{inputs, ...}: {
  flake-file.inputs = {
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  flake.modules.homeManager.nixcord = {config, ...}: {
    imports = [inputs.nixcord.homeModules.nixcord];

    programs.nixcord = {
      enable = true;
      discord = {
        krisp.enable = true;
        openASAR.enable = false;
        equicord.enable = true;
        vencord.enable = false;
      };
      config = {
        frameless = true;
        notifyAboutUpdates = true;
        enabledThemeLinks = [
          "https://refact0r.github.io/midnight-discord/build/midnight.css"
          "https://raw.githubusercontent.com/refact0r/midnight-discord/refs/heads/master/themes/flavors/midnight-catppuccin-mocha.theme.css"
        ];
        useQuickCss = true;

        plugins = {
          alwaysTrust.enable = true;
          anonymiseFileNames = {
            enable = true;
            anonymiseByDefault = true;
            randomisedLength = 8;
          };
          betterGifAltText.enable = true;
          betterUploadButton.enable = true;
          biggerStreamPreview.enable = true;
          messageLogger = {
            enable = true;
            ignoreBots = true;
            ignoreSelf = true;
          };
          permissionsViewer.enable = true;
          platformIndicators.enable = true;
          previewMessage.enable = true;
          quickReply = {
            enable = true;
            shouldMention = 1;
          };
          relationshipNotifier.enable = true;
          showHiddenThings.enable = true;
          showTimeoutDuration.enable = true;
          noTypingAnimation.enable = true;
          spotifyCrack = {
            enable = true;
            keepSpotifyActivityOnIdle = true;
          };
          spotifyShareCommands.enable = true;
          translate.enable = true;
          fixSpotifyEmbeds.enable = true;
          forceOwnerCrown.enable = true;
          sendTimestamps.enable = true;
          voiceChatDoubleClick.enable = true;
          openInApp.enable = true;
          unindent.enable = true;
          customIdle.enable = true;
          voiceMessages.enable = true;
          pinDms = {
            enable = true;
            canCollapseDmSection = true;
            pinOrder = 1;
          };
          cursorBuddy = with config.lib.stylix.colors.withHashtag; {
            enable = true;
            speed = 7;
            fps = 11;
            fade = false;
            furColor = base0E;
          };
          expressionManager.enable = true;
          directFileDownload.enable = true;
        };
      };
      quickCss = ''
        body {
          --custom-dms-icon: off;
          --custom-dms-background: off;
          --text-0: var(--text-2);
          --custom-chatbar: separated;
          --chatbar-height: 56px;
          --small-user-panel: off;
        }
      '';
    };
  };
}
