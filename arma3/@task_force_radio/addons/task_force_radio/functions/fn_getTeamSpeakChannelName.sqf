/*
 	Name: TFAR_fnc_getTeamSpeakChannelName
 	
 	Author(s):
		NKey

 	Description:
		Returns TeamSpeak channel name.
	
	Parameters:
		Nothing
 	
 	Returns:
		STRING: name of channel
 	
 	Example:
		call TFAR_fnc_getTeamSpeakChannelName;
*/
(if (TF_voice_backend == "tbdspeak") then {"tbdspeak_backend"} else {"task_force_radio_pipe"}) callExtension "TS_INFO	CHANNEL"