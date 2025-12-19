yamaha = "send_command yamaha:"
ipad = "send_command ipad:"


function data_event(name,data)
	datastr = ''
	
	--====接收到click後，對應的按鈕互鎖====--
	if string.find(data,'keepalive')==1 then            
		datastr = "Delay:delaykeep;"
		delaykeep = {
		{command = ipad.."'keepalive'",time = "1000"},
		}
	end
	
	return datastr
end

function button_event(join,value)
	buttonstr1 = ''
	buttonstr2 = ''
	
	--====發送按鈕同步/delay指令====--

--=============================================================================================================================================================================================================
	--====發送設備控制碼====--
	if join == 16 and value == 1 then
	buttonstr1 = "Delay:delay16;"
		delay16 = {
		{command = ipad.."'keepalive'",time = "1"}--範例
		}
	end
	
	if join == 8 and value == 1 then
		buttonstr1 = yamaha.."'@MAIN:SCENE=Scene 2'".."$0d".."$0a"
	end
	if join == 10 and value == 1 then
		buttonstr1 = yamaha.."'@MAIN:SCENE=Scene 1'".."$0d".."$0a"
	end
	
	buttonstr = buttonstr1..buttonstr2
	return buttonstr
end

local function generate_string(start_value, end_value, join)
    local result = {"'"}
    for i = start_value, end_value do
        if i == join then
            table.insert(result, "d" .. i .. "=1")
        else
            table.insert(result, "d" .. i .. "=0")
        end
    end
    table.insert(result, "'")
    return table.concat(result, ",")
end

-- 設定起始值和結束值
local start = 1001
local end_ = 1006

-- 測試 join 值
print(generate_string(start, end_, 1001))

button_event(8,1)
print(buttonstr1)