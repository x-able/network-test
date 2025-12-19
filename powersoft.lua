--powersoft 音量控制

mezzo = "send_command mezzo:"

function button_event(join,value)
	buttonstr1 = ''
	buttonstr2 = ''
	
	--====發送按鈕同步/delay指令====--

--=============================================================================================================================================================================================================
	--====發送設備控制碼====--
	
	if join == 50 and value == 1 then
		buttonstr1 = "Delay:delay00;"
		delay00 = {
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$00,$40,$00,$00,$04,$00,$00,$00,$6F,$12,$83,$3A,$34,$47,$03",time = "1"},
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$04,$40,$00,$00,$04,$00,$00,$00,$6F,$12,$83,$3A,$E0,$4A,$03",time = "1"},
		}
	end
	
	if join == 51 and value == 1 then
		buttonstr1 = "Delay:delay0;"
		delay0 = {
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$00,$40,$00,$00,$04,$00,$00,$00,$CC,$9B,$80,$3E,$82,$86,$03",time = "1"},
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$04,$40,$00,$00,$04,$00,$00,$00,$CC,$9B,$80,$3E,$56,$8B,$03",time = "1"},
		}
	end

	if join == 52 and value == 1 then
		buttonstr1 = "Delay:delay20;"
		delay20 = {
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$04,$40,$00,$00,$04,$00,$00,$00,$9A,$F5,$0F,$3F,$19,$42,$03",time = "1"},
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$00,$40,$00,$00,$04,$00,$00,$00,$9A,$F5,$0F,$3F,$CD,$4F,$03",time = "1"},
		}
	end
	
	if join == 53 and value == 1 then
		buttonstr1 = "Delay:delay40;"
		delay40 = {
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$00,$40,$00,$00,$04,$00,$00,$00,$00,$00,$80,$3F,$FD,$E2,$03",time = "1"},
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$04,$40,$00,$00,$04,$00,$00,$00,$00,$00,$80,$3F,$29,$EF,$03",time = "1"},
		}
	end
	
	if join == 54 and value == 1 then
		buttonstr1 = "Delay:delay60;"
		delay60 = {
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$00,$40,$00,$00,$04,$00,$00,$00,$A9,$9E,$E3,$3F,$BD,$C6,$03",time = "1"},
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$04,$40,$00,$00,$04,$00,$00,$00,$A9,$9E,$E3,$3F,$69,$CB,$03",time = "1"},
		}
	end
	
	if join == 55 and value == 1 then
		buttonstr1 = "Delay:delay80;"
		delay80 = {
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$00,$40,$00,$00,$04,$00,$00,$00,$E1,$C9,$7E,$40,$73,$17,$03",time = "1"},
		{command = mezzo.."$02,$12,$34,$56,$78,$57,$04,$40,$00,$00,$04,$00,$00,$00,$E1,$C9,$7E,$40,$A7,$1A,$03",time = "1"},
		}
	end
	
	buttonstr = buttonstr1..buttonstr2
	return buttonstr
end