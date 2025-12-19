sendandroid = "send_command sendandroid:"
send3000 = "send_command send3000:"

local dncmixer = "$48,$53,$2D,$44,$4E,$43,$2D,$73,$68,$53,$2D,$01,$01,$00,$08,$00,$01,$ff,$ff"

local mixermin = -300	--混音器最小音量
local mixermax = 60	--混音器最大音量

function level_event(join,value) 
	levelstr1 = ''
	levelstr2 = ''
	
	local mapped_value = mixermin + (mixermax - mixermin) * (value - 0) / (100)	--將音量劃分100個區間
	mapped_value = math.floor(mapped_value)
	local input1 = string.format("'write 2 3128 %d'", mapped_value)
	
if join == 1000 then
	if value >= 10 and value <= 100 then
		clicknum = 1000 + math.floor(value / 5) 
		levelstr2 = sendandroid.."'".."levelclick"..clicknum.."'"
		levelstr1 = send3000..dncmixer..input1.."$0A".."s1001="..value
	end
	if value >= 0 and value < 10 then
		clicknum = 1000 + math.floor(value / 5) 
		levelstr2 = sendandroid.."'".."levelclick"..clicknum.."'"
		levelstr1 = send3000..dncmixer.."'write 2 3128 -800'".."$0A"
	end
end
	
	
	levelstr = levelstr1..levelstr2
	return levelstr
end
level_event(1000,50)
print(levelstr)