--!nolint
--!nocheck
--!optimize 2

--[[
    @author Cascade UI
    @name Cascade
    @description A Luau UI library based on macOS Sequoia.
    @license MIT License

    @buildDate "2026-12-13T21:45:54.304513800+00:00"
    @buildCfg "Beta"
    @buildVers "v1.5.0-experimental.1"

    This file was automatically generated with darklua, it is not intended for manual editing.
--]]

__SH = { COMPINDEXES = {} }

local a={cache={}}do do local b=function()local b={}b.Clone=function(c)local d
if type(c)=='function'then d=clonefunction and clonefunction(c)elseif typeof(c)
=='Instance'then d=cloneref and cloneref(c)end return d or c end b.ProtectUI=
function(c)local d,e=pcall(function()return gethui()end)local f,g=pcall(function
()local f=b.Clone(game:GetService'CoreGui')if f and f.ClassName then return f
end return end)local h,i=pcall(function()c.Parent=d and e or f and g or b.Clone(
game:GetService'Players').LocalPlayer.PlayerGui end)return h and c or i end
return b end function a.a()local c=a.cache.a if not c then c={c=b()}a.cache.a=c
end return c.c end end do local b=function()return 1 end function a.b()local c=a
.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local b=
function()local b={}function b.Apply(c,d,e)for f,g in pairs(c)do if e and table.
find(e,f)then continue end pcall(function()d[f]=g end)end return d end function
b.ReactiveTable(c,d)local e,f=table.clone(c or{}),{}local g={__index=function(g,
h)return e[h]end,__newindex=function(g,h,i)e[h]=i if d then d(e)end end,__len=
function()return#e end,__pairs=function()return pairs(e)end,__ipairs=function()
return ipairs(e)end,__metatable=false}return setmetatable(f,g)end function b.
Wrap(c,d,e,f)local g={}setmetatable(g,{__index=function(h,i)if c[i]~=nil then
return c[i]elseif e then local j,k=pcall(function()return e[i]end)if j then
return k end end return end,__newindex=function(h,i,j)local k=d[i]if k then k(j)
if not(f and table.find(f,i))then c[i]=j end elseif e then local l=pcall(
function()e[i]=j end)if not l then c[i]=j end else c[i]=j end end})return g end
return b end function a.c()local c=a.cache.c if not c then c={c=b()}a.cache.c=c
end return c.c end end do local b=function()local b,c,d=a.b(),a.c(),{}function d
.Value(e)local f={}return c.Wrap({Value=e,Connect=function(g,h)table.insert(f,h)
return h end},{Value=function(g)for h,i in pairs(f)do pcall(i,g)end end})end
function d.Create(e)return function(f)f=f or{}local g=Instance.new(e)for h,i in
pairs(f)do if h=='__dynamicKeys'and type(i)=='table'then for j,k in pairs(i)do
pcall(function()g[j]=k.Value end)k:Connect(function(l)task.defer(pcall,function(
)if f.__contextKeys and f.__contextKeys._general then f.__contextKeys._general()
end g[j]=f.__contextKeys and f.__contextKeys[j]and f.__contextKeys[j]()or l end)
end)end continue end if typeof(i)=='table'and i.__unique then i.Parent=g end
pcall(function()g[h]=i end)end return setmetatable({__unique=true},{__metatable=
g,__index=function(h,i)if i=='__instance'then return g end local j=g[i]if
typeof(j)=='function'then return function(k,...)return j(g,...)end else return j
end end,__newindex=function(h,i,j)g[i]=j end})end end return d end function a.d(
)local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do
local b=function()local b=a.a()local c=function(c)return b.Clone(game:
GetService(c))end return{HttpService=(c'HttpService'),TweenService=(c
'TweenService'),RunService=(c'RunService'),UserInputService=(c'UserInputService'
),GuiService=(c'GuiService'),Workspace=(c'Workspace'),Players=(c'Players'),
Lighting=(c'Lighting')}end function a.e()local c=a.cache.e if not c then c={c=b(
)}a.cache.e=c end return c.c end end do local b=function()return{['00Circle']=
'rbxassetid://83028270380365',['00CircleFill']='rbxassetid://86809068648199',[
'00Square']='rbxassetid://122749670129495',['00SquareFill']=
'rbxassetid://113994495859936',['01Circle']='rbxassetid://97226917439387',[
'01CircleFill']='rbxassetid://84587253978749',['01Square']=
'rbxassetid://107219376369036',['01SquareFill']='rbxassetid://107829808355635',[
'02Circle']='rbxassetid://84345480243560',['02CircleFill']=
'rbxassetid://138068434560383',['02Square']='rbxassetid://108430049934958',[
'02SquareFill']='rbxassetid://85661875663721',['03Circle']=
'rbxassetid://98956711188823',['03CircleFill']='rbxassetid://101131309093130',[
'03Square']='rbxassetid://110182185893835',['03SquareFill']=
'rbxassetid://82242680200461',['04Circle']='rbxassetid://132715041479836',[
'04CircleFill']='rbxassetid://113282380257070',['04Square']=
'rbxassetid://70514965693841',['04SquareFill']='rbxassetid://89262337216532',[
'05Circle']='rbxassetid://125294166213948',['05CircleFill']=
'rbxassetid://130265371531723',['05Square']='rbxassetid://107516239217699',[
'05SquareFill']='rbxassetid://117323864732404',['06Circle']=
'rbxassetid://137306965556122',['06CircleFill']='rbxassetid://94892211121096',[
'06Square']='rbxassetid://104889857379096',['06SquareFill']=
'rbxassetid://105314805711265',['07Circle']='rbxassetid://99787513377232',[
'07CircleFill']='rbxassetid://132058802818154',['07Square']=
'rbxassetid://82223513821897',['07SquareFill']='rbxassetid://137613755884312',[
'08Circle']='rbxassetid://88618425851192',['08CircleFill']=
'rbxassetid://105339976565490',['08Square']='rbxassetid://129990117272036',[
'08SquareFill']='rbxassetid://125650076611446',['09Circle']=
'rbxassetid://103471787905743',['09CircleFill']='rbxassetid://105841318829878',[
'09Square']='rbxassetid://110493201929378',['09SquareFill']=
'rbxassetid://107198536694769',['0Circle']='rbxassetid://137352523558390',[
'0CircleFill']='rbxassetid://92718288126091',['0Square']=
'rbxassetid://136892616930971',['0SquareFill']='rbxassetid://71376891799551',[
'10ArrowTriangleheadClockwise']='rbxassetid://128762303542944',[
'10ArrowTriangleheadCounterclockwise']='rbxassetid://76674527536932',[
'10Calendar']='rbxassetid://99971987072382',['10Circle']=
'rbxassetid://92515002741648',['10CircleFill']='rbxassetid://114340053449257',[
'10Lane']='rbxassetid://118673566178183',['10Square']=
'rbxassetid://70604007286548',['10SquareFill']='rbxassetid://110206837615888',[
'11Calendar']='rbxassetid://84425977875050',['11Circle']=
'rbxassetid://98647733126057',['11CircleFill']='rbxassetid://114595490819205',[
'11Lane']='rbxassetid://134292941036759',['11Square']=
'rbxassetid://95453375539358',['11SquareFill']='rbxassetid://132202039821354',[
'12Calendar']='rbxassetid://114493786022821',['12Circle']=
'rbxassetid://121672832794983',['12CircleFill']='rbxassetid://122946923969916',[
'12Lane']='rbxassetid://132443115464407',['12Square']=
'rbxassetid://135913931652877',['12SquareFill']='rbxassetid://70425571060983',[
'13Calendar']='rbxassetid://125476355270691',['13Circle']=
'rbxassetid://124979455738373',['13CircleFill']='rbxassetid://76676158822711',[
'13Square']='rbxassetid://92207708556496',['13SquareFill']=
'rbxassetid://123971106532801',['14Calendar']='rbxassetid://79389761405548',[
'14Circle']='rbxassetid://116170541336582',['14CircleFill']=
'rbxassetid://135867491119117',['14Square']='rbxassetid://136705500158279',[
'14SquareFill']='rbxassetid://114499637922730',['15ArrowTriangleheadClockwise']=
'rbxassetid://110732229815610',['15ArrowTriangleheadCounterclockwise']=
'rbxassetid://127299415437175',['15Calendar']='rbxassetid://81636478363595',[
'15Circle']='rbxassetid://78927448681525',['15CircleFill']=
'rbxassetid://118327895426422',['15Square']='rbxassetid://90508797482214',[
'15SquareFill']='rbxassetid://120440643138154',['16Calendar']=
'rbxassetid://126220874727895',['16Circle']='rbxassetid://126567549131052',[
'16CircleFill']='rbxassetid://126688524438218',['16Square']=
'rbxassetid://84244666904565',['16SquareFill']='rbxassetid://105088240557538',[
'17Calendar']='rbxassetid://77297968626397',['17Circle']=
'rbxassetid://96369047073930',['17CircleFill']='rbxassetid://80691999562724',[
'17Square']='rbxassetid://78926693972141',['17SquareFill']=
'rbxassetid://85270565257338',['18Calendar']='rbxassetid://125707457639914',[
'18Circle']='rbxassetid://103499330032468',['18CircleFill']=
'rbxassetid://139400390011207',['18Square']='rbxassetid://96425450360158',[
'18SquareFill']='rbxassetid://95747860980425',['19Calendar']=
'rbxassetid://132759347346313',['19Circle']='rbxassetid://136880006821425',[
'19CircleFill']='rbxassetid://132010253426021',['19Square']=
'rbxassetid://86547351573625',['19SquareFill']='rbxassetid://113507822362885',[
'1Brakesignal']='rbxassetid://102491003904804',['1Calendar']=
'rbxassetid://98185546831379',['1Circle']='rbxassetid://130621158480059',[
'1CircleFill']='rbxassetid://119914746762070',['1Lane']=
'rbxassetid://108289649639933',['1Magnifyingglass']=
'rbxassetid://79094731969211',['1Square']='rbxassetid://89938443056690',[
'1SquareFill']='rbxassetid://91936609218444',['20Calendar']=
'rbxassetid://128748725884252',['20Circle']='rbxassetid://74724597303762',[
'20CircleFill']='rbxassetid://74025988368489',['20Square']=
'rbxassetid://100301580149753',['20SquareFill']='rbxassetid://81847976697662',[
'21Calendar']='rbxassetid://92479265735150',['21Circle']=
'rbxassetid://107042620932339',['21CircleFill']='rbxassetid://86466285996936',[
'21Square']='rbxassetid://118914310058881',['21SquareFill']=
'rbxassetid://137245696391587',['22Calendar']='rbxassetid://76926833805322',[
'22Circle']='rbxassetid://112949971675201',['22CircleFill']=
'rbxassetid://136675480787222',['22Square']='rbxassetid://70382544382768',[
'22SquareFill']='rbxassetid://136349772275086',['23Calendar']=
'rbxassetid://72540972332711',['23Circle']='rbxassetid://122644356502405',[
'23CircleFill']='rbxassetid://132927065976368',['23Square']=
'rbxassetid://133241790954057',['23SquareFill']='rbxassetid://131940949142587',[
'24Calendar']='rbxassetid://108261967636040',['24Circle']=
'rbxassetid://82428286993981',['24CircleFill']='rbxassetid://91411670826506',[
'24Square']='rbxassetid://139919867683269',['24SquareFill']=
'rbxassetid://71799607296423',['25Calendar']='rbxassetid://100633222933029',[
'25Circle']='rbxassetid://100704542539329',['25CircleFill']=
'rbxassetid://86282617997408',['25Square']='rbxassetid://85711261321247',[
'25SquareFill']='rbxassetid://92036217304787',['26Calendar']=
'rbxassetid://88912330770844',['26Circle']='rbxassetid://115236591138732',[
'26CircleFill']='rbxassetid://83556043270110',['26Square']=
'rbxassetid://138273926712016',['26SquareFill']='rbxassetid://104321077565351',[
'27Calendar']='rbxassetid://73201335235154',['27Circle']=
'rbxassetid://121764559253612',['27CircleFill']='rbxassetid://100219016046799',[
'27Square']='rbxassetid://83717779381903',['27SquareFill']=
'rbxassetid://99650567921303',['28Calendar']='rbxassetid://105788634273895',[
'28Circle']='rbxassetid://109395541199407',['28CircleFill']=
'rbxassetid://129403579574600',['28Square']='rbxassetid://101847553369506',[
'28SquareFill']='rbxassetid://125178103545775',['29Calendar']=
'rbxassetid://128726400170465',['29Circle']='rbxassetid://87253975016702',[
'29CircleFill']='rbxassetid://121458185459649',['29Square']=
'rbxassetid://115063859229340',['29SquareFill']='rbxassetid://86136990319710',[
'2Brakesignal']='rbxassetid://88382719031732',['2Calendar']=
'rbxassetid://98050312641153',['2Circle']='rbxassetid://88686989179529',[
'2CircleFill']='rbxassetid://117347647638182',['2Lane']=
'rbxassetid://73043736430431',['2Square']='rbxassetid://81405613158962',[
'2SquareFill']='rbxassetid://135108412068288',['2h']=
'rbxassetid://120554166840614',['2hCircle']='rbxassetid://80587972141848',[
'2hCircleFill']='rbxassetid://121984358372075',['30ArrowTriangleheadClockwise']=
'rbxassetid://74624510136124',['30ArrowTriangleheadCounterclockwise']=
'rbxassetid://135632602776767',['30Calendar']='rbxassetid://77714024284758',[
'30Circle']='rbxassetid://125851565099112',['30CircleFill']=
'rbxassetid://134873563219388',['30Square']='rbxassetid://98178040903351',[
'30SquareFill']='rbxassetid://124000446507321',['31Calendar']=
'rbxassetid://103712950051496',['31Circle']='rbxassetid://82832572967769',[
'31CircleFill']='rbxassetid://84776901062406',['31Square']=
'rbxassetid://100093966297675',['31SquareFill']='rbxassetid://109439143484113',[
'32Circle']='rbxassetid://128828563808013',['32CircleFill']=
'rbxassetid://106794836279809',['32Square']='rbxassetid://100529952897522',[
'32SquareFill']='rbxassetid://135053972405086',['33Circle']=
'rbxassetid://76834446462070',['33CircleFill']='rbxassetid://133471374143015',[
'33Square']='rbxassetid://132109947433846',['33SquareFill']=
'rbxassetid://92211719099524',['34Circle']='rbxassetid://78797665476071',[
'34CircleFill']='rbxassetid://87668137780853',['34Square']=
'rbxassetid://81598346353759',['34SquareFill']='rbxassetid://111975400463928',[
'35Circle']='rbxassetid://72637078655736',['35CircleFill']=
'rbxassetid://76736961743352',['35Square']='rbxassetid://119727141136934',[
'35SquareFill']='rbxassetid://117373278288844',['36Circle']=
'rbxassetid://98319312866253',['36CircleFill']='rbxassetid://77316378982918',[
'36Square']='rbxassetid://101616504680112',['36SquareFill']=
'rbxassetid://96022911959763',['37Circle']='rbxassetid://93687894376513',[
'37CircleFill']='rbxassetid://86485501852806',['37Square']=
'rbxassetid://139267911387901',['37SquareFill']='rbxassetid://91193382294091',[
'38Circle']='rbxassetid://121521469341757',['38CircleFill']=
'rbxassetid://105792148160711',['38Square']='rbxassetid://106051044850392',[
'38SquareFill']='rbxassetid://138218593875239',['39Circle']=
'rbxassetid://125288441586843',['39CircleFill']='rbxassetid://115892557058939',[
'39Square']='rbxassetid://112598329033121',['39SquareFill']=
'rbxassetid://98638503271042',['3Calendar']='rbxassetid://90795649820662',[
'3Circle']='rbxassetid://85824504644997',['3CircleFill']=
'rbxassetid://74910224380095',['3Lane']='rbxassetid://75686915457526',['3Square'
]='rbxassetid://120223972887350',['3SquareFill']='rbxassetid://84686638879122',[
'40Circle']='rbxassetid://83180478546770',['40CircleFill']=
'rbxassetid://132728837830874',['40Square']='rbxassetid://112224567454433',[
'40SquareFill']='rbxassetid://101941487357695',['41Circle']=
'rbxassetid://75225134548534',['41CircleFill']='rbxassetid://136094650593344',[
'41Square']='rbxassetid://125817109698445',['41SquareFill']=
'rbxassetid://138876358254873',['42Circle']='rbxassetid://127374826103215',[
'42CircleFill']='rbxassetid://122701075418215',['42Square']=
'rbxassetid://138197946562353',['42SquareFill']='rbxassetid://107430077421870',[
'43Circle']='rbxassetid://104838885962058',['43CircleFill']=
'rbxassetid://133602186789762',['43Square']='rbxassetid://108869662941519',[
'43SquareFill']='rbxassetid://101067151905278',['44Circle']=
'rbxassetid://128426936704844',['44CircleFill']='rbxassetid://137168247083835',[
'44Square']='rbxassetid://75545715410292',['44SquareFill']=
'rbxassetid://111628503136844',['45ArrowTriangleheadClockwise']=
'rbxassetid://120134525176078',['45ArrowTriangleheadCounterclockwise']=
'rbxassetid://123087333385500',['45Circle']='rbxassetid://102436156063197',[
'45CircleFill']='rbxassetid://132306924075130',['45Square']=
'rbxassetid://125303441223733',['45SquareFill']='rbxassetid://80893347771788',[
'46Circle']='rbxassetid://118709156698649',['46CircleFill']=
'rbxassetid://88412402128165',['46Square']='rbxassetid://101875634976749',[
'46SquareFill']='rbxassetid://123057980319615',['47Circle']=
'rbxassetid://134558301013886',['47CircleFill']='rbxassetid://137987636103436',[
'47Square']='rbxassetid://99547664530529',['47SquareFill']=
'rbxassetid://82416495107377',['48Circle']='rbxassetid://116659923987327',[
'48CircleFill']='rbxassetid://127585613163244',['48Square']=
'rbxassetid://88269026511583',['48SquareFill']='rbxassetid://128550656233484',[
'49Circle']='rbxassetid://116042725943528',['49CircleFill']=
'rbxassetid://70466830951089',['49Square']='rbxassetid://108294144287133',[
'49SquareFill']='rbxassetid://136824579664757',['4AltCircle']=
'rbxassetid://96065443995675',['4AltCircleFill']='rbxassetid://114108784117364',
['4AltSquare']='rbxassetid://92007544707653',['4AltSquareFill']=
'rbxassetid://76782617943156',['4Calendar']='rbxassetid://117683067057146',[
'4Circle']='rbxassetid://85410335884890',['4CircleFill']=
'rbxassetid://117232689412009',['4Lane']='rbxassetid://90837743623016',[
'4Square']='rbxassetid://93614529304671',['4SquareFill']=
'rbxassetid://100548465120334',['4a']='rbxassetid://88536395160758',['4aCircle']
='rbxassetid://121454839355516',['4aCircleFill']='rbxassetid://107149222480560',
['4h']='rbxassetid://90250390247173',['4hCircle']='rbxassetid://128648031725106'
,['4hCircleFill']='rbxassetid://107728946853252',['4kTv']=
'rbxassetid://123674016506451',['4kTvFill']='rbxassetid://75999084684547',['4l']
='rbxassetid://106811124514270',['4lCircle']='rbxassetid://135697353497465',[
'4lCircleFill']='rbxassetid://80779362494066',['50Circle']=
'rbxassetid://135049337228431',['50CircleFill']='rbxassetid://125135742443046',[
'50Square']='rbxassetid://92307459965921',['50SquareFill']=
'rbxassetid://129462028494317',['5ArrowTriangleheadClockwise']=
'rbxassetid://107383111794341',['5ArrowTriangleheadCounterclockwise']=
'rbxassetid://135478288864818',['5Calendar']='rbxassetid://139653164527127',[
'5Circle']='rbxassetid://138643256382369',['5CircleFill']=
'rbxassetid://81772533269342',['5Lane']='rbxassetid://110377621267035',[
'5Square']='rbxassetid://91863717310443',['5SquareFill']=
'rbxassetid://101252363013967',['60ArrowTriangleheadClockwise']=
'rbxassetid://99108772093793',['60ArrowTriangleheadCounterclockwise']=
'rbxassetid://139258134359335',['6AltCircle']='rbxassetid://120350071573739',[
'6AltCircleFill']='rbxassetid://86316701823078',['6AltSquare']=
'rbxassetid://137257337817731',['6AltSquareFill']='rbxassetid://80160043116436',
['6Calendar']='rbxassetid://90102440243055',['6Circle']=
'rbxassetid://72149384954065',['6CircleFill']='rbxassetid://78297067061715',[
'6Lane']='rbxassetid://100354087243931',['6Square']=
'rbxassetid://120439558590340',['6SquareFill']='rbxassetid://72841586020208',[
'75ArrowTriangleheadClockwise']='rbxassetid://89560078813691',[
'75ArrowTriangleheadCounterclockwise']='rbxassetid://72011197335579',[
'7Calendar']='rbxassetid://86716901913977',['7Circle']=
'rbxassetid://134362216731609',['7CircleFill']='rbxassetid://128766124434672',[
'7Lane']='rbxassetid://87939210980451',['7Square']='rbxassetid://83019303763050'
,['7SquareFill']='rbxassetid://73394265174480',['8Calendar']=
'rbxassetid://123022135128239',['8Circle']='rbxassetid://121463881556470',[
'8CircleFill']='rbxassetid://98677569612860',['8Lane']=
'rbxassetid://73530448957022',['8Square']='rbxassetid://94534023907446',[
'8SquareFill']='rbxassetid://85132457001862',['90ArrowTriangleheadClockwise']=
'rbxassetid://75428859613511',['90ArrowTriangleheadCounterclockwise']=
'rbxassetid://100354802037825',['9AltCircle']='rbxassetid://116943330734703',[
'9AltCircleFill']='rbxassetid://74872216618128',['9AltSquare']=
'rbxassetid://93297089978709',['9AltSquareFill']='rbxassetid://118501519632418',
['9Calendar']='rbxassetid://134402469311043',['9Circle']=
'rbxassetid://125766582985411',['9CircleFill']='rbxassetid://140040901574476',[
'9Lane']='rbxassetid://114357239781363',['9Square']=
'rbxassetid://99344731424187',['9SquareFill']='rbxassetid://82741160180392',
aCircle='rbxassetid://91422740186540',aCircleFill='rbxassetid://80176355279906',
aSquare='rbxassetid://110661926393175',aSquareFill=
'rbxassetid://118925074578922',abs='rbxassetid://104303148312310',absBrakesignal
='rbxassetid://108288270804521',absBrakesignalSlash=
'rbxassetid://139900347181805',absCircle='rbxassetid://127912426662073',
absCircleFill='rbxassetid://90389741944345',ac='rbxassetid://70584542126579',
acSlash='rbxassetid://131379895015246',accessibility=
'rbxassetid://117778752008722',accessibilityBadgeArrowUpRight=
'rbxassetid://88644725338334',accessibilityFill='rbxassetid://99814938584597',
airCarSide='rbxassetid://98549379001911',airCarSideFill=
'rbxassetid://74763317863435',airConditionerHorizontal=
'rbxassetid://110142871235385',airConditionerHorizontalFill=
'rbxassetid://103206558750136',airConditionerVertical=
'rbxassetid://140704008468110',airConditionerVerticalFill=
'rbxassetid://127386997506238',airConvertibleSide='rbxassetid://94382667709805',
airConvertibleSideFill='rbxassetid://82469124247932',airPickupSide=
'rbxassetid://118486435215683',airPickupSideFill='rbxassetid://117535325295275',
airPurifier='rbxassetid://121219934750735',airPurifierFill=
'rbxassetid://121283023382392',airSuvSide='rbxassetid://85264461833523',
airSuvSideFill='rbxassetid://97290218602252',airplane=
'rbxassetid://133302594398057',airplaneArrival='rbxassetid://83294282884497',
airplaneCircle='rbxassetid://80486171410882',airplaneCircleFill=
'rbxassetid://128766972660071',airplaneCloud='rbxassetid://106395273712591',
airplaneDeparture='rbxassetid://110438799431401',airplaneLanded=
'rbxassetid://73211840820224',airplanePathDotted='rbxassetid://77257428977392',
airplaneTicket='rbxassetid://131221608879931',airplaneTicketFill=
'rbxassetid://86885394248735',airplaneUpForward='rbxassetid://107258551084271',
airplaneUpForwardApp='rbxassetid://79498952458569',airplaneUpForwardAppFill=
'rbxassetid://107908472496037',airplaneUpRight='rbxassetid://106459716120779',
airplaneUpRightApp='rbxassetid://110247582997305',airplaneUpRightAppFill=
'rbxassetid://101889444884144',airplaneseat='rbxassetid://127474636630226',
airplayAudio='rbxassetid://97872416468292',airplayAudioBadgeExclamationmark=
'rbxassetid://82691022378697',airplayAudioCircle='rbxassetid://79355534338385',
airplayAudioCircleFill='rbxassetid://99882830125971',airplayVideo=
'rbxassetid://116428826763896',airplayVideoBadgeExclamationmark=
'rbxassetid://109306301769770',airplayVideoCircle='rbxassetid://124272728652470'
,airplayVideoCircleFill='rbxassetid://85432097318270',airpodGen3Left=
'rbxassetid://82259989716387',airpodGen3Right='rbxassetid://137315291748188',
airpodLeft='rbxassetid://111640685320561',airpodRight=
'rbxassetid://92417752017903',airpods='rbxassetid://102934461761467',
airpodsChargingcase='rbxassetid://137188300011249',airpodsChargingcaseFill=
'rbxassetid://121114519994300',airpodsChargingcaseWireless=
'rbxassetid://82987264570808',airpodsChargingcaseWirelessFill=
'rbxassetid://115642815762700',airpodsGen3='rbxassetid://77127013352192',
airpodsGen3ChargingcaseWireless='rbxassetid://103252568691488',
airpodsGen3ChargingcaseWirelessFill='rbxassetid://138720486088620',airpodsGen4=
'rbxassetid://98813390596396',airpodsGen4ChargingcaseWireless=
'rbxassetid://81680510405013',airpodsGen4ChargingcaseWirelessFill=
'rbxassetid://103031303446000',airpodsGen4Left='rbxassetid://80342628187549',
airpodsGen4Right='rbxassetid://116899672566620',airpodsMax=
'rbxassetid://129315211901723',airpodsPro='rbxassetid://115908103846782',
airpodsProChargingcaseWireless='rbxassetid://100805444479847',
airpodsProChargingcaseWirelessFill='rbxassetid://136683531844341',
airpodsProChargingcaseWirelessRadiowavesLeftAndRight=
'rbxassetid://114165652099787',
airpodsProChargingcaseWirelessRadiowavesLeftAndRightFill=
'rbxassetid://101029375177334',airpodsProLeft='rbxassetid://76398589107645',
airpodsProRight='rbxassetid://110293485717436',airportExpress=
'rbxassetid://84914509690369',airportExtreme='rbxassetid://91752831773330',
airportExtremeTower='rbxassetid://84855334762457',airtag=
'rbxassetid://133510297942223',airtagFill='rbxassetid://93526399862084',
airtagRadiowavesForward='rbxassetid://70835353797393',
airtagRadiowavesForwardFill='rbxassetid://86335759121702',alarm=
'rbxassetid://94592263823729',alarmFill='rbxassetid://110854125435299',
alarmWavesLeftAndRight='rbxassetid://102548399209045',alarmWavesLeftAndRightFill
='rbxassetid://134148018537010',alignHorizontalCenter=
'rbxassetid://105387534506369',alignHorizontalCenterFill=
'rbxassetid://80228868536795',alignHorizontalLeft='rbxassetid://121417857557559'
,alignHorizontalLeftFill='rbxassetid://100445284088857',alignHorizontalRight=
'rbxassetid://78727045612818',alignHorizontalRightFill=
'rbxassetid://117183604846016',alignVerticalBottom=
'rbxassetid://126811262141729',alignVerticalBottomFill=
'rbxassetid://82585565029168',alignVerticalCenter='rbxassetid://87497476785272',
alignVerticalCenterFill='rbxassetid://117303443763648',alignVerticalTop=
'rbxassetid://131829541174867',alignVerticalTopFill=
'rbxassetid://101695426589183',allergens='rbxassetid://121178963871633',
allergensFill='rbxassetid://120835453624168',alt='rbxassetid://109200502181897',
alternatingcurrent='rbxassetid://139782924101096',americanFootball=
'rbxassetid://131900707633129',americanFootballCircle=
'rbxassetid://126285687669632',americanFootballCircleFill=
'rbxassetid://120792391598468',americanFootballFill=
'rbxassetid://79772090879526',americanFootballProfessional=
'rbxassetid://79730291560074',americanFootballProfessionalCircle=
'rbxassetid://81165175257890',americanFootballProfessionalCircleFill=
'rbxassetid://85819536267258',americanFootballProfessionalFill=
'rbxassetid://132612978101644',amplifier='rbxassetid://99850964394213',angle=
'rbxassetid://97688144611384',ant='rbxassetid://108437719613458',antCircle=
'rbxassetid://73241676267354',antCircleFill='rbxassetid://90861066249394',
antFill='rbxassetid://96049362790915',antennaRadiowavesLeftAndRight=
'rbxassetid://105783651610996',antennaRadiowavesLeftAndRightCircle=
'rbxassetid://106918794715121',antennaRadiowavesLeftAndRightCircleFill=
'rbxassetid://95673268616759',antennaRadiowavesLeftAndRightSlash=
'rbxassetid://83746876033500',antennaRadiowavesLeftAndRightSlashCircle=
'rbxassetid://72562971579727',antennaRadiowavesLeftAndRightSlashCircleFill=
'rbxassetid://80891332949617',app='rbxassetid://94635193120828',
appBackgroundDotted='rbxassetid://109494182446738',appBadge=
'rbxassetid://139613945369115',appBadgeCheckmark='rbxassetid://81426112675395',
appBadgeCheckmarkFill='rbxassetid://93503980447430',appBadgeClock=
'rbxassetid://134458400266753',appBadgeClockFill='rbxassetid://91313378758113',
appBadgeFill='rbxassetid://88296846458468',appConnectedToAppBelowFill=
'rbxassetid://100342957440925',appDashed='rbxassetid://122696783855791',appFill=
'rbxassetid://134138664054034',appGift='rbxassetid://88383425466655',appGiftFill
='rbxassetid://88482932848630',appGrid='rbxassetid://112293112122644',appShadow=
'rbxassetid://74201552367475',appSpecular='rbxassetid://88620890438453',
appTranslucent='rbxassetid://93640553211023',appclip=
'rbxassetid://76150191896193',appendPage='rbxassetid://132003569675874',
appendPageFill='rbxassetid://114109887686405',appleBooksPages=
'rbxassetid://83129377869855',appleBooksPagesFill='rbxassetid://79375977225236',
appleClassicalPages='rbxassetid://109032335324915',appleClassicalPagesFill=
'rbxassetid://73169137754796',appleHapticsAndExclamationmarkTriangle=
'rbxassetid://84679413093806',appleHapticsAndMusicNote=
'rbxassetid://94992791728394',appleHapticsAndMusicNoteSlash=
'rbxassetid://120030098404409',appleHomekit='rbxassetid://138475901062724',
appleImagePlayground='rbxassetid://109144440237311',appleImagePlaygroundFill=
'rbxassetid://95169627623891',appleIntelligence='rbxassetid://92927940894079',
appleIntelligenceBadgeXmark='rbxassetid://136847756879125',appleLogo=
'rbxassetid://74231414416316',appleMeditate='rbxassetid://110884202603539',
appleMeditateCircle='rbxassetid://96265715307080',appleMeditateCircleFill=
'rbxassetid://112011124705717',appleMeditateSquareStack=
'rbxassetid://94877406532991',appleMeditateSquareStackFill=
'rbxassetid://89004763882356',applePodcastsPages='rbxassetid://81110736056917',
applePodcastsPagesFill='rbxassetid://133340247658961',appleTerminal=
'rbxassetid://88837948823350',appleTerminalCircle='rbxassetid://99041514023806',
appleTerminalCircleFill='rbxassetid://100608272114701',appleTerminalFill=
'rbxassetid://83023410889826',appleTerminalOnRectangle=
'rbxassetid://82511073936391',appleTerminalOnRectangleFill=
'rbxassetid://137027325971487',appleWritingTools='rbxassetid://74586880049933',
applepencil='rbxassetid://90464036055920',applepencilAdapterUsbC=
'rbxassetid://116737446576584',applepencilAdapterUsbCFill=
'rbxassetid://139496379804400',applepencilAndScribble=
'rbxassetid://106121855601154',applepencilDoubletap=
'rbxassetid://135219023747373',applepencilGen1='rbxassetid://110959209071798',
applepencilGen2='rbxassetid://136157715411470',applepencilHover=
'rbxassetid://132499964823193',applepencilSqueeze='rbxassetid://130017747173569'
,applepencilTip='rbxassetid://91593400796177',applescript=
'rbxassetid://123810491451954',applescriptFill='rbxassetid://127519934422013',
appletv='rbxassetid://102962906677124',appletvBadgeCheckmark=
'rbxassetid://101652457992538',appletvBadgeCheckmarkFill=
'rbxassetid://78422425043458',appletvBadgeExclamationmark=
'rbxassetid://81489066245182',appletvBadgeExclamationmarkFill=
'rbxassetid://114636492149768',appletvFill='rbxassetid://135903140150465',
appletvremoteGen1='rbxassetid://135270967631693',appletvremoteGen1Fill=
'rbxassetid://81889369734284',appletvremoteGen2='rbxassetid://113895435393863',
appletvremoteGen2Fill='rbxassetid://70483371792990',appletvremoteGen3=
'rbxassetid://105163273755884',appletvremoteGen3Fill=
'rbxassetid://115418422308741',appletvremoteGen4='rbxassetid://100567117806558',
appletvremoteGen4Fill='rbxassetid://113022815763894',applewatch=
'rbxassetid://93138144347379',applewatchAndArrowForward=
'rbxassetid://110039352060422',applewatchBadgeCheckmark=
'rbxassetid://92778985550706',applewatchBadgeExclamationmark=
'rbxassetid://129599825985183',applewatchCaseSizes=
'rbxassetid://109653548205740',applewatchRadiowavesLeftAndRight=
'rbxassetid://102293766705017',applewatchSideRight='rbxassetid://73482822688773'
,applewatchSlash='rbxassetid://79088068041897',applewatchWatchface=
'rbxassetid://83969866132522',appsIpad='rbxassetid://133433158213093',
appsIpadBadgeCheckmark='rbxassetid://117680941737775',appsIpadBadgePlus=
'rbxassetid://88752826248322',appsIpadLandscape='rbxassetid://86493684817099',
appsIpadOnRectanglePortraitDashed='rbxassetid://114536357023471',appsIphone=
'rbxassetid://129167692551812',appsIphoneBadgeCheckmark=
'rbxassetid://103980567296855',appsIphoneBadgePlus='rbxassetid://71713357676686'
,appsIphoneLandscape='rbxassetid://97618850718449',appwindowSwipeRectangle=
'rbxassetid://86269047484283',aqiHigh='rbxassetid://124283236192520',aqiLow=
'rbxassetid://125965149266356',aqiMedium='rbxassetid://121844299793985',
aqiMediumGaugeOpen='rbxassetid://137218283152183',arcadeStick=
'rbxassetid://136881673658280',arcadeStickAndArrowDown=
'rbxassetid://106511231849553',arcadeStickAndArrowLeft=
'rbxassetid://126374741762139',arcadeStickAndArrowLeftAndArrowRightOutward=
'rbxassetid://138813689219871',arcadeStickAndArrowRight=
'rbxassetid://118159594368933',arcadeStickAndArrowUp=
'rbxassetid://86240487616233',arcadeStickAndArrowUpAndArrowDown=
'rbxassetid://112293103027077',arcadeStickConsole='rbxassetid://100669752883004'
,arcadeStickConsoleFill='rbxassetid://122547243212983',archivebox=
'rbxassetid://121345229961059',archiveboxCircle='rbxassetid://98842142630967',
archiveboxCircleFill='rbxassetid://118356120505684',archiveboxFill=
'rbxassetid://93301170884322',arkit='rbxassetid://137506195249781',
arkitBadgeXmark='rbxassetid://112860435555999',arrow2Squarepath=
'rbxassetid://115537208650468',arrow3Trianglepath='rbxassetid://81605064455205',
arrowBackward='rbxassetid://88649419574770',arrowBackwardCircle=
'rbxassetid://136956454087601',arrowBackwardCircleDotted=
'rbxassetid://102449299281450',arrowBackwardCircleFill=
'rbxassetid://113290948178109',arrowBackwardSquare='rbxassetid://98664430133231'
,arrowBackwardSquareFill='rbxassetid://118804167090498',arrowBackwardToLine=
'rbxassetid://110504526302150',arrowBackwardToLineCircle=
'rbxassetid://78052803011890',arrowBackwardToLineCircleFill=
'rbxassetid://107890859844246',arrowBackwardToLineCompact=
'rbxassetid://138459990868775',arrowBackwardToLineSquare=
'rbxassetid://78531808011930',arrowBackwardToLineSquareFill=
'rbxassetid://75065759600319',arrowClockwise='rbxassetid://135150629431078',
arrowClockwiseCircle='rbxassetid://74157022752988',arrowClockwiseCircleFill=
'rbxassetid://116449962863671',arrowClockwiseSquare=
'rbxassetid://119196146574286',arrowClockwiseSquareFill=
'rbxassetid://134619956093951',arrowCounterclockwise=
'rbxassetid://93269551188316',arrowCounterclockwiseCircle=
'rbxassetid://100324999603105',arrowCounterclockwiseCircleFill=
'rbxassetid://89831785654730',arrowCounterclockwiseSquare=
'rbxassetid://120748383469686',arrowCounterclockwiseSquareFill=
'rbxassetid://100952327039099',arrowDown='rbxassetid://104294868419018',
arrowDownAndLineHorizontalAndArrowUp='rbxassetid://87886576322262',arrowDownApp=
'rbxassetid://126624351763492',arrowDownAppDashed='rbxassetid://120863880942317'
,arrowDownAppDashedTrianglebadgeExclamationmark='rbxassetid://102776085772699',
arrowDownAppFill='rbxassetid://117366485860412',arrowDownApplewatch=
'rbxassetid://90433452282294',arrowDownBackward='rbxassetid://118854524118128',
arrowDownBackwardAndArrowUpForward='rbxassetid://129996365679960',
arrowDownBackwardAndArrowUpForwardCircle='rbxassetid://106065835022812',
arrowDownBackwardAndArrowUpForwardCircleFill='rbxassetid://119097194369411',
arrowDownBackwardAndArrowUpForwardRectangle='rbxassetid://86325793969716',
arrowDownBackwardAndArrowUpForwardRectangleFill='rbxassetid://106014356084217',
arrowDownBackwardAndArrowUpForwardSquare='rbxassetid://95759279304249',
arrowDownBackwardAndArrowUpForwardSquareFill='rbxassetid://101483128565522',
arrowDownBackwardCircle='rbxassetid://101148976029987',
arrowDownBackwardCircleDotted='rbxassetid://101994800462988',
arrowDownBackwardCircleFill='rbxassetid://104416395931960',
arrowDownBackwardSquare='rbxassetid://120139080263601',
arrowDownBackwardSquareFill='rbxassetid://96397200712935',
arrowDownBackwardToptrailingRectangle='rbxassetid://128098505832607',
arrowDownBackwardToptrailingRectangleFill='rbxassetid://136959509151256',
arrowDownCircle='rbxassetid://135587411885714',arrowDownCircleBadgePause=
'rbxassetid://124364310110740',arrowDownCircleBadgePauseFill=
'rbxassetid://126034849419398',arrowDownCircleBadgeXmark=
'rbxassetid://132627732829179',arrowDownCircleBadgeXmarkFill=
'rbxassetid://118370194181839',arrowDownCircleDotted=
'rbxassetid://127920779547879',arrowDownCircleFill=
'rbxassetid://126613187533372',arrowDownDocument='rbxassetid://90055782991587',
arrowDownDocumentFill='rbxassetid://79473920816292',arrowDownForward=
'rbxassetid://139974283617157',arrowDownForwardAndArrowUpBackward=
'rbxassetid://127715462923536',arrowDownForwardAndArrowUpBackwardCircle=
'rbxassetid://99167961428062',arrowDownForwardAndArrowUpBackwardCircleFill=
'rbxassetid://90718624284226',arrowDownForwardAndArrowUpBackwardRectangle=
'rbxassetid://109896428717818',arrowDownForwardAndArrowUpBackwardRectangleFill=
'rbxassetid://101296521578239',arrowDownForwardAndArrowUpBackwardSquare=
'rbxassetid://79718568224638',arrowDownForwardAndArrowUpBackwardSquareFill=
'rbxassetid://118653902474315',arrowDownForwardCircle=
'rbxassetid://91129944003312',arrowDownForwardCircleDotted=
'rbxassetid://79058882401591',arrowDownForwardCircleFill=
'rbxassetid://90616558170424',arrowDownForwardSquare=
'rbxassetid://135965851538670',arrowDownForwardSquareFill=
'rbxassetid://86743623269835',arrowDownForwardTopleadingRectangle=
'rbxassetid://100959335820912',arrowDownForwardTopleadingRectangleFill=
'rbxassetid://116322978531995',arrowDownHeart='rbxassetid://136960602456421',
arrowDownHeartFill='rbxassetid://111091347386558',arrowDownLeft=
'rbxassetid://122224910211071',arrowDownLeftAndArrowUpRight=
'rbxassetid://104164888472588',arrowDownLeftAndArrowUpRightCircle=
'rbxassetid://139958788849042',arrowDownLeftAndArrowUpRightCircleFill=
'rbxassetid://77940274374626',arrowDownLeftAndArrowUpRightRectangle=
'rbxassetid://130268567739782',arrowDownLeftAndArrowUpRightRectangleFill=
'rbxassetid://136447163738546',arrowDownLeftAndArrowUpRightSquare=
'rbxassetid://74329478808503',arrowDownLeftAndArrowUpRightSquareFill=
'rbxassetid://112488682508039',arrowDownLeftArrowUpRight=
'rbxassetid://110501884912653',arrowDownLeftArrowUpRightCircle=
'rbxassetid://81099073033121',arrowDownLeftArrowUpRightCircleFill=
'rbxassetid://101109754050167',arrowDownLeftArrowUpRightSquare=
'rbxassetid://88334237843710',arrowDownLeftArrowUpRightSquareFill=
'rbxassetid://118701870591849',arrowDownLeftCircle='rbxassetid://92547732629924'
,arrowDownLeftCircleDotted='rbxassetid://95151928004771',arrowDownLeftCircleFill
='rbxassetid://86643102687783',arrowDownLeftSquare='rbxassetid://83024806847192'
,arrowDownLeftSquareFill='rbxassetid://112644786722286',
arrowDownLeftToprightRectangle='rbxassetid://113141341051779',
arrowDownLeftToprightRectangleFill='rbxassetid://130388914126671',
arrowDownLeftVideo='rbxassetid://76350513151515',arrowDownLeftVideoFill=
'rbxassetid://140633155175462',arrowDownMessage='rbxassetid://100621717832807',
arrowDownMessageFill='rbxassetid://74100213634491',arrowDownRight=
'rbxassetid://79448572967402',arrowDownRightAndArrowUpLeft=
'rbxassetid://89225125347394',arrowDownRightAndArrowUpLeftCircle=
'rbxassetid://80802938078543',arrowDownRightAndArrowUpLeftCircleFill=
'rbxassetid://140259126181191',arrowDownRightAndArrowUpLeftRectangle=
'rbxassetid://107575531690549',arrowDownRightAndArrowUpLeftRectangleFill=
'rbxassetid://113365716944083',arrowDownRightAndArrowUpLeftSquare=
'rbxassetid://120050363028423',arrowDownRightAndArrowUpLeftSquareFill=
'rbxassetid://131765067257388',arrowDownRightCircle=
'rbxassetid://134197654580585',arrowDownRightCircleDotted=
'rbxassetid://90832353961844',arrowDownRightCircleFill=
'rbxassetid://74812371090023',arrowDownRightSquare=
'rbxassetid://140176759330522',arrowDownRightSquareFill=
'rbxassetid://123563260022187',arrowDownRightTopleftRectangle=
'rbxassetid://71596950769323',arrowDownRightTopleftRectangleFill=
'rbxassetid://93249639234250',arrowDownSquare='rbxassetid://96495851984147',
arrowDownSquareFill='rbxassetid://78941122620807',arrowDownToLine=
'rbxassetid://81945854315577',arrowDownToLineCircle=
'rbxassetid://104062291929801',arrowDownToLineCircleFill=
'rbxassetid://90141383354318',arrowDownToLineCompact=
'rbxassetid://75925803459799',arrowDownToLineSquare=
'rbxassetid://105349654584160',arrowDownToLineSquareFill=
'rbxassetid://79175779364203',arrowForward='rbxassetid://121760727871708',
arrowForwardCircle='rbxassetid://122188146321824',arrowForwardCircleDotted=
'rbxassetid://84632482795162',arrowForwardCircleFill=
'rbxassetid://136358992052631',arrowForwardFolder='rbxassetid://110107371036130'
,arrowForwardFolderFill='rbxassetid://132247910751681',arrowForwardSquare=
'rbxassetid://72679546839781',arrowForwardSquareFill=
'rbxassetid://90595336174638',arrowForwardToLine='rbxassetid://132984755317478',
arrowForwardToLineCircle='rbxassetid://130410583070504',
arrowForwardToLineCircleFill='rbxassetid://88891501791499',
arrowForwardToLineCompact='rbxassetid://96760155810467',arrowForwardToLineSquare
='rbxassetid://97107689023381',arrowForwardToLineSquareFill=
'rbxassetid://140368370217658',arrowLeft='rbxassetid://139677317950411',
arrowLeftAndLineVerticalAndArrowRight='rbxassetid://76582002086211',
arrowLeftAndRight='rbxassetid://131255998904716',arrowLeftAndRightCircle=
'rbxassetid://92018708920904',arrowLeftAndRightCircleFill=
'rbxassetid://101260287153536',arrowLeftAndRightSquare=
'rbxassetid://106696311729076',arrowLeftAndRightSquareFill=
'rbxassetid://104053611756322',arrowLeftAndRightTextVertical=
'rbxassetid://105731168987658',arrowLeftArrowRight=
'rbxassetid://126907484829097',arrowLeftArrowRightCircle=
'rbxassetid://108565375252584',arrowLeftArrowRightCircleFill=
'rbxassetid://132777863386711',arrowLeftArrowRightSquare=
'rbxassetid://76772045577087',arrowLeftArrowRightSquareFill=
'rbxassetid://137418280059179',arrowLeftCircle='rbxassetid://128580341438564',
arrowLeftCircleDotted='rbxassetid://80098770076714',arrowLeftCircleFill=
'rbxassetid://129347210326426',arrowLeftSquare='rbxassetid://70731607187432',
arrowLeftSquareFill='rbxassetid://77669000354279',arrowLeftToLine=
'rbxassetid://84809777888169',arrowLeftToLineCircle=
'rbxassetid://95667050287745',arrowLeftToLineCircleFill=
'rbxassetid://133685867708333',arrowLeftToLineCompact=
'rbxassetid://108095528571274',arrowLeftToLineSquare=
'rbxassetid://101008265615734',arrowLeftToLineSquareFill=
'rbxassetid://115024811356910',arrowRight='rbxassetid://105335022791801',
arrowRightAndLineVerticalAndArrowLeft='rbxassetid://131068250358492',
arrowRightCircle='rbxassetid://132800764212309',arrowRightCircleDotted=
'rbxassetid://103089050211240',arrowRightCircleFill=
'rbxassetid://91030657053477',arrowRightFilledFilterArrowRight=
'rbxassetid://137853508742382',arrowRightPageOnClipboard=
'rbxassetid://73034395614819',arrowRightSquare='rbxassetid://87365895856110',
arrowRightSquareFill='rbxassetid://118077314182831',arrowRightToLine=
'rbxassetid://106599596369923',arrowRightToLineCircle=
'rbxassetid://132392375458718',arrowRightToLineCircleFill=
'rbxassetid://127030236541102',arrowRightToLineCompact=
'rbxassetid://85675258932891',arrowRightToLineSquare=
'rbxassetid://105804634316858',arrowRightToLineSquareFill=
'rbxassetid://130284453934854',arrowTrianglehead2Clockwise=
'rbxassetid://120004886078638',arrowTrianglehead2ClockwiseRotate90=
'rbxassetid://95004536158964',arrowTrianglehead2ClockwiseRotate90Camera=
'rbxassetid://83773355445722',arrowTrianglehead2ClockwiseRotate90CameraFill=
'rbxassetid://117069297266941',arrowTrianglehead2ClockwiseRotate90Circle=
'rbxassetid://76837546635855',arrowTrianglehead2ClockwiseRotate90CircleFill=
'rbxassetid://125646699018805',arrowTrianglehead2ClockwiseRotate90Icloud=
'rbxassetid://110842292651436',arrowTrianglehead2ClockwiseRotate90IcloudFill=
'rbxassetid://83156429648892',arrowTrianglehead2ClockwiseRotate90PageOnClipboard
='rbxassetid://92313237753356',arrowTrianglehead2Counterclockwise=
'rbxassetid://116637658638058',arrowTrianglehead2CounterclockwiseRotate90=
'rbxassetid://93633635072507',arrowTriangleheadBottomleftCapsulepathClockwise=
'rbxassetid://83435855503662',arrowTriangleheadBranch=
'rbxassetid://119639706252113',arrowTriangleheadClockwise=
'rbxassetid://113903120156035',arrowTriangleheadClockwiseHeart=
'rbxassetid://76711158700076',arrowTriangleheadClockwiseHeartFill=
'rbxassetid://111885492337179',arrowTriangleheadClockwiseIcloud=
'rbxassetid://119325834106076',arrowTriangleheadClockwiseIcloudFill=
'rbxassetid://130817770436829',arrowTriangleheadClockwiseRotate90=
'rbxassetid://125916637513059',arrowTriangleheadCounterclockwise=
'rbxassetid://81134858856836',arrowTriangleheadCounterclockwiseIcloud=
'rbxassetid://97631605490623',arrowTriangleheadCounterclockwiseIcloudFill=
'rbxassetid://124239436659602',arrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://103879478813346',
arrowTriangleheadLeftAndRightRighttriangleLeftRighttriangleRight=
'rbxassetid://95185575126651',
arrowTriangleheadLeftAndRightRighttriangleLeftRighttriangleRightFill=
'rbxassetid://113746416760123',arrowTriangleheadMerge=
'rbxassetid://93660888122611',arrowTriangleheadPull=
'rbxassetid://70848847762237',arrowTriangleheadRectanglepath=
'rbxassetid://122075661819073',arrowTriangleheadSwap=
'rbxassetid://122615966163021',arrowTriangleheadToprightCapsulepathClockwise=
'rbxassetid://87561863258163',arrowTriangleheadTurnUpRight=
'rbxassetid://112409191526627',arrowTriangleheadTurnUpRightCircle=
'rbxassetid://125092376767446',arrowTriangleheadTurnUpRightCircleFill=
'rbxassetid://126793442327731',arrowTriangleheadTurnUpRightDiamond=
'rbxassetid://85736667530199',arrowTriangleheadTurnUpRightDiamondFill=
'rbxassetid://106982346982974',
arrowTriangleheadUpAndDownRighttriangleUpRighttriangleDown=
'rbxassetid://85377495785588',
arrowTriangleheadUpAndDownRighttriangleUpRighttriangleDownFill=
'rbxassetid://123977430406222',arrowTurnDownLeft='rbxassetid://132895074468769',
arrowTurnDownRight='rbxassetid://106816227955900',arrowTurnLeftDown=
'rbxassetid://81993128525415',arrowTurnLeftUp='rbxassetid://72953914184632',
arrowTurnRightDown='rbxassetid://93298093089829',arrowTurnRightUp=
'rbxassetid://82753096109690',arrowTurnUpForwardIphone=
'rbxassetid://126615799314276',arrowTurnUpForwardIphoneFill=
'rbxassetid://94877893999375',arrowTurnUpLeft='rbxassetid://92961717180242',
arrowTurnUpRight='rbxassetid://99344786740317',arrowUp=
'rbxassetid://78648712658851',arrowUpAndDown='rbxassetid://86116303630216',
arrowUpAndDownAndArrowLeftAndRight='rbxassetid://138985551455035',
arrowUpAndDownAndSparkles='rbxassetid://81684341236209',arrowUpAndDownCircle=
'rbxassetid://75916292096750',arrowUpAndDownCircleFill=
'rbxassetid://75127469037390',arrowUpAndDownSquare=
'rbxassetid://114110154035595',arrowUpAndDownSquareFill=
'rbxassetid://75202394337547',arrowUpAndDownTextHorizontal=
'rbxassetid://121347816102410',arrowUpAndLineHorizontalAndArrowDown=
'rbxassetid://105622726329752',arrowUpAndPersonRectanglePortrait=
'rbxassetid://130823180804285',arrowUpAndPersonRectangleTurnLeft=
'rbxassetid://85243691603750',arrowUpAndPersonRectangleTurnRight=
'rbxassetid://105085966547216',arrowUpArrowDown='rbxassetid://113515949560452',
arrowUpArrowDownCircle='rbxassetid://121460592181765',arrowUpArrowDownCircleFill
='rbxassetid://79203277607685',arrowUpArrowDownSquare=
'rbxassetid://137035914755347',arrowUpArrowDownSquareFill=
'rbxassetid://78686762407726',arrowUpBackward='rbxassetid://87724093939497',
arrowUpBackwardAndArrowDownForward='rbxassetid://86635108527984',
arrowUpBackwardAndArrowDownForwardCircle='rbxassetid://115317188393520',
arrowUpBackwardAndArrowDownForwardCircleFill='rbxassetid://77043906356644',
arrowUpBackwardAndArrowDownForwardRectangle='rbxassetid://89847106989116',
arrowUpBackwardAndArrowDownForwardRectangleFill='rbxassetid://114674554996662',
arrowUpBackwardAndArrowDownForwardSquare='rbxassetid://96097826426907',
arrowUpBackwardAndArrowDownForwardSquareFill='rbxassetid://100908924982344',
arrowUpBackwardBottomtrailingRectangle='rbxassetid://132306797856286',
arrowUpBackwardBottomtrailingRectangleFill='rbxassetid://121132174005134',
arrowUpBackwardCircle='rbxassetid://87697874759260',arrowUpBackwardCircleDotted=
'rbxassetid://72881423591822',arrowUpBackwardCircleFill=
'rbxassetid://120193357020420',arrowUpBackwardSquare=
'rbxassetid://71077852083839',arrowUpBackwardSquareFill=
'rbxassetid://93398569903581',arrowUpBin='rbxassetid://106712407901427',
arrowUpBinFill='rbxassetid://124011006230787',arrowUpCircle=
'rbxassetid://94911675961250',arrowUpCircleBadgeClock=
'rbxassetid://125476968673977',arrowUpCircleDotted=
'rbxassetid://111193851076319',arrowUpCircleFill='rbxassetid://111941746337748',
arrowUpDocument='rbxassetid://117304311448174',arrowUpDocumentFill=
'rbxassetid://96587047161399',arrowUpFolder='rbxassetid://119174018910178',
arrowUpFolderFill='rbxassetid://127574661082745',arrowUpForward=
'rbxassetid://108134164414127',arrowUpForwardAndArrowDownBackward=
'rbxassetid://130767770587903',arrowUpForwardAndArrowDownBackwardCircle=
'rbxassetid://107376465009384',arrowUpForwardAndArrowDownBackwardCircleFill=
'rbxassetid://103317843905876',arrowUpForwardAndArrowDownBackwardRectangle=
'rbxassetid://115453529068587',arrowUpForwardAndArrowDownBackwardRectangleFill=
'rbxassetid://79439647053232',arrowUpForwardAndArrowDownBackwardSquare=
'rbxassetid://92612164951517',arrowUpForwardAndArrowDownBackwardSquareFill=
'rbxassetid://70813042781223',arrowUpForwardApp='rbxassetid://112829959970173',
arrowUpForwardAppFill='rbxassetid://91761460498076',
arrowUpForwardBottomleadingRectangle='rbxassetid://134640132914184',
arrowUpForwardBottomleadingRectangleFill='rbxassetid://122314628337723',
arrowUpForwardCircle='rbxassetid://109463155016717',arrowUpForwardCircleDotted=
'rbxassetid://108263917514812',arrowUpForwardCircleFill=
'rbxassetid://77346795770693',arrowUpForwardSquare='rbxassetid://74557125136657'
,arrowUpForwardSquareFill='rbxassetid://119788530957673',arrowUpHeart=
'rbxassetid://81211473277206',arrowUpHeartFill='rbxassetid://112776567008638',
arrowUpLeft='rbxassetid://110082174383245',arrowUpLeftAndArrowDownRight=
'rbxassetid://134847585698412',arrowUpLeftAndArrowDownRightCircle=
'rbxassetid://130371359392714',arrowUpLeftAndArrowDownRightCircleFill=
'rbxassetid://132427830878732',arrowUpLeftAndArrowDownRightRectangle=
'rbxassetid://112294474196779',arrowUpLeftAndArrowDownRightRectangleFill=
'rbxassetid://125360402793191',arrowUpLeftAndArrowDownRightSquare=
'rbxassetid://83415006038142',arrowUpLeftAndArrowDownRightSquareFill=
'rbxassetid://115887822292112',arrowUpLeftAndDownRightAndArrowUpRightAndDownLeft
='rbxassetid://129739556524804',arrowUpLeftAndDownRightMagnifyingglass=
'rbxassetid://137681018745874',arrowUpLeftArrowDownRight=
'rbxassetid://75439123019508',arrowUpLeftArrowDownRightCircle=
'rbxassetid://105643094155741',arrowUpLeftArrowDownRightCircleFill=
'rbxassetid://131547709448660',arrowUpLeftArrowDownRightSquare=
'rbxassetid://85909271280986',arrowUpLeftArrowDownRightSquareFill=
'rbxassetid://99819888059672',arrowUpLeftBottomrightRectangle=
'rbxassetid://91558034145888',arrowUpLeftBottomrightRectangleFill=
'rbxassetid://100287102307407',arrowUpLeftCircle='rbxassetid://121309248454944',
arrowUpLeftCircleDotted='rbxassetid://123064294982538',arrowUpLeftCircleFill=
'rbxassetid://78043906697669',arrowUpLeftSquare='rbxassetid://73015943041948',
arrowUpLeftSquareFill='rbxassetid://102556879413712',arrowUpMessage=
'rbxassetid://94225019561009',arrowUpMessageFill='rbxassetid://82404908556915',
arrowUpPageOnClipboard='rbxassetid://78980645203354',arrowUpRight=
'rbxassetid://138844888875215',arrowUpRightAndArrowDownLeft=
'rbxassetid://114866781443213',arrowUpRightAndArrowDownLeftCircle=
'rbxassetid://132105309061719',arrowUpRightAndArrowDownLeftCircleFill=
'rbxassetid://71412626619086',arrowUpRightAndArrowDownLeftRectangle=
'rbxassetid://73363578686738',arrowUpRightAndArrowDownLeftRectangleFill=
'rbxassetid://91445141227731',arrowUpRightAndArrowDownLeftSquare=
'rbxassetid://86339485660754',arrowUpRightAndArrowDownLeftSquareFill=
'rbxassetid://71919422941284',arrowUpRightBottomleftRectangle=
'rbxassetid://130762630351301',arrowUpRightBottomleftRectangleFill=
'rbxassetid://95630843701625',arrowUpRightCircle='rbxassetid://81069070166818',
arrowUpRightCircleDotted='rbxassetid://97345855116158',arrowUpRightCircleFill=
'rbxassetid://128938699095412',arrowUpRightSquare='rbxassetid://85191059189074',
arrowUpRightSquareFill='rbxassetid://137785035586451',arrowUpRightVideo=
'rbxassetid://90919665747630',arrowUpRightVideoFill=
'rbxassetid://88874555643489',arrowUpSquare='rbxassetid://138634860884120',
arrowUpSquareFill='rbxassetid://120264192976826',arrowUpToLine=
'rbxassetid://88548334886822',arrowUpToLineCircle='rbxassetid://83360733774110',
arrowUpToLineCircleFill='rbxassetid://108275997754139',arrowUpToLineCompact=
'rbxassetid://74427170938065',arrowUpToLineSquare='rbxassetid://137278763514757'
,arrowUpToLineSquareFill='rbxassetid://74700745163970',arrowUpTrash=
'rbxassetid://108944881391784',arrowUpTrashFill='rbxassetid://82802068079538',
arrowUturnBackward='rbxassetid://84932065764436',arrowUturnBackwardCircle=
'rbxassetid://109075671313648',arrowUturnBackwardCircleBadgeEllipsis=
'rbxassetid://102431303478130',arrowUturnBackwardCircleFill=
'rbxassetid://82112623202198',arrowUturnBackwardSquare=
'rbxassetid://91917148305042',arrowUturnBackwardSquareFill=
'rbxassetid://99547665686894',arrowUturnDown='rbxassetid://91557237297615',
arrowUturnDownCircle='rbxassetid://88762138487585',arrowUturnDownCircleFill=
'rbxassetid://125070612634633',arrowUturnDownSquare=
'rbxassetid://82491208720289',arrowUturnDownSquareFill=
'rbxassetid://140476075043878',arrowUturnForward='rbxassetid://125471619268828',
arrowUturnForwardCircle='rbxassetid://123731708760049',
arrowUturnForwardCircleFill='rbxassetid://86954998472846',
arrowUturnForwardSquare='rbxassetid://119862778570014',
arrowUturnForwardSquareFill='rbxassetid://73557234553032',arrowUturnLeft=
'rbxassetid://75706868554870',arrowUturnLeftCircle='rbxassetid://80299087209180'
,arrowUturnLeftCircleBadgeEllipsis='rbxassetid://76418451999894',
arrowUturnLeftCircleFill='rbxassetid://111850081065384',arrowUturnLeftSquare=
'rbxassetid://101145741063035',arrowUturnLeftSquareFill=
'rbxassetid://138477537092319',arrowUturnRight='rbxassetid://85195579204455',
arrowUturnRightCircle='rbxassetid://137184521519714',arrowUturnRightCircleFill=
'rbxassetid://96886515578405',arrowUturnRightSquare=
'rbxassetid://84513404712444',arrowUturnRightSquareFill=
'rbxassetid://87526577867039',arrowUturnUp='rbxassetid://130075543513615',
arrowUturnUpCircle='rbxassetid://75243570930387',arrowUturnUpCircleFill=
'rbxassetid://133907130193679',arrowUturnUpSquare='rbxassetid://124293795803561'
,arrowUturnUpSquareFill='rbxassetid://114646903692155',arrowkeys=
'rbxassetid://107093674674175',arrowkeysDownFilled=
'rbxassetid://139314313798595',arrowkeysFill='rbxassetid://83701399567141',
arrowkeysLeftFilled='rbxassetid://80905415438039',arrowkeysRightFilled=
'rbxassetid://78361096026269',arrowkeysUpFilled='rbxassetid://76100553966528',
arrowshapeBackward='rbxassetid://103946413747803',arrowshapeBackwardCircle=
'rbxassetid://96473706444669',arrowshapeBackwardCircleFill=
'rbxassetid://78185643268471',arrowshapeBackwardFill=
'rbxassetid://137234108178990',arrowshapeBounceForward=
'rbxassetid://104361688592034',arrowshapeBounceForwardFill=
'rbxassetid://133551113789028',arrowshapeBounceRight=
'rbxassetid://77629075456961',arrowshapeBounceRightFill=
'rbxassetid://89650738004209',arrowshapeDown='rbxassetid://97389010768394',
arrowshapeDownCircle='rbxassetid://77919837179930',arrowshapeDownCircleFill=
'rbxassetid://111547932661301',arrowshapeDownFill='rbxassetid://99240071360620',
arrowshapeForward='rbxassetid://88362661062616',arrowshapeForwardCircle=
'rbxassetid://84389407203275',arrowshapeForwardCircleFill=
'rbxassetid://78338063364751',arrowshapeForwardFill=
'rbxassetid://95436585159679',arrowshapeLeft='rbxassetid://98701118720679',
arrowshapeLeftArrowshapeRight='rbxassetid://121937636687253',
arrowshapeLeftArrowshapeRightFill='rbxassetid://133886606502645',
arrowshapeLeftCircle='rbxassetid://71393237208194',arrowshapeLeftCircleFill=
'rbxassetid://136385477516373',arrowshapeLeftFill='rbxassetid://118305835198238'
,arrowshapeRight='rbxassetid://120488785795747',arrowshapeRightCircle=
'rbxassetid://121626085651476',arrowshapeRightCircleFill=
'rbxassetid://76461671929970',arrowshapeRightFill='rbxassetid://70999924264432',
arrowshapeTurnUpBackward='rbxassetid://78881537733143',arrowshapeTurnUpBackward2
='rbxassetid://107092825956456',arrowshapeTurnUpBackward2Circle=
'rbxassetid://137756561495871',arrowshapeTurnUpBackward2CircleFill=
'rbxassetid://135826797352330',arrowshapeTurnUpBackward2Fill=
'rbxassetid://131562286201667',arrowshapeTurnUpBackwardBadgeClock=
'rbxassetid://135028155928594',arrowshapeTurnUpBackwardBadgeClockFill=
'rbxassetid://73450872932149',arrowshapeTurnUpBackwardCircle=
'rbxassetid://71825408205036',arrowshapeTurnUpBackwardCircleFill=
'rbxassetid://111623422888025',arrowshapeTurnUpBackwardFill=
'rbxassetid://109125772896311',arrowshapeTurnUpForward=
'rbxassetid://76816503115863',arrowshapeTurnUpForwardCircle=
'rbxassetid://98602961202921',arrowshapeTurnUpForwardCircleFill=
'rbxassetid://70470114130488',arrowshapeTurnUpForwardFill=
'rbxassetid://92381825435352',arrowshapeTurnUpLeft=
'rbxassetid://108614332890595',arrowshapeTurnUpLeft2=
'rbxassetid://78716969962631',arrowshapeTurnUpLeft2Circle=
'rbxassetid://123519063994380',arrowshapeTurnUpLeft2CircleFill=
'rbxassetid://113915966573413',arrowshapeTurnUpLeft2Fill=
'rbxassetid://86951174248840',arrowshapeTurnUpLeftCircle=
'rbxassetid://73601074472826',arrowshapeTurnUpLeftCircleFill=
'rbxassetid://136740410564323',arrowshapeTurnUpLeftFill=
'rbxassetid://94219456241500',arrowshapeTurnUpRight=
'rbxassetid://106325504068133',arrowshapeTurnUpRightCircle=
'rbxassetid://75919927711551',arrowshapeTurnUpRightCircleFill=
'rbxassetid://106669100525653',arrowshapeTurnUpRightFill=
'rbxassetid://134006299248390',arrowshapeUp='rbxassetid://101998758692791',
arrowshapeUpCircle='rbxassetid://99257685761594',arrowshapeUpCircleFill=
'rbxassetid://96806111160193',arrowshapeUpFill='rbxassetid://88008006362903',
arrowshapeZigzagForward='rbxassetid://129549353799543',
arrowshapeZigzagForwardFill='rbxassetid://106898814741078',arrowshapeZigzagRight
='rbxassetid://103673619735369',arrowshapeZigzagRightFill=
'rbxassetid://130759407110780',arrowtriangleBackward=
'rbxassetid://133521659387505',arrowtriangleBackwardCircle=
'rbxassetid://123787083134802',arrowtriangleBackwardCircleFill=
'rbxassetid://126681849588441',arrowtriangleBackwardFill=
'rbxassetid://111916009128209',arrowtriangleBackwardSquare=
'rbxassetid://140338552398565',arrowtriangleBackwardSquareFill=
'rbxassetid://74805844172505',arrowtriangleDown='rbxassetid://78561539908893',
arrowtriangleDownCircle='rbxassetid://77571811725142',
arrowtriangleDownCircleFill='rbxassetid://105503627251065',arrowtriangleDownFill
='rbxassetid://83161926977947',arrowtriangleDownSquare=
'rbxassetid://138420790717673',arrowtriangleDownSquareFill=
'rbxassetid://91021138374724',arrowtriangleForward='rbxassetid://80300262330695'
,arrowtriangleForwardCircle='rbxassetid://88365381729452',
arrowtriangleForwardCircleFill='rbxassetid://136664536116197',
arrowtriangleForwardFill='rbxassetid://131170560324771',
arrowtriangleForwardSquare='rbxassetid://94267906643716',
arrowtriangleForwardSquareFill='rbxassetid://115669972392572',arrowtriangleLeft=
'rbxassetid://82742410867767',
arrowtriangleLeftAndLineVerticalAndArrowtriangleRight=
'rbxassetid://82250512181706',
arrowtriangleLeftAndLineVerticalAndArrowtriangleRightFill=
'rbxassetid://75120863415970',arrowtriangleLeftCircle=
'rbxassetid://130940545964020',arrowtriangleLeftCircleFill=
'rbxassetid://91597184747625',arrowtriangleLeftFill=
'rbxassetid://100246673935435',arrowtriangleLeftSquare=
'rbxassetid://138937088832435',arrowtriangleLeftSquareFill=
'rbxassetid://78816347161577',arrowtriangleRight='rbxassetid://120603282360061',
arrowtriangleRightAndLineVerticalAndArrowtriangleLeft=
'rbxassetid://125551472926573',
arrowtriangleRightAndLineVerticalAndArrowtriangleLeftFill=
'rbxassetid://137442224732768',arrowtriangleRightCircle=
'rbxassetid://137176667486761',arrowtriangleRightCircleFill=
'rbxassetid://108534551246412',arrowtriangleRightFill=
'rbxassetid://135662872907406',arrowtriangleRightSquare=
'rbxassetid://136702219548567',arrowtriangleRightSquareFill=
'rbxassetid://86559277753252',arrowtriangleUp='rbxassetid://111075032702135',
arrowtriangleUpArrowtriangleDownWindowLeft='rbxassetid://111106358415702',
arrowtriangleUpArrowtriangleDownWindowRight='rbxassetid://119754928116595',
arrowtriangleUpCircle='rbxassetid://135791635467358',arrowtriangleUpCircleFill=
'rbxassetid://77906388596939',arrowtriangleUpFill='rbxassetid://95395937128837',
arrowtriangleUpSquare='rbxassetid://121847518853496',arrowtriangleUpSquareFill=
'rbxassetid://90626000681247',aspectratio='rbxassetid://98517185380471',
aspectratioFill='rbxassetid://102579851046592',asterisk=
'rbxassetid://88871616629375',asteriskCircle='rbxassetid://133395747175893',
asteriskCircleFill='rbxassetid://139028990558441',at=
'rbxassetid://137471691924175',atBadgeMinus='rbxassetid://134623783886552',
atBadgePlus='rbxassetid://135293868255291',atCircle=
'rbxassetid://75936351641093',atCircleFill='rbxassetid://134377411625052',atom=
'rbxassetid://108843899986154',audioJackMono='rbxassetid://122663599339745',
audioJackStereo='rbxassetid://106388714289332',australianFootball=
'rbxassetid://83717210268275',australianFootballCircle=
'rbxassetid://91216938435305',australianFootballCircleFill=
'rbxassetid://119703555005899',australianFootballFill=
'rbxassetid://91615056179585',australiandollarsign=
'rbxassetid://108383329795594',
australiandollarsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://103619465363524',australiandollarsignBankBuilding=
'rbxassetid://112691589231459',australiandollarsignBankBuildingFill=
'rbxassetid://110933280500384',australiandollarsignCircle=
'rbxassetid://138087916288699',australiandollarsignCircleFill=
'rbxassetid://139132160908400',australiandollarsignGaugeChartLefthalfRighthalf=
'rbxassetid://105231666559232',
australiandollarsignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://82562990214305',australiandollarsignRing=
'rbxassetid://107065817248382',australiandollarsignRingDashed=
'rbxassetid://98956564238236',australiandollarsignSquare=
'rbxassetid://105212688231309',australiandollarsignSquareFill=
'rbxassetid://75954055268212',australsign='rbxassetid://137973006716083',
australsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://130848259106826',australsignBankBuilding=
'rbxassetid://94265426732688',australsignBankBuildingFill=
'rbxassetid://123552301428619',australsignCircle='rbxassetid://108380187386176',
australsignCircleFill='rbxassetid://127875262466300',
australsignGaugeChartLefthalfRighthalf='rbxassetid://70536095598981',
australsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://100233677044940',
australsignRing='rbxassetid://88317124938109',australsignRingDashed=
'rbxassetid://97213251184448',australsignSquare='rbxassetid://122311949572306',
australsignSquareFill='rbxassetid://94187640679425',automaticBrakesignal=
'rbxassetid://112399930314317',automaticHeadlightHighBeam=
'rbxassetid://135968366756093',automaticHeadlightHighBeamFill=
'rbxassetid://139626180694517',automaticHeadlightLowBeam=
'rbxassetid://82654718912628',automaticHeadlightLowBeamFill=
'rbxassetid://107178223306087',autostartstop='rbxassetid://77457912590274',
autostartstopSlash='rbxassetid://114435810438487',
autostartstopTrianglebadgeExclamationmark='rbxassetid://72480057980841',avRemote
='rbxassetid://96333083759338',avRemoteFill='rbxassetid://103929453784307',axle2
='rbxassetid://75705790851902',axle2DriveshaftDisengaged=
'rbxassetid://85396555863957',axle2FrontAndRearEngaged=
'rbxassetid://120452693782445',axle2FrontDisengaged=
'rbxassetid://129154377234623',axle2FrontEngaged='rbxassetid://80501466407638',
axle2RearDisengaged='rbxassetid://80324857349654',axle2RearEngaged=
'rbxassetid://132431074188989',axle2RearLock='rbxassetid://75264943176879',
bCircle='rbxassetid://109038084515649',bCircleFill='rbxassetid://75555363720266'
,bSquare='rbxassetid://111811804858729',bSquareFill=
'rbxassetid://128837014096906',backpack='rbxassetid://105195953579349',
backpackCircle='rbxassetid://106407965386940',backpackCircleFill=
'rbxassetid://85475403012001',backpackFill='rbxassetid://131750104401055',
backpackSensorTagRadiowavesLeftAndRight='rbxassetid://128407574860682',
backpackSensorTagRadiowavesLeftAndRightFill='rbxassetid://100870002764956',
backward='rbxassetid://122427584897716',backwardCircle=
'rbxassetid://130281893184037',backwardCircleFill='rbxassetid://95748082741134',
backwardEnd='rbxassetid://73396673985237',backwardEndAlt=
'rbxassetid://118305621946322',backwardEndAltFill='rbxassetid://127445169423377'
,backwardEndCircle='rbxassetid://92798094076866',backwardEndCircleFill=
'rbxassetid://140411571509914',backwardEndFill='rbxassetid://138630184521335',
backwardFill='rbxassetid://81244210367969',backwardFrame=
'rbxassetid://131044827344482',backwardFrameFill='rbxassetid://113681075822442',
badgePlusRadiowavesForward='rbxassetid://80276313107018',
badgePlusRadiowavesRight='rbxassetid://104524636862542',bag=
'rbxassetid://83806619279503',bagBadgeMinus='rbxassetid://88414309827799',
bagBadgePlus='rbxassetid://95221444956038',bagBadgeQuestionmark=
'rbxassetid://98313201554730',bagCircle='rbxassetid://90936649788632',
bagCircleFill='rbxassetid://132136901130565',bagFill=
'rbxassetid://133362226558488',bagFillBadgeMinus='rbxassetid://96219013654249',
bagFillBadgePlus='rbxassetid://101245370544483',bagFillBadgeQuestionmark=
'rbxassetid://108878208237447',bahtsign='rbxassetid://74124698800888',
bahtsignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://73848213936133',
bahtsignBankBuilding='rbxassetid://104523668446152',bahtsignBankBuildingFill=
'rbxassetid://128502368268696',bahtsignCircle='rbxassetid://121720395197210',
bahtsignCircleFill='rbxassetid://128305148458106',
bahtsignGaugeChartLefthalfRighthalf='rbxassetid://132156928740514',
bahtsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://127536612463560',
bahtsignRing='rbxassetid://86639737855130',bahtsignRingDashed=
'rbxassetid://96197994846363',bahtsignSquare='rbxassetid://134719432492683',
bahtsignSquareFill='rbxassetid://97050155065694',balloon=
'rbxassetid://104440599584995',balloon2='rbxassetid://132502412439183',
balloon2Fill='rbxassetid://119048138308879',balloonFill=
'rbxassetid://124491712982295',bandage='rbxassetid://138446349462290',
bandageFill='rbxassetid://80002522608083',banknote=
'rbxassetid://136343080453229',banknoteFill='rbxassetid://116710375951738',
barcode='rbxassetid://117287404870584',barcodeViewfinder=
'rbxassetid://122128534490235',barometer='rbxassetid://72325164390494',baseUnit=
'rbxassetid://100753773581760',baseball='rbxassetid://97571414419713',
baseballCircle='rbxassetid://131671829844062',baseballCircleFill=
'rbxassetid://117106713881204',baseballDiamondBases=
'rbxassetid://111867050801343',baseballDiamondBasesOutsIndicator=
'rbxassetid://93708945096775',baseballFill='rbxassetid://85157186852562',basket=
'rbxassetid://106180348978806',basketFill='rbxassetid://136755744597949',
basketball='rbxassetid://109068809121703',basketballCircle=
'rbxassetid://91774708796019',basketballCircleFill='rbxassetid://72598040742035'
,basketballFill='rbxassetid://72986631471097',bathtub=
'rbxassetid://136389567560332',bathtubFill='rbxassetid://97822181240087',
battery0percent='rbxassetid://109801745750538',battery100percent=
'rbxassetid://92406047854421',battery100percentBolt=
'rbxassetid://139235463865177',battery100percentCircle=
'rbxassetid://100741582191314',battery100percentCircleFill=
'rbxassetid://106944163430713',battery25percent='rbxassetid://72894607867936',
battery50percent='rbxassetid://76241070440884',battery75percent=
'rbxassetid://117533833119206',batteryblock='rbxassetid://121629553249088',
batteryblockFill='rbxassetid://101347307883171',batteryblockSlash=
'rbxassetid://121610081368628',batteryblockSlashFill=
'rbxassetid://74028036721108',batteryblockStack='rbxassetid://115116517381557',
batteryblockStackBadgeSnowflake='rbxassetid://78199827655256',
batteryblockStackBadgeSnowflakeFill='rbxassetid://92623354556534',
batteryblockStackFill='rbxassetid://125795512213710',
batteryblockStackTrianglebadgeExclamationmark='rbxassetid://123811371527725',
batteryblockStackTrianglebadgeExclamationmarkFill='rbxassetid://94880673974554',
beachUmbrella='rbxassetid://72865469806459',beachUmbrellaFill=
'rbxassetid://96407034761761',beatsEarphones='rbxassetid://73621409785573',
beatsFitpro='rbxassetid://117645606044444',beatsFitproChargingcase=
'rbxassetid://117440666717597',beatsFitproChargingcaseFill=
'rbxassetid://71759632509502',beatsFitproLeft='rbxassetid://88418709068625',
beatsFitproRight='rbxassetid://115830286382559',beatsHeadphones=
'rbxassetid://73380840337035',beatsPill='rbxassetid://93439483257162',
beatsPillFill='rbxassetid://95478226585165',beatsPowerbeats=
'rbxassetid://81774880364018',beatsPowerbeats3='rbxassetid://74951439393133',
beatsPowerbeats3Left='rbxassetid://101932876942063',beatsPowerbeats3Right=
'rbxassetid://135752504888114',beatsPowerbeatsLeft='rbxassetid://97445451933143'
,beatsPowerbeatsPro='rbxassetid://127293771112234',beatsPowerbeatsPro2=
'rbxassetid://136525865662552',beatsPowerbeatsPro2Chargingcase=
'rbxassetid://112524730561658',beatsPowerbeatsPro2ChargingcaseFill=
'rbxassetid://82844342134163',beatsPowerbeatsPro2Left=
'rbxassetid://93989999644733',beatsPowerbeatsPro2Right=
'rbxassetid://91812278494548',beatsPowerbeatsProChargingcase=
'rbxassetid://133263655529236',beatsPowerbeatsProChargingcaseFill=
'rbxassetid://99941850096551',beatsPowerbeatsProLeft=
'rbxassetid://70990272965839',beatsPowerbeatsProRight=
'rbxassetid://110928518837662',beatsPowerbeatsRight=
'rbxassetid://106040814246712',beatsSolobuds='rbxassetid://81232374366099',
beatsSolobudsChargingcase='rbxassetid://71797823184677',
beatsSolobudsChargingcaseFill='rbxassetid://101814016626767',beatsSolobudsLeft=
'rbxassetid://71958672695604',beatsSolobudsRight='rbxassetid://96581298863151',
beatsStudiobuds='rbxassetid://111451076752414',beatsStudiobudsChargingcase=
'rbxassetid://73000765400424',beatsStudiobudsChargingcaseFill=
'rbxassetid://109848496275498',beatsStudiobudsLeft=
'rbxassetid://137326830510510',beatsStudiobudsPlus=
'rbxassetid://115554839561360',beatsStudiobudsPlusChargingcase=
'rbxassetid://126239738972103',beatsStudiobudsPlusChargingcaseFill=
'rbxassetid://80657113028988',beatsStudiobudsPlusLeft=
'rbxassetid://75699522736651',beatsStudiobudsPlusRight=
'rbxassetid://114336760507028',beatsStudiobudsRight=
'rbxassetid://95674926492092',bedDouble='rbxassetid://101701657145902',
bedDoubleBadgeCheckmark='rbxassetid://109375568035932',
bedDoubleBadgeCheckmarkFill='rbxassetid://120398540124030',bedDoubleCircle=
'rbxassetid://71145319148752',bedDoubleCircleFill='rbxassetid://92627250811342',
bedDoubleFill='rbxassetid://129538544854607',bell='rbxassetid://133308773796467'
,bellAndWavesLeftAndRight='rbxassetid://121214018166023',
bellAndWavesLeftAndRightFill='rbxassetid://88807057176486',bellBadge=
'rbxassetid://102918378539260',bellBadgeCircle='rbxassetid://96523824553022',
bellBadgeCircleFill='rbxassetid://103345485539554',bellBadgeFill=
'rbxassetid://82918576077557',bellBadgeSlash='rbxassetid://102012144577464',
bellBadgeSlashFill='rbxassetid://86863600694155',bellBadgeWaveform=
'rbxassetid://137731188990608',bellBadgeWaveformFill=
'rbxassetid://91685274004740',bellBadgeWaveformSlash=
'rbxassetid://139347903627441',bellBadgeWaveformSlashFill=
'rbxassetid://121644601155346',bellCircle='rbxassetid://119385063880385',
bellCircleFill='rbxassetid://98518266376193',bellFill=
'rbxassetid://120560073129118',bellSlash='rbxassetid://131140638570899',
bellSlashCircle='rbxassetid://101842323179229',bellSlashCircleFill=
'rbxassetid://115293256505054',bellSlashFill='rbxassetid://104881180476235',
bellSquare='rbxassetid://96391651511460',bellSquareFill=
'rbxassetid://114947742366600',beziercurve='rbxassetid://100185315689380',
bicycle='rbxassetid://81287373353221',bicycleCircle=
'rbxassetid://101135313427799',bicycleCircleFill='rbxassetid://123710817001547',
bicycleSensorTagRadiowavesLeftAndRight='rbxassetid://85373873458550',
bicycleSensorTagRadiowavesLeftAndRightFill='rbxassetid://92824033944913',
binoculars='rbxassetid://82003982039983',binocularsCircle=
'rbxassetid://74444046694959',binocularsCircleFill=
'rbxassetid://105266215858774',binocularsFill='rbxassetid://80941766165614',bird
='rbxassetid://130275772797284',birdCircle='rbxassetid://103178316855292',
birdCircleFill='rbxassetid://117217024861213',birdFill=
'rbxassetid://106346146659683',birthdayCake='rbxassetid://109061723759610',
birthdayCakeFill='rbxassetid://126609361495378',bitcoinsign=
'rbxassetid://85045716322963',
bitcoinsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://139903362520300',bitcoinsignBankBuilding=
'rbxassetid://100134569219475',bitcoinsignBankBuildingFill=
'rbxassetid://130799347858075',bitcoinsignCircle='rbxassetid://129872062077257',
bitcoinsignCircleFill='rbxassetid://125803775641316',
bitcoinsignGaugeChartLefthalfRighthalf='rbxassetid://86873732275506',
bitcoinsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://85495972134697',
bitcoinsignRing='rbxassetid://128221652848711',bitcoinsignRingDashed=
'rbxassetid://71179864949845',bitcoinsignSquare='rbxassetid://135576039906233',
bitcoinsignSquareFill='rbxassetid://120728418357680',blindsHorizontalClosed=
'rbxassetid://101420800756552',blindsHorizontalOpen=
'rbxassetid://129804746319995',blindsVerticalClosed=
'rbxassetid://107585669625798',blindsVerticalOpen='rbxassetid://133263406766885'
,bloodPressureCuff='rbxassetid://121817772408929',
bloodPressureCuffBadgeGaugeWithNeedle='rbxassetid://84032836703049',
bloodPressureCuffBadgeGaugeWithNeedleFill='rbxassetid://124578156567435',
bloodPressureCuffFill='rbxassetid://107378979484859',bold=
'rbxassetid://103508086257150',boldItalicUnderline=
'rbxassetid://125199208998114',boldUnderline='rbxassetid://77310772877118',bolt=
'rbxassetid://112193227421813',boltBadgeAutomatic='rbxassetid://122112691291736'
,boltBadgeAutomaticFill='rbxassetid://140324573909470',boltBadgeCheckmark=
'rbxassetid://99899769150346',boltBadgeCheckmarkFill=
'rbxassetid://127797181436416',boltBadgeClock='rbxassetid://99768130135511',
boltBadgeClockFill='rbxassetid://91456545149386',boltBadgeXmark=
'rbxassetid://94502185545264',boltBadgeXmarkFill='rbxassetid://91288260823755',
boltBatteryblock='rbxassetid://91868076624899',boltBatteryblockFill=
'rbxassetid://133692683566130',boltBrakesignal='rbxassetid://73920694387621',
boltCar='rbxassetid://125466798838914',boltCarCircle=
'rbxassetid://116306626599658',boltCarCircleFill='rbxassetid://101258013169069',
boltCarFill='rbxassetid://114448131958206',boltCircle=
'rbxassetid://87781552660597',boltCircleFill='rbxassetid://131576589857912',
boltFill='rbxassetid://71909592017771',boltHeart='rbxassetid://110674472844382',
boltHeartFill='rbxassetid://87457386765556',boltHorizontal=
'rbxassetid://78421984366839',boltHorizontalCircle='rbxassetid://86052284804870'
,boltHorizontalCircleFill='rbxassetid://82912063382135',boltHorizontalFill=
'rbxassetid://89554007915579',boltHorizontalIcloud='rbxassetid://76349290026078'
,boltHorizontalIcloudFill='rbxassetid://119816421830601',boltHouse=
'rbxassetid://125087333698100',boltHouseFill='rbxassetid://97212832287617',
boltRingClosed='rbxassetid://102748200499647',boltShield=
'rbxassetid://106576035322524',boltShieldFill='rbxassetid://82704335162541',
boltSlash='rbxassetid://115719946769678',boltSlashCircle=
'rbxassetid://92077287655944',boltSlashCircleFill='rbxassetid://83130112629665',
boltSlashFill='rbxassetid://107794328445914',boltSquare=
'rbxassetid://74864226733346',boltSquareFill='rbxassetid://111594600812914',
boltTrianglebadgeExclamationmark='rbxassetid://135701608670001',
boltTrianglebadgeExclamationmarkFill='rbxassetid://80426096092615',bonjour=
'rbxassetid://96862684647565',book='rbxassetid://99242168701957',bookAndWrench=
'rbxassetid://105806071385897',bookAndWrenchFill='rbxassetid://127213912485879',
bookBadgePlus='rbxassetid://139444923393735',bookBadgePlusFill=
'rbxassetid://110708660617586',bookCircle='rbxassetid://72975429086279',
bookCircleFill='rbxassetid://122835733327171',bookClosed=
'rbxassetid://102863733968191',bookClosedCircle='rbxassetid://114853803855969',
bookClosedCircleFill='rbxassetid://85473630292871',bookClosedFill=
'rbxassetid://94972983718665',bookFill='rbxassetid://80798326864179',bookPages=
'rbxassetid://118964813491987',bookPagesFill='rbxassetid://106380748151373',
bookmark='rbxassetid://74160648747460',bookmarkCircle=
'rbxassetid://88464339450728',bookmarkCircleFill='rbxassetid://116856497843645',
bookmarkFill='rbxassetid://98979837416554',bookmarkSlash=
'rbxassetid://130159878454862',bookmarkSlashFill='rbxassetid://108272977689020',
bookmarkSquare='rbxassetid://111204770836057',bookmarkSquareFill=
'rbxassetid://94388247283473',booksVertical='rbxassetid://131690780604844',
booksVerticalCircle='rbxassetid://120107789999419',booksVerticalCircleFill=
'rbxassetid://102387103871516',booksVerticalFill='rbxassetid://118674063613880',
brain='rbxassetid://113890207183352',brainFill='rbxassetid://73855894967261',
brainFilledHeadProfile='rbxassetid://116245786010931',brainHeadProfile=
'rbxassetid://101188959120090',brainHeadProfileFill=
'rbxassetid://82786960924872',brakesignal='rbxassetid://119179613669128',
brakesignalDashed='rbxassetid://129497081013961',brazilianrealsign=
'rbxassetid://126167651986830',
brazilianrealsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://101075452345166',brazilianrealsignBankBuilding=
'rbxassetid://98973047591934',brazilianrealsignBankBuildingFill=
'rbxassetid://75511426648552',brazilianrealsignCircle=
'rbxassetid://97704351842459',brazilianrealsignCircleFill=
'rbxassetid://78800068933179',brazilianrealsignGaugeChartLefthalfRighthalf=
'rbxassetid://81631327262795',
brazilianrealsignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://127207787907253',brazilianrealsignRing=
'rbxassetid://74080520557295',brazilianrealsignRingDashed=
'rbxassetid://95538915598421',brazilianrealsignSquare=
'rbxassetid://125151718943130',brazilianrealsignSquareFill=
'rbxassetid://103532987773414',briefcase='rbxassetid://76302379241787',
briefcaseCircle='rbxassetid://110072070889487',briefcaseCircleFill=
'rbxassetid://131985436861601',briefcaseFill='rbxassetid://103653061652865',
briefcaseSensorTagRadiowavesLeftAndRight='rbxassetid://78511981305968',
briefcaseSensorTagRadiowavesLeftAndRightFill='rbxassetid://79579810164856',
bubble='rbxassetid://77226486416802',bubbleAndPencil=
'rbxassetid://80256643483910',bubbleCircle='rbxassetid://125219383982550',
bubbleCircleFill='rbxassetid://109761907896649',bubbleFill=
'rbxassetid://80953989271043',bubbleLeft='rbxassetid://98539019826711',
bubbleLeftAndBubbleRight='rbxassetid://81405663217056',
bubbleLeftAndBubbleRightFill='rbxassetid://102654503925514',
bubbleLeftAndExclamationmarkBubbleRight='rbxassetid://89966432584239',
bubbleLeftAndExclamationmarkBubbleRightFill='rbxassetid://134483997334229',
bubbleLeftAndTextBubbleRight='rbxassetid://132793650670374',
bubbleLeftAndTextBubbleRightFill='rbxassetid://74625622843211',bubbleLeftCircle=
'rbxassetid://123298231169447',bubbleLeftCircleFill=
'rbxassetid://80558763328280',bubbleLeftFill='rbxassetid://118600153442100',
bubbleMiddleBottom='rbxassetid://95146405413872',bubbleMiddleBottomFill=
'rbxassetid://88431074400146',bubbleMiddleTop='rbxassetid://103163735052752',
bubbleMiddleTopFill='rbxassetid://74247184833387',bubbleRight=
'rbxassetid://109759263505956',bubbleRightCircle='rbxassetid://100274251581597',
bubbleRightCircleFill='rbxassetid://84058503436916',bubbleRightFill=
'rbxassetid://118519568619648',bubblesAndSparkles='rbxassetid://106193796714647'
,bubblesAndSparklesFill='rbxassetid://85576812393251',building=
'rbxassetid://80702293989084',building2='rbxassetid://135138223013381',
building2CropCircle='rbxassetid://115503248658638',building2CropCircleFill=
'rbxassetid://112598319040010',building2Fill='rbxassetid://113360848137363',
buildingColumns='rbxassetid://86341549293525',buildingColumnsCircle=
'rbxassetid://89771684145053',buildingColumnsCircleFill=
'rbxassetid://140466597342735',buildingColumnsFill=
'rbxassetid://135456938295031',buildingFill='rbxassetid://118070055554916',burn=
'rbxassetid://100741266216840',burst='rbxassetid://138219935094738',burstFill=
'rbxassetid://90039414124678',bus='rbxassetid://132462958646640',busDoubledecker
='rbxassetid://112589463325662',busDoubledeckerFill=
'rbxassetid://71921128889600',busFill='rbxassetid://116866000758003',
buttonAngledbottomHorizontalLeft='rbxassetid://87772134018393',
buttonAngledbottomHorizontalLeftFill='rbxassetid://123942133715172',
buttonAngledbottomHorizontalRight='rbxassetid://113637188276134',
buttonAngledbottomHorizontalRightFill='rbxassetid://103324610775001',
buttonAngledtopVerticalLeft='rbxassetid://127310958476000',
buttonAngledtopVerticalLeftFill='rbxassetid://124737537456377',
buttonAngledtopVerticalRight='rbxassetid://72737180265307',
buttonAngledtopVerticalRightFill='rbxassetid://102557397415618',buttonHorizontal
='rbxassetid://89869433999115',buttonHorizontalFill=
'rbxassetid://94554169943088',buttonHorizontalTopPress=
'rbxassetid://79953223577947',buttonHorizontalTopPressFill=
'rbxassetid://132950668501139',buttonProgrammable='rbxassetid://115802779906954'
,buttonProgrammableSquare='rbxassetid://128948305769440',
buttonProgrammableSquareFill='rbxassetid://107393189633512',
buttonRoundedbottomHorizontal='rbxassetid://139688387647553',
buttonRoundedbottomHorizontalFill='rbxassetid://88109415580290',
buttonRoundedtopHorizontal='rbxassetid://87461059045784',
buttonRoundedtopHorizontalFill='rbxassetid://84354403826885',
buttonVerticalLeftPress='rbxassetid://71757710227477',
buttonVerticalLeftPressFill='rbxassetid://93218303828413',
buttonVerticalRightPress='rbxassetid://78432364933892',
buttonVerticalRightPressFill='rbxassetid://91015801699440',cCircle=
'rbxassetid://139431771360926',cCircleFill='rbxassetid://105086158279600',
cSquare='rbxassetid://86392562689553',cSquareFill='rbxassetid://118810898759104'
,cabinet='rbxassetid://117939109046665',cabinetFill=
'rbxassetid://87496272804280',cableCoaxial='rbxassetid://126480673488003',
cableConnector='rbxassetid://76793572656021',cableConnectorHorizontal=
'rbxassetid://128003436998791',cableConnectorSlash=
'rbxassetid://138009988511903',cableConnectorVideo='rbxassetid://81787685713406'
,cablecar='rbxassetid://84703971212857',cablecarFill=
'rbxassetid://81461389662851',calendar='rbxassetid://105164540641328',
calendarAndPerson='rbxassetid://118740780914749',calendarBadge=
'rbxassetid://130252787898462',calendarBadgeCheckmark=
'rbxassetid://89365467298075',calendarBadgeClock='rbxassetid://113445508292256',
calendarBadgeExclamationmark='rbxassetid://91916369222792',calendarBadgeLock=
'rbxassetid://118756663428958',calendarBadgeMinus='rbxassetid://82308953693338',
calendarBadgePlus='rbxassetid://99904240335802',calendarCircle=
'rbxassetid://97923261201903',calendarCircleFill='rbxassetid://134415097437184',
calendarDayTimelineLeading='rbxassetid://92071534684267',
calendarDayTimelineLeadingCircle='rbxassetid://123786645364610',
calendarDayTimelineLeadingCircleFill='rbxassetid://95263183942485',
calendarDayTimelineLeft='rbxassetid://140736157337049',
calendarDayTimelineLeftCircle='rbxassetid://128152730753180',
calendarDayTimelineLeftCircleFill='rbxassetid://101649394856316',
calendarDayTimelineRight='rbxassetid://81354582567686',
calendarDayTimelineRightCircle='rbxassetid://106345972168826',
calendarDayTimelineRightCircleFill='rbxassetid://78552056440331',
calendarDayTimelineTrailing='rbxassetid://98699864273977',
calendarDayTimelineTrailingCircle='rbxassetid://106989432306674',
calendarDayTimelineTrailingCircleFill='rbxassetid://84897746955767',camera=
'rbxassetid://106049677807210',cameraAperture='rbxassetid://93748886326097',
cameraBadgeClock='rbxassetid://96954869359913',cameraBadgeClockFill=
'rbxassetid://129572022257677',cameraBadgeEllipsis='rbxassetid://84933908741123'
,cameraBadgeEllipsisFill='rbxassetid://102950043916587',cameraCircle=
'rbxassetid://136575450217928',cameraCircleFill='rbxassetid://132722961016601',
cameraFill='rbxassetid://105791547551825',cameraFilters=
'rbxassetid://132438444257023',cameraMacro='rbxassetid://90308044332993',
cameraMacroCircle='rbxassetid://96744154304790',cameraMacroCircleFill=
'rbxassetid://78401776068992',cameraMacroSlash='rbxassetid://125432490230233',
cameraMacroSlashCircle='rbxassetid://124019357928403',cameraMacroSlashCircleFill
='rbxassetid://79452825367107',cameraMeteringCenterWeighted=
'rbxassetid://105415399925912',cameraMeteringCenterWeightedAverage=
'rbxassetid://124373772637912',cameraMeteringMatrix=
'rbxassetid://72423091421429',cameraMeteringMultispot=
'rbxassetid://101264837387232',cameraMeteringNone='rbxassetid://108629649478914'
,cameraMeteringPartial='rbxassetid://136722268952658',cameraMeteringSpot=
'rbxassetid://131415808991981',cameraMeteringUnknown=
'rbxassetid://103791550705277',cameraOnRectangle='rbxassetid://113075184701608',
cameraOnRectangleFill='rbxassetid://136334711835785',
cameraSensorTagRadiowavesLeftAndRight='rbxassetid://124176766677378',
cameraSensorTagRadiowavesLeftAndRightFill='rbxassetid://75632082063593',
cameraShutterButton='rbxassetid://90456792215761',cameraShutterButtonFill=
'rbxassetid://84963312707697',cameraViewfinder='rbxassetid://85257199196973',
candybarphone='rbxassetid://91875463862137',capslock=
'rbxassetid://129510873768204',capslockFill='rbxassetid://74070850671559',
capsule='rbxassetid://81831381214147',capsuleBottomhalfFilled=
'rbxassetid://79711489491632',capsuleFill='rbxassetid://101969240257558',
capsuleLefthalfFilled='rbxassetid://120935640012724',capsuleOnCapsule=
'rbxassetid://125962363774490',capsuleOnCapsuleFill=
'rbxassetid://85499949727796',capsuleOnRectangle='rbxassetid://95040820166081',
capsuleOnRectangleFill='rbxassetid://105770621396050',capsulePortrait=
'rbxassetid://99642816241588',capsulePortraitBottomhalfFilled=
'rbxassetid://101845181967705',capsulePortraitFill=
'rbxassetid://134018743561010',capsulePortraitLefthalfFilled=
'rbxassetid://89543355365748',capsulePortraitRighthalfFilled=
'rbxassetid://83813796130615',capsulePortraitTophalfFilled=
'rbxassetid://122165531810954',capsuleRighthalfFilled=
'rbxassetid://75406213303179',capsuleTophalfFilled=
'rbxassetid://117681415719315',captionsBubble='rbxassetid://117417929637325',
captionsBubbleFill='rbxassetid://131809011691174',car=
'rbxassetid://128495454882226',car2='rbxassetid://97578883834004',car2Fill=
'rbxassetid://133721936830795',carBadgeGearshape='rbxassetid://121514836966717',
carBadgeGearshapeFill='rbxassetid://94538505333092',carCircle=
'rbxassetid://93535532040070',carCircleFill='rbxassetid://116413251835553',
carFerry='rbxassetid://126066171893470',carFerryFill=
'rbxassetid://115970310065091',carFill='rbxassetid://120157979001146',
carFrontWavesDown='rbxassetid://73974605458298',carFrontWavesDownFill=
'rbxassetid://112916365434291',carFrontWavesLeftAndRightAndUp=
'rbxassetid://93776100100461',carFrontWavesLeftAndRightAndUpFill=
'rbxassetid://100684279352347',carFrontWavesUp='rbxassetid://95563447987178',
carFrontWavesUpFill='rbxassetid://113013581989612',carRear=
'rbxassetid://106736790731856',carRearAndCollisionRoadLane=
'rbxassetid://73279442408907',carRearAndCollisionRoadLaneSlash=
'rbxassetid://89753862961614',carRearAndTireMarks='rbxassetid://90284918615637',
carRearAndTireMarksOff='rbxassetid://121559243559396',carRearAndTireMarksSlash=
'rbxassetid://133003297173007',carRearFill='rbxassetid://94875494313831',
carRearHazardsign='rbxassetid://81176038582242',carRearHazardsignFill=
'rbxassetid://118042380942420',carRearRoadLane='rbxassetid://106146900593351',
carRearRoadLaneDashed='rbxassetid://72003677424945',
carRearRoadLaneDashedArrowtriangle2Outward='rbxassetid://131007235242118',
carRearRoadLaneDistance1='rbxassetid://127940734523444',
carRearRoadLaneDistance1AndGaugeOpenWithLinesNeedle67percentAndArrowtriangle=
'rbxassetid://94334222817359',carRearRoadLaneDistance2=
'rbxassetid://71174865675916',
carRearRoadLaneDistance2AndGaugeOpenWithLinesNeedle67percentAndArrowtriangle=
'rbxassetid://119164907256182',carRearRoadLaneDistance3=
'rbxassetid://135647159201253',
carRearRoadLaneDistance3AndGaugeOpenWithLinesNeedle67percentAndArrowtriangle=
'rbxassetid://76305713845211',carRearRoadLaneDistance4=
'rbxassetid://102603761274028',
carRearRoadLaneDistance4AndGaugeOpenWithLinesNeedle67percentAndArrowtriangle=
'rbxassetid://105468736067403',carRearRoadLaneDistance5=
'rbxassetid://112963693265764',
carRearRoadLaneDistance5AndGaugeOpenWithLinesNeedle67percentAndArrowtriangle=
'rbxassetid://107369882581908',carRearRoadLaneOff='rbxassetid://109767288290225'
,carRearRoadLaneWaveUp='rbxassetid://100245066913455',
carRearTiltRoadLanesCurvedRight='rbxassetid://127430126262647',carRearWavesUp=
'rbxassetid://129534910434287',carRearWavesUpFill='rbxassetid://132630790194670'
,carSide='rbxassetid://123727230876023',carSideAirCirculate=
'rbxassetid://129819788394181',carSideAirCirculateFill=
'rbxassetid://84434233331006',carSideAirFresh='rbxassetid://96826195272673',
carSideAirFreshFill='rbxassetid://119969844288900',carSideAndExclamationmark=
'rbxassetid://131867351843012',carSideAndExclamationmarkFill=
'rbxassetid://114889185254237',carSideArrowLeftAndRight=
'rbxassetid://132025369793047',carSideArrowLeftAndRightFill=
'rbxassetid://114322757158315',carSideArrowtriangleDown=
'rbxassetid://70559673683673',carSideArrowtriangleDownFill=
'rbxassetid://123699022550270',carSideArrowtriangleUp=
'rbxassetid://86416823330109',carSideArrowtriangleUpArrowtriangleDown=
'rbxassetid://136484069843029',carSideArrowtriangleUpArrowtriangleDownFill=
'rbxassetid://112039352485090',carSideArrowtriangleUpFill=
'rbxassetid://101950075430741',carSideFill='rbxassetid://134365111379084',
carSideFrontOpen='rbxassetid://113954965550455',carSideFrontOpenCrop=
'rbxassetid://82479251905391',carSideFrontOpenCropFill=
'rbxassetid://104032074636855',carSideFrontOpenFill=
'rbxassetid://84063705179151',carSideHillDescentControl=
'rbxassetid://134307743041436',carSideHillDescentControlFill=
'rbxassetid://70571506563107',carSideHillDown='rbxassetid://127663646775564',
carSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangle=
'rbxassetid://135438547755627',
carSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangleFill=
'rbxassetid://126863447170500',carSideHillDownFill=
'rbxassetid://123845478959576',carSideHillUp='rbxassetid://85662738311671',
carSideHillUpFill='rbxassetid://137182275581929',carSideLock=
'rbxassetid://89133577708824',carSideLockFill='rbxassetid://139374257452667',
carSideLockOpen='rbxassetid://73799606963227',carSideLockOpenFill=
'rbxassetid://113815388443315',carSideRearAndCollisionAndCarSideFront=
'rbxassetid://99933366959957',
carSideRearAndCollisionAndCarSideFrontAndArrowForward=
'rbxassetid://131674539097286',
carSideRearAndCollisionAndCarSideFrontAndSteeringwheel=
'rbxassetid://95675889148537',carSideRearAndCollisionAndCarSideFrontSlash=
'rbxassetid://126195085802057',carSideRearAndExclamationmarkAndCarSideFront=
'rbxassetid://140644239188800',carSideRearAndExclamationmarkAndCarSideFrontOff=
'rbxassetid://138499860628048',carSideRearAndWave3AndCarSideFront=
'rbxassetid://71923913494011',carSideRearCropTrunkPartition=
'rbxassetid://84550560822967',carSideRearCropTrunkPartitionFill=
'rbxassetid://123573397918828',carSideRearOpen='rbxassetid://88012230238253',
carSideRearOpenCrop='rbxassetid://129882870954526',carSideRearOpenCropFill=
'rbxassetid://126796702854347',carSideRearOpenFill='rbxassetid://86788038143818'
,carSideRearTowHitch='rbxassetid://134168233048942',carSideRearTowHitchFill=
'rbxassetid://86801046249588',carSideRoofCargoCarrier=
'rbxassetid://104771078663560',carSideRoofCargoCarrierFill=
'rbxassetid://90138154580521',carSideRoofCargoCarrierSlash=
'rbxassetid://138727479392520',carSideRoofCargoCarrierSlashFill=
'rbxassetid://92406618590649',carTopArrowtriangleFrontLeft=
'rbxassetid://123222259486467',carTopArrowtriangleFrontLeftFill=
'rbxassetid://84759596863076',carTopArrowtriangleFrontRight=
'rbxassetid://117838105385476',carTopArrowtriangleFrontRightFill=
'rbxassetid://92362685636289',carTopArrowtriangleRearLeft=
'rbxassetid://73954649933688',carTopArrowtriangleRearLeftFill=
'rbxassetid://132436036528631',carTopArrowtriangleRearRight=
'rbxassetid://78772570541846',carTopArrowtriangleRearRightFill=
'rbxassetid://108137783518479',
carTopDoorFrontLeftAndFrontRightAndRearLeftAndRearRightOpen=
'rbxassetid://80363013214098',
carTopDoorFrontLeftAndFrontRightAndRearLeftAndRearRightOpenFill=
'rbxassetid://108894171052291',carTopDoorFrontLeftAndFrontRightAndRearLeftOpen=
'rbxassetid://123212226339031',
carTopDoorFrontLeftAndFrontRightAndRearLeftOpenFill=
'rbxassetid://101562090992305',carTopDoorFrontLeftAndFrontRightAndRearRightOpen=
'rbxassetid://110631034665291',
carTopDoorFrontLeftAndFrontRightAndRearRightOpenFill=
'rbxassetid://139873570903173',carTopDoorFrontLeftAndFrontRightOpen=
'rbxassetid://74788648223269',carTopDoorFrontLeftAndFrontRightOpenFill=
'rbxassetid://86215017441713',carTopDoorFrontLeftAndRearLeftAndRearRightOpen=
'rbxassetid://131484052357343',
carTopDoorFrontLeftAndRearLeftAndRearRightOpenFill='rbxassetid://89363125622972'
,carTopDoorFrontLeftAndRearLeftOpen='rbxassetid://136031029179173',
carTopDoorFrontLeftAndRearLeftOpenFill='rbxassetid://137046170507650',
carTopDoorFrontLeftAndRearRightOpen='rbxassetid://87031066098040',
carTopDoorFrontLeftAndRearRightOpenFill='rbxassetid://128332791898221',
carTopDoorFrontLeftOpen='rbxassetid://81445878346757',
carTopDoorFrontLeftOpenFill='rbxassetid://109057462580081',
carTopDoorFrontRightAndRearLeftAndRearRightOpen='rbxassetid://78018818420040',
carTopDoorFrontRightAndRearLeftAndRearRightOpenFill=
'rbxassetid://84749548678375',carTopDoorFrontRightAndRearLeftOpen=
'rbxassetid://120269651846295',carTopDoorFrontRightAndRearLeftOpenFill=
'rbxassetid://78066029950386',carTopDoorFrontRightAndRearRightOpen=
'rbxassetid://70567122240859',carTopDoorFrontRightAndRearRightOpenFill=
'rbxassetid://116264095664357',carTopDoorFrontRightOpen=
'rbxassetid://97417623414623',carTopDoorFrontRightOpenFill=
'rbxassetid://84331480606171',carTopDoorRearLeftAndRearRightOpen=
'rbxassetid://89308026145118',carTopDoorRearLeftAndRearRightOpenFill=
'rbxassetid://110224159210139',carTopDoorRearLeftOpen=
'rbxassetid://117679988412307',carTopDoorRearLeftOpenFill=
'rbxassetid://103275469741774',carTopDoorRearRightOpen=
'rbxassetid://134727516346244',carTopDoorRearRightOpenFill=
'rbxassetid://76042471844419',carTopDoorSlidingLeftOpen=
'rbxassetid://114193700451377',carTopDoorSlidingLeftOpenFill=
'rbxassetid://88845688904454',carTopDoorSlidingRightOpen=
'rbxassetid://125155196045524',carTopDoorSlidingRightOpenFill=
'rbxassetid://90631209953802',
carTopFrontRadiowavesFrontLeftAndFrontAndFrontRight=
'rbxassetid://116813641912560',
carTopFrontRadiowavesFrontLeftAndFrontAndFrontRightFill=
'rbxassetid://99204992957472',carTopLaneDashedArrowtriangleInward=
'rbxassetid://111343898744983',carTopLaneDashedArrowtriangleInwardFill=
'rbxassetid://75649906069159',carTopLaneDashedBadgeSteeringwheel=
'rbxassetid://109175591331591',carTopLaneDashedBadgeSteeringwheelFill=
'rbxassetid://99737560328566',carTopLaneDashedDepartureLeft=
'rbxassetid://105946066504996',carTopLaneDashedDepartureLeftFill=
'rbxassetid://133030233235812',carTopLaneDashedDepartureLeftSlash=
'rbxassetid://102591664146154',carTopLaneDashedDepartureLeftSlashFill=
'rbxassetid://134823708023730',carTopLaneDashedDepartureRight=
'rbxassetid://128417056182752',carTopLaneDashedDepartureRightFill=
'rbxassetid://117041928860784',carTopLaneDashedDepartureRightSlash=
'rbxassetid://118261490125488',carTopLaneDashedDepartureRightSlashFill=
'rbxassetid://130656050187719',carTopRadiowaves2FrontLeftFrontFrontRight=
'rbxassetid://95526058568755',carTopRadiowaves2FrontLeftFrontFrontRightFill=
'rbxassetid://77293070849440',carTopRadiowaves2RearLeftRearRearRight=
'rbxassetid://115935038426649',carTopRadiowaves2RearLeftRearRearRightFill=
'rbxassetid://82056639801498',carTopRadiowavesFront=
'rbxassetid://133607318826630',carTopRadiowavesFrontFill=
'rbxassetid://81383834313147',carTopRadiowavesRear=
'rbxassetid://125297507525835',carTopRadiowavesRearFill=
'rbxassetid://78203718067568',carTopRadiowavesRearLeft=
'rbxassetid://80414529165992',carTopRadiowavesRearLeftAndRearRight=
'rbxassetid://106289875711195',carTopRadiowavesRearLeftAndRearRightFill=
'rbxassetid://105696129533991',carTopRadiowavesRearLeftCarTopFront=
'rbxassetid://76064734358653',carTopRadiowavesRearLeftCarTopFrontFill=
'rbxassetid://97770197457840',carTopRadiowavesRearLeftFill=
'rbxassetid://108315739511697',carTopRadiowavesRearRight=
'rbxassetid://75242343694458',carTopRadiowavesRearRightBadgeExclamationmark=
'rbxassetid://139745112794803',carTopRadiowavesRearRightBadgeExclamationmarkFill
='rbxassetid://83075965159111',carTopRadiowavesRearRightBadgeXmark=
'rbxassetid://123230437909232',carTopRadiowavesRearRightBadgeXmarkFill=
'rbxassetid://70407895765158',carTopRadiowavesRearRightCarTopFront=
'rbxassetid://131947111049560',carTopRadiowavesRearRightCarTopFrontFill=
'rbxassetid://72077613330190',carTopRadiowavesRearRightFill=
'rbxassetid://88012174287090',carTopRearRadiowavesRearLeftAndRearAndRearRight=
'rbxassetid://88120058138309',
carTopRearRadiowavesRearLeftAndRearAndRearRightFill=
'rbxassetid://73216347350191',carTopVideoRearLeft='rbxassetid://72271021597106',
carTopVideoRearLeftFill='rbxassetid://71654523784960',carTopVideoRearRight=
'rbxassetid://114116872591998',carTopVideoRearRightFill=
'rbxassetid://137959831857002',carWindowLeft='rbxassetid://86756481448690',
carWindowLeftBadgeExclamationmark='rbxassetid://128521824982284',
carWindowLeftBadgeLock='rbxassetid://74945260791121',carWindowLeftBadgeXmark=
'rbxassetid://126631257556393',carWindowLeftExclamationmark=
'rbxassetid://73994718634793',carWindowLeftXmark='rbxassetid://99106662522022',
carWindowRight='rbxassetid://95397796099425',carWindowRightBadgeExclamationmark=
'rbxassetid://137691133108353',carWindowRightBadgeLock=
'rbxassetid://109825199930596',carWindowRightBadgeXmark=
'rbxassetid://113338395744934',carWindowRightExclamationmark=
'rbxassetid://98295643301246',carWindowRightXmark='rbxassetid://108600675223720'
,carbonDioxideCloud='rbxassetid://76366963920532',carbonDioxideCloudFill=
'rbxassetid://134345598862121',carbonMonoxideCloud=
'rbxassetid://116628010954326',carbonMonoxideCloudFill=
'rbxassetid://108732016966215',carrot='rbxassetid://86588469030196',carrotFill=
'rbxassetid://117181669639260',carseatLeft='rbxassetid://92701856050395',
carseatLeft1='rbxassetid://130693652944034',carseatLeft1Fill=
'rbxassetid://106012772377881',carseatLeft2='rbxassetid://97305403792548',
carseatLeft2Fill='rbxassetid://85685205406693',carseatLeft3=
'rbxassetid://127225716289512',carseatLeft3Fill='rbxassetid://98079963311844',
carseatLeftAndHeatWaves='rbxassetid://136058084732653',
carseatLeftAndHeatWavesFill='rbxassetid://138059967999511',
carseatLeftBackrestUpAndDown='rbxassetid://108455978558375',
carseatLeftBackrestUpAndDownFill='rbxassetid://132193352969179',carseatLeftFan=
'rbxassetid://109491477716325',carseatLeftFanFill='rbxassetid://92653087286034',
carseatLeftFill='rbxassetid://118896758627771',carseatLeftForwardAndBackward=
'rbxassetid://103737852803606',carseatLeftForwardAndBackwardFill=
'rbxassetid://80914430111661',carseatLeftMassage='rbxassetid://110277390360496',
carseatLeftMassageFill='rbxassetid://113778384545082',carseatLeftUpAndDown=
'rbxassetid://139435554215192',carseatLeftUpAndDownFill=
'rbxassetid://93609533999754',carseatRight='rbxassetid://139995356802592',
carseatRight1='rbxassetid://72264832504032',carseatRight1Fill=
'rbxassetid://137548535535010',carseatRight2='rbxassetid://125971106368177',
carseatRight2Fill='rbxassetid://140561721922196',carseatRight3=
'rbxassetid://117423139105628',carseatRight3Fill='rbxassetid://92691917532826',
carseatRightAndHeatWaves='rbxassetid://131216200983766',
carseatRightAndHeatWavesFill='rbxassetid://135515163923925',
carseatRightBackrestUpAndDown='rbxassetid://116883448300446',
carseatRightBackrestUpAndDownFill='rbxassetid://110724862492710',carseatRightFan
='rbxassetid://72695279927845',carseatRightFanFill=
'rbxassetid://136482229464042',carseatRightFill='rbxassetid://118564586970353',
carseatRightForwardAndBackward='rbxassetid://133538142433603',
carseatRightForwardAndBackwardFill='rbxassetid://130117771768091',
carseatRightMassage='rbxassetid://97404558707824',carseatRightMassageFill=
'rbxassetid://124278125047452',carseatRightUpAndDown=
'rbxassetid://103900898320263',carseatRightUpAndDownFill=
'rbxassetid://81259033424146',cart='rbxassetid://120970975539765',cartBadgeClock
='rbxassetid://121047592354792',cartBadgeClockFill=
'rbxassetid://108098854699224',cartBadgeMinus='rbxassetid://94921095508486',
cartBadgePlus='rbxassetid://74497004572470',cartBadgeQuestionmark=
'rbxassetid://99604576439516',cartCircle='rbxassetid://74390949952121',
cartCircleFill='rbxassetid://81723599390977',cartFill=
'rbxassetid://122095585357706',cartFillBadgeMinus='rbxassetid://78126067125241',
cartFillBadgePlus='rbxassetid://109643096003552',cartFillBadgeQuestionmark=
'rbxassetid://96329797572754',case='rbxassetid://131671593455396',caseFill=
'rbxassetid://133667743842833',cat='rbxassetid://76438043402065',catCircle=
'rbxassetid://125040552553301',catCircleFill='rbxassetid://105496505191189',
catFill='rbxassetid://75596623477851',cedisign='rbxassetid://103299702073207',
cedisignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://110438377324030'
,cedisignBankBuilding='rbxassetid://94391063534756',cedisignBankBuildingFill=
'rbxassetid://98460480681983',cedisignCircle='rbxassetid://130372607949366',
cedisignCircleFill='rbxassetid://92011821597293',
cedisignGaugeChartLefthalfRighthalf='rbxassetid://130943895529460',
cedisignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://91190898873471',
cedisignRing='rbxassetid://130183023961084',cedisignRingDashed=
'rbxassetid://107629417082778',cedisignSquare='rbxassetid://138180702536840',
cedisignSquareFill='rbxassetid://111554398707505',cellularbars=
'rbxassetid://125832308574063',cellularbarsCircle='rbxassetid://106772243084439'
,cellularbarsCircleFill='rbxassetid://75137148416999',centsign=
'rbxassetid://105925251377949',centsignArrowTriangleheadCounterclockwiseRotate90
='rbxassetid://116762184007471',centsignBankBuilding=
'rbxassetid://97825181867350',centsignBankBuildingFill=
'rbxassetid://127430294496635',centsignCircle='rbxassetid://82940891704153',
centsignCircleFill='rbxassetid://90090839272956',
centsignGaugeChartLefthalfRighthalf='rbxassetid://114208104708871',
centsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://129300951818917',
centsignRing='rbxassetid://140362456321464',centsignRingDashed=
'rbxassetid://74787978516657',centsignSquare='rbxassetid://111622219613255',
centsignSquareFill='rbxassetid://124455198437315',chair=
'rbxassetid://81031147056732',chairFill='rbxassetid://104928042194690',
chairLounge='rbxassetid://86782375467651',chairLoungeFill=
'rbxassetid://134838176918598',chandelier='rbxassetid://114256133376087',
chandelierFill='rbxassetid://140034611273760',character=
'rbxassetid://70520208661164',characterBookClosed='rbxassetid://98811544621143',
characterBookClosedFill='rbxassetid://106951098218047',characterBubble=
'rbxassetid://135972436057073',characterBubbleFill='rbxassetid://88670019070119'
,characterCircle='rbxassetid://120600115126394',characterCircleFill=
'rbxassetid://138588485044134',characterCursorIbeam=
'rbxassetid://70471184047263',characterDuployan='rbxassetid://126945262264539',
characterMagnify='rbxassetid://93955130363457',characterPhonetic=
'rbxassetid://115826427725683',characterSquare='rbxassetid://74845204135026',
characterSquareFill='rbxassetid://73662884801491',characterSutton=
'rbxassetid://80770715140920',characterTextJustify='rbxassetid://95949746183744'
,characterTextbox='rbxassetid://111364553064358',characterTextboxBadgeSparkles=
'rbxassetid://131808194478683',charactersLowercase='rbxassetid://88128764384529'
,charactersUppercase='rbxassetid://71028973098762',chartBar=
'rbxassetid://97312304809598',chartBarFill='rbxassetid://71315621261538',
chartBarHorizontalPage='rbxassetid://104809785659828',chartBarHorizontalPageFill
='rbxassetid://79906850504673',chartBarXaxis='rbxassetid://70369400252147',
chartBarXaxisAscending='rbxassetid://82359236009090',
chartBarXaxisAscendingBadgeClock='rbxassetid://124185325005143',
chartBarXaxisDescending='rbxassetid://133906778698960',chartBarYaxis=
'rbxassetid://99099708214794',chartDotsScatter='rbxassetid://121018735962977',
chartLineDowntrendXyaxis='rbxassetid://72084011691095',
chartLineDowntrendXyaxisCircle='rbxassetid://76215613064769',
chartLineDowntrendXyaxisCircleFill='rbxassetid://138273764461717',
chartLineFlattrendXyaxis='rbxassetid://110690574915489',
chartLineFlattrendXyaxisCircle='rbxassetid://76783856599745',
chartLineFlattrendXyaxisCircleFill='rbxassetid://132276486757230',
chartLineTextClipboard='rbxassetid://97981178714527',chartLineTextClipboardFill=
'rbxassetid://96087723608983',chartLineUptrendXyaxis=
'rbxassetid://139061824225089',chartLineUptrendXyaxisCircle=
'rbxassetid://96828643866957',chartLineUptrendXyaxisCircleFill=
'rbxassetid://80941846198870',chartPie='rbxassetid://122200783940691',
chartPieFill='rbxassetid://128608698529987',chartXyaxisLine=
'rbxassetid://92614224702926',checklist='rbxassetid://125339100043044',
checklistChecked='rbxassetid://128970854124435',checklistUnchecked=
'rbxassetid://95294773465186',checkmark='rbxassetid://117709091345748',
checkmarkApp='rbxassetid://73945071177652',checkmarkAppFill=
'rbxassetid://96250250366221',checkmarkApplewatch='rbxassetid://97180578736402',
checkmarkArrowTriangleheadClockwise='rbxassetid://107495937127772',
checkmarkArrowTriangleheadCounterclockwise='rbxassetid://103676257085698',
checkmarkBubble='rbxassetid://113427758353101',checkmarkBubbleFill=
'rbxassetid://138390397309804',checkmarkCircle='rbxassetid://113497182715811',
checkmarkCircleBadgeAirplane='rbxassetid://128585382975580',
checkmarkCircleBadgeAirplaneFill='rbxassetid://125423417750617',
checkmarkCircleBadgePlus='rbxassetid://117765136842107',
checkmarkCircleBadgePlusFill='rbxassetid://135313130011967',
checkmarkCircleBadgeQuestionmark='rbxassetid://138820692867130',
checkmarkCircleBadgeQuestionmarkFill='rbxassetid://95057426558621',
checkmarkCircleBadgeXmark='rbxassetid://81262261190949',
checkmarkCircleBadgeXmarkFill='rbxassetid://103457398237353',
checkmarkCircleDotted='rbxassetid://95176388046983',checkmarkCircleFill=
'rbxassetid://80701432625608',checkmarkCircleTrianglebadgeExclamationmark=
'rbxassetid://70460675920599',checkmarkCircleTrianglebadgeExclamationmarkFill=
'rbxassetid://70825651489467',checkmarkDiamond='rbxassetid://127964709086707',
checkmarkDiamondFill='rbxassetid://126380432099282',checkmarkIcloud=
'rbxassetid://91002425672304',checkmarkIcloudFill='rbxassetid://118772663634007'
,checkmarkMessage='rbxassetid://115941539799893',checkmarkMessageFill=
'rbxassetid://106074683578973',checkmarkRectangle='rbxassetid://80011475108827',
checkmarkRectangleFill='rbxassetid://109346468847413',checkmarkRectanglePortrait
='rbxassetid://110710722715340',checkmarkRectanglePortraitFill=
'rbxassetid://106934167289889',checkmarkRectangleStack=
'rbxassetid://105010458802288',checkmarkRectangleStackFill=
'rbxassetid://101287404944931',checkmarkSeal='rbxassetid://79347843080910',
checkmarkSealFill='rbxassetid://108989677395192',checkmarkSealTextPage=
'rbxassetid://95930917032294',checkmarkSealTextPageFill=
'rbxassetid://81864860271766',checkmarkShield='rbxassetid://116476478760645',
checkmarkShieldFill='rbxassetid://123693100854806',checkmarkSquare=
'rbxassetid://90140343305408',checkmarkSquareFill='rbxassetid://81712190011585',
chevronBackward='rbxassetid://91193161432296',chevronBackward2=
'rbxassetid://139857646802844',chevronBackwardChevronBackwardDotted=
'rbxassetid://134698694323812',chevronBackwardCircle=
'rbxassetid://111843022069820',chevronBackwardCircleFill=
'rbxassetid://106726041209256',chevronBackwardSquare=
'rbxassetid://119395442945672',chevronBackwardSquareFill=
'rbxassetid://137650555775550',chevronBackwardToLine=
'rbxassetid://119263941294390',chevronCompactBackward=
'rbxassetid://133203717156144',chevronCompactDown='rbxassetid://100092606470558'
,chevronCompactForward='rbxassetid://71064478971121',chevronCompactLeft=
'rbxassetid://102340620945726',chevronCompactLeftChevronCompactRight=
'rbxassetid://74422735550656',chevronCompactRight='rbxassetid://90848510900151',
chevronCompactUp='rbxassetid://129845251522502',
chevronCompactUpChevronCompactDown='rbxassetid://101290677380772',
chevronCompactUpChevronCompactRightChevronCompactDownChevronCompactLeft=
'rbxassetid://94444191245039',chevronDown='rbxassetid://116067852952871',
chevronDown2='rbxassetid://83293178829681',chevronDownCircle=
'rbxassetid://106048568785334',chevronDownCircleFill=
'rbxassetid://137482091804957',chevronDownDotted2='rbxassetid://125100120340183'
,chevronDownForward2='rbxassetid://80146358470761',chevronDownForwardDotted2=
'rbxassetid://105001073803635',chevronDownRight2='rbxassetid://117900088200237',
chevronDownRightDotted2='rbxassetid://70778643695183',chevronDownSquare=
'rbxassetid://90429530228079',chevronDownSquareFill=
'rbxassetid://113144434425347',chevronForward='rbxassetid://85597205001941',
chevronForward2='rbxassetid://118305569049773',chevronForwardCircle=
'rbxassetid://85622575012397',chevronForwardCircleFill=
'rbxassetid://105928949880596',chevronForwardDottedChevronForward=
'rbxassetid://118611532406974',chevronForwardSquare=
'rbxassetid://121248135678052',chevronForwardSquareFill=
'rbxassetid://136901211975528',chevronForwardToLine=
'rbxassetid://113251427810828',chevronLeft='rbxassetid://120112805068615',
chevronLeft2='rbxassetid://135271611992131',chevronLeftChevronLeftDotted=
'rbxassetid://89493654076591',chevronLeftChevronRight=
'rbxassetid://126091837718448',chevronLeftCircle='rbxassetid://79371642062729',
chevronLeftCircleFill='rbxassetid://85025727393821',
chevronLeftForwardslashChevronRight='rbxassetid://89806716346278',
chevronLeftSquare='rbxassetid://76844555323813',chevronLeftSquareFill=
'rbxassetid://85373254243633',chevronLeftToLine='rbxassetid://110571725143380',
chevronRight='rbxassetid://78578344679238',chevronRight2=
'rbxassetid://128617068570209',chevronRightCircle='rbxassetid://137319086285901'
,chevronRightCircleFill='rbxassetid://106247315510084',
chevronRightDottedChevronRight='rbxassetid://90280104847900',chevronRightSquare=
'rbxassetid://108383056663215',chevronRightSquareFill=
'rbxassetid://112928454370933',chevronRightToLine='rbxassetid://88538085601212',
chevronUp='rbxassetid://71994936177602',chevronUp2='rbxassetid://79472666988214'
,chevronUpChevronDown='rbxassetid://115187614425058',chevronUpChevronDownSquare=
'rbxassetid://90721207484341',chevronUpChevronDownSquareFill=
'rbxassetid://77237411567916',chevronUpChevronRightChevronDownChevronLeft=
'rbxassetid://76064929254887',chevronUpCircle='rbxassetid://100279286464112',
chevronUpCircleFill='rbxassetid://116618139465058',chevronUpDotted2=
'rbxassetid://104672280488626',chevronUpForward2='rbxassetid://104274296097003',
chevronUpForwardDotted2='rbxassetid://95660075484148',chevronUpRight2=
'rbxassetid://109081501210155',chevronUpRightDotted2=
'rbxassetid://81120090509930',chevronUpSquare='rbxassetid://128957757104189',
chevronUpSquareFill='rbxassetid://139591043142298',chineseyuanrenminbisign=
'rbxassetid://106647652850967',
chineseyuanrenminbisignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://133627043954478',chineseyuanrenminbisignBankBuilding=
'rbxassetid://135345149638301',chineseyuanrenminbisignBankBuildingFill=
'rbxassetid://117468270794690',chineseyuanrenminbisignCircle=
'rbxassetid://99238289619208',chineseyuanrenminbisignCircleFill=
'rbxassetid://114815486361826',
chineseyuanrenminbisignGaugeChartLefthalfRighthalf='rbxassetid://97094906069731'
,chineseyuanrenminbisignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://126731737755120',chineseyuanrenminbisignRing=
'rbxassetid://112854552761514',chineseyuanrenminbisignRingDashed=
'rbxassetid://115412544764832',chineseyuanrenminbisignSquare=
'rbxassetid://106069486060345',chineseyuanrenminbisignSquareFill=
'rbxassetid://138122887058133',circle='rbxassetid://77351764572440',
circleAndLineHorizontal='rbxassetid://122925249738775',
circleAndLineHorizontalFill='rbxassetid://71198922364962',circleBadgeCheckmark=
'rbxassetid://76550446292600',circleBadgeCheckmarkFill=
'rbxassetid://122095089484720',circleBadgeExclamationmark=
'rbxassetid://118464207416019',circleBadgeExclamationmarkFill=
'rbxassetid://116397404821243',circleBadgeMinus='rbxassetid://140477954283913',
circleBadgeMinusFill='rbxassetid://112082222631971',circleBadgePlus=
'rbxassetid://74158974124425',circleBadgePlusFill='rbxassetid://102359232710725'
,circleBadgeQuestionmark='rbxassetid://84105237816535',
circleBadgeQuestionmarkFill='rbxassetid://107508739526231',circleBadgeXmark=
'rbxassetid://75715075079912',circleBadgeXmarkFill=
'rbxassetid://108800417260586',circleBottomhalfFilled=
'rbxassetid://93772228869204',circleBottomhalfFilledInverse=
'rbxassetid://100348037143199',circleBottomrighthalfPatternCheckered=
'rbxassetid://94163682140627',circleCircle='rbxassetid://71758569358351',
circleCircleFill='rbxassetid://110715985557449',circleDashed=
'rbxassetid://80873602883859',circleDashedRectangle=
'rbxassetid://128384956155268',circleDotted='rbxassetid://105302007261428',
circleDottedAndCircle='rbxassetid://88524317015989',circleDottedCircle=
'rbxassetid://73982217657417',circleDottedCircleFill=
'rbxassetid://74317409458538',circleFill='rbxassetid://132609101842833',
circleFilledIpad='rbxassetid://118410279026483',circleFilledIpadFill=
'rbxassetid://138916749945804',circleFilledIpadLandscape=
'rbxassetid://98083380583955',circleFilledIpadLandscapeFill=
'rbxassetid://107790137388850',circleFilledIphone='rbxassetid://122754969849891'
,circleFilledIphoneFill='rbxassetid://97935781680008',
circleFilledPatternDiagonallineRectangle='rbxassetid://84692213314115',
circleGrid2x1='rbxassetid://126879867009619',circleGrid2x1Fill=
'rbxassetid://118105257533357',circleGrid2x1LeftFilled=
'rbxassetid://107581688387909',circleGrid2x1RightFilled=
'rbxassetid://75046917797428',circleGrid2x2='rbxassetid://136579717851920',
circleGrid2x2Fill='rbxassetid://114454902590504',
circleGrid2x2TopleftCheckmarkFilled='rbxassetid://89913344340254',circleGrid3x3=
'rbxassetid://94448556408587',circleGrid3x3Circle='rbxassetid://132776725985146'
,circleGrid3x3CircleFill='rbxassetid://81436799538589',circleGrid3x3Fill=
'rbxassetid://76516952302413',circleGridCross='rbxassetid://111852820274501',
circleGridCrossDownFilled='rbxassetid://122925459913152',circleGridCrossFill=
'rbxassetid://110500814372682',circleGridCrossLeftFilled=
'rbxassetid://90411348277462',circleGridCrossRightFilled=
'rbxassetid://73198600977610',circleGridCrossUpFilled=
'rbxassetid://140639075369170',circleHexagongrid='rbxassetid://115766942150344',
circleHexagongridCircle='rbxassetid://134748651158488',
circleHexagongridCircleFill='rbxassetid://81549201853724',circleHexagongridFill=
'rbxassetid://110857449976245',circleHexagonpath='rbxassetid://85916325663168',
circleHexagonpathFill='rbxassetid://137583129970644',circleLefthalfFilled=
'rbxassetid://97825242263995',circleLefthalfFilledInverse=
'rbxassetid://95093722032121',circleLefthalfFilledRighthalfStripedHorizontal=
'rbxassetid://108512481868469',
circleLefthalfFilledRighthalfStripedHorizontalInverse=
'rbxassetid://82874739567085',circleLefthalfStripedHorizontal=
'rbxassetid://93826488584783',circleLefthalfStripedHorizontalInverse=
'rbxassetid://97829908032507',circleOnSquare='rbxassetid://97779341422775',
circleOnSquareIntersectionDotted='rbxassetid://120659491389976',
circleOnSquareMerge='rbxassetid://78931485816076',circleRectangleDashed=
'rbxassetid://125046628567305',circleRectangleFilledPatternDiagonalline=
'rbxassetid://113655167746204',circleRighthalfFilled=
'rbxassetid://78313004126214',circleRighthalfFilledInverse=
'rbxassetid://114210082181728',circleSlash='rbxassetid://116513396479523',
circleSlashFill='rbxassetid://72982692904185',circleSquare=
'rbxassetid://122783494268200',circleSquareFill='rbxassetid://102931934264046',
circleTophalfFilled='rbxassetid://91615555048147',circleTophalfFilledInverse=
'rbxassetid://140511657377882',circlebadge='rbxassetid://91455021015370',
circlebadge2='rbxassetid://125133188090635',circlebadge2Fill=
'rbxassetid://96114399074311',circlebadgeFill='rbxassetid://100596250735760',
clear='rbxassetid://86389300199089',clearFill='rbxassetid://94709581536945',
clipboard='rbxassetid://131839244113738',clipboardFill=
'rbxassetid://134384663588746',clock='rbxassetid://118494205518216',
clockArrowTrianglehead2CounterclockwiseRotate90='rbxassetid://115137084749223',
clockArrowTriangleheadClockwiseRotate90PathDotted='rbxassetid://109195459563384'
,clockArrowTriangleheadCounterclockwiseRotate90='rbxassetid://89226626342302',
clockBadge='rbxassetid://115327553111420',clockBadgeAirplane=
'rbxassetid://88667530307852',clockBadgeAirplaneFill=
'rbxassetid://91355511171537',clockBadgeCheckmark='rbxassetid://83498643149203',
clockBadgeCheckmarkFill='rbxassetid://77828663867935',clockBadgeExclamationmark=
'rbxassetid://130712128950744',clockBadgeExclamationmarkFill=
'rbxassetid://120350431132914',clockBadgeFill='rbxassetid://88269624942481',
clockBadgeQuestionmark='rbxassetid://140419785571575',clockBadgeQuestionmarkFill
='rbxassetid://89682323416952',clockBadgeXmark='rbxassetid://100973182473925',
clockBadgeXmarkFill='rbxassetid://81230821710210',clockCircle=
'rbxassetid://91059286420704',clockCircleFill='rbxassetid://85551007246698',
clockFill='rbxassetid://111548973303929',cloud='rbxassetid://105957371924111',
cloudBolt='rbxassetid://97438995257422',cloudBoltCircle=
'rbxassetid://102467209270679',cloudBoltCircleFill='rbxassetid://86605548042299'
,cloudBoltFill='rbxassetid://108857264198967',cloudBoltRain=
'rbxassetid://119315902598803',cloudBoltRainCircle='rbxassetid://75667970292186'
,cloudBoltRainCircleFill='rbxassetid://101185113049432',cloudBoltRainFill=
'rbxassetid://105734599370391',cloudCircle='rbxassetid://75595371373901',
cloudCircleFill='rbxassetid://100351258374804',cloudDrizzle=
'rbxassetid://118772556442825',cloudDrizzleCircle='rbxassetid://134748373557774'
,cloudDrizzleCircleFill='rbxassetid://116611455603766',cloudDrizzleFill=
'rbxassetid://132048424719835',cloudFill='rbxassetid://81929130099582',cloudFog=
'rbxassetid://88316772996583',cloudFogCircle='rbxassetid://91971244695380',
cloudFogCircleFill='rbxassetid://107932107751895',cloudFogFill=
'rbxassetid://140333418982777',cloudHail='rbxassetid://109477306347948',
cloudHailCircle='rbxassetid://111935689657678',cloudHailCircleFill=
'rbxassetid://113958303878705',cloudHailFill='rbxassetid://88337312532907',
cloudHeavyrain='rbxassetid://119601076239239',cloudHeavyrainCircle=
'rbxassetid://113148606737260',cloudHeavyrainCircleFill=
'rbxassetid://93841246166430',cloudHeavyrainFill='rbxassetid://88892490794016',
cloudMoon='rbxassetid://81142197017787',cloudMoonBolt=
'rbxassetid://122762071192157',cloudMoonBoltCircle=
'rbxassetid://130186762815605',cloudMoonBoltCircleFill=
'rbxassetid://88717135754929',cloudMoonBoltFill='rbxassetid://132632709705945',
cloudMoonCircle='rbxassetid://101603611950498',cloudMoonCircleFill=
'rbxassetid://74403315229993',cloudMoonFill='rbxassetid://131415283779316',
cloudMoonRain='rbxassetid://123752971704324',cloudMoonRainCircle=
'rbxassetid://91321181570006',cloudMoonRainCircleFill=
'rbxassetid://99999475568772',cloudMoonRainFill='rbxassetid://87465253394705',
cloudRain='rbxassetid://73594633942444',cloudRainCircle=
'rbxassetid://135073289493994',cloudRainCircleFill=
'rbxassetid://107231577649535',cloudRainFill='rbxassetid://117683267149042',
cloudRainbowCrop='rbxassetid://100908348397951',cloudRainbowCropFill=
'rbxassetid://126657444384304',cloudSleet='rbxassetid://91110633048392',
cloudSleetCircle='rbxassetid://96915941810109',cloudSleetCircleFill=
'rbxassetid://126874750937247',cloudSleetFill='rbxassetid://92708514394653',
cloudSnow='rbxassetid://105037978809526',cloudSnowCircle=
'rbxassetid://133719082885022',cloudSnowCircleFill='rbxassetid://87293225773295'
,cloudSnowFill='rbxassetid://86264528698010',cloudSun=
'rbxassetid://90643281481332',cloudSunBolt='rbxassetid://131455198927801',
cloudSunBoltCircle='rbxassetid://125648631050001',cloudSunBoltCircleFill=
'rbxassetid://84471773945729',cloudSunBoltFill='rbxassetid://112333664152593',
cloudSunCircle='rbxassetid://113784163787232',cloudSunCircleFill=
'rbxassetid://129881246784143',cloudSunFill='rbxassetid://124208622832507',
cloudSunRain='rbxassetid://85585305376134',cloudSunRainCircle=
'rbxassetid://101680887245230',cloudSunRainCircleFill=
'rbxassetid://112862634540035',cloudSunRainFill='rbxassetid://96381809768088',
coat='rbxassetid://138683384493955',coatCircle='rbxassetid://92296510927085',
coatCircleFill='rbxassetid://96955835035080',coatFill=
'rbxassetid://85343931320953',coloncurrencysign='rbxassetid://70610561043896',
coloncurrencysignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://121730405897063',coloncurrencysignBankBuilding=
'rbxassetid://70532040854333',coloncurrencysignBankBuildingFill=
'rbxassetid://112013535327197',coloncurrencysignCircle=
'rbxassetid://72472930693295',coloncurrencysignCircleFill=
'rbxassetid://87581274361487',coloncurrencysignGaugeChartLefthalfRighthalf=
'rbxassetid://81410792250924',
coloncurrencysignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://117861383134809',coloncurrencysignRing=
'rbxassetid://90425639365292',coloncurrencysignRingDashed=
'rbxassetid://123033006789245',coloncurrencysignSquare=
'rbxassetid://123318002368880',coloncurrencysignSquareFill=
'rbxassetid://92584369957351',comb='rbxassetid://91258665510440',combFill=
'rbxassetid://75935642339195',command='rbxassetid://106412276667065',
commandCircle='rbxassetid://132133934704997',commandCircleFill=
'rbxassetid://129804286574492',commandSquare='rbxassetid://125800470592169',
commandSquareFill='rbxassetid://80987808644627',compassDrawing=
'rbxassetid://132752181112407',computermouse='rbxassetid://74192781750262',
computermouseFill='rbxassetid://122971754731281',cone=
'rbxassetid://136677139752159',coneFill='rbxassetid://102731753185841',
contactSensor='rbxassetid://78390045190635',contactSensorFill=
'rbxassetid://107941147884609',contextualmenuAndPointerArrow=
'rbxassetid://104765402938366',control='rbxassetid://122628517345884',
convertibleSide='rbxassetid://88056497032702',convertibleSideAirCirculate=
'rbxassetid://98143091298529',convertibleSideAirCirculateFill=
'rbxassetid://100789655329813',convertibleSideAirFresh=
'rbxassetid://133740317868475',convertibleSideAirFreshFill=
'rbxassetid://102875203407099',convertibleSideAndExclamationmark=
'rbxassetid://98977481869672',convertibleSideAndExclamationmarkFill=
'rbxassetid://75447287801799',convertibleSideArrowLeftAndRight=
'rbxassetid://86781979323180',convertibleSideArrowLeftAndRightFill=
'rbxassetid://132788293962828',convertibleSideArrowTriangleheadBackward=
'rbxassetid://78827119413410',convertibleSideArrowTriangleheadBackwardFill=
'rbxassetid://104495302305788',convertibleSideArrowTriangleheadForward=
'rbxassetid://74390894600361',convertibleSideArrowTriangleheadForwardAndBackward
='rbxassetid://111786845642207',
convertibleSideArrowTriangleheadForwardAndBackwardFill=
'rbxassetid://72089424692194',convertibleSideArrowTriangleheadForwardFill=
'rbxassetid://78071911288530',convertibleSideArrowtriangleDown=
'rbxassetid://94542124218390',convertibleSideArrowtriangleDownFill=
'rbxassetid://106589035606078',convertibleSideArrowtriangleUp=
'rbxassetid://120865137899154',convertibleSideArrowtriangleUpArrowtriangleDown=
'rbxassetid://74101665628817',
convertibleSideArrowtriangleUpArrowtriangleDownFill=
'rbxassetid://71804342394234',convertibleSideArrowtriangleUpFill=
'rbxassetid://110118762963000',convertibleSideFill=
'rbxassetid://109733797871544',convertibleSideFrontOpen=
'rbxassetid://131524948510161',convertibleSideFrontOpenCrop=
'rbxassetid://85705555161852',convertibleSideFrontOpenCropFill=
'rbxassetid://114271147567717',convertibleSideFrontOpenFill=
'rbxassetid://95366775755410',convertibleSideHillDescentControl=
'rbxassetid://71720992446425',convertibleSideHillDescentControlFill=
'rbxassetid://88324401650008',convertibleSideHillDown=
'rbxassetid://108529567267858',
convertibleSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangle=
'rbxassetid://107975199810052',
convertibleSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangleFill=
'rbxassetid://125979092076687',convertibleSideHillDownFill=
'rbxassetid://131556252117231',convertibleSideHillUp=
'rbxassetid://105616874495927',convertibleSideHillUpFill=
'rbxassetid://129311678978143',convertibleSideLock=
'rbxassetid://112823065019915',convertibleSideLockFill=
'rbxassetid://111356282511740',convertibleSideLockOpen=
'rbxassetid://113482904283039',convertibleSideLockOpenFill=
'rbxassetid://84761446199699',cooktop='rbxassetid://88834174813644',cooktopFill=
'rbxassetid://129568808107438',cpu='rbxassetid://124308556421451',cpuFill=
'rbxassetid://103202408856526',creditcard='rbxassetid://81319932685854',
creditcardAndNumbers='rbxassetid://94218302612103',
creditcardArrowTrianglehead2ClockwiseRotate90='rbxassetid://137775649489006',
creditcardCircle='rbxassetid://115901734894378',creditcardCircleFill=
'rbxassetid://94325401969577',creditcardFill='rbxassetid://137205665020340',
creditcardRewards='rbxassetid://105224490601254',creditcardRewardsFill=
'rbxassetid://122388666096808',creditcardTrianglebadgeExclamationmark=
'rbxassetid://128465389472705',creditcardTrianglebadgeExclamationmarkFill=
'rbxassetid://134046944234972',creditcardViewfinder=
'rbxassetid://107524109192728',cricketBall='rbxassetid://107557445941992',
cricketBallCircle='rbxassetid://108046247330406',cricketBallCircleFill=
'rbxassetid://97707187254281',cricketBallFill='rbxassetid://124235035918902',
crop='rbxassetid://76267866840424',cropRotate='rbxassetid://112208131294712',
cross='rbxassetid://117291897053132',crossCase='rbxassetid://85203105573889',
crossCaseCircle='rbxassetid://80349542022495',crossCaseCircleFill=
'rbxassetid://98787370493226',crossCaseFill='rbxassetid://108835778654525',
crossCircle='rbxassetid://127430494755623',crossCircleFill=
'rbxassetid://74611741813087',crossFill='rbxassetid://108668325552210',crossVial
='rbxassetid://139445714175616',crossVialFill='rbxassetid://134692391930699',
crown='rbxassetid://75313755369933',crownFill='rbxassetid://113744176715187',
cruzeirosign='rbxassetid://126565022512426',
cruzeirosignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://74744481288811',cruzeirosignBankBuilding=
'rbxassetid://131787371672007',cruzeirosignBankBuildingFill=
'rbxassetid://124556542732831',cruzeirosignCircle='rbxassetid://108994326873163'
,cruzeirosignCircleFill='rbxassetid://92977831088874',
cruzeirosignGaugeChartLefthalfRighthalf='rbxassetid://112870188799383',
cruzeirosignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://82432008607525',
cruzeirosignRing='rbxassetid://73494393849183',cruzeirosignRingDashed=
'rbxassetid://122245608823787',cruzeirosignSquare='rbxassetid://109516455287703'
,cruzeirosignSquareFill='rbxassetid://104979541987178',cube=
'rbxassetid://99085671007116',cubeCircle='rbxassetid://74137474397517',
cubeCircleFill='rbxassetid://134571955348253',cubeFill=
'rbxassetid://98135374759567',cubeTransparent='rbxassetid://80565642502539',
cubeTransparentFill='rbxassetid://126536927378991',cupAndHeatWaves=
'rbxassetid://74078659549582',cupAndHeatWavesFill='rbxassetid://131989311539655'
,cupAndSaucer='rbxassetid://72514825273993',cupAndSaucerFill=
'rbxassetid://119230927536360',curlybraces='rbxassetid://129788587428692',
curlybracesSquare='rbxassetid://129045503496668',curlybracesSquareFill=
'rbxassetid://123432376294099',curtainsClosed='rbxassetid://101807311791533',
curtainsOpen='rbxassetid://122412153002106',cylinder=
'rbxassetid://128980035962696',cylinderFill='rbxassetid://111577778638579',
cylinderSplit1x2='rbxassetid://127863382272636',cylinderSplit1x2Fill=
'rbxassetid://88248682215663',dCircle='rbxassetid://139348136095117',dCircleFill
='rbxassetid://119613399981436',dSquare='rbxassetid://117814926531634',
dSquareFill='rbxassetid://108548965881707',danishkronesign=
'rbxassetid://131739695626393',
danishkronesignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://105778149797087',danishkronesignBankBuilding=
'rbxassetid://107331257039732',danishkronesignBankBuildingFill=
'rbxassetid://110654132210408',danishkronesignCircle=
'rbxassetid://71261610464877',danishkronesignCircleFill=
'rbxassetid://81494386563215',danishkronesignGaugeChartLefthalfRighthalf=
'rbxassetid://96925630529917',
danishkronesignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://137030980787422',danishkronesignRing='rbxassetid://97079964616730'
,danishkronesignRingDashed='rbxassetid://133795816793944',danishkronesignSquare=
'rbxassetid://124245881324486',danishkronesignSquareFill=
'rbxassetid://85244239694374',decreaseIndent='rbxassetid://88589482580566',
decreaseQuotelevel='rbxassetid://116467773015005',degreesignCelsius=
'rbxassetid://89989256393732',degreesignFahrenheit=
'rbxassetid://104819176215784',dehumidifier='rbxassetid://124560404977624',
dehumidifierFill='rbxassetid://137890774655891',deleteBackward=
'rbxassetid://97287995124465',deleteBackwardFill='rbxassetid://91714832072413',
deleteForward='rbxassetid://126070993467794',deleteForwardFill=
'rbxassetid://101546743976234',deleteLeft='rbxassetid://129252293455681',
deleteLeftFill='rbxassetid://103030116283513',deleteRight=
'rbxassetid://107553771079065',deleteRightFill='rbxassetid://111969523580666',
deskclock='rbxassetid://128981521415034',deskclockFill=
'rbxassetid://77381200322602',desktopcomputer='rbxassetid://107766434710685',
desktopcomputerAndArrowDown='rbxassetid://72903302027184',
desktopcomputerAndMacbook='rbxassetid://123097897733245',
desktopcomputerBadgeCheckmark='rbxassetid://113146178110887',
desktopcomputerBadgeShieldCheckmark='rbxassetid://92532490405861',
desktopcomputerTrianglebadgeExclamationmark='rbxassetid://105558126089739',
deskview='rbxassetid://121089828258182',deskviewFill=
'rbxassetid://117267790741411',dialHigh='rbxassetid://73577823641217',
dialHighFill='rbxassetid://138768311720985',dialLow=
'rbxassetid://73103006519174',dialLowFill='rbxassetid://98791719425867',
dialMedium='rbxassetid://125486906119866',dialMediumFill=
'rbxassetid://101803104687767',diamond='rbxassetid://100452260150000',
diamondBottomhalfFilled='rbxassetid://119790712303249',diamondCircle=
'rbxassetid://85000945258354',diamondCircleFill='rbxassetid://130795247628751',
diamondFill='rbxassetid://135326379832516',diamondLefthalfFilled=
'rbxassetid://111934789670996',diamondRighthalfFilled=
'rbxassetid://116111158801385',diamondTophalfFilled=
'rbxassetid://110438206140750',dice='rbxassetid://101607867208664',diceFill=
'rbxassetid://132513568893953',dieFace1='rbxassetid://93511055000612',
dieFace1Fill='rbxassetid://101810661456778',dieFace2=
'rbxassetid://97436037441224',dieFace2Fill='rbxassetid://107358011011984',
dieFace3='rbxassetid://120095408336817',dieFace3Fill=
'rbxassetid://72211886706012',dieFace4='rbxassetid://106899046151642',
dieFace4Fill='rbxassetid://84516247319545',dieFace5=
'rbxassetid://129586843517471',dieFace5Fill='rbxassetid://89575782614538',
dieFace6='rbxassetid://118434046380828',dieFace6Fill=
'rbxassetid://79919588843970',digitalcrownArrowClockwise=
'rbxassetid://113038599465284',digitalcrownArrowClockwiseFill=
'rbxassetid://125537117338217',digitalcrownArrowCounterclockwise=
'rbxassetid://91415160437248',digitalcrownArrowCounterclockwiseFill=
'rbxassetid://135521665801021',digitalcrownHorizontalArrowClockwise=
'rbxassetid://103189101099622',digitalcrownHorizontalArrowClockwiseFill=
'rbxassetid://134814847872732',digitalcrownHorizontalArrowCounterclockwise=
'rbxassetid://127977551895798',digitalcrownHorizontalArrowCounterclockwiseFill=
'rbxassetid://128234037577616',digitalcrownHorizontalPress=
'rbxassetid://96420371236309',digitalcrownHorizontalPressFill=
'rbxassetid://128765548994947',digitalcrownPress='rbxassetid://78417970263455',
digitalcrownPressFill='rbxassetid://117434984032927',directcurrent=
'rbxassetid://131799886298156',dishwasher='rbxassetid://87710012658252',
dishwasherCircle='rbxassetid://101196794042889',dishwasherCircleFill=
'rbxassetid://125490773916925',dishwasherFill='rbxassetid://107996524055597',
display='rbxassetid://129576202104478',display2='rbxassetid://104707340982471',
displayAndArrowDown='rbxassetid://125200972320706',displayAndScrewdriver=
'rbxassetid://88947373615358',displayTrianglebadgeExclamationmark=
'rbxassetid://74215695749246',distributeHorizontal='rbxassetid://70445662962312'
,distributeHorizontalCenter='rbxassetid://80437477134490',
distributeHorizontalCenterFill='rbxassetid://119697341124280',
distributeHorizontalFill='rbxassetid://81547792767797',distributeHorizontalLeft=
'rbxassetid://107554802550012',distributeHorizontalLeftFill=
'rbxassetid://94354038132668',distributeHorizontalRight=
'rbxassetid://108003162032073',distributeHorizontalRightFill=
'rbxassetid://73286830298055',distributeVertical='rbxassetid://76030980380639',
distributeVerticalBottom='rbxassetid://125371761357477',
distributeVerticalBottomFill='rbxassetid://101717338101326',
distributeVerticalCenter='rbxassetid://118073308636361',
distributeVerticalCenterFill='rbxassetid://87414672077654',
distributeVerticalFill='rbxassetid://107674189896422',distributeVerticalTop=
'rbxassetid://76620811418507',distributeVerticalTopFill=
'rbxassetid://124081343166798',divide='rbxassetid://79215535863886',divideCircle
='rbxassetid://113145969264461',divideCircleFill='rbxassetid://123714081526266',
divideSquare='rbxassetid://111006580979570',divideSquareFill=
'rbxassetid://105584343535953',dockArrowDownRectangle=
'rbxassetid://79678007655929',dockArrowUpRectangle=
'rbxassetid://103809621231446',dockRectangle='rbxassetid://116915015149373',
document='rbxassetid://124796793806383',documentBadgeArrowUp=
'rbxassetid://123268508542979',documentBadgeArrowUpFill=
'rbxassetid://90983453010822',documentBadgeClock='rbxassetid://110094088290911',
documentBadgeClockFill='rbxassetid://125542031580318',documentBadgeEllipsis=
'rbxassetid://117158658954997',documentBadgeEllipsisFill=
'rbxassetid://76114071497838',documentBadgeGearshape=
'rbxassetid://77928287555730',documentBadgeGearshapeFill=
'rbxassetid://84274129384253',documentBadgePlus='rbxassetid://131301015581855',
documentBadgePlusFill='rbxassetid://119897017745527',documentCircle=
'rbxassetid://115432124967770',documentCircleFill='rbxassetid://81065392469526',
documentFill='rbxassetid://102002749838822',documentOnClipboard=
'rbxassetid://93839365739605',documentOnClipboardFill=
'rbxassetid://112586343230192',documentOnDocument='rbxassetid://107508916580138'
,documentOnDocumentFill='rbxassetid://74882215448372',documentOnTrash=
'rbxassetid://121400057226892',documentOnTrashFill='rbxassetid://81536752681320'
,documentViewfinder='rbxassetid://121616818189343',documentViewfinderFill=
'rbxassetid://70819609607946',dog='rbxassetid://117451448671654',dogCircle=
'rbxassetid://105450428935772',dogCircleFill='rbxassetid://98543830678397',
dogFill='rbxassetid://92378974436965',dollarsign='rbxassetid://114666918383783',
dollarsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://89635002789945',dollarsignBankBuilding=
'rbxassetid://105920028179036',dollarsignBankBuildingFill=
'rbxassetid://132899638309304',dollarsignCircle='rbxassetid://102492024082780',
dollarsignCircleFill='rbxassetid://71830017801030',
dollarsignGaugeChartLefthalfRighthalf='rbxassetid://129052029424233',
dollarsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://78922584980415',
dollarsignRing='rbxassetid://135226063978248',dollarsignRingDashed=
'rbxassetid://112067357041185',dollarsignSquare='rbxassetid://137446308450569',
dollarsignSquareFill='rbxassetid://135191385118976',dongsign=
'rbxassetid://131470155313598',dongsignArrowTriangleheadCounterclockwiseRotate90
='rbxassetid://78266004720742',dongsignBankBuilding=
'rbxassetid://93291038171841',dongsignBankBuildingFill=
'rbxassetid://134028059678599',dongsignCircle='rbxassetid://78578408861421',
dongsignCircleFill='rbxassetid://97359784120063',
dongsignGaugeChartLefthalfRighthalf='rbxassetid://126111988758130',
dongsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://132144167952188',
dongsignRing='rbxassetid://77819742511029',dongsignRingDashed=
'rbxassetid://74495453626839',dongsignSquare='rbxassetid://101387193682428',
dongsignSquareFill='rbxassetid://82247973365677',doorFrenchClosed=
'rbxassetid://72674657682992',doorFrenchOpen='rbxassetid://71650861494809',
doorGarageClosed='rbxassetid://76882327011413',
doorGarageClosedTrianglebadgeExclamationmark='rbxassetid://77158083946409',
doorGarageDoubleBayClosed='rbxassetid://80981083592931',
doorGarageDoubleBayClosedTrianglebadgeExclamationmark=
'rbxassetid://126845743919696',doorGarageDoubleBayOpen=
'rbxassetid://80126036062871',
doorGarageDoubleBayOpenTrianglebadgeExclamationmark=
'rbxassetid://81451333563049',doorGarageOpen='rbxassetid://119088880497339',
doorGarageOpenTrianglebadgeExclamationmark='rbxassetid://87728457848837',
doorLeftHandClosed='rbxassetid://135128964730567',doorLeftHandOpen=
'rbxassetid://83765067910138',doorRightHandClosed='rbxassetid://110182995960620'
,doorRightHandOpen='rbxassetid://106043050975592',doorSlidingLeftHandClosed=
'rbxassetid://87632050696273',doorSlidingLeftHandOpen=
'rbxassetid://78005731822470',doorSlidingRightHandClosed=
'rbxassetid://128301725703574',doorSlidingRightHandOpen=
'rbxassetid://84574799071754',dotArrowtrianglesUpRightDownLeftCircle=
'rbxassetid://131760626023852',dotCarTopRadiowaves2RearLeftRearRearRight=
'rbxassetid://90311472253622',dotCarTopRadiowaves2RearLeftRearRearRightFill=
'rbxassetid://108359832311792',dotCircleAndHandPointUpLeftFill=
'rbxassetid://128518318617359',dotCircleAndPointerArrow=
'rbxassetid://111417453409808',dotCircleViewfinder='rbxassetid://96091854795879'
,dotCrosshair='rbxassetid://111411956958702',dotRadiowavesForward=
'rbxassetid://107117879701250',dotRadiowavesLeftAndRight=
'rbxassetid://130013546237645',dotRadiowavesRight='rbxassetid://83521858010518',
dotRadiowavesUpForward='rbxassetid://137844140535297',dotScope=
'rbxassetid://121005306065203',dotScopeDisplay='rbxassetid://133201781049322',
dotScopeLaptopcomputer='rbxassetid://90429518888381',dotSquare=
'rbxassetid://136076872200498',dotSquareFill='rbxassetid://73545757794889',
dotSquareshape='rbxassetid://115421844852656',dotSquareshapeFill=
'rbxassetid://131818751234447',dotSquareshapeSplit2x2=
'rbxassetid://111473506170578',dotViewfinder='rbxassetid://113016896284675',
dotsAndLineVerticalAndPointerArrowRectangle='rbxassetid://92115593886595',dpad=
'rbxassetid://112675157052076',dpadDownFilled='rbxassetid://112396763830267',
dpadFill='rbxassetid://122140108936845',dpadLeftFilled=
'rbxassetid://87311733672381',dpadRightFilled='rbxassetid://130745043343873',
dpadUpFilled='rbxassetid://134846020479603',drone='rbxassetid://78690133487507',
droneFill='rbxassetid://133031915402113',drop='rbxassetid://118377862469616',
dropCircle='rbxassetid://71240363811196',dropCircleFill=
'rbxassetid://88945998378182',dropDegreesign='rbxassetid://77649680596146',
dropDegreesignFill='rbxassetid://94362397679873',dropDegreesignSlash=
'rbxassetid://110482944076581',dropDegreesignSlashFill=
'rbxassetid://71669882733811',dropFill='rbxassetid://85349169340444',
dropHalffull='rbxassetid://91240077152622',dropKeypadRectangle=
'rbxassetid://70840237003373',dropKeypadRectangleFill=
'rbxassetid://125931309084435',dropTransmission='rbxassetid://101407191451186',
dropTriangle='rbxassetid://84183738522099',dropTriangleFill=
'rbxassetid://90805606987344',dryer='rbxassetid://104968399783199',dryerCircle=
'rbxassetid://120074568345505',dryerCircleFill='rbxassetid://111654035272821',
dryerFill='rbxassetid://136500520544490',duffleBag='rbxassetid://88923927348266'
,duffleBagFill='rbxassetid://99592794377634',dumbbell=
'rbxassetid://131658449144206',dumbbellFill='rbxassetid://102647184300293',
eCircle='rbxassetid://103742511836669',eCircleFill='rbxassetid://95162271305994'
,eSquare='rbxassetid://101495905268164',eSquareFill=
'rbxassetid://90805151324988',ear='rbxassetid://93167066666811',
earBadgeCheckmark='rbxassetid://118287233995960',earBadgeWaveform=
'rbxassetid://96770578331307',earFill='rbxassetid://74082991593421',
earTrianglebadgeExclamationmark='rbxassetid://77722678508145',earbudLeft=
'rbxassetid://90739084119105',earbudRight='rbxassetid://70630407521257',earbuds=
'rbxassetid://79401980005894',earbudsBoneConduction=
'rbxassetid://102719667776865',earbudsBoneConductionLeft=
'rbxassetid://86650415805297',earbudsBoneConductionRight=
'rbxassetid://87823184053006',earbudsCase='rbxassetid://140476224814409',
earbudsCaseFill='rbxassetid://111148501625727',earbudsInEar=
'rbxassetid://109063443614950',earbudsInEarLeft='rbxassetid://106492595834880',
earbudsInEarRight='rbxassetid://125584398701209',earbudsStemless=
'rbxassetid://99846906714452',earbudsStemlessLeft='rbxassetid://98848664729808',
earbudsStemlessRight='rbxassetid://122917678453047',earpods=
'rbxassetid://74278614743942',eject='rbxassetid://120765145931209',ejectCircle=
'rbxassetid://104332244648721',ejectCircleFill='rbxassetid://140628083571758',
ejectFill='rbxassetid://71327024184670',electronicTollCollection=
'rbxassetid://136913224306634',electronicTollCollectionRectangle=
'rbxassetid://128593575467422',electronicTollCollectionRectangleFill=
'rbxassetid://112309550756861',electronicTollCollectionRectangleSlash=
'rbxassetid://95728463970850',electronicTollCollectionRectangleSlashFill=
'rbxassetid://125346120200754',
electronicTollCollectionRectangleTrianglebadgeExclamationmark=
'rbxassetid://90467983733711',
electronicTollCollectionRectangleTrianglebadgeExclamationmarkFill=
'rbxassetid://94360087978127',ellipsis='rbxassetid://124361135229418',
ellipsisBubble='rbxassetid://126798458237130',ellipsisBubbleFill=
'rbxassetid://79069091642283',ellipsisCalendar='rbxassetid://124805713057261',
ellipsisCircle='rbxassetid://113784442485781',ellipsisCircleBadge=
'rbxassetid://130244717421714',ellipsisCircleBadgeFill=
'rbxassetid://82159336176596',ellipsisCircleFill='rbxassetid://122334603788097',
ellipsisCurlybraces='rbxassetid://107977531225704',ellipsisMessage=
'rbxassetid://80558243872489',ellipsisMessageFill='rbxassetid://132149801435799'
,ellipsisRectangle='rbxassetid://83388291144122',ellipsisRectangleFill=
'rbxassetid://117142929617215',ellipsisVerticalBubble=
'rbxassetid://72015532400199',ellipsisVerticalBubbleFill=
'rbxassetid://116203081148848',ellipsisViewfinder='rbxassetid://94637317080093',
engineCombustion='rbxassetid://92302125521416',
engineCombustionBadgeExclamationmark='rbxassetid://76712122282370',
engineCombustionBadgeExclamationmarkFill='rbxassetid://89069786141963',
engineCombustionFill='rbxassetid://99487338050460',
engineEmissionAndDrop2WaterWaveBelow='rbxassetid://87305393152974',
engineEmissionAndExclamationmark='rbxassetid://114464443552928',
engineEmissionAndFilter='rbxassetid://127179695323664',entryLeverKeypad=
'rbxassetid://118027558598911',entryLeverKeypadFill=
'rbxassetid://118392320417223',entryLeverKeypadTrianglebadgeExclamationmark=
'rbxassetid://137214809742459',entryLeverKeypadTrianglebadgeExclamationmarkFill=
'rbxassetid://75303037354493',envelope='rbxassetid://106830949234316',
envelopeAndArrow3Down='rbxassetid://117149942819834',envelopeAndArrow3DownFill=
'rbxassetid://79378848825247',envelopeAndArrowTriangleheadBranch=
'rbxassetid://104523224983991',envelopeAndArrowTriangleheadBranchFill=
'rbxassetid://100707359290921',envelopeAndHandRaised=
'rbxassetid://78356406355168',envelopeAndHandRaisedFill=
'rbxassetid://107728689664001',envelopeBadge='rbxassetid://93576600755016',
envelopeBadgeFill='rbxassetid://116876097672908',envelopeBadgeMinus=
'rbxassetid://130814870797193',envelopeBadgeMinusFill=
'rbxassetid://76642074014671',envelopeBadgePersonCrop=
'rbxassetid://105705646416572',envelopeBadgePersonCropFill=
'rbxassetid://79242615918290',envelopeBadgePlus='rbxassetid://107588810121905',
envelopeBadgePlusFill='rbxassetid://117435240335216',
envelopeBadgeShieldHalfFilled='rbxassetid://140515835641833',
envelopeBadgeShieldHalfFilledFill='rbxassetid://81922163345893',envelopeCircle=
'rbxassetid://136873814874607',envelopeCircleFill='rbxassetid://111051395244412'
,envelopeFill='rbxassetid://127507072697652',envelopeFront=
'rbxassetid://122506649095626',envelopeFrontFill='rbxassetid://104299711974123',
envelopeOpen='rbxassetid://100877378812997',envelopeOpenBadgeClock=
'rbxassetid://100228997184187',envelopeOpenBadgeClockFill=
'rbxassetid://71379109503673',envelopeOpenFill='rbxassetid://85763605331589',
envelopeStack='rbxassetid://87145831106000',envelopeStackFill=
'rbxassetid://123354851119926',environments='rbxassetid://70776273028500',
environmentsCircle='rbxassetid://105521855459846',environmentsCircleFill=
'rbxassetid://104935991380195',environmentsFill='rbxassetid://105632666776458',
environmentsSlash='rbxassetid://104765532616958',environmentsSlashCircle=
'rbxassetid://78007865985283',environmentsSlashCircleFill=
'rbxassetid://91748220983526',environmentsSlashFill=
'rbxassetid://75145189219140',equal='rbxassetid://81928889048192',equalCircle=
'rbxassetid://79382669951914',equalCircleFill='rbxassetid://86371079165197',
equalSquare='rbxassetid://79936726576289',equalSquareFill=
'rbxassetid://104388387477692',eraser='rbxassetid://131139520079799',
eraserBadgeXmark='rbxassetid://80645300777635',eraserBadgeXmarkFill=
'rbxassetid://110922477071984',eraserFill='rbxassetid://108705331076102',
eraserLineDashed='rbxassetid://76929643809652',eraserLineDashedFill=
'rbxassetid://81891295746096',eraserSlash='rbxassetid://136706221907454',
eraserSlashFill='rbxassetid://83380933600841',eraserTrianglebadgeExclamationmark
='rbxassetid://105319193923389',eraserTrianglebadgeExclamationmarkFill=
'rbxassetid://98230351518742',escape='rbxassetid://133789976668661',esim=
'rbxassetid://131303958903026',esimFill='rbxassetid://86636914917717',eurosign=
'rbxassetid://82925976421520',eurosignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://99526735026701',eurosignBankBuilding='rbxassetid://89483927128263'
,eurosignBankBuildingFill='rbxassetid://108012299359814',eurosignCircle=
'rbxassetid://140251138055967',eurosignCircleFill='rbxassetid://87679842728207',
eurosignGaugeChartLefthalfRighthalf='rbxassetid://114065360584117',
eurosignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://72338154797145',
eurosignRing='rbxassetid://134135280297519',eurosignRingDashed=
'rbxassetid://81105789808808',eurosignSquare='rbxassetid://118857707505659',
eurosignSquareFill='rbxassetid://85458107728944',eurozonesign=
'rbxassetid://106111186723394',
eurozonesignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://96687530526973',eurozonesignBankBuilding=
'rbxassetid://101771619031147',eurozonesignBankBuildingFill=
'rbxassetid://125592888577896',eurozonesignCircle='rbxassetid://114038615288773'
,eurozonesignCircleFill='rbxassetid://82301050010699',
eurozonesignGaugeChartLefthalfRighthalf='rbxassetid://123642748750595',
eurozonesignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://139979957807793'
,eurozonesignRing='rbxassetid://105011696428140',eurozonesignRingDashed=
'rbxassetid://93030366645152',eurozonesignSquare='rbxassetid://105016814402384',
eurozonesignSquareFill='rbxassetid://112888895324413',evCharger=
'rbxassetid://97939002186339',evChargerArrowtriangleLeft=
'rbxassetid://78531181074444',evChargerArrowtriangleLeftFill=
'rbxassetid://129265466116295',evChargerArrowtriangleRight=
'rbxassetid://73571516368733',evChargerArrowtriangleRightFill=
'rbxassetid://133332267515902',evChargerExclamationmark=
'rbxassetid://71284303991317',evChargerExclamationmarkFill=
'rbxassetid://73242768019910',evChargerFill='rbxassetid://135357327350082',
evChargerSlash='rbxassetid://119392987220859',evChargerSlashFill=
'rbxassetid://117895186907340',evPlugAcGbT='rbxassetid://124662740249269',
evPlugAcGbTFill='rbxassetid://97796850278979',evPlugAcType1=
'rbxassetid://105942058683839',evPlugAcType1Fill='rbxassetid://87565275880095',
evPlugAcType2='rbxassetid://109491714154043',evPlugAcType2Fill=
'rbxassetid://136749111819862',evPlugDcCcs1='rbxassetid://111896860617304',
evPlugDcCcs1Fill='rbxassetid://135258359505207',evPlugDcCcs2=
'rbxassetid://89215178998105',evPlugDcCcs2Fill='rbxassetid://132543470987109',
evPlugDcChademo='rbxassetid://118191687282802',evPlugDcChademoFill=
'rbxassetid://115432509818358',evPlugDcGbT='rbxassetid://99656496942844',
evPlugDcGbTFill='rbxassetid://76353846804034',evPlugDcNacs=
'rbxassetid://128552750734766',evPlugDcNacsFill='rbxassetid://72083694831744',
exclamationmark='rbxassetid://105489810797515',exclamationmark2=
'rbxassetid://138940800083904',exclamationmark3='rbxassetid://96062819103435',
exclamationmarkApplewatch='rbxassetid://70859643783699',
exclamationmarkArrowTrianglehead2ClockwiseRotate90='rbxassetid://87427147276965'
,exclamationmarkArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://120412511808787',exclamationmarkBrakesignal=
'rbxassetid://73594089484983',exclamationmarkBubble=
'rbxassetid://95883853598192',exclamationmarkBubbleCircle=
'rbxassetid://75160551591562',exclamationmarkBubbleCircleFill=
'rbxassetid://94137052992947',exclamationmarkBubbleFill=
'rbxassetid://120138139594154',exclamationmarkCircle=
'rbxassetid://124980468238909',exclamationmarkCircleFill=
'rbxassetid://118467060972001',exclamationmarkIcloud=
'rbxassetid://76695078178669',exclamationmarkIcloudFill=
'rbxassetid://131208143896029',exclamationmarkLock=
'rbxassetid://106384248542364',exclamationmarkLockFill=
'rbxassetid://109195138504207',exclamationmarkMagnifyingglass=
'rbxassetid://92574625679787',exclamationmarkMessage=
'rbxassetid://138562668016011',exclamationmarkMessageFill=
'rbxassetid://132448718389247',exclamationmarkOctagon=
'rbxassetid://137747340644933',exclamationmarkOctagonFill=
'rbxassetid://105984442012480',exclamationmarkQuestionmark=
'rbxassetid://92436083739221',exclamationmarkShield=
'rbxassetid://112276285190661',exclamationmarkShieldFill=
'rbxassetid://83928233244528',exclamationmarkSquare=
'rbxassetid://80560347785472',exclamationmarkSquareFill=
'rbxassetid://116001111235657',exclamationmarkTirepressure=
'rbxassetid://91238920104209',exclamationmarkTransmission=
'rbxassetid://102604704591626',exclamationmarkTriangle=
'rbxassetid://107822175160368',exclamationmarkTriangleFill=
'rbxassetid://114874558386316',exclamationmarkTriangleTextPage=
'rbxassetid://129462348942674',exclamationmarkTriangleTextPageFill=
'rbxassetid://87819250469566',exclamationmarkWarninglight=
'rbxassetid://129488082492608',exclamationmarkWarninglightFill=
'rbxassetid://109563951728634',externaldrive='rbxassetid://80232260950078',
externaldriveBadgeCheckmark='rbxassetid://127808980665357',
externaldriveBadgeExclamationmark='rbxassetid://138816851149625',
externaldriveBadgeIcloud='rbxassetid://134043240118451',externaldriveBadgeMinus=
'rbxassetid://93718911516002',externaldriveBadgePersonCrop=
'rbxassetid://131468993878865',externaldriveBadgePlus=
'rbxassetid://120630286835644',externaldriveBadgeQuestionmark=
'rbxassetid://95288528165880',externaldriveBadgeTimemachine=
'rbxassetid://98241082446758',externaldriveBadgeWifi=
'rbxassetid://79557098906550',externaldriveBadgeXmark=
'rbxassetid://122842097395468',externaldriveConnectedToLineBelow=
'rbxassetid://130509526753365',externaldriveConnectedToLineBelowFill=
'rbxassetid://95945834927517',externaldriveFill='rbxassetid://111188851017397',
externaldriveFillBadgeCheckmark='rbxassetid://122664727689795',
externaldriveFillBadgeExclamationmark='rbxassetid://139443980658229',
externaldriveFillBadgeIcloud='rbxassetid://111658236910597',
externaldriveFillBadgeMinus='rbxassetid://138322201910424',
externaldriveFillBadgePersonCrop='rbxassetid://128003216586005',
externaldriveFillBadgePlus='rbxassetid://114554892368455',
externaldriveFillBadgeQuestionmark='rbxassetid://76317585194672',
externaldriveFillBadgeTimemachine='rbxassetid://106899749894347',
externaldriveFillBadgeWifi='rbxassetid://72486197994673',
externaldriveFillBadgeXmark='rbxassetid://98595452028940',
externaldriveFillTrianglebadgeExclamationmark='rbxassetid://98123683908795',
externaldriveTrianglebadgeExclamationmark='rbxassetid://106750675144343',eye=
'rbxassetid://111055543166389',eyeCircle='rbxassetid://107190923208298',
eyeCircleFill='rbxassetid://135793946948356',eyeFill=
'rbxassetid://77235800413545',eyeHalfClosed='rbxassetid://77207415123898',
eyeHalfClosedFill='rbxassetid://113576230437344',eyeSlash=
'rbxassetid://119498809185323',eyeSlashCircle='rbxassetid://132524732539324',
eyeSlashCircleFill='rbxassetid://103154106288950',eyeSlashFill=
'rbxassetid://81778913526360',eyeSquare='rbxassetid://95242157997285',
eyeSquareFill='rbxassetid://126083471525251',eyeTrianglebadgeExclamationmark=
'rbxassetid://89778592723539',eyeTrianglebadgeExclamationmarkFill=
'rbxassetid://109952601896975',eyebrow='rbxassetid://138874889430672',eyedropper
='rbxassetid://122887134386475',eyedropperFull='rbxassetid://91873383286058',
eyedropperHalffull='rbxassetid://110456203480587',eyeglasses=
'rbxassetid://81029046265930',eyeglassesSlash='rbxassetid://124054712844326',
eyes='rbxassetid://78678714479511',eyesInverse='rbxassetid://79358575110860',
fCircle='rbxassetid://120350062281724',fCircleFill='rbxassetid://85941153359585'
,fCursive='rbxassetid://121112615529535',fCursiveCircle=
'rbxassetid://118145351560598',fCursiveCircleFill='rbxassetid://79867894564651',
fCursiveSlash='rbxassetid://82830783756850',fSquare=
'rbxassetid://138319993082756',fSquareFill='rbxassetid://103704824525018',
faceDashed='rbxassetid://115965004314399',faceDashedFill=
'rbxassetid://85477783339034',faceSmiling='rbxassetid://78636671887809',
faceSmilingInverse='rbxassetid://89152469821007',faceid=
'rbxassetid://95081493927842',facemask='rbxassetid://99230089481142',
facemaskFill='rbxassetid://87358950271058',fan='rbxassetid://104236974088032',
fanAndLightCeiling='rbxassetid://107305354245185',fanAndLightCeilingFill=
'rbxassetid://79601447011266',fanBadgeArrowUpAndDownAndArrowLeftAndRight=
'rbxassetid://113898399220980',fanBadgeArrowUpAndDownAndArrowLeftAndRightFill=
'rbxassetid://124338705997821',fanBadgeAutomatic='rbxassetid://134431646851799',
fanBadgeAutomaticFill='rbxassetid://136476275577129',fanCeiling=
'rbxassetid://96665114463151',fanCeilingFill='rbxassetid://138987560662626',
fanCircle='rbxassetid://70854430102154',fanCircleFill=
'rbxassetid://117605684696409',fanDesk='rbxassetid://114862891749128',
fanDeskFill='rbxassetid://93071498661239',fanFill='rbxassetid://77445753113040',
fanFloor='rbxassetid://109401757372728',fanFloorFill=
'rbxassetid://81956707111904',fanGaugeOpen='rbxassetid://116949823717075',
fanOscillation='rbxassetid://140040205782084',fanOscillationFill=
'rbxassetid://95940480162856',fanSlash='rbxassetid://88988508555905',
fanSlashFill='rbxassetid://91132405529736',faxmachine=
'rbxassetid://98463604203755',faxmachineFill='rbxassetid://133950895418533',
ferry='rbxassetid://104552475367467',ferryFill='rbxassetid://135078258733005',
fibrechannel='rbxassetid://98030247410028',fieldOfViewUltrawide=
'rbxassetid://114057852168752',fieldOfViewUltrawideFill=
'rbxassetid://83751448891679',fieldOfViewWide='rbxassetid://96004890847207',
fieldOfViewWideFill='rbxassetid://137899142791405',figure=
'rbxassetid://110213647176253',figure2='rbxassetid://138808308230792',
figure2AndChildHoldinghands='rbxassetid://102771612569539',figure2ArmsOpen=
'rbxassetid://92288487915619',figure2Circle='rbxassetid://94206481778029',
figure2CircleFill='rbxassetid://129196015079328',figure2LeftHoldinghands=
'rbxassetid://100537110943074',figure2RightHoldinghands=
'rbxassetid://119526196408433',figureAmericanFootball=
'rbxassetid://91093899560194',figureAmericanFootballCircle=
'rbxassetid://73526407862195',figureAmericanFootballCircleFill=
'rbxassetid://125643881949592',figureAndChildHoldinghands=
'rbxassetid://98234143469303',figureArchery='rbxassetid://91146536671456',
figureArcheryCircle='rbxassetid://126114292998662',figureArcheryCircleFill=
'rbxassetid://139817967546701',figureArmsOpen='rbxassetid://91747516641055',
figureAustralianFootball='rbxassetid://95801007298244',
figureAustralianFootballCircle='rbxassetid://114857191814495',
figureAustralianFootballCircleFill='rbxassetid://96243863542381',figureBadminton
='rbxassetid://76476251455465',figureBadmintonCircle=
'rbxassetid://89195992414478',figureBadmintonCircleFill=
'rbxassetid://114444756914155',figureBarre='rbxassetid://110544483608061',
figureBarreCircle='rbxassetid://135837012134445',figureBarreCircleFill=
'rbxassetid://127607577096807',figureBaseball='rbxassetid://97849278832097',
figureBaseballCircle='rbxassetid://114304222609888',figureBaseballCircleFill=
'rbxassetid://123393585149734',figureBasketball='rbxassetid://70458961636702',
figureBasketballCircle='rbxassetid://133108362517016',figureBasketballCircleFill
='rbxassetid://118516949832825',figureBowling='rbxassetid://87430224954145',
figureBowlingCircle='rbxassetid://92291199433832',figureBowlingCircleFill=
'rbxassetid://83424282699101',figureBoxing='rbxassetid://85849315745014',
figureBoxingCircle='rbxassetid://108865178770018',figureBoxingCircleFill=
'rbxassetid://103918369499522',figureChild='rbxassetid://110064985871757',
figureChildAndLock='rbxassetid://73535299980245',figureChildAndLockFill=
'rbxassetid://71218198833330',figureChildAndLockOpen=
'rbxassetid://108694793096350',figureChildAndLockOpenFill=
'rbxassetid://125673450678214',figureChildCircle='rbxassetid://81423849672320',
figureChildCircleFill='rbxassetid://82354760379505',figureClimbing=
'rbxassetid://120678773528166',figureClimbingCircle=
'rbxassetid://120120038724485',figureClimbingCircleFill=
'rbxassetid://132240539735275',figureCooldown='rbxassetid://92932298775664',
figureCooldownCircle='rbxassetid://116114093190620',figureCooldownCircleFill=
'rbxassetid://121936218292480',figureCoreTraining='rbxassetid://123052378717278'
,figureCoreTrainingCircle='rbxassetid://72613470087026',
figureCoreTrainingCircleFill='rbxassetid://89955491381206',figureCricket=
'rbxassetid://116071257091954',figureCricketCircle=
'rbxassetid://134233377377044',figureCricketCircleFill=
'rbxassetid://72325772863796',figureCrossTraining='rbxassetid://73418643387339',
figureCrossTrainingCircle='rbxassetid://72456662052046',
figureCrossTrainingCircleFill='rbxassetid://77850653388101',figureCurling=
'rbxassetid://133903499695545',figureCurlingCircle=
'rbxassetid://125787714674084',figureCurlingCircleFill=
'rbxassetid://119803288536473',figureDance='rbxassetid://82823113185452',
figureDanceCircle='rbxassetid://129448865281588',figureDanceCircleFill=
'rbxassetid://99987979019469',figureDiscSports='rbxassetid://97666785998608',
figureDiscSportsCircle='rbxassetid://111401373560932',figureDiscSportsCircleFill
='rbxassetid://71691339998044',figureElliptical='rbxassetid://103011240387444',
figureEllipticalCircle='rbxassetid://131478855174617',figureEllipticalCircleFill
='rbxassetid://104064244810242',figureEquestrianSports=
'rbxassetid://113004809635168',figureEquestrianSportsCircle=
'rbxassetid://85892477745919',figureEquestrianSportsCircleFill=
'rbxassetid://97852470945461',figureFall='rbxassetid://78917096397322',
figureFallCircle='rbxassetid://120817219815068',figureFallCircleFill=
'rbxassetid://131207735766677',figureFencing='rbxassetid://88727868093192',
figureFencingCircle='rbxassetid://106032601544162',figureFencingCircleFill=
'rbxassetid://98217461416689',figureFieldHockey='rbxassetid://97574076033706',
figureFieldHockeyCircle='rbxassetid://104931510950353',
figureFieldHockeyCircleFill='rbxassetid://130141092753763',figureFishing=
'rbxassetid://97928619322397',figureFishingCircle='rbxassetid://110360794736175'
,figureFishingCircleFill='rbxassetid://136506795917678',figureFlexibility=
'rbxassetid://102643174092557',figureFlexibilityCircle=
'rbxassetid://107915680316772',figureFlexibilityCircleFill=
'rbxassetid://131562203565834',figureGolf='rbxassetid://108030447882352',
figureGolfCircle='rbxassetid://75259568650212',figureGolfCircleFill=
'rbxassetid://78581076173636',figureGymnastics='rbxassetid://110639559835087',
figureGymnasticsCircle='rbxassetid://123858181191697',figureGymnasticsCircleFill
='rbxassetid://102190187170175',figureHandCycling='rbxassetid://105321743988781'
,figureHandCyclingCircle='rbxassetid://85007285093415',
figureHandCyclingCircleFill='rbxassetid://91530596716487',figureHandball=
'rbxassetid://115838442370626',figureHandballCircle=
'rbxassetid://70759727291307',figureHandballCircleFill=
'rbxassetid://119475164895904',figureHighintensityIntervaltraining=
'rbxassetid://76737326147568',figureHighintensityIntervaltrainingCircle=
'rbxassetid://80397488456920',figureHighintensityIntervaltrainingCircleFill=
'rbxassetid://98555009338585',figureHiking='rbxassetid://95596775753518',
figureHikingCircle='rbxassetid://138221954074963',figureHikingCircleFill=
'rbxassetid://88401031990874',figureHockey='rbxassetid://90256454862003',
figureHockeyCircle='rbxassetid://94383755687550',figureHockeyCircleFill=
'rbxassetid://136334583328074',figureHunting='rbxassetid://104331371922960',
figureHuntingCircle='rbxassetid://127527976370774',figureHuntingCircleFill=
'rbxassetid://81475211852623',figureIceHockey='rbxassetid://107583026067878',
figureIceHockeyCircle='rbxassetid://118193809208332',figureIceHockeyCircleFill=
'rbxassetid://111522178102920',figureIceSkating='rbxassetid://135617966638935',
figureIceSkatingCircle='rbxassetid://138214165419825',figureIceSkatingCircleFill
='rbxassetid://98770013409291',figureIndoorCycle='rbxassetid://80969946389201',
figureIndoorCycleCircle='rbxassetid://134390336862454',
figureIndoorCycleCircleFill='rbxassetid://95479995212663',figureIndoorRowing=
'rbxassetid://84240034900060',figureIndoorRowingCircle=
'rbxassetid://136778375743254',figureIndoorRowingCircleFill=
'rbxassetid://106705352180779',figureIndoorSoccer='rbxassetid://101995448808644'
,figureIndoorSoccerCircle='rbxassetid://98693757644611',
figureIndoorSoccerCircleFill='rbxassetid://115853013474405',figureJumprope=
'rbxassetid://112314762824266',figureJumpropeCircle=
'rbxassetid://131867434437690',figureJumpropeCircleFill=
'rbxassetid://82475486201404',figureKickboxing='rbxassetid://71547925836213',
figureKickboxingCircle='rbxassetid://111712574527276',figureKickboxingCircleFill
='rbxassetid://90368178358769',figureLacrosse='rbxassetid://131555411154516',
figureLacrosseCircle='rbxassetid://125836289315347',figureLacrosseCircleFill=
'rbxassetid://128431465303733',figureMartialArts='rbxassetid://135745150496906',
figureMartialArtsCircle='rbxassetid://119796908146049',
figureMartialArtsCircleFill='rbxassetid://113266429878233',figureMindAndBody=
'rbxassetid://103860527144324',figureMindAndBodyCircle=
'rbxassetid://106858535249934',figureMindAndBodyCircleFill=
'rbxassetid://138656680070798',figureMixedCardio='rbxassetid://121353989624376',
figureMixedCardioCircle='rbxassetid://124865593330962',
figureMixedCardioCircleFill='rbxassetid://133316587934777',figureOpenWaterSwim=
'rbxassetid://99134075301751',figureOpenWaterSwimCircle=
'rbxassetid://135738254961736',figureOpenWaterSwimCircleFill=
'rbxassetid://73573960201738',figureOutdoorCycle='rbxassetid://94389585238104',
figureOutdoorCycleCircle='rbxassetid://104565216263530',
figureOutdoorCycleCircleFill='rbxassetid://85407648912798',figureOutdoorRowing=
'rbxassetid://97214365802337',figureOutdoorRowingCircle=
'rbxassetid://110435954031642',figureOutdoorRowingCircleFill=
'rbxassetid://89699495932779',figureOutdoorSoccer='rbxassetid://111514292464663'
,figureOutdoorSoccerCircle='rbxassetid://78804307665587',
figureOutdoorSoccerCircleFill='rbxassetid://84815226618665',figurePickleball=
'rbxassetid://103908880748936',figurePickleballCircle=
'rbxassetid://136344983007459',figurePickleballCircleFill=
'rbxassetid://71182848325604',figurePilates='rbxassetid://108752699363037',
figurePilatesCircle='rbxassetid://113467772255977',figurePilatesCircleFill=
'rbxassetid://132440163880650',figurePlay='rbxassetid://125930862891634',
figurePlayCircle='rbxassetid://77583381787661',figurePlayCircleFill=
'rbxassetid://134400678202309',figurePoolSwim='rbxassetid://137689299313028',
figurePoolSwimCircle='rbxassetid://89666987644291',figurePoolSwimCircleFill=
'rbxassetid://92630998913564',figureRacquetball='rbxassetid://99889129274922',
figureRacquetballCircle='rbxassetid://129504301099369',
figureRacquetballCircleFill='rbxassetid://78638439110000',figureRoll=
'rbxassetid://92890687621570',figureRollCircle='rbxassetid://115447965292337',
figureRollCircleFill='rbxassetid://78758776592473',figureRollRunningpace=
'rbxassetid://103258084151079',figureRollRunningpaceCircle=
'rbxassetid://119394454598856',figureRollRunningpaceCircleFill=
'rbxassetid://71338146987517',figureRolling='rbxassetid://96544717929655',
figureRollingCircle='rbxassetid://130243270009292',figureRollingCircleFill=
'rbxassetid://81436799482432',figureRugby='rbxassetid://109148647244317',
figureRugbyCircle='rbxassetid://121768904436252',figureRugbyCircleFill=
'rbxassetid://124286693797479',figureRun='rbxassetid://113159658934048',
figureRunCircle='rbxassetid://107121944951745',figureRunCircleFill=
'rbxassetid://134197067094502',figureRunSquareStack=
'rbxassetid://112190947223332',figureRunSquareStackFill=
'rbxassetid://79407822771023',figureRunTreadmill='rbxassetid://72845166434800',
figureRunTreadmillCircle='rbxassetid://100935270576310',
figureRunTreadmillCircleFill='rbxassetid://90094962041285',figureSailing=
'rbxassetid://101372266533215',figureSailingCircle=
'rbxassetid://132108643163002',figureSailingCircleFill=
'rbxassetid://105305283071460',figureSeatedSeatbelt=
'rbxassetid://106552740060057',figureSeatedSeatbeltAndAirbagOff=
'rbxassetid://98186865777515',figureSeatedSeatbeltAndAirbagOn=
'rbxassetid://91150009110532',figureSeatedSeatbeltLeftDriveSeats1=
'rbxassetid://85946255939735',figureSeatedSeatbeltLeftDriveSeats11=
'rbxassetid://79678492525730',figureSeatedSeatbeltLeftDriveSeats11Fill=
'rbxassetid://129089651219076',figureSeatedSeatbeltLeftDriveSeats12=
'rbxassetid://93143466530275',figureSeatedSeatbeltLeftDriveSeats12Fill=
'rbxassetid://105065766784936',figureSeatedSeatbeltLeftDriveSeats1Fill=
'rbxassetid://113481718311782',figureSeatedSeatbeltLeftDriveSeats2=
'rbxassetid://75226954452926',figureSeatedSeatbeltLeftDriveSeats22=
'rbxassetid://101101160267265',figureSeatedSeatbeltLeftDriveSeats222=
'rbxassetid://118909297450613',figureSeatedSeatbeltLeftDriveSeats222Fill=
'rbxassetid://93791159425519',figureSeatedSeatbeltLeftDriveSeats223=
'rbxassetid://78036184824175',figureSeatedSeatbeltLeftDriveSeats223Fill=
'rbxassetid://92266074429811',figureSeatedSeatbeltLeftDriveSeats22Fill=
'rbxassetid://116221944283747',figureSeatedSeatbeltLeftDriveSeats23=
'rbxassetid://127024965881932',figureSeatedSeatbeltLeftDriveSeats232=
'rbxassetid://117513359005767',figureSeatedSeatbeltLeftDriveSeats232Fill=
'rbxassetid://82664717592655',figureSeatedSeatbeltLeftDriveSeats233=
'rbxassetid://119483437512021',figureSeatedSeatbeltLeftDriveSeats233Fill=
'rbxassetid://71345890100600',figureSeatedSeatbeltLeftDriveSeats23Fill=
'rbxassetid://131875209072674',figureSeatedSeatbeltLeftDriveSeats2Fill=
'rbxassetid://79587393298221',figureSeatedSeatbeltLeftDriveSeats3=
'rbxassetid://74148888025573',figureSeatedSeatbeltLeftDriveSeats33=
'rbxassetid://116237917433348',figureSeatedSeatbeltLeftDriveSeats333=
'rbxassetid://74481906475225',figureSeatedSeatbeltLeftDriveSeats333Fill=
'rbxassetid://117037471107630',figureSeatedSeatbeltLeftDriveSeats33Fill=
'rbxassetid://128363081385683',figureSeatedSeatbeltLeftDriveSeats3Fill=
'rbxassetid://107990648154861',figureSeatedSideLeft=
'rbxassetid://77481740371688',figureSeatedSideLeftAirDistributionIndirect=
'rbxassetid://79336558528852',figureSeatedSideLeftAirDistributionLower=
'rbxassetid://127392790646826',
figureSeatedSideLeftAirDistributionLowerAngledAndUpperAngled=
'rbxassetid://112078481062843',figureSeatedSideLeftAirDistributionMiddle=
'rbxassetid://78706747938686',figureSeatedSideLeftAirDistributionMiddleAndLower=
'rbxassetid://100831410587505',
figureSeatedSideLeftAirDistributionMiddleAndLowerAngled=
'rbxassetid://75259277174467',figureSeatedSideLeftAirDistributionUpper=
'rbxassetid://74202315829466',
figureSeatedSideLeftAirDistributionUpperAndMiddleAndLower=
'rbxassetid://114743873533519',
figureSeatedSideLeftAirDistributionUpperAngledAndDottedlineAndLowerAngled=
'rbxassetid://74199874956849',
figureSeatedSideLeftAirDistributionUpperAngledAndLowerAngled=
'rbxassetid://105111573378012',
figureSeatedSideLeftAirDistributionUpperAngledAndMiddle=
'rbxassetid://89346514926957',
figureSeatedSideLeftAirDistributionUpperAngledAndMiddleAndLowerAngled=
'rbxassetid://80317618153794',figureSeatedSideLeftAirbagOff=
'rbxassetid://86363377016551',figureSeatedSideLeftAirbagOff2=
'rbxassetid://131286776968522',figureSeatedSideLeftAirbagOn=
'rbxassetid://82060834562607',figureSeatedSideLeftAirbagOn2=
'rbxassetid://93600189126601',figureSeatedSideLeftAutomatic=
'rbxassetid://96448990318081',figureSeatedSideLeftFan=
'rbxassetid://95773073671580',figureSeatedSideLeftSteeringwheel=
'rbxassetid://99756030999052',figureSeatedSideLeftWindshieldFrontAndHeatWaves=
'rbxassetid://92505789545181',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionLower=
'rbxassetid://137421564202284',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionMiddle=
'rbxassetid://81437547930986',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionMiddleAndLower=
'rbxassetid://136445257646948',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionUpper=
'rbxassetid://88397915417301',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionUpperAndLower=
'rbxassetid://92086059777005',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionUpperAndMiddle=
'rbxassetid://88932521630743',
figureSeatedSideLeftWindshieldFrontAndHeatWavesAirDistributionUpperAndMiddleAndLower
='rbxassetid://89902175830534',figureSeatedSideRight=
'rbxassetid://136726651600980',figureSeatedSideRightAirDistributionIndirect=
'rbxassetid://89934262166596',figureSeatedSideRightAirDistributionLower=
'rbxassetid://73300805424690',
figureSeatedSideRightAirDistributionLowerAngledAndUpperAngled=
'rbxassetid://112866271533668',figureSeatedSideRightAirDistributionMiddle=
'rbxassetid://112098509009862',
figureSeatedSideRightAirDistributionMiddleAndLower=
'rbxassetid://140706729304027',
figureSeatedSideRightAirDistributionMiddleAndLowerAngled=
'rbxassetid://112352134374515',figureSeatedSideRightAirDistributionUpper=
'rbxassetid://98585139293028',
figureSeatedSideRightAirDistributionUpperAndMiddleAndLower=
'rbxassetid://129371148484159',
figureSeatedSideRightAirDistributionUpperAngledAndDottedlineAndLowerAngled=
'rbxassetid://71258161512054',
figureSeatedSideRightAirDistributionUpperAngledAndLowerAngled=
'rbxassetid://135103013327810',
figureSeatedSideRightAirDistributionUpperAngledAndMiddle=
'rbxassetid://103548517854131',
figureSeatedSideRightAirDistributionUpperAngledAndMiddleAndLowerAngled=
'rbxassetid://134493708141205',figureSeatedSideRightAirbagOff=
'rbxassetid://94058410986970',figureSeatedSideRightAirbagOff2=
'rbxassetid://100168980896563',figureSeatedSideRightAirbagOn=
'rbxassetid://116869659816584',figureSeatedSideRightAirbagOn2=
'rbxassetid://132818635170679',figureSeatedSideRightAutomatic=
'rbxassetid://111548991851424',figureSeatedSideRightChildLap=
'rbxassetid://76765306258341',figureSeatedSideRightFan=
'rbxassetid://105598745260535',figureSeatedSideRightSteeringwheel=
'rbxassetid://90687210460576',figureSeatedSideRightWindshieldFrontAndHeatWaves=
'rbxassetid://86526553476751',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionLower=
'rbxassetid://81180167854979',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionMiddle=
'rbxassetid://73749499001488',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionMiddleAndLower=
'rbxassetid://97986729272402',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionUpper=
'rbxassetid://86983951557733',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionUpperAndLower=
'rbxassetid://83534989566232',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionUpperAndMiddle=
'rbxassetid://110050631545966',
figureSeatedSideRightWindshieldFrontAndHeatWavesAirDistributionUpperAndMiddleAndLower
='rbxassetid://121091370522998',figureSkateboarding=
'rbxassetid://120531764531561',figureSkateboardingCircle=
'rbxassetid://89075859489979',figureSkateboardingCircleFill=
'rbxassetid://107428167276894',figureSkiingCrosscountry=
'rbxassetid://95376513080244',figureSkiingCrosscountryCircle=
'rbxassetid://91319383729536',figureSkiingCrosscountryCircleFill=
'rbxassetid://100781904758952',figureSkiingDownhill=
'rbxassetid://94948924926037',figureSkiingDownhillCircle=
'rbxassetid://124726796339746',figureSkiingDownhillCircleFill=
'rbxassetid://133873735630410',figureSnowboarding='rbxassetid://93552707410765',
figureSnowboardingCircle='rbxassetid://91124188336468',
figureSnowboardingCircleFill='rbxassetid://80006732027627',figureSocialdance=
'rbxassetid://98146311664249',figureSocialdanceCircle=
'rbxassetid://128341017230082',figureSocialdanceCircleFill=
'rbxassetid://90611956553302',figureSoftball='rbxassetid://121025439420310',
figureSoftballCircle='rbxassetid://102433510764523',figureSoftballCircleFill=
'rbxassetid://72322590245571',figureSquash='rbxassetid://115910960216751',
figureSquashCircle='rbxassetid://108255500001887',figureSquashCircleFill=
'rbxassetid://92599428723725',figureStairStepper='rbxassetid://97526748063558',
figureStairStepperCircle='rbxassetid://93435159397362',
figureStairStepperCircleFill='rbxassetid://86095743098312',figureStairs=
'rbxassetid://80928066724578',figureStairsCircle='rbxassetid://108007736984499',
figureStairsCircleFill='rbxassetid://97282222240704',figureStand=
'rbxassetid://94523389012151',figureStandDress='rbxassetid://81879939422801',
figureStandDressLineVerticalFigure='rbxassetid://75755749939997',
figureStandLineDottedFigureStand='rbxassetid://74698954943767',
figureStepTraining='rbxassetid://89082931649415',figureStepTrainingCircle=
'rbxassetid://83798887901170',figureStepTrainingCircleFill=
'rbxassetid://103288596282785',figureStrengthtrainingFunctional=
'rbxassetid://104636472308678',figureStrengthtrainingFunctionalCircle=
'rbxassetid://71887020003942',figureStrengthtrainingFunctionalCircleFill=
'rbxassetid://136782284825758',figureStrengthtrainingTraditional=
'rbxassetid://86384766229916',figureStrengthtrainingTraditionalCircle=
'rbxassetid://137707664026627',figureStrengthtrainingTraditionalCircleFill=
'rbxassetid://122169081610135',figureSurfing='rbxassetid://96005835479619',
figureSurfingCircle='rbxassetid://97406987955422',figureSurfingCircleFill=
'rbxassetid://71245429084383',figureTableTennis='rbxassetid://84629739397090',
figureTableTennisCircle='rbxassetid://75152334648876',
figureTableTennisCircleFill='rbxassetid://103942005472858',figureTaichi=
'rbxassetid://110478807239910',figureTaichiCircle='rbxassetid://75278727258055',
figureTaichiCircleFill='rbxassetid://71467374422500',figureTennis=
'rbxassetid://109986369675921',figureTennisCircle='rbxassetid://102155111733843'
,figureTennisCircleFill='rbxassetid://131743158972045',figureTrackAndField=
'rbxassetid://136538052321610',figureTrackAndFieldCircle=
'rbxassetid://103736888619277',figureTrackAndFieldCircleFill=
'rbxassetid://123902162029358',figureVolleyball='rbxassetid://94303634727000',
figureVolleyballCircle='rbxassetid://136059877417611',figureVolleyballCircleFill
='rbxassetid://79422865723683',figureWalk='rbxassetid://79511822122227',
figureWalkArrival='rbxassetid://126341672233316',figureWalkCircle=
'rbxassetid://103084762751916',figureWalkCircleFill=
'rbxassetid://91923043437287',figureWalkDeparture='rbxassetid://102119906082019'
,figureWalkDiamond='rbxassetid://114194884373216',figureWalkDiamondFill=
'rbxassetid://126938906614617',figureWalkMotion='rbxassetid://112030395820861',
figureWalkMotionTrianglebadgeExclamationmark='rbxassetid://106410785966772',
figureWalkSuitcaseRolling='rbxassetid://139035074665377',
figureWalkSuitcaseRollingCircle='rbxassetid://71150674505180',
figureWalkSuitcaseRollingCircleFill='rbxassetid://113530785990351',
figureWalkTreadmill='rbxassetid://73060375741248',figureWalkTreadmillCircle=
'rbxassetid://96470047881214',figureWalkTreadmillCircleFill=
'rbxassetid://98035075220974',figureWalkTriangle='rbxassetid://78276655377384',
figureWalkTriangleFill='rbxassetid://98344113716078',figureWaterFitness=
'rbxassetid://91138168805690',figureWaterFitnessCircle=
'rbxassetid://104634803350077',figureWaterFitnessCircleFill=
'rbxassetid://76002732032150',figureWaterpolo='rbxassetid://139456823152794',
figureWaterpoloCircle='rbxassetid://118729585287398',figureWaterpoloCircleFill=
'rbxassetid://83689434096148',figureWave='rbxassetid://126350733687264',
figureWaveCircle='rbxassetid://103869802030971',figureWaveCircleFill=
'rbxassetid://82754948484397',figureWrestling='rbxassetid://81893433411503',
figureWrestlingCircle='rbxassetid://134981808172623',figureWrestlingCircleFill=
'rbxassetid://94060023878868',figureYoga='rbxassetid://131429815541470',
figureYogaCircle='rbxassetid://98261961081745',figureYogaCircleFill=
'rbxassetid://110744567898624',filemenuAndPointerArrow=
'rbxassetid://80797128300493',filemenuAndSelection=
'rbxassetid://133250059618545',film='rbxassetid://86941949111966',filmCircle=
'rbxassetid://124831403308365',filmCircleFill='rbxassetid://110423444595475',
filmFill='rbxassetid://93532359201336',filmStack='rbxassetid://93437740666776',
filmStackFill='rbxassetid://77875956814737',finder=
'rbxassetid://105028817444613',fireExtinguisher='rbxassetid://115098785397510',
fireExtinguisherFill='rbxassetid://110280038568592',fireplace=
'rbxassetid://112954869899081',fireplaceFill='rbxassetid://75619406961928',
firewall='rbxassetid://126760488734970',firewallFill=
'rbxassetid://84638883483155',fireworks='rbxassetid://99494540765134',fish=
'rbxassetid://125194628802668',fishCircle='rbxassetid://124319918102703',
fishCircleFill='rbxassetid://77945311435195',fishFill=
'rbxassetid://106504216014923',flag='rbxassetid://122736846758534',flag2Crossed=
'rbxassetid://78844784013079',flag2CrossedCircle='rbxassetid://78584216590675',
flag2CrossedCircleFill='rbxassetid://86134708117980',flag2CrossedFill=
'rbxassetid://84296510463315',flagAndFlagFilledCrossed=
'rbxassetid://100745243139308',flagBadgeEllipsis='rbxassetid://92803573179376',
flagBadgeEllipsisFill='rbxassetid://91092814709500',flagCircle=
'rbxassetid://77170785894950',flagCircleFill='rbxassetid://99647307774250',
flagFill='rbxassetid://131669346188016',flagFilledAndFlagCrossed=
'rbxassetid://118037026885077',flagPatternCheckered=
'rbxassetid://125386743240339',flagPatternCheckered2Crossed=
'rbxassetid://115034252105148',flagPatternCheckeredCircle=
'rbxassetid://88125322330487',flagPatternCheckeredCircleFill=
'rbxassetid://80253578332366',flagPatternCheckeredLc=
'rbxassetid://79015272896327',flagSlash='rbxassetid://136165673088536',
flagSlashCircle='rbxassetid://92686158250177',flagSlashCircleFill=
'rbxassetid://111660599139888',flagSlashFill='rbxassetid://71634940997338',
flagSquare='rbxassetid://71479706467165',flagSquareFill=
'rbxassetid://100277208162099',flame='rbxassetid://108768547584054',flameCircle=
'rbxassetid://82747734852018',flameCircleFill='rbxassetid://86456375644145',
flameFill='rbxassetid://119270312720784',flameGaugeOpen=
'rbxassetid://113126271179041',flashlightOffCircle=
'rbxassetid://117830570878966',flashlightOffCircleFill=
'rbxassetid://72961865361048',flashlightOffFill='rbxassetid://101207421230626',
flashlightOnCircle='rbxassetid://79621682641826',flashlightOnCircleFill=
'rbxassetid://122824628666008',flashlightOnFill='rbxassetid://104818867409741',
flashlightSlash='rbxassetid://124642568340306',flashlightSlashCircle=
'rbxassetid://106284752783985',flashlightSlashCircleFill=
'rbxassetid://131469491577650',flask='rbxassetid://71705325441366',flaskFill=
'rbxassetid://73156360900679',fleuron='rbxassetid://84029089647656',fleuronFill=
'rbxassetid://132784812676419',flipphone='rbxassetid://86153595900991',
florinsign='rbxassetid://82815295829174',
florinsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://131747551393628',florinsignBankBuilding=
'rbxassetid://101348563612482',florinsignBankBuildingFill=
'rbxassetid://73257997241079',florinsignCircle='rbxassetid://102666413087615',
florinsignCircleFill='rbxassetid://101645622228381',
florinsignGaugeChartLefthalfRighthalf='rbxassetid://110044104730017',
florinsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://95345432829840',
florinsignRing='rbxassetid://140452194895022',florinsignRingDashed=
'rbxassetid://96409551878599',florinsignSquare='rbxassetid://131511638483506',
florinsignSquareFill='rbxassetid://99961037421189',flowchart=
'rbxassetid://112012575789082',flowchartFill='rbxassetid://85988923904543',
fluidBatteryblock='rbxassetid://87171297845261',fluidBrakesignal=
'rbxassetid://85409681443732',fluidCoolant='rbxassetid://94305313777913',
fluidTransmission='rbxassetid://81520433429253',fn=
'rbxassetid://136973223245238',folder='rbxassetid://125012160621787',
folderBadgeGearshape='rbxassetid://110354717501799',folderBadgeMinus=
'rbxassetid://105424398626891',folderBadgePersonCrop=
'rbxassetid://118262710565929',folderBadgePlus='rbxassetid://86162465085192',
folderBadgeQuestionmark='rbxassetid://96129876038348',folderCircle=
'rbxassetid://136623654746784',folderCircleFill='rbxassetid://71560799678637',
folderFill='rbxassetid://139360049720186',folderFillBadgeGearshape=
'rbxassetid://86874469728544',folderFillBadgeMinus=
'rbxassetid://126706256406221',folderFillBadgePersonCrop=
'rbxassetid://116825460620355',folderFillBadgePlus=
'rbxassetid://117713198610469',folderFillBadgeQuestionmark=
'rbxassetid://101253803162337',forkKnife='rbxassetid://88625690387037',
forkKnifeCircle='rbxassetid://114255039792324',forkKnifeCircleFill=
'rbxassetid://74351929405604',formfittingGamecontroller=
'rbxassetid://91206901253404',formfittingGamecontrollerFill=
'rbxassetid://88145883762633',forward='rbxassetid://113037057903118',
forwardCircle='rbxassetid://115172960663901',forwardCircleFill=
'rbxassetid://77543137210165',forwardEnd='rbxassetid://130719114360778',
forwardEndAlt='rbxassetid://119828878420743',forwardEndAltFill=
'rbxassetid://87004210011550',forwardEndCircle='rbxassetid://127570430828500',
forwardEndCircleFill='rbxassetid://77630986993530',forwardEndFill=
'rbxassetid://135891363464093',forwardFill='rbxassetid://118726763278360',
forwardFrame='rbxassetid://117425644293321',forwardFrameFill=
'rbxassetid://119062379885277',fossilShell='rbxassetid://108141425042235',
fossilShellFill='rbxassetid://92090095699092',francsign=
'rbxassetid://104329955978670',
francsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://123734401541585',francsignBankBuilding=
'rbxassetid://140379990360270',francsignBankBuildingFill=
'rbxassetid://101202870300556',francsignCircle='rbxassetid://92045068970438',
francsignCircleFill='rbxassetid://109010950306083',
francsignGaugeChartLefthalfRighthalf='rbxassetid://111277658129239',
francsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://82217136095508',
francsignRing='rbxassetid://124717081982767',francsignRingDashed=
'rbxassetid://111221536076635',francsignSquare='rbxassetid://117783360698586',
francsignSquareFill='rbxassetid://139671995243527',fryingPan=
'rbxassetid://95665944113167',fryingPanFill='rbxassetid://131190456038889',
fuelFilterWater='rbxassetid://114849224744442',fuelpump=
'rbxassetid://128432265591197',fuelpumpAndFilter='rbxassetid://132403377755564',
fuelpumpArrowtriangleLeft='rbxassetid://77219675885475',
fuelpumpArrowtriangleLeftFill='rbxassetid://105580200622844',
fuelpumpArrowtriangleRight='rbxassetid://78806432937161',
fuelpumpArrowtriangleRightFill='rbxassetid://116584326215382',fuelpumpCircle=
'rbxassetid://92321665086316',fuelpumpCircleFill='rbxassetid://109590002626519',
fuelpumpExclamationmark='rbxassetid://124935631685999',
fuelpumpExclamationmarkFill='rbxassetid://114211970014735',fuelpumpFill=
'rbxassetid://89804646715125',fuelpumpSlash='rbxassetid://112344106152981',
fuelpumpSlashFill='rbxassetid://131380848022445',fuelpumpThermometer=
'rbxassetid://105776255539239',fuelpumpThermometerFill=
'rbxassetid://91014703108179',['function']='rbxassetid://105988244015471',fx=
'rbxassetid://133676038076601',gCircle='rbxassetid://92465681841123',gCircleFill
='rbxassetid://117703861321064',gSquare='rbxassetid://98413842477799',
gSquareFill='rbxassetid://121882609445976',gamecontroller=
'rbxassetid://136899701592916',gamecontrollerCircle=
'rbxassetid://115838851199918',gamecontrollerCircleFill=
'rbxassetid://100513486519514',gamecontrollerFill='rbxassetid://107710782304881'
,gaugeChartLefthalfRighthalf='rbxassetid://88317515489831',
gaugeChartLeftthirdTopthirdRightthird='rbxassetid://117914290141041',gaugeOpen=
'rbxassetid://72661873101783',
gaugeOpenRighthalfDottedWithNeedleAndArrowTriangleheadBackward=
'rbxassetid://106683214692474',gaugeOpenWithLinesNeedle33percent=
'rbxassetid://96930938614147',
gaugeOpenWithLinesNeedle33percentAndArrowTriangleheadFrom0percentTo50percent=
'rbxassetid://72455258039917',gaugeOpenWithLinesNeedle33percentAndArrowtriangle=
'rbxassetid://129905955726763',gaugeOpenWithLinesNeedle67percentAndArrowtriangle
='rbxassetid://104277227320240',
gaugeOpenWithLinesNeedle67percentAndArrowtriangleAndCar=
'rbxassetid://74920052592412',gaugeOpenWithLinesNeedle84percentExclamation=
'rbxassetid://131118944109256',gaugeWithDotsNeedle0percent=
'rbxassetid://71374226674159',gaugeWithDotsNeedle100percent=
'rbxassetid://82175977935882',gaugeWithDotsNeedle33percent=
'rbxassetid://92757773478553',gaugeWithDotsNeedle50percent=
'rbxassetid://115384416941293',gaugeWithDotsNeedle67percent=
'rbxassetid://109864469246268',gaugeWithDotsNeedleBottom0percent=
'rbxassetid://74885486474683',gaugeWithDotsNeedleBottom100percent=
'rbxassetid://72579321556049',gaugeWithDotsNeedleBottom50percent=
'rbxassetid://120735235060336',gaugeWithDotsNeedleBottom50percentBadgeMinus=
'rbxassetid://140660728462393',gaugeWithDotsNeedleBottom50percentBadgePlus=
'rbxassetid://104491325572328',gaugeWithNeedle='rbxassetid://77994983474118',
gaugeWithNeedleFill='rbxassetid://72397110171923',gear=
'rbxassetid://133102912527371',gearBadge='rbxassetid://114821006676114',
gearBadgeCheckmark='rbxassetid://116948953549356',gearBadgeQuestionmark=
'rbxassetid://94190722082023',gearBadgeXmark='rbxassetid://102962629872900',
gearCircle='rbxassetid://80927635234925',gearCircleFill=
'rbxassetid://78683348854232',gearshape='rbxassetid://127735318557062',
gearshape2='rbxassetid://95807134365871',gearshape2Fill=
'rbxassetid://132207224797441',gearshapeArrowTrianglehead2ClockwiseRotate90=
'rbxassetid://130625453122583',gearshapeCircle='rbxassetid://70545341819845',
gearshapeCircleFill='rbxassetid://105088281654478',gearshapeFill=
'rbxassetid://98061574923339',gearshiftLayoutSixspeed=
'rbxassetid://83954102394855',gift='rbxassetid://130378804447034',giftCircle=
'rbxassetid://105693012395359',giftCircleFill='rbxassetid://75831198909976',
giftFill='rbxassetid://122811099954906',giftcard='rbxassetid://74001358275222',
giftcardFill='rbxassetid://80648895512474',globe='rbxassetid://75166161739358',
globeAmericas='rbxassetid://82208390184303',globeAmericasFill=
'rbxassetid://117216039216006',globeAsiaAustralia='rbxassetid://101174379892302'
,globeAsiaAustraliaFill='rbxassetid://125274596435685',globeBadgeChevronBackward
='rbxassetid://118399161412796',globeBadgeClock='rbxassetid://81246082209280',
globeBadgeClockFill='rbxassetid://133084199012794',globeCentralSouthAsia=
'rbxassetid://122671652893265',globeCentralSouthAsiaFill=
'rbxassetid://120361963069758',globeDesk='rbxassetid://74995477837587',
globeDeskFill='rbxassetid://98081463950992',globeEuropeAfrica=
'rbxassetid://136835539161615',globeEuropeAfricaFill=
'rbxassetid://130908776432341',globeFill='rbxassetid://108905553032102',glowplug
='rbxassetid://81022835723835',graduationcap='rbxassetid://125671553630065',
graduationcapCircle='rbxassetid://113915747930128',graduationcapCircleFill=
'rbxassetid://105306913757085',graduationcapFill='rbxassetid://133021220811177',
graph2d='rbxassetid://115562943064650',graph3d='rbxassetid://78081408845927',
greaterthan='rbxassetid://72942886858684',greaterthanCircle=
'rbxassetid://86205987134419',greaterthanCircleFill=
'rbxassetid://86221088035316',greaterthanSquare='rbxassetid://138820278327055',
greaterthanSquareFill='rbxassetid://82992552700740',greaterthanorequalto=
'rbxassetid://84817672830093',greaterthanorequaltoCircle=
'rbxassetid://129245462379395',greaterthanorequaltoCircleFill=
'rbxassetid://71490024938088',greaterthanorequaltoSquare=
'rbxassetid://74647437313735',greaterthanorequaltoSquareFill=
'rbxassetid://116032105238422',greetingcard='rbxassetid://71909891559012',
greetingcardFill='rbxassetid://129481097749734',grid=
'rbxassetid://137977554732401',gridCircle='rbxassetid://110916645524765',
gridCircleFill='rbxassetid://128975539852133',guaranisign=
'rbxassetid://112075506061752',
guaranisignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://126343329265137',guaranisignBankBuilding=
'rbxassetid://83180391553596',guaranisignBankBuildingFill=
'rbxassetid://75636756682974',guaranisignCircle='rbxassetid://85150493060456',
guaranisignCircleFill='rbxassetid://133828485193738',
guaranisignGaugeChartLefthalfRighthalf='rbxassetid://96206193501856',
guaranisignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://94122115224811',
guaranisignRing='rbxassetid://81261354529999',guaranisignRingDashed=
'rbxassetid://134424671572303',guaranisignSquare='rbxassetid://86259179384477',
guaranisignSquareFill='rbxassetid://110801531280759',guidepointHorizontal=
'rbxassetid://84781782029904',guidepointVertical='rbxassetid://75299633437864',
guidepointVerticalArrowtriangleForward='rbxassetid://136880401311404',
guidepointVerticalNumbers='rbxassetid://90754353774856',guitars=
'rbxassetid://89759348254657',guitarsFill='rbxassetid://118628784478150',
gyroscope='rbxassetid://87245230868142',hCircle='rbxassetid://79276843950798',
hCircleFill='rbxassetid://88400318014142',hSquare='rbxassetid://78518090497793',
hSquareFill='rbxassetid://119310296219192',hSquareOnSquare=
'rbxassetid://73872611085563',hSquareOnSquareFill='rbxassetid://87667186323197',
hammer='rbxassetid://112993982210428',hammerCircle=
'rbxassetid://112608453897290',hammerCircleFill='rbxassetid://115343834000229',
hammerFill='rbxassetid://102181818130125',handDraw=
'rbxassetid://117279982831998',handDrawBadgeEllipsis=
'rbxassetid://97969102000092',handDrawBadgeEllipsisFill=
'rbxassetid://139146605060373',handDrawFill='rbxassetid://138962845497785',
handPalmFacing='rbxassetid://78824669302390',handPalmFacingFill=
'rbxassetid://128639333246378',handPinch='rbxassetid://117668308815958',
handPinchFill='rbxassetid://133801146028572',handPointDown=
'rbxassetid://112615598975626',handPointDownFill='rbxassetid://105179986613891',
handPointLeft='rbxassetid://77661745009660',handPointLeftFill=
'rbxassetid://70525211956387',handPointRight='rbxassetid://97538565682591',
handPointRightFill='rbxassetid://121327486358231',handPointUp=
'rbxassetid://117889120409602',handPointUpBraille='rbxassetid://132543668022892'
,handPointUpBrailleBadgeEllipsis='rbxassetid://70655290798237',
handPointUpBrailleBadgeEllipsisFill='rbxassetid://88987354661672',
handPointUpBrailleFill='rbxassetid://138549174364488',handPointUpFill=
'rbxassetid://128174530086050',handPointUpLeft='rbxassetid://75447182366329',
handPointUpLeftAndText='rbxassetid://138503170903583',handPointUpLeftAndTextFill
='rbxassetid://97238879602996',handPointUpLeftFill='rbxassetid://89676540164824'
,handRaised='rbxassetid://84405411427687',handRaisedApp=
'rbxassetid://114135263702771',handRaisedAppFill='rbxassetid://90067463663710',
handRaisedBrakesignal='rbxassetid://137730513400429',handRaisedBrakesignalSlash=
'rbxassetid://100352691199559',handRaisedCircle='rbxassetid://116446437426242',
handRaisedCircleFill='rbxassetid://128584434185523',handRaisedFill=
'rbxassetid://78380006817166',handRaisedFingersSpread=
'rbxassetid://109788802602461',handRaisedFingersSpreadFill=
'rbxassetid://100765574389067',handRaisedPalmFacing=
'rbxassetid://97733489796350',handRaisedPalmFacingFill=
'rbxassetid://135020525701876',handRaisedSlash='rbxassetid://102308446798846',
handRaisedSlashFill='rbxassetid://103883906624498',handRaisedSquare=
'rbxassetid://139713537529028',handRaisedSquareFill=
'rbxassetid://132631307297758',handRaisedSquareOnSquare=
'rbxassetid://92160946199919',handRaisedSquareOnSquareFill=
'rbxassetid://107064045091001',handRays='rbxassetid://113827578510200',
handRaysFill='rbxassetid://81107317241495',handTap=
'rbxassetid://121078591974451',handTapFill='rbxassetid://107040362271120',
handThumbsdown='rbxassetid://86244158573902',handThumbsdownCircle=
'rbxassetid://131507665718313',handThumbsdownCircleFill=
'rbxassetid://72570466776202',handThumbsdownFill='rbxassetid://119254958080448',
handThumbsdownFilledHandThumbsup='rbxassetid://129312899514257',
handThumbsdownHandThumbsup='rbxassetid://137009505636508',
handThumbsdownHandThumbsupFill='rbxassetid://105367500517028',
handThumbsdownHandThumbsupFilled='rbxassetid://107178383384090',
handThumbsdownSlash='rbxassetid://79807256603775',handThumbsdownSlashFill=
'rbxassetid://74459649358982',handThumbsup='rbxassetid://128825696312922',
handThumbsupCircle='rbxassetid://103851740662333',handThumbsupCircleFill=
'rbxassetid://76110205867291',handThumbsupFill='rbxassetid://99068764072945',
handThumbsupSlash='rbxassetid://127685946159633',handThumbsupSlashFill=
'rbxassetid://125613315163126',handWave='rbxassetid://99003092549916',
handWaveFill='rbxassetid://121274581284216',handbag=
'rbxassetid://119008806614003',handbagCircle='rbxassetid://121699579950837',
handbagCircleFill='rbxassetid://119779307441201',handbagFill=
'rbxassetid://132621634669616',handbagSensorTagRadiowavesLeftAndRight=
'rbxassetid://120465117885302',handbagSensorTagRadiowavesLeftAndRightFill=
'rbxassetid://137202755346414',handsAndSparkles='rbxassetid://117743916588668',
handsAndSparklesFill='rbxassetid://79507225656287',handsClap=
'rbxassetid://132285028680230',handsClapFill='rbxassetid://109479694040359',
hanger='rbxassetid://110883707987214',hare='rbxassetid://117125651358452',
hareCircle='rbxassetid://81410012263740',hareCircleFill=
'rbxassetid://125075745793371',hareFill='rbxassetid://98813388968086',hatCap=
'rbxassetid://128042779395199',hatCapFill='rbxassetid://102509811181096',
hatWidebrim='rbxassetid://124186898685706',hatWidebrimFill=
'rbxassetid://86146755083367',hazardsign='rbxassetid://77958913474310',
hazardsignFill='rbxassetid://76749713980748',headProfileArrowForwardAndVisionPro
='rbxassetid://70678052534847',headlightDaytime='rbxassetid://84175387087613',
headlightDaytimeFill='rbxassetid://111429276707908',headlightFog=
'rbxassetid://109963635819226',headlightFogFill='rbxassetid://112552940723745',
headlightHighBeam='rbxassetid://74121554429267',headlightHighBeamFill=
'rbxassetid://137245916188907',headlightLowBeam='rbxassetid://125392142355830',
headlightLowBeamFill='rbxassetid://81479147676998',headphones=
'rbxassetid://132794493030809',headphonesCircle='rbxassetid://72972156489516',
headphonesCircleFill='rbxassetid://105101131622323',headphonesDots=
'rbxassetid://99563475077840',headphonesOverEar='rbxassetid://94686833776442',
headphonesSensorTagRadiowavesLeftAndRight='rbxassetid://90239603333031',
headphonesSensorTagRadiowavesLeftAndRightFill='rbxassetid://127570957315647',
headphonesSlash='rbxassetid://111042856026852',headset=
'rbxassetid://130413167339658',headsetCircle='rbxassetid://102874182756345',
headsetCircleFill='rbxassetid://99680766544161',hearingdeviceAndSignalMeter=
'rbxassetid://122423830802161',hearingdeviceAndSignalMeterFill=
'rbxassetid://101534259662449',hearingdeviceEar='rbxassetid://116592072523482',
hearingdeviceEarFill='rbxassetid://79485233563481',heart=
'rbxassetid://107768052948480',heartBadgeBolt='rbxassetid://108146593346669',
heartBadgeBoltFill='rbxassetid://89201775898085',heartBadgeBoltSlash=
'rbxassetid://101803582419656',heartBadgeBoltSlashFill=
'rbxassetid://115081294249357',heartCircle='rbxassetid://74612932649320',
heartCircleFill='rbxassetid://112366120879148',heartFill=
'rbxassetid://133334197582974',heartGaugeOpen='rbxassetid://83392107700158',
heartRectangle='rbxassetid://97775143423887',heartRectangleFill=
'rbxassetid://81040147605111',heartSlash='rbxassetid://102340079577590',
heartSlashCircle='rbxassetid://105081950550053',heartSlashCircleFill=
'rbxassetid://117503908060806',heartSlashFill='rbxassetid://98288490017510',
heartSquare='rbxassetid://112292843005652',heartSquareFill=
'rbxassetid://113665033930324',heartTextClipboard='rbxassetid://135119715100910'
,heartTextClipboardFill='rbxassetid://97188049534337',heartTextSquare=
'rbxassetid://74020211110629',heartTextSquareFill='rbxassetid://96589545065469',
heatElementWindshield='rbxassetid://85064985076162',heatWaves=
'rbxassetid://117183214242618',heatWavesAndFan='rbxassetid://131275641266480',
heatWavesCircle='rbxassetid://107780936807304',heatWavesCircleFill=
'rbxassetid://124151920948426',heatWavesGaugeOpen='rbxassetid://109476160740075'
,heaterVertical='rbxassetid://72918931799735',heaterVerticalFill=
'rbxassetid://92635624311644',helm='rbxassetid://128890437419395',helmet=
'rbxassetid://114891866790157',helmetFill='rbxassetid://119174880478810',hexagon
='rbxassetid://121821922240266',hexagonBottomhalfFilled=
'rbxassetid://111107059226028',hexagonFill='rbxassetid://82240827497051',
hexagonLefthalfFilled='rbxassetid://101561513084357',hexagonRighthalfFilled=
'rbxassetid://107562615063917',hexagonTophalfFilled=
'rbxassetid://132335379358202',hifireceiver='rbxassetid://135361029083378',
hifireceiverFill='rbxassetid://99759386860407',hifispeaker=
'rbxassetid://99164524327344',hifispeaker2='rbxassetid://86111767037300',
hifispeaker2BadgeMinus='rbxassetid://118971920951758',hifispeaker2BadgeMinusFill
='rbxassetid://101665851094245',hifispeaker2BadgePlus=
'rbxassetid://115961834970221',hifispeaker2BadgePlusFill=
'rbxassetid://72006888131536',hifispeaker2Fill='rbxassetid://88815689838039',
hifispeakerAndAppletv='rbxassetid://127147046090615',hifispeakerAndAppletvFill=
'rbxassetid://83573337866673',hifispeakerAndHomepod=
'rbxassetid://82595174597082',hifispeakerAndHomepodBadgeMinus=
'rbxassetid://112609157830200',hifispeakerAndHomepodBadgeMinusFill=
'rbxassetid://74023887981775',hifispeakerAndHomepodBadgePlus=
'rbxassetid://85291697963379',hifispeakerAndHomepodBadgePlusFill=
'rbxassetid://123316634293817',hifispeakerAndHomepodFill=
'rbxassetid://73377066571876',hifispeakerAndHomepodMini=
'rbxassetid://70934710071244',hifispeakerAndHomepodMiniBadgeMinus=
'rbxassetid://78650669958266',hifispeakerAndHomepodMiniBadgeMinusFill=
'rbxassetid://130888989200488',hifispeakerAndHomepodMiniBadgePlus=
'rbxassetid://101156627050743',hifispeakerAndHomepodMiniBadgePlusFill=
'rbxassetid://72856342595422',hifispeakerAndHomepodMiniFill=
'rbxassetid://124757037235263',hifispeakerArrowForward=
'rbxassetid://106004965331315',hifispeakerArrowForwardFill=
'rbxassetid://109292392722010',hifispeakerBadgeMinus=
'rbxassetid://113543299876891',hifispeakerBadgeMinusFill=
'rbxassetid://106840703331361',hifispeakerBadgePlus=
'rbxassetid://86077612672916',hifispeakerBadgePlusFill=
'rbxassetid://79039318209871',hifispeakerFill='rbxassetid://77801175030655',
highlighter='rbxassetid://77046693747579',highlighterBadgeEllipsis=
'rbxassetid://90559499376399',hockeyPuck='rbxassetid://82861679405783',
hockeyPuckCircle='rbxassetid://74508151585209',hockeyPuckCircleFill=
'rbxassetid://83552419639351',hockeyPuckFill='rbxassetid://112221361054966',
holdBrakesignal='rbxassetid://93719484889123',homepod=
'rbxassetid://138665920971606',homepod2='rbxassetid://124703967838105',
homepod2BadgeMinus='rbxassetid://72010862188560',homepod2BadgeMinusFill=
'rbxassetid://122422111268643',homepod2BadgePlus='rbxassetid://95527221485415',
homepod2BadgePlusFill='rbxassetid://124657181184492',homepod2Fill=
'rbxassetid://71022507008871',homepodAndAppletv='rbxassetid://137717079586958',
homepodAndAppletvFill='rbxassetid://109445378694806',homepodAndHomepodMini=
'rbxassetid://121344187904185',homepodAndHomepodMiniBadgeMinus=
'rbxassetid://111143025398497',homepodAndHomepodMiniBadgeMinusFill=
'rbxassetid://136855742899911',homepodAndHomepodMiniBadgePlus=
'rbxassetid://129503453741868',homepodAndHomepodMiniBadgePlusFill=
'rbxassetid://73815090550857',homepodAndHomepodMiniFill=
'rbxassetid://82957016359447',homepodArrowForward='rbxassetid://112827593003603'
,homepodArrowForwardFill='rbxassetid://111457680101526',homepodBadgeCheckmark=
'rbxassetid://82279608071963',homepodBadgeCheckmarkFill=
'rbxassetid://119126537015840',homepodBadgeMinus='rbxassetid://111844922298587',
homepodBadgeMinusFill='rbxassetid://114830828502660',homepodBadgePlus=
'rbxassetid://106645926660190',homepodBadgePlusFill=
'rbxassetid://89951217734368',homepodFill='rbxassetid://126573700088988',
homepodMini='rbxassetid://119380942973091',homepodMini2=
'rbxassetid://119573077798052',homepodMini2BadgeMinus=
'rbxassetid://75537675870052',homepodMini2BadgeMinusFill=
'rbxassetid://89666757230874',homepodMini2BadgePlus=
'rbxassetid://131253222073711',homepodMini2BadgePlusFill=
'rbxassetid://122139521655674',homepodMini2Fill='rbxassetid://129534319223398',
homepodMiniAndAppletv='rbxassetid://126403464830823',homepodMiniAndAppletvFill=
'rbxassetid://102930412180504',homepodMiniArrowForward=
'rbxassetid://103858774531499',homepodMiniArrowForwardFill=
'rbxassetid://88548291845376',homepodMiniBadgeCheckmark=
'rbxassetid://95602217269613',homepodMiniBadgeCheckmarkFill=
'rbxassetid://138452597685198',homepodMiniBadgeMinus=
'rbxassetid://119379139369139',homepodMiniBadgeMinusFill=
'rbxassetid://126293519479293',homepodMiniBadgePlus=
'rbxassetid://118379467986303',homepodMiniBadgePlusFill=
'rbxassetid://111517543574290',homepodMiniFill='rbxassetid://115748763010662',
horn='rbxassetid://133092229616767',hornBlast='rbxassetid://114595846337741',
hornBlastFill='rbxassetid://101724439604991',hornFill=
'rbxassetid://135647807274226',hourglass='rbxassetid://85321944407184',
hourglassBadgeEye='rbxassetid://135319595841957',hourglassBadgeLock=
'rbxassetid://76338330289232',hourglassBadgePlus='rbxassetid://114268852033821',
hourglassBottomhalfFilled='rbxassetid://113354322030926',hourglassCircle=
'rbxassetid://110733468934387',hourglassCircleFill=
'rbxassetid://125048992318731',hourglassTophalfFilled=
'rbxassetid://84671059736173',house='rbxassetid://137977066267668',houseAndFlag=
'rbxassetid://86134823093935',houseAndFlagCircle='rbxassetid://127330265020154',
houseAndFlagCircleFill='rbxassetid://70711300093336',houseAndFlagFill=
'rbxassetid://109752212574467',houseBadgeExclamationmark=
'rbxassetid://76429262032538',houseBadgeExclamationmarkFill=
'rbxassetid://87392853954669',houseBadgeWifi='rbxassetid://135608851537692',
houseBadgeWifiFill='rbxassetid://103445459783943',houseCircle=
'rbxassetid://138648903313463',houseCircleFill='rbxassetid://108559873908847',
houseFill='rbxassetid://139946019827392',houseLodge=
'rbxassetid://85704833980676',houseLodgeCircle='rbxassetid://127650865114252',
houseLodgeCircleFill='rbxassetid://71323700043692',houseLodgeFill=
'rbxassetid://127089968967039',houseSlash='rbxassetid://81400788586332',
houseSlashFill='rbxassetid://137443750353131',hryvniasign=
'rbxassetid://103668150355749',
hryvniasignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://91688749623067',hryvniasignBankBuilding=
'rbxassetid://129621086591675',hryvniasignBankBuildingFill=
'rbxassetid://104628622071039',hryvniasignCircle='rbxassetid://94474243422007',
hryvniasignCircleFill='rbxassetid://101794866939417',
hryvniasignGaugeChartLefthalfRighthalf='rbxassetid://106063402550840',
hryvniasignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://128998826362994',
hryvniasignRing='rbxassetid://118368396656485',hryvniasignRingDashed=
'rbxassetid://88816425414859',hryvniasignSquare='rbxassetid://75385636486518',
hryvniasignSquareFill='rbxassetid://89586571568331',humidifier=
'rbxassetid://77734577476092',humidifierAndDroplets=
'rbxassetid://109490683520378',humidifierAndDropletsFill=
'rbxassetid://81835383574136',humidifierAndEllipsis=
'rbxassetid://119958476085943',humidifierAndEllipsisFill=
'rbxassetid://107200405950324',humidifierFill='rbxassetid://127532491737560',
humidity='rbxassetid://94944682462623',humidityFill=
'rbxassetid://116083322385268',hurricane='rbxassetid://95533741958668',
hurricaneCircle='rbxassetid://90440100760735',hurricaneCircleFill=
'rbxassetid://130652138255798',hydrogen='rbxassetid://92886127488787',
hydrogenCircle='rbxassetid://86547013940983',hydrogenCircleFill=
'rbxassetid://89516381077394',hydrogenSquare='rbxassetid://139351374466565',
hydrogenSquareFill='rbxassetid://137173913274988',iCircle=
'rbxassetid://89113344291580',iCircleFill='rbxassetid://104332397605196',iSquare
='rbxassetid://96564441985200',iSquareFill='rbxassetid://113037407421563',icloud
='rbxassetid://110727461515621',icloudAndArrowDown=
'rbxassetid://133728071871190',icloudAndArrowDownFill=
'rbxassetid://91580842064758',icloudAndArrowUp='rbxassetid://82876886918286',
icloudAndArrowUpFill='rbxassetid://80667605488140',icloudCircle=
'rbxassetid://130045045841352',icloudCircleFill='rbxassetid://139289409047379',
icloudDashed='rbxassetid://111793754917716',icloudFill=
'rbxassetid://140102319448039',icloudSlash='rbxassetid://77090637996631',
icloudSlashFill='rbxassetid://117065145373314',icloudSquare=
'rbxassetid://102626362675694',icloudSquareFill='rbxassetid://97104665653244',
increaseIndent='rbxassetid://88800434030947',increaseQuotelevel=
'rbxassetid://104026428447630',indianrupeesign='rbxassetid://111754186050334',
indianrupeesignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://112994062871958',indianrupeesignBankBuilding=
'rbxassetid://119082346279444',indianrupeesignBankBuildingFill=
'rbxassetid://92479240380407',indianrupeesignCircle=
'rbxassetid://123695503681843',indianrupeesignCircleFill=
'rbxassetid://129318061897341',indianrupeesignGaugeChartLefthalfRighthalf=
'rbxassetid://78225158661344',
indianrupeesignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://82863857678210',indianrupeesignRing='rbxassetid://75461897769861',
indianrupeesignRingDashed='rbxassetid://84664976795938',indianrupeesignSquare=
'rbxassetid://122397780894486',indianrupeesignSquareFill=
'rbxassetid://105131855370809',infinity='rbxassetid://71263460362433',
infinityCircle='rbxassetid://71003157985047',infinityCircleFill=
'rbxassetid://86156332621236',info='rbxassetid://119116685807529',infoBubble=
'rbxassetid://137273126608579',infoBubbleFill='rbxassetid://124693206931792',
infoCircle='rbxassetid://140318155547831',infoCircleFill=
'rbxassetid://120424810493200',infoCircleTextPage='rbxassetid://125356901438011'
,infoCircleTextPageFill='rbxassetid://80370826247197',infoSquare=
'rbxassetid://110012911332380',infoSquareFill='rbxassetid://95776862176830',
infoTriangle='rbxassetid://94781493039380',infoTriangleFill=
'rbxassetid://95650689777625',infoWindshield='rbxassetid://128644339648564',
inhaler='rbxassetid://121743497043663',inhalerFill='rbxassetid://71451949590628'
,insetFilledApplewatchCase='rbxassetid://120279724059828',
insetFilledBottomhalfRectangle='rbxassetid://136597041452039',
insetFilledBottomhalfRectanglePortrait='rbxassetid://100868664232614',
insetFilledBottomhalfTophalfRectangle='rbxassetid://127692599846777',
insetFilledBottomleadingBottomtrailingRectangle='rbxassetid://84327980842976',
insetFilledBottomleadingRectangle='rbxassetid://101305622798572',
insetFilledBottomleadingRectanglePortrait='rbxassetid://139106808860498',
insetFilledBottomleftBottomrightRectangle='rbxassetid://135473749561029',
insetFilledBottomleftRectangle='rbxassetid://96902285478363',
insetFilledBottomleftRectanglePortrait='rbxassetid://128299495559712',
insetFilledBottomrightRectangle='rbxassetid://120529833708590',
insetFilledBottomrightRectanglePortrait='rbxassetid://126122940689687',
insetFilledBottomthirdRectangle='rbxassetid://92508256484902',
insetFilledBottomthirdRectanglePortrait='rbxassetid://132794319919125',
insetFilledBottomthirdSquare='rbxassetid://76623279068770',
insetFilledBottomtrailingRectangle='rbxassetid://121412469782708',
insetFilledBottomtrailingRectanglePortrait='rbxassetid://93668101678869',
insetFilledCapsule='rbxassetid://90445157526338',insetFilledCapsulePortrait=
'rbxassetid://108299551226678',insetFilledCenterRectangle=
'rbxassetid://98977891812691',insetFilledCenterRectangleBadgePlus=
'rbxassetid://104683887573848',insetFilledCenterRectanglePortrait=
'rbxassetid://73922453045894',insetFilledCircle='rbxassetid://75917977120341',
insetFilledCircleDashed='rbxassetid://116630264943051',insetFilledCircleSlash=
'rbxassetid://121268175510312',insetFilledDiamond='rbxassetid://126741449338194'
,insetFilledLeadinghalfArrowLeadingRectangle='rbxassetid://78017625118769',
insetFilledLeadinghalfRectangle='rbxassetid://130706184301016',
insetFilledLeadinghalfRectanglePortrait='rbxassetid://85919286811701',
insetFilledLeadinghalfToptrailingBottomtrailingRectangle=
'rbxassetid://70494881048997',insetFilledLeadinghalfTrailinghalfRectangle=
'rbxassetid://134274869575399',insetFilledLeadingthirdRectangle=
'rbxassetid://136915676163117',insetFilledLeadingthirdRectanglePortrait=
'rbxassetid://113702527307183',insetFilledLeadingthirdSquare=
'rbxassetid://109950316628586',insetFilledLefthalfArrowLeftRectangle=
'rbxassetid://134984195372501',insetFilledLefthalfRectangle=
'rbxassetid://72023436186359',insetFilledLefthalfRectanglePortrait=
'rbxassetid://120313318229969',insetFilledLefthalfRighthalfRectangle=
'rbxassetid://102132835584174',insetFilledLefthalfToprightBottomrightRectangle=
'rbxassetid://111841202861656',
insetFilledLeftthirdMiddlethirdRightthirdRectangle='rbxassetid://77699442899450'
,insetFilledLeftthirdRectangle='rbxassetid://112754738404469',
insetFilledLeftthirdRectanglePortrait='rbxassetid://131316644740016',
insetFilledLeftthirdSquare='rbxassetid://122568783815641',insetFilledOval=
'rbxassetid://111278423834459',insetFilledOvalPortrait=
'rbxassetid://125501917035259',insetFilledPano='rbxassetid://80590947649666',
insetFilledRectangle='rbxassetid://138708382163165',
insetFilledRectangleAndPersonFilled='rbxassetid://87154458723474',
insetFilledRectangleAndPersonFilledCircle='rbxassetid://95193435746744',
insetFilledRectangleAndPersonFilledCircleFill='rbxassetid://71284408528556',
insetFilledRectangleAndPointerArrow='rbxassetid://71367104401668',
insetFilledRectangleBadgeRecord='rbxassetid://105070640753020',
insetFilledRectangleOnRectangle='rbxassetid://120205174258551',
insetFilledRectanglePortrait='rbxassetid://100405460391582',
insetFilledRighthalfArrowRightRectangle='rbxassetid://136171522595126',
insetFilledRighthalfLefthalfRectangle='rbxassetid://131735122239469',
insetFilledRighthalfRectangle='rbxassetid://129492638501890',
insetFilledRighthalfRectanglePortrait='rbxassetid://125346899504670',
insetFilledRightthirdRectangle='rbxassetid://70604242598186',
insetFilledRightthirdRectanglePortrait='rbxassetid://105069897135082',
insetFilledRightthirdSquare='rbxassetid://104572444958233',insetFilledSquare=
'rbxassetid://133012340169358',insetFilledSquareDashed=
'rbxassetid://83067474683427',insetFilledTophalfBottomhalfRectangle=
'rbxassetid://105407482136406',insetFilledTophalfBottomleftBottomrightRectangle=
'rbxassetid://126213084936540',insetFilledTophalfRectangle=
'rbxassetid://102954017318491',insetFilledTophalfRectanglePortrait=
'rbxassetid://96770534088202',
insetFilledTopleadingBottomleadingTrailinghalfRectangle=
'rbxassetid://133635573770248',insetFilledTopleadingRectangle=
'rbxassetid://82767537329467',insetFilledTopleadingRectanglePortrait=
'rbxassetid://103128241995328',insetFilledTopleftBottomleftRighthalfRectangle=
'rbxassetid://136216039981584',insetFilledTopleftRectangle=
'rbxassetid://126843838930696',insetFilledTopleftRectanglePortrait=
'rbxassetid://96032033362183',insetFilledTopleftToprightBottomhalfRectangle=
'rbxassetid://131903028482382',
insetFilledTopleftToprightBottomleftBottomrightRectangle=
'rbxassetid://108794580005907',insetFilledToprightRectangle=
'rbxassetid://128249878170636',insetFilledToprightRectanglePortrait=
'rbxassetid://81500237959732',insetFilledTopthirdMiddlethirdBottomthirdRectangle
='rbxassetid://125282916436565',insetFilledTopthirdRectangle=
'rbxassetid://113341401260201',insetFilledTopthirdRectanglePortrait=
'rbxassetid://120512386877930',insetFilledTopthirdSquare=
'rbxassetid://119824385876092',insetFilledToptrailingRectangle=
'rbxassetid://129029043300013',insetFilledToptrailingRectanglePortrait=
'rbxassetid://100995703293630',insetFilledTrailinghalfArrowTrailingRectangle=
'rbxassetid://84836774081264',insetFilledTrailinghalfLeadinghalfRectangle=
'rbxassetid://103401929210623',insetFilledTrailinghalfRectangle=
'rbxassetid://133451001758776',insetFilledTrailinghalfRectanglePortrait=
'rbxassetid://112562041419219',insetFilledTrailingthirdRectangle=
'rbxassetid://118636064884027',insetFilledTrailingthirdRectanglePortrait=
'rbxassetid://75897427033432',insetFilledTrailingthirdSquare=
'rbxassetid://114005042149867',insetFilledTriangle=
'rbxassetid://121531632404240',insetFilledTv='rbxassetid://109545088046904',
internaldrive='rbxassetid://102251712322050',internaldriveFill=
'rbxassetid://75514367271798',ipad='rbxassetid://131230554306229',
ipadAndArrowForward='rbxassetid://110049781892554',ipadBadgeCheckmark=
'rbxassetid://123793516179129',ipadBadgeExclamationmark=
'rbxassetid://113541137806339',ipadBadgeLocation='rbxassetid://117276337518182',
ipadBadgePlay='rbxassetid://135586545630005',ipadCase=
'rbxassetid://72648998001913',ipadCaseAndIphoneCase=
'rbxassetid://105917542288684',ipadGen1='rbxassetid://123061750908863',
ipadGen1BadgeExclamationmark='rbxassetid://97502161805065',ipadGen1BadgeLocation
='rbxassetid://90300741766128',ipadGen1BadgePlay='rbxassetid://135252945335606',
ipadGen1CropHomebuttonCircle='rbxassetid://123435089120942',ipadGen1Landscape=
'rbxassetid://81891741408956',ipadGen1LandscapeBadgeExclamationmark=
'rbxassetid://107044013715078',ipadGen1LandscapeBadgeLocation=
'rbxassetid://124387888974099',ipadGen1LandscapeBadgePlay=
'rbxassetid://81439451813082',ipadGen1LandscapeSlash=
'rbxassetid://115395749352607',ipadGen1Sizes='rbxassetid://118294310937760',
ipadGen1Slash='rbxassetid://137094723034266',ipadGen2=
'rbxassetid://72845801035243',ipadGen2BadgeExclamationmark=
'rbxassetid://86689553406739',ipadGen2BadgeLocation=
'rbxassetid://123318608980440',ipadGen2BadgePlay='rbxassetid://120431580583179',
ipadGen2Landscape='rbxassetid://73336322338582',
ipadGen2LandscapeBadgeExclamationmark='rbxassetid://74543577579883',
ipadGen2LandscapeBadgeLocation='rbxassetid://72978217701125',
ipadGen2LandscapeBadgePlay='rbxassetid://88880081274171',ipadGen2LandscapeSlash=
'rbxassetid://93298411493155',ipadGen2Sizes='rbxassetid://92860208821978',
ipadGen2Slash='rbxassetid://97413632843279',ipadLandscape=
'rbxassetid://98570913676933',ipadLandscapeAndApplewatch=
'rbxassetid://78572604978981',ipadLandscapeAndIphone=
'rbxassetid://103405408625627',ipadLandscapeAndIphoneSlash=
'rbxassetid://83949384569338',ipadLandscapeAndIpod=
'rbxassetid://126361538286391',ipadLandscapeBadgeExclamationmark=
'rbxassetid://79735738496284',ipadLandscapeBadgeLocation=
'rbxassetid://119487770282833',ipadLandscapeBadgePlay=
'rbxassetid://131593550438106',ipadRearCamera='rbxassetid://100950321161338',
ipadSizes='rbxassetid://117365106864126',iphone='rbxassetid://96785236033941',
iphoneAndArrowForwardInward='rbxassetid://127905379728905',
iphoneAndArrowForwardOutward='rbxassetid://80118778349170',
iphoneAndArrowLeftAndArrowRightInward='rbxassetid://117948708918605',
iphoneAndArrowRightInward='rbxassetid://79888523696187',
iphoneAndArrowRightOutward='rbxassetid://122240049510090',iphoneAndIpod=
'rbxassetid://97511296416293',iphoneAndVisionPro='rbxassetid://120484375912051',
iphoneAppSwitcher='rbxassetid://133135376021847',iphoneBadgeCheckmark=
'rbxassetid://102860706153917',iphoneBadgeExclamationmark=
'rbxassetid://71713794425391',iphoneBadgeLocation='rbxassetid://122605433839128'
,iphoneBadgePlay='rbxassetid://99553977604210',iphoneCase=
'rbxassetid://100408903353145',iphoneCircle='rbxassetid://136014152812869',
iphoneCircleFill='rbxassetid://117758615235459',iphoneCropCircle=
'rbxassetid://71562894009267',iphoneDockMotorizedViewfinder=
'rbxassetid://132637320368921',iphoneGen1='rbxassetid://94152158848001',
iphoneGen1AndArrowLeft='rbxassetid://127049565346505',
iphoneGen1BadgeExclamationmark='rbxassetid://77237650629580',
iphoneGen1BadgeLocation='rbxassetid://104241024785309',iphoneGen1BadgePlay=
'rbxassetid://92461645076483',iphoneGen1Circle='rbxassetid://116798852794419',
iphoneGen1CircleFill='rbxassetid://94921719612712',iphoneGen1CropCircle=
'rbxassetid://105220191366334',iphoneGen1CropHomebuttonCircle=
'rbxassetid://120481565169469',iphoneGen1Landscape=
'rbxassetid://137867981805693',iphoneGen1LandscapeSlash=
'rbxassetid://128717452111489',iphoneGen1Motion='rbxassetid://122054190796509',
iphoneGen1RadiowavesLeftAndRight='rbxassetid://133529445742502',
iphoneGen1RadiowavesLeftAndRightCircle='rbxassetid://125660794021542',
iphoneGen1RadiowavesLeftAndRightCircleFill='rbxassetid://106520977934691',
iphoneGen1Sizes='rbxassetid://133043833497584',iphoneGen1Slash=
'rbxassetid://132512376385662',iphoneGen1SlashCircle=
'rbxassetid://131363565228610',iphoneGen1SlashCircleFill=
'rbxassetid://139459042705882',iphoneGen2='rbxassetid://126158544332994',
iphoneGen2AndArrowLeftAndArrowRightInward='rbxassetid://116971900100346',
iphoneGen2BadgeExclamationmark='rbxassetid://124222723580362',
iphoneGen2BadgeLocation='rbxassetid://89458034440222',iphoneGen2BadgePlay=
'rbxassetid://83586848263184',iphoneGen2Circle='rbxassetid://84600552457895',
iphoneGen2CircleFill='rbxassetid://102360021492589',iphoneGen2CropCircle=
'rbxassetid://86170718962353',iphoneGen2Landscape='rbxassetid://90012948331103',
iphoneGen2LandscapeSlash='rbxassetid://107053953408192',iphoneGen2Motion=
'rbxassetid://75209858125378',iphoneGen2RadiowavesLeftAndRight=
'rbxassetid://137843293377967',iphoneGen2RadiowavesLeftAndRightCircle=
'rbxassetid://78517623289183',iphoneGen2RadiowavesLeftAndRightCircleFill=
'rbxassetid://131656745166889',iphoneGen2Sizes='rbxassetid://81272476589028',
iphoneGen2Slash='rbxassetid://76336416899694',iphoneGen2SlashCircle=
'rbxassetid://133859389260522',iphoneGen2SlashCircleFill=
'rbxassetid://87199768439188',iphoneGen3='rbxassetid://92492572556324',
iphoneGen3AndArrowLeftAndArrowRightInward='rbxassetid://118657589793721',
iphoneGen3BadgeExclamationmark='rbxassetid://113121813406073',
iphoneGen3BadgeLocation='rbxassetid://117982542340771',iphoneGen3BadgePlay=
'rbxassetid://125330422338100',iphoneGen3Circle='rbxassetid://86912097932476',
iphoneGen3CircleFill='rbxassetid://94525449390144',iphoneGen3CropCircle=
'rbxassetid://94048325413237',iphoneGen3Landscape='rbxassetid://114233975397990'
,iphoneGen3LandscapeSlash='rbxassetid://132992124593122',iphoneGen3Motion=
'rbxassetid://98169599088581',iphoneGen3RadiowavesLeftAndRight=
'rbxassetid://72200807533817',iphoneGen3RadiowavesLeftAndRightCircle=
'rbxassetid://106374321761914',iphoneGen3RadiowavesLeftAndRightCircleFill=
'rbxassetid://72465338711976',iphoneGen3Sizes='rbxassetid://76366535677582',
iphoneGen3Slash='rbxassetid://90077097271339',iphoneGen3SlashCircle=
'rbxassetid://111474089697962',iphoneGen3SlashCircleFill=
'rbxassetid://111157278153150',iphoneLandscape='rbxassetid://127446547566888',
iphoneMotion='rbxassetid://130536425029393',iphonePatternDiagonalline=
'rbxassetid://135162003513277',
iphonePatternDiagonallineOnRectanglePortraitDashed=
'rbxassetid://112745590711907',iphoneRadiowavesLeftAndRight=
'rbxassetid://100186481961591',iphoneRadiowavesLeftAndRightCircle=
'rbxassetid://124241232816642',iphoneRadiowavesLeftAndRightCircleFill=
'rbxassetid://120377260746135',iphoneRearCamera='rbxassetid://120522581577378',
iphoneSizes='rbxassetid://135407341947073',iphoneSlash=
'rbxassetid://90628537365176',iphoneSlashCircle='rbxassetid://122677491004031',
iphoneSlashCircleFill='rbxassetid://115785875771965',iphoneSmartbatterycaseGen1=
'rbxassetid://134849352121716',iphoneSmartbatterycaseGen2=
'rbxassetid://85196761349659',ipod='rbxassetid://80468906468753',
ipodAndApplewatch='rbxassetid://93719301646294',ipodAndVisionPro=
'rbxassetid://83017359796219',ipodShuffleGen1='rbxassetid://136172132310552',
ipodShuffleGen2='rbxassetid://76170036384439',ipodShuffleGen3=
'rbxassetid://110263498432868',ipodShuffleGen4='rbxassetid://131032367315049',
ipodTouch='rbxassetid://105267613849911',ipodTouchLandscape=
'rbxassetid://116094116999635',ipodTouchSlash='rbxassetid://81927156094607',
italic='rbxassetid://114841606569634',ivfluidBag='rbxassetid://85925137715594',
ivfluidBagFill='rbxassetid://112534881575448',jCircle=
'rbxassetid://113787719639007',jCircleFill='rbxassetid://136066715693266',
jSquare='rbxassetid://132663369942785',jSquareFill=
'rbxassetid://110186942350601',jSquareOnSquare='rbxassetid://70770700564140',
jSquareOnSquareFill='rbxassetid://86732752263868',jacket=
'rbxassetid://110977300370127',jacketCircle='rbxassetid://73905147156647',
jacketCircleFill='rbxassetid://87569696632536',jacketFill=
'rbxassetid://129429549539056',jacketSensorTagRadiowavesLeftAndRight=
'rbxassetid://81170082341074',jacketSensorTagRadiowavesLeftAndRightFill=
'rbxassetid://86875701016809',k='rbxassetid://131453804995230',kCircle=
'rbxassetid://108260281955032',kCircleFill='rbxassetid://127917254878881',
kSquare='rbxassetid://76333957199097',kSquareFill='rbxassetid://109715448814787'
,kashidaArabic='rbxassetid://113587154651306',key='rbxassetid://133434192543807'
,key2OnRing='rbxassetid://76703793889414',key2OnRingFill=
'rbxassetid://76588755997300',keyCarRadiowavesForward=
'rbxassetid://112640775536914',keyCarRadiowavesForwardFill=
'rbxassetid://113133901858914',keyCarSide='rbxassetid://130777080754266',
keyCarSideFill='rbxassetid://97814070412964',keyCard=
'rbxassetid://115187278538124',keyCardFill='rbxassetid://139348357957386',
keyCircle='rbxassetid://108973244339496',keyCircleFill=
'rbxassetid://110326981381894',keyConvertibleSide='rbxassetid://89421482992474',
keyConvertibleSideFill='rbxassetid://72129430413908',keyFill=
'rbxassetid://100941145516940',keyHorizontal='rbxassetid://136772885372533',
keyHorizontalFill='rbxassetid://120752932235278',keyIcloud=
'rbxassetid://139241478885890',keyIcloudFill='rbxassetid://72564816797669',
keyRadiowavesForward='rbxassetid://120443557468351',keyRadiowavesForwardFill=
'rbxassetid://73268293809232',keyRadiowavesForwardSlash=
'rbxassetid://91223085154439',keyRadiowavesForwardSlashFill=
'rbxassetid://131793789575248',keySensorTagRadiowavesLeftAndRight=
'rbxassetid://96659898144332',keySensorTagRadiowavesLeftAndRightFill=
'rbxassetid://98758622563103',keyShield='rbxassetid://104889894182978',
keyShieldFill='rbxassetid://115236492425793',keySlash=
'rbxassetid://128541901933913',keySlashFill='rbxassetid://103334949123430',
keySuvSide='rbxassetid://113533289572731',keySuvSideFill=
'rbxassetid://98960872652240',keyTruckPickupSide='rbxassetid://140618494739761',
keyTruckPickupSideFill='rbxassetid://72634089700259',keyViewfinder=
'rbxassetid://102804665349975',keyboard='rbxassetid://105919136330989',
keyboardBadgeEllipsis='rbxassetid://138764951588511',keyboardBadgeEllipsisFill=
'rbxassetid://129826695434297',keyboardBadgeEye='rbxassetid://88947978884486',
keyboardBadgeEyeFill='rbxassetid://113136519679576',keyboardChevronCompactDown=
'rbxassetid://122434132254331',keyboardChevronCompactDownFill=
'rbxassetid://132119530733764',keyboardChevronCompactLeft=
'rbxassetid://93873100176471',keyboardChevronCompactLeftFill=
'rbxassetid://122102681496501',keyboardFill='rbxassetid://107094757259919',
keyboardMacwindow='rbxassetid://81009841388075',keyboardOnehandedLeft=
'rbxassetid://96435588655591',keyboardOnehandedLeftFill=
'rbxassetid://84926357433136',keyboardOnehandedRight=
'rbxassetid://99512020372077',keyboardOnehandedRightFill=
'rbxassetid://114811778842920',kipsign='rbxassetid://139124096600858',
kipsignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://121587106422922',
kipsignBankBuilding='rbxassetid://118184717903574',kipsignBankBuildingFill=
'rbxassetid://124188099989927',kipsignCircle='rbxassetid://125257177249690',
kipsignCircleFill='rbxassetid://87946535077535',
kipsignGaugeChartLefthalfRighthalf='rbxassetid://132967067870371',
kipsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://73726622341666',
kipsignRing='rbxassetid://99797321226540',kipsignRingDashed=
'rbxassetid://105404390233593',kipsignSquare='rbxassetid://133836203040078',
kipsignSquareFill='rbxassetid://80235335357450',kph=
'rbxassetid://117481583715113',kphCircle='rbxassetid://137148268988469',
kphCircleFill='rbxassetid://126101024239774',l1ButtonRoundedbottomHorizontal=
'rbxassetid://95790368795483',l1ButtonRoundedbottomHorizontalFill=
'rbxassetid://128440014143027',l1Circle='rbxassetid://102236186726427',
l1CircleFill='rbxassetid://116773512326026',l2ButtonAngledtopVerticalLeft=
'rbxassetid://99495903296844',l2ButtonAngledtopVerticalLeftFill=
'rbxassetid://110271917565119',l2ButtonRoundedtopHorizontal=
'rbxassetid://91390095902654',l2ButtonRoundedtopHorizontalFill=
'rbxassetid://79761826766984',l2Circle='rbxassetid://74248236678335',
l2CircleFill='rbxassetid://109925799906152',l3ButtonAngledbottomHorizontalLeft=
'rbxassetid://123803597683885',l3ButtonAngledbottomHorizontalLeftFill=
'rbxassetid://134808114449129',l4ButtonHorizontal='rbxassetid://100597686733238'
,l4ButtonHorizontalFill='rbxassetid://89171783331888',
lButtonRoundedbottomHorizontal='rbxassetid://130058952204010',
lButtonRoundedbottomHorizontalFill='rbxassetid://105492940635087',lCircle=
'rbxassetid://88768237168264',lCircleFill='rbxassetid://115654171291345',
lJoystick='rbxassetid://124158836435588',lJoystickFill=
'rbxassetid://72524976304902',lJoystickPressDown='rbxassetid://126988825422704',
lJoystickPressDownFill='rbxassetid://122290771310900',lJoystickTiltDown=
'rbxassetid://98216370037941',lJoystickTiltDownFill=
'rbxassetid://106818736496317',lJoystickTiltLeft='rbxassetid://117338893439682',
lJoystickTiltLeftFill='rbxassetid://115979752014913',lJoystickTiltRight=
'rbxassetid://104661243170230',lJoystickTiltRightFill=
'rbxassetid://127932461706178',lJoystickTiltUp='rbxassetid://103418791124625',
lJoystickTiltUpFill='rbxassetid://139059621301014',lSquare=
'rbxassetid://135675870127012',lSquareFill='rbxassetid://92188040928529',ladybug
='rbxassetid://106759060151131',ladybugCircle='rbxassetid://79448683961001',
ladybugCircleFill='rbxassetid://133960361550152',ladybugFill=
'rbxassetid://113818385620830',ladybugSlash='rbxassetid://122118980779982',
ladybugSlashCircle='rbxassetid://79524457814539',ladybugSlashCircleFill=
'rbxassetid://135161883645329',ladybugSlashFill='rbxassetid://90687484782825',
lampCeiling='rbxassetid://130697710320625',lampCeilingFill=
'rbxassetid://88194539041083',lampCeilingInverse='rbxassetid://94283461619651',
lampDesk='rbxassetid://103868701476630',lampDeskFill=
'rbxassetid://131947905513117',lampFloor='rbxassetid://118272420344055',
lampFloorFill='rbxassetid://81002667912169',lampTable=
'rbxassetid://131486052019715',lampTableFill='rbxassetid://78919597241075',lane=
'rbxassetid://86601744938682',lanyardcard='rbxassetid://125357233986697',
lanyardcardFill='rbxassetid://118783818997054',laptopcomputer=
'rbxassetid://93924665405931',laptopcomputerAndArrowDown=
'rbxassetid://136939371714748',laptopcomputerBadgeCheckmark=
'rbxassetid://120482812026626',laptopcomputerSlash='rbxassetid://79424129365987'
,laptopcomputerTrianglebadgeExclamationmark='rbxassetid://120513527990773',
larisign='rbxassetid://136485640218866',
larisignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://121246946230961'
,larisignBankBuilding='rbxassetid://111789107676481',larisignBankBuildingFill=
'rbxassetid://134210738755691',larisignCircle='rbxassetid://92080196175408',
larisignCircleFill='rbxassetid://109430195650783',
larisignGaugeChartLefthalfRighthalf='rbxassetid://104420126879803',
larisignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://112845157907157',
larisignRing='rbxassetid://82146466164245',larisignRingDashed=
'rbxassetid://137685798255874',larisignSquare='rbxassetid://85653556559155',
larisignSquareFill='rbxassetid://89054689413231',laserBurst=
'rbxassetid://117110789250652',lasso='rbxassetid://73650965371496',
lassoBadgeSparkles='rbxassetid://100331357189805',latch2Case=
'rbxassetid://127322944927667',latch2CaseFill='rbxassetid://137373973211444',
laurelLeading='rbxassetid://74230370864247',laurelLeadingLaurelTrailing=
'rbxassetid://121289783441119',laurelTrailing='rbxassetid://100164466613687',
lbButtonRoundedbottomHorizontal='rbxassetid://88293514053614',
lbButtonRoundedbottomHorizontalFill='rbxassetid://98021114053942',lbCircle=
'rbxassetid://74325404659334',lbCircleFill='rbxassetid://71487768652535',leaf=
'rbxassetid://137721714285432',leafArrowTriangleheadClockwise=
'rbxassetid://113114088100330',leafCircle='rbxassetid://86174952690199',
leafCircleFill='rbxassetid://93634187189693',leafFill=
'rbxassetid://113484795763411',left='rbxassetid://107416334182822',leftCircle=
'rbxassetid://119934421439703',leftCircleFill='rbxassetid://105463146320094',
lessthan='rbxassetid://94199123453074',lessthanCircle=
'rbxassetid://111066641037520',lessthanCircleFill='rbxassetid://100079024283083'
,lessthanSquare='rbxassetid://84887643197832',lessthanSquareFill=
'rbxassetid://113303675678039',lessthanorequalto='rbxassetid://90520186962478',
lessthanorequaltoCircle='rbxassetid://89396258122438',
lessthanorequaltoCircleFill='rbxassetid://80241893107159',
lessthanorequaltoSquare='rbxassetid://103756445378013',
lessthanorequaltoSquareFill='rbxassetid://113570432934713',level=
'rbxassetid://75072843777421',levelFill='rbxassetid://128257992127602',
licenseplate='rbxassetid://130402934113130',licenseplateFill=
'rbxassetid://117121209379254',lifepreserver='rbxassetid://125826954375015',
lifepreserverFill='rbxassetid://118868969071769',lightBeaconMax=
'rbxassetid://75066576103161',lightBeaconMaxFill='rbxassetid://87530931992175',
lightBeaconMin='rbxassetid://107757740522836',lightBeaconMinFill=
'rbxassetid://100129869918387',lightCylindricalCeiling=
'rbxassetid://110334573858912',lightCylindricalCeilingFill=
'rbxassetid://104211467198230',lightCylindricalCeilingInverse=
'rbxassetid://75728133446100',lightMax='rbxassetid://84057115606407',lightMin=
'rbxassetid://125533100436531',lightOverheadLeft='rbxassetid://122835138684644',
lightOverheadLeftFill='rbxassetid://111580070717708',lightOverheadRight=
'rbxassetid://117111693005736',lightOverheadRightFill=
'rbxassetid://98686619044486',lightPanel='rbxassetid://106777073156176',
lightPanelFill='rbxassetid://110860563202036',lightRecessed=
'rbxassetid://126364480423039',lightRecessed3='rbxassetid://130398146961010',
lightRecessed3Fill='rbxassetid://104115923130457',lightRecessed3Inverse=
'rbxassetid://103615064195110',lightRecessedFill='rbxassetid://88775166873026',
lightRecessedInverse='rbxassetid://78252492817119',lightRibbon=
'rbxassetid://122142963253357',lightRibbonFill='rbxassetid://93066238961423',
lightStrip2='rbxassetid://134019470579747',lightStrip2Fill=
'rbxassetid://127276872174766',lightbulb='rbxassetid://82644985572724',
lightbulb2='rbxassetid://112234784324905',lightbulb2Fill=
'rbxassetid://127418974043306',lightbulbCircle='rbxassetid://126479516799358',
lightbulbCircleFill='rbxassetid://120553924518927',lightbulbFill=
'rbxassetid://73118667835537',lightbulbLed='rbxassetid://86111405001092',
lightbulbLedFill='rbxassetid://114870437439505',lightbulbLedWide=
'rbxassetid://117190619134004',lightbulbLedWideFill=
'rbxassetid://102938343676175',lightbulbMax='rbxassetid://122168294554782',
lightbulbMaxFill='rbxassetid://90138003500408',lightbulbMin=
'rbxassetid://83516231106615',lightbulbMinBadgeExclamationmark=
'rbxassetid://97382076149987',lightbulbMinBadgeExclamationmarkFill=
'rbxassetid://103335346024590',lightbulbMinFill='rbxassetid://70934321968116',
lightbulbSlash='rbxassetid://86800234658429',lightbulbSlashFill=
'rbxassetid://132786331318088',lightrail='rbxassetid://96129918016259',
lightrailFill='rbxassetid://76488782471583',lightspectrumHorizontal=
'rbxassetid://135984270467670',lightswitchOff='rbxassetid://80355295612879',
lightswitchOffFill='rbxassetid://128742926647255',lightswitchOffSquare=
'rbxassetid://97372717984343',lightswitchOffSquareFill=
'rbxassetid://128134911832629',lightswitchOn='rbxassetid://95538959639294',
lightswitchOnFill='rbxassetid://115337416605268',lightswitchOnSquare=
'rbxassetid://114272644374823',lightswitchOnSquareFill=
'rbxassetid://117381560381596',line2HorizontalDecreaseCircle=
'rbxassetid://117477657723597',line2HorizontalDecreaseCircleFill=
'rbxassetid://118871890045553',line3CrossedSwirlCircle=
'rbxassetid://118318609660111',line3CrossedSwirlCircleFill=
'rbxassetid://134883004157167',line3Horizontal='rbxassetid://111782926831220',
line3HorizontalButtonAngledtopVerticalRight='rbxassetid://111887877381966',
line3HorizontalButtonAngledtopVerticalRightFill='rbxassetid://105369276135548',
line3HorizontalCircle='rbxassetid://85990723384739',line3HorizontalCircleFill=
'rbxassetid://134954138715896',line3HorizontalDecrease=
'rbxassetid://88784585171582',line3HorizontalDecreaseCircle=
'rbxassetid://111870154383622',line3HorizontalDecreaseCircleFill=
'rbxassetid://111120609004176',lineDiagonal='rbxassetid://137379155901548',
lineDiagonalTriangleheadUpRight='rbxassetid://99642044971640',
lineDiagonalTriangleheadUpRightLeftDown='rbxassetid://117149190547171',
lineHorizontalStarFillLineHorizontal='rbxassetid://115363674331340',
linesMeasurementHorizontal='rbxassetid://136276260519777',
linesMeasurementHorizontalAlignedBottom='rbxassetid://83461597148439',
linesMeasurementVertical='rbxassetid://84074029327107',lineweight=
'rbxassetid://97237441591248',link='rbxassetid://136619733214436',linkBadgePlus=
'rbxassetid://131321360443285',linkCircle='rbxassetid://87090441280339',
linkCircleFill='rbxassetid://107749660504734',linkIcloud=
'rbxassetid://111707841053107',linkIcloudFill='rbxassetid://105624820343494',
lirasign='rbxassetid://84073855052381',
lirasignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://112189369114653'
,lirasignBankBuilding='rbxassetid://73850619799669',lirasignBankBuildingFill=
'rbxassetid://107050841352588',lirasignCircle='rbxassetid://90679509165073',
lirasignCircleFill='rbxassetid://120896567895081',
lirasignGaugeChartLefthalfRighthalf='rbxassetid://81758283721386',
lirasignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://85227261273468',
lirasignRing='rbxassetid://107360539711488',lirasignRingDashed=
'rbxassetid://120907404527155',lirasignSquare='rbxassetid://81175836370962',
lirasignSquareFill='rbxassetid://72540101703939',listAndFilm=
'rbxassetid://124042334716524',listBullet='rbxassetid://85287233895860',
listBulletBadgeEllipsis='rbxassetid://140007423548089',listBulletBelowRectangle=
'rbxassetid://97820811515269',listBulletCircle='rbxassetid://106489365197935',
listBulletCircleFill='rbxassetid://76642065569774',listBulletClipboard=
'rbxassetid://128179771023669',listBulletClipboardFill=
'rbxassetid://126582430954250',listBulletIndent='rbxassetid://98732304151282',
listBulletRectangle='rbxassetid://92743956457723',listBulletRectangleFill=
'rbxassetid://133554938646728',listBulletRectanglePortrait=
'rbxassetid://92563978202451',listBulletRectanglePortraitFill=
'rbxassetid://85234388613283',listClipboard='rbxassetid://75088463417517',
listClipboardFill='rbxassetid://113932200461935',listDash=
'rbxassetid://100354325683976',listDashBadgeEllipsis=
'rbxassetid://84510667031315',listDashHeaderRectangle=
'rbxassetid://76123478093568',listDashHeaderRectangleFill=
'rbxassetid://137696701087503',listNumber='rbxassetid://125517805939041',
listNumberBadgeEllipsis='rbxassetid://106543491819062',listStar=
'rbxassetid://88814060523780',listTriangle='rbxassetid://137615361230392',
livephoto='rbxassetid://101779027126388',livephotoBadgeAutomatic=
'rbxassetid://98509238080247',livephotoPlay='rbxassetid://76487982956241',
livephotoSlash='rbxassetid://88783391904094',lizard=
'rbxassetid://81394090984711',lizardCircle='rbxassetid://131956914242763',
lizardCircleFill='rbxassetid://89102359342570',lizardFill=
'rbxassetid://129667686919250',lmButtonHorizontal='rbxassetid://124518663294778'
,lmButtonHorizontalFill='rbxassetid://137794225984963',location=
'rbxassetid://87454675226726',locationApp='rbxassetid://108285658100441',
locationAppFill='rbxassetid://115997390547074',locationCircle=
'rbxassetid://102031654429688',locationCircleFill='rbxassetid://129255026559329'
,locationFill='rbxassetid://104193509962276',locationFillViewfinder=
'rbxassetid://72520718163831',locationMagnifyingglass=
'rbxassetid://130738172515937',locationNorth='rbxassetid://91961895110874',
locationNorthCircle='rbxassetid://92630833006450',locationNorthCircleFill=
'rbxassetid://115261018724721',locationNorthFill='rbxassetid://82896630625065',
locationNorthLine='rbxassetid://124393707860080',locationNorthLineFill=
'rbxassetid://88364457142872',locationSlash='rbxassetid://91986292380461',
locationSlashCircle='rbxassetid://133057661198672',locationSlashCircleFill=
'rbxassetid://120666508274749',locationSlashFill='rbxassetid://74991633260544',
locationSquare='rbxassetid://139433662072438',locationSquareFill=
'rbxassetid://103262354171629',locationViewfinder='rbxassetid://107082380893473'
,lock='rbxassetid://75059666276795',lockAppDashed='rbxassetid://73622959173423',
lockApplewatch='rbxassetid://137701880303372',lockBadgeCheckmark=
'rbxassetid://96107980975323',lockBadgeCheckmarkFill=
'rbxassetid://125253362602913',lockBadgeClock='rbxassetid://125387425242561',
lockBadgeClockFill='rbxassetid://103943585601256',lockBadgeXmark=
'rbxassetid://89080108534797',lockBadgeXmarkFill='rbxassetid://128829841123231',
lockCircle='rbxassetid://104937122562252',lockCircleDotted=
'rbxassetid://129061462044090',lockCircleFill='rbxassetid://88199476099135',
lockDesktopcomputer='rbxassetid://123694402953182',lockDisplay=
'rbxassetid://107733113122735',lockDocument='rbxassetid://136441673712336',
lockDocumentFill='rbxassetid://80722327719292',lockFill=
'rbxassetid://113641566747489',lockHeart='rbxassetid://112515510772540',
lockHeartFill='rbxassetid://100353400294809',lockIcloud=
'rbxassetid://115234882168637',lockIcloudFill='rbxassetid://90477192363540',
lockIpad='rbxassetid://73607136773648',lockIphone='rbxassetid://102130527102632'
,lockLaptopcomputer='rbxassetid://128883775448444',lockOpen=
'rbxassetid://102783678054610',lockOpenApplewatch='rbxassetid://128492872401861'
,lockOpenDesktopcomputer='rbxassetid://127601575525114',lockOpenDisplay=
'rbxassetid://117843429515636',lockOpenFill='rbxassetid://126165516505365',
lockOpenIpad='rbxassetid://115780599199820',lockOpenIphone=
'rbxassetid://102480932156704',lockOpenLaptopcomputer=
'rbxassetid://74819525049953',lockOpenRotation='rbxassetid://109151898406267',
lockOpenTrianglebadgeExclamationmark='rbxassetid://103088164308480',
lockOpenTrianglebadgeExclamationmarkFill='rbxassetid://130688357894527',
lockRectangle='rbxassetid://140203888025279',lockRectangleDashed=
'rbxassetid://92222544678056',lockRectangleFill='rbxassetid://96253959861246',
lockRectangleOnRectangle='rbxassetid://119424922741745',
lockRectangleOnRectangleDashed='rbxassetid://89856654852797',
lockRectangleOnRectangleFill='rbxassetid://107606810987041',lockRectangleStack=
'rbxassetid://83653436779481',lockRectangleStackFill=
'rbxassetid://114142898348233',lockRotation='rbxassetid://94299651317583',
lockShield='rbxassetid://117164861385150',lockShieldFill=
'rbxassetid://103824281733541',lockSlash='rbxassetid://109892378159236',
lockSlashFill='rbxassetid://135056397155042',lockSquare=
'rbxassetid://100512753136328',lockSquareDashed='rbxassetid://95009632896829',
lockSquareFill='rbxassetid://131560134146883',lockSquareStack=
'rbxassetid://83170488776527',lockSquareStackFill='rbxassetid://83676185405981',
lockTrianglebadgeExclamationmark='rbxassetid://130478937095272',
lockTrianglebadgeExclamationmarkFill='rbxassetid://106705811514881',
longTextPageAndPencil='rbxassetid://129681886055539',longTextPageAndPencilFill=
'rbxassetid://110646299611764',loupe='rbxassetid://136500905165325',
lsbButtonAngledbottomHorizontalLeft='rbxassetid://97637835138960',
lsbButtonAngledbottomHorizontalLeftFill='rbxassetid://136029832054596',
ltButtonRoundedtopHorizontal='rbxassetid://96312958043926',
ltButtonRoundedtopHorizontalFill='rbxassetid://127843467436825',ltCircle=
'rbxassetid://132916592513600',ltCircleFill='rbxassetid://108356683738396',lungs
='rbxassetid://117606081876003',lungsFill='rbxassetid://140685394378840',
m1ButtonHorizontal='rbxassetid://117446058381458',m1ButtonHorizontalFill=
'rbxassetid://136281737177063',m2ButtonHorizontal='rbxassetid://119180376696999'
,m2ButtonHorizontalFill='rbxassetid://91002798049706',m3ButtonHorizontal=
'rbxassetid://113743093040871',m3ButtonHorizontalFill=
'rbxassetid://115674075172130',m4ButtonHorizontal='rbxassetid://81579669296004',
m4ButtonHorizontalFill='rbxassetid://107318562519231',mCircle=
'rbxassetid://116476710361493',mCircleFill='rbxassetid://89150182712210',mSquare
='rbxassetid://105213421328907',mSquareFill='rbxassetid://100315327640869',
macbook='rbxassetid://107619424561359',macbookAndApplewatch=
'rbxassetid://134730538343771',macbookAndIpad='rbxassetid://84294510781873',
macbookAndIphone='rbxassetid://113315563711474',macbookAndIpod=
'rbxassetid://104381697175744',macbookAndVisionPro=
'rbxassetid://129796583480947',macbookBadgeCheckmark=
'rbxassetid://137440139904870',macbookBadgeExclamationmark=
'rbxassetid://85004643818160',macbookBadgeShieldCheckmark=
'rbxassetid://88995389590679',macbookGen1='rbxassetid://74836101201182',
macbookGen1Sizes='rbxassetid://112015951125344',macbookGen2=
'rbxassetid://112929584796976',macbookGen2Sizes='rbxassetid://72432237281471',
macbookSizes='rbxassetid://107797400966607',macbookSlash=
'rbxassetid://88363794341187',macbookTrianglebadgeExclamationmark=
'rbxassetid://98986359944726',macmini='rbxassetid://125932491030705',
macminiBadgeCheckmark='rbxassetid://124390002270280',macminiBadgeCheckmarkFill=
'rbxassetid://134379510662161',macminiFill='rbxassetid://111771453982507',
macminiGen2='rbxassetid://124604325683137',macminiGen2Fill=
'rbxassetid://138242624341969',macminiGen3='rbxassetid://136203836384692',
macminiGen3Fill='rbxassetid://108766825519262',macproGen1=
'rbxassetid://113873630917668',macproGen1Fill='rbxassetid://123589284967809',
macproGen2='rbxassetid://94400511740550',macproGen2Fill=
'rbxassetid://120147027066863',macproGen3='rbxassetid://89147890594992',
macproGen3BadgeCkeckmark='rbxassetid://106301224248574',
macproGen3BadgeCkeckmarkFill='rbxassetid://84360535979337',macproGen3Fill=
'rbxassetid://129039223637475',macproGen3Server='rbxassetid://108932834322099',
macstudio='rbxassetid://140406615283661',macstudioBadgeCheckmark=
'rbxassetid://77043299238345',macstudioBadgeCheckmarkFill=
'rbxassetid://121308069902452',macstudioFill='rbxassetid://140537816153199',
macwindow='rbxassetid://120538366729599',macwindowAndPointerArrow=
'rbxassetid://106055489705570',macwindowBadgePlus='rbxassetid://89261664954280',
macwindowOnRectangle='rbxassetid://72758136163509',macwindowStack=
'rbxassetid://134609194698391',magazine='rbxassetid://88500461277714',
magazineFill='rbxassetid://91312620388624',magicmouse=
'rbxassetid://92566698707027',magicmouseFill='rbxassetid://116129840309244',
magnifyingglass='rbxassetid://91129038063259',magnifyingglassCircle=
'rbxassetid://71402731578576',magnifyingglassCircleFill=
'rbxassetid://98512634782850',magsafeBatterypack='rbxassetid://131576271474358',
magsafeBatterypackFill='rbxassetid://93439484481400',mail=
'rbxassetid://135177457181908',mailAndTextMagnifyingglass=
'rbxassetid://86308377112063',mailFill='rbxassetid://97466777240439',mailStack=
'rbxassetid://113856245093303',mailStackFill='rbxassetid://93335421635768',
malaysianringgitsign='rbxassetid://122013191520543',
malaysianringgitsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://95745537119203',malaysianringgitsignBankBuilding=
'rbxassetid://95567815149875',malaysianringgitsignBankBuildingFill=
'rbxassetid://73016241207079',malaysianringgitsignCircle=
'rbxassetid://86469703884694',malaysianringgitsignCircleFill=
'rbxassetid://75744193587657',malaysianringgitsignGaugeChartLefthalfRighthalf=
'rbxassetid://123440228784595',
malaysianringgitsignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://96465358645429',malaysianringgitsignRing=
'rbxassetid://133834328268893',malaysianringgitsignRingDashed=
'rbxassetid://90883710998179',malaysianringgitsignSquare=
'rbxassetid://85460771757387',malaysianringgitsignSquareFill=
'rbxassetid://107166651287050',manatsign='rbxassetid://139143453917100',
manatsignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://70744179468784'
,manatsignBankBuilding='rbxassetid://76245262473506',manatsignBankBuildingFill=
'rbxassetid://114034267948261',manatsignCircle='rbxassetid://126199967859257',
manatsignCircleFill='rbxassetid://140593155589193',
manatsignGaugeChartLefthalfRighthalf='rbxassetid://118055801527619',
manatsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://82336814813784',
manatsignRing='rbxassetid://109963598001949',manatsignRingDashed=
'rbxassetid://81986929118943',manatsignSquare='rbxassetid://73346293183441',
manatsignSquareFill='rbxassetid://99779949454450',map=
'rbxassetid://93531590659266',mapCircle='rbxassetid://134601191431751',
mapCircleFill='rbxassetid://106092734589750',mapFill=
'rbxassetid://132139046895902',mappin='rbxassetid://121615146959714',
mappinAndEllipse='rbxassetid://121230726923110',mappinAndEllipseCircle=
'rbxassetid://125429828094681',mappinAndEllipseCircleFill=
'rbxassetid://139128577846173',mappinCircle='rbxassetid://92261727453112',
mappinCircleFill='rbxassetid://92260033202215',mappinSlash=
'rbxassetid://132771607889983',mappinSlashCircle='rbxassetid://74525734290852',
mappinSlashCircleFill='rbxassetid://119484802415308',mappinSquare=
'rbxassetid://104935304695180',mappinSquareFill='rbxassetid://86746492573973',
matterLogo='rbxassetid://102406572400014',mecca='rbxassetid://127812717762114',
medal='rbxassetid://71033385043976',medalFill='rbxassetid://90953143843307',
medalStar='rbxassetid://120019164471743',medalStarFill=
'rbxassetid://80020007851214',mediastick='rbxassetid://109549165782172',
medicalThermometer='rbxassetid://136280158502496',medicalThermometerFill=
'rbxassetid://119779476439580',megaphone='rbxassetid://117018716409794',
megaphoneFill='rbxassetid://138594117290847',memories=
'rbxassetid://81385055592525',memoriesBadgeCheckmark=
'rbxassetid://101694983725997',memoriesBadgeMinus='rbxassetid://85572709182032',
memoriesBadgePlus='rbxassetid://89625059340245',memoriesBadgeXmark=
'rbxassetid://119611626635819',memoriesSlash='rbxassetid://119477438102752',
memorychip='rbxassetid://72442769456866',memorychipFill=
'rbxassetid://108024909200103',menubarArrowDownRectangle=
'rbxassetid://78264857291724',menubarArrowUpRectangle=
'rbxassetid://79499600876886',menubarDockRectangle='rbxassetid://73630204597242'
,menubarDockRectangleBadgeRecord='rbxassetid://70512793203960',menubarRectangle=
'rbxassetid://138854721784790',menucard='rbxassetid://140366101750659',
menucardFill='rbxassetid://124582943019876',message=
'rbxassetid://74395662017461',messageBadge='rbxassetid://100483745924724',
messageBadgeCircle='rbxassetid://106085199916148',messageBadgeCircleFill=
'rbxassetid://102395002843600',messageBadgeFill='rbxassetid://92248945524593',
messageBadgeFilledFill='rbxassetid://89587973073375',messageBadgeWaveform=
'rbxassetid://83330938459388',messageBadgeWaveformFill=
'rbxassetid://130089782798576',messageCircle='rbxassetid://102977548422597',
messageCircleFill='rbxassetid://98654060282404',messageFill=
'rbxassetid://78470145456613',metronome='rbxassetid://106160116449584',
metronomeFill='rbxassetid://113113603878861',microbe=
'rbxassetid://101055634388755',microbeCircle='rbxassetid://71746458377734',
microbeCircleFill='rbxassetid://102842672445570',microbeFill=
'rbxassetid://89507986671859',microphone='rbxassetid://91483706052452',
microphoneAndSignalMeter='rbxassetid://92063694320161',
microphoneAndSignalMeterFill='rbxassetid://106138035371214',
microphoneBadgeEllipsis='rbxassetid://103989002655467',
microphoneBadgeEllipsisFill='rbxassetid://110996273867879',microphoneBadgePlus=
'rbxassetid://117094983790077',microphoneBadgePlusFill=
'rbxassetid://127145588822404',microphoneBadgeXmark=
'rbxassetid://74319653306618',microphoneBadgeXmarkFill=
'rbxassetid://72163348631659',microphoneCircle='rbxassetid://128457079809321',
microphoneCircleFill='rbxassetid://124876886582740',microphoneFill=
'rbxassetid://93919436903011',microphoneSlash='rbxassetid://128089521766130',
microphoneSlashCircle='rbxassetid://81904243939624',microphoneSlashCircleFill=
'rbxassetid://85089208509744',microphoneSlashFill='rbxassetid://114274894150098'
,microphoneSquare='rbxassetid://114042644452492',microphoneSquareFill=
'rbxassetid://100514210081121',microwave='rbxassetid://109825403791681',
microwaveFill='rbxassetid://72225124273007',millsign=
'rbxassetid://120612264843894',millsignArrowTriangleheadCounterclockwiseRotate90
='rbxassetid://113401890675382',millsignBankBuilding=
'rbxassetid://84067991643769',millsignBankBuildingFill=
'rbxassetid://137124816253943',millsignCircle='rbxassetid://93145949048334',
millsignCircleFill='rbxassetid://119498566433333',
millsignGaugeChartLefthalfRighthalf='rbxassetid://87724227677679',
millsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://136203853226981',
millsignRing='rbxassetid://116690436863629',millsignRingDashed=
'rbxassetid://110814114561866',millsignSquare='rbxassetid://77492773148562',
millsignSquareFill='rbxassetid://106288582641608',minus=
'rbxassetid://89004332408449',minusArrowTriangleheadClockwise=
'rbxassetid://114634757784622',minusArrowTriangleheadCounterclockwise=
'rbxassetid://107045388378537',minusCircle='rbxassetid://137503047808593',
minusCircleFill='rbxassetid://114233698275838',minusDiamond=
'rbxassetid://70626236941066',minusDiamondFill='rbxassetid://137055603164475',
minusForwardslashPlus='rbxassetid://139481511724753',minusMagnifyingglass=
'rbxassetid://134132342538161',minusPlusAndFluidBatteryblock=
'rbxassetid://101939616357249',minusPlusBatteryblock=
'rbxassetid://127012882466494',minusPlusBatteryblockExclamationmark=
'rbxassetid://139500256583872',minusPlusBatteryblockExclamationmarkFill=
'rbxassetid://96081928780644',minusPlusBatteryblockFill=
'rbxassetid://117085342503922',minusPlusBatteryblockSlash=
'rbxassetid://100393676834035',minusPlusBatteryblockSlashFill=
'rbxassetid://124640512084539',minusPlusBatteryblockStack=
'rbxassetid://79524287782222',minusPlusBatteryblockStackArrowtriangleLeft=
'rbxassetid://122261351206637',minusPlusBatteryblockStackArrowtriangleLeftFill=
'rbxassetid://115291043746629',minusPlusBatteryblockStackArrowtriangleRight=
'rbxassetid://91966942937693',
minusPlusBatteryblockStackArrowtriangleRightAndArrowtriangleLeft=
'rbxassetid://134386149198478',
minusPlusBatteryblockStackArrowtriangleRightAndArrowtriangleLeftFill=
'rbxassetid://88265395694017',minusPlusBatteryblockStackArrowtriangleRightFill=
'rbxassetid://121219514043882',minusPlusBatteryblockStackExclamationmark=
'rbxassetid://123187360686442',minusPlusBatteryblockStackExclamationmarkFill=
'rbxassetid://72073968796558',minusPlusBatteryblockStackFill=
'rbxassetid://129390097165145',minusPlusLinesMeasurementHorizontalAlignedBottom=
'rbxassetid://86287457532753',minusRectangle='rbxassetid://101832378845362',
minusRectangleFill='rbxassetid://71255897440595',minusRectanglePortrait=
'rbxassetid://79554895569395',minusRectanglePortraitFill=
'rbxassetid://123355657429657',minusSquare='rbxassetid://92869320034967',
minusSquareFill='rbxassetid://93926501938010',mirrorSideLeft=
'rbxassetid://79676503129954',mirrorSideLeftAndArrowTurnDownRight=
'rbxassetid://112735732212436',mirrorSideLeftAndHeatWaves=
'rbxassetid://97452704291102',mirrorSideRight='rbxassetid://83056491035621',
mirrorSideRightAndArrowTurnDownLeft='rbxassetid://118420715252545',
mirrorSideRightAndHeatWaves='rbxassetid://74725135702403',moon=
'rbxassetid://82139899083256',moonCircle='rbxassetid://85414026848067',
moonCircleFill='rbxassetid://127455736032544',moonDust=
'rbxassetid://80023875298780',moonDustCircle='rbxassetid://137917787774386',
moonDustCircleFill='rbxassetid://89884876621538',moonDustFill=
'rbxassetid://92755134821567',moonFill='rbxassetid://80943018865798',moonHaze=
'rbxassetid://127865614718648',moonHazeCircle='rbxassetid://104234616092079',
moonHazeCircleFill='rbxassetid://72550900291532',moonHazeFill=
'rbxassetid://132090014257174',moonRoadLanes='rbxassetid://116463811762109',
moonStars='rbxassetid://87321082119205',moonStarsCircle=
'rbxassetid://75028167300841',moonStarsCircleFill='rbxassetid://83056445144978',
moonStarsFill='rbxassetid://117208258351328',moonZzz=
'rbxassetid://90271070534923',moonZzzFill='rbxassetid://120704152209521',
moonphaseFirstQuarter='rbxassetid://117116577141627',
moonphaseFirstQuarterInverse='rbxassetid://111603319059305',moonphaseFullMoon=
'rbxassetid://101123767009739',moonphaseFullMoonInverse=
'rbxassetid://87181814547523',moonphaseLastQuarter=
'rbxassetid://125883223406968',moonphaseLastQuarterInverse=
'rbxassetid://113591277926901',moonphaseNewMoon='rbxassetid://91400655736524',
moonphaseNewMoonInverse='rbxassetid://94223725414952',moonphaseWaningCrescent=
'rbxassetid://71889864039420',moonphaseWaningCrescentInverse=
'rbxassetid://97971828509046',moonphaseWaningGibbous=
'rbxassetid://125561957914316',moonphaseWaningGibbousInverse=
'rbxassetid://133040082683778',moonphaseWaxingCrescent=
'rbxassetid://109118424981772',moonphaseWaxingCrescentInverse=
'rbxassetid://83389541865251',moonphaseWaxingGibbous=
'rbxassetid://117103885736080',moonphaseWaxingGibbousInverse=
'rbxassetid://81404317227610',moonrise='rbxassetid://115339490944432',
moonriseCircle='rbxassetid://136045524355967',moonriseCircleFill=
'rbxassetid://128404111997844',moonriseFill='rbxassetid://103140476284194',
moonset='rbxassetid://72866577933832',moonsetCircle=
'rbxassetid://74071623128842',moonsetCircleFill='rbxassetid://132376217303310',
moonsetFill='rbxassetid://82467208130648',moped='rbxassetid://132510221978497',
mopedFill='rbxassetid://118529287468863',mosaic='rbxassetid://89243776028649',
mosaicFill='rbxassetid://95720390375780',motorcycle=
'rbxassetid://82758135256909',motorcycleFill='rbxassetid://129675811040460',
mount='rbxassetid://118225973874297',mountFill='rbxassetid://136416370964291',
mountain2='rbxassetid://73789953244069',mountain2Circle=
'rbxassetid://120539292840338',mountain2CircleFill=
'rbxassetid://126616357820763',mountain2Fill='rbxassetid://72619625972809',mouth
='rbxassetid://72658267669640',mouthFill='rbxassetid://100047036743743',move3d=
'rbxassetid://112398672404328',movieclapper='rbxassetid://80954194772844',
movieclapperFill='rbxassetid://135561411591078',mph=
'rbxassetid://128529074792406',mphCircle='rbxassetid://81809274837519',
mphCircleFill='rbxassetid://121437826766049',mug='rbxassetid://110628058332506',
mugFill='rbxassetid://139140377653653',multiply='rbxassetid://136891818007188',
multiplyCircle='rbxassetid://127978128794846',multiplyCircleFill=
'rbxassetid://127229291230155',multiplySquare='rbxassetid://97309344874453',
multiplySquareFill='rbxassetid://112070371616255',musicMicrophone=
'rbxassetid://100824169660656',musicMicrophoneCircle=
'rbxassetid://131498749144552',musicMicrophoneCircleFill=
'rbxassetid://120791444280471',musicNote='rbxassetid://126082822807584',
musicNoteArrowTriangleheadClockwise='rbxassetid://133288353146842',
musicNoteHouse='rbxassetid://91704654202540',musicNoteHouseFill=
'rbxassetid://99180255941950',musicNoteList='rbxassetid://96230339803471',
musicNoteSlash='rbxassetid://127771624449291',musicNoteSquareStack=
'rbxassetid://88198486537881',musicNoteSquareStackFill=
'rbxassetid://136399162566805',musicNoteTv='rbxassetid://118014044046358',
musicNoteTvFill='rbxassetid://101072939696766',musicPages=
'rbxassetid://98131195358883',musicPagesFill='rbxassetid://100815742404062',
musicQuarternote3='rbxassetid://72571169895421',mustache=
'rbxassetid://81213625247949',mustacheFill='rbxassetid://135889093221272',
nCircle='rbxassetid://119692721835646',nCircleFill=
'rbxassetid://139590129950612',nSquare='rbxassetid://82639756767208',nSquareFill
='rbxassetid://77756021605509',nairasign='rbxassetid://106795085125512',
nairasignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://136163098752557',nairasignBankBuilding=
'rbxassetid://118269030455068',nairasignBankBuildingFill=
'rbxassetid://102921613899751',nairasignCircle='rbxassetid://75558341136080',
nairasignCircleFill='rbxassetid://74947644324829',
nairasignGaugeChartLefthalfRighthalf='rbxassetid://129556356646485',
nairasignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://96821649386281',
nairasignRing='rbxassetid://117523908784311',nairasignRingDashed=
'rbxassetid://105742853876513',nairasignSquare='rbxassetid://135120380049763',
nairasignSquareFill='rbxassetid://132052855718549',network=
'rbxassetid://120498202241355',networkBadgeShieldHalfFilled=
'rbxassetid://113813057412690',networkSlash='rbxassetid://101003667032615',
newspaper='rbxassetid://104839010601075',newspaperCircle=
'rbxassetid://115347908928306',newspaperCircleFill=
'rbxassetid://105464060542335',newspaperFill='rbxassetid://137360183744130',
norwegiankronesign='rbxassetid://119731208635088',
norwegiankronesignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://101411001215020',norwegiankronesignBankBuilding=
'rbxassetid://85695886048676',norwegiankronesignBankBuildingFill=
'rbxassetid://95684757727036',norwegiankronesignCircle=
'rbxassetid://81846373779456',norwegiankronesignCircleFill=
'rbxassetid://109254117252040',norwegiankronesignGaugeChartLefthalfRighthalf=
'rbxassetid://113781025133033',
norwegiankronesignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://78092984701784',norwegiankronesignRing=
'rbxassetid://138947979267546',norwegiankronesignRingDashed=
'rbxassetid://77241946000543',norwegiankronesignSquare=
'rbxassetid://95995824513915',norwegiankronesignSquareFill=
'rbxassetid://96123508833499',nose='rbxassetid://74544706026614',noseFill=
'rbxassetid://124371438722659',nosign='rbxassetid://110675356214733',nosignApp=
'rbxassetid://90400743739520',nosignAppFill='rbxassetid://107658749612961',
nosignBadgeClock='rbxassetid://137939836191842',notequal=
'rbxassetid://86562600167503',notequalCircle='rbxassetid://135789760267660',
notequalCircleFill='rbxassetid://75312888708455',notequalSquare=
'rbxassetid://81897503982741',notequalSquareFill='rbxassetid://72731357908400',
number='rbxassetid://127208629756456',numberCircle='rbxassetid://91537062236961'
,numberCircleFill='rbxassetid://128309928890652',numberSquare=
'rbxassetid://82329567357914',numberSquareFill='rbxassetid://126805206921861',
numbers='rbxassetid://84498045988050',numbersRectangle=
'rbxassetid://94260654225058',numbersRectangleFill='rbxassetid://94598633915174'
,numbersign='rbxassetid://95244886174960',oCircle='rbxassetid://106397024350624'
,oCircleFill='rbxassetid://76217943049253',oSquare='rbxassetid://73833935065451'
,oSquareFill='rbxassetid://96189217216385',oar2Crossed=
'rbxassetid://87527605793944',oar2CrossedCircle='rbxassetid://136436924320890',
oar2CrossedCircleFill='rbxassetid://101685289108994',octagon=
'rbxassetid://79038916131641',octagonBottomhalfFilled=
'rbxassetid://114692214649659',octagonFill='rbxassetid://107625404272807',
octagonLefthalfFilled='rbxassetid://99209930883951',octagonRighthalfFilled=
'rbxassetid://112842649283426',octagonTophalfFilled=
'rbxassetid://114065832521760',oilcan='rbxassetid://135272223692064',
oilcanAndThermometer='rbxassetid://117495873565426',oilcanAndThermometerFill=
'rbxassetid://112607162891091',oilcanFill='rbxassetid://118078317492971',
opticaldisc='rbxassetid://123902479206565',opticaldiscFill=
'rbxassetid://93483653186548',opticaldiscdrive='rbxassetid://73954391898782',
opticaldiscdriveFill='rbxassetid://134334854298944',opticid=
'rbxassetid://122071408513811',opticidFill='rbxassetid://120138153821378',option
='rbxassetid://132861598935618',oval='rbxassetid://113810873605238',
ovalBottomhalfFilled='rbxassetid://126916332045325',ovalFill=
'rbxassetid://94952343843714',ovalLefthalfFilled='rbxassetid://113389656237279',
ovalPortrait='rbxassetid://132483754313621',ovalPortraitBottomhalfFilled=
'rbxassetid://71422335054914',ovalPortraitFill='rbxassetid://79131278329666',
ovalPortraitLefthalfFilled='rbxassetid://109381437626839',
ovalPortraitRighthalfFilled='rbxassetid://111288429681074',
ovalPortraitTophalfFilled='rbxassetid://123536161343998',ovalRighthalfFilled=
'rbxassetid://104199544496623',ovalTophalfFilled='rbxassetid://101770441746408',
oven='rbxassetid://86234645623692',ovenFill='rbxassetid://83900517666474',
p1ButtonHorizontal='rbxassetid://126562898638354',p1ButtonHorizontalFill=
'rbxassetid://110710525929608',p2ButtonHorizontal='rbxassetid://77218364525379',
p2ButtonHorizontalFill='rbxassetid://133839416874548',p3ButtonHorizontal=
'rbxassetid://138792223238109',p3ButtonHorizontalFill=
'rbxassetid://106186118395145',p4ButtonHorizontal='rbxassetid://77853304593628',
p4ButtonHorizontalFill='rbxassetid://130778443695025',pCircle=
'rbxassetid://117640721311754',pCircleFill='rbxassetid://87813691082387',pSquare
='rbxassetid://107762110453705',pSquareFill='rbxassetid://96012467396262',
padHeader='rbxassetid://92020313753615',paddleshifterLeft=
'rbxassetid://126265871847369',paddleshifterLeftFill=
'rbxassetid://125673273656120',paddleshifterRight='rbxassetid://117840207563380'
,paddleshifterRightFill='rbxassetid://80336378319314',paintBucketClassic=
'rbxassetid://85152836091310',paintbrush='rbxassetid://109533740362394',
paintbrushFill='rbxassetid://99513788554382',paintbrushPointed=
'rbxassetid://127402849243896',paintbrushPointedFill=
'rbxassetid://88165121517273',paintpalette='rbxassetid://138490319699379',
paintpaletteFill='rbxassetid://131716243676081',pano=
'rbxassetid://107256596811076',panoBadgePlay='rbxassetid://105599907508172',
panoBadgePlayFill='rbxassetid://131513740947262',panoFill=
'rbxassetid://89694664506298',paperclip='rbxassetid://137882336475940',
paperclipBadgeEllipsis='rbxassetid://134936619429895',paperclipCircle=
'rbxassetid://110142955736619',paperclipCircleFill=
'rbxassetid://133602092264853',paperplane='rbxassetid://80974571487117',
paperplaneCircle='rbxassetid://137118091888490',paperplaneCircleFill=
'rbxassetid://71065495715325',paperplaneFill='rbxassetid://74965599538986',
paragraphsign='rbxassetid://94556416337049',parentheses=
'rbxassetid://130009418294104',parkinglight='rbxassetid://109225690951003',
parkinglightFill='rbxassetid://99882392916301',parkingsign=
'rbxassetid://75870889123264',parkingsignBrakesignal=
'rbxassetid://112789415747617',parkingsignBrakesignalSlash=
'rbxassetid://71858648062530',parkingsignCircle='rbxassetid://99556995799552',
parkingsignCircleFill='rbxassetid://87920284156496',
parkingsignRadiowavesDownRightOff='rbxassetid://138123234771263',
parkingsignRadiowavesLeftAndRight='rbxassetid://103933467168122',
parkingsignRadiowavesLeftAndRightSlash='rbxassetid://97814507902059',
parkingsignRadiowavesRightAndSafetycone='rbxassetid://104481497468858',
parkingsignSquare='rbxassetid://77549829356466',parkingsignSquareFill=
'rbxassetid://94937107598603',parkingsignSteeringwheel=
'rbxassetid://113877456839912',partyPopper='rbxassetid://97097770522299',
partyPopperFill='rbxassetid://126854429415327',pause=
'rbxassetid://86021151376401',pauseCircle='rbxassetid://121043050488805',
pauseCircleFill='rbxassetid://113265459725055',pauseFill=
'rbxassetid://133135421688612',pauseRectangle='rbxassetid://79118144830856',
pauseRectangleFill='rbxassetid://98884467605829',pawprint=
'rbxassetid://72805687268685',pawprintCircle='rbxassetid://82961293618699',
pawprintCircleFill='rbxassetid://133414719283799',pawprintFill=
'rbxassetid://120051601058569',pc='rbxassetid://84697360225761',peacesign=
'rbxassetid://83716327577706',pedalAccelerator='rbxassetid://107951710156857',
pedalAcceleratorFill='rbxassetid://130529659230331',pedalBrake=
'rbxassetid://127337111670528',pedalBrakeFill='rbxassetid://71467964364715',
pedalClutch='rbxassetid://73279295635737',pedalClutchFill=
'rbxassetid://103699453075905',pedestrianGateClosed=
'rbxassetid://110977038522546',pedestrianGateClosedTrianglebadgeExclamationmark=
'rbxassetid://84254696178218',pedestrianGateOpen='rbxassetid://131872346865052',
pedestrianGateOpenTrianglebadgeExclamationmark='rbxassetid://131146459812890',
pencil='rbxassetid://130705269869803',pencilAndListClipboard=
'rbxassetid://108221324478019',pencilAndOutline='rbxassetid://71370761213291',
pencilAndRuler='rbxassetid://130053969230904',pencilAndRulerFill=
'rbxassetid://135794725468905',pencilAndScribble='rbxassetid://71841329049910',
pencilCircle='rbxassetid://126091045493595',pencilCircleFill=
'rbxassetid://120665154874259',pencilLine='rbxassetid://114694675953537',
pencilSlash='rbxassetid://99813950298838',pencilTip=
'rbxassetid://72990698962317',pencilTipCropCircle='rbxassetid://116258147913478'
,pencilTipCropCircleBadgeArrowForward='rbxassetid://138569973971114',
pencilTipCropCircleBadgeArrowForwardFill='rbxassetid://80339580243434',
pencilTipCropCircleBadgeMinus='rbxassetid://137149264289620',
pencilTipCropCircleBadgeMinusFill='rbxassetid://106175372040589',
pencilTipCropCircleBadgePlus='rbxassetid://81912638436848',
pencilTipCropCircleBadgePlusFill='rbxassetid://135279218878675',
pencilTipCropCircleFill='rbxassetid://123542970215827',pentagon=
'rbxassetid://113187250562484',pentagonBottomhalfFilled=
'rbxassetid://77804606585420',pentagonFill='rbxassetid://107612785851729',
pentagonLefthalfFilled='rbxassetid://102272146625100',pentagonRighthalfFilled=
'rbxassetid://71901071200525',pentagonTophalfFilled=
'rbxassetid://124042937629059',percent='rbxassetid://127492144708581',person=
'rbxassetid://110701632373035',person2='rbxassetid://112399905717309',
person2ArrowTriangleheadCounterclockwise='rbxassetid://123475483919631',
person2Badge='rbxassetid://81421024779982',person2BadgeFill=
'rbxassetid://138318005759141',person2BadgeGearshape=
'rbxassetid://132573815056374',person2BadgeGearshapeFill=
'rbxassetid://73944930602710',person2BadgeKey='rbxassetid://93647666096573',
person2BadgeKeyFill='rbxassetid://136470113852487',person2BadgeMinus=
'rbxassetid://84645992076966',person2BadgeMinusFill=
'rbxassetid://77898589792614',person2BadgePlus='rbxassetid://135162242901966',
person2BadgePlusFill='rbxassetid://123701745548055',person2Circle=
'rbxassetid://91806733116755',person2CircleFill='rbxassetid://130770498958716',
person2CropSquareStack='rbxassetid://116331579710856',person2CropSquareStackFill
='rbxassetid://132329087604078',person2Fill='rbxassetid://140041117183015',
person2Shield='rbxassetid://124016438026144',person2ShieldFill=
'rbxassetid://139070659357420',person2Slash='rbxassetid://87644578467719',
person2SlashFill='rbxassetid://137522706511369',person2Wave2=
'rbxassetid://122652213620435',person2Wave2Fill='rbxassetid://76240613584680',
person3='rbxassetid://129473219512684',person3Fill=
'rbxassetid://105740784710191',person3Sequence='rbxassetid://107389006554677',
person3SequenceFill='rbxassetid://85888945527165',
personAndArrowLeftAndArrowRightOutward='rbxassetid://101409421769868',
personAndBackgroundDotted='rbxassetid://83784991200691',
personAndBackgroundStripedHorizontal='rbxassetid://75509951269289',
personBadgeClock='rbxassetid://97908584137499',personBadgeClockFill=
'rbxassetid://76924073855200',personBadgeKey='rbxassetid://98218511075004',
personBadgeKeyFill='rbxassetid://140402839580918',personBadgeMinus=
'rbxassetid://125565222576571',personBadgePlus='rbxassetid://115656988628904',
personBadgeShieldCheckmark='rbxassetid://83267413868149',
personBadgeShieldCheckmarkFill='rbxassetid://131283863488112',
personBadgeShieldExclamationmark='rbxassetid://84408939526129',
personBadgeShieldExclamationmarkFill='rbxassetid://87987647501843',personBubble=
'rbxassetid://133030906481167',personBubbleFill='rbxassetid://117517528643201',
personBust='rbxassetid://87620323313188',personBustCircle=
'rbxassetid://79288327836334',personBustCircleFill=
'rbxassetid://101400531456668',personBustFill='rbxassetid://111810892942700',
personCheckmarkAndXmark='rbxassetid://94288741955083',personCircle=
'rbxassetid://135997814266617',personCircleFill='rbxassetid://90118396547869',
personCropArtframe='rbxassetid://90385788840374',personCropBadgeMagnifyingglass=
'rbxassetid://97394616198512',personCropBadgeMagnifyingglassFill=
'rbxassetid://132389329009693',personCropCircle='rbxassetid://118995818358156',
personCropCircleBadge='rbxassetid://131364710689047',
personCropCircleBadgeCheckmark='rbxassetid://103344345950122',
personCropCircleBadgeClock='rbxassetid://127451044762338',
personCropCircleBadgeClockFill='rbxassetid://76718758852507',
personCropCircleBadgeEllipsis='rbxassetid://96642912386901',
personCropCircleBadgeEllipsisFill='rbxassetid://88343482632492',
personCropCircleBadgeExclamationmark='rbxassetid://139365729353052',
personCropCircleBadgeExclamationmarkFill='rbxassetid://109742792874521',
personCropCircleBadgeFill='rbxassetid://107018668861828',
personCropCircleBadgeMinus='rbxassetid://97855563994788',
personCropCircleBadgeMoon='rbxassetid://133337215391424',
personCropCircleBadgeMoonFill='rbxassetid://122077316360614',
personCropCircleBadgePlus='rbxassetid://81853344224695',
personCropCircleBadgeQuestionmark='rbxassetid://139239900008701',
personCropCircleBadgeQuestionmarkFill='rbxassetid://99804179170835',
personCropCircleBadgeXmark='rbxassetid://91489653759413',personCropCircleDashed=
'rbxassetid://82498046222304',personCropCircleDashedCircle=
'rbxassetid://71063283330455',personCropCircleDashedCircleFill=
'rbxassetid://137889244981033',personCropCircleFill=
'rbxassetid://124171421403082',personCropCircleFillBadgeCheckmark=
'rbxassetid://104885997312791',personCropCircleFillBadgeMinus=
'rbxassetid://81459239482197',personCropCircleFillBadgePlus=
'rbxassetid://79413393740430',personCropCircleFillBadgeXmark=
'rbxassetid://75776588765496',personCropRectangle='rbxassetid://80086996421928',
personCropRectangleBadgePlus='rbxassetid://102909379035898',
personCropRectangleBadgePlusFill='rbxassetid://76635295827459',
personCropRectangleFill='rbxassetid://105492427236467',personCropRectangleStack=
'rbxassetid://100303396427325',personCropRectangleStackFill=
'rbxassetid://121443905592285',personCropSquare='rbxassetid://73096364605342',
personCropSquareBadgeCamera='rbxassetid://135346755645322',
personCropSquareBadgeCameraFill='rbxassetid://92729904669185',
personCropSquareBadgeVideo='rbxassetid://78518587851789',
personCropSquareBadgeVideoFill='rbxassetid://114816625385618',
personCropSquareFill='rbxassetid://105841006579983',
personCropSquareFilledAndAtRectangle='rbxassetid://118924461813330',
personCropSquareFilledAndAtRectangleFill='rbxassetid://80381762756864',
personCropSquareOnSquareAngled='rbxassetid://85148546794958',
personCropSquareOnSquareAngledFill='rbxassetid://97667541433512',personFill=
'rbxassetid://87697331384088',personFillAndArrowLeftAndArrowRightOutward=
'rbxassetid://122634217727119',personFillBadgeMinus=
'rbxassetid://81924980008824',personFillBadgePlus='rbxassetid://134231365958570'
,personFillCheckmark='rbxassetid://103977509186960',personFillCheckmarkAndXmark=
'rbxassetid://101086334574836',personFillQuestionmark=
'rbxassetid://84568714854237',personFillTurnDown='rbxassetid://138058666704795',
personFillTurnLeft='rbxassetid://126438219715870',personFillTurnRight=
'rbxassetid://78937173520484',personFillViewfinder=
'rbxassetid://118288055558650',personFillXmark='rbxassetid://125072040338347',
personIcloud='rbxassetid://120820184523425',personIcloudFill=
'rbxassetid://133378049835063',personLineDottedPerson=
'rbxassetid://102084674613931',personLineDottedPersonFill=
'rbxassetid://135829432223513',personSlash='rbxassetid://72782294100335',
personSlashFill='rbxassetid://121955009050346',personSpatialaudio3dFill=
'rbxassetid://84698678474801',personSpatialaudioFill=
'rbxassetid://78014656341517',personSpatialaudioStereo3dFill=
'rbxassetid://97758734740805',personSpatialaudioStereoFill=
'rbxassetid://120513790757334',personTextRectangle=
'rbxassetid://128884463766600',personTextRectangleFill=
'rbxassetid://137564215419438',personTextRectangleTrianglebadgeExclamationmark=
'rbxassetid://80430192542431',
personTextRectangleTrianglebadgeExclamationmarkFill=
'rbxassetid://95425946810987',personWave2='rbxassetid://107176133016557',
personWave2Fill='rbxassetid://119313962458106',personalhotspot=
'rbxassetid://100375127059556',personalhotspotCircle=
'rbxassetid://75798505357181',personalhotspotCircleFill=
'rbxassetid://91105949987614',personalhotspotSlash=
'rbxassetid://121054134249173',perspective='rbxassetid://126209555168111',
peruviansolessign='rbxassetid://118377143493294',
peruviansolessignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://128283504294445',peruviansolessignBankBuilding=
'rbxassetid://102898750065832',peruviansolessignBankBuildingFill=
'rbxassetid://74069927107160',peruviansolessignCircle=
'rbxassetid://73491243272124',peruviansolessignCircleFill=
'rbxassetid://88303394405719',peruviansolessignGaugeChartLefthalfRighthalf=
'rbxassetid://95412355379458',
peruviansolessignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://105242621393318',peruviansolessignRing=
'rbxassetid://70902936676598',peruviansolessignRingDashed=
'rbxassetid://73633708956892',peruviansolessignSquare=
'rbxassetid://73308117343401',peruviansolessignSquareFill=
'rbxassetid://102892314110416',pesetasign='rbxassetid://85532413742774',
pesetasignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://95814949182701',pesetasignBankBuilding=
'rbxassetid://70435245510011',pesetasignBankBuildingFill=
'rbxassetid://76828425934083',pesetasignCircle='rbxassetid://73689448530780',
pesetasignCircleFill='rbxassetid://129145068296499',
pesetasignGaugeChartLefthalfRighthalf='rbxassetid://135650251052406',
pesetasignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://125057752565087',
pesetasignRing='rbxassetid://138901454310015',pesetasignRingDashed=
'rbxassetid://139127402491166',pesetasignSquare='rbxassetid://120082289628623',
pesetasignSquareFill='rbxassetid://92637657922110',pesosign=
'rbxassetid://131506373872953',pesosignArrowTriangleheadCounterclockwiseRotate90
='rbxassetid://95176369235434',pesosignBankBuilding=
'rbxassetid://133065437589460',pesosignBankBuildingFill=
'rbxassetid://133018359221072',pesosignCircle='rbxassetid://82936186087157',
pesosignCircleFill='rbxassetid://122355951938355',
pesosignGaugeChartLefthalfRighthalf='rbxassetid://71731520831769',
pesosignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://79927907535836',
pesosignRing='rbxassetid://96568771428940',pesosignRingDashed=
'rbxassetid://114760367933760',pesosignSquare='rbxassetid://99221907869730',
pesosignSquareFill='rbxassetid://104090017006574',petCarrier=
'rbxassetid://92747235907572',petCarrierCircle='rbxassetid://89684260845982',
petCarrierCircleFill='rbxassetid://136795292748871',petCarrierFill=
'rbxassetid://118526244393497',phone='rbxassetid://130274090404678',
phoneArrowDownLeft='rbxassetid://132462917948039',phoneArrowDownLeftFill=
'rbxassetid://87805128798557',phoneArrowRight='rbxassetid://72030777597334',
phoneArrowRightFill='rbxassetid://121404647674426',phoneArrowUpRight=
'rbxassetid://79872298851136',phoneArrowUpRightCircle=
'rbxassetid://70948578186592',phoneArrowUpRightCircleFill=
'rbxassetid://84134830279781',phoneArrowUpRightFill=
'rbxassetid://133725301955212',phoneBadgeCheckmark=
'rbxassetid://133676619626440',phoneBadgeClock='rbxassetid://105195846197897',
phoneBadgeClockFill='rbxassetid://76558752952090',phoneBadgePlus=
'rbxassetid://77530999977499',phoneBadgeWaveform='rbxassetid://82744515131009',
phoneBadgeWaveformFill='rbxassetid://115162205181132',phoneBubble=
'rbxassetid://107177706753542',phoneBubbleFill='rbxassetid://116143288406977',
phoneCircle='rbxassetid://99640263570255',phoneCircleFill=
'rbxassetid://111534598395128',phoneConnection='rbxassetid://107182975371124',
phoneConnectionFill='rbxassetid://132948841358108',phoneDown=
'rbxassetid://102456970457868',phoneDownCircle='rbxassetid://82910023145953',
phoneDownCircleFill='rbxassetid://72377511837884',phoneDownFill=
'rbxassetid://86552310564370',phoneDownWavesLeftAndRight=
'rbxassetid://136971996615575',phoneFill='rbxassetid://120429135463665',
phoneFillBadgeCheckmark='rbxassetid://115261691430286',phoneFillBadgePlus=
'rbxassetid://87819134346668',phonePause='rbxassetid://134150100031688',
phonePauseCircle='rbxassetid://110785714836445',phonePauseCircleFill=
'rbxassetid://78369532938975',phonePauseFill='rbxassetid://95822352892272',photo
='rbxassetid://132914683561588',photoArtframe='rbxassetid://87277781880011',
photoArtframeCircle='rbxassetid://130558529142621',photoArtframeCircleFill=
'rbxassetid://137928811461182',photoBadgeArrowDown=
'rbxassetid://111884951858150',photoBadgeArrowDownFill=
'rbxassetid://107871390721167',photoBadgeCheckmark='rbxassetid://87641114310982'
,photoBadgeCheckmarkFill='rbxassetid://135388635005016',
photoBadgeExclamationmark='rbxassetid://85889142841805',
photoBadgeExclamationmarkFill='rbxassetid://70564106880729',
photoBadgeMagnifyingglass='rbxassetid://135894823011821',
photoBadgeMagnifyingglassFill='rbxassetid://104248787134254',photoBadgePlus=
'rbxassetid://139218119153470',photoBadgePlusFill='rbxassetid://137533733758015'
,photoBadgeShieldExclamationmark='rbxassetid://93485639865954',
photoBadgeShieldExclamationmarkFill='rbxassetid://106649923225765',photoCircle=
'rbxassetid://82562621732217',photoCircleFill='rbxassetid://94004054038412',
photoFill='rbxassetid://111680668639782',photoFillOnRectangleFill=
'rbxassetid://139880248650794',photoOnRectangle='rbxassetid://74009493246173',
photoOnRectangleAngled='rbxassetid://78929588928496',photoOnRectangleAngledFill=
'rbxassetid://116615960255503',photoStack='rbxassetid://116744098593728',
photoStackFill='rbxassetid://136351647084409',photoTrianglebadgeExclamationmark=
'rbxassetid://127380965749556',photoTrianglebadgeExclamationmarkFill=
'rbxassetid://138953418202254',photoTv='rbxassetid://83951502842716',pi=
'rbxassetid://137262054651372',piCircle='rbxassetid://135373869294798',
piCircleFill='rbxassetid://120888427088049',piSquare=
'rbxassetid://87692915899283',piSquareFill='rbxassetid://134420038676982',
pianokeys='rbxassetid://100398610027172',pianokeysInverse=
'rbxassetid://79698280620441',pill='rbxassetid://126278443123311',pillCircle=
'rbxassetid://113470872116477',pillCircleFill='rbxassetid://102134863235143',
pillFill='rbxassetid://118865334913811',pills='rbxassetid://135654600545618',
pillsCircle='rbxassetid://101748290464454',pillsCircleFill=
'rbxassetid://83035294003188',pillsFill='rbxassetid://80480569153430',pin=
'rbxassetid://134143049313259',pinCircle='rbxassetid://140386216854767',
pinCircleFill='rbxassetid://125997437793325',pinFill=
'rbxassetid://105480877942834',pinSlash='rbxassetid://133152106066233',
pinSlashFill='rbxassetid://108270742635671',pinSquare=
'rbxassetid://96954048377270',pinSquareFill='rbxassetid://119024645426263',pip=
'rbxassetid://71575912606161',pipEnter='rbxassetid://128947069900942',pipExit=
'rbxassetid://100796125872672',pipFill='rbxassetid://124361284867478',pipRemove=
'rbxassetid://124134881366416',pipSwap='rbxassetid://108274050795309',
pipeAndDrop='rbxassetid://138939198499930',pipeAndDropFill=
'rbxassetid://95117828700088',placeholdertextFill='rbxassetid://96792035090493',
platter2FilledIpad='rbxassetid://128464213678375',platter2FilledIpadLandscape=
'rbxassetid://72335641279980',platter2FilledIphone=
'rbxassetid://137441342349837',platter2FilledIphoneLandscape=
'rbxassetid://85490241202606',platterBottomApplewatchCase=
'rbxassetid://89203668651377',platterFilledBottomAndArrowDownIphone=
'rbxassetid://78340878366169',platterFilledBottomApplewatchCase=
'rbxassetid://117063618828962',platterFilledBottomIphone=
'rbxassetid://89570583999672',platterFilledTopAndArrowUpIphone=
'rbxassetid://140598804745662',platterFilledTopApplewatchCase=
'rbxassetid://107739762615230',platterFilledTopIphone=
'rbxassetid://103028129852720',platterTopApplewatchCase=
'rbxassetid://127796874000587',play='rbxassetid://128461418943884',playCircle=
'rbxassetid://87454676201433',playCircleFill='rbxassetid://124194494139839',
playDesktopcomputer='rbxassetid://74705756726462',playDiamond=
'rbxassetid://131173183307365',playDiamondFill='rbxassetid://78111564875160',
playDisplay='rbxassetid://136301237559742',playFill=
'rbxassetid://74081916085124',playHouse='rbxassetid://74331836079552',
playHouseFill='rbxassetid://70509927496555',playLaptopcomputer=
'rbxassetid://112462416731590',playRectangle='rbxassetid://132181670569066',
playRectangleFill='rbxassetid://123039425293555',playRectangleOnRectangle=
'rbxassetid://91792326674527',playRectangleOnRectangleCircle=
'rbxassetid://99863288190795',playRectangleOnRectangleCircleFill=
'rbxassetid://139424729084085',playRectangleOnRectangleFill=
'rbxassetid://103121137803119',playSlash='rbxassetid://82231292976761',
playSlashFill='rbxassetid://74138387205614',playSquare=
'rbxassetid://99287717986788',playSquareFill='rbxassetid://100136882189765',
playSquareStack='rbxassetid://136134360831800',playSquareStackFill=
'rbxassetid://77854517062047',playTv='rbxassetid://127415500882482',playTvFill=
'rbxassetid://124672671078352',playpause='rbxassetid://132431310473376',
playpauseCircle='rbxassetid://72027567560609',playpauseCircleFill=
'rbxassetid://118948449910159',playpauseFill='rbxassetid://107001358735898',
playstationLogo='rbxassetid://101885651661801',plus=
'rbxassetid://104140268501180',plusApp='rbxassetid://134819696943007',
plusAppFill='rbxassetid://139827794242362',plusArrowTriangleheadClockwise=
'rbxassetid://81474708153460',plusArrowTriangleheadCounterclockwise=
'rbxassetid://90333321199077',plusBubble='rbxassetid://128128287086136',
plusBubbleFill='rbxassetid://88837705212786',plusCapsule=
'rbxassetid://82351860129396',plusCapsuleFill='rbxassetid://104771688220153',
plusCircle='rbxassetid://134903849508497',plusCircleDashed=
'rbxassetid://119427886715979',plusCircleFill='rbxassetid://126835916552120',
plusDiamond='rbxassetid://134706332882585',plusDiamondFill=
'rbxassetid://72471945998883',plusForwardslashMinus=
'rbxassetid://133024001773788',plusMagnifyingglass='rbxassetid://82229255785570'
,plusMessage='rbxassetid://139025440106833',plusMessageFill=
'rbxassetid://114656782830996',plusMinusCapsule='rbxassetid://95862408206488',
plusMinusCapsuleFill='rbxassetid://137433402562537',plusRectangle=
'rbxassetid://89928096593027',plusRectangleFill='rbxassetid://123873894242124',
plusRectangleFillOnRectangleFill='rbxassetid://84851475351254',
plusRectangleOnFolder='rbxassetid://135314696846977',plusRectangleOnFolderFill=
'rbxassetid://113831084139629',plusRectangleOnRectangle=
'rbxassetid://89954508073842',plusRectanglePortrait=
'rbxassetid://88469415424027',plusRectanglePortraitFill=
'rbxassetid://88043287673951',plusSquare='rbxassetid://132384125062898',
plusSquareDashed='rbxassetid://117358731219699',plusSquareFill=
'rbxassetid://105523739695601',plusSquareFillOnSquareFill=
'rbxassetid://102251470244460',plusSquareOnSquare='rbxassetid://112818981162820'
,plusViewfinder='rbxassetid://84219920382349',plusminus=
'rbxassetid://131496757526861',plusminusCircle='rbxassetid://75924435734916',
plusminusCircleFill='rbxassetid://139932340069454',
point3ConnectedTrianglepathDotted='rbxassetid://128994831109851',
point3FilledConnectedTrianglepathDotted='rbxassetid://87411273022672',
pointBottomleftFilledForwardToPointToprightScurvepath=
'rbxassetid://72345610995933',pointBottomleftForwardToArrowTriangleScurvepath=
'rbxassetid://121105380488921',
pointBottomleftForwardToArrowTriangleScurvepathFill=
'rbxassetid://86439950360839',
pointBottomleftForwardToArrowTriangleUturnScurvepath=
'rbxassetid://94608869275416',
pointBottomleftForwardToArrowTriangleUturnScurvepathFill=
'rbxassetid://127677527213790',
pointBottomleftForwardToPointToprightFilledScurvepath=
'rbxassetid://78467837682881',pointBottomleftForwardToPointToprightScurvepath=
'rbxassetid://105949443136809',
pointBottomleftForwardToPointToprightScurvepathFill=
'rbxassetid://90155416426752',pointForwardToPointCapsulepath=
'rbxassetid://79088115694851',pointForwardToPointCapsulepathFill=
'rbxassetid://133249842443694',pointTopleftDownToPointBottomrightCurvepath=
'rbxassetid://96359498330738',pointTopleftDownToPointBottomrightCurvepathFill=
'rbxassetid://131034155006095',pointTopleftDownToPointBottomrightFilledCurvepath
='rbxassetid://109330439433857',
pointTopleftFilledDownToPointBottomrightCurvepath='rbxassetid://119244357459528'
,pointToprightArrowTriangleBackwardToPointBottomleftFilledScurvepath=
'rbxassetid://125761722930816',
pointToprightArrowTriangleBackwardToPointBottomleftScurvepath=
'rbxassetid://101374675671818',
pointToprightArrowTriangleBackwardToPointBottomleftScurvepathFill=
'rbxassetid://95471389312772',
pointToprightFilledArrowTriangleBackwardToPointBottomleftScurvepath=
'rbxassetid://106008918139871',pointerArrow='rbxassetid://93575391711601',
pointerArrowAndSquareOnSquareDashed='rbxassetid://112982475519464',
pointerArrowClick='rbxassetid://79734702283129',pointerArrowClick2=
'rbxassetid://140079580041973',pointerArrowClickBadgeClock=
'rbxassetid://87250670163722',pointerArrowIpad='rbxassetid://98232849648450',
pointerArrowIpadAndSquareOnSquareDashed='rbxassetid://108327718703042',
pointerArrowIpadRays='rbxassetid://137810650560332',pointerArrowIpadSlash=
'rbxassetid://82866450058915',pointerArrowIpadSlashSquare=
'rbxassetid://84816174673121',pointerArrowIpadSlashSquareFill=
'rbxassetid://75197308300656',pointerArrowIpadSquare=
'rbxassetid://82086279301281',pointerArrowIpadSquareFill=
'rbxassetid://128704735814595',pointerArrowMotionlines=
'rbxassetid://82915304520768',pointerArrowMotionlinesClick=
'rbxassetid://120030717856082',pointerArrowRays='rbxassetid://122560061254398',
pointerArrowSlash='rbxassetid://115758764584094',pointerArrowSlashSquare=
'rbxassetid://94514670924898',pointerArrowSlashSquareFill=
'rbxassetid://90831995454066',pointerArrowSquare='rbxassetid://123890299712468',
pointerArrowSquareFill='rbxassetid://118743928429611',polishzlotysign=
'rbxassetid://71190576997998',
polishzlotysignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://139116746882232',polishzlotysignBankBuilding=
'rbxassetid://103554770878168',polishzlotysignBankBuildingFill=
'rbxassetid://100219158970095',polishzlotysignCircle=
'rbxassetid://133425103954783',polishzlotysignCircleFill=
'rbxassetid://85302846852426',polishzlotysignGaugeChartLefthalfRighthalf=
'rbxassetid://112861300466078',
polishzlotysignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://91379228929120',polishzlotysignRing='rbxassetid://115900998535144'
,polishzlotysignRingDashed='rbxassetid://133083266308972',polishzlotysignSquare=
'rbxassetid://116010000718053',polishzlotysignSquareFill=
'rbxassetid://126842829605701',popcorn='rbxassetid://106164924042161',
popcornCircle='rbxassetid://132014547567987',popcornCircleFill=
'rbxassetid://70873676213803',popcornFill='rbxassetid://133726972459236',power=
'rbxassetid://91472904792853',powerCircle='rbxassetid://128963948777063',
powerCircleFill='rbxassetid://88039046868989',powerDotted=
'rbxassetid://129852471510614',powercord='rbxassetid://101999056711715',
powercordFill='rbxassetid://94896872366691',powermeter=
'rbxassetid://102108395105231',poweroff='rbxassetid://98968411908379',poweron=
'rbxassetid://91641740625722',poweroutletStrip='rbxassetid://73585415920677',
poweroutletStripFill='rbxassetid://74011653309219',poweroutletTypeA=
'rbxassetid://73898196043019',poweroutletTypeAFill=
'rbxassetid://126838690734726',poweroutletTypeASquare=
'rbxassetid://100201655940379',poweroutletTypeASquareFill=
'rbxassetid://134442831578984',poweroutletTypeB='rbxassetid://120104867205082',
poweroutletTypeBFill='rbxassetid://102950626262427',poweroutletTypeBSquare=
'rbxassetid://126307738972122',poweroutletTypeBSquareFill=
'rbxassetid://114873968799324',poweroutletTypeC='rbxassetid://98862353177781',
poweroutletTypeCFill='rbxassetid://79114190266484',poweroutletTypeCSquare=
'rbxassetid://108182409003389',poweroutletTypeCSquareFill=
'rbxassetid://105015853211076',poweroutletTypeD='rbxassetid://78983099018117',
poweroutletTypeDFill='rbxassetid://131871506048623',poweroutletTypeDSquare=
'rbxassetid://78796990769278',poweroutletTypeDSquareFill=
'rbxassetid://117146065393423',poweroutletTypeE='rbxassetid://101410063610134',
poweroutletTypeEFill='rbxassetid://119773723139439',poweroutletTypeESquare=
'rbxassetid://84827194983461',poweroutletTypeESquareFill=
'rbxassetid://131818068004254',poweroutletTypeF='rbxassetid://75994498593867',
poweroutletTypeFFill='rbxassetid://108147822804278',poweroutletTypeFSquare=
'rbxassetid://114669882203509',poweroutletTypeFSquareFill=
'rbxassetid://129347734091030',poweroutletTypeG='rbxassetid://130509534014794',
poweroutletTypeGFill='rbxassetid://73751279322201',poweroutletTypeGSquare=
'rbxassetid://132654111874788',poweroutletTypeGSquareFill=
'rbxassetid://139171546199909',poweroutletTypeH='rbxassetid://121221625495909',
poweroutletTypeHFill='rbxassetid://104469280742634',poweroutletTypeHSquare=
'rbxassetid://102349433186821',poweroutletTypeHSquareFill=
'rbxassetid://87225476098525',poweroutletTypeI='rbxassetid://108432173595940',
poweroutletTypeIFill='rbxassetid://90953576052611',poweroutletTypeISquare=
'rbxassetid://85563920583968',poweroutletTypeISquareFill=
'rbxassetid://92987652110826',poweroutletTypeJ='rbxassetid://126517587735560',
poweroutletTypeJFill='rbxassetid://70372330202631',poweroutletTypeJSquare=
'rbxassetid://108455386185985',poweroutletTypeJSquareFill=
'rbxassetid://110671250365058',poweroutletTypeK='rbxassetid://90986976673417',
poweroutletTypeKFill='rbxassetid://104105946842300',poweroutletTypeKSquare=
'rbxassetid://71665389391339',poweroutletTypeKSquareFill=
'rbxassetid://100252749143408',poweroutletTypeL='rbxassetid://102082292598917',
poweroutletTypeLFill='rbxassetid://95679765765332',poweroutletTypeLSquare=
'rbxassetid://101581018956257',poweroutletTypeLSquareFill=
'rbxassetid://108089600610800',poweroutletTypeM='rbxassetid://77038437139981',
poweroutletTypeMFill='rbxassetid://102565240968296',poweroutletTypeMSquare=
'rbxassetid://137482102637754',poweroutletTypeMSquareFill=
'rbxassetid://101061604726738',poweroutletTypeN='rbxassetid://131231933791747',
poweroutletTypeNFill='rbxassetid://122521914168552',poweroutletTypeNSquare=
'rbxassetid://88193045014774',poweroutletTypeNSquareFill=
'rbxassetid://117707236613750',poweroutletTypeO='rbxassetid://71518035241990',
poweroutletTypeOFill='rbxassetid://124355652039674',poweroutletTypeOSquare=
'rbxassetid://93155191747385',poweroutletTypeOSquareFill=
'rbxassetid://75876768217678',powerplug='rbxassetid://113915951601980',
powerplugFill='rbxassetid://72971139891393',powerplugPortrait=
'rbxassetid://134444701296189',powerplugPortraitFill=
'rbxassetid://129569799503764',powersleep='rbxassetid://136441993961962',printer
='rbxassetid://92726076996600',printerDotmatrix='rbxassetid://71926967169220',
printerDotmatrixFill='rbxassetid://87728661853490',
printerDotmatrixFilledAndPaper='rbxassetid://105425549423600',
printerDotmatrixFilledAndPaperInverse='rbxassetid://74443986062725',
printerDotmatrixInverse='rbxassetid://91372868092556',printerFill=
'rbxassetid://77630139933554',printerFilledAndPaper=
'rbxassetid://97682473483014',printerFilledAndPaperInverse=
'rbxassetid://137162835775605',printerInverse='rbxassetid://96106141032867',
progressIndicator='rbxassetid://89634242697334',projective=
'rbxassetid://73010755604065',purchased='rbxassetid://89342661938554',
purchasedCircle='rbxassetid://119930548891031',purchasedCircleFill=
'rbxassetid://125749909647263',puzzlepiece='rbxassetid://127623471300702',
puzzlepieceExtension='rbxassetid://106644636346231',puzzlepieceExtensionFill=
'rbxassetid://75203726915481',puzzlepieceFill='rbxassetid://117289958016840',
pyramid='rbxassetid://112564763709051',pyramidFill='rbxassetid://92297972398994'
,qCircle='rbxassetid://134479590621303',qCircleFill=
'rbxassetid://85104022920098',qSquare='rbxassetid://126798899208180',qSquareFill
='rbxassetid://131372232713091',qrcode='rbxassetid://135429731093760',
qrcodeViewfinder='rbxassetid://70376735626959',questionmark=
'rbxassetid://135728947505125',questionmarkApp='rbxassetid://125486303792695',
questionmarkAppDashed='rbxassetid://93908191503686',questionmarkAppFill=
'rbxassetid://132390651792916',questionmarkBubble='rbxassetid://79680750661243',
questionmarkBubbleFill='rbxassetid://109480620904091',questionmarkCircle=
'rbxassetid://106563268903746',questionmarkCircleDashed=
'rbxassetid://90578083008627',questionmarkCircleFill=
'rbxassetid://84091622533619',questionmarkDiamond='rbxassetid://133039366755179'
,questionmarkDiamondFill='rbxassetid://96713509421435',questionmarkFolder=
'rbxassetid://123509903209077',questionmarkFolderFill=
'rbxassetid://109535614084769',questionmarkKeyFilled=
'rbxassetid://115154856009498',questionmarkMessage=
'rbxassetid://120735530943822',questionmarkMessageFill=
'rbxassetid://138648428289642',questionmarkSquare='rbxassetid://80342776780001',
questionmarkSquareDashed='rbxassetid://100367436719082',questionmarkSquareFill=
'rbxassetid://76990513345923',questionmarkTextPage='rbxassetid://77522269508702'
,questionmarkTextPageFill='rbxassetid://74250116725322',questionmarkVideo=
'rbxassetid://96965650538855',questionmarkVideoFill=
'rbxassetid://102872787704052',quoteBubble='rbxassetid://120785470678014',
quoteBubbleFill='rbxassetid://134548894341595',quoteClosing=
'rbxassetid://128300262716157',quoteOpening='rbxassetid://85648900225966',
quotelevel='rbxassetid://133835140047628',r1ButtonRoundedbottomHorizontal=
'rbxassetid://73494380889514',r1ButtonRoundedbottomHorizontalFill=
'rbxassetid://87732102079281',r1Circle='rbxassetid://135769834088860',
r1CircleFill='rbxassetid://130502350729327',r2ButtonAngledtopVerticalRight=
'rbxassetid://133768730605538',r2ButtonAngledtopVerticalRightFill=
'rbxassetid://88773533237354',r2ButtonRoundedtopHorizontal=
'rbxassetid://98251601517278',r2ButtonRoundedtopHorizontalFill=
'rbxassetid://106192967203243',r2Circle='rbxassetid://106631267824223',
r2CircleFill='rbxassetid://132126702469862',r3ButtonAngledbottomHorizontalRight=
'rbxassetid://137304943113639',r3ButtonAngledbottomHorizontalRightFill=
'rbxassetid://89807708696162',r4ButtonHorizontal='rbxassetid://101176118558083',
r4ButtonHorizontalFill='rbxassetid://111110114987717',
rButtonRoundedbottomHorizontal='rbxassetid://106791314037092',
rButtonRoundedbottomHorizontalFill='rbxassetid://127088507444504',rCircle=
'rbxassetid://100474397953607',rCircleFill='rbxassetid://109515288026300',
rJoystick='rbxassetid://82799323747888',rJoystickFill=
'rbxassetid://88376161432211',rJoystickPressDown='rbxassetid://130205975134988',
rJoystickPressDownFill='rbxassetid://82709360617451',rJoystickTiltDown=
'rbxassetid://125350323338775',rJoystickTiltDownFill=
'rbxassetid://122451980946728',rJoystickTiltLeft='rbxassetid://100163992653880',
rJoystickTiltLeftFill='rbxassetid://126371751528008',rJoystickTiltRight=
'rbxassetid://73216566650577',rJoystickTiltRightFill=
'rbxassetid://95154512055976',rJoystickTiltUp='rbxassetid://89422740003979',
rJoystickTiltUpFill='rbxassetid://124671519494711',rSquare=
'rbxassetid://71910946326643',rSquareFill='rbxassetid://93196796932773',
rSquareOnSquare='rbxassetid://107811193096025',rSquareOnSquareFill=
'rbxassetid://113609306294519',radio='rbxassetid://83922658753052',radioFill=
'rbxassetid://122048912816887',rainbow='rbxassetid://91453713893762',rays=
'rbxassetid://82549830905060',rbButtonRoundedbottomHorizontal=
'rbxassetid://99388233415918',rbButtonRoundedbottomHorizontalFill=
'rbxassetid://115801079364851',rbCircle='rbxassetid://138035345745553',
rbCircleFill='rbxassetid://101169325937487',receipt=
'rbxassetid://76381361847492',receiptFill='rbxassetid://89891989598979',
recordCircle='rbxassetid://108217106941598',recordCircleFill=
'rbxassetid://105698081236112',recordingtape='rbxassetid://127308726768030',
recordingtapeCircle='rbxassetid://104143200089711',recordingtapeCircleFill=
'rbxassetid://80198600120854',rectangle='rbxassetid://111414459754261',
rectangle2Swap='rbxassetid://131330634853965',rectangle3Group=
'rbxassetid://135787395657285',rectangle3GroupBubble=
'rbxassetid://116160459807032',rectangle3GroupBubbleFill=
'rbxassetid://139621481371395',rectangle3GroupDashed=
'rbxassetid://110904729324036',rectangle3GroupFill='rbxassetid://93139300368934'
,rectangleAndArrowUpRightAndArrowDownLeft='rbxassetid://93638105367907',
rectangleAndArrowUpRightAndArrowDownLeftSlash='rbxassetid://106369518263199',
rectangleAndHandPointUpLeft='rbxassetid://93683011357377',
rectangleAndHandPointUpLeftFill='rbxassetid://99025075004423',
rectangleAndHandPointUpLeftFilled='rbxassetid://76034474354386',
rectangleAndPaperclip='rbxassetid://105337301519485',
rectangleAndPencilAndEllipsis='rbxassetid://78563329334131',
rectangleAndTextMagnifyingglass='rbxassetid://127177835398113',
rectangleArrowtriangle2Inward='rbxassetid://138600951302016',
rectangleArrowtriangle2Outward='rbxassetid://136346043617802',
rectangleBadgeCheckmark='rbxassetid://72076028531820',rectangleBadgeMinus=
'rbxassetid://102402218146653',rectangleBadgePersonCrop=
'rbxassetid://70527611658257',rectangleBadgePlus='rbxassetid://106486906660779',
rectangleBadgeXmark='rbxassetid://108083111117375',rectangleBottomhalfFilled=
'rbxassetid://101103984667014',rectangleCompressVertical=
'rbxassetid://121411068286936',rectangleConnectedToLineBelow=
'rbxassetid://77423923606068',rectangleDashed='rbxassetid://138713016735236',
rectangleDashedAndPaperclip='rbxassetid://110455441885522',
rectangleDashedBadgeRecord='rbxassetid://128289633292737',
rectangleExpandDiagonal='rbxassetid://122288568531399',rectangleExpandVertical=
'rbxassetid://115245648914946',rectangleFill='rbxassetid://130588385351314',
rectangleFillBadgeCheckmark='rbxassetid://101292450070677',
rectangleFillBadgeMinus='rbxassetid://87052252529460',
rectangleFillBadgePersonCrop='rbxassetid://79555531925800',
rectangleFillBadgePlus='rbxassetid://78893754793162',rectangleFillBadgeXmark=
'rbxassetid://103536021556291',rectangleFillOnRectangleAngledFill=
'rbxassetid://91215625396644',rectangleFillOnRectangleFill=
'rbxassetid://138672467195296',rectangleFilledAndHandPointUpLeft=
'rbxassetid://129165814821096',rectangleGrid1x2='rbxassetid://90808025440357',
rectangleGrid1x2Fill='rbxassetid://73911101625046',rectangleGrid1x3=
'rbxassetid://117353042982000',rectangleGrid1x3Fill=
'rbxassetid://111448923249339',rectangleGrid2x2='rbxassetid://92889258947698',
rectangleGrid2x2Fill='rbxassetid://79589884272899',rectangleGrid3x1=
'rbxassetid://76689994608928',rectangleGrid3x1Fill=
'rbxassetid://131318740621070',rectangleGrid3x2='rbxassetid://137686973180621',
rectangleGrid3x2Fill='rbxassetid://76899837809257',rectangleGrid3x3=
'rbxassetid://111445407298994',rectangleGrid3x3Fill=
'rbxassetid://117660783834604',rectangleLandscapeRotate=
'rbxassetid://92428477483439',rectangleLandscapeRotateSlash=
'rbxassetid://82008920679309',rectangleLeadinghalfFilled=
'rbxassetid://79972096403571',rectangleLefthalfFilled=
'rbxassetid://131457794136852',rectangleOnRectangle=
'rbxassetid://125190929833969',rectangleOnRectangleAngled=
'rbxassetid://122398141357009',rectangleOnRectangleBadgeGearshape=
'rbxassetid://101252695124574',rectangleOnRectangleButtonAngledtopVerticalLeft=
'rbxassetid://124890917881545',
rectangleOnRectangleButtonAngledtopVerticalLeftFill=
'rbxassetid://122574969411469',rectangleOnRectangleCircle=
'rbxassetid://73017118558797',rectangleOnRectangleCircleFill=
'rbxassetid://106477109606197',rectangleOnRectangleDashed=
'rbxassetid://100408401861363',rectangleOnRectangleSlash=
'rbxassetid://77613589607929',rectangleOnRectangleSlashCircle=
'rbxassetid://91428157222160',rectangleOnRectangleSlashCircleFill=
'rbxassetid://140066340357199',rectangleOnRectangleSlashFill=
'rbxassetid://79680969346171',rectangleOnRectangleSquare=
'rbxassetid://71711185277015',rectangleOnRectangleSquareFill=
'rbxassetid://80274524367727',rectanglePatternCheckered=
'rbxassetid://107724057059604',rectanglePortrait='rbxassetid://125236374031015',
rectanglePortraitAndArrowForward='rbxassetid://120445430817911',
rectanglePortraitAndArrowForwardFill='rbxassetid://91657691983927',
rectanglePortraitAndArrowRight='rbxassetid://78586132872195',
rectanglePortraitAndArrowRightFill='rbxassetid://100165849200729',
rectanglePortraitArrowtriangle2Inward='rbxassetid://140269657314813',
rectanglePortraitArrowtriangle2Outward='rbxassetid://137195383116487',
rectanglePortraitBadgePlus='rbxassetid://98290274050547',
rectanglePortraitBadgePlusFill='rbxassetid://122337836606239',
rectanglePortraitBottomhalfFilled='rbxassetid://114165508753177',
rectanglePortraitFill='rbxassetid://98444426893441',
rectanglePortraitLefthalfFilled='rbxassetid://118614403436193',
rectanglePortraitOnRectanglePortrait='rbxassetid://88124841316261',
rectanglePortraitOnRectanglePortraitAngled='rbxassetid://100172422875638',
rectanglePortraitOnRectanglePortraitAngledFill='rbxassetid://131829103874258',
rectanglePortraitOnRectanglePortraitFill='rbxassetid://90599203086952',
rectanglePortraitOnRectanglePortraitSlash='rbxassetid://91665771440270',
rectanglePortraitOnRectanglePortraitSlashFill='rbxassetid://109451249077103',
rectanglePortraitRighthalfFilled='rbxassetid://100066536343390',
rectanglePortraitRotate='rbxassetid://81490858477590',
rectanglePortraitRotateSlash='rbxassetid://114808604031742',
rectanglePortraitSlash='rbxassetid://72406543095141',rectanglePortraitSlashFill=
'rbxassetid://136630733879613',rectanglePortraitSplit2x1=
'rbxassetid://87323130284872',rectanglePortraitSplit2x1Fill=
'rbxassetid://85586482314976',rectanglePortraitSplit2x1Slash=
'rbxassetid://118538465517234',rectanglePortraitSplit2x1SlashFill=
'rbxassetid://103708519113694',rectanglePortraitTophalfFilled=
'rbxassetid://108433047247888',rectangleRatio16To9=
'rbxassetid://137417821446334',rectangleRatio16To9Fill=
'rbxassetid://88975270022668',rectangleRatio3To4='rbxassetid://80074563926947',
rectangleRatio3To4Fill='rbxassetid://93688722112538',rectangleRatio4To3=
'rbxassetid://113646253383623',rectangleRatio4To3Fill=
'rbxassetid://118821190872382',rectangleRatio9To16='rbxassetid://78790871575968'
,rectangleRatio9To16Fill='rbxassetid://86914887040905',rectangleRighthalfFilled=
'rbxassetid://114536690093297',rectangleSlash='rbxassetid://93912868038495',
rectangleSlashFill='rbxassetid://125060844525663',rectangleSplit1x2=
'rbxassetid://78612147332368',rectangleSplit1x2Fill=
'rbxassetid://80761667288444',rectangleSplit2x1='rbxassetid://119372955276022',
rectangleSplit2x1Fill='rbxassetid://139921639891469',rectangleSplit2x1Slash=
'rbxassetid://104484575664164',rectangleSplit2x1SlashFill=
'rbxassetid://114315803976014',rectangleSplit2x2='rbxassetid://83495194872523',
rectangleSplit2x2Fill='rbxassetid://114784847338074',rectangleSplit3x1=
'rbxassetid://105846009511841',rectangleSplit3x1Fill=
'rbxassetid://113328142141984',rectangleSplit3x3='rbxassetid://78793707576857',
rectangleSplit3x3Fill='rbxassetid://78131312150919',rectangleStack=
'rbxassetid://105605876322301',rectangleStackBadgeMinus=
'rbxassetid://127965533772535',rectangleStackBadgePersonCrop=
'rbxassetid://129251589155547',rectangleStackBadgePersonCropFill=
'rbxassetid://79977200721454',rectangleStackBadgePlay=
'rbxassetid://103484646951126',rectangleStackBadgePlayFill=
'rbxassetid://74796728731284',rectangleStackBadgePlus=
'rbxassetid://79107569318116',rectangleStackFill='rbxassetid://135855303627369',
rectangleStackFillBadgeMinus='rbxassetid://107768535623331',
rectangleStackFillBadgePlus='rbxassetid://97606185836694',rectangleStackSlash=
'rbxassetid://104855023839912',rectangleStackSlashFill=
'rbxassetid://94713737257399',rectangleTophalfFilled=
'rbxassetid://116794907916061',rectangleTrailinghalfFilled=
'rbxassetid://116099294996666',refrigerator='rbxassetid://115470198294720',
refrigeratorFill='rbxassetid://91481483660716',['repeat']=
'rbxassetid://89312130153366',repeat1='rbxassetid://95914998265758',
repeat1Circle='rbxassetid://125048734108902',repeat1CircleFill=
'rbxassetid://103291311712495',repeatBadgeXmark='rbxassetid://136313092066440',
repeatCircle='rbxassetid://103368260994746',repeatCircleFill=
'rbxassetid://75689548597847',restart='rbxassetid://79478375893990',
restartCircle='rbxassetid://74213777320248',restartCircleFill=
'rbxassetid://93709981958260',retarderBrakesignal='rbxassetid://116812543667964'
,retarderBrakesignalAndExclamationmark='rbxassetid://128582163780524',
retarderBrakesignalSlash='rbxassetid://91774982651852',['return']=
'rbxassetid://93686227671158',returnLeft='rbxassetid://110666344633227',
returnRight='rbxassetid://125304385375369',rhombus=
'rbxassetid://130322524489833',rhombusFill='rbxassetid://137003561050469',
richtextPage='rbxassetid://101913089792940',richtextPageFill=
'rbxassetid://120660865942330',right='rbxassetid://93581059929312',rightCircle=
'rbxassetid://126673356006020',rightCircleFill='rbxassetid://107888523128870',
righttriangle='rbxassetid://98781907340244',righttriangleFill=
'rbxassetid://97751299193494',righttriangleSplitDiagonal=
'rbxassetid://140267826439171',righttriangleSplitDiagonalFill=
'rbxassetid://134486346049833',ring='rbxassetid://134891574217355',ringDashed=
'rbxassetid://79016816094406',rmButtonHorizontal='rbxassetid://112649649945799',
rmButtonHorizontalFill='rbxassetid://101555031791001',
roadLaneArrowtriangle2Inward='rbxassetid://83028812738091',
roadLaneArrowtriangle2Outward='rbxassetid://125107735583240',roadLanes=
'rbxassetid://121827579804737',roadLanesCurvedLeft=
'rbxassetid://114689746540833',roadLanesCurvedRight=
'rbxassetid://76090752203397',roboticVacuum='rbxassetid://85432635849466',
roboticVacuumAndArrowtriangleUp='rbxassetid://99360183176046',
roboticVacuumAndArrowtriangleUpFill='rbxassetid://133281032251829',
roboticVacuumAndEllipsis='rbxassetid://133526596908702',
roboticVacuumAndEllipsisFill='rbxassetid://71988250367062',roboticVacuumFill=
'rbxassetid://129505593002521',rollerShadeClosed='rbxassetid://104900591917665',
rollerShadeOpen='rbxassetid://88571033999479',romanShadeClosed=
'rbxassetid://96918750802866',romanShadeOpen='rbxassetid://90499680966105',
rosette='rbxassetid://128397706826097',rotate3d='rbxassetid://79997216476659',
rotate3dCircle='rbxassetid://134023839176423',rotate3dCircleFill=
'rbxassetid://136024177936496',rotate3dFill='rbxassetid://140259573440265',
rotateLeft='rbxassetid://104293817458403',rotateLeftFill=
'rbxassetid://108834532920454',rotateRight='rbxassetid://101811576269464',
rotateRightFill='rbxassetid://132494268034794',
rsbButtonAngledbottomHorizontalRight='rbxassetid://104443343478623',
rsbButtonAngledbottomHorizontalRightFill='rbxassetid://105946161113872',
rtButtonRoundedtopHorizontal='rbxassetid://88197217150788',
rtButtonRoundedtopHorizontalFill='rbxassetid://137834814026503',rtCircle=
'rbxassetid://130736157262549',rtCircleFill='rbxassetid://90688963975051',
rublesign='rbxassetid://79995340276002',
rublesignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://107533533773481',rublesignBankBuilding=
'rbxassetid://112367554211189',rublesignBankBuildingFill=
'rbxassetid://74276645461175',rublesignCircle='rbxassetid://138616838615062',
rublesignCircleFill='rbxassetid://117918611348729',
rublesignGaugeChartLefthalfRighthalf='rbxassetid://121997111268342',
rublesignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://124825936849158',
rublesignRing='rbxassetid://102327958941047',rublesignRingDashed=
'rbxassetid://127403954235716',rublesignSquare='rbxassetid://93428290716501',
rublesignSquareFill='rbxassetid://91069416883880',rugbyball=
'rbxassetid://107813412868735',rugbyballCircle='rbxassetid://74520104438728',
rugbyballCircleFill='rbxassetid://132264267384386',rugbyballFill=
'rbxassetid://133697647276958',ruler='rbxassetid://137893325259884',rulerFill=
'rbxassetid://95614061471677',rupeesign='rbxassetid://109206009121524',
rupeesignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://128550816369153',rupeesignBankBuilding=
'rbxassetid://105737039771832',rupeesignBankBuildingFill=
'rbxassetid://131896695518623',rupeesignCircle='rbxassetid://131458084468081',
rupeesignCircleFill='rbxassetid://76182665186164',
rupeesignGaugeChartLefthalfRighthalf='rbxassetid://125393632929329',
rupeesignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://96777336576753',
rupeesignRing='rbxassetid://125467764440847',rupeesignRingDashed=
'rbxassetid://82381851316657',rupeesignSquare='rbxassetid://111461203852733',
rupeesignSquareFill='rbxassetid://108460282949877',sCircle=
'rbxassetid://70797943728324',sCircleFill='rbxassetid://114752832731487',sSquare
='rbxassetid://97768874847459',sSquareFill='rbxassetid://124722554149961',safari
='rbxassetid://76428111544714',safariFill='rbxassetid://85821469115818',sailboat
='rbxassetid://99246226977355',sailboatCircle='rbxassetid://92706155026002',
sailboatCircleFill='rbxassetid://119525831244370',sailboatFill=
'rbxassetid://125556225154215',scale3d='rbxassetid://116105033501936',scalemass=
'rbxassetid://117780975283623',scalemassFill='rbxassetid://78891902031658',
scanner='rbxassetid://73017296718236',scannerFill='rbxassetid://86721241098861',
scissors='rbxassetid://95513121521151',scissorsBadgeEllipsis=
'rbxassetid://116175702980810',scissorsCircle='rbxassetid://100442513150877',
scissorsCircleFill='rbxassetid://133071884128532',scooter=
'rbxassetid://106371037983152',scope='rbxassetid://114797558688010',screwdriver=
'rbxassetid://128552531928875',screwdriverFill='rbxassetid://111697095003710',
scribble='rbxassetid://73635938346366',scribbleVariable=
'rbxassetid://95857213844977',scroll='rbxassetid://100024126240372',scrollFill=
'rbxassetid://86513801307528',sdcard='rbxassetid://91999340306150',sdcardFill=
'rbxassetid://86816824579142',seal='rbxassetid://112968110857352',sealFill=
'rbxassetid://111595007269811',selectionPinInOut='rbxassetid://81834666710003',
sensor='rbxassetid://79957599284236',sensorFill='rbxassetid://100348356748640',
sensorRadiowavesLeftAndRight='rbxassetid://137434009722117',
sensorRadiowavesLeftAndRightFill='rbxassetid://106680582974812',
sensorTagRadiowavesForward='rbxassetid://106463263648802',
sensorTagRadiowavesForwardFill='rbxassetid://99279214867737',serverRack=
'rbxassetid://83940756291905',serviceDog='rbxassetid://139343512896351',
serviceDogFill='rbxassetid://81589591908524',shadow=
'rbxassetid://115420710489840',sharedwithyou='rbxassetid://98071581699327',
sharedwithyouCircle='rbxassetid://76114224177131',sharedwithyouCircleFill=
'rbxassetid://81557681633469',sharedwithyouSlash='rbxassetid://86347172828564',
shareplay='rbxassetid://102891055337180',shareplaySlash=
'rbxassetid://116971365339623',shazamLogo='rbxassetid://92839379188348',
shazamLogoFill='rbxassetid://103713552773129',shekelsign=
'rbxassetid://129156275836476',
shekelsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://88176105509519',shekelsignBankBuilding=
'rbxassetid://83980545208734',shekelsignBankBuildingFill=
'rbxassetid://75899516654392',shekelsignCircle='rbxassetid://118065137678244',
shekelsignCircleFill='rbxassetid://110241676766230',
shekelsignGaugeChartLefthalfRighthalf='rbxassetid://138077316594571',
shekelsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://106188539296043',
shekelsignRing='rbxassetid://96814236600555',shekelsignRingDashed=
'rbxassetid://77084151086437',shekelsignSquare='rbxassetid://98662725701428',
shekelsignSquareFill='rbxassetid://138075137740999',shield=
'rbxassetid://140526681233529',shieldFill='rbxassetid://124747829928806',
shieldLefthalfFilled='rbxassetid://117577138863097',
shieldLefthalfFilledBadgeCheckmark='rbxassetid://87003650517234',
shieldLefthalfFilledSlash='rbxassetid://135125468470118',
shieldLefthalfFilledTrianglebadgeExclamationmark='rbxassetid://72778955082789',
shieldPatternCheckered='rbxassetid://130283063693178',shieldRighthalfFilled=
'rbxassetid://121059176356852',shieldSlash='rbxassetid://110010335990680',
shieldSlashFill='rbxassetid://90727030243014',shift=
'rbxassetid://139605024762137',shiftFill='rbxassetid://103534834680447',
shippingbox='rbxassetid://135179382969903',shippingboxAndArrowBackward=
'rbxassetid://121360973310421',shippingboxAndArrowBackwardFill=
'rbxassetid://93727205953096',shippingboxCircle='rbxassetid://96682399196466',
shippingboxCircleFill='rbxassetid://132322216128885',shippingboxFill=
'rbxassetid://90240043893822',shoe='rbxassetid://70988953478341',shoe2=
'rbxassetid://103120492305654',shoe2Fill='rbxassetid://140691495305840',
shoeArrowTriangleheadUpAndDown='rbxassetid://127847462147663',
shoeArrowTriangleheadUpAndDownFill='rbxassetid://110267382636824',
shoeArrowTriangleheadUpRight='rbxassetid://84029339972591',
shoeArrowTriangleheadUpRightCircle='rbxassetid://130133214377534',
shoeArrowTriangleheadUpRightCircleFill='rbxassetid://83387140921529',
shoeArrowTriangleheadUpRightFill='rbxassetid://114661642297786',shoeCircle=
'rbxassetid://139385430751379',shoeCircleFill='rbxassetid://96913294618430',
shoeFill='rbxassetid://70447777963358',shoeprintsFill=
'rbxassetid://83128922492077',shower='rbxassetid://136336766208797',showerFill=
'rbxassetid://128574689734106',showerHandheld='rbxassetid://123682140353662',
showerHandheldFill='rbxassetid://105769933058151',showerSidejet=
'rbxassetid://79554964698952',showerSidejetFill='rbxassetid://127129458580502',
shuffle='rbxassetid://75346543378152',shuffleCircle=
'rbxassetid://116411175114787',shuffleCircleFill='rbxassetid://102012828566108',
sidebarLeading='rbxassetid://83956276332602',sidebarLeft=
'rbxassetid://71643705896266',sidebarRight='rbxassetid://114611117811607',
sidebarSquaresLeading='rbxassetid://126932130215814',sidebarSquaresLeft=
'rbxassetid://102411145840494',sidebarSquaresRight='rbxassetid://81074371398892'
,sidebarSquaresTrailing='rbxassetid://132148034874544',sidebarTrailing=
'rbxassetid://95429731716641',signature='rbxassetid://110131488283477',
signpostAndArrowtriangleUp='rbxassetid://97583682433894',
signpostAndArrowtriangleUpCircle='rbxassetid://108385973369296',
signpostAndArrowtriangleUpCircleFill='rbxassetid://107743240413148',
signpostAndArrowtriangleUpFill='rbxassetid://138825662345098',signpostLeft=
'rbxassetid://95412606669027',signpostLeftCircle='rbxassetid://115318963051502',
signpostLeftCircleFill='rbxassetid://91336762767303',signpostLeftFill=
'rbxassetid://75163090487583',signpostRight='rbxassetid://101774272755085',
signpostRightAndLeft='rbxassetid://113062367181841',signpostRightAndLeftCircle=
'rbxassetid://81815780687045',signpostRightAndLeftCircleFill=
'rbxassetid://89749102061487',signpostRightAndLeftFill=
'rbxassetid://72053416932561',signpostRightCircle='rbxassetid://128089922540621'
,signpostRightCircleFill='rbxassetid://81406314178274',signpostRightFill=
'rbxassetid://136784047816620',simcard='rbxassetid://102108051244372',simcard2=
'rbxassetid://138566470635829',simcard2Fill='rbxassetid://103016244826117',
simcardFill='rbxassetid://126517779550731',singaporedollarsign=
'rbxassetid://134448746581237',
singaporedollarsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://76846054562178',singaporedollarsignBankBuilding=
'rbxassetid://72931926178709',singaporedollarsignBankBuildingFill=
'rbxassetid://107456617296294',singaporedollarsignCircle=
'rbxassetid://112775243884034',singaporedollarsignCircleFill=
'rbxassetid://88834107058222',singaporedollarsignGaugeChartLefthalfRighthalf=
'rbxassetid://105134570441636',
singaporedollarsignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://119200364920688',singaporedollarsignRing=
'rbxassetid://120499586212229',singaporedollarsignRingDashed=
'rbxassetid://134361953001558',singaporedollarsignSquare=
'rbxassetid://137523797948046',singaporedollarsignSquareFill=
'rbxassetid://117230157948981',sink='rbxassetid://97332507094909',sinkFill=
'rbxassetid://119601343432289',siri='rbxassetid://78943861759065',skateboard=
'rbxassetid://96609489094400',skateboardFill='rbxassetid://125654589784907',skew
='rbxassetid://103633680634238',skis='rbxassetid://114314985218926',skisFill=
'rbxassetid://128694681935126',slashCircle='rbxassetid://91525074193799',
slashCircleFill='rbxassetid://113050340993198',sleep=
'rbxassetid://112657466251253',sleepCircle='rbxassetid://135948050894103',
sleepCircleFill='rbxassetid://110524174707079',
sliderHorizontal2ArrowTriangleheadCounterclockwise='rbxassetid://86778232183781'
,sliderHorizontal2RectangleAndArrowTrianglehead2ClockwiseRotate90=
'rbxassetid://86330070759013',sliderHorizontal2Square=
'rbxassetid://90937235818005',sliderHorizontal2SquareBadgeArrowDown=
'rbxassetid://110530322362077',sliderHorizontal2SquareOnSquare=
'rbxassetid://102145308436014',sliderHorizontal3='rbxassetid://99890330649872',
sliderHorizontalBelowCircleLefthalfFilled='rbxassetid://104764044327011',
sliderHorizontalBelowCircleLefthalfFilledInverse='rbxassetid://138896643212114',
sliderHorizontalBelowCircleRighthalfFilled='rbxassetid://115251627584565',
sliderHorizontalBelowCircleRighthalfFilledInverse='rbxassetid://83816451711529',
sliderHorizontalBelowRectangle='rbxassetid://119305687087086',
sliderHorizontalBelowSquareAndSquareFilled='rbxassetid://120455732453266',
sliderHorizontalBelowSquareFilledAndSquare='rbxassetid://129990694640165',
sliderHorizontalBelowSunMax='rbxassetid://105031304876055',sliderVertical3=
'rbxassetid://102020200694699',slowmo='rbxassetid://114262094447775',
smallcircleCircle='rbxassetid://120436203127403',smallcircleCircleFill=
'rbxassetid://102648410553101',smallcircleFilledCircle=
'rbxassetid://85691773230977',smallcircleFilledCircleFill=
'rbxassetid://111196996738405',smartphone='rbxassetid://93476228253050',smoke=
'rbxassetid://104871896251732',smokeCircle='rbxassetid://108737671657911',
smokeCircleFill='rbxassetid://129640575733880',smokeFill=
'rbxassetid://127452968050922',snowboard='rbxassetid://113780393933543',
snowboardFill='rbxassetid://108936879402105',snowflake=
'rbxassetid://125255611954484',snowflakeCircle='rbxassetid://113404635828886',
snowflakeCircleFill='rbxassetid://137890067722669',snowflakeRoadLane=
'rbxassetid://100143850770605',snowflakeRoadLaneDashed=
'rbxassetid://104817339834131',snowflakeSlash='rbxassetid://99651415315718',
soccerball='rbxassetid://125849468854224',soccerballCircle=
'rbxassetid://130263604545849',soccerballCircleFill=
'rbxassetid://119282850587959',soccerballCircleFillInverse=
'rbxassetid://112192357428946',soccerballCircleInverse=
'rbxassetid://74573317455595',soccerballInverse='rbxassetid://98858584469175',
sofa='rbxassetid://120600522494597',sofaFill='rbxassetid://114779564549333',sos=
'rbxassetid://84474540582122',sosCircle='rbxassetid://79680196200371',
sosCircleFill='rbxassetid://133944108925355',space='rbxassetid://88505792015757'
,sparkle='rbxassetid://105137821962797',sparkleMagnifyingglass=
'rbxassetid://103946109249635',sparkleTextClipboard=
'rbxassetid://110580783587021',sparkleTextClipboardFill=
'rbxassetid://106843999265230',sparkles='rbxassetid://105054419961789',sparkles2
='rbxassetid://101006703552517',sparklesRectangleStack=
'rbxassetid://86520437063065',sparklesRectangleStackFill=
'rbxassetid://130420912432593',sparklesSquareFilledOnSquare=
'rbxassetid://70460348597208',sparklesTv='rbxassetid://134275091244818',
sparklesTvFill='rbxassetid://82800085062329',spatialCapture=
'rbxassetid://127355928805920',spatialCaptureFill='rbxassetid://115385600235982'
,spatialCaptureOnHexagon='rbxassetid://105807064072492',
spatialCaptureOnHexagonFill='rbxassetid://98568195175603',spatialCaptureSlash=
'rbxassetid://83328140433280',spatialCaptureSlashFill=
'rbxassetid://77330821689586',speaker='rbxassetid://90795640862724',
speakerBadgeExclamationmark='rbxassetid://79417919763353',
speakerBadgeExclamationmarkFill='rbxassetid://101773223278790',speakerCircle=
'rbxassetid://79358452707141',speakerCircleFill='rbxassetid://80055212262386',
speakerFill='rbxassetid://97746085265210',speakerMinus=
'rbxassetid://87806168928121',speakerMinusFill='rbxassetid://82240551019132',
speakerPlus='rbxassetid://84033072891945',speakerPlusFill=
'rbxassetid://102724697463555',speakerSlash='rbxassetid://111943193498500',
speakerSlashCircle='rbxassetid://90600051448985',speakerSlashCircleFill=
'rbxassetid://130708719346289',speakerSlashFill='rbxassetid://110093423263690',
speakerSquare='rbxassetid://71945065645813',speakerSquareFill=
'rbxassetid://129912752069784',speakerTrianglebadgeExclamationmark=
'rbxassetid://98367643133076',speakerTrianglebadgeExclamationmarkFill=
'rbxassetid://139026865817721',speakerWave1='rbxassetid://76621154546819',
speakerWave1ArrowtrianglesUpRightDownLeft='rbxassetid://73074603671410',
speakerWave1Fill='rbxassetid://117491707887443',speakerWave2=
'rbxassetid://93687295077826',speakerWave2Bubble='rbxassetid://118881789849031',
speakerWave2BubbleFill='rbxassetid://106305154684153',speakerWave2Circle=
'rbxassetid://84575739119409',speakerWave2CircleFill=
'rbxassetid://85071023796255',speakerWave2Fill='rbxassetid://103180330131669',
speakerWave3='rbxassetid://79826224325031',speakerWave3Fill=
'rbxassetid://114293469707588',speakerZzz='rbxassetid://118545156089427',
speakerZzzFill='rbxassetid://86985126077561',spigot=
'rbxassetid://106805522407528',spigotFill='rbxassetid://99217504785092',
spoonServing='rbxassetid://138932624792540',sportscourt=
'rbxassetid://82512117398294',sportscourtCircle='rbxassetid://99070240252051',
sportscourtCircleFill='rbxassetid://74270844136365',sportscourtFill=
'rbxassetid://135388374191975',sprinkler='rbxassetid://129645897217574',
sprinklerAndDroplets='rbxassetid://102114964726064',sprinklerAndDropletsFill=
'rbxassetid://97896768650190',sprinklerFill='rbxassetid://73036232822178',square
='rbxassetid://85143053995767',square2Layers3d='rbxassetid://70552485257532',
square2Layers3dBottomFilled='rbxassetid://125761993163696',square2Layers3dFill=
'rbxassetid://124738920278180',square2Layers3dTopFilled=
'rbxassetid://136259102006947',square3Layers3d='rbxassetid://115210073684938',
square3Layers3dBottomFilled='rbxassetid://129811646195969',
square3Layers3dDownBackward='rbxassetid://72949225714356',
square3Layers3dDownForward='rbxassetid://135710811999897',
square3Layers3dDownLeft='rbxassetid://106845150399737',
square3Layers3dDownLeftSlash='rbxassetid://127231103569358',
square3Layers3dDownRight='rbxassetid://71437542849844',
square3Layers3dDownRightSlash='rbxassetid://76582107849526',
square3Layers3dMiddleFilled='rbxassetid://123108929754648',square3Layers3dSlash=
'rbxassetid://101399839734504',square3Layers3dTopFilled=
'rbxassetid://106415948057755',squareAndArrowDown='rbxassetid://128746411462402'
,squareAndArrowDownBadgeCheckmark='rbxassetid://130768898099008',
squareAndArrowDownBadgeCheckmarkFill='rbxassetid://86242132249455',
squareAndArrowDownBadgeClock='rbxassetid://121820372914588',
squareAndArrowDownBadgeClockFill='rbxassetid://72247714968114',
squareAndArrowDownBadgeXmark='rbxassetid://105432945173625',
squareAndArrowDownBadgeXmarkFill='rbxassetid://75948895538876',
squareAndArrowDownFill='rbxassetid://120212545963289',squareAndArrowDownOnSquare
='rbxassetid://119110082141361',squareAndArrowDownOnSquareFill=
'rbxassetid://110434202328008',squareAndArrowUp='rbxassetid://113313553903045',
squareAndArrowUpBadgeCheckmark='rbxassetid://89060462360490',
squareAndArrowUpBadgeCheckmarkFill='rbxassetid://87427475669342',
squareAndArrowUpBadgeClock='rbxassetid://132739866805226',
squareAndArrowUpBadgeClockFill='rbxassetid://91052085672226',
squareAndArrowUpCircle='rbxassetid://103969691300137',squareAndArrowUpCircleFill
='rbxassetid://76698142129351',squareAndArrowUpFill=
'rbxassetid://90828927970385',squareAndArrowUpOnSquare=
'rbxassetid://135435626478341',squareAndArrowUpOnSquareFill=
'rbxassetid://95336766785015',squareAndArrowUpTrianglebadgeExclamationmark=
'rbxassetid://109390466933337',squareAndArrowUpTrianglebadgeExclamationmarkFill=
'rbxassetid://139318666375380',squareAndAtRectangle=
'rbxassetid://119683592096853',squareAndAtRectangleFill=
'rbxassetid://104255435377085',squareAndLineVerticalAndSquare=
'rbxassetid://79431983646769',squareAndLineVerticalAndSquareFilled=
'rbxassetid://112081990601652',squareAndPencil='rbxassetid://76634037563084',
squareAndPencilCircle='rbxassetid://139505288481527',squareAndPencilCircleFill=
'rbxassetid://82248531304358',squareArrowtriangle4Outward=
'rbxassetid://77298189568568',squareBadgePlus='rbxassetid://98210383623230',
squareBadgePlusFill='rbxassetid://103356838075193',squareBottomhalfFilled=
'rbxassetid://96604220147547',squareCircle='rbxassetid://139790165393025',
squareCircleFill='rbxassetid://103079992812239',squareDashed=
'rbxassetid://119064141453799',squareDotted='rbxassetid://117586347327317',
squareFill='rbxassetid://89837132511355',squareFillAndLineVerticalAndSquareFill=
'rbxassetid://75144623179474',squareFillOnCircleFill=
'rbxassetid://115476599238356',squareFillOnSquareFill=
'rbxassetid://89417266423147',squareFillTextGrid1x2=
'rbxassetid://84290036715096',squareFilledAndLineVerticalAndSquare=
'rbxassetid://80885900269249',squareFilledOnSquare=
'rbxassetid://124428264818823',squareGrid2x2='rbxassetid://80913360698670',
squareGrid2x2Fill='rbxassetid://71760249952566',squareGrid3x1BelowLineGrid1x2=
'rbxassetid://81912688426584',squareGrid3x1BelowLineGrid1x2Fill=
'rbxassetid://119653016618376',squareGrid3x1FolderBadgePlus=
'rbxassetid://74842079191055',squareGrid3x1FolderFillBadgePlus=
'rbxassetid://106031789047089',squareGrid3x2='rbxassetid://97502417328341',
squareGrid3x2Fill='rbxassetid://95159780378426',squareGrid3x3=
'rbxassetid://87652573110584',squareGrid3x3BottomleftFilled=
'rbxassetid://130862064876074',squareGrid3x3BottommiddleFilled=
'rbxassetid://116581882016989',squareGrid3x3BottomrightFilled=
'rbxassetid://137824218288354',squareGrid3x3Fill='rbxassetid://110325541887257',
squareGrid3x3MiddleFilled='rbxassetid://99768140128642',
squareGrid3x3MiddleleftFilled='rbxassetid://131771722713881',
squareGrid3x3MiddlerightFilled='rbxassetid://128882572939518',
squareGrid3x3Square='rbxassetid://107787495576279',
squareGrid3x3SquareBadgeEllipsis='rbxassetid://96252060080671',
squareGrid3x3TopleftFilled='rbxassetid://111902279638097',
squareGrid3x3TopmiddleFilled='rbxassetid://100251003844223',
squareGrid3x3ToprightFilled='rbxassetid://77522429310417',squareGrid4x3Fill=
'rbxassetid://89822928143221',squareLefthalfFilled=
'rbxassetid://123727097279981',squareOnCircle='rbxassetid://87453442013043',
squareOnSquare='rbxassetid://112515729133848',squareOnSquareBadgePersonCrop=
'rbxassetid://81628150473526',squareOnSquareBadgePersonCropFill=
'rbxassetid://70798178911051',squareOnSquareDashed='rbxassetid://85708721830387'
,squareOnSquareIntersectionDashed='rbxassetid://123685576963261',
squareOnSquareSquareshapeControlhandles='rbxassetid://132317434182442',
squareResize='rbxassetid://103137389011632',squareResizeDown=
'rbxassetid://131580684994902',squareResizeUp='rbxassetid://96408134862696',
squareRighthalfFilled='rbxassetid://83773994148405',squareSlash=
'rbxassetid://121563515816803',squareSlashFill='rbxassetid://81337393217510',
squareSplit1x2='rbxassetid://102758119479068',squareSplit1x2Fill=
'rbxassetid://126457976074520',squareSplit2x1='rbxassetid://85495348203340',
squareSplit2x1Fill='rbxassetid://99719747307469',squareSplit2x2=
'rbxassetid://103048676495294',squareSplit2x2Fill='rbxassetid://91776792312073',
squareSplitBottomrightquarter='rbxassetid://78077560669550',
squareSplitBottomrightquarterFill='rbxassetid://103695791513241',
squareSplitDiagonal='rbxassetid://107073898601138',squareSplitDiagonal2x2=
'rbxassetid://87887098327053',squareSplitDiagonal2x2Fill=
'rbxassetid://115495101484518',squareSplitDiagonalFill=
'rbxassetid://123204849485732',squareStack='rbxassetid://112149539989443',
squareStack3dDownForward='rbxassetid://123371888588139',
squareStack3dDownForwardFill='rbxassetid://92818923054422',
squareStack3dDownRight='rbxassetid://126509104158127',squareStack3dDownRightFill
='rbxassetid://101922856349607',squareStack3dForwardDottedline=
'rbxassetid://77002442081347',squareStack3dForwardDottedlineFill=
'rbxassetid://136457639194171',squareStack3dUp='rbxassetid://117987207006038',
squareStack3dUpBadgeAutomatic='rbxassetid://135930328075691',
squareStack3dUpBadgeAutomaticFill='rbxassetid://113654146090095',
squareStack3dUpFill='rbxassetid://91370889810852',squareStack3dUpSlash=
'rbxassetid://115258770745856',squareStack3dUpSlashFill=
'rbxassetid://126902421297621',squareStack3dUpTrianglebadgeExclamationmark=
'rbxassetid://75728258130488',squareStack3dUpTrianglebadgeExclamationmarkFill=
'rbxassetid://94716024705571',squareStackFill='rbxassetid://122760509196742',
squareTextSquare='rbxassetid://130921034757762',squareTextSquareFill=
'rbxassetid://84685736764504',squareTophalfFilled='rbxassetid://104415472214123'
,squareroot='rbxassetid://122874159989395',squaresBelowRectangle=
'rbxassetid://102583434437834',squaresLeadingRectangle=
'rbxassetid://84658886266010',squaresLeadingRectangleFill=
'rbxassetid://77216416187205',squareshape='rbxassetid://108626932621362',
squareshapeControlhandlesOnSquareshapeControlhandles=
'rbxassetid://136325582686841',squareshapeDottedSquareshape=
'rbxassetid://92681355705894',squareshapeFill='rbxassetid://140350880119310',
squareshapeSplit2x2='rbxassetid://107381495625763',
squareshapeSplit2x2DottedInside='rbxassetid://137947623907113',
squareshapeSplit2x2DottedInsideAndOutside='rbxassetid://120474492600718',
squareshapeSplit2x2DottedOutside='rbxassetid://123897485566440',
squareshapeSplit3x3='rbxassetid://133278932515243',squareshapeSquareshapeDotted=
'rbxassetid://108989106976024',stairs='rbxassetid://70523530478444',star=
'rbxassetid://97208341574073',starBubble='rbxassetid://137118519724278',
starBubbleFill='rbxassetid://95375870183734',starCircle=
'rbxassetid://74436398890361',starCircleFill='rbxassetid://117124119701813',
starFill='rbxassetid://112524490690853',starHexagon=
'rbxassetid://94649353014438',starHexagonFill='rbxassetid://97287319969332',
starLeadinghalfFilled='rbxassetid://76971128862533',starSlash=
'rbxassetid://70849976350941',starSlashFill='rbxassetid://134310116619944',
starSquare='rbxassetid://91348274885593',starSquareFill=
'rbxassetid://100772579100177',starSquareOnSquare='rbxassetid://70718742076403',
starSquareOnSquareFill='rbxassetid://119810588488900',staroflife=
'rbxassetid://114798584744904',staroflifeCircle='rbxassetid://76564007357028',
staroflifeCircleFill='rbxassetid://111984257276107',staroflifeFill=
'rbxassetid://71371042350725',staroflifeShield='rbxassetid://103781038038265',
staroflifeShieldFill='rbxassetid://120953658795745',steeringwheel=
'rbxassetid://98041075523701',steeringwheelAndHands=
'rbxassetid://87829430123778',steeringwheelAndHeatWaves=
'rbxassetid://118659521340187',steeringwheelAndKey=
'rbxassetid://114365366703405',steeringwheelAndLiquidWave=
'rbxassetid://132962907493387',
steeringwheelArrowTriangleheadCounterclockwiseAndClockwise=
'rbxassetid://114349664849833',steeringwheelArrowtriangleLeft=
'rbxassetid://133696680147741',steeringwheelArrowtriangleRight=
'rbxassetid://119016823583713',steeringwheelBadgeExclamationmark=
'rbxassetid://138427420451609',steeringwheelBadgeLock=
'rbxassetid://126529278950442',steeringwheelCircle=
'rbxassetid://124168726734871',steeringwheelCircleFill=
'rbxassetid://107253978218132',steeringwheelExclamationmark=
'rbxassetid://136154239115325',steeringwheelRoadLane=
'rbxassetid://89255699549572',steeringwheelRoadLaneDashed=
'rbxassetid://132868959701894',steeringwheelSlash='rbxassetid://91448583789774',
sterlingsign='rbxassetid://126562532499500',
sterlingsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://136352701272619',sterlingsignBankBuilding=
'rbxassetid://129465260320590',sterlingsignBankBuildingFill=
'rbxassetid://89415549253328',sterlingsignCircle='rbxassetid://128090877950956',
sterlingsignCircleFill='rbxassetid://96577595539313',
sterlingsignGaugeChartLefthalfRighthalf='rbxassetid://74815105245464',
sterlingsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://90408777058185',
sterlingsignRing='rbxassetid://109328496049218',sterlingsignRingDashed=
'rbxassetid://126044081571443',sterlingsignSquare='rbxassetid://123909441953591'
,sterlingsignSquareFill='rbxassetid://97561315012730',stethoscope=
'rbxassetid://108847491450617',stethoscopeCircle='rbxassetid://112416231109184',
stethoscopeCircleFill='rbxassetid://133482297875986',stop=
'rbxassetid://132098862323602',stopCircle='rbxassetid://128321680998373',
stopCircleFill='rbxassetid://118901612585535',stopFill=
'rbxassetid://74225402177219',stopwatch='rbxassetid://98740179195407',
stopwatchFill='rbxassetid://107592823329819',storefront=
'rbxassetid://135841176957124',storefrontCircle='rbxassetid://74529585747704',
storefrontCircleFill='rbxassetid://82510167755966',storefrontFill=
'rbxassetid://129684177323455',stove='rbxassetid://117736045694658',stoveFill=
'rbxassetid://106652953751053',strikethrough='rbxassetid://119273162148826',
strikethroughDouble='rbxassetid://102575177328559',strokeLineDiagonal=
'rbxassetid://77560205356047',strokeLineDiagonalSlash=
'rbxassetid://140086402893267',stroller='rbxassetid://133514081157613',
strollerFill='rbxassetid://132666279884023',studentdesk=
'rbxassetid://81200616483866',suitClub='rbxassetid://115355448500067',
suitClubFill='rbxassetid://106423658416550',suitDiamond=
'rbxassetid://102316895916267',suitDiamondFill='rbxassetid://136303405954770',
suitHeart='rbxassetid://102805929221332',suitHeartFill=
'rbxassetid://122686479848611',suitSpade='rbxassetid://85616337997149',
suitSpadeFill='rbxassetid://88147851638314',suitcase=
'rbxassetid://87609836872373',suitcaseCart='rbxassetid://125186079383688',
suitcaseCartFill='rbxassetid://80277015090553',suitcaseCircle=
'rbxassetid://119900683591433',suitcaseCircleFill='rbxassetid://135347326350559'
,suitcaseFill='rbxassetid://136958536826666',suitcaseRolling=
'rbxassetid://75357230115730',suitcaseRollingAndFilm=
'rbxassetid://122394094533244',suitcaseRollingAndFilmCircle=
'rbxassetid://97301794440482',suitcaseRollingAndFilmCircleFill=
'rbxassetid://99640827791378',suitcaseRollingAndFilmFill=
'rbxassetid://93468357058716',suitcaseRollingAndSuitcase=
'rbxassetid://121055774157302',suitcaseRollingAndSuitcaseCircle=
'rbxassetid://121378802217257',suitcaseRollingAndSuitcaseCircleFill=
'rbxassetid://92889078287104',suitcaseRollingAndSuitcaseFill=
'rbxassetid://104192984670894',suitcaseRollingCircle=
'rbxassetid://129768986866053',suitcaseRollingCircleFill=
'rbxassetid://73955642672556',suitcaseRollingFill='rbxassetid://74877686253838',
sum='rbxassetid://121256596249395',sunDust='rbxassetid://103445379416568',
sunDustCircle='rbxassetid://121983227528375',sunDustCircleFill=
'rbxassetid://89732002886704',sunDustFill='rbxassetid://80641416859494',sunHaze=
'rbxassetid://135475190059548',sunHazeCircle='rbxassetid://85520066827867',
sunHazeCircleFill='rbxassetid://114146986427142',sunHazeFill=
'rbxassetid://119817446395343',sunHorizon='rbxassetid://84120651165632',
sunHorizonCircle='rbxassetid://94640978320968',sunHorizonCircleFill=
'rbxassetid://73242682466487',sunHorizonFill='rbxassetid://100176954875747',
sunLefthalfFilled='rbxassetid://99948010377860',sunMax=
'rbxassetid://136191950602850',sunMaxCircle='rbxassetid://84176626743969',
sunMaxCircleFill='rbxassetid://135937714886387',sunMaxFill=
'rbxassetid://129021699626953',sunMaxTrianglebadgeExclamationmark=
'rbxassetid://135358000268431',sunMaxTrianglebadgeExclamationmarkFill=
'rbxassetid://99021447947882',sunMin='rbxassetid://103991364155847',sunMinFill=
'rbxassetid://106524277066060',sunRain='rbxassetid://117346545789896',
sunRainCircle='rbxassetid://116714247993788',sunRainCircleFill=
'rbxassetid://72120512860534',sunRainFill='rbxassetid://119708329959073',
sunRighthalfFilled='rbxassetid://130384758326055',sunSnow=
'rbxassetid://140218841895149',sunSnowCircle='rbxassetid://85080431656012',
sunSnowCircleFill='rbxassetid://139753867511118',sunSnowFill=
'rbxassetid://79961567888677',sunglasses='rbxassetid://139478408108550',
sunglassesFill='rbxassetid://83172262555556',sunrise=
'rbxassetid://84294788506747',sunriseCircle='rbxassetid://85082595836648',
sunriseCircleFill='rbxassetid://134981377023180',sunriseFill=
'rbxassetid://88724560564927',sunset='rbxassetid://84258742471324',sunsetCircle=
'rbxassetid://74528127670070',sunsetCircleFill='rbxassetid://111819138531245',
sunsetFill='rbxassetid://72039785697529',surfboard=
'rbxassetid://140238778372965',surfboardFill='rbxassetid://103281693034156',
suspensionShock='rbxassetid://82815963336131',suvSide=
'rbxassetid://113818306073178',suvSideAirCirculate=
'rbxassetid://101209179997042',suvSideAirCirculateFill=
'rbxassetid://95604708193928',suvSideAirFresh='rbxassetid://119537195789706',
suvSideAirFreshFill='rbxassetid://128602482925386',suvSideAndExclamationmark=
'rbxassetid://70935742116781',suvSideAndExclamationmarkFill=
'rbxassetid://134726230610351',suvSideArrowLeftAndRight=
'rbxassetid://139550769625928',suvSideArrowLeftAndRightFill=
'rbxassetid://135409490346330',suvSideArrowtriangleDown=
'rbxassetid://71707878766537',suvSideArrowtriangleDownFill=
'rbxassetid://88284067475836',suvSideArrowtriangleUp=
'rbxassetid://109244877917656',suvSideArrowtriangleUpArrowtriangleDown=
'rbxassetid://118056351833978',suvSideArrowtriangleUpArrowtriangleDownFill=
'rbxassetid://125999031098593',suvSideArrowtriangleUpFill=
'rbxassetid://90910642207609',suvSideFill='rbxassetid://82704988425727',
suvSideFrontOpen='rbxassetid://72250378572119',suvSideFrontOpenCrop=
'rbxassetid://120980559843625',suvSideFrontOpenCropFill=
'rbxassetid://125542014790146',suvSideFrontOpenFill=
'rbxassetid://132460379724922',suvSideHillDescentControl=
'rbxassetid://126063797863800',suvSideHillDescentControlFill=
'rbxassetid://77045237271977',suvSideHillDown='rbxassetid://134786730212068',
suvSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangle=
'rbxassetid://83945172818973',
suvSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangleFill=
'rbxassetid://114026491508514',suvSideHillDownFill='rbxassetid://72730443837671'
,suvSideHillUp='rbxassetid://129652117525451',suvSideHillUpFill=
'rbxassetid://134588895330123',suvSideLock='rbxassetid://135078968309336',
suvSideLockFill='rbxassetid://123003915936036',suvSideLockOpen=
'rbxassetid://115230659352541',suvSideLockOpenFill=
'rbxassetid://129135935833817',suvSideRearOpen='rbxassetid://139226380860692',
suvSideRearOpenCrop='rbxassetid://88433095209406',suvSideRearOpenCropFill=
'rbxassetid://71941757962126',suvSideRearOpenFill='rbxassetid://121255200757213'
,suvSideRoofCargoCarrier='rbxassetid://90680771893599',
suvSideRoofCargoCarrierFill='rbxassetid://133507228256677',
suvSideRoofCargoCarrierSlash='rbxassetid://73339283777162',
suvSideRoofCargoCarrierSlashFill='rbxassetid://72759140430639',swatchpalette=
'rbxassetid://125516289768416',swatchpaletteFill='rbxassetid://111232642263672',
swedishkronasign='rbxassetid://115059054061881',
swedishkronasignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://107015130866436',swedishkronasignBankBuilding=
'rbxassetid://94661078864168',swedishkronasignBankBuildingFill=
'rbxassetid://122674758234286',swedishkronasignCircle=
'rbxassetid://130820223023461',swedishkronasignCircleFill=
'rbxassetid://96231802699012',swedishkronasignGaugeChartLefthalfRighthalf=
'rbxassetid://90449849273258',
swedishkronasignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://85748624360232',swedishkronasignRing=
'rbxassetid://105958553353498',swedishkronasignRingDashed=
'rbxassetid://115761962010012',swedishkronasignSquare=
'rbxassetid://128931505796379',swedishkronasignSquareFill=
'rbxassetid://86509975102581',swift='rbxassetid://135681872987394',swiftdata=
'rbxassetid://74282041662791',swirlCircleRighthalfFilled=
'rbxassetid://103405176082247',swirlCircleRighthalfFilledInverse=
'rbxassetid://75696463542233',switch2='rbxassetid://99218016450501',
switchProgrammable='rbxassetid://84251494436351',switchProgrammableFill=
'rbxassetid://85826821975584',switchProgrammableSquare=
'rbxassetid://109202516688828',switchProgrammableSquareFill=
'rbxassetid://140038440376679',syringe='rbxassetid://134779716432867',
syringeFill='rbxassetid://105718946268724',tCircle=
'rbxassetid://113271024609284',tCircleFill='rbxassetid://119571720599814',
tSquare='rbxassetid://87546740989322',tSquareFill='rbxassetid://117186355627025'
,tableFurniture='rbxassetid://118809430961100',tableFurnitureFill=
'rbxassetid://128445581622810',tablecells='rbxassetid://85004798836302',
tablecellsBadgeEllipsis='rbxassetid://79889013681142',tablecellsFill=
'rbxassetid://109601246909544',tablecellsFillBadgeEllipsis=
'rbxassetid://129079091406121',tachometer='rbxassetid://100567385026177',tag=
'rbxassetid://104278823123794',tagCircle='rbxassetid://74061891188761',
tagCircleFill='rbxassetid://114556711951516',tagFill=
'rbxassetid://89746504735605',tagSlash='rbxassetid://76661632603924',
tagSlashFill='rbxassetid://109012633470146',tagSquare=
'rbxassetid://87621218946117',tagSquareFill='rbxassetid://114890035110337',
taillightFog='rbxassetid://82333208021035',taillightFogFill=
'rbxassetid://99709323035641',takeoutbagAndCupAndStraw=
'rbxassetid://135148907059856',takeoutbagAndCupAndStrawFill=
'rbxassetid://103318663213516',target='rbxassetid://84037566052726',teddybear=
'rbxassetid://89621151313364',teddybearFill='rbxassetid://81297274380624',
teletype='rbxassetid://107362767762739',teletypeAnswer=
'rbxassetid://139631101200787',teletypeAnswerCircle=
'rbxassetid://90200447484716',teletypeAnswerCircleFill=
'rbxassetid://111381178181644',teletypeCircle='rbxassetid://138872701729896',
teletypeCircleFill='rbxassetid://80115468549244',tengesign=
'rbxassetid://76988463911430',tengesignArrowTriangleheadCounterclockwiseRotate90
='rbxassetid://75892461467217',tengesignBankBuilding=
'rbxassetid://112391984014443',tengesignBankBuildingFill=
'rbxassetid://126608973721961',tengesignCircle='rbxassetid://111459092131195',
tengesignCircleFill='rbxassetid://123410462749809',
tengesignGaugeChartLefthalfRighthalf='rbxassetid://95846595281122',
tengesignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://133479365260141',
tengesignRing='rbxassetid://134859673001983',tengesignRingDashed=
'rbxassetid://118456008853764',tengesignSquare='rbxassetid://108744664506456',
tengesignSquareFill='rbxassetid://137042676059462',tennisRacket=
'rbxassetid://117271664113564',tennisRacketCircle='rbxassetid://76019214542356',
tennisRacketCircleFill='rbxassetid://125737548729214',tennisball=
'rbxassetid://104744228251964',tennisballCircle='rbxassetid://121952139494198',
tennisballCircleFill='rbxassetid://75309517708716',tennisballFill=
'rbxassetid://94298365160647',tent='rbxassetid://107006023598958',tent2=
'rbxassetid://95982406617723',tent2Circle='rbxassetid://131199860472116',
tent2CircleFill='rbxassetid://85668483723444',tent2Fill=
'rbxassetid://91088067443876',tentCircle='rbxassetid://70607897797397',
tentCircleFill='rbxassetid://135778310997601',tentFill=
'rbxassetid://71561855929740',testtube2='rbxassetid://80066702459692',
textAligncenter='rbxassetid://71237993847541',textAlignleft=
'rbxassetid://126414082317242',textAlignright='rbxassetid://84350767056630',
textAndCommandMacwindow='rbxassetid://86957010693702',textAppend=
'rbxassetid://108335281304146',textBadgeCheckmark='rbxassetid://105812612281248'
,textBadgeMinus='rbxassetid://83327763553474',textBadgePlus=
'rbxassetid://129239148873683',textBadgeStar='rbxassetid://128027608333717',
textBadgeXmark='rbxassetid://101988186707064',textBelowFolder=
'rbxassetid://87822055347956',textBelowFolderFill='rbxassetid://130066865275998'
,textBelowPhoto='rbxassetid://139379154126272',textBelowPhotoFill=
'rbxassetid://134160367064989',textBookClosed='rbxassetid://111192629904131',
textBookClosedFill='rbxassetid://97841285729388',textBubble=
'rbxassetid://128793402405217',textBubbleBadgeClock=
'rbxassetid://93907819124534',textBubbleBadgeClockFill=
'rbxassetid://88289318147358',textBubbleFill='rbxassetid://116249834530262',
textDocument='rbxassetid://124309426221022',textDocumentFill=
'rbxassetid://124730277333625',textInsert='rbxassetid://97126037596934',
textJustify='rbxassetid://92189821886998',textJustifyLeading=
'rbxassetid://99075460859575',textJustifyLeft='rbxassetid://131541181777984',
textJustifyRight='rbxassetid://129280972878245',textJustifyTrailing=
'rbxassetid://129652399217283',textLine2Summary='rbxassetid://140230863430130',
textLine2SummaryBadgeXmark='rbxassetid://70429489437963',textLine3Summary=
'rbxassetid://81766828169006',textLineFirstAndArrowtriangleForward=
'rbxassetid://85328963821966',textLineLastAndArrowtriangleForward=
'rbxassetid://108463662081854',textLineMagnify='rbxassetid://95577209625603',
textMagnifyingglass='rbxassetid://114116769689132',textPadHeader=
'rbxassetid://106064080795897',textPadHeaderBadgeClock=
'rbxassetid://124262662260972',textPadHeaderBadgePlus=
'rbxassetid://136283903785863',textPage='rbxassetid://92314254916759',
textPageBadgeMagnifyingglass='rbxassetid://127124929104557',textPageFill=
'rbxassetid://139449259721285',textPageSlash='rbxassetid://113189115705323',
textPageSlashFill='rbxassetid://105274129885608',textQuote=
'rbxassetid://71027928151952',textRectangle='rbxassetid://130318963677643',
textRectangleFill='rbxassetid://108940510434765',textRectanglePage=
'rbxassetid://86723219970269',textRectanglePageFill=
'rbxassetid://114057346576950',textRedaction='rbxassetid://105235021121957',
textSquareFilled='rbxassetid://112727132354588',textViewfinder=
'rbxassetid://95798719444148',textWordSpacing='rbxassetid://75789106006521',
textformat='rbxassetid://107710559061740',textformatAlt=
'rbxassetid://132159623766191',textformatCharacters=
'rbxassetid://117802849867936',textformatCharactersArrowLeftAndRight=
'rbxassetid://129388475589128',textformatCharactersDottedunderline=
'rbxassetid://78315218057352',textformatNumbers='rbxassetid://124177082221864',
textformatSize='rbxassetid://93771567593788',textformatSizeLarger=
'rbxassetid://93387252147805',textformatSizeSmaller=
'rbxassetid://109995000982679',textformatSubscript='rbxassetid://86381798212299'
,textformatSuperscript='rbxassetid://81076327481935',theatermaskAndPaintbrush=
'rbxassetid://88404865436421',theatermaskAndPaintbrushFill=
'rbxassetid://127636624966411',theatermasks='rbxassetid://119325864262704',
theatermasksCircle='rbxassetid://80160373236658',theatermasksCircleFill=
'rbxassetid://122778091246019',theatermasksFill='rbxassetid://118820244647209',
thermometerAndEllipsis='rbxassetid://106404759350042',thermometerAndLiquidWaves=
'rbxassetid://110474674863751',thermometerAndLiquidWavesSnowflake=
'rbxassetid://127007809849613',
thermometerAndLiquidWavesTrianglebadgeExclamationmark=
'rbxassetid://74515683264588',thermometerBrakesignal=
'rbxassetid://78708806961918',thermometerGaugeOpen=
'rbxassetid://122264305417542',thermometerHigh='rbxassetid://89229451444519',
thermometerLow='rbxassetid://131420426530700',thermometerMedium=
'rbxassetid://71148830790297',thermometerMediumSlash=
'rbxassetid://118717870879578',thermometerSnowflake=
'rbxassetid://75391106253368',thermometerSnowflakeCircle=
'rbxassetid://131952215879048',thermometerSnowflakeCircleFill=
'rbxassetid://133994251139774',thermometerSun='rbxassetid://107951087495619',
thermometerSunCircle='rbxassetid://82549716179412',thermometerSunCircleFill=
'rbxassetid://74970074280056',thermometerSunFill='rbxassetid://120808413699971',
thermometerTirepressure='rbxassetid://89391830630971',thermometerTransmission=
'rbxassetid://84090975599959',thermometerVariable='rbxassetid://123361025458437'
,thermometerVariableAndFigure='rbxassetid://71146322185292',
thermometerVariableAndFigureCircle='rbxassetid://126503466826501',
thermometerVariableAndFigureCircleFill='rbxassetid://112639012001535',
thermometerVariableBadgeClock='rbxassetid://77637851179488',
thermometerVariableBadgePlay='rbxassetid://138406770912999',ticket=
'rbxassetid://78850938480744',ticketCircle='rbxassetid://125548492810962',
ticketCircleFill='rbxassetid://81789279996088',ticketFill=
'rbxassetid://134666026768258',timelapse='rbxassetid://96365441062279',
timelineSelection='rbxassetid://93679306913299',timer=
'rbxassetid://131232244017070',timerCircle='rbxassetid://104963768880474',
timerCircleFill='rbxassetid://74781722205278',timerSquare=
'rbxassetid://136926278456877',tire='rbxassetid://121804115558084',
tireBadgeSnowflake='rbxassetid://118870916845492',tirepressure=
'rbxassetid://139354888430441',togglepower='rbxassetid://126792360918660',toilet
='rbxassetid://139322044959527',toiletCircle='rbxassetid://132862220807496',
toiletCircleFill='rbxassetid://86592804374521',toiletFill=
'rbxassetid://89608461240931',tornado='rbxassetid://93394540448953',
tornadoCircle='rbxassetid://120622162002991',tornadoCircleFill=
'rbxassetid://119975169838498',tortoise='rbxassetid://89207957369788',
tortoiseCircle='rbxassetid://138114227730926',tortoiseCircleFill=
'rbxassetid://113462643523462',tortoiseFill='rbxassetid://108775029902688',torus
='rbxassetid://132235380088261',touchid='rbxassetid://127151466748359',towHitch=
'rbxassetid://98604376318167',towHitchExclamationmark=
'rbxassetid://117587622340065',towHitchExclamationmarkFill=
'rbxassetid://77885472071490',towHitchFill='rbxassetid://136757672238841',
tractionControlTirepressure='rbxassetid://89446879516569',
tractionControlTirepressureExclamationmark='rbxassetid://129579264199158',
tractionControlTirepressureSlash='rbxassetid://82258262400115',trainSideFrontCar
='rbxassetid://81352707597032',trainSideMiddleCar='rbxassetid://84241439668483',
trainSideRearCar='rbxassetid://114688400647868',tram=
'rbxassetid://84554772135786',tramCard='rbxassetid://94311647704427',
tramCardFill='rbxassetid://72197519771173',tramCircle=
'rbxassetid://99917178213901',tramCircleFill='rbxassetid://84107263038489',
tramFill='rbxassetid://124882868874709',tramFillTunnel=
'rbxassetid://82427435127609',translate='rbxassetid://74057651757937',
transmission='rbxassetid://78486925087835',trapezoidAndLineHorizontal=
'rbxassetid://117248222414382',trapezoidAndLineHorizontalFill=
'rbxassetid://83400087360136',trapezoidAndLineVertical=
'rbxassetid://122849535680037',trapezoidAndLineVerticalFill=
'rbxassetid://83143223589474',trash='rbxassetid://138210305619993',trashCircle=
'rbxassetid://73759030470557',trashCircleFill='rbxassetid://108682997886275',
trashFill='rbxassetid://106522682727620',trashSlash=
'rbxassetid://137129524605524',trashSlashCircle='rbxassetid://75985404698667',
trashSlashCircleFill='rbxassetid://119475662673602',trashSlashFill=
'rbxassetid://86415395411354',trashSlashSquare='rbxassetid://75415733626570',
trashSlashSquareFill='rbxassetid://111819411879473',trashSquare=
'rbxassetid://139489659801239',trashSquareFill='rbxassetid://109042030275157',
tray='rbxassetid://73132187606290',tray2='rbxassetid://109273606771685',
tray2Fill='rbxassetid://114990115453763',trayAndArrowDown=
'rbxassetid://138530153829354',trayAndArrowDownFill=
'rbxassetid://91720907960301',trayAndArrowUp='rbxassetid://77418052891963',
trayAndArrowUpFill='rbxassetid://111348199178010',trayBadge=
'rbxassetid://99876442266432',trayBadgeFill='rbxassetid://101926737161042',
trayCircle='rbxassetid://98784166534236',trayCircleFill=
'rbxassetid://131639114232091',trayFill='rbxassetid://122084538861944',trayFull=
'rbxassetid://132151007573012',trayFullFill='rbxassetid://91743715077166',tree=
'rbxassetid://131434292632259',treeCircle='rbxassetid://77869416588663',
treeCircleFill='rbxassetid://118871328720111',treeFill=
'rbxassetid://127929585101588',triangle='rbxassetid://103147443822886',
triangleBottomhalfFilled='rbxassetid://91709533626215',triangleCircle=
'rbxassetid://111397146609147',triangleCircleFill='rbxassetid://131784417798929'
,triangleFill='rbxassetid://98911778107051',triangleLefthalfFilled=
'rbxassetid://122088513245439',triangleRighthalfFilled=
'rbxassetid://133484476485466',triangleTophalfFilled=
'rbxassetid://114334455043672',triangleshape='rbxassetid://103860060139536',
triangleshapeFill='rbxassetid://137360750563384',trophy=
'rbxassetid://113423520493674',trophyCircle='rbxassetid://80943025177785',
trophyCircleFill='rbxassetid://76982971562787',trophyFill=
'rbxassetid://74977361750490',tropicalstorm='rbxassetid://97305087052372',
tropicalstormCircle='rbxassetid://117783495371346',tropicalstormCircleFill=
'rbxassetid://90338028011988',truckBox='rbxassetid://83851227799136',
truckBoxBadgeClock='rbxassetid://89308426660825',truckBoxBadgeClockFill=
'rbxassetid://132276325552498',truckBoxFill='rbxassetid://110475724637231',
truckPickupSide='rbxassetid://123433678430058',truckPickupSideAirCirculate=
'rbxassetid://80768683207277',truckPickupSideAirCirculateFill=
'rbxassetid://101108911081174',truckPickupSideAirFresh=
'rbxassetid://71635746134403',truckPickupSideAirFreshFill=
'rbxassetid://87057182945703',truckPickupSideAndExclamationmark=
'rbxassetid://139134957787137',truckPickupSideAndExclamationmarkFill=
'rbxassetid://95516163286881',truckPickupSideArrowLeftAndRight=
'rbxassetid://134277371887972',truckPickupSideArrowLeftAndRightFill=
'rbxassetid://120454836734609',truckPickupSideArrowtriangleDown=
'rbxassetid://132765732566337',truckPickupSideArrowtriangleDownFill=
'rbxassetid://126435076757533',truckPickupSideArrowtriangleUp=
'rbxassetid://129927853101620',truckPickupSideArrowtriangleUpArrowtriangleDown=
'rbxassetid://76463006668039',
truckPickupSideArrowtriangleUpArrowtriangleDownFill=
'rbxassetid://102914968611680',truckPickupSideArrowtriangleUpFill=
'rbxassetid://103734412692534',truckPickupSideFill='rbxassetid://97841418868342'
,truckPickupSideFrontOpen='rbxassetid://130338401662393',
truckPickupSideFrontOpenCrop='rbxassetid://130602145974071',
truckPickupSideFrontOpenCropFill='rbxassetid://80394069134521',
truckPickupSideFrontOpenFill='rbxassetid://140564339078125',
truckPickupSideHillDown='rbxassetid://81855572295261',
truckPickupSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangle=
'rbxassetid://120535414775272',
truckPickupSideHillDownAndGaugeOpenWithLinesNeedle25percentAndArrowtriangleFill=
'rbxassetid://96717003085498',truckPickupSideHillDownFill=
'rbxassetid://129981288263838',truckPickupSideHillUp=
'rbxassetid://120531308583244',truckPickupSideHillUpFill=
'rbxassetid://118462546162839',truckPickupSideLock='rbxassetid://90874238611008'
,truckPickupSideLockFill='rbxassetid://139300624211362',truckPickupSideLockOpen=
'rbxassetid://111751710170128',truckPickupSideLockOpenFill=
'rbxassetid://117854506670260',truckSideHillDescentControl=
'rbxassetid://106358378146490',truckSideHillDescentControlFill=
'rbxassetid://100686764237291',truckSideRoofCargoCarrier=
'rbxassetid://71548640889981',truckSideRoofCargoCarrierFill=
'rbxassetid://70901858186322',truckSideRoofCargoCarrierSlash=
'rbxassetid://107972634370880',truckSideRoofCargoCarrierSlashFill=
'rbxassetid://122020656964646',tsa='rbxassetid://134948426765455',tsaCircle=
'rbxassetid://108199751556422',tsaCircleFill='rbxassetid://72935539681008',
tsaSlash='rbxassetid://99849566895544',tshirt='rbxassetid://78149665788013',
tshirtCircle='rbxassetid://124062591825671',tshirtCircleFill=
'rbxassetid://95738553763485',tshirtFill='rbxassetid://93980224214143',
tugriksign='rbxassetid://81138137513450',
tugriksignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://126226333785383',tugriksignBankBuilding=
'rbxassetid://110652295230466',tugriksignBankBuildingFill=
'rbxassetid://109410303282690',tugriksignCircle='rbxassetid://100568170639157',
tugriksignCircleFill='rbxassetid://86051072080818',
tugriksignGaugeChartLefthalfRighthalf='rbxassetid://122980287842808',
tugriksignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://71970544968459',
tugriksignRing='rbxassetid://114551163304551',tugriksignRingDashed=
'rbxassetid://131188971913163',tugriksignSquare='rbxassetid://113572701477700',
tugriksignSquareFill='rbxassetid://102159003271983',tuningfork=
'rbxassetid://101642064626347',turkishlirasign='rbxassetid://100432595691389',
turkishlirasignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://125963477298669',turkishlirasignBankBuilding=
'rbxassetid://86988859548682',turkishlirasignBankBuildingFill=
'rbxassetid://101316166861444',turkishlirasignCircle=
'rbxassetid://129136113627430',turkishlirasignCircleFill=
'rbxassetid://96077985019311',turkishlirasignGaugeChartLefthalfRighthalf=
'rbxassetid://132308066882364',
turkishlirasignGaugeChartLeftthirdTopthirdRightthird=
'rbxassetid://135569336786362',turkishlirasignRing=
'rbxassetid://126842663496567',turkishlirasignRingDashed=
'rbxassetid://89470219812321',turkishlirasignSquare=
'rbxassetid://80810143950534',turkishlirasignSquareFill=
'rbxassetid://81730250023213',tv='rbxassetid://134683634154697',
tvAndHifispeakerFill='rbxassetid://126365816064099',tvAndMediabox=
'rbxassetid://86190133697909',tvAndMediaboxFill='rbxassetid://70794673467646',
tvBadgeWifi='rbxassetid://134114499802296',tvBadgeWifiFill=
'rbxassetid://99921301995389',tvCircle='rbxassetid://108467456786283',
tvCircleFill='rbxassetid://104378375131972',tvFill=
'rbxassetid://134052066796282',tvSlash='rbxassetid://87329837865736',tvSlashFill
='rbxassetid://138613370587055',uCircle='rbxassetid://133864802523646',
uCircleFill='rbxassetid://83802229447704',uSquare='rbxassetid://70478293186949',
uSquareFill='rbxassetid://103098702036404',uiwindowSplit2x1=
'rbxassetid://94654002409260',umbrella='rbxassetid://107688268920202',
umbrellaCircle='rbxassetid://78176157826476',umbrellaCircleFill=
'rbxassetid://90379909796237',umbrellaFill='rbxassetid://125319557780841',
umbrellaGaugeOpen='rbxassetid://115390159124102',umbrellaPercent=
'rbxassetid://74004447484301',umbrellaPercentFill='rbxassetid://98934968468500',
umbrellaSensorTagRadiowavesLeftAndRight='rbxassetid://111616368640765',
umbrellaSensorTagRadiowavesLeftAndRightFill='rbxassetid://84410220519393',
underline='rbxassetid://79716535798546',underlineDouble=
'rbxassetid://95042272345021',vCircle='rbxassetid://78905420701975',vCircleFill=
'rbxassetid://109231824858777',vSquare='rbxassetid://112544504091047',
vSquareFill='rbxassetid://95651976776858',ventHeatWavesUpward=
'rbxassetid://81373110761347',vialViewfinder='rbxassetid://120653091554663',
video='rbxassetid://75234641923007',videoBadgeCheckmark=
'rbxassetid://93588020970649',videoBadgeEllipsis='rbxassetid://73931355581093',
videoBadgePlus='rbxassetid://77189160054067',videoBadgeWaveform=
'rbxassetid://94770313707904',videoBadgeWaveformFill=
'rbxassetid://91311029131545',videoBubble='rbxassetid://111260570124310',
videoBubbleFill='rbxassetid://98571132429169',videoCircle=
'rbxassetid://126991025094281',videoCircleFill='rbxassetid://102639060158177',
videoDoorbell='rbxassetid://127205026449016',videoDoorbellFill=
'rbxassetid://87815257505023',videoFill='rbxassetid://139148806818337',
videoFillBadgeCheckmark='rbxassetid://94758158365454',videoFillBadgeEllipsis=
'rbxassetid://115997809417535',videoFillBadgePlus='rbxassetid://71066361916528',
videoSlash='rbxassetid://77940555638934',videoSlashCircle=
'rbxassetid://78499840932408',videoSlashCircleFill=
'rbxassetid://106447121815942',videoSlashFill='rbxassetid://85954124688252',
videoSquare='rbxassetid://74932084950455',videoSquareFill=
'rbxassetid://108239592630600',videoprojector='rbxassetid://102503253637538',
videoprojectorFill='rbxassetid://123004409391173',view2d=
'rbxassetid://137344398414768',view3d='rbxassetid://108397171176671',viewfinder=
'rbxassetid://94783896988587',viewfinderCircle='rbxassetid://121365827431194',
viewfinderCircleFill='rbxassetid://123480648427476',viewfinderRectangular=
'rbxassetid://92938228120219',viewfinderTrianglebadgeExclamationmark=
'rbxassetid://110389074265828',visionPro='rbxassetid://86658888521866',
visionProAndArrowForward='rbxassetid://92640289852602',
visionProAndArrowForwardFill='rbxassetid://131506122489642',
visionProBadgeCheckmark='rbxassetid://91300537956331',
visionProBadgeCheckmarkFill='rbxassetid://131430228822693',
visionProBadgeExclamationmark='rbxassetid://131951123332852',
visionProBadgeExclamationmarkFill='rbxassetid://127300971189191',
visionProBadgePlay='rbxassetid://86395593898709',visionProBadgePlayFill=
'rbxassetid://97801624322845',visionProCircle='rbxassetid://97576563076177',
visionProCircleFill='rbxassetid://139552674437388',visionProFill=
'rbxassetid://108432448592279',visionProSlash='rbxassetid://109140558729897',
visionProSlashCircle='rbxassetid://88113051707571',visionProSlashCircleFill=
'rbxassetid://135642237204795',visionProSlashFill='rbxassetid://121260021824503'
,visionProTrianglebadgeExclamationmark='rbxassetid://134894440127646',
visionProTrianglebadgeExclamationmarkFill='rbxassetid://91237961536763',
voiceover='rbxassetid://136800595376174',volleyball=
'rbxassetid://73970433297176',volleyballCircle='rbxassetid://76121885043459',
volleyballCircleFill='rbxassetid://139162144058450',volleyballFill=
'rbxassetid://78657080282621',wCircle='rbxassetid://83697484178752',wCircleFill=
'rbxassetid://82337186361293',wSquare='rbxassetid://71979974267181',wSquareFill=
'rbxassetid://81077708796392',wake='rbxassetid://134066791044326',wakeCircle=
'rbxassetid://96591606910274',wakeCircleFill='rbxassetid://79093975624302',
walletBifold='rbxassetid://136364251846065',walletBifoldFill=
'rbxassetid://119240717399847',walletPass='rbxassetid://134909953531837',
walletPassFill='rbxassetid://96808145241944',
walletSensorTagRadiowavesLeftAndRight='rbxassetid://126915780100901',
walletSensorTagRadiowavesLeftAndRightFill='rbxassetid://81271116607581',
wandAndOutline='rbxassetid://129284003313828',wandAndOutlineInverse=
'rbxassetid://71138507542324',wandAndRays='rbxassetid://92752161512332',
wandAndRaysInverse='rbxassetid://125975271070513',wandAndSparkles=
'rbxassetid://72040453503595',wandAndSparklesInverse=
'rbxassetid://79333469702486',warninglight='rbxassetid://84007946028451',
warninglightFill='rbxassetid://109840072719326',washer=
'rbxassetid://93685448107607',washerCircle='rbxassetid://105378880332708',
washerCircleFill='rbxassetid://119955243167699',washerFill=
'rbxassetid://89945593257514',watchAnalog='rbxassetid://88617234755283',
watchfaceApplewatchCase='rbxassetid://73863272801256',waterWaves=
'rbxassetid://138305668238725',waterWavesAndArrowTriangleheadDown=
'rbxassetid://90118761233028',
waterWavesAndArrowTriangleheadDownTrianglebadgeExclamationmark=
'rbxassetid://85387752450910',waterWavesAndArrowTriangleheadUp=
'rbxassetid://127164136396826',waterWavesSlash='rbxassetid://111588668015905',
waterbottle='rbxassetid://138004611200910',waterbottleFill=
'rbxassetid://121256533818085',wave3Backward='rbxassetid://80847645712657',
wave3BackwardCircle='rbxassetid://136031088324218',wave3BackwardCircleFill=
'rbxassetid://71061533127513',wave3Down='rbxassetid://108832060215003',
wave3DownCarSide='rbxassetid://123655331264678',wave3DownCarSideFill=
'rbxassetid://115209382072100',wave3DownCircle='rbxassetid://114336657044130',
wave3DownCircleFill='rbxassetid://74329989717731',wave3DownConvertibleSide=
'rbxassetid://131401811268042',wave3DownConvertibleSideFill=
'rbxassetid://79499527400603',wave3DownPickupSide='rbxassetid://97436480627142',
wave3DownPickupSideFill='rbxassetid://129019641239034',wave3DownSuvSide=
'rbxassetid://71035812422373',wave3DownSuvSideFill=
'rbxassetid://134610119907297',wave3Forward='rbxassetid://111357002729843',
wave3ForwardCircle='rbxassetid://80066074333627',wave3ForwardCircleFill=
'rbxassetid://80719773619963',wave3Left='rbxassetid://117436129898300',
wave3LeftCircle='rbxassetid://85305739132620',wave3LeftCircleFill=
'rbxassetid://93517609770045',wave3Right='rbxassetid://92963290455418',
wave3RightCircle='rbxassetid://91349038271768',wave3RightCircleFill=
'rbxassetid://140061124860963',wave3Up='rbxassetid://128528619550054',
wave3UpCircle='rbxassetid://133995083701260',wave3UpCircleFill=
'rbxassetid://96665619623184',waveform='rbxassetid://136809466139252',
waveformAndPersonFilled='rbxassetid://126270512457294',waveformBadgeCheckmark=
'rbxassetid://128595421098352',waveformBadgeExclamationmark=
'rbxassetid://120204943860124',waveformBadgeMagnifyingglass=
'rbxassetid://121985661181170',waveformBadgeMicrophone=
'rbxassetid://87232803530574',waveformBadgeMinus='rbxassetid://102741667650470',
waveformBadgePlus='rbxassetid://102403202693811',waveformBadgeXmark=
'rbxassetid://120155576829911',waveformCircle='rbxassetid://84018574438696',
waveformCircleFill='rbxassetid://98502737702633',waveformLow=
'rbxassetid://95721363422192',waveformMid='rbxassetid://73459359791943',
waveformPath='rbxassetid://72307154936317',waveformPathBadgeMinus=
'rbxassetid://136232811740839',waveformPathBadgePlus=
'rbxassetid://127759512381534',waveformPathEcg='rbxassetid://128118780008401',
waveformPathEcgMagnifyingglass='rbxassetid://79598417522204',
waveformPathEcgRectangle='rbxassetid://70398715649395',
waveformPathEcgRectangleFill='rbxassetid://90914728496991',waveformPathEcgText=
'rbxassetid://116861166666873',waveformPathEcgTextClipboard=
'rbxassetid://81460112831245',waveformPathEcgTextClipboardFill=
'rbxassetid://130425262607160',waveformPathEcgTextPage=
'rbxassetid://101998995563939',waveformPathEcgTextPageFill=
'rbxassetid://85336259615594',waveformSlash='rbxassetid://101318589553195',
webCamera='rbxassetid://85276511025498',webCameraFill=
'rbxassetid://86988545799263',wheelchair='rbxassetid://130234014770883',
widgetExtralarge='rbxassetid://87179649600036',widgetExtralargeBadgePlus=
'rbxassetid://87961000171364',widgetLarge='rbxassetid://138302819665976',
widgetLargeBadgePlus='rbxassetid://102309628278255',widgetMedium=
'rbxassetid://123766243611909',widgetMediumBadgePlus=
'rbxassetid://129502000388063',widgetSmall='rbxassetid://133222809195444',
widgetSmallBadgePlus='rbxassetid://106813307987533',wifi=
'rbxassetid://127365451355653',wifiBadgeLock='rbxassetid://105865344224961',
wifiCircle='rbxassetid://131659272048007',wifiCircleFill=
'rbxassetid://123823896793006',wifiExclamationmark=
'rbxassetid://117799256745502',wifiExclamationmarkCircle=
'rbxassetid://133542793616716',wifiExclamationmarkCircleFill=
'rbxassetid://103666079404717',wifiRouter='rbxassetid://107283421485159',
wifiRouterFill='rbxassetid://127625180753277',wifiSlash=
'rbxassetid://105782001663907',wifiSquare='rbxassetid://101097897107565',
wifiSquareFill='rbxassetid://135210787558367',wind='rbxassetid://80700050884353'
,windCircle='rbxassetid://129546295733216',windCircleFill=
'rbxassetid://96079739586089',windSnow='rbxassetid://92339772641709',
windSnowCircle='rbxassetid://111653489867204',windSnowCircleFill=
'rbxassetid://132514124832058',windowAwning='rbxassetid://136043702603149',
windowAwningClosed='rbxassetid://75144791958276',windowCasement=
'rbxassetid://75282400690778',windowCasementClosed=
'rbxassetid://118468264534240',windowCeiling='rbxassetid://120918397527890',
windowCeilingClosed='rbxassetid://72533185677487',windowHorizontal=
'rbxassetid://92196780376848',windowHorizontalClosed=
'rbxassetid://77912685751805',windowShadeClosed='rbxassetid://99464758323012',
windowShadeOpen='rbxassetid://74340846109012',windowVerticalClosed=
'rbxassetid://77549144479343',windowVerticalOpen='rbxassetid://116989707350034',
windshieldFrontAndFluidAndSpray='rbxassetid://104140821821775',
windshieldFrontAndHeatWaves='rbxassetid://139231996805155',
windshieldFrontAndSpray='rbxassetid://118383554311432',windshieldFrontAndWiper=
'rbxassetid://90221744279393',windshieldFrontAndWiperAndDrop=
'rbxassetid://84550752400798',windshieldFrontAndWiperAndSpray=
'rbxassetid://127696811498029',windshieldFrontAndWiperExclamationmark=
'rbxassetid://113077812388437',windshieldFrontAndWiperIntermittent=
'rbxassetid://130126356387267',windshieldRearAndFluidAndSpray=
'rbxassetid://71902151124766',windshieldRearAndHeatWaves=
'rbxassetid://85175322908644',windshieldRearAndSpray=
'rbxassetid://74325024162387',windshieldRearAndWiper=
'rbxassetid://132496191383598',windshieldRearAndWiperAndDrop=
'rbxassetid://91997491758687',windshieldRearAndWiperAndSpray=
'rbxassetid://70577185858512',windshieldRearAndWiperExclamationmark=
'rbxassetid://103508258069471',windshieldRearAndWiperIntermittent=
'rbxassetid://112006728415524',wineglass='rbxassetid://101074630979300',
wineglassFill='rbxassetid://114802765580227',wonsign=
'rbxassetid://138881045027066',wonsignArrowTriangleheadCounterclockwiseRotate90=
'rbxassetid://127138253634243',wonsignBankBuilding=
'rbxassetid://111293124675993',wonsignBankBuildingFill=
'rbxassetid://84415197244225',wonsignCircle='rbxassetid://88823142706925',
wonsignCircleFill='rbxassetid://137966197891409',
wonsignGaugeChartLefthalfRighthalf='rbxassetid://111492435126131',
wonsignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://121709795250122',
wonsignRing='rbxassetid://76574048523234',wonsignRingDashed=
'rbxassetid://133779937082970',wonsignSquare='rbxassetid://132391856360168',
wonsignSquareFill='rbxassetid://90329995457020',wrenchAdjustable=
'rbxassetid://136627575678034',wrenchAdjustableFill=
'rbxassetid://113988495428000',wrenchAndScrewdriver=
'rbxassetid://103452076936452',wrenchAndScrewdriverFill=
'rbxassetid://105571024016922',wrongwaysign='rbxassetid://76431850074308',
wrongwaysignFill='rbxassetid://83735880477861',xCircle=
'rbxassetid://91981193078729',xCircleFill='rbxassetid://94299891039084',xSquare=
'rbxassetid://114578513610753',xSquareFill='rbxassetid://111170360358521',
xSquareroot='rbxassetid://78470545377271',xboxLogo='rbxassetid://89705591865004'
,xmark='rbxassetid://80129517509086',xmarkApp='rbxassetid://77614287062581',
xmarkAppFill='rbxassetid://70913517985061',xmarkBin=
'rbxassetid://115092753402225',xmarkBinCircle='rbxassetid://100527660496479',
xmarkBinCircleFill='rbxassetid://72818314748638',xmarkBinFill=
'rbxassetid://93339862156011',xmarkCircle='rbxassetid://74086380322275',
xmarkCircleBadgeAirplane='rbxassetid://107048545652410',
xmarkCircleBadgeAirplaneFill='rbxassetid://107260850906533',xmarkCircleFill=
'rbxassetid://76720364341917',xmarkDiamond='rbxassetid://123566993050169',
xmarkDiamondFill='rbxassetid://93992936564694',xmarkIcloud=
'rbxassetid://94493472046695',xmarkIcloudFill='rbxassetid://76302466621348',
xmarkOctagon='rbxassetid://91338686100699',xmarkOctagonFill=
'rbxassetid://90341839195452',xmarkRectangle='rbxassetid://121990685238111',
xmarkRectangleFill='rbxassetid://74076416348699',xmarkRectanglePortrait=
'rbxassetid://76998319704304',xmarkRectanglePortraitFill=
'rbxassetid://108883994990659',xmarkSeal='rbxassetid://135175848462028',
xmarkSealFill='rbxassetid://138857703888143',xmarkShield=
'rbxassetid://112602820350263',xmarkShieldFill='rbxassetid://129190191318804',
xmarkSquare='rbxassetid://94780384109918',xmarkSquareFill=
'rbxassetid://113379805795943',xmarkTriangleCircleSquare=
'rbxassetid://93482352448078',xmarkTriangleCircleSquareFill=
'rbxassetid://92930583604823',xserve='rbxassetid://100936689010686',xserveRaid=
'rbxassetid://96204733517915',yCircle='rbxassetid://104458771421352',yCircleFill
='rbxassetid://82033787913749',ySquare='rbxassetid://103183886841769',
ySquareFill='rbxassetid://72405810989202',yensign='rbxassetid://99734954362670',
yensignArrowTriangleheadCounterclockwiseRotate90='rbxassetid://80201233274715',
yensignBankBuilding='rbxassetid://72141299288880',yensignBankBuildingFill=
'rbxassetid://110179200008310',yensignCircle='rbxassetid://108854048682589',
yensignCircleFill='rbxassetid://112746170982965',
yensignGaugeChartLefthalfRighthalf='rbxassetid://115445828866168',
yensignGaugeChartLeftthirdTopthirdRightthird='rbxassetid://90119523470045',
yensignRing='rbxassetid://80789867463387',yensignRingDashed=
'rbxassetid://78763231940715',yensignSquare='rbxassetid://124557047246185',
yensignSquareFill='rbxassetid://96601254376112',yieldsign=
'rbxassetid://80696636377723',yieldsignFill='rbxassetid://99571675480041',
zCircle='rbxassetid://122572624815216',zCircleFill='rbxassetid://79133738654460'
,zSquare='rbxassetid://96274174435903',zSquareFill='rbxassetid://91137135507817'
,zipperPage='rbxassetid://74105406352571',zlButtonRoundedtopHorizontal=
'rbxassetid://92649509158613',zlButtonRoundedtopHorizontalFill=
'rbxassetid://88379112766255',zrButtonRoundedtopHorizontal=
'rbxassetid://126371346858487',zrButtonRoundedtopHorizontalFill=
'rbxassetid://95978592996094',zzz='rbxassetid://81661835392914',number0Circle=
'rbxassetid://112630144563845',note='rbxassetid://93279801394323',number10Square
='rbxassetid://81808119537499',doc='rbxassetid://80680488161934',
number6AltSquare='rbxassetid://133921705918574',letterNCircle=
'rbxassetid://108501754774630',cursorarrowMotionlinesClick=
'rbxassetid://81573780818011',number26Square='rbxassetid://72769891775076',
letterBSquare='rbxassetid://107926268990493',squareshapeDottedSplit2x2=
'rbxassetid://91166447813616',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionMiddleAndLower=
'rbxassetid://95139994219690',letterRJoystickPressDown=
'rbxassetid://101313826207669',number50Square='rbxassetid://89126185617207',
numeric4hCircle='rbxassetid://108759735497325',letterACircle=
'rbxassetid://102043519807680',flagCheckered2Crossed=
'rbxassetid://78412090520637',cursorarrowSlash='rbxassetid://91144329352020',
number0Square='rbxassetid://83690626547054',docZipper=
'rbxassetid://96676285483415',numeric2h='rbxassetid://105497397405088',
gobackward30='rbxassetid://140354039230051',letterKCircle=
'rbxassetid://126766755298208',textformatAbc='rbxassetid://138305677898152',
shieldCheckered='rbxassetid://122359446295344',beatsFitProRight=
'rbxassetid://119699746025879',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionLower=
'rbxassetid://95211211764474',number44Circle='rbxassetid://95645523276973',
number1Circle='rbxassetid://90420045405973',beatsPowerbeatsproChargingcase=
'rbxassetid://129174227736582',squareshapeSplit2x2Dotted=
'rbxassetid://128554723537974',number19Square='rbxassetid://102272936095513',
number31Square='rbxassetid://72665219530870',cursorarrowClickBadgeClock=
'rbxassetid://96674815416136',letterCSquare='rbxassetid://77342805733080',
number4Square='rbxassetid://85342885629372',letterRButtonRoundedbottomHorizontal
='rbxassetid://127892690915857',figureSoccer='rbxassetid://116190117656300',
waterWavesAndArrowDownTrianglebadgeExclamationmark=
'rbxassetid://126530403017273',number9AltCircle='rbxassetid://89157942477413',
arrowTriangle2CirclepathCircle='rbxassetid://137167033413367',number12Lane=
'rbxassetid://122996912273287',letterDCircle='rbxassetid://77271013016863',
micCircle='rbxassetid://97798740260123',number3Lane=
'rbxassetid://123566814024217',cursorarrowClick='rbxassetid://120755931811218',
number09Circle='rbxassetid://76455988018714',number37Square=
'rbxassetid://111356313667440',number46Square='rbxassetid://71827970370485',
ipodshuffleGen2='rbxassetid://85111088101023',chartBarDocHorizontal=
'rbxassetid://88206449206082',textformat123='rbxassetid://134142879344254',
number9Square='rbxassetid://113640399773664',number23Circle=
'rbxassetid://113967161448579',letterLJoystickTiltDown=
'rbxassetid://109426620639396',number08Square='rbxassetid://128176821770996',
airpodproLeft='rbxassetid://95793086337265',beatsStudiobudsplusChargingcase=
'rbxassetid://125879752007426',textformatAbcDottedunderline=
'rbxassetid://94626317959618',arrowTriangleCapsulepath=
'rbxassetid://79935404561753',goforwardPlus='rbxassetid://130621369072851',
number22Square='rbxassetid://107808365980228',number07Square=
'rbxassetid://80554919883042',cursorarrowRays='rbxassetid://126392116415147',
headProfileArrowForwardAndVisionpro='rbxassetid://121693109509839',flagCheckered
='rbxassetid://78821229595515',number29Circle='rbxassetid://112151950673070',
letterXSquareroot='rbxassetid://80429022258285',number23Square=
'rbxassetid://126327561252667',letterZCircle='rbxassetid://109541227310226',
ipodshuffleGen3='rbxassetid://123523059376894',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionMiddle=
'rbxassetid://79055808238898',
figureSeatedSideAirDistributionUpperAngledAndMiddleAndLowerAngled=
'rbxassetid://112235343241027',letterLSquare='rbxassetid://102129122454965',
letterMCircle='rbxassetid://105252616936701',figureSeatedSide=
'rbxassetid://103157176969588',rectangleInsetBadgeRecord=
'rbxassetid://80945153582789',number05Square='rbxassetid://114379850471491',
number28Circle='rbxassetid://77630558937328',number11Square=
'rbxassetid://137943364469277',letterYSquare='rbxassetid://80658772608290',
arrowTriangleMerge='rbxassetid://135675192910274',
pointBottomleftForwardToArrowtriangleUturnScurvepath=
'rbxassetid://137756040106336',letterISquare='rbxassetid://78227741894490',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionUpperAndMiddleAndLower
='rbxassetid://133887310459410',figureSeatedSideAirbagOff2=
'rbxassetid://123574096899524',textformat12='rbxassetid://96656679869431',
numeric4a='rbxassetid://86756867568912',number02Circle=
'rbxassetid://133242670562001',figureSeatedSideAirbagOn=
'rbxassetid://112751749735103',arrowTriangle2CirclepathDocOnClipboard=
'rbxassetid://102874106989561',ipodshuffleGen1='rbxassetid://85956093711602',
beatsFitProLeft='rbxassetid://116602459616537',arrowDownDoc=
'rbxassetid://126263364298576',visionproBadgePlay='rbxassetid://122979325623328'
,waterWavesAndArrowUp='rbxassetid://117956742428464',
exclamationmarkArrowCirclepath='rbxassetid://111446640991646',
checkmarkGobackward='rbxassetid://137921605172447',waveformBadgeMic=
'rbxassetid://140630166066509',numeric4aCircle='rbxassetid://80949635570356',
beatsStudiobudsplusRight='rbxassetid://118741913661751',number01Square=
'rbxassetid://97241538934163',letterRJoystick='rbxassetid://77839293235193',
visionproBadgeExclamationmark='rbxassetid://78812515285709',airpodproRight=
'rbxassetid://74684142613428',cursorarrowClick2='rbxassetid://131954684779465',
number6AltCircle='rbxassetid://132108212531324',letterESquare=
'rbxassetid://130805805047117',letterSSquare='rbxassetid://137609708051079',
number4AltCircle='rbxassetid://120280636483094',
airpodsproChargingcaseWirelessRadiowavesLeftAndRight=
'rbxassetid://137171665646568',airpodsproChargingcaseWireless=
'rbxassetid://111093760650540',docOnDoc='rbxassetid://74221368188325',
ipodtouchSlash='rbxassetid://71827533045992',number7Circle=
'rbxassetid://91048231428377',cloudRainbowHalf='rbxassetid://80949891966526',
returnGlyph='rbxassetid://125022377592914',number38Circle=
'rbxassetid://140658654909786',number35Circle='rbxassetid://128638587888904',
arrowTriangleBranch='rbxassetid://106848864851086',number41Circle=
'rbxassetid://81051156411638',number47Square='rbxassetid://130355817586206',
beatsStudiobudsplus='rbxassetid://71975225998517',noteText=
'rbxassetid://128260562606530',number10Lane='rbxassetid://81314525759681',
letterRJoystickTiltLeft='rbxassetid://105136001525486',numeric4h=
'rbxassetid://111499849309749',number41Square='rbxassetid://108180042091768',
letterXCircle='rbxassetid://99920343804208',number36Circle=
'rbxassetid://124580301053177',number4AltSquare='rbxassetid://122930727055244',
number06Circle='rbxassetid://137452105712472',number2Square=
'rbxassetid://135434406067611',letterOSquare='rbxassetid://100189064332452',
airplayvideoBadgeExclamationmark='rbxassetid://118815409444339',
noteTextBadgePlus='rbxassetid://103069459660634',docAppend=
'rbxassetid://92502742629439',arrowCounterclockwiseIcloud=
'rbxassetid://76284977441664',steeringwheelAndLock='rbxassetid://74743575328404'
,figureSeatedSideAirbagOff='rbxassetid://104984860910066',number40Circle=
'rbxassetid://76284811463961',ipadAndIphone='rbxassetid://133274203016358',
figureSeatedSideAirDistributionUpperAngledAndMiddle=
'rbxassetid://110778248234270',number05Circle='rbxassetid://130314809611820',
creditcardAnd123='rbxassetid://87625010126625',letterJSquareOnSquare=
'rbxassetid://136068707644750',letterNSquare='rbxassetid://134128630622949',
gobackward45='rbxassetid://93434813605748',docPlaintext=
'rbxassetid://116104151169652',number44Square='rbxassetid://74196270639498',
number18Square='rbxassetid://80311469813477',airplayvideo=
'rbxassetid://84461284428154',arrowUpDocOnClipboard=
'rbxassetid://99871373237994',footballCircle='rbxassetid://82719329435185',
iphoneAndArrowForward='rbxassetid://117210262149661',number49Circle=
'rbxassetid://85012410965666',figureSeatedSideAirDistributionMiddleAndLower=
'rbxassetid://118216495126795',beatsStudiobudRight='rbxassetid://92812822483138'
,number2Brakesignal='rbxassetid://130026522834900',number45Square=
'rbxassetid://112633410131411',ipodtouchLandscape='rbxassetid://84719307699005',
gobackward90='rbxassetid://108207845332277',goforward=
'rbxassetid://131297950123949',number1Brakesignal='rbxassetid://79144309389823',
arrowTriangleSwap='rbxassetid://127274138579155',letterFCursiveCircle=
'rbxassetid://88414197139904',number17Square='rbxassetid://73499070638265',
visionproAndArrowForward='rbxassetid://108237299822657',goforward45=
'rbxassetid://90174945269280',abc='rbxassetid://100440409146443',goforward5=
'rbxassetid://92986838147448',number1Magnifyingglass=
'rbxassetid://111096049925424',letterHSquareOnSquare=
'rbxassetid://138633232751099',cursorarrow='rbxassetid://76353347413637',
letterKSquare='rbxassetid://132054295015575',arrowCirclepath=
'rbxassetid://82375876675933',number5Lane='rbxassetid://80082125386311',
homepodAndHomepodmini='rbxassetid://128138460912737',dollarsignArrowCirclepath=
'rbxassetid://111141236452341',carTopFrontleftArrowtriangle=
'rbxassetid://74249929591233',musicMic='rbxassetid://126510932173223',
number13Circle='rbxassetid://117905874629917',letterQSquare=
'rbxassetid://138412895934294',letterHSquare='rbxassetid://119444843840302',
homepodminiAndAppletv='rbxassetid://96899217298462',number14Square=
'rbxassetid://87120163705904',number5Circle='rbxassetid://84249571663594',
number6Square='rbxassetid://136827465810666',wandAndStars=
'rbxassetid://95449961416091',airplayaudio='rbxassetid://132916942955864',
number07Circle='rbxassetid://102549222409891',
figureSeatedSideAirDistributionUpperAngledAndLowerAngled=
'rbxassetid://128830311959827',letterUSquare='rbxassetid://76708256054317',
number06Square='rbxassetid://103212010162769',number42Circle=
'rbxassetid://105367690120970',ipodtouch='rbxassetid://119129980411950',
docViewfinder='rbxassetid://137034209283570',number2Lane=
'rbxassetid://76895941784764',number1Lane='rbxassetid://125260612972564',
visionproCircle='rbxassetid://70783957641063',number33Square=
'rbxassetid://91723950606376',docTextBelowEcg='rbxassetid://111731877748125',
number32Circle='rbxassetid://102701322952852',letterGCircle=
'rbxassetid://101617051624970',number00Circle='rbxassetid://131779637005640',
number43Square='rbxassetid://114456062917463',number22Circle=
'rbxassetid://79147656530403',number42Square='rbxassetid://121398683227303',
numeric4l='rbxassetid://132669284716581',number34Square=
'rbxassetid://98356773601222',letterFCursive='rbxassetid://129129749457489',
letterICircle='rbxassetid://100265252155056',letterJCircle=
'rbxassetid://127681856901613',letterK='rbxassetid://93236576104824',number6Lane
='rbxassetid://120411900425268',number35Square='rbxassetid://114874576219731',
number28Square='rbxassetid://101516015146640',letterLJoystickTiltLeft=
'rbxassetid://88760036840814',docBadgePlus='rbxassetid://124537298304533',
iphoneAndArrowLeftAndArrowRight='rbxassetid://104339904723080',letterHCircle=
'rbxassetid://104755888415516',number45Circle='rbxassetid://131982584078162',
letterBCircle='rbxassetid://81796888108964',number48Circle=
'rbxassetid://100680920554029',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionUpperAndLower=
'rbxassetid://118828536958349',micSquare='rbxassetid://113336595252301',
letterOCircle='rbxassetid://102216372092166',letterRJoystickTiltDown=
'rbxassetid://107724362619264',letterRJoystickTiltRight=
'rbxassetid://110960582214040',arrowUpAndDownRighttriangleUpRighttriangleDown=
'rbxassetid://89990169721189',number10Circle='rbxassetid://96193951740646',
number30Circle='rbxassetid://93539842298014',letterUCircle=
'rbxassetid://100569535331718',figureRower='rbxassetid://101478600974292',
number16Square='rbxassetid://127190639879155',beatsFitPro=
'rbxassetid://122083986744951',number01Circle='rbxassetid://138017951861028',
arrowTriangle2Circlepath='rbxassetid://97876840821545',football=
'rbxassetid://99824306110508',letterVSquare='rbxassetid://129063617167906',
number17Circle='rbxassetid://104117985546346',number03Circle=
'rbxassetid://105983470184277',arrowTriangleTurnUpRightCircle=
'rbxassetid://81052567291587',number11Circle='rbxassetid://121287509877595',
arrowTriangleTurnUpRightDiamond='rbxassetid://88682763036554',docBadgeGearshape=
'rbxassetid://75017579898518',number13Square='rbxassetid://117293639837435',
number7Square='rbxassetid://128474224252993',goforward15=
'rbxassetid://91999877907911',number03Square='rbxassetid://132291497347326',
cursorarrowAndSquareOnSquareDashed='rbxassetid://123035396911468',number8Circle=
'rbxassetid://90175124244732',lockDoc='rbxassetid://122591748345523',
letterRCircle='rbxassetid://71266917331154',ipodshuffleGen4=
'rbxassetid://73762011203526',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionUpper=
'rbxassetid://112780319350991',letterJSquare='rbxassetid://70614371401130',
gobackward10='rbxassetid://90559603880621',letterTCircle=
'rbxassetid://75623106527183',sharedWithYouSlash='rbxassetid://110559749416219',
airplayaudioBadgeExclamationmark='rbxassetid://136447514823399',letterQCircle=
'rbxassetid://121158947718797',number04Square='rbxassetid://104100419385488',
arrowRectanglepath='rbxassetid://122042553990804',macbookAndVisionpro=
'rbxassetid://127278593229556',docBadgeEllipsis='rbxassetid://131787139108704',
airpodsmax='rbxassetid://102938893282204',person2Gobackward=
'rbxassetid://77336790373231',letterLJoystickPressDown=
'rbxassetid://101991839887936',figureSeatedSideAirDistributionMiddle=
'rbxassetid://92433515109818',numeric4kTv='rbxassetid://138479967752101',
letterPCircle='rbxassetid://133454893649760',letterCCircle=
'rbxassetid://102283325788464',leafArrowTriangleCirclepath=
'rbxassetid://84475508392251',docText='rbxassetid://106048817459549',
gobackwardMinus='rbxassetid://92431716781150',hifispeakerAndHomepodmini=
'rbxassetid://104285147267424',docTextMagnifyingglass=
'rbxassetid://86983114420254',figureSkating='rbxassetid://131519789461691',
airpodspro='rbxassetid://116114855183538',
figureSeatedSideWindshieldFrontAndHeatWaves='rbxassetid://87077410641628',
number39Square='rbxassetid://110607591007885',letterRJoystickTiltUp=
'rbxassetid://71286967299311',letterSCircle='rbxassetid://83393144046860',
number02Square='rbxassetid://99179290111993',number15Square=
'rbxassetid://78052584911395',number9AltSquare='rbxassetid://127573342279334',
cursorarrowMotionlines='rbxassetid://117420120397428',letterPSquare=
'rbxassetid://121771081041226',number11Lane='rbxassetid://103036455180106',
number123Rectangle='rbxassetid://115605993616370',number12Circle=
'rbxassetid://95488831711839',number09Square='rbxassetid://87408221362281',
letterRSquare='rbxassetid://135777530848446',number34Circle=
'rbxassetid://76108893775703',number18Circle='rbxassetid://102380885337705',
number38Square='rbxassetid://87276444787352',lineDiagonalArrow=
'rbxassetid://92568642919457',number9Circle='rbxassetid://122405410433743',
number19Circle='rbxassetid://134713999920408',visionpro=
'rbxassetid://76932342920990',number46Circle='rbxassetid://98121889785827',
letterECircle='rbxassetid://110939040840018',
letterLButtonRoundedbottomHorizontal='rbxassetid://86796430696473',
figureDressLineVerticalFigure='rbxassetid://100940012571116',
arrowTriangle2CirclepathIcloud='rbxassetid://89703160887614',number1Square=
'rbxassetid://108186243137995',number21Square='rbxassetid://100575245011241',
number33Circle='rbxassetid://76331950936098',personAndArrowLeftAndArrowRight=
'rbxassetid://128164370218812',number12Square='rbxassetid://134346701257530',
docOnClipboard='rbxassetid://94277113748864',number48Square=
'rbxassetid://137504486853690',number25Circle='rbxassetid://103932230280729',
arcadeStickAndArrowLeftAndArrowRight='rbxassetid://113538637882184',docCircle=
'rbxassetid://114937888569701',gearshapeArrowTriangle2Circlepath=
'rbxassetid://84641602565527',number25Square='rbxassetid://85964236323828',
numeric4lCircle='rbxassetid://81144013373119',letterLJoystickTiltRight=
'rbxassetid://123427118118507',number29Square='rbxassetid://126060868481076',
micSlashCircle='rbxassetid://124310703535746',
gaugeOpenWithLinesNeedle33percentAndArrowtriangleFrom0percentTo50percent=
'rbxassetid://81580637007677',carTopRearleftArrowtriangle=
'rbxassetid://132477167189845',number27Square='rbxassetid://78907626263409',
number32Square='rbxassetid://97548734649989',number24Square=
'rbxassetid://102948515141281',number36Square='rbxassetid://128676757513519',
letterLJoystickTiltUp='rbxassetid://108699411245416',letterASquare=
'rbxassetid://123876841192249',number43Circle='rbxassetid://116742062830209',
number3Square='rbxassetid://100151903595968',wandAndStarsInverse=
'rbxassetid://108387310992441',beatsPowerbeatsproLeft=
'rbxassetid://132454103156247',gobackward5='rbxassetid://97130008586442',
figureSeatedSideAutomatic='rbxassetid://136215915659039',number14Circle=
'rbxassetid://108407748009645',number30Square='rbxassetid://92360148508407',
homepodmini2='rbxassetid://138072319954848',number7Lane=
'rbxassetid://89152600086974',number8Square='rbxassetid://103037928409169',
number9Lane='rbxassetid://118878335756561',
arrowLeftAndRightRighttriangleLeftRighttriangleRight=
'rbxassetid://103119872066027',letterLCircle='rbxassetid://115151845775938',
number40Square='rbxassetid://108964733911464',letterLJoystick=
'rbxassetid://126954698608958',letterMSquare='rbxassetid://91788346353476',
airplayvideoCircle='rbxassetid://76641158810884',goforward90=
'rbxassetid://81147746129102',micAndSignalMeter='rbxassetid://98371685797325',
letterVCircle='rbxassetid://83920398217229',flagCheckeredCircle=
'rbxassetid://123648433572775',cursorarrowSlashSquare=
'rbxassetid://95513304668296',number8Lane='rbxassetid://135579479621822',
carTopFrontrightArrowtriangle='rbxassetid://109439050535736',
letterRSquareOnSquare='rbxassetid://123053148394613',gobackward75=
'rbxassetid://140735752535943',letterFSquare='rbxassetid://80222891036830',
visionproSlashCircle='rbxassetid://116051094478142',number3Circle=
'rbxassetid://82210102360256',number20Circle='rbxassetid://119790353650997',
number49Square='rbxassetid://112216977302610',
figureSeatedSideAirDistributionLower='rbxassetid://120257665940386',
dotsAndLineVerticalAndCursorarrowRectangle='rbxassetid://82575719013218',
beatsPowerbeatspro='rbxassetid://91388282815385',letterXSquare=
'rbxassetid://123476212380657',micBadgeXmark='rbxassetid://90776924897027',
letterYCircle='rbxassetid://120543405393753',musicMicCircle=
'rbxassetid://121995856123205',number26Circle='rbxassetid://110095157711014',
arrowRightDocOnClipboard='rbxassetid://84583825314018',number5Square=
'rbxassetid://92555254652509',number31Circle='rbxassetid://117202855882818',
letterZSquare='rbxassetid://139916717288653',arrowUpDoc=
'rbxassetid://130298316589925',gobackward='rbxassetid://91320889824011',
carTopRearrightArrowtriangle='rbxassetid://121164497326761',docTextImage=
'rbxassetid://122105011236494',beatsFitProChargingcase=
'rbxassetid://120936645934230',rectangleCheckered='rbxassetid://93153326915076',
visionproSlash='rbxassetid://118082278749251',macwindowAndCursorarrow=
'rbxassetid://90741041437063',sharedWithYouCircle='rbxassetid://105105656683870'
,caseGylph='rbxassetid://72684442825623',goforward10=
'rbxassetid://136515914036455',gymBag='rbxassetid://91936141424860',
docBadgeArrowUp='rbxassetid://80297421254328',homepodmini=
'rbxassetid://93368409427047',exclamationmarkArrowTriangle2Circlepath=
'rbxassetid://121048701816249',number27Circle='rbxassetid://80413679989648',
airplayaudioCircle='rbxassetid://88830131647623',number39Circle=
'rbxassetid://127160538226349',beatsStudiobudLeft='rbxassetid://123610938062441'
,gobackward15='rbxassetid://120316938540272',number15Circle=
'rbxassetid://101007633009470',waterWavesAndArrowDown=
'rbxassetid://108671761307420',number50Circle='rbxassetid://76596482604277',
contextualmenuAndCursorarrow='rbxassetid://123228274012415',numeric2hCircle=
'rbxassetid://70624293530403',number21Circle='rbxassetid://115011080119497',
beatsStudiobudsplusLeft='rbxassetid://111603577383991',arrowClockwiseHeart=
'rbxassetid://89932974116238',gobackward60='rbxassetid://91215922364999',
number00Square='rbxassetid://81236373352019',sharedWithYou=
'rbxassetid://99587894742741',envelopeArrowTriangleBranch=
'rbxassetid://124377309512740',docRichtext='rbxassetid://94749196343692',
number47Circle='rbxassetid://110683991524351',letterWSquare=
'rbxassetid://83322547030564',arrowTriangle2CirclepathCamera=
'rbxassetid://110761440206205',beatsPowerbeatsproRight=
'rbxassetid://121014913156174',figureSeatedSideAirDistributionUpper=
'rbxassetid://80332126775420',letterTSquare='rbxassetid://116018632541398',
number37Circle='rbxassetid://105355724679695',number08Circle=
'rbxassetid://133051884093292',number4Lane='rbxassetid://80369915269072',
micBadgePlus='rbxassetid://124905697228070',micSlash=
'rbxassetid://77413617305085',ipadAndIphoneSlash='rbxassetid://98585690423131',
number6Circle='rbxassetid://139508584419391',sliderHorizontal2Gobackward=
'rbxassetid://82873088218553',number2Circle='rbxassetid://115644023941063',
letterGSquare='rbxassetid://101108516134256',circleBottomrighthalfCheckered=
'rbxassetid://122575558098594',docBadgeClock='rbxassetid://106217049362270',
letterDSquare='rbxassetid://71745998559849',filemenuAndCursorarrow=
'rbxassetid://103877132330792',clockArrow2Circlepath=
'rbxassetid://120448260426448',arrowClockwiseIcloud=
'rbxassetid://119564317606359',number24Circle='rbxassetid://77688026724586',
figureSeatedSideWindshieldFrontAndHeatWavesAirDistributionUpperAndMiddle=
'rbxassetid://117604588619581',
sliderHorizontal2RectangleAndArrowTriangle2Circlepath=
'rbxassetid://114334030505190',
figureSeatedSideAirDistributionMiddleAndLowerAngled=
'rbxassetid://132877218661072',goforward75='rbxassetid://71594405050565',
arrowTrianglePull='rbxassetid://92844954623247',number20Square=
'rbxassetid://73427706736721',clockArrowCirclepath='rbxassetid://83500708276723'
,homekit='rbxassetid://129816863247706',number04Circle=
'rbxassetid://116987436384055',cursorarrowSquare='rbxassetid://131316405162767',
letterWCircle='rbxassetid://107802977183125',repeatGlyph=
'rbxassetid://94715683784128',number4Circle='rbxassetid://113950512097158',
goforward60='rbxassetid://116153177521739',mic='rbxassetid://70559142840213',
figureSeatedSideAirbagOn2='rbxassetid://133224719349931',number16Circle=
'rbxassetid://107648080370730',letterFCircle='rbxassetid://75292206915955',
dotCircleAndCursorarrow='rbxassetid://115122421262820',goforward30=
'rbxassetid://77322694446691'}end function a.f()local c=a.cache.f if not c then
c={c=b()}a.cache.f=c end return c.c end end do local b=function()local b,c=a.e()
,a.d()local d,e,f,g=b.Workspace,b.Lighting,c.Create,function(d,e,f,g,h)return(d-
e)*(h-g)/(f-e)+g end local h,i=function(h,i)local j=d.CurrentCamera:
ScreenPointToRay(h.X,h.Y)return j.Origin+j.Direction*i end,function()local h=d.
CurrentCamera.ViewportSize.Y return g(h,0,2560,8,56)end local j=function(j)local
k,l,m,n,o=Instance.new('Folder',d.CurrentCamera),{},{topLeft=Vector2.new(),
topRight=Vector2.new(),bottomRight=Vector2.new()},(f'Part'{Color=Color3.new(0,0,
0),Material=Enum.Material.Glass,Size=Vector3.new(1,1,0),Anchored=true,CanTouch=
false,CanCollide=false,CanQuery=false,Locked=true,CastShadow=false,Transparency=
0.98,f'SpecialMesh'{MeshType=Enum.MeshType.Brick,Offset=Vector3.new(0,0,-1E-6)}}
),f'DepthOfFieldEffect'{FarIntensity=0,NearIntensity=1,InFocusRadius=0.1,Parent=
e}local p=n:FindFirstChildWhichIsA'SpecialMesh'j=j or 0.001 local q,r=function(q
,r)m.topLeft=r m.topRight=r+Vector2.new(q.X,0)m.bottomRight=r+q end,function()
local q=d.CurrentCamera local r,s,t,u=(q and{(q.CFrame)}or{(CFrame.identity)})[1
],m.topLeft,m.topRight,m.bottomRight local v,w,x=h(s,j),h(t,j),h(u,j)local y,z=(
w-v).Magnitude,(w-x).Magnitude n.CFrame=CFrame.fromMatrix((v+x)/2,r.XVector,r.
YVector,r.ZVector)if p then p.Scale=Vector3.new(y,z,0)end end local s,t=function
(s)local t=i()local u,v=s.AbsoluteSize-Vector2.new(t,t),s.AbsolutePosition+
Vector2.new(t/2,t/2)q(u,v)task.spawn(r)end,function()local s=d.CurrentCamera if
not s then return end l[#l+1]=s:GetPropertyChangedSignal'CFrame':Connect(r)l[#l+
1]=s:GetPropertyChangedSignal'ViewportSize':Connect(r)l[#l+1]=s:
GetPropertyChangedSignal'FieldOfView':Connect(r)task.spawn(r)end n.Parent=k n.
Destroying:Connect(function()for u,v in l do pcall(function()o:Destroy()k:
Destroy()v:Disconnect()end)end end)t()return s,n end return function(k,l)local m
,n,o={},j(l)m.SetVisibility=function(p)o.Transparency=p and 0.98 or 1 end k:
GetPropertyChangedSignal'AbsolutePosition':Connect(function()n(k)end)k:
GetPropertyChangedSignal'AbsoluteSize':Connect(function()n(k)end)k:
GetPropertyChangedSignal'Visible':Connect(function()m.SetVisibility(k.Visible)
end)k.Destroying:Connect(function()o:Destroy()end)m.Model=o n(k)return m end end
function a.g()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.
c end end do local b=function()return{UIBlur=a.g()}end function a.h()local c=a.
cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local b=
function()return function(b)local c,d=a.d(),a.e()local e,f,g=c.Create,d.
TweenService,{}g.Body=(e'Frame'{Name='TextField',AutomaticSize=Enum.
AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromOffset(150,23),SizeConstraint=Enum.SizeConstraint.RelativeXX,e
'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,5)},e'UIStroke'{Name=
'UIStroke',ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,__dynamicKeys
={Color=b.Theme.Controls.ViewBorder[1],Transparency=b.Theme.Controls.ViewBorder[
2]}},e'TextBox'{Name='Field',AutomaticSize=Enum.AutomaticSize.XY,Size=UDim2.
fromOffset(138,0),BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
CursorPosition=-1,TextXAlignment=Enum.TextXAlignment.Left,FontFace=Font.new
'rbxassetid://12187365364',PlaceholderText='',Text='',TextSize=15,__dynamicKeys=
{PlaceholderColor3=b.Theme.Text.Tertiary[1],TextTransparency=b.Theme.Text.
Tertiary[2]},__contextKeys={_general=function()local h=g.Field if not h then
return end if h.Text==''then h.PlaceholderColor3=b.Theme.Text.Tertiary[1].Value
h.TextTransparency=b.Theme.Text.Tertiary[2].Value else h.TextColor3=b.Theme.Text
.Primary[1].Value h.TextTransparency=b.Theme.Text.Primary[2].Value end end,
TextTransparency=function()if not g.Field then return 1 end return g.Field.Text
==''and b.Theme.Text.Tertiary[2].Value or b.Theme.Text.Primary[2].Value end},e
'UIPadding'{Name='UIPadding',PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4
)}},e'UIPadding'{Name='UIPadding',PaddingLeft=UDim.new(0,6),PaddingRight=UDim.
new(0,6)},e'UIListLayout'{Name='UIListLayout',SortOrder=Enum.SortOrder.
LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment
=Enum.VerticalAlignment.Center,FillDirection=Enum.FillDirection.Horizontal,
Padding=UDim.new(0,4)}})g.Stroke=(g.Body:FindFirstChild'UIStroke')g.Padding=(g.
Body:FindFirstChild'UIPadding')g.Corner=(g.Body:FindFirstChild'UICorner')g.
Layout=(g.Body:FindFirstChild'UIListLayout')g.Field=(g.Body:FindFirstChild
'Field')g.FieldPadding=(g.Field:FindFirstChild'UIPadding')local h,i,j=TweenInfo.
new(0.13,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),(TweenInfo.new(0.2,Enum
.EasingStyle.Sine,Enum.EasingDirection.Out))g.Field.Focused:Connect(function()if
j then j:Cancel()end j=f:Create(g.Stroke,h,{Color=b.Theme.Controls.
SelectionStroke[1].Value,Transparency=b.Theme.Controls.SelectionStroke[2].Value,
Thickness=3})j:Play()end)g.Field.FocusLost:Connect(function()if j then j:Cancel(
)end j=f:Create(g.Stroke,i,{Color=b.Theme.Controls.ViewBorder[1].Value,
Transparency=b.Theme.Controls.ViewBorder[2].Value,Thickness=1})j:Play()end)g.
Field:GetPropertyChangedSignal'Text':Connect(function()if g.Field.Text==''then g
.Field.PlaceholderColor3=b.Theme.Text.Tertiary[1].Value g.Field.TextTransparency
=b.Theme.Text.Tertiary[2].Value else g.Field.TextColor3=b.Theme.Text.Primary[1].
Value g.Field.TextTransparency=b.Theme.Text.Primary[2].Value end end)return g
end end function a.i()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end
return c.c end end do local b=function()return function(b)local c,d=a.d(),a.i()(
b)local e,f,g,h,i,j=c.Create,{},0,{},function(e)local f,g=e.AbsolutePosition,e.
AbsoluteSize return{Left=f.X,Right=f.X+g.X,Top=f.Y,Bottom=f.Y+g.Y}end h.Body=(e
'Frame'{Name='Toolbar',BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size
=UDim2.new(1,0,0,52),__dynamicKeys={BackgroundColor3=b.Theme.Controls.Titlebar[1
],BackgroundTransparency=b.Theme.Controls.Titlebar[2]},e'UICorner'{Name=
'UICorner',CornerRadius=UDim.new(0,10)},e'Frame'{Name='Shadow',AnchorPoint=
Vector2.new(1,0),BackgroundColor3=Color3.fromRGB(234,234,234),
BackgroundTransparency=0.75,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0
,Position=UDim2.fromScale(1,1),Size=UDim2.new(1,0,0,2),ZIndex=0,__dynamicKeys={
BackgroundColor3=b.Theme.Controls.TitlebarShadow.Background[1],
BackgroundTransparency=b.Theme.Controls.TitlebarShadow.Background[2]},e
'UIGradient'{Name='UIGradient',Color=ColorSequence.new{ColorSequenceKeypoint.
new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(0,
0,0))},Rotation=-90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0
,0.35),NumberSequenceKeypoint.new(1,0.35)},__dynamicKeys={Color=b.Theme.Controls
.TitlebarShadow.Color,Transparency=b.Theme.Controls.TitlebarShadow.Transparency}
}},e'Frame'{Name='Content',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromScale(1,1),e'Frame'{Name='Leading',BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Size=UDim2.fromScale(0,1),e'UIListLayout'{Name='UIListLayout'
,FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,8),SortOrder=
Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},e
'Frame'{Name='TitleSubtitle',AutomaticSize=Enum.AutomaticSize.XY,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=2,e
'UIListLayout'{Name='UIListLayout',SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center},e'TextLabel'{Name='Subtitle',
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,FontFace=Font.new('rbxassetid://12187365364',
Enum.FontWeight.Medium,Enum.FontStyle.Normal),LayoutOrder=1,RichText=true,Size=
UDim2.fromOffset(0,14),Text='Subtitle',TextColor3=Color3.fromRGB(0,0,0),TextSize
=12,Visible=false,__dynamicKeys={TextColor3=b.Theme.Text.Secondary[1],
TextTransparency=b.Theme.Text.Secondary[2]}},e'TextLabel'{Name='Title',
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new('rbxassetid://12187365364',Enum.FontWeight.SemiBold,Enum.
FontStyle.Normal),LineHeight=0,RichText=true,Size=UDim2.fromOffset(0,20),Text=
'Title',TextSize=16,__dynamicKeys={TextColor3=b.Theme.Text.Primary[1],
TextTransparency=b.Theme.Text.Primary[2]}}},e'UIPadding'{Name='UIPadding',
PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)},e'Frame'{Name=
'NavigationButtons',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,LayoutOrder=1,e'UIListLayout'{Name='UIListLayout',
FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,1),SortOrder=Enum
.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},e
'TextButton'{Name='Back',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxasset://fonts/families/SourceSansPro.json',Size=UDim2.
fromOffset(27,20),Text='',TextColor3=Color3.fromRGB(0,0,0),TextSize=14,e
'ImageLabel'{Name='Image',AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://137248392050045',ImageColor3=Color3.fromRGB(0,0,0),Position=
UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(9,15),__dynamicKeys={ImageColor3=
b.Theme.Text.Tertiary[1],ImageTransparency=b.Theme.Text.Tertiary[2]},
__contextKeys={ImageColor3=function()local k,l=g>1,j.Theme.Text return(k and l.
Secondary[1].Value)or l.Tertiary[1].Value end,ImageTransparency=function()local
k,l=g>1,j.Theme.Text return(k and l.Secondary[2].Value)or l.Tertiary[2].Value
end}}},e'TextButton'{Name='Forward',BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxasset://fonts/families/SourceSansPro.json',LayoutOrder=1,
Size=UDim2.fromOffset(27,20),Text='',TextColor3=Color3.fromRGB(0,0,0),TextSize=
14,e'ImageLabel'{Name='Image',AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Image='rbxassetid://95285878898359',Position=
UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(9,15),__dynamicKeys={ImageColor3=
b.Theme.Text.Tertiary[1],ImageTransparency=b.Theme.Text.Tertiary[2]},
__contextKeys={ImageColor3=function()local k,l=g<#f,j.Theme.Text return(k and l.
Secondary[1].Value)or l.Tertiary[1].Value end,ImageTransparency=function()local
k,l=g<#f,j.Theme.Text return(k and l.Secondary[2].Value)or l.Tertiary[2].Value
end}}}},e'Frame'{Name='SidebarButton',AutomaticSize=Enum.AutomaticSize.XY,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromOffset(38,34
),e'ImageButton'{Name='Image',AnchorPoint=Vector2.new(0.5,0.5),AutoButtonColor=
false,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://74380920233260',Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromOffset(20,16),__dynamicKeys={ImageColor3=b.Theme.Text.Secondary[1],
ImageTransparency=b.Theme.Text.Secondary[2]}}}},e'UIListLayout'{Name=
'UIListLayout',FillDirection=Enum.FillDirection.Horizontal,HorizontalFlex=Enum.
UIFlexAlignment.Fill,SortOrder=Enum.SortOrder.LayoutOrder},e'Frame'{Name=
'Trailing',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1
,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(0,1),
e'UIPadding'{Name='UIPadding',PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0
,12)},e'UIListLayout'{Name='UIListLayout',HorizontalAlignment=Enum.
HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment
=Enum.VerticalAlignment.Center}}},e'Frame'{Name='CornerClipRight',AnchorPoint=
Vector2.new(1,1),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Position=
UDim2.fromScale(1,1),Size=UDim2.new(0,10,0.5,0),ZIndex=-1,__dynamicKeys={
BackgroundColor3=b.Theme.Controls.Titlebar[1]}},e'Frame'{Name='CornerClipLeft',
AnchorPoint=Vector2.new(0,1),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=
0,Position=UDim2.fromScale(0,1),Size=UDim2.new(0,10,1,0),ZIndex=-1,__dynamicKeys
={BackgroundColor3=b.Theme.Controls.Titlebar[1]}}})h.CornerClipLeft=(h.Body:
FindFirstChild'CornerClipLeft')h.CornerClipRight=(h.Body:FindFirstChild
'CornerClipRight')h.Content=(h.Body:FindFirstChild'Content')h.Leading=(h.Content
:FindFirstChild'Leading')h.Trailing=(h.Content:FindFirstChild'Trailing')h.
NavigationButtons=(h.Leading:FindFirstChild'NavigationButtons')h.Back=(h.
NavigationButtons:FindFirstChild'Back')h.Forward=(h.NavigationButtons:
FindFirstChild'Forward')h.SidebarButton=(h.Leading:FindFirstChild'SidebarButton'
:FindFirstChild'Image')h.TitleStack=(h.Leading:FindFirstChild'TitleSubtitle')h.
Title=(h.TitleStack:FindFirstChild'Title')h.Subtitle=(h.TitleStack:
FindFirstChild'Subtitle')h.SearchField=d h.SearchField.Body.Size=UDim2.
fromOffset(126,28)h.SearchField.Field.Size=UDim2.fromOffset(90,0)h.SearchField.
Layout.Padding=UDim.new(0,8)h.SearchField.Field.LayoutOrder=1 h.SearchField.
Field.PlaceholderText='Search'h.SearchField.Padding.PaddingLeft=UDim.new(0,7)h.
SearchField.Padding.PaddingRight=UDim.new(0,7)h.SearchField.Corner=UDim.new(0,6)
e'ImageLabel'{Name='ImageLabel',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://120817720539967',Size=UDim2.fromOffset(13,14),Parent=h.
SearchField.Body.__instance,__dynamicKeys={ImageColor3=b.Theme.Text.
PrimaryAccent[1],ImageTransparency=b.Theme.Text.PrimaryAccent[2]}}h.SearchField.
Body.Parent=h.Trailing local k=function()if not j then return end local k,l,m=h.
Back:FindFirstChild'Image',h.Forward:FindFirstChild'Image',j.Theme.Text if k
then local n=g>1 k.ImageColor3=(n and m.Secondary[1].Value)or m.Tertiary[1].
Value k.ImageTransparency=(n and m.Secondary[2].Value)or m.Tertiary[2].Value h.
Back.Interactable=n end if l then local n=g<#f l.ImageColor3=(n and m.Secondary[
1].Value)or m.Tertiary[1].Value l.ImageTransparency=(n and m.Secondary[2].Value)
or m.Tertiary[2].Value h.Forward.Interactable=n end end local l,m=setmetatable({
},{__newindex=function(l,m,n)rawset(f,m,n)k()end,__index=function(l,m)return f[m
]end,__len=function()return#f end}),function(l)if j and j.Tabs then for m,n in
pairs(j.Tabs)do if n.__container==l then n.Selected=true else n.Selected=false
end end end end local n,o=function()h.Back.MouseButton1Click:Connect(function()
if g>1 then g-=1 m(f[g])k()end end)h.Forward.MouseButton1Click:Connect(function(
)if g<#f then g+=1 m(f[g])k()end end)end,function()for n,o in pairs(h.Trailing:
GetChildren())do if not o:IsA'GuiObject'then continue end local p,q=i(o),true
for r,s in pairs(h.Leading:GetChildren())do if not s:IsA'GuiObject'then continue
end local t=i(s)local u=(t.Right>=p.Left and t.Left<=p.Right)and(t.Bottom>=p.Top
and t.Top<=p.Bottom)if u then q=false break end end o.Visible=q end end o()h.
Body:GetPropertyChangedSignal'AbsoluteSize':Connect(o)return h,function(p)j=p n(
)return function(q)for r=#f,g+1,-1 do f[r]=nil end g+=1 l[g]=q end end end end
function a.j()local c=a.cache.j if not c then c={c=b()}a.cache.j=c end return c.
c end end do local b=function()return function(b,c)local d=a.d()local e,f=d.
Create,{}f.Handles=(e'Folder'{Name='Handles',Parent=b,e'Frame'{Name='E',
AnchorPoint=Vector2.new(1,0.5),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(1,0.5),Size=UDim2.new(0,6,1,0),ZIndex=8,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://122180269146343',CursorIcon='rbxassetid://122180269146343',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'N',AnchorPoint=Vector2.new(0.5,0),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(0.5,0),Size=UDim2.new(1,0,0,6),ZIndex=8,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://109321922977357',CursorIcon='rbxassetid://109321922977357',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'NE',AnchorPoint=Vector2.new(1,0),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(1,0),Size=UDim2.fromOffset(10,10),ZIndex=9,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://78578587100983',CursorIcon='rbxassetid://78578587100983',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'NW',BackgroundColor3=Color3.fromRGB(255,0,81),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromOffset(10,10
),ZIndex=9,e'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://127507239458439',CursorIcon='rbxassetid://127507239458439',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'S',AnchorPoint=Vector2.new(0.5,1),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(0.5,1),Size=UDim2.new(1,0,0,6),ZIndex=8,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://109321922977357',CursorIcon='rbxassetid://109321922977357',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'SE',AnchorPoint=Vector2.new(1,1),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(1,1),Size=UDim2.fromOffset(10,10),ZIndex=9,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://127507239458439',CursorIcon='rbxassetid://127507239458439',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'SW',AnchorPoint=Vector2.new(0,1),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(0,1),Size=UDim2.fromOffset(10,10),ZIndex=9,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://78578587100983',CursorIcon='rbxassetid://78578587100983',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}},e'Frame'{Name=
'W',AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=Color3.fromRGB(255,0,81),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(0,0.5),Size=UDim2.new(0,6,1,0),ZIndex=8,e
'UIDragDetector'{Name='UIDragDetector',ActivatedCursorIcon=
'rbxassetid://122180269146343',CursorIcon='rbxassetid://122180269146343',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0}}})c=c or Vector2.
new(0,0)f.N=f.Handles:FindFirstChild'N':FindFirstChild'UIDragDetector'f.S=f.
Handles:FindFirstChild'S':FindFirstChild'UIDragDetector'f.W=f.Handles:
FindFirstChild'W':FindFirstChild'UIDragDetector'f.E=f.Handles:FindFirstChild'E':
FindFirstChild'UIDragDetector'f.NE=f.Handles:FindFirstChild'NE':FindFirstChild
'UIDragDetector'f.SE=f.Handles:FindFirstChild'SE':FindFirstChild'UIDragDetector'
f.NW=f.Handles:FindFirstChild'NW':FindFirstChild'UIDragDetector'f.SW=f.Handles:
FindFirstChild'SW':FindFirstChild'UIDragDetector'local g,h,i={}g.__index=g local
j=function(j,k)local l=Vector2.zero if string.find(k,'N')then l+=Vector2.new(0,-
1)end if string.find(k,'S')then l+=Vector2.new(0,1)end if string.find(k,'W')then
l+=Vector2.new(-1,0)end if string.find(k,'E')then l+=Vector2.new(1,0)end local m
=Vector2.new((l.X~=0)and(j.X*l.X)or 0,(l.Y~=0)and(j.Y*l.Y)or 0)local n=i+m n=
Vector2.new(math.max(c.X,n.X),math.max(c.Y,n.Y))local o=n-i local p=Vector2.new(
l.X<0 and-o.X*0.5 or o.X*0.5,l.Y<0 and-o.Y*0.5 or o.Y*0.5)local q=h+p b.Size=
UDim2.fromOffset(n.X,n.Y)b.Position=UDim2.new(0.5,q.X,0.5,q.Y)end local k=
function(k,l)k.DragStart:Connect(function()i=b.AbsoluteSize h=Vector2.new(b.
Position.X.Offset,b.Position.Y.Offset)end)k.DragContinue:Connect(function()j(
Vector2.new(k.DragUDim2.X.Offset,k.DragUDim2.Y.Offset),l)end)end function g.
CreateClient()k(f.NW,'NW')k(f.NE,'NE')k(f.SW,'SW')k(f.SE,'SE')k(f.E,'E')k(f.W,
'W')k(f.S,'S')k(f.N,'N')end function g.SetEnabled(l)for m,n in pairs(f)do if n:
IsA'UIDragDetector'then n.Enabled=l end end end return g end end function a.k()
local c=a.cache.k if not c then c={c=b()}a.cache.k=c end return c.c end end do
local b=function()return function(b,c)local d=a.d()local e,f,g=d.Create,{},{Exit
={ImageColor3=function()return c.CanExit and b.Theme.Controls.Exit[1].Value or b
.Theme.Controls.WindowControlDisabled[1].Value end,ImageTransparency=function()
return c.CanExit and b.Theme.Controls.Exit[2].Value or b.Theme.Controls.
WindowControlDisabled[2].Value end},Minimize={ImageColor3=function()return c.
CanMinimize and b.Theme.Controls.Minimize[1].Value or b.Theme.Controls.
WindowControlDisabled[1].Value end,ImageTransparency=function()return c.
CanMinimize and b.Theme.Controls.Minimize[2].Value or b.Theme.Controls.
WindowControlDisabled[2].Value end},Zoom={ImageColor3=function()return c.CanZoom
and b.Theme.Controls.Zoom[1].Value or b.Theme.Controls.WindowControlDisabled[1].
Value end,ImageTransparency=function()return c.CanZoom and b.Theme.Controls.Zoom
[2].Value or b.Theme.Controls.WindowControlDisabled[2].Value end}}f.Body=e
'Frame'{Name='WindowControls',AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Position=UDim2.fromScale(0,0.5),Size=UDim2.
fromOffset(92,38),e'UIListLayout'{Name='UIListLayout',FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},e'UIPadding'{Name=
'UIPadding',PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0,20)}}f.Exit=e
'ImageButton'{Name='Exit',AutoButtonColor=false,BackgroundColor3=Color3.fromRGB(
255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Image='rbxassetid://132228700346004',Size=UDim2.fromOffset(12,
12),Parent=f.Body.__instance,__dynamicKeys={ImageColor3=b.Theme.Controls.Exit[1]
,ImageTransparency=b.Theme.Controls.Exit[2]},__contextKeys=g.Exit,e'ImageLabel'{
Name='Stroke',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://94763505860483',Size=UDim2.fromScale(1,1),__dynamicKeys={
ImageColor3=b.Theme.Controls.WindowControlStroke[1],ImageTransparency=b.Theme.
Controls.WindowControlStroke[2]}},e'ImageLabel'{Name='Icon',AnchorPoint=Vector2.
new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency
=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://94781753558308',Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromScale(1,1),Visible=false,__dynamicKeys={ImageColor3=b.Theme.Controls.
WindowControlIcon[1],ImageTransparency=b.Theme.Controls.WindowControlIcon[2]}}}f
.Minimize=e'ImageButton'{Name='Minimize',AutoButtonColor=false,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Image='rbxassetid://132228700346004',
LayoutOrder=1,Size=UDim2.fromOffset(12,12),Parent=f.Body.__instance,
__dynamicKeys={ImageColor3=b.Theme.Controls.Minimize[1],ImageTransparency=b.
Theme.Controls.Minimize[2]},__contextKeys=g.Minimize,e'ImageLabel'{Name='Stroke'
,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://94763505860483',Size=UDim2.fromScale(1,1),__dynamicKeys={
ImageColor3=b.Theme.Controls.WindowControlStroke[1],ImageTransparency=b.Theme.
Controls.WindowControlStroke[2]}},e'ImageLabel'{Name='Icon',AnchorPoint=Vector2.
new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency
=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://118368309445367',Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromScale(1,1),Visible=false,__dynamicKeys={ImageColor3=b.Theme.Controls.
WindowControlIcon[1],ImageTransparency=b.Theme.Controls.WindowControlIcon[2]}}}f
.Zoom=e'ImageButton'{Name='Zoom',AutoButtonColor=false,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Image='rbxassetid://132228700346004',LayoutOrder=2,Size=UDim2
.fromOffset(12,12),Parent=f.Body.__instance,__dynamicKeys={ImageColor3=b.Theme.
Controls.Zoom[1],ImageTransparency=b.Theme.Controls.Zoom[2]},__contextKeys=g.
Zoom,e'ImageLabel'{Name='Stroke',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://94763505860483',Size=UDim2.fromScale(1,1),__dynamicKeys={
ImageColor3=b.Theme.Controls.WindowControlStroke[1],ImageTransparency=b.Theme.
Controls.WindowControlStroke[2]}},e'ImageLabel'{Name='Icon',AnchorPoint=Vector2.
new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency
=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://114376524082699',Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromScale(1,1),Visible=false,__dynamicKeys={ImageColor3=b.Theme.Controls.
WindowControlIcon[1],ImageTransparency=b.Theme.Controls.WindowControlIcon[2]}}}
return f,g end end function a.l()local c=a.cache.l if not c then c={c=b()}a.
cache.l=c end return c.c end end do local b=function()a.b()return function(b,c)
local d,e,f,g,h,i=a.h(),a.e(),a.d(),a.c(),a.j()(b)local j,k,l,m,n=a.k(),f.Create
,e.UserInputService,e.TweenService,b.__container or b.__instance or b local o,p,
q,r,s,t,u,v=k'Frame'{Name='Window',BackgroundTransparency=1,BorderSizePixel=0,
Size=UDim2.fromScale(1,1),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
fromScale(0.5,0.5),Parent=n}.__instance,{}c=c or{}c.Size=c.Size or UDim2.
fromOffset(850,530)c.Maximized=c.Maximized==true c.Minimized=c.Minimized==true c
.Searching=c.Searching~=false c.Resizable=c.Resizable~=false c.Draggable=c.
Draggable~=false c.CanExit=c.CanExit~=false c.CanMinimize=c.CanMinimize~=false c
.CanZoom=c.CanZoom~=false c.Resizable=c.Resizable~=false c.Dropshadow=c.
Dropshadow~=false c.UIBlur=c.UIBlur~=false c.Title=c.Title or'Title'local w,x=a.
l()(b,c)p.Body=(g.Apply(c,k'Frame'{Name='Body',BorderSizePixel=0,AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Parent=o,__dynamicKeys={
BackgroundColor3=b.Theme.Controls.Sidebar[1],BackgroundTransparency=b.Theme.
Controls.Sidebar[2]},__contextKeys={BackgroundTransparency=function()return c.
UIBlur and b.Theme.Controls.Sidebar[2].Value or 0 end},k'UICorner'{Name=
'UICorner',CornerRadius=UDim.new(0,10)},k'UIShadow'{Name='Dropshadow',ZIndex=-2,
__dynamicKeys={Color=b.Theme.Controls.Window.Dropshadow.Color,Transparency=b.
Theme.Controls.Window.Dropshadow.Transparency,BlurRadius=b.Theme.Controls.Window
.Dropshadow.BlurRadius,Offset=b.Theme.Controls.Window.Dropshadow.Offset,Spread=b
.Theme.Controls.Window.Dropshadow.Spread}},k'UIShadow'{Name='DropshadowTight',
ZIndex=-1,__dynamicKeys={Color=b.Theme.Controls.Window.DropshadowTight.Color,
Transparency=b.Theme.Controls.Window.DropshadowTight.Transparency,BlurRadius=b.
Theme.Controls.Window.DropshadowTight.BlurRadius,Offset=b.Theme.Controls.Window.
DropshadowTight.Offset,Spread=b.Theme.Controls.Window.DropshadowTight.Spread}},k
'UIListLayout'{Name='UIListLayout',FillDirection=Enum.FillDirection.Horizontal,
Padding=UDim.new(0,0),SortOrder=Enum.SortOrder.LayoutOrder},k'Frame'{Name=
'Sidebar',BackgroundColor3=Color3.fromRGB(234,234,234),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.new(0,200,1,0),
ClipsDescendants=true,k'UIPadding'{Name='UIPadding'},k'Frame'{Name='Margins',
BackgroundColor3=Color3.fromRGB(234,234,234),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.new(0,200,1,0),k
'Folder'{Name='LayoutIgnore',k'Frame'{Name='Shadow',AnchorPoint=Vector2.new(1,0)
,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Position=UDim2.new(1,2,0,0
),Size=UDim2.new(0,5,1,0),ZIndex=0,__dynamicKeys={BackgroundColor3=b.Theme.
Controls.Separator.Shadow[1],BackgroundTransparency=b.Theme.Controls.Separator.
Shadow[2]},k'UIGradient'{Name='UIGradient',Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}}}},k'UIPadding'
{Name='UIPadding',PaddingRight=UDim.new(0,2)},k'Frame'{Name='Toolbar',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.new(1,0,0,52)},k
'ScrollingFrame'{Name='SidebarList',AutomaticCanvasSize=Enum.AutomaticSize.Y,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,CanvasSize=UDim2.new(),
Position=UDim2.fromOffset(0,52),ScrollBarImageColor3=Color3.fromRGB(0,0,0),
ScrollBarImageTransparency=0.7,ScrollBarThickness=6,Size=UDim2.new(1,0,1,-52),
__dynamicKeys={ScrollBarImageColor3=b.Theme.Controls.ScrollBar[1],
ScrollBarImageTransparency=b.Theme.Controls.ScrollBar[2]},k'UIListLayout'{Name=
'UIListLayout',Padding=UDim.new(0,9),SortOrder=Enum.SortOrder.LayoutOrder,
HorizontalAlignment=Enum.HorizontalAlignment.Right},k'UIPadding'{Name=
'UIPadding',PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingBottom
=UDim.new(0,10)}}}},k'Frame'{Name='Separator',AnchorPoint=Vector2.new(1,0),
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,Position=
UDim2.fromScale(1,0),Size=UDim2.new(0,1,1,0),__dynamicKeys={BackgroundColor3=b.
Theme.Controls.Separator.Background[1],BackgroundTransparency=b.Theme.Controls.
Separator.Background[2]}},k'Frame'{Name='ContentBody',AnchorPoint=Vector2.new(1,
0),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,ClipsDescendants=true,
LayoutOrder=2,Position=UDim2.fromScale(1,0),Size=UDim2.new(1,-201,1,0),
__dynamicKeys={BackgroundColor3=b.Theme.Controls.Background[1],
BackgroundTransparency=b.Theme.Controls.Background[2]},k'UICorner'{Name=
'UICorner',CornerRadius=UDim.new(0,10)},k'Frame'{Name='Content',BackgroundColor3
=Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(255,199,199),BorderMode=Enum.BorderMode.Inset,BorderSizePixel=0,
ClipsDescendants=true,Position=UDim2.fromOffset(0,52),Size=UDim2.new(1,0,1,-52),
k'UIPadding'{Name='Margins',PaddingBottom=UDim.new(0,3),PaddingLeft=UDim.new(0,3
),PaddingRight=UDim.new(0,3),PaddingTop=UDim.new(0,3)}},k'Frame'{Name=
'CornerClip',AnchorPoint=Vector2.new(0,1),BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Position=UDim2.fromScale(0,1),Size=UDim2.fromOffset(10,10),
ZIndex=-1,__dynamicKeys={BackgroundColor3=b.Theme.Controls.Background[1]}}},k
'Folder'{Name='LayoutIgnore',k'TextButton'{Name='TopArea',AutoButtonColor=false,
Active=false,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency
=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.new(1,0,0,52)
,ZIndex=0,Text='',Modal=false}}}))p.Scale=k'UIScale'{Parent=o}p.Cornering=(p.
Body:FindFirstChild'UICorner')p.LayoutIgnore=(p.Body:FindFirstChild
'LayoutIgnore')p.Dropshadow=p.Body:FindFirstChild'Dropshadow'p.DropshadowTight=p
.Body:FindFirstChild'DropshadowTight'p.Separator=(p.Body:FindFirstChild
'Separator')p.SidebarMargins=p.Body:FindFirstChild'Sidebar'p.Sidebar=(p.
SidebarMargins:FindFirstChild'Margins')p.SidebarList=(p.Sidebar:FindFirstChild
'SidebarList')p.Toolbar=(p.Sidebar:FindFirstChild'Toolbar')p.ContentBody=(p.Body
:FindFirstChild'ContentBody')p.Content=(p.ContentBody:FindFirstChild'Content')p.
CornerClip=(p.ContentBody:FindFirstChild'CornerClip')p.Titlebar=h p.Titlebar.
Body.Parent=p.ContentBody p.WindowControls=w p.WindowControls.Body.Parent=p.
Toolbar q=p.Body.Size r=p.Body.Position local y={Title=function(y)p.Titlebar.
Title.Visible=y and true or false if y then p.Titlebar.Title.Text=y end end,
Subtitle=function(y)p.Titlebar.Subtitle.Visible=y and true or false if y then p.
Titlebar.Subtitle.Text=y end end,Searching=function(y)p.Titlebar.SearchField.
Body.Parent=y and p.Titlebar.Trailing or nil p.Titlebar.SearchField.Body.Visible
=y end,Draggable=function(y)u=not y and false end,Resizable=function(y)if v and
not c.Maximized then v.SetEnabled(y)end end,Minimized=function(y,z)local A=z~=
false if y and not t then s=p.Body.Position if p.BlurModel then p.BlurModel.
SetVisibility(false)end end local B,C,D=TweenInfo.new(0.25,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{Position=y and UDim2.new(0.5,0,0.5,p.Body
.AbsoluteSize.Y*2)or s},{Scale=y and 0 or 1}if A then t=true m:Create(p.Body.
__instance,B,C):Play()local E=m:Create(p.Scale.__instance,B,D)E:Play()E.
Completed:Once(function()t=false if p.BlurModel and not c.Minimized then p.
BlurModel.SetVisibility(true)end end)else p.Body.Position=C.Position p.Scale.
Scale=D.Scale if y and p.BlurModel then p.BlurModel.SetVisibility(false)end end
end,Maximized=function(y,z)z=z~=false if y then q=p.Body.Size r=p.Body.Position
v.SetEnabled(false)else u=false end local A,B,C=TweenInfo.new(0.5,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=y and UDim2.fromScale(1,
1)or q,Position=y and UDim2.fromScale(0.5,0.5)or r},{CornerRadius=y and UDim.
new(0,0)or UDim.new(0,10)}if z then m:Create(p.Body.__instance,A,B):Play()m:
Create(p.Cornering,A,C):Play()else p.Body.Size=B.Size p.Body.Position=B.Position
p.Cornering.CornerRadius=C.CornerRadius end if not y then v.SetEnabled(c.
Resizable)end end,Dropshadow=function(y)local z=y==true p.Dropshadow.Enabled=z p
.DropshadowTight.Enabled=z end,UIBlur=function(y)if p.BlurModel then p.BlurModel
.Model:Destroy()p.BlurModel=nil end p.Body.BackgroundTransparency=y and b.Theme.
Controls.Sidebar[2].Value or 0 if y and not c.Minimized then p.BlurModel=d.
UIBlur(p.Body)end end,CanExit=function(y)c.CanExit=y p.WindowControls.Exit.
ImageColor3=x.Exit.ImageColor3()p.WindowControls.Exit.ImageTransparency=x.Exit.
ImageTransparency()p.WindowControls.Exit.Active=y end,CanMinimize=function(y)c.
CanMinimize=y p.WindowControls.Minimize.ImageColor3=x.Minimize.ImageColor3()p.
WindowControls.Minimize.ImageTransparency=x.Minimize.ImageTransparency()p.
WindowControls.Minimize.Active=y end,CanZoom=function(y)c.CanZoom=y p.
WindowControls.Zoom.ImageColor3=x.Zoom.ImageColor3()p.WindowControls.Zoom.
ImageTransparency=x.Zoom.ImageTransparency()p.WindowControls.Zoom.Active=y end}
local z=g.Wrap(c,y,p.Body)z.Type='Window'z.Theme=b.Theme z.Structures=p z.Tabs={
}z.addToHistory=i(z)z.__container=p.Content do v=j(p.Body.__instance,Vector2.
new(350,250))v.CreateClient()end do local A=true local B=function()A=not A local
B,C,D,E,F=A and UDim.new(0,0)or UDim.new(0,-200),A and UDim2.new(0,200,1,0)or
UDim2.new(0,0,1,0),A and UDim2.new(1,-201,1,0)or UDim2.new(1,0,1,0),A and UDim2.
new(0,10,1,0)or UDim2.new(0,10,0.5,0),TweenInfo.new(0.6,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out)p.Separator.Visible=A and true or false p.
CornerClip.Visible=A and true m:Create(p.ContentBody,F,{Size=D}):Play()m:Create(
p.SidebarMargins:FindFirstChild'UIPadding',F,{PaddingLeft=B}):Play()local G=m:
Create(p.SidebarMargins,F,{Size=C})m:Create(p.Titlebar.CornerClipLeft,F,{Size=E}
):Play()G:Play()if not A then G.Completed:Connect(function()p.CornerClip.Visible
=false end)end end p.Titlebar.SidebarButton.MouseButton1Click:Connect(B)end do
local A,B=p.Titlebar.SearchField.Field,{}local C,D=function(C,D)local E={}for F,
G in ipairs(D)do if G:IsA'GuiObject'then E[G]=G.Visible end end B[C]=E end,
function(C,D)local E=B[C]if not E then return end for F,G in ipairs(D)do if G:
IsA'GuiObject'then G.Visible=E[G]~=false end end end A:GetPropertyChangedSignal
'Text':Connect(function()local E,F,G={},{},p.Content:FindFirstChildOfClass
'ScrollingFrame'if not G then return end local H=G:GetDescendants()if not B[G]
then C(G,H)end local I=A.Text:lower()if I==''then D(G,H)return end for J,K in
ipairs(H)do if K:IsA'GuiObject'then local L=K:GetAttribute'SearchIndex'if
typeof(L)=='string'and L:lower():find(I)then table.insert(E,K)end end end for J,
K in ipairs(E)do F[K]=true local L=K.Parent while L and L~=G do if L:IsA
'GuiObject'then F[L]=true end L=L.Parent end end for J,K in ipairs(H)do if K:IsA
'GuiObject'then K.Visible=false end end for J,K in ipairs(E)do K.Visible=true
local L=K.Parent while L and L~=G do if L:IsA'GuiObject'then L.Visible=true end
L=L.Parent end local M=B[G]for N,O in ipairs(K:GetDescendants())do if O:IsA
'GuiObject'then local P=M and M[O]if P then O.Visible=true end end end end end)
end do local A=p.WindowControls.Body local B,C,D=(A:FindFirstChild'Exit'),(A:
FindFirstChild'Minimize'),(A:FindFirstChild'Zoom')local E=function()B:
FindFirstChild'Icon'.Visible=c.CanExit and A.GuiState~=Enum.GuiState.Hover or
false C:FindFirstChild'Icon'.Visible=c.CanMinimize and A.GuiState~=Enum.GuiState
.Hover or false D:FindFirstChild'Icon'.Visible=c.CanZoom and A.GuiState~=Enum.
GuiState.Hover or false end D.MouseButton1Click:Connect(function()if not c.
CanZoom then return end c.Maximized=not c.Maximized y.Maximized(c.Maximized,true
)end)C.MouseButton1Click:Connect(function()if not c.CanMinimize then return end
c.Minimized=not c.Minimized y.Minimized(c.Minimized,true)end)if b.Structures and
b.Structures.WindowPill then local F=b.Structures.WindowPill F.MouseButton1Click
:Connect(function()c.Minimized=not c.Minimized y.Minimized(c.Minimized,true)end)
end B.MouseButton1Click:Connect(function()if not c.CanExit then return end y.
Minimized(true)task.delay(0.25,p.Body.Destroy)end)A.MouseEnter:Connect(E)A.
MouseLeave:Connect(E)end do local A,B,C,D=(p.LayoutIgnore:FindFirstChild
'TopArea')A.InputBegan:Connect(function(E)if(E.UserInputType==Enum.UserInputType
.MouseButton1 or E.UserInputType==Enum.UserInputType.Touch)and c.Draggable and
not c.Maximized then u=true B=E.Position C=p.Body.Position if D then D:
Disconnect()end D=E.Changed:Connect(function()if E.UserInputState==Enum.
UserInputState.End then u=false end end)end end)l.InputChanged:Connect(function(
E)if E.UserInputType==Enum.UserInputType.MouseMovement or E.UserInputType==Enum.
UserInputType.Touch then if u then local F=E.Position-B local G=UDim2.new(C.X.
Scale,C.X.Offset+F.X,C.Y.Scale,C.Y.Offset+F.Y)p.Body.Position=G end end end)end
g.Apply(c,z)local A=function()for A,B in pairs(p.Body:GetDescendants())do if not
B:IsA'GuiObject'then continue end if not pcall(function()return B.Size end)then
continue end local C=B.Size if typeof(C)~='UDim2'then continue end B.Size=UDim2.
fromOffset(0,0)B.Size=C end end task.defer(A)task.delay(1,A)return z end end
function a.m()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.
c end end do local b=function()a.b()return function(b,c)local d,e,f=a.d(),a.c(),
a.e()local g,h,i,j,k=d.Create,f.TweenService,b.Type=='Window'and b.Structures.
SidebarList or b.__instance or b,{},function(g,h,i,...)local j=table.pack(...)
for k,l in ipairs(g:GetChildren())do if l:IsA'GuiObject'then table.insert(h,l:
GetPropertyChangedSignal'AbsoluteSize':Connect(function(...)i(table.unpack(j,1,j
.n))end))table.insert(h,l:GetPropertyChangedSignal'Visible':Connect(function(...
)i(table.unpack(j,1,j.n))end))end end table.insert(h,g.ChildAdded:Connect(
function(k)if k:IsA'GuiObject'then table.insert(h,k:GetPropertyChangedSignal
'AbsoluteSize':Connect(function(...)i(table.unpack(j,1,j.n))end))table.insert(h,
k:GetPropertyChangedSignal'Visible':Connect(function(...)i(table.unpack(j,1,j.n)
)end))i(table.unpack(j,1,j.n))end end))table.insert(h,g.ChildRemoved:Connect(
function(...)i(table.unpack(j,1,j.n))end))end c=c or{}c.Title=c.Title or
'Section Title'c.Disclosure=c.Disclosure~=false c.Expanded=c.Expanded~=false j.
SidebarGroup=(e.Apply(c,g'TextButton'{AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,ClipsDescendants=true,Size=
UDim2.new(1,0,0,23),Text='',AutoButtonColor=false,Parent=i,g'UIListLayout'{
SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.
HorizontalAlignment.Right},g'Frame'{Name='SectionHeader',AutomaticSize=Enum.
AutomaticSize.Y,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromScale(1,0),g'Frame'{Name='Disclosure',BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,FontFace=Font.new
'rbxasset://fonts/families/SourceSansPro.json',LayoutOrder=1,Size=UDim2.
fromOffset(13,14),TextColor3=Color3.fromRGB(0,0,0),TextSize=14,g'ImageLabel'{
Name='DisclosureImage',AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Image='rbxassetid://115960806571685',Position=UDim2.
fromScale(0.5,0.5),Size=UDim2.fromOffset(11,7),__dynamicKeys={ImageColor3=b.
Theme.Text.Tertiary[1],ImageTransparency=b.Theme.Text.Tertiary[2]}}},g
'UIListLayout'{FillDirection=Enum.FillDirection.Horizontal,HorizontalFlex=Enum.
UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.
LayoutOrder},g'UIPadding'{PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,8),
PaddingRight=UDim.new(0,12),PaddingTop=UDim.new(0,3)},g'TextLabel'{Name='Title',
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new('rbxassetid://12187365364',Enum.FontWeight.Bold,Enum.FontStyle
.Normal),LineHeight=0,RichText=true,Size=UDim2.fromOffset(0,14),Text=
'Section Title',TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,TextXAlignment=
Enum.TextXAlignment.Left,__dynamicKeys={TextColor3=b.Theme.Text.Tertiary[1],
TextTransparency=b.Theme.Text.Tertiary[2]}}}}))j.Layout=(j.SidebarGroup:
FindFirstChild'UIListLayout')j.SectionHeader=(j.SidebarGroup:FindFirstChild
'SectionHeader')j.Title=(j.SectionHeader:FindFirstChild'Title')j.Disclosure=(j.
SectionHeader:FindFirstChild'Disclosure')j.DisclosureImage=(j.Disclosure:
FindFirstChild'DisclosureImage')local l={}local m={Title=function(m)j.Title.Text
=m end,Disclosure=function(m)j.Disclosure.Visible=m j.SidebarGroup.Active=m end,
Expanded=function(m,n)n=(n==nil and true)or false local o,p=j.SidebarGroup.
__instance,j.DisclosureImage o.AutomaticSize=Enum.AutomaticSize.None for q,r in
ipairs(l)do r:Disconnect()end table.clear(l)local q=function(q)local r=m and j.
Layout.AbsoluteContentSize.Y or 23 local s=h:Create(o,TweenInfo.new(q and 0.35
or 0,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,0,
0,r)})s:Play()end if m then k(o,l,q,false)end q(n)h:Create(p,TweenInfo.new(n and
0.35 or 0,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Rotation=m and
0 or-90}):Play()end}local n=e.Wrap(c,m,j.SidebarGroup)n.Type='Section'n.Theme=b.
Theme n.Structures=j n.__window=b j.SidebarGroup.MouseButton1Click:Connect(
function()if not c.Disclosure then return end n.Expanded=not n.Expanded end)e.
Apply(c,n)return n end end function a.n()local c=a.cache.n if not c then c={c=b(
)}a.cache.n=c end return c.c end end do local b=function()a.b()return function(b
,c)local d,e=a.d(),a.c()local f=d.Create c=c or{}local g={}g.Page=(e.Apply(c,f
'ScrollingFrame'{Name='ContentList',AutomaticCanvasSize=Enum.AutomaticSize.Y,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,CanvasSize=UDim2.new(),
ClipsDescendants=false,ScrollBarImageColor3=Color3.fromRGB(0,0,0),
ScrollBarImageTransparency=0.6,ScrollBarThickness=7,Size=UDim2.fromScale(1,1),
__dynamicKeys={ScrollBarImageColor3=b.Theme.Controls.ScrollBar[1],
ScrollBarImageTransparency=b.Theme.Controls.ScrollBar[2]},f'UIListLayout'{Name=
'UIListLayout',Padding=UDim.new(0,9),SortOrder=Enum.SortOrder.LayoutOrder},f
'UIPadding'{Name='Margins',PaddingBottom=UDim.new(0,17),PaddingLeft=UDim.new(0,
17),PaddingRight=UDim.new(0,17),PaddingTop=UDim.new(0,17)}}))local h=function()
local h={}for i,j in ipairs(__SH.COMPINDEXES)do if j.Parent==g.Page.__instance
then table.insert(h,j)end end for i,j in ipairs(h)do if j.Name=='PageSection'
then local k,l=h[i-1],j:FindFirstChildOfClass'UIPadding'if l then if k and k.
Name~='PageSection'then l.PaddingTop=UDim.new(0,18)else l.PaddingTop=UDim.new(0,
0)end end end end end g.Page.ChildAdded:Connect(h)g.Page.ChildRemoved:Connect(h)
h()local i=e.Wrap(c,{Parent=function(i)g.Page.Parent=i end},g.Page)i.Type='Page'
i.Theme=b.Theme i.Structures=g if b.__window then i.__window=b.__window end i.
__container=g.Page.__instance or g.Page return i end end function a.o()local c=a
.cache.o if not c then c={c=b()}a.cache.o=c end return c.c end end do local b=
function()a.b()return function(b,c)local d,e,f=a.d(),a.c(),a.o()local g,h,i,j=d.
Create,b.Type=='Window'and b or b.__window,b.Type=='Window'and b.Structures.
SidebarList or b.Type=='Tab'and b.__instance.Parent or b.__instance or b,{}c=c
or{}c.Title=c.Title or'Label'c.Indentation=c.Indentation or 0 c.Selected=c.
Selected==true c.Surface=c.Surface==true c.SurfaceColor=c.SurfaceColor or Color3
.fromRGB(10,132,255)j.Body=(e.Apply(c,g'TextButton'{Name='SidebarItem',
AutoButtonColor=false,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxasset://fonts/families/SourceSansPro.json',LayoutOrder=h.
Tabs and#h.Tabs or 1,Size=UDim2.new(1,0,0,31),Text='',TextColor3=Color3.fromRGB(
0,0,0),TextSize=14,Parent=i,__dynamicKeys={BackgroundColor3=b.Theme.Controls.
SelectionFocused[1],BackgroundTransparency=b.Theme.Controls.SelectionFocused[2]}
,__contextKeys={BackgroundTransparency=function()return c.Selected and b.Theme.
Controls.SelectionFocused[2].Value or 1 end},g'UICorner'{Name='UICorner'},g
'UIListLayout'{Name='UIListLayout',FillDirection=Enum.FillDirection.Horizontal,
HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,14),
SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.
Center},g'UIPadding'{Name='UIPadding',PaddingLeft=UDim.new(0,5),PaddingRight=
UDim.new(0,8)},g'Frame'{Name='Leading',AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.new(1,-34,0,0),g
'TextLabel'{Name='Title',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxassetid://12187365364',LayoutOrder=2,LineHeight=0,RichText=
true,Size=UDim2.new(1,-22,0,20),TextSize=15,TextTruncate=Enum.TextTruncate.AtEnd
,TextXAlignment=Enum.TextXAlignment.Left,__dynamicKeys={TextColor3=b.Theme.Text.
SelectionPrimary[1],TextTransparency=b.Theme.Text.SelectionPrimary[2]},
__contextKeys={TextColor3=function()return c.Selected and b.Theme.Text.
SelectionPrimary[1].Value or b.Theme.Text.Primary[1].Value end,TextTransparency=
function()return c.Selected and b.Theme.Text.SelectionPrimary[2].Value or b.
Theme.Text.Primary[2].Value end}},g'UIListLayout'{Name='UIListLayout',
FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),SortOrder=Enum
.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},g
'ImageLabel'{Name='Symbol',Visible=false,AnchorPoint=Vector2.new(0.5,0.5),
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://127049167227557',LayoutOrder=1,Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(20,20),__dynamicKeys={ImageColor3=b.Theme.Controls.
Selection[1],ImageTransparency=b.Theme.Controls.Selection[2]},__contextKeys={
ImageColor3=function()return c.Selected and b.Theme.Text.SelectionPrimary[1].
Value or b.Theme.Controls.Selection[1].Value end,ImageTransparency=function()
return c.Selected and b.Theme.Text.SelectionPrimary[2].Value or b.Theme.Controls
.Selection[2].Value end}},g'Frame'{Name='ImageSurface',Visible=false,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,Size=UDim2.
fromOffset(24,24),g'Frame'{Name='Surface',AnchorPoint=Vector2.new(0.5,0.5),
BackgroundColor3=c.SurfaceColor,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(21,21)
,g'ImageLabel'{Name='Image',AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,Position=UDim2.fromScale(0.5,0.5)
,Size=UDim2.fromOffset(20,20),__dynamicKeys={ImageColor3=b.Theme.Text.
SelectionPrimary[1],ImageTransparency=b.Theme.Text.SelectionPrimary[2]}},g
'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,6)},g'Folder'{Name=
'LayoutIgnore',g'Frame'{Name='Gradient',BackgroundColor3=Color3.fromRGB(255,255,
255),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1
,1),g'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,6)},g'UIGradient'{Name=
'UIGradient',Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(
255,255,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(0,0,0))},Rotation=90,
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0.8),
NumberSequenceKeypoint.new(1,0.8)}}}},g'UIShadow'{Name='UIShadow',BlurRadius=
UDim.new(0,8),Offset=UDim2.fromOffset(0,1),Transparency=0.8}}}},g'Frame'{Name=
'Trailing',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(
255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,LayoutOrder=1,Size=UDim2.fromOffset(20,16)}}))j.Trailing=(j.
Body:FindFirstChild'Trailing')j.Leading=(j.Body:FindFirstChild'Leading')j.Title=
(j.Leading:FindFirstChild'Title')j.Symbol=(j.Leading:FindFirstChild'Symbol')j.
ImageSurface=(j.Leading:FindFirstChild'ImageSurface')j.Surface=(j.ImageSurface:
FindFirstChild'Surface')j.SurfaceImage=(j.Surface:FindFirstChild'Image')j.
Padding=(j.Body:FindFirstChild'UIPadding')local k,l=function(k,l)local m=k~=nil
j.Symbol.Visible=m and not l j.ImageSurface.Visible=m and l end if c and c.Page
then if type(c.Page)=='table'and c.Page.Type=='Page'then l=c.Page j.Page=l.
Structures.Page else j.Page=c.Page end else l=f(b,c and c.PageProperties)j.Page=
l.Structures.Page end local m m=e.Wrap(c,{Title=function(n)j.Title.Text=n end,
Icon=function(n)k(n,c.Surface)if n then j.Symbol.Image=n j.SurfaceImage.Image=n
end end,Indentation=function(n)j.Padding.PaddingLeft+=UDim.new(0,(11*n))end,
Surface=function(n)k(c.Icon,n==true)end,SurfaceColor=function(n)j.Surface.
BackgroundColor3=n end,Selected=function(n)if n then for o,p in pairs(h.Tabs)do
if p.__container==m.__container then continue end p.Selected=false end end j.
Body.Transparency=n and b.Theme.Controls.SelectionFocused[2].Value or 1 j.Title.
TextColor3=n and b.Theme.Text.SelectionPrimary[1].Value or b.Theme.Text.Primary[
1].Value j.Title.TextTransparency=n and b.Theme.Text.SelectionPrimary[2].Value
or b.Theme.Text.Primary[2].Value j.Symbol.ImageColor3=n and b.Theme.Text.
SelectionPrimary[1].Value or b.Theme.Controls.Selection[1].Value j.Symbol.
ImageTransparency=n and b.Theme.Text.SelectionPrimary[2].Value or b.Theme.
Controls.Selection[2].Value j.Page.Parent=n and h and h.__container or nil end},
j.Body)m.Navigate=function(n,o)if not o or type(o)~='table'or o.Type~='Page'then
warn'Tab:Navigate expects a Page component.'return end local p=o.Structures.Page
if m.Selected and h and h.__container then if j.Page then j.Page.Parent=nil end
p.Parent=h.__container end j.Page=p l=o end m.Type='Tab'm.Theme=b.Theme m.
Structures=j m.__container=j.Page.__instance or j.Page m.__window=b.__window e.
Apply(c,m)if h then table.insert(h.Tabs,m)if m.Selected then h.addToHistory(m.
__container)end j.Body.MouseButton1Click:Connect(function()if m.Selected then
return end m.Selected=true h.addToHistory(m.__container)end)end if b.Type=='Tab'
then m.Indentation=b.Indentation+1 end return m end end function a.p()local c=a.
cache.p if not c then c={c=b()}a.cache.p=c end return c.c end end do local b=
function()return function(b)local c=a.d()local d,e=c.Create,{}e.Body=(d'Frame'{
Name='TitleStack',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Size=UDim2.fromOffset(0,0),d'UIListLayout'{Name=
'UIListLayout',Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center},d'UIPadding'{Name='UIPadding'},
d'TextLabel'{Name='Subtitle',AutomaticSize=Enum.AutomaticSize.XY,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,FontFace=Font.new
'rbxassetid://12187365364',LayoutOrder=1,RichText=true,Size=UDim2.new(0,0,0,14),
Text='Subtitle',TextSize=13,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.
Left,Visible=false,__dynamicKeys={TextColor3=b.Theme.Text.Secondary[1],
TextTransparency=b.Theme.Text.Secondary[2]}},d'TextLabel'{Name='Title',
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxassetid://12187365364',RichText=true,Size=UDim2.new(0,0,0,
16),Text='Title',TextColor3=Color3.fromRGB(0,0,0),TextSize=15,TextTransparency=
0.15,TextTruncate=Enum.TextTruncate.AtEnd,TextWrapped=true,TextXAlignment=Enum.
TextXAlignment.Left,__dynamicKeys={TextColor3=b.Theme.Text.Primary[1],
TextTransparency=b.Theme.Text.Primary[2]}}})e.Title=(e.Body:FindFirstChild
'Title')e.Subtitle=(e.Body:FindFirstChild'Subtitle')e.Padding=(e.Body:
FindFirstChild'UIPadding')return e end end function a.q()local c=a.cache.q if
not c then c={c=b()}a.cache.q=c end return c.c end end do local b=function()a.b(
)return function(b,c)local d,e,f=a.d(),a.c(),a.q()local g,h,i=d.Create,b.
__container or b.__instance or b,f(b)c=c or{}c.Title=c.Title or'Title'local j=g
'Frame'{Name='PageSection',BackgroundTransparency=1,Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,Parent=h,g'UIListLayout'{Name='UIListLayout',
Padding=UDim.new(0,12),SortOrder=Enum.SortOrder.LayoutOrder},g'UIPadding'{
PaddingBottom=UDim.new(0,18)}}i.Body.Parent=j.__instance i.Padding.PaddingLeft=
UDim.new(0,8)i.Padding.PaddingRight=UDim.new(0,8)i.Title.FontFace=Font.new(i.
Title.FontFace.Family,Enum.FontWeight.SemiBold)i.Body.LayoutOrder=-1 local k=e.
Wrap(c,{Title=function(k)i.Title.Text=k end,Subtitle=function(k)i.Subtitle.
Visible=true i.Subtitle.Text=k end},j)k.Type='PageSection'k.Theme=b.Theme k.
Structures=i k.__container=j.__instance e.Apply(c,k)return k end end function a.
r()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end
do local b=function()a.b()return function(b,c)local d,e=a.d(),a.c()local f,g,h,i
,j=d.Create,b.__container or b.__instance or b,{},{},{}c=c or{}h.Body=(e.Apply(c
,f'Frame'{Name='Form',AutomaticSize=Enum.AutomaticSize.Y,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1,0),Parent=g,
__dynamicKeys={BackgroundColor3=b.Theme.Controls.View[1],BackgroundTransparency=
b.Theme.Controls.View[2]},f'UIListLayout'{Name='UIListLayout',SortOrder=Enum.
SortOrder.LayoutOrder},f'UIPadding'{Name='Margins',PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10)},f'UICorner'{Name='UICorner',CornerRadius=UDim.new(0
,6)},f'UIStroke'{Name='UIStroke',ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
__dynamicKeys={Color=b.Theme.Controls.ViewBorder[1],Transparency=b.Theme.
Controls.ViewBorder[2]}}}))local k=e.Wrap(c,{},h.Body)k.Type='Form'k.Theme=b.
Theme k.Structures=h local l=function()for l,m in ipairs(j)do local n,o=m.
section.Visible,j[l+1]local p=o and o.section.Visible m.divider.Visible=n and p
==true end end h.Body.ChildAdded:Connect(function(m)if m:IsA'Frame'and m:
FindFirstChild'LayoutIgnore'then local n=m.LayoutIgnore:FindFirstChild'Divider'
if n then table.insert(i,n)table.insert(j,{section=m,divider=n})m:
GetPropertyChangedSignal'Visible':Connect(function()l()end)l()end end end)e.
Apply(c,k)return k end end function a.s()local c=a.cache.s if not c then c={c=b(
)}a.cache.s=c end return c.c end end do local b=function()a.b()return function(b
,c)local d,e=a.d(),a.c()local f,g,h=d.Create,b.__container or b.__instance or b,
{}c=c or{}h.Body=(e.Apply(c,f'Frame'{Name='Row',AutomaticSize=Enum.AutomaticSize
.Y,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1,0),
Parent=g,f'Frame'{Name='LeftAccessory',AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(0,1),f
'UIListLayout'{Name='UIListLayout',FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Left,Padding=UDim.new(0,10),
SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.
Center,Wraps=true},f'UIPadding'{Name='UIPadding',PaddingBottom=UDim.new(0,10),
PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,10)}},f'Frame'{Name=
'RightAccessory',AnchorPoint=Vector2.new(1,0),AutomaticSize=Enum.AutomaticSize.
XY,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,Position=
UDim2.fromScale(1,0),Size=UDim2.fromScale(0,1),f'UIListLayout'{Name=
'UIListLayout',FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=
Enum.HorizontalAlignment.Right,Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center,Wraps=true},f
'UIPadding'{Name='UIPadding',PaddingBottom=UDim.new(0,10),PaddingLeft=UDim.new(0
,11),PaddingTop=UDim.new(0,10)}},f'Folder'{Name='LayoutIgnore',f'Frame'{Name=
'Divider',AnchorPoint=Vector2.new(0,1),BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,1),Visible=
false,__dynamicKeys={BackgroundColor3=b.Theme.Controls.ViewBorder[1],
BackgroundTransparency=b.Theme.Controls.ViewBorder[2]}}}}))h.LeftAccessories=(h.
Body:FindFirstChild'LeftAccessory')h.RightAccessories=(h.Body:FindFirstChild
'RightAccessory')local i=function()local i,j,k=h.LeftAccessories.Parent.
AbsoluteSize.X,h.RightAccessories.AbsoluteSize.X,75 local l=math.max(i-j,k)if i-
j<k then h.LeftAccessories.Size=UDim2.new(0,k,1,0)else h.LeftAccessories.Size=
UDim2.new(0,l,1,0)end end i()h.RightAccessories:GetPropertyChangedSignal
'AbsoluteSize':Connect(i)h.LeftAccessories.Parent:GetPropertyChangedSignal
'AbsoluteSize':Connect(i)local j=e.Wrap(c,{SearchIndex=function(j)h.Body:
SetAttribute('SearchIndex',j)end},h.Body)j.Type='Row'j.Theme=b.Theme j.
Structures=h j.Left=function()local k=table.clone(j)k.__container=h.
LeftAccessories return k end j.Right=function()local k=table.clone(j)k.
__container=h.RightAccessories return k end e.Apply(c,j)return j end end
function a.t()local c=a.cache.t if not c then c={c=b()}a.cache.t=c end return c.
c end end do local b=function()a.b()return function(b,c)local d,e=a.d(),a.c()
local f,g,h=d.Create,b.__container or b.__instance or b,{}c=c or{}c.Padding=c.
Padding or UDim.new(0,10)c.VerticalAlignment=c.VerticalAlignment or Enum.
VerticalAlignment.Center c.HorizontalAlignment=c.HorizontalAlignment or Enum.
HorizontalAlignment.Right h.Body=(e.Apply(c,f'Frame'{Name='HStack',
BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.XY,Parent=g,f
'UIListLayout'{Name='UIListLayout',FillDirection=Enum.FillDirection.Horizontal,
SortOrder=Enum.SortOrder.LayoutOrder,Wraps=true}}))h.Layout=(h.Body:
FindFirstChild'UIListLayout')local i=e.Wrap(c,{Padding=function(i)h.Layout.
Padding=i end,HorizontalAlignment=function(i)h.Layout.HorizontalAlignment=i end,
VerticalAlignment=function(i)h.Layout.VerticalAlignment=i end},h.Body)i.Type=
'HStack'i.Theme=b.Theme i.Structures=h e.Apply(c,i)return i end end function a.u
()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end do
local b=function()a.b()return function(b,c)local d,e=a.d(),a.c()local f,g,h=d.
Create,b.__container or b.__instance or b,{}c=c or{}c.Padding=c.Padding or UDim.
new(0,10)c.VerticalAlignment=c.VerticalAlignment or Enum.VerticalAlignment.
Center c.HorizontalAlignment=c.HorizontalAlignment or Enum.HorizontalAlignment.
Right h.Body=(e.Apply(c,f'Frame'{Name='VStack',BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.XY,Parent=g,f'UIListLayout'{Name='UIListLayout'
,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,
Wraps=true}}))h.Layout=(h.Body:FindFirstChild'UIListLayout')local i=e.Wrap(c,{
Padding=function(i)h.Layout.Padding=i end,HorizontalAlignment=function(i)h.
Layout.HorizontalAlignment=i end,VerticalAlignment=function(i)h.Layout.
VerticalAlignment=i end},h.Body)i.Type='VStack'i.Theme=b.Theme i.Structures=h e.
Apply(c,i)return i end end function a.v()local c=a.cache.v if not c then c={c=b(
)}a.cache.v=c end return c.c end end do local b=function()a.b()return function(b
,c)local d,e=a.c(),a.q()local f=e(b)c=c or{}c.Title=c.Title or'Title'f.Body.
Parent=b.__container or b.__instance or b local g=d.Wrap(c,{Title=function(g)f.
Title.Text=g end,Subtitle=function(g)f.Subtitle.Visible=true f.Subtitle.Text=g
end},f.Body)g.Type='TitleStack'g.Theme=b.Theme g.Structures=f d.Apply(c,g)return
g end end function a.w()local c=a.cache.w if not c then c={c=b()}a.cache.w=c end
return c.c end end do local b=function()a.b()return function(b,c)local d,e=a.d()
,a.c()local f,g,h=d.Create,b.__container or b.__instance or b,{}c=c or{}c.Text=c
.Text or'Label'h.Body=(f'TextLabel'{Name='Label',AutomaticSize=Enum.
AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxassetid://12187365364',RichText=true,TextSize=15,
TextTruncate=Enum.TextTruncate.AtEnd,TextWrapped=true,Parent=g,__dynamicKeys={
TextColor3=b.Theme.Text.Secondary[1],TextTransparency=b.Theme.Text.Secondary[2]}
})local i=e.Wrap(c,{},h.Body)i.Type='Label'i.Theme=b.Theme i.Structures=h e.
Apply(c,i)return i end end function a.x()local c=a.cache.x if not c then c={c=b(
)}a.cache.x=c end return c.c end end do local b=function()a.b()return function(b
,c)local d,e=a.d(),a.c()local f,g,h=d.Create,b.__container or b.__instance or b,
{}c=c or{}c.Style=c.Style or'Primary'c.Size=c.Size or UDim2.fromOffset(20,20)h.
Body=(f'ImageLabel'{Name='Image',AutomaticSize=Enum.AutomaticSize.XY,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Parent=g,__dynamicKeys={
ImageColor3=b.Theme.Text.Primary[1],ImageTransparency=b.Theme.Text.Primary[2]},
__contextKeys={ImageColor3=function()return c.Style=='Primary'and b.Theme.Text.
Primary[1].Value or b.Theme.Text.Secondary[1].Value end,ImageTransparency=
function()return c.Style=='Primary'and b.Theme.Text.Primary[2].Value or b.Theme.
Text.Secondary[2].Value end}})local i=e.Wrap(c,{Style=function(i)if i=='Primary'
then h.Body.ImageColor3=b.Theme.Text.Primary[1].Value h.Body.ImageTransparency=b
.Theme.Text.Primary[2].Value else h.Body.ImageColor3=b.Theme.Text.Secondary[1].
Value h.Body.ImageTransparency=b.Theme.Text.Secondary[2].Value end end},h.Body)i
.Type='Symbol'i.Theme=b.Theme i.Structures=h e.Apply(c,i)return i end end
function a.y()local c=a.cache.y if not c then c={c=b()}a.cache.y=c end return c.
c end end do local b=function()a.b()return function(b,c)local d,e,f=a.d(),a.c(),
a.e()local g,h,i,j,k=d.Create,f.TweenService,b.__container or b.__instance or b,
b.Theme.Controls.Toggle,{}c=c or{}c.Value=c.Value==true k.Body=(e.Apply(c,g
'Frame'{Name='Toggle',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromOffset(28,16),Parent=i,g'ImageButton'{Name='Switch',
AutoButtonColor=false,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://104426531889908',ImageColor3=Color3.fromRGB(0,0,0),
ImageTransparency=0.91,Size=UDim2.fromOffset(28,16),__dynamicKeys={ImageColor3=j
.SwitchOff[1],ImageTransparency=j.SwitchOff[2]},__contextKeys={ImageColor3=
function()return c.Value and j.SwitchOn[1].Value or j.SwitchOff[1].Value end,
ImageTransparency=function()return c.Value and j.SwitchOn[2].Value or j.
SwitchOff[2].Value end},g'ImageLabel'{Name='Knob',AnchorPoint=Vector2.new(0,0.5)
,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://99107881432922',Position=UDim2.new(0,1,0.5,0),Size=UDim2.
fromOffset(14,14),__dynamicKeys={ImageColor3=j.Knob[1],ImageTransparency=j.Knob[
2]},g'ImageLabel'{Name='Effects',AnchorPoint=Vector2.new(0.5,0.5),
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://138042641797315',Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromOffset(16,16),__dynamicKeys={ImageColor3=j.KnobEffects[1],ImageTransparency=
j.KnobEffects[2]}}},g'UIGradient'{Name='UIGradient',Rotation=90,__dynamicKeys={
Color=j.DepthEffect[1]}}}}))k.Switch=(k.Body:FindFirstChild'Switch')k.Knob=(k.
Switch:FindFirstChild'Knob')local l local m={Value=function(m,n)n=(n==nil and
true)or false local o,p,q=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{Position=m and UDim2.new(0,13,0.5,0)or UDim2.new(0,1,0.5,0
)},{ImageColor3=m and j.SwitchOn[1].Value or j.SwitchOff[1].Value,
ImageTransparency=m and j.SwitchOn[2].Value or j.SwitchOff[2].Value}if n then h:
Create(k.Knob,o,p):Play()h:Create(k.Switch,o,q):Play()else k.Knob.Position=p.
Position k.Switch.ImageColor3=q.ImageColor3 k.Switch.ImageTransparency=q.
ImageTransparency end if c.ValueChanged and n then c.Value=m task.spawn(c.
ValueChanged,l,m)end end}l=e.Wrap(c,m,k.Body)l.Type='Toggle'l.Theme=b.Theme l.
Structures=k do k.Switch.MouseButton1Click:Connect(function()l.Value=not l.Value
end)end m.Value(not not c.Value,false)e.Apply(c,l)return l end end function a.z(
)local c=a.cache.z if not c then c={c=b()}a.cache.z=c end return c.c end end do
local b=function()a.b()return function(b,c)local d,e=a.c(),a.i()(b)c=c or{}c.
Value=c.Value~=nil and c.Value or''c.Placeholder=c.Placeholder or'Placeholder'e.
Field.TextTruncate=Enum.TextTruncate.AtEnd e.Field.TextXAlignment=Enum.
TextXAlignment.Right e.Body.Parent=b.__container or b.__instance or b local f f=
d.Wrap(c,{Placeholder=function(g)e.Field.PlaceholderText=g end,Value=function(g)
e.Field.Text=g if c.ValueChanged then c.Value=g task.spawn(c.ValueChanged,f,g)
end end},e.Body)e.Field.Focused:Connect(function()e.Body.AutomaticSize=Enum.
AutomaticSize.XY end)e.Field.FocusLost:Connect(function()e.Body.AutomaticSize=
Enum.AutomaticSize.None if f.Value~=e.Field.Text then f.Value=e.Field.Text end
end)f.Type='TextField'f.Theme=b.Theme f.Structures=e d.Apply(c,f)e.Field:
GetPropertyChangedSignal'Text':Connect(function()if c.TextChanged then task.
spawn(c.TextChanged,f,e.Field.Text or'')end end)return f end end function a.A()
local c=a.cache.A if not c then c={c=b()}a.cache.A=c end return c.c end end do
local b=function()a.b()return function(b,c)local d,e=a.c(),a.e()local f,g=e.
UserInputService,a.i()(b)c=c or{}c.Placeholder=c.Placeholder or'Press a key'g.
Field.TextXAlignment=Enum.TextXAlignment.Right g.Field.TextEditable=false g.Body
.Parent=b.__container or b.__instance or b g.Body.AutomaticSize=Enum.
AutomaticSize.XY g.Body.Size=UDim2.fromOffset(0,23)g.Field.Size=UDim2.
fromOffset(0,23)g.Corner.CornerRadius=UDim.new(0,6)local h h=d.Wrap(c,{
Placeholder=function(i)g.Field.PlaceholderText=i end,Value=function(i)g.Field.
Text=i.Name if c.ValueChanged then c.Value=i task.spawn(c.ValueChanged,h,i)end
end},g.Body)f.InputBegan:Connect(function(i,j)if i.UserInputType~=Enum.
UserInputType.Keyboard then return end if i.KeyCode==c.Value and c.BindPressed
then c.BindPressed(h,i.KeyCode,false,j)end end)f.InputEnded:Connect(function(i,j
)if i.UserInputType~=Enum.UserInputType.Keyboard then return end if g.Field:
IsFocused()then h.Value=i.KeyCode g.Field:ReleaseFocus()elseif i.KeyCode==c.
Value and c.BindPressed then c.BindPressed(h,i.KeyCode,true,j)end end)h.Type=
'KeybindField'h.Theme=b.Theme h.Structures=g d.Apply(c,h)return h end end
function a.B()local c=a.cache.B if not c then c={c=b()}a.cache.B=c end return c.
c end end do local b=function()a.b()return function(b,c)local d,e=a.d(),a.c()
local f,g,h,i,j=d.Create,b.__container or b.__instance or b,b.Theme.Controls.
Slider,0,{}c=c or{}c.Value=c.Value or 0 c.Maximum=c.Maximum or 1 c.Minimum=c.
Minimum or 0 j.Body=(e.Apply(c,f'ImageLabel'{Name='Slider',Active=true,
AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://92966982499851',Position=UDim2.fromScale(0,0.5),Selectable=
true,Size=UDim2.fromOffset(150,4),Parent=g,__dynamicKeys={ImageColor3=h.Track[1]
,ImageTransparency=h.Track[2]},f'ImageLabel'{Name='TrackClip',BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Image='rbxassetid://113661976068590',
ImageColor3=Color3.fromRGB(252,252,252),ResampleMode=Enum.ResamplerMode.
Pixelated,Size=UDim2.new(0,2,1,0),ZIndex=3,__dynamicKeys={ImageColor3=b.Theme.
Controls.View[1],ImageTransparency=b.Theme.Controls.View[2]}},f'Frame'{Name=
'Fill',BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.
fromScale(0,1),__dynamicKeys={BackgroundColor3=b.Theme.Controls.Selection[1],
BackgroundTransparency=b.Theme.Controls.Selection[2]},f'ImageLabel'{Name=
'Effects',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://82410105327406',ImageColor3=Color3.fromRGB(0,0,0),Size=UDim2.new(0
,150,1,0),ZIndex=0,__dynamicKeys={ImageColor3=h.TrackEffects[1],
ImageTransparency=h.TrackEffects[2]}},f'Frame'{Name='Thumb',Active=true,
AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(1,0),Selectable=true,Size=UDim2.fromOffset(20,20),
ZIndex=2,f'ImageLabel'{Name='Background',BackgroundColor3=Color3.fromRGB(255,255
,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Image='rbxassetid://125496304036680',Selectable=true,Size=
UDim2.fromOffset(20,20),__dynamicKeys={ImageColor3=h.Thumb[1],ImageTransparency=
h.Thumb[2]},f'UIStroke'{Name='UIStroke',ApplyStrokeMode=Enum.ApplyStrokeMode.
Border,__dynamicKeys={Color=h.ThumbStroke[1],Transparency=h.ThumbStroke[2]}},f
'UICorner'{Name='UICorner',CornerRadius=UDim.new(1,0)}},f'ImageLabel'{Name=
'ThumbEffects',AnchorPoint=Vector2.new(0.5,0),BackgroundColor3=Color3.fromRGB(
255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Image='rbxassetid://85926626300527',Position=UDim2.fromScale(
0.5,0),Size=UDim2.fromOffset(22,22),ZIndex=0,__dynamicKeys={ImageColor3=h.
ThumbEffects[1],ImageTransparency=h.ThumbEffects[2]},f'UICorner'{Name='UICorner'
,CornerRadius=UDim.new(1,0)}}}}}))j.Fill=(j.Body:FindFirstChild'Fill')j.Thumb=(j
.Fill:FindFirstChild'Thumb')j.Dragger=(f'UIDragDetector'{Name='UIDragDetector',
ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset,
SelectionModeDragSpeed=UDim2.new(),SelectionModeRotateSpeed=0,
ActivatedCursorIcon='rbxassetid://0',CursorIcon='rbxassetid://0',Parent=j.Thumb}
)local k local l={Value=function(l)local m,n=j.Body.AbsoluteSize.X,j.Thumb.
AbsoluteSize.X local o,p,q=n/2,c.Minimum,c.Maximum local r,s=q~=p and(l-p)/(q-p)
or 0,m-n local t=o+(s*r)j.Fill.Size=UDim2.new(0,t,1,0)if c.ValueChanged then c.
Value=l task.spawn(c.ValueChanged,k,l)end end}k=e.Wrap(c,l,j.Body)k.Type=
'Slider'k.Theme=b.Theme k.Structures=j j.Dragger.DragStart:Connect(function()i=j
.Fill.AbsoluteSize.X end)j.Dragger.DragContinue:Connect(function()local m,n=j.
Body.AbsoluteSize.X,j.Thumb.AbsoluteSize.X local o=n/2 local p,q,r=o,m-o,j.
Dragger.DragUDim2.X.Offset local s=i+r local t=math.clamp(s,p,q)local u=(t-p)/(q
-p)k.Value=k.Minimum+(k.Maximum-k.Minimum)*u end)e.Apply(c,k)return k end end
function a.C()local c=a.cache.C if not c then c={c=b()}a.cache.C=c end return c.
c end end do local b=function()a.b()return function(b,c)local d,e,f=a.d(),a.c(),
a.e()local g,h,i,j,k=d.Create,f.TweenService,b.__container or b.__instance or b,
b.Theme.Controls.Button,{}c=c or{}c.State=c.State or'Primary'c.Label=c.Label or
'Label'k.Body=(e.Apply(c,g'TextButton'{Name='Button',AutoButtonColor=false,
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Text='',Parent=i,g
'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,5)},g'UIShadow'{Name=
'Dropshadow',ZIndex=-1,__dynamicKeys={Color=j.Shadow.Color,Transparency=j.Shadow
.Transparency,BlurRadius=j.Shadow.BlurRadius,Offset=j.Shadow.Offset,Spread=j.
Shadow.Spread}},g'Folder'{Name='PressOverlay',g'Frame'{Name='Overlay',
BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=1,BorderSizePixel=
0,Size=UDim2.fromScale(1,1),ZIndex=0,g'UICorner'{Name='UICorner',CornerRadius=
UDim.new(0,5)}}}}))k.PressOverlay=k.Body:FindFirstChild'PressOverlay':
FindFirstChild'Overlay'k.Dropshadow=k.Body:FindFirstChild'Dropshadow'local l,m={
TextColor3=function()local l=c.State return l=='Primary'and b.Theme.Text.
SelectionPrimary[1].Value or l=='Secondary'and b.Theme.Text.Primary[1].Value or
l=='Destructive'and b.Theme.Accents.Red[1].Value end,TextTransparency=function()
local l=c.State return l=='Primary'and b.Theme.Text.SelectionPrimary[2].Value or
l=='Secondary'and b.Theme.Text.Primary[2].Value or l=='Destructive'and b.Theme.
Accents.Red[2].Value end},{Color=function()local l=c.State return l=='Primary'
and j.FillPrimary.Value or(l=='Secondary'or l=='Destructive')and j.FillSecondary
.Value end}k.Label=(g'TextLabel'{Size=UDim2.fromScale(1,1),Name='Label',
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxassetid://12187365364',RichText=true,TextSize=14,
TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.
TextYAlignment.Center,Parent=k.Body.__instance,__dynamicKeys={TextColor3=b.Theme
.Text.SelectionPrimary[1],TextTransparency=b.Theme.Text.SelectionPrimary[2]},
__contextKeys=l,g'UIPadding'{Name='UIPadding',PaddingBottom=UDim.new(0,3),
PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7),PaddingTop=UDim.new(0,3)}})
k.Fill=(g'UIGradient'{Name='UIGradient',Rotation=90,Parent=k.Body.__instance,
__dynamicKeys={Color=j.FillPrimary},__contextKeys=m})local n,o={State=function()
task.defer(function()k.Label.TextColor3=l.TextColor3()k.Label.TextTransparency=l
.TextTransparency()k.Fill.Color=m.Color()end)end,Label=function(n)k.Label.Text=n
end}o=e.Wrap(c,n,k.Body)o.Type='Button'o.Theme=b.Theme o.Structures=k k.Body.
MouseButton1Click:Connect(function()if c.Pushed then task.spawn(c.Pushed,o)end
end)local p,q='Idle'local r=function(r)if r and p=='Idle'then return end local s
,t=k.PressOverlay,1 if p=='Push'then s.BackgroundColor3=j.Push[1].Value t=j.Push
[2].Value elseif p=='Hover'then s.BackgroundColor3=j.Hover[1].Value t=j.Hover[2]
.Value end if q then q:Cancel()end local u=p=='Push'q=h:Create(s,TweenInfo.new(u
and 0.08 or 0.12,u and Enum.EasingStyle.Cubic or Enum.EasingStyle.Sine,Enum.
EasingDirection.Out),{BackgroundTransparency=t})q:Play()end local s=function()r(
true)end j.Hover[1]:Connect(s)j.Hover[2]:Connect(s)j.Push[1]:Connect(s)j.Push[2]
:Connect(s)k.Body:GetPropertyChangedSignal'GuiState':Connect(function()local t=k
.Body.GuiState p=t==Enum.GuiState.Press and'Push'or(t==Enum.GuiState.Hover and
'Hover'or'Idle')r(false)end)e.Apply(c,o)return o end end function a.D()local c=a
.cache.D if not c then c={c=b()}a.cache.D=c end return c.c end end do local b=
function()a.b()return function(b,c)local d,e,f,g=a.d(),a.c(),a.e(),a.i()local h,
i,j,k,l,m,n,o,p,q=d.Create,f.TweenService,b.__container or b.__instance or b,b.
Theme.Controls.Stepper,{},false,{},0.35,0.083,function(h)local i=tostring(h)
local j,k=string.find(i,'%.'),0 if j then k=#i-j end return k end local r,s=
function(r,s)local t,u=q(s),q(r)local v=math.max(t,u)local w='%.'..v..'f'return
string.format(w,r)end,function(r,s)local t=10^(s or 0)return math.floor(r*t+0.5)
/t end c=c or{}c.Value=c.Value or 0 c.Step=c.Step or 0.1 c.Maximum=c.Maximum or
1 c.Minimum=c.Minimum or 0 c.Fielded=c.Fielded or false l.Body=(e.Apply(c,h
'ImageLabel'{Name='Stepper',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://85888499115674',Size=UDim2.fromOffset(13,20),Parent=j,
__dynamicKeys={ImageColor3=k.Background[1],ImageTransparency=k.Background[2]},h
'UICorner'{Name='UICorner',CornerRadius=UDim.new(1,0)},h'UIShadow'{Name=
'Dropshadow',ZIndex=-1,__dynamicKeys={Color=k.Dropshadow.Color,Transparency=k.
Dropshadow.Transparency,BlurRadius=k.Dropshadow.BlurRadius,Offset=k.Dropshadow.
Offset,Spread=k.Dropshadow.Spread}},h'ImageButton'{Name='Up',AutoButtonColor=
false,ZIndex=2,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://133515997946294',Size=UDim2.new(1,0,0,9),Position=UDim2.
fromOffset(0,1),__dynamicKeys={ImageColor3=b.Theme.Text.Primary[1],
ImageTransparency=b.Theme.Text.Primary[2]},__contextKeys={ImageColor3=function()
if c.Value>=c.Maximum then return b.Theme.Text.Tertiary[1].Value else return b.
Theme.Text.Primary[1].Value end end,ImageTransparency=function()if c.Value>=c.
Maximum then return b.Theme.Text.Tertiary[2].Value else return b.Theme.Text.
Primary[2].Value end end}},h'ImageButton'{Name='Down',AnchorPoint=Vector2.new(0,
1),AutoButtonColor=false,ZIndex=2,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://83836660987173',Position=UDim2.fromScale(0,1),Size=UDim2.
new(1,0,0,9),__dynamicKeys={ImageColor3=b.Theme.Text.Primary[1],
ImageTransparency=b.Theme.Text.Primary[2]},__contextKeys={ImageColor3=function()
if c.Value<=c.Minimum then return b.Theme.Text.Tertiary[1].Value else return b.
Theme.Text.Primary[1].Value end end,ImageTransparency=function()if c.Value<=c.
Minimum then return b.Theme.Text.Tertiary[2].Value else return b.Theme.Text.
Primary[2].Value end end}},h'Frame'{Name='Top',BackgroundColor3=Color3.fromRGB(
255,255,255),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Position=UDim2
.fromOffset(0,6),Size=UDim2.new(1,0,0,4),ZIndex=0,h'UIGradient'{Name=
'UIGradient',Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.
new(0,0.949),NumberSequenceKeypoint.new(1,0.949)},__dynamicKeys={Color=k.
SegmentShadow}}},h'Frame'{Name='UpState',BackgroundColor3=Color3.fromRGB(0,0,0),
BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,1),Size=
UDim2.new(1,0,0,9),ZIndex=1,h'UICorner'{Name='UICorner',TopLeftRadius=UDim.new(1
,0),TopRightRadius=UDim.new(1,0),BottomLeftRadius=UDim.new(0,0),
BottomRightRadius=UDim.new(0,0)}},h'Frame'{Name='DownState',AnchorPoint=Vector2.
new(0,1),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=1,
BorderSizePixel=0,Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,9),ZIndex=1
,h'UICorner'{Name='UICorner',TopLeftRadius=UDim.new(0,0),TopRightRadius=UDim.
new(0,0),BottomLeftRadius=UDim.new(1,0),BottomRightRadius=UDim.new(1,0)}},h
'Frame'{Name='Separator',AnchorPoint=Vector2.new(0,0.5),BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,Position=UDim2.fromScale(0,0.5),Size=UDim2.new(
1,0,0,1),ZIndex=3,__dynamicKeys={BackgroundColor3=k.Separator[1],
BackgroundTransparency=k.Separator[2]}},h'Frame'{Name='Bottom',BackgroundColor3=
Color3.fromRGB(255,255,255),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0
,Position=UDim2.fromOffset(0,10),Size=UDim2.new(1,0,0,4),ZIndex=0,h'UIGradient'{
Name='UIGradient',Rotation=-90,Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.949),NumberSequenceKeypoint.new(1,0.949)},
__dynamicKeys={Color=k.SegmentShadow}}},h'Frame'{Name='Filler',AnchorPoint=
Vector2.new(0,0.5),BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Position
=UDim2.fromScale(0,0.5),Size=UDim2.new(1,0,0,2),ZIndex=0,__dynamicKeys={
BackgroundColor3=k.Filler[1],BackgroundTransparency=k.Filler[2]}}}))l.IPlus=(l.
Body:FindFirstChild'Up')l.IMinus=(l.Body:FindFirstChild'Down')local t={}local u,
v=function(u,v)local w,x='Idle'local y=function(y)if not v.Parent then return
end if y and w=='Idle'then return end local z=1 if w=='Push'then v.
BackgroundColor3=k.Push[1].Value z=k.Push[2].Value elseif w=='Hover'then v.
BackgroundColor3=k.Hover[1].Value z=k.Hover[2].Value end if x then x:Cancel()end
local A=w=='Push'x=i:Create(v,TweenInfo.new(A and 0.08 or 0.12,A and Enum.
EasingStyle.Cubic or Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{
BackgroundTransparency=z})x:Play()end table.insert(t,y)u:
GetPropertyChangedSignal'GuiState':Connect(function()local z=u.GuiState w=z==
Enum.GuiState.Press and'Push'or(z==Enum.GuiState.Hover and'Hover'or'Idle')y(
false)end)end,function()for u,v in t do v(true)end end k.Hover[1]:Connect(v)k.
Hover[2]:Connect(v)k.Push[1]:Connect(v)k.Push[2]:Connect(v)u(l.IPlus,(l.Body:
FindFirstChild'UpState'))u(l.IMinus,(l.Body:FindFirstChild'DownState'))l.Field=
g(b)l.Field.Padding.PaddingBottom=UDim.new(0,2)l.Field.Padding.PaddingTop=UDim.
new(0,2)l.Field.Padding.PaddingRight=UDim.new(0,2)l.Field.Body.Size=UDim2.
fromOffset(0,23)l.Field.Field.Size=UDim2.fromOffset(0,0)l.Field.Corner.
CornerRadius=UDim.new(0,6)l.Field.FieldPadding:Destroy()local w local x={Fielded
=function(x)if x then l.Field.Body.Parent=j l.Body.Parent=l.Field.Body.
__instance l.Body.LayoutOrder=1 else l.Field.Body.Parent=nil l.Body.Parent=j l.
Body.LayoutOrder=0 end end,Value=function(x)if x<=c.Minimum then l.IMinus.
ImageColor3=b.Theme.Text.Tertiary[1].Value l.IMinus.ImageTransparency=b.Theme.
Text.Tertiary[2].Value l.IMinus.Interactable=false else l.IMinus.ImageColor3=b.
Theme.Text.Primary[1].Value l.IMinus.ImageTransparency=b.Theme.Text.Primary[2].
Value l.IMinus.Interactable=true end if x>=c.Maximum then l.IPlus.ImageColor3=b.
Theme.Text.Tertiary[1].Value l.IPlus.ImageTransparency=b.Theme.Text.Tertiary[2].
Value l.IPlus.Interactable=false else l.IPlus.ImageColor3=b.Theme.Text.Primary[1
].Value l.IPlus.ImageTransparency=b.Theme.Text.Primary[2].Value l.IPlus.
Interactable=true end if l.Field then l.Field.Field.Text=r(x,c.Step)end if c.
ValueChanged then c.Value=x task.spawn(c.ValueChanged,w,x)end end}w=e.Wrap(c,x,l
.Body)w.Type='Stepper'w.Theme=b.Theme w.Structures=l w.Increment=function()
assert(c.Minimum)assert(c.Maximum)local y,z=math.max(q(w.Value),q(c.Step)),w.
Value+c.Step local A=s(z,y)w.Value=math.clamp(A,c.Minimum,c.Maximum)end w.
Decrement=function()assert(c.Minimum)assert(c.Maximum)local y,z=math.max(q(w.
Value),q(c.Step)),w.Value-c.Step local A=s(z,y)w.Value=math.clamp(A,c.Minimum,c.
Maximum)end local y,z=function(y)m=true local z=(y=='Up')and w.Increment or w.
Decrement n[y]=task.spawn(function()if m then task.wait(o)end if not m then
return end z()while m do task.wait(p)if m then z()end end end)end,function(y)m=
false if n[y]then task.cancel(n[y])n[y]=nil end end l.IPlus.MouseButton1Down:
Connect(function()w.Increment()y'Up'end)l.IPlus.MouseButton1Up:Connect(function(
)z'Up'end)l.IPlus.MouseLeave:Connect(function()z'Up'end)l.IMinus.
MouseButton1Down:Connect(function()w.Decrement()y'Down'end)l.IMinus.
MouseButton1Up:Connect(function()z'Down'end)l.IMinus.MouseLeave:Connect(function
()z'Down'end)l.Body.AncestryChanged:Connect(function(A,B)if not B then z'Up'z
'Down'for C,D in pairs(n)do if typeof(D)=='RBXScriptConnection'then D:
Disconnect()end end n={}end end)l.Field.Field.FocusLost:Connect(function(A)if A
then assert(c.Minimum)assert(c.Maximum)local B=l.Field.Field.Text local C=
tonumber(B)if C and c.Fielded then c.Value=math.clamp(C,c.Minimum,c.Maximum)if c
.Value then x.Value(c.Value)end end else l.Field.Field.Text=tostring(c.Value)end
end)e.Apply(c,w)return w end end function a.E()local c=a.cache.E if not c then c
={c=b()}a.cache.E=c end return c.c end end do local b=function()a.b()return
function(b,c)local d,e,f=a.d(),a.c(),a.e()local g,h,i,j,k,l=d.Create,f.
TweenService,b.__container or b.__instance or b,b.Theme.Controls.
RadioButtonGroup,{RadioButtons={}},{}local m=function()for m,n in pairs(l)do n(
true)end end j.Hover[1]:Connect(m)j.Hover[2]:Connect(m)j.Push[1]:Connect(m)j.
Push[2]:Connect(m)local n=function(n)local o=n:FindFirstChild'Hit'local p=o and
o:FindFirstChild'Button'if p and p:IsA'ImageLabel'then return p end return nil
end local o=function(o,p,q)k.RadioButtons[q]=(g'Frame'{Name='RadioButton',
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
LayoutOrder=q,Parent=k.Body.__instance,g'ImageButton'{Name='Hit',AutoButtonColor
=false,AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,
255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Image='',Size=UDim2.fromOffset(0,0),g'UIListLayout'{Name=
'UIListLayout',FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=
Enum.HorizontalAlignment.Right,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},g'ImageLabel'{Name=
'Button',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://118333468121914',Size=UDim2.fromOffset(14,14),__dynamicKeys={
ImageColor3=j.Background[1],ImageTransparency=j.Background[2]},__contextKeys={
ImageColor3=function()return c.Value==q and b.Theme.Controls.Selection[1].Value
or j.Background[1].Value end,ImageTransparency=function()return c.Value==q and b
.Theme.Controls.Selection[2].Value or j.Background[2].Value end},g'ImageLabel'{
Name='Overlay',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://118333468121914',Size=UDim2.fromOffset(14,14),__dynamicKeys=
{ImageColor3=j.Overlay[1],ImageTransparency=j.Overlay[2]},g'UIGradient'{Name=
'UIGradient',Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.
new(0,0),NumberSequenceKeypoint.new(1,1)}}},g'Frame'{Name='State',
BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=1,BorderSizePixel=
0,Size=UDim2.fromScale(1,1),ZIndex=2,g'UICorner'{Name='UICorner',CornerRadius=
UDim.new(1,0)}},g'ImageLabel'{Name='Dot',ZIndex=3,AnchorPoint=Vector2.new(0.5,
0.5),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://118333468121914',Position=UDim2.fromScale(0.5,0.5),ScaleType=Enum.
ScaleType.Fit,Size=UDim2.fromOffset(6,6),SliceCenter=Rect.new(7,7,7,7),
__dynamicKeys={ImageColor3=j.Dot[1],ImageTransparency=j.Dot[2]},__contextKeys={
ImageTransparency=function()return c.Value==q and j.Dot[2].Value or 1 end}},g
'ImageLabel'{Name='Stroke',ZIndex=3,AnchorPoint=Vector2.new(0.5,0.5),
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=
'rbxassetid://132968326823931',Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromScale(1,1),__dynamicKeys={ImageColor3=j.Stroke[1],ImageTransparency=j.Stroke
[2]},__contextKeys={ImageTransparency=function()return c.Value==q and 1 or j.
Stroke[2].Value end}},g'UICorner'{Name='UICorner',CornerRadius=UDim.new(1,0)},g
'UIShadow'{Name='DropShadow',ZIndex=-1,__dynamicKeys={Color=j.Dropshadow.Color,
Transparency=j.Dropshadow.Transparency,BlurRadius=j.Dropshadow.BlurRadius,Offset
=j.Dropshadow.Offset,Spread=j.Dropshadow.Spread,Inset=j.Dropshadow.Inset},
__contextKeys={Transparency=function()return c.Value==q and j.Dropshadow.
Transparency.Value or 1 end}},g'UIShadow'{Name='OffShadow',ZIndex=-2,
__dynamicKeys={Color=j.OffShadow.Color,Transparency=j.OffShadow.Transparency,
BlurRadius=j.OffShadow.BlurRadius,Offset=j.OffShadow.Offset,Spread=j.OffShadow.
Spread,Inset=j.OffShadow.Inset},__contextKeys={Transparency=function()return c.
Value==q and 1 or j.OffShadow.Transparency.Value end}},g'UIShadow'{Name=
'OffShadowInset',ZIndex=-1,__dynamicKeys={Color=j.OffShadowInset.Color,
Transparency=j.OffShadowInset.Transparency,BlurRadius=j.OffShadowInset.
BlurRadius,Offset=j.OffShadowInset.Offset,Spread=j.OffShadowInset.Spread,Inset=j
.OffShadowInset.Inset},__contextKeys={Transparency=function()return c.Value==q
and 1 or j.OffShadowInset.Transparency.Value end}}},g'TextLabel'{Name='Label',
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new'rbxassetid://12187365364',LayoutOrder=1,RichText=true,Text=p,
TextSize=15,TextTruncate=Enum.TextTruncate.AtEnd,Visible=not not p,__dynamicKeys
={TextColor3=b.Theme.Text.Primary[1],TextTransparency=b.Theme.Text.Primary[2]}}}
})local r,s=(k.RadioButtons[q]:FindFirstChild'Hit'),n(k.RadioButtons[q])local t,
u,v=s and s:FindFirstChild'State','Idle'local w=function(w)if not t or not t.
Parent then return end if w and u=='Idle'then return end local x=1 if u=='Push'
then t.BackgroundColor3=j.Push[1].Value x=j.Push[2].Value elseif u=='Hover'then
t.BackgroundColor3=j.Hover[1].Value x=j.Hover[2].Value end if v then v:Cancel()
end local y=u=='Push'v=h:Create(t,TweenInfo.new(y and 0.08 or 0.12,y and Enum.
EasingStyle.Cubic or Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{
BackgroundTransparency=x})v:Play()end l[q]=w if s then local x,y=c.Value==q,s:
FindFirstChild'Stroke'if y then y.ImageTransparency=x and 1 or j.Stroke[2].Value
end local z=s:FindFirstChild'DropShadow'if z then z.Transparency=x and j.
Dropshadow.Transparency.Value or 1 end local A=s:FindFirstChild'OffShadow'if A
then A.Transparency=x and 1 or j.OffShadow.Transparency.Value end local B=s:
FindFirstChild'OffShadowInset'if B then B.Transparency=x and 1 or j.
OffShadowInset.Transparency.Value end end if r and r:IsA'ImageButton'then r:
GetPropertyChangedSignal'GuiState':Connect(function()local x=r.GuiState u=x==
Enum.GuiState.Press and'Push'or(x==Enum.GuiState.Hover and'Hover'or'Idle')w(
false)end)r.MouseButton1Click:Connect(function()if o then o.Value=q end end)end
end c=c or{}c.Options=c.Options or{}k.Body=(e.Apply(c,g'Frame'{Name=
'RadioButtons',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Parent=i,g'UIListLayout'{Name='UIListLayout',FillDirection=
Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right
,Padding=UDim.new(0,16),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=
Enum.VerticalAlignment.Center,Wraps=true}}))local p local q={Options=function(q)
for r,s in ipairs(q)do if k.RadioButtons[r]then k.RadioButtons[r]:Destroy()end
o(p,s,r)end end,Value=function(q)for r,s in ipairs(k.RadioButtons)do local t=r==
q if s then local u=n(s)if not u then continue end u.ImageColor3=t and b.Theme.
Controls.Selection[1].Value or j.Background[1].Value u.ImageTransparency=t and b
.Theme.Controls.Selection[2].Value or j.Background[2].Value u:FindFirstChild
'Dot'.ImageTransparency=t and j.Dot[2].Value or 1 u:FindFirstChild'Stroke'.
ImageTransparency=t and 1 or j.Stroke[2].Value local v=u:FindFirstChild
'DropShadow'if v then v.Transparency=t and j.Dropshadow.Transparency.Value or 1
v.Color=j.Dropshadow.Color.Value end local w=u:FindFirstChild'OffShadow'if w
then w.Transparency=t and 1 or j.OffShadow.Transparency.Value w.Color=j.
OffShadow.Color.Value end local x=u:FindFirstChild'OffShadowInset'if x then x.
Transparency=t and 1 or j.OffShadowInset.Transparency.Value x.Color=j.
OffShadowInset.Color.Value end end end if c.ValueChanged then c.Value=q task.
spawn(c.ValueChanged,p,q)end end}p=e.Wrap(c,q,k.Body)p.Type='RadioButtonGroup'p.
Theme=b.Theme p.Structures=k p.Option=function(r,s)local t=#k.RadioButtons+1 o(p
,s,t)table.insert(c.Options or{},s)return k.RadioButtons[t]end e.Apply(c,p)
return p end end function a.F()local c=a.cache.F if not c then c={c=b()}a.cache.
F=c end return c.c end end do local b=function()local b=a.d()return function(c,d
)local e=b.Create d=d or{}local f,g=c.Theme.Controls.MenuButton,{}g.Container=(e
'ScreenGui'{Name='Container',IgnoreGuiInset=true,ResetOnSpawn=false,ScreenInsets
=Enum.ScreenInsets.None,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=
201,OnTopOfCoreBlur=true,e'Frame'{Name='MenuBody',Active=false,
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromScale(1,1),e'ScrollingFrame'{Name=d.Name or'DropdownMenu',
AutomaticSize=Enum.AutomaticSize.XY,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(
),ScrollBarImageColor3=Color3.fromRGB(0,0,0),ScrollBarImageTransparency=0.5,
ScrollBarThickness=3,__dynamicKeys={BackgroundColor3=f.MenuBackground[1],
BackgroundTransparency=f.MenuBackground[2],ScrollBarImageColor3=c.Theme.Controls
.ScrollBar[1],ScrollBarImageTransparency=c.Theme.Controls.ScrollBar[2]},e
'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,6)},e'UIShadow'{Name=
'Dropshadow',ZIndex=-1,__dynamicKeys={Color=f.Dropshadow.Color,Transparency=f.
Dropshadow.Transparency,BlurRadius=f.Dropshadow.BlurRadius,Offset=f.Dropshadow.
Offset,Spread=f.Dropshadow.Spread}},e'UIStroke'{Name='UIStroke',ApplyStrokeMode=
Enum.ApplyStrokeMode.Border,Transparency=0.9},e'UIPadding'{Name='UIPadding',
PaddingBottom=UDim.new(0,5),PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5)
,PaddingTop=UDim.new(0,5)},e'UIListLayout'{Name='UIListLayout',SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,1)}}}})g.Body=(g.Container:
FindFirstChild'MenuBody')g.Menu=(g.Body:FindFirstChild(d.Name or'DropdownMenu'))
function g.Item(h,i,j)local k k=(e'TextButton'{Name='Item',Size=UDim2.fromScale(
1,0),AutoButtonColor=false,AutomaticSize=Enum.AutomaticSize.XY,BorderColor3=
Color3.fromRGB(0,0,0),BorderSizePixel=0,BackgroundTransparency=1,Selectable=
false,Text='',LayoutOrder=i,Parent=g.Menu,__dynamicKeys={BackgroundColor3=c.
Theme.Controls.SelectionFocused[1]},e'UIPadding'{Name='UIPadding',PaddingBottom=
UDim.new(0,3),PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,12),PaddingTop=
UDim.new(0,3)},e'UIListLayout'{Name='UIListLayout',FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},e'TextLabel'{Name=
'Label',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,
255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,FontFace=Font.new'rbxassetid://12187365364',LayoutOrder=1,
RichText=true,Text=h or'',TextColor3=Color3.fromRGB(0,0,0),TextSize=15,
TextTransparency=0.15,TextTruncate=Enum.TextTruncate.AtEnd,__dynamicKeys={
TextColor3=c.Theme.Text.Primary[1],TextTransparency=c.Theme.Text.Primary[2]},
__contextKeys={TextColor3=function()if k and k:GetAttribute'CascadeHighlighted'
then return c.Theme.Controls.SelectionFocusedAccent[1].Value end return c.Theme.
Text.Primary[1].Value end}},e'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,
5)}})if j then e'ImageLabel'{Name='Checkmark',BackgroundColor3=Color3.fromRGB(
255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Image='rbxassetid://127464789357538',ImageColor3=Color3.
fromRGB(0,0,0),ImageTransparency=1,Size=UDim2.fromOffset(16,16),Visible=false,
Parent=k.__instance,__dynamicKeys={ImageColor3=c.Theme.Text.Primary[1],
ImageTransparency=c.Theme.Text.Primary[2]},__contextKeys={ImageColor3=function()
if k and k:GetAttribute'CascadeHighlighted'then return c.Theme.Controls.
SelectionFocusedAccent[1].Value end return c.Theme.Text.Primary[1].Value end}}e
'Frame'{Name='CheckmarkRepl',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromOffset(16,16),Visible=true,Parent=k.__instance}end return k.
__instance end return g end end function a.G()local c=a.cache.G if not c then c=
{c=b()}a.cache.G=c end return c.c end end do local b=function()local b,c,d,e,f,g
,h=a.G(),a.e(),a.a(),6,-1,6,{}h.__index=h local i,j,k,l,m,n,o,p=c.
UserInputService,c.TweenService,c.Workspace,c.GuiService,function(i)if typeof(i)
=='table'then local j,k=pcall(function()return i.__instance end)if j and typeof(
k)=='Instance'then return k end end return i end,function(i,j,k)if not i then
return false end local l,m=i.AbsolutePosition,i.AbsoluteSize return j>=l.X and j
<=l.X+m.X and k>=l.Y and k<=l.Y+m.Y end,function(i)if typeof(i)=='table'then
return i[1]end if typeof(i)=='number'then return i end return nil end,function(i
,j)if typeof(i)~='table'then return nil end return i[j]end local q=function(q)
local r=m(q)if typeof(r)~='Instance'then return false end if r.Parent then
return true end return typeof(d.ProtectUI(r))=='Instance'end function h.new(r,s,
t)t=t or{}local u=b(r,{Name=t.Name})s.MenuContainer=u.Container.__instance s.
MenuBody=u.Body s.Menu=u.Menu s.Options=s.Options or{}local v=setmetatable({
Context=r,Structures=s,MenuStructures=u,Object=nil,Anchor=t.Anchor,AnchorMode=t.
AnchorMode or'BelowButton',Gap=t.Gap or g,MaxHeight=t.MaxHeight,ShowsCheckmarks=
t.ShowsCheckmarks==true,AutoScroll=t.AutoScroll~=false,ToggleOnBodyClick=t.
ToggleOnBodyClick~=false,OnSelected=t.OnSelected,SelectedValue=nil,Tween=nil,
TweenToken=0,Bound=false},h)return v end function h:SetObject(r)self.Object=r
self:Bind()end function h:SetAnchor(r)self.Anchor=r self:AnchorMenu()end
function h:SetAnchorMode(r)self.AnchorMode=r self:AnchorMenu()end function h:
SetValue(r)self.SelectedValue=r self:AnchorMenu()end function h:GetAnchorElement
()local r=self.Anchor local s=m(r)if typeof(s)=='Instance'then return s end
local t=p(r,'Object')or p(r,'Element')or p(r,'Label')or self.Structures.
CurrentTab or self.Structures.Body return m(t)end function h:GetAnchorOption()
return p(self.Anchor,'Option')or o(self.SelectedValue)or 1 end function h:
GetAnchorOffsets()local r=self.Anchor local s,t,u=p(r,'Offset'),p(r,'XOffset')or
0,p(r,'YOffset')or 0 if typeof(s)=='Vector2'then t+=s.X u+=s.Y end return t,u
end function h:GetOptionLabel(r)local s=self.Structures.Options[r]if not s then
return nil end return(s:FindFirstChild'Label')end function h:
ScrollToAnchorOption()local r=self.Structures.Menu if not r then return end
local s,t,u=self.Structures.Options[self:GetAnchorOption()],r.AbsoluteCanvasSize
.Y,r.AbsoluteSize.Y local v=math.max(0,t-u)if not s or v<=0 then r.
CanvasPosition=Vector2.new(r.CanvasPosition.X,0)return end local w,x=s.
AbsolutePosition.Y-r.AbsolutePosition.Y+r.CanvasPosition.Y,s.AbsoluteSize.Y
local y=w-((u-x)/2)r.CanvasPosition=Vector2.new(r.CanvasPosition.X,math.clamp(y,
0,v))end function h:MeasureHeight()local r=self.Structures.Menu if not r then
return nil end local s,t=r:FindFirstChildOfClass'UIListLayout',r:
FindFirstChildOfClass'UIPadding'local u,v=(s and{(s.AbsoluteContentSize.Y)}or{0}
)[1],0 for w,x in ipairs(r:GetChildren())do if x:IsA'GuiObject'and x.Visible
then v+=1 end end if v>0 and u<=0 then return nil end local w=0 if t then w=t.
PaddingTop.Offset+t.PaddingBottom.Offset end local x=u+w if self.MaxHeight and x
>self.MaxHeight then x=self.MaxHeight end return x end function h:
ApplyMeasuredHeight()local r,s=self.Structures.Menu,self:MeasureHeight()if not r
or not s then return end if self.AppliedHeight==s and r.AutomaticSize==Enum.
AutomaticSize.X and r.Size.Y.Offset==s then self:AnchorMenu()return end self.
AppliedHeight=s r.AutomaticSize=Enum.AutomaticSize.X r.Size=UDim2.fromOffset(0,s
)self:AnchorMenu()end function h:Resize()local r=self.Structures.Menu if not r
then return end self.ResizeToken=(self.ResizeToken or 0)+1 local s=self.
ResizeToken if not self.ContentSizeConnection then local t=r:
FindFirstChildOfClass'UIListLayout'if t then self.ContentSizeConnection=t:
GetPropertyChangedSignal'AbsoluteContentSize':Connect(function()self:
ApplyMeasuredHeight()end)end end local function t(u)if s~=self.ResizeToken or r.
Parent==nil then return end if self:MeasureHeight()==nil and u<3 then task.
defer(function()t(u+1)end)return end self:ApplyMeasuredHeight()end task.defer(
function()t(1)end)end function h:AnchorMenu()local r,s=m(self.Structures.Body),
self.Structures.Menu local t=s and s.Parent if not s or not r or not t then
return end local u=k.CurrentCamera if not u then return end if self.AutoScroll
then self:ScrollToAnchorOption()end local v,w,x,y,z,A=r.AbsolutePosition,r.
AbsoluteSize,s.AbsolutePosition,t.AbsolutePosition,s.AbsoluteSize,u.ViewportSize
local B,C,D,E=v.X+w.X-z.X+f,v.Y+w.Y+self.Gap,self:GetAnchorOffsets()if self.
AnchorMode=='SelectedLabel'then local F,G=self:GetAnchorElement(),self:
GetOptionLabel(self:GetAnchorOption())if F and G then local H=G.AbsolutePosition
-x B=F.AbsolutePosition.X-H.X C=F.AbsolutePosition.Y-H.Y elseif F then B=F.
AbsolutePosition.X+f C=F.AbsolutePosition.Y end end B+=D C+=E local F,G=math.
max(e,A.X-e-z.X),math.max(e,A.Y-e-z.Y)B=math.clamp(B,e,F)C=math.clamp(C,e,G)s.
Position=UDim2.fromOffset(B-y.X,C-y.Y)end function h:MixTransparency(r)local s=
self.FadeAlpha or 0 return r+(1-r)*s end function h:ApplyFade(r)self.FadeAlpha=r
local s,t=self.Structures.Menu,self.Context and self.Context.Theme if not s or
not t then return end s.BackgroundTransparency=self:MixTransparency(t.Controls.
MenuButton.MenuBackground[2].Value)s.ScrollBarImageTransparency=self:
MixTransparency(t.Controls.ScrollBar[2].Value)local u=s:FindFirstChildOfClass
'UIStroke'if u then u.Transparency=self:MixTransparency(0.9)end local v=s:
FindFirstChild'Dropshadow'if v and v:IsA'UIShadow'then v.Transparency=self:
MixTransparency(t.Controls.MenuButton.Dropshadow.Transparency.Value)end local w,
x,y=t.Controls.SelectionFocused,t.Controls.SelectionFocusedAccent,t.Text.Primary
for z,A in pairs(self.Structures.Options)do if typeof(A)~='Instance'then
continue end local B=A==self.Structures.Options[self.HighlightedIndex]local C=(B
and{x}or{y})[1]A:SetAttribute('CascadeHighlighted',B)A.BackgroundColor3=w[1].
Value A.BackgroundTransparency=(B and{(self:MixTransparency(w[2].Value))}or{(
self:MixTransparency(1))})[1]local D=A:FindFirstChild'Label'if D and D:IsA
'TextLabel'then D.TextColor3=C[1].Value D.TextTransparency=self:MixTransparency(
C[2].Value)end local E=A:FindFirstChild'Checkmark'if E and E:IsA'ImageLabel'then
E.ImageColor3=C[1].Value E.ImageTransparency=self:MixTransparency(C[2].Value)end
end end function h:TweenFade(r,s,t)self.FadeToken=(self.FadeToken or 0)+1 local
u=self.FadeToken if self.FadeTween then self.FadeTween:Cancel()self.FadeTween=
nil end if not self.FadeDriver then self.FadeDriver=Instance.new'NumberValue'
self.FadeDriver.Name='FadeDriver'self.FadeDriver.Value=self.FadeAlpha or 1 self.
FadeDriver.Parent=m(self.Structures.MenuContainer)self.FadeDriver:
GetPropertyChangedSignal'Value':Connect(function()self:ApplyFade(self.FadeDriver
.Value)end)end local v=function()if u~=self.FadeToken then return end if t then
t()end end if s<=0 then self.FadeDriver.Value=r self:ApplyFade(r)v()return end
local w=j:Create(self.FadeDriver,TweenInfo.new(s,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),{Value=r})self.FadeTween=w w.Completed:Connect(
function(x)if u~=self.FadeToken then return end if self.FadeTween==w then self.
FadeTween=nil end if x~=Enum.PlaybackState.Completed then return end v()end)w:
Play()end function h:SetHighlightedIndex(r,s)self.HighlightedIndex=r self:
ApplyFade(self.FadeAlpha or 0)if not s or not r then return end task.defer(
function()self:ScrollToIndex(r)end)end function h:GetHighlightedIndex()return
self.HighlightedIndex end function h:ScrollToIndex(r)local s,t=self.Structures.
Menu,self.Structures.Options[r]if not s or not t or t.Visible==false then return
end local u=t.AbsolutePosition.Y-s.AbsolutePosition.Y+s.CanvasPosition.Y local v
,w=u+t.AbsoluteSize.Y,s.CanvasPosition.Y+s.AbsoluteSize.Y if u<s.CanvasPosition.
Y then s.CanvasPosition=Vector2.new(s.CanvasPosition.X,math.max(0,u))elseif v>w
then s.CanvasPosition=Vector2.new(s.CanvasPosition.X,math.max(0,v-s.AbsoluteSize
.Y))end end function h:MoveHighlight(r)local s={}for t,u in pairs(self.
Structures.Options)do if typeof(t)=='number'and typeof(u)=='Instance'and u.
Visible~=false then table.insert(s,t)end end table.sort(s)if#s==0 then self:
SetHighlightedIndex(nil)return end local t=0 for u,v in ipairs(s)do if v==self.
HighlightedIndex then t=u break end end local u if t==0 then u=r>0 and 1 or#s
else u=math.clamp(t+r,1,#s)end self:SetHighlightedIndex(s[u],true)end function h
:SetExpanded(r)local s,t,u=r==true,m(self.Structures.Body),m(self.Structures.
MenuContainer)local v=u and u.Parent~=nil and(self.FadeAlpha or 1)<=0 if s and t
then if not q(self.Structures.MenuContainer)then return end elseif not s and u
and not u.Parent then self:ApplyFade(1)return end self:Resize()self:AnchorMenu()
task.defer(function()self:AnchorMenu()end)if s then if not v then local w=o(self
.SelectedValue)local x=w and self.Structures.Options[w]if x and x.Visible~=false
then self:SetHighlightedIndex(w)else self:SetHighlightedIndex(nil)end end self:
TweenFade(0,0)else self:TweenFade(1,0.4,function()if self.Object and self.Object
.Expanded==false then self.Structures.MenuContainer.Parent=nil end end)end end
function h:SetSelectedMap(r)if not self.ShowsCheckmarks then return end for s,t
in ipairs(self.Structures.Options)do if not t then continue end local u,v,w=t:
FindFirstChild'Checkmark',t:FindFirstChild'CheckmarkRepl',r[s]==true if u then u
.Visible=w end if v then v.Visible=not w end end end function h:AddOption(r,s)
local t=self.MenuStructures.Item(r,s,self.ShowsCheckmarks)self.Structures.
Options[s]=t t:GetPropertyChangedSignal'GuiState':Connect(function()if not self.
Object or not self.Object.Expanded then return end if t.GuiState==Enum.GuiState.
Hover then self:SetHighlightedIndex(s)end end)t.MouseButton1Click:Connect(
function()if self.OnSelected and self.Object then self.OnSelected(self.Object,s)
end end)self:Resize()task.defer(function()self:AnchorMenu()end)return t end
function h:ClearOptions()for r,s in ipairs(self.Structures.Options)do s:Destroy(
)end table.clear(self.Structures.Options)self:Resize()end function h:
RemoveOption(r)if r and self.Structures.Options[r]then self.Structures.Options[r
]:Destroy()self.Structures.Options[r]=nil end self:Resize()end function h:Bind()
if self.Bound then return end self.Bound=true self.Structures.Body:
GetPropertyChangedSignal'AbsolutePosition':Connect(function()self:AnchorMenu()
end)self.Structures.Body:GetPropertyChangedSignal'AbsoluteSize':Connect(function
()self:AnchorMenu()end)self.Structures.Menu:GetPropertyChangedSignal
'AbsoluteSize':Connect(function()self:AnchorMenu()end)i.InputBegan:Connect(
function(r)if not self.Object or not self.Object.Expanded or(r.UserInputType~=
Enum.UserInputType.MouseButton1 and r.UserInputType~=Enum.UserInputType.Touch)
then return end local s,t=i:GetMouseLocation(),l:GetGuiInset()local u,v=s.Y-t.Y,
m(self.Structures.Body)local w=n(v,s.X,u)or n(v,s.X,s.Y)if not n(self.Structures
.Menu,s.X,u)and not w then self.Object.Expanded=false end end)if self.
ToggleOnBodyClick then self.Structures.Body.MouseButton1Click:Connect(function()
if self.Object then self.Object.Expanded=not self.Object.Expanded end end)end
end return h end function a.H()local c=a.cache.H if not c then c={c=b()}a.cache.
H=c end return c.c end end do local b=function()a.b()return function(b,c)local d
,e,f=a.d(),a.c(),a.H()local g,h,i,j,k=d.Create,30,b.__container or b.__instance
or b,b.Theme.Controls.MenuButton,{Options={}}local l,m=function(l)if#l>h then
return string.sub(l,1,h)..'...'end return l end,function(l)local m={}if typeof(l
)=='table'then for n,o in ipairs(l)do m[o]=true end elseif l then m[l]=true end
return m end local n=function(n)local o,p={},m(n)for q,r in ipairs(k.Options)do
local s=r and r:FindFirstChild'Label'if p[q]and s then table.insert(o,s.Text)end
end return o end c=c or{}c.Maximum=c.Maximum or 1 c.Expanded=c.Expanded or false
c.Options=c.Options or{}k.Body=(e.Apply(c,g'TextButton'{Name='PopUpButton',
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Selectable=false,Text='',Parent=i,g'UIPadding'{Name='UIPadding',PaddingBottom=
UDim.new(0,3),PaddingLeft=UDim.new(0,3),PaddingRight=UDim.new(0,3),PaddingTop=
UDim.new(0,3)},g'UIListLayout'{Name='UIListLayout',FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},g'Frame'{Name=
'PopUpIndicator',BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
LayoutOrder=1,Selectable=true,Size=UDim2.fromOffset(16,16),__dynamicKeys={
BackgroundColor3=j.IndicatorBackground[1],BackgroundTransparency=j.
IndicatorBackground[2]},g'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,4)},
g'ImageLabel'{Name='Indicators',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://89151647333378',Size=UDim2.fromScale(1,1),__dynamicKeys={
ImageColor3=b.Theme.Text.Primary[1],ImageTransparency=b.Theme.Text.Primary[2]}}}
,g'TextLabel'{Name='Label',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,FontFace=Font.new'rbxassetid://12187365364',
RichText=true,Text='None',TextSize=15,TextTransparency=0.15,TextTruncate=Enum.
TextTruncate.AtEnd,__dynamicKeys={TextColor3=b.Theme.Text.Primary[1],
TextTransparency=b.Theme.Text.Primary[2]}}}))k.PopUpIndicator=(k.Body:
FindFirstChild'PopUpIndicator')k.CurrentTab=(k.Body:FindFirstChild'Label')local
o,p=(f.new(b,k,{Name='PopUpMenu',Anchor=c.Anchor,AnchorMode='SelectedLabel',
ShowsCheckmarks=true,MaxHeight=239,OnSelected=function(o,p)if o.Maximum and o.
Maximum>1 then local q=o.Value or{}if typeof(q)~='table'then q=q and{q}or{}else
q=table.clone(q)end local r for s,t in ipairs(q)do if t==p then r=s break end
end if r then table.remove(q,r)else if#q<o.Maximum then table.insert(q,p)else
table.remove(q,1)table.insert(q,p)end end o.Value=q else o.Expanded=false task.
wait(0.2)o.Value=p end end}))local q=function(q,r)local s=p and p.Maximum and p.
Maximum>1 o:SetAnchorMode(s and'BelowButton'or'SelectedLabel')o:SetValue(q)if s
then local t=n(q)if#t==0 then k.CurrentTab.Text='None'else k.CurrentTab.Text=l(
table.concat(t,', '))end o:SetSelectedMap(m(q))else local t=q and k.Options[q]
and k.Options[q]:FindFirstChild'Label'if not t then k.CurrentTab.Text='None'else
k.CurrentTab.Text=l(t.Text)end o:SetSelectedMap(m(q))end if r and c.ValueChanged
then c.Value=q task.spawn(c.ValueChanged,p,q)end end local r={Anchor=function(r)
o:SetAnchor(r)end,Options=function(r)o:ClearOptions()for s,t in ipairs(r)do o:
AddOption(t,s)end if p then q(p.Value,false)end end,Expanded=function(r)o:
SetAnchorMode(p and p.Maximum and p.Maximum>1 and'BelowButton'or'SelectedLabel')
o:SetExpanded(r)end,Value=function(r)q(r,true)end}p=e.Wrap(c,r,k.Body)o:
SetObject(p)p.Type='PopUpButton'p.Theme=b.Theme p.Structures=k p.Option=function
(s,t)local u=#k.Options+1 local v=o:AddOption(t,u)table.insert(p.Options,t)q(p.
Value,false)return v end p.Remove=function(s,t)if t then o:RemoveOption(t)p.
Options[t]=nil q(p.Value,false)end end e.Apply(c,p)q(p.Value,false)return p end
end function a.I()local c=a.cache.I if not c then c={c=b()}a.cache.I=c end
return c.c end end do local b=function()a.b()return function(b,c)local d,e,f=a.
d(),a.c(),a.H()local g,h,i,j=d.Create,b.__container or b.__instance or b,b.Theme
.Controls.MenuButton,{Options={}}c=c or{}c.Expanded=c.Expanded or false c.
Options=c.Options or{}j.Body=(e.Apply(c,g'TextButton'{Name='PullDownButton',
AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=Color3.fromRGB(255,255,255)
,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Selectable=false,Text='',Parent=h,g'UIPadding'{Name='UIPadding',PaddingBottom=
UDim.new(0,3),PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,3),PaddingTop=
UDim.new(0,3)},g'UIListLayout'{Name='UIListLayout',FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},g'Frame'{Name=
'PullDownIndicator',BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
LayoutOrder=1,Selectable=true,Size=UDim2.fromOffset(16,16),__dynamicKeys={
BackgroundColor3=i.IndicatorBackground[1],BackgroundTransparency=i.
IndicatorBackground[2]},g'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,4)},
g'ImageLabel'{Name='Indicators',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Image='rbxassetid://86693411280110',Size=UDim2.fromScale(1,1),__dynamicKeys={
ImageColor3=b.Theme.Text.Primary[1],ImageTransparency=b.Theme.Text.Primary[2]}}}
,g'TextLabel'{Name='Label',AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,FontFace=Font.new'rbxassetid://12187365364',
RichText=true,TextSize=15,TextTransparency=0.15,TextTruncate=Enum.TextTruncate.
AtEnd,Visible=false,__dynamicKeys={TextColor3=b.Theme.Text.Primary[1],
TextTransparency=b.Theme.Text.Primary[2]}}}))j.PullDownIndicator=(j.Body:
FindFirstChild'PullDownIndicator')j.CurrentTab=(j.Body:FindFirstChild'Label')
local k,l=(f.new(b,j,{Name='PullDownMenu',Anchor=c.Anchor,AnchorMode=
'BelowButton',Gap=6,MaxHeight=239,AutoScroll=false,OnSelected=function(k,l)k.
Expanded=false k.Value=l end}))local m={Anchor=function(m)k:SetAnchor(m)end,
Options=function(m)k:ClearOptions()for n,o in ipairs(m)do k:AddOption(o,n)end
end,Expanded=function(m)k:SetExpanded(m)end,Label=function(m)if type(m)==
'string'then j.CurrentTab.Visible=true j.CurrentTab.Text=m end end,Value=
function(m)k:SetValue(m)if c.ValueChanged then c.Value=m task.spawn(c.
ValueChanged,l,m)end end}l=e.Wrap(c,m,j.Body)k:SetObject(l)l.Type=
'PullDownButton'l.Theme=b.Theme l.Structures=j l.Option=function(n,o)local p=#j.
Options+1 local q=k:AddOption(o,p)table.insert(l.Options,o)return q end l.Remove
=function(n,o)if o then k:RemoveOption(o)l.Options[o]=nil end end e.Apply(c,l)k:
SetValue(l.Value)return l end end function a.J()local c=a.cache.J if not c then
c={c=b()}a.cache.J=c end return c.c end end do local b=function()return function
(b,c)local d=a.d()local e,f,g=d.Create,b.__container or b.__instance or b,b.
Theme local h,i=g.Controls.MenuButton,{Options={}}i.Body=(e'Frame'{Name=
'ComboBox',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1
,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromOffset(180,
23),Parent=f,e'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,5)},e'UIStroke'
{Name='UIStroke',ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,
__dynamicKeys={Color=g.Controls.ViewBorder[1],Transparency=g.Controls.ViewBorder
[2]},__contextKeys={Color=function()if c.Focused or c.Expanded then return g.
Controls.SelectionStroke[1].Value end return g.Controls.ViewBorder[1].Value end,
Transparency=function()if c.Focused or c.Expanded then return g.Controls.
SelectionStroke[2].Value end return g.Controls.ViewBorder[2].Value end}},e
'TextBox'{Name='Field',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
ClearTextOnFocus=false,FontFace=Font.new'rbxassetid://12187365364',
PlaceholderText='',Position=UDim2.fromOffset(6,0),Size=UDim2.new(1,-28,1,0),Text
='',TextEditable=true,TextSize=15,TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Center,__dynamicKeys={PlaceholderColor3=g.Text.Tertiary[1],TextColor3=g.Text.
Primary[1],TextTransparency=g.Text.Tertiary[2]},__contextKeys={_general=function
()local j=i.Field if not j then return end if j.Text==''then j.PlaceholderColor3
=g.Text.Tertiary[1].Value j.TextTransparency=g.Text.Tertiary[2].Value else j.
TextColor3=g.Text.Primary[1].Value j.TextTransparency=g.Text.Primary[2].Value
end end}},e'TextButton'{Name='Indicator',AnchorPoint=Vector2.new(1,0.5),
AutoButtonColor=false,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.new(1,-3,0.5,0),Selectable=true,Size=UDim2.fromOffset(16,16),Text
='',ZIndex=2,__dynamicKeys={BackgroundColor3=h.IndicatorBackground[1],
BackgroundTransparency=h.IndicatorBackground[2]},e'UICorner'{Name='UICorner',
CornerRadius=UDim.new(0,4)},e'ImageLabel'{Name='Icon',BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Image='rbxassetid://86693411280110',Size=UDim2.fromScale(1,1)
,__dynamicKeys={ImageColor3=g.Text.Primary[1],ImageTransparency=g.Text.Primary[2
]}}}})i.Corner=(i.Body:FindFirstChild'UICorner')i.Stroke=(i.Body:FindFirstChild
'UIStroke')i.Field=(i.Body:FindFirstChild'Field')i.Indicator=(i.Body:
FindFirstChild'Indicator')i.Icon=i.Indicator and(i.Indicator:FindFirstChild
'Icon')return i end end function a.K()local c=a.cache.K if not c then c={c=b()}a
.cache.K=c end return c.c end end do local aa=function()a.b()return function(b,c
)local d,e,f,g=a.c(),a.H(),a.e(),a.K()local h,i,j,k=f.TweenService,f.
UserInputService,f.GuiService,30 c=c or{}if c.Placeholder==nil then c.
Placeholder='Select'end if c.Expanded==nil then c.Expanded=false end if c.
Editable==nil then c.Editable=true end if c.Filter==nil then c.Filter=true end
if c.Maximum==nil then c.Maximum=1 end if c.Options==nil then c.Options={}end
local l={Expanded=false,Focused=false}local m,n,o,p,q,r,s,t,u,v,w,x,y,z,A,B,C,D,
E,F,G,H,I,J=g(b,l),false,false,false,false,false,false,false,false,false,false,
false,false,{},function()return(c.Maximum or 1)>1 end,function()if typeof(c.
Value)=='string'then return c.Value end return''end,function(m)local n,o={},{}
local p=function(p)if typeof(p)=='number'and not o[p]then o[p]=true table.
insert(n,p)end end if typeof(m)=='table'then for q,r in ipairs(m)do p(r)end else
p(m)end return n end,function(m)local n={}for o,p in ipairs(m)do n[p]=true end
return n end,function(m,n)if typeof(m)~='table'then return nil end for o,p in
ipairs(m)do if p==n then return o end end return nil end local K=function(K)if
typeof(K)~='number'then return nil end local L=c.Options if typeof(L)=='table'
and typeof(L[K])=='string'then return L[K]end local M=m.Options[K]if typeof(M)~=
'Instance'then return nil end local N=M:FindFirstChild'Label'if N and N:IsA
'TextLabel'then return N.Text end return nil end local L,M=function(L)local M={}
for N,O in ipairs(L)do local P=K(O)if P then table.insert(M,P)end end if#M==0
then return''end local N=table.concat(M,', ')if#N>k then return string.sub(N,1,k
)..'...'end return N end,function(L)for M,N in pairs(m.Options)do if typeof(N)==
'Instance'then L(N)end end end local N,O,P=function()M(function(N)N.Visible=true
end)J:Resize()end,function(N)local O,P=string.lower(N or''),0 M(function(Q)local
R=(Q:FindFirstChild'Label')local S=(R and{(string.lower(R.Text))}or{''})[1]local
T=O==''or string.find(S,O,1,true)~=nil Q.Visible=T if T then P+=1 end end)J:
Resize()local Q=J:GetHighlightedIndex()local R=Q and m.Options[Q]if Q and(not R
or R.Visible==false)then J:SetHighlightedIndex(nil)end return P end,function()
local N=m.Field if N.Text==''then N.PlaceholderColor3=b.Theme.Text.Tertiary[1].
Value N.TextTransparency=b.Theme.Text.Tertiary[2].Value else N.TextColor3=b.
Theme.Text.Primary[1].Value N.TextTransparency=b.Theme.Text.Primary[2].Value end
end local Q,R,S,T=function(Q)local R=m.Field if R.Text~=Q then n=true if R:
IsFocused()then R.SelectionStart=-1 end R.Text=Q n=false end P()end,function()
local Q=l.Focused or l.Expanded local R=(Q and{(b.Theme.Controls.SelectionStroke
)}or{(b.Theme.Controls.ViewBorder)})[1]if H then H:Cancel()end H=h:Create(m.
Stroke,TweenInfo.new(Q and 0.13 or 0.2,Enum.EasingStyle.Sine,Enum.
EasingDirection.Out),{Color=R[1].Value,Transparency=R[2].Value,Thickness=Q and 3
or 1})H:Play()end,function()m.Field.TextEditable=c.Editable~=false m.Field.
ClearTextOnFocus=false end,function()local Q=m.Field task.defer(function()if Q:
IsFocused()and not y then Q.SelectionStart=1 Q.CursorPosition=#Q.Text+1 end end)
end local U,V=function(U)if y then return end Q(L(U or C(c.Value)))if m.Field:
IsFocused()then T()end end,function()local U=math.huge for V,W in pairs(m.
Options)do if typeof(V)=='number'and typeof(W)=='Instance'and W.Visible~=false
and V<U then U=V end end if U==math.huge then return nil end return U end local
aa,ab,W,X,Y,Z=function()local W=J:GetHighlightedIndex()local X=W and m.Options[W
]if X and X.Visible~=false then return end local Y=V()J:SetHighlightedIndex(Y,Y
~=nil)end,function(W)if typeof(W)~='Instance'then return false end local X,Y,Z,_
=i:GetMouseLocation(),j:GetGuiInset(),W.AbsolutePosition,W.AbsoluteSize local aa
=function(aa,ab)return aa>=Z.X and aa<=Z.X+_.X and ab>=Z.Y and ab<=Z.Y+_.Y end
return aa(X.X,X.Y)or aa(X.X,X.Y-Y.Y)end,function()if typeof(F)=='string'then
return F end if typeof(G)=='string'then return G end return B()end,function(aa)
local ab=C(c.Value)local W,X=table.find(ab,aa),c.Maximum or 1 if W then table.
remove(ab,W)elseif#ab<X then table.insert(ab,aa)else table.remove(ab,1)table.
insert(ab,aa)end I.Value=ab end,function()local aa=J:GetHighlightedIndex()if not
aa then return false end y=false if I.Selected~=aa then I.Selected=aa end return
true end,function()if I.Expanded then I.Expanded=false end end local _=function(
)local _=W()y=false if c.Value~=_ then I.Value=_ else Q(_)end end local ac,ad,ae
=function()q=true y=false if A()then U()else _()end Z()task.defer(function()q=
false if A()then T()end end)end,function(ac)if A()then if not ac and ab(m.Menu)
then if y and c.Editable~=false then m.Field:CaptureFocus()end R()return end if
ac and I.Expanded then local ad=J:GetHighlightedIndex()if ad then X(ad)end if c.
Editable~=false then m.Field:CaptureFocus()end if not y then T()end R()return
end y=false U()Z()R()return end if not ac and ab(m.Menu)then R()return end local
ad=(ac and I.Expanded and{(J:GetHighlightedIndex())}or{nil})[1]if ad then Y()end
Z()R()if not ad and I.Value~=m.Field.Text then y=false I.Value=m.Field.Text else
y=false end end,function(ac)if z[ac]then return false end z[ac]=true return true
end J=e.new(b,m,{Name='ComboBoxMenu',Anchor=c.Anchor,AnchorMode='BelowButton',
Gap=6,MaxHeight=239,AutoScroll=false,ShowsCheckmarks=true,ToggleOnBodyClick=
false,OnSelected=function(af,ag)if(af.Maximum or 1)>1 then X(ag)else y=false if
af.Selected~=ag then af.Selected=ag end af.Expanded=false end end})local af={
Anchor=function(af)J:SetAnchor(af)end,Placeholder=function(af)m.Field.
PlaceholderText=af or''end,Editable=function(af)c.Editable=af~=false S()end,
Maximum=function(af)c.Maximum=(typeof(af)=='number'and{af}or{1})[1]S()if A()then
local ag=C(c.Value)if typeof(c.Value)~='table'then task.defer(function()if A()
and typeof(I.Value)~='table'then I.Value=ag end end)end J:SetValue(ag)J:
SetSelectedMap(D(ag))U()else local ag=(typeof(c.Value)=='string'and{(c.Value)}or
{(K(C(c.Value)[1])or'')})[1]if typeof(c.Value)~='string'then task.defer(function
()if not A()and typeof(I.Value)~='string'then I.Value=ag end end)end Q(ag)end
end,Options=function(af)J:ClearOptions()if typeof(af)~='table'then return end
for ag,ah in ipairs(af)do J:AddOption(ah,ag)end if A()then local ag=C(c.Value)J:
SetValue(ag)J:SetSelectedMap(D(ag))U()else local ag=E(af,B())c.Selected=ag J:
SetValue(ag)J:SetSelectedMap(D(ag and{ag}or{}))end end,Expanded=function(af)
local ag,ah=af==true,l.Expanded==true if ag==ah then return end l.Expanded=ag if
ag then if not A()then F=B()elseif not s then y=false U()end if s and c.Filter~=
false and c.Editable~=false then O(m.Field.Text)else N()end end J:SetExpanded(ag
)if ag and A()and s then aa()elseif ag and(r or(y and not s))then J:
SetHighlightedIndex(nil)end if not ag then F=nil if A()then y=false U()end end
R()end,Value=function(af)if A()then local ag=C(af)c.Value=ag if typeof(af)~=
'table'then task.defer(function()if A()and typeof(I.Value)~='table'then I.Value=
ag end end)end J:SetValue(ag)J:SetSelectedMap(D(ag))U(ag)if c.ValueChanged then
task.spawn(c.ValueChanged,I,ag)end return end if typeof(af)~='string'then task.
defer(function()if not A()and typeof(I.Value)~='string'then I.Value=''end end)af
=''end y=false Q(af)if not o then local ag=E(c.Options,af)if c.Selected~=ag then
c.Selected=ag J:SetValue(ag)J:SetSelectedMap(D(ag and{ag}or{}))if c.
SelectionChanged then task.spawn(c.SelectionChanged,I,ag)end end end if c.
ValueChanged then task.spawn(c.ValueChanged,I,af)end end,Selected=function(af)if
A()then return end local ag=(typeof(af)=='number'and{af}or{nil})[1]J:SetValue(ag
)J:SetSelectedMap(D(ag and{ag}or{}))local ah=K(ag)if ah and c.Value~=ah then o=
true I.Value=ah o=false end if c.SelectionChanged then task.spawn(c.
SelectionChanged,I,ag)end end}I=d.Wrap(c,af,m.Body)J:SetObject(I)I.Type=
'ComboBox'I.Theme=b.Theme I.Structures=m I.Option=function(ag,ah)local ai=#m.
Options+1 local aj=J:AddOption(ah,ai)table.insert(I.Options,ah)if A()then J:
SetSelectedMap(D(C(I.Value)))else J:SetSelectedMap(D(typeof(I.Selected)==
'number'and{I.Selected}or{}))end return aj end I.Remove=function(ag,ah)if not ah
then return end J:RemoveOption(ah)I.Options[ah]=nil if A()then local ai=C(I.
Value)local aj=table.find(ai,ah)if aj then table.remove(ai,aj)I.Value=ai else J:
SetSelectedMap(D(ai))U()end else J:SetSelectedMap(D(typeof(I.Selected)=='number'
and{I.Selected}or{}))end end m.Indicator.MouseButton1Down:Connect(function()u=
true v=false w=m.Field:IsFocused()and c.Editable~=false end)m.Indicator.
MouseButton1Click:Connect(function()u=true v=true I.Expanded=not I.Expanded task
.defer(function()u=false v=false if w then w=false x=true m.Field:CaptureFocus()
task.defer(function()x=false if A()then T()end end)end end)end)m.Field.Focused:
Connect(function()l.Focused=true if not A()and c.Editable~=false then G=B()end
R()if c.Editable==false then p=true I.Expanded=not I.Expanded task.defer(
function()m.Field:ReleaseFocus()p=false end)return end if x then return end if
A()and not y then if not I.Expanded then I.Expanded=true end T()end end)m.Field.
FocusLost:Connect(function(ag)l.Focused=false if p or q or u then R()return end
t=true task.defer(function()t=false if q or p or u then R()return end ad(ag)end)
end)local ag,ah=i.InputBegan:Connect(function(ag)local ah,ai=m.Field:IsFocused()
,I.Expanded==true if not ah and not ai then return end local aj=ag.KeyCode local
ak=aj==Enum.KeyCode.Return or aj==Enum.KeyCode.KeypadEnter if aj==Enum.KeyCode.
Up or aj==Enum.KeyCode.Down then if not ai then s=y I.Expanded=true s=false end
J:MoveHighlight(aj==Enum.KeyCode.Down and 1 or-1)elseif aj==Enum.KeyCode.Escape
and(ai or(ah and(y or(not A()and m.Field.Text~=B()))))then ac()elseif aj==Enum.
KeyCode.Space and ai and A()and ah and not y and c.Editable~=false then if not
ae(aj)then return end local al=J:GetHighlightedIndex()if al then X(al)end elseif
aj==Enum.KeyCode.Space and ai and A()and not(ah and c.Editable~=false)then if
not ae(aj)then return end local al=J:GetHighlightedIndex()if al then X(al)end
elseif aj==Enum.KeyCode.Backspace and A()and ah and c.Editable~=false and(not y
or(ai and m.Field.Text==''))then if not ae(aj)then return end local al=C(c.Value
)if#al>0 then table.remove(al,#al)I.Value=al end elseif ak and ai and not ah and
not t then if not ae(aj)then return end if A()then local al=J:
GetHighlightedIndex()if al then X(al)end else Y()Z()end end end),i.InputEnded:
Connect(function(ag)z[ag.KeyCode]=nil if ag.UserInputType==Enum.UserInputType.
MouseButton1 and u and not v then task.defer(function()if not(u and not v)then
return end u=false if m.Field:IsFocused()then return end if A()and y then y=
false U()elseif not A()and m.Field.Text~=B()then _()end end)end end)m.Field:
GetPropertyChangedSignal'Text':Connect(function()P()if c.TextChanged then task.
spawn(c.TextChanged,I,m.Field.Text or'')end if n or not m.Field:IsFocused()then
return end if c.Editable==false then return end if A()and not y then local ai,aj
=L(C(c.Value)),m.Field.Text or''local ak=ai~=''and#aj>#ai and string.sub(aj,1,#
ai)==ai and string.match(string.sub(aj,#ai+1),'^%s+$')~=nil if aj==ai or aj==''
or string.match(aj,'^%s+$')~=nil or ak then U()return end end if c.Filter==false
then if A()then U()end return end y=true local ai,aj=I.Expanded==true,O(m.Field.
Text)if A()then if not ai then s=true I.Expanded=true s=false end aa()elseif aj
==0 then Z()elseif not ai then s=true r=true I.Expanded=true s=false r=false end
end)m.Body.Destroying:Connect(function()ag:Disconnect()ah:Disconnect()local ai=m
.MenuContainer if typeof(ai)=='Instance'then ai:Destroy()end end)if A()then c.
Selected=nil if typeof(c.Value)~='table'then c.Value={}end else local ai=c.
Selected c.Selected=nil if c.Value==nil then c.Value=''end if typeof(ai)==
'number'and typeof(c.Options)=='table'then local aj=c.Options[ai]if typeof(aj)==
'string'then c.Value=aj end end end d.Apply(c,I)P()return I end end function a.L
()local ab=a.cache.L if not ab then ab={c=aa()}a.cache.L=ab end return ab.c end
end do local aa=function()local aa,ab={},a.e()local ac,ad,ae,af,ag=ab.
TweenService,{},4,-12,0.05 function aa.AddNotification(ah,ai)if#ad>=ae then
local aj=table.remove(ad,1)if aj and aj.Object and aj.Object.Close then aj.
Object:Close()end end table.insert(ad,{Object=ah,Frame=ai})aa.UpdateStack()end
function aa.UpdateStack()local ah=#ad for ai=1,ah do local aj=ad[ai]local ak=aj.
Frame.__instance if not ak or not ak.Parent then continue end local al=ah-ai
local b,c=1-(al*ag),(al*af)ak.ZIndex=100-al local d,e=-162.5,0 local f,g=e+c,ak:
FindFirstChild'UIScale'if al>0 then if g then ac:Create(g,TweenInfo.new(0.4,Enum
.EasingStyle.Exponential,Enum.EasingDirection.Out),{Scale=b}):Play()end ac:
Create(ak,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),{Position=UDim2.new(1,d,1,f)}):Play()if aj.Object.UpdateState then aj.
Object:UpdateState(al)end else if g then ac:Create(g,TweenInfo.new(0.4,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{Scale=1}):Play()end ac:
Create(ak,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),{Position=UDim2.new(1,d,1,e)}):Play()if aj.Object.UpdateState then aj.
Object:UpdateState(al)end end end end function aa.RemoveNotification(ah)for ai,
aj in ipairs(ad)do if aj.Object==ah then table.remove(ad,ai)break end end aa.
UpdateStack()end return aa end function a.M()local ab=a.cache.M if not ab then
ab={c=aa()}a.cache.M=ab end return ab.c end end do local aa=function()a.b()
return function(aa,ab,ac,ad)local ae=a.d()local af,ag=ae.Create,aa.__instance:
FindFirstChild'Notifications'if not ag then ag=af'Frame'{Name='Notifications',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.fromScale(1,1),
ZIndex=200,Parent=aa.__instance,af'UIPadding'{Name='UIPadding',PaddingBottom=
UDim.new(0,15),PaddingRight=UDim.new(0,15)}}.__instance end local ah=(af'Frame'{
Name='Notification',AnchorPoint=Vector2.new(0.5,1),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,Position=UDim2.new(1,-162.5,1,0),Size=UDim2.fromOffset(325,0),
Parent=ag,af'Frame'{Name='Canvas',AnchorPoint=Vector2.new(0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundColor3=aa.Theme.Controls.Sidebar[1].Value,
BackgroundTransparency=0.1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Position=UDim2.fromScale(0,0),Size=UDim2.fromScale(1,0),__dynamicKeys={
BackgroundColor3=aa.Theme.Controls.Sidebar[1]},__contextKeys={
BackgroundTransparency=function()return ac.Age>=(ad-1)and 1 or 0.1 end},af
'UICorner'{Name='UICorner',CornerRadius=UDim.new(0,12)},af'UIShadow'{Name=
'Dropshadow',ZIndex=-1,__dynamicKeys={Color=aa.Theme.Controls.Notification.
Dropshadow.Color,Transparency=aa.Theme.Controls.Notification.Dropshadow.
Transparency,BlurRadius=aa.Theme.Controls.Notification.Dropshadow.BlurRadius,
Offset=aa.Theme.Controls.Notification.Dropshadow.Offset,Spread=aa.Theme.Controls
.Notification.Dropshadow.Spread}},af'UIShadow'{Name='DropshadowSoft',ZIndex=-2,
__dynamicKeys={Color=aa.Theme.Controls.Notification.DropshadowSoft.Color,
Transparency=aa.Theme.Controls.Notification.DropshadowSoft.Transparency,
BlurRadius=aa.Theme.Controls.Notification.DropshadowSoft.BlurRadius,Offset=aa.
Theme.Controls.Notification.DropshadowSoft.Offset,Spread=aa.Theme.Controls.
Notification.DropshadowSoft.Spread}},af'UIListLayout'{Name='UIListLayout',
Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=
Enum.VerticalAlignment.Center},af'Frame'{Name='Content',AutomaticSize=Enum.
AutomaticSize.Y,BackgroundColor3=Color3.fromRGB(255,0,68),BackgroundTransparency
=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,Size=UDim2
.fromScale(1,0),af'Frame'{Name='TitleContainer',AutomaticSize=Enum.AutomaticSize
.XY,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,af
'UIListLayout'{Name='UIListLayout',FillDirection=Enum.FillDirection.Horizontal,
Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=
Enum.VerticalAlignment.Center},af'ImageLabel'{Name='Icon',BackgroundTransparency
=1,LayoutOrder=1,Size=UDim2.fromOffset(18,18),Visible=false,__dynamicKeys={
ImageColor3=aa.Theme.Text.Primary[1]},__contextKeys={ImageTransparency=function(
)return ac.Age>=(ad-1)and 1 or aa.Theme.Text.Primary[2].Value end}},af
'TextLabel'{Name='Title',AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.
fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=2,FontFace=Font.new(
'rbxassetid://12187365364',Enum.FontWeight.Bold,Enum.FontStyle.Normal),
LineHeight=0,Size=UDim2.new(1,0,0,20),Text=ab.Title,TextColor3=aa.Theme.Text.
Primary[1].Value,TextSize=13,TextTransparency=aa.Theme.Text.Primary[2].Value,
TextWrapped=true,RichText=true,TextXAlignment=Enum.TextXAlignment.Left,
__dynamicKeys={TextColor3=aa.Theme.Text.Primary[1],TextTransparency=aa.Theme.
Text.Primary[2]},__contextKeys={TextTransparency=function()return ac.Age>=(ad-1)
and 1 or aa.Theme.Text.Primary[2].Value end}}},af'UIListLayout'{Name=
'UIListLayout',SortOrder=Enum.SortOrder.LayoutOrder},af'TextLabel'{Name=
'Subtitle',AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3.fromRGB(
255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),
BorderSizePixel=0,FontFace=Font.new'rbxassetid://12187365364',LayoutOrder=1,
Position=UDim2.fromScale(0,0.147),RichText=true,Size=UDim2.fromScale(1,0),Text=
ab.Subtitle,TextColor3=aa.Theme.Text.Secondary[1].Value,TextSize=13,
TextTransparency=aa.Theme.Text.Secondary[2].Value,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,Visible=ab.Subtitle~='',__dynamicKeys={
TextColor3=aa.Theme.Text.Secondary[1],TextTransparency=aa.Theme.Text.Secondary[2
]},__contextKeys={TextTransparency=function()return ac.Age>=(ad-1)and 1 or aa.
Theme.Text.Secondary[2].Value end}},af'UIPadding'{Name='UIPadding',PaddingBottom
=UDim.new(0,12),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)}},af
'Frame'{Name='Topbar',AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3
.fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0
),BorderSizePixel=0,Size=UDim2.fromScale(1,0),Visible=(ab.App~=nil)or(ab.AppIcon
~=nil),af'UIListLayout'{Name='UIListLayout',FillDirection=Enum.FillDirection.
Horizontal,Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center},af'TextLabel'{Name='App',
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
FontFace=Font.new('rbxassetid://12187365364',Enum.FontWeight.Medium,Enum.
FontStyle.Normal),LayoutOrder=1,LineHeight=0,Size=UDim2.fromOffset(0,14),Text=ab
.App or'',TextColor3=aa.Theme.Text.Primary[1].Value,TextSize=13,TextTransparency
=0.5,TextXAlignment=Enum.TextXAlignment.Left,RichText=true,Visible=ab.App~=nil,
__dynamicKeys={TextColor3=aa.Theme.Text.Primary[1]}},af'ImageLabel'{Name='Icon',
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Image=ab.AppIcon or'',
ImageColor3=aa.Theme.Text.Primary[1].Value,Size=UDim2.fromOffset(20,20),Visible=
ab.AppIcon~=nil,__dynamicKeys={ImageColor3=aa.Theme.Text.Primary[1]}},af
'UIPadding'{Name='UIPadding',PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,
12),PaddingTop=UDim.new(0,12)}}},af'Folder'{Name='LayoutIgnore',af'TextButton'{
Name='Exit',AnchorPoint=Vector2.new(0.5,0.5),AutoButtonColor=false,
BackgroundColor3=aa.Theme.Controls.View[1].Value,BackgroundTransparency=0.1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,FontFace=Font.new
'rbxassetid://12187365364',Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(
20,20),Text='',TextColor3=aa.Theme.Text.Primary[1].Value,TextSize=14,
TextTransparency=0.5,__dynamicKeys={BackgroundColor3=aa.Theme.Controls.View[1]},
af'UICorner'{Name='UICorner',CornerRadius=UDim.new(1,0)},af'ImageLabel'{Name=
'Icon',AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,255,
255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel
=0,Image='rbxassetid://72660323302468',ImageColor3=aa.Theme.Text.Primary[1].
Value,ImageTransparency=0.5,Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromOffset(20,20),__dynamicKeys={ImageColor3=aa.Theme.Text.Primary[1]}},af
'UIShadow'{Name='ExitShadow',ZIndex=-1,__dynamicKeys={Color=aa.Theme.Controls.
Notification.ExitShadow.Color,Transparency=aa.Theme.Controls.Notification.
ExitShadow.Transparency,BlurRadius=aa.Theme.Controls.Notification.ExitShadow.
BlurRadius,Offset=aa.Theme.Controls.Notification.ExitShadow.Offset,Spread=aa.
Theme.Controls.Notification.ExitShadow.Spread}},af'UIStroke'{Name='UIStroke',
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=aa.Theme.Text.Primary[1].Value
,Thickness=2,Transparency=0.96,__dynamicKeys={Color=aa.Theme.Text.Primary[1]}}}}
,af'UIScale'{Name='UIScale',Scale=0.85}})local ai,aj=ah.LayoutIgnore.Exit,ah.
Canvas local ak,al=aj.Content,aj.Topbar return ah,ai,aj,ak,al end end function a
.N()local ab=a.cache.N if not ab then ab={c=aa()}a.cache.N=ab end return ab.c
end end do local aa=function()a.b()return function(aa,ab)local ac,ad,ae,af=a.e()
,a.c(),a.M(),a.N()local ag=ac.TweenService ab=ab or{}ab.Title=ab.Title or
'Notification'ab.Subtitle=ab.Subtitle or''ab.Duration=ab.Duration or 6 if ab.App
then ab.App=string.upper(ab.App)end local ah,ai,aj=false,4,{Age=0}local ak,al,b,
c,d=af(aa,ab,aj,ai)local e={Title=function(e)c.TitleContainer.Title.Text=e end,
Subtitle=function(e)c.Subtitle.Text=e c.Subtitle.Visible=e~=''end,App=function(e
)local f=string.upper(e or'')d.App.Text=f d.App.Visible=e~=nil d.Visible=(e~=nil
)or(ab.AppIcon~=nil)if ab.App~=f then ab.App=f end end,AppIcon=function(e)d.Icon
.Image=e or''d.Icon.Visible=e~=nil d.Visible=(ab.App~=nil)or(e~=nil)end,Icon=
function(e)if e then c.TitleContainer.Icon.Image=e end c.TitleContainer.Icon.
Visible=e~=nil end}local f=ad.Wrap(ab,e,ak,{'App','Icon'})f.Type='Notification'f
.Theme=aa.Theme ad.Apply(ab,f)local g=function(g)if ah then return end ah=true
if not ak.Parent then return end if ab.Closed then task.spawn(ab.Closed,f,g)end
local h=ag:Create(f.__instance,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),{Position=f.__instance.Position+UDim2.fromOffset(350,0
)})f:UpdateState(ai,false)local i=f.__instance:FindFirstChild'UIScale'if i then
ag:Create(i,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),{Scale=0.85}):Play()end h:Play()h.Completed:Connect(function()if ak.Parent
then ae.RemoveNotification(f)ak:Destroy()end end)end al.MouseButton1Click:
Connect(function()g(true)end)function f:Close(h)g(h)end function f:UpdateState(h
,i)aj.Age=h local j,k,l=h>=(ai-1),h==0,self.Theme.Controls.Notification local m,
n,o,p=k and 0.1 or 1,k and 0.96 or 1,k and l.ExitShadow.Transparency.Value or 1,
k and 0.5 or 1 if j then m=1 n=1 o=1 p=1 end local q,r=j and 1 or 0.1,function(q
,r)if i then for s,t in pairs(r)do q[s]=t end else ag:Create(q,TweenInfo.new(0.4
,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),r):Play()end end r(b,{
BackgroundTransparency=q})for s,t in ipairs(b:GetDescendants())do if t:IsA
'TextLabel'then local u=1 if not j then if t.Name=='Title'then u=self.Theme.Text
.Primary[2].Value elseif t.Name=='Subtitle'then u=self.Theme.Text.Secondary[2].
Value elseif t.Name=='App'then u=0.5 end end r(t,{TextTransparency=u})elseif t:
IsA'ImageLabel'and t.Name~='Icon'then r(t,{ImageTransparency=j and 1 or 0})end
end if c:FindFirstChild'TitleContainer'and c.TitleContainer:FindFirstChild'Icon'
then r(c.TitleContainer.Icon,{ImageTransparency=j and 1 or 0})end if d:
FindFirstChild'Icon'then r(d.Icon,{ImageTransparency=j and 1 or 0})end r(al,{
BackgroundTransparency=m})r(al.Icon,{ImageTransparency=p})r(al.UIStroke,{
Transparency=n})local s=al:FindFirstChild'ExitShadow'if s then r(s,{Transparency
=o})end local t=b:FindFirstChild'Dropshadow'if t then r(t,{Transparency=j and 1
or l.Dropshadow.Transparency.Value})end local u=b:FindFirstChild'DropshadowSoft'
if u then r(u,{Transparency=j and 1 or l.DropshadowSoft.Transparency.Value})end
end ak.Position=UDim2.new(1,187.5,1,0)f:UpdateState(0,true)ae.AddNotification(f,
ak)if ak:FindFirstChild'UIScale'then ak.UIScale.Scale=0.85 ag:Create(ak.UIScale,
TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Scale=
1}):Play()end ag:Create(ak.__instance,TweenInfo.new(0.4,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),{Position=UDim2.new(1,-162.5,1,0)}):Play()
if ab.Duration>0 then task.delay(ab.Duration,function()g()end)end return f end
end function a.O()local ab=a.cache.O if not ab then ab={c=aa()}a.cache.O=ab end
return ab.c end end do local aa=function()return function(aa)local ab=a.d()local
ac,ad=ab.Create,aa.__container or aa.__instance or aa local ae=(ac'Frame'{Name=
'ImageSurface',BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,
Size=UDim2.fromOffset(26,26),Parent=ad,ac'Frame'{Name='Surface',AnchorPoint=
Vector2.new(0.5,0.5),BackgroundColor3=Color3.fromRGB(200,200,200),BorderColor3=
Color3.fromRGB(0,0,0),BorderSizePixel=0,Position=UDim2.fromScale(0.5,0.5),Size=
UDim2.fromOffset(24,24),ac'ImageLabel'{Name='Image',AnchorPoint=Vector2.new(0.5,
0.5),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
BorderColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,LayoutOrder=1,Position=
UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(20,20)},ac'UICorner'{Name=
'UICorner',CornerRadius=UDim.new(0,5)},ac'UIGradient'{Name='UIGradient',Rotation
=90,Enabled=true,__dynamicKeys={Color=aa.Theme.Controls.ImageSurface.Gradient}}}
})local af={Body=ae}af.Surface=(ae:FindFirstChild'Surface')af.Image=af.Surface
and(af.Surface:FindFirstChild'Image')af.Gradient=af.Surface and(af.Surface:
FindFirstChild'UIGradient')return af end end function a.P()local ab=a.cache.P if
not ab then ab={c=aa()}a.cache.P=ab end return ab.c end end do local aa=function
()a.b()return function(aa,ab)local ac,ad=a.c(),a.P()local ae=ad(aa)ab=ab or{}ab.
SurfaceColor=ab.SurfaceColor or Color3.fromRGB(200,200,200)ab.ImageColor=ab.
ImageColor or Color3.fromRGB(255,255,255)ab.Gradient=ab.Gradient~=false local af
,ag={Image=function(af)ae.Image.Image=af end,Gradient=function(af)ae.Gradient.
Enabled=af end,SurfaceColor=function(af)ae.Surface.BackgroundColor3=af end,
ImageColor=function(af)ae.Image.ImageColor3=af end}ag=ac.Wrap(ab,af,ae.Body)ag.
Type='ImageSurface'ag.Theme=aa.Theme ag.Structures=ae ac.Apply(ab,ag)return ag
end end function a.Q()local ab=a.cache.Q if not ab then ab={c=aa()}a.cache.Q=ab
end return ab.c end end do local aa=function()local aa,ab=a.c(),{Window=a.m(),
Section=a.n(),Tab=a.p(),PageSection=a.r(),Form=a.s(),Row=a.t(),HStack=a.u(),
VStack=a.v(),TitleStack=a.w(),Label=a.x(),Symbol=a.y(),Toggle=a.z(),TextField=a.
A(),KeybindField=a.B(),Slider=a.C(),Button=a.D(),Stepper=a.E(),RadioButtonGroup=
a.F(),PopUpButton=a.I(),PullDownButton=a.J(),ComboBox=a.L(),Page=a.o(),
Notification=a.O(),ImageSurface=a.Q()}local ac=function(ac,ad)return function(ae
,...)local af,ag=ad(ae,...)if typeof(af)=='Instance'or(typeof(af)=='table'and
getmetatable(af)and typeof(getmetatable(af))=='Instance')then ag=af af=aa.Wrap({
},{},af)end if typeof(af)=='table'then if af.Type==nil then af.Type=ac end if af
.Theme==nil and ae and ae.Theme then af.Theme=ae.Theme end end aa.Apply(ab,af)
local ah=ag or(typeof(af)=='table'and pcall(function()return af.__instance end)
and af.__instance)if ah~=nil then table.insert(__SH.COMPINDEXES,ah)return af,ah
end return af end end for ad,ae in pairs(ab)do ab[ad]=ac(ad,ae)end function ab.
register(ad,ae)ab[ad]=ac(ad,ae)end return ab end function a.R()local ab=a.cache.
R if not ab then ab={c=aa()}a.cache.R=ab end return ab.c end end do local aa=
function()local aa=a.d()local ab=aa.Value local ac,ad=function(ac,ad)local ae=(
typeof(ac)=='Color3'and ac)or(typeof(ac)=='string'and Color3.fromHex(ac))return{
ab(ae),ab(1-(ad/100))}end,function(ac,ad,ae,af,ag,ah)return{Color=ab((typeof(ag)
=='string'and{(Color3.fromHex(ag))}or{(Color3.new(0,0,0))})[1]),Transparency=ab(
ad),BlurRadius=ab(UDim.new(0,ac)),Offset=ab(UDim2.fromOffset(0,ae or 0)),Spread=
ab(UDim2.fromOffset(0,af or 0)),Inset=ab(ah==true)}end return{_id='Dark',Text={
Primary=ac('FFFFFF',85),Secondary=ac('FFFFFF',55),Tertiary=ac('FFFFFF',25),
Quaternary=ac('FFFFFF',10),Quinary=ac('FFFFFF',5),SelectionPrimary=ac('FFFFFF',
100),PrimaryAccent=ac('FFFFFF',38)},Accents={Red=ac('FF453A',100)},Controls={
Background=ac('1C1C1E',100),View=ac('1F1F21',100),ViewBorder=ac('FFFFFF',5),
WindowControlDisabled=ac('FFFFFF',20),WindowControlIcon=ac('000000',50),
WindowControlStroke=ac('FFFFFF',10),Exit=ac('FF5F57',100),Minimize=ac('FEBC2E',
100),Zoom=ac('28C840',100),SwitchAccent=ac('478CF6',100),Selection=ac('007AFF',
100),SelectionStroke=ac('007AFF',60),SelectionFocused=ac('0A82FF',100),
SelectionFocusedAccent=ac('FFFFFF',85),Sidebar=ac('202023',84),ScrollBar=ac(
'FFFFFF',35),Separator={Background=ac('000000',50),Shadow=ac('FFFFFF',0)},
Titlebar=ac('363636',100),TitlebarShadow={Background=ac('000000',0),Color=ab(
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(0,0,0)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))}),Transparency=ab(
NumberSequence.new{NumberSequenceKeypoint.new(0,0.5),NumberSequenceKeypoint.new(
1,1)})},Toggle={Knob=ac('FFFFFF',100),KnobEffects=ac('FFFFFF',100),SwitchOff=ac(
'7a7a7a',40),SwitchOn=ac('478cf6',100),DepthEffect=ab(ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(225,225,225)),ColorSequenceKeypoint.
new(0.68,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,Color3.
fromRGB(255,255,255))})},Slider={Track=ac('2C2C2E',100),TrackEffects=ac('000000'
,10),Thumb=ac('FFFFFF',100),ThumbStroke=ac('000000',20),ThumbEffects=ac('FFFFFF'
,80)},Button={Shadow=ad(3,0.7,1),Hover=ac('FFFFFF',12),Push=ac('000000',24),
FillPrimary=ab(ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(72,
148,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(10,110,255))}),
FillSecondary=ab(ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(60
,60,60)),ColorSequenceKeypoint.new(1,Color3.fromRGB(55,55,55))})},Stepper={
Background=ac('373737',100),Hover=ac('FFFFFF',14),Push=ac('000000',28),
Dropshadow=ad(2,0.7,1),Separator=ac('FFFFFF',10),Filler=ac('FFFFFF',4),
SegmentShadow=ab(ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(0,
0,0)),ColorSequenceKeypoint.new(1,Color3.fromRGB(0,0,0))})},RadioButtonGroup={
Background=ac('373737',100),Dot=ac('FFFFFF',100),Stroke=ac('FFFFFF',15),Overlay=
ac('FFFFFF',8),Hover=ac('FFFFFF',18),Push=ac('000000',32),Dropshadow=ad(3,0.76,0
,1,'007AFF'),OffShadow=ad(2,1,1),OffShadowInset=ad(2,1,0,0,nil,true)},Window={
Dropshadow=ad(100,0.6,36),DropshadowTight=ad(3,0.75)},Notification={Dropshadow=
ad(2,0.75),DropshadowSoft=ad(9,0.8),ExitShadow=ad(2,0.75,1)},MenuButton={
IndicatorBackground=ac('FFFFFF',10),MenuBackground=ac('2C2C2E',95),Dropshadow=
ad(16,0.8,4)},ImageSurface={Gradient=ab(ColorSequence.new{ColorSequenceKeypoint.
new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(
190,190,190))})}}}end function a.S()local ab=a.cache.S if not ab then ab={c=aa()
}a.cache.S=ab end return ab.c end end do local aa=function()local aa=a.d()local
ab=aa.Value local ac,ad=function(ac,ad)local ae=(typeof(ac)=='Color3'and ac)or(
typeof(ac)=='string'and Color3.fromHex(ac))return{ab(ae),ab(1-(ad/100))}end,
function(ac,ad,ae,af,ag,ah)return{Color=ab((typeof(ag)=='string'and{(Color3.
fromHex(ag))}or{(Color3.new(0,0,0))})[1]),Transparency=ab(ad),BlurRadius=ab(UDim
.new(0,ac)),Offset=ab(UDim2.fromOffset(0,ae or 0)),Spread=ab(UDim2.fromOffset(0,
af or 0)),Inset=ab(ah==true)}end return{_id='Light',Text={Primary=ac('000000',85
),Secondary=ac('000000',50),Tertiary=ac('000000',25),Quaternary=ac('000000',10),
Quinary=ac('000000',5),SelectionPrimary=ac('FFFFFF',100),PrimaryAccent=ac(
'4D4D4D',100)},Accents={Red=ac('FF3B30',100)},Controls={Background=ac('FFFFFF',
100),View=ac('FCFCFC',100),ViewBorder=ac('000000',5),WindowControlDisabled=ac(
'000000',20),WindowControlIcon=ac('000000',50),WindowControlStroke=ac('000000',
20),Exit=ac('FF5F57',100),Minimize=ac('FEBC2E',100),Zoom=ac('28C840',100),
SwitchAccent=ac('478CF6',100),Selection=ac('007AFF',100),SelectionStroke=ac(
'007AFF',50),SelectionFocused=ac('0A82FF',100),SelectionFocusedAccent=ac(
'FFFFFF',85),Sidebar=ac('EAEAEA',84),ScrollBar=ac('000000',40),Separator={
Background=ac('000000',18),Shadow=ac('000000',10)},Titlebar=ac('EEEEEE',100),
TitlebarShadow={Background=ac('EAEAEA',25),Color=ab(ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(0,0,0))}),Transparency=ab(NumberSequence.new{
NumberSequenceKeypoint.new(0,0.35),NumberSequenceKeypoint.new(1,0.35)})},Toggle=
{Knob=ac('FFFFFF',100),KnobEffects=ac('FFFFFF',100),SwitchOff=ac('000000',9),
SwitchOn=ac('478CF6',100),DepthEffect=ab(ColorSequence.new{ColorSequenceKeypoint
.new(0,Color3.fromRGB(225,225,225)),ColorSequenceKeypoint.new(0.68,Color3.
fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))})
},Slider={Track=ac('000000',5),TrackEffects=ac('000000',0),Thumb=ac('FFFFFF',100
),ThumbStroke=ac('000000',2),ThumbEffects=ac('FFFFFF',100)},Button={Shadow=ad(3,
0.7,1),Hover=ac('000000',8),Push=ac('000000',20),FillPrimary=ab(ColorSequence.
new{ColorSequenceKeypoint.new(0,Color3.fromRGB(43,145,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(0,122,255))}),FillSecondary=ab(
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))})},Stepper={Background=
ac('FFFFFF',100),Hover=ac('000000',12),Push=ac('000000',24),Dropshadow=ad(2,0.7,
1),Separator=ac('000000',22),Filler=ac('000000',5),SegmentShadow=ab(
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(0,0,0)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))})},RadioButtonGroup={
Background=ac('FFFFFF',100),Dot=ac('FFFFFF',100),Stroke=ac('000000',15),Overlay=
ac('FFFFFF',17),Hover=ac('000000',16),Push=ac('000000',32),Dropshadow=ad(3,0.76,
0,1,'007AFF'),OffShadow=ad(2,0.9,1),OffShadowInset=ad(2,0.9,0,0,nil,true)},
Window={Dropshadow=ad(100,0.6,36),DropshadowTight=ad(3,0.75)},Notification={
Dropshadow=ad(2,0.75),DropshadowSoft=ad(9,0.8),ExitShadow=ad(2,0.75,1)},
MenuButton={IndicatorBackground=ac('000000',5),MenuBackground=ac('F6F6F6',95),
Dropshadow=ad(16,0.8,4)},ImageSurface={Gradient=ab(ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(190,190,190))})}}}end function a.T()local ab=a.cache.T if
not ab then ab={c=aa()}a.cache.T=ab end return ab.c end end do local aa=function
()return{Dark=a.S(),Light=a.T()}end function a.U()local ab=a.cache.U if not ab
then ab={c=aa()}a.cache.U=ab end return ab.c end end do local aa=function()local
aa=function(aa,ab)return ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.
fromHex(aa)),ColorSequenceKeypoint.new(1,Color3.fromHex(ab))}end return{Blue={
_id='Blue',Dark={SwitchAccent=Color3.fromHex'#0A84FF',Selection=Color3.fromHex
'#007AFF',SelectionFocused=Color3.fromHex'#0A82FF',Toggle={SwitchOn=Color3.
fromHex'#0A84FF'},Button={FillPrimary=ColorSequence.new{ColorSequenceKeypoint.
new(0,Color3.fromRGB(72,148,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(10,
110,255))}},RadioButtonGroup={Dropshadow={Color=Color3.fromHex'#007AFF'}}},Light
={SwitchAccent=Color3.fromHex'#0A84FF',Selection=Color3.fromHex'#007AFF',
SelectionFocused=Color3.fromHex'#0A82FF',Toggle={SwitchOn=Color3.fromHex
'#0A84FF'},Button={FillPrimary=ColorSequence.new{ColorSequenceKeypoint.new(0,
Color3.fromRGB(43,145,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(0,122,255
))}},RadioButtonGroup={Dropshadow={Color=Color3.fromHex'#007AFF'}}}},Purple={_id
='Purple',Dark={SwitchAccent=Color3.fromHex'#BF5AF2',Selection=Color3.fromHex
'#9B35D4',SelectionFocused=Color3.fromHex'#AE4FE0',Toggle={SwitchOn=Color3.
fromHex'#BF5AF2'},Button={FillPrimary=aa('#AE4FE0','#7A18B8')},RadioButtonGroup=
{Dropshadow={Color=Color3.fromHex'#9B35D4'}}},Light={SwitchAccent=Color3.fromHex
'#AF52DE',Selection=Color3.fromHex'#8C2EC0',SelectionFocused=Color3.fromHex
'#9E42CA',Toggle={SwitchOn=Color3.fromHex'#AF52DE'},Button={FillPrimary=aa(
'#9E42CA','#7010A8')},RadioButtonGroup={Dropshadow={Color=Color3.fromHex
'#8C2EC0'}}}},Pink={_id='Pink',Dark={SwitchAccent=Color3.fromHex'#FF375F',
Selection=Color3.fromHex'#D4163E',SelectionFocused=Color3.fromHex'#E83058',
Toggle={SwitchOn=Color3.fromHex'#FF375F'},Button={FillPrimary=aa('#E83058',
'#C00030')},RadioButtonGroup={Dropshadow={Color=Color3.fromHex'#D4163E'}}},Light
={SwitchAccent=Color3.fromHex'#FF2D55',Selection=Color3.fromHex'#C8103A',
SelectionFocused=Color3.fromHex'#DC2A50',Toggle={SwitchOn=Color3.fromHex
'#FF2D55'},Button={FillPrimary=aa('#DC2A50','#B4002C')},RadioButtonGroup={
Dropshadow={Color=Color3.fromHex'#C8103A'}}}},Red={_id='Red',Dark={SwitchAccent=
Color3.fromHex'#FF453A',Selection=Color3.fromHex'#D4201A',SelectionFocused=
Color3.fromHex'#E83830',Toggle={SwitchOn=Color3.fromHex'#FF453A'},Button={
FillPrimary=aa('#E83830','#BC0E08')},RadioButtonGroup={Dropshadow={Color=Color3.
fromHex'#D4201A'}}},Light={SwitchAccent=Color3.fromHex'#FF3B30',Selection=Color3
.fromHex'#C81A10',SelectionFocused=Color3.fromHex'#DC2E24',Toggle={SwitchOn=
Color3.fromHex'#FF3B30'},Button={FillPrimary=aa('#DC2E24','#B00808')},
RadioButtonGroup={Dropshadow={Color=Color3.fromHex'#C81A10'}}}},Orange={_id=
'Orange',Dark={SwitchAccent=Color3.fromHex'#FF9F0A',Selection=Color3.fromHex
'#C86800',SelectionFocused=Color3.fromHex'#E07C00',Toggle={SwitchOn=Color3.
fromHex'#FF9F0A'},Button={FillPrimary=aa('#E07C00','#A85000')},RadioButtonGroup=
{Dropshadow={Color=Color3.fromHex'#C86800'}}},Light={SwitchAccent=Color3.fromHex
'#FF9500',Selection=Color3.fromHex'#BC6000',SelectionFocused=Color3.fromHex
'#D47000',Toggle={SwitchOn=Color3.fromHex'#FF9500'},Button={FillPrimary=aa(
'#D47000','#A04800')},RadioButtonGroup={Dropshadow={Color=Color3.fromHex
'#BC6000'}}}},Yellow={_id='Yellow',Dark={SwitchAccent=Color3.fromHex'#FFD60A',
Selection=Color3.fromHex'#A87800',SelectionFocused=Color3.fromHex'#C49000',
Toggle={SwitchOn=Color3.fromHex'#FFD60A'},Button={FillPrimary=aa('#C49000',
'#8C6000')},RadioButtonGroup={Dropshadow={Color=Color3.fromHex'#A87800'}}},Light
={SwitchAccent=Color3.fromHex'#FFCC00',Selection=Color3.fromHex'#9C7000',
SelectionFocused=Color3.fromHex'#B88400',Toggle={SwitchOn=Color3.fromHex
'#FFCC00'},Button={FillPrimary=aa('#B88400','#845800')},RadioButtonGroup={
Dropshadow={Color=Color3.fromHex'#9C7000'}}}},Green={_id='Green',Dark={
SwitchAccent=Color3.fromHex'#32D74B',Selection=Color3.fromHex'#1A9030',
SelectionFocused=Color3.fromHex'#24A83C',Toggle={SwitchOn=Color3.fromHex
'#32D74B'},Button={FillPrimary=aa('#24A83C','#0E7020')},RadioButtonGroup={
Dropshadow={Color=Color3.fromHex'#1A9030'}}},Light={SwitchAccent=Color3.fromHex
'#28CD41',Selection=Color3.fromHex'#148428',SelectionFocused=Color3.fromHex
'#1E9C34',Toggle={SwitchOn=Color3.fromHex'#28CD41'},Button={FillPrimary=aa(
'#1E9C34','#0C6818')},RadioButtonGroup={Dropshadow={Color=Color3.fromHex
'#148428'}}}},Graphite={_id='Graphite',Dark={SwitchAccent=Color3.fromHex
'#98989D',Selection=Color3.fromHex'#58585C',SelectionFocused=Color3.fromHex
'#6E6E72',Toggle={SwitchOn=Color3.fromHex'#98989D'},Button={FillPrimary=aa(
'#6E6E72','#404044')},RadioButtonGroup={Dropshadow={Color=Color3.fromHex
'#58585C'}}},Light={SwitchAccent=Color3.fromHex'#8E8E93',Selection=Color3.
fromHex'#4E4E52',SelectionFocused=Color3.fromHex'#626266',Toggle={SwitchOn=
Color3.fromHex'#8E8E93'},Button={FillPrimary=aa('#626266','#383838')},
RadioButtonGroup={Dropshadow={Color=Color3.fromHex'#4E4E52'}}}}}end function a.V
()local ab=a.cache.V if not ab then ab={c=aa()}a.cache.V=ab end return ab.c end
end end local aa,ab,ac,ad,ae,af,ag,ah,ai=a.a(),a.b(),a.d(),a.c(),a.e(),a.f(),a.
R(),a.U(),a.V()local aj,ak,al,b,c=ac.Create,ae.TweenService,{Themes=ah,Accents=
ai,Symbols=af,Creator=ac,Binder=ad,Components=ag},(TweenInfo.new(0.4,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out))local function d(e,f)local g={
}for h,i in pairs(e)do local j=typeof(i)if j=='table'then if i.Value~=nil and i.
Connect and typeof(i.Connect)=='function'then g[h]=ac.Value(i.Value)else g[h]=d(
i)end else g[h]=i end end if f and not e._id then e._id=f end return g end
local function e(f,g)for h,i in pairs(g)do local j=f[h]if not j and type(f)==
'table'and type(f.Controls)=='table'then j=f.Controls[h]end if not j then
continue end if type(j)=='table'and j.Connect then j.Value=i elseif type(j)==
'table'and j[1]and j[1].Connect and typeof(i)=='Color3'then j[1].Value=i elseif
type(j)=='table'and type(i)=='table'then e(j,i)end end end local f=function(f,g,
h)local function i(j,k)for l,m in pairs(k)do if type(m)=='table'and type(j[l])==
'table'and not m.Value then i(j[l],m)elseif j[l]and m and m.Value~=nil then j[l]
.Value=m.Value end end end i(f,g)if h and h[g._id]then e(f,h[g._id])end end al.
New=function(g)if not game:IsLoaded()then game.Loaded:Wait()end g=g or{}local h,
i=g.Theme or ah.Light,g.Accent or ai.Blue local j=h g.Theme=d(h)g.Accent=d(i)f(g
.Theme,h,i)local k=(aa.ProtectUI(aj'ScreenGui'{Name='Cascade',IgnoreGuiInset=
true,ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=
200,OnTopOfCoreBlur=true}))local l=(aj'ImageButton'{Name='WindowPill',
AnchorPoint=Vector2.new(0.5,0),AutoButtonColor=false,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,BorderColor3=Color3.fromRGB(0,0,0)
,BorderSizePixel=0,Image='rbxassetid://93520763686656',ImageTransparency=0.5,
Position=UDim2.new(0.5,0,0,10),Size=UDim2.fromOffset(180,5),Parent=k.__instance,
aj'UICorner'{Name='UICorner',CornerRadius=UDim.new(1,0)}})l.MouseEnter:Connect(
function()if c then c:Cancel()end c=ak:Create(l.__instance,b,{ImageTransparency=
0.15})if c then c:Play()end end)l.MouseLeave:Connect(function()if c then c:
Cancel()end c=ak:Create(l.__instance,b,{ImageTransparency=0.5})if c then c:Play(
)end end)local m=ad.Wrap(g,{WindowPill=function(m)l.Visible=m end,Theme=function
(m)if m~=g.Theme then j=m end f(g.Theme,j,g.Accent)end,Accent=function(m)g.
Accent=d(m,m._id)f(g.Theme,j,m)end},k,{'Theme','Accent'})m.Structures={WindowPill=l}setmetatable(g,{__index=
ag})ad.Apply(g,m)task.defer(ad.Apply,g,m)return m end al.Component=function(g)g=
g or{}local h,i=g.Theme or ah.Light,g.Accent or ai.Blue local j=h g.Theme=d(h)g.
Accent=d(i)f(g.Theme,h,i)local k=ad.Wrap(g,{Theme=function(k)if k~=g.Theme then j=k end f(g.Theme,j,g.
Accent)end,Accent=function(k)g.Accent=d(k,k._id)f(g.Theme,j,k)end},nil,{'Theme',
'Accent'})if g.Parent then k.__container=g.Parent end setmetatable(g,{__index=ag
})ad.Apply(g,k)task.defer(ad.Apply,g,k)return k end al.RegisterComponent=
function(g,h)ag.register(g,h)end return al
