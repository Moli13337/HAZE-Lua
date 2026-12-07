-- Code Auto Create Begin
local M = Class('RoleInfoPreviewPop', UIBase)
function M:ctor()
    M.super.ctor(self)
    self.Uid = UID.RoleInfoPreviewPop
    self.PathPrefab = 'ABOriginal/Prefab/Form/Form[RoleInfoPreviewPop].prefab'
    self.Name = 'Form[RoleInfoPreviewPop]'
    self.Layer = UILayerLv.Pop
    self.Depth = 10
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'BlurMask','BlurMask',2},{'RoleInfoPreview','RoleInfoPreview',2},{'ClickBackArea','RoleInfoPreview/ClickBackArea',2},{'ClickBackAreaMask','RoleInfoPreview/ClickBackAreaMask',2},{'Img_Tanchuangdi','RoleInfoPreview/Img_Tanchuangdi',2},{'Img_Xian1','RoleInfoPreview/Img_Xian1',2},{'Img_Xian2','RoleInfoPreview/Img_Xian2',2},{'BasePanel','RoleInfoPreview/BasePanel',2},{'Hp','RoleInfoPreview/BasePanel/RoleInfoPanel/Hp',2},{'HpIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Hp/HpIcon',2},{'Atk','RoleInfoPreview/BasePanel/RoleInfoPanel/Atk',2},{'AtkIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Atk/AtkIcon',2},{'Zhiyuan','RoleInfoPreview/BasePanel/RoleInfoPanel/Zhiyuan',2},{'ZhiyuanIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Zhiyuan/ZhiyuanIcon',2},{'Def','RoleInfoPreview/BasePanel/RoleInfoPanel/Def',2},{'DefIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Def/DefIcon',2},{'Baoji','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoji',2},{'BaojiIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoji/BaojiIcon',2},{'Baoshang','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoshang',2},{'BaoshangIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoshang/BaoshangIcon',2},{'Mingjie','RoleInfoPreview/BasePanel/RoleInfoPanel/Mingjie',2},{'MingjieIcon','RoleInfoPreview/BasePanel/RoleInfoPanel/Mingjie/MingjieIcon',2},{'Star','RoleInfoPreview/BasePanel/RoleStarPanel/Star',2},{'StarAwaken','RoleInfoPreview/BasePanel/RoleStarPanel/StarAwaken',2},{'StarPanel','RoleInfoPreview/BasePanel/RoleStarPanel/StarPanel',2},{'Btn_StarLvDownLight','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvDownLight',2},{'-(hei)2','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvDownLight/-(hei)2',2},{'Btn_StarLvDown','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvDown',2},{'-(hui)2','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvDown/-(hui)2',2},{'Btn_StarLvUpLight','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvUpLight',2},{'+(hei)2','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvUpLight/+(hei)2',2},{'Btn_StarLvUp','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvUp',2},{'+(hui)2','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_StarLvUp/+(hui)2',2},{'Btn_Xihuan','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_Xihuan',2},{'StarAwaken_hui','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_Xihuan/StarAwaken_hui',2},{'StarAwaken01','RoleInfoPreview/BasePanel/RoleStarPanel/Btn_Xihuan/StarAwaken',2},{'Background','RoleInfoPreview/BasePanel/RoleLvPanel/Slider/Background',2},{'Fill','RoleInfoPreview/BasePanel/RoleLvPanel/Slider/Fill Area/Fill',2},{'Handle','RoleInfoPreview/BasePanel/RoleLvPanel/Slider/Handle Slide Area/Handle',2},{'Handle(1)','RoleInfoPreview/BasePanel/RoleLvPanel/Slider/Handle Slide Area/Handle/Handle (1)',2},{'Btn_LvDownLight','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvDownLight',2},{'-(hei)201','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvDownLight/-(hei)2',2},{'Btn_LvDown','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvDown',2},{'-(hui)201','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvDown/-(hui)2',2},{'Btn_LvUpLight','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvUpLight',2},{'+(hei)201','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvUpLight/+(hei)2',2},{'Btn_LvUp','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvUp',2},{'+(hui)201','RoleInfoPreview/BasePanel/RoleLvPanel/Btn_LvUp/+(hui)2',2},{'Btn_Cancel','RoleInfoPreview/BasePanel/Adjust/Btn_Cancel',2},{'Btn_Confirm','RoleInfoPreview/BasePanel/Adjust/Btn_Confirm',2},{'Btn_Gray','RoleInfoPreview/BasePanel/Adjust/Btn_Gray',2},{'Img_LvNotSave','RoleInfoPreview/BasePanel/Img_LvNotSave',2},{'Img_LvSaved','RoleInfoPreview/BasePanel/Img_LvSaved',2},{'BlueprintPanel','RoleInfoPreview/BlueprintPanel',2},{'ScrollTotalProp','RoleInfoPreview/BlueprintPanel/ScrollTotalProp',2},{'biaotixian','RoleInfoPreview/biaotixian',2},{'toggles','RoleInfoPreview/toggles',2},{'ToggleBlueprint','RoleInfoPreview/toggles/ToggleBlueprint',2},{'ImgBlueprintNormal','RoleInfoPreview/toggles/ToggleBlueprint/ImgBlueprintNormal',2},{'ImgBlueprintSelect','RoleInfoPreview/toggles/ToggleBlueprint/ImgBlueprintSelect',2},{'ToggleBase','RoleInfoPreview/toggles/ToggleBase',2},{'ImgBaseNormal','RoleInfoPreview/toggles/ToggleBase/ImgBaseNormal',2},{'ImgBaseSelect','RoleInfoPreview/toggles/ToggleBase/ImgBaseSelect',2},{'ToggleBaseAdjust','RoleInfoPreview/toggles/ToggleBaseAdjust',2},{'ImgBaseAdjustNormal','RoleInfoPreview/toggles/ToggleBaseAdjust/ImgBaseAdjustNormal',2},{'ImgBaseAdjustSelect','RoleInfoPreview/toggles/ToggleBaseAdjust/ImgBaseAdjustSelect',2},{'ToggleEquip','RoleInfoPreview/toggles/ToggleEquip',2},{'ImgEquipNormal','RoleInfoPreview/toggles/ToggleEquip/ImgEquipNormal',2},{'ImgEquipSelect','RoleInfoPreview/toggles/ToggleEquip/ImgEquipSelect',2},{'ImgBlueprintTitle','RoleInfoPreview/ImgBlueprintTitle',2},{'XiangxiPanel','XiangxiPanel',2},{'Img_Tanchuangdi01','XiangxiPanel/Img_Tanchuangdi',2},{'Content','XiangxiPanel/XiangxiScroll/Mask/Content',2},{'Img_Zhiyejieshao','XiangxiPanel/XiangxiScroll/Mask/Content/Img_Zhiyejieshao',2},{'Img_Shuxingjieshao','XiangxiPanel/XiangxiScroll/Mask/Content/Img_Shuxingjieshao',2},{'Img_Biaotixian','XiangxiPanel/Img_Biaotixian',2},{'Img_Xian201','XiangxiPanel/Img_Xian2',2},{'Img_Xian101','XiangxiPanel/Img_Xian1',2},{'Image','Image',2},
        -- Text 列表
        {'DefNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Def/DefNameTxt',3},{'RoleStarPanel','RoleInfoPreview/BasePanel/RoleStarPanel',3},{'RoleLvPanel','RoleInfoPreview/BasePanel/RoleLvPanel',3},{'AdjustPos','RoleInfoPreview/BasePanel/AdjustPos',3},{'InitPos','RoleInfoPreview/BasePanel/InitPos',3},{'Adjust','RoleInfoPreview/BasePanel/Adjust',3},{'PanelTitleText','XiangxiPanel/PanelTitleText',3},
        -- Slider 列表
        {'Slider','RoleInfoPreview/BasePanel/RoleLvPanel/Slider',5},
        -- UITemplate 列表
        {'BlueprintTotalPropItem','RoleInfoPreview/BlueprintPanel/ScrollTotalProp/BlueprintTotalPropItem',10},{'ChangeExceedEquipPanel','RoleInfoPreview/ChangeExceedEquipPanel',10},
        -- Toggle 列表
        {'ToggleBlueprint01','RoleInfoPreview/toggles/ToggleBlueprint',13},{'ToggleBase01','RoleInfoPreview/toggles/ToggleBase',13},{'ToggleBaseAdjust01','RoleInfoPreview/toggles/ToggleBaseAdjust',13},{'ToggleEquip01','RoleInfoPreview/toggles/ToggleEquip',13},
        -- LoopScrollRect 列表
        {'ScrollTotalProp01','RoleInfoPreview/BlueprintPanel/ScrollTotalProp',18},
        -- TextMeshProUGUI 列表
        {'HpNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Hp/HpNameTxt',20},{'HPInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Hp/HPInfoTxt',20},{'AtkNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Atk/AtkNameTxt',20},{'AtkInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Atk/AtkInfoTxt',20},{'ZhiyuanNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Zhiyuan/ZhiyuanNameTxt',20},{'ZhiYuanInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Zhiyuan/ZhiYuanInfoTxt',20},{'DefInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Def/DefInfoTxt',20},{'BaojiNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoji/BaojiNameTxt',20},{'BaojiInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoji/BaojiInfoTxt',20},{'BaoShangNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoshang/BaoShangNameTxt',20},{'BaoshangInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Baoshang/BaoshangInfoTxt',20},{'MinjieNameTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Mingjie/MinjieNameTxt',20},{'MinjieInfoTxt','RoleInfoPreview/BasePanel/RoleInfoPanel/Mingjie/MinjieInfoTxt',20},{'Text_LV','RoleInfoPreview/BasePanel/RoleLvPanel/Text_LV',20},{'Text_Dengji','RoleInfoPreview/BasePanel/RoleLvPanel/Text_Dengji',20},{'Text(TMP)','RoleInfoPreview/BasePanel/Adjust/Btn_Cancel/Text (TMP)',20},{'Text(TMP)01','RoleInfoPreview/BasePanel/Adjust/Btn_Confirm/Text (TMP)',20},{'Text(TMP)02','RoleInfoPreview/BasePanel/Adjust/Btn_Gray/Text (TMP)',20},{'Text','RoleInfoPreview/BasePanel/Img_LvNotSave/Text',20},{'Text01','RoleInfoPreview/BasePanel/Img_LvSaved/Text',20},{'TextTitle','RoleInfoPreview/toggles/ToggleBlueprint/ImgBlueprintNormal/TextTitle',20},{'TextTitle01','RoleInfoPreview/toggles/ToggleBlueprint/ImgBlueprintSelect/TextTitle',20},{'TextTitle02','RoleInfoPreview/toggles/ToggleBase/ImgBaseNormal/TextTitle',20},{'TextTitle03','RoleInfoPreview/toggles/ToggleBase/ImgBaseSelect/TextTitle',20},{'TextTitle04','RoleInfoPreview/toggles/ToggleBaseAdjust/ImgBaseAdjustNormal/TextTitle',20},{'TextTitle05','RoleInfoPreview/toggles/ToggleBaseAdjust/ImgBaseAdjustSelect/TextTitle',20},{'TextTitle06','RoleInfoPreview/toggles/ToggleEquip/ImgEquipNormal/TextTitle',20},{'TextTitle07','RoleInfoPreview/toggles/ToggleEquip/ImgEquipSelect/TextTitle',20},{'TextTitle08','RoleInfoPreview/ImgBlueprintTitle/TextTitle',20},
    }
end
-- Code Auto Create End
function M:OnInit()
    self.RoleInfoPreview().gameObject:SetActive(false)
    self.XiangxiPanel().gameObject:SetActive(false)
    self.Star().gameObject:SetActive(false)
    self.StarAwaken().gameObject:SetActive(false)
    self.Slider().minValue = 1
    ---当前页签
    self.PageType = ""
    ---当前人物属性
    self.CurHero = nil
    ---是否觉醒 预览页的可变换
    self.IsAwaken = false
    ---是否觉醒 调整页的不可变
    self.IsAdjustAwaken = false
    ---当前等级(基础页)
    self.CurLv = 1
    ---当前等级(调整页)
    self.CurAdjustLv = 1
    ---当前星级(基础页)
    self.CurStarLv = 3
    ---当前星级(调整页)
    self.CurAdjustStarLv = 3
    ---该角色的最低星级
    self.MinStarLv = 1
    ---当前最大等级
    self.CurMaxLv = 100
    ---星数组
    self.unAwakenStar = {}
    ---觉醒星数组
    self.onAwakenStar = {}

    self.IsBasePage = false --base/adjust 只分辨基础页和调整页
    self.HasClick = false
    self.initHeroAttr = nil
    self.BtnType = {
        ---觉醒按钮
        BtnAwanken = 1,
        ---升星按钮
        BtnStarUp = 2,
        ---降星按钮
        BtnStarDown = 3,
        ---升级按钮
        BtnLvUp = 4,
        ---降级按钮
        BtnLvDown = 5,
        ---纯刷新
        Refresh = 6,
    }
    
    ---按钮初始化
    self:InitButton()
end

function M:InitButton()
    Event.Add("BackKey", Handle(self, self.OnBackKey))
    ---点击周边
    UIEvent.LuaClick(self.BlurMask().gameObject,function()
        Event.Remove("BackKey", Handle(self, self.OnBackKey))
        MgrUI.ClosePop(self.Uid)
    end)
    ---觉醒按钮
    UIEvent.LuaClick(self.Btn_Xihuan().gameObject,function()
        self:OnChangeAttr(self.BtnType.BtnAwanken)
    end)
    ---星级调整按钮
    UIEvent.LuaClick(self.Btn_StarLvUpLight().gameObject,function()
        self:OnChangeAttr(self.BtnType.BtnStarUp)
    end)
    UIEvent.LuaClick(self.Btn_StarLvDownLight().gameObject,function()
        self:OnChangeAttr(self.BtnType.BtnStarDown)
    end)
    ---等级调整按钮
    UIEvent.LuaClick(self.Btn_LvUpLight().gameObject,function()
        self:OnChangeAttr(self.BtnType.BtnLvUp)
    end)
    UIEvent.LuaClick(self.Btn_LvDownLight().gameObject,function()
        self:OnChangeAttr(self.BtnType.BtnLvDown)
    end)
    ---还原按钮
    UIEvent.LuaClick(self.Btn_Cancel().gameObject,function()
        self:CancelAdjust()
    end)
    ---确定调整按钮
    UIEvent.LuaClick(self.Btn_Confirm().gameObject,function()
        self:ConfrimAdjust()
    end)
    ---灰色调整按钮
    UIEvent.LuaClick(self.Btn_Gray().gameObject,function()
        self:ConfrimAdjust()
    end)
    ---滑动条
    Tools.OnSliderValueChange(self.Slider(),function()        
        if self.IsBasePage then
            self.CurLv = math.ceil(self.Slider().value)
            self:ChangeSaveTip()
        else
            self.CurAdjustLv = math.ceil(self.Slider().value)
            self:ChangeSaveTip()
        end
        local localLv = self.IsBasePage and self.CurLv or self.CurAdjustLv
        local localstar = self.IsBasePage and self.CurStarLv or self.CurAdjustStarLv
        local localisAwaken = self.IsBasePage and self.IsAwaken or self.IsAdjustAwaken
        self:SwitchBtnState(2)
        local tCurHeroAttr = ReadData.GetRoleAttr(self.CurHero.id, localLv, localstar, 0, localisAwaken)
        self:UpdataRoleInfo(tCurHeroAttr, localisAwaken)
    end)
    Tools.ToggleValueChange(self.ToggleBlueprint01(), function(isOn)
        if isOn then
            self:OnToggleClicked(1)
        end
    end);
    Tools.ToggleValueChange(self.ToggleBase01(), function(isOn)
        if isOn then
            self:OnToggleClicked(2)
        end
    end);
    Tools.ToggleValueChange(self.ToggleBaseAdjust01(), function(isOn)
        if isOn then
            self:OnToggleClicked(3)
        end
    end);
    Tools.ToggleValueChange(self.ToggleEquip01(), function(isOn)
        if isOn then
            self:OnToggleClicked(4)
        end
    end);
    self.ToggleBlueprint01().isOn = true
    self:OnToggleClicked(1)
    self.ScrollTotalProp01():SetLuaCellEvent(Handle(self, self.OnTotalPropItemRender))
    self:GetRectPos()
end

--获取RoleLvPanel的recttransform和两个位置
function M:GetRectPos()
    self.AdjustPosValue = self.AdjustPos():GetComponent("RectTransform").anchoredPosition
    self.initPosValue = self.InitPos():GetComponent("RectTransform").anchoredPosition
    self.RoleLvPanelRect = self.RoleLvPanel():GetComponent("RectTransform")
end

function M:OnToggleClicked(index)
    local isBlue = index == 1
    local isBase = index == 2
    local isAdjust = index == 3
    local isEquip = index == 4
    self.ImgBaseNormal().gameObject:SetActive(not isBase)
    self.ImgBaseSelect().gameObject:SetActive(isBase)
    self.ImgBaseAdjustNormal().gameObject:SetActive(not isAdjust)
    self.ImgBaseAdjustSelect().gameObject:SetActive(isAdjust)
    self.ImgBlueprintNormal().gameObject:SetActive(not isBlue)
    self.ImgBlueprintSelect().gameObject:SetActive(isBlue)
    self.ImgEquipNormal().gameObject:SetActive(not isEquip)
    self.ImgEquipSelect().gameObject:SetActive(isEquip)
    
    self.BasePanel().gameObject:SetActive(isBase or isAdjust)
    self.BlueprintPanel().gameObject:SetActive(isBlue)
    self.ChangeExceedEquipPanel().gameObject:SetActive(isEquip)
    --self.ChangeExceedEquipPanel():SetData({  })

    if isBase then
        self.IsBasePage = true
        self.RoleLvPanelRect.anchoredPosition = self.initPosValue
    end
    if isAdjust then
        self.IsBasePage = false
        self.RoleLvPanelRect.anchoredPosition = self.AdjustPosValue
    end
    self.Adjust().gameObject:SetActive(isAdjust)
    self.RoleStarPanel().gameObject:SetActive(isBase)
    if (isBase or isAdjust) and (self.CurStarLv ~= self.CurAdjustStarLv or self.CurLv ~= self.CurAdjustLv) then --如果进入 基础/调整页
        self.Slider().value = self.IsBasePage and self.CurLv or self.CurAdjustLv
        self:OnChangeAttr(self.BtnType.Refresh)
    end
end

function M:OnTotalPropItemRender(trans, idx)
    trans:GetComponent("UITemplate"):SetData({self.m_totalProps[idx], idx});
end

function M:OnBackKey()
    if not MgrUI.IsPopOpenOutSelf(self.Uid.Name) then
        Event.Remove("BackKey", Handle(self, self.OnBackKey))
        MgrUI.ClosePop(self.Uid)
    end
end

function M:OnShow(args)
    self.PageType = args[1]
    
    if self.PageType == "IconDetails" then
        ---图标介绍
        self.XiangxiPanel().gameObject:SetActive(true)
    elseif self.PageType == "RoleInfo" then
        ---成长预览
        self.RoleInfoPreview().gameObject:SetActive(true)
        
        self.CurHero = args[2]
        self.IsAwaken = self.CurHero.awaken
        self.IsAdjustAwaken = self.CurHero.awaken
        
        self.CurLv = self.CurHero.level
        self.CurAdjustLv = self.CurHero.level
        self.CurStarLv = self.CurHero.star
        self.CurAdjustStarLv = self.CurHero.star
        local tCurHeroAttr = self.CurHero:GetHeroAttr()
        self.MinStarLv = tCurHeroAttr.MinStart

        self:InitRoleInfo(tCurHeroAttr)
        self:UpdataRoleInfo(tCurHeroAttr,self.IsAwaken)
        
        self:SwitchBtnState(1)
        self:SwitchBtnState(2)

        local tempRole = ReadData.CreatRole(tCurHeroAttr.ID, tCurHeroAttr.SkinID, tCurHeroAttr.LV, tCurHeroAttr.StartLV, 0, tCurHeroAttr.IsAwaken, self.CurHero.favor);
        self.m_totalProps = BlueprintViewModel.CalcHeroProps(tempRole);
        self.ScrollTotalProp01().totalCount = #self.m_totalProps;
        self.ScrollTotalProp01():RefillCells();
        local isShowImgBlueprintTitle = args[3]
        self.toggles().gameObject:SetActive(not isShowImgBlueprintTitle)
        self.ImgBlueprintTitle().gameObject:SetActive(isShowImgBlueprintTitle)

        local specialGear = EquipControl.GetSingleSpecialEquip(self.CurHero.id)
        self.ToggleEquip().gameObject:SetActive(specialGear ~= nil and specialGear.evolutionPhase ~= 0)
        if specialGear ~= nil then
            self.ChangeExceedEquipPanel():SetData({self.CurHero})            
        end
        self:ChangeSaveTip()
    end
end

function M:InitRoleInfo(_att)
    ---判断是否为支援角色
    local isOccupation = _att.Occupation == 4
    self.Zhiyuan().gameObject:SetActive(isOccupation)
    self.Atk().gameObject:SetActive(not isOccupation)
    for i = 1, _att.MaxStart do
        ---预创建星
        self.unAwakenStar[i] = self:CreatStar(self.StarPanel(), self.Star())
        ---预创建觉醒星
        self.onAwakenStar[i] = self:CreatStar(self.StarPanel(), self.StarAwaken())
    end
    ---觉醒按钮图
    self.StarAwaken01().gameObject:SetActive(self.CurHero.awaken)
    self.StarAwaken_hui().gameObject:SetActive(not self.CurHero.awaken)
end

function M:UpdataRoleInfo(_attr,_isAwaken)
    ---角色名等信息
    self.CurMaxLv = _attr.LvMax
    self.Slider().maxValue = self.CurMaxLv
    self.Text_Dengji().text = (_attr.LV <= _attr.LvMax and _attr.LV or _attr.LvMax) .. "/" .. _attr.LvMax
    self.Slider().value = _attr.LV
    if tonumber(_attr.HP) >= 1000000 then
        self.HPInfoTxt().text = (self.GetMillionNumInfo(_attr.HP)) .. "M"
    else
        self.HPInfoTxt().text = math.floor(_attr.HP)
    end
    ---角色属性信息
    self.AtkInfoTxt().text = "" .. math.floor(_attr.RealAtk)
    self.ZhiYuanInfoTxt().text = "" .. math.floor(self:GetInfoCorrect(_attr.RealSuppart)) .. "%"
    self.DefInfoTxt().text = "" .. math.floor((self:GetInfoCorrect(_attr.RealDef))) .. "%"
    self.MinjieInfoTxt().text = "" .. math.floor((self:GetInfoCorrect(_attr.RealAgile))) .. "%"
    self.BaojiInfoTxt().text = "" .. math.floor((self:GetInfoCorrect(_attr.RealCrit))) .. "%"
    self.BaoshangInfoTxt().text = "" .. math.floor((self:GetInfoCorrect(_attr.RealCritDmg))) .. "%"
    
    ---设置星
    for i = 1, #self.unAwakenStar do
        self.unAwakenStar[i].gameObject:SetActive(i <= _attr.StartLV and not _isAwaken)
        ---未觉醒星
        self.onAwakenStar[i].gameObject:SetActive(i <= _attr.StartLV and _isAwaken)     ---觉醒星
    end
    local isGray = self.CurAdjustLv > self.CurHero.heroMaxLevel
    self.Btn_Confirm().gameObject:SetActive(not isGray)
    self.Btn_Gray().gameObject:SetActive(isGray)
end

function M:OnChangeAttr(_btnType)    
    local tReset = false
    local localLv = self.IsBasePage and self.CurLv or self.CurAdjustLv
    --local localstar = self.IsBasePage and self.CurStarLv or self.CurAdjustStarLv --只有基础页能调星级，这里不用控制
    if self.BtnType.BtnAwanken == _btnType then
        ---觉醒切换
        if self.CurStarLv < self.CurHero.awakenStar then
            MgrUI.Pop(UID.PopTip_UI, { string.format(MgrLanguageData.GetLanguageByKey("character_awake_tips1"),self.CurHero.awakenStar), 1 }, true)
            return
        end
        self.IsAwaken = not self.IsAwaken
        self.StarAwaken01().gameObject:SetActive(self.IsAwaken)
        self.StarAwaken_hui().gameObject:SetActive(not self.IsAwaken)
        --self:SwitchBtnState(1)
        tReset = true
    elseif self.BtnType.BtnStarUp == _btnType then
        ---升星
        if self.CurStarLv >= #self.unAwakenStar then
            return
        end
        self.CurStarLv = self.CurStarLv + 1
        --self:SwitchBtnState(1)
        tReset = true
    elseif self.BtnType.BtnStarDown == _btnType then
        ---降星
        if self.CurStarLv <= 1 then
            return
        end
        self.CurStarLv = self.CurStarLv - 1
        --self:SwitchBtnState(1)
        tReset = true
    elseif self.BtnType.BtnLvUp == _btnType then
        ---升级
        if self.IsBasePage then
            if self.CurLv >= self.CurMaxLv then
                return
            end
            self.CurLv = self.CurLv + 1
        else
            if self.CurAdjustLv >= self.CurMaxLv then
                return
            end
            self.CurAdjustLv = self.CurAdjustLv + 1
            --self:ChangeSaveTip()
        end
        self.Slider().value = localLv
    elseif self.BtnType.BtnLvDown == _btnType then
        ---降级
        if self.IsBasePage then
            if self.CurLv <= 1 then
                return
            end
            self.CurLv = self.CurLv - 1
        else
            if self.CurAdjustLv <= 1 then
                return
            end
            self.CurAdjustLv = self.CurAdjustLv - 1
            --self:ChangeSaveTip()
        end
        self.Slider().value = localLv
    end
    
    localLv = self.IsBasePage and self.CurLv or self.CurAdjustLv
    local localstar = self.IsBasePage and self.CurStarLv or self.CurAdjustStarLv
    local localisAwaken = self.IsBasePage and self.IsAwaken or self.IsAdjustAwaken    
    local tCurHeroAttr = ReadData.GetRoleAttr(self.CurHero.id, localLv, localstar, 0, localisAwaken)
    self:UpdataRoleInfo(tCurHeroAttr, localisAwaken)
    ---刷新按钮状态
    if tReset then
        self:SwitchBtnState(1)
        self:SwitchBtnState(2)
    end
end
---切换按钮高光低光
function M:SwitchBtnState(_BtnType)
    if _BtnType == 1 then
        if self.CurStarLv >= #self.unAwakenStar then
            Tools.ObjSetLastSibling(self.Btn_StarLvUp().gameObject)
            Tools.ObjSetLastSibling(self.Btn_StarLvDownLight().gameObject)
        elseif (not self.IsAwaken and self.CurStarLv <= self.MinStarLv) or (self.IsAwaken and self.CurStarLv <= self.CurHero.awakenStar) then
            Tools.ObjSetLastSibling(self.Btn_StarLvDown().gameObject)
            Tools.ObjSetLastSibling(self.Btn_StarLvUpLight().gameObject)
        else
            Tools.ObjSetLastSibling(self.Btn_StarLvUpLight().gameObject)
            Tools.ObjSetLastSibling(self.Btn_StarLvDownLight().gameObject)
        end
    elseif _BtnType == 2 then
        local localLv = self.IsBasePage and self.CurLv or self.CurAdjustLv
        if localLv >= self.CurMaxLv then
            Tools.ObjSetLastSibling(self.Btn_LvUp().gameObject)
            Tools.ObjSetLastSibling(self.Btn_LvDownLight().gameObject)
        elseif localLv <= 1 then
            Tools.ObjSetLastSibling(self.Btn_LvDown().gameObject)
            Tools.ObjSetLastSibling(self.Btn_LvUpLight().gameObject)
        else
            Tools.ObjSetLastSibling(self.Btn_LvUpLight().gameObject)
            Tools.ObjSetLastSibling(self.Btn_LvDownLight().gameObject)
        end
    end
end
--创建星星
function M:CreatStar(_Root, _Prefab)
    local tempObj = GameObject.Instantiate(_Prefab, _Root.transform)
    tempObj.gameObject:SetActive(true)
    tempObj.transform.localPosition = Vector3(tempObj.transform.localPosition.x, tempObj.transform.localPosition.y, 0)
    
    return tempObj
end
---取整人物信息
function M:GetInfoCorrect(_Data)
    -- statements
    local tempInt1 = 0
    local tempInt2 = 0
    local tempData = 0
    tempInt1, tempInt2 = math.modf((_Data * 10000) / 1)
    tempData = tempInt1 / 100
    return tempData
end

--确定调整
function M:ConfrimAdjust()
    self:HeroAdjust(self.CurAdjustLv)
end

--还原等级调整
function M:CancelAdjust()
    if self.CurHero.heroMaxLevel == self.CurHero.level and self.CurHero.heroMaxLevel == self.CurAdjustLv then --等级没变，不用发消息
        return
    end
    self.CurAdjustLv = self.CurHero.heroMaxLevel
    self:ChangeSaveTip()
    local tCurHeroAttr = ReadData.GetRoleAttr(self.CurHero.id, self.CurAdjustLv, self.CurAdjustStarLv, 0, self.IsAdjustAwaken)
    self:UpdataRoleInfo(tCurHeroAttr, localisAwaken)
end

--
function M:HeroAdjust(adjustLv)
    if adjustLv == self.CurHero.level then --等级没变，不用发消息
        return
    end
    if adjustLv > self.CurHero.heroMaxLevel then --等级过高，取最高等级
        MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("ui_lvadj_title_03"),1},true)
        adjustLv = self.CurHero.heroMaxLevel
        if adjustLv == self.CurHero.level then --取最高等级后，正好等于当前等级，那也不发消息，只刷新界面
            self.CurAdjustLv = self.CurHero.level
            self:ChangeSaveTip()
            local tCurHeroAttr = ReadData.GetRoleAttr(self.CurHero.id, self.CurAdjustLv, self.CurAdjustStarLv, 0, self.IsAdjustAwaken)
            self:UpdataRoleInfo(tCurHeroAttr, localisAwaken)
            return
        end
    end
    
    --这里发一个服务器消息，确定调整
    local ClientChangeHeroLevelStarReq = {
        heroID = self.CurHero.id,
        heroLevel = adjustLv,
        heroStar = self.CurHero.star,
    }
    local bytes = assert(pb.encode('PBClient.ClientChangeHeroLevelStarReq', ClientChangeHeroLevelStarReq))
    MgrNet.SendReq(MID.CLIENT_CHANGE_HERO_LEVEL_STAR_REQ, bytes,0,nil,function(buffer,tag)
        local ack = assert(pb.decode('PBClient.ClientChangeHeroLevelStarAck', buffer));
        print("RoleInfoPreviewPop.ClientChangeHeroLevelStarAck. errNo: " .. ack.errNo);
    end,function(buffer,tag)
        local ntf = assert(pb.decode('PBClient.ClientChangeHeroLevelStarNTF', buffer));
        -- 职业数据
        print("RoleInfoPreviewPop.ClientChangeHeroLevelStarNTF: "..buffer);
        HeroControl.PushSingleHeroData(ntf.heroInfo)
        
        self.CurAdjustLv = self.CurHero.level
        self:ChangeSaveTip()
        
        local tCurHeroAttr = ReadData.GetRoleAttr(self.CurHero.id, self.CurAdjustLv, self.CurAdjustStarLv, 0, self.IsAdjustAwaken)
        self:UpdataRoleInfo(tCurHeroAttr, localisAwaken)
        Event.Go("UpdataDetailPanel")
    end)
end

--切换 已保存/未保存 tip
function M:ChangeSaveTip()
    if self.IsBasePage then --基础页不显示
        self.Img_LvNotSave().gameObject:SetActive(false)
        self.Img_LvSaved().gameObject:SetActive(false)
        return
    end
    local equal = (self.CurHero.level == self.CurHero.heroMaxLevel) and (self.CurHero.level == self.CurAdjustLv)
    if equal then --当前角色等级 == 角色当前真实最大等级
        self.Img_LvNotSave().gameObject:SetActive(false)
        self.Img_LvSaved().gameObject:SetActive(false)
        return
    end
    local saved = self.CurHero.level == self.CurAdjustLv
    self.Img_LvNotSave().gameObject:SetActive(not saved)
    self.Img_LvSaved().gameObject:SetActive(saved)
end

function M:OnClose()
    Event.Remove("BackKey", Handle(self, self.OnBackKey))
    MgrTimer.Cancel("SliderListen")
end

return M