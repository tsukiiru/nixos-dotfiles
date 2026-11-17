{ inputs, ... }: {
  imports = [
    inputs.nixcord.homeModules.nixcord
  ];

  programs.nixcord = {
    enable = false;
    discord.equicord.enable = true;

    quickCss = ''
      @import url("https://raw.githubusercontent.com/tsukiiru/quickCSS-discord/refs/heads/main/file.css");
    '';

    config = {
      useQuickCss = true;
      frameless = true;

      plugins = {
        betterGifPicker.enable = true;
        crashHandler.enable = true;
        fixCodeblockGap.enable = true;
        fixImagesQuality.enable = true;
        fixSpotifyEmbeds.enable = true;
        fixYoutubeEmbeds.enable = true;
        iLoveSpam.enable = true;
        implicitRelationships.enable = true;
        ircColors = {
          enable = false;
          lightness = 80;
        };
        mentionAvatars.enable = true;
        messageLogger.enable = true;
        noBlockedMessages.enable = true;
        noF1.enable = true;
        noTypingAnimation.enable = true;
        plainFolderIcon.enable = true;
        quickReply.enable = true;
        reviewDb.enable = true;
        serverInfo.enable = true;
        shikiCodeblocks.enable = true;
        showHiddenChannels.enable = true;
        showTimeoutDuration.enable = true;
        silentTyping.enable = true;
        whoReacted.enable = true;
        bannersEverywhere = {
          enable = true;
          animate = true;
        };
        clickableRoles.enable = true;
        declutter = {
          enable = true;
          removeAvatarDecoration = false;
          removeNameplate = false;
          removeProfileEffect = false;
          removeClanTag = false;
          removeProfileFrame = false;
        };
        fixFileExtensions.enable = true;
        fullVcpfp.enable = true;
        ghosted.enable = true;
        gifCollections.enable = true;
        gitHubRepos.enable = true;
        noNitroUpsell.enable = true;
        pinIcon.enable = true;
        questify = {
          enable = true;
          autoCompleteQuestTypes.PLAY_ON_DESKTOP = true;
          questButtonDisplay = "never";
        };
        noRoleHeaders.enable = true;
        usrbg.enable = true;
        fakeNitro.enable = true;
        experiments.enable = true;
        platformIndicators.enable = true;
        unlockedAvatarZoom.enable = true;
      };
    };
  };
}
