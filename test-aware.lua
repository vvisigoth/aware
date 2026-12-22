local pth=arg[1]
local opts, vals = {}, {clock_tempo=120}
local midi_log, sleeps, events = {},{},{}
local function noop() end
local function obj() return setmetatable({}, {__index=function() return noop end}) end
params={}
function params:add(o) opts[o.id]=o end
params.add_separator=noop; params.add_group=noop
function params:get(k) return vals[k] end
function params:set(k,v) vals[k]=v; if opts[k] and opts[k].action then opts[k].action(v) end end
function params:default()
 for k,o in pairs(opts) do vals[k]=o.default or (o.controlspec and o.controlspec.default) or (o.type=="option" and 1) or 0 end
 for k,o in pairs(opts) do if o.action and o.type~="trigger" then o.action(vals[k]) end end
end
function params:delta(k,d) self:set(k, self:get(k)+d) end
function params:string(k) return tostring(vals[k]) end
grid={connect=function() local g=obj(); g.rows=8;g.cols=16;return g end}
arc={connect=function() return obj() end}
engine=obj();screen=obj();norns={enc={sens=noop}};crow={};util={clamp=function(v,a,b) return math.min(b,math.max(a,v)) end}
metro={init=function() local m=obj();m.stop=noop;m.start=noop;return m end}
controlspec={new=function(_,_,_,_,d) return {default=d,unmap=function() return 0 end} end}
include=function() return {init=noop} end
package.preload.musicutil=function()
 return {SCALES={{name="major"}},generate_scale_of_length=function(root,_,n)
   local note={}; for i=1,n do note[i]=root+2*(i-1) end; return note end,
   note_num_to_freq=function(n) return n end,note_num_to_name=tostring}
end
midi={vports={{name="dummy"}}}
function midi.connect(i)
 return {note_on=function(self,n,v,c) table.insert(midi_log,{"on",n,v,c}) end,
 note_off=function(self,n,v,c) table.insert(midi_log,{"off",n,v,c}) end}
end
local co
clock={transport={},sync=function() coroutine.yield() end,get_beat_sec=function() return 0.5 end}
function clock.sleep(t) table.insert(sleeps,t); coroutine.yield() end
function clock.run(f)
 local task=coroutine.create(f)
 local ok,err=coroutine.resume(task);assert(ok,err)
 if f==step then co=task else table.insert(events,task) end
end
local function tick() local ok,err=coroutine.resume(co);assert(ok,err) end
local function resume(thr) local ok,err=coroutine.resume(thr);assert(ok,err) end
dofile(pth);init();params:set("out",2)
assert(params:get("lane_role_2")==2 and params:get("lane_role_3")==1)
params:set("one_length",1);params:set("one_data_1",1)
params:set("two_length",1);params:set("two_data_1",3)
tick(); assert(midi_log[#midi_log][2]==66 and midi_log[#midi_log][3]==96)
params:set("lane_role_2",4);params:set("probability",0);tick()
assert(midi_log[#midi_log][1]=="off");params:set("probability",100)
params:set("lane_role_2",1)
params:set("lane_role_3",3);params:set("three_length",1);params:set("three_data_1",4)
tick();assert(midi_log[#midi_log][2]==60 and midi_log[#midi_log][3]==48)
params:set("three_data_1",0);tick();assert(midi_log[#midi_log][3]==96)
params:set("lane_role_4",5);params:set("four_length",1);params:set("four_data_1",5)
tick();assert(midi_log[#midi_log][1]=="off" and math.abs(sleeps[#sleeps]-.0625)<0.000001)
resume(events[#events]);assert(midi_log[#midi_log][1]=="on")
tick();stop();local last=#midi_log;resume(events[#events]);assert(#midi_log==last)
params:set("four_data_1",0);start()
key(2,1);key(2,1);g.key(1,1,1);assert(params:get("three_data_1")==8)
enc(1,1);enc(3,2);assert(params:get("three_length")==3 and params:get("two_length")==1)
cleanup();print("PASS: default transpose, chance, velocity, delayed note, cancellation, lane select, Grid edit, and length")
