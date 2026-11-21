79271000: push esi
79271001: mov ecx, 0x16
79271006: mov esi, dword ptr [esp + 8]
7927100a: push edi
7927100b: mov edi, 0x79274170
79271010: rep movsd dword ptr es:[edi], dword ptr [esi]
79271012: mov eax, dword ptr [esp + 0x10]
79271016: mov ecx, dword ptr [eax + 0x10]
79271019: mov dword ptr [0x79274168], ecx
7927101f: mov edx, dword ptr [eax + 0x14]
79271022: mov dword ptr [0x79274160], 0
7927102c: mov dword ptr [0x79274164], edx
79271032: call 0x79271110
79271037: call dword ptr [0x792741bc]
7927103d: mov ecx, dword ptr [0x79276888]
79271043: mov edx, dword ptr [0x7927416c]
79271049: push ecx
7927104a: push 0x79276000
7927104f: push edx
79271050: push 0x79274170
79271055: call 0x79271210
7927105a: add esp, 0x10
7927105d: mov ecx, dword ptr [0x79277d8c]
79271063: mov edx, dword ptr [0x7927416c]
79271069: push 0x79277d90
7927106e: push ecx
7927106f: push 0x79276890
79271074: push edx
79271075: push 0x79274170
7927107a: call 0x79271640
7927107f: add esp, 0x14
79271082: mov eax, 1
79271087: pop edi
79271088: pop esi
79271089: ret 8
7927108c: int3 
7927108d: int3 
7927108e: int3 
7927108f: int3 
79271090: ret 
79271091: int3 
79271092: int3 
79271093: int3 
79271094: int3 
79271095: int3 
79271096: int3 
79271097: int3 
79271098: int3 
79271099: int3 
7927109a: int3 
7927109b: int3 
7927109c: int3 
7927109d: int3 
7927109e: int3 
7927109f: int3 
792710a0: mov eax, dword ptr [0x79277d8c]
792710a5: push eax
792710a6: push 0x79276890
792710ab: call 0x79271700
792710b0: add esp, 8
792710b3: mov eax, 1
792710b8: ret 4
792710bb: int3 
792710bc: int3 
792710bd: int3 
792710be: int3 
792710bf: int3 
792710c0: cmp dword ptr [esp + 8], 1
792710c5: jne 0x792710d0
792710c7: mov eax, dword ptr [esp + 4]
792710cb: mov dword ptr [0x7927416c], eax
792710d0: mov eax, 1
792710d5: ret 0xc
792710d8: int3 
792710d9: int3 
792710da: int3 
792710db: int3 
792710dc: int3 
792710dd: int3 
792710de: int3 
792710df: int3 
792710e0: push esi
792710e1: push edi
792710e2: mov edi, 0x7fff
792710e7: call 0x79272805
792710ec: mov ecx, dword ptr [esp + 0x10]
792710f0: mov esi, dword ptr [esp + 0xc]
792710f4: sub ecx, esi
792710f6: imul ecx, eax
792710f9: mov eax, ecx
792710fb: cdq 
792710fc: idiv edi
792710fe: add eax, esi
79271100: pop edi
79271101: pop esi
79271102: ret 
79271103: int3 
79271104: int3 
79271105: int3 
79271106: int3 
79271107: int3 
79271108: int3 
79271109: int3 
7927110a: int3 
7927110b: int3 
7927110c: int3 
7927110d: int3 
7927110e: int3 
7927110f: int3 
79271110: push 1
79271112: call 0x792727f8
79271117: add esp, 4
7927111a: ret 
7927111b: int3 
7927111c: int3 
7927111d: int3 
7927111e: int3 
7927111f: int3 
79271120: call dword ptr [0x7927b0e0]
79271126: push eax
79271127: call 0x792727f8
7927112c: add esp, 4
7927112f: ret 
79271130: push esi
79271131: push edi
79271132: mov esi, 0x7927932a
79271137: xor edi, edi
79271139: mov eax, dword ptr [esi]
7927113b: test eax, eax
7927113d: je 0x79271147
7927113f: push edi
79271140: push eax
79271141: call dword ptr [0x792741a8]
79271147: mov word ptr [esi - 2], di
7927114b: add esi, 6
7927114e: cmp esi, 0x79279456
79271154: mov dword ptr [esi - 6], edi
79271157: jb 0x79271139
79271159: mov dword ptr [0x79279454], 0
79271163: pop edi
79271164: pop esi
79271165: ret 
79271166: int3 
79271167: int3 
79271168: int3 
79271169: int3 
7927116a: int3 
7927116b: int3 
7927116c: int3 
7927116d: int3 
7927116e: int3 
7927116f: int3 
79271170: mov eax, dword ptr [esp + 8]
79271174: push esi
79271175: mov si, word ptr [esp + 8]
7927117a: push edi
7927117b: push eax
7927117c: mov ecx, dword ptr [0x7927416c]
79271182: push esi
79271183: push ecx
79271184: call dword ptr [0x792741b4]
7927118a: mov edi, eax
7927118c: test edi, edi
7927118e: jne 0x7927119a
79271190: mov dword ptr [0x79274160], 1
7927119a: mov eax, 0x79279328
7927119f: cmp word ptr [eax], si
792711a2: je 0x792711fc
792711a4: add eax, 6
792711a7: cmp eax, 0x79279454
792711ac: jb 0x7927119f
792711ae: mov ecx, dword ptr [0x79279454]
792711b4: lea eax, [ecx + ecx*2]
792711b7: mov eax, dword ptr [eax*2 + 0x7927932a]
792711be: test eax, eax
792711c0: je 0x792711d1
792711c2: push 0
792711c4: push eax
792711c5: call dword ptr [0x792741a8]
792711cb: mov ecx, dword ptr [0x79279454]
792711d1: lea eax, [ecx + ecx*2]
792711d4: inc ecx
792711d5: add eax, eax
792711d7: mov dword ptr [0x79279454], ecx
792711dd: cmp ecx, 0x32
792711e0: mov dword ptr [eax + 0x7927932a], edi
792711e6: mov word ptr [eax + 0x79279328], si
792711ed: jl 0x792711f9
792711ef: mov dword ptr [0x79279454], 0
792711f9: pop edi
792711fa: pop esi
792711fb: ret 
792711fc: push 0
792711fe: push edi
792711ff: call dword ptr [0x792741a8]
79271205: pop edi
79271206: pop esi
79271207: ret 
79271208: int3 
79271209: int3 
7927120a: int3 
7927120b: int3 
7927120c: int3 
7927120d: int3 
7927120e: int3 
7927120f: int3 
79271210: sub esp, 8
79271213: push ebx
79271214: push esi
79271215: push edi
79271216: xor ebx, ebx
79271218: mov edi, dword ptr [esp + 0x20]
7927121c: push ebp
7927121d: mov esi, dword ptr [esp + 0x28]
79271221: cmp esi, ebx
79271223: jle 0x7927128c
79271225: xor ebp, ebp
79271227: cmp dword ptr [0x79274160], ebp
7927122d: jne 0x7927128c
7927122f: mov eax, dword ptr [0x79274168]
79271234: cmp dword ptr [edi + 0x4c], eax
79271237: jl 0x79271243
79271239: mov eax, dword ptr [0x79274164]
7927123e: cmp dword ptr [edi + 0x50], eax
79271241: jge 0x79271284
79271243: cmp dword ptr [edi + 0x14], ebp
79271246: je 0x79271253
79271248: push edi
79271249: call 0x792712a0
7927124e: add esp, 4
79271251: jmp 0x79271284
79271253: mov eax, dword ptr [edi + 4]
79271256: mov dword ptr [esp + 0x10], eax
7927125a: lea eax, [esp + 0x10]
7927125e: mov ecx, dword ptr [edi + 8]
79271261: mov dword ptr [esp + 0x14], ecx
79271265: mov edx, dword ptr [edi + 0xc]
79271268: push edx
79271269: push eax
7927126a: call 0x792715a0
7927126f: mov dx, word ptr [edi + 2]
79271273: lea ecx, [esp + 0x18]
79271277: add esp, 8
7927127a: push ecx
7927127b: push edx
7927127c: call 0x79271170
79271281: add esp, 8
79271284: inc ebx
79271285: add edi, 0x54
79271288: cmp ebx, esi
7927128a: jl 0x79271227
7927128c: call 0x79271130
79271291: pop ebp
79271292: pop edi
79271293: pop esi
79271294: pop ebx
79271295: add esp, 8
79271298: ret 
79271299: int3 
7927129a: int3 
7927129b: int3 
7927129c: int3 
7927129d: int3 
7927129e: int3 
7927129f: int3 
792712a0: sub esp, 0x2c
792712a3: push ebx
792712a4: push esi
792712a5: mov esi, dword ptr [esp + 0x38]
792712a9: push edi
792712aa: push ebp
792712ab: cmp dword ptr [esi + 0x14], 0
792712af: je 0x79271591
792712b5: mov eax, dword ptr [esi + 4]
792712b8: mov ecx, dword ptr [esi + 8]
792712bb: mov edx, dword ptr [esi + 0xc]
792712be: mov dword ptr [esp + 0x34], eax
792712c2: lea eax, [esp + 0x34]
792712c6: push edx
792712c7: mov dword ptr [esp + 0x3c], ecx
792712cb: push eax
792712cc: call 0x792715a0
792712d1: add esp, 8
792712d4: mov ecx, dword ptr [esi + 0x3c]
792712d7: mov edx, dword ptr [esi + 0x40]
792712da: mov eax, dword ptr [esi + 0x38]
792712dd: mov dword ptr [esp + 0x2c], ecx
792712e1: push eax
792712e2: lea ecx, [esp + 0x30]
792712e6: mov dword ptr [esp + 0x34], edx
792712ea: push ecx
792712eb: call 0x792715a0
792712f0: add esp, 8
792712f3: mov ecx, dword ptr [esi + 4]
792712f6: mov edx, dword ptr [esi + 8]
792712f9: add dword ptr [esp + 0x2c], ecx
792712fd: mov eax, dword ptr [esp + 0x2c]
79271301: mov ecx, dword ptr [esi + 0x20]
79271304: sub eax, dword ptr [esp + 0x34]
79271308: mov ebp, dword ptr [esi + 0x24]
7927130b: add ecx, eax
7927130d: mov edi, dword ptr [esi + 0x28]
79271310: add dword ptr [esp + 0x30], edx
79271314: mov eax, dword ptr [esp + 0x30]
79271318: sub eax, dword ptr [esp + 0x38]
7927131c: add ebp, eax
7927131e: mov eax, dword ptr [esi + 0x2c]
79271321: test byte ptr [esi + 0x1c], 1
79271325: mov dword ptr [esp + 0x18], eax
79271329: je 0x7927136a
7927132b: mov ebx, dword ptr [esi + 0x30]
7927132e: test ebx, ebx
79271330: jle 0x7927133f
79271332: sub ecx, dword ptr [esi + 0x20]
79271335: mov eax, ecx
79271337: cdq 
79271338: idiv ebx
7927133a: lea ebx, [eax + 1]
7927133d: jmp 0x79271344
7927133f: mov ebx, 1
79271344: mov ecx, dword ptr [esi + 0x34]
79271347: test ecx, ecx
79271349: jle 0x7927135d
7927134b: sub ebp, dword ptr [esi + 0x24]
7927134e: mov eax, ebp
79271350: cdq 
79271351: idiv ecx
79271353: inc eax
79271354: mov dword ptr [esp + 0x14], eax
79271358: jmp 0x79271404
7927135d: mov dword ptr [esp + 0x14], 1
79271365: jmp 0x79271404
7927136a: test byte ptr [esi + 0x1c], 2
7927136e: je 0x79271400
79271374: mov ebx, dword ptr [esi + 0x30]
79271377: test ebx, ebx
79271379: jle 0x79271388
7927137b: mov eax, ecx
7927137d: sub eax, dword ptr [esi + 0x20]
79271380: cdq 
79271381: idiv ebx
79271383: lea ebx, [eax + 2]
79271386: jmp 0x7927138d
79271388: mov ebx, 1
7927138d: cmp dword ptr [esi + 0x34], 0
79271391: jle 0x792713a5
79271393: mov eax, ebp
79271395: sub eax, dword ptr [esi + 0x24]
79271398: cdq 
79271399: idiv dword ptr [esi + 0x34]
7927139c: add eax, 2
7927139f: mov dword ptr [esp + 0x14], eax
792713a3: jmp 0x792713ad
792713a5: mov dword ptr [esp + 0x14], 1
792713ad: cmp ebx, 1
792713b0: jle 0x792713c7
792713b2: mov eax, ecx
792713b4: lea edi, [ebx - 1]
792713b7: mov ecx, ebx
792713b9: imul ecx, dword ptr [esi + 0x20]
792713bd: sub eax, ecx
792713bf: cdq 
792713c0: idiv edi
792713c2: mov edi, dword ptr [esi + 0x20]
792713c5: add edi, eax
792713c7: cmp dword ptr [esp + 0x14], 1
792713cc: jle 0x792713e9
792713ce: mov eax, ebp
792713d0: mov ecx, dword ptr [esp + 0x14]
792713d4: imul ecx, dword ptr [esi + 0x24]
792713d8: sub eax, ecx
792713da: mov ecx, dword ptr [esp + 0x14]
792713de: cdq 
792713df: dec ecx
792713e0: idiv ecx
792713e2: add eax, dword ptr [esi + 0x24]
792713e5: mov dword ptr [esp + 0x18], eax
792713e9: cmp edi, dword ptr [esi + 0x28]
792713ec: jge 0x792713f1
792713ee: mov edi, dword ptr [esi + 0x28]
792713f1: mov eax, dword ptr [esi + 0x2c]
792713f4: cmp dword ptr [esp + 0x18], eax
792713f8: jge 0x79271404
792713fa: mov dword ptr [esp + 0x18], eax
792713fe: jmp 0x79271404
79271400: mov ebx, dword ptr [esp + 0x34]
79271404: cmp dword ptr [esi + 0x18], 0
79271408: je 0x7927140f
7927140a: mov ebx, 1
7927140f: mov eax, dword ptr [esp + 0x34]
79271413: mov ecx, dword ptr [esp + 0x38]
79271417: mov dword ptr [esp + 0x1c], eax
7927141b: mov dword ptr [esp + 0x20], ecx
7927141f: test byte ptr [esi + 0x1c], 4
79271423: je 0x7927151d
79271429: mov eax, dword ptr [esi + 0x44]
7927142c: xor ebx, ebx
7927142e: cdq 
7927142f: sub eax, edx
79271431: mov dword ptr [esp + 0x10], ebx
79271435: sar eax, 1
79271438: add dword ptr [esp + 0x2c], eax
7927143c: cmp dword ptr [esp + 0x14], ebx
79271440: jle 0x79271591
79271446: cmp dword ptr [0x79274160], ebx
7927144c: jne 0x79271591
79271452: mov ebp, dword ptr [esi + 0x44]
79271455: push ebp
79271456: push ebx
79271457: call 0x792710e0
7927145c: add esp, 8
7927145f: mov ecx, eax
79271461: mov eax, ebp
79271463: mov ebp, dword ptr [esi + 0x48]
79271466: cdq 
79271467: sub eax, edx
79271469: push ebp
7927146a: sar eax, 1
7927146d: push ebx
7927146e: sub ecx, eax
79271470: add dword ptr [esp + 0x24], ecx
79271474: mov eax, dword ptr [esp + 0x24]
79271478: mov edx, dword ptr [esp + 0x28]
7927147c: mov dword ptr [esp + 0x2c], eax
79271480: mov dword ptr [esp + 0x30], edx
79271484: call 0x792710e0
79271489: add esp, 8
7927148c: mov ecx, eax
7927148e: mov eax, ebp
79271490: cdq 
79271491: sub eax, edx
79271493: sar eax, 1
79271496: sub ecx, eax
79271498: lea eax, [esp + 0x24]
7927149c: add dword ptr [esp + 0x28], ecx
792714a0: push eax
792714a1: test byte ptr [esi + 0x10], 2
792714a5: je 0x792714b3
792714a7: mov cx, word ptr [esi + 2]
792714ab: push ecx
792714ac: call 0x79271170
792714b1: jmp 0x792714b9
792714b3: push esi
792714b4: call 0x792717c0
792714b9: add esp, 8
792714bc: cmp dword ptr [0x79274160], ebx
792714c2: jne 0x79271591
792714c8: add dword ptr [esp + 0x1c], edi
792714cc: cmp dword ptr [esi + 0x18], ebx
792714cf: je 0x792714d5
792714d1: xor eax, eax
792714d3: jmp 0x792714e6
792714d5: mov eax, dword ptr [esp + 0x2c]
792714d9: cmp dword ptr [esp + 0x1c], eax
792714dd: mov eax, 1
792714e2: jle 0x792714e6
792714e4: xor eax, eax
792714e6: test eax, eax
792714e8: jne 0x79271452
792714ee: cmp dword ptr [esi + 0x18], ebx
792714f1: jne 0x792714fb
792714f3: mov eax, dword ptr [esp + 0x34]
792714f7: mov dword ptr [esp + 0x1c], eax
792714fb: mov eax, dword ptr [esp + 0x18]
792714ff: mov ecx, dword ptr [esp + 0x14]
79271503: inc dword ptr [esp + 0x10]
79271507: add dword ptr [esp + 0x20], eax
7927150b: cmp ecx, dword ptr [esp + 0x10]
7927150f: jg 0x79271446
79271515: pop ebp
79271516: pop edi
79271517: pop esi
79271518: pop ebx
79271519: add esp, 0x2c
7927151c: ret 
7927151d: mov dword ptr [esp + 0x10], 0
79271525: cmp dword ptr [esp + 0x14], 0
7927152a: jle 0x79271591
7927152c: cmp dword ptr [0x79274160], 0
79271533: jne 0x79271591
79271535: xor ebp, ebp
79271537: test ebx, ebx
79271539: jle 0x7927156d
7927153b: cmp dword ptr [0x79274160], 0
79271542: jne 0x7927156d
79271544: test byte ptr [esi + 0x10], 2
79271548: lea eax, [esp + 0x1c]
7927154c: push eax
7927154d: je 0x7927155b
7927154f: mov cx, word ptr [esi + 2]
79271553: push ecx
79271554: call 0x79271170
79271559: jmp 0x79271561
7927155b: push esi
7927155c: call 0x792717c0
79271561: add dword ptr [esp + 0x24], edi
79271565: add esp, 8
79271568: inc ebp
79271569: cmp ebx, ebp
7927156b: jg 0x7927153b
7927156d: cmp dword ptr [esi + 0x18], 0
79271571: jne 0x7927157b
79271573: mov eax, dword ptr [esp + 0x34]
79271577: mov dword ptr [esp + 0x1c], eax
7927157b: mov eax, dword ptr [esp + 0x18]
7927157f: mov ecx, dword ptr [esp + 0x14]
79271583: inc dword ptr [esp + 0x10]
79271587: add dword ptr [esp + 0x20], eax
7927158b: cmp ecx, dword ptr [esp + 0x10]
7927158f: jg 0x7927152c
79271591: pop ebp
79271592: pop edi
79271593: pop esi
79271594: pop ebx
79271595: add esp, 0x2c
79271598: ret 
79271599: int3 
7927159a: int3 
7927159b: int3 
7927159c: int3 
7927159d: int3 
7927159e: int3 
7927159f: int3 
792715a0: push esi
792715a1: mov esi, dword ptr [esp + 0xc]
792715a5: lea eax, [esi - 2]
792715a8: cmp eax, 6
792715ab: ja 0x792715d6
792715ad: jmp dword ptr [eax*4 + 0x79271608]
792715b4: mov eax, dword ptr [0x79274168]
792715b9: mov ecx, dword ptr [esp + 8]
792715bd: sub eax, dword ptr [ecx]
792715bf: mov dword ptr [ecx], eax
792715c1: jmp 0x792715da
792715c3: mov eax, dword ptr [0x79274168]
792715c8: mov ecx, dword ptr [esp + 8]
792715cc: cdq 
792715cd: sub eax, edx
792715cf: sar eax, 1
792715d2: add dword ptr [ecx], eax
792715d4: jmp 0x792715da
792715d6: mov ecx, dword ptr [esp + 8]
792715da: sub esi, 3
792715dd: cmp esi, 6
792715e0: ja 0x79271604
792715e2: jmp dword ptr [esi*4 + 0x79271624]
792715e9: mov eax, dword ptr [0x79274164]
792715ee: pop esi
792715ef: sub eax, dword ptr [ecx + 4]
792715f2: mov dword ptr [ecx + 4], eax
792715f5: ret 
792715f6: mov eax, dword ptr [0x79274164]
792715fb: cdq 
792715fc: sub eax, edx
792715fe: sar eax, 1
79271601: add dword ptr [ecx + 4], eax
79271604: pop esi
79271605: ret 
79271606: mov edi, edi
79271608: mov ah, 0x15
7927160a: daa 
7927160b: jns 0x792715c1
7927160d: adc eax, 0x15d67927
79271612: daa 
79271613: jns 0x792715d8
79271615: adc eax, 0x15c37927
7927161a: daa 
7927161b: jns 0x792715d1
7927161d: adc eax, 0x15c37927
79271622: daa 
79271623: jns 0x7927160e
79271625: adc eax, 0x15e97927
7927162a: daa 
7927162b: jns 0x79271623
7927162d: adc eax, 0x16047927
79271632: daa 
79271633: jns 0x7927162b
79271635: adc eax, 0x15e97927
7927163a: daa 
7927163b: jns 0x79271633
7927163d: adc eax, 0xec837927
79271642: or byte ptr [ebx + 0x56], dl
79271645: push edi
79271646: push ebp
79271647: call 0x79271120
7927164c: mov eax, dword ptr [esp + 0x28]
79271650: mov edi, dword ptr [esp + 0x24]
79271654: mov ecx, dword ptr [esp + 0x2c]
79271658: xor ebx, ebx
7927165a: xor esi, esi
7927165c: mov dword ptr [0x79274008], eax
79271661: mov dword ptr [0x79274004], edi
79271667: mov dword ptr [0x79274000], ecx
7927166d: test eax, eax
7927166f: jle 0x792716eb
79271671: mov ebp, 1
79271676: cmp dword ptr [0x79274160], ebx
7927167c: jne 0x792716eb
7927167e: mov eax, dword ptr [0x79274168]
79271683: cmp dword ptr [edi + 0x4c], eax
79271686: jl 0x79271692
79271688: mov eax, dword ptr [0x79274164]
7927168d: cmp dword ptr [edi + 0x50], eax
79271690: jge 0x792716dc
79271692: cmp dword ptr [edi + 0x14], ebx
79271695: je 0x7927169f
79271697: push edi
79271698: call 0x792712a0
7927169d: jmp 0x792716d9
7927169f: cmp dword ptr [edi + 0x10], ebp
792716a2: jne 0x792716d3
792716a4: mov eax, dword ptr [edi + 4]
792716a7: mov dword ptr [esp + 0x10], eax
792716ab: lea eax, [esp + 0x10]
792716af: mov ecx, dword ptr [edi + 8]
792716b2: mov dword ptr [esp + 0x14], ecx
792716b6: mov edx, dword ptr [edi + 0xc]
792716b9: push edx
792716ba: push eax
792716bb: call 0x792715a0
792716c0: lea ecx, [esp + 0x18]
792716c4: add esp, 8
792716c7: push ecx
792716c8: push edi
792716c9: call 0x792717c0
792716ce: add esp, 8
792716d1: jmp 0x792716dc
792716d3: push edi
792716d4: call 0x79271f90
792716d9: add esp, 4
792716dc: inc esi
792716dd: add edi, 0x9e
792716e3: cmp dword ptr [0x79274008], esi
792716e9: jg 0x79271676
792716eb: pop ebp
792716ec: pop edi
792716ed: pop esi
792716ee: pop ebx
792716ef: add esp, 8
792716f2: ret 
792716f3: int3 
792716f4: int3 
792716f5: int3 
792716f6: int3 
792716f7: int3 
792716f8: int3 
792716f9: int3 
792716fa: int3 
792716fb: int3 
792716fc: int3 
792716fd: int3 
792716fe: int3 
792716ff: int3 
79271700: push ebx
79271701: push esi
79271702: push edi
79271703: xor esi, esi
79271705: push ebp
79271706: mov edi, dword ptr [0x79274004]
7927170c: cmp dword ptr [0x79274008], esi
79271712: jle 0x792717b0
79271718: xor ebx, ebx
7927171a: mov ebp, 1
7927171f: cmp dword ptr [edi + 0x66], 3
79271723: jne 0x79271762
79271725: cmp dword ptr [edi + 0x72], ebx
79271728: jle 0x79271745
7927172a: test dword ptr [edi + 0x76], ebp
7927172d: je 0x79271745
7927172f: push edi
79271730: call 0x792717f0
79271735: add esp, 4
79271738: test eax, eax
7927173a: je 0x79271745
7927173c: push edi
7927173d: call 0x792719e0
79271742: add esp, 4
79271745: cmp dword ptr [edi + 0x66], 3
79271749: jne 0x79271762
7927174b: push edi
7927174c: call 0x79272690
79271751: add esp, 4
79271754: test ax, ax
79271757: je 0x79271762
79271759: push edi
7927175a: call 0x79271c90
7927175f: add esp, 4
79271762: cmp dword ptr [edi + 0x6a], ebx
79271765: je 0x7927177d
79271767: push edi
79271768: call 0x792724f0
7927176d: add esp, 4
79271770: test eax, eax
79271772: je 0x7927177d
79271774: push edi
79271775: call 0x79271ba0
7927177a: add esp, 4
7927177d: cmp dword ptr [edi + 0x66], 3
79271781: jne 0x7927179d
79271783: mov eax, dword ptr [edi + 0x92]
79271789: push eax
7927178a: call dword ptr [0x79274194]
79271790: test eax, eax
79271792: je 0x7927179d
79271794: push edi
79271795: call 0x79271bd0
7927179a: add esp, 4
7927179d: inc esi
7927179e: add edi, 0x9e
792717a4: cmp esi, dword ptr [0x79274008]
792717aa: jl 0x7927171f
792717b0: pop ebp
792717b1: pop edi
792717b2: pop esi
792717b3: pop ebx
792717b4: ret 
792717b5: int3 
792717b6: int3 
792717b7: int3 
792717b8: int3 
792717b9: int3 
792717ba: int3 
792717bb: int3 
792717bc: int3 
792717bd: int3 
792717be: int3 
792717bf: int3 
792717c0: mov eax, dword ptr [esp + 8]
792717c4: mov ecx, dword ptr [esp + 4]
792717c8: mov dx, word ptr [ecx + 2]
792717cc: push eax
792717cd: push edx
792717ce: mov eax, dword ptr [0x7927416c]
792717d3: push eax
792717d4: call dword ptr [0x792741b8]
792717da: test eax, eax
792717dc: jne 0x792717e8
792717de: mov dword ptr [0x79274160], 1
792717e8: ret 
792717e9: int3 
792717ea: int3 
792717eb: int3 
792717ec: int3 
792717ed: int3 
792717ee: int3 
792717ef: int3 
792717f0: sub esp, 0x34
792717f3: mov word ptr [esp + 2], 0
792717fa: lea eax, [esp + 0x14]
792717fe: push ebx
792717ff: push esi
79271800: push edi
79271801: xor si, si
79271804: push ebp
79271805: mov edi, dword ptr [esp + 0x48]
79271809: mov word ptr [esp + 0x10], si
7927180e: push eax
7927180f: mov ecx, dword ptr [edi + 0x92]
79271815: push ecx
79271816: call dword ptr [0x79274178]
7927181c: lea eax, [esp + 0x10]
79271820: lea ecx, [esp + 0x12]
79271824: push eax
79271825: push ecx
79271826: push 1
79271828: push edi
79271829: call 0x79271950
7927182e: add esp, 0x10
79271831: mov ebx, eax
79271833: test ebx, ebx
79271835: je 0x792718d1
7927183b: inc word ptr [esp + 0x10]
79271840: mov ecx, dword ptr [0x79274000]
79271846: mov eax, dword ptr [ebx + 0x7a]
79271849: shl eax, 6
7927184c: mov bp, word ptr [eax + ecx + 0x34]
79271851: push ebp
79271852: call 0x792722a0
79271857: add esp, 4
7927185a: test eax, eax
7927185c: je 0x79271878
7927185e: cmp dword ptr [eax + 0x10], 0
79271862: lea ecx, [esp + 0x14]
79271866: push ecx
79271867: jne 0x7927188a
79271869: mov eax, dword ptr [eax + 0x92]
7927186f: push eax
79271870: call dword ptr [0x79274178]
79271876: jmp 0x79271893
79271878: push ebp
79271879: call 0x792722d0
7927187e: add esp, 4
79271881: test eax, eax
79271883: je 0x792718c2
79271885: lea ecx, [esp + 0x14]
79271889: push ecx
7927188a: push eax
7927188b: call 0x79271900
79271890: add esp, 8
79271893: lea eax, [esp + 0x14]
79271897: lea ecx, [esp + 0x24]
7927189b: lea edx, [esp + 0x34]
7927189f: push eax
792718a0: push ecx
792718a1: push edx
792718a2: call dword ptr [0x7927b114]
792718a8: test eax, eax
792718aa: je 0x792718b3
792718ac: inc si
792718ae: jmp 0x7927181c
792718b3: mov dword ptr [ebx + 0x8e], 0
792718bd: jmp 0x7927181c
792718c2: mov dword ptr [ebx + 0x8e], 0
792718cc: jmp 0x7927181c
792718d1: cmp word ptr [esp + 0x12], 0
792718d7: jne 0x792718dd
792718d9: and dword ptr [edi + 0x76], 0xfffffffe
792718dd: xor ax, ax
792718e0: pop ebp
792718e1: cmp ax, si
792718e4: pop edi
792718e5: mov eax, 1
792718ea: pop esi
792718eb: adc eax, -1
792718ee: pop ebx
792718ef: add esp, 0x34
792718f2: ret 
792718f3: int3 
792718f4: int3 
792718f5: int3 
792718f6: int3 
792718f7: int3 
792718f8: int3 
792718f9: int3 
792718fa: int3 
792718fb: int3 
792718fc: int3 
792718fd: int3 
792718fe: int3 
792718ff: int3 
79271900: sub esp, 8
79271903: push esi
79271904: mov esi, dword ptr [esp + 0x10]
79271908: mov eax, dword ptr [esi + 4]
7927190b: mov ecx, dword ptr [esi + 8]
7927190e: mov edx, dword ptr [esi + 0xc]
79271911: mov dword ptr [esp + 4], eax
79271915: lea eax, [esp + 4]
79271919: push edx
7927191a: mov dword ptr [esp + 0xc], ecx
7927191e: push eax
7927191f: call 0x792715a0
79271924: mov edx, dword ptr [esp + 0xc]
79271928: mov ecx, dword ptr [esp + 0x1c]
7927192c: mov eax, dword ptr [esp + 0x10]
79271930: add esp, 8
79271933: mov dword ptr [ecx], edx
79271935: mov dword ptr [ecx + 4], eax
79271938: mov eax, dword ptr [esi + 0x20]
7927193b: add eax, edx
7927193d: mov dword ptr [ecx + 8], eax
79271940: mov eax, dword ptr [esi + 0x24]
79271943: add eax, dword ptr [esp + 8]
79271947: pop esi
79271948: mov dword ptr [ecx + 0xc], eax
7927194b: add esp, 8
7927194e: ret 
7927194f: int3 
79271950: mov eax, dword ptr [esp + 4]
79271954: push ebx
79271955: mov dx, word ptr [eax]
79271958: push esi
79271959: push edi
7927195a: xor ebx, ebx
7927195c: mov edi, dword ptr [esp + 0x1c]
79271960: push ebp
79271961: mov bx, word ptr [edi]
79271964: lea eax, [ebx + ebx*4]
79271967: shl eax, 4
7927196a: sub eax, ebx
7927196c: add eax, eax
7927196e: add eax, dword ptr [0x79274004]
79271974: cmp dword ptr [0x79274008], ebx
7927197a: jle 0x792719b0
7927197c: mov ecx, dword ptr [esp + 0x18]
79271980: mov dword ptr [eax + 0x8e], 0
7927198a: test dword ptr [eax + 0x6e], ecx
7927198d: je 0x792719a2
7927198f: mov esi, dword ptr [eax + 0x7a]
79271992: mov ebp, dword ptr [0x79274000]
79271998: shl esi, 6
7927199b: cmp word ptr [esi + ebp + 0x32], dx
792719a0: je 0x792719bf
792719a2: inc ebx
792719a3: add eax, 0x9e
792719a8: cmp dword ptr [0x79274008], ebx
792719ae: jg 0x79271980
792719b0: mov eax, dword ptr [0x79274008]
792719b5: pop ebp
792719b6: mov word ptr [edi], ax
792719b9: xor eax, eax
792719bb: pop edi
792719bc: pop esi
792719bd: pop ebx
792719be: ret 
792719bf: mov ecx, dword ptr [esp + 0x1c]
792719c3: pop ebp
792719c4: inc word ptr [ecx]
792719c7: mov dword ptr [eax + 0x8e], 1
792719d1: mov word ptr [edi], bx
792719d4: pop edi
792719d5: pop esi
792719d6: pop ebx
792719d7: ret 
792719d8: int3 
792719d9: int3 
792719da: int3 
792719db: int3 
792719dc: int3 
792719dd: int3 
792719de: int3 
792719df: int3 
792719e0: push ebx
792719e1: push esi
792719e2: push edi
792719e3: xor ebx, ebx
792719e5: mov edi, dword ptr [0x79274004]
792719eb: cmp dword ptr [0x79274008], ebx
792719f1: jle 0x79271a2e
792719f3: mov esi, dword ptr [esp + 0x10]
792719f7: cmp dword ptr [edi + 0x8e], 0
792719fe: je 0x79271a1f
79271a00: mov dword ptr [edi + 0x8e], 0
79271a0a: push 1
79271a0c: push esi
79271a0d: push edi
79271a0e: call 0x79271b60
79271a13: add esp, 0xc
79271a16: push edi
79271a17: call 0x792720c0
79271a1c: add esp, 4
79271a1f: inc ebx
79271a20: add edi, 0x9e
79271a26: cmp ebx, dword ptr [0x79274008]
79271a2c: jl 0x792719f7
79271a2e: pop edi
79271a2f: pop esi
79271a30: pop ebx
79271a31: ret 
79271a32: int3 
79271a33: int3 
79271a34: int3 
79271a35: int3 
79271a36: int3 
79271a37: int3 
79271a38: int3 
79271a39: int3 
79271a3a: int3 
79271a3b: int3 
79271a3c: int3 
79271a3d: int3 
79271a3e: int3 
79271a3f: int3 
79271a40: sub esp, 4
79271a43: mov word ptr [esp + 2], 0
79271a4a: lea eax, [esp + 2]
79271a4e: push ebx
79271a4f: push esi
79271a50: push edi
79271a51: mov edi, dword ptr [esp + 0x18]
79271a55: push ebp
79271a56: mov esi, dword ptr [esp + 0x18]
79271a5a: push eax
79271a5b: push edi
79271a5c: push esi
79271a5d: call 0x79271ad0
79271a62: add esp, 0xc
79271a65: cmp word ptr [esp + 0x12], 0
79271a6b: jne 0x79271a7a
79271a6d: not edi
79271a6f: pop ebp
79271a70: and dword ptr [esi + 0x76], edi
79271a73: pop edi
79271a74: pop esi
79271a75: pop ebx
79271a76: add esp, 4
79271a79: ret 
79271a7a: mov ebx, dword ptr [0x79274004]
79271a80: xor ebp, ebp
79271a82: cmp dword ptr [0x79274008], ebp
79271a88: jle 0x79271ac0
79271a8a: cmp dword ptr [ebx + 0x8e], 0
79271a91: je 0x79271ab1
79271a93: mov dword ptr [ebx + 0x8e], 0
79271a9d: push edi
79271a9e: push esi
79271a9f: push ebx
79271aa0: call 0x79271b60
79271aa5: add esp, 0xc
79271aa8: push ebx
79271aa9: call 0x792720c0
79271aae: add esp, 4
79271ab1: inc ebp
79271ab2: add ebx, 0x9e
79271ab8: cmp dword ptr [0x79274008], ebp
79271abe: jg 0x79271a8a
79271ac0: pop ebp
79271ac1: pop edi
79271ac2: pop esi
79271ac3: pop ebx
79271ac4: add esp, 4
79271ac7: ret 
79271ac8: int3 
79271ac9: int3 
79271aca: int3 
79271acb: int3 
79271acc: int3 
79271acd: int3 
79271ace: int3 
79271acf: int3 
79271ad0: mov eax, dword ptr [esp + 4]
79271ad4: push ebx
79271ad5: push esi
79271ad6: mov ebx, dword ptr [0x79274004]
79271adc: mov si, word ptr [eax]
79271adf: push edi
79271ae0: push ebp
79271ae1: xor edx, edx
79271ae3: cmp dword ptr [0x79274008], edx
79271ae9: jle 0x79271b31
79271aeb: mov eax, dword ptr [esp + 0x18]
79271aef: mov ecx, dword ptr [esp + 0x1c]
79271af3: mov dword ptr [ebx + 0x8e], 0
79271afd: test dword ptr [ebx + 0x6e], eax
79271b00: je 0x79271b22
79271b02: mov edi, dword ptr [ebx + 0x7a]
79271b05: mov ebp, dword ptr [0x79274000]
79271b0b: shl edi, 6
79271b0e: cmp word ptr [edi + ebp + 0x32], si
79271b13: jne 0x79271b22
79271b15: mov dword ptr [ebx + 0x8e], 1
79271b1f: inc word ptr [ecx]
79271b22: inc edx
79271b23: add ebx, 0x9e
79271b29: cmp edx, dword ptr [0x79274008]
79271b2f: jl 0x79271af3
79271b31: pop ebp
79271b32: pop edi
79271b33: pop esi
79271b34: pop ebx
79271b35: ret 
79271b36: int3 
79271b37: int3 
79271b38: int3 
79271b39: int3 
79271b3a: int3 
79271b3b: int3 
79271b3c: int3 
79271b3d: int3 
79271b3e: int3 
79271b3f: int3 
79271b40: mov eax, dword ptr [esp + 8]
79271b44: mov ecx, dword ptr [esp + 0xc]
79271b48: mov edx, dword ptr [esp + 4]
79271b4c: inc dword ptr [eax + 0x72]
79271b4f: or dword ptr [eax + 0x76], ecx
79271b52: mov dword ptr [edx + 0x6e], ecx
79271b55: ret 
79271b56: int3 
79271b57: int3 
79271b58: int3 
79271b59: int3 
79271b5a: int3 
79271b5b: int3 
79271b5c: int3 
79271b5d: int3 
79271b5e: int3 
79271b5f: int3 
79271b60: mov eax, dword ptr [esp + 8]
79271b64: mov ecx, dword ptr [eax + 0x72]
79271b67: dec ecx
79271b68: mov dword ptr [eax + 0x72], ecx
79271b6b: test ecx, ecx
79271b6d: jg 0x79271b7d
79271b6f: mov dword ptr [eax + 0x72], 0
79271b76: mov dword ptr [eax + 0x76], 0
79271b7d: mov eax, dword ptr [esp + 4]
79271b81: push eax
79271b82: call 0x79271b90
79271b87: add esp, 4
79271b8a: ret 
79271b8b: int3 
79271b8c: int3 
79271b8d: int3 
79271b8e: int3 
79271b8f: int3 
79271b90: mov eax, dword ptr [esp + 4]
79271b94: mov dword ptr [eax + 0x6e], 0
79271b9b: ret 
79271b9c: int3 
79271b9d: int3 
79271b9e: int3 
79271b9f: int3 
79271ba0: mov eax, dword ptr [esp + 4]
79271ba4: mov ecx, dword ptr [eax + 0x66]
79271ba7: cmp ecx, 4
79271baa: je 0x79271bbb
79271bac: push eax
79271bad: cmp ecx, 5
79271bb0: je 0x79271bc5
79271bb2: call 0x792720c0
79271bb7: add esp, 4
79271bba: ret 
79271bbb: push eax
79271bbc: call 0x79271c10
79271bc1: add esp, 4
79271bc4: ret 
79271bc5: call 0x79271cf0
79271bca: add esp, 4
79271bcd: ret 
79271bce: int3 
79271bcf: int3 
79271bd0: push esi
79271bd1: mov esi, dword ptr [esp + 8]
79271bd5: test byte ptr [esi + 0x54], 0x40
79271bd9: je 0x79271c03
79271bdb: mov eax, dword ptr [esi + 0x7a]
79271bde: shl eax, 6
79271be1: add eax, dword ptr [0x79274000]
79271be7: add eax, 0x1a
79271bea: push eax
79271beb: push 8
79271bed: push esi
79271bee: call 0x79272440
79271bf3: add esp, 0xc
79271bf6: push 4
79271bf8: push esi
79271bf9: call 0x79271d50
79271bfe: add esp, 8
79271c01: pop esi
79271c02: ret 
79271c03: push esi
79271c04: call 0x79271c10
79271c09: add esp, 4
79271c0c: pop esi
79271c0d: ret 
79271c0e: int3 
79271c0f: int3 
79271c10: sub esp, 8
79271c13: push esi
79271c14: mov esi, dword ptr [esp + 0x10]
79271c18: mov ax, word ptr [esi + 0x54]
79271c1c: test ah, 1
79271c1f: je 0x79271c3a
79271c21: test ah, 0x10
79271c24: lea eax, [esp + 4]
79271c28: push eax
79271c29: je 0x79271c2f
79271c2b: push 1
79271c2d: jmp 0x79271c31
79271c2f: push 2
79271c31: push esi
79271c32: call 0x792725c0
79271c37: add esp, 0xc
79271c3a: test byte ptr [esi + 0x6a], 4
79271c3e: je 0x79271c46
79271c40: dec dword ptr [esi + 0x82]
79271c46: test byte ptr [esi + 0x54], 0x80
79271c4a: je 0x79271c5a
79271c4c: push esi
79271c4d: call 0x792720c0
79271c52: add esp, 4
79271c55: pop esi
79271c56: add esp, 8
79271c59: ret 
79271c5a: push 3
79271c5c: push esi
79271c5d: call 0x79271d50
79271c62: add esp, 8
79271c65: cmp dword ptr [esi + 0x6a], 0
79271c69: je 0x79271c81
79271c6b: push esi
79271c6c: call 0x792724f0
79271c71: add esp, 4
79271c74: test eax, eax
79271c76: je 0x79271c81
79271c78: push esi
79271c79: call 0x79271ba0
79271c7e: add esp, 4
79271c81: pop esi
79271c82: add esp, 8
79271c85: ret 
79271c86: int3 
79271c87: int3 
79271c88: int3 
79271c89: int3 
79271c8a: int3 
79271c8b: int3 
79271c8c: int3 
79271c8d: int3 
79271c8e: int3 
79271c8f: int3 
79271c90: push esi
79271c91: mov esi, dword ptr [esp + 8]
79271c95: cmp dword ptr [esi + 0x72], 0
79271c99: jle 0x79271cac
79271c9b: test byte ptr [esi + 0x76], 8
79271c9f: je 0x79271cac
79271ca1: push 8
79271ca3: push esi
79271ca4: call 0x79271a40
79271ca9: add esp, 8
79271cac: test byte ptr [esi + 0x55], 2
79271cb0: je 0x79271cda
79271cb2: mov eax, dword ptr [esi + 0x7a]
79271cb5: shl eax, 6
79271cb8: add eax, dword ptr [0x79274000]
79271cbe: add eax, 0x2a
79271cc1: push eax
79271cc2: push 0x10
79271cc4: push esi
79271cc5: call 0x79272440
79271cca: add esp, 0xc
79271ccd: push 5
79271ccf: push esi
79271cd0: call 0x79271d50
79271cd5: add esp, 8
79271cd8: pop esi
79271cd9: ret 
79271cda: push esi
79271cdb: call 0x79271cf0
79271ce0: add esp, 4
79271ce3: pop esi
79271ce4: ret 
79271ce5: int3 
79271ce6: int3 
79271ce7: int3 
79271ce8: int3 
79271ce9: int3 
79271cea: int3 
79271ceb: int3 
79271cec: int3 
79271ced: int3 
79271cee: int3 
79271cef: int3 
79271cf0: sub esp, 8
79271cf3: push esi
79271cf4: push 3
79271cf6: mov esi, dword ptr [esp + 0x14]
79271cfa: push esi
79271cfb: call 0x79271d50
79271d00: mov ax, word ptr [esi + 0x54]
79271d04: add esp, 8
79271d07: test ah, 0x20
79271d0a: je 0x79271d1e
79271d0c: test ah, 0x10
79271d0f: lea eax, [esp + 4]
79271d13: push eax
79271d14: je 0x79271d1a
79271d16: push 1
79271d18: jmp 0x79271d25
79271d1a: push 2
79271d1c: jmp 0x79271d25
79271d1e: lea eax, [esp + 4]
79271d22: push eax
79271d23: push 3
79271d25: push esi
79271d26: call 0x792725c0
79271d2b: add esp, 0xc
79271d2e: test byte ptr [esi + 0x55], 4
79271d32: je 0x79271d3d
79271d34: push esi
79271d35: call 0x792720c0
79271d3a: add esp, 4
79271d3d: pop esi
79271d3e: add esp, 8
79271d41: ret 
79271d42: int3 
79271d43: int3 
79271d44: int3 
79271d45: int3 
79271d46: int3 
79271d47: int3 
79271d48: int3 
79271d49: int3 
79271d4a: int3 
79271d4b: int3 
79271d4c: int3 
79271d4d: int3 
79271d4e: int3 
79271d4f: int3 
79271d50: push esi
79271d51: mov esi, dword ptr [esp + 8]
79271d55: mov eax, dword ptr [esi + 0x66]
79271d58: cmp eax, 6
79271d5b: ja 0x79271f2d
79271d61: jmp dword ptr [eax*4 + 0x79271f38]
79271d68: mov eax, dword ptr [esp + 0xc]
79271d6c: cmp eax, 5
79271d6f: ja 0x79271f2d
79271d75: jmp dword ptr [eax*4 + 0x79271f54]
79271d7c: push esi
79271d7d: call 0x79272300
79271d82: mov eax, dword ptr [esp + 0x10]
79271d86: add esp, 4
79271d89: mov dword ptr [esi + 0x66], eax
79271d8c: pop esi
79271d8d: ret 
79271d8e: cmp dword ptr [esi + 0x72], 0
79271d92: jle 0x79271da5
79271d94: test byte ptr [esi + 0x76], 2
79271d98: je 0x79271da5
79271d9a: push 2
79271d9c: push esi
79271d9d: call 0x79271a40
79271da2: add esp, 8
79271da5: push esi
79271da6: call 0x79272340
79271dab: add esp, 4
79271dae: push esi
79271daf: call 0x79272560
79271db4: mov eax, dword ptr [esp + 0x10]
79271db8: add esp, 4
79271dbb: mov dword ptr [esi + 0x66], eax
79271dbe: pop esi
79271dbf: ret 
79271dc0: mov eax, dword ptr [esp + 0xc]
79271dc4: cmp eax, 1
79271dc7: je 0x79271f34
79271dcd: cmp eax, 3
79271dd0: jne 0x79271f2d
79271dd6: cmp dword ptr [esi + 0x72], 0
79271dda: jle 0x79271ded
79271ddc: test byte ptr [esi + 0x76], 2
79271de0: je 0x79271ded
79271de2: push 2
79271de4: push esi
79271de5: call 0x79271a40
79271dea: add esp, 8
79271ded: push esi
79271dee: call 0x79272340
79271df3: add esp, 4
79271df6: push esi
79271df7: call 0x79272560
79271dfc: mov eax, dword ptr [esp + 0x10]
79271e00: add esp, 4
79271e03: mov dword ptr [esi + 0x66], eax
79271e06: pop esi
79271e07: ret 
79271e08: mov eax, dword ptr [esp + 0xc]
79271e0c: cmp eax, 2
79271e0f: je 0x79271f34
79271e15: cmp eax, 3
79271e18: jne 0x79271f2d
79271e1e: cmp dword ptr [esi + 0x72], 0
79271e22: jle 0x79271e35
79271e24: test byte ptr [esi + 0x76], 2
79271e28: je 0x79271e35
79271e2a: push 2
79271e2c: push esi
79271e2d: call 0x79271a40
79271e32: add esp, 8
79271e35: push esi
79271e36: call 0x79272340
79271e3b: add esp, 4
79271e3e: push esi
79271e3f: call 0x79272560
79271e44: mov eax, dword ptr [esp + 0x10]
79271e48: add esp, 4
79271e4b: mov dword ptr [esi + 0x66], eax
79271e4e: pop esi
79271e4f: ret 
79271e50: mov eax, dword ptr [esp + 0xc]
79271e54: dec eax
79271e55: cmp eax, 5
79271e58: ja 0x79271f2d
79271e5e: jmp dword ptr [eax*4 + 0x79271f6c]
79271e65: push esi
79271e66: call 0x792723a0
79271e6b: mov eax, dword ptr [esp + 0x10]
79271e6f: add esp, 4
79271e72: mov dword ptr [esi + 0x66], eax
79271e75: pop esi
79271e76: ret 
79271e77: push esi
79271e78: call 0x792723a0
79271e7d: mov eax, dword ptr [esp + 0x10]
79271e81: add esp, 4
79271e84: mov dword ptr [esi + 0x66], eax
79271e87: pop esi
79271e88: ret 
79271e89: push esi
79271e8a: call 0x792723a0
79271e8f: mov eax, dword ptr [esp + 0x10]
79271e93: add esp, 4
79271e96: mov dword ptr [esi + 0x66], eax
79271e99: pop esi
79271e9a: ret 
79271e9b: mov eax, dword ptr [esp + 0xc]
79271e9f: cmp eax, 3
79271ea2: je 0x79271eb6
79271ea4: cmp eax, 4
79271ea7: je 0x79271f34
79271ead: mov eax, dword ptr [esp + 0xc]
79271eb1: mov dword ptr [esi + 0x66], eax
79271eb4: pop esi
79271eb5: ret 
79271eb6: push esi
79271eb7: call 0x79272340
79271ebc: mov eax, dword ptr [esp + 0x10]
79271ec0: add esp, 4
79271ec3: mov dword ptr [esi + 0x66], eax
79271ec6: pop esi
79271ec7: ret 
79271ec8: mov eax, dword ptr [esp + 0xc]
79271ecc: cmp eax, 3
79271ecf: je 0x79271edf
79271ed1: cmp eax, 5
79271ed4: je 0x79271f34
79271ed6: mov eax, dword ptr [esp + 0xc]
79271eda: mov dword ptr [esi + 0x66], eax
79271edd: pop esi
79271ede: ret 
79271edf: push esi
79271ee0: call 0x79272340
79271ee5: mov eax, dword ptr [esp + 0x10]
79271ee9: add esp, 4
79271eec: mov dword ptr [esi + 0x66], eax
79271eef: pop esi
79271ef0: ret 
79271ef1: mov eax, dword ptr [esp + 0xc]
79271ef5: cmp eax, 3
79271ef8: je 0x79271f0d
79271efa: cmp eax, 5
79271efd: je 0x79271f2d
79271eff: cmp eax, 6
79271f02: je 0x79271f34
79271f04: mov eax, dword ptr [esp + 0xc]
79271f08: mov dword ptr [esi + 0x66], eax
79271f0b: pop esi
79271f0c: ret 
79271f0d: cmp dword ptr [esi + 0x72], 0
79271f11: jle 0x79271f24
79271f13: test byte ptr [esi + 0x76], 2
79271f17: je 0x79271f24
79271f19: push 2
79271f1b: push esi
79271f1c: call 0x79271a40
79271f21: add esp, 8
79271f24: push esi
79271f25: call 0x79272340
79271f2a: add esp, 4
79271f2d: mov eax, dword ptr [esp + 0xc]
79271f31: mov dword ptr [esi + 0x66], eax
79271f34: pop esi
79271f35: ret 
79271f36: mov edi, edi
79271f38: push 0xc079271d
79271f3d: sbb eax, 0x1e087927
79271f42: daa 
79271f43: jns 0x79271f95
79271f45: push ds
79271f46: daa 
79271f47: jns 0x79271ee4
79271f49: push ds
79271f4a: daa 
79271f4b: jns 0x79271f15
79271f4d: push ds
79271f4e: daa 
79271f4f: jns 0x79271f42
79271f51: push ds
79271f52: daa 
79271f53: jns 0x79271f89
79271f55: pop ds
79271f56: daa 
79271f57: jns 0x79271fd5
79271f59: sbb eax, 0x1d7c7927
79271f5e: daa 
79271f5f: jns 0x79271eef
79271f61: sbb eax, 0x1f2d7927
79271f66: daa 
79271f67: jns 0x79271f96
79271f69: pop ds
79271f6a: daa 
79271f6b: jns 0x79271fd2
79271f6d: push ds
79271f6e: daa 
79271f6f: jns 0x79271fd6
79271f71: push ds
79271f72: daa 
79271f73: jns 0x79271fa9
79271f75: pop ds
79271f76: daa 
79271f77: jns 0x79271ff0
79271f79: push ds
79271f7a: daa 
79271f7b: jns 0x79271ff4
79271f7d: push ds
79271f7e: daa 
79271f7f: jns 0x79271f0a
79271f81: push ds
79271f82: daa 
79271f83: jns 0x79271f51
79271f85: int3 
79271f86: int3 
79271f87: int3 
79271f88: int3 
79271f89: int3 
79271f8a: int3 
79271f8b: int3 
79271f8c: int3 
79271f8d: int3 
79271f8e: int3 
79271f8f: int3 
79271f90: sub esp, 8
79271f93: push esi
79271f94: mov esi, dword ptr [esp + 0x10]
79271f98: mov eax, dword ptr [esi + 0x62]
79271f9b: mov eax, dword ptr [eax*8 + 0x79279218]
79271fa2: mov dword ptr [esi + 0x7a], eax
79271fa5: test eax, eax
79271fa7: jle 0x7927207a
79271fad: mov ecx, dword ptr [esi + 0x66]
79271fb0: test ecx, ecx
79271fb2: je 0x79271fc7
79271fb4: cmp ecx, 6
79271fb7: je 0x79271ffe
79271fb9: push esi
79271fba: call 0x79272100
79271fbf: add esp, 4
79271fc2: pop esi
79271fc3: add esp, 8
79271fc6: ret 
79271fc7: test byte ptr [esi + 0x54], 4
79271fcb: je 0x79271ff0
79271fcd: shl eax, 6
79271fd0: add eax, dword ptr [0x79274000]
79271fd6: cmp dword ptr [eax + 6], 0
79271fda: jne 0x79271ff0
79271fdc: cmp dword ptr [eax + 0x36], 0
79271fe0: je 0x79271ff0
79271fe2: push esi
79271fe3: call 0x792720c0
79271fe8: add esp, 4
79271feb: pop esi
79271fec: add esp, 8
79271fef: ret 
79271ff0: push esi
79271ff1: call 0x79272100
79271ff6: add esp, 4
79271ff9: pop esi
79271ffa: add esp, 8
79271ffd: ret 
79271ffe: mov ax, word ptr [esi + 0x54]
79272002: test al, 2
79272004: je 0x7927201f
79272006: test ah, 0x10
79272009: lea eax, [esp + 4]
7927200d: push eax
7927200e: je 0x79272014
79272010: push 1
79272012: jmp 0x79272016
79272014: push 2
79272016: push esi
79272017: call 0x792725c0
7927201c: add esp, 0xc
7927201f: test byte ptr [esi + 0x55], 0x40
79272023: jne 0x7927204b
79272025: mov eax, dword ptr [esi + 0x7a]
79272028: shl eax, 6
7927202b: add eax, dword ptr [0x79274000]
79272031: cmp dword ptr [eax + 6], 0
79272035: jne 0x7927207a
79272037: cmp dword ptr [eax + 0x36], 0
7927203b: je 0x7927207a
7927203d: push esi
7927203e: call 0x79272100
79272043: add esp, 4
79272046: pop esi
79272047: add esp, 8
7927204a: ret 
7927204b: mov edx, dword ptr [esi + 0x7a]
7927204e: mov eax, dword ptr [0x79274000]
79272053: shl edx, 6
79272056: cmp dword ptr [eax + edx + 6], 0
7927205b: jne 0x79272071
7927205d: xor eax, eax
7927205f: add edx, 0x40
79272062: inc dword ptr [esi + 0x7a]
79272065: mov ecx, dword ptr [0x79274000]
7927206b: cmp dword ptr [ecx + edx + 6], eax
7927206f: je 0x7927205f
79272071: push esi
79272072: call 0x79272100
79272077: add esp, 4
7927207a: pop esi
7927207b: add esp, 8
7927207e: ret 
7927207f: int3 
79272080: push esi
79272081: mov esi, dword ptr [esp + 8]
79272085: cmp dword ptr [esi + 0x72], 0
79272089: jle 0x7927209c
7927208b: test byte ptr [esi + 0x76], 4
7927208f: je 0x7927209c
79272091: push 4
79272093: push esi
79272094: call 0x79271a40
79272099: add esp, 8
7927209c: push esi
7927209d: call 0x79271b90
792720a2: add esp, 4
792720a5: push esi
792720a6: call 0x792724d0
792720ab: add esp, 4
792720ae: push 6
792720b0: push esi
792720b1: call 0x79271d50
792720b6: add esp, 8
792720b9: pop esi
792720ba: ret 
792720bb: int3 
792720bc: int3 
792720bd: int3 
792720be: int3 
792720bf: int3 
792720c0: push esi
792720c1: mov esi, dword ptr [esp + 8]
792720c5: push esi
792720c6: mov eax, dword ptr [esi + 0x7a]
792720c9: inc eax
792720ca: mov ecx, dword ptr [esi + 0x62]
792720cd: mov dword ptr [esi + 0x7a], eax
792720d0: cmp dword ptr [ecx*8 + 0x7927921c], eax
792720d7: jl 0x792720e3
792720d9: call 0x79272100
792720de: add esp, 4
792720e1: pop esi
792720e2: ret 
792720e3: call 0x79272080
792720e8: add esp, 4
792720eb: push esi
792720ec: call 0x79271f90
792720f1: add esp, 4
792720f4: pop esi
792720f5: ret 
792720f6: int3 
792720f7: int3 
792720f8: int3 
792720f9: int3 
792720fa: int3 
792720fb: int3 
792720fc: int3 
792720fd: int3 
792720fe: int3 
792720ff: int3 
79272100: push esi
79272101: push edi
79272102: mov esi, dword ptr [esp + 0xc]
79272106: push esi
79272107: mov edi, dword ptr [esi + 0x7a]
7927210a: shl edi, 6
7927210d: add edi, dword ptr [0x79274000]
79272113: call 0x79271b90
79272118: add esp, 4
7927211b: push esi
7927211c: call 0x792724d0
79272121: add esp, 4
79272124: cmp dword ptr [edi + 6], 2
79272128: je 0x79272186
7927212a: mov eax, dword ptr [edi + 0x36]
7927212d: test eax, eax
7927212f: je 0x79272157
79272131: push eax
79272132: mov ax, word ptr [edi + 0x32]
79272136: push eax
79272137: call 0x792722a0
7927213c: add esp, 4
7927213f: push eax
79272140: push esi
79272141: call 0x79271b40
79272146: add esp, 0xc
79272149: push 1
7927214b: push esi
7927214c: call 0x79271d50
79272151: add esp, 8
79272154: pop edi
79272155: pop esi
79272156: ret 
79272157: test byte ptr [edi + 0x3a], 1
7927215b: je 0x7927217a
7927215d: add edi, 0x22
79272160: push edi
79272161: push 1
79272163: push esi
79272164: call 0x79272440
79272169: add esp, 0xc
7927216c: push 2
7927216e: push esi
7927216f: call 0x79271d50
79272174: add esp, 8
79272177: pop edi
79272178: pop esi
79272179: ret 
7927217a: push esi
7927217b: call 0x792720c0
79272180: add esp, 4
79272183: pop edi
79272184: pop esi
79272185: ret 
79272186: push esi
79272187: call 0x79272240
7927218c: add esp, 4
7927218f: push 3
79272191: push esi
79272192: call 0x79271d50
79272197: add esp, 8
7927219a: mov eax, dword ptr [edi + 0x3a]
7927219d: test al, 2
7927219f: je 0x792721af
792721a1: lea eax, [edi + 0x12]
792721a4: push eax
792721a5: push 2
792721a7: push esi
792721a8: call 0x79272440
792721ad: jmp 0x792721dd
792721af: test al, 4
792721b1: je 0x792721c1
792721b3: lea eax, [edi + 0xa]
792721b6: push eax
792721b7: push 4
792721b9: push esi
792721ba: call 0x79272440
792721bf: jmp 0x792721dd
792721c1: mov eax, dword ptr [edi + 0x36]
792721c4: test eax, eax
792721c6: je 0x792721e0
792721c8: push eax
792721c9: mov ax, word ptr [edi + 0x32]
792721cd: push eax
792721ce: call 0x792722a0
792721d3: add esp, 4
792721d6: push eax
792721d7: push esi
792721d8: call 0x79271b40
792721dd: add esp, 0xc
792721e0: test byte ptr [edi + 0x3e], 0x40
792721e4: je 0x792721ef
792721e6: or byte ptr [esi + 0x54], 0x40
792721ea: add esi, 0x54
792721ed: jmp 0x792721f8
792721ef: and word ptr [esi + 0x54], 0xffbf
792721f5: add esi, 0x54
792721f8: test byte ptr [edi + 0x3f], 2
792721fc: je 0x79272204
792721fe: or byte ptr [esi + 1], 2
79272202: jmp 0x79272209
79272204: and word ptr [esi], 0xfdff
79272209: test byte ptr [edi + 0x3f], 4
7927220d: je 0x79272215
7927220f: or byte ptr [esi + 1], 4
79272213: jmp 0x7927221a
79272215: and word ptr [esi], 0xfbff
7927221a: test byte ptr [edi + 0x3e], 0x80
7927221e: je 0x79272225
79272220: or byte ptr [esi], 0x80
79272223: jmp 0x7927222a
79272225: and word ptr [esi], 0xff7f
7927222a: test byte ptr [edi + 0x3f], 1
7927222e: je 0x79272237
79272230: or byte ptr [esi + 1], 1
79272234: pop edi
79272235: pop esi
79272236: ret 
79272237: and word ptr [esi], 0xfeff
7927223c: pop edi
7927223d: pop esi
7927223e: ret 
7927223f: int3 
79272240: sub esp, 8
79272243: push esi
79272244: mov esi, dword ptr [esp + 0x10]
79272248: push esi
79272249: call 0x79272340
7927224e: add esp, 4
79272251: mov eax, dword ptr [esi + 0x7a]
79272254: shl eax, 6
79272257: mov ecx, dword ptr [0x79274000]
7927225d: mov edx, dword ptr [eax + ecx + 2]
79272261: mov eax, dword ptr [esi + 0x92]
79272267: push edx
79272268: push eax
79272269: call dword ptr [0x7927419c]
7927226f: lea ecx, [esp + 4]
79272273: mov edx, dword ptr [esi + 0x92]
79272279: push ecx
7927227a: push edx
7927227b: call dword ptr [0x79274174]
79272281: lea ecx, [esp + 4]
79272285: mov edx, dword ptr [esi + 0x92]
7927228b: push ecx
7927228c: push 0
7927228e: push edx
7927228f: call dword ptr [0x792741a4]
79272295: pop esi
79272296: add esp, 8
79272299: ret 
7927229a: int3 
7927229b: int3 
7927229c: int3 
7927229d: int3 
7927229e: int3 
7927229f: int3 
792722a0: mov eax, dword ptr [0x79274004]
792722a5: xor edx, edx
792722a7: cmp dword ptr [0x79274008], edx
792722ad: jle 0x792722c7
792722af: mov cx, word ptr [esp + 4]
792722b4: cmp word ptr [eax], cx
792722b7: je 0x792722c9
792722b9: inc edx
792722ba: add eax, 0x9e
792722bf: cmp dword ptr [0x79274008], edx
792722c5: jg 0x792722b4
792722c7: xor eax, eax
792722c9: ret 
792722ca: int3 
792722cb: int3 
792722cc: int3 
792722cd: int3 
792722ce: int3 
792722cf: int3 
792722d0: mov eax, 0x79276000
792722d5: xor edx, edx
792722d7: cmp dword ptr [0x79276888], edx
792722dd: jle 0x792722f5
792722df: mov cx, word ptr [esp + 4]
792722e4: cmp word ptr [eax], cx
792722e7: je 0x792722f7
792722e9: inc edx
792722ea: add eax, 0x54
792722ed: cmp edx, dword ptr [0x79276888]
792722f3: jl 0x792722e4
792722f5: xor eax, eax
792722f7: ret 
792722f8: int3 
792722f9: int3 
792722fa: int3 
792722fb: int3 
792722fc: int3 
792722fd: int3 
792722fe: int3 
792722ff: int3 
79272300: push esi
79272301: mov esi, dword ptr [esp + 8]
79272305: mov ax, word ptr [esi + 0x54]
79272309: test al, 8
7927230b: jne 0x7927233a
7927230d: and ax, 0x10
79272311: push esi
79272312: cmp ax, 1
79272316: sbb eax, eax
79272318: neg eax
7927231a: mov dword ptr [esi + 0x86], eax
79272320: call 0x79272340
79272325: add esp, 4
79272328: push esi
79272329: call 0x792723a0
7927232e: add esp, 4
79272331: push esi
79272332: call 0x79272560
79272337: add esp, 4
7927233a: pop esi
7927233b: ret 
7927233c: int3 
7927233d: int3 
7927233e: int3 
7927233f: int3 
79272340: push esi
79272341: mov esi, dword ptr [esp + 8]
79272345: cmp dword ptr [esi + 0x92], 0
7927234c: jne 0x79272374
7927234e: mov ax, word ptr [esi + 2]
79272352: mov ecx, dword ptr [0x7927416c]
79272358: push eax
79272359: push ecx
7927235a: call dword ptr [0x79274188]
79272360: mov dword ptr [esi + 0x92], eax
79272366: test eax, eax
79272368: jne 0x79272374
7927236a: mov dword ptr [0x79274160], 1
79272374: cmp dword ptr [esi + 0x86], 0
7927237b: je 0x79272394
7927237d: mov eax, dword ptr [esi + 0x92]
79272383: push eax
79272384: call dword ptr [0x792741a0]
7927238a: mov dword ptr [esi + 0x86], 0
79272394: pop esi
79272395: ret 
79272396: int3 
79272397: int3 
79272398: int3 
79272399: int3 
7927239a: int3 
7927239b: int3 
7927239c: int3 
7927239d: int3 
7927239e: int3 
7927239f: int3 
792723a0: sub esp, 8
792723a3: push esi
792723a4: mov esi, dword ptr [esp + 0x10]
792723a8: mov ax, word ptr [esi + 0x54]
792723ac: test al, 8
792723ae: je 0x79272419
792723b0: push esi
792723b1: call 0x79272690
792723b6: add esp, 4
792723b9: test ax, ax
792723bc: jne 0x792723fb
792723be: lea eax, [esp + 4]
792723c2: mov ecx, dword ptr [esi + 0x92]
792723c8: push eax
792723c9: push ecx
792723ca: call dword ptr [0x79274174]
792723d0: mov ecx, dword ptr [esi + 0x24]
792723d3: mov edx, dword ptr [esi + 0x20]
792723d6: push ecx
792723d7: mov eax, dword ptr [esi + 0x5e]
792723da: lea ecx, [esp + 8]
792723de: push edx
792723df: push eax
792723e0: push ecx
792723e1: call 0x792727a0
792723e6: lea ecx, [esp + 0x14]
792723ea: add esp, 0x10
792723ed: mov edx, dword ptr [esi + 0x92]
792723f3: push ecx
792723f4: push edx
792723f5: call dword ptr [0x792741b0]
792723fb: push 1
792723fd: mov eax, dword ptr [esi + 0x92]
79272403: push eax
79272404: call dword ptr [0x792741ac]
7927240a: mov dword ptr [esi + 0x92], 0
79272414: pop esi
79272415: add esp, 8
79272418: ret 
79272419: test al, 0x10
7927241b: je 0x79272434
7927241d: mov eax, dword ptr [esi + 0x92]
79272423: push eax
79272424: call dword ptr [0x79274180]
7927242a: mov dword ptr [esi + 0x86], 1
79272434: pop esi
79272435: add esp, 8
79272438: ret 
79272439: int3 
7927243a: int3 
7927243b: int3 
7927243c: int3 
7927243d: int3 
7927243e: int3 
7927243f: int3 
79272440: push esi
79272441: push edi
79272442: mov esi, dword ptr [esp + 0x10]
79272446: cmp esi, 4
79272449: jne 0x7927246e
7927244b: mov ecx, dword ptr [esp + 0x14]
7927244f: mov eax, dword ptr [ecx + 4]
79272452: mov edx, dword ptr [ecx]
79272454: push eax
79272455: push edx
79272456: call 0x792710e0
7927245b: mov ecx, dword ptr [esp + 0x14]
7927245f: add esp, 8
79272462: pop edi
79272463: mov dword ptr [ecx + 0x82], eax
79272469: or dword ptr [ecx + 0x6a], esi
7927246c: pop esi
7927246d: ret 
7927246e: mov ecx, dword ptr [esp + 0x14]
79272472: cmp esi, 2
79272475: mov eax, dword ptr [ecx + 4]
79272478: mov edx, dword ptr [ecx]
7927247a: push eax
7927247b: push edx
7927247c: jne 0x792724a7
7927247e: call 0x792710e0
79272483: add esp, 8
79272486: lea edi, [eax + eax*4]
79272489: lea ecx, [eax + edi*2]
7927248c: lea edi, [ecx + ecx*4]
7927248f: call dword ptr [0x7927b0e0]
79272495: add edi, eax
79272497: mov ecx, dword ptr [esp + 0xc]
7927249b: mov dword ptr [ecx + 0x82], edi
792724a1: or dword ptr [ecx + 0x6a], esi
792724a4: pop edi
792724a5: pop esi
792724a6: ret 
792724a7: call 0x792710e0
792724ac: add esp, 8
792724af: lea edi, [eax + eax*4]
792724b2: lea ecx, [eax + edi*2]
792724b5: lea edi, [ecx + ecx*4]
792724b8: call dword ptr [0x7927b0e0]
792724be: add edi, eax
792724c0: mov ecx, dword ptr [esp + 0xc]
792724c4: mov dword ptr [ecx + 0x7e], edi
792724c7: or dword ptr [ecx + 0x6a], esi
792724ca: pop edi
792724cb: pop esi
792724cc: ret 
792724cd: int3 
792724ce: int3 
792724cf: int3 
792724d0: mov eax, dword ptr [esp + 4]
792724d4: xor ecx, ecx
792724d6: mov dword ptr [eax + 0x82], ecx
792724dc: mov dword ptr [eax + 0x7e], ecx
792724df: mov dword ptr [eax + 0x6a], ecx
792724e2: ret 
792724e3: int3 
792724e4: int3 
792724e5: int3 
792724e6: int3 
792724e7: int3 
792724e8: int3 
792724e9: int3 
792724ea: int3 
792724eb: int3 
792724ec: int3 
792724ed: int3 
792724ee: int3 
792724ef: int3 
792724f0: push esi
792724f1: mov esi, dword ptr [esp + 8]
792724f5: mov eax, dword ptr [esi + 0x6a]
792724f8: test eax, eax
792724fa: jne 0x79272500
792724fc: xor eax, eax
792724fe: pop esi
792724ff: ret 
79272500: test al, 0x19
79272502: je 0x7927251e
79272504: call dword ptr [0x7927b0e0]
7927250a: cmp eax, dword ptr [esi + 0x7e]
7927250d: jb 0x7927251a
7927250f: and dword ptr [esi + 0x6a], 0xffffffe6
79272513: mov eax, 1
79272518: pop esi
79272519: ret 
7927251a: xor eax, eax
7927251c: pop esi
7927251d: ret 
7927251e: test al, 4
79272520: je 0x79272538
79272522: cmp dword ptr [esi + 0x82], 0
79272529: ja 0x79272538
7927252b: and eax, 0xfffffffb
7927252e: mov dword ptr [esi + 0x6a], eax
79272531: mov eax, 1
79272536: pop esi
79272537: ret 
79272538: test al, 2
7927253a: je 0x79272555
7927253c: call dword ptr [0x7927b0e0]
79272542: cmp eax, dword ptr [esi + 0x82]
79272548: jb 0x79272555
7927254a: and dword ptr [esi + 0x6a], 0xfffffffd
7927254e: mov eax, 1
79272553: pop esi
79272554: ret 
79272555: xor eax, eax
79272557: pop esi
79272558: ret 
79272559: int3 
7927255a: int3 
7927255b: int3 
7927255c: int3 
7927255d: int3 
7927255e: int3 
7927255f: int3 
79272560: sub esp, 0x18
79272563: lea eax, [esp]
79272567: push esi
79272568: mov esi, dword ptr [esp + 0x20]
7927256c: push eax
7927256d: test byte ptr [esi + 0x55], 8
79272571: je 0x79272577
79272573: push 1
79272575: jmp 0x79272579
79272577: push 2
79272579: push esi
7927257a: call 0x792725c0
7927257f: lea eax, [esp + 0x18]
79272583: add esp, 0xc
79272586: mov ecx, dword ptr [esi + 0x92]
7927258c: push eax
7927258d: push ecx
7927258e: call dword ptr [0x79274178]
79272594: mov eax, dword ptr [esp + 0x14]
79272598: sub eax, dword ptr [esp + 0xc]
7927259c: mov dword ptr [esi + 0x96], eax
792725a2: mov eax, dword ptr [esp + 0x18]
792725a6: sub eax, dword ptr [esp + 0x10]
792725aa: mov dword ptr [esi + 0x9a], eax
792725b0: pop esi
792725b1: add esp, 0x18
792725b4: ret 
792725b5: int3 
792725b6: int3 
792725b7: int3 
792725b8: int3 
792725b9: int3 
792725ba: int3 
792725bb: int3 
792725bc: int3 
792725bd: int3 
792725be: int3 
792725bf: int3 
792725c0: mov eax, dword ptr [esp + 8]
792725c4: push esi
792725c5: push edi
792725c6: cmp eax, 1
792725c9: je 0x792725ee
792725cb: cmp eax, 2
792725ce: je 0x79272627
792725d0: cmp eax, 3
792725d3: je 0x7927264b
792725d5: mov edi, dword ptr [esp + 0x14]
792725d9: mov esi, dword ptr [esp + 0xc]
792725dd: push edi
792725de: mov eax, dword ptr [esi + 0x92]
792725e4: push eax
792725e5: call dword ptr [0x79274174]
792725eb: pop edi
792725ec: pop esi
792725ed: ret 
792725ee: mov esi, dword ptr [esp + 0xc]
792725f2: mov edi, dword ptr [esp + 0x14]
792725f6: mov edx, dword ptr [esi + 0x5a]
792725f9: lea eax, [esi + 0x56]
792725fc: mov ecx, dword ptr [eax]
792725fe: mov dword ptr [edi], ecx
79272600: mov dword ptr [edi + 4], edx
79272603: mov eax, dword ptr [esi + 0xc]
79272606: push eax
79272607: push edi
79272608: call 0x792715a0
7927260d: add esp, 8
79272610: mov eax, dword ptr [esi + 0x24]
79272613: mov ecx, dword ptr [esi + 0x20]
79272616: mov edx, dword ptr [esi + 0x5e]
79272619: push eax
7927261a: push ecx
7927261b: push edx
7927261c: push edi
7927261d: call 0x792727a0
79272622: add esp, 0x10
79272625: jmp 0x79272672
79272627: mov esi, dword ptr [esp + 0xc]
7927262b: mov edi, dword ptr [esp + 0x14]
7927262f: mov edx, dword ptr [esi + 0x5a]
79272632: lea eax, [esi + 0x56]
79272635: mov ecx, dword ptr [eax]
79272637: mov dword ptr [edi], ecx
79272639: mov dword ptr [edi + 4], edx
7927263c: mov eax, dword ptr [esi + 0xc]
7927263f: push eax
79272640: push edi
79272641: call 0x792715a0
79272646: add esp, 8
79272649: jmp 0x7927267c
7927264b: mov esi, dword ptr [esp + 0xc]
7927264f: push esi
79272650: call 0x79272690
79272655: add esp, 4
79272658: mov ecx, dword ptr [esi + 0x24]
7927265b: movzx eax, ax
7927265e: push ecx
7927265f: mov edx, dword ptr [esi + 0x20]
79272662: mov edi, dword ptr [esp + 0x18]
79272666: push edx
79272667: push eax
79272668: push edi
79272669: push esi
7927266a: call 0x79272730
7927266f: add esp, 0x14
79272672: mov dword ptr [esi + 0x8a], 1
7927267c: push edi
7927267d: mov eax, dword ptr [esi + 0x92]
79272683: push eax
79272684: call dword ptr [0x792741b0]
7927268a: pop edi
7927268b: pop esi
7927268c: ret 
7927268d: int3 
7927268e: int3 
7927268f: int3 
79272690: sub esp, 8
79272693: push esi
79272694: push edi
79272695: xor di, di
79272698: mov esi, dword ptr [esp + 0x14]
7927269c: mov eax, dword ptr [esi + 0x92]
792726a2: test eax, eax
792726a4: jne 0x792726b0
792726a6: mov ax, 0x63
792726aa: pop edi
792726ab: pop esi
792726ac: add esp, 8
792726af: ret 
792726b0: lea ecx, [esp + 8]
792726b4: push ecx
792726b5: push eax
792726b6: call dword ptr [0x79274174]
792726bc: mov eax, dword ptr [esp + 8]
792726c0: cmp dword ptr [0x79274168], eax
792726c6: jg 0x792726cc
792726c8: mov di, 7
792726cc: mov eax, dword ptr [esp + 0xc]
792726d0: cmp dword ptr [0x79274164], eax
792726d6: jg 0x792726dc
792726d8: mov di, 8
792726dc: mov eax, dword ptr [esi + 0x96]
792726e2: add eax, dword ptr [esp + 8]
792726e6: jns 0x792726ec
792726e8: mov di, 9
792726ec: mov eax, dword ptr [esi + 0x9a]
792726f2: add eax, dword ptr [esp + 0xc]
792726f6: jns 0x792726fc
792726f8: mov di, 6
792726fc: cmp dword ptr [esi + 0x8a], 0
79272703: je 0x79272720
79272705: test di, di
79272708: je 0x7927271d
7927270a: mov dword ptr [esi + 0x8a], 0
79272714: mov ax, di
79272717: pop edi
79272718: pop esi
79272719: add esp, 8
7927271c: ret 
7927271d: xor di, di
79272720: mov ax, di
79272723: pop edi
79272724: pop esi
79272725: add esp, 8
79272728: ret 
79272729: int3 
7927272a: int3 
7927272b: int3 
7927272c: int3 
7927272d: int3 
7927272e: int3 
7927272f: int3 
79272730: mov eax, dword ptr [esp + 4]
79272734: push esi
79272735: mov esi, dword ptr [esp + 0xc]
79272739: mov ecx, dword ptr [eax + 0x92]
7927273f: push esi
79272740: push ecx
79272741: call dword ptr [0x79274174]
79272747: mov eax, dword ptr [esp + 0x10]
7927274b: sub eax, 6
7927274e: cmp eax, 3
79272751: ja 0x79272780
79272753: jmp dword ptr [eax*4 + 0x79272784]
7927275a: mov eax, dword ptr [0x79274164]
7927275f: mov dword ptr [esi + 4], eax
79272762: pop esi
79272763: ret 
79272764: mov eax, dword ptr [esp + 0x14]
79272768: neg eax
7927276a: mov dword ptr [esi], eax
7927276c: pop esi
7927276d: ret 
7927276e: mov eax, dword ptr [esp + 0x18]
79272772: neg eax
79272774: mov dword ptr [esi + 4], eax
79272777: pop esi
79272778: ret 
79272779: mov eax, dword ptr [0x79274168]
7927277e: mov dword ptr [esi], eax
79272780: pop esi
79272781: ret 
79272782: mov edi, edi
79272784: pop edx
79272785: daa 
79272786: daa 
79272787: jns 0x792727ed
79272789: daa 
7927278a: daa 
7927278b: jns 0x792727fb
7927278d: daa 
7927278e: daa 
7927278f: jns 0x7927280a
79272791: daa 
79272792: daa 
79272793: jns 0x79272761
79272795: int3 
79272796: int3 
79272797: int3 
79272798: int3 
79272799: int3 
7927279a: int3 
7927279b: int3 
7927279c: int3 
7927279d: int3 
7927279e: int3 
7927279f: int3 
792727a0: mov eax, dword ptr [esp + 8]
792727a4: sub eax, 6
792727a7: cmp eax, 3
792727aa: ja 0x792727e6
792727ac: jmp dword ptr [eax*4 + 0x792727e8]
792727b3: mov eax, dword ptr [esp + 0x10]
792727b7: mov ecx, dword ptr [esp + 4]
792727bb: neg eax
792727bd: mov dword ptr [ecx + 4], eax
792727c0: ret 
792727c1: mov eax, dword ptr [0x79274168]
792727c6: mov ecx, dword ptr [esp + 4]
792727ca: mov dword ptr [ecx], eax
792727cc: ret 
792727cd: mov eax, dword ptr [0x79274164]
792727d2: mov ecx, dword ptr [esp + 4]
792727d6: mov dword ptr [ecx + 4], eax
792727d9: ret 
792727da: mov eax, dword ptr [esp + 0xc]
792727de: mov ecx, dword ptr [esp + 4]
792727e2: neg eax
792727e4: mov dword ptr [ecx], eax
792727e6: ret 
792727e7: nop 
792727e8: mov bl, 0x27
792727ea: daa 
792727eb: jns 0x792727ae
792727ed: daa 
792727ee: daa 
792727ef: jns 0x792727be
792727f1: daa 
792727f2: daa 
792727f3: jns 0x792727cf
792727f5: daa 
792727f6: daa 
792727f7: jns 0x792727e1
792727f9: jno 0x792727fd
792727fb: add byte ptr [eax], al
792727fd: mov ecx, dword ptr [esp + 4]
79272801: mov dword ptr [eax + 0x14], ecx
79272804: ret 
79272805: call 0x79272a6e
7927280a: mov ecx, dword ptr [eax + 0x14]
7927280d: imul ecx, ecx, 0x343fd
79272813: add ecx, 0x269ec3
79272819: mov dword ptr [eax + 0x14], ecx
7927281c: mov eax, ecx
7927281e: and eax, 0x7fff0000
79272823: shr eax, 0x10
79272826: ret 
79272827: mov eax, dword ptr [esp + 8]
7927282b: cmp eax, 1
7927282e: jne 0x792728b7
79272834: call 0x79272c83
79272839: inc dword ptr [0x79279458]
7927283f: call dword ptr [0x7927b0c0]
79272845: mov dl, ah
79272847: mov ecx, eax
79272849: and edx, 0xff
7927284f: and ecx, 0xff
79272855: shr eax, 0x10
79272858: mov dword ptr [0x7927947c], edx
7927285e: mov dword ptr [0x79279478], ecx
79272864: mov dword ptr [0x79279470], eax
79272869: shl ecx, 8
7927286c: add ecx, edx
7927286e: mov dword ptr [0x79279474], ecx
79272874: call 0x792729ec
79272879: test eax, eax
7927287b: jne 0x79272886
7927287d: call 0x79272caa
79272882: xor eax, eax
79272884: jmp 0x792728fc
79272886: call 0x79273343
7927288b: call dword ptr [0x7927b0bc]
79272891: mov dword ptr [0x792744dc], eax
79272896: call dword ptr [0x7927b0b8]
7927289c: mov dword ptr [0x7927945c], eax
792728a1: call 0x79273338
792728a6: call 0x79272e55
792728ab: call 0x79272d8a
792728b0: call 0x79272b72
792728b5: jmp 0x792728f7
792728b7: test eax, eax
792728b9: jne 0x792728e8
792728bb: mov eax, dword ptr [0x79279458]
792728c0: test eax, eax
792728c2: jle 0x792728e4
792728c4: dec eax
792728c5: cmp dword ptr [0x792794a8], 0
792728cc: mov dword ptr [0x79279458], eax
792728d1: jne 0x792728d8
792728d3: call 0x79272bb3
792728d8: call 0x79272a4d
792728dd: call 0x79272caa
792728e2: jmp 0x792728f7
792728e4: xor eax, eax
792728e6: jmp 0x792728fc
792728e8: cmp eax, 3
792728eb: jne 0x792728f7
792728ed: push 0
792728ef: call 0x79272ad1
792728f4: add esp, 4
792728f7: mov eax, 1
792728fc: ret 0xc
792728ff: push ebp
79272900: mov ebp, esp
79272902: push esi
79272903: push edi
79272904: mov edi, 1
79272909: mov esi, dword ptr [ebp + 0xc]
7927290c: cmp esi, edi
7927290e: jne 0x792729ac
79272914: add dword ptr [0x79279458], edi
7927291a: cmp esi, 1
7927291d: je 0x79272924
7927291f: cmp esi, 2
79272922: jne 0x7927294b
79272924: mov ecx, dword ptr [0x792744e0]
7927292a: test ecx, ecx
7927292c: je 0x79272939
7927292e: push dword ptr [ebp + 0x10]
79272931: push esi
79272932: push dword ptr [ebp + 8]
79272935: call ecx
79272937: mov edi, eax
79272939: test edi, edi
7927293b: je 0x7927295d
7927293d: push dword ptr [ebp + 0x10]
79272940: push esi
79272941: push dword ptr [ebp + 8]
79272944: call 0x79272827
79272949: mov edi, eax
7927294b: test edi, edi
7927294d: je 0x79272961
7927294f: push dword ptr [ebp + 0x10]
79272952: push esi
79272953: push dword ptr [ebp + 8]
79272956: call 0x792710c0
7927295b: mov edi, eax
7927295d: test edi, edi
7927295f: jne 0x79272970
79272961: cmp esi, 1
79272964: jne 0x79272970
79272966: call 0x79272a4d
7927296b: call 0x79272caa
79272970: test esi, esi
79272972: je 0x79272979
79272974: cmp esi, 3
79272977: jne 0x792729a4
79272979: push dword ptr [ebp + 0x10]
7927297c: push esi
7927297d: push dword ptr [ebp + 8]
79272980: call 0x79272827
79272985: test eax, eax
79272987: jne 0x7927298b
79272989: xor edi, edi
7927298b: test edi, edi
7927298d: je 0x792729a4
7927298f: mov ecx, dword ptr [0x792744e0]
79272995: test ecx, ecx
79272997: je 0x792729a4
79272999: push dword ptr [ebp + 0x10]
7927299c: push esi
7927299d: push dword ptr [ebp + 8]
792729a0: call ecx
792729a2: mov edi, eax
792729a4: mov eax, edi
792729a6: pop edi
792729a7: pop esi
792729a8: pop ebp
792729a9: ret 0xc
792729ac: test esi, esi
792729ae: jne 0x7927291a
792729b4: mov eax, dword ptr [0x79279458]
792729b9: test eax, eax
792729bb: jle 0x792729c8
792729bd: dec eax
792729be: mov dword ptr [0x79279458], eax
792729c3: jmp 0x7927291a
792729c8: xor eax, eax
792729ca: jmp 0x792729a6
792729cc: call 0x79273435
792729d1: push dword ptr [esp + 4]
792729d5: call 0x7927345b
792729da: add esp, 4
792729dd: push 0xff
792729e2: call dword ptr [0x79279464]
792729e8: add esp, 4
792729eb: ret 
792729ec: push esi
792729ed: call 0x79273507
792729f2: call dword ptr [0x7927b0cc]
792729f8: mov dword ptr [0x79279468], eax
792729fd: cmp eax, -1
79272a00: je 0x79272a49
79272a02: push 0x70
79272a04: push 1
79272a06: call 0x792734b7
79272a0b: add esp, 8
79272a0e: mov esi, eax
79272a10: test esi, esi
79272a12: je 0x79272a49
79272a14: push esi
79272a15: mov eax, dword ptr [0x79279468]
79272a1a: push eax
79272a1b: call dword ptr [0x7927b0c8]
79272a21: test eax, eax
79272a23: je 0x79272a49
79272a25: call dword ptr [0x7927b0c4]
79272a2b: mov dword ptr [esi], eax
79272a2d: mov eax, 1
79272a32: mov dword ptr [esi + 4], 0xffffffff
79272a39: mov dword ptr [esi + 0x50], 0x79279f68
79272a40: mov dword ptr [esi + 0x14], 1
79272a47: jmp 0x79272a4b
79272a49: xor eax, eax
79272a4b: pop esi
79272a4c: ret 
79272a4d: call 0x79273528
79272a52: mov eax, dword ptr [0x79279468]
79272a57: cmp eax, -1
79272a5a: je 0x79272a6d
79272a5c: push eax
79272a5d: call dword ptr [0x7927b0d0]
79272a63: mov dword ptr [0x79279468], 0xffffffff
79272a6d: ret 
79272a6e: push esi
79272a6f: mov eax, dword ptr [0x79279468]
79272a74: push eax
79272a75: call dword ptr [0x7927b0d4]
79272a7b: mov esi, eax
79272a7d: test esi, esi
79272a7f: jne 0x79272acd
79272a81: push 0x70
79272a83: push 1
79272a85: call 0x792734b7
79272a8a: add esp, 8
79272a8d: mov esi, eax
79272a8f: test esi, esi
79272a91: je 0x79272ac3
79272a93: push esi
79272a94: mov eax, dword ptr [0x79279468]
79272a99: push eax
79272a9a: call dword ptr [0x7927b0c8]
79272aa0: test eax, eax
79272aa2: je 0x79272ac3
79272aa4: call dword ptr [0x7927b0c4]
79272aaa: mov dword ptr [esi], eax
79272aac: mov dword ptr [esi + 4], 0xffffffff
79272ab3: mov dword ptr [esi + 0x14], 1
79272aba: mov dword ptr [esi + 0x50], 0x79279f68
79272ac1: jmp 0x79272acd
79272ac3: push 0x10
79272ac5: call 0x792729cc
79272aca: add esp, 4
79272acd: mov eax, esi
79272acf: pop esi
79272ad0: ret 
79272ad1: cmp dword ptr [0x79279468], -1
79272ad8: push esi
79272ad9: je 0x79272b70
79272adf: mov esi, dword ptr [esp + 8]
79272ae3: test esi, esi
79272ae5: jne 0x79272af9
79272ae7: mov eax, dword ptr [0x79279468]
79272aec: push eax
79272aed: call dword ptr [0x7927b0d4]
79272af3: mov esi, eax
79272af5: test esi, esi
79272af7: je 0x79272b62
79272af9: mov eax, dword ptr [esi + 0x24]
79272afc: test eax, eax
79272afe: je 0x79272b09
79272b00: push eax
79272b01: call 0x792735ff
79272b06: add esp, 4
79272b09: mov eax, dword ptr [esi + 0x28]
79272b0c: test eax, eax
79272b0e: je 0x79272b19
79272b10: push eax
79272b11: call 0x792735ff
79272b16: add esp, 4
79272b19: mov eax, dword ptr [esi + 0x30]
79272b1c: test eax, eax
79272b1e: je 0x79272b29
79272b20: push eax
79272b21: call 0x792735ff
79272b26: add esp, 4
79272b29: mov eax, dword ptr [esi + 0x38]
79272b2c: test eax, eax
79272b2e: je 0x79272b39
79272b30: push eax
79272b31: call 0x792735ff
79272b36: add esp, 4
79272b39: mov eax, dword ptr [esi + 0x40]
79272b3c: test eax, eax
79272b3e: je 0x79272b49
79272b40: push eax
79272b41: call 0x792735ff
79272b46: add esp, 4
79272b49: mov eax, dword ptr [esi + 0x44]
79272b4c: test eax, eax
79272b4e: je 0x79272b59
79272b50: push eax
79272b51: call 0x792735ff
79272b56: add esp, 4
79272b59: push esi
79272b5a: call 0x792735ff
79272b5f: add esp, 4
79272b62: push 0
79272b64: mov eax, dword ptr [0x79279468]
79272b69: push eax
79272b6a: call dword ptr [0x7927b0c8]
79272b70: pop esi
79272b71: ret 
79272b72: mov eax, dword ptr [0x792744d4]
79272b77: test eax, eax
79272b79: je 0x79272b7d
79272b7b: call eax
79272b7d: push 0x7927a50c
79272b82: push 0x7927a508
79272b87: call 0x79272c63
79272b8c: add esp, 8
79272b8f: push 0x7927a504
79272b94: push 0x7927a500
79272b99: call 0x79272c63
79272b9e: add esp, 8
79272ba1: ret 
79272ba2: push 0
79272ba4: push 1
79272ba6: push dword ptr [esp + 0xc]
79272baa: call 0x79272bc2
79272baf: add esp, 0xc
79272bb2: ret 
79272bb3: push 1
79272bb5: push 0
79272bb7: push 0
79272bb9: call 0x79272bc2
79272bbe: add esp, 0xc
79272bc1: ret 
79272bc2: push ebx
79272bc3: push esi
79272bc4: call 0x79272c4d
79272bc9: mov dword ptr [0x792794a8], 1
79272bd3: cmp dword ptr [esp + 0x10], 0
79272bd8: mov ebx, dword ptr [esp + 0x14]
79272bdc: mov byte ptr [0x792794a4], bl
79272be2: jne 0x79272c23
79272be4: cmp dword ptr [0x792744d8], 0
79272beb: je 0x79272c11
79272bed: mov esi, dword ptr [0x792744d0]
79272bf3: sub esi, 4
79272bf6: cmp esi, dword ptr [0x792744d8]
79272bfc: jb 0x79272c11
79272bfe: mov eax, dword ptr [esi]
79272c00: test eax, eax
79272c02: je 0x79272c06
79272c04: call eax
79272c06: sub esi, 4
79272c09: cmp esi, dword ptr [0x792744d8]
79272c0f: jae 0x79272bfe
79272c11: push 0x7927a514
79272c16: push 0x7927a510
79272c1b: call 0x79272c63
79272c20: add esp, 8
79272c23: push 0x7927a51c
79272c28: push 0x7927a518
79272c2d: call 0x79272c63
79272c32: add esp, 8
79272c35: test ebx, ebx
79272c37: je 0x79272c40
79272c39: call 0x79272c58
79272c3e: jmp 0x79272c4a
79272c40: push dword ptr [esp + 0xc]
79272c44: call dword ptr [0x7927b0d8]
79272c4a: pop esi
79272c4b: pop ebx
79272c4c: ret 
79272c4d: push 0xd
79272c4f: call 0x79273581
79272c54: add esp, 4
79272c57: ret 
79272c58: push 0xd
79272c5a: call 0x792735e9
79272c5f: add esp, 4
79272c62: ret 
79272c63: push esi
79272c64: push edi
79272c65: mov edi, dword ptr [esp + 0x10]
79272c69: mov esi, dword ptr [esp + 0xc]
79272c6d: cmp edi, esi
79272c6f: jbe 0x79272c80
79272c71: mov eax, dword ptr [esi]
79272c73: test eax, eax
79272c75: je 0x79272c79
79272c77: call eax
79272c79: add esi, 4
79272c7c: cmp edi, esi
79272c7e: ja 0x79272c71
79272c80: pop edi
79272c81: pop esi
79272c82: ret 
79272c83: test byte ptr [0x79279471], 0x80
79272c8a: je 0x79272ca9
79272c8c: cmp dword ptr [0x79279478], 4
79272c93: jae 0x79272ca9
79272c95: mov dword ptr [0x792794cc], 0x4000
79272c9f: mov dword ptr [0x792794d0], 0x1000000
79272ca9: ret 
79272caa: push ebx
79272cab: push esi
79272cac: push edi
79272cad: mov esi, 0x792741d0
79272cb2: mov edi, dword ptr [0x7927b0dc]
79272cb8: mov ebx, dword ptr [esi]
79272cba: test ebx, ebx
79272cbc: je 0x79272ce1
79272cbe: push 0x4000
79272cc3: push dword ptr [esi + 4]
79272cc6: push ebx
79272cc7: call edi
79272cc9: test eax, eax
79272ccb: je 0x79272ce1
79272ccd: push 0x8000
79272cd2: push 0
79272cd4: push ebx
79272cd5: call edi
79272cd7: test eax, eax
79272cd9: je 0x79272ce1
79272cdb: mov dword ptr [esi], 0
79272ce1: add esi, 0xc
79272ce4: cmp esi, 0x792744d0
79272cea: jb 0x79272cb8
79272cec: mov eax, dword ptr [0x792741c8]
79272cf1: test eax, eax
79272cf3: je 0x79272d0b
79272cf5: mov esi, dword ptr [eax]
79272cf7: push 0x8000
79272cfc: push 0
79272cfe: push eax
79272cff: call edi
79272d01: test eax, eax
79272d03: je 0x79272d0b
79272d05: mov eax, esi
79272d07: test esi, esi
79272d09: jne 0x79272cf5
79272d0b: pop edi
79272d0c: pop esi
79272d0d: pop ebx
79272d0e: ret 
79272d0f: push 4
79272d11: push 0x1000
79272d16: push 0x1000
79272d1b: push 0
79272d1d: call dword ptr [0x7927b0ac]
79272d23: test eax, eax
79272d25: jne 0x79272d2b
79272d27: xor eax, eax
79272d29: jmp 0x79272d64
79272d2b: mov ecx, dword ptr [0x792741c8]
79272d31: mov dword ptr [eax], ecx
79272d33: mov dword ptr [0x792741c8], eax
79272d38: add eax, 8
79272d3b: mov ecx, eax
79272d3d: mov dword ptr [0x792794b8], eax
79272d42: add eax, 0xff0
79272d47: lea edx, [ecx + 8]
79272d4a: cmp eax, ecx
79272d4c: jbe 0x79272d59
79272d4e: mov dword ptr [ecx], edx
79272d50: mov ecx, edx
79272d52: add edx, 8
79272d55: cmp eax, ecx
79272d57: ja 0x79272d4e
79272d59: mov dword ptr [eax], 0
79272d5f: mov eax, 1
79272d64: ret 
79272d65: cmp dword ptr [0x792794b8], 0
79272d6c: jne 0x79272d7c
79272d6e: call 0x79272d0f
79272d73: test eax, eax
79272d75: mov eax, 0
79272d7a: je 0x79272d89
79272d7c: mov eax, dword ptr [0x792794b8]
79272d81: mov edx, dword ptr [eax]
79272d83: mov dword ptr [0x792794b8], edx
79272d89: ret 
79272d8a: sub esp, 4
79272d8d: mov edx, dword ptr [0x7927945c]
79272d93: push ebx
79272d94: push esi
79272d95: push edi
79272d96: xor esi, esi
79272d98: push ebp
79272d99: cmp byte ptr [edx], 0
79272d9c: je 0x79272db8
79272d9e: cmp byte ptr [edx], 0x3d
79272da1: je 0x79272da4
79272da3: inc esi
79272da4: mov edi, edx
79272da6: mov ecx, 0xffffffff
79272dab: sub eax, eax
79272dad: repne scasb al, byte ptr es:[edi]
79272daf: not ecx
79272db1: add edx, ecx
79272db3: cmp byte ptr [edx], 0
79272db6: jne 0x79272d9e
79272db8: lea eax, [esi*4 + 4]
79272dbf: push eax
79272dc0: call 0x79273688
79272dc5: mov dword ptr [0x7927948c], eax
79272dca: add esp, 4
79272dcd: mov ebp, eax
79272dcf: test ebp, ebp
79272dd1: jne 0x79272ddd
79272dd3: push 9
79272dd5: call 0x792729cc
79272dda: add esp, 4
79272ddd: mov ebx, dword ptr [0x7927945c]
79272de3: cmp byte ptr [ebx], 0
79272de6: je 0x79272e46
79272de8: mov edi, ebx
79272dea: mov ecx, 0xffffffff
79272def: sub eax, eax
79272df1: repne scasb al, byte ptr es:[edi]
79272df3: not ecx
79272df5: mov dword ptr [esp + 0x10], ecx
79272df9: cmp byte ptr [ebx], 0x3d
79272dfc: je 0x79272e3d
79272dfe: push ecx
79272dff: call 0x79273688
79272e04: add esp, 4
79272e07: mov dword ptr [ebp], eax
79272e0a: test eax, eax
79272e0c: jne 0x79272e18
79272e0e: push 9
79272e10: call 0x792729cc
79272e15: add esp, 4
79272e18: mov edi, ebx
79272e1a: mov ecx, 0xffffffff
79272e1f: sub eax, eax
79272e21: repne scasb al, byte ptr es:[edi]
79272e23: not ecx
79272e25: sub edi, ecx
79272e27: mov eax, ecx
79272e29: shr ecx, 2
79272e2c: mov esi, edi
79272e2e: mov edi, dword ptr [ebp]
79272e31: rep movsd dword ptr es:[edi], dword ptr [esi]
79272e33: mov ecx, eax
79272e35: add ebp, 4
79272e38: and ecx, 3
79272e3b: rep movsb byte ptr es:[edi], byte ptr [esi]
79272e3d: add ebx, dword ptr [esp + 0x10]
79272e41: cmp byte ptr [ebx], 0
79272e44: jne 0x79272de8
79272e46: mov dword ptr [ebp], 0
79272e4d: pop ebp
79272e4e: pop edi
79272e4f: pop esi
79272e50: pop ebx
79272e51: add esp, 4
79272e54: ret 
79272e55: push ebp
79272e56: mov ebp, esp
79272e58: sub esp, 8
79272e5b: push esi
79272e5c: push edi
79272e5d: push 0x104
79272e62: mov esi, 0x79274010
79272e67: push esi
79272e68: push 0
79272e6a: call dword ptr [0x7927b0b0]
79272e70: mov eax, dword ptr [0x792744dc]
79272e75: mov dword ptr [0x7927949c], esi
79272e7b: cmp byte ptr [eax], 0
79272e7e: je 0x79272e86
79272e80: mov esi, dword ptr [0x792744dc]
79272e86: lea eax, [ebp - 8]
79272e89: lea ecx, [ebp - 4]
79272e8c: push eax
79272e8d: push ecx
79272e8e: push 0
79272e90: push 0
79272e92: push esi
79272e93: call 0x79272eeb
79272e98: add esp, 0x14
79272e9b: mov eax, dword ptr [ebp - 4]
79272e9e: shl eax, 2
79272ea1: add eax, dword ptr [ebp - 8]
79272ea4: push eax
79272ea5: call 0x79273688
79272eaa: add esp, 4
79272ead: mov edi, eax
79272eaf: test edi, edi
79272eb1: jne 0x79272ebd
79272eb3: push 8
79272eb5: call 0x792729cc
79272eba: add esp, 4
79272ebd: lea eax, [ebp - 8]
79272ec0: lea ecx, [ebp - 4]
79272ec3: push eax
79272ec4: mov edx, dword ptr [ebp - 4]
79272ec7: push ecx
79272ec8: lea eax, [edi + edx*4]
79272ecb: push eax
79272ecc: push edi
79272ecd: push esi
79272ece: call 0x79272eeb
79272ed3: add esp, 0x14
79272ed6: mov eax, dword ptr [ebp - 4]
79272ed9: dec eax
79272eda: mov dword ptr [0x79279484], edi
79272ee0: pop edi
79272ee1: mov dword ptr [0x79279480], eax
79272ee6: pop esi
79272ee7: mov esp, ebp
79272ee9: pop ebp
79272eea: ret 
79272eeb: mov ecx, dword ptr [esp + 0x14]
79272eef: push ebx
79272ef0: mov edx, dword ptr [esp + 0x14]
79272ef4: push esi
79272ef5: mov esi, dword ptr [esp + 0xc]
79272ef9: push edi
79272efa: mov eax, dword ptr [esp + 0x18]
79272efe: push ebp
79272eff: cmp dword ptr [esp + 0x18], 0
79272f04: mov dword ptr [ecx], 0
79272f0a: mov dword ptr [edx], 1
79272f10: je 0x79272f1d
79272f12: mov edx, dword ptr [esp + 0x18]
79272f16: add dword ptr [esp + 0x18], 4
79272f1b: mov dword ptr [edx], eax
79272f1d: cmp byte ptr [esi], 0x22
79272f20: je 0x79272f67
79272f22: inc dword ptr [ecx]
79272f24: test eax, eax
79272f26: je 0x79272f2d
79272f28: mov dl, byte ptr [esi]
79272f2a: mov byte ptr [eax], dl
79272f2c: inc eax
79272f2d: mov dl, byte ptr [esi]
79272f2f: inc esi
79272f30: movzx edi, dl
79272f33: test byte ptr [edi + 0x792794d9], 4
79272f3a: je 0x79272f48
79272f3c: inc dword ptr [ecx]
79272f3e: test eax, eax
79272f40: je 0x79272f47
79272f42: mov bl, byte ptr [esi]
79272f44: mov byte ptr [eax], bl
79272f46: inc eax
79272f47: inc esi
79272f48: cmp dl, 0x20
79272f4b: je 0x79272f56
79272f4d: test dl, dl
79272f4f: je 0x79272f5a
79272f51: cmp dl, 9
79272f54: jne 0x79272f22
79272f56: test dl, dl
79272f58: jne 0x79272f5d
79272f5a: dec esi
79272f5b: jmp 0x79272fb0
79272f5d: test eax, eax
79272f5f: je 0x79272fb0
79272f61: mov byte ptr [eax - 1], 0
79272f65: jmp 0x79272fb0
79272f67: inc esi
79272f68: cmp byte ptr [esi], 0x22
79272f6b: je 0x79272fa0
79272f6d: mov ebx, 4
79272f72: mov dl, byte ptr [esi]
79272f74: test dl, dl
79272f76: je 0x79272fa0
79272f78: movzx edx, dl
79272f7b: test byte ptr [edx + 0x792794d9], bl
79272f81: je 0x79272f8f
79272f83: inc dword ptr [ecx]
79272f85: test eax, eax
79272f87: je 0x79272f8f
79272f89: mov dl, byte ptr [esi]
79272f8b: inc esi
79272f8c: mov byte ptr [eax], dl
79272f8e: inc eax
79272f8f: inc dword ptr [ecx]
79272f91: test eax, eax
79272f93: je 0x79272f9a
79272f95: mov dl, byte ptr [esi]
79272f97: mov byte ptr [eax], dl
79272f99: inc eax
79272f9a: inc esi
79272f9b: cmp byte ptr [esi], 0x22
79272f9e: jne 0x79272f72
79272fa0: inc dword ptr [ecx]
79272fa2: test eax, eax
79272fa4: je 0x79272faa
79272fa6: mov byte ptr [eax], 0
79272fa9: inc eax
79272faa: cmp byte ptr [esi], 0x22
79272fad: jne 0x79272fb0
79272faf: inc esi
79272fb0: xor edi, edi
79272fb2: cmp byte ptr [esi], 0
79272fb5: je 0x79273099
79272fbb: mov dl, byte ptr [esi]
79272fbd: cmp dl, 0x20
79272fc0: je 0x79272fc7
79272fc2: cmp dl, 9
79272fc5: jne 0x79272fca
79272fc7: inc esi
79272fc8: jmp 0x79272fbb
79272fca: cmp byte ptr [esi], 0
79272fcd: je 0x79273099
79272fd3: cmp dword ptr [esp + 0x18], 0
79272fd8: je 0x79272fe5
79272fda: mov edx, dword ptr [esp + 0x18]
79272fde: add dword ptr [esp + 0x18], 4
79272fe3: mov dword ptr [edx], eax
79272fe5: mov edx, dword ptr [esp + 0x20]
79272fe9: inc dword ptr [edx]
79272feb: mov ebx, 1
79272ff0: xor ebp, ebp
79272ff2: cmp byte ptr [esi], 0x5c
79272ff5: jne 0x79272ffe
79272ff7: inc esi
79272ff8: inc ebp
79272ff9: cmp byte ptr [esi], 0x5c
79272ffc: je 0x79272ff7
79272ffe: cmp byte ptr [esi], 0x22
79273001: jne 0x79273026
79273003: test ebp, 1
79273009: jne 0x79273024
7927300b: test edi, edi
7927300d: je 0x7927301b
7927300f: lea edx, [esi + 1]
79273012: cmp byte ptr [edx], 0x22
79273015: jne 0x7927301b
79273017: mov esi, edx
79273019: jmp 0x7927301d
7927301b: xor ebx, ebx
7927301d: cmp edi, 1
79273020: sbb edi, edi
79273022: neg edi
79273024: shr ebp, 1
79273026: mov edx, ebp
79273028: dec ebp
79273029: test edx, edx
7927302b: je 0x7927303e
7927302d: test eax, eax
7927302f: je 0x79273035
79273031: mov byte ptr [eax], 0x5c
79273034: inc eax
79273035: mov edx, ebp
79273037: inc dword ptr [ecx]
79273039: dec ebp
7927303a: test edx, edx
7927303c: jne 0x7927302d
7927303e: mov dl, byte ptr [esi]
79273040: test dl, dl
79273042: je 0x7927308a
79273044: test edi, edi
79273046: jne 0x79273052
79273048: cmp dl, 0x20
7927304b: je 0x7927308a
7927304d: cmp dl, 9
79273050: je 0x7927308a
79273052: test ebx, ebx
79273054: je 0x79273084
79273056: test eax, eax
79273058: je 0x79273073
7927305a: movzx ebx, dl
7927305d: test byte ptr [ebx + 0x792794d9], 4
79273064: je 0x7927306c
79273066: inc esi
79273067: mov byte ptr [eax], dl
79273069: inc eax
7927306a: inc dword ptr [ecx]
7927306c: mov dl, byte ptr [esi]
7927306e: mov byte ptr [eax], dl
79273070: inc eax
79273071: jmp 0x79273082
79273073: movzx edx, dl
79273076: test byte ptr [edx + 0x792794d9], 4
7927307d: je 0x79273082
7927307f: inc esi
79273080: inc dword ptr [ecx]
79273082: inc dword ptr [ecx]
79273084: inc esi
79273085: jmp 0x79272feb
7927308a: test eax, eax
7927308c: je 0x79273092
7927308e: mov byte ptr [eax], 0
79273091: inc eax
79273092: inc dword ptr [ecx]
79273094: jmp 0x79272fb2
79273099: cmp dword ptr [esp + 0x18], 0
7927309e: je 0x792730aa
792730a0: mov edx, dword ptr [esp + 0x18]
792730a4: mov dword ptr [edx], 0
792730aa: mov edx, dword ptr [esp + 0x20]
792730ae: pop ebp
792730af: pop edi
792730b0: pop esi
792730b1: pop ebx
792730b2: inc dword ptr [edx]
792730b4: ret 
792730b5: mov dword ptr [0x792795f4], 0
792730bf: mov eax, dword ptr [esp + 4]
792730c3: cmp eax, -2
792730c6: jne 0x792730da
792730c8: mov dword ptr [0x792795f4], 1
792730d2: call dword ptr [0x7927b0e8]
792730d8: jmp 0x792730ef
792730da: cmp eax, -3
792730dd: jne 0x792730ef
792730df: mov dword ptr [0x792795f4], 1
792730e9: jmp dword ptr [0x7927b0b4]
792730ef: ret 
792730f0: mov eax, dword ptr [esp + 4]
792730f4: cmp eax, 0x3a4
792730f9: je 0x79273114
792730fb: cmp eax, 0x3a8
79273100: je 0x7927311b
79273102: cmp eax, 0x3b5
79273107: je 0x79273122
79273109: cmp eax, 0x3b6
7927310e: je 0x79273129
79273110: xor eax, eax
79273112: jmp 0x7927312e
79273114: mov eax, 0x411
79273119: jmp 0x7927312e
7927311b: mov eax, 0x804
79273120: jmp 0x7927312e
79273122: mov eax, 0x412
79273127: jmp 0x7927312e
79273129: mov eax, 0x404
7927312e: ret 
7927312f: push edi
79273130: xor eax, eax
79273132: mov edi, 0x792794d8
79273137: mov ecx, 0x40
7927313c: rep stosd dword ptr es:[edi], eax
7927313e: stosb byte ptr es:[edi], al
7927313f: mov edi, 0x792795e8
79273144: mov dword ptr [0x792795dc], eax
79273149: mov dword ptr [0x792795e0], eax
7927314e: stosd dword ptr es:[edi], eax
7927314f: stosd dword ptr es:[edi], eax
79273150: stosd dword ptr es:[edi], eax
79273151: pop edi
79273152: ret 
79273153: push ebp
79273154: mov ebp, esp
79273156: sub esp, 0x1c
79273159: push ebx
7927315a: push esi
7927315b: push edi
7927315c: push 0x19
7927315e: call 0x79273581
79273163: add esp, 4
79273166: push dword ptr [ebp + 8]
79273169: call 0x792730b5
7927316e: add esp, 4
79273171: mov esi, eax
79273173: cmp dword ptr [0x792795dc], esi
79273179: jne 0x7927318c
7927317b: push 0x19
7927317d: call 0x792735e9
79273182: add esp, 4
79273185: xor eax, eax
79273187: jmp 0x79273331
7927318c: test esi, esi
7927318e: jne 0x792731a6
79273190: call 0x7927312f
79273195: push 0x19
79273197: call 0x792735e9
7927319c: add esp, 4
7927319f: xor eax, eax
792731a1: jmp 0x79273331
792731a6: mov dword ptr [ebp - 4], 0
792731ad: mov eax, 0x79279600
792731b2: cmp dword ptr [eax], esi
792731b4: je 0x7927324d
792731ba: add eax, 0x30
792731bd: inc dword ptr [ebp - 4]
792731c0: cmp eax, 0x792796f0
792731c5: jb 0x792731b2
792731c7: lea eax, [ebp - 0x1c]
792731ca: push eax
792731cb: push esi
792731cc: call dword ptr [0x7927b0ec]
792731d2: cmp eax, 1
792731d5: jne 0x79273306
792731db: mov edi, 0x792794d8
792731e0: xor eax, eax
792731e2: mov ecx, 0x40
792731e7: rep stosd dword ptr es:[edi], eax
792731e9: stosb byte ptr es:[edi], al
792731ea: cmp dword ptr [ebp - 0x1c], 1
792731ee: jbe 0x792732e2
792731f4: lea ecx, [ebp - 0x16]
792731f7: cmp byte ptr [ebp - 0x16], al
792731fa: je 0x79273225
792731fc: mov al, byte ptr [ecx + 1]
792731ff: test al, al
79273201: je 0x79273225
79273203: movzx edx, byte ptr [ecx]
79273206: movzx eax, al
79273209: cmp eax, edx
7927320b: jb 0x7927321d
7927320d: or byte ptr [edx + 0x792794d9], 4
79273214: movzx eax, byte ptr [ecx + 1]
79273218: inc edx
79273219: cmp eax, edx
7927321b: jae 0x7927320d
7927321d: add ecx, 2
79273220: cmp byte ptr [ecx], 0
79273223: jne 0x792731fc
79273225: mov eax, 1
7927322a: or byte ptr [eax + 0x792794d9], 8
79273231: inc eax
79273232: cmp eax, 0xff
79273237: jb 0x7927322a
79273239: push esi
7927323a: mov dword ptr [0x792795dc], esi
79273240: call 0x792730f0
79273245: add esp, 4
79273248: jmp 0x792732e9
7927324d: mov edi, 0x792794d8
79273252: xor eax, eax
79273254: mov ecx, 0x40
79273259: xor edx, edx
7927325b: rep stosd dword ptr es:[edi], eax
7927325d: stosb byte ptr es:[edi], al
7927325e: mov eax, dword ptr [ebp - 4]
79273261: imul eax, eax, 6
79273264: mov dword ptr [ebp - 8], eax
79273267: mov eax, dword ptr [ebp - 8]
7927326a: add eax, edx
7927326c: lea edi, [eax*8 + 0x79279610]
79273273: cmp byte ptr [edi], 0
79273276: je 0x792732a6
79273278: mov cl, byte ptr [edi + 1]
7927327b: test cl, cl
7927327d: je 0x792732a6
7927327f: movzx eax, byte ptr [edi]
79273282: movzx ecx, cl
79273285: cmp ecx, eax
79273287: jb 0x7927329e
79273289: mov cl, byte ptr [edx + 0x792795f8]
7927328f: or byte ptr [eax + 0x792794d9], cl
79273295: inc eax
79273296: movzx ebx, byte ptr [edi + 1]
7927329a: cmp ebx, eax
7927329c: jae 0x7927328f
7927329e: add edi, 2
792732a1: cmp byte ptr [edi], 0
792732a4: jne 0x79273278
792732a6: inc edx
792732a7: cmp edx, 4
792732aa: jb 0x79273267
792732ac: push esi
792732ad: mov dword ptr [0x792795dc], esi
792732b3: mov edi, 0x792795e8
792732b8: call 0x792730f0
792732bd: add esp, 4
792732c0: mov dword ptr [0x792795e0], eax
792732c5: mov eax, dword ptr [ebp - 4]
792732c8: push 0x19
792732ca: imul eax, eax, 0x30
792732cd: lea esi, [eax + 0x79279604]
792732d3: movsd dword ptr es:[edi], dword ptr [esi]
792732d4: movsd dword ptr es:[edi], dword ptr [esi]
792732d5: movsd dword ptr es:[edi], dword ptr [esi]
792732d6: call 0x792735e9
792732db: add esp, 4
792732de: xor eax, eax
792732e0: jmp 0x79273331
792732e2: xor eax, eax
792732e4: mov dword ptr [0x792795dc], eax
792732e9: mov edi, 0x792795e8
792732ee: push 0x19
792732f0: mov dword ptr [0x792795e0], eax
792732f5: xor eax, eax
792732f7: stosd dword ptr es:[edi], eax
792732f8: stosd dword ptr es:[edi], eax
792732f9: stosd dword ptr es:[edi], eax
792732fa: call 0x792735e9
792732ff: add esp, 4
79273302: xor eax, eax
79273304: jmp 0x79273331
79273306: cmp dword ptr [0x792795f4], 0
7927330d: je 0x79273322
7927330f: call 0x7927312f
79273314: push 0x19
79273316: call 0x792735e9
7927331b: add esp, 4
7927331e: xor eax, eax
79273320: jmp 0x79273331
79273322: push 0x19
79273324: call 0x792735e9
79273329: add esp, 4
7927332c: mov eax, 0xffffffff
79273331: pop edi
79273332: pop esi
79273333: pop ebx
79273334: mov esp, ebp
79273336: pop ebp
79273337: ret 
79273338: push -3
7927333a: call 0x79273153
7927333f: add esp, 4
79273342: ret 
79273343: push ebp
79273344: mov ebp, esp
79273346: sub esp, 0x48
79273349: push ebx
7927334a: lea eax, [ebp - 0x48]
7927334d: push esi
7927334e: push edi
7927334f: push eax
79273350: call dword ptr [0x7927b0f8]
79273356: cmp dword ptr [ebp - 0x14], 0
7927335a: je 0x792733b5
7927335c: lea edi, [ebp - 4]
7927335f: mov esi, dword ptr [ebp - 0x14]
79273362: movsd dword ptr es:[edi], dword ptr [esi]
79273363: mov eax, dword ptr [ebp - 4]
79273366: cmp eax, 0x100
7927336b: jl 0x79273372
7927336d: mov eax, 0x100
79273372: mov esi, dword ptr [ebp - 0x14]
79273375: mov edi, 0x792796f8
7927337a: add esi, 4
7927337d: mov ecx, eax
7927337f: shr ecx, 2
79273382: rep movsd dword ptr es:[edi], dword ptr [esi]
79273384: mov ecx, eax
79273386: and ecx, 3
79273389: rep movsb byte ptr es:[edi], byte ptr [esi]
7927338b: mov eax, dword ptr [ebp - 4]
7927338e: cmp eax, 0x100
79273393: jl 0x7927339a
79273395: mov eax, 0x100
7927339a: lea ecx, [eax*4]
792733a1: mov edx, dword ptr [ebp - 4]
792733a4: shr ecx, 2
792733a7: mov eax, dword ptr [ebp - 0x14]
792733aa: mov edi, 0x792797f8
792733af: lea esi, [eax + edx + 4]
792733b3: rep movsd dword ptr es:[edi], dword ptr [esi]
792733b5: xor edi, edi
792733b7: mov esi, 0x792797f8
792733bc: mov ebx, dword ptr [0x7927b0f4]
792733c2: cmp dword ptr [esi], -1
792733c5: jne 0x7927341b
792733c7: mov eax, 0xfffffff6
792733cc: cmp esi, 0x792797f8
792733d2: je 0x792733e2
792733d4: lea eax, [edi - 1]
792733d7: cmp eax, 1
792733da: mov eax, 0xfffffff5
792733df: adc eax, -1
792733e2: push eax
792733e3: call dword ptr [0x7927b0f0]
792733e9: mov dword ptr [esi], eax
792733eb: cmp eax, -1
792733ee: je 0x79273422
792733f0: mov byte ptr [edi + 0x792796f8], 0x81
792733f7: push eax
792733f8: call ebx
792733fa: and eax, 0xff
792733ff: cmp eax, 2
79273402: jne 0x7927340d
79273404: or byte ptr [edi + 0x792796f8], 0x40
7927340b: jmp 0x79273422
7927340d: cmp eax, 3
79273410: jne 0x79273422
79273412: or byte ptr [edi + 0x792796f8], 8
79273419: jmp 0x79273422
7927341b: or byte ptr [edi + 0x792796f8], 0x80
79273422: add esi, 4
79273425: inc edi
79273426: cmp esi, 0x79279800
7927342c: jbe 0x792733c2
7927342e: pop edi
7927342f: pop esi
79273430: pop ebx
79273431: mov esp, ebp
79273433: pop ebp
79273434: ret 
79273435: push 0xfc
7927343a: call 0x7927345b
7927343f: add esp, 4
79273442: mov eax, dword ptr [0x79279f60]
79273447: test eax, eax
79273449: je 0x7927344d
7927344b: call eax
7927344d: push 0xff
79273452: call 0x7927345b
79273457: add esp, 4
7927345a: ret 
7927345b: mov edx, dword ptr [esp + 4]
7927345f: sub esp, 4
79273462: xor ecx, ecx
79273464: mov eax, 0x79279ee8
79273469: push edi
7927346a: cmp dword ptr [eax], edx
7927346c: je 0x79273479
7927346e: add eax, 8
79273471: inc ecx
79273472: cmp eax, 0x79279f60
79273477: jb 0x7927346a
79273479: cmp dword ptr [ecx*8 + 0x79279ee8], edx
79273480: lea eax, [ecx*8]
79273487: jne 0x792734b2
79273489: mov edx, dword ptr [eax + 0x79279eec]
7927348f: push 0
79273491: lea eax, [esp + 8]
79273495: mov edi, edx
79273497: push eax
79273498: mov ecx, 0xffffffff
7927349d: sub eax, eax
7927349f: repne scasb al, byte ptr es:[edi]
792734a1: not ecx
792734a3: dec ecx
792734a4: mov eax, dword ptr [0x79279800]
792734a9: push ecx
792734aa: push edx
792734ab: push eax
792734ac: call dword ptr [0x7927b0e4]
792734b2: pop edi
792734b3: add esp, 4
792734b6: ret 
792734b7: push ebx
792734b8: push esi
792734b9: push edi
792734ba: push 9
792734bc: call 0x79273581
792734c1: mov esi, dword ptr [esp + 0x18]
792734c5: add esp, 4
792734c8: imul esi, dword ptr [esp + 0x10]
792734cd: push esi
792734ce: call 0x792736e6
792734d3: add esp, 4
792734d6: mov ebx, eax
792734d8: test ebx, ebx
792734da: je 0x792734f7
792734dc: add esi, 3
792734df: and esi, 0xfffffffc
792734e2: lea ecx, [esi + ebx]
792734e5: cmp ecx, ebx
792734e7: jbe 0x792734f7
792734e9: sub ecx, ebx
792734eb: mov edi, ebx
792734ed: add ecx, 3
792734f0: xor eax, eax
792734f2: shr ecx, 2
792734f5: rep stosd dword ptr es:[edi], eax
792734f7: push 9
792734f9: call 0x792735e9
792734fe: add esp, 4
79273501: mov eax, ebx
79273503: pop edi
79273504: pop esi
79273505: pop ebx
79273506: ret 
79273507: push esi
79273508: mov eax, dword ptr [0x7927a034]
7927350d: push eax
7927350e: mov esi, dword ptr [0x7927b0fc]
79273514: call esi
79273516: push dword ptr [0x7927a024]
7927351c: call esi
7927351e: mov eax, dword ptr [0x7927a014]
79273523: push eax
79273524: call esi
79273526: pop esi
79273527: ret 
79273528: push ebx
79273529: push esi
7927352a: push edi
7927352b: mov esi, dword ptr [0x7927b100]
79273531: xor edi, edi
79273533: lea ebx, [edi*4 + 0x79279ff0]
7927353a: mov eax, dword ptr [ebx]
7927353c: test eax, eax
7927353e: je 0x7927355c
79273540: cmp edi, 0x11
79273543: je 0x7927355c
79273545: cmp edi, 0xd
79273548: je 0x7927355c
7927354a: cmp edi, 9
7927354d: je 0x7927355c
7927354f: push eax
79273550: call esi
79273552: push dword ptr [ebx]
79273554: call 0x792735ff
79273559: add esp, 4
7927355c: inc edi
7927355d: cmp edi, 0x142
79273563: jl 0x79273533
79273565: mov eax, dword ptr [0x7927a014]
7927356a: push eax
7927356b: call esi
7927356d: mov eax, dword ptr [0x7927a024]
79273572: push eax
79273573: call esi
79273575: mov eax, dword ptr [0x7927a034]
7927357a: push eax
7927357b: call esi
7927357d: pop edi
7927357e: pop esi
7927357f: pop ebx
79273580: ret 
79273581: push ebp
79273582: mov eax, dword ptr [esp + 8]
79273586: mov ebp, esp
79273588: push esi
79273589: push edi
7927358a: lea edi, [eax*4 + 0x79279ff0]
79273591: cmp dword ptr [edi], 0
79273594: jne 0x792735dd
79273596: push 0x18
79273598: call 0x79273688
7927359d: add esp, 4
792735a0: mov esi, eax
792735a2: test esi, esi
792735a4: jne 0x792735b0
792735a6: push 0x11
792735a8: call 0x792729cc
792735ad: add esp, 4
792735b0: push 0x11
792735b2: call 0x79273581
792735b7: add esp, 4
792735ba: cmp dword ptr [edi], 0
792735bd: jne 0x792735ca
792735bf: push esi
792735c0: mov dword ptr [edi], esi
792735c2: call dword ptr [0x7927b0fc]
792735c8: jmp 0x792735d3
792735ca: push esi
792735cb: call 0x792735ff
792735d0: add esp, 4
792735d3: push 0x11
792735d5: call 0x792735e9
792735da: add esp, 4
792735dd: push dword ptr [edi]
792735df: call dword ptr [0x7927b104]
792735e5: pop edi
792735e6: pop esi
792735e7: pop ebp
792735e8: ret 
792735e9: push ebp
792735ea: mov eax, dword ptr [esp + 8]
792735ee: mov ebp, esp
792735f0: push dword ptr [eax*4 + 0x79279ff0]
792735f7: call dword ptr [0x7927b108]
792735fd: pop ebp
792735fe: ret 
792735ff: push 9
79273601: call 0x79273581
79273606: add esp, 4
79273609: push dword ptr [esp + 4]
7927360d: call 0x79273620
79273612: add esp, 4
79273615: push 9
79273617: call 0x792735e9
7927361c: add esp, 4
7927361f: ret 
79273620: mov eax, dword ptr [esp + 4]
79273624: push esi
79273625: test eax, eax
79273627: je 0x79273686
79273629: sub eax, 4
7927362c: mov esi, dword ptr [eax]
7927362e: mov ecx, dword ptr [esi + 4]
79273631: and cl, 0xfc
79273634: cmp ecx, eax
79273636: je 0x7927363d
79273638: call 0x792737c3
7927363d: mov ecx, dword ptr [esi + 4]
79273640: and cl, 0xfd
79273643: or cl, 1
79273646: mov dword ptr [esi + 4], ecx
79273649: cmp dword ptr [0x792794c4], -1
79273650: je 0x79273673
79273652: mov eax, dword ptr [0x792794b4]
79273657: cmp dword ptr [eax + 4], ecx
7927365a: jbe 0x79273673
7927365c: mov eax, dword ptr [esi]
7927365e: and cl, 0xfc
79273661: mov eax, dword ptr [eax + 4]
79273664: and al, 0xfc
79273666: sub eax, ecx
79273668: sub eax, 4
7927366b: cmp eax, dword ptr [0x792794c4]
79273671: jae 0x79273680
79273673: mov eax, dword ptr [esi]
79273675: mov ecx, dword ptr [0x792794b4]
7927367b: cmp dword ptr [eax + 4], ecx
7927367e: jne 0x79273686
79273680: mov dword ptr [0x792794b4], esi
79273686: pop esi
79273687: ret 
79273688: mov eax, dword ptr [0x7927a4fc]
7927368d: push eax
7927368e: push dword ptr [esp + 8]
79273692: call 0x7927369b
79273697: add esp, 8
7927369a: ret 
7927369b: push ebx
7927369c: push esi
7927369d: mov esi, dword ptr [esp + 0xc]
792736a1: push edi
792736a2: mov edi, dword ptr [esp + 0x14]
792736a6: push 9
792736a8: call 0x79273581
792736ad: add esp, 4
792736b0: push esi
792736b1: call 0x792736e6
792736b6: add esp, 4
792736b9: mov ebx, eax
792736bb: push 9
792736bd: call 0x792735e9
792736c2: add esp, 4
792736c5: mov eax, dword ptr [0x7927a4f8]
792736ca: test ebx, ebx
792736cc: jne 0x792736e0
792736ce: test edi, edi
792736d0: je 0x792736e0
792736d2: test eax, eax
792736d4: je 0x792736e0
792736d6: push esi
792736d7: call eax
792736d9: add esp, 4
792736dc: test eax, eax
792736de: jne 0x792736a6
792736e0: mov eax, ebx
792736e2: pop edi
792736e3: pop esi
792736e4: pop ebx
792736e5: ret 
792736e6: push esi
792736e7: push edi
792736e8: mov edi, dword ptr [esp + 0xc]
792736ec: cmp edi, 0xffffd000
792736f2: jbe 0x792736f8
792736f4: xor eax, eax
792736f6: jmp 0x79273777
792736f8: add edi, 3
792736fb: and edi, 0xfffffffc
792736fe: push edi
792736ff: call 0x792737ce
79273704: add esp, 4
79273707: mov esi, eax
79273709: test esi, esi
7927370b: jne 0x7927372f
7927370d: push edi
7927370e: call 0x792738be
79273713: add esp, 4
79273716: cmp eax, -1
79273719: je 0x7927377a
7927371b: push edi
7927371c: call 0x792737ce
79273721: add esp, 4
79273724: mov esi, eax
79273726: test esi, esi
79273728: jne 0x7927372f
7927372a: call 0x792737c3
7927372f: mov eax, dword ptr [esi]
79273731: mov ecx, dword ptr [esi + 4]
79273734: and cl, 0xfc
79273737: mov eax, dword ptr [eax + 4]
7927373a: and al, 0xfc
7927373c: sub eax, ecx
7927373e: sub eax, edi
79273740: cmp eax, 4
79273743: je 0x7927375f
79273745: push edi
79273746: push esi
79273747: call 0x7927377e
7927374c: add esp, 8
7927374f: test eax, eax
79273751: je 0x7927375f
79273753: mov ecx, dword ptr [eax + 4]
79273756: and cl, 0xfd
79273759: or cl, 1
7927375c: mov dword ptr [eax + 4], ecx
7927375f: mov eax, dword ptr [esi + 4]
79273762: and al, 0xfc
79273764: mov dword ptr [esi + 4], eax
79273767: mov ecx, dword ptr [esi]
79273769: mov dword ptr [0x792794b4], ecx
7927376f: mov eax, dword ptr [esi + 4]
79273772: and al, 0xfc
79273774: add eax, 4
79273777: pop edi
79273778: pop esi
79273779: ret 
7927377a: xor eax, eax
7927377c: jmp 0x79273777
7927377e: push esi
7927377f: push edi
79273780: mov esi, dword ptr [esp + 0xc]
79273784: mov eax, dword ptr [esi]
79273786: mov ecx, dword ptr [esi + 4]
79273789: and cl, 0xfc
7927378c: mov edi, dword ptr [esp + 0x10]
79273790: mov eax, dword ptr [eax + 4]
79273793: and al, 0xfc
79273795: sub eax, ecx
79273797: sub eax, 4
7927379a: cmp eax, edi
7927379c: jbe 0x792737be
7927379e: call 0x79272d65
792737a3: test eax, eax
792737a5: je 0x792737be
792737a7: mov ecx, dword ptr [esi + 4]
792737aa: and cl, 0xfc
792737ad: lea ecx, [ecx + edi + 4]
792737b1: mov dword ptr [eax + 4], ecx
792737b4: mov dword ptr [ecx], eax
792737b6: mov edx, dword ptr [esi]
792737b8: mov dword ptr [eax], edx
792737ba: mov dword ptr [esi], eax
792737bc: jmp 0x792737c0
792737be: xor eax, eax
792737c0: pop edi
792737c1: pop esi
792737c2: ret 
792737c3: push 0x12
792737c5: call 0x792729cc
792737ca: add esp, 4
792737cd: ret 
792737ce: push ebx
792737cf: xor eax, eax
792737d1: push esi
792737d2: push edi
792737d3: push ebp
792737d4: mov esi, dword ptr [0x792794b4]
792737da: cmp esi, 0x792794bc
792737e0: je 0x79273832
792737e2: mov ecx, dword ptr [esi + 4]
792737e5: and cl, 3
792737e8: cmp cl, 1
792737eb: jne 0x79273828
792737ed: mov edi, dword ptr [esi]
792737ef: mov ebx, dword ptr [esi + 4]
792737f2: and bl, 0xfc
792737f5: mov edx, dword ptr [edi + 4]
792737f8: mov ecx, edx
792737fa: and cl, 0xfc
792737fd: sub ecx, ebx
792737ff: sub ecx, 4
79273802: cmp ecx, dword ptr [esp + 0x14]
79273806: jae 0x792738ae
7927380c: and dl, 3
7927380f: cmp dl, 1
79273812: jne 0x79273828
79273814: mov ecx, dword ptr [edi]
79273816: mov dword ptr [esi], ecx
79273818: mov edx, dword ptr [0x792794b8]
7927381e: mov dword ptr [edi], edx
79273820: mov dword ptr [0x792794b8], edi
79273826: jmp 0x792737ed
79273828: mov esi, dword ptr [esi]
7927382a: cmp esi, 0x792794bc
79273830: jne 0x792737e2
79273832: mov edx, dword ptr [0x792794b0]
79273838: cmp edx, dword ptr [0x792794b4]
7927383e: je 0x792738a9
79273840: lea esi, [edx + 4]
79273843: mov ecx, dword ptr [esi]
79273845: and cl, 3
79273848: cmp cl, 1
7927384b: jne 0x792738b2
7927384d: mov edi, dword ptr [edx]
7927384f: mov ebp, dword ptr [esi]
79273851: and ebp, 0xfffffffc
79273854: mov ecx, dword ptr [edi + 4]
79273857: mov ebx, ecx
79273859: and bl, 0xfc
7927385c: sub ebx, ebp
7927385e: sub ebx, 4
79273861: cmp ebx, dword ptr [esp + 0x14]
79273865: jae 0x792738a7
79273867: and cl, 3
7927386a: cmp cl, 1
7927386d: jne 0x792738b2
7927386f: mov ecx, dword ptr [edi]
79273871: mov dword ptr [edx], ecx
79273873: mov ebx, dword ptr [0x792794b8]
79273879: mov dword ptr [edi], ebx
7927387b: mov dword ptr [0x792794b8], edi
79273881: cmp edi, dword ptr [0x792794b4]
79273887: jne 0x7927384d
79273889: mov dword ptr [0x792794b4], edx
7927388f: mov ecx, dword ptr [edx]
79273891: mov esi, dword ptr [esi]
79273893: and esi, 0xfffffffc
79273896: mov ecx, dword ptr [ecx + 4]
79273899: and cl, 0xfc
7927389c: sub ecx, esi
7927389e: sub ecx, 4
792738a1: cmp ecx, dword ptr [esp + 0x14]
792738a5: jb 0x792738a9
792738a7: mov eax, edx
792738a9: pop ebp
792738aa: pop edi
792738ab: pop esi
792738ac: pop ebx
792738ad: ret 
792738ae: mov eax, esi
792738b0: jmp 0x792738a9
792738b2: mov edx, dword ptr [edx]
792738b4: cmp edx, dword ptr [0x792794b4]
792738ba: jne 0x79273840
792738bc: jmp 0x792738a9
792738be: mov ecx, dword ptr [esp + 4]
792738c2: push ebx
792738c3: push esi
792738c4: add ecx, 0x1003
792738ca: push edi
792738cb: mov esi, 0xffffffff
792738d0: and ecx, 0xfffff000
792738d6: xor edx, edx
792738d8: mov eax, 0x792741d8
792738dd: xor edi, edi
792738df: mov ebx, dword ptr [eax]
792738e1: sub ebx, dword ptr [eax - 4]
792738e4: cmp ebx, ecx
792738e6: jae 0x7927390f
792738e8: cmp esi, -1
792738eb: jne 0x792738f4
792738ed: cmp dword ptr [eax - 8], edi
792738f0: jne 0x792738f4
792738f2: mov esi, edx
792738f4: add eax, 0xc
792738f7: inc edx
792738f8: cmp eax, 0x792744d8
792738fd: jb 0x792738df
792738ff: test esi, esi
79273901: jl 0x7927391b
79273903: push ecx
79273904: push esi
79273905: call 0x79273924
7927390a: add esp, 8
7927390d: jmp 0x79273920
7927390f: push ecx
79273910: push edx
79273911: call 0x792739a8
79273916: add esp, 8
79273919: jmp 0x79273920
7927391b: mov eax, 0xffffffff
79273920: pop edi
79273921: pop esi
79273922: pop ebx
79273923: ret 
79273924: push ebx
79273925: mov eax, dword ptr [0x792794cc]
7927392a: push esi
7927392b: push edi
7927392c: lea esi, [eax + 0xfff]
79273932: and esi, 0xfffff000
79273938: cmp dword ptr [0x792794d0], eax
7927393e: jbe 0x79273947
79273940: add eax, eax
79273942: mov dword ptr [0x792794cc], eax
79273947: mov edi, dword ptr [esp + 0x14]
7927394b: cmp esi, edi
7927394d: jae 0x79273951
7927394f: mov esi, edi
79273951: push 4
79273953: push 0x2000
79273958: push esi
79273959: push 0
7927395b: call dword ptr [0x7927b0ac]
79273961: test eax, eax
79273963: je 0x7927399b
79273965: mov ebx, dword ptr [esp + 0x10]
79273969: push edi
7927396a: mov ecx, ebx
7927396c: push ebx
7927396d: imul ecx, ecx, 0xc
79273970: mov dword ptr [ecx + 0x792741d0], eax
79273976: mov dword ptr [ecx + 0x792741d8], esi
7927397c: mov dword ptr [ecx + 0x792741d4], 0
79273986: call 0x792739a8
7927398b: add esp, 8
7927398e: test eax, eax
79273990: je 0x792739a4
79273992: push ebx
79273993: call 0x79273a55
79273998: add esp, 4
7927399b: mov eax, 0xffffffff
792739a0: pop edi
792739a1: pop esi
792739a2: pop ebx
792739a3: ret 
792739a4: xor eax, eax
792739a6: jmp 0x792739a0
792739a8: push ebx
792739a9: push esi
792739aa: push edi
792739ab: push ebp
792739ac: mov edi, dword ptr [esp + 0x14]
792739b0: imul edi, edi, 0xc
792739b3: mov eax, dword ptr [edi + 0x792741d4]
792739b9: mov ecx, dword ptr [edi + 0x792741d8]
792739bf: sub ecx, eax
792739c1: mov ebx, dword ptr [edi + 0x792741d0]
792739c7: add ebx, eax
792739c9: cmp ecx, dword ptr [esp + 0x18]
792739cd: jb 0x79273a4b
792739cf: mov ebp, dword ptr [0x792794c8]
792739d5: mov eax, dword ptr [esp + 0x18]
792739d9: add ebp, 0xfff
792739df: sub edx, edx
792739e1: and ebp, 0xfffff000
792739e7: div ebp
792739e9: mov eax, dword ptr [esp + 0x18]
792739ed: cmp edx, 1
792739f0: sbb esi, esi
792739f2: sub edx, edx
792739f4: div ebp
792739f6: inc esi
792739f7: add esi, eax
792739f9: imul esi, ebp
792739fc: cmp esi, ecx
792739fe: jbe 0x79273a02
79273a00: mov esi, ecx
79273a02: push 4
79273a04: push 0x1000
79273a09: push esi
79273a0a: push ebx
79273a0b: call dword ptr [0x7927b0ac]
79273a11: test eax, eax
79273a13: mov eax, 0
79273a18: jne 0x79273a20
79273a1a: call dword ptr [0x7927b10c]
79273a20: test eax, eax
79273a22: je 0x79273a2e
79273a24: cmp eax, 8
79273a27: je 0x79273a4b
79273a29: call 0x792737c3
79273a2e: push esi
79273a2f: add dword ptr [edi + 0x792741d4], esi
79273a35: push ebx
79273a36: call 0x79273a8f
79273a3b: add esp, 8
79273a3e: test eax, eax
79273a40: je 0x79273a47
79273a42: call 0x792737c3
79273a47: xor eax, eax
79273a49: jmp 0x79273a50
79273a4b: mov eax, 0xffffffff
79273a50: pop ebp
79273a51: pop edi
79273a52: pop esi
79273a53: pop ebx
79273a54: ret 
79273a55: push esi
79273a56: push 0x8000
79273a5b: mov esi, dword ptr [esp + 0xc]
79273a5f: push 0
79273a61: imul esi, esi, 0xc
79273a64: push dword ptr [esi + 0x792741d0]
79273a6a: call dword ptr [0x7927b0dc]
79273a70: test eax, eax
79273a72: jne 0x79273a79
79273a74: call 0x792737c3
79273a79: xor eax, eax
79273a7b: mov dword ptr [esi + 0x792741d0], eax
79273a81: mov dword ptr [esi + 0x792741d8], eax
79273a87: mov dword ptr [esi + 0x792741d4], eax
79273a8d: pop esi
79273a8e: ret 
79273a8f: push ebp
79273a90: mov ebp, esp
79273a92: sub esp, 0x18
79273a95: push esi
79273a96: push edi
79273a97: xor esi, esi
79273a99: lea eax, [ebp - 0x18]
79273a9c: mov dword ptr [ebp - 0x18], esi
79273a9f: mov dword ptr [ebp - 0x14], esi
79273aa2: mov dword ptr [ebp - 0x10], esi
79273aa5: mov dword ptr [ebp - 0xc], esi
79273aa8: mov dword ptr [ebp - 4], eax
79273aab: call 0x79272d65
79273ab0: mov dword ptr [ebp - 0x18], eax
79273ab3: cmp eax, esi
79273ab5: je 0x79273ca2
79273abb: call 0x79272d65
79273ac0: mov dword ptr [ebp - 0x14], eax
79273ac3: cmp eax, esi
79273ac5: je 0x79273ca2
79273acb: call 0x79272d65
79273ad0: mov dword ptr [ebp - 0x10], eax
79273ad3: cmp eax, esi
79273ad5: je 0x79273ca2
79273adb: lea eax, [ebp - 8]
79273ade: mov edi, dword ptr [ebp + 8]
79273ae1: push eax
79273ae2: push edi
79273ae3: call 0x79273d46
79273ae8: add esp, 8
79273aeb: test eax, eax
79273aed: jne 0x79273b06
79273aef: mov ecx, dword ptr [ebp - 8]
79273af2: mov ecx, dword ptr [ecx + 4]
79273af5: and cl, 3
79273af8: cmp cl, 2
79273afb: jne 0x79273ca2
79273b01: mov esi, dword ptr [ebp - 8]
79273b04: jmp 0x79273b0f
79273b06: mov ecx, dword ptr [ebp - 4]
79273b09: mov esi, dword ptr [ecx]
79273b0b: add dword ptr [ebp - 4], 4
79273b0f: mov ecx, edi
79273b11: mov dword ptr [esi + 4], edi
79273b14: and cl, 0xfd
79273b17: or cl, 1
79273b1a: cmp eax, -3
79273b1d: mov dword ptr [esi + 4], ecx
79273b20: mov dword ptr [edi], esi
79273b22: je 0x79273bac
79273b28: cmp eax, -2
79273b2b: je 0x79273bdb
79273b31: cmp eax, -1
79273b34: je 0x79273c26
79273b3a: test eax, eax
79273b3c: mov eax, dword ptr [ebp - 8]
79273b3f: je 0x79273c44
79273b45: mov eax, dword ptr [eax + 4]
79273b48: and al, 3
79273b4a: cmp al, 2
79273b4c: jne 0x79273ca2
79273b52: mov eax, dword ptr [ebp - 8]
79273b55: cmp dword ptr [eax], 0x792794bc
79273b5b: jne 0x79273b76
79273b5d: mov eax, dword ptr [esi + 4]
79273b60: mov edx, dword ptr [ebp + 0xc]
79273b63: and al, 0xfc
79273b65: add eax, edx
79273b67: cmp eax, dword ptr [0x792794c0]
79273b6d: jbe 0x79273b79
79273b6f: mov dword ptr [0x792794c0], eax
79273b74: jmp 0x79273b79
79273b76: mov edx, dword ptr [ebp + 0xc]
79273b79: lea eax, [ebp - 4]
79273b7c: mov ecx, dword ptr [ebp - 8]
79273b7f: push eax
79273b80: push dword ptr [ecx]
79273b82: push edx
79273b83: push esi
79273b84: call 0x79273cdd
79273b89: add esp, 0x10
79273b8c: lea ecx, [ebp - 4]
79273b8f: mov eax, dword ptr [ebp - 8]
79273b92: push ecx
79273b93: push esi
79273b94: mov edx, dword ptr [eax]
79273b96: mov eax, dword ptr [eax + 4]
79273b99: mov ecx, dword ptr [edx + 4]
79273b9c: and cl, 0xfc
79273b9f: and al, 0xfc
79273ba1: sub ecx, eax
79273ba3: push ecx
79273ba4: push dword ptr [ebp - 8]
79273ba7: jmp 0x79273c68
79273bac: mov edx, dword ptr [ebp + 0xc]
79273baf: lea ecx, [ebp - 4]
79273bb2: push ecx
79273bb3: push 0x792794bc
79273bb8: lea eax, [edi + edx]
79273bbb: push edx
79273bbc: push esi
79273bbd: mov dword ptr [0x792794c0], eax
79273bc2: call 0x79273cdd
79273bc7: add esp, 0x10
79273bca: mov dword ptr [0x792794b4], esi
79273bd0: mov dword ptr [0x792794b0], esi
79273bd6: jmp 0x79273c70
79273bdb: lea eax, [ebp - 8]
79273bde: push eax
79273bdf: mov eax, dword ptr [0x792794c0]
79273be4: dec eax
79273be5: push eax
79273be6: call 0x79273d46
79273beb: add esp, 8
79273bee: cmp eax, 1
79273bf1: je 0x79273bf8
79273bf3: call 0x792737c3
79273bf8: mov eax, dword ptr [ebp - 8]
79273bfb: mov edx, dword ptr [eax]
79273bfd: mov eax, dword ptr [eax + 4]
79273c00: and al, 0xfc
79273c02: mov ecx, dword ptr [edx + 4]
79273c05: and cl, 0xfc
79273c08: mov edx, dword ptr [ebp + 0xc]
79273c0b: sub ecx, eax
79273c0d: add edx, edi
79273c0f: lea eax, [ebp - 4]
79273c12: mov dword ptr [0x792794c0], edx
79273c18: push eax
79273c19: mov dword ptr [esi], 0x792794bc
79273c1f: push esi
79273c20: push ecx
79273c21: push dword ptr [ebp - 8]
79273c24: jmp 0x79273c68
79273c26: lea eax, [ebp - 4]
79273c29: push eax
79273c2a: push dword ptr [0x792794b0]
79273c30: push dword ptr [ebp + 0xc]
79273c33: push esi
79273c34: call 0x79273cdd
79273c39: add esp, 0x10
79273c3c: mov dword ptr [0x792794b0], esi
79273c42: jmp 0x79273c70
79273c44: mov eax, dword ptr [eax]
79273c46: cmp eax, 0x792794bc
79273c4b: jne 0x79273c5f
79273c4d: mov eax, dword ptr [ebp - 8]
79273c50: mov eax, dword ptr [eax + 4]
79273c53: and al, 0xfc
79273c55: add eax, dword ptr [ebp + 0xc]
79273c58: mov dword ptr [0x792794c0], eax
79273c5d: jmp 0x79273c70
79273c5f: lea ecx, [ebp - 4]
79273c62: push ecx
79273c63: push eax
79273c64: push dword ptr [ebp + 0xc]
79273c67: push esi
79273c68: call 0x79273cdd
79273c6d: add esp, 0x10
79273c70: mov eax, dword ptr [0x792794b4]
79273c75: mov eax, dword ptr [eax + 4]
79273c78: and al, 0xfc
79273c7a: cmp eax, edi
79273c7c: jbe 0x79273c9e
79273c7e: mov eax, dword ptr [esi]
79273c80: mov ecx, dword ptr [esi + 4]
79273c83: and cl, 0xfc
79273c86: mov eax, dword ptr [eax + 4]
79273c89: and al, 0xfc
79273c8b: sub eax, ecx
79273c8d: sub eax, 4
79273c90: cmp eax, dword ptr [0x792794c4]
79273c96: jb 0x79273c9e
79273c98: mov dword ptr [0x792794b4], esi
79273c9e: xor eax, eax
79273ca0: jmp 0x79273cd7
79273ca2: mov eax, dword ptr [ebp - 4]
79273ca5: cmp dword ptr [eax], 0
79273ca8: je 0x79273cd2
79273caa: mov edx, 4
79273caf: mov ecx, dword ptr [0x792794b8]
79273cb5: mov eax, dword ptr [ebp - 4]
79273cb8: mov esi, dword ptr [eax]
79273cba: mov dword ptr [esi], ecx
79273cbc: mov eax, dword ptr [ebp - 4]
79273cbf: mov esi, dword ptr [eax]
79273cc1: mov dword ptr [0x792794b8], esi
79273cc7: add dword ptr [ebp - 4], edx
79273cca: mov eax, dword ptr [ebp - 4]
79273ccd: cmp dword ptr [eax], 0
79273cd0: jne 0x79273caf
79273cd2: mov eax, 0xffffffff
79273cd7: pop edi
79273cd8: pop esi
79273cd9: mov esp, ebp
79273cdb: pop ebp
79273cdc: ret 
79273cdd: mov edx, dword ptr [esp + 4]
79273ce1: push ebx
79273ce2: push esi
79273ce3: push edi
79273ce4: mov edi, dword ptr [edx + 4]
79273ce7: mov esi, dword ptr [esp + 0x18]
79273ceb: mov eax, edi
79273ced: and al, 3
79273cef: cmp al, 2
79273cf1: je 0x79273d40
79273cf3: mov ecx, dword ptr [esi + 4]
79273cf6: mov eax, ecx
79273cf8: and al, 3
79273cfa: cmp al, 2
79273cfc: jne 0x79273d13
79273cfe: and edi, 0xfffffffc
79273d01: mov eax, dword ptr [esp + 0x14]
79273d05: add eax, edi
79273d07: mov dword ptr [esi + 4], eax
79273d0a: and al, 0xfe
79273d0c: or al, 2
79273d0e: mov dword ptr [esi + 4], eax
79273d11: jmp 0x79273d40
79273d13: and edi, 0xfffffffc
79273d16: mov ebx, dword ptr [esp + 0x14]
79273d1a: add ebx, edi
79273d1c: and cl, 0xfc
79273d1f: cmp ecx, ebx
79273d21: je 0x79273d40
79273d23: mov ecx, dword ptr [esp + 0x1c]
79273d27: mov eax, dword ptr [ecx]
79273d29: mov edi, dword ptr [eax]
79273d2b: add eax, 4
79273d2e: mov dword ptr [ecx], eax
79273d30: mov dword ptr [edi + 4], ebx
79273d33: and bl, 0xfe
79273d36: or bl, 2
79273d39: mov dword ptr [edi + 4], ebx
79273d3c: mov dword ptr [edx], edi
79273d3e: mov edx, edi
79273d40: pop edi
79273d41: mov dword ptr [edx], esi
79273d43: pop esi
79273d44: pop ebx
79273d45: ret 
79273d46: cmp dword ptr [0x792794b0], 0x792794bc
79273d50: push esi
79273d51: jne 0x79273d5a
79273d53: mov eax, 0xfffffffd
79273d58: jmp 0x79273dae
79273d5a: mov eax, dword ptr [0x792794b0]
79273d5f: mov edx, dword ptr [esp + 8]
79273d63: mov eax, dword ptr [eax + 4]
79273d66: and al, 0xfc
79273d68: cmp eax, edx
79273d6a: jbe 0x79273d73
79273d6c: mov eax, 0xffffffff
79273d71: jmp 0x79273dae
79273d73: mov eax, dword ptr [0x792794c0]
79273d78: and al, 0xfc
79273d7a: cmp eax, edx
79273d7c: ja 0x79273d85
79273d7e: mov eax, 0xfffffffe
79273d83: jmp 0x79273dae
79273d85: mov esi, dword ptr [0x792794b0]
79273d8b: mov eax, dword ptr [esi]
79273d8d: mov ecx, dword ptr [eax + 4]
79273d90: and cl, 0xfc
79273d93: cmp ecx, edx
79273d95: ja 0x79273d9b
79273d97: mov esi, eax
79273d99: jmp 0x79273d8b
79273d9b: mov eax, dword ptr [esp + 0xc]
79273d9f: mov dword ptr [eax], esi
79273da1: mov eax, dword ptr [esi + 4]
79273da4: and al, 0xfc
79273da6: sub eax, edx
79273da8: cmp eax, 1
79273dab: sbb eax, eax
79273dad: inc eax
79273dae: pop esi
79273daf: ret 
79273db0: add byte ptr [eax], al
79273db2: add byte ptr [eax], al
79273db4: add byte ptr [eax], al
79273db6: add byte ptr [eax], al
79273db8: add byte ptr [eax], al
79273dba: add byte ptr [eax], al
79273dbc: add byte ptr [eax], al
79273dbe: add byte ptr [eax], al
79273dc0: add byte ptr [eax], al
79273dc2: add byte ptr [eax], al
79273dc4: add byte ptr [eax], al
79273dc6: add byte ptr [eax], al
79273dc8: add byte ptr [eax], al
79273dca: add byte ptr [eax], al
79273dcc: add byte ptr [eax], al
79273dce: add byte ptr [eax], al
79273dd0: add byte ptr [eax], al
79273dd2: add byte ptr [eax], al
79273dd4: add byte ptr [eax], al
79273dd6: add byte ptr [eax], al
79273dd8: add byte ptr [eax], al
79273dda: add byte ptr [eax], al
79273ddc: add byte ptr [eax], al
79273dde: add byte ptr [eax], al
79273de0: add byte ptr [eax], al
79273de2: add byte ptr [eax], al
79273de4: add byte ptr [eax], al
79273de6: add byte ptr [eax], al
79273de8: add byte ptr [eax], al
79273dea: add byte ptr [eax], al
79273dec: add byte ptr [eax], al
79273dee: add byte ptr [eax], al
79273df0: add byte ptr [eax], al
79273df2: add byte ptr [eax], al
79273df4: add byte ptr [eax], al
79273df6: add byte ptr [eax], al
79273df8: add byte ptr [eax], al
79273dfa: add byte ptr [eax], al
79273dfc: add byte ptr [eax], al
79273dfe: add byte ptr [eax], al
79273e00: add byte ptr [eax], al
79273e02: add byte ptr [eax], al
79273e04: add byte ptr [eax], al
79273e06: add byte ptr [eax], al
79273e08: add byte ptr [eax], al
79273e0a: add byte ptr [eax], al
79273e0c: add byte ptr [eax], al
79273e0e: add byte ptr [eax], al
79273e10: add byte ptr [eax], al
79273e12: add byte ptr [eax], al
79273e14: add byte ptr [eax], al
79273e16: add byte ptr [eax], al
79273e18: add byte ptr [eax], al
79273e1a: add byte ptr [eax], al
79273e1c: add byte ptr [eax], al
79273e1e: add byte ptr [eax], al
79273e20: add byte ptr [eax], al
79273e22: add byte ptr [eax], al
79273e24: add byte ptr [eax], al
79273e26: add byte ptr [eax], al
79273e28: add byte ptr [eax], al
79273e2a: add byte ptr [eax], al
79273e2c: add byte ptr [eax], al
79273e2e: add byte ptr [eax], al
79273e30: add byte ptr [eax], al
79273e32: add byte ptr [eax], al
79273e34: add byte ptr [eax], al
79273e36: add byte ptr [eax], al
79273e38: add byte ptr [eax], al
79273e3a: add byte ptr [eax], al
79273e3c: add byte ptr [eax], al
79273e3e: add byte ptr [eax], al
79273e40: add byte ptr [eax], al
79273e42: add byte ptr [eax], al
79273e44: add byte ptr [eax], al
79273e46: add byte ptr [eax], al
79273e48: add byte ptr [eax], al
79273e4a: add byte ptr [eax], al
79273e4c: add byte ptr [eax], al
79273e4e: add byte ptr [eax], al
79273e50: add byte ptr [eax], al
79273e52: add byte ptr [eax], al
79273e54: add byte ptr [eax], al
79273e56: add byte ptr [eax], al
79273e58: add byte ptr [eax], al
79273e5a: add byte ptr [eax], al
79273e5c: add byte ptr [eax], al
79273e5e: add byte ptr [eax], al
79273e60: add byte ptr [eax], al
79273e62: add byte ptr [eax], al
79273e64: add byte ptr [eax], al
79273e66: add byte ptr [eax], al
79273e68: add byte ptr [eax], al
79273e6a: add byte ptr [eax], al
79273e6c: add byte ptr [eax], al
79273e6e: add byte ptr [eax], al
79273e70: add byte ptr [eax], al
79273e72: add byte ptr [eax], al
79273e74: add byte ptr [eax], al
79273e76: add byte ptr [eax], al
79273e78: add byte ptr [eax], al
79273e7a: add byte ptr [eax], al
79273e7c: add byte ptr [eax], al
79273e7e: add byte ptr [eax], al
79273e80: add byte ptr [eax], al
79273e82: add byte ptr [eax], al
79273e84: add byte ptr [eax], al
79273e86: add byte ptr [eax], al
79273e88: add byte ptr [eax], al
79273e8a: add byte ptr [eax], al
79273e8c: add byte ptr [eax], al
79273e8e: add byte ptr [eax], al
79273e90: add byte ptr [eax], al
79273e92: add byte ptr [eax], al
79273e94: add byte ptr [eax], al
79273e96: add byte ptr [eax], al
79273e98: add byte ptr [eax], al
79273e9a: add byte ptr [eax], al
79273e9c: add byte ptr [eax], al
79273e9e: add byte ptr [eax], al
79273ea0: add byte ptr [eax], al
79273ea2: add byte ptr [eax], al
79273ea4: add byte ptr [eax], al
79273ea6: add byte ptr [eax], al
79273ea8: add byte ptr [eax], al
79273eaa: add byte ptr [eax], al
79273eac: add byte ptr [eax], al
79273eae: add byte ptr [eax], al
79273eb0: add byte ptr [eax], al
79273eb2: add byte ptr [eax], al
79273eb4: add byte ptr [eax], al
79273eb6: add byte ptr [eax], al
79273eb8: add byte ptr [eax], al
79273eba: add byte ptr [eax], al
79273ebc: add byte ptr [eax], al
79273ebe: add byte ptr [eax], al
79273ec0: add byte ptr [eax], al
79273ec2: add byte ptr [eax], al
79273ec4: add byte ptr [eax], al
79273ec6: add byte ptr [eax], al
79273ec8: add byte ptr [eax], al
79273eca: add byte ptr [eax], al
79273ecc: add byte ptr [eax], al
79273ece: add byte ptr [eax], al
79273ed0: add byte ptr [eax], al
79273ed2: add byte ptr [eax], al
79273ed4: add byte ptr [eax], al
79273ed6: add byte ptr [eax], al
79273ed8: add byte ptr [eax], al
79273eda: add byte ptr [eax], al
79273edc: add byte ptr [eax], al
79273ede: add byte ptr [eax], al
79273ee0: add byte ptr [eax], al
79273ee2: add byte ptr [eax], al
79273ee4: add byte ptr [eax], al
79273ee6: add byte ptr [eax], al
79273ee8: add byte ptr [eax], al
79273eea: add byte ptr [eax], al
79273eec: add byte ptr [eax], al
79273eee: add byte ptr [eax], al
79273ef0: add byte ptr [eax], al
79273ef2: add byte ptr [eax], al
79273ef4: add byte ptr [eax], al
79273ef6: add byte ptr [eax], al
79273ef8: add byte ptr [eax], al
79273efa: add byte ptr [eax], al
79273efc: add byte ptr [eax], al
79273efe: add byte ptr [eax], al
79273f00: add byte ptr [eax], al
79273f02: add byte ptr [eax], al
79273f04: add byte ptr [eax], al
79273f06: add byte ptr [eax], al
79273f08: add byte ptr [eax], al
79273f0a: add byte ptr [eax], al
79273f0c: add byte ptr [eax], al
79273f0e: add byte ptr [eax], al
79273f10: add byte ptr [eax], al
79273f12: add byte ptr [eax], al
79273f14: add byte ptr [eax], al
79273f16: add byte ptr [eax], al
79273f18: add byte ptr [eax], al
79273f1a: add byte ptr [eax], al
79273f1c: add byte ptr [eax], al
79273f1e: add byte ptr [eax], al
79273f20: add byte ptr [eax], al
79273f22: add byte ptr [eax], al
79273f24: add byte ptr [eax], al
79273f26: add byte ptr [eax], al
79273f28: add byte ptr [eax], al
79273f2a: add byte ptr [eax], al
79273f2c: add byte ptr [eax], al
79273f2e: add byte ptr [eax], al
79273f30: add byte ptr [eax], al
79273f32: add byte ptr [eax], al
79273f34: add byte ptr [eax], al
79273f36: add byte ptr [eax], al
79273f38: add byte ptr [eax], al
79273f3a: add byte ptr [eax], al
79273f3c: add byte ptr [eax], al
79273f3e: add byte ptr [eax], al
79273f40: add byte ptr [eax], al
79273f42: add byte ptr [eax], al
79273f44: add byte ptr [eax], al
79273f46: add byte ptr [eax], al
79273f48: add byte ptr [eax], al
79273f4a: add byte ptr [eax], al
79273f4c: add byte ptr [eax], al
79273f4e: add byte ptr [eax], al
79273f50: add byte ptr [eax], al
79273f52: add byte ptr [eax], al
79273f54: add byte ptr [eax], al
79273f56: add byte ptr [eax], al
79273f58: add byte ptr [eax], al
79273f5a: add byte ptr [eax], al
79273f5c: add byte ptr [eax], al
79273f5e: add byte ptr [eax], al
79273f60: add byte ptr [eax], al
79273f62: add byte ptr [eax], al
79273f64: add byte ptr [eax], al
79273f66: add byte ptr [eax], al
79273f68: add byte ptr [eax], al
79273f6a: add byte ptr [eax], al
79273f6c: add byte ptr [eax], al
79273f6e: add byte ptr [eax], al
79273f70: add byte ptr [eax], al
79273f72: add byte ptr [eax], al
79273f74: add byte ptr [eax], al
79273f76: add byte ptr [eax], al
79273f78: add byte ptr [eax], al
79273f7a: add byte ptr [eax], al
79273f7c: add byte ptr [eax], al
79273f7e: add byte ptr [eax], al
79273f80: add byte ptr [eax], al
79273f82: add byte ptr [eax], al
79273f84: add byte ptr [eax], al
79273f86: add byte ptr [eax], al
79273f88: add byte ptr [eax], al
79273f8a: add byte ptr [eax], al
79273f8c: add byte ptr [eax], al
79273f8e: add byte ptr [eax], al
79273f90: add byte ptr [eax], al
79273f92: add byte ptr [eax], al
79273f94: add byte ptr [eax], al
79273f96: add byte ptr [eax], al
79273f98: add byte ptr [eax], al
79273f9a: add byte ptr [eax], al
79273f9c: add byte ptr [eax], al
79273f9e: add byte ptr [eax], al
79273fa0: add byte ptr [eax], al
79273fa2: add byte ptr [eax], al
79273fa4: add byte ptr [eax], al
79273fa6: add byte ptr [eax], al
79273fa8: add byte ptr [eax], al
79273faa: add byte ptr [eax], al
79273fac: add byte ptr [eax], al
79273fae: add byte ptr [eax], al
79273fb0: add byte ptr [eax], al
79273fb2: add byte ptr [eax], al
79273fb4: add byte ptr [eax], al
79273fb6: add byte ptr [eax], al
79273fb8: add byte ptr [eax], al
79273fba: add byte ptr [eax], al
79273fbc: add byte ptr [eax], al
79273fbe: add byte ptr [eax], al
79273fc0: add byte ptr [eax], al
79273fc2: add byte ptr [eax], al
79273fc4: add byte ptr [eax], al
79273fc6: add byte ptr [eax], al
79273fc8: add byte ptr [eax], al
79273fca: add byte ptr [eax], al
79273fcc: add byte ptr [eax], al
79273fce: add byte ptr [eax], al
79273fd0: add byte ptr [eax], al
79273fd2: add byte ptr [eax], al
79273fd4: add byte ptr [eax], al
79273fd6: add byte ptr [eax], al
79273fd8: add byte ptr [eax], al
79273fda: add byte ptr [eax], al
79273fdc: add byte ptr [eax], al
79273fde: add byte ptr [eax], al
79273fe0: add byte ptr [eax], al
79273fe2: add byte ptr [eax], al
79273fe4: add byte ptr [eax], al
79273fe6: add byte ptr [eax], al
79273fe8: add byte ptr [eax], al
79273fea: add byte ptr [eax], al
79273fec: add byte ptr [eax], al
79273fee: add byte ptr [eax], al
79273ff0: add byte ptr [eax], al
79273ff2: add byte ptr [eax], al
79273ff4: add byte ptr [eax], al
79273ff6: add byte ptr [eax], al
79273ff8: add byte ptr [eax], al
79273ffa: add byte ptr [eax], al
79273ffc: add byte ptr [eax], al
79273ffe: add byte ptr [eax], al
