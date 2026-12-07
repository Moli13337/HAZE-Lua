AdjustViewModel = {}

--还原调整等级
function AdjustViewModel.RestoreAdjustLv(CurHero,callback)
    ---确认窗口
    MgrUI.Pop(UID.ConfirmPop_UI,{MgrLanguageData.GetLanguageByKey("ui_lvadj_tips_04"),function()
        AdjustViewModel.HeroAdjust(CurHero,callback)
    end,nil,2},true)
end

function AdjustViewModel.HeroAdjust(CurHero,callback)
    local adjustLv = CurHero.heroMaxLevel
    
    --这里发一个服务器消息，确定调整
    local ClientChangeHeroLevelStarReq = {
        heroID = CurHero.id,
        heroLevel = adjustLv,
        heroStar = CurHero.star,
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

        Event.Go("UpdataDetailPanel")
    end)
end

--还原调整超限装备
function AdjustViewModel.RestoreAdjustEquip(CurHero,callback)
    ---确认窗口
    MgrUI.Pop(UID.ConfirmPop_UI,{MgrLanguageData.GetLanguageByKey("ui_lvadj_tips_04"),function()
        AdjustViewModel.EquipAdjust(CurHero,callback)
    end,nil,2},true)
end

function AdjustViewModel.EquipAdjust(CurHero,callback)
    local equipData = EquipControl.GetSingleSpecialEquip(CurHero.id)
    if equipData == nil then
        return
    end
    
    --这里发一个服务器消息，确定调整
    local ClientChangeSEquipLevelStarReq = {
        targetID = CurHero.id,
        level = equipData.evolutionMaxLevel,
        grade = equipData.evolutionMaxPhase,
    }
    local bytes = assert(pb.encode('PBClient.ClientChangeSEquipLevelStarReq', ClientChangeSEquipLevelStarReq))
    MgrNet.SendReq(MID.CLIENT_CHANGE_SEQUIP_LEVEL_STAR_REQ, bytes, 0, nil, function(buffer, tag)
        local ack = assert(pb.decode('PBClient.ClientChangeSEquipLevelStarAck', buffer))
        print("RoleInfoPreviewPop.ClientChangeSEquipLevelStarAck. errNo: " .. ack.errNo)
    end, function(buffer, tag)
        local ntf = assert(pb.decode('PBClient.ClientChangeSEquipLevelStarNTF', buffer))
        -- 数据
        print("RoleInfoPreviewPop.ClientChangeSEquipLevelStarNTF: " .. buffer)

        equipData:PushEvolutionLevel(ntf.specialEquip.level)
        equipData:PushEvolutionPhase(ntf.specialEquip.grade)

        Event.Go("UpdataDetailPanel")
    end)
end

--是否调整超限装备lv
function AdjustViewModel.IsAdjustEquip(heroId)
    local equipData = EquipControl.GetSingleSpecialEquip(heroId)
    if equipData == nil then
        return false
    end
    local isAdjustEquip = equipData.evolutionLevel ~= equipData.evolutionMaxLevel or equipData.evolutionPhase ~= equipData.evolutionMaxPhase
    return isAdjustEquip
end