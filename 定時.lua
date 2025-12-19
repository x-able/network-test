sendandroid = "send_command sendandroid:"		
send48c = "send_command send48c:"
ipad = "send_command ipad:"

local AM600 = "30363A30303A"
local PM2200 = "32323A30303A"

local status = "'"..'{"cmd_header":"hscmd-get-system-time","cmd_body":{ "english":"y"}}'.."'"
--編解碼器發送232指令
local send232ip = "'"..'{"json_header": "hscmd-transfer-uart-data","format": {"ip": ["'
local send232data = '"],"format":"hex","data": "'
local send232end = '"}}'.."'"
--使用方法 send232ip..盒子IP..send232data..數據/控制碼..send232end
--此為發送16進制數據，如要發送ASCii，請將send232data內的hex更改為str
DA60 = "43F900414D55"

function data_event(name,data)
	datastr = 's2344='..data
	
	
	if string.find(data,AM600) then            
		datastr = "s20=on"
	end
--每天晚上10點系統關--
	if string.find(data,PM2200) then            
		datastr = "s20=off"
	end
	
	
	
	return datastr
end



function button_event(join,value)
	buttonstr1 = ''
	
	if join == 555 and value == 1 then
		buttonstr1 = send48c..send232ip.."192.168.100.1"..send232data.."43F900414D550003"..send232end
	end
	
	if join == 12 and value == 1 then
		timer = 1
	end
	
	
	
	return buttonstr1
end


function decimalToHex(num)
    local hex = string.format("%X", num)
    return hex
end

--群義擴大機音量區間--
local start = 40
local stop = 79

function mapValueToRange(value, start, stop)
    return start + (stop - start) * (value / 100)
end

function level_event(join,value) 

	levelstr1 = ''
	levelstr2 = ''

-- 將 value 映射到 start 到 stop 的範圍內
    local mapped_value = mapValueToRange(value, start, stop)
    mapped_value = math.floor(mapped_value) -- 確保 mapped_value 是整數
	
	local mapped_value_hex = decimalToHex(mapped_value)
	
	
	if join == 15000 then	
		if value >=0 and value <= 100 then
			levelstr1 = send48c..send232ip.."192.168.100.1"..send232data..DA60..mapped_value_hex.."03"..send232end
		end
	end
	levelstr = levelstr1..levelstr2
	return levelstr,value
end

level_event(15000,0)
print(levelstr)