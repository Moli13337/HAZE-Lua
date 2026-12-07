BlueprintViewModel = {}

local m_careerDatas = {}
local m_roleDatas = {}

function BlueprintViewModel.Init()
    m_careerDatas = {}
end

function BlueprintViewModel.CalcHeroProps(battleRole)
    --local props = GetTotalPropsImp(1, m_careerDatas, tonumber(battleRole.New_Career));
    --props = GetTotalPropsImp(2, m_roleDatas, tonumber(battleRole.ID), props);
    local ret = {};
    local showBg = true;
    table.insert(ret, {
        type = 2,
        propType = 2,
        propValue = math.floor(battleRole.HPmax) .. "",
        showBg = showBg,
    });
    showBg = not showBg;
    if battleRole.RealAtk > 0 then
        table.insert(ret, {
            type = 2,
            propType = 0,
            propValue = math.floor(battleRole.RealAtk) .. "",
            showBg = showBg,
        });
    else
        table.insert(ret, {
            type = 2,
            propType = 8,
            propValue = math.floor(battleRole.RealSuppart) .. "",
            showBg = showBg,
        });
    end
    showBg = not showBg;
    table.insert(ret, {
        type = 2,
        propType = 4,
        propValue = math.floor(battleRole.RealDef * 100) .. "%",
        showBg = showBg,
    });
    showBg = not showBg;
    table.insert(ret, {
        type = 2,
        propType = 5,
        propValue = math.floor(battleRole.RealCrit * 100) .. "%",
        showBg = showBg,
    });
    showBg = not showBg;
    table.insert(ret, {
        type = 2,
        propType = 6,
        propValue = math.floor(battleRole.RealCritDmg * 100) .. "%",
        showBg = showBg,
    });
    showBg = not showBg;
    table.insert(ret, {
        type = 2,
        propType = 7,
        propValue = math.floor(battleRole.RealAgile * 100) .. "%",
        showBg = showBg,
    });
    showBg = not showBg;
    --for propType, propValue in pairs(props) do
    --    if not IsBaseProp(propType) then
    --        local format = exFomats[propType];
    --        local realValue = propValue .. format[2];
    --        if 1 ~= format[1] then
    --            realValue = math.floor(propValue * format[1] * 100) / 100 .. format[2];
    --        end
    --        table.insert(ret, {
    --            type = 2,
    --            propType = propType,
    --            propValue = realValue;
    --            showBg = showBg,
    --        });
    --        showBg = not showBg;
    --    end
    --end
    return ret;
end

function GetTotalPropsImp(confType, datas, curID, props)
    if nil == props then
        props = {};
    end
    for _, data in pairs(datas) do
        if curID == data.ID then
            for _, node in pairs(data.ActivatedNode) do
                if node.level > 0 then
                    local conf = nil;
                    if 1 == confType then
                        conf = GetCareerConf(curID, node.order);
                    else
                        conf = GetRoleConf(curID, node.order);
                    end
                    local propConfs = string.split(conf.status, ";");
                    local info = string.split(propConfs[node.level], "_");
                    local type = tonumber(info[1]);
                    if nil == props[type] then
                        props[type] = 0;
                    end
                    props[type] = props[type] + tonumber(info[2]);
                end
            end
            break;
        end
    end
    return props;
end