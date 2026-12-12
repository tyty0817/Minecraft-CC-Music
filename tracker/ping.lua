local modem = peripheral.find("modem")
modem.open(683)

while true do
	local event, side, channel, replyChannel, pos, distance = os.pullEvent("modem_message")
	if pos.pass == "please" then
		local floor = ""
		if pos > 70 then
			floor = "f1"
		else
			floor = "f12"
		end
		function Entry (b)
			if b[2] - 3 > pos.x and b[2] + 3 < pos.x and b[3] - 3 > pos.z and b[3] + 3 < pos.z
				multishell.launch({}, "/open", b[4])
			end
		end
		dofile(floor)
	transmit(replyChannel, 0, "ping")
end
