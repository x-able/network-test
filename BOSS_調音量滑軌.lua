-- 定義 sendDNC 和 dnctoc
sendDNC = "send_command sendDNC:"
local dnctocyc = "$48,$53,$2D,$44,$4E,$43,$2D,$73,$68,$53,$2D,$01,$01,$05,$08,$00,$01,$FF,$FF,$43,$F9,$00,$41,$4D,$55,"

-- 將數字轉為十六進制字串的函數
function decimalToHex(num)
    local hex = string.format("%X", num)
    return hex
end

-- 定義區間 start 和 stop
local start = 40
local stop = 79

-- 將 value 從 [0, 100] 映射到 [start, stop] 範圍
function mapValueToRange(value, start, stop)
    return start + (stop - start) * (value / 100)
end

-- 全局變量 levelstr


-- 定義 level_event 函數
function level_event(join, value)
levelstr = ''
    -- 將 value 映射到 start 到 stop 的範圍內
    local mapped_value = mapValueToRange(value, start, stop)
    mapped_value = math.floor(mapped_value) -- 確保 mapped_value 是整數

    -- 將數值轉為十六進制
    local mapped_value_hex = decimalToHex(mapped_value)

    -- 格式化結果字符串
    local input2volume = "$" .. mapped_value_hex .. ",$03"

    if join == 101 then
        levelstr = sendDNC .. dnctocyc .. input2volume
    end
	return levelstr
end

-- 示例調用
level_event(101, 100)
print(levelstr) -- 打印結果字符串
