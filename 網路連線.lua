ipad = "send_command ipad:"

function data_event(name,data)
datastr = ""

	if string.find(data,'connect')==1 then
	datastr = "Delay:delay100;"
	delay100 = {
	{command = "s100=已連線,d777=1",time = "1"},
	{command = "s100=已連線,d777=1",time = "4999"},
	{command = "s100=已連線,d777=1",time = "5000"},
	{command = "s100=已連線,d777=1",time = "5001"},
	}
	end
	
	return datastr
end


function button_event(join,value)
  str = ''
	if join == 555 and value == 1 then
		str = ipad.."'connect'"
	end
  return str
end


button_event(24,1)
print(buttonstr)