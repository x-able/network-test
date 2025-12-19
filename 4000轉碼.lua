	
sendipad = "send_command sendipad:"	


function data_event(name,data)
	datastr = "s100="..data
	
	--====接收到click後，對應的按鈕互鎖====--
	
	return datastr
end