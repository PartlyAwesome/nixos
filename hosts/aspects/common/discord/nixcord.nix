{inputs, ...}: {
  hm.imports = [inputs.nixcord.homeModules.nixcord];
  hm.programs.nixcord = {
    enable = true;
    discord.vencord.enable = false;
    discord.equicord.enable = true;
    discord.commandLineArgs = ["--enable-blink-features=MiddleClickAutoscroll"];
    equibop.enable = true;
    equibop.autoscroll.enable = true;
    config = {
      disableMinSize = true;
      themes = {
        catppuccin = ./catt+fixes.css;
      };
      enabledThemes = ["catppuccin.css"];
      plugins = {
        alwaysAnimate.enable = true;
        declutter = {
          enable = true;
          removeButtonTooltips = false;
          removeClanTag = false;
        };
        atSomeone.enable = true;
        betterBackreading.enable = true;
        betterBlockedUsers.enable = true;
        betterForwards = {
          enable = true;
          selfForward = true;
        };
        betterMutualServers.enable = true;
        betterSearch.enable = true;
        betterSessions.enable = true;
        betterSettings.enable = true;
        betterYouTubeEmbeds.enable = true;
        callTimer = {
          enable = true;
          allCallTimers = true;
          showSeconds = true;
          showWithoutHover = true;
          trackSelf = true;
        };
        characterCounter.enable = true;
        clearUrls.enable = true;
        crashHandler.enable = true;
        customIdle = {
          enable = true;
          idleTimeout = 0.0;
        };
        commandPalette.enable = true;
        dearrow = {
          enable = true;
          replaceElements = 1;
        };
        disableCallIdle.enable = true;
        dontRoundMyTimestamps.enable = true;
        expressionManager.enable = true;
        fakeNitro.enable = true;
        favoriteAnything = {
          enable = true;
          localThumbnails = true;
        };
        friendshipRanks.enable = true;
        fullVcpfp.enable = true;
        gifPaste.enable = true;
        gifProviderSwitcher.enable = true;
        gitHubRepos.enable = true;
        greetStickerPicker = {
          enable = true;
          greetMode = "Message";
        };
        homeTyping.enable = true;
        implicitRelationships.enable = true;
        iRememberYou.enable = true;
        jumpTo.enable = true;
        loadingQuotes.enable = true;
        memberCount.enable = true;
        mentionAvatars.enable = true;
        mutualGroupDms.enable = true;
        messageColors.enable = true;
        moreQuickReactions = {
          enable = true;
          rows = 3.0;
          columns = 6.0;
          compactMode = true;
        };
        neverPausePreviews.enable = true;
        noF1.enable = true;
        noNitroUpsell.enable = true;
        noProfileThemes.enable = true;
        noReplyMention.enable = true;
        noUnblockToJump.enable = true;
        platformIndicators.enable = true;
        relationshipNotifier = {
          enable = true;
          notices = true;
        };
        replyTimestamp.enable = true;
        reviewDb.enable = true;
        roleColorEverywhere.enable = true;
        reverseImageSearch.enable = true;
        secretRingToneEnabler = {
          enable = true;
          onlySnow = true;
        };
        sendTimestamps.enable = true;
        showHiddenChannels.enable = true;
        showHiddenThings.enable = true;
        showTimeoutDuration.enable = true;
        silentTyping.enable = true;
        sortFriends = {
          enable = true;
          showDates = true;
        };
        superReactionTweaks = {
          enable = true;
          superReactByDefault = false;
          superReactionPlayingLimit = 100.0;
          unlimitedSuperReactionPlaying = true;
        };
        timezones = {
          enable = true;
          twentyFourHourFormat = true;
        };
        translatePlus.enable = true;
        typingIndicator = {
          enable = true;
          includeIgnoredUsers = true;
          includeBlockedUsers = true;
        };
        toneIndicators.enable = true;
        unlockedAvatarZoom.enable = true;
        unitConverter = {
          enable = true;
          myUnits = "metric";
        };
        userMessagesPronouns.enable = true;
        userVoiceShow.enable = true;
        voiceDownload.enable = true;
        validReply.enable = true;
        validUser.enable = true;
        viewIcons = {
          enable = true;
          format = "png";
          imgSize = "4096";
        };
        voiceChannelLog.enable = true;
        voiceMessages = {
          enable = true;
          echoCancellation = false;
          noiseSuppression = false;
        };
        voiceMessagesInBackground.enable = true;
        voiceStats.enable = true;
        volumeBooster = {
          enable = true;
          multiplier = 3.0;
        };
        waitForSlot = {
          enable = true;
          autoJoin = true;
        };
        webScreenShareFixes.enable = true;
        whoReacted.enable = true;
        whosWatching.enable = true;
      };
    };
  };
}
