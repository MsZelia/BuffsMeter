package
{
   import Shared.*;
   import Shared.AS3.*;
   import Shared.AS3.Data.*;
   import Shared.AS3.Events.*;
   import com.adobe.serialization.json.*;
   import com.brokenfunction.json.JsonDecoderAsync;
   import fl.motion.*;
   import flash.display.*;
   import flash.events.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import mx.utils.Base64Decoder;
   import scaleform.gfx.*;
   import utils.*;
   
   public class BuffsMeter extends MovieClip
   {
      
      public static const MOD_NAME:String = "BuffsMeter";
      
      public static const MOD_VERSION:String = "2.1.0";
      
      public static const FULL_MOD_NAME:String = MOD_NAME + " " + MOD_VERSION;
      
      public static const CONFIG_FILE:String = "../BuffsMeter.json";
      
      public static const EFFECTS_FILE:String = "../BuffData.ini";
      
      public static const CONFIG_RELOAD_TIME:uint = 9950;
      
      public static const BUFFS_RELOAD_TIME:uint = 4950;
      
      public static const EFFECT_WORN_OFF_LOCALIZED:Array = [" has worn off"," ne fait plus effet"," se ha agotado"," se agotó"," wirkt nicht mehr"," - Effetto esaurito"," - efekty wygasły"," passou."," больше не действует","の効果が切れました"," 효과가 사라졌습니다.","的效力耗尽了。","的效力耗盡了。"];
      
      public static const EFFECT_NERD_RAGE_LOCALIZED:Array = ["Nerd Rage","Rage de nerd","Rabia de los sabiondos","Rabia nerd","Nerdwut","Furia nerd","Szał kujona","Fúria Nerd","Бешенство ботаника","범생이의 역습","忍无可忍","忍無可忍"];
      
      public static const EFFECT_TEAM_BONUS_LOCALIZED:Array = ["team bonus","bonus d\'équipe","bonificación de equipo","teambonus","bonus squadra",["premia","drużyny"],"bônus de equipe",["Бонус","команды"],"チームボーナス","팀 보너스","队伍加成","隊伍加成"];
      
      public static const ABBREVIATION_HOUR_LOCALIZED:Array = ["hr","h","H","St.","ч","시간"];
      
      public static const ABBREVIATION_MINUTE_LOCALIZED:Array = ["Min.","m","M","м","분","分鐘","分"];
      
      private static const DATA_SEPARATOR:String = "separator";
      
      private static const DATA_EMPTY_SPACE:String = "emptyspace";
      
      private static const DATA_TEXT:String = "text";
      
      private static const DATA_GROUP:String = "group";
      
      private static const DATA_DEBUFF:String = "debuffs";
      
      private static const DATA_EXPIRED:String = "expired";
      
      private static const DATA_WARNING:String = "warning";
      
      private static const SORT_BY_CUSTOM:String = "custom";
      
      private static const SORT_BY_PROPERTY:String = "property";
      
      private static const SORT_BY_DURATION_REMAINING:String = "durationRemaining";
      
      private static const STRING_TEXT:String = "{text}";
      
      private static const STRING_TYPE:String = "{type}";
      
      private static const STRING_DURATION:String = "{duration}";
      
      private static const STRING_DURATION_FULL:String = "{durationFull}";
      
      private static const STRING_DURATION_IN_SECONDS:String = "{durationInSeconds}";
      
      private static const STRING_DURATION_IN_MINUTES:String = "{durationInMinutes}";
      
      private static const STRING_TIME:String = "{time}";
      
      private static const STRING_TIME_IN_SECONDS:String = "{timeInSeconds}";
      
      private static const STRING_TIME_IN_MINUTES:String = "{timeInMinutes}";
      
      private static const STRING_DAYS:String = "{d}";
      
      private static const STRING_HOURS:String = "{h}";
      
      private static const STRING_MINUTES:String = "{m}";
      
      private static const STRING_SECONDS:String = "{s}";
      
      private static const STRING_PROGRESS:String = "{progress}";
      
      private static const STRING_LAST_CHANGE_VALUE:String = "{lastChangeValue}";
      
      private static const STRING_CURRENT_VALUE:String = "{currentValue}";
      
      private static const STRING_THRESHOLD_VALUE:String = "{thresholdValue}";
      
      private static const STRING_CURRENT_LEVEL:String = "{currentLevel}";
      
      private static const STRING_CURRENT_RANK:String = "{currentRank}";
      
      private static const STRING_CURRENT_BOOST:String = "{currentBoost}";
      
      private static const FORMAT_EXPIRED_BUFF:String = "expiredBuff";
      
      private static const STRING_XP:String = "{xp}";
      
      private static const STRING_XP_BANK:String = "{xpBank}";
      
      private static const STRING_HUDMODE:String = "{HUDMode}";
      
      private static const STRING_SUBEFFECTS:String = "{subEffects}";
      
      private static const FORMAT_SUBEFFECT:String = "subEffect";
      
      private static const FORMAT_CHECKLIST:String = "checklist";
      
      private static const MAX_EXPIRED_BUFFS:int = 9;
      
      private static const MAIN_MENU:String = "MainMenu";
      
      private static const SOCIAL_MENU:String = "SocialMenu";
      
      private static const LOADING:String = "Loading";
      
      private static const BUFF_MSG_SYNC:String = "syncPipBuffData:";
      
      private static const HUDTOOLS_MENU_TOGGLE_CHECKLIST:String = MOD_NAME + "_TOGGLE_CHECKLIST";
      
      private static const HUDTOOLS_MENU_TOGGLE_VISIBILITY:String = MOD_NAME + "_TOGGLE_VISIBILITY";
      
      private static const HUDTOOLS_MENU_HIDE:String = MOD_NAME + "_HIDE";
      
      private static const HUDTOOLS_MENU_RELOAD_CONFIG:String = MOD_NAME + "_RELOAD_CONFIG";
      
      private static const TYPE_ICONS:* = {
         "adrenaline":"adrenaline",
         "alcohol":"alcohol",
         "ammo":"ammo",
         "armor":"armor",
         "book":"book",
         "candybucket":"candy",
         "healingfromitem":"candy",
         "chems":"chem",
         "clothes":"clothes",
         "disease":"disease",
         "encumbered":"encumbered",
         "feral":"feral",
         "food":"food",
         "helmet":"helmet",
         "hunger":"hunger",
         "mutation":"mutation",
         "perk":"perk",
         "petbuff":"petbuff",
         "petcatbuff1":"petcat",
         "petdcbuff1":"petdeathclaw",
         "petdogbuff1":"petdog",
         "petprowess1":"petprowess",
         "petradhogbuff1":"petradhog",
         "petrested":"petrested",
         "radiation":"radiation",
         "repairkit":"repair",
         "sleep":"sleep",
         "drinksoda":"soda",
         "stealthboy":"stealth",
         "stimpak":"stimpak",
         "surgerykit":"surgerykit",
         "drinktea":"tea",
         "thirst":"thirst",
         "thrist":"thirst",
         "drinkgeneric":"drink"
      };
      
      private static const COUNTABLE_EFFECT_TYPES:* = {
         "alcohol":true,
         "food":true,
         "drinkgeneric":true,
         "drinktea":true
      };
      
      private static const ICON_UNKNOWN:String = "unknown";
      
      private var _lastUpdateTime:Number = 0;
      
      private var _lastUpdateTimeDelta:Number = 0;
      
      private var _lastConfigUpdateTime:Number = 0;
      
      private var _lastProcessEffectsTime:Number = 0;
      
      private var _lastXPChange:Number = 0;
      
      private var _isProcessEffects:Boolean = false;
      
      private var topLevel:* = null;
      
      private var HPMeter:* = null;
      
      private var XPMeter:* = null;
      
      private var HUDModeData:*;
      
      private var PublicTeamsData:*;
      
      private var PartyMenuList:*;
      
      private var AccountInfoData:*;
      
      private var CharacterInfoData:*;
      
      private var HUDMessageProvider:*;
      
      private var SeasonWidgetData:*;
      
      private var UniversalRewardData:*;
      
      private var PetMarkers:*;
      
      private var dummy_tf:TextField;
      
      private var textFormat:TextFormat;
      
      private var displayTimer:Timer;
      
      private var configTimer:Timer;
      
      private var buffsTimer:Timer;
      
      private var lastConfig:String;
      
      private var yOffset:Number = 0;
      
      public var BuffData:Object;
      
      private var lastBuffData:String = null;
      
      private var lastBuffMsgData:String = null;
      
      private var expiredBuffs:Vector.<Object> = new Vector.<Object>();
      
      private var lastRenderTime:Number = 0;
      
      private var effects_tf:Array = [];
      
      private var effects_index:int = 0;
      
      private var separators:Array = [];
      
      private var _effects:Array;
      
      private var isSortReversed:Boolean = false;
      
      private var isHudMenu:Boolean = false;
      
      private var isInMainMenu:Boolean = true;
      
      private var isSocialMenuShown:Boolean = false;
      
      private var toggleVisibility:Boolean = false;
      
      private var checklistVisibility:Boolean = true;
      
      private var forceHide:Boolean = false;
      
      private var isLoading:Boolean = false;
      
      private var lastLoadingTimeStart:Number = 0;
      
      private var lastLoadingTimeEnd:Number = 0;
      
      private var loadingTimeComp:Number = 0;
      
      private var loadingCheckTimer:Timer;
      
      private var hudTools:SharedHUDTools;
      
      private var isKeyDownDetected:Object = new Dictionary();
      
      private var temporaryEffects:Object = new Dictionary();
      
      private var petData:Object = {
         "level":0,
         "currentXP":0,
         "nextLevelXP":1,
         "progress":0
      };
      
      private var requiredLevelUpPetXPMap:* = null;
      
      private var EffectIconsHolder:MovieClip = new MovieClip();
      
      private var EffectIcons:Array = new Array();
      
      private var itemCounts:* = new Dictionary();
      
      private var equippedPerks:* = new Dictionary();
      
      private var durationsCache:* = new Dictionary();
      
      private var iconsCache:* = new Dictionary();
      
      private var effectColorsCache:* = new Dictionary();
      
      public function BuffsMeter()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler,false,0,true);
         this.HUDMessageProvider = BSUIDataManager.GetDataFromClient("HUDMessageProvider");
         this.HUDModeData = BSUIDataManager.GetDataFromClient("HUDModeData");
         this.CharacterInfoData = BSUIDataManager.GetDataFromClient("CharacterInfoData");
         this.AccountInfoData = BSUIDataManager.GetDataFromClient("AccountInfoData");
         this.PublicTeamsData = BSUIDataManager.GetDataFromClient("PublicTeamsData");
         this.PartyMenuList = BSUIDataManager.GetDataFromClient("PartyMenuList");
         this.SeasonWidgetData = BSUIDataManager.GetDataFromClient("SeasonWidgetData");
         this.UniversalRewardData = BSUIDataManager.GetDataFromClient("UniversalRewardData");
         this.PetMarkers = BSUIDataManager.GetDataFromClient("PetMarkers");
         this.buffsTimer = new Timer(BUFFS_RELOAD_TIME);
         this.buffsTimer.addEventListener(TimerEvent.TIMER,this.loadEffects,false,0,true);
         this.buffsTimer.start();
      }
      
      public static function toString(data:Object) : String
      {
         return new JSONEncoder(data).getString();
      }
      
      public static function ShowHUDMessage(message:String) : void
      {
         GlobalFunc.ShowHUDMessage("[" + FULL_MOD_NAME + "] " + message);
      }
      
      public static function indexOfCaseSensitiveStringStarts(arr:Array, searchingFor:String, fromIndex:uint = 0) : int
      {
         var len:uint = arr.length;
         var index:uint = fromIndex;
         while(index < len)
         {
            if(searchingFor.indexOf(arr[index]) == 0)
            {
               return index;
            }
            index++;
         }
         return -1;
      }
      
      public static function indexOfCaseSensitiveString(arr:Array, searchingFor:String, fromIndex:uint = 0) : int
      {
         var len:uint = arr.length;
         var index:uint = fromIndex;
         while(index < len)
         {
            if(searchingFor.indexOf(arr[index]) != -1)
            {
               return index;
            }
            index++;
         }
         return -1;
      }
      
      public function ShowOverlayMessage(message:String) : void
      {
         if(this.topLevel && this.topLevel.displayMessage)
         {
            this.topLevel.displayMessage("[" + FULL_MOD_NAME + "] " + message);
         }
      }
      
      public function onReceiveMessage(sender:String, msg:String) : void
      {
         var syncLen:int;
         try
         {
            if(false)
            {
               ShowHUDMessage("Received message from " + sender + ": len " + msg.length);
            }
            if(sender == "BuffsMeter_Pipboy")
            {
               syncLen = BUFF_MSG_SYNC.length;
               if(msg.substr(0,syncLen) == BUFF_MSG_SYNC)
               {
                  msg = msg.substr(syncLen);
                  parseSyncMessage(msg);
               }
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function addedToStageHandler(event:Event) : *
      {
         this.updateVisibility();
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler,false,0,true);
         this.topLevel = stage.getChildAt(0);
         if(Boolean(this.topLevel))
         {
            addChild(this.EffectIconsHolder);
            if(getQualifiedClassName(this.topLevel) == "HUDMenu")
            {
               this.isHudMenu = true;
               this.isInMainMenu = false;
               if(this.topLevel.LeftMeters_mc != null && this.topLevel.LeftMeters_mc.HPMeter_mc != null)
               {
                  this.HPMeter = this.topLevel.LeftMeters_mc.HPMeter_mc;
               }
               if(this.topLevel.HUDNotificationsGroup_mc != null && this.topLevel.HUDNotificationsGroup_mc.XPMeter_mc != null)
               {
                  this.XPMeter = this.topLevel.HUDNotificationsGroup_mc.XPMeter_mc;
               }
               this.initLoadingCompCheck();
               this.hudTools = new SharedHUDTools(MOD_NAME);
               this.hudTools.RegisterMenu(this.onBuildMenu,this.onSelectMenu);
               this.hudTools.Register(this.onReceiveMessage);
               BSUIDataManager.Subscribe("HUDModeData",this.updateVisibility);
               BSUIDataManager.Subscribe("SocialMenuData",this.updateIsSocialMenu);
               BSUIDataManager.Subscribe("PlayerInventoryData",this.updateItemCounts);
               BSUIDataManager.Subscribe("PerksUIData",this.updatePerks);
               this.initConfigTimer();
               this.loadConfig();
            }
            else if(this.topLevel.numChildren > 0)
            {
               if(getQualifiedClassName(this.topLevel.getChildAt(0)) == "OverlayMenu")
               {
                  this.topLevel = this.topLevel.getChildAt(0);
                  this.isHudMenu = false;
                  this.isInMainMenu = true;
                  BSUIDataManager.Subscribe("MenuStackData",this.updateIsMainMenu);
                  BSUIDataManager.Subscribe("HUDModeData",this.onHUDModeUpdate);
                  BSUIDataManager.Subscribe("HUDModeData",this.updateVisibility);
                  BSUIDataManager.Subscribe("SocialMenuData",this.updateIsSocialMenu);
                  BSUIDataManager.Subscribe("PerksUIData",this.updatePerks);
                  stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler,false,0,true);
                  stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUpHandler,false,0,true);
                  this.initConfigTimer();
                  this.loadConfig();
               }
            }
            trace(MOD_NAME + " added to stage: " + getQualifiedClassName(this.topLevel));
         }
         else
         {
            trace(MOD_NAME + " not added to stage: " + getQualifiedClassName(this.topLevel));
            ShowHUDMessage("Not added to stage: " + getQualifiedClassName(this.topLevel));
         }
      }
      
      public function removedFromStageHandler(event:Event) : *
      {
         BSUIDataManager.Unsubscribe("MenuStackData",this.updateIsMainMenu);
         BSUIDataManager.Unsubscribe("HUDModeData",this.onHUDModeUpdate);
         BSUIDataManager.Unsubscribe("HUDModeData",this.updateVisibility);
         BSUIDataManager.Unsubscribe("SocialMenuData",this.updateIsSocialMenu);
         BSUIDataManager.Unsubscribe("PlayerInventoryData",this.updateItemCounts);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler);
         if(stage)
         {
            stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
            stage.removeEventListener(KeyboardEvent.KEY_UP,this.keyUpHandler);
         }
         if(this.configTimer)
         {
            this.configTimer.removeEventListener(TimerEvent.TIMER,this.loadConfig);
         }
         if(this.displayTimer)
         {
            this.displayTimer.removeEventListener(TimerEvent.TIMER,display);
         }
         if(this.buffsTimer)
         {
            this.buffsTimer.removeEventListener(TimerEvent.TIMER,this.loadEffects);
         }
         if(this.hudTools && this.hudTools.Shutdown)
         {
            this.hudTools.Shutdown();
         }
      }
      
      public function initConfigTimer() : void
      {
         this.configTimer = new Timer(CONFIG_RELOAD_TIME);
         this.configTimer.addEventListener(TimerEvent.TIMER,this.loadConfig,false,0,true);
         this.configTimer.start();
      }
      
      public function onBuildMenu(parentItem:String = null) : *
      {
         try
         {
            if(parentItem == MOD_NAME)
            {
               if(config && config.disableRealTimeEdit)
               {
                  this.hudTools.AddMenuItem(HUDTOOLS_MENU_RELOAD_CONFIG,"Reload Config",true,false,250);
               }
               this.hudTools.AddMenuItem(HUDTOOLS_MENU_TOGGLE_CHECKLIST,"Toggle Checklist",true,false,250);
               this.hudTools.AddMenuItem(HUDTOOLS_MENU_TOGGLE_VISIBILITY,"Toggle Visible",true,false,250);
               this.hudTools.AddMenuItem(HUDTOOLS_MENU_HIDE,"Force Hide",true,false,250);
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function onSelectMenu(selectItem:String) : *
      {
         var effects:String;
         try
         {
            if(selectItem == HUDTOOLS_MENU_TOGGLE_CHECKLIST)
            {
               this.checklistVisibility = !this.checklistVisibility;
            }
            else if(selectItem == HUDTOOLS_MENU_TOGGLE_VISIBILITY)
            {
               this.toggleVisibility = !this.toggleVisibility;
               this.updateVisibility();
            }
            else if(selectItem == HUDTOOLS_MENU_HIDE)
            {
               this.forceHide = !this.forceHide;
               this.updateVisibility();
            }
            else if(selectItem == HUDTOOLS_MENU_RELOAD_CONFIG)
            {
               config.disableRealTimeEdit = false;
               this.loadConfig();
            }
         }
         catch(e:Error)
         {
            ShowHUDMessage("onSelectMenu error: " + e);
         }
      }
      
      public function keyDownHandler(event:Event) : void
      {
         try
         {
            this.isKeyDownDetected[event.keyCode] = true;
            if(!config || !effects_tf)
            {
               return;
            }
            if(config.debugKeys)
            {
               displayMessage("keyDown: " + event.keyCode + " - " + Buttons.getButtonKey(event.keyCode));
            }
            this.handleKey(event);
         }
         catch(e:Error)
         {
            displayMessage("Error keyDownHandler: " + e);
         }
      }
      
      public function keyUpHandler(event:Event) : void
      {
         try
         {
            if(config)
            {
               if(!config || !effects_tf)
               {
                  return;
               }
               if(config.debugKeys)
               {
                  displayMessage("keyUp (kd:" + Boolean(this.isKeyDownDetected[event.keyCode]) + "): " + event.keyCode + " - " + Buttons.getButtonKey(event.keyCode));
               }
               if(!this.isKeyDownDetected[event.keyCode])
               {
                  this.handleKey(event);
               }
            }
         }
         catch(e:Error)
         {
            displayMessage("Error keyUpHandler: " + e);
         }
      }
      
      private function handleKey(event:Event) : void
      {
         if(event.keyCode == config.toggleVisibilityHotkey)
         {
            this.toggleVisibility = !this.toggleVisibility;
            this.updateVisibility();
         }
         if(event.keyCode == config.toggleChecklistHotkey)
         {
            this.checklistVisibility = !this.checklistVisibility;
         }
         if(event.keyCode == config.forceHideHotkey)
         {
            this.forceHide = !this.forceHide;
            this.updateVisibility();
         }
      }
      
      private function updateIsMainMenu(event:FromClientDataEvent) : void
      {
         try
         {
            this.isInMainMenu = Boolean(event) && Boolean(event.data) && Boolean(event.data.menuStackA) && Boolean(event.data.menuStackA.some(function(x:*):*
            {
               return x.menuName == MAIN_MENU;
            }));
         }
         catch(e:Error)
         {
            ShowOverlayMessage("updateIsMainMenu error: " + e);
         }
      }
      
      private function updateIsSocialMenu(event:FromClientDataEvent) : void
      {
         try
         {
            this.isSocialMenuShown = Boolean(event) && Boolean(event.data) && Boolean(event.data.showMenu);
            this.updateVisibility();
         }
         catch(e:Error)
         {
         }
      }
      
      private function updateItemCounts(event:FromClientDataEvent) : void
      {
         var newItemCounts:*;
         var item:*;
         try
         {
            if(event.data != null && event.data.InventoryList != null)
            {
               newItemCounts = new Dictionary();
               for each(item in event.data.InventoryList)
               {
                  if(item.filterFlag & 0x60)
                  {
                     newItemCounts[item.text.replace(/\s*¢$/,"")] = item.count;
                  }
               }
               this.itemCounts = newItemCounts;
            }
         }
         catch(e:Error)
         {
            ShowHUDMessage("updateItemCounts error: " + e);
         }
      }
      
      private function updatePerks(event:FromClientDataEvent) : void
      {
         var newPerks:*;
         var perk:*;
         try
         {
            if(event.data != null && event.data.perkCardDataA != null)
            {
               newPerks = new Dictionary();
               for each(perk in event.data.perkCardDataA)
               {
                  newPerks[perk.text] = true;
               }
               this.equippedPerks = newPerks;
            }
         }
         catch(e:Error)
         {
            ShowHUDMessage("updatePerks error: " + e);
         }
      }
      
      private function onHUDModeUpdate(event:*) : void
      {
         if(event == null || event.data == null)
         {
            return;
         }
         var prevLoading:Boolean = this.isLoading;
         this.isLoading = event.data.hudMode == LOADING;
         if(this.isLoading)
         {
            if(!prevLoading)
            {
               this.lastLoadingTimeStart = getTimer();
            }
         }
         else if(prevLoading)
         {
            this.lastLoadingTimeEnd = getTimer();
            if(this._lastProcessEffectsTime > this.lastLoadingTimeStart)
            {
               this.loadingTimeComp += (this.lastLoadingTimeEnd - this._lastProcessEffectsTime) / 1000;
            }
            else
            {
               this.loadingTimeComp += (this.lastLoadingTimeEnd - this.lastLoadingTimeStart) / 1000;
            }
         }
      }
      
      private function initLoadingCompCheck() : void
      {
         this.loadingCheckTimer = new Timer(20);
         this.loadingCheckTimer.addEventListener(TimerEvent.TIMER,function():void
         {
            onHUDModeUpdate(HUDModeData);
         },false,0,true);
         this.loadingCheckTimer.start();
      }
      
      private function updateVisibility() : void
      {
         try
         {
            this.visible = !this.forceHide && Boolean(this.isValidHUDMode() ^ this.toggleVisibility);
         }
         catch(e:Error)
         {
         }
      }
      
      private function parseSyncMessage(msg:String) : void
      {
         var b64decoder:Base64Decoder = new Base64Decoder();
         b64decoder.decode(msg);
         var ba:ByteArray = b64decoder.toByteArray();
         var messageTextUncompressed:String = ba.readObject();
         messageTextUncompressed = messageTextUncompressed.replace(/\"n\":/g,"\"Name\":").replace(/\"i\":/g,"\"IconLabel\":").replace(/\"y\":/g,"\"IconType\":").replace(/\"t\":/g,"\"TimeRemainingLabel\":").replace(/\"e\":/g,"\"EffectEntriesA\":").replace(/\"l\":/g,"\"Label\":").replace(/\"m\":/g,"\"MagnitudeText\":").replace(/\"s\":/g,"\"isStackedMagnitude\":");
         if(this.lastBuffMsgData != messageTextUncompressed)
         {
            if(config && config.debugSync)
            {
               dispatchEvent(new HUDModError(messageTextUncompressed));
            }
            var jsonData:Object = new JSONDecoder(messageTextUncompressed,true).getValue();
            if(jsonData && jsonData.time && jsonData.activeEffects)
            {
               BuffData = jsonData;
               processEffects();
               refreshIconsConfig();
               isSortReversed = false;
               loadingTimeComp = 0;
               timeSinceLastUpdate = 0;
               lastBuffMsgData = messageTextUncompressed;
            }
         }
      }
      
      public function loadConfig() : void
      {
         var loaderComplete:Function;
         var ioErrorHandler:Function;
         var url:URLRequest = null;
         var loader:URLLoader = null;
         try
         {
            if(config && Boolean(config.disableRealTimeEdit))
            {
               return;
            }
            loaderComplete = function(event:Event):void
            {
               var jsonData:Object;
               var line:uint;
               try
               {
                  if(lastConfig != loader.data)
                  {
                     jsonData = new JSONDecoder(loader.data,false).getValue();
                     BuffsMeterConfig.init(jsonData);
                     initTextField();
                     initTimers();
                     durationsCache = new Dictionary();
                     iconsCache = new Dictionary();
                     effectColorsCache = new Dictionary();
                     _lastConfigUpdateTime = getTimer();
                     checklistVisibility = !config.checklistHiddenByDefault;
                     refreshIconsConfig();
                     if(BuffData && BuffData.activeEffects && (config.prioritizeHUDToolsSyncOverSFE || !config.prioritizexScalSyncOverFile))
                     {
                        processEffects();
                     }
                     lastConfig = loader.data;
                  }
               }
               catch(e:JSONParseError)
               {
                  line = e.text.substr(0,e.location).match(/\n/g).length + 1;
                  ShowHUDMessage("Error parsing config: " + e.message + " in line " + line);
               }
               catch(e:Error)
               {
                  ShowHUDMessage("Error parsing config: " + e);
               }
            };
            ioErrorHandler = function(e:IOErrorEvent):void
            {
               ShowHUDMessage("Error loading config: " + e.text);
            };
            url = new URLRequest(CONFIG_FILE);
            loader = new URLLoader();
            loader.load(url);
            loader.addEventListener(Event.COMPLETE,loaderComplete,false,0,true);
            loader.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler,false,0,true);
         }
         catch(e:Error)
         {
            ShowHUDMessage("Error loading config: " + e);
         }
      }
      
      public function loadEffects() : void
      {
         var loaderComplete:Function;
         var pipboyEffects:String;
         var decoder:JsonDecoderAsync;
         var url:URLRequest = null;
         var loader:URLLoader = null;
         try
         {
            if(!config || config.prioritizeHUDToolsSyncOverSFE)
            {
               return;
            }
            if(config.prioritizexScalSyncOverFile && isSFEDefined())
            {
               pipboyEffects = this.topLevel.__SFCodeObj.call("xsGetPipboySTATSEffects");
               decoder = new JsonDecoderAsync(pipboyEffects,false);
               if(!decoder.process())
               {
                  ShowHUDMessage("JSONDecoder error: " + decoder.result);
                  return;
               }
               processPipboyEffects(decoder.result);
               refreshIconsConfig();
               isSortReversed = false;
               loadingTimeComp = 0;
               timeSinceLastUpdate = 0;
               return;
            }
            loaderComplete = function(event:Event):void
            {
               var jsonData:Object;
               var decoder:JsonDecoderAsync;
               try
               {
                  if(lastBuffData != loader.data)
                  {
                     decoder = new JsonDecoderAsync(loader.data,false);
                     if(!decoder.process())
                     {
                        ShowHUDMessage("JSONDecoderAsync error: " + decoder.result);
                        return;
                     }
                     jsonData = decoder.result;
                     if(jsonData && jsonData.time && jsonData.activeEffects)
                     {
                        if(lastBuffData == null && jsonData.time + 15000 < new Date().time)
                        {
                           return;
                        }
                        BuffData = jsonData;
                        processEffects();
                        refreshIconsConfig();
                        isSortReversed = false;
                        loadingTimeComp = 0;
                        timeSinceLastUpdate = 0;
                        lastBuffData = loader.data;
                     }
                  }
               }
               catch(e:Error)
               {
                  ShowHUDMessage("Error loading buffs from file: " + e);
               }
            };
            url = new URLRequest(EFFECTS_FILE);
            loader = new URLLoader();
            loader.load(url);
            loader.addEventListener(Event.COMPLETE,loaderComplete,false,0,true);
         }
         catch(e:Error)
         {
            ShowHUDMessage("Error loading effects: " + e);
         }
      }
      
      private function initTextField() : void
      {
         this.dummy_tf = new TextField();
         this.formatMessage();
      }
      
      private function initTimers() : void
      {
         if(this.displayTimer)
         {
            displayTimer.removeEventListener(TimerEvent.TIMER,display);
         }
         this.displayTimer = new Timer(config.refresh);
         this.displayTimer.addEventListener(TimerEvent.TIMER,display,false,0,true);
         this.displayTimer.start();
      }
      
      public function get isReloadable() : Boolean
      {
         return true;
      }
      
      public function get config() : Object
      {
         return BuffsMeterConfig.get();
      }
      
      public function get elapsedTime() : Number
      {
         return getTimer() / 1000;
      }
      
      public function get timeSinceLastUpdate() : Number
      {
         return (getTimer() - this._lastUpdateTime + this._lastUpdateTimeDelta) / 1000;
      }
      
      public function set timeSinceLastUpdate(value:Number) : void
      {
         this._lastUpdateTime = getTimer();
         this._lastUpdateTimeDelta = this.BuffData && this.BuffData.time != null ? new Date().time - this.BuffData.time : 0;
      }
      
      public function get timeSinceLastConfigUpdate() : Number
      {
         return (getTimer() - this._lastConfigUpdateTime) / 1000;
      }
      
      public function addExpiredBuff(text:String) : void
      {
         this.expiredBuffs = this.expiredBuffs.filter(function(expired:Object):Boolean
         {
            return expired.text != text;
         });
         if(this.expiredBuffs.length > MAX_EXPIRED_BUFFS)
         {
            this.expiredBuffs.splice(0,this.expiredBuffs.length - MAX_EXPIRED_BUFFS);
         }
         this.expiredBuffs.push({
            "text":text,
            "time":getTimer()
         });
      }
      
      public function get requiredLevelUpXP() : int
      {
         return Math.min(this.CharacterInfoData.data.level,999) * 160 + 40;
      }
      
      public function formatMessage() : void
      {
         this.dummy_tf.text = MOD_VERSION;
         this.dummy_tf.x = config.x;
         this.dummy_tf.y = config.y;
         this.dummy_tf.width = config.width;
         this.dummy_tf.background = false;
         TextFieldEx.setTextAutoSize(this.dummy_tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
         this.dummy_tf.autoSize = TextFieldAutoSize.LEFT;
         this.dummy_tf.wordWrap = false;
         this.dummy_tf.multiline = true;
         this.dummy_tf.visible = true;
         this.textFormat = new TextFormat(config.textFont,config.textSize,config.textColor);
         this.textFormat.align = config.textAlign;
         this.dummy_tf.defaultTextFormat = this.textFormat;
         this.dummy_tf.setTextFormat(this.textFormat);
         this.dummy_tf.filters = [new DropShadowFilter(2,45,0,1,1,1,1,BitmapFilterQuality.HIGH)];
         this.alpha = config.alpha;
         this.blendMode = config.blendMode;
         resetMessages(true);
      }
      
      public function resetMessages(setFormat:Boolean = false) : void
      {
         this.separators = [];
         this.effects_index = 0;
         this.yOffset = 0;
         this.graphics.clear();
         for each(var effect_tf in effects_tf)
         {
            if(effect_tf != null)
            {
               effect_tf.visible = false;
               if(setFormat)
               {
                  effect_tf.defaultTextFormat = this.textFormat;
                  effect_tf.setTextFormat(this.textFormat);
                  effect_tf.filters = Boolean(config.textShadow) ? this.dummy_tf.filters : [];
                  effect_tf.blendMode = config.textBlendMode;
               }
               else
               {
                  effect_tf.textColor = config.textColor;
               }
            }
         }
      }
      
      public function createTextfield() : TextField
      {
         tf = new TextField();
         tf.multiline = false;
         tf.wordWrap = false;
         tf.defaultTextFormat = this.textFormat;
         TextFieldEx.setTextAutoSize(tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
         tf.setTextFormat(this.textFormat);
         if(config)
         {
            tf.filters = Boolean(config.textShadow) ? this.dummy_tf.filters : [];
            tf.blendMode = config.textBlendMode;
         }
         addChild(tf);
         return tf;
      }
      
      public function applyConfig(tf:TextField) : void
      {
         tf.x = config.x;
         tf.background = false;
         tf.width = config.width;
         tf.height = this.dummy_tf.height;
         if(effects_index == 0)
         {
            tf.y = config.y;
         }
         else
         {
            tf.y = LastDisplayEffect.y + LastDisplayEffect.height + config.ySpacing + yOffset;
            yOffset = 0;
         }
         tf.visible = true;
      }
      
      public function displayMessage(text:String) : void
      {
         if(effects_tf.length < effects_index || effects_tf[effects_index] == null)
         {
            effects_tf[effects_index] = createTextfield();
         }
         applyConfig(effects_tf[effects_index]);
         effects_tf[effects_index].text = text;
         ++effects_index;
      }
      
      public function drawBackground() : void
      {
         if(config.background)
         {
            this.graphics.beginFill(config.backgroundColor,config.backgroundAlpha);
            this.graphics.drawRect(config.x,config.y,config.width,LastDisplayEffect.y + LastDisplayEffect.height - config.y);
            this.graphics.endFill();
         }
         if(config.anchor == "bottom")
         {
            this.y = -(LastDisplayEffect.y + LastDisplayEffect.height - config.y);
            if(config.iconsWidget.enabled)
            {
               this.EffectIconsHolder.y = config.iconsWidget.y - this.y;
            }
         }
         else if(this.y != 0)
         {
            this.y = 0;
         }
      }
      
      public function drawEffectDurationBar(effect:Object) : void
      {
         if(config.durationBar.enabled)
         {
            var lastEff:Object = effects_tf[effect.id];
            var duration:Number = Math.min(effect.duration,effect.durationMax);
            var barWidth:Number = duration / effect.durationMax * config.durationBar.maxWidth;
            switch(config.durationBar.alignVertical)
            {
               case "top":
                  var barY:Number = Number(lastEff.y);
                  break;
               case "center":
                  barY = lastEff.y + lastEff.height / 2 - config.durationBar.height / 2;
                  break;
               case "bottom":
               default:
                  barY = lastEff.y + lastEff.height - config.durationBar.height;
            }
            switch(config.durationBar.alignHorizontal)
            {
               case "right":
                  var barX:Number = lastEff.x + config.width - barWidth;
                  break;
               case "center":
                  barX = lastEff.x + config.width / 2 - barWidth / 2;
                  break;
               case "left":
               default:
                  barX = Number(lastEff.x);
            }
            if(duration < config.warningBelowDuration)
            {
               var barColor:Number = getCustomColor("durationBarWarning");
            }
            else
            {
               barColor = getCustomColor("durationBar");
            }
            this.graphics.beginFill(barColor);
            this.graphics.drawRect(barX,barY,barWidth,config.durationBar.height);
            this.graphics.endFill();
         }
      }
      
      public function drawBar(bar:Object, barConfig:Object, barColorName:String) : void
      {
         if(bar != null && barConfig.enabled)
         {
            var lastEff:Object = effects_tf[bar.id];
            var barWidth:Number = bar.progress * barConfig.maxWidth;
            switch(barConfig.alignVertical)
            {
               case "top":
                  var barY:Number = Number(lastEff.y);
                  break;
               case "center":
                  barY = lastEff.y + lastEff.height / 2 - barConfig.height / 2;
                  break;
               case "bottom":
               default:
                  barY = lastEff.y + lastEff.height - barConfig.height;
            }
            switch(barConfig.alignHorizontal)
            {
               case "right":
                  var barX:Number = lastEff.x + config.width - barWidth;
                  break;
               case "center":
                  barX = lastEff.x + config.width / 2 - barWidth / 2;
                  break;
               case "left":
               default:
                  barX = Number(lastEff.x);
            }
            var barColor:Number = getCustomColor(barColorName);
            this.graphics.beginFill(barColor);
            this.graphics.drawRect(barX,barY,barWidth,barConfig.height);
            this.graphics.endFill();
         }
      }
      
      public function get LastDisplayEffect() : TextField
      {
         if(effects_index == 0)
         {
            return effects_tf[effects_index];
         }
         return effects_tf[effects_index - 1];
      }
      
      public function customSort(objA:Object, objB:Object) : int
      {
         var indexA:int = int.MAX_VALUE;
         var indexB:int = int.MAX_VALUE;
         var textA:String = (objA.text + objA.type).toLowerCase();
         var textB:String = (objB.text + objB.type).toLowerCase();
         config.sortOrder.forEach(function(phrase:String, index:int, array:Array):void
         {
            if(textA.indexOf(phrase) != -1 && index < indexA)
            {
               indexA = index;
            }
            if(textB.indexOf(phrase) != -1 && index < indexB)
            {
               indexB = index;
            }
         });
         if(indexA < indexB)
         {
            return -1;
         }
         if(indexA > indexB)
         {
            return 1;
         }
         return textA.localeCompare(textB);
      }
      
      public function getCustomColor(name:String, overrideDefaultColor:uint = null) : uint
      {
         if(config.customColors[name] != null)
         {
            return config.customColors[name];
         }
         return overrideDefaultColor != null ? overrideDefaultColor : config.textColor;
      }
      
      public function applyColor(name:String) : Boolean
      {
         if(config.customColors[name] != null)
         {
            LastDisplayEffect.textColor = config.customColors[name];
            return true;
         }
         return false;
      }
      
      public function getCustomSubEffectColor(name:String) : uint
      {
         if(config.customSubEffectColors[name] != null)
         {
            return config.customSubEffectColors[name];
         }
         return uint.MAX_VALUE;
      }
      
      public function applySubEffectColor(name:String) : Boolean
      {
         if(config.customSubEffectColors[name] != null)
         {
            LastDisplayEffect.textColor = config.customSubEffectColors[name];
            return true;
         }
         return false;
      }
      
      public function getCustomEffectColor(name:String) : uint
      {
         if(effectColorsCache[name] != null)
         {
            return effectColorsCache[name];
         }
         var index:int = int(ArrayUtil.indexOfCaseInsensitiveString(config.customEffectColors.__KEYS__,name));
         if(index != -1)
         {
            effectColorsCache[name] = config.customEffectColors[config.customEffectColors.__KEYS__[index]];
            return effectColorsCache[name];
         }
         effectColorsCache[name] = config.textColor;
         return effectColorsCache[name];
      }
      
      public function applyEffectColor(name:String) : Boolean
      {
         var index:int = int(ArrayUtil.indexOfCaseInsensitiveString(config.customEffectColors.__KEYS__,name));
         if(index != -1)
         {
            LastDisplayEffect.textColor = config.customEffectColors[config.customEffectColors.__KEYS__[index]];
            return true;
         }
         return false;
      }
      
      public function getCustomIcon(name:String) : *
      {
         if(iconsCache[name] != null)
         {
            return iconsCache[name];
         }
         var lowerCaseName:String = name.toLowerCase();
         for each(var iconType in config.iconsWidget.customIcons.__KEYS__)
         {
            var index:int = indexOfCaseSensitiveString(config.iconsWidget.customIcons[iconType],lowerCaseName);
            if(index != -1)
            {
               iconsCache[name] = iconType;
               return iconType;
            }
         }
         return null;
      }
      
      public function getMaxDuration(name:String) : int
      {
         if(!config.durationBar.enabled)
         {
            return 0;
         }
         if(durationsCache[name] != null)
         {
            return durationsCache[name];
         }
         var lowerCaseName:String = name.toLowerCase();
         for each(var duration in config.durationBar.customDurations.__KEYS__)
         {
            var index:int = indexOfCaseSensitiveString(config.durationBar.customDurations[duration],lowerCaseName);
            if(index != -1)
            {
               durationsCache[name] = int(duration);
               return durationsCache[name];
            }
         }
         durationsCache[name] = config.durationBar.maxDuration;
         return durationsCache[name];
      }
      
      public function addSeparator(data:String) : void
      {
         var t1:Number = Number(getTimer());
         if(data == null || data.length == 0)
         {
            return;
         }
         data = data.replace(" ","");
         var parts:Array = data.split(":");
         var color:Number = Number(config.textColor);
         if(parts.length > 1)
         {
            var height:Number = Number(Parser.parseNumber(parts[1],0));
            if(parts.length > 2)
            {
               color = Number(Parser.parseNumber(parts[2],getCustomColor(parts[2])));
            }
            if(effects_index == 0)
            {
               var y:Number = Number(config.y);
            }
            else
            {
               y = LastDisplayEffect.y + LastDisplayEffect.height + config.ySpacing / 2 + yOffset;
            }
            yOffset += height;
            separators.push({
               "y":y,
               "height":height,
               "color":color
            });
         }
         if(config.tdisplayGroup)
         {
            displayMessage("addSeparator: " + (getTimer() - t1) + "ms");
         }
      }
      
      public function addEmptySpace(data:String) : void
      {
         var t1:Number = Number(getTimer());
         if(data == null || data.length == 0)
         {
            return;
         }
         var parts:Array = data.split(":");
         var space:Number = Number(Parser.parseNumber(parts[1],0));
         yOffset += space;
         if(config.tdisplayGroup)
         {
            displayMessage("addEmptySpace: " + (getTimer() - t1) + "ms");
         }
      }
      
      public function addCustomText(data:String) : void
      {
         var t1:Number = Number(getTimer());
         if(data == null || data.length == 0)
         {
            return;
         }
         data = StringUtil.replace(data,"/:","_COLON_");
         var parts:Array = data.split(":");
         if(parts.length == 3)
         {
            var color:Number = Number(Parser.parseNumber(parts[1],getCustomColor(parts[1])));
            var text:String = parts[2];
            text = StringUtil.replace(text,"_COLON_",":");
            displayMessage(text);
            LastDisplayEffect.textColor = color;
         }
      }
      
      public function sortEffects(effects:Array, isInit:Boolean = false) : Array
      {
         var defaultSort:Boolean = false;
         switch(config.sortBy)
         {
            case SORT_BY_CUSTOM:
               if(isInit)
               {
                  effects.sort(customSort);
               }
               break;
            case SORT_BY_PROPERTY:
               var sortOptions:Array = new Array(config.sortOrder.length);
               var p:int = 0;
               while(p < config.sortOrder.length)
               {
                  if(config.sortOrder[p] == SORT_BY_DURATION_REMAINING)
                  {
                     sortOptions[p] = Array.NUMERIC | Array.DESCENDING;
                  }
                  else
                  {
                     sortOptions[p] = Array.CASEINSENSITIVE;
                  }
                  p++;
               }
               effects = effects.sortOn(config.sortOrder,sortOptions);
               break;
            default:
               defaultSort = true;
         }
         if(config.sortBy == SORT_BY_CUSTOM && !isInit)
         {
            return effects;
         }
         if(!defaultSort && config.reverseSort || config.reverseSort ^ isSortReversed)
         {
            effects.reverse();
            isSortReversed = !isSortReversed;
         }
         return effects;
      }
      
      public function processPipboyEffects(data:Object) : void
      {
         var t1:*;
         var effect:*;
         var subeff:*;
         var errorCode:String;
         var buffData:Object;
         var remaining:Number;
         var duration:Number;
         try
         {
            if(!config)
            {
               return;
            }
            errorCode = "processPipboyEffects";
            if(data && data.EffectsA)
            {
               t1 = Number(getTimer());
               buffData = {"activeEffects":[]};
               for each(effect in data.EffectsA)
               {
                  errorCode = "effect " + effect.Name;
                  effect.text = String(effect.Name);
                  effect.type = "";
                  errorCode = "isValid";
                  effect.isValid = !this.equippedPerks[effect.text] && this.isValidEffect(effect.type,effect.text);
                  if(effect.isValid)
                  {
                     errorCode = "isShowSubEffects";
                     effect.isShowSubEffects = !isHiddenSubEffectFor(effect.type,effect.text);
                     errorCode = "SubEffects";
                     effect.SubEffects = [];
                     remaining = 0;
                     duration = 0;
                     for each(subeff in effect.EffectEntriesA)
                     {
                        if(subeff.remaining != null)
                        {
                           remaining = Math.max(remaining,subeff.remaining);
                        }
                        if(subeff.duration != null)
                        {
                           duration = Math.max(duration,subeff.duration);
                        }
                        errorCode = "subeff.push";
                        if(effect.isShowSubEffects)
                        {
                           effect.SubEffects.push({
                              "text":(subeff.magnitude == null || subeff.text.search(/\d/) != -1 ? subeff.text : (subeff.magnitude < 0 ? "" : "+") + (subeff.magnitude % 1 == 0 ? subeff.magnitude : subeff.magnitude.toFixed(2)) + (subeff.isPercentage ? "%" : "") + " " + subeff.text),
                              "durationRemaining":(subeff.remaining != null ? subeff.remaining : 0)
                           });
                           errorCode = "subeff.isValid";
                           effect.SubEffects[effect.SubEffects.length - 1].isValid = !isHiddenSubEffect(effect.SubEffects[effect.SubEffects.length - 1].text);
                        }
                     }
                     if(effect.SubEffects.length == 0 || !config.showSubEffects || !effect.SubEffects.some(function(se:*):Boolean
                     {
                        return se.isValid;
                     }))
                     {
                        effect.isShowSubEffects = false;
                     }
                     else
                     {
                        effect.SubEffects.sortOn("isValid",Array.DESCENDING | Array.NUMERIC);
                     }
                     errorCode = "duration";
                     effect.textDuration = Math.round(remaining);
                     effect.maxDuration = duration;
                     errorCode = "isPermanentEffect";
                     effect.isPermanentEffect = duration == 0;
                     if(!effect.isPermanentEffect)
                     {
                        this.temporaryEffects[effect.text] = true;
                     }
                     else if(this.temporaryEffects[effect.text])
                     {
                        effect.isPermanentEffect = false;
                     }
                     if(effect.isPermanentEffect && config.hidePermanentEffects)
                     {
                        effect.isValid = false;
                     }
                     errorCode = "isDebuff";
                     effect.isDebuff = indexOfCaseSensitiveString(config.debuffs,effect.text.toLowerCase()) != -1;
                     errorCode = "icon";
                     if(config.iconsWidget.enabled)
                     {
                        effect.icon = this.getCustomIcon(effect.text);
                        if(effect.icon == null)
                        {
                           effect.icon = ICON_UNKNOWN;
                           iconsCache[effect.text] = ICON_UNKNOWN;
                        }
                     }
                     else
                     {
                        effect.icon = ICON_UNKNOWN;
                     }
                     errorCode = "textColor";
                     effect.textColor = getCustomEffectColor(effect.text);
                     errorCode = "push";
                     buffData.activeEffects.push(effect);
                  }
               }
               this.BuffData = buffData;
               if(config.sortBy == SORT_BY_CUSTOM)
               {
                  this.BuffData.activeEffects = sortEffects(this.BuffData.activeEffects,true);
               }
               errorCode = "lastProcessEffectsTime";
               this._lastProcessEffectsTime = getTimer() - t1;
               errorCode = "isProcessEffects";
               this._isProcessEffects = true;
            }
         }
         catch(e:Error)
         {
            throw new Error(errorCode + ": " + e);
         }
      }
      
      public function processEffects() : void
      {
         var i:int;
         var t1:*;
         var effect:*;
         var subeff:*;
         var errorCode:String = "processEffects";
         try
         {
            if(this.BuffData && this.BuffData.activeEffects)
            {
               i = 0;
               t1 = getTimer();
               for each(effect in this.BuffData.activeEffects)
               {
                  errorCode = "text";
                  effect.text = String(effect.Name);
                  errorCode = "type";
                  effect.type = String(effect.IconType.toLowerCase().replace("icon",""));
                  errorCode = "isDebuff";
                  effect.isDebuff = effect.type == "disease" || effect.type == "encumbered" || (config ? indexOfCaseSensitiveString(config.debuffs,effect.text.toLowerCase()) != -1 : false);
                  errorCode = "textDuration";
                  effect.textDuration = getTimeFromName(effect.TimeRemainingLabel);
                  errorCode = "isPermanentEffect";
                  effect.isPermanentEffect = effect.TimeRemainingLabel.length == 0;
                  if(!effect.isPermanentEffect)
                  {
                     this.temporaryEffects[effect.text] = true;
                  }
                  else if(this.temporaryEffects[effect.text])
                  {
                     effect.isPermanentEffect = false;
                  }
                  errorCode = "isValid";
                  effect.isValid = this.isValidEffect(effect.type,effect.text);
                  if(config && effect.isValid)
                  {
                     if(effect.isPermanentEffect && config.hidePermanentEffects)
                     {
                        effect.isValid = false;
                     }
                     errorCode = "maxDuration";
                     effect.maxDuration = effect.isPermanentEffect ? 0 : this.getMaxDuration(effect.text);
                     errorCode = "icon";
                     if(config.iconsWidget.enabled)
                     {
                        effect.icon = this.getCustomIcon(effect.text);
                        if(effect.icon == null)
                        {
                           if(TYPE_ICONS[effect.type] != null)
                           {
                              effect.icon = TYPE_ICONS[effect.type];
                           }
                           else
                           {
                              effect.icon = ICON_UNKNOWN;
                           }
                           iconsCache[effect.text] = effect.icon;
                        }
                     }
                     else
                     {
                        effect.icon = ICON_UNKNOWN;
                     }
                     errorCode = "textColor";
                     effect.textColor = getCustomEffectColor(effect.text);
                  }
                  else
                  {
                     errorCode = "maxDuration&icon";
                     effect.maxDuration = 0;
                     effect.icon = ICON_UNKNOWN;
                     effect.textColor = 16777215;
                  }
                  errorCode = "isShowSubEffects";
                  effect.isShowSubEffects = !isHiddenSubEffectFor(effect.type,effect.text);
                  errorCode = "SubEffects";
                  effect.SubEffects = [];
                  errorCode = "effects";
                  for each(subeff in effect.EffectEntriesA)
                  {
                     effect.SubEffects.push({
                        "text":(subeff.MagnitudeText.length == 0 || subeff.Label.search(/\d/) != -1 ? subeff.Label : subeff.MagnitudeText + " " + subeff.Label),
                        "durationRemaining":effect.textDuration
                     });
                     effect.SubEffects[effect.SubEffects.length - 1].isValid = !isHiddenSubEffect(effect.SubEffects[effect.SubEffects.length - 1].text);
                  }
                  if(effect.SubEffects.length == 0 || config && !config.showSubEffects || !effect.SubEffects.some(function(se:*):Boolean
                  {
                     return se.isValid;
                  }))
                  {
                     effect.isShowSubEffects = false;
                  }
                  else
                  {
                     effect.SubEffects.sortOn("isValid",Array.DESCENDING | Array.NUMERIC);
                  }
                  i++;
               }
               if(config && config.sortBy == SORT_BY_CUSTOM)
               {
                  this.BuffData.activeEffects = sortEffects(this.BuffData.activeEffects,true);
               }
               errorCode = "lastProcessEffectsTime";
               this._lastProcessEffectsTime = getTimer() - t1;
               errorCode = "isProcessEffects";
               this._isProcessEffects = true;
            }
         }
         catch(e:Error)
         {
            throw new Error(errorCode + ": " + e);
         }
      }
      
      public function showBGSChildren() : void
      {
         if(!this.topLevel)
         {
            return;
         }
         for(var c in this.topLevel.BGSCodeObj)
         {
            displayMessage(c + ":" + this.topLevel.BGSCodeObj[c]);
         }
      }
      
      public function showHUDChildren() : void
      {
         if(!this.topLevel)
         {
            return;
         }
         var i:int = 0;
         while(i < this.topLevel.numChildren)
         {
            if(this.topLevel.getChildAt(i) is Loader)
            {
               displayMessage(i + ":" + getQualifiedClassName(this.topLevel.getChildAt(i).content));
            }
            else
            {
               displayMessage(i + ":" + getQualifiedClassName(this.topLevel.getChildAt(i)));
            }
            i++;
         }
      }
      
      public function refreshIconsConfig() : void
      {
         for each(var icon in EffectIcons)
         {
            icon.applyConfig();
         }
      }
      
      public function displayIcons() : void
      {
         var iconId:int = 0;
         if(this.BuffData == null || this.BuffData.activeEffects == null)
         {
            return;
         }
         if(!config)
         {
            return;
         }
         if(!config.iconsWidget.enabled)
         {
            while(iconId < this.EffectIcons.length)
            {
               this.EffectIcons[iconId].visible = false;
               iconId++;
            }
            return;
         }
         var splitInColRows:int = int(config.iconsWidget.splitInColumnsRows);
         var offsetColRowX:int = int(config.iconsWidget.offsetColRowX);
         var offsetColRowY:int = int(config.iconsWidget.offsetColRowY);
         var offsetX:int = int(config.iconsWidget.offsetX);
         var offsetY:int = int(config.iconsWidget.offsetY);
         var maxTextLength:int = int(config.iconsWidget.text.maxLength);
         var showItemCounts:Boolean = Boolean(config.iconsWidget.itemCount.enabled) && this.isHudMenu;
         var mapCountableEffectNames:* = config.iconsWidget.itemCount.mapCountableEffectNames;
         for each(var effect in this.BuffData.activeEffects)
         {
            if(effect.isValid)
            {
               var eicon:EffectIcon = null;
               var x:int = Math.floor(iconId / splitInColRows) * offsetColRowX + iconId % splitInColRows * offsetX;
               var y:int = Math.floor(iconId / splitInColRows) * offsetColRowY + iconId % splitInColRows * offsetY;
               if(iconId < this.EffectIcons.length)
               {
                  eicon = this.EffectIcons[iconId];
                  eicon.x = x;
                  eicon.y = y;
                  if(!eicon.visible)
                  {
                     eicon.applyConfig();
                  }
                  eicon.visible = true;
               }
               else
               {
                  eicon = new EffectIcon();
                  eicon.x = x;
                  eicon.y = y;
                  eicon.applyConfig();
                  this.EffectIcons.push(eicon);
                  this.EffectIconsHolder.addChild(eicon);
               }
               var text:String = "";
               var duration:String = "";
               var itemCountStr:String = "";
               var textColor:uint = 0;
               var durationColor:uint = 0;
               var itemCountColor:uint = 0;
               var itemCount:int = -1;
               if(effect.isPermanentEffect)
               {
                  text = getMappedEffectName(effect.text);
                  textColor = uint(effect.isDebuff ? getCustomColor(DATA_DEBUFF) : effect.textColor);
               }
               else
               {
                  duration = FormatTimeStringCustom(Math.max(effect.durationRemaining,0),false);
                  if(effect.durationRemaining < 1)
                  {
                     durationColor = getCustomColor(DATA_EXPIRED);
                  }
                  else if(effect.durationRemaining < config.warningBelowDuration)
                  {
                     durationColor = getCustomColor(DATA_WARNING);
                  }
                  else
                  {
                     durationColor = uint(config.textColor);
                  }
                  if(effect.isDebuff)
                  {
                     text = getMappedEffectName(effect.text);
                     textColor = getCustomColor(DATA_DEBUFF);
                  }
                  else if(effect.isShowSubEffects)
                  {
                     text = getMappedEffectName(effect.SubEffects[0].text);
                     textColor = getCustomSubEffectColor(effect.SubEffects[0].text);
                     if(textColor == uint.MAX_VALUE)
                     {
                        textColor = uint(effect.textColor);
                     }
                  }
                  else
                  {
                     text = getMappedEffectName(effect.text);
                     textColor = uint(effect.textColor);
                  }
                  if(showItemCounts && !effect.isDebuff && (COUNTABLE_EFFECT_TYPES[effect.type] || effect.type == "chems" && indexOfCaseSensitiveString(config.iconsWidget.itemCount.countChems,effect.text.toLowerCase()) != -1))
                  {
                     if(mapCountableEffectNames[effect.text] != null)
                     {
                        itemCount = int(this.itemCounts[mapCountableEffectNames[effect.text]] || 0);
                     }
                     else
                     {
                        itemCount = int(this.itemCounts[effect.text] || 0);
                     }
                  }
               }
               if(text.length > maxTextLength)
               {
                  text = text.substr(0,maxTextLength);
               }
               if(itemCount != -1)
               {
                  itemCountStr = "(" + itemCount + ")";
                  if(itemCount == 0)
                  {
                     itemCountColor = uint(config.iconsWidget.itemCount.noItemsColor);
                  }
                  else if(itemCount > config.iconsWidget.itemCount.lowCount)
                  {
                     itemCountColor = uint(config.textColor);
                  }
                  else
                  {
                     itemCountColor = uint(config.iconsWidget.itemCount.lowCountColor);
                  }
               }
               eicon.setData(text,duration,itemCountStr,textColor,durationColor,itemCountColor);
               eicon.setImage(effect.icon);
               iconId++;
            }
         }
         while(iconId < this.EffectIcons.length)
         {
            this.EffectIcons[iconId].visible = false;
            iconId++;
         }
         this.EffectIconsHolder.x = config.iconsWidget.x;
         this.EffectIconsHolder.y = config.iconsWidget.y - this.y;
         this.EffectIconsHolder.scaleX = config.iconsWidget.scale;
         this.EffectIconsHolder.scaleY = config.iconsWidget.scale;
      }
      
      public function display() : void
      {
         var i:int;
         var j:int;
         var date:Date;
         var effectDurationRemaining:Number;
         var xpBar:Object;
         var petXpBar:Object;
         var scoreBar:Object;
         var sub:Object;
         var _timeSinceLastUpdate:Number;
         var isInlineSubEffects:Boolean;
         var isEffectShown:Boolean;
         var checklistName:String;
         var subEffectIndexStart:int;
         var subEffectLenAfter:int;
         var inlineTextFormats:Array;
         var add:String;
         var checkName:*;
         var format:*;
         var useXSApi:Boolean;
         var effectDurationBars:Array = [];
         var expiredBuffsIndex:* = 1;
         var t1:* = getTimer();
         var errorCode:String = "init";
         var buffsShown:Boolean = false;
         try
         {
            if(this.isInMainMenu)
            {
               this.BuffData = null;
            }
            errorCode = "visible";
            if(!this.visible)
            {
               return;
            }
            errorCode = "rst";
            this.resetMessages();
            if(this.BuffData && this.BuffData.activeEffects)
            {
               useXSApi = !config.prioritizeHUDToolsSyncOverSFE && Boolean(config.prioritizexScalSyncOverFile);
               _timeSinceLastUpdate = this.timeSinceLastUpdate;
               errorCode = "durationRemaining-splice";
               i = 0;
               while(i < this.BuffData.activeEffects.length)
               {
                  if(this.BuffData.activeEffects[i].isValid)
                  {
                     if(!this.BuffData.activeEffects[i].isPermanentEffect && this.BuffData.activeEffects[i].durationRemaining < config.hideEffectsBelowDuration)
                     {
                        this.addExpiredBuff(BuffData.activeEffects[i].text);
                        this.BuffData.activeEffects.splice(i,1);
                     }
                     else
                     {
                        effectDurationRemaining = this.BuffData.activeEffects[i].textDuration - _timeSinceLastUpdate + this.loadingTimeComp;
                        this.BuffData.activeEffects[i].durationRemaining = effectDurationRemaining;
                        if(!useXSApi)
                        {
                           j = 0;
                           while(j < this.BuffData.activeEffects[i].SubEffects.length)
                           {
                              if(!this.BuffData.activeEffects[i].isPermanentEffect)
                              {
                                 this.BuffData.activeEffects[i].SubEffects[j].durationRemaining = effectDurationRemaining;
                              }
                              j++;
                           }
                        }
                        i++;
                     }
                  }
                  else
                  {
                     this.BuffData.activeEffects[i].durationRemaining = -1;
                     i++;
                  }
               }
               errorCode = "sort";
               this.BuffData.activeEffects = sortEffects(this.BuffData.activeEffects);
            }
            errorCode = "displayIcons";
            this.displayIcons();
            errorCode = "dbg";
            if(config.displayData.indexOf("debug") != -1)
            {
               displayMessage("topLevel: " + getQualifiedClassName(this.topLevel));
               displayMessage("isHudMenu: " + this.isHudMenu);
               displayMessage("isInMainMenu: " + this.isInMainMenu);
               displayMessage("isProcessEffects: " + this._isProcessEffects);
               displayMessage("BuffData: " + this.BuffData);
               if(this.BuffData != null)
               {
                  displayMessage("BuffData.activeEffects: " + this.BuffData.activeEffects);
                  if(this.BuffData.activeEffects != null)
                  {
                     displayMessage("BuffData.activeEffects.l: " + this.BuffData.activeEffects.length);
                  }
               }
            }
            errorCode = "displayData";
            if(config.displayData && config.displayData.length > 0)
            {
               date = new Date();
               for each(add in config.displayData)
               {
                  if(add == "showBuffs")
                  {
                     errorCode = "buffData";
                     if(!buffsShown)
                     {
                        buffsShown = true;
                        if(this.BuffData == null || this.BuffData.activeEffects == null)
                        {
                           displayMessage("Effects not found, sync in pipboy!");
                           LastDisplayEffect.textColor = 16711680;
                        }
                        else if(!config.iconsWidget.enabled || !config.iconsWidget.disableDefaultBuffList)
                        {
                           errorCode = "debugBuffs";
                           if(config.debugBuffs)
                           {
                              dispatchEvent(new HUDModError(toString(this.BuffData.activeEffects)));
                           }
                           errorCode = "display";
                           i = 0;
                           while(i < this.BuffData.activeEffects.length)
                           {
                              if(this.BuffData.activeEffects[i].isValid)
                              {
                                 isEffectShown = false;
                                 if(this.BuffData.activeEffects[i].isPermanentEffect)
                                 {
                                    if(!config.hidePermanentEffects)
                                    {
                                       isEffectShown = true;
                                       displayMessage(formatEffect(this.BuffData.activeEffects[i]));
                                       if(this.BuffData.activeEffects[i].isDebuff)
                                       {
                                          LastDisplayEffect.textColor = getCustomColor(DATA_DEBUFF);
                                       }
                                       else
                                       {
                                          applyEffectColor(this.BuffData.activeEffects[i].text);
                                       }
                                    }
                                 }
                                 else if(this.BuffData.activeEffects[i].durationRemaining < 1)
                                 {
                                    isEffectShown = true;
                                    displayMessage(formatEffect(this.BuffData.activeEffects[i]));
                                    LastDisplayEffect.textColor = getCustomColor(DATA_EXPIRED);
                                 }
                                 else if(config.hideEffectsAboveDuration == 0 || config.hideEffectsAboveDuration > 0 && this.BuffData.activeEffects[i].durationRemaining <= config.hideEffectsAboveDuration)
                                 {
                                    isEffectShown = true;
                                    displayMessage(formatEffect(this.BuffData.activeEffects[i]));
                                    if(this.BuffData.activeEffects[i].durationRemaining < config.warningBelowDuration)
                                    {
                                       LastDisplayEffect.textColor = getCustomColor(DATA_WARNING);
                                    }
                                    else if(this.BuffData.activeEffects[i].isDebuff)
                                    {
                                       LastDisplayEffect.textColor = getCustomColor(DATA_DEBUFF);
                                    }
                                    else
                                    {
                                       applyEffectColor(this.BuffData.activeEffects[i].text);
                                    }
                                    effectDurationBars.push({
                                       "id":effects_index - 1,
                                       "duration":this.BuffData.activeEffects[i].durationRemaining,
                                       "durationMax":this.BuffData.activeEffects[i].maxDuration
                                    });
                                 }
                                 if(isEffectShown)
                                 {
                                    subEffectIndexStart = int(LastDisplayEffect.text.indexOf(STRING_SUBEFFECTS));
                                    subEffectLenAfter = LastDisplayEffect.text.length - subEffectIndexStart - STRING_SUBEFFECTS.length;
                                    isInlineSubEffects = subEffectIndexStart >= 0;
                                    inlineTextFormats = [];
                                    if(config.showSubEffects && this.BuffData.activeEffects[i].isShowSubEffects)
                                    {
                                       for each(sub in this.BuffData.activeEffects[i].SubEffects)
                                       {
                                          if(sub.isValid)
                                          {
                                             if(!this.BuffData.activeEffects[i].isPermanentEffect)
                                             {
                                                if(config.showExpiredSubEffects || sub.durationRemaining >= config.hideEffectsBelowDuration)
                                                {
                                                   if(isInlineSubEffects)
                                                   {
                                                      LastDisplayEffect.text = LastDisplayEffect.text.replace(STRING_SUBEFFECTS,formatSubEffect(sub.text,Math.max(sub.durationRemaining,0)) + STRING_SUBEFFECTS);
                                                      if(config.customSubEffectColors[sub.text] != null)
                                                      {
                                                         inlineTextFormats.push({
                                                            "start":subEffectIndexStart,
                                                            "end":LastDisplayEffect.text.length - STRING_SUBEFFECTS.length - subEffectLenAfter,
                                                            "format":new TextFormat(null,null,config.customSubEffectColors[sub.text])
                                                         });
                                                      }
                                                      subEffectIndexStart = int(LastDisplayEffect.text.indexOf(STRING_SUBEFFECTS));
                                                   }
                                                   else
                                                   {
                                                      displayMessage(formatSubEffect(sub.text,Math.max(sub.durationRemaining,0)));
                                                      if(sub.durationRemaining < 0)
                                                      {
                                                         LastDisplayEffect.textColor = getCustomColor(DATA_EXPIRED);
                                                      }
                                                      else if(sub.durationRemaining < config.warningBelowDuration)
                                                      {
                                                         LastDisplayEffect.textColor = getCustomColor(DATA_WARNING);
                                                      }
                                                      else
                                                      {
                                                         applySubEffectColor(sub.text);
                                                      }
                                                   }
                                                }
                                             }
                                             else if(isInlineSubEffects)
                                             {
                                                LastDisplayEffect.text = LastDisplayEffect.text.replace(STRING_SUBEFFECTS,formatSubEffect(sub.text,-1) + STRING_SUBEFFECTS);
                                                if(config.customSubEffectColors[sub.text] != null)
                                                {
                                                   inlineTextFormats.push({
                                                      "start":subEffectIndexStart,
                                                      "end":LastDisplayEffect.text.length - STRING_SUBEFFECTS.length - subEffectLenAfter,
                                                      "format":new TextFormat(null,null,config.customSubEffectColors[sub.text])
                                                   });
                                                }
                                                subEffectIndexStart = int(LastDisplayEffect.text.indexOf(STRING_SUBEFFECTS));
                                             }
                                             else
                                             {
                                                displayMessage(formatSubEffect(sub.text,-1));
                                                applySubEffectColor(sub.text);
                                             }
                                          }
                                       }
                                    }
                                    if(isInlineSubEffects)
                                    {
                                       LastDisplayEffect.text = LastDisplayEffect.text.replace(STRING_SUBEFFECTS,"");
                                       for(format in inlineTextFormats)
                                       {
                                          LastDisplayEffect.setTextFormat(inlineTextFormats[format].format,inlineTextFormats[format].start,inlineTextFormats[format].end);
                                       }
                                    }
                                 }
                              }
                              i++;
                           }
                        }
                     }
                  }
                  else if(add == "showHUDChildren")
                  {
                     showHUDChildren();
                  }
                  else if(add == "showBGSChildren")
                  {
                     showBGSChildren();
                  }
                  else if(add == "showIsLoading")
                  {
                     displayMessage("isLoading: " + this.isLoading + ", last: " + this.lastLoadingTimeStart + " - " + this.lastLoadingTimeEnd);
                     displayMessage("loadComp: " + this.loadingTimeComp);
                  }
                  else if(add == "showVersion")
                  {
                     displayMessage(FULL_MOD_NAME + (this.isHudMenu ? "" : " (overlay)"));
                     applyColor(add);
                  }
                  else if(add == "showLastUpdate")
                  {
                     displayMessage(config.formats.showLastUpdate.replace(STRING_TIME,FormatTimeStringCustom(this.timeSinceLastUpdate)));
                     applyColor(add);
                  }
                  else if(add == "showLastConfigUpdate")
                  {
                     displayMessage(config.formats.showLastConfigUpdate.replace(STRING_TIME,FormatTimeStringCustom(this.timeSinceLastConfigUpdate)));
                     applyColor(add);
                  }
                  else if(add == "showLastDataProcessTime")
                  {
                     displayMessage(config.formats.showLastDataProcessTime.replace(STRING_TIME,this._lastProcessEffectsTime));
                     applyColor(add);
                  }
                  else if(add == "showElapsedTime")
                  {
                     displayMessage(config.formats.showElapsedTime.replace(STRING_TIME,FormatTimeStringCustom(this.elapsedTime)));
                     applyColor(add);
                  }
                  else if(add == "showLastExpiredBuff")
                  {
                     if(this.expiredBuffs.length - expiredBuffsIndex >= 0)
                     {
                        displayMessage(formatExpiredBuff(this.expiredBuffs[this.expiredBuffs.length - expiredBuffsIndex],expiredBuffsIndex));
                        applyColor(add + expiredBuffsIndex);
                        expiredBuffsIndex++;
                     }
                  }
                  else if(add == "showHUDMode")
                  {
                     displayMessage(config.formats.showHUDMode.replace(STRING_HUDMODE,this.isSocialMenuShown ? SOCIAL_MENU : (this.isInMainMenu ? MAIN_MENU : this.HUDModeData.data.hudMode)));
                     applyColor(add);
                  }
                  else if(add == "showRenderTime")
                  {
                     displayMessage(config.formats.showRenderTime.replace(STRING_TIME,this.lastRenderTime));
                     applyColor(add);
                  }
                  else if(add == "showTime12")
                  {
                     displayMessage(config.formats.showTime12.replace(STRING_TIME,(date.hours % 12 || 12) + ":" + (date.minutes < 10 ? "0" + date.minutes : date.minutes) + (date.hours >= 12 ? " PM" : " AM")));
                     applyColor(add);
                  }
                  else if(add == "showTime24")
                  {
                     displayMessage(config.formats.showTime24.replace(STRING_TIME,date.hours + ":" + (date.minutes < 10 ? "0" + date.minutes : date.minutes)));
                     applyColor(add);
                  }
                  else if(add == "showChecklist")
                  {
                     errorCode = "Checklist";
                     if(checklistVisibility && this.BuffData && this.BuffData.activeEffects)
                     {
                        if(config.checklistCompareMode == 0)
                        {
                           errorCode = "Checklist 0";
                           for each(checkName in config.checklist)
                           {
                              if(!this.BuffData.activeEffects.some(function(buff:Object):Boolean
                              {
                                 return indexOfCaseSensitiveStringStarts(checkName,buff.text.toLowerCase()) != -1;
                              }))
                              {
                                 checklistName = checkName.length == 0 || config.checklistDisplay[checkName[0]] == null ? checkName : config.checklistDisplay[checkName[0]];
                                 displayMessage(config.formats[FORMAT_CHECKLIST].replace(STRING_TEXT,checklistName));
                                 if(config.customChecklistColors[checklistName] != null)
                                 {
                                    LastDisplayEffect.textColor = config.customChecklistColors[checklistName];
                                 }
                                 else
                                 {
                                    applyColor(add);
                                 }
                              }
                           }
                        }
                        else if(config.checklistCompareMode == 1)
                        {
                           errorCode = "Checklist 1";
                           for each(checkName in config.checklist)
                           {
                              if(!this.BuffData.activeEffects.some(function(buff:Object):Boolean
                              {
                                 return checkName.indexOf(buff.text.toLowerCase()) != -1;
                              }))
                              {
                                 checklistName = checkName.length == 0 || config.checklistDisplay[checkName[0]] == null ? checkName : config.checklistDisplay[checkName[0]];
                                 displayMessage(config.formats[FORMAT_CHECKLIST].replace(STRING_TEXT,checklistName));
                                 if(config.customChecklistColors[checklistName] != null)
                                 {
                                    LastDisplayEffect.textColor = config.customChecklistColors[checklistName];
                                 }
                                 else
                                 {
                                    applyColor(add);
                                 }
                              }
                           }
                        }
                        else
                        {
                           errorCode = "Checklist 2";
                           for each(checkName in config.checklist)
                           {
                              if(!this.BuffData.activeEffects.some(function(buff:Object):Boolean
                              {
                                 return indexOfCaseSensitiveString(checkName,buff.text.toLowerCase()) != -1;
                              }))
                              {
                                 checklistName = checkName.length == 0 || config.checklistDisplay[checkName[0]] == null ? checkName : config.checklistDisplay[checkName[0]];
                                 displayMessage(config.formats[FORMAT_CHECKLIST].replace(STRING_TEXT,checklistName));
                                 if(config.customChecklistColors[checklistName] != null)
                                 {
                                    LastDisplayEffect.textColor = config.customChecklistColors[checklistName];
                                 }
                                 else
                                 {
                                    applyColor(add);
                                 }
                              }
                           }
                        }
                     }
                  }
                  else if(add == "showRaidXP")
                  {
                     if(this.UniversalRewardData.data && this.UniversalRewardData.data.xp)
                     {
                        displayMessage(config.formats.showRaidXP.replace(STRING_XP,this.UniversalRewardData.data.xp));
                        applyColor(add);
                     }
                  }
                  else if(add == "showXPBar")
                  {
                     if(this.XPMeter)
                     {
                        displayMessage(formatXPBarText());
                        applyColor(add);
                        if(config.xpBar.enabled)
                        {
                           xpBar = {
                              "id":effects_index - 1,
                              "progress":this.XPMeter.LevelUPBar.Percent
                           };
                        }
                     }
                  }
                  else if(add == "showPetXPBar")
                  {
                     if(this.XPMeter && this.XPMeter.PetLevelUPBar)
                     {
                        if(this.PetMarkers.data && this.PetMarkers.data.Markers && this.PetMarkers.data.Markers.length)
                        {
                           petData.level = this.PetMarkers.data.Markers[0].level;
                           petData.progress = this.XPMeter.PetLevelUPBar.Percent == 1 ? 0 : this.XPMeter.PetLevelUPBar.Percent;
                           petData.nextLevelXP = this.requiredLevelUpPetXP;
                           petData.previousXP = petData.currentXP;
                           petData.currentXP = int(petData.progress * petData.nextLevelXP);
                           if(petData.previousXP != petData.currentXP)
                           {
                              this._lastXPChange = getTimer();
                           }
                           displayMessage(formatPetXPBarText());
                           applyColor(add);
                           if(config.petXpBar.enabled)
                           {
                              petXpBar = {
                                 "id":effects_index - 1,
                                 "progress":petData.progress
                              };
                           }
                        }
                     }
                  }
                  else if(add == "showScoreBar")
                  {
                     if(this.SeasonWidgetData.data && this.SeasonWidgetData.data.currentRank)
                     {
                        displayMessage(formatScoreBarText());
                        applyColor(add);
                        if(config.scoreBar.enabled)
                        {
                           scoreBar = {
                              "id":effects_index - 1,
                              "progress":this.SeasonWidgetData.data.currentRank.nValuePosition / this.SeasonWidgetData.data.currentRank.nValueThreshold
                           };
                        }
                     }
                  }
                  else if(add.indexOf(DATA_TEXT) == 0)
                  {
                     addCustomText(add);
                  }
               }
            }
            errorCode = "bg";
            drawBackground();
            errorCode = "dur";
            effectDurationBars.forEach(drawEffectDurationBar);
            errorCode = "xpbar";
            drawBar(xpBar,config.xpBar,"xpBar");
            errorCode = "scoreBar";
            drawBar(scoreBar,config.scoreBar,"scoreBar");
            errorCode = "petXpbar";
            drawBar(petXpBar,config.petXpBar,"petXpBar");
            this.lastRenderTime = getTimer() - t1;
         }
         catch(error:Error)
         {
            displayMessage("Error displaying effects - " + errorCode + ": " + error);
         }
      }
      
      public function FormatTimeStringCustom(time:Number, pad:Boolean = true) : String
      {
         if(!time)
         {
            return config.formats.timeZero;
         }
         var remainingTime:Number = 0;
         var nDays:Number = Math.floor(time / 86400);
         remainingTime = time % 86400;
         var nHours:Number = Math.floor(remainingTime / 3600);
         remainingTime = time % 3600;
         var nMinutes:Number = Math.floor(remainingTime / 60);
         remainingTime = time % 60;
         var nSeconds:Number = Math.floor(remainingTime);
         var timeString:* = "";
         if(nDays > 0)
         {
            timeString = config.formats.timeLong.replace(STRING_DAYS,nDays).replace(STRING_HOURS,pad ? GlobalFunc.PadNumber(nHours,2) : nHours);
         }
         else if(nHours > 0)
         {
            timeString = config.formats.timeMid.replace(STRING_DAYS,"").replace(STRING_HOURS,pad ? GlobalFunc.PadNumber(nHours,2) : nHours);
         }
         else
         {
            timeString = config.formats.timeShort.replace(STRING_DAYS,"").replace(STRING_HOURS,"");
         }
         return timeString.replace(STRING_MINUTES,pad ? GlobalFunc.PadNumber(nMinutes,2) : nMinutes).replace(STRING_SECONDS,GlobalFunc.PadNumber(nSeconds,2));
      }
      
      public function formatXPBarText() : String
      {
         return config.xpBar.text.replace(STRING_CURRENT_LEVEL,this.CharacterInfoData.data.level).replace(STRING_CURRENT_VALUE,int(this.requiredLevelUpXP * this.XPMeter.LevelUPBar.Percent)).replace(STRING_THRESHOLD_VALUE,this.requiredLevelUpXP).replace(STRING_PROGRESS,(100 * this.XPMeter.LevelUPBar.Percent).toFixed(1)).replace(STRING_LAST_CHANGE_VALUE,this.XPMeter.PlusSign.text + this.XPMeter.NumberText.text);
      }
      
      public function formatPetXPBarText() : String
      {
         return config.petXpBar.text.replace(STRING_CURRENT_LEVEL,this.petData.level).replace(STRING_CURRENT_VALUE,this.petData.currentXP).replace(STRING_THRESHOLD_VALUE,this.petData.nextLevelXP).replace(STRING_PROGRESS,(100 * this.petData.progress).toFixed(1)).replace(STRING_LAST_CHANGE_VALUE,this.XPMeter.PlusSign_pet.text + this.XPMeter.NumberText_pet.text).replace(STRING_XP_BANK,int(Math.min((getTimer() - this._lastXPChange) / 1000,60)));
      }
      
      public function formatScoreBarText() : String
      {
         return config.scoreBar.text.replace(STRING_CURRENT_VALUE,this.SeasonWidgetData.data.currentRank.nValuePosition).replace(STRING_THRESHOLD_VALUE,this.SeasonWidgetData.data.currentRank.nValueThreshold).replace(STRING_PROGRESS,(100 * (this.SeasonWidgetData.data.currentRank.nValuePosition / this.SeasonWidgetData.data.currentRank.nValueThreshold)).toFixed(1)).replace(STRING_CURRENT_RANK,this.SeasonWidgetData.data.currentRank.nRankNumber).replace(STRING_CURRENT_BOOST,this.SeasonWidgetData.data.uBoostAmount);
      }
      
      public function formatEffect(effect:Object) : String
      {
         if(!effect)
         {
            return "ERROR: null formatEffect0";
         }
         var text:String = config.format.replace(STRING_DURATION_FULL,"").replace(STRING_DURATION_IN_MINUTES,"").replace(STRING_DURATION_IN_SECONDS,"");
         if(effect.isPermanentEffect)
         {
            return text.replace(STRING_TEXT,getMappedEffectName(effect.text)).replace(STRING_TYPE,effect.type).replace(STRING_DURATION,config.formats.timeNone);
         }
         var duration:Number = Math.max(effect.durationRemaining,0);
         return text.replace(STRING_TEXT,getMappedEffectName(effect.text)).replace(STRING_TYPE,effect.type).replace(STRING_DURATION,FormatTimeStringCustom(duration));
      }
      
      public function formatSubEffect(text:String, duration:Number) : String
      {
         var _text:String = config.formats[FORMAT_SUBEFFECT].replace(STRING_DURATION_FULL,"").replace(STRING_DURATION_IN_MINUTES,"").replace(STRING_DURATION_IN_SECONDS,"");
         if(duration < 0)
         {
            return _text.replace(STRING_TEXT,getMappedEffectName(text)).replace(STRING_DURATION,config.formats.timeNone);
         }
         return _text.replace(STRING_TEXT,getMappedEffectName(text)).replace(STRING_DURATION,FormatTimeStringCustom(duration));
      }
      
      public function formatExpiredBuff(buff:Object, index:int) : String
      {
         if(!buff)
         {
            return "ERROR: null formatExpiredBuff " + index;
         }
         var time:Number = (getTimer() - buff.time) / 1000;
         return config.formats[FORMAT_EXPIRED_BUFF].replace(STRING_TEXT,getMappedEffectName(buff.text)).replace(STRING_TIME,FormatTimeStringCustom(time)).replace(STRING_TIME_IN_SECONDS,Math.floor(time)).replace(STRING_TIME_IN_MINUTES,Math.floor(time / 60));
      }
      
      public function getMappedEffectName(effectName:String) : String
      {
         return config.mapEffectNames[effectName] != null ? config.mapEffectNames[effectName] : effectName;
      }
      
      public function getRandomColor() : String
      {
         var color:String = "00000" + Math.floor(Math.random() * 16777215).toString(16).toLowerCase();
         return color.substring(color.length - 6);
      }
      
      public function getIsWornOffIndex(message:String) : int
      {
         var index:int = ArrayUtil.indexOfCaseInsensitiveString(EFFECT_WORN_OFF_LOCALIZED,message);
         if(index != -1)
         {
            return index;
         }
         return -1;
      }
      
      public function isTextInList(text:String, list:Array) : Boolean
      {
         var index:int = indexOfCaseSensitiveString(list,text.toLowerCase());
         return index != -1;
      }
      
      public function isNerdRage(message:String) : Boolean
      {
         if(this.HPMeter && this.HPMeter.MeterBar_mc)
         {
            var index:int = ArrayUtil.indexOfCaseInsensitiveString(EFFECT_NERD_RAGE_LOCALIZED,message);
            return index != -1;
         }
         return false;
      }
      
      public function isTeamBonus(message:String) : Boolean
      {
         var allMatch:Boolean = false;
         var msg:String = message.toLowerCase();
         for each(var teamBonus in EFFECT_TEAM_BONUS_LOCALIZED)
         {
            if(teamBonus is String)
            {
               if(msg.indexOf(teamBonus) != -1)
               {
                  return true;
               }
            }
            else
            {
               allMatch = true;
               for each(var part in teamBonus)
               {
                  if(msg.indexOf(part) == -1)
                  {
                     allMatch = false;
                  }
               }
               if(allMatch)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getTeamBonus() : int
      {
         var teamBonus:int = 0;
         if(this.PartyMenuList.data && this.PartyMenuList.data.teamType != 0)
         {
            var accountName:String = Boolean(this.AccountInfoData.data) ? this.AccountInfoData.data.name : "-";
            var bondTime:Number = 300;
            for each(var member in this.PartyMenuList.data.members)
            {
               if(member.isVisible && member.level > 0 && member.currentBondTime >= bondTime || accountName == member.name)
               {
                  teamBonus++;
               }
            }
         }
         return teamBonus;
      }
      
      public function isValidEffect(type:String, text:String) : Boolean
      {
         if(!config)
         {
            return true;
         }
         if(type != "")
         {
            if(config.hideTypes.length > 0)
            {
               var index:int = indexOfCaseSensitiveString(config.hideTypes,type.toLowerCase());
               if(index != -1)
               {
                  return false;
               }
            }
            if(config.showTypes.length > 0)
            {
               index = indexOfCaseSensitiveString(config.showTypes,type.toLowerCase());
               if(index != -1)
               {
                  return true;
               }
            }
         }
         var isStateHidden:Boolean = config.hideEffectsState == BuffsMeterConfig.STATE_HIDDEN;
         index = indexOfCaseSensitiveString(config.hideEffects,text.toLowerCase());
         if(isStateHidden)
         {
            return index == -1;
         }
         return index != -1;
      }
      
      public function isValidEffectType(type:String) : Boolean
      {
         if(!config)
         {
            return true;
         }
         var isStateHidden:Boolean = config.hideTypesState == BuffsMeterConfig.STATE_HIDDEN;
         if(config.hideTypes.length > 0)
         {
            var index:int = indexOfCaseSensitiveString(config.hideTypes,type.toLowerCase());
            if(isStateHidden)
            {
               return index == -1;
            }
            return index != -1;
         }
         return isStateHidden;
      }
      
      public function isValidEffectText(text:String) : Boolean
      {
         if(!config)
         {
            return true;
         }
         var isStateHidden:Boolean = config.hideEffectsState == BuffsMeterConfig.STATE_HIDDEN;
         if(config.hideEffects.length > 0)
         {
            var index:int = indexOfCaseSensitiveString(config.hideEffects,text.toLowerCase());
            if(isStateHidden)
            {
               return index == -1;
            }
            return index != -1;
         }
         return isStateHidden;
      }
      
      public function isHiddenSubEffect(name:String) : Boolean
      {
         if(config.shownSubEffects.length > 0)
         {
            var index:int = indexOfCaseSensitiveString(config.shownSubEffects,name.toLowerCase());
            if(index != -1)
            {
               return false;
            }
         }
         if(config.hideSubEffects.length > 0)
         {
            index = indexOfCaseSensitiveString(config.hideSubEffects,name.toLowerCase());
            if(index != -1)
            {
               return true;
            }
         }
         else if(config.shownSubEffects.length > 0)
         {
            return true;
         }
         return false;
      }
      
      public function isHiddenSubEffectFor(type:String, name:String) : Boolean
      {
         var index:int = indexOfCaseSensitiveString(config.hideSubEffectsFor,(name + "|" + type).toLowerCase());
         return index != -1;
      }
      
      public function getTimeFromName(name:String) : int
      {
         if(name.length == 0)
         {
            return -1;
         }
         var s_time:String = name.replace("<","").replace(" ","");
         for each(var minuteAbbr in ABBREVIATION_MINUTE_LOCALIZED)
         {
            s_time = s_time.replace(minuteAbbr,"");
         }
         for each(var hourAbbr in ABBREVIATION_HOUR_LOCALIZED)
         {
            parts = s_time.split(hourAbbr);
            if(parts.length > 1)
            {
               break;
            }
         }
         var hours:int = 0;
         var minutes:int = 0;
         if(parts.length > 1)
         {
            hours = int(parseInt(parts[0]));
            minutes = int(parseInt(parts[1]));
         }
         else
         {
            minutes = int(parseInt(parts[0]));
         }
         return (hours * 60 + minutes) * 60;
      }
      
      public function get requiredLevelUpPetXP() : int
      {
         var petLevel:int = int(this.petData.level);
         if(isNaN(petLevel))
         {
            return 0;
         }
         if(requiredLevelUpPetXPMap == null)
         {
            requiredLevelUpPetXPMap = new Dictionary();
            requiredLevelUpPetXPMap[1] = 0;
            requiredLevelUpPetXPMap[2] = 1320;
            var i:int = 3;
            while(i <= 200)
            {
               if(i <= 5)
               {
                  requiredLevelUpPetXPMap[i] = 200 * i + 920;
               }
               else if(i <= 50)
               {
                  requiredLevelUpPetXPMap[i] = 276 * i + 540;
               }
               else if(i <= 170)
               {
                  requiredLevelUpPetXPMap[i] = 414 * i - 6360;
               }
               else
               {
                  requiredLevelUpPetXPMap[i] = 540 * i - 27780;
               }
               i++;
            }
         }
         return int(requiredLevelUpPetXPMap[petLevel + 1]) || 0;
      }
      
      public function isValidHUDMode() : Boolean
      {
         if(config)
         {
            if(config.HUDModesState == BuffsMeterConfig.STATE_HIDDEN)
            {
               return this.isSocialMenuShown ? !config.HUDModesMap[SOCIAL_MENU] : (this.isInMainMenu ? !config.HUDModesMap[MAIN_MENU] : !config.HUDModesMap[this.HUDModeData.data.hudMode]);
            }
            return this.isSocialMenuShown ? config.HUDModesMap[SOCIAL_MENU] : (this.isInMainMenu ? config.HUDModesMap[MAIN_MENU] : config.HUDModesMap[this.HUDModeData.data.hudMode]);
         }
         return true;
      }
      
      public function isSFEDefined() : Boolean
      {
         return this.topLevel && this.topLevel.__SFCodeObj != null && this.topLevel.__SFCodeObj.call != null;
      }
   }
}

