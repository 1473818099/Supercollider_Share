(
SynthDef("kiwi", { // name it
	| pitch=220, pan=0 |
	Out.ar(0, (Pan2.ar(SinOsc.ar(pitch), pan))); // send it to hardware Output Device
}).add; // use "add" to the audio server instead of play
)

x = Synth("kiwi",[\pitch,60.midicps, \pan, -1]);

x.set(\pitch,60.midicps, \pan, 1);

x.free;

