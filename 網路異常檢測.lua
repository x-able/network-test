sendipad 	= "send_command sendipad:"
sendandroid = "send_command sendandroid:"


function data_event(name,data)
	datastr = ''
	
	if string.find(data, 'XPANEL') == 1 then		--接收HOME頁面的時鐘回碼改變燈號顏色
        datastr = "Delay:XPANEL;"
		XPANEL = {
		{command = "d1234=1",time="1"},				--綠燈
		}
    end
	
	if string.find(data, 'connected') == 1 then		--透過按下按鈕判斷是否連網
        datastr = "Stop:Sync;"						--停止跳回頁面或網路異常頁面
    end


	return datastr
end


function button_event(join,value)
	buttonstr = ''


	if join > 0 and join < 100000 then					--觸發環控系統
		buttonstr = "Delay:Sync;"
		Sync= {
		{command = sendipad.."'".."click"..join.."'"..sendandroid.."'".."click"..join.."'",time="1"},
		{command = sendipad.."'connected'"..sendandroid.."'connected'",time="500"},						--發送連線判定
		{command = "d1234=0,d5678=1,p888=1",time="5000"},												--跳回首頁燈號變紅燈
		}
	end


return buttonstr 
end

