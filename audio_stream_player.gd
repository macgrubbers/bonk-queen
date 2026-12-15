extends AudioStreamPlayer

var bpm:float = 60
var first_beat:float = 0.0
var calibration:float = 0.1


func song_time() -> float:
	return (get_playback_position()
		+ AudioServer.get_time_since_last_mix()
		- AudioServer.get_output_latency()
		- calibration)
