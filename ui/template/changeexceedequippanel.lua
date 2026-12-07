-- Code Auto Create Begin
local M = Class('ChangeExceedEquipPanel', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/ChangeExceedEquipPanel.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'bg','bg',2},{'Img_NotSave','Img_NotSave',2},{'Img_Saved','Img_Saved',2},{'equipAttrItem','Obj_OpenExceed/EquipInfoParent/equipAttrItem',2},{'Background','Obj_OpenExceed/EquipLvParent/Slider/Background',2},{'Fill','Obj_OpenExceed/EquipLvParent/Slider/Fill Area/Fill',2},{'Handle','Obj_OpenExceed/EquipLvParent/Slider/Handle Slide Area/Handle',2},{'Handle(1)','Obj_OpenExceed/EquipLvParent/Slider/Handle Slide Area/Handle/Handle (1)',2},{'Btn_LvDownLight','Obj_OpenExceed/EquipLvParent/Btn_LvDownLight',2},{'-(hei)2','Obj_OpenExceed/EquipLvParent/Btn_LvDownLight/-(hei)2',2},{'Btn_LvDown','Obj_OpenExceed/EquipLvParent/Btn_LvDown',2},{'-(hui)2','Obj_OpenExceed/EquipLvParent/Btn_LvDown/-(hui)2',2},{'Btn_LvUpLight','Obj_OpenExceed/EquipLvParent/Btn_LvUpLight',2},{'+(hei)2','Obj_OpenExceed/EquipLvParent/Btn_LvUpLight/+(hei)2',2},{'Btn_LvUp','Obj_OpenExceed/EquipLvParent/Btn_LvUp',2},{'+(hui)2','Obj_OpenExceed/EquipLvParent/Btn_LvUp/+(hui)2',2},{'EquipSkillParent','Obj_OpenExceed/EquipSkillParent',2},{'Img_Skill1Unlock','Obj_OpenExceed/EquipSkillParent/Img_Skill1Unlock',2},{'Img_Dot','Obj_OpenExceed/EquipSkillParent/Img_Skill1Unlock/Img_Dot',2},{'Img_Skill2Unlock','Obj_OpenExceed/EquipSkillParent/Img_Skill2Unlock',2},{'Img_Dot01','Obj_OpenExceed/EquipSkillParent/Img_Skill2Unlock/Img_Dot',2},{'Img_Skill2Lock','Obj_OpenExceed/EquipSkillParent/Img_Skill2Lock',2},{'Img_Lock','Obj_OpenExceed/EquipSkillParent/Img_Skill2Lock/Img_Lock',2},{'Obj_CloseExceed','Obj_CloseExceed',2},{'Btn_Change','btns/Btn_Change',2},{'Img_Open','btns/Btn_Change/Img_Open',2},{'Img_Close','btns/Btn_Change/Img_Close',2},{'Btn_Cancel','btns/Btn_Cancel',2},{'Btn_Confirm','btns/Btn_Confirm',2},{'Btn_Gray','btns/Btn_Gray',2},{'line','btns/line',2},
        -- Text 列表
        {'Obj_OpenExceed','Obj_OpenExceed',3},{'EquipInfoParent','Obj_OpenExceed/EquipInfoParent',3},{'EquipLvParent','Obj_OpenExceed/EquipLvParent',3},{'Skill1UnlockText','Obj_OpenExceed/EquipSkillParent/Img_Skill1Unlock/Skill1UnlockText',3},{'Skill2UnlockText','Obj_OpenExceed/EquipSkillParent/Img_Skill2Unlock/Skill2UnlockText',3},{'Skill2LockText','Obj_OpenExceed/EquipSkillParent/Img_Skill2Lock/Skill2LockText',3},{'btns','btns',3},
        -- Slider 列表
        {'Slider','Obj_OpenExceed/EquipLvParent/Slider',5},
        -- UITemplate 列表
        {'ChangeExceedEquipPanel','/',10},{'equipAttrItem01','Obj_OpenExceed/EquipInfoParent/equipAttrItem',10},
        -- TextMeshProUGUI 列表
        {'Text','Img_NotSave/Text',20},{'Text01','Img_Saved/Text',20},{'Text_PhaseTitle','Obj_OpenExceed/EquipLvParent/Text_PhaseTitle',20},{'Text_Phase','Obj_OpenExceed/EquipLvParent/Text_Phase',20},{'Text_LVTitle','Obj_OpenExceed/EquipLvParent/Text_LVTitle',20},{'Text_LV','Obj_OpenExceed/EquipLvParent/Text_LV',20},{'Text02','Obj_CloseExceed/Text',20},{'exceedTitle','btns/exceedTitle',20},{'Txt_Open','btns/Btn_Change/Img_Open/Txt_Open',20},{'Txt_Close','btns/Btn_Change/Img_Open/Txt_Close',20},{'Txt_Open01','btns/Btn_Change/Img_Close/Txt_Open',20},{'Txt_Close01','btns/Btn_Change/Img_Close/Txt_Close',20},{'Text(TMP)','btns/Btn_Cancel/Text (TMP)',20},{'Text(TMP)01','btns/Btn_Confirm/Text (TMP)',20},{'Text(TMP)02','btns/Btn_Gray/Text (TMP)',20},
    }
end
-- Code Auto Create End
function M:OnInit()
    self.MaxLv = 0
    self.Slider().minValue = 1

    --当前等级
    self.CurHero = nil
    self.SpecialGear = nil
    self.CurPhase = 0
    self.CurLv = 0
    self.MIDLV = 30 --中间等级,1阶段30+1后是2阶段30级

    self.items = {}

    ---还原按钮
    UIEvent.LuaClick(self.Btn_Cancel().gameObject, function()
        self:CancelAdjust()
    end)

    ---确定调整按钮
    UIEvent.LuaClick(self.Btn_Confirm().gameObject, function()
        self:ConfrimAdjust()
    end)
    
    ---灰色调整按钮
    UIEvent.LuaClick(self.Btn_Gray().gameObject,function()
        self:ConfrimAdjust()
    end)
    
    --超限装备开关
    UIEvent.LuaClick(self.Btn_Change().gameObject, function()
        HeroControl.SetSEquipOff(self.CurHero.id, not self.CurHero.sEquipOff, function()
            self:RefreshExceed()
            Event.Go("UpdataDetailPanel")
        end)
    end)

    ---等级调整按钮
    UIEvent.LuaClick(self.Btn_LvUpLight().gameObject, function()
        self:ChangePhaseLv(self.BtnType.BtnLvUp)
    end)

    UIEvent.LuaClick(self.Btn_LvDownLight().gameObject, function()
        self:ChangePhaseLv(self.BtnType.BtnLvDown)
    end)

    ---滑动条
    Tools.OnSliderValueChange(self.Slider(), function()

        local sliderNum = math.ceil(self.Slider().value)
        if sliderNum <= self.MIDLV then
            self.CurPhase = 1
            self.CurLv = sliderNum
        else
            self.CurPhase = 2
            self.CurLv = sliderNum - 1
        end

        self:RefreshInfo()
    end)

    self.BtnType = {
        ---升级按钮
        BtnLvUp = 1,
        ---降级按钮
        BtnLvDown = 2,
        --只刷新界面
        BtnRefresh = 3,
    }
end

function M:OnUpdateUI(pdata)
    self.CurHero = pdata[1]
    if self.CurHero ~= nil then
        self.SpecialGear = EquipControl.GetSingleSpecialEquip(self.CurHero.id)
        self.Slider().maxValue = self.SpecialGear:MaxLevel() + 1
        self.CurLv = self.SpecialGear.evolutionLevel
        self.CurPhase = self.SpecialGear.evolutionPhase
        self:UpdataPhaseLvText(self.CurPhase, self.CurLv)
        self:ChangePhaseLv(self.BtnType.BtnRefresh)
        self:ShowEquipAttr()
        self:RefreshExceed()
        self:SwitchBtnState()
        self:SetSkillName()
        self:ChangeSaveTip()
    end
end

---切换按钮高光低光
function M:SwitchBtnState()
    if self.CurLv >= self.SpecialGear:MaxLevel() then
        Tools.ObjSetLastSibling(self.Btn_LvUp().gameObject)
        Tools.ObjSetLastSibling(self.Btn_LvDownLight().gameObject)
    elseif self.CurLv <= 1 then
        Tools.ObjSetLastSibling(self.Btn_LvUpLight().gameObject)
        Tools.ObjSetLastSibling(self.Btn_LvDown().gameObject)
    else
        Tools.ObjSetLastSibling(self.Btn_LvUpLight().gameObject)
        Tools.ObjSetLastSibling(self.Btn_LvDownLight().gameObject)
    end
end

--修改Phase/Lv
function M:ChangePhaseLv(_btnType)
    if self.BtnType.BtnLvDown == _btnType then
        if self.CurPhase == 2 and self.CurLv == self.MIDLV then
            --减等级时，如果2阶30级，减一下变成1阶30级
            self.CurPhase = 1
        else
            if self.CurLv > 1 then
                self.CurLv = self.CurLv - 1
            end
        end
    elseif self.BtnType.BtnLvUp == _btnType then
        if self.CurPhase == 1 and self.CurLv == self.MIDLV then
            --加等级时，如果1阶30级，减一下变成2阶30级
            self.CurPhase = 2
        else
            if self.CurLv < self.SpecialGear:MaxLevel() then
                self.CurLv = self.CurLv + 1
            end
        end
    --elseif self.BtnType.BtnRefresh == _btnType then
    --    --不用执行
    end
    self:SetSliderValue(self.CurLv)
end

--设置滑动条value
function M:SetSliderValue(lv)
    print("当前等级：" .. lv .. "当前阶段：" .. self.CurPhase)
    if self.CurPhase == 2 and lv >= self.MIDLV then
        self.Slider().value = lv + 1
    else
        self.Slider().value = lv
    end
end

--刷新界面信息
function M:UpdataPhaseLvText(phase, lv)
    self.Text_Phase().text = phase
    self.Text_LV().text = lv .. "/" .. self.SpecialGear:MaxLevel()
end

--刷新技能显示
function M:ChangeSkills(evolutionPhase)
    --local isShowOne = evolutionPhase >= 1
    local isShowTwo = evolutionPhase >= 2
    --self.Img_Skill1Unlock().gameObject:SetActive(isShowOne)
    --self.Img_Skill1Lock().gameObject:SetActive(not isShowOne)
    self.Img_Skill2Unlock().gameObject:SetActive(isShowTwo)
    self.Img_Skill2Lock().gameObject:SetActive(not isShowTwo)
end

--设置技能名
function M:SetSkillName()
    self.advanceSkillStr = self.SpecialGear:GetAllAdvanceSkill()
    self.newSkills = {}
    if next(self.advanceSkillStr) ~= nil then
        local tempRole = self.CurHero:GetHeroAttr()
        local skillIndex = self.SpecialGear:GetAdvanceSkillNum()
        for _, skillList in pairs(self.advanceSkillStr) do
            for i, str in ipairs(skillList) do
                local realStr = BattleRole.RealSkillStr(str, tempRole.ShowSkillLV, tempRole, skillIndex)
                tempRole["Skill_" .. skillIndex .. "_IsSLv"] = false
                tempRole["Skill_" .. skillIndex .. "Fml"] = JNStrTool.StrArrArr("@", realStr, { "{", "}", "," })
                tempRole["Skill_" .. skillIndex] = BattleRole.SubSkillLvReal2(tempRole["Skill_" .. skillIndex .. "Fml"], tempRole.ShowSkillLV)
                BattleRole.CreatAllSkill(tempRole)
                table.insert(self.newSkills, tempRole["Skill_" .. skillIndex .. "_example"])
            end
        end
    end
    local skillIndex = 0
    for i, v in ipairs(self.newSkills) do
        local tSkillSimple = SkillDetailControl.GetSkillData(self.CurHero.id, v[1].Id)
        local tMarkLv = tSkillSimple.UnlockLv[1]
        if skillIndex == 0 then
            self.Skill1UnlockText().text = tSkillSimple.GroupName[tMarkLv]
        elseif skillIndex == 1 then
            self.Skill2UnlockText().text = tSkillSimple.GroupName[tMarkLv]
            self.Skill2LockText().text = tSkillSimple.GroupName[tMarkLv]
        end
        skillIndex = skillIndex + 1
    end
end

--确定调整
function M:ConfrimAdjust()
    self:EquipAdjust(self.CurPhase, self.CurLv)
end

--还原等级调整
function M:CancelAdjust()
    if self.CurLv == self.SpecialGear.evolutionMaxLevel and self.CurPhase == self.SpecialGear.evolutionMaxPhase then --等级没变，不用发消息
        return
    end
    self.CurLv = self.SpecialGear.evolutionMaxLevel
    self.CurPhase = self.SpecialGear.evolutionMaxPhase
    self:RefreshInfo()
    self:SetSliderValue(self.CurLv)
end

--
function M:EquipAdjust(adjustPhase, adjustLv)
    if adjustPhase == self.SpecialGear.evolutionPhase and adjustLv == self.SpecialGear.evolutionLevel then
        --阶段、等级没变，不用发消息
        return
    end
    if adjustPhase == 0 or adjustLv == 0 then
        --不能0级啊兄弟
        return
    end
    
    if adjustPhase > self.SpecialGear.evolutionMaxPhase or adjustLv > self.SpecialGear.evolutionMaxLevel then
        MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("ui_lvadj_title_04"),1},true)
        --等级过高，取最高等级
        if adjustPhase > self.SpecialGear.evolutionMaxPhase then
            adjustPhase = self.SpecialGear.evolutionMaxPhase            
        end
        if adjustLv > self.SpecialGear.evolutionMaxLevel then
            adjustLv = self.SpecialGear.evolutionMaxLevel            
        end
        if adjustPhase == self.SpecialGear.evolutionPhase and adjustLv == self.SpecialGear.evolutionLevel then
            --取最高等级后，正好等于当前等级，那也不发消息，只刷新界面
            self.CurLv = self.SpecialGear.evolutionMaxLevel
            self.CurPhase = self.SpecialGear.evolutionMaxPhase
            self:RefreshInfo()
            self:ChangePhaseLv(self.BtnType.BtnRefresh)
            return
        end
    end

    --这里发一个服务器消息，确定调整
    local ClientChangeSEquipLevelStarReq = {
        targetID = self.CurHero.id,
        level = adjustLv,
        grade = adjustPhase,
    }
    local bytes = assert(pb.encode('PBClient.ClientChangeSEquipLevelStarReq', ClientChangeSEquipLevelStarReq))
    MgrNet.SendReq(MID.CLIENT_CHANGE_SEQUIP_LEVEL_STAR_REQ, bytes, 0, nil, function(buffer, tag)
        local ack = assert(pb.decode('PBClient.ClientChangeSEquipLevelStarAck', buffer))
        print("RoleInfoPreviewPop.ClientChangeSEquipLevelStarAck. errNo: " .. ack.errNo)
    end, function(buffer, tag)
        local ntf = assert(pb.decode('PBClient.ClientChangeSEquipLevelStarNTF', buffer))
        -- 数据
        print("RoleInfoPreviewPop.ClientChangeSEquipLevelStarNTF: " .. buffer)

        --ntf.specialEquip
        --HeroControl.PushSingleHeroData(ntf.heroInfo)
        self.SpecialGear:PushEvolutionLevel(ntf.specialEquip.level)
        self.SpecialGear:PushEvolutionPhase(ntf.specialEquip.grade)
        --EquipControl.CreateAllSpecialEquip(ntf.specialEquip)
        
        self.CurLv = self.SpecialGear.evolutionLevel
        self.CurPhase = self.SpecialGear.evolutionPhase
        self:RefreshInfo()
        Event.Go("UpdataDetailPanel")
    end)
end

--切换 已保存/未保存 tip
function M:ChangeSaveTip()
    local IsExceedEquip = self.CurHero.sEquipOff
    if not IsExceedEquip then--关闭超限就隐藏
        self.Img_NotSave().gameObject:SetActive(false)
        self.Img_Saved().gameObject:SetActive(false)
        return
    end
    local equal = (self.SpecialGear.evolutionLevel == self.SpecialGear.evolutionMaxLevel) and (self.SpecialGear.evolutionLevel == self.CurLv) and 
                  (self.SpecialGear.evolutionPhase == self.SpecialGear.evolutionMaxPhase) and (self.SpecialGear.evolutionPhase == self.CurPhase)
    if equal then
        --当前角色等级 == 角色当前真实最大等级
        self.Img_NotSave().gameObject:SetActive(false)
        self.Img_Saved().gameObject:SetActive(false)
        return
    end
    local saved = (self.SpecialGear.evolutionLevel == self.CurLv) and (self.SpecialGear.evolutionPhase == self.CurPhase)
    self.Img_NotSave().gameObject:SetActive(not saved)
    self.Img_Saved().gameObject:SetActive(saved)
end

--显示装备白值（攻击、血量等）
function M:ShowEquipAttr()
    local equipAttr = self.SpecialGear:GetAttr_SpecificPhaseLevel(self.CurPhase, self.CurLv)
    local index = 1
    local prefab
    for i, v in ipairs(equipAttr) do
        prefab = self.items[index]
        if prefab == nil then
            prefab = GameObject.Instantiate(self.equipAttrItem(), self.EquipInfoParent().transform)
            self.items[index] = prefab
        end
        prefab.gameObject:SetActive(true)
        local luaUITemple = prefab.transform:GetComponent("UITemplate")
        if luaUITemple ~= nil then
            luaUITemple:SetData({ v })
        end
        index = index + 1
    end
end

--
function M:RefreshExceed()
    local IsExceedEquip = self.CurHero.sEquipOff
    self.Img_Open().gameObject:SetActive(IsExceedEquip)
    self.Img_Close().gameObject:SetActive(not IsExceedEquip)
    self.Obj_OpenExceed().gameObject:SetActive(IsExceedEquip)
    self.Obj_CloseExceed().gameObject:SetActive(not IsExceedEquip)
    self:ChangeSaveTip()
    if IsExceedEquip then
        self.Btn_Cancel().gameObject:SetActive(IsExceedEquip)
        self:SetGrayBtn()
    else
        self.Btn_Cancel().gameObject:SetActive(IsExceedEquip)
        self.Btn_Confirm().gameObject:SetActive(IsExceedEquip)
        self.Btn_Gray().gameObject:SetActive(IsExceedEquip)
    end
end

--修改阶段、等级，刷新相关显示
function M:RefreshInfo()
    self:ChangeSaveTip()
    self:SwitchBtnState()
    self:UpdataPhaseLvText(self.CurPhase, self.CurLv)
    self:ChangeSkills(self.CurPhase)
    self:ShowEquipAttr()
    self:SetGrayBtn()
end

function M:SetGrayBtn()
    local isGray = self.CurLv > self.SpecialGear.evolutionMaxLevel or self.CurPhase > self.SpecialGear.evolutionMaxPhase
    self.Btn_Confirm().gameObject:SetActive(not isGray)
    self.Btn_Gray().gameObject:SetActive(isGray)
end

return M