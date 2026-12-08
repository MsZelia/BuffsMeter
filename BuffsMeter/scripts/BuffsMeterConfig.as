package
{
   import flash.utils.*;
   import utils.*;
   
   public class BuffsMeterConfig
   {
      
      private static var _config:Object;
      
      public static const STATE_HIDDEN:String = "hidden";
      
      public static const STATE_SHOWN:String = "shown";
      
      public static const STRING_TEXT:String = "{text}";
      
      public static const DEFAULT_FORMAT:String = "{duration} | {text}";
      
      public static const DEFAULT_EXPIRED_BUFF_FORMAT:String = "Expired: {text} ({timeInMinutes}m)";
      
      public static const DEFAULT_SUB_EFFECT_FORMAT:String = "   {text}";
      
      public static const DEFAULT_CHECKLIST_FORMAT:String = "Not active: {text}";
      
      public static const DEFAULT_RAID_XP_FORMAT:String = "Raid XP: {xp}";
      
      public static const DEFAULT_HUD_MODE_FORMAT:String = "HUDMode: {HUDMode}";
      
      public static const DEFAULT_RENDER_TIME_FORMAT:String = "RenderTime: {time}ms";
      
      public static const DEFAULT_ELAPSED_TIME_FORMAT:String = "ElapsedTime: {time}";
      
      public static const DEFAULT_LAST_UPDATE_FORMAT:String = "LastUpdate: {time} ago";
      
      public static const DEFAULT_LAST_CONFIG_UPDATE_FORMAT:String = "ConfigUpdated: {time} ago";
      
      public static const DEFAULT_LAST_DATA_PROCESSING_FORMAT:String = "DataProcessing: {time}ms";
      
      public static const DEFAULT_TIME_12_FORMAT:String = "Time: {time}";
      
      public static const DEFAULT_TIME_24_FORMAT:String = "Time: {time}";
      
      public static const DEFAULT_TIME_FORMAT_LONG:String = "{d}:{h}:{m}:{s}";
      
      public static const DEFAULT_TIME_FORMAT_MID:String = "{h}:{m}:{s}";
      
      public static const DEFAULT_TIME_FORMAT_SHORT:String = "{m}:{s}";
      
      public static const DEFAULT_TIME_FORMAT_ZERO:String = "00:00";
      
      public static const DEFAULT_XP_BAR_FORMAT:String = "$$XP [{currentLevel}] {currentValue}/{thresholdValue} ({lastChangeValue})";
      
      public static const DEFAULT_PET_XP_FORMAT:String = "$$PETXP [{currentLevel}] {currentValue}/{thresholdValue} ({lastChangeValue}) [bank:{xpBank}]";
      
      public static const DEFAULT_SCORE_BAR_FORMAT:String = "$$SCORE [{currentRank}] {currentValue}/{thresholdValue} +{currentBoost}%";
      
      public function BuffsMeterConfig()
      {
         super();
      }
      
      public static function get() : Object
      {
         return _config;
      }
      
      public static function init(jsonObject:*) : Object
      {
         var i:*;
         var j:*;
         var keys:Array;
         var checklistItem:*;
         var color:*;
         var effect:*;
         var group:*;
         var icon:*;
         var item:*;
         var mode:*;
         var duration:*;
         var config:* = jsonObject;
         config.x = Parser.parseNumber(config.x,0);
         config.y = Parser.parseNumber(config.y,0);
         config.anchor = Boolean(config.anchor) ? config.anchor.toLowerCase() : "top";
         config.ySpacing = Parser.parseNumber(config.ySpacing,0);
         config.width = Parser.parseNumber(config.width,250);
         config.textSize = Parser.parseNumber(config.textSize,18);
         config.textFont = Boolean(config.textFont) ? config.textFont : "$ChowderHead";
         config.textAlign = Boolean(config.textAlign) ? config.textAlign.toLowerCase() : "left";
         config.textColor = Parser.parseNumber(config.textColor,16777215);
         config.textShadow = Parser.parseBoolean(config.textShadow,true);
         config.background = Parser.parseBoolean(config.background,false);
         config.backgroundColor = Parser.parseNumber(config.backgroundColor,0);
         config.alpha = Parser.parseNumber(config.alpha,1);
         config.backgroundAlpha = Parser.parseNumber(config.backgroundAlpha,0.5);
         config.blendMode = Boolean(config.blendMode) ? config.blendMode.toLowerCase() : "normal";
         config.textBlendMode = Boolean(config.textBlendMode) ? config.textBlendMode.toLowerCase() : "normal";
         config.refresh = Parser.parseNumber(config.refresh,1000);
         config.hidePermanentEffects = Boolean(config.hidePermanentEffects);
         config.hideEffectsBelowDuration = Parser.parseNumber(config.hideEffectsBelowDuration,-15);
         config.hideEffectsAboveDuration = Parser.parseNumber(config.hideEffectsAboveDuration,0);
         config.warningBelowDuration = Parser.parseNumber(config.warningBelowDuration,30);
         config.showSubEffects = Parser.parseBoolean(config.showSubEffects,true);
         config.showExpiredSubEffects = Parser.parseBoolean(config.showExpiredSubEffects,false);
         config.format = Boolean(config.format) ? config.format : DEFAULT_FORMAT;
         config.sortBy = Boolean(config.sortBy) ? config.sortBy.toLowerCase() : "default";
         config.reverseSort = Parser.parseBoolean(config.reverseSort,false);
         config.toggleVisibilityHotkey = Buttons.parseValue(config.toggleVisibilityHotkey);
         config.forceHideHotkey = Buttons.parseValue(config.forceHideHotkey);
         config.toggleChecklistHotkey = Buttons.parseValue(config.toggleChecklistHotkey);
         config.checklistHiddenByDefault = Parser.parseBoolean(config.checklistHiddenByDefault,false);
         if(!config.mapEffectNames)
         {
            config.mapEffectNames = {};
         }
         if(!config.formats)
         {
            config.formats = {};
            config.formats.subEffect = DEFAULT_SUB_EFFECT_FORMAT;
            config.formats.expiredBuff = DEFAULT_EXPIRED_BUFF_FORMAT;
            config.formats.checklist = DEFAULT_CHECKLIST_FORMAT;
            config.formats.showRaidXP = DEFAULT_RAID_XP_FORMAT;
            config.formats.showHUDMode = DEFAULT_HUD_MODE_FORMAT;
            config.formats.showRenderTime = DEFAULT_RENDER_TIME_FORMAT;
            config.formats.showElapsedTime = DEFAULT_ELAPSED_TIME_FORMAT;
            config.formats.showLastUpdate = DEFAULT_LAST_UPDATE_FORMAT;
            config.formats.showLastConfigUpdate = DEFAULT_LAST_CONFIG_UPDATE_FORMAT;
            config.formats.showLastDataProcessTime = DEFAULT_LAST_DATA_PROCESSING_FORMAT;
            config.formats.showTime12 = DEFAULT_TIME_12_FORMAT;
            config.formats.showTime24 = DEFAULT_TIME_24_FORMAT;
            config.formats.timeLong = DEFAULT_TIME_FORMAT_LONG;
            config.formats.timeMid = DEFAULT_TIME_FORMAT_MID;
            config.formats.timeShort = DEFAULT_TIME_FORMAT_SHORT;
            config.formats.timeZero = DEFAULT_TIME_FORMAT_ZERO;
            config.formats.timeNone = "";
         }
         else
         {
            if(!config.formats.subEffect)
            {
               config.formats.subEffect = DEFAULT_SUB_EFFECT_FORMAT;
            }
            if(!config.formats.expiredBuff)
            {
               config.formats.expiredBuff = DEFAULT_EXPIRED_BUFF_FORMAT;
            }
            if(!config.formats.checklist)
            {
               config.formats.checklist = DEFAULT_CHECKLIST_FORMAT;
            }
            if(!config.formats.showRaidXP)
            {
               config.formats.showRaidXP = DEFAULT_RAID_XP_FORMAT;
            }
            if(!config.formats.showHUDMode)
            {
               config.formats.showHUDMode = DEFAULT_HUD_MODE_FORMAT;
            }
            if(!config.formats.showRenderTime)
            {
               config.formats.showRenderTime = DEFAULT_RENDER_TIME_FORMAT;
            }
            if(!config.formats.showElapsedTime)
            {
               config.formats.showElapsedTime = DEFAULT_ELAPSED_TIME_FORMAT;
            }
            if(!config.formats.showLastUpdate)
            {
               config.formats.showLastUpdate = DEFAULT_LAST_UPDATE_FORMAT;
            }
            if(!config.formats.showLastConfigUpdate)
            {
               config.formats.showLastConfigUpdate = DEFAULT_LAST_CONFIG_UPDATE_FORMAT;
            }
            if(!config.formats.showLastDataProcessTime)
            {
               config.formats.showLastDataProcessTime = DEFAULT_LAST_DATA_PROCESSING_FORMAT;
            }
            if(!config.formats.showTime12)
            {
               config.formats.showTime12 = DEFAULT_TIME_12_FORMAT;
            }
            if(!config.formats.showTime24)
            {
               config.formats.showTime24 = DEFAULT_TIME_24_FORMAT;
            }
            if(!config.formats.timeLong)
            {
               config.formats.timeLong = DEFAULT_TIME_FORMAT_LONG;
            }
            if(!config.formats.timeMid)
            {
               config.formats.timeMid = DEFAULT_TIME_FORMAT_MID;
            }
            if(!config.formats.timeShort)
            {
               config.formats.timeShort = DEFAULT_TIME_FORMAT_SHORT;
            }
            if(!config.formats.timeZero)
            {
               config.formats.timeZero = DEFAULT_TIME_FORMAT_ZERO;
            }
            if(!config.formats.timeNone)
            {
               config.formats.timeNone = "";
            }
         }
         if(!config.sortOrder)
         {
            config.sortOrder = [];
         }
         else if(config.sortBy == "custom")
         {
            for(i in config.sortOrder)
            {
               config.sortOrder[i] = config.sortOrder[i].toLowerCase();
            }
         }
         if(!config.durationBar)
         {
            config.durationBar = {};
            config.durationBar.enabled = true;
            config.durationBar.alignVertical = "bottom";
            config.durationBar.alignHorizontal = "left";
            config.durationBar.height = 4;
            config.durationBar.maxDuration = 600;
            config.durationBar.maxWidth = config.width;
            config.durationBar.customDurations = {};
            config.durationBar.customDurations.__KEYS__ = [];
         }
         else
         {
            config.durationBar.enabled = Parser.parseBoolean(config.durationBar.enabled,true);
            config.durationBar.alignVertical = Boolean(config.durationBar.alignVertical) ? config.durationBar.alignVertical.toLowerCase() : "bottom";
            config.durationBar.alignHorizontal = Boolean(config.durationBar.alignHorizontal) ? config.durationBar.alignHorizontal.toLowerCase() : "left";
            config.durationBar.height = Parser.parseNumber(config.durationBar.height,4);
            config.durationBar.maxDuration = Parser.parseNumber(config.durationBar.maxDuration,600);
            config.durationBar.maxWidth = Parser.parseNumber(config.durationBar.maxWidth,config.width);
            if(!config.durationBar.customDurations)
            {
               config.durationBar.customDurations = {};
               config.durationBar.customDurations.__KEYS__ = [];
            }
            else
            {
               keys = [];
               for(duration in config.durationBar.customDurations)
               {
                  if(!isNaN(duration) && config.durationBar.customDurations[duration] is Array)
                  {
                     group = config.durationBar.customDurations[duration];
                     for(item in group)
                     {
                        group[item] = group[item].toLowerCase();
                     }
                     keys.push(duration);
                  }
               }
               config.durationBar.customDurations.__KEYS__ = keys;
            }
         }
         if(!config.xpBar)
         {
            config.xpBar = {};
            config.xpBar.enabled = true;
            config.xpBar.text = DEFAULT_XP_BAR_FORMAT;
            config.xpBar.alignVertical = "bottom";
            config.xpBar.alignHorizontal = "left";
            config.xpBar.height = 4;
            config.xpBar.maxWidth = config.width;
         }
         else
         {
            config.xpBar.enabled = Parser.parseBoolean(config.xpBar.enabled,true);
            config.xpBar.text = Boolean(config.xpBar.text) ? config.xpBar.text.replace(STRING_TEXT,"$$XP") : DEFAULT_XP_BAR_FORMAT;
            config.xpBar.alignVertical = Boolean(config.xpBar.alignVertical) ? config.xpBar.alignVertical.toLowerCase() : "bottom";
            config.xpBar.alignHorizontal = Boolean(config.xpBar.alignHorizontal) ? config.xpBar.alignHorizontal.toLowerCase() : "left";
            config.xpBar.height = Parser.parseNumber(config.xpBar.height,4);
            config.xpBar.maxWidth = Parser.parseNumber(config.xpBar.maxWidth,config.width);
         }
         if(!config.petXpBar)
         {
            config.petXpBar = {};
            config.petXpBar.enabled = true;
            config.petXpBar.text = DEFAULT_PET_XP_FORMAT;
            config.petXpBar.alignVertical = "bottom";
            config.petXpBar.alignHorizontal = "left";
            config.petXpBar.height = 4;
            config.petXpBar.maxWidth = config.width;
         }
         else
         {
            config.petXpBar.enabled = Parser.parseBoolean(config.petXpBar.enabled,true);
            config.petXpBar.text = Boolean(config.petXpBar.text) ? config.petXpBar.text.replace(STRING_TEXT,"$$PETXP") : DEFAULT_PET_XP_FORMAT;
            config.petXpBar.alignVertical = Boolean(config.petXpBar.alignVertical) ? config.petXpBar.alignVertical.toLowerCase() : "bottom";
            config.petXpBar.alignHorizontal = Boolean(config.petXpBar.alignHorizontal) ? config.petXpBar.alignHorizontal.toLowerCase() : "left";
            config.petXpBar.height = Parser.parseNumber(config.petXpBar.height,4);
            config.petXpBar.maxWidth = Parser.parseNumber(config.petXpBar.maxWidth,config.width);
         }
         if(!config.scoreBar)
         {
            config.scoreBar = {};
            config.scoreBar.enabled = true;
            config.scoreBar.text = DEFAULT_SCORE_BAR_FORMAT;
            config.scoreBar.alignVertical = "bottom";
            config.scoreBar.alignHorizontal = "left";
            config.scoreBar.height = 4;
            config.scoreBar.maxWidth = config.width;
         }
         else
         {
            config.scoreBar.enabled = Parser.parseBoolean(config.scoreBar.enabled,true);
            config.scoreBar.text = Boolean(config.scoreBar.text) ? config.scoreBar.text.replace(STRING_TEXT,"$$SCORE") : DEFAULT_SCORE_BAR_FORMAT;
            config.scoreBar.alignVertical = Boolean(config.scoreBar.alignVertical) ? config.scoreBar.alignVertical.toLowerCase() : "bottom";
            config.scoreBar.alignHorizontal = Boolean(config.scoreBar.alignHorizontal) ? config.scoreBar.alignHorizontal.toLowerCase() : "left";
            config.scoreBar.height = Parser.parseNumber(config.scoreBar.height,4);
            config.scoreBar.maxWidth = Parser.parseNumber(config.scoreBar.maxWidth,config.width);
         }
         if(!config.sortOrder)
         {
            config.sortOrder = [];
         }
         if(!config.displayData)
         {
            config.displayData = ["showBuffs"];
         }
         else if(config.displayData.indexOf("showBuffs") == -1)
         {
            config.displayData.push("showBuffs");
         }
         if(!config.customGroups)
         {
            config.customGroups = {};
         }
         else
         {
            for(group in config.customGroups)
            {
               for(item in config.customGroups[group])
               {
                  config.customGroups[group][item] = config.customGroups[group][item].toLowerCase();
               }
            }
         }
         if(!config.customColors)
         {
            config.customColors = {};
            config.customColors.warning = 16777011;
            config.customColors.expired = 16724855;
            config.customColors.xpBar = 39168;
            config.customColors.durationBar = 39168;
            config.customColors.durationBarWarning = 10027161;
         }
         config.customColors.xpBar = config.xpBar.barColor != null ? config.xpBar.barColor : config.customColors.xpBar;
         config.customColors.showXPBar = config.xpBar.textColor != null ? config.xpBar.textColor : config.customColors.showXPBar;
         config.customColors.petXpBar = config.petXpBar.barColor != null ? config.petXpBar.barColor : config.customColors.petXpBar;
         config.customColors.showPetXPBar = config.petXpBar.textColor != null ? config.petXpBar.textColor : config.customColors.showPetXPBar;
         config.customColors.scoreBar = config.scoreBar.barColor != null ? config.scoreBar.barColor : config.customColors.scoreBar;
         config.customColors.showScoreBar = config.scoreBar.textColor != null ? config.scoreBar.textColor : config.customColors.showScoreBar;
         config.customColors.durationBar = config.durationBar.color != null ? config.durationBar.color : config.customColors.durationBar;
         config.customColors.durationBarWarning = config.durationBar.warningColor != null ? config.durationBar.warningColor : config.customColors.durationBarWarning;
         for(color in config.customColors)
         {
            config.customColors[color] = Parser.parseNumber(config.customColors[color],config.textColor);
         }
         if(!config.customEffectColors)
         {
            config.customEffectColors = {};
            config.customEffectColors.__KEYS__ = [];
         }
         else
         {
            keys = [];
            for(color in config.customEffectColors)
            {
               config.customEffectColors[color] = Parser.parseNumber(config.customEffectColors[color],config.textColor);
               keys.push(color);
            }
            config.customEffectColors.__KEYS__ = keys;
         }
         if(!config.customChecklistColors)
         {
            config.customChecklistColors = {};
         }
         else
         {
            for(color in config.customChecklistColors)
            {
               config.customChecklistColors[color] = Parser.parseNumber(config.customChecklistColors[color],config.customColors.showChecklist || config.textColor);
            }
         }
         if(!config.customSubEffectColors)
         {
            config.customSubEffectColors = {};
         }
         else
         {
            for(color in config.customSubEffectColors)
            {
               config.customSubEffectColors[color] = Parser.parseNumber(config.customSubEffectColors[color],config.textColor);
            }
         }
         if(!config.hideTypes)
         {
            config.hideTypes = [];
         }
         else
         {
            for(i in config.hideTypes)
            {
               config.hideTypes[i] = config.hideTypes[i].toLowerCase().replace("icon","");
            }
         }
         if(!config.showTypes)
         {
            config.showTypes = [];
         }
         else
         {
            for(i in config.showTypes)
            {
               config.showTypes[i] = config.showTypes[i].toLowerCase().replace("icon","");
            }
         }
         config.hideEffectsState = getState(config.hideEffectsState);
         if(!config.hideEffects)
         {
            config.hideEffects = [];
         }
         else
         {
            for(i in config.hideEffects)
            {
               config.hideEffects[i] = config.hideEffects[i].toLowerCase();
            }
         }
         if(!config.shownSubEffects)
         {
            config.shownSubEffects = [];
         }
         else
         {
            for(i in config.shownSubEffects)
            {
               config.shownSubEffects[i] = config.shownSubEffects[i].toLowerCase();
            }
         }
         if(!config.hideSubEffects)
         {
            config.hideSubEffects = [];
         }
         else
         {
            for(i in config.hideSubEffects)
            {
               config.hideSubEffects[i] = config.hideSubEffects[i].toLowerCase();
            }
         }
         if(!config.hideSubEffectsFor)
         {
            config.hideSubEffectsFor = [];
         }
         else
         {
            for(i in config.hideSubEffectsFor)
            {
               config.hideSubEffectsFor[i] = config.hideSubEffectsFor[i].toLowerCase();
            }
         }
         if(!config.debuffs)
         {
            config.debuffs = [];
         }
         else
         {
            for(i in config.debuffs)
            {
               config.debuffs[i] = config.debuffs[i].toLowerCase();
            }
         }
         if(!config.checklistCompareMode)
         {
            config.checklistCompareMode = 2;
         }
         else if(config.checklistCompareMode.toLowerCase() == "starts")
         {
            config.checklistCompareMode = 0;
         }
         else if(config.checklistCompareMode.toLowerCase() == "exact")
         {
            config.checklistCompareMode = 1;
         }
         else
         {
            config.checklistCompareMode = 2;
         }
         if(!config.checklist)
         {
            config.checklist = [];
            config.checklistDisplay = {};
         }
         else
         {
            config.checklistDisplay = {};
            for(i in config.checklist)
            {
               checklistItem = config.checklist[i];
               if(checklistItem is String)
               {
                  config.checklist[i] = [].concat(checklistItem.toLowerCase());
                  config.checklistDisplay[config.checklist[i][0]] = checklistItem;
               }
               else if(checklistItem is Array && checklistItem.length > 0)
               {
                  checklistItem = checklistItem[0];
                  for(j in config.checklist[i])
                  {
                     config.checklist[i][j] = config.checklist[i][j].toLowerCase();
                  }
                  config.checklistDisplay[config.checklist[i][0]] = checklistItem;
               }
               else
               {
                  config.checklist[i] = [];
               }
            }
         }
         if(!config.iconsWidget)
         {
            config.iconsWidget = {"enabled":false};
         }
         else if(config.iconsWidget.enabled)
         {
            config.iconsWidget.x = Parser.parseNumber(config.iconsWidget.x,0);
            config.iconsWidget.y = Parser.parseNumber(config.iconsWidget.y,0);
            config.iconsWidget.scale = Parser.parseNumber(config.iconsWidget.scale,0.9);
            config.iconsWidget.offsetX = Parser.parseNumber(config.iconsWidget.offsetX,0);
            config.iconsWidget.offsetY = Parser.parseNumber(config.iconsWidget.offsetY,35);
            config.iconsWidget.splitInColumnsRows = Parser.parseNumber(config.iconsWidget.splitInColumnsRows,20);
            config.iconsWidget.offsetColRowX = Parser.parseNumber(config.iconsWidget.offsetColRowX,250);
            config.iconsWidget.offsetColRowY = Parser.parseNumber(config.iconsWidget.offsetColRowY,0);
            config.iconsWidget.text = config.iconsWidget.text || {
               "x":20,
               "y":-5,
               "size":18,
               "align":"left",
               "font":"$MAIN_Font_Bold",
               "maxLength":64
            };
            config.iconsWidget.text.x = Parser.parseNumber(config.iconsWidget.text.x,20);
            config.iconsWidget.text.y = Parser.parseNumber(config.iconsWidget.text.y,-5);
            config.iconsWidget.text.size = Parser.parseNumber(config.iconsWidget.text.size,18);
            config.iconsWidget.text.align = Boolean(config.iconsWidget.text.align) ? config.iconsWidget.text.align.toLowerCase() : "left";
            config.iconsWidget.text.font = Boolean(config.iconsWidget.text.font) ? config.iconsWidget.text.font : "$MAIN_Font_Bold";
            config.iconsWidget.text.maxLength = Math.max(0,Parser.parseNumber(config.iconsWidget.text.maxLength,64));
            config.iconsWidget.duration = config.iconsWidget.duration || {
               "x":20,
               "y":12,
               "size":15,
               "align":"left",
               "font":"$MAIN_Font_Bold"
            };
            config.iconsWidget.duration.x = Parser.parseNumber(config.iconsWidget.duration.x,20);
            config.iconsWidget.duration.y = Parser.parseNumber(config.iconsWidget.duration.y,12);
            config.iconsWidget.duration.size = Parser.parseNumber(config.iconsWidget.duration.size,15);
            config.iconsWidget.duration.align = Boolean(config.iconsWidget.duration.align) ? config.iconsWidget.duration.align.toLowerCase() : "left";
            config.iconsWidget.duration.font = Boolean(config.iconsWidget.duration.font) ? config.iconsWidget.duration.font : "$MAIN_Font";
            config.iconsWidget.itemCount = config.iconsWidget.itemCount || {
               "x":100,
               "y":13,
               "size":15,
               "align":"left",
               "font":"$MAIN_Font_Bold"
            };
            config.iconsWidget.itemCount.x = Parser.parseNumber(config.iconsWidget.itemCount.x,100);
            config.iconsWidget.itemCount.y = Parser.parseNumber(config.iconsWidget.itemCount.y,13);
            config.iconsWidget.itemCount.size = Parser.parseNumber(config.iconsWidget.itemCount.size,15);
            config.iconsWidget.itemCount.align = Boolean(config.iconsWidget.itemCount.align) ? config.iconsWidget.itemCount.align.toLowerCase() : "right";
            config.iconsWidget.itemCount.font = Boolean(config.iconsWidget.itemCount.font) ? config.iconsWidget.itemCount.font : "$MAIN_Font";
            config.iconsWidget.itemCount.lowCount = Parser.parseNumber(config.iconsWidget.itemCount.lowCount,3);
            config.iconsWidget.itemCount.lowCountColor = Parser.parseNumber(config.iconsWidget.itemCount.lowCountColor,config.textColor);
            config.iconsWidget.itemCount.noItemsColor = Parser.parseNumber(config.iconsWidget.itemCount.noItemsColor,config.textColor);
            config.iconsWidget.itemCount.countChems = config.iconsWidget.itemCount.countChems || [];
            config.iconsWidget.itemCount.countChems = config.iconsWidget.itemCount.countChems.filter(function(chem:*):Boolean
            {
               return chem is String && Boolean(chem.length);
            }).map(function(chem:*):String
            {
               return chem.toLowerCase();
            });
            config.iconsWidget.itemCount.mapCountableEffectNames = config.iconsWidget.itemCount.mapCountableEffectNames || {};
            config.iconsWidget.customIcons = config.iconsWidget.customIcons || {};
            keys = [];
            for(icon in config.iconsWidget.customIcons)
            {
               for(effect in config.iconsWidget.customIcons[icon])
               {
                  config.iconsWidget.customIcons[icon][effect] = config.iconsWidget.customIcons[icon][effect].toLowerCase();
               }
               keys.push(icon);
            }
            config.iconsWidget.customIcons.__KEYS__ = keys;
         }
         config.HUDModesState = getState(config.HUDModesState);
         if(!config.HUDModes)
         {
            config.HUDModes = [];
         }
         config.HUDModesMap = new Dictionary();
         for each(mode in config.HUDModes)
         {
            config.HUDModesMap[mode] = true;
         }
         _config = config;
         return _config;
      }
      
      private static function getState(data:Object) : String
      {
         if(!data)
         {
            return STATE_HIDDEN;
         }
         if(data.toLowerCase() == STATE_SHOWN)
         {
            return STATE_SHOWN;
         }
         return STATE_HIDDEN;
      }
   }
}

