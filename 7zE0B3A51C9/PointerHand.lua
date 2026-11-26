-- [[ game.StarterPlayer.StarterPlayerScripts.Client.PointerHand ]]
-- Decompiled with x2125.xyz
local AssetService = game:GetService("AssetService")
local v_1 = {}
local color = Color3.fromRGB(26, 24, 22)
local color_2 = Color3.fromRGB(252, 249, 242)
local state_table = {
	["floor"] = nil,
	["G"] = nil,
	["B"] = "A129BCDIMDBA89DPb2cekbcVIA86Odkihg3hijnUBA82EWmheg6hg2kYBA81Wlegh3g4h2geiXBA79Pkegh4gh2g3h2ekS\nA78Inh4ghlqtsnjhgh2geFA77Wighihir%+3(wkh3gjRA76Edhgh3t+-.4+thghghdFA75Nlfh2go&.,2.-,-(nghg2kJA75\nPjghg2w-3.2-4uh2g2hJA75Zhghgiz.-.2-.2-2yjghghPA75bhghgl$-3.2-2.2#kghgiYA75bhghgk$.-.4-2.$lghgiY\nA75bhghgk$.-.5-.$lghgiYA75bhg3k$.-.5-.$kghgiYA75bhg3k$.-.7$kghgiYA75bhg3l$.-.7$kghgiYA75bhg3l$.-\n.7$kghgiYA75bhg3l$.-.7$kghgiYA75bhg3l$.-.7$kghgiYA75bhg3k$.9$kghgiYA75bhg3k$.9$kghgiYA75bhg3k$.9\n$kghgiYA75bhg3k$.9$kghgiYA75bhg3k$.9$kghgiYA75bhg3k$.9$kghgiYA75bhg3k#.9$kghgiYAJQ2R2QOFA66bhg3k\n#.9$kghgheamkji3kdWIA64bhg3k#.7-.$kghghijgeg3fghimPBA62bhg3k#.7-.$kghg5h9lZBA61bhg3k#.7-.#kg6h2\ng2h5gekSA61bhg3k#.7-.#kg4h3gikjig2h3glLA60bhg3k#.7-.#kg4hgiqw#zxqih4iaBA3BCJLFA51bhg3k#.7-.#kg5i\nt*-.-.*tih3glGAIUb2mneZOHA48bhg3k#.7-.#kg4hq*.-2.-.)qh3gjZXlih2geh2jkUDA46bhg3k#.7-.#kg4iz-3.-2.\n-zjh2gh2ihg4hg4kYFA45bhg3k#.7-.#kg4m(.-2.3-.)mghghg3hghg2h2g2eieGA44bhg3k#.7-.#kg3hq).8*qh7g6h3g\nfiYBA43bhg3k#.7-.#kg4r*.8*ph4gh2gjor2mhgh2g2lLABA41bhg3k#.7-.#kghg2s+.8+qh5ghq!(,+&vkghg2hYA2FKL\nMLKEA34bhg3k#.7-.#kg4s+.8+rh5gp(.3-.,ykhghgkYVdmlk2mbWKA32bhg3k#.7-.#kg4s+.8+rgh3gl$.-2.-,.+sg3\nh2kjg7hkXKA30bhg3k#.7-.#kg4t+.8+qhgh3s,-,2.2-2.!jg2hig2h7g2imUA29bhg3k#.7-.#kg4u+.8+qhghgix,-4.\n-2.(nh7g3h5g2kVBA27bhg3k#.7-.#kg4u+.8+qhghgj#-.3-.2-.(ogh2g2h2g5h5elSA27bhg3k#.7-.#kg4u+.8+qg2hg\nj$.9)pgh3g2iotxuplhgh3geGA26bhg3k#.7-.#kg4u+.8+rgh2gj$.9*pg2h2git(-.-)!qih3gjUA26bhg3k#.7-.#kg4u\n+.8+qgh2gj$.9)oh5q*.2-.3)tih3geEA25bhg3k#.7-.#kg4u+.-.6+qg4j$.9)ph3gjy.-2.-.3)pg2hemKA25bhg3k#.7\n-.#kg3hu+.-.6+qg4j%.9*qg2hgl#.-2.4-.ug4kMA25bhg3k$.7-.#kg3hu+.-.6+qg4j%.9)ph3gm%.-.5-.xh3giNA25b\nhg3l$.7-.#kg3hu,.-.6+qg4j$.9)ph3gn&.-.5-.!kghgiVA25bhg3k$.7-.#kg3hu,.-.6+qg4k$.9)phg3o(.7-.$mghg\nhbBA10CEPRQMDA7bhg3k#.7-.!kghght,-2.6+qhghgj$.9)og4o).9&nghghbBA8GScdlklmdWIA5Xhg3k#.9!kghghv,.-\n.6+qhghgj$.9)og4o).9(nghghbCA6DRdjg3feg2ilWBABASighgl$.9!kgh2gv+-.7+qg2hgj$.9)og4o).9)og3hcDA5Ec\nkhfh4g5lYEA2bhg3k#.9%mgh3v,.8+qg2hgj$.-.7)og4p).9+qg4mIA4Bciehgh2g6heiZCAch3gl#.8-,tighl#-.8+qg\nh2gk$-.8)og4p).9,sg3emMA4Rkeig2hghihg4hejYAWih2gl$.7-3)xrsz+.-.7+rgh2gk%-.8)og2hgp).9-tg3flNA3Jn\ngh3gintxuoigh3gmMYig3k$.8-2.-*+-.10-wih3p*.9)og2hgp).9-vg3fkNA3Rig3hkw(+,2(vjg2h3achg3k#.26)skjq\n$-.-.7)ph3gp(.10whg2fjOA2Edhg3jv,.-.-2+vih3gkmhg3k#.27*%#(-.10+rhihgq*.10wig3jPA2Lmeghgo).-2.-,.\n)qg2hghihg3k#.31-4.7-vh3iw-.10xighgiPA2Mmehghs,.-.3-,.#jghg7k#.31-2.10&qjlt(-2.9zjghgiQA2Nlfhghu\n-.-.4-.)ph2g4hg2k$.42-,)%&*-.-.9!kghgiQA2Lleh3s,.6-3xhg8k$.43-.16!kghgiQA2Jlgh2gp*.6-2.%kg8k#.43\n-2.3-2.10!kg3iQA2Cch4l%.7-.*rg3hg4k#.44-.15#kghgiQA2Baighgix.9-zigh2g4k$.60#kghgiQA3Ojfhg2r,.7-.\n&ngh2g4l$.60#kghgiQA3Heghg2n)-2.5-2,thig5l$.60!kghgiQA4Zighgk!-2.6-.yih2g2hgl$.-.58!jghgiQA4Pig\nh3u,-.6-.&ng6l$.-.58zjghgiQA4Hkgh2gp+.7-.,tg6l$.-.58zjghgiPA4Fohghgl%.7-2.zjghghgl$.-.58zjg3iPA5\nXjgh2ix.8-.(nghghgl$.-.58yighgiPA5Kjgh2gr,.8-,ughghgk$.-.58xih2fjPA5Hmg2hgn&.10#kh3gl$.-.57-wh3f\nkOA5BYhghgjy-.9)qh3gn&.-2.56-ug2hflNA6Rkfhg2s,.-.7-xjg2ht+.-.57,sghgemLA6Glgh2gn(.8-.)vn2t%.2-\n.57+qghgenKA6Cah3gjz-.10,)*,-.60)pghghdEA7Pkeh2gs,.-.7-.5-.59(oghghbCA7Hkgh2gn(.9-2.-.62%mg3hbB\nA7Cbhghgjy-.-.72!kg3hZA9Qjfgh2r,.-.72yig3iOA9Ilg2h2m%.-.72vghg2jMA10Vhgh2iu,-.71,sgh2glLA10Kjgh2\ngo).-.70*pg2hgnHA10Gohgh2jy-.71%mg3hZBA11Vjgh2gr+.71zjh2giZA12Jlg2hgl$.70-vh3giSA13Yhgh3t,.2-.2-\n.63+qghg2lJA13Pkg2hgn&.-2.2-.63&nghg2eGA13Ddhg3hu-3.-3.62!kg3iWA15Pkehg2m%.-.-3.61,uhg3jTA15Ddh5\nu,.-4.61*pg4lJA16Qkeh2gm$.-4.61#lg4cFA16Dcg4ht+.-3.60-vh3eiSA16BAPjeghgj!-4.60(ogh2gjJA18Dbh5o(\n-3.60yigh2gcDA19Jjgh4v-3.57-.*rgh2eiRA21Xhgh2gl#-3.56-.#lghg2lJA21Inh4gp*-2.55-.,th3ghXA23Sjghg2\niu+.56-.$lgh2ekNA23Bchg4ky-.55-+sh2gh2aEA24Jmg5n%-2.53-!jh3ekLA26Ukeg2h2p(.54(pg2h3bCA27Wieh2ghr\n*.-.43-2.-.-.+uih3glJABA26Fnhgh2gis*.-2.41-2.-2.-zkh3fiYA30Jlgh5s+-2.44-2.%mgh3geIA31Lkg2h4r).-\n.41-3.)qgh3ekPABA29BAPleg4hp(.-3.37-3.+sh4eiYBA34Xlehg2hgn$,-3.35-2.2(rh2g2hgnGA35BXlghgh2glx*-3\n.-.32-3(rh5glKA37BWkgh4gjs$-.2-3.18-.12,#ohgh3ikLA40Nlhg3h2imv)-.-3.17-.9-2)wmg2h3gkNA42Keig2h4i\nnw(-2.22-2.2-2+!qig2h3glSA44DXjeh2ghg2iox(,-.23-*!skg3h2fglMBA45CVmgehgh2g2imry&+-2.15-2+%wqkhg\nh2g2ehnKA49Mekhfgh4g2jmqvz%)+,-8,*%zvrmhg2h4ghkXGA51ETmigh2g2h2g3ikmnpstuv2wvusqomkigh6geilUA52B\nA2GUljg4hg3hg6hi4hg7hgh2g2hlXHA58HUljhg5h2g12h6g2hgilbNBA61GTZljig12h8gehjkmWIBA65CJTamkjih2g2e\nf5efh3i2leYNGA3BA67BHJLWcbcmlkj4kldb2ZNLFA79C2DLO7LECB2A132\n",
	["Size"] = Vector2.new(98, 131),
	["Tip"] = Vector2.new(34.41, 12.93)
}
v_1.SIZE = state_table.Size
v_1.TIP = state_table.Tip
local capturedVar_u_2 = nil
local flag = false

local function unpackPixels() --[[ Line: 95 ]]
	--[[
	Upvalues:
		[1] = state_table
		[2] = color
		[3] = color_2
	--]]
	local value = state_table.Size.X * state_table.Size.Y
	local entry = {}

	for index = 1, 63 do
		if index < 32 then
			local B = color
		else
			local B = color:Lerp(color_2, (index - 32) / 31)
		end

		local amount = index >= 32 and 1 or index / 31
		local entryTable = {}
		local flag_2 = B.R * 255 + 0.5
		local value_2 = math.floor(flag_2)
		flag_2 = B.G * 255 + 0.5
		local v_4 = math.floor(flag_2)
		flag_2 = B.B * 255 + 0.5
		local B = math.floor(flag_2)
		flag_2 = amount * 255 + 0.5
		__set_list(entryTable, 1, {value_2, v_4, B, (math.floor(flag_2))})
		entry[index] = entryTable
	end

	local entryTable = {}

	for index_2 = 1, 64 do
		entryTable[string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+,-.", index_2)] = index_2 - 1
	end

	local v_4 = buffer.create(value * 4)
	local flag_2 = #state_table.Pixels
	local B = 1
	local amount = 0

	while true do
		if B > flag_2 then
			if amount == value then
				return v_4
			else
				return nil
			end
		end

		local flag_3 = entryTable[string.byte(value_2, B)]
		B = B + 1

		if flag_3 == nil then
			continue
		end

		while B <= flag_2 do
			local value_3 = string.byte(value_2, B) - 48

			if value_3 < 0 or value_3 > 9 then
				break
			end

			local value_4 = value_4 * 10 + value_3
			B = B + 1
		end

		local value_3 = math.max(0, 1)

		if value < amount + value_3 then
			return nil
		end

		local entryState = entry[flag_3]

		if entryState then
			for index_3 = amount, amount + value_3 - 1 do
				local value_5 = index_3 * 4
				buffer.writeu8(v_4, value_5, entryState[1])
				local v_5 = value_5 + 1
				buffer.writeu8(v_4, v_5, entryState[2])
				local v_6 = value_5 + 2
				buffer.writeu8(v_4, v_6, entryState[3])
				v_6 = value_5 + 3
				buffer.writeu8(v_4, v_6, entryState[4])
			end
		end

		amount = amount + value_3
	end
end

local function content() --[[ Line: 149 ]]
	--[[
	Upvalues:
		[1] = flag
		[2] = capturedVar_u_2
		[3] = unpackPixels
		[4] = AssetService
		[5] = state_table
	--]]
	if flag then
		return capturedVar_u_2
	else
		flag = true
		local flag_4 = unpackPixels()

		if flag_4 == nil then
			warn("PointerHand: the packed picture doesn\'t fill its size")
			return nil
		else
			local function v_7() --[[ Line: 159 ]]
				--[[
				Upvalues:
					[1] = AssetService
					[2] = state_table
				--]]
				return AssetService:CreateEditableImage({
					nil,
					["Size"] = state_table.Size
				})
			end

			local flag_5, v_8 = pcall(v_7)

			if flag_5 and v_8 ~= nil then
				local WritePixelsBuffer = v_8.WritePixelsBuffer
				local zero = Vector2.zero
				local size = state_table.Size

				if pcall(WritePixelsBuffer, v_8, zero, size, flag_4) then
					capturedVar_u_2 = Content.fromObject(v_8)
					return capturedVar_u_2
				else
					v_8:Destroy()
					return nil
				end
			else
				return nil
			end
		end
	end
end
v_1.content = content

return v_1
