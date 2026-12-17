-- KOF 2002, Fightcade FBNeo, offline only
assert(emu.romname()=="kof2002" and not emu.isonline(), "Use kof2002 offline")
local names={
 "Kyo","Benimaru","Daimon","Terry","Andy","Joe",
 "Kim","Chang","Choi","Athena","Kensou","Chin",
 "Leona","Ralf","Clark","Ryo","Robert","Takuma",
 "Mai","Yuri","May Lee","Iori","Mature","Vice",
 "Yamazaki","Mary","Billy","Yashiro","Shermie","Chris",
 "K'","Maxima","Whip","Vanessa","Seth","Ramon",
 "Kula","K9999","Angel","Rugal","Kusanagi",
 "O. Yashiro","O. Shermie","O. Chris"
}
local active=1
local function fighterId()
 if active>41 then return active-15 end
 return active-1
end
local rb,wb=memory.readbyte,memory.writebyte
local base=savestate.create(9)
local tick,cursor=0,1
local menu,ready=false,false
local previous={}
local function draw()
 if menu then
  gui.box(5,5,298,218,0x091324fa,0x55dcdfff)
  gui.text(15,12,"TREINO  /  P1                                     "..names[active],0x55dcdfff)
  for i,name in ipairs(names) do
   local x,y=14+94*math.floor((i-1)/15),30+11*((i-1)%15)
   if i==cursor then gui.box(x-3,y-1,x+87,y+9,0x196785ff,0x55dcdfff) end
   gui.text(x,y,(i==cursor and "> " or "  ")..name,i==cursor and "yellow" or "white")
  end
  gui.text(15,204,"SETAS  Escolher    ENTER  Confirmar    INS  Fechar")
 elseif not ready then
  gui.box(0,0,303,223,0x091324ff,0x091324ff)
  gui.text(98,98,"KOF 2002  /  TREINO",0x55dcdfff)
  gui.text(98,115,"Preparando "..names[active])
 else
  gui.text(103,210,"INS  Lutador   R  Reiniciar",0x55dcdfff)
 end
end
gui.register(draw)
local function restart()
 savestate.load(base)
 tick,ready,menu=1400,false,false
 emu.speedmode("turbo")
end
emu.speedmode("turbo")
local idle=0
while true do
 local keys=input.get()
 local function pressed(k) return keys[k] and not previous[k] end
 if ready then
  if pressed("insert") or pressed("I") or pressed("i") then
   menu=not menu
   cursor=active
  elseif menu then
   local step=pressed("up") and -1 or pressed("down") and 1 or
              pressed("left") and -15 or pressed("right") and 15 or 0
   cursor=(cursor-1+step)%#names+1
   if pressed("enter") or pressed("return") then active=cursor restart() end
  elseif pressed("R") or pressed("r") then restart() end
 end
 previous=keys
 tick=tick+1
 local pad={}
 for k,v in pairs(joypad.get()) do
  if ready and not menu and k:match("^P1 ") then pad[k]=v end
  if k:match("^P2 ") or ((menu or not ready) and k:match("^P1 ")) then pad[k]=false end
 end
 -- Start two human players and accept the default teams.
 if tick<=1400 then
  for p=1,2 do
   local prefix="P"..p.." "
   pad[prefix.."Coin"]=tick%120<5
   pad[prefix.."Start"]=tick%120>30 and tick%120<36
   pad[prefix.."Button A"]=tick%24<4
  end
  if tick==1400 then savestate.save(base) end
 elseif tick==1401 then
  -- Team and order copies, before the game builds the fighter objects.
  for _,addr in ipairs({0x108590,0x10a7e6,0x10a7ee,0x10a804}) do wb(addr,fighterId()) end
  if active>41 then wb(0x10a7e4,1) wb(0x108598,1) end
  if active==22 then wb(0x10a810,1) wb(0x10a826,1) end
 elseif tick==2160 then
  emu.speedmode("normal")
  assert(rb(0x108171)==fighterId() and rb(0x108239)>0,"Verifique a BIOS e a configuracao do FBNeo")
  ready,idle=true,0
 end
 if ready then
  memory.writeword(0x10a7d2,0x6000)
  wb(0x1082e3,3)
  if rb(0x1084b0)>0 or rb(0x1082b0)>0 then idle=0 else idle=idle+1 end
  for _,addr in ipairs({0x108239,0x108439}) do
   if idle>60 or rb(addr)<32 then wb(addr,102) end
  end
 end
 joypad.set(pad)
 emu.frameadvance()
end
