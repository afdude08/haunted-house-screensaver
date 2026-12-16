741a1000: push ebp
741a1001: mov ebp, esp
741a1003: sub esp, 8
741a1006: push ebx
741a1007: push esi
741a1008: push edi
741a1009: mov dword ptr [ebp - 4], 1
741a1010: mov eax, dword ptr [ebp + 0xc]
741a1013: mov dword ptr [ebp - 8], eax
741a1016: jmp 0x741a1117
741a101b: cmp dword ptr [ebp + 0x14], 1
741a101f: jne 0x741a1075
741a1025: push 3
741a1027: push 0
741a1029: push 0
741a102b: push 0
741a102d: push 0
741a102f: push -1
741a1031: mov eax, dword ptr [ebp + 8]
741a1034: push eax
741a1035: call dword ptr [0x741c45c4]   ; USER32.dll!SetWindowPos
741a103b: push 0
741a103d: push 0xbb8
741a1042: push 1
741a1044: mov eax, dword ptr [ebp + 8]
741a1047: push eax
741a1048: call dword ptr [0x741c45c8]   ; USER32.dll!SetTimer
741a104e: test eax, eax
741a1050: je 0x741a1075
741a1056: push 0
741a1058: push 1
741a105a: mov eax, dword ptr [ebp + 8]
741a105d: push eax
741a105e: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a1064: push eax
741a1065: call dword ptr [0x741c45d0]   ; USER32.dll!EnableWindow
741a106b: mov dword ptr [0x741bf040], 1
741a1075: mov eax, dword ptr [ebp + 8]
741a1078: push eax
741a1079: call 0x741a6f61
741a107e: add esp, 4
741a1081: jmp 0x741a1158
741a1086: push 1
741a1088: push 1
741a108a: mov eax, dword ptr [ebp + 8]
741a108d: push eax
741a108e: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a1094: push eax
741a1095: call dword ptr [0x741c45d0]   ; USER32.dll!EnableWindow
741a109b: push 1
741a109d: mov eax, dword ptr [ebp + 8]
741a10a0: push eax
741a10a1: call dword ptr [0x741c45d4]   ; USER32.dll!KillTimer
741a10a7: mov dword ptr [0x741bf040], 0
741a10b1: jmp 0x741a1158
741a10b6: cmp dword ptr [0x741bf040], 0
741a10bd: jne 0x741a10c8
741a10c3: jmp 0x741a1158
741a10c8: push 1
741a10ca: mov eax, dword ptr [ebp + 8]
741a10cd: push eax
741a10ce: call dword ptr [0x741c45d4]   ; USER32.dll!KillTimer
741a10d4: jmp 0x741a1158
741a10d9: mov eax, dword ptr [ebp + 0x10]
741a10dc: shr eax, 0x10
741a10df: and eax, 0xffff
741a10e4: movzx eax, ax
741a10e7: push eax
741a10e8: mov eax, dword ptr [ebp + 0x14]
741a10eb: push eax
741a10ec: mov eax, dword ptr [ebp + 0x10]
741a10ef: and eax, 0xffff
741a10f4: push eax
741a10f5: mov eax, dword ptr [ebp + 8]
741a10f8: push eax
741a10f9: call 0x741a140c
741a10fe: add esp, 0x10
741a1101: jmp 0x741a1158
741a1106: mov dword ptr [ebp - 4], 0
741a110d: jmp 0x741a1158
741a1112: jmp 0x741a1158
741a1117: cmp dword ptr [ebp - 8], 0x110
741a111e: ja 0x741a1139
741a1124: je 0x741a101b
741a112a: cmp dword ptr [ebp - 8], 2
741a112e: je 0x741a10b6
741a1134: jmp 0x741a1106
741a1139: cmp dword ptr [ebp - 8], 0x111
741a1140: je 0x741a10d9
741a1146: cmp dword ptr [ebp - 8], 0x113
741a114d: je 0x741a1086
741a1153: jmp 0x741a1106
741a1158: mov eax, dword ptr [ebp - 4]
741a115b: jmp 0x741a1160
741a1160: pop edi
741a1161: pop esi
741a1162: pop ebx
741a1163: leave 
741a1164: ret 0x10
741a1167: push ebp
741a1168: mov ebp, esp
741a116a: sub esp, 0x160
741a1170: push ebx
741a1171: push esi
741a1172: push edi
741a1173: mov dword ptr [ebp - 0x44], 1
741a117a: mov eax, dword ptr [ebp + 0xc]
741a117d: mov dword ptr [ebp - 0x160], eax
741a1183: jmp 0x741a13b3
741a1188: push 0
741a118a: push 0
741a118c: push 0x31
741a118e: push 0x4b1
741a1193: mov eax, dword ptr [0x741bf24c]
741a1198: push eax
741a1199: call dword ptr [0x741c45a0]   ; USER32.dll!SendDlgItemMessageA
741a119f: mov dword ptr [ebp - 0x148], eax
741a11a5: cmp dword ptr [ebp - 0x148], 0
741a11ac: je 0x741a11c8
741a11b2: mov eax, dword ptr [ebp - 0x148]
741a11b8: push eax
741a11b9: push 0x741a689f
741a11be: mov eax, dword ptr [ebp + 8]
741a11c1: push eax
741a11c2: call dword ptr [0x741c45a4]   ; USER32.dll!EnumChildWindows
741a11c8: mov eax, dword ptr [ebp + 8]
741a11cb: push eax
741a11cc: call 0x741a6f61
741a11d1: add esp, 4
741a11d4: push 0x68
741a11d6: mov eax, dword ptr [0x741c1bac]
741a11db: push eax
741a11dc: call dword ptr [0x741c46ac]   ; USER32.dll!LoadBitmapA
741a11e2: mov dword ptr [0x741bf044], eax
741a11e7: push 0x6a
741a11e9: mov eax, dword ptr [0x741c1bac]
741a11ee: push eax
741a11ef: call dword ptr [0x741c46ac]   ; USER32.dll!LoadBitmapA
741a11f5: mov dword ptr [0x741bf050], eax
741a11fa: push 0x100
741a11ff: lea eax, [ebp - 0x144]
741a1205: push eax
741a1206: push 0x122
741a120b: call 0x741a67b6
741a1210: add esp, 0xc
741a1213: push eax
741a1214: push 0x2c2
741a1219: mov eax, dword ptr [ebp + 8]
741a121c: push eax
741a121d: call dword ptr [0x741c46b4]   ; USER32.dll!SetDlgItemTextA
741a1223: push 0x100
741a1228: lea eax, [ebp - 0x144]
741a122e: push eax
741a122f: push 0x123
741a1234: call 0x741a67b6
741a1239: add esp, 0xc
741a123c: push eax
741a123d: push 0x2c3
741a1242: mov eax, dword ptr [ebp + 8]
741a1245: push eax
741a1246: call dword ptr [0x741c46b4]   ; USER32.dll!SetDlgItemTextA
741a124c: jmp 0x741a13fd
741a1251: cmp dword ptr [0x741bf044], 0
741a1258: je 0x741a126a
741a125e: mov eax, dword ptr [0x741bf044]
741a1263: push eax
741a1264: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a126a: cmp dword ptr [0x741bf048], 0
741a1271: je 0x741a1283
741a1277: mov eax, dword ptr [0x741bf048]
741a127c: push eax
741a127d: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a1283: cmp dword ptr [0x741bf04c], 0
741a128a: je 0x741a129c
741a1290: mov eax, dword ptr [0x741bf04c]
741a1295: push eax
741a1296: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a129c: cmp dword ptr [0x741bf050], 0
741a12a3: je 0x741a12b5
741a12a9: mov eax, dword ptr [0x741bf050]
741a12ae: push eax
741a12af: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a12b5: jmp 0x741a13fd
741a12ba: mov eax, dword ptr [ebp + 0x10]
741a12bd: shr eax, 0x10
741a12c0: and eax, 0xffff
741a12c5: movzx eax, ax
741a12c8: push eax
741a12c9: mov eax, dword ptr [ebp + 0x14]
741a12cc: push eax
741a12cd: mov eax, dword ptr [ebp + 0x10]
741a12d0: and eax, 0xffff
741a12d5: push eax
741a12d6: mov eax, dword ptr [ebp + 8]
741a12d9: push eax
741a12da: call 0x741a140c
741a12df: add esp, 0x10
741a12e2: jmp 0x741a13fd
741a12e7: lea eax, [ebp - 0x40]
741a12ea: push eax
741a12eb: mov eax, dword ptr [ebp + 8]
741a12ee: push eax
741a12ef: call dword ptr [0x741c460c]   ; USER32.dll!BeginPaint
741a12f5: mov dword ptr [ebp - 0x15c], eax
741a12fb: lea eax, [ebp - 0x158]
741a1301: push eax
741a1302: push 0x2bc
741a1307: mov eax, dword ptr [ebp + 8]
741a130a: push eax
741a130b: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a1311: push eax
741a1312: call dword ptr [0x741c45b8]   ; USER32.dll!GetWindowRect
741a1318: lea eax, [ebp - 0x158]
741a131e: push eax
741a131f: mov eax, dword ptr [ebp + 8]
741a1322: push eax
741a1323: call dword ptr [0x741c45bc]   ; USER32.dll!ScreenToClient
741a1329: lea eax, [ebp - 0x158]
741a132f: push eax
741a1330: mov eax, dword ptr [0x741bf044]
741a1335: push eax
741a1336: mov eax, dword ptr [ebp - 0x15c]
741a133c: push eax
741a133d: call 0x741a7040
741a1342: add esp, 0xc
741a1345: lea eax, [ebp - 0x158]
741a134b: push eax
741a134c: push 0x2bf
741a1351: mov eax, dword ptr [ebp + 8]
741a1354: push eax
741a1355: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a135b: push eax
741a135c: call dword ptr [0x741c45b8]   ; USER32.dll!GetWindowRect
741a1362: lea eax, [ebp - 0x158]
741a1368: push eax
741a1369: mov eax, dword ptr [ebp + 8]
741a136c: push eax
741a136d: call dword ptr [0x741c45bc]   ; USER32.dll!ScreenToClient
741a1373: lea eax, [ebp - 0x158]
741a1379: push eax
741a137a: mov eax, dword ptr [0x741bf050]
741a137f: push eax
741a1380: mov eax, dword ptr [ebp - 0x15c]
741a1386: push eax
741a1387: call 0x741a7040
741a138c: add esp, 0xc
741a138f: lea eax, [ebp - 0x40]
741a1392: push eax
741a1393: mov eax, dword ptr [ebp + 8]
741a1396: push eax
741a1397: call dword ptr [0x741c45c0]   ; USER32.dll!EndPaint
741a139d: jmp 0x741a13fd
741a13a2: mov dword ptr [ebp - 0x44], 0
741a13a9: jmp 0x741a13fd
741a13ae: jmp 0x741a13fd
741a13b3: cmp dword ptr [ebp - 0x160], 0xf
741a13ba: ja 0x741a13d8
741a13c0: je 0x741a12e7
741a13c6: cmp dword ptr [ebp - 0x160], 2
741a13cd: je 0x741a1251
741a13d3: jmp 0x741a13a2
741a13d8: cmp dword ptr [ebp - 0x160], 0x110
741a13e2: je 0x741a1188
741a13e8: cmp dword ptr [ebp - 0x160], 0x111
741a13f2: je 0x741a12ba
741a13f8: jmp 0x741a13a2
741a13fd: mov eax, dword ptr [ebp - 0x44]
741a1400: jmp 0x741a1405
741a1405: pop edi
741a1406: pop esi
741a1407: pop ebx
741a1408: leave 
741a1409: ret 0x10
741a140c: push ebp
741a140d: mov ebp, esp
741a140f: sub esp, 4
741a1412: push ebx
741a1413: push esi
741a1414: push edi
741a1415: mov eax, dword ptr [ebp + 0xc]
741a1418: mov dword ptr [ebp - 4], eax
741a141b: jmp 0x741a1493
741a1420: push 1
741a1422: mov eax, dword ptr [ebp + 8]
741a1425: push eax
741a1426: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a142c: push eax
741a142d: call dword ptr [0x741c45ac]   ; USER32.dll!IsWindowEnabled
741a1433: test eax, eax
741a1435: je 0x741a1449
741a143b: mov eax, dword ptr [ebp + 0xc]
741a143e: push eax
741a143f: mov eax, dword ptr [ebp + 8]
741a1442: push eax
741a1443: call dword ptr [0x741c459c]   ; USER32.dll!EndDialog
741a1449: jmp 0x741a14b9
741a144e: mov eax, dword ptr [ebp + 0xc]
741a1451: push eax
741a1452: mov eax, dword ptr [ebp + 8]
741a1455: push eax
741a1456: call dword ptr [0x741c459c]   ; USER32.dll!EndDialog
741a145c: jmp 0x741a14b9
741a1461: push 3
741a1463: push 0
741a1465: push 0
741a1467: push 0
741a1469: push 0
741a146b: push -2
741a146d: mov eax, dword ptr [ebp + 8]
741a1470: push eax
741a1471: call dword ptr [0x741c45c4]   ; USER32.dll!SetWindowPos
741a1477: push 5
741a1479: push 0x741bf054
741a147e: call dword ptr [0x741c4450]   ; KERNEL32.dll!WinExec
741a1484: jmp 0x741a14b9
741a1489: jmp 0x741a14b9
741a148e: jmp 0x741a14b9
741a1493: cmp dword ptr [ebp - 4], 1
741a1497: je 0x741a144e
741a149d: cmp dword ptr [ebp - 4], 2
741a14a1: je 0x741a1420
741a14a7: cmp dword ptr [ebp - 4], 0x2c4
741a14ae: je 0x741a1461
741a14b4: jmp 0x741a14b9
741a14b9: jmp 0x741a14be
741a14be: pop edi
741a14bf: pop esi
741a14c0: pop ebx
741a14c1: leave 
741a14c2: ret 
741a14c3: int3 
741a14c4: int3 
741a14c5: int3 
741a14c6: int3 
741a14c7: int3 
741a14c8: int3 
741a14c9: int3 
741a14ca: int3 
741a14cb: int3 
741a14cc: int3 
741a14cd: int3 
741a14ce: int3 
741a14cf: int3 
741a14d0: push ebp
741a14d1: mov ebp, esp
741a14d3: sub esp, 0x18
741a14d6: push ebx
741a14d7: push esi
741a14d8: push edi
741a14d9: mov dword ptr [ebp - 0x18], ecx
741a14dc: mov dword ptr [ebp - 8], 0
741a14e3: mov dword ptr [ebp - 4], 0
741a14ea: mov eax, dword ptr [ebp - 0x18]
741a14ed: mov dword ptr [eax + 0xc], 0
741a14f4: mov eax, dword ptr [ebp - 0x18]
741a14f7: mov dword ptr [eax + 0x10], 0
741a14fe: mov eax, dword ptr [ebp - 0x18]
741a1501: mov dword ptr [eax + 8], 0
741a1508: mov eax, dword ptr [ebp - 0x18]
741a150b: mov dword ptr [eax], 0
741a1511: mov eax, dword ptr [ebp - 0x18]
741a1514: mov dword ptr [eax + 4], 0
741a151b: mov dword ptr [ebp - 0x14], 0
741a1522: mov dword ptr [ebp - 0xc], 0
741a1529: mov dword ptr [ebp - 0x10], 0
741a1530: mov eax, dword ptr [ebp + 8]
741a1533: push eax
741a1534: call 0x741a6904
741a1539: add esp, 4
741a153c: mov dword ptr [ebp - 8], eax
741a153f: cmp dword ptr [ebp - 8], 0
741a1543: jne 0x741a1553
741a1549: jmp 0x741a16b8
741a154e: jmp 0x741a1677
741a1553: push 0x459
741a1558: mov eax, dword ptr [ebp - 8]
741a155b: push eax
741a155c: mov ecx, dword ptr [ebp - 0x18]
741a155f: call 0x741a1711
741a1564: mov dword ptr [ebp - 4], eax
741a1567: cmp dword ptr [ebp - 4], 0
741a156b: jne 0x741a15f8
741a1571: push 0x104
741a1576: push 0x458
741a157b: mov eax, dword ptr [ebp - 8]
741a157e: push eax
741a157f: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a1585: mov dword ptr [ebp - 0x14], eax
741a1588: cmp dword ptr [ebp - 0x14], 0
741a158c: jne 0x741a159c
741a1592: jmp 0x741a16b3
741a1597: jmp 0x741a1677
741a159c: mov eax, dword ptr [ebp - 0x14]
741a159f: push eax
741a15a0: mov eax, dword ptr [ebp - 8]
741a15a3: push eax
741a15a4: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a15aa: mov dword ptr [ebp - 0xc], eax
741a15ad: cmp dword ptr [ebp - 0xc], 0
741a15b1: jne 0x741a15c1
741a15b7: jmp 0x741a16ae
741a15bc: jmp 0x741a1677
741a15c1: mov eax, dword ptr [ebp - 0xc]
741a15c4: push eax
741a15c5: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a15cb: mov dword ptr [ebp - 0x10], eax
741a15ce: cmp dword ptr [ebp - 0x10], 0
741a15d2: jne 0x741a15e2
741a15d8: jmp 0x741a16a9
741a15dd: jmp 0x741a1677
741a15e2: mov eax, dword ptr [ebp - 0x10]
741a15e5: mov ax, word ptr [eax]
741a15e8: push eax
741a15e9: mov eax, dword ptr [ebp - 8]
741a15ec: push eax
741a15ed: mov ecx, dword ptr [ebp - 0x18]
741a15f0: call 0x741a1711
741a15f5: mov dword ptr [ebp - 4], eax
741a15f8: cmp dword ptr [ebp - 4], 0
741a15fc: jne 0x741a160c
741a1602: jmp 0x741a16a4
741a1607: jmp 0x741a1677
741a160c: cmp dword ptr [0x741bf284], 0
741a1613: je 0x741a163a
741a1619: mov ecx, dword ptr [0x741c15c0]
741a161f: call 0x741a1ad0
741a1624: test eax, eax
741a1626: jne 0x741a163a
741a162c: mov eax, dword ptr [ebp - 4]
741a162f: push eax
741a1630: call 0x741b0090
741a1635: jmp 0x741a164c
741a163a: mov eax, dword ptr [ebp - 4]
741a163d: push eax
741a163e: call 0x741a6a6a
741a1643: add esp, 4
741a1646: mov ecx, dword ptr [ebp - 0x18]
741a1649: mov dword ptr [ecx + 0xc], eax
741a164c: mov eax, dword ptr [ebp - 4]
741a164f: push eax
741a1650: mov ecx, dword ptr [ebp - 0x18]
741a1653: call 0x741a19c7
741a1658: mov ecx, dword ptr [ebp - 0x18]
741a165b: mov dword ptr [ecx + 8], eax
741a165e: mov eax, dword ptr [ebp - 0x18]
741a1661: mov eax, dword ptr [eax + 0x10]
741a1664: push eax
741a1665: call 0x741a6b6d
741a166a: add esp, 4
741a166d: mov eax, dword ptr [ebp - 0x18]
741a1670: mov dword ptr [eax + 0x10], 0
741a1677: cmp dword ptr [ebp - 0xc], 0
741a167b: je 0x741a168b
741a1681: mov eax, dword ptr [ebp - 0xc]
741a1684: push eax
741a1685: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a168b: cmp dword ptr [ebp - 8], 0
741a168f: je 0x741a169f
741a1695: mov eax, dword ptr [ebp - 8]
741a1698: push eax
741a1699: call dword ptr [0x741c44b0]   ; KERNEL32.dll!FreeLibrary
741a169f: jmp 0x741a16bd
741a16a4: jmp 0x741a1677
741a16a9: jmp 0x741a1677
741a16ae: jmp 0x741a1677
741a16b3: jmp 0x741a1677
741a16b8: jmp 0x741a1677
741a16bd: mov eax, dword ptr [ebp - 0x18]
741a16c0: pop edi
741a16c1: pop esi
741a16c2: pop ebx
741a16c3: leave 
741a16c4: ret 4
741a16c7: push ebp
741a16c8: mov ebp, esp
741a16ca: sub esp, 4
741a16cd: push ebx
741a16ce: push esi
741a16cf: push edi
741a16d0: mov dword ptr [ebp - 4], ecx
741a16d3: mov eax, dword ptr [ebp - 4]
741a16d6: cmp dword ptr [eax + 0xc], 0
741a16da: je 0x741a16ed
741a16e0: mov eax, dword ptr [ebp - 4]
741a16e3: mov eax, dword ptr [eax + 0xc]
741a16e6: push eax
741a16e7: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a16ed: mov eax, dword ptr [ebp - 4]
741a16f0: cmp dword ptr [eax + 8], 0
741a16f4: je 0x741a1707
741a16fa: mov eax, dword ptr [ebp - 4]
741a16fd: mov eax, dword ptr [eax + 8]
741a1700: push eax
741a1701: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a1707: jmp 0x741a170c
741a170c: pop edi
741a170d: pop esi
741a170e: pop ebx
741a170f: leave 
741a1710: ret 
741a1711: push ebp
741a1712: mov ebp, esp
741a1714: sub esp, 0x28
741a1717: push ebx
741a1718: push esi
741a1719: push edi
741a171a: mov dword ptr [ebp - 0x28], ecx
741a171d: mov eax, dword ptr [ebp - 0x28]
741a1720: cmp dword ptr [eax + 0x10], 0
741a1724: je 0x741a1731
741a172a: xor eax, eax
741a172c: jmp 0x741a18c5
741a1731: push 0x105
741a1736: mov eax, dword ptr [ebp + 0xc]
741a1739: and eax, 0xffff
741a173e: push eax
741a173f: mov eax, dword ptr [ebp + 8]
741a1742: push eax
741a1743: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a1749: mov dword ptr [ebp - 8], eax
741a174c: cmp dword ptr [ebp - 8], 0
741a1750: je 0x741a17cb
741a1756: mov eax, dword ptr [ebp - 8]
741a1759: push eax
741a175a: mov eax, dword ptr [ebp + 8]
741a175d: push eax
741a175e: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a1764: mov dword ptr [ebp - 0xc], eax
741a1767: cmp dword ptr [ebp - 0xc], 0
741a176b: je 0x741a1795
741a1771: mov eax, dword ptr [ebp - 8]
741a1774: push eax
741a1775: mov eax, dword ptr [ebp + 8]
741a1778: push eax
741a1779: mov eax, dword ptr [ebp - 0xc]
741a177c: push eax
741a177d: call 0x741a65c9
741a1782: add esp, 0xc
741a1785: mov ecx, dword ptr [ebp - 0x28]
741a1788: mov dword ptr [ecx + 0x10], eax
741a178b: mov eax, dword ptr [ebp - 0xc]
741a178e: push eax
741a178f: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a1795: mov eax, dword ptr [ebp - 0x28]
741a1798: cmp dword ptr [eax + 0x10], 0
741a179c: jne 0x741a17a9
741a17a2: xor eax, eax
741a17a4: jmp 0x741a18c5
741a17a9: mov eax, dword ptr [ebp - 0x28]
741a17ac: mov eax, dword ptr [eax + 0x10]
741a17af: push eax
741a17b0: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a17b6: mov dword ptr [ebp - 0x10], eax
741a17b9: add dword ptr [ebp - 0x10], 4
741a17bd: mov eax, dword ptr [ebp - 0x10]
741a17c0: add eax, 0xe
741a17c3: mov dword ptr [ebp - 4], eax
741a17c6: jmp 0x741a18bd
741a17cb: mov dword ptr [ebp - 0x24], 0
741a17d2: push 2
741a17d4: mov eax, dword ptr [ebp + 0xc]
741a17d7: and eax, 0xffff
741a17dc: push eax
741a17dd: mov eax, dword ptr [ebp + 8]
741a17e0: push eax
741a17e1: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a17e7: mov dword ptr [ebp - 8], eax
741a17ea: cmp dword ptr [ebp - 8], 0
741a17ee: je 0x741a1805
741a17f4: mov eax, dword ptr [ebp - 8]
741a17f7: push eax
741a17f8: mov eax, dword ptr [ebp + 8]
741a17fb: push eax
741a17fc: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a1802: mov dword ptr [ebp - 0x24], eax
741a1805: cmp dword ptr [ebp - 0x24], 0
741a1809: jne 0x741a1816
741a180f: xor eax, eax
741a1811: jmp 0x741a18c5
741a1816: mov dword ptr [ebp - 0x14], 0
741a181d: mov eax, dword ptr [ebp - 8]
741a1820: push eax
741a1821: mov eax, dword ptr [ebp + 8]
741a1824: push eax
741a1825: call dword ptr [0x741c4490]   ; KERNEL32.dll!SizeofResource
741a182b: mov dword ptr [ebp - 0x1c], eax
741a182e: mov eax, dword ptr [ebp - 0x1c]
741a1831: push eax
741a1832: push 2
741a1834: call dword ptr [0x741c4494]   ; KERNEL32.dll!GlobalAlloc
741a183a: mov dword ptr [ebp - 0x18], eax
741a183d: cmp dword ptr [ebp - 0x18], 0
741a1841: je 0x741a185e
741a1847: mov eax, dword ptr [ebp - 0x24]
741a184a: push eax
741a184b: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a1851: mov dword ptr [ebp - 0x14], eax
741a1854: cmp dword ptr [ebp - 0x14], 0
741a1858: jne 0x741a186f
741a185e: mov eax, dword ptr [ebp - 0x24]
741a1861: push eax
741a1862: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a1868: xor eax, eax
741a186a: jmp 0x741a18c5
741a186f: mov eax, dword ptr [ebp - 0x18]
741a1872: push eax
741a1873: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a1879: mov dword ptr [ebp - 0x20], eax
741a187c: mov eax, dword ptr [ebp - 0x1c]
741a187f: push eax
741a1880: mov eax, dword ptr [ebp - 0x14]
741a1883: push eax
741a1884: mov eax, dword ptr [ebp - 0x20]
741a1887: push eax
741a1888: call 0x741a6fc2
741a188d: add esp, 0xc
741a1890: mov eax, dword ptr [ebp - 0x18]
741a1893: push eax
741a1894: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a189a: mov eax, dword ptr [ebp - 0x18]
741a189d: mov ecx, dword ptr [ebp - 0x28]
741a18a0: mov dword ptr [ecx + 0x10], eax
741a18a3: mov eax, dword ptr [ebp - 0x28]
741a18a6: mov eax, dword ptr [eax + 0x10]
741a18a9: push eax
741a18aa: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a18b0: mov dword ptr [ebp - 4], eax
741a18b3: mov eax, dword ptr [ebp - 0x24]
741a18b6: push eax
741a18b7: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a18bd: mov eax, dword ptr [ebp - 4]
741a18c0: jmp 0x741a18c5
741a18c5: pop edi
741a18c6: pop esi
741a18c7: pop ebx
741a18c8: leave 
741a18c9: ret 8
741a18cc: push ebp
741a18cd: mov ebp, esp
741a18cf: sub esp, 0x10
741a18d2: push ebx
741a18d3: push esi
741a18d4: push edi
741a18d5: mov dword ptr [ebp - 0x10], ecx
741a18d8: mov dword ptr [ebp - 0xc], 0
741a18df: mov eax, dword ptr [ebp - 0x10]
741a18e2: cmp dword ptr [eax + 8], 0
741a18e6: jne 0x741a18fd
741a18ec: mov eax, dword ptr [ebp + 8]
741a18ef: push eax
741a18f0: mov ecx, dword ptr [ebp - 0x10]
741a18f3: call 0x741a1aa4
741a18f8: jmp 0x741a19c0
741a18fd: mov eax, dword ptr [ebp + 8]
741a1900: push eax
741a1901: call 0x741a6b9b
741a1906: add esp, 4
741a1909: mov eax, dword ptr [ebp - 0x10]
741a190c: cmp dword ptr [eax + 0xc], 0
741a1910: je 0x741a1936
741a1916: push 0
741a1918: mov eax, dword ptr [ebp - 0x10]
741a191b: mov eax, dword ptr [eax + 0xc]
741a191e: push eax
741a191f: mov eax, dword ptr [ebp + 8]
741a1922: push eax
741a1923: call dword ptr [0x741c4430]   ; GDI32.dll!SelectPalette
741a1929: mov dword ptr [ebp - 0xc], eax
741a192c: mov eax, dword ptr [ebp + 8]
741a192f: push eax
741a1930: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a1936: mov eax, dword ptr [ebp + 8]
741a1939: push eax
741a193a: call dword ptr [0x741c43e8]   ; GDI32.dll!CreateCompatibleDC
741a1940: mov dword ptr [ebp - 8], eax
741a1943: mov eax, dword ptr [ebp - 0x10]
741a1946: mov eax, dword ptr [eax + 8]
741a1949: push eax
741a194a: mov eax, dword ptr [ebp - 8]
741a194d: push eax
741a194e: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a1954: mov dword ptr [ebp - 4], eax
741a1957: push 0xcc0020
741a195c: push 0
741a195e: push 0
741a1960: mov eax, dword ptr [ebp - 8]
741a1963: push eax
741a1964: mov eax, dword ptr [ebp - 0x10]
741a1967: mov eax, dword ptr [eax + 4]
741a196a: push eax
741a196b: mov eax, dword ptr [ebp - 0x10]
741a196e: mov eax, dword ptr [eax]
741a1970: push eax
741a1971: push 0
741a1973: push 0
741a1975: mov eax, dword ptr [ebp + 8]
741a1978: push eax
741a1979: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a197f: mov eax, dword ptr [ebp - 4]
741a1982: push eax
741a1983: mov eax, dword ptr [ebp - 8]
741a1986: push eax
741a1987: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a198d: mov eax, dword ptr [ebp - 8]
741a1990: push eax
741a1991: call dword ptr [0x741c43dc]   ; GDI32.dll!DeleteDC
741a1997: cmp dword ptr [ebp - 0xc], 0
741a199b: je 0x741a19bb
741a19a1: push 1
741a19a3: mov eax, dword ptr [ebp - 0xc]
741a19a6: push eax
741a19a7: mov eax, dword ptr [ebp + 8]
741a19aa: push eax
741a19ab: call dword ptr [0x741c4430]   ; GDI32.dll!SelectPalette
741a19b1: mov eax, dword ptr [ebp + 8]
741a19b4: push eax
741a19b5: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a19bb: jmp 0x741a19c0
741a19c0: pop edi
741a19c1: pop esi
741a19c2: pop ebx
741a19c3: leave 
741a19c4: ret 4
741a19c7: push ebp
741a19c8: mov ebp, esp
741a19ca: sub esp, 0x18
741a19cd: push ebx
741a19ce: push esi
741a19cf: push edi
741a19d0: mov dword ptr [ebp - 0x18], ecx
741a19d3: mov dword ptr [ebp - 0xc], 0
741a19da: push 0
741a19dc: call dword ptr [0x741c4598]   ; USER32.dll!GetDC
741a19e2: mov dword ptr [ebp - 0x10], eax
741a19e5: mov eax, dword ptr [ebp - 0x18]
741a19e8: cmp dword ptr [eax + 0xc], 0
741a19ec: je 0x741a1a12
741a19f2: push 0
741a19f4: mov eax, dword ptr [ebp - 0x18]
741a19f7: mov eax, dword ptr [eax + 0xc]
741a19fa: push eax
741a19fb: mov eax, dword ptr [ebp - 0x10]
741a19fe: push eax
741a19ff: call dword ptr [0x741c4430]   ; GDI32.dll!SelectPalette
741a1a05: mov dword ptr [ebp - 0xc], eax
741a1a08: mov eax, dword ptr [ebp - 0x10]
741a1a0b: push eax
741a1a0c: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a1a12: mov eax, dword ptr [ebp + 8]
741a1a15: mov dword ptr [ebp - 4], eax
741a1a18: mov eax, dword ptr [ebp - 4]
741a1a1b: push eax
741a1a1c: call 0x741a6bd3
741a1a21: add esp, 4
741a1a24: mov dword ptr [ebp - 8], eax
741a1a27: push 0
741a1a29: mov eax, dword ptr [ebp + 8]
741a1a2c: push eax
741a1a2d: mov eax, dword ptr [ebp - 8]
741a1a30: push eax
741a1a31: push 4
741a1a33: mov eax, dword ptr [ebp - 4]
741a1a36: push eax
741a1a37: mov eax, dword ptr [ebp - 0x10]
741a1a3a: push eax
741a1a3b: call dword ptr [0x741c43ec]   ; GDI32.dll!CreateDIBitmap
741a1a41: mov dword ptr [ebp - 0x14], eax
741a1a44: cmp dword ptr [ebp - 0x14], 0
741a1a48: je 0x741a1a65
741a1a4e: mov eax, dword ptr [ebp - 4]
741a1a51: mov eax, dword ptr [eax + 4]
741a1a54: mov ecx, dword ptr [ebp - 0x18]
741a1a57: mov dword ptr [ecx], eax
741a1a59: mov eax, dword ptr [ebp - 4]
741a1a5c: mov eax, dword ptr [eax + 8]
741a1a5f: mov ecx, dword ptr [ebp - 0x18]
741a1a62: mov dword ptr [ecx + 4], eax
741a1a65: cmp dword ptr [ebp - 0xc], 0
741a1a69: je 0x741a1a89
741a1a6f: push 1
741a1a71: mov eax, dword ptr [ebp - 0xc]
741a1a74: push eax
741a1a75: mov eax, dword ptr [ebp - 0x10]
741a1a78: push eax
741a1a79: call dword ptr [0x741c4430]   ; GDI32.dll!SelectPalette
741a1a7f: mov eax, dword ptr [ebp - 0x10]
741a1a82: push eax
741a1a83: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a1a89: mov eax, dword ptr [ebp - 0x10]
741a1a8c: push eax
741a1a8d: push 0
741a1a8f: call dword ptr [0x741c4594]   ; USER32.dll!ReleaseDC
741a1a95: mov eax, dword ptr [ebp - 0x14]
741a1a98: jmp 0x741a1a9d
741a1a9d: pop edi
741a1a9e: pop esi
741a1a9f: pop ebx
741a1aa0: leave 
741a1aa1: ret 4
741a1aa4: push ebp
741a1aa5: mov ebp, esp
741a1aa7: sub esp, 4
741a1aaa: push ebx
741a1aab: push esi
741a1aac: push edi
741a1aad: mov dword ptr [ebp - 4], ecx
741a1ab0: mov eax, dword ptr [ebp + 8]
741a1ab3: push eax
741a1ab4: call 0x741a6b9b
741a1ab9: add esp, 4
741a1abc: jmp 0x741a1ac1
741a1ac1: pop edi
741a1ac2: pop esi
741a1ac3: pop ebx
741a1ac4: leave 
741a1ac5: ret 4
741a1ac8: int3 
741a1ac9: int3 
741a1aca: int3 
741a1acb: int3 
741a1acc: int3 
741a1acd: int3 
741a1ace: int3 
741a1acf: int3 
741a1ad0: push ebp
741a1ad1: mov ebp, esp
741a1ad3: sub esp, 4
741a1ad6: push ebx
741a1ad7: push esi
741a1ad8: push edi
741a1ad9: mov dword ptr [ebp - 4], ecx
741a1adc: mov eax, dword ptr [ebp - 4]
741a1adf: mov eax, dword ptr [eax + 0x270]
741a1ae5: jmp 0x741a1aea
741a1aea: pop edi
741a1aeb: pop esi
741a1aec: pop ebx
741a1aed: leave 
741a1aee: ret 
741a1aef: int3 
741a1af0: push ebp
741a1af1: mov ebp, esp
741a1af3: sub esp, 4
741a1af6: push ebx
741a1af7: push esi
741a1af8: push edi
741a1af9: mov dword ptr [ebp - 4], ecx
741a1afc: mov eax, dword ptr [ebp - 4]
741a1aff: mov dword ptr [eax], 1
741a1b05: mov eax, dword ptr [ebp - 4]
741a1b08: mov dword ptr [eax + 4], 0
741a1b0f: mov eax, dword ptr [ebp - 4]
741a1b12: mov dword ptr [eax + 0x18], 0
741a1b19: mov eax, dword ptr [ebp - 4]
741a1b1c: add eax, 8
741a1b1f: push eax
741a1b20: call dword ptr [0x741c45a8]   ; USER32.dll!SetRectEmpty
741a1b26: jmp 0x741a1b2b
741a1b2b: pop edi
741a1b2c: pop esi
741a1b2d: pop ebx
741a1b2e: leave 
741a1b2f: ret 
741a1b30: push ebp
741a1b31: mov ebp, esp
741a1b33: push -1
741a1b35: push 0x741a1cca
741a1b3a: mov eax, dword ptr fs:[0]
741a1b40: push eax
741a1b41: mov dword ptr fs:[0], esp
741a1b48: sub esp, 0x14
741a1b4b: push ebx
741a1b4c: push esi
741a1b4d: push edi
741a1b4e: mov dword ptr [ebp - 0x20], ecx
741a1b51: mov ecx, dword ptr [ebp - 0x20]
741a1b54: call 0x741a1af0
741a1b59: push 4
741a1b5b: call 0x741b6150
741a1b60: add esp, 4
741a1b63: mov dword ptr [ebp - 0x10], eax
741a1b66: mov dword ptr [ebp - 4], 0
741a1b6d: cmp dword ptr [ebp - 0x10], 0
741a1b71: je 0x741a1b9b
741a1b77: mov eax, dword ptr [ebp + 0x18]
741a1b7a: push eax
741a1b7b: mov eax, dword ptr [ebp + 0x14]
741a1b7e: push eax
741a1b7f: push 0
741a1b81: push 1
741a1b83: mov eax, dword ptr [ebp + 0x10]
741a1b86: push eax
741a1b87: mov eax, dword ptr [ebp + 8]
741a1b8a: push eax
741a1b8b: mov ecx, dword ptr [ebp - 0x10]
741a1b8e: call 0x741ae3bf
741a1b93: mov dword ptr [ebp - 0x14], eax
741a1b96: jmp 0x741a1ba2
741a1b9b: mov dword ptr [ebp - 0x14], 0
741a1ba2: mov dword ptr [ebp - 4], 0xffffffff
741a1ba9: mov eax, dword ptr [ebp - 0x14]
741a1bac: mov ecx, dword ptr [ebp - 0x20]
741a1baf: mov dword ptr [ecx + 4], eax
741a1bb2: mov eax, dword ptr [ebp - 0x20]
741a1bb5: cmp dword ptr [eax + 4], 0
741a1bb9: je 0x741a1bd1
741a1bbf: mov ecx, 0x741c15c8
741a1bc4: call 0x741a1ec0
741a1bc9: test eax, eax
741a1bcb: jne 0x741a1c1e
741a1bd1: mov eax, dword ptr [ebp - 0x20]
741a1bd4: mov dword ptr [eax], 0
741a1bda: mov eax, dword ptr [ebp - 0x20]
741a1bdd: cmp dword ptr [eax + 4], 0
741a1be1: je 0x741a1c19
741a1be7: mov eax, dword ptr [ebp - 0x20]
741a1bea: mov eax, dword ptr [eax + 4]
741a1bed: mov dword ptr [ebp - 0x1c], eax
741a1bf0: mov eax, dword ptr [ebp - 0x1c]
741a1bf3: mov dword ptr [ebp - 0x18], eax
741a1bf6: cmp dword ptr [ebp - 0x18], 0
741a1bfa: je 0x741a1c0f
741a1c00: push 1
741a1c02: mov ecx, dword ptr [ebp - 0x18]
741a1c05: call 0x741a1e00
741a1c0a: jmp 0x741a1c0f
741a1c0f: mov eax, dword ptr [ebp - 0x20]
741a1c12: mov dword ptr [eax + 4], 0
741a1c19: jmp 0x741a1cb5
741a1c1e: mov eax, dword ptr [ebp + 0x1c]
741a1c21: mov eax, dword ptr [eax]
741a1c23: mov ecx, dword ptr [ebp - 0x20]
741a1c26: mov dword ptr [ecx + 8], eax
741a1c29: mov eax, dword ptr [ebp + 0x1c]
741a1c2c: mov eax, dword ptr [eax + 4]
741a1c2f: mov ecx, dword ptr [ebp - 0x20]
741a1c32: mov dword ptr [ecx + 0xc], eax
741a1c35: mov eax, dword ptr [ebp - 0x20]
741a1c38: mov ecx, dword ptr [eax + 4]
741a1c3b: call 0x741a1e40
741a1c40: movzx eax, ax
741a1c43: mov ecx, dword ptr [ebp - 0x20]
741a1c46: add eax, dword ptr [ecx + 8]
741a1c49: mov ecx, dword ptr [ebp - 0x20]
741a1c4c: mov dword ptr [ecx + 0x10], eax
741a1c4f: mov eax, dword ptr [ebp - 0x20]
741a1c52: mov ecx, dword ptr [eax + 4]
741a1c55: call 0x741a1e60
741a1c5a: movzx eax, ax
741a1c5d: mov ecx, dword ptr [ebp - 0x20]
741a1c60: add eax, dword ptr [ecx + 0xc]
741a1c63: mov ecx, dword ptr [ebp - 0x20]
741a1c66: mov dword ptr [ecx + 0x14], eax
741a1c69: cmp dword ptr [ebp + 0xc], 0
741a1c6d: je 0x741a1c98
741a1c73: mov eax, dword ptr [ebp + 0xc]
741a1c76: push eax
741a1c77: call dword ptr [0x741c45b4]   ; USER32.dll!IsWindow
741a1c7d: test eax, eax
741a1c7f: jne 0x741a1c98
741a1c85: mov eax, dword ptr [ebp - 0x20]
741a1c88: mov dword ptr [eax], 0
741a1c8e: jmp 0x741a1cb5
741a1c93: jmp 0x741a1ca1
741a1c98: mov eax, dword ptr [ebp + 0xc]
741a1c9b: mov ecx, dword ptr [ebp - 0x20]
741a1c9e: mov dword ptr [ecx + 0x18], eax
741a1ca1: mov eax, dword ptr [ebp - 0x20]
741a1ca4: add eax, 8
741a1ca7: push eax
741a1ca8: mov ecx, dword ptr [ebp - 0x20]
741a1cab: call 0x741a1d30
741a1cb0: jmp 0x741a1cb5
741a1cb5: mov eax, dword ptr [ebp - 0x20]
741a1cb8: jmp 0x741a1cd4
741a1cbd: mov eax, dword ptr [ebp - 0x10]
741a1cc0: push eax
741a1cc1: call 0x741b6140
741a1cc6: add esp, 4
741a1cc9: ret 
741a1cca: mov eax, 0x741bdb78
741a1ccf: jmp 0x741b5f10
741a1cd4: mov ecx, dword ptr [ebp - 0xc]
741a1cd7: mov dword ptr fs:[0], ecx
741a1cde: pop edi
741a1cdf: pop esi
741a1ce0: pop ebx
741a1ce1: leave 
741a1ce2: ret 0x18
741a1ce5: push ebp
741a1ce6: mov ebp, esp
741a1ce8: sub esp, 0xc
741a1ceb: push ebx
741a1cec: push esi
741a1ced: push edi
741a1cee: mov dword ptr [ebp - 0xc], ecx
741a1cf1: mov eax, dword ptr [ebp - 0xc]
741a1cf4: cmp dword ptr [eax + 4], 0
741a1cf8: je 0x741a1d26
741a1cfe: mov eax, dword ptr [ebp - 0xc]
741a1d01: mov eax, dword ptr [eax + 4]
741a1d04: mov dword ptr [ebp - 8], eax
741a1d07: mov eax, dword ptr [ebp - 8]
741a1d0a: mov dword ptr [ebp - 4], eax
741a1d0d: cmp dword ptr [ebp - 4], 0
741a1d11: je 0x741a1d26
741a1d17: push 1
741a1d19: mov ecx, dword ptr [ebp - 4]
741a1d1c: call 0x741a1e00
741a1d21: jmp 0x741a1d26
741a1d26: jmp 0x741a1d2b
741a1d2b: pop edi
741a1d2c: pop esi
741a1d2d: pop ebx
741a1d2e: leave 
741a1d2f: ret 
741a1d30: push ebp
741a1d31: mov ebp, esp
741a1d33: push -1
741a1d35: push 0x741a1de2
741a1d3a: mov eax, dword ptr fs:[0]
741a1d40: push eax
741a1d41: mov dword ptr fs:[0], esp
741a1d48: sub esp, 0xc
741a1d4b: push ebx
741a1d4c: push esi
741a1d4d: push edi
741a1d4e: mov dword ptr [ebp - 0x18], ecx
741a1d51: lea ecx, [ebp - 0x14]
741a1d54: call 0x741a1e80
741a1d59: mov dword ptr [ebp - 4], 0
741a1d60: mov eax, dword ptr [ebp - 0x18]
741a1d63: mov eax, dword ptr [eax + 0x18]
741a1d66: push eax
741a1d67: lea ecx, [ebp - 0x14]
741a1d6a: call 0x741a89c0
741a1d6f: mov dword ptr [ebp - 0x10], eax
741a1d72: mov eax, dword ptr [ebp + 8]
741a1d75: mov eax, dword ptr [eax + 4]
741a1d78: mov ecx, dword ptr [ebp - 0x18]
741a1d7b: sub eax, dword ptr [ecx + 0xc]
741a1d7e: push eax
741a1d7f: mov eax, dword ptr [ebp + 8]
741a1d82: mov eax, dword ptr [eax]
741a1d84: mov ecx, dword ptr [ebp - 0x18]
741a1d87: sub eax, dword ptr [ecx + 8]
741a1d8a: push eax
741a1d8b: mov eax, dword ptr [ebp + 8]
741a1d8e: mov eax, dword ptr [eax + 0xc]
741a1d91: mov ecx, dword ptr [ebp + 8]
741a1d94: sub eax, dword ptr [ecx + 4]
741a1d97: push eax
741a1d98: mov eax, dword ptr [ebp + 8]
741a1d9b: mov eax, dword ptr [eax + 8]
741a1d9e: mov ecx, dword ptr [ebp + 8]
741a1da1: sub eax, dword ptr [ecx]
741a1da3: push eax
741a1da4: mov eax, dword ptr [ebp + 8]
741a1da7: mov eax, dword ptr [eax + 4]
741a1daa: push eax
741a1dab: mov eax, dword ptr [ebp + 8]
741a1dae: mov eax, dword ptr [eax]
741a1db0: push eax
741a1db1: mov eax, dword ptr [ebp - 0x10]
741a1db4: push eax
741a1db5: mov eax, dword ptr [ebp - 0x18]
741a1db8: mov ecx, dword ptr [eax + 4]
741a1dbb: call 0x741af695
741a1dc0: lea ecx, [ebp - 0x14]
741a1dc3: call 0x741a8a53
741a1dc8: mov dword ptr [ebp - 4], 0xffffffff
741a1dcf: call 0x741a1dd9
741a1dd4: jmp 0x741a1dec
741a1dd9: lea ecx, [ebp - 0x14]
741a1ddc: call 0x741a1ea0
741a1de1: ret 
741a1de2: mov eax, 0x741bdba0
741a1de7: jmp 0x741b5f10
741a1dec: mov eax, dword ptr [ebp - 0xc]
741a1def: mov dword ptr fs:[0], eax
741a1df5: pop edi
741a1df6: pop esi
741a1df7: pop ebx
741a1df8: leave 
741a1df9: ret 4
741a1dfc: int3 
741a1dfd: int3 
741a1dfe: int3 
741a1dff: int3 
741a1e00: push ebp
741a1e01: mov ebp, esp
741a1e03: sub esp, 4
741a1e06: push ebx
741a1e07: push esi
741a1e08: push edi
741a1e09: mov dword ptr [ebp - 4], ecx
741a1e0c: mov ecx, dword ptr [ebp - 4]
741a1e0f: call 0x741ae4f3
741a1e14: test byte ptr [ebp + 8], 1
741a1e18: je 0x741a1e2a
741a1e1e: mov eax, dword ptr [ebp - 4]
741a1e21: push eax
741a1e22: call 0x741b6140
741a1e27: add esp, 4
741a1e2a: mov eax, dword ptr [ebp - 4]
741a1e2d: jmp 0x741a1e32
741a1e32: pop edi
741a1e33: pop esi
741a1e34: pop ebx
741a1e35: leave 
741a1e36: ret 4
741a1e39: int3 
741a1e3a: int3 
741a1e3b: int3 
741a1e3c: int3 
741a1e3d: int3 
741a1e3e: int3 
741a1e3f: int3 
741a1e40: push ebp
741a1e41: mov ebp, esp
741a1e43: sub esp, 4
741a1e46: push ebx
741a1e47: push esi
741a1e48: push edi
741a1e49: mov dword ptr [ebp - 4], ecx
741a1e4c: mov eax, dword ptr [ebp - 4]
741a1e4f: mov eax, dword ptr [eax]
741a1e51: mov ax, word ptr [eax + 0x12]
741a1e55: jmp 0x741a1e5a
741a1e5a: pop edi
741a1e5b: pop esi
741a1e5c: pop ebx
741a1e5d: leave 
741a1e5e: ret 
741a1e5f: int3 
741a1e60: push ebp
741a1e61: mov ebp, esp
741a1e63: sub esp, 4
741a1e66: push ebx
741a1e67: push esi
741a1e68: push edi
741a1e69: mov dword ptr [ebp - 4], ecx
741a1e6c: mov eax, dword ptr [ebp - 4]
741a1e6f: mov eax, dword ptr [eax]
741a1e71: mov ax, word ptr [eax + 0x14]
741a1e75: jmp 0x741a1e7a
741a1e7a: pop edi
741a1e7b: pop esi
741a1e7c: pop ebx
741a1e7d: leave 
741a1e7e: ret 
741a1e7f: int3 
741a1e80: push ebp
741a1e81: mov ebp, esp
741a1e83: sub esp, 4
741a1e86: push ebx
741a1e87: push esi
741a1e88: push edi
741a1e89: mov dword ptr [ebp - 4], ecx
741a1e8c: jmp 0x741a1e91
741a1e91: mov eax, dword ptr [ebp - 4]
741a1e94: pop edi
741a1e95: pop esi
741a1e96: pop ebx
741a1e97: leave 
741a1e98: ret 
741a1e99: int3 
741a1e9a: int3 
741a1e9b: int3 
741a1e9c: int3 
741a1e9d: int3 
741a1e9e: int3 
741a1e9f: int3 
741a1ea0: push ebp
741a1ea1: mov ebp, esp
741a1ea3: sub esp, 4
741a1ea6: push ebx
741a1ea7: push esi
741a1ea8: push edi
741a1ea9: mov dword ptr [ebp - 4], ecx
741a1eac: jmp 0x741a1eb1
741a1eb1: pop edi
741a1eb2: pop esi
741a1eb3: pop ebx
741a1eb4: leave 
741a1eb5: ret 
741a1eb6: int3 
741a1eb7: int3 
741a1eb8: int3 
741a1eb9: int3 
741a1eba: int3 
741a1ebb: int3 
741a1ebc: int3 
741a1ebd: int3 
741a1ebe: int3 
741a1ebf: int3 
741a1ec0: push ebp
741a1ec1: mov ebp, esp
741a1ec3: sub esp, 4
741a1ec6: push ebx
741a1ec7: push esi
741a1ec8: push edi
741a1ec9: mov dword ptr [ebp - 4], ecx
741a1ecc: mov eax, dword ptr [ebp - 4]
741a1ecf: mov eax, dword ptr [eax + 0x10d]
741a1ed5: jmp 0x741a1eda
741a1eda: pop edi
741a1edb: pop esi
741a1edc: pop ebx
741a1edd: leave 
741a1ede: ret 
741a1edf: int3 
741a1ee0: push ebp
741a1ee1: mov ebp, esp
741a1ee3: sub esp, 8
741a1ee6: push ebx
741a1ee7: push esi
741a1ee8: push edi
741a1ee9: mov dword ptr [ebp - 8], ecx
741a1eec: mov eax, dword ptr [ebp - 8]
741a1eef: mov dword ptr [eax], 1
741a1ef5: mov eax, dword ptr [ebp - 8]
741a1ef8: mov dword ptr [eax + 4], 0
741a1eff: mov eax, dword ptr [ebp - 8]
741a1f02: mov word ptr [eax + 0xc], 0
741a1f08: mov eax, dword ptr [ebp - 8]
741a1f0b: mov word ptr [eax + 0xe], 0
741a1f11: mov eax, dword ptr [ebp - 8]
741a1f14: mov word ptr [eax + 0x10], 0
741a1f1a: mov eax, dword ptr [ebp - 8]
741a1f1d: mov dword ptr [eax + 0x12], 1
741a1f24: mov eax, dword ptr [ebp - 8]
741a1f27: add eax, 0x16
741a1f2a: push eax
741a1f2b: call dword ptr [0x741c45a8]   ; USER32.dll!SetRectEmpty
741a1f31: mov eax, dword ptr [ebp - 8]
741a1f34: mov dword ptr [eax + 0x2e], 0
741a1f3b: mov eax, dword ptr [ebp - 8]
741a1f3e: mov dword ptr [eax + 0x26], 0
741a1f45: mov eax, dword ptr [ebp - 8]
741a1f48: mov dword ptr [eax + 0x3a], 0
741a1f4f: mov eax, dword ptr [ebp - 8]
741a1f52: mov dword ptr [eax + 0x2a], 0
741a1f59: mov eax, dword ptr [ebp - 8]
741a1f5c: mov dword ptr [eax + 0x3e], 0
741a1f63: mov eax, dword ptr [ebp - 8]
741a1f66: mov dword ptr [eax + 0x32], 0
741a1f6d: mov eax, dword ptr [ebp - 8]
741a1f70: mov dword ptr [eax + 0x42], 0
741a1f77: mov eax, dword ptr [ebp - 8]
741a1f7a: mov dword ptr [eax + 0x36], 0
741a1f81: mov eax, dword ptr [ebp - 8]
741a1f84: mov word ptr [eax + 0x46], 0
741a1f8a: mov eax, dword ptr [ebp - 8]
741a1f8d: mov word ptr [eax + 0x48], 0xffff
741a1f93: mov eax, dword ptr [ebp - 8]
741a1f96: mov word ptr [eax + 0x4a], 0xffff
741a1f9c: mov eax, dword ptr [ebp - 8]
741a1f9f: mov word ptr [eax + 0x50], 0xffff
741a1fa5: mov dword ptr [ebp - 4], 0
741a1fac: jmp 0x741a1fb4
741a1fb1: inc dword ptr [ebp - 4]
741a1fb4: cmp dword ptr [ebp - 4], 0x19
741a1fb8: jge 0x741a1fe5
741a1fbe: mov eax, dword ptr [ebp - 4]
741a1fc1: shl eax, 4
741a1fc4: mov ecx, dword ptr [ebp - 8]
741a1fc7: mov dword ptr [eax + ecx + 0x53], 0
741a1fcf: mov eax, dword ptr [ebp - 4]
741a1fd2: shl eax, 4
741a1fd5: mov ecx, dword ptr [ebp - 8]
741a1fd8: mov dword ptr [eax + ecx + 0x57], 0
741a1fe0: jmp 0x741a1fb1
741a1fe5: mov eax, dword ptr [ebp - 8]
741a1fe8: mov dword ptr [eax + 0x4c], 0
741a1fef: mov eax, dword ptr [ebp - 8]
741a1ff2: mov dword ptr [eax + 8], 0
741a1ff9: jmp 0x741a1ffe
741a1ffe: pop edi
741a1fff: pop esi
741a2000: pop ebx
741a2001: leave 
741a2002: ret 
741a2003: push ebp
741a2004: mov ebp, esp
741a2006: push -1
741a2008: push 0x741a2662
741a200d: mov eax, dword ptr fs:[0]
741a2013: push eax
741a2014: mov dword ptr fs:[0], esp
741a201b: sub esp, 0x7c
741a201e: push ebx
741a201f: push esi
741a2020: push edi
741a2021: mov dword ptr [ebp - 0x88], ecx
741a2027: mov ecx, dword ptr [ebp - 0x88]
741a202d: add ecx, 0x52
741a2030: call 0x741a1e80
741a2035: mov dword ptr [ebp - 4], 0
741a203c: mov dword ptr [ebp - 0x24], 1
741a2043: mov ecx, dword ptr [ebp - 0x88]
741a2049: call 0x741a1ee0
741a204e: mov eax, dword ptr [ebp + 8]
741a2051: mov ecx, dword ptr [ebp - 0x88]
741a2057: mov dword ptr [ecx + 8], eax
741a205a: mov eax, dword ptr [ebp + 0x24]
741a205d: push eax
741a205e: mov eax, dword ptr [ebp + 0x20]
741a2061: push eax
741a2062: mov eax, dword ptr [ebp + 8]
741a2065: push eax
741a2066: mov ecx, dword ptr [ebp - 0x88]
741a206c: call 0x741a2ed1
741a2071: mov dword ptr [ebp - 0x24], eax
741a2074: cmp dword ptr [ebp - 0x24], 0
741a2078: jne 0x741a208f
741a207e: mov eax, dword ptr [ebp - 0x88]
741a2084: mov dword ptr [eax], 0
741a208a: jmp 0x741a260d
741a208f: push 0
741a2091: mov ecx, dword ptr [ebp - 0x88]
741a2097: call 0x741a3145
741a209c: push 4
741a209e: call 0x741b6150
741a20a3: add esp, 4
741a20a6: mov dword ptr [ebp - 0x28], eax
741a20a9: mov byte ptr [ebp - 4], 1
741a20ad: cmp dword ptr [ebp - 0x28], 0
741a20b1: je 0x741a20df
741a20b7: mov eax, dword ptr [ebp + 0x28]
741a20ba: push eax
741a20bb: mov eax, dword ptr [ebp + 0x1c]
741a20be: push eax
741a20bf: mov eax, dword ptr [ebp + 0x18]
741a20c2: push eax
741a20c3: mov eax, dword ptr [ebp + 0x14]
741a20c6: push eax
741a20c7: mov eax, dword ptr [ebp + 0x10]
741a20ca: push eax
741a20cb: mov eax, dword ptr [ebp + 8]
741a20ce: push eax
741a20cf: mov ecx, dword ptr [ebp - 0x28]
741a20d2: call 0x741ae3bf
741a20d7: mov dword ptr [ebp - 0x2c], eax
741a20da: jmp 0x741a20e6
741a20df: mov dword ptr [ebp - 0x2c], 0
741a20e6: mov byte ptr [ebp - 4], 0
741a20ea: mov eax, dword ptr [ebp - 0x2c]
741a20ed: mov ecx, dword ptr [ebp - 0x88]
741a20f3: mov dword ptr [ecx + 4], eax
741a20f6: mov eax, dword ptr [ebp - 0x88]
741a20fc: cmp dword ptr [eax + 4], 0
741a2100: je 0x741a2118
741a2106: mov ecx, 0x741c15c8
741a210b: call 0x741a1ec0
741a2110: test eax, eax
741a2112: jne 0x741a2171
741a2118: mov eax, dword ptr [ebp - 0x88]
741a211e: mov dword ptr [eax], 0
741a2124: mov eax, dword ptr [ebp - 0x88]
741a212a: cmp dword ptr [eax + 4], 0
741a212e: je 0x741a216c
741a2134: mov eax, dword ptr [ebp - 0x88]
741a213a: mov eax, dword ptr [eax + 4]
741a213d: mov dword ptr [ebp - 0x34], eax
741a2140: mov eax, dword ptr [ebp - 0x34]
741a2143: mov dword ptr [ebp - 0x30], eax
741a2146: cmp dword ptr [ebp - 0x30], 0
741a214a: je 0x741a215f
741a2150: push 1
741a2152: mov ecx, dword ptr [ebp - 0x30]
741a2155: call 0x741a1e00
741a215a: jmp 0x741a215f
741a215f: mov eax, dword ptr [ebp - 0x88]
741a2165: mov dword ptr [eax + 4], 0
741a216c: jmp 0x741a260d
741a2171: mov eax, dword ptr [ebp - 0x88]
741a2177: mov ecx, dword ptr [eax + 4]
741a217a: call 0x741a1e40
741a217f: mov ecx, dword ptr [ebp - 0x88]
741a2185: mov word ptr [ecx + 0xc], ax
741a2189: mov eax, dword ptr [ebp - 0x88]
741a218f: mov ecx, dword ptr [eax + 4]
741a2192: call 0x741a1e60
741a2197: mov ecx, dword ptr [ebp - 0x88]
741a219d: mov word ptr [ecx + 0xe], ax
741a21a1: cmp dword ptr [ebp + 0xc], 0
741a21a5: je 0x741a21c7
741a21ab: mov eax, dword ptr [ebp + 0xc]
741a21ae: push eax
741a21af: call dword ptr [0x741c45b4]   ; USER32.dll!IsWindow
741a21b5: test eax, eax
741a21b7: jne 0x741a21c7
741a21bd: jmp 0x741a260d
741a21c2: jmp 0x741a21d3
741a21c7: mov eax, dword ptr [ebp + 0xc]
741a21ca: mov ecx, dword ptr [ebp - 0x88]
741a21d0: mov dword ptr [ecx + 0x36], eax
741a21d3: push -1
741a21d5: push -1
741a21d7: mov eax, dword ptr [ebp - 0x88]
741a21dd: xor ecx, ecx
741a21df: mov cx, word ptr [eax + 0xe]
741a21e3: inc ecx
741a21e4: neg ecx
741a21e6: push ecx
741a21e7: mov eax, dword ptr [ebp - 0x88]
741a21ed: xor ecx, ecx
741a21ef: mov cx, word ptr [eax + 0xc]
741a21f3: inc ecx
741a21f4: neg ecx
741a21f6: push ecx
741a21f7: mov eax, dword ptr [ebp - 0x88]
741a21fd: add eax, 0x16
741a2200: push eax
741a2201: call dword ptr [0x741c45b0]   ; USER32.dll!SetRect
741a2207: mov ecx, dword ptr [ebp - 0x88]
741a220d: add ecx, 0x52
741a2210: call 0x741a35c0
741a2215: mov dword ptr [ebp - 0x14], eax
741a2218: mov dword ptr [ebp - 0x10], 0
741a221f: mov dword ptr [ebp - 0x20], 0
741a2226: mov dword ptr [ebp - 0x18], 0
741a222d: mov dword ptr [ebp - 0x1c], 0
741a2234: push 0x11
741a2236: call 0x741b6150
741a223b: add esp, 4
741a223e: mov dword ptr [ebp - 0x3c], eax
741a2241: mov byte ptr [ebp - 4], 2
741a2245: cmp dword ptr [ebp - 0x3c], 0
741a2249: je 0x741a2267
741a224f: mov eax, dword ptr [ebp + 0xc]
741a2252: push eax
741a2253: mov eax, dword ptr [ebp - 0x14]
741a2256: push eax
741a2257: mov ecx, dword ptr [ebp - 0x3c]
741a225a: call 0x741a35e0
741a225f: mov dword ptr [ebp - 0x40], eax
741a2262: jmp 0x741a226e
741a2267: mov dword ptr [ebp - 0x40], 0
741a226e: mov byte ptr [ebp - 4], 0
741a2272: mov eax, dword ptr [ebp - 0x40]
741a2275: mov ecx, dword ptr [ebp - 0x88]
741a227b: mov dword ptr [ecx + 0x26], eax
741a227e: mov eax, dword ptr [ebp - 0x88]
741a2284: cmp dword ptr [eax + 0x26], 0
741a2288: je 0x741a2478
741a228e: push 0x11
741a2290: call 0x741b6150
741a2295: add esp, 4
741a2298: mov dword ptr [ebp - 0x48], eax
741a229b: mov byte ptr [ebp - 4], 3
741a229f: cmp dword ptr [ebp - 0x48], 0
741a22a3: je 0x741a22c1
741a22a9: mov eax, dword ptr [ebp + 0xc]
741a22ac: push eax
741a22ad: mov eax, dword ptr [ebp - 0x14]
741a22b0: push eax
741a22b1: mov ecx, dword ptr [ebp - 0x48]
741a22b4: call 0x741a35e0
741a22b9: mov dword ptr [ebp - 0x4c], eax
741a22bc: jmp 0x741a22c8
741a22c1: mov dword ptr [ebp - 0x4c], 0
741a22c8: mov byte ptr [ebp - 4], 0
741a22cc: mov eax, dword ptr [ebp - 0x4c]
741a22cf: mov ecx, dword ptr [ebp - 0x88]
741a22d5: mov dword ptr [ecx + 0x2a], eax
741a22d8: mov eax, dword ptr [ebp - 0x88]
741a22de: cmp dword ptr [eax + 0x2a], 0
741a22e2: jne 0x741a22f4
741a22e8: mov dword ptr [ebp - 0x44], 1
741a22ef: jmp 0x741a22fb
741a22f4: mov dword ptr [ebp - 0x44], 0
741a22fb: mov eax, dword ptr [ebp - 0x44]
741a22fe: mov dword ptr [ebp - 0x70], eax
741a2301: cmp dword ptr [ebp - 0x70], 0
741a2305: jne 0x741a2478
741a230b: push 0x11
741a230d: call 0x741b6150
741a2312: add esp, 4
741a2315: mov dword ptr [ebp - 0x54], eax
741a2318: mov byte ptr [ebp - 4], 4
741a231c: cmp dword ptr [ebp - 0x54], 0
741a2320: je 0x741a2344
741a2326: mov eax, dword ptr [ebp - 0x88]
741a232c: mov eax, dword ptr [eax + 0x36]
741a232f: push eax
741a2330: mov eax, dword ptr [ebp - 0x14]
741a2333: push eax
741a2334: mov ecx, dword ptr [ebp - 0x54]
741a2337: call 0x741a35e0
741a233c: mov dword ptr [ebp - 0x58], eax
741a233f: jmp 0x741a234b
741a2344: mov dword ptr [ebp - 0x58], 0
741a234b: mov byte ptr [ebp - 4], 0
741a234f: mov eax, dword ptr [ebp - 0x58]
741a2352: mov ecx, dword ptr [ebp - 0x88]
741a2358: mov dword ptr [ecx + 0x32], eax
741a235b: mov eax, dword ptr [ebp - 0x88]
741a2361: cmp dword ptr [eax + 0x32], 0
741a2365: jne 0x741a2377
741a236b: mov dword ptr [ebp - 0x50], 1
741a2372: jmp 0x741a237e
741a2377: mov dword ptr [ebp - 0x50], 0
741a237e: mov eax, dword ptr [ebp - 0x50]
741a2381: mov dword ptr [ebp - 0x74], eax
741a2384: cmp dword ptr [ebp - 0x74], 0
741a2388: jne 0x741a2478
741a238e: mov eax, dword ptr [ebp + 0xc]
741a2391: push eax
741a2392: mov ecx, dword ptr [ebp - 0x88]
741a2398: add ecx, 0x52
741a239b: call 0x741a89c0
741a23a0: mov dword ptr [ebp - 0x10], eax
741a23a3: cmp dword ptr [ebp - 0x10], 0
741a23a7: jne 0x741a23b9
741a23ad: mov dword ptr [ebp - 0x5c], 1
741a23b4: jmp 0x741a23c0
741a23b9: mov dword ptr [ebp - 0x5c], 0
741a23c0: mov eax, dword ptr [ebp - 0x5c]
741a23c3: mov dword ptr [ebp - 0x78], eax
741a23c6: cmp dword ptr [ebp - 0x78], 0
741a23ca: jne 0x741a2478
741a23d0: mov ecx, dword ptr [ebp - 0x88]
741a23d6: call 0x741a37e0
741a23db: test eax, eax
741a23dd: jne 0x741a23ef
741a23e3: mov dword ptr [ebp - 0x60], 1
741a23ea: jmp 0x741a23f6
741a23ef: mov dword ptr [ebp - 0x60], 0
741a23f6: mov eax, dword ptr [ebp - 0x60]
741a23f9: mov dword ptr [ebp - 0x7c], eax
741a23fc: cmp dword ptr [ebp - 0x7c], 0
741a2400: jne 0x741a2478
741a2406: mov ecx, dword ptr [ebp - 0x88]
741a240c: call 0x741a3870
741a2411: test eax, eax
741a2413: jne 0x741a2425
741a2419: mov dword ptr [ebp - 0x64], 1
741a2420: jmp 0x741a242c
741a2425: mov dword ptr [ebp - 0x64], 0
741a242c: mov eax, dword ptr [ebp - 0x64]
741a242f: mov dword ptr [ebp - 0x80], eax
741a2432: cmp dword ptr [ebp - 0x80], 0
741a2436: jne 0x741a2478
741a243c: mov ecx, dword ptr [ebp - 0x88]
741a2442: call 0x741a38b0
741a2447: test eax, eax
741a2449: jne 0x741a245b
741a244f: mov dword ptr [ebp - 0x68], 1
741a2456: jmp 0x741a2462
741a245b: mov dword ptr [ebp - 0x68], 0
741a2462: mov eax, dword ptr [ebp - 0x68]
741a2465: mov dword ptr [ebp - 0x84], eax
741a246b: cmp dword ptr [ebp - 0x84], 0
741a2472: je 0x741a2484
741a2478: mov dword ptr [ebp - 0x38], 1
741a247f: jmp 0x741a248b
741a2484: mov dword ptr [ebp - 0x38], 0
741a248b: mov eax, dword ptr [ebp - 0x38]
741a248e: mov dword ptr [ebp - 0x6c], eax
741a2491: cmp dword ptr [ebp - 0x6c], 0
741a2495: je 0x741a24ac
741a249b: mov eax, dword ptr [ebp - 0x88]
741a24a1: mov dword ptr [eax], 0
741a24a7: jmp 0x741a260d
741a24ac: mov eax, dword ptr [ebp - 0x88]
741a24b2: xor ecx, ecx
741a24b4: mov cx, word ptr [eax + 0xe]
741a24b8: push ecx
741a24b9: mov eax, dword ptr [ebp - 0x88]
741a24bf: xor ecx, ecx
741a24c1: mov cx, word ptr [eax + 0xc]
741a24c5: push ecx
741a24c6: mov eax, dword ptr [ebp - 0x10]
741a24c9: push eax
741a24ca: call dword ptr [0x741c43f0]   ; GDI32.dll!CreateCompatibleBitmap
741a24d0: mov dword ptr [ebp - 0x20], eax
741a24d3: cmp dword ptr [ebp - 0x20], 0
741a24d7: je 0x741a253f
741a24dd: mov eax, dword ptr [ebp - 0x88]
741a24e3: xor ecx, ecx
741a24e5: mov cx, word ptr [eax + 0xe]
741a24e9: push ecx
741a24ea: mov eax, dword ptr [ebp - 0x88]
741a24f0: xor ecx, ecx
741a24f2: mov cx, word ptr [eax + 0xc]
741a24f6: push ecx
741a24f7: mov eax, dword ptr [ebp - 0x10]
741a24fa: push eax
741a24fb: call dword ptr [0x741c43f0]   ; GDI32.dll!CreateCompatibleBitmap
741a2501: mov dword ptr [ebp - 0x18], eax
741a2504: cmp dword ptr [ebp - 0x18], 0
741a2508: je 0x741a253f
741a250e: mov eax, dword ptr [ebp - 0x88]
741a2514: xor ecx, ecx
741a2516: mov cx, word ptr [eax + 0xe]
741a251a: push ecx
741a251b: mov eax, dword ptr [ebp - 0x88]
741a2521: xor ecx, ecx
741a2523: mov cx, word ptr [eax + 0xc]
741a2527: push ecx
741a2528: mov eax, dword ptr [ebp - 0x10]
741a252b: push eax
741a252c: call dword ptr [0x741c43f0]   ; GDI32.dll!CreateCompatibleBitmap
741a2532: mov dword ptr [ebp - 0x1c], eax
741a2535: cmp dword ptr [ebp - 0x1c], 0
741a2539: jne 0x741a2550
741a253f: mov eax, dword ptr [ebp - 0x88]
741a2545: mov dword ptr [eax], 0
741a254b: jmp 0x741a260d
741a2550: mov eax, dword ptr [ebp - 0x20]
741a2553: push eax
741a2554: mov ecx, dword ptr [ebp - 0x88]
741a255a: call 0x741a37e0
741a255f: push eax
741a2560: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a2566: mov ecx, dword ptr [ebp - 0x88]
741a256c: mov dword ptr [ecx + 0x3a], eax
741a256f: mov eax, dword ptr [ebp - 0x18]
741a2572: push eax
741a2573: mov ecx, dword ptr [ebp - 0x88]
741a2579: call 0x741a3870
741a257e: push eax
741a257f: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a2585: mov ecx, dword ptr [ebp - 0x88]
741a258b: mov dword ptr [ecx + 0x3e], eax
741a258e: mov eax, dword ptr [ebp - 0x1c]
741a2591: push eax
741a2592: mov ecx, dword ptr [ebp - 0x88]
741a2598: call 0x741a38b0
741a259d: push eax
741a259e: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a25a4: mov ecx, dword ptr [ebp - 0x88]
741a25aa: mov dword ptr [ecx + 0x42], eax
741a25ad: push 0xcc0020
741a25b2: mov eax, dword ptr [ebp - 0x88]
741a25b8: mov eax, dword ptr [eax + 0x1a]
741a25bb: push eax
741a25bc: mov eax, dword ptr [ebp - 0x88]
741a25c2: mov eax, dword ptr [eax + 0x16]
741a25c5: push eax
741a25c6: mov eax, dword ptr [ebp - 0x10]
741a25c9: push eax
741a25ca: mov eax, dword ptr [ebp - 0x88]
741a25d0: xor ecx, ecx
741a25d2: mov cx, word ptr [eax + 0xe]
741a25d6: push ecx
741a25d7: mov eax, dword ptr [ebp - 0x88]
741a25dd: xor ecx, ecx
741a25df: mov cx, word ptr [eax + 0xc]
741a25e3: push ecx
741a25e4: push 0
741a25e6: push 0
741a25e8: mov ecx, dword ptr [ebp - 0x88]
741a25ee: call 0x741a37e0
741a25f3: push eax
741a25f4: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a25fa: mov ecx, dword ptr [ebp - 0x88]
741a2600: add ecx, 0x52
741a2603: call 0x741a8a53
741a2608: jmp 0x741a260d
741a260d: mov dword ptr [ebp - 4], 0xffffffff
741a2614: mov eax, dword ptr [ebp - 0x88]
741a261a: jmp 0x741a266c
741a261f: mov eax, dword ptr [ebp - 0x54]
741a2622: push eax
741a2623: call 0x741b6140
741a2628: add esp, 4
741a262b: ret 
741a262c: mov eax, dword ptr [ebp - 0x48]
741a262f: push eax
741a2630: call 0x741b6140
741a2635: add esp, 4
741a2638: ret 
741a2639: mov eax, dword ptr [ebp - 0x3c]
741a263c: push eax
741a263d: call 0x741b6140
741a2642: add esp, 4
741a2645: ret 
741a2646: mov eax, dword ptr [ebp - 0x28]
741a2649: push eax
741a264a: call 0x741b6140
741a264f: add esp, 4
741a2652: ret 
741a2653: mov ecx, dword ptr [ebp - 0x88]
741a2659: add ecx, 0x52
741a265c: call 0x741a1ea0
741a2661: ret 
741a2662: mov eax, 0x741bdbc8
741a2667: jmp 0x741b5f10
741a266c: mov ecx, dword ptr [ebp - 0xc]
741a266f: mov dword ptr fs:[0], ecx
741a2676: pop edi
741a2677: pop esi
741a2678: pop ebx
741a2679: leave 
741a267a: ret 0x24
741a267d: push ebp
741a267e: mov ebp, esp
741a2680: push -1
741a2682: push 0x741a28c9
741a2687: mov eax, dword ptr fs:[0]
741a268d: push eax
741a268e: mov dword ptr fs:[0], esp
741a2695: sub esp, 0x34
741a2698: push ebx
741a2699: push esi
741a269a: push edi
741a269b: mov dword ptr [ebp - 0x40], ecx
741a269e: mov dword ptr [ebp - 4], 0
741a26a5: mov ecx, dword ptr [ebp - 0x40]
741a26a8: call 0x741a37e0
741a26ad: test eax, eax
741a26af: je 0x741a26e5
741a26b5: mov eax, dword ptr [ebp - 0x40]
741a26b8: cmp dword ptr [eax + 0x3a], 0
741a26bc: je 0x741a26e5
741a26c2: mov eax, dword ptr [ebp - 0x40]
741a26c5: mov eax, dword ptr [eax + 0x3a]
741a26c8: push eax
741a26c9: mov ecx, dword ptr [ebp - 0x40]
741a26cc: call 0x741a37e0
741a26d1: push eax
741a26d2: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a26d8: mov dword ptr [ebp - 0x14], eax
741a26db: mov eax, dword ptr [ebp - 0x14]
741a26de: push eax
741a26df: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a26e5: mov ecx, dword ptr [ebp - 0x40]
741a26e8: call 0x741a3870
741a26ed: test eax, eax
741a26ef: je 0x741a2725
741a26f5: mov eax, dword ptr [ebp - 0x40]
741a26f8: cmp dword ptr [eax + 0x3e], 0
741a26fc: je 0x741a2725
741a2702: mov eax, dword ptr [ebp - 0x40]
741a2705: mov eax, dword ptr [eax + 0x3e]
741a2708: push eax
741a2709: mov ecx, dword ptr [ebp - 0x40]
741a270c: call 0x741a3870
741a2711: push eax
741a2712: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a2718: mov dword ptr [ebp - 0x18], eax
741a271b: mov eax, dword ptr [ebp - 0x18]
741a271e: push eax
741a271f: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a2725: mov ecx, dword ptr [ebp - 0x40]
741a2728: call 0x741a38b0
741a272d: test eax, eax
741a272f: je 0x741a2765
741a2735: mov eax, dword ptr [ebp - 0x40]
741a2738: cmp dword ptr [eax + 0x42], 0
741a273c: je 0x741a2765
741a2742: mov eax, dword ptr [ebp - 0x40]
741a2745: mov eax, dword ptr [eax + 0x42]
741a2748: push eax
741a2749: mov ecx, dword ptr [ebp - 0x40]
741a274c: call 0x741a38b0
741a2751: push eax
741a2752: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a2758: mov dword ptr [ebp - 0x1c], eax
741a275b: mov eax, dword ptr [ebp - 0x1c]
741a275e: push eax
741a275f: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a2765: mov eax, dword ptr [ebp - 0x40]
741a2768: cmp dword ptr [eax + 0x26], 0
741a276c: je 0x741a279a
741a2772: mov eax, dword ptr [ebp - 0x40]
741a2775: mov eax, dword ptr [eax + 0x26]
741a2778: mov dword ptr [ebp - 0x24], eax
741a277b: mov eax, dword ptr [ebp - 0x24]
741a277e: mov dword ptr [ebp - 0x20], eax
741a2781: cmp dword ptr [ebp - 0x20], 0
741a2785: je 0x741a279a
741a278b: push 1
741a278d: mov ecx, dword ptr [ebp - 0x20]
741a2790: call 0x741a36d0
741a2795: jmp 0x741a279a
741a279a: mov eax, dword ptr [ebp - 0x40]
741a279d: cmp dword ptr [eax + 0x2a], 0
741a27a1: je 0x741a27cf
741a27a7: mov eax, dword ptr [ebp - 0x40]
741a27aa: mov eax, dword ptr [eax + 0x2a]
741a27ad: mov dword ptr [ebp - 0x2c], eax
741a27b0: mov eax, dword ptr [ebp - 0x2c]
741a27b3: mov dword ptr [ebp - 0x28], eax
741a27b6: cmp dword ptr [ebp - 0x28], 0
741a27ba: je 0x741a27cf
741a27c0: push 1
741a27c2: mov ecx, dword ptr [ebp - 0x28]
741a27c5: call 0x741a36d0
741a27ca: jmp 0x741a27cf
741a27cf: mov eax, dword ptr [ebp - 0x40]
741a27d2: cmp dword ptr [eax + 0x32], 0
741a27d6: je 0x741a2804
741a27dc: mov eax, dword ptr [ebp - 0x40]
741a27df: mov eax, dword ptr [eax + 0x32]
741a27e2: mov dword ptr [ebp - 0x34], eax
741a27e5: mov eax, dword ptr [ebp - 0x34]
741a27e8: mov dword ptr [ebp - 0x30], eax
741a27eb: cmp dword ptr [ebp - 0x30], 0
741a27ef: je 0x741a2804
741a27f5: push 1
741a27f7: mov ecx, dword ptr [ebp - 0x30]
741a27fa: call 0x741a36d0
741a27ff: jmp 0x741a2804
741a2804: mov eax, dword ptr [ebp - 0x40]
741a2807: mov dword ptr [eax + 0x26], 0
741a280e: mov eax, dword ptr [ebp - 0x40]
741a2811: mov dword ptr [eax + 0x2a], 0
741a2818: mov eax, dword ptr [ebp - 0x40]
741a281b: mov dword ptr [eax + 0x32], 0
741a2822: mov eax, dword ptr [ebp - 0x40]
741a2825: cmp dword ptr [eax + 4], 0
741a2829: je 0x741a2857
741a282f: mov eax, dword ptr [ebp - 0x40]
741a2832: mov eax, dword ptr [eax + 4]
741a2835: mov dword ptr [ebp - 0x3c], eax
741a2838: mov eax, dword ptr [ebp - 0x3c]
741a283b: mov dword ptr [ebp - 0x38], eax
741a283e: cmp dword ptr [ebp - 0x38], 0
741a2842: je 0x741a2857
741a2848: push 1
741a284a: mov ecx, dword ptr [ebp - 0x38]
741a284d: call 0x741a1e00
741a2852: jmp 0x741a2857
741a2857: mov eax, dword ptr [ebp - 0x40]
741a285a: mov dword ptr [eax + 4], 0
741a2861: mov word ptr [ebp - 0x10], 0
741a2867: jmp 0x741a2870
741a286c: inc word ptr [ebp - 0x10]
741a2870: mov eax, dword ptr [ebp - 0x40]
741a2873: xor ecx, ecx
741a2875: mov cx, word ptr [eax + 0x46]
741a2879: mov eax, dword ptr [ebp - 0x10]
741a287c: and eax, 0xffff
741a2881: cmp ecx, eax
741a2883: jle 0x741a28a7
741a2889: mov eax, dword ptr [ebp - 0x10]
741a288c: and eax, 0xffff
741a2891: shl eax, 4
741a2894: mov ecx, dword ptr [ebp - 0x40]
741a2897: cmp dword ptr [eax + ecx + 0x53], 0
741a289c: je 0x741a28a2
741a28a2: jmp 0x741a286c
741a28a7: jmp 0x741a28ac
741a28ac: mov dword ptr [ebp - 4], 0xffffffff
741a28b3: call 0x741a28bd
741a28b8: jmp 0x741a28d3
741a28bd: mov ecx, dword ptr [ebp - 0x40]
741a28c0: add ecx, 0x52
741a28c3: call 0x741a1ea0
741a28c8: ret 
741a28c9: mov eax, 0x741bdc10
741a28ce: jmp 0x741b5f10
741a28d3: mov eax, dword ptr [ebp - 0xc]
741a28d6: mov dword ptr fs:[0], eax
741a28dc: pop edi
741a28dd: pop esi
741a28de: pop ebx
741a28df: leave 
741a28e0: ret 
741a28e1: push ebp
741a28e2: mov ebp, esp
741a28e4: sub esp, 4
741a28e7: push ebx
741a28e8: push esi
741a28e9: push edi
741a28ea: mov dword ptr [ebp - 4], ecx
741a28ed: mov eax, dword ptr [ebp + 0x10]
741a28f0: push eax
741a28f1: mov eax, dword ptr [ebp + 0xc]
741a28f4: push eax
741a28f5: mov eax, dword ptr [ebp + 8]
741a28f8: push eax
741a28f9: mov eax, dword ptr [ebp - 4]
741a28fc: mov ecx, dword ptr [eax + 4]
741a28ff: call 0x741af285
741a2904: mov eax, dword ptr [ebp - 4]
741a2907: mov ecx, dword ptr [eax + 4]
741a290a: call 0x741a37c0
741a290f: movzx eax, ax
741a2912: dec eax
741a2913: jmp 0x741a2918
741a2918: pop edi
741a2919: pop esi
741a291a: pop ebx
741a291b: leave 
741a291c: ret 0xc
741a291f: push ebp
741a2920: mov ebp, esp
741a2922: sub esp, 0x24
741a2925: push ebx
741a2926: push esi
741a2927: push edi
741a2928: mov dword ptr [ebp - 0x24], ecx
741a292b: push 0xcc0020
741a2930: mov eax, dword ptr [ebp - 0x24]
741a2933: mov eax, dword ptr [eax + 0x1a]
741a2936: push eax
741a2937: mov eax, dword ptr [ebp - 0x24]
741a293a: mov eax, dword ptr [eax + 0x16]
741a293d: push eax
741a293e: mov eax, dword ptr [ebp + 8]
741a2941: push eax
741a2942: mov eax, dword ptr [ebp - 0x24]
741a2945: xor ecx, ecx
741a2947: mov cx, word ptr [eax + 0xe]
741a294b: push ecx
741a294c: mov eax, dword ptr [ebp - 0x24]
741a294f: xor ecx, ecx
741a2951: mov cx, word ptr [eax + 0xc]
741a2955: push ecx
741a2956: push 0
741a2958: push 0
741a295a: mov ecx, dword ptr [ebp - 0x24]
741a295d: call 0x741a3870
741a2962: push eax
741a2963: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a2969: push 0xcc0020
741a296e: push 0
741a2970: push 0
741a2972: mov ecx, dword ptr [ebp - 0x24]
741a2975: call 0x741a37e0
741a297a: push eax
741a297b: mov eax, dword ptr [ebp - 0x24]
741a297e: xor ecx, ecx
741a2980: mov cx, word ptr [eax + 0xe]
741a2984: push ecx
741a2985: mov eax, dword ptr [ebp - 0x24]
741a2988: xor ecx, ecx
741a298a: mov cx, word ptr [eax + 0xc]
741a298e: push ecx
741a298f: mov eax, dword ptr [ebp + 0xc]
741a2992: mov eax, dword ptr [eax + 4]
741a2995: mov ecx, dword ptr [ebp - 0x24]
741a2998: sub eax, dword ptr [ecx + 0x1a]
741a299b: push eax
741a299c: mov eax, dword ptr [ebp + 0xc]
741a299f: mov eax, dword ptr [eax]
741a29a1: mov ecx, dword ptr [ebp - 0x24]
741a29a4: sub eax, dword ptr [ecx + 0x16]
741a29a7: push eax
741a29a8: mov ecx, dword ptr [ebp - 0x24]
741a29ab: call 0x741a3870
741a29b0: push eax
741a29b1: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a29b7: mov ecx, 0x741c15c8
741a29bc: call 0x741a3a70
741a29c1: mov dword ptr [ebp - 4], eax
741a29c4: mov dword ptr [ebp - 0x1c], 0
741a29cb: jmp 0x741a29d3
741a29d0: inc dword ptr [ebp - 0x1c]
741a29d3: mov eax, dword ptr [ebp - 4]
741a29d6: cmp dword ptr [ebp - 0x1c], eax
741a29d9: jge 0x741a2a7f
741a29df: mov eax, dword ptr [ebp - 0x1c]
741a29e2: push eax
741a29e3: mov ecx, 0x741c15c8
741a29e8: call 0x741a39d0
741a29ed: mov dword ptr [ebp - 0x18], eax
741a29f0: mov eax, dword ptr [ebp - 0x24]
741a29f3: cmp dword ptr [ebp - 0x18], eax
741a29f6: jne 0x741a2a01
741a29fc: jmp 0x741a29d0
741a2a01: mov eax, dword ptr [ebp - 0x18]
741a2a04: add eax, 0x16
741a2a07: mov dword ptr [ebp - 0x20], eax
741a2a0a: mov eax, dword ptr [ebp - 0x20]
741a2a0d: push eax
741a2a0e: mov eax, dword ptr [ebp - 0x24]
741a2a11: add eax, 0x16
741a2a14: push eax
741a2a15: lea eax, [ebp - 0x14]
741a2a18: push eax
741a2a19: call dword ptr [0x741c45d8]   ; USER32.dll!IntersectRect
741a2a1f: test eax, eax
741a2a21: jne 0x741a2a2c
741a2a27: jmp 0x741a29d0
741a2a2c: push 0xcc0020
741a2a31: push 0
741a2a33: push 0
741a2a35: mov ecx, dword ptr [ebp - 0x18]
741a2a38: call 0x741a37e0
741a2a3d: push eax
741a2a3e: mov eax, dword ptr [ebp - 0x18]
741a2a41: xor ecx, ecx
741a2a43: mov cx, word ptr [eax + 0xe]
741a2a47: push ecx
741a2a48: mov eax, dword ptr [ebp - 0x18]
741a2a4b: xor ecx, ecx
741a2a4d: mov cx, word ptr [eax + 0xc]
741a2a51: push ecx
741a2a52: mov eax, dword ptr [ebp - 0x20]
741a2a55: mov eax, dword ptr [eax + 4]
741a2a58: mov ecx, dword ptr [ebp - 0x24]
741a2a5b: sub eax, dword ptr [ecx + 0x1a]
741a2a5e: push eax
741a2a5f: mov eax, dword ptr [ebp - 0x20]
741a2a62: mov eax, dword ptr [eax]
741a2a64: mov ecx, dword ptr [ebp - 0x24]
741a2a67: sub eax, dword ptr [ecx + 0x16]
741a2a6a: push eax
741a2a6b: mov ecx, dword ptr [ebp - 0x24]
741a2a6e: call 0x741a3870
741a2a73: push eax
741a2a74: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a2a7a: jmp 0x741a29d0
741a2a7f: push 0xcc0020
741a2a84: push 0
741a2a86: push 0
741a2a88: mov ecx, dword ptr [ebp - 0x24]
741a2a8b: call 0x741a3870
741a2a90: push eax
741a2a91: mov eax, dword ptr [ebp - 0x24]
741a2a94: xor ecx, ecx
741a2a96: mov cx, word ptr [eax + 0xe]
741a2a9a: push ecx
741a2a9b: mov eax, dword ptr [ebp - 0x24]
741a2a9e: xor ecx, ecx
741a2aa0: mov cx, word ptr [eax + 0xc]
741a2aa4: push ecx
741a2aa5: push 0
741a2aa7: push 0
741a2aa9: mov ecx, dword ptr [ebp - 0x24]
741a2aac: call 0x741a37e0
741a2ab1: push eax
741a2ab2: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a2ab8: jmp 0x741a2abd
741a2abd: pop edi
741a2abe: pop esi
741a2abf: pop ebx
741a2ac0: leave 
741a2ac1: ret 8
741a2ac4: push ebp
741a2ac5: mov ebp, esp
741a2ac7: sub esp, 0x24
741a2aca: push ebx
741a2acb: push esi
741a2acc: push edi
741a2acd: mov dword ptr [ebp - 0x24], ecx
741a2ad0: mov ecx, 0x741c15c8
741a2ad5: call 0x741a3a70
741a2ada: mov dword ptr [ebp - 0x14], eax
741a2add: mov dword ptr [ebp - 0x1c], 0
741a2ae4: jmp 0x741a2aec
741a2ae9: inc dword ptr [ebp - 0x1c]
741a2aec: mov eax, dword ptr [ebp - 0x14]
741a2aef: cmp dword ptr [ebp - 0x1c], eax
741a2af2: jge 0x741a2b80
741a2af8: mov eax, dword ptr [ebp - 0x1c]
741a2afb: push eax
741a2afc: mov ecx, 0x741c15c8
741a2b01: call 0x741a39d0
741a2b06: mov dword ptr [ebp - 0x18], eax
741a2b09: mov eax, dword ptr [ebp - 0x18]
741a2b0c: cmp dword ptr [eax + 0x12], 0
741a2b10: jne 0x741a2b1b
741a2b16: jmp 0x741a2ae9
741a2b1b: mov eax, dword ptr [ebp - 0x18]
741a2b1e: add eax, 0x16
741a2b21: mov dword ptr [ebp - 0x20], eax
741a2b24: mov eax, dword ptr [ebp - 0x20]
741a2b27: push eax
741a2b28: mov eax, dword ptr [ebp - 0x24]
741a2b2b: add eax, 0x16
741a2b2e: push eax
741a2b2f: lea eax, [ebp - 0x10]
741a2b32: push eax
741a2b33: call dword ptr [0x741c45d8]   ; USER32.dll!IntersectRect
741a2b39: test eax, eax
741a2b3b: jne 0x741a2b46
741a2b41: jmp 0x741a2ae9
741a2b46: mov eax, dword ptr [ebp - 0x20]
741a2b49: mov eax, dword ptr [eax + 4]
741a2b4c: mov ecx, dword ptr [ebp - 0x24]
741a2b4f: sub eax, dword ptr [ecx + 0x1a]
741a2b52: push eax
741a2b53: mov eax, dword ptr [ebp - 0x20]
741a2b56: mov eax, dword ptr [eax]
741a2b58: mov ecx, dword ptr [ebp - 0x24]
741a2b5b: sub eax, dword ptr [ecx + 0x16]
741a2b5e: push eax
741a2b5f: mov ecx, dword ptr [ebp - 0x24]
741a2b62: call 0x741a3870
741a2b67: push eax
741a2b68: mov eax, dword ptr [ebp - 0x18]
741a2b6b: mov ax, word ptr [eax + 0x10]
741a2b6f: push eax
741a2b70: mov eax, dword ptr [ebp - 0x18]
741a2b73: mov ecx, dword ptr [eax + 4]
741a2b76: call 0x741af366
741a2b7b: jmp 0x741a2ae9
741a2b80: push 0xcc0020
741a2b85: push 0
741a2b87: push 0
741a2b89: mov ecx, dword ptr [ebp - 0x24]
741a2b8c: call 0x741a3870
741a2b91: push eax
741a2b92: mov eax, dword ptr [ebp - 0x24]
741a2b95: xor ecx, ecx
741a2b97: mov cx, word ptr [eax + 0xe]
741a2b9b: push ecx
741a2b9c: mov eax, dword ptr [ebp - 0x24]
741a2b9f: xor ecx, ecx
741a2ba1: mov cx, word ptr [eax + 0xc]
741a2ba5: push ecx
741a2ba6: mov eax, dword ptr [ebp - 0x24]
741a2ba9: mov eax, dword ptr [eax + 0x1a]
741a2bac: push eax
741a2bad: mov eax, dword ptr [ebp - 0x24]
741a2bb0: mov eax, dword ptr [eax + 0x16]
741a2bb3: push eax
741a2bb4: mov eax, dword ptr [ebp + 8]
741a2bb7: push eax
741a2bb8: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a2bbe: jmp 0x741a2bc3
741a2bc3: pop edi
741a2bc4: pop esi
741a2bc5: pop ebx
741a2bc6: leave 
741a2bc7: ret 4
741a2bca: push ebp
741a2bcb: mov ebp, esp
741a2bcd: sub esp, 0x44
741a2bd0: push ebx
741a2bd1: push esi
741a2bd2: push edi
741a2bd3: mov dword ptr [ebp - 0x44], ecx
741a2bd6: mov dword ptr [ebp - 0x14], 0
741a2bdd: mov dword ptr [ebp - 0x2c], 0
741a2be4: mov dword ptr [ebp - 0x24], 0
741a2beb: mov dword ptr [ebp - 0x20], 0
741a2bf2: mov dword ptr [ebp - 0x30], 0
741a2bf9: mov dword ptr [ebp - 0x28], 0
741a2c00: mov eax, dword ptr [ebp - 0x44]
741a2c03: mov ecx, dword ptr [eax + 4]
741a2c06: call 0x741a37c0
741a2c0b: movzx eax, ax
741a2c0e: mov ecx, dword ptr [ebp + 8]
741a2c11: and ecx, 0xffff
741a2c17: cmp eax, ecx
741a2c19: jg 0x741a2c32
741a2c1f: mov eax, dword ptr [ebp - 0x44]
741a2c22: mov ecx, dword ptr [eax + 4]
741a2c25: call 0x741a37c0
741a2c2a: movzx eax, ax
741a2c2d: dec eax
741a2c2e: mov word ptr [ebp + 8], ax
741a2c32: mov ax, word ptr [ebp + 8]
741a2c36: mov ecx, dword ptr [ebp - 0x44]
741a2c39: mov word ptr [ecx + 0x10], ax
741a2c3d: mov eax, dword ptr [ebp - 0x44]
741a2c40: add eax, 0x16
741a2c43: push eax
741a2c44: lea eax, [ebp - 0x40]
741a2c47: push eax
741a2c48: call dword ptr [0x741c45dc]   ; USER32.dll!CopyRect
741a2c4e: mov eax, dword ptr [ebp - 0x44]
741a2c51: xor ecx, ecx
741a2c53: mov cx, word ptr [eax + 0xe]
741a2c57: mov eax, dword ptr [ebp + 0xc]
741a2c5a: add ecx, dword ptr [eax + 4]
741a2c5d: push ecx
741a2c5e: mov eax, dword ptr [ebp - 0x44]
741a2c61: xor ecx, ecx
741a2c63: mov cx, word ptr [eax + 0xc]
741a2c67: mov eax, dword ptr [ebp + 0xc]
741a2c6a: add ecx, dword ptr [eax]
741a2c6c: push ecx
741a2c6d: mov eax, dword ptr [ebp + 0xc]
741a2c70: mov eax, dword ptr [eax + 4]
741a2c73: push eax
741a2c74: mov eax, dword ptr [ebp + 0xc]
741a2c77: mov eax, dword ptr [eax]
741a2c79: push eax
741a2c7a: mov eax, dword ptr [ebp - 0x44]
741a2c7d: add eax, 0x16
741a2c80: push eax
741a2c81: call dword ptr [0x741c45b0]   ; USER32.dll!SetRect
741a2c87: mov eax, dword ptr [ebp - 0x44]
741a2c8a: add eax, 0x16
741a2c8d: push eax
741a2c8e: call dword ptr [0x741c4400]   ; GDI32.dll!CreateRectRgnIndirect
741a2c94: mov dword ptr [ebp - 0x18], eax
741a2c97: cmp dword ptr [ebp - 0x18], 0
741a2c9b: je 0x741a2cd4
741a2ca1: lea eax, [ebp - 0x40]
741a2ca4: push eax
741a2ca5: call dword ptr [0x741c4400]   ; GDI32.dll!CreateRectRgnIndirect
741a2cab: mov dword ptr [ebp - 0x1c], eax
741a2cae: cmp dword ptr [ebp - 0x1c], 0
741a2cb2: je 0x741a2cd4
741a2cb8: push 4
741a2cba: mov eax, dword ptr [ebp - 0x18]
741a2cbd: push eax
741a2cbe: mov eax, dword ptr [ebp - 0x1c]
741a2cc1: push eax
741a2cc2: mov eax, dword ptr [ebp - 0x1c]
741a2cc5: push eax
741a2cc6: call dword ptr [0x741c43fc]   ; GDI32.dll!CombineRgn
741a2ccc: test eax, eax
741a2cce: jne 0x741a2cde
741a2cd4: jmp 0x741a2e95
741a2cd9: jmp 0x741a2e68
741a2cde: mov eax, dword ptr [ebp - 0x44]
741a2ce1: mov eax, dword ptr [eax + 0x36]
741a2ce4: push eax
741a2ce5: mov ecx, dword ptr [ebp - 0x44]
741a2ce8: add ecx, 0x52
741a2ceb: call 0x741a89c0
741a2cf0: mov dword ptr [ebp - 0x14], eax
741a2cf3: mov ecx, dword ptr [ebp - 0x44]
741a2cf6: call 0x741a38b0
741a2cfb: mov dword ptr [ebp - 0x2c], eax
741a2cfe: push 0xcc0020
741a2d03: push 0
741a2d05: push 0
741a2d07: mov ecx, dword ptr [ebp - 0x44]
741a2d0a: call 0x741a37e0
741a2d0f: push eax
741a2d10: mov eax, dword ptr [ebp - 0x44]
741a2d13: xor ecx, ecx
741a2d15: mov cx, word ptr [eax + 0xe]
741a2d19: push ecx
741a2d1a: mov eax, dword ptr [ebp - 0x44]
741a2d1d: xor ecx, ecx
741a2d1f: mov cx, word ptr [eax + 0xc]
741a2d23: push ecx
741a2d24: push 0
741a2d26: push 0
741a2d28: mov eax, dword ptr [ebp - 0x2c]
741a2d2b: push eax
741a2d2c: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a2d32: mov eax, dword ptr [ebp - 0x44]
741a2d35: add eax, 0x16
741a2d38: push eax
741a2d39: mov eax, dword ptr [ebp - 0x14]
741a2d3c: push eax
741a2d3d: call dword ptr [0x741c43f8]   ; GDI32.dll!RectVisible
741a2d43: test eax, eax
741a2d45: je 0x741a2d67
741a2d4b: lea eax, [ebp - 0x40]
741a2d4e: push eax
741a2d4f: mov eax, dword ptr [ebp - 0x14]
741a2d52: push eax
741a2d53: mov ecx, dword ptr [ebp - 0x44]
741a2d56: call 0x741a291f
741a2d5b: mov eax, dword ptr [ebp - 0x14]
741a2d5e: push eax
741a2d5f: mov ecx, dword ptr [ebp - 0x44]
741a2d62: call 0x741a2ac4
741a2d67: mov ecx, 0x741c15c8
741a2d6c: call 0x741a3a70
741a2d71: mov dword ptr [ebp - 0x20], eax
741a2d74: mov dword ptr [ebp - 0x28], 0
741a2d7b: jmp 0x741a2d83
741a2d80: inc dword ptr [ebp - 0x28]
741a2d83: mov eax, dword ptr [ebp - 0x20]
741a2d86: cmp dword ptr [ebp - 0x28], eax
741a2d89: jge 0x741a2e10
741a2d8f: mov eax, dword ptr [ebp - 0x28]
741a2d92: push eax
741a2d93: mov ecx, 0x741c15c8
741a2d98: call 0x741a39d0
741a2d9d: mov dword ptr [ebp - 0x24], eax
741a2da0: mov eax, dword ptr [ebp - 0x24]
741a2da3: add eax, 0x16
741a2da6: mov dword ptr [ebp - 0x30], eax
741a2da9: mov eax, dword ptr [ebp - 0x24]
741a2dac: cmp dword ptr [eax + 0x12], 0
741a2db0: je 0x741a2ddc
741a2db6: mov eax, dword ptr [ebp - 0x24]
741a2db9: cmp dword ptr [ebp - 0x44], eax
741a2dbc: je 0x741a2ddc
741a2dc2: mov eax, dword ptr [ebp - 0x30]
741a2dc5: push eax
741a2dc6: lea eax, [ebp - 0x40]
741a2dc9: push eax
741a2dca: lea eax, [ebp - 0x10]
741a2dcd: push eax
741a2dce: call dword ptr [0x741c45d8]   ; USER32.dll!IntersectRect
741a2dd4: test eax, eax
741a2dd6: jne 0x741a2de1
741a2ddc: jmp 0x741a2d80
741a2de1: mov eax, dword ptr [ebp - 0x30]
741a2de4: mov eax, dword ptr [eax + 4]
741a2de7: sub eax, dword ptr [ebp - 0x3c]
741a2dea: push eax
741a2deb: mov eax, dword ptr [ebp - 0x30]
741a2dee: mov eax, dword ptr [eax]
741a2df0: sub eax, dword ptr [ebp - 0x40]
741a2df3: push eax
741a2df4: mov eax, dword ptr [ebp - 0x2c]
741a2df7: push eax
741a2df8: mov eax, dword ptr [ebp - 0x24]
741a2dfb: mov ax, word ptr [eax + 0x10]
741a2dff: push eax
741a2e00: mov eax, dword ptr [ebp - 0x24]
741a2e03: mov ecx, dword ptr [eax + 4]
741a2e06: call 0x741af366
741a2e0b: jmp 0x741a2d80
741a2e10: mov eax, dword ptr [ebp - 0x1c]
741a2e13: push eax
741a2e14: mov eax, dword ptr [ebp - 0x14]
741a2e17: push eax
741a2e18: call dword ptr [0x741c43f4]   ; GDI32.dll!SelectClipRgn
741a2e1e: push 0xcc0020
741a2e23: push 0
741a2e25: push 0
741a2e27: mov eax, dword ptr [ebp - 0x2c]
741a2e2a: push eax
741a2e2b: mov eax, dword ptr [ebp - 0x44]
741a2e2e: xor ecx, ecx
741a2e30: mov cx, word ptr [eax + 0xe]
741a2e34: push ecx
741a2e35: mov eax, dword ptr [ebp - 0x44]
741a2e38: xor ecx, ecx
741a2e3a: mov cx, word ptr [eax + 0xc]
741a2e3e: push ecx
741a2e3f: mov eax, dword ptr [ebp - 0x3c]
741a2e42: push eax
741a2e43: mov eax, dword ptr [ebp - 0x40]
741a2e46: push eax
741a2e47: mov eax, dword ptr [ebp - 0x14]
741a2e4a: push eax
741a2e4b: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a2e51: push 0
741a2e53: mov eax, dword ptr [ebp - 0x14]
741a2e56: push eax
741a2e57: call dword ptr [0x741c43f4]   ; GDI32.dll!SelectClipRgn
741a2e5d: mov ecx, dword ptr [ebp - 0x44]
741a2e60: add ecx, 0x52
741a2e63: call 0x741a8a53
741a2e68: cmp dword ptr [ebp - 0x1c], 0
741a2e6c: je 0x741a2e7c
741a2e72: mov eax, dword ptr [ebp - 0x1c]
741a2e75: push eax
741a2e76: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a2e7c: cmp dword ptr [ebp - 0x18], 0
741a2e80: je 0x741a2e90
741a2e86: mov eax, dword ptr [ebp - 0x18]
741a2e89: push eax
741a2e8a: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a2e90: jmp 0x741a2e9a
741a2e95: jmp 0x741a2e68
741a2e9a: pop edi
741a2e9b: pop esi
741a2e9c: pop ebx
741a2e9d: leave 
741a2e9e: ret 8
741a2ea1: push ebp
741a2ea2: mov ebp, esp
741a2ea4: sub esp, 4
741a2ea7: push ebx
741a2ea8: push esi
741a2ea9: push edi
741a2eaa: mov dword ptr [ebp - 4], ecx
741a2ead: mov eax, dword ptr [ebp + 8]
741a2eb0: push eax
741a2eb1: mov eax, dword ptr [ebp - 4]
741a2eb4: add eax, 0x16
741a2eb7: push eax
741a2eb8: mov eax, dword ptr [ebp - 4]
741a2ebb: mov eax, dword ptr [eax + 0x36]
741a2ebe: push eax
741a2ebf: call dword ptr [0x741c45e0]   ; USER32.dll!InvalidateRect
741a2ec5: jmp 0x741a2eca
741a2eca: pop edi
741a2ecb: pop esi
741a2ecc: pop ebx
741a2ecd: leave 
741a2ece: ret 4
741a2ed1: push ebp
741a2ed2: mov ebp, esp
741a2ed4: sub esp, 0x7c
741a2ed7: push ebx
741a2ed8: push esi
741a2ed9: push edi
741a2eda: mov dword ptr [ebp - 0x7c], ecx
741a2edd: mov dword ptr [ebp - 8], 1
741a2ee4: mov word ptr [ebp - 4], 0
741a2eea: jmp 0x741a2ef3
741a2eef: inc word ptr [ebp - 4]
741a2ef3: mov eax, dword ptr [ebp - 4]
741a2ef6: and eax, 0xffff
741a2efb: mov ecx, dword ptr [ebp + 0xc]
741a2efe: and ecx, 0xffff
741a2f04: cmp eax, ecx
741a2f06: jge 0x741a3136
741a2f0c: mov eax, dword ptr [ebp - 4]
741a2f0f: and eax, 0xffff
741a2f14: cmp eax, 0x19
741a2f17: jge 0x741a3136
741a2f1d: push 0x102
741a2f22: mov eax, dword ptr [ebp - 4]
741a2f25: and eax, 0xffff
741a2f2a: mov ecx, dword ptr [ebp + 0x10]
741a2f2d: xor edx, edx
741a2f2f: mov dx, word ptr [ecx + eax*2]
741a2f33: push edx
741a2f34: mov eax, dword ptr [ebp + 8]
741a2f37: push eax
741a2f38: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a2f3e: mov dword ptr [ebp - 0xc], eax
741a2f41: push 0
741a2f43: mov eax, dword ptr [ebp - 4]
741a2f46: and eax, 0xffff
741a2f4b: push eax
741a2f4c: mov ecx, dword ptr [ebp - 0x7c]
741a2f4f: call 0x741a38f0
741a2f54: cmp dword ptr [ebp - 0xc], 0
741a2f58: je 0x741a3001
741a2f5e: mov eax, dword ptr [ebp - 0xc]
741a2f61: push eax
741a2f62: mov eax, dword ptr [ebp + 8]
741a2f65: push eax
741a2f66: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a2f6c: mov ecx, dword ptr [ebp - 4]
741a2f6f: and ecx, 0xffff
741a2f75: shl ecx, 4
741a2f78: mov edx, dword ptr [ebp - 0x7c]
741a2f7b: mov dword ptr [ecx + edx + 0x53], eax
741a2f7f: mov eax, dword ptr [ebp - 4]
741a2f82: and eax, 0xffff
741a2f87: shl eax, 4
741a2f8a: mov ecx, dword ptr [ebp - 0x7c]
741a2f8d: cmp dword ptr [eax + ecx + 0x53], 0
741a2f92: je 0x741a2fdd
741a2f98: mov eax, dword ptr [ebp - 4]
741a2f9b: and eax, 0xffff
741a2fa0: shl eax, 4
741a2fa3: mov ecx, dword ptr [ebp - 0x7c]
741a2fa6: mov eax, dword ptr [eax + ecx + 0x53]
741a2faa: push eax
741a2fab: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a2fb1: mov ecx, dword ptr [ebp - 4]
741a2fb4: and ecx, 0xffff
741a2fba: shl ecx, 4
741a2fbd: mov edx, dword ptr [ebp - 0x7c]
741a2fc0: mov dword ptr [ecx + edx + 0x57], eax
741a2fc4: mov eax, dword ptr [ebp - 4]
741a2fc7: and eax, 0xffff
741a2fcc: shl eax, 4
741a2fcf: mov ecx, dword ptr [ebp - 0x7c]
741a2fd2: cmp dword ptr [eax + ecx + 0x57], 0
741a2fd7: jne 0x741a2fe9
741a2fdd: mov dword ptr [ebp - 8], 0
741a2fe4: jmp 0x741a3136
741a2fe9: push 0
741a2feb: mov eax, dword ptr [ebp - 4]
741a2fee: and eax, 0xffff
741a2ff3: push eax
741a2ff4: mov ecx, dword ptr [ebp - 0x7c]
741a2ff7: call 0x741a3920
741a2ffc: jmp 0x741a312a
741a3001: mov dword ptr [ebp - 0x14], 0
741a3008: push 0x12c
741a300d: mov eax, dword ptr [ebp - 4]
741a3010: and eax, 0xffff
741a3015: mov ecx, dword ptr [ebp + 0x10]
741a3018: xor edx, edx
741a301a: mov dx, word ptr [ecx + eax*2]
741a301e: push edx
741a301f: mov eax, dword ptr [ebp + 8]
741a3022: push eax
741a3023: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a3029: mov dword ptr [ebp - 0x10], eax
741a302c: cmp dword ptr [ebp - 0x10], 0
741a3030: je 0x741a30da
741a3036: mov eax, dword ptr [ebp - 0x10]
741a3039: push eax
741a303a: mov eax, dword ptr [ebp + 8]
741a303d: push eax
741a303e: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a3044: mov ecx, dword ptr [ebp - 4]
741a3047: and ecx, 0xffff
741a304d: shl ecx, 4
741a3050: mov edx, dword ptr [ebp - 0x7c]
741a3053: mov dword ptr [ecx + edx + 0x53], eax
741a3057: mov eax, dword ptr [ebp - 4]
741a305a: and eax, 0xffff
741a305f: shl eax, 4
741a3062: mov ecx, dword ptr [ebp - 0x7c]
741a3065: cmp dword ptr [eax + ecx + 0x53], 0
741a306a: je 0x741a3096
741a3070: mov eax, dword ptr [ebp - 4]
741a3073: and eax, 0xffff
741a3078: shl eax, 4
741a307b: mov ecx, dword ptr [ebp - 0x7c]
741a307e: mov eax, dword ptr [eax + ecx + 0x53]
741a3082: push eax
741a3083: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a3089: mov dword ptr [ebp - 0x14], eax
741a308c: cmp dword ptr [ebp - 0x14], 0
741a3090: jne 0x741a30a2
741a3096: mov dword ptr [ebp - 8], 0
741a309d: jmp 0x741a3136
741a30a2: mov eax, dword ptr [ebp - 0x14]
741a30a5: xor ecx, ecx
741a30a7: mov cx, word ptr [eax]
741a30aa: push ecx
741a30ab: mov eax, dword ptr [ebp - 4]
741a30ae: and eax, 0xffff
741a30b3: push eax
741a30b4: mov ecx, dword ptr [ebp - 0x7c]
741a30b7: call 0x741a3920
741a30bc: mov eax, dword ptr [ebp - 0x14]
741a30bf: add eax, 2
741a30c2: mov ecx, dword ptr [ebp - 4]
741a30c5: and ecx, 0xffff
741a30cb: shl ecx, 4
741a30ce: mov edx, dword ptr [ebp - 0x7c]
741a30d1: mov dword ptr [ecx + edx + 0x57], eax
741a30d5: jmp 0x741a312a
741a30da: mov eax, dword ptr [ebp - 4]
741a30dd: and eax, 0xffff
741a30e2: mov ecx, dword ptr [ebp + 0x10]
741a30e5: xor edx, edx
741a30e7: mov dx, word ptr [ecx + eax*2]
741a30eb: push edx
741a30ec: push 0x741bf068
741a30f1: lea eax, [ebp - 0x78]
741a30f4: push eax
741a30f5: call dword ptr [0x741c45e4]   ; USER32.dll!wsprintfA
741a30fb: add esp, 0xc
741a30fe: mov eax, dword ptr [ebp - 4]
741a3101: and eax, 0xffff
741a3106: shl eax, 4
741a3109: mov ecx, dword ptr [ebp - 0x7c]
741a310c: mov dword ptr [eax + ecx + 0x53], 0
741a3114: mov eax, dword ptr [ebp - 4]
741a3117: and eax, 0xffff
741a311c: shl eax, 4
741a311f: mov ecx, dword ptr [ebp - 0x7c]
741a3122: mov dword ptr [eax + ecx + 0x57], 0
741a312a: mov eax, dword ptr [ebp - 0x7c]
741a312d: inc word ptr [eax + 0x46]
741a3131: jmp 0x741a2eef
741a3136: mov eax, dword ptr [ebp - 8]
741a3139: jmp 0x741a313e
741a313e: pop edi
741a313f: pop esi
741a3140: pop ebx
741a3141: leave 
741a3142: ret 0xc
741a3145: push ebp
741a3146: mov ebp, esp
741a3148: sub esp, 4
741a314b: push ebx
741a314c: push esi
741a314d: push edi
741a314e: mov dword ptr [ebp - 4], ecx
741a3151: mov eax, dword ptr [ebp - 4]
741a3154: xor ecx, ecx
741a3156: mov cx, word ptr [eax + 0x48]
741a315a: mov eax, dword ptr [ebp + 8]
741a315d: and eax, 0xffff
741a3162: cmp ecx, eax
741a3164: je 0x741a3183
741a316a: mov eax, dword ptr [ebp - 4]
741a316d: xor ecx, ecx
741a316f: mov cx, word ptr [eax + 0x46]
741a3173: mov eax, dword ptr [ebp + 8]
741a3176: and eax, 0xffff
741a317b: cmp ecx, eax
741a317d: jg 0x741a3188
741a3183: jmp 0x741a31aa
741a3188: mov ax, word ptr [ebp + 8]
741a318c: mov ecx, dword ptr [ebp - 4]
741a318f: mov word ptr [ecx + 0x48], ax
741a3193: mov eax, dword ptr [ebp - 4]
741a3196: mov word ptr [eax + 0x4a], 0xffff
741a319c: mov eax, dword ptr [ebp - 4]
741a319f: mov word ptr [eax + 0x50], 0xffff
741a31a5: jmp 0x741a31aa
741a31aa: pop edi
741a31ab: pop esi
741a31ac: pop ebx
741a31ad: leave 
741a31ae: ret 4
741a31b1: push ebp
741a31b2: mov ebp, esp
741a31b4: sub esp, 0x14
741a31b7: push ebx
741a31b8: push esi
741a31b9: push edi
741a31ba: mov dword ptr [ebp - 0x14], ecx
741a31bd: mov eax, dword ptr [ebp - 0x14]
741a31c0: xor ecx, ecx
741a31c2: mov cx, word ptr [eax + 0x48]
741a31c6: shl ecx, 4
741a31c9: mov eax, dword ptr [ebp - 0x14]
741a31cc: mov eax, dword ptr [ecx + eax + 0x57]
741a31d0: mov dword ptr [ebp - 0x10], eax
741a31d3: cmp dword ptr [ebp - 0x10], 0
741a31d7: jne 0x741a31e2
741a31dd: jmp 0x741a32ff
741a31e2: mov eax, dword ptr [ebp - 0x10]
741a31e5: xor ecx, ecx
741a31e7: mov cx, word ptr [eax]
741a31ea: mov eax, dword ptr [ebp + 8]
741a31ed: and eax, 0xffff
741a31f2: cmp ecx, eax
741a31f4: jle 0x741a3205
741a31fa: mov ax, word ptr [ebp + 8]
741a31fe: mov ecx, dword ptr [ebp - 0x14]
741a3201: mov word ptr [ecx + 0x4a], ax
741a3205: push 0
741a3207: mov eax, dword ptr [ebp - 0x14]
741a320a: xor ecx, ecx
741a320c: mov cx, word ptr [eax + 0x4a]
741a3210: mov eax, dword ptr [ebp - 0x10]
741a3213: xor edx, edx
741a3215: mov dx, word ptr [eax + ecx*8 + 8]
741a321a: push edx
741a321b: mov eax, dword ptr [ebp - 0x14]
741a321e: mov eax, dword ptr [eax + 8]
741a3221: push eax
741a3222: mov ecx, dword ptr [0x741c1ba8]
741a3228: call 0x741a5b89
741a322d: mov eax, dword ptr [ebp - 0x14]
741a3230: xor ecx, ecx
741a3232: mov cx, word ptr [eax + 0x4a]
741a3236: mov eax, dword ptr [ebp - 0x10]
741a3239: mov ax, word ptr [eax + ecx*8 + 6]
741a323e: mov word ptr [ebp - 4], ax
741a3242: mov eax, dword ptr [ebp - 0x14]
741a3245: xor ecx, ecx
741a3247: mov cx, word ptr [eax + 0x4a]
741a324b: mov eax, dword ptr [ebp - 0x10]
741a324e: movsx eax, word ptr [eax + ecx*8 + 2]
741a3253: test eax, eax
741a3255: jne 0x741a329d
741a325b: mov eax, dword ptr [ebp - 0x14]
741a325e: xor ecx, ecx
741a3260: mov cx, word ptr [eax + 0x4a]
741a3264: mov eax, dword ptr [ebp - 0x10]
741a3267: movsx eax, word ptr [eax + ecx*8 + 4]
741a326c: test eax, eax
741a326e: jne 0x741a329d
741a3274: mov eax, dword ptr [ebp - 0x14]
741a3277: xor ecx, ecx
741a3279: mov cx, word ptr [eax + 0x50]
741a327d: mov eax, dword ptr [ebp - 4]
741a3280: and eax, 0xffff
741a3285: cmp ecx, eax
741a3287: jne 0x741a329d
741a328d: mov ax, word ptr [ebp - 4]
741a3291: mov ecx, dword ptr [ebp - 0x14]
741a3294: mov word ptr [ecx + 0x50], ax
741a3298: jmp 0x741a32ff
741a329d: mov ax, word ptr [ebp - 4]
741a32a1: mov ecx, dword ptr [ebp - 0x14]
741a32a4: mov word ptr [ecx + 0x50], ax
741a32a8: mov eax, dword ptr [ebp - 0x14]
741a32ab: xor ecx, ecx
741a32ad: mov cx, word ptr [eax + 0x4a]
741a32b1: mov eax, dword ptr [ebp - 0x10]
741a32b4: movsx eax, word ptr [eax + ecx*8 + 2]
741a32b9: mov ecx, dword ptr [ebp - 0x14]
741a32bc: add eax, dword ptr [ecx + 0x16]
741a32bf: mov dword ptr [ebp - 0xc], eax
741a32c2: mov eax, dword ptr [ebp - 0x14]
741a32c5: xor ecx, ecx
741a32c7: mov cx, word ptr [eax + 0x4a]
741a32cb: mov eax, dword ptr [ebp - 0x10]
741a32ce: movsx eax, word ptr [eax + ecx*8 + 4]
741a32d3: mov ecx, dword ptr [ebp - 0x14]
741a32d6: add eax, dword ptr [ecx + 0x1a]
741a32d9: mov dword ptr [ebp - 8], eax
741a32dc: lea eax, [ebp - 0xc]
741a32df: push eax
741a32e0: mov eax, dword ptr [ebp - 0x14]
741a32e3: xor ecx, ecx
741a32e5: mov cx, word ptr [eax + 0x4a]
741a32e9: mov eax, dword ptr [ebp - 0x10]
741a32ec: mov ax, word ptr [eax + ecx*8 + 6]
741a32f1: push eax
741a32f2: mov ecx, dword ptr [ebp - 0x14]
741a32f5: call 0x741a2bca
741a32fa: jmp 0x741a32ff
741a32ff: pop edi
741a3300: pop esi
741a3301: pop ebx
741a3302: leave 
741a3303: ret 4
741a3306: push ebp
741a3307: mov ebp, esp
741a3309: sub esp, 0xc
741a330c: push ebx
741a330d: push esi
741a330e: push edi
741a330f: mov dword ptr [ebp - 0xc], ecx
741a3312: mov dword ptr [ebp - 4], 0
741a3319: mov eax, dword ptr [ebp - 0xc]
741a331c: xor ecx, ecx
741a331e: mov cx, word ptr [eax + 0x48]
741a3322: shl ecx, 4
741a3325: mov eax, dword ptr [ebp - 0xc]
741a3328: mov eax, dword ptr [ecx + eax + 0x57]
741a332c: mov dword ptr [ebp - 8], eax
741a332f: cmp dword ptr [ebp - 8], 0
741a3333: jne 0x741a3340
741a3339: xor eax, eax
741a333b: jmp 0x741a33bc
741a3340: mov eax, dword ptr [ebp - 8]
741a3343: xor ecx, ecx
741a3345: mov cx, word ptr [eax]
741a3348: test ecx, ecx
741a334a: jg 0x741a335f
741a3350: mov eax, 1
741a3355: jmp 0x741a33bc
741a335a: jmp 0x741a335f
741a335f: mov eax, dword ptr [ebp - 0xc]
741a3362: inc word ptr [eax + 0x4a]
741a3366: mov eax, dword ptr [ebp - 0xc]
741a3369: xor ecx, ecx
741a336b: mov cx, word ptr [eax + 0x4a]
741a336f: mov eax, dword ptr [ebp - 8]
741a3372: xor ebx, ebx
741a3374: mov bx, word ptr [eax]
741a3377: mov eax, ecx
741a3379: cdq 
741a337a: idiv ebx
741a337c: mov eax, dword ptr [ebp - 0xc]
741a337f: mov word ptr [eax + 0x4a], dx
741a3383: mov eax, dword ptr [ebp - 0xc]
741a3386: mov ax, word ptr [eax + 0x4a]
741a338a: push eax
741a338b: mov ecx, dword ptr [ebp - 0xc]
741a338e: call 0x741a31b1
741a3393: mov eax, dword ptr [ebp - 8]
741a3396: xor ecx, ecx
741a3398: mov cx, word ptr [eax]
741a339b: dec ecx
741a339c: mov eax, dword ptr [ebp - 0xc]
741a339f: xor edx, edx
741a33a1: mov dx, word ptr [eax + 0x4a]
741a33a5: cmp ecx, edx
741a33a7: jne 0x741a33b4
741a33ad: mov dword ptr [ebp - 4], 1
741a33b4: mov eax, dword ptr [ebp - 4]
741a33b7: jmp 0x741a33bc
741a33bc: pop edi
741a33bd: pop esi
741a33be: pop ebx
741a33bf: leave 
741a33c0: ret 
741a33c1: push ebp
741a33c2: mov ebp, esp
741a33c4: sub esp, 0xc
741a33c7: push ebx
741a33c8: push esi
741a33c9: push edi
741a33ca: mov dword ptr [ebp - 0xc], ecx
741a33cd: mov dword ptr [ebp - 8], 0
741a33d4: mov ecx, 0x741c15c8
741a33d9: call 0x741a39b0
741a33de: mov dword ptr [ebp - 4], eax
741a33e1: mov eax, dword ptr [ebp - 0xc]
741a33e4: xor ecx, ecx
741a33e6: mov cx, word ptr [eax + 0x48]
741a33ea: push ecx
741a33eb: mov ecx, dword ptr [ebp - 0xc]
741a33ee: call 0x741a3950
741a33f3: cmp eax, dword ptr [ebp - 4]
741a33f6: ja 0x741a3431
741a33fc: mov ecx, dword ptr [ebp - 0xc]
741a33ff: call 0x741a3306
741a3404: mov dword ptr [ebp - 8], eax
741a3407: mov eax, dword ptr [ebp - 0xc]
741a340a: xor ecx, ecx
741a340c: mov cx, word ptr [eax + 0x48]
741a3410: push ecx
741a3411: mov ecx, dword ptr [ebp - 0xc]
741a3414: call 0x741a3980
741a3419: mov ecx, dword ptr [ebp - 4]
741a341c: add ecx, eax
741a341e: push ecx
741a341f: mov eax, dword ptr [ebp - 0xc]
741a3422: xor ecx, ecx
741a3424: mov cx, word ptr [eax + 0x48]
741a3428: push ecx
741a3429: mov ecx, dword ptr [ebp - 0xc]
741a342c: call 0x741a38f0
741a3431: mov eax, dword ptr [ebp - 8]
741a3434: jmp 0x741a3439
741a3439: pop edi
741a343a: pop esi
741a343b: pop ebx
741a343c: leave 
741a343d: ret 
741a343e: push ebp
741a343f: mov ebp, esp
741a3441: sub esp, 0x28
741a3444: push ebx
741a3445: push esi
741a3446: push edi
741a3447: mov dword ptr [ebp - 0x28], ecx
741a344a: mov eax, dword ptr [ebp - 0x28]
741a344d: mov eax, dword ptr [eax + 0x36]
741a3450: push eax
741a3451: mov ecx, dword ptr [ebp - 0x28]
741a3454: add ecx, 0x52
741a3457: call 0x741a89c0
741a345c: mov dword ptr [ebp - 4], eax
741a345f: mov eax, dword ptr [ebp + 8]
741a3462: push eax
741a3463: mov eax, dword ptr [ebp - 0x28]
741a3466: add eax, 0x16
741a3469: push eax
741a346a: lea eax, [ebp - 0x14]
741a346d: push eax
741a346e: call dword ptr [0x741c45d8]   ; USER32.dll!IntersectRect
741a3474: mov eax, dword ptr [ebp - 0x14]
741a3477: mov ecx, dword ptr [ebp - 0x28]
741a347a: sub eax, dword ptr [ecx + 0x16]
741a347d: mov dword ptr [ebp - 0x18], eax
741a3480: mov eax, dword ptr [ebp - 0x10]
741a3483: mov ecx, dword ptr [ebp - 0x28]
741a3486: sub eax, dword ptr [ecx + 0x1a]
741a3489: mov dword ptr [ebp - 0x1c], eax
741a348c: mov eax, dword ptr [ebp - 0xc]
741a348f: sub eax, dword ptr [ebp - 0x14]
741a3492: mov dword ptr [ebp - 0x20], eax
741a3495: mov eax, dword ptr [ebp - 8]
741a3498: sub eax, dword ptr [ebp - 0x10]
741a349b: mov dword ptr [ebp - 0x24], eax
741a349e: call dword ptr [0x741c45e8]   ; USER32.dll!GetDesktopWindow
741a34a4: mov ecx, dword ptr [ebp - 0x28]
741a34a7: cmp eax, dword ptr [ecx + 0x36]
741a34aa: jne 0x741a34ea
741a34b0: push 0xcc0020
741a34b5: mov eax, dword ptr [ebp - 0x1c]
741a34b8: push eax
741a34b9: mov eax, dword ptr [ebp - 0x18]
741a34bc: push eax
741a34bd: mov ecx, dword ptr [ebp - 0x28]
741a34c0: call 0x741a37e0
741a34c5: push eax
741a34c6: mov eax, dword ptr [ebp - 0x24]
741a34c9: push eax
741a34ca: mov eax, dword ptr [ebp - 0x20]
741a34cd: push eax
741a34ce: mov eax, dword ptr [ebp - 0x1c]
741a34d1: push eax
741a34d2: mov eax, dword ptr [ebp - 0x18]
741a34d5: push eax
741a34d6: mov ecx, dword ptr [ebp - 0x28]
741a34d9: call 0x741a3870
741a34de: push eax
741a34df: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a34e5: jmp 0x741a350b
741a34ea: push 0x42
741a34ec: mov eax, dword ptr [ebp - 0x24]
741a34ef: push eax
741a34f0: mov eax, dword ptr [ebp - 0x20]
741a34f3: push eax
741a34f4: mov eax, dword ptr [ebp - 0x1c]
741a34f7: push eax
741a34f8: mov eax, dword ptr [ebp - 0x18]
741a34fb: push eax
741a34fc: mov ecx, dword ptr [ebp - 0x28]
741a34ff: call 0x741a3870
741a3504: push eax
741a3505: call dword ptr [0x741c4404]   ; GDI32.dll!PatBlt
741a350b: mov eax, dword ptr [ebp - 4]
741a350e: push eax
741a350f: mov ecx, dword ptr [ebp - 0x28]
741a3512: call 0x741a2ac4
741a3517: mov ecx, dword ptr [ebp - 0x28]
741a351a: add ecx, 0x52
741a351d: call 0x741a8a53
741a3522: jmp 0x741a3527
741a3527: pop edi
741a3528: pop esi
741a3529: pop ebx
741a352a: leave 
741a352b: ret 4
741a352e: push ebp
741a352f: mov ebp, esp
741a3531: sub esp, 4
741a3534: push ebx
741a3535: push esi
741a3536: push edi
741a3537: mov dword ptr [ebp - 4], ecx
741a353a: mov eax, dword ptr [ebp - 4]
741a353d: add eax, 0x16
741a3540: push eax
741a3541: mov ecx, dword ptr [ebp - 4]
741a3544: call 0x741a343e
741a3549: jmp 0x741a354e
741a354e: pop edi
741a354f: pop esi
741a3550: pop ebx
741a3551: leave 
741a3552: ret 
741a3553: push ebp
741a3554: mov ebp, esp
741a3556: sub esp, 4
741a3559: push ebx
741a355a: push esi
741a355b: push edi
741a355c: mov dword ptr [ebp - 4], ecx
741a355f: mov eax, dword ptr [ebp + 8]
741a3562: mov ecx, dword ptr [ebp - 4]
741a3565: mov dword ptr [ecx + 0x4c], eax
741a3568: mov eax, dword ptr [ebp + 8]
741a356b: push eax
741a356c: mov ecx, 0x741c15c8
741a3571: call 0x741a3ad0
741a3576: jmp 0x741a357b
741a357b: pop edi
741a357c: pop esi
741a357d: pop ebx
741a357e: leave 
741a357f: ret 4
741a3582: push ebp
741a3583: mov ebp, esp
741a3585: sub esp, 4
741a3588: push ebx
741a3589: push esi
741a358a: push edi
741a358b: mov dword ptr [ebp - 4], ecx
741a358e: push 1
741a3590: push 1
741a3592: mov ecx, dword ptr [ebp - 4]
741a3595: call 0x741a37e0
741a359a: push eax
741a359b: mov eax, dword ptr [ebp - 4]
741a359e: mov ecx, dword ptr [eax + 4]
741a35a1: call 0x741aff41
741a35a6: jmp 0x741a35ab
741a35ab: pop edi
741a35ac: pop esi
741a35ad: pop ebx
741a35ae: leave 
741a35af: ret 0xc
741a35b2: int3 
741a35b3: int3 
741a35b4: int3 
741a35b5: int3 
741a35b6: int3 
741a35b7: int3 
741a35b8: int3 
741a35b9: int3 
741a35ba: int3 
741a35bb: int3 
741a35bc: int3 
741a35bd: int3 
741a35be: int3 
741a35bf: int3 
741a35c0: push ebp
741a35c1: mov ebp, esp
741a35c3: sub esp, 4
741a35c6: push ebx
741a35c7: push esi
741a35c8: push edi
741a35c9: mov dword ptr [ebp - 4], ecx
741a35cc: mov eax, dword ptr [0x741bf194]
741a35d1: jmp 0x741a35d6
741a35d6: pop edi
741a35d7: pop esi
741a35d8: pop ebx
741a35d9: leave 
741a35da: ret 
741a35db: int3 
741a35dc: int3 
741a35dd: int3 
741a35de: int3 
741a35df: int3 
741a35e0: push ebp
741a35e1: mov ebp, esp
741a35e3: push -1
741a35e5: push 0x741a36b1
741a35ea: mov eax, dword ptr fs:[0]
741a35f0: push eax
741a35f1: mov dword ptr fs:[0], esp
741a35f8: sub esp, 8
741a35fb: push ebx
741a35fc: push esi
741a35fd: push edi
741a35fe: mov dword ptr [ebp - 0x14], ecx
741a3601: mov ecx, dword ptr [ebp - 0x14]
741a3604: add ecx, 0x10
741a3607: call 0x741a1e80
741a360c: mov dword ptr [ebp - 4], 0
741a3613: mov eax, dword ptr [ebp + 0xc]
741a3616: mov ecx, dword ptr [ebp - 0x14]
741a3619: mov dword ptr [ecx + 0xc], eax
741a361c: mov eax, dword ptr [ebp - 0x14]
741a361f: mov dword ptr [eax], 0
741a3625: mov eax, dword ptr [ebp - 0x14]
741a3628: mov eax, dword ptr [eax + 0xc]
741a362b: push eax
741a362c: mov ecx, dword ptr [ebp - 0x14]
741a362f: add ecx, 0x10
741a3632: call 0x741a89c0
741a3637: mov dword ptr [ebp - 0x10], eax
741a363a: mov eax, dword ptr [ebp - 0x10]
741a363d: push eax
741a363e: call dword ptr [0x741c43e8]   ; GDI32.dll!CreateCompatibleDC
741a3644: mov ecx, dword ptr [ebp - 0x14]
741a3647: mov dword ptr [ecx + 4], eax
741a364a: mov ecx, dword ptr [ebp - 0x14]
741a364d: add ecx, 0x10
741a3650: call 0x741a8a53
741a3655: cmp dword ptr [ebp + 8], 0
741a3659: je 0x741a3691
741a365f: mov eax, dword ptr [ebp - 0x14]
741a3662: cmp dword ptr [eax + 4], 0
741a3666: je 0x741a3691
741a366c: push 0
741a366e: mov eax, dword ptr [ebp + 8]
741a3671: push eax
741a3672: mov eax, dword ptr [ebp - 0x14]
741a3675: mov eax, dword ptr [eax + 4]
741a3678: push eax
741a3679: call dword ptr [0x741c4430]   ; GDI32.dll!SelectPalette
741a367f: mov ecx, dword ptr [ebp - 0x14]
741a3682: mov dword ptr [ecx], eax
741a3684: mov eax, dword ptr [ebp - 0x14]
741a3687: mov eax, dword ptr [eax + 4]
741a368a: push eax
741a368b: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a3691: jmp 0x741a3696
741a3696: mov dword ptr [ebp - 4], 0xffffffff
741a369d: mov eax, dword ptr [ebp - 0x14]
741a36a0: jmp 0x741a36bb
741a36a5: mov ecx, dword ptr [ebp - 0x14]
741a36a8: add ecx, 0x10
741a36ab: call 0x741a1ea0
741a36b0: ret 
741a36b1: mov eax, 0x741bdc38
741a36b6: jmp 0x741b5f10
741a36bb: mov ecx, dword ptr [ebp - 0xc]
741a36be: mov dword ptr fs:[0], ecx
741a36c5: pop edi
741a36c6: pop esi
741a36c7: pop ebx
741a36c8: leave 
741a36c9: ret 8
741a36cc: int3 
741a36cd: int3 
741a36ce: int3 
741a36cf: int3 
741a36d0: push ebp
741a36d1: mov ebp, esp
741a36d3: sub esp, 4
741a36d6: push ebx
741a36d7: push esi
741a36d8: push edi
741a36d9: mov dword ptr [ebp - 4], ecx
741a36dc: mov ecx, dword ptr [ebp - 4]
741a36df: call 0x741a3710
741a36e4: test byte ptr [ebp + 8], 1
741a36e8: je 0x741a36fa
741a36ee: mov eax, dword ptr [ebp - 4]
741a36f1: push eax
741a36f2: call 0x741b6140
741a36f7: add esp, 4
741a36fa: mov eax, dword ptr [ebp - 4]
741a36fd: jmp 0x741a3702
741a3702: pop edi
741a3703: pop esi
741a3704: pop ebx
741a3705: leave 
741a3706: ret 4
741a3709: int3 
741a370a: int3 
741a370b: int3 
741a370c: int3 
741a370d: int3 
741a370e: int3 
741a370f: int3 
741a3710: push ebp
741a3711: mov ebp, esp
741a3713: push -1
741a3715: push 0x741a37a7
741a371a: mov eax, dword ptr fs:[0]
741a3720: push eax
741a3721: mov dword ptr fs:[0], esp
741a3728: sub esp, 4
741a372b: push ebx
741a372c: push esi
741a372d: push edi
741a372e: mov dword ptr [ebp - 0x10], ecx
741a3731: mov dword ptr [ebp - 4], 0
741a3738: mov eax, dword ptr [ebp - 0x10]
741a373b: cmp dword ptr [eax + 4], 0
741a373f: jne 0x741a374a
741a3745: jmp 0x741a378a
741a374a: mov eax, dword ptr [ebp - 0x10]
741a374d: cmp dword ptr [eax], 0
741a3750: je 0x741a3778
741a3756: push 1
741a3758: mov eax, dword ptr [ebp - 0x10]
741a375b: mov eax, dword ptr [eax]
741a375d: push eax
741a375e: mov eax, dword ptr [ebp - 0x10]
741a3761: mov eax, dword ptr [eax + 4]
741a3764: push eax
741a3765: call dword ptr [0x741c4430]   ; GDI32.dll!SelectPalette
741a376b: mov eax, dword ptr [ebp - 0x10]
741a376e: mov eax, dword ptr [eax + 4]
741a3771: push eax
741a3772: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a3778: mov eax, dword ptr [ebp - 0x10]
741a377b: mov eax, dword ptr [eax + 4]
741a377e: push eax
741a377f: call dword ptr [0x741c43dc]   ; GDI32.dll!DeleteDC
741a3785: jmp 0x741a378a
741a378a: mov dword ptr [ebp - 4], 0xffffffff
741a3791: call 0x741a379b
741a3796: jmp 0x741a37b1
741a379b: mov ecx, dword ptr [ebp - 0x10]
741a379e: add ecx, 0x10
741a37a1: call 0x741a1ea0
741a37a6: ret 
741a37a7: mov eax, 0x741bdc60
741a37ac: jmp 0x741b5f10
741a37b1: mov eax, dword ptr [ebp - 0xc]
741a37b4: mov dword ptr fs:[0], eax
741a37ba: pop edi
741a37bb: pop esi
741a37bc: pop ebx
741a37bd: leave 
741a37be: ret 
741a37bf: int3 
741a37c0: push ebp
741a37c1: mov ebp, esp
741a37c3: sub esp, 4
741a37c6: push ebx
741a37c7: push esi
741a37c8: push edi
741a37c9: mov dword ptr [ebp - 4], ecx
741a37cc: mov eax, dword ptr [ebp - 4]
741a37cf: mov eax, dword ptr [eax]
741a37d1: mov ax, word ptr [eax + 0xe]
741a37d5: jmp 0x741a37da
741a37da: pop edi
741a37db: pop esi
741a37dc: pop ebx
741a37dd: leave 
741a37de: ret 
741a37df: int3 
741a37e0: push ebp
741a37e1: mov ebp, esp
741a37e3: sub esp, 4
741a37e6: push ebx
741a37e7: push esi
741a37e8: push edi
741a37e9: mov dword ptr [ebp - 4], ecx
741a37ec: mov eax, dword ptr [ebp - 4]
741a37ef: cmp dword ptr [eax + 0x26], 0
741a37f3: jne 0x741a3800
741a37f9: xor eax, eax
741a37fb: jmp 0x741a380b
741a3800: mov eax, dword ptr [ebp - 4]
741a3803: mov ecx, dword ptr [eax + 0x26]
741a3806: call 0x741a3820
741a380b: jmp 0x741a3810
741a3810: pop edi
741a3811: pop esi
741a3812: pop ebx
741a3813: leave 
741a3814: ret 
741a3815: int3 
741a3816: int3 
741a3817: int3 
741a3818: int3 
741a3819: int3 
741a381a: int3 
741a381b: int3 
741a381c: int3 
741a381d: int3 
741a381e: int3 
741a381f: int3 
741a3820: push ebp
741a3821: mov ebp, esp
741a3823: sub esp, 4
741a3826: push ebx
741a3827: push esi
741a3828: push edi
741a3829: mov dword ptr [ebp - 4], ecx
741a382c: mov eax, dword ptr [ebp - 4]
741a382f: cmp dword ptr [eax], 0
741a3832: je 0x741a3852
741a3838: mov eax, dword ptr [ebp - 4]
741a383b: cmp dword ptr [eax + 4], 0
741a383f: je 0x741a3852
741a3845: mov eax, dword ptr [ebp - 4]
741a3848: mov eax, dword ptr [eax + 4]
741a384b: push eax
741a384c: call dword ptr [0x741c43d8]   ; GDI32.dll!RealizePalette
741a3852: mov eax, dword ptr [ebp - 4]
741a3855: mov eax, dword ptr [eax + 4]
741a3858: jmp 0x741a385d
741a385d: pop edi
741a385e: pop esi
741a385f: pop ebx
741a3860: leave 
741a3861: ret 
741a3862: int3 
741a3863: int3 
741a3864: int3 
741a3865: int3 
741a3866: int3 
741a3867: int3 
741a3868: int3 
741a3869: int3 
741a386a: int3 
741a386b: int3 
741a386c: int3 
741a386d: int3 
741a386e: int3 
741a386f: int3 
741a3870: push ebp
741a3871: mov ebp, esp
741a3873: sub esp, 4
741a3876: push ebx
741a3877: push esi
741a3878: push edi
741a3879: mov dword ptr [ebp - 4], ecx
741a387c: mov eax, dword ptr [ebp - 4]
741a387f: cmp dword ptr [eax + 0x2a], 0
741a3883: jne 0x741a3890
741a3889: xor eax, eax
741a388b: jmp 0x741a389b
741a3890: mov eax, dword ptr [ebp - 4]
741a3893: mov ecx, dword ptr [eax + 0x2a]
741a3896: call 0x741a3820
741a389b: jmp 0x741a38a0
741a38a0: pop edi
741a38a1: pop esi
741a38a2: pop ebx
741a38a3: leave 
741a38a4: ret 
741a38a5: int3 
741a38a6: int3 
741a38a7: int3 
741a38a8: int3 
741a38a9: int3 
741a38aa: int3 
741a38ab: int3 
741a38ac: int3 
741a38ad: int3 
741a38ae: int3 
741a38af: int3 
741a38b0: push ebp
741a38b1: mov ebp, esp
741a38b3: sub esp, 4
741a38b6: push ebx
741a38b7: push esi
741a38b8: push edi
741a38b9: mov dword ptr [ebp - 4], ecx
741a38bc: mov eax, dword ptr [ebp - 4]
741a38bf: cmp dword ptr [eax + 0x32], 0
741a38c3: jne 0x741a38d0
741a38c9: xor eax, eax
741a38cb: jmp 0x741a38db
741a38d0: mov eax, dword ptr [ebp - 4]
741a38d3: mov ecx, dword ptr [eax + 0x32]
741a38d6: call 0x741a3820
741a38db: jmp 0x741a38e0
741a38e0: pop edi
741a38e1: pop esi
741a38e2: pop ebx
741a38e3: leave 
741a38e4: ret 
741a38e5: int3 
741a38e6: int3 
741a38e7: int3 
741a38e8: int3 
741a38e9: int3 
741a38ea: int3 
741a38eb: int3 
741a38ec: int3 
741a38ed: int3 
741a38ee: int3 
741a38ef: int3 
741a38f0: push ebp
741a38f1: mov ebp, esp
741a38f3: sub esp, 4
741a38f6: push ebx
741a38f7: push esi
741a38f8: push edi
741a38f9: mov dword ptr [ebp - 4], ecx
741a38fc: mov eax, dword ptr [ebp + 0xc]
741a38ff: mov ecx, dword ptr [ebp + 8]
741a3902: shl ecx, 4
741a3905: mov edx, dword ptr [ebp - 4]
741a3908: mov dword ptr [ecx + edx + 0x5f], eax
741a390c: jmp 0x741a3911
741a3911: pop edi
741a3912: pop esi
741a3913: pop ebx
741a3914: leave 
741a3915: ret 8
741a3918: int3 
741a3919: int3 
741a391a: int3 
741a391b: int3 
741a391c: int3 
741a391d: int3 
741a391e: int3 
741a391f: int3 
741a3920: push ebp
741a3921: mov ebp, esp
741a3923: sub esp, 4
741a3926: push ebx
741a3927: push esi
741a3928: push edi
741a3929: mov dword ptr [ebp - 4], ecx
741a392c: mov eax, dword ptr [ebp + 0xc]
741a392f: mov ecx, dword ptr [ebp + 8]
741a3932: shl ecx, 4
741a3935: mov edx, dword ptr [ebp - 4]
741a3938: mov dword ptr [ecx + edx + 0x5b], eax
741a393c: jmp 0x741a3941
741a3941: pop edi
741a3942: pop esi
741a3943: pop ebx
741a3944: leave 
741a3945: ret 8
741a3948: int3 
741a3949: int3 
741a394a: int3 
741a394b: int3 
741a394c: int3 
741a394d: int3 
741a394e: int3 
741a394f: int3 
741a3950: push ebp
741a3951: mov ebp, esp
741a3953: sub esp, 4
741a3956: push ebx
741a3957: push esi
741a3958: push edi
741a3959: mov dword ptr [ebp - 4], ecx
741a395c: mov eax, dword ptr [ebp + 8]
741a395f: shl eax, 4
741a3962: mov ecx, dword ptr [ebp - 4]
741a3965: mov eax, dword ptr [eax + ecx + 0x5f]
741a3969: jmp 0x741a396e
741a396e: pop edi
741a396f: pop esi
741a3970: pop ebx
741a3971: leave 
741a3972: ret 4
741a3975: int3 
741a3976: int3 
741a3977: int3 
741a3978: int3 
741a3979: int3 
741a397a: int3 
741a397b: int3 
741a397c: int3 
741a397d: int3 
741a397e: int3 
741a397f: int3 
741a3980: push ebp
741a3981: mov ebp, esp
741a3983: sub esp, 4
741a3986: push ebx
741a3987: push esi
741a3988: push edi
741a3989: mov dword ptr [ebp - 4], ecx
741a398c: mov eax, dword ptr [ebp + 8]
741a398f: shl eax, 4
741a3992: mov ecx, dword ptr [ebp - 4]
741a3995: mov eax, dword ptr [eax + ecx + 0x5b]
741a3999: jmp 0x741a399e
741a399e: pop edi
741a399f: pop esi
741a39a0: pop ebx
741a39a1: leave 
741a39a2: ret 4
741a39a5: int3 
741a39a6: int3 
741a39a7: int3 
741a39a8: int3 
741a39a9: int3 
741a39aa: int3 
741a39ab: int3 
741a39ac: int3 
741a39ad: int3 
741a39ae: int3 
741a39af: int3 
741a39b0: push ebp
741a39b1: mov ebp, esp
741a39b3: sub esp, 4
741a39b6: push ebx
741a39b7: push esi
741a39b8: push edi
741a39b9: mov dword ptr [ebp - 4], ecx
741a39bc: mov eax, dword ptr [ebp - 4]
741a39bf: mov eax, dword ptr [eax + 0x175]
741a39c5: jmp 0x741a39ca
741a39ca: pop edi
741a39cb: pop esi
741a39cc: pop ebx
741a39cd: leave 
741a39ce: ret 
741a39cf: int3 
741a39d0: push ebp
741a39d1: mov ebp, esp
741a39d3: sub esp, 4
741a39d6: push ebx
741a39d7: push esi
741a39d8: push edi
741a39d9: mov dword ptr [ebp - 4], ecx
741a39dc: mov eax, dword ptr [ebp - 4]
741a39df: cmp dword ptr [eax + 0x19b], 3
741a39e6: je 0x741a3a04
741a39ec: mov eax, dword ptr [ebp + 8]
741a39ef: push eax
741a39f0: mov ecx, dword ptr [ebp - 4]
741a39f3: call 0x741a3a50
741a39f8: mov ecx, eax
741a39fa: call 0x741a3a20
741a39ff: jmp 0x741a3a09
741a3a04: mov eax, 0xffffffff
741a3a09: jmp 0x741a3a0e
741a3a0e: pop edi
741a3a0f: pop esi
741a3a10: pop ebx
741a3a11: leave 
741a3a12: ret 4
741a3a15: int3 
741a3a16: int3 
741a3a17: int3 
741a3a18: int3 
741a3a19: int3 
741a3a1a: int3 
741a3a1b: int3 
741a3a1c: int3 
741a3a1d: int3 
741a3a1e: int3 
741a3a1f: int3 
741a3a20: push ebp
741a3a21: mov ebp, esp
741a3a23: sub esp, 4
741a3a26: push ebx
741a3a27: push esi
741a3a28: push edi
741a3a29: mov dword ptr [ebp - 4], ecx
741a3a2c: mov eax, dword ptr [ebp + 8]
741a3a2f: mov ecx, dword ptr [ebp - 4]
741a3a32: mov eax, dword ptr [ecx + eax*4 + 8]
741a3a36: jmp 0x741a3a3b
741a3a3b: pop edi
741a3a3c: pop esi
741a3a3d: pop ebx
741a3a3e: leave 
741a3a3f: ret 4
741a3a42: int3 
741a3a43: int3 
741a3a44: int3 
741a3a45: int3 
741a3a46: int3 
741a3a47: int3 
741a3a48: int3 
741a3a49: int3 
741a3a4a: int3 
741a3a4b: int3 
741a3a4c: int3 
741a3a4d: int3 
741a3a4e: int3 
741a3a4f: int3 
741a3a50: push ebp
741a3a51: mov ebp, esp
741a3a53: sub esp, 4
741a3a56: push ebx
741a3a57: push esi
741a3a58: push edi
741a3a59: mov dword ptr [ebp - 4], ecx
741a3a5c: mov eax, dword ptr [ebp - 4]
741a3a5f: mov eax, dword ptr [eax + 0x197]
741a3a65: jmp 0x741a3a6a
741a3a6a: pop edi
741a3a6b: pop esi
741a3a6c: pop ebx
741a3a6d: leave 
741a3a6e: ret 
741a3a6f: int3 
741a3a70: push ebp
741a3a71: mov ebp, esp
741a3a73: sub esp, 4
741a3a76: push ebx
741a3a77: push esi
741a3a78: push edi
741a3a79: mov dword ptr [ebp - 4], ecx
741a3a7c: mov eax, dword ptr [ebp - 4]
741a3a7f: cmp dword ptr [eax + 0x19b], 3
741a3a86: je 0x741a3aa0
741a3a8c: mov ecx, dword ptr [ebp - 4]
741a3a8f: call 0x741a3a50
741a3a94: mov ecx, eax
741a3a96: call 0x741a3ab0
741a3a9b: jmp 0x741a3aa2
741a3aa0: xor eax, eax
741a3aa2: jmp 0x741a3aa7
741a3aa7: pop edi
741a3aa8: pop esi
741a3aa9: pop ebx
741a3aaa: leave 
741a3aab: ret 
741a3aac: int3 
741a3aad: int3 
741a3aae: int3 
741a3aaf: int3 
741a3ab0: push ebp
741a3ab1: mov ebp, esp
741a3ab3: sub esp, 4
741a3ab6: push ebx
741a3ab7: push esi
741a3ab8: push edi
741a3ab9: mov dword ptr [ebp - 4], ecx
741a3abc: mov eax, dword ptr [ebp - 4]
741a3abf: mov eax, dword ptr [eax + 0x328]
741a3ac5: jmp 0x741a3aca
741a3aca: pop edi
741a3acb: pop esi
741a3acc: pop ebx
741a3acd: leave 
741a3ace: ret 
741a3acf: int3 
741a3ad0: push ebp
741a3ad1: mov ebp, esp
741a3ad3: sub esp, 4
741a3ad6: push ebx
741a3ad7: push esi
741a3ad8: push edi
741a3ad9: mov dword ptr [ebp - 4], ecx
741a3adc: cmp dword ptr [ebp + 8], 1
741a3ae0: jne 0x741a3af4
741a3ae6: mov eax, dword ptr [ebp - 4]
741a3ae9: inc dword ptr [eax + 0x187]
741a3aef: jmp 0x741a3afd
741a3af4: mov eax, dword ptr [ebp - 4]
741a3af7: dec dword ptr [eax + 0x187]
741a3afd: jmp 0x741a3b02
741a3b02: pop edi
741a3b03: pop esi
741a3b04: pop ebx
741a3b05: leave 
741a3b06: ret 4
741a3b09: int3 
741a3b0a: int3 
741a3b0b: int3 
741a3b0c: int3 
741a3b0d: int3 
741a3b0e: int3 
741a3b0f: int3 
741a3b10: push ebp
741a3b11: mov ebp, esp
741a3b13: push ebx
741a3b14: push esi
741a3b15: push edi
741a3b16: cmp dword ptr [ebp + 8], 0
741a3b1a: jne 0x741a3b29
741a3b20: mov ax, 0xffff
741a3b24: jmp 0x741a3b7e
741a3b29: mov eax, dword ptr [ebp + 0x10]
741a3b2c: and eax, 0xffff
741a3b31: cmp eax, 2
741a3b34: jne 0x741a3b4f
741a3b3a: push -1
741a3b3c: push 1
741a3b3e: mov eax, dword ptr [ebp + 0xc]
741a3b41: push eax
741a3b42: mov ecx, dword ptr [ebp + 8]
741a3b45: call 0x741a28e1
741a3b4a: jmp 0x741a3b7e
741a3b4f: mov eax, dword ptr [ebp + 0x10]
741a3b52: and eax, 0xffff
741a3b57: cmp eax, 1
741a3b5a: jne 0x741a3b75
741a3b60: push 1
741a3b62: push -1
741a3b64: mov eax, dword ptr [ebp + 0xc]
741a3b67: push eax
741a3b68: mov ecx, dword ptr [ebp + 8]
741a3b6b: call 0x741a28e1
741a3b70: jmp 0x741a3b7e
741a3b75: mov ax, 0xffff
741a3b79: jmp 0x741a3b7e
741a3b7e: pop edi
741a3b7f: pop esi
741a3b80: pop ebx
741a3b81: leave 
741a3b82: ret 0xc
741a3b85: push ebp
741a3b86: mov ebp, esp
741a3b88: push -1
741a3b8a: push 0x741a3cb7
741a3b8f: mov eax, dword ptr fs:[0]
741a3b95: push eax
741a3b96: mov dword ptr fs:[0], esp
741a3b9d: sub esp, 0x14
741a3ba0: push ebx
741a3ba1: push esi
741a3ba2: push edi
741a3ba3: mov ecx, 0x741c15c8
741a3ba8: call 0x741a1ec0
741a3bad: test eax, eax
741a3baf: jne 0x741a3bbc
741a3bb5: xor eax, eax
741a3bb7: jmp 0x741a3cc1
741a3bbc: mov ecx, 0x741c15c8
741a3bc1: call 0x741a4910
741a3bc6: cmp eax, 1
741a3bc9: jne 0x741a3bd6
741a3bcf: xor eax, eax
741a3bd1: jmp 0x741a3cc1
741a3bd6: push 0x1e3
741a3bdb: call 0x741b6150
741a3be0: add esp, 4
741a3be3: mov dword ptr [ebp - 0x14], eax
741a3be6: mov dword ptr [ebp - 4], 0
741a3bed: cmp dword ptr [ebp - 0x14], 0
741a3bf1: je 0x741a3c32
741a3bf7: mov eax, dword ptr [ebp + 0x24]
741a3bfa: push eax
741a3bfb: mov eax, dword ptr [ebp + 0x20]
741a3bfe: push eax
741a3bff: mov eax, dword ptr [ebp + 0x1c]
741a3c02: push eax
741a3c03: mov eax, dword ptr [ebp + 0x18]
741a3c06: push eax
741a3c07: mov eax, dword ptr [ebp + 0x14]
741a3c0a: push eax
741a3c0b: mov eax, dword ptr [ebp + 0x10]
741a3c0e: push eax
741a3c0f: mov eax, dword ptr [ebp + 0xc]
741a3c12: push eax
741a3c13: mov ecx, 0x741c15c8
741a3c18: call 0x741a49e0
741a3c1d: push eax
741a3c1e: mov eax, dword ptr [ebp + 8]
741a3c21: push eax
741a3c22: mov ecx, dword ptr [ebp - 0x14]
741a3c25: call 0x741a2003
741a3c2a: mov dword ptr [ebp - 0x18], eax
741a3c2d: jmp 0x741a3c39
741a3c32: mov dword ptr [ebp - 0x18], 0
741a3c39: mov dword ptr [ebp - 4], 0xffffffff
741a3c40: mov eax, dword ptr [ebp - 0x18]
741a3c43: mov dword ptr [ebp - 0x10], eax
741a3c46: mov ecx, dword ptr [ebp - 0x10]
741a3c49: call 0x741a46c0
741a3c4e: test eax, eax
741a3c50: je 0x741a3c68
741a3c56: mov ecx, 0x741c15c8
741a3c5b: call 0x741a1ec0
741a3c60: test eax, eax
741a3c62: jne 0x741a3c94
741a3c68: mov eax, dword ptr [ebp - 0x10]
741a3c6b: mov dword ptr [ebp - 0x20], eax
741a3c6e: mov eax, dword ptr [ebp - 0x20]
741a3c71: mov dword ptr [ebp - 0x1c], eax
741a3c74: cmp dword ptr [ebp - 0x1c], 0
741a3c78: je 0x741a3c8d
741a3c7e: push 1
741a3c80: mov ecx, dword ptr [ebp - 0x1c]
741a3c83: call 0x741a4640
741a3c88: jmp 0x741a3c8d
741a3c8d: xor eax, eax
741a3c8f: jmp 0x741a3cc1
741a3c94: mov eax, dword ptr [ebp - 0x10]
741a3c97: push eax
741a3c98: mov ecx, 0x741c15c8
741a3c9d: call 0x741a4a30
741a3ca2: mov eax, dword ptr [ebp - 0x10]
741a3ca5: jmp 0x741a3cc1
741a3caa: mov eax, dword ptr [ebp - 0x14]
741a3cad: push eax
741a3cae: call 0x741b6140
741a3cb3: add esp, 4
741a3cb6: ret 
741a3cb7: mov eax, 0x741bdc88
741a3cbc: jmp 0x741b5f10
741a3cc1: mov ecx, dword ptr [ebp - 0xc]
741a3cc4: mov dword ptr fs:[0], ecx
741a3ccb: pop edi
741a3ccc: pop esi
741a3ccd: pop ebx
741a3cce: leave 
741a3ccf: ret 0x20
741a3cd2: push ebp
741a3cd3: mov ebp, esp
741a3cd5: sub esp, 0x44
741a3cd8: push ebx
741a3cd9: push esi
741a3cda: push edi
741a3cdb: mov dword ptr [ebp - 0x40], 0
741a3ce2: mov ecx, 0x741c15c8
741a3ce7: call 0x741a1ec0
741a3cec: test eax, eax
741a3cee: jne 0x741a3cfb
741a3cf4: xor eax, eax
741a3cf6: jmp 0x741a3f24
741a3cfb: mov ecx, 0x741c15c8
741a3d00: call 0x741a4910
741a3d05: cmp eax, 1
741a3d08: jne 0x741a3d15
741a3d0e: xor eax, eax
741a3d10: jmp 0x741a3f24
741a3d15: mov eax, dword ptr [ebp + 8]
741a3d18: mov dword ptr [ebp - 0x3c], eax
741a3d1b: push 0x100
741a3d20: mov eax, dword ptr [ebp + 0xc]
741a3d23: and eax, 0xffff
741a3d28: push eax
741a3d29: mov eax, dword ptr [ebp - 0x3c]
741a3d2c: push eax
741a3d2d: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a3d33: mov dword ptr [ebp - 0xc], eax
741a3d36: cmp dword ptr [ebp - 0xc], 0
741a3d3a: jne 0x741a3d66
741a3d40: lea eax, [ebp - 0x3c]
741a3d43: push eax
741a3d44: mov eax, dword ptr [ebp + 0xc]
741a3d47: push eax
741a3d48: mov ecx, 0x741c15c8
741a3d4d: call 0x741a9e49
741a3d52: mov dword ptr [ebp - 0xc], eax
741a3d55: cmp dword ptr [ebp - 0xc], 0
741a3d59: jne 0x741a3d66
741a3d5f: xor eax, eax
741a3d61: jmp 0x741a3f24
741a3d66: mov eax, dword ptr [ebp - 0xc]
741a3d69: push eax
741a3d6a: mov eax, dword ptr [ebp - 0x3c]
741a3d6d: push eax
741a3d6e: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a3d74: mov dword ptr [ebp - 0x40], eax
741a3d77: cmp dword ptr [ebp - 0x40], 0
741a3d7b: jne 0x741a3d88
741a3d81: xor eax, eax
741a3d83: jmp 0x741a3f24
741a3d88: mov eax, dword ptr [ebp - 0x40]
741a3d8b: push eax
741a3d8c: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a3d92: mov dword ptr [ebp - 4], eax
741a3d95: cmp dword ptr [ebp - 4], 0
741a3d99: jne 0x741a3da6
741a3d9f: xor eax, eax
741a3da1: jmp 0x741a3f24
741a3da6: mov eax, dword ptr [ebp - 4]
741a3da9: mov ax, word ptr [eax]
741a3dac: mov word ptr [ebp - 0x34], ax
741a3db0: mov eax, dword ptr [ebp - 4]
741a3db3: mov ax, word ptr [eax + 2]
741a3db7: mov word ptr [ebp - 0x10], ax
741a3dbb: mov eax, dword ptr [ebp - 4]
741a3dbe: add eax, 4
741a3dc1: mov dword ptr [ebp - 0x30], eax
741a3dc4: mov dword ptr [ebp - 8], 0
741a3dcb: mov dword ptr [ebp - 0x24], 0
741a3dd2: push 0x101
741a3dd7: mov eax, dword ptr [ebp - 0x34]
741a3dda: and eax, 0xffff
741a3ddf: push eax
741a3de0: mov eax, dword ptr [ebp - 0x3c]
741a3de3: push eax
741a3de4: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a3dea: mov dword ptr [ebp - 8], eax
741a3ded: cmp dword ptr [ebp - 8], 0
741a3df1: je 0x741a3e29
741a3df7: mov eax, dword ptr [ebp - 8]
741a3dfa: push eax
741a3dfb: mov eax, dword ptr [ebp - 0x3c]
741a3dfe: push eax
741a3dff: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a3e05: mov dword ptr [ebp - 0x24], eax
741a3e08: cmp dword ptr [ebp - 0x24], 0
741a3e0c: je 0x741a3e29
741a3e12: mov eax, dword ptr [ebp - 0x24]
741a3e15: push eax
741a3e16: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a3e1c: mov dword ptr [ebp - 0x14], eax
741a3e1f: cmp dword ptr [ebp - 0x14], 0
741a3e23: jne 0x741a3e3a
741a3e29: mov eax, dword ptr [ebp - 0x40]
741a3e2c: push eax
741a3e2d: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a3e33: xor eax, eax
741a3e35: jmp 0x741a3f24
741a3e3a: mov dword ptr [ebp - 0x2c], 0
741a3e41: mov eax, dword ptr [ebp - 0x14]
741a3e44: xor ecx, ecx
741a3e46: mov cx, word ptr [eax + 2]
741a3e4a: test ecx, ecx
741a3e4c: je 0x741a3e69
741a3e52: mov eax, dword ptr [ebp - 0x14]
741a3e55: mov ax, word ptr [eax + 2]
741a3e59: mov word ptr [ebp - 0x1c], ax
741a3e5d: mov dword ptr [ebp - 0x2c], 1
741a3e64: jmp 0x741a3e73
741a3e69: mov eax, dword ptr [ebp - 0x14]
741a3e6c: mov ax, word ptr [eax]
741a3e6f: mov word ptr [ebp - 0x1c], ax
741a3e73: mov eax, dword ptr [ebp - 0x14]
741a3e76: mov ax, word ptr [eax + 8]
741a3e7a: mov word ptr [ebp - 0x18], ax
741a3e7e: mov eax, dword ptr [ebp - 0x14]
741a3e81: mov ax, word ptr [eax + 0xa]
741a3e85: mov word ptr [ebp - 0x28], ax
741a3e89: mov eax, dword ptr [ebp - 0x14]
741a3e8c: mov eax, dword ptr [eax + 4]
741a3e8f: mov dword ptr [ebp - 0x38], eax
741a3e92: mov eax, dword ptr [ebp - 0x2c]
741a3e95: push eax
741a3e96: mov eax, dword ptr [ebp - 0x30]
741a3e99: push eax
741a3e9a: mov eax, dword ptr [ebp - 0x10]
741a3e9d: push eax
741a3e9e: mov eax, dword ptr [ebp - 0x38]
741a3ea1: push eax
741a3ea2: mov eax, dword ptr [ebp - 0x28]
741a3ea5: push eax
741a3ea6: mov eax, dword ptr [ebp - 0x18]
741a3ea9: push eax
741a3eaa: mov eax, dword ptr [ebp - 0x1c]
741a3ead: push eax
741a3eae: mov eax, dword ptr [ebp - 0x3c]
741a3eb1: push eax
741a3eb2: call 0x741a3b85
741a3eb7: mov dword ptr [ebp - 0x20], eax
741a3eba: cmp dword ptr [ebp - 0x20], 0
741a3ebe: je 0x741a3f1c
741a3ec4: mov word ptr [ebp - 0x44], 0
741a3eca: jmp 0x741a3ed3
741a3ecf: inc word ptr [ebp - 0x44]
741a3ed3: mov eax, dword ptr [ebp - 0x28]
741a3ed6: and eax, 0xffff
741a3edb: mov ecx, dword ptr [ebp - 0x44]
741a3ede: and ecx, 0xffff
741a3ee4: cmp eax, ecx
741a3ee6: jle 0x741a3f1c
741a3eec: mov eax, dword ptr [ebp - 0x44]
741a3eef: and eax, 0xffff
741a3ef4: mov ecx, dword ptr [ebp - 0x14]
741a3ef7: mov ax, word ptr [ecx + eax*4 + 0xe]
741a3efc: push eax
741a3efd: mov eax, dword ptr [ebp - 0x44]
741a3f00: and eax, 0xffff
741a3f05: mov ecx, dword ptr [ebp - 0x14]
741a3f08: mov ax, word ptr [ecx + eax*4 + 0xc]
741a3f0d: push eax
741a3f0e: mov eax, dword ptr [ebp - 0x20]
741a3f11: push eax
741a3f12: call 0x741a3b10
741a3f17: jmp 0x741a3ecf
741a3f1c: mov eax, dword ptr [ebp - 0x20]
741a3f1f: jmp 0x741a3f24
741a3f24: pop edi
741a3f25: pop esi
741a3f26: pop ebx
741a3f27: leave 
741a3f28: ret 8
741a3f2b: push ebp
741a3f2c: mov ebp, esp
741a3f2e: sub esp, 4
741a3f31: push ebx
741a3f32: push esi
741a3f33: push edi
741a3f34: mov ecx, 0x741c15c8
741a3f39: call 0x741a1ec0
741a3f3e: test eax, eax
741a3f40: jne 0x741a3f4d
741a3f46: xor eax, eax
741a3f48: jmp 0x741a3f9f
741a3f4d: mov ecx, 0x741c15c8
741a3f52: call 0x741a4910
741a3f57: cmp eax, 1
741a3f5a: jne 0x741a3f67
741a3f60: xor eax, eax
741a3f62: jmp 0x741a3f9f
741a3f67: mov eax, dword ptr [ebp + 0xc]
741a3f6a: push eax
741a3f6b: mov eax, dword ptr [ebp + 8]
741a3f6e: push eax
741a3f6f: call 0x741a3cd2
741a3f74: mov dword ptr [ebp - 4], eax
741a3f77: cmp dword ptr [ebp - 4], 0
741a3f7b: jne 0x741a3f88
741a3f81: xor eax, eax
741a3f83: jmp 0x741a3f9f
741a3f88: mov eax, dword ptr [ebp + 0x10]
741a3f8b: push eax
741a3f8c: push 0
741a3f8e: mov eax, dword ptr [ebp - 4]
741a3f91: push eax
741a3f92: call 0x741a43e1
741a3f97: mov eax, dword ptr [ebp - 4]
741a3f9a: jmp 0x741a3f9f
741a3f9f: pop edi
741a3fa0: pop esi
741a3fa1: pop ebx
741a3fa2: leave 
741a3fa3: ret 0xc
741a3fa6: push ebp
741a3fa7: mov ebp, esp
741a3fa9: push -1
741a3fab: push 0x741a425c
741a3fb0: mov eax, dword ptr fs:[0]
741a3fb6: push eax
741a3fb7: mov dword ptr fs:[0], esp
741a3fbe: sub esp, 0x3c
741a3fc1: push ebx
741a3fc2: push esi
741a3fc3: push edi
741a3fc4: mov dword ptr [ebp - 0x20], 0
741a3fcb: mov ecx, 0x741c15c8
741a3fd0: call 0x741a1ec0
741a3fd5: test eax, eax
741a3fd7: jne 0x741a3fe4
741a3fdd: xor eax, eax
741a3fdf: jmp 0x741a4266
741a3fe4: mov ecx, 0x741c15c8
741a3fe9: call 0x741a4910
741a3fee: cmp eax, 1
741a3ff1: jne 0x741a3ffe
741a3ff7: xor eax, eax
741a3ff9: jmp 0x741a4266
741a3ffe: mov dword ptr [ebp - 0x38], 0
741a4005: mov dword ptr [ebp - 0x24], 0
741a400c: mov dword ptr [ebp - 0x1c], 0
741a4013: mov dword ptr [ebp - 0x10], 0
741a401a: mov dword ptr [ebp - 0x18], 0
741a4021: mov dword ptr [ebp - 0x34], 0
741a4028: mov eax, dword ptr [ebp + 8]
741a402b: mov dword ptr [ebp - 0x34], eax
741a402e: push 0x100
741a4033: mov eax, dword ptr [ebp + 0xc]
741a4036: and eax, 0xffff
741a403b: push eax
741a403c: mov eax, dword ptr [ebp - 0x34]
741a403f: push eax
741a4040: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a4046: mov dword ptr [ebp - 0x14], eax
741a4049: cmp dword ptr [ebp - 0x14], 0
741a404d: jne 0x741a4079
741a4053: lea eax, [ebp - 0x34]
741a4056: push eax
741a4057: mov eax, dword ptr [ebp + 0xc]
741a405a: push eax
741a405b: mov ecx, 0x741c15c8
741a4060: call 0x741a9e49
741a4065: mov dword ptr [ebp - 0x14], eax
741a4068: cmp dword ptr [ebp - 0x14], 0
741a406c: jne 0x741a4079
741a4072: xor eax, eax
741a4074: jmp 0x741a4266
741a4079: mov eax, dword ptr [ebp - 0x14]
741a407c: push eax
741a407d: mov eax, dword ptr [ebp - 0x34]
741a4080: push eax
741a4081: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a4087: mov dword ptr [ebp - 0x38], eax
741a408a: cmp dword ptr [ebp - 0x38], 0
741a408e: jne 0x741a409b
741a4094: xor eax, eax
741a4096: jmp 0x741a4266
741a409b: mov eax, dword ptr [ebp - 0x38]
741a409e: push eax
741a409f: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a40a5: mov dword ptr [ebp - 0x10], eax
741a40a8: cmp dword ptr [ebp - 0x10], 0
741a40ac: jne 0x741a40b9
741a40b2: xor eax, eax
741a40b4: jmp 0x741a4266
741a40b9: mov eax, dword ptr [ebp - 0x10]
741a40bc: mov ax, word ptr [eax]
741a40bf: mov word ptr [ebp - 0x30], ax
741a40c3: push 0x101
741a40c8: mov eax, dword ptr [ebp - 0x30]
741a40cb: and eax, 0xffff
741a40d0: push eax
741a40d1: mov eax, dword ptr [ebp - 0x34]
741a40d4: push eax
741a40d5: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a40db: mov dword ptr [ebp - 0x18], eax
741a40de: cmp dword ptr [ebp - 0x18], 0
741a40e2: je 0x741a411a
741a40e8: mov eax, dword ptr [ebp - 0x18]
741a40eb: push eax
741a40ec: mov eax, dword ptr [ebp - 0x34]
741a40ef: push eax
741a40f0: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a40f6: mov dword ptr [ebp - 0x24], eax
741a40f9: cmp dword ptr [ebp - 0x24], 0
741a40fd: je 0x741a411a
741a4103: mov eax, dword ptr [ebp - 0x24]
741a4106: push eax
741a4107: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a410d: mov dword ptr [ebp - 0x1c], eax
741a4110: cmp dword ptr [ebp - 0x1c], 0
741a4114: jne 0x741a412b
741a411a: mov eax, dword ptr [ebp - 0x38]
741a411d: push eax
741a411e: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a4124: xor eax, eax
741a4126: jmp 0x741a4266
741a412b: mov dword ptr [ebp - 0x28], 0
741a4132: mov eax, dword ptr [ebp - 0x1c]
741a4135: xor ecx, ecx
741a4137: mov cx, word ptr [eax + 2]
741a413b: test ecx, ecx
741a413d: je 0x741a415a
741a4143: mov eax, dword ptr [ebp - 0x1c]
741a4146: mov ax, word ptr [eax + 2]
741a414a: mov word ptr [ebp - 0x2c], ax
741a414e: mov dword ptr [ebp - 0x28], 1
741a4155: jmp 0x741a4164
741a415a: mov eax, dword ptr [ebp - 0x1c]
741a415d: mov ax, word ptr [eax]
741a4160: mov word ptr [ebp - 0x2c], ax
741a4164: push 0x1c
741a4166: call 0x741b6150
741a416b: add esp, 4
741a416e: mov dword ptr [ebp - 0x3c], eax
741a4171: mov dword ptr [ebp - 4], 0
741a4178: cmp dword ptr [ebp - 0x3c], 0
741a417c: je 0x741a41b4
741a4182: mov eax, dword ptr [ebp + 0x10]
741a4185: push eax
741a4186: mov eax, dword ptr [ebp - 0x28]
741a4189: push eax
741a418a: mov eax, dword ptr [ebp - 0x1c]
741a418d: mov eax, dword ptr [eax + 4]
741a4190: push eax
741a4191: mov eax, dword ptr [ebp - 0x2c]
741a4194: push eax
741a4195: mov ecx, 0x741c15c8
741a419a: call 0x741a49e0
741a419f: push eax
741a41a0: mov eax, dword ptr [ebp - 0x34]
741a41a3: push eax
741a41a4: mov ecx, dword ptr [ebp - 0x3c]
741a41a7: call 0x741a1b30
741a41ac: mov dword ptr [ebp - 0x40], eax
741a41af: jmp 0x741a41bb
741a41b4: mov dword ptr [ebp - 0x40], 0
741a41bb: mov dword ptr [ebp - 4], 0xffffffff
741a41c2: mov eax, dword ptr [ebp - 0x40]
741a41c5: mov dword ptr [ebp - 0x20], eax
741a41c8: cmp dword ptr [ebp - 0x20], 0
741a41cc: je 0x741a41f4
741a41d2: mov ecx, 0x741c15c8
741a41d7: call 0x741a1ec0
741a41dc: test eax, eax
741a41de: je 0x741a41f4
741a41e4: mov ecx, dword ptr [ebp - 0x20]
741a41e7: call 0x741a48a0
741a41ec: test eax, eax
741a41ee: jne 0x741a4225
741a41f4: mov eax, dword ptr [ebp - 0x20]
741a41f7: mov dword ptr [ebp - 0x48], eax
741a41fa: mov eax, dword ptr [ebp - 0x48]
741a41fd: mov dword ptr [ebp - 0x44], eax
741a4200: cmp dword ptr [ebp - 0x44], 0
741a4204: je 0x741a4219
741a420a: push 1
741a420c: mov ecx, dword ptr [ebp - 0x44]
741a420f: call 0x741a4680
741a4214: jmp 0x741a4219
741a4219: mov dword ptr [ebp - 0x20], 0
741a4220: jmp 0x741a4233
741a4225: mov eax, dword ptr [ebp - 0x20]
741a4228: push eax
741a4229: mov ecx, 0x741c15c8
741a422e: call 0x741a4b00
741a4233: cmp dword ptr [ebp - 0x24], 0
741a4237: je 0x741a423d
741a423d: cmp dword ptr [ebp - 0x38], 0
741a4241: je 0x741a4247
741a4247: mov eax, dword ptr [ebp - 0x20]
741a424a: jmp 0x741a4266
741a424f: mov eax, dword ptr [ebp - 0x3c]
741a4252: push eax
741a4253: call 0x741b6140
741a4258: add esp, 4
741a425b: ret 
741a425c: mov eax, 0x741bdcb0
741a4261: jmp 0x741b5f10
741a4266: mov ecx, dword ptr [ebp - 0xc]
741a4269: mov dword ptr fs:[0], ecx
741a4270: pop edi
741a4271: pop esi
741a4272: pop ebx
741a4273: leave 
741a4274: ret 0xc
741a4277: push ebp
741a4278: mov ebp, esp
741a427a: push ebx
741a427b: push esi
741a427c: push edi
741a427d: cmp dword ptr [ebp + 8], 0
741a4281: jne 0x741a428c
741a4287: jmp 0x741a429b
741a428c: push 1
741a428e: mov ecx, dword ptr [ebp + 8]
741a4291: call 0x741a46e0
741a4296: jmp 0x741a429b
741a429b: pop edi
741a429c: pop esi
741a429d: pop ebx
741a429e: leave 
741a429f: ret 4
741a42a2: push ebp
741a42a3: mov ebp, esp
741a42a5: sub esp, 8
741a42a8: push ebx
741a42a9: push esi
741a42aa: push edi
741a42ab: cmp dword ptr [ebp + 8], 0
741a42af: jne 0x741a42ba
741a42b5: jmp 0x741a4316
741a42ba: lea eax, [ebp - 8]
741a42bd: push eax
741a42be: mov eax, dword ptr [ebp + 8]
741a42c1: push eax
741a42c2: call 0x741a44f6
741a42c7: sub dword ptr [ebp - 8], 0x7d0
741a42ce: sub dword ptr [ebp - 4], 0x7d0
741a42d5: lea eax, [ebp - 8]
741a42d8: push eax
741a42d9: mov eax, dword ptr [ebp + 8]
741a42dc: push eax
741a42dd: call 0x741a456c
741a42e2: push 0
741a42e4: mov ecx, dword ptr [ebp + 8]
741a42e7: call 0x741a46e0
741a42ec: push 1
741a42ee: mov ecx, dword ptr [ebp + 8]
741a42f1: call 0x741a2ea1
741a42f6: add dword ptr [ebp - 8], 0x7d0
741a42fd: add dword ptr [ebp - 4], 0x7d0
741a4304: lea eax, [ebp - 8]
741a4307: push eax
741a4308: mov eax, dword ptr [ebp + 8]
741a430b: push eax
741a430c: call 0x741a456c
741a4311: jmp 0x741a4316
741a4316: pop edi
741a4317: pop esi
741a4318: pop ebx
741a4319: leave 
741a431a: ret 4
741a431d: push ebp
741a431e: mov ebp, esp
741a4320: push ebx
741a4321: push esi
741a4322: push edi
741a4323: cmp dword ptr [ebp + 8], 0
741a4327: jne 0x741a4334
741a432d: xor eax, eax
741a432f: jmp 0x741a4341
741a4334: mov ecx, dword ptr [ebp + 8]
741a4337: call 0x741a4740
741a433c: jmp 0x741a4341
741a4341: pop edi
741a4342: pop esi
741a4343: pop ebx
741a4344: leave 
741a4345: ret 4
741a4348: push ebp
741a4349: mov ebp, esp
741a434b: push ebx
741a434c: push esi
741a434d: push edi
741a434e: cmp dword ptr [ebp + 8], 0
741a4352: jne 0x741a435d
741a4358: jmp 0x741a4374
741a435d: mov eax, dword ptr [ebp + 0xc]
741a4360: push eax
741a4361: mov eax, dword ptr [ebp + 8]
741a4364: push eax
741a4365: mov ecx, 0x741c15c8
741a436a: call 0x741a9bc6
741a436f: jmp 0x741a4374
741a4374: pop edi
741a4375: pop esi
741a4376: pop ebx
741a4377: leave 
741a4378: ret 8
741a437b: push ebp
741a437c: mov ebp, esp
741a437e: push ebx
741a437f: push esi
741a4380: push edi
741a4381: cmp dword ptr [ebp + 8], 0
741a4385: jne 0x741a4390
741a438b: jmp 0x741a43a7
741a4390: mov eax, dword ptr [ebp + 0xc]
741a4393: push eax
741a4394: mov eax, dword ptr [ebp + 8]
741a4397: push eax
741a4398: mov ecx, 0x741c15c8
741a439d: call 0x741a4aa0
741a43a2: jmp 0x741a43a7
741a43a7: pop edi
741a43a8: pop esi
741a43a9: pop ebx
741a43aa: leave 
741a43ab: ret 8
741a43ae: push ebp
741a43af: mov ebp, esp
741a43b1: push ebx
741a43b2: push esi
741a43b3: push edi
741a43b4: cmp dword ptr [ebp + 8], 0
741a43b8: jne 0x741a43c3
741a43be: jmp 0x741a43da
741a43c3: mov eax, dword ptr [ebp + 0xc]
741a43c6: push eax
741a43c7: mov eax, dword ptr [ebp + 8]
741a43ca: push eax
741a43cb: mov ecx, 0x741c15c8
741a43d0: call 0x741a9c2a
741a43d5: jmp 0x741a43da
741a43da: pop edi
741a43db: pop esi
741a43dc: pop ebx
741a43dd: leave 
741a43de: ret 8
741a43e1: push ebp
741a43e2: mov ebp, esp
741a43e4: push ebx
741a43e5: push esi
741a43e6: push edi
741a43e7: cmp dword ptr [ebp + 8], 0
741a43eb: jne 0x741a43f6
741a43f1: jmp 0x741a4431
741a43f6: mov ecx, dword ptr [ebp + 8]
741a43f9: call 0x741a47f0
741a43fe: movzx eax, ax
741a4401: cmp eax, 0xffff
741a4406: je 0x741a441c
741a440c: mov eax, dword ptr [ebp + 0xc]
741a440f: push eax
741a4410: mov ecx, dword ptr [ebp + 8]
741a4413: call 0x741a4810
741a4418: mov word ptr [ebp + 0xc], ax
741a441c: mov eax, dword ptr [ebp + 0x10]
741a441f: push eax
741a4420: mov eax, dword ptr [ebp + 0xc]
741a4423: push eax
741a4424: mov ecx, dword ptr [ebp + 8]
741a4427: call 0x741a2bca
741a442c: jmp 0x741a4431
741a4431: pop edi
741a4432: pop esi
741a4433: pop ebx
741a4434: leave 
741a4435: ret 0xc
741a4438: push ebp
741a4439: mov ebp, esp
741a443b: push ebx
741a443c: push esi
741a443d: push edi
741a443e: cmp dword ptr [ebp + 8], 0
741a4442: je 0x741a445b
741a4448: mov ecx, dword ptr [ebp + 8]
741a444b: call 0x741a47b0
741a4450: movzx eax, ax
741a4453: test eax, eax
741a4455: jne 0x741a4462
741a445b: xor eax, eax
741a445d: jmp 0x741a446f
741a4462: mov ecx, dword ptr [ebp + 8]
741a4465: call 0x741a33c1
741a446a: jmp 0x741a446f
741a446f: pop edi
741a4470: pop esi
741a4471: pop ebx
741a4472: leave 
741a4473: ret 4
741a4476: push ebp
741a4477: mov ebp, esp
741a4479: push ebx
741a447a: push esi
741a447b: push edi
741a447c: cmp dword ptr [ebp + 8], 0
741a4480: je 0x741a4499
741a4486: mov ecx, dword ptr [ebp + 8]
741a4489: call 0x741a47b0
741a448e: movzx eax, ax
741a4491: test eax, eax
741a4493: jne 0x741a449e
741a4499: jmp 0x741a44af
741a449e: mov eax, dword ptr [ebp + 0xc]
741a44a1: push eax
741a44a2: mov ecx, dword ptr [ebp + 8]
741a44a5: call 0x741a31b1
741a44aa: jmp 0x741a44af
741a44af: pop edi
741a44b0: pop esi
741a44b1: pop ebx
741a44b2: leave 
741a44b3: ret 8
741a44b6: push ebp
741a44b7: mov ebp, esp
741a44b9: push ebx
741a44ba: push esi
741a44bb: push edi
741a44bc: cmp dword ptr [ebp + 8], 0
741a44c0: je 0x741a44d9
741a44c6: mov ecx, dword ptr [ebp + 8]
741a44c9: call 0x741a47b0
741a44ce: movzx eax, ax
741a44d1: test eax, eax
741a44d3: jne 0x741a44de
741a44d9: jmp 0x741a44ef
741a44de: mov eax, dword ptr [ebp + 0xc]
741a44e1: push eax
741a44e2: mov ecx, dword ptr [ebp + 8]
741a44e5: call 0x741a3145
741a44ea: jmp 0x741a44ef
741a44ef: pop edi
741a44f0: pop esi
741a44f1: pop ebx
741a44f2: leave 
741a44f3: ret 8
741a44f6: push ebp
741a44f7: mov ebp, esp
741a44f9: push ebx
741a44fa: push esi
741a44fb: push edi
741a44fc: cmp dword ptr [ebp + 8], 0
741a4500: jne 0x741a450b
741a4506: jmp 0x741a451c
741a450b: mov eax, dword ptr [ebp + 0xc]
741a450e: push eax
741a450f: mov ecx, dword ptr [ebp + 8]
741a4512: call 0x741a4710
741a4517: jmp 0x741a451c
741a451c: pop edi
741a451d: pop esi
741a451e: pop ebx
741a451f: leave 
741a4520: ret 8
741a4523: push ebp
741a4524: mov ebp, esp
741a4526: push ebx
741a4527: push esi
741a4528: push edi
741a4529: cmp dword ptr [ebp + 8], 0
741a452d: jne 0x741a4538
741a4533: jmp 0x741a4549
741a4538: mov eax, dword ptr [ebp + 0xc]
741a453b: push eax
741a453c: mov ecx, dword ptr [ebp + 8]
741a453f: call 0x741a4760
741a4544: jmp 0x741a4549
741a4549: pop edi
741a454a: pop esi
741a454b: pop ebx
741a454c: leave 
741a454d: ret 8
741a4550: push ebp
741a4551: mov ebp, esp
741a4553: push ebx
741a4554: push esi
741a4555: push edi
741a4556: mov eax, dword ptr [ebp + 8]
741a4559: push eax
741a455a: call dword ptr [0x741c45ec]   ; USER32.dll!GetCursorPos
741a4560: jmp 0x741a4565
741a4565: pop edi
741a4566: pop esi
741a4567: pop ebx
741a4568: leave 
741a4569: ret 4
741a456c: push ebp
741a456d: mov ebp, esp
741a456f: sub esp, 4
741a4572: push ebx
741a4573: push esi
741a4574: push edi
741a4575: cmp dword ptr [ebp + 8], 0
741a4579: jne 0x741a4584
741a457f: jmp 0x741a45a5
741a4584: mov ecx, dword ptr [ebp + 8]
741a4587: call 0x741a47d0
741a458c: mov word ptr [ebp - 4], ax
741a4590: mov eax, dword ptr [ebp + 0xc]
741a4593: push eax
741a4594: mov eax, dword ptr [ebp - 4]
741a4597: push eax
741a4598: mov ecx, dword ptr [ebp + 8]
741a459b: call 0x741a2bca
741a45a0: jmp 0x741a45a5
741a45a5: pop edi
741a45a6: pop esi
741a45a7: pop ebx
741a45a8: leave 
741a45a9: ret 8
741a45ac: push ebp
741a45ad: mov ebp, esp
741a45af: sub esp, 4
741a45b2: push ebx
741a45b3: push esi
741a45b4: push edi
741a45b5: mov ecx, 0x741c15c8
741a45ba: call 0x741a49e0
741a45bf: mov dword ptr [ebp - 4], eax
741a45c2: push 1
741a45c4: push 0
741a45c6: mov eax, dword ptr [ebp - 4]
741a45c9: push eax
741a45ca: call dword ptr [0x741c45e0]   ; USER32.dll!InvalidateRect
741a45d0: mov eax, dword ptr [ebp - 4]
741a45d3: push eax
741a45d4: call dword ptr [0x741c45f0]   ; USER32.dll!UpdateWindow
741a45da: jmp 0x741a45df
741a45df: pop edi
741a45e0: pop esi
741a45e1: pop ebx
741a45e2: leave 
741a45e3: ret 
741a45e4: push ebp
741a45e5: mov ebp, esp
741a45e7: push ebx
741a45e8: push esi
741a45e9: push edi
741a45ea: mov eax, dword ptr [ebp + 8]
741a45ed: push eax
741a45ee: mov ecx, dword ptr [0x741c1ba8]
741a45f4: call 0x741a5850
741a45f9: jmp 0x741a45fe
741a45fe: pop edi
741a45ff: pop esi
741a4600: pop ebx
741a4601: leave 
741a4602: ret 4
741a4605: push ebp
741a4606: mov ebp, esp
741a4608: push ebx
741a4609: push esi
741a460a: push edi
741a460b: mov eax, dword ptr [ebp + 0xc]
741a460e: push eax
741a460f: mov eax, dword ptr [ebp + 8]
741a4612: push eax
741a4613: mov ecx, 0x741c15c8
741a4618: call 0x741a48c0
741a461d: push eax
741a461e: mov ecx, dword ptr [0x741c1ba8]
741a4624: call 0x741a5b89
741a4629: jmp 0x741a462e
741a462e: pop edi
741a462f: pop esi
741a4630: pop ebx
741a4631: leave 
741a4632: ret 8
741a4635: int3 
741a4636: int3 
741a4637: int3 
741a4638: int3 
741a4639: int3 
741a463a: int3 
741a463b: int3 
741a463c: int3 
741a463d: int3 
741a463e: int3 
741a463f: int3 
741a4640: push ebp
741a4641: mov ebp, esp
741a4643: sub esp, 4
741a4646: push ebx
741a4647: push esi
741a4648: push edi
741a4649: mov dword ptr [ebp - 4], ecx
741a464c: mov ecx, dword ptr [ebp - 4]
741a464f: call 0x741a267d
741a4654: test byte ptr [ebp + 8], 1
741a4658: je 0x741a466a
741a465e: mov eax, dword ptr [ebp - 4]
741a4661: push eax
741a4662: call 0x741b6140
741a4667: add esp, 4
741a466a: mov eax, dword ptr [ebp - 4]
741a466d: jmp 0x741a4672
741a4672: pop edi
741a4673: pop esi
741a4674: pop ebx
741a4675: leave 
741a4676: ret 4
741a4679: int3 
741a467a: int3 
741a467b: int3 
741a467c: int3 
741a467d: int3 
741a467e: int3 
741a467f: int3 
741a4680: push ebp
741a4681: mov ebp, esp
741a4683: sub esp, 4
741a4686: push ebx
741a4687: push esi
741a4688: push edi
741a4689: mov dword ptr [ebp - 4], ecx
741a468c: mov ecx, dword ptr [ebp - 4]
741a468f: call 0x741a1ce5
741a4694: test byte ptr [ebp + 8], 1
741a4698: je 0x741a46aa
741a469e: mov eax, dword ptr [ebp - 4]
741a46a1: push eax
741a46a2: call 0x741b6140
741a46a7: add esp, 4
741a46aa: mov eax, dword ptr [ebp - 4]
741a46ad: jmp 0x741a46b2
741a46b2: pop edi
741a46b3: pop esi
741a46b4: pop ebx
741a46b5: leave 
741a46b6: ret 4
741a46b9: int3 
741a46ba: int3 
741a46bb: int3 
741a46bc: int3 
741a46bd: int3 
741a46be: int3 
741a46bf: int3 
741a46c0: push ebp
741a46c1: mov ebp, esp
741a46c3: sub esp, 4
741a46c6: push ebx
741a46c7: push esi
741a46c8: push edi
741a46c9: mov dword ptr [ebp - 4], ecx
741a46cc: mov eax, dword ptr [ebp - 4]
741a46cf: mov eax, dword ptr [eax]
741a46d1: jmp 0x741a46d6
741a46d6: pop edi
741a46d7: pop esi
741a46d8: pop ebx
741a46d9: leave 
741a46da: ret 
741a46db: int3 
741a46dc: int3 
741a46dd: int3 
741a46de: int3 
741a46df: int3 
741a46e0: push ebp
741a46e1: mov ebp, esp
741a46e3: sub esp, 4
741a46e6: push ebx
741a46e7: push esi
741a46e8: push edi
741a46e9: mov dword ptr [ebp - 4], ecx
741a46ec: mov eax, dword ptr [ebp + 8]
741a46ef: mov ecx, dword ptr [ebp - 4]
741a46f2: mov dword ptr [ecx + 0x12], eax
741a46f5: jmp 0x741a46fa
741a46fa: pop edi
741a46fb: pop esi
741a46fc: pop ebx
741a46fd: leave 
741a46fe: ret 4
741a4701: int3 
741a4702: int3 
741a4703: int3 
741a4704: int3 
741a4705: int3 
741a4706: int3 
741a4707: int3 
741a4708: int3 
741a4709: int3 
741a470a: int3 
741a470b: int3 
741a470c: int3 
741a470d: int3 
741a470e: int3 
741a470f: int3 
741a4710: push ebp
741a4711: mov ebp, esp
741a4713: sub esp, 4
741a4716: push ebx
741a4717: push esi
741a4718: push edi
741a4719: mov dword ptr [ebp - 4], ecx
741a471c: mov eax, dword ptr [ebp - 4]
741a471f: mov eax, dword ptr [eax + 0x16]
741a4722: mov ecx, dword ptr [ebp + 8]
741a4725: mov dword ptr [ecx], eax
741a4727: mov eax, dword ptr [ebp - 4]
741a472a: mov eax, dword ptr [eax + 0x1a]
741a472d: mov ecx, dword ptr [ebp + 8]
741a4730: mov dword ptr [ecx + 4], eax
741a4733: jmp 0x741a4738
741a4738: pop edi
741a4739: pop esi
741a473a: pop ebx
741a473b: leave 
741a473c: ret 4
741a473f: int3 
741a4740: push ebp
741a4741: mov ebp, esp
741a4743: sub esp, 4
741a4746: push ebx
741a4747: push esi
741a4748: push edi
741a4749: mov dword ptr [ebp - 4], ecx
741a474c: mov eax, dword ptr [ebp - 4]
741a474f: mov eax, dword ptr [eax + 0x12]
741a4752: jmp 0x741a4757
741a4757: pop edi
741a4758: pop esi
741a4759: pop ebx
741a475a: leave 
741a475b: ret 
741a475c: int3 
741a475d: int3 
741a475e: int3 
741a475f: int3 
741a4760: push ebp
741a4761: mov ebp, esp
741a4763: sub esp, 4
741a4766: push ebx
741a4767: push esi
741a4768: push edi
741a4769: mov dword ptr [ebp - 4], ecx
741a476c: mov eax, dword ptr [ebp - 4]
741a476f: mov eax, dword ptr [eax + 0x16]
741a4772: mov ecx, dword ptr [ebp + 8]
741a4775: mov dword ptr [ecx], eax
741a4777: mov eax, dword ptr [ebp - 4]
741a477a: mov eax, dword ptr [eax + 0x1a]
741a477d: mov ecx, dword ptr [ebp + 8]
741a4780: mov dword ptr [ecx + 4], eax
741a4783: mov eax, dword ptr [ebp - 4]
741a4786: mov eax, dword ptr [eax + 0x1e]
741a4789: mov ecx, dword ptr [ebp + 8]
741a478c: mov dword ptr [ecx + 8], eax
741a478f: mov eax, dword ptr [ebp - 4]
741a4792: mov eax, dword ptr [eax + 0x22]
741a4795: mov ecx, dword ptr [ebp + 8]
741a4798: mov dword ptr [ecx + 0xc], eax
741a479b: jmp 0x741a47a0
741a47a0: pop edi
741a47a1: pop esi
741a47a2: pop ebx
741a47a3: leave 
741a47a4: ret 4
741a47a7: int3 
741a47a8: int3 
741a47a9: int3 
741a47aa: int3 
741a47ab: int3 
741a47ac: int3 
741a47ad: int3 
741a47ae: int3 
741a47af: int3 
741a47b0: push ebp
741a47b1: mov ebp, esp
741a47b3: sub esp, 4
741a47b6: push ebx
741a47b7: push esi
741a47b8: push edi
741a47b9: mov dword ptr [ebp - 4], ecx
741a47bc: mov eax, dword ptr [ebp - 4]
741a47bf: mov ax, word ptr [eax + 0x46]
741a47c3: jmp 0x741a47c8
741a47c8: pop edi
741a47c9: pop esi
741a47ca: pop ebx
741a47cb: leave 
741a47cc: ret 
741a47cd: int3 
741a47ce: int3 
741a47cf: int3 
741a47d0: push ebp
741a47d1: mov ebp, esp
741a47d3: sub esp, 4
741a47d6: push ebx
741a47d7: push esi
741a47d8: push edi
741a47d9: mov dword ptr [ebp - 4], ecx
741a47dc: mov eax, dword ptr [ebp - 4]
741a47df: mov ax, word ptr [eax + 0x10]
741a47e3: jmp 0x741a47e8
741a47e8: pop edi
741a47e9: pop esi
741a47ea: pop ebx
741a47eb: leave 
741a47ec: ret 
741a47ed: int3 
741a47ee: int3 
741a47ef: int3 
741a47f0: push ebp
741a47f1: mov ebp, esp
741a47f3: sub esp, 4
741a47f6: push ebx
741a47f7: push esi
741a47f8: push edi
741a47f9: mov dword ptr [ebp - 4], ecx
741a47fc: mov eax, dword ptr [ebp - 4]
741a47ff: mov ax, word ptr [eax + 0x48]
741a4803: jmp 0x741a4808
741a4808: pop edi
741a4809: pop esi
741a480a: pop ebx
741a480b: leave 
741a480c: ret 
741a480d: int3 
741a480e: int3 
741a480f: int3 
741a4810: push ebp
741a4811: mov ebp, esp
741a4813: sub esp, 4
741a4816: push ebx
741a4817: push esi
741a4818: push edi
741a4819: mov dword ptr [ebp - 4], ecx
741a481c: mov eax, dword ptr [ebp - 4]
741a481f: xor ecx, ecx
741a4821: mov cx, word ptr [eax + 0x48]
741a4825: cmp ecx, 0xffff
741a482b: jne 0x741a4839
741a4831: xor ax, ax
741a4834: jmp 0x741a488d
741a4839: mov eax, dword ptr [ebp - 4]
741a483c: xor ecx, ecx
741a483e: mov cx, word ptr [eax + 0x48]
741a4842: shl ecx, 4
741a4845: mov eax, dword ptr [ebp - 4]
741a4848: mov eax, dword ptr [ecx + eax + 0x57]
741a484c: xor ecx, ecx
741a484e: mov cx, word ptr [eax]
741a4851: mov eax, dword ptr [ebp + 8]
741a4854: and eax, 0xffff
741a4859: cmp ecx, eax
741a485b: jg 0x741a4867
741a4861: mov word ptr [ebp + 8], 0
741a4867: mov eax, dword ptr [ebp - 4]
741a486a: xor ecx, ecx
741a486c: mov cx, word ptr [eax + 0x48]
741a4870: shl ecx, 4
741a4873: mov eax, dword ptr [ebp - 4]
741a4876: mov eax, dword ptr [ecx + eax + 0x57]
741a487a: mov ecx, dword ptr [ebp + 8]
741a487d: and ecx, 0xffff
741a4883: mov ax, word ptr [eax + ecx*8 + 6]
741a4888: jmp 0x741a488d
741a488d: pop edi
741a488e: pop esi
741a488f: pop ebx
741a4890: leave 
741a4891: ret 4
741a4894: int3 
741a4895: int3 
741a4896: int3 
741a4897: int3 
741a4898: int3 
741a4899: int3 
741a489a: int3 
741a489b: int3 
741a489c: int3 
741a489d: int3 
741a489e: int3 
741a489f: int3 
741a48a0: push ebp
741a48a1: mov ebp, esp
741a48a3: sub esp, 4
741a48a6: push ebx
741a48a7: push esi
741a48a8: push edi
741a48a9: mov dword ptr [ebp - 4], ecx
741a48ac: mov eax, dword ptr [ebp - 4]
741a48af: mov eax, dword ptr [eax]
741a48b1: jmp 0x741a48b6
741a48b6: pop edi
741a48b7: pop esi
741a48b8: pop ebx
741a48b9: leave 
741a48ba: ret 
741a48bb: int3 
741a48bc: int3 
741a48bd: int3 
741a48be: int3 
741a48bf: int3 
741a48c0: push ebp
741a48c1: mov ebp, esp
741a48c3: sub esp, 4
741a48c6: push ebx
741a48c7: push esi
741a48c8: push edi
741a48c9: mov dword ptr [ebp - 4], ecx
741a48cc: mov ecx, dword ptr [ebp - 4]
741a48cf: call 0x741a3a50
741a48d4: mov ecx, eax
741a48d6: call 0x741a48f0
741a48db: jmp 0x741a48e0
741a48e0: pop edi
741a48e1: pop esi
741a48e2: pop ebx
741a48e3: leave 
741a48e4: ret 
741a48e5: int3 
741a48e6: int3 
741a48e7: int3 
741a48e8: int3 
741a48e9: int3 
741a48ea: int3 
741a48eb: int3 
741a48ec: int3 
741a48ed: int3 
741a48ee: int3 
741a48ef: int3 
741a48f0: push ebp
741a48f1: mov ebp, esp
741a48f3: sub esp, 4
741a48f6: push ebx
741a48f7: push esi
741a48f8: push edi
741a48f9: mov dword ptr [ebp - 4], ecx
741a48fc: mov eax, dword ptr [ebp - 4]
741a48ff: mov eax, dword ptr [eax + 4]
741a4902: jmp 0x741a4907
741a4907: pop edi
741a4908: pop esi
741a4909: pop ebx
741a490a: leave 
741a490b: ret 
741a490c: int3 
741a490d: int3 
741a490e: int3 
741a490f: int3 
741a4910: push ebp
741a4911: mov ebp, esp
741a4913: sub esp, 0x20
741a4916: push ebx
741a4917: push esi
741a4918: push edi
741a4919: mov dword ptr [ebp - 0x20], ecx
741a491c: mov ecx, dword ptr [ebp - 0x20]
741a491f: call 0x741a49c0
741a4924: cmp eax, 2
741a4927: jne 0x741a493e
741a492d: mov ecx, dword ptr [ebp - 0x20]
741a4930: call 0x741a49a0
741a4935: cmp eax, 1
741a4938: jne 0x741a4945
741a493e: xor eax, eax
741a4940: jmp 0x741a4990
741a4945: mov ecx, dword ptr [ebp - 0x20]
741a4948: call 0x741aa51c
741a494d: test eax, eax
741a494f: je 0x741a495f
741a4955: mov eax, 1
741a495a: jmp 0x741a4990
741a495f: push 0
741a4961: push 0x100
741a4966: push 0x100
741a496b: push 0
741a496d: lea eax, [ebp - 0x1c]
741a4970: push eax
741a4971: call dword ptr [0x741c45f4]   ; USER32.dll!PeekMessageA
741a4977: test eax, eax
741a4979: je 0x741a4989
741a497f: mov eax, 1
741a4984: jmp 0x741a4990
741a4989: xor eax, eax
741a498b: jmp 0x741a4990
741a4990: pop edi
741a4991: pop esi
741a4992: pop ebx
741a4993: leave 
741a4994: ret 
741a4995: int3 
741a4996: int3 
741a4997: int3 
741a4998: int3 
741a4999: int3 
741a499a: int3 
741a499b: int3 
741a499c: int3 
741a499d: int3 
741a499e: int3 
741a499f: int3 
741a49a0: push ebp
741a49a1: mov ebp, esp
741a49a3: sub esp, 4
741a49a6: push ebx
741a49a7: push esi
741a49a8: push edi
741a49a9: mov dword ptr [ebp - 4], ecx
741a49ac: mov eax, dword ptr [ebp - 4]
741a49af: mov eax, dword ptr [eax + 0x115]
741a49b5: jmp 0x741a49ba
741a49ba: pop edi
741a49bb: pop esi
741a49bc: pop ebx
741a49bd: leave 
741a49be: ret 
741a49bf: int3 
741a49c0: push ebp
741a49c1: mov ebp, esp
741a49c3: sub esp, 4
741a49c6: push ebx
741a49c7: push esi
741a49c8: push edi
741a49c9: mov dword ptr [ebp - 4], ecx
741a49cc: mov eax, dword ptr [ebp - 4]
741a49cf: mov eax, dword ptr [eax + 0x19b]
741a49d5: jmp 0x741a49da
741a49da: pop edi
741a49db: pop esi
741a49dc: pop ebx
741a49dd: leave 
741a49de: ret 
741a49df: int3 
741a49e0: push ebp
741a49e1: mov ebp, esp
741a49e3: sub esp, 4
741a49e6: push ebx
741a49e7: push esi
741a49e8: push edi
741a49e9: mov dword ptr [ebp - 4], ecx
741a49ec: mov ecx, dword ptr [ebp - 4]
741a49ef: call 0x741a3a50
741a49f4: mov ecx, eax
741a49f6: call 0x741a4a10
741a49fb: jmp 0x741a4a00
741a4a00: pop edi
741a4a01: pop esi
741a4a02: pop ebx
741a4a03: leave 
741a4a04: ret 
741a4a05: int3 
741a4a06: int3 
741a4a07: int3 
741a4a08: int3 
741a4a09: int3 
741a4a0a: int3 
741a4a0b: int3 
741a4a0c: int3 
741a4a0d: int3 
741a4a0e: int3 
741a4a0f: int3 
741a4a10: push ebp
741a4a11: mov ebp, esp
741a4a13: sub esp, 4
741a4a16: push ebx
741a4a17: push esi
741a4a18: push edi
741a4a19: mov dword ptr [ebp - 4], ecx
741a4a1c: mov eax, dword ptr [ebp - 4]
741a4a1f: mov eax, dword ptr [eax + 0x650]
741a4a25: jmp 0x741a4a2a
741a4a2a: pop edi
741a4a2b: pop esi
741a4a2c: pop ebx
741a4a2d: leave 
741a4a2e: ret 
741a4a2f: int3 
741a4a30: push ebp
741a4a31: mov ebp, esp
741a4a33: sub esp, 4
741a4a36: push ebx
741a4a37: push esi
741a4a38: push edi
741a4a39: mov dword ptr [ebp - 4], ecx
741a4a3c: mov eax, dword ptr [ebp - 4]
741a4a3f: cmp dword ptr [eax + 0x19b], 3
741a4a46: je 0x741a4a5f
741a4a4c: mov eax, dword ptr [ebp + 8]
741a4a4f: push eax
741a4a50: mov ecx, dword ptr [ebp - 4]
741a4a53: call 0x741a3a50
741a4a58: mov ecx, eax
741a4a5a: call 0x741a4a70
741a4a5f: jmp 0x741a4a64
741a4a64: pop edi
741a4a65: pop esi
741a4a66: pop ebx
741a4a67: leave 
741a4a68: ret 4
741a4a6b: int3 
741a4a6c: int3 
741a4a6d: int3 
741a4a6e: int3 
741a4a6f: int3 
741a4a70: push ebp
741a4a71: mov ebp, esp
741a4a73: sub esp, 4
741a4a76: push ebx
741a4a77: push esi
741a4a78: push edi
741a4a79: mov dword ptr [ebp - 4], ecx
741a4a7c: mov eax, dword ptr [ebp - 4]
741a4a7f: mov eax, dword ptr [eax + 0x328]
741a4a85: push eax
741a4a86: mov eax, dword ptr [ebp + 8]
741a4a89: push eax
741a4a8a: mov ecx, dword ptr [ebp - 4]
741a4a8d: call 0x741ae218
741a4a92: jmp 0x741a4a97
741a4a97: pop edi
741a4a98: pop esi
741a4a99: pop ebx
741a4a9a: leave 
741a4a9b: ret 4
741a4a9e: int3 
741a4a9f: int3 
741a4aa0: push ebp
741a4aa1: mov ebp, esp
741a4aa3: sub esp, 4
741a4aa6: push ebx
741a4aa7: push esi
741a4aa8: push edi
741a4aa9: mov dword ptr [ebp - 4], ecx
741a4aac: mov eax, dword ptr [ebp - 4]
741a4aaf: cmp dword ptr [eax + 0x19b], 3
741a4ab6: jne 0x741a4ac1
741a4abc: jmp 0x741a4af0
741a4ac1: mov eax, dword ptr [ebp + 8]
741a4ac4: push eax
741a4ac5: mov ecx, dword ptr [ebp - 4]
741a4ac8: call 0x741a3a50
741a4acd: mov ecx, eax
741a4acf: call 0x741ae145
741a4ad4: mov eax, dword ptr [ebp + 0xc]
741a4ad7: push eax
741a4ad8: mov eax, dword ptr [ebp + 8]
741a4adb: push eax
741a4adc: mov ecx, dword ptr [ebp - 4]
741a4adf: call 0x741a3a50
741a4ae4: mov ecx, eax
741a4ae6: call 0x741ae218
741a4aeb: jmp 0x741a4af0
741a4af0: pop edi
741a4af1: pop esi
741a4af2: pop ebx
741a4af3: leave 
741a4af4: ret 8
741a4af7: int3 
741a4af8: int3 
741a4af9: int3 
741a4afa: int3 
741a4afb: int3 
741a4afc: int3 
741a4afd: int3 
741a4afe: int3 
741a4aff: int3 
741a4b00: push ebp
741a4b01: mov ebp, esp
741a4b03: sub esp, 4
741a4b06: push ebx
741a4b07: push esi
741a4b08: push edi
741a4b09: mov dword ptr [ebp - 4], ecx
741a4b0c: mov eax, dword ptr [ebp - 4]
741a4b0f: cmp dword ptr [eax + 0x19b], 3
741a4b16: je 0x741a4b2f
741a4b1c: mov eax, dword ptr [ebp + 8]
741a4b1f: push eax
741a4b20: mov ecx, dword ptr [ebp - 4]
741a4b23: call 0x741a3a50
741a4b28: mov ecx, eax
741a4b2a: call 0x741a4b40
741a4b2f: jmp 0x741a4b34
741a4b34: pop edi
741a4b35: pop esi
741a4b36: pop ebx
741a4b37: leave 
741a4b38: ret 4
741a4b3b: int3 
741a4b3c: int3 
741a4b3d: int3 
741a4b3e: int3 
741a4b3f: int3 
741a4b40: push ebp
741a4b41: mov ebp, esp
741a4b43: sub esp, 4
741a4b46: push ebx
741a4b47: push esi
741a4b48: push edi
741a4b49: mov dword ptr [ebp - 4], ecx
741a4b4c: mov eax, dword ptr [ebp + 8]
741a4b4f: mov ecx, dword ptr [ebp - 4]
741a4b52: mov ecx, dword ptr [ecx + 0x64c]
741a4b58: mov edx, dword ptr [ebp - 4]
741a4b5b: mov dword ptr [edx + ecx*4 + 0x32c], eax
741a4b62: mov eax, dword ptr [ebp - 4]
741a4b65: inc dword ptr [eax + 0x64c]
741a4b6b: jmp 0x741a4b70
741a4b70: pop edi
741a4b71: pop esi
741a4b72: pop ebx
741a4b73: leave 
741a4b74: ret 4
741a4b77: int3 
741a4b78: int3 
741a4b79: int3 
741a4b7a: int3 
741a4b7b: int3 
741a4b7c: int3 
741a4b7d: int3 
741a4b7e: int3 
741a4b7f: int3 
741a4b80: push ebp
741a4b81: mov ebp, esp
741a4b83: sub esp, 0x248
741a4b89: push ebx
741a4b8a: push esi
741a4b8b: push edi
741a4b8c: mov eax, dword ptr [ebp + 8]
741a4b8f: mov eax, dword ptr [eax]
741a4b91: mov dword ptr [ebp - 4], eax
741a4b94: push 0x104
741a4b99: lea eax, [ebp - 0x248]
741a4b9f: push eax
741a4ba0: push 0x1f4
741a4ba5: mov eax, dword ptr [ebp - 4]
741a4ba8: push eax
741a4ba9: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4baf: push 0x104
741a4bb4: lea eax, [ebp - 0x144]
741a4bba: push eax
741a4bbb: push 0x1f5
741a4bc0: mov eax, dword ptr [ebp - 4]
741a4bc3: push eax
741a4bc4: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4bca: push 0x80000001
741a4bcf: push 0
741a4bd1: lea eax, [ebp - 0x144]
741a4bd7: push eax
741a4bd8: lea eax, [ebp - 0x248]
741a4bde: push eax
741a4bdf: call 0x741b1264
741a4be4: add esp, 0x10
741a4be7: mov ecx, dword ptr [ebp + 8]
741a4bea: mov dword ptr [ecx + 8], eax
741a4bed: push 0x104
741a4bf2: lea eax, [ebp - 0x144]
741a4bf8: push eax
741a4bf9: push 0x1f6
741a4bfe: mov eax, dword ptr [ebp - 4]
741a4c01: push eax
741a4c02: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4c08: push 0x80000001
741a4c0d: push 0
741a4c0f: lea eax, [ebp - 0x144]
741a4c15: push eax
741a4c16: lea eax, [ebp - 0x248]
741a4c1c: push eax
741a4c1d: call 0x741b1264
741a4c22: add esp, 0x10
741a4c25: mov ecx, dword ptr [ebp + 8]
741a4c28: mov dword ptr [ecx + 0xc], eax
741a4c2b: push 0x104
741a4c30: lea eax, [ebp - 0x144]
741a4c36: push eax
741a4c37: push 0x1f8
741a4c3c: mov eax, dword ptr [ebp - 4]
741a4c3f: push eax
741a4c40: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4c46: push 0x80000001
741a4c4b: push 0
741a4c4d: lea eax, [ebp - 0x144]
741a4c53: push eax
741a4c54: lea eax, [ebp - 0x248]
741a4c5a: push eax
741a4c5b: call 0x741b1264
741a4c60: add esp, 0x10
741a4c63: mov ecx, dword ptr [ebp + 8]
741a4c66: mov dword ptr [ecx + 0x14], eax
741a4c69: push 0x104
741a4c6e: lea eax, [ebp - 0x144]
741a4c74: push eax
741a4c75: push 0x1f7
741a4c7a: mov eax, dword ptr [ebp - 4]
741a4c7d: push eax
741a4c7e: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4c84: push 0x80000001
741a4c89: push 0
741a4c8b: lea eax, [ebp - 0x144]
741a4c91: push eax
741a4c92: lea eax, [ebp - 0x248]
741a4c98: push eax
741a4c99: call 0x741b1264
741a4c9e: add esp, 0x10
741a4ca1: mov ecx, dword ptr [ebp + 8]
741a4ca4: mov dword ptr [ecx + 0x10], eax
741a4ca7: push 0x104
741a4cac: lea eax, [ebp - 0x144]
741a4cb2: push eax
741a4cb3: push 0x1f9
741a4cb8: mov eax, dword ptr [ebp - 4]
741a4cbb: push eax
741a4cbc: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4cc2: push 0x80000001
741a4cc7: push 0x32
741a4cc9: lea eax, [ebp - 0x40]
741a4ccc: push eax
741a4ccd: push 0x741bf084
741a4cd2: lea eax, [ebp - 0x144]
741a4cd8: push eax
741a4cd9: lea eax, [ebp - 0x248]
741a4cdf: push eax
741a4ce0: call 0x741b1185
741a4ce5: add esp, 0x18
741a4ce8: mov dword ptr [ebp - 0xc], 0
741a4cef: jmp 0x741a4cf7
741a4cf4: inc dword ptr [ebp - 0xc]
741a4cf7: cmp dword ptr [ebp - 0xc], 4
741a4cfb: jge 0x741a4d4a
741a4d01: mov dword ptr [ebp - 8], 0
741a4d08: mov eax, dword ptr [ebp - 0xc]
741a4d0b: movsx eax, byte ptr [ebp + eax - 0x40]
741a4d10: cmp eax, 0x59
741a4d13: jne 0x741a4d20
741a4d19: mov dword ptr [ebp - 8], 1
741a4d20: mov eax, dword ptr [ebp - 0xc]
741a4d23: movsx eax, byte ptr [ebp + eax - 0x40]
741a4d28: cmp eax, 0x4e
741a4d2b: jne 0x741a4d38
741a4d31: mov dword ptr [ebp - 8], 2
741a4d38: mov al, byte ptr [ebp - 8]
741a4d3b: mov ecx, dword ptr [ebp - 0xc]
741a4d3e: mov edx, dword ptr [ebp + 8]
741a4d41: mov byte ptr [ecx + edx + 0x18], al
741a4d45: jmp 0x741a4cf4
741a4d4a: push 0x104
741a4d4f: lea eax, [ebp - 0x144]
741a4d55: push eax
741a4d56: push 0x1fa
741a4d5b: mov eax, dword ptr [ebp - 4]
741a4d5e: push eax
741a4d5f: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4d65: push 0x80000001
741a4d6a: push 0
741a4d6c: lea eax, [ebp - 0x144]
741a4d72: push eax
741a4d73: lea eax, [ebp - 0x248]
741a4d79: push eax
741a4d7a: call 0x741b1264
741a4d7f: add esp, 0x10
741a4d82: mov ecx, dword ptr [ebp + 8]
741a4d85: mov dword ptr [ecx + 0x1c], eax
741a4d88: jmp 0x741a4d8d
741a4d8d: pop edi
741a4d8e: pop esi
741a4d8f: pop ebx
741a4d90: leave 
741a4d91: ret 
741a4d92: push ebp
741a4d93: mov ebp, esp
741a4d95: sub esp, 0x24c
741a4d9b: push ebx
741a4d9c: push esi
741a4d9d: push edi
741a4d9e: mov eax, dword ptr [ebp + 8]
741a4da1: mov eax, dword ptr [eax]
741a4da3: mov dword ptr [ebp - 4], eax
741a4da6: push 0x104
741a4dab: lea eax, [ebp - 0x24c]
741a4db1: push eax
741a4db2: push 0x1f4
741a4db7: mov eax, dword ptr [ebp - 4]
741a4dba: push eax
741a4dbb: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4dc1: mov eax, dword ptr [ebp + 8]
741a4dc4: mov eax, dword ptr [eax + 8]
741a4dc7: mov dword ptr [ebp - 8], eax
741a4dca: push 0x104
741a4dcf: lea eax, [ebp - 0x148]
741a4dd5: push eax
741a4dd6: push 0x1f5
741a4ddb: mov eax, dword ptr [ebp - 4]
741a4dde: push eax
741a4ddf: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4de5: push 0x80000001
741a4dea: mov eax, dword ptr [ebp + 8]
741a4ded: mov eax, dword ptr [eax + 8]
741a4df0: push eax
741a4df1: lea eax, [ebp - 0x148]
741a4df7: push eax
741a4df8: lea eax, [ebp - 0x24c]
741a4dfe: push eax
741a4dff: call 0x741b1391
741a4e04: add esp, 0x10
741a4e07: push 0x104
741a4e0c: lea eax, [ebp - 0x148]
741a4e12: push eax
741a4e13: push 0x1f6
741a4e18: mov eax, dword ptr [ebp - 4]
741a4e1b: push eax
741a4e1c: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4e22: push 0x80000001
741a4e27: mov eax, dword ptr [ebp + 8]
741a4e2a: mov eax, dword ptr [eax + 0xc]
741a4e2d: push eax
741a4e2e: lea eax, [ebp - 0x148]
741a4e34: push eax
741a4e35: lea eax, [ebp - 0x24c]
741a4e3b: push eax
741a4e3c: call 0x741b1391
741a4e41: add esp, 0x10
741a4e44: push 0x104
741a4e49: lea eax, [ebp - 0x148]
741a4e4f: push eax
741a4e50: push 0x1f8
741a4e55: mov eax, dword ptr [ebp - 4]
741a4e58: push eax
741a4e59: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4e5f: push 0x80000001
741a4e64: mov eax, dword ptr [ebp + 8]
741a4e67: mov eax, dword ptr [eax + 0x14]
741a4e6a: push eax
741a4e6b: lea eax, [ebp - 0x148]
741a4e71: push eax
741a4e72: lea eax, [ebp - 0x24c]
741a4e78: push eax
741a4e79: call 0x741b1391
741a4e7e: add esp, 0x10
741a4e81: push 0x104
741a4e86: lea eax, [ebp - 0x148]
741a4e8c: push eax
741a4e8d: push 0x1f7
741a4e92: mov eax, dword ptr [ebp - 4]
741a4e95: push eax
741a4e96: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4e9c: push 0x80000001
741a4ea1: mov eax, dword ptr [ebp + 8]
741a4ea4: mov eax, dword ptr [eax + 0x10]
741a4ea7: push eax
741a4ea8: lea eax, [ebp - 0x148]
741a4eae: push eax
741a4eaf: lea eax, [ebp - 0x24c]
741a4eb5: push eax
741a4eb6: call 0x741b1391
741a4ebb: add esp, 0x10
741a4ebe: mov dword ptr [ebp - 0x10], 0
741a4ec5: jmp 0x741a4ecd
741a4eca: inc dword ptr [ebp - 0x10]
741a4ecd: cmp dword ptr [ebp - 0x10], 4
741a4ed1: jge 0x741a4f20
741a4ed7: mov eax, dword ptr [ebp - 0x10]
741a4eda: mov ecx, dword ptr [ebp + 8]
741a4edd: movsx eax, byte ptr [eax + ecx + 0x18]
741a4ee2: mov dword ptr [ebp - 0xc], eax
741a4ee5: cmp dword ptr [ebp - 0xc], 0
741a4ee9: jne 0x741a4ef7
741a4eef: mov eax, dword ptr [ebp - 0x10]
741a4ef2: mov byte ptr [ebp + eax - 0x44], 0x2d
741a4ef7: cmp dword ptr [ebp - 0xc], 1
741a4efb: jne 0x741a4f09
741a4f01: mov eax, dword ptr [ebp - 0x10]
741a4f04: mov byte ptr [ebp + eax - 0x44], 0x59
741a4f09: cmp dword ptr [ebp - 0xc], 2
741a4f0d: jne 0x741a4f1b
741a4f13: mov eax, dword ptr [ebp - 0x10]
741a4f16: mov byte ptr [ebp + eax - 0x44], 0x4e
741a4f1b: jmp 0x741a4eca
741a4f20: mov eax, dword ptr [ebp - 0x10]
741a4f23: mov byte ptr [ebp + eax - 0x44], 0
741a4f28: push 0x104
741a4f2d: lea eax, [ebp - 0x148]
741a4f33: push eax
741a4f34: push 0x1f9
741a4f39: mov eax, dword ptr [ebp - 4]
741a4f3c: push eax
741a4f3d: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4f43: push 0x80000001
741a4f48: lea eax, [ebp - 0x44]
741a4f4b: push eax
741a4f4c: lea eax, [ebp - 0x148]
741a4f52: push eax
741a4f53: lea eax, [ebp - 0x24c]
741a4f59: push eax
741a4f5a: call 0x741b1351
741a4f5f: add esp, 0x10
741a4f62: push 0x104
741a4f67: lea eax, [ebp - 0x148]
741a4f6d: push eax
741a4f6e: push 0x1fa
741a4f73: mov eax, dword ptr [ebp - 4]
741a4f76: push eax
741a4f77: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a4f7d: push 0x80000001
741a4f82: mov eax, dword ptr [ebp + 8]
741a4f85: mov eax, dword ptr [eax + 0x1c]
741a4f88: push eax
741a4f89: lea eax, [ebp - 0x148]
741a4f8f: push eax
741a4f90: lea eax, [ebp - 0x24c]
741a4f96: push eax
741a4f97: call 0x741b1391
741a4f9c: add esp, 0x10
741a4f9f: jmp 0x741a4fa4
741a4fa4: pop edi
741a4fa5: pop esi
741a4fa6: pop ebx
741a4fa7: leave 
741a4fa8: ret 
741a4fa9: int3 
741a4faa: int3 
741a4fab: int3 
741a4fac: int3 
741a4fad: int3 
741a4fae: int3 
741a4faf: int3 
741a4fb0: push ebp
741a4fb1: mov ebp, esp
741a4fb3: sub esp, 4
741a4fb6: push ebx
741a4fb7: push esi
741a4fb8: push edi
741a4fb9: mov dword ptr [ebp - 4], ecx
741a4fbc: mov eax, dword ptr [ebp - 4]
741a4fbf: mov dword ptr [eax], 0
741a4fc5: mov eax, dword ptr [ebp - 4]
741a4fc8: mov dword ptr [eax + 4], 0
741a4fcf: mov eax, dword ptr [ebp - 4]
741a4fd2: mov dword ptr [eax + 0x14], 0xffffffff
741a4fd9: mov eax, dword ptr [ebp + 8]
741a4fdc: mov ecx, dword ptr [ebp - 4]
741a4fdf: mov dword ptr [ecx + 8], eax
741a4fe2: mov eax, dword ptr [ebp - 4]
741a4fe5: mov dword ptr [eax + 0xc], 0
741a4fec: mov eax, dword ptr [ebp - 4]
741a4fef: mov dword ptr [eax + 0x10], 0
741a4ff6: call dword ptr [0x741c448c]   ; KERNEL32.dll!GetTickCount
741a4ffc: movzx eax, ax
741a4fff: push eax
741a5000: call 0x741b6160
741a5005: add esp, 4
741a5008: jmp 0x741a500d
741a500d: mov eax, dword ptr [ebp - 4]
741a5010: pop edi
741a5011: pop esi
741a5012: pop ebx
741a5013: leave 
741a5014: ret 4
741a5017: push ebp
741a5018: mov ebp, esp
741a501a: sub esp, 4
741a501d: push ebx
741a501e: push esi
741a501f: push edi
741a5020: mov dword ptr [ebp - 4], ecx
741a5023: mov ecx, dword ptr [ebp - 4]
741a5026: call 0x741a5690
741a502b: jmp 0x741a5030
741a5030: pop edi
741a5031: pop esi
741a5032: pop ebx
741a5033: leave 
741a5034: ret 
741a5035: push ebp
741a5036: mov ebp, esp
741a5038: sub esp, 0x30
741a503b: push ebx
741a503c: push esi
741a503d: push edi
741a503e: mov dword ptr [ebp - 0x30], ecx
741a5041: push 0
741a5043: push 0
741a5045: push 0x18b
741a504a: mov eax, dword ptr [ebp + 8]
741a504d: push eax
741a504e: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a5054: mov dword ptr [ebp - 0xc], eax
741a5057: cmp dword ptr [ebp - 0xc], -1
741a505b: jne 0x741a5066
741a5061: jmp 0x741a512c
741a5066: mov eax, dword ptr [ebp - 0xc]
741a5069: mov ecx, dword ptr [ebp - 0x30]
741a506c: mov dword ptr [ecx + 4], eax
741a506f: mov eax, dword ptr [ebp - 0xc]
741a5072: push eax
741a5073: mov ecx, dword ptr [ebp - 0x30]
741a5076: call 0x741a56d0
741a507b: test eax, eax
741a507d: jne 0x741a5088
741a5083: jmp 0x741a512c
741a5088: mov eax, dword ptr [ebp - 0x30]
741a508b: mov eax, dword ptr [eax]
741a508d: push eax
741a508e: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a5094: mov dword ptr [ebp - 0x10], eax
741a5097: mov dword ptr [ebp - 8], 0
741a509e: mov dword ptr [ebp - 4], 0
741a50a5: jmp 0x741a50ad
741a50aa: inc dword ptr [ebp - 4]
741a50ad: mov eax, dword ptr [ebp - 4]
741a50b0: cmp dword ptr [ebp - 0xc], eax
741a50b3: jle 0x741a511b
741a50b9: lea eax, [ebp - 0x2c]
741a50bc: push eax
741a50bd: mov eax, dword ptr [ebp - 4]
741a50c0: push eax
741a50c1: push 0x189
741a50c6: mov eax, dword ptr [ebp + 8]
741a50c9: push eax
741a50ca: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a50d0: push 0
741a50d2: mov eax, dword ptr [ebp - 4]
741a50d5: push eax
741a50d6: push 0x199
741a50db: mov eax, dword ptr [ebp + 8]
741a50de: push eax
741a50df: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a50e5: mov dword ptr [ebp - 0x14], eax
741a50e8: mov ecx, 0x741c15c8
741a50ed: call 0x741a5600
741a50f2: cmp eax, dword ptr [ebp - 0x14]
741a50f5: je 0x741a5110
741a50fb: mov eax, dword ptr [ebp - 0x14]
741a50fe: mov ecx, dword ptr [ebp - 8]
741a5101: mov edx, dword ptr [ebp - 0x10]
741a5104: mov word ptr [edx + ecx*2], ax
741a5108: inc dword ptr [ebp - 8]
741a510b: jmp 0x741a5116
741a5110: mov eax, dword ptr [ebp - 0x30]
741a5113: dec dword ptr [eax + 4]
741a5116: jmp 0x741a50aa
741a511b: mov eax, dword ptr [ebp - 0x30]
741a511e: mov eax, dword ptr [eax]
741a5120: push eax
741a5121: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a5127: jmp 0x741a512c
741a512c: pop edi
741a512d: pop esi
741a512e: pop ebx
741a512f: leave 
741a5130: ret 4
741a5133: push ebp
741a5134: mov ebp, esp
741a5136: sub esp, 0x28
741a5139: push ebx
741a513a: push esi
741a513b: push edi
741a513c: mov dword ptr [ebp - 0x28], ecx
741a513f: mov eax, dword ptr [ebp - 0x28]
741a5142: cmp dword ptr [eax], 0
741a5145: jne 0x741a5150
741a514b: jmp 0x741a51fc
741a5150: mov eax, dword ptr [ebp - 0x28]
741a5153: mov eax, dword ptr [eax]
741a5155: push eax
741a5156: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a515c: mov dword ptr [ebp - 8], eax
741a515f: mov dword ptr [ebp - 4], 0
741a5166: jmp 0x741a516e
741a516b: inc dword ptr [ebp - 4]
741a516e: mov eax, dword ptr [ebp - 0x28]
741a5171: mov ecx, dword ptr [ebp - 4]
741a5174: cmp dword ptr [eax + 4], ecx
741a5177: jle 0x741a51eb
741a517d: lea eax, [ebp - 0x20]
741a5180: push eax
741a5181: mov eax, dword ptr [ebp - 4]
741a5184: mov ecx, dword ptr [ebp - 8]
741a5187: xor edx, edx
741a5189: mov dx, word ptr [ecx + eax*2]
741a518d: push edx
741a518e: mov ecx, 0x741c15c8
741a5193: call 0x741aa250
741a5198: movsx eax, byte ptr [ebp - 0x20]
741a519c: test eax, eax
741a519e: je 0x741a51e6
741a51a4: lea eax, [ebp - 0x20]
741a51a7: push eax
741a51a8: push 0
741a51aa: push 0x180
741a51af: mov eax, dword ptr [ebp + 8]
741a51b2: push eax
741a51b3: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a51b9: mov dword ptr [ebp - 0x24], eax
741a51bc: cmp dword ptr [ebp - 0x24], -1
741a51c0: je 0x741a51e6
741a51c6: mov eax, dword ptr [ebp - 4]
741a51c9: mov ecx, dword ptr [ebp - 8]
741a51cc: xor edx, edx
741a51ce: mov dx, word ptr [ecx + eax*2]
741a51d2: push edx
741a51d3: mov eax, dword ptr [ebp - 0x24]
741a51d6: push eax
741a51d7: push 0x19a
741a51dc: mov eax, dword ptr [ebp + 8]
741a51df: push eax
741a51e0: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a51e6: jmp 0x741a516b
741a51eb: mov eax, dword ptr [ebp - 0x28]
741a51ee: mov eax, dword ptr [eax]
741a51f0: push eax
741a51f1: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a51f7: jmp 0x741a51fc
741a51fc: pop edi
741a51fd: pop esi
741a51fe: pop ebx
741a51ff: leave 
741a5200: ret 4
741a5203: push ebp
741a5204: mov ebp, esp
741a5206: sub esp, 0x120
741a520c: push ebx
741a520d: push esi
741a520e: push edi
741a520f: mov dword ptr [ebp - 0x120], ecx
741a5215: mov eax, dword ptr [ebp + 8]
741a5218: mov dword ptr [ebp - 4], eax
741a521b: mov dword ptr [ebp - 0x10], 0
741a5222: mov eax, dword ptr [ebp - 4]
741a5225: mov byte ptr [eax], 0
741a5228: mov eax, dword ptr [ebp - 0x120]
741a522e: cmp dword ptr [eax + 4], 0
741a5232: je 0x741a5247
741a5238: mov eax, dword ptr [ebp - 0x120]
741a523e: cmp dword ptr [eax], 0
741a5241: jne 0x741a524e
741a5247: xor eax, eax
741a5249: jmp 0x741a5314
741a524e: mov eax, dword ptr [ebp - 0x120]
741a5254: mov eax, dword ptr [eax]
741a5256: push eax
741a5257: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a525d: mov dword ptr [ebp - 8], eax
741a5260: mov dword ptr [ebp - 0xc], 0
741a5267: jmp 0x741a526f
741a526c: inc dword ptr [ebp - 0xc]
741a526f: mov eax, dword ptr [ebp - 0x120]
741a5275: mov ecx, dword ptr [ebp - 0xc]
741a5278: cmp dword ptr [eax + 4], ecx
741a527b: jle 0x741a52eb
741a5281: lea eax, [ebp - 0x118]
741a5287: push eax
741a5288: mov eax, dword ptr [ebp - 0xc]
741a528b: mov ecx, dword ptr [ebp - 8]
741a528e: xor edx, edx
741a5290: mov dx, word ptr [ecx + eax*2]
741a5294: push edx
741a5295: mov ecx, 0x741c15c8
741a529a: call 0x741aa31c
741a529f: lea eax, [ebp - 0x118]
741a52a5: push eax
741a52a6: push 0x741bf0cc
741a52ab: mov eax, dword ptr [ebp - 4]
741a52ae: push eax
741a52af: call dword ptr [0x741c45e4]   ; USER32.dll!wsprintfA
741a52b5: add esp, 0xc
741a52b8: mov dword ptr [ebp - 0x11c], eax
741a52be: mov eax, dword ptr [ebp - 0x11c]
741a52c4: add dword ptr [ebp - 4], eax
741a52c7: mov eax, dword ptr [ebp - 0x11c]
741a52cd: add dword ptr [ebp - 0x10], eax
741a52d0: mov eax, dword ptr [ebp + 0xc]
741a52d3: sub eax, 0x104
741a52d8: cmp eax, dword ptr [ebp - 0x10]
741a52db: jg 0x741a52e6
741a52e1: jmp 0x741a52eb
741a52e6: jmp 0x741a526c
741a52eb: mov eax, dword ptr [ebp - 0x120]
741a52f1: mov eax, dword ptr [eax]
741a52f3: push eax
741a52f4: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a52fa: dec dword ptr [ebp - 4]
741a52fd: mov eax, dword ptr [ebp - 4]
741a5300: mov byte ptr [eax], 0
741a5303: mov eax, dword ptr [ebp + 8]
741a5306: push eax
741a5307: call 0x741b61a0
741a530c: add esp, 4
741a530f: jmp 0x741a5314
741a5314: pop edi
741a5315: pop esi
741a5316: pop ebx
741a5317: leave 
741a5318: ret 8
741a531b: push ebp
741a531c: mov ebp, esp
741a531e: sub esp, 0x1c
741a5321: push ebx
741a5322: push esi
741a5323: push edi
741a5324: mov dword ptr [ebp - 0x1c], ecx
741a5327: mov dword ptr [ebp - 0x10], 0
741a532e: mov eax, dword ptr [ebp + 8]
741a5331: mov dword ptr [ebp - 4], eax
741a5334: jmp 0x741a533c
741a5339: inc dword ptr [ebp - 4]
741a533c: mov eax, dword ptr [ebp - 4]
741a533f: movsx eax, byte ptr [eax]
741a5342: test eax, eax
741a5344: je 0x741a5361
741a534a: mov eax, dword ptr [ebp - 4]
741a534d: movsx eax, byte ptr [eax]
741a5350: cmp eax, 0x2c
741a5353: jne 0x741a535c
741a5359: inc dword ptr [ebp - 0x10]
741a535c: jmp 0x741a5339
741a5361: mov eax, dword ptr [ebp + 8]
741a5364: movsx eax, byte ptr [eax]
741a5367: test eax, eax
741a5369: je 0x741a5372
741a536f: inc dword ptr [ebp - 0x10]
741a5372: mov eax, dword ptr [ebp - 0x10]
741a5375: mov ecx, dword ptr [ebp - 0x1c]
741a5378: mov dword ptr [ecx + 4], eax
741a537b: mov eax, dword ptr [ebp - 0x10]
741a537e: push eax
741a537f: mov ecx, dword ptr [ebp - 0x1c]
741a5382: call 0x741a56d0
741a5387: test eax, eax
741a5389: jne 0x741a5394
741a538f: jmp 0x741a544b
741a5394: mov eax, dword ptr [ebp - 0x1c]
741a5397: mov eax, dword ptr [eax]
741a5399: push eax
741a539a: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a53a0: mov dword ptr [ebp - 0x14], eax
741a53a3: push 0x741bf0d0
741a53a8: mov eax, dword ptr [ebp + 8]
741a53ab: push eax
741a53ac: call 0x741b6220
741a53b1: add esp, 8
741a53b4: mov dword ptr [ebp - 4], eax
741a53b7: mov dword ptr [ebp - 0xc], 0
741a53be: mov dword ptr [ebp - 8], 0
741a53c5: jmp 0x741a53cd
741a53ca: inc dword ptr [ebp - 8]
741a53cd: cmp dword ptr [ebp - 4], 0
741a53d1: je 0x741a5431
741a53d7: mov eax, dword ptr [ebp - 0x10]
741a53da: cmp dword ptr [ebp - 8], eax
741a53dd: jge 0x741a5431
741a53e3: mov eax, dword ptr [ebp - 4]
741a53e6: push eax
741a53e7: mov ecx, 0x741c15c8
741a53ec: call 0x741aa1f6
741a53f1: mov dword ptr [ebp - 0x18], eax
741a53f4: mov eax, dword ptr [ebp - 0x18]
741a53f7: push eax
741a53f8: mov ecx, 0x741c15c8
741a53fd: call 0x741aa6b5
741a5402: test eax, eax
741a5404: je 0x741a541a
741a540a: mov eax, dword ptr [ebp - 0x18]
741a540d: mov ecx, dword ptr [ebp - 0xc]
741a5410: mov edx, dword ptr [ebp - 0x14]
741a5413: mov word ptr [edx + ecx*2], ax
741a5417: inc dword ptr [ebp - 0xc]
741a541a: push 0x741bf0d4
741a541f: push 0
741a5421: call 0x741b6220
741a5426: add esp, 8
741a5429: mov dword ptr [ebp - 4], eax
741a542c: jmp 0x741a53ca
741a5431: mov eax, dword ptr [ebp - 0xc]
741a5434: mov ecx, dword ptr [ebp - 0x1c]
741a5437: mov dword ptr [ecx + 4], eax
741a543a: mov eax, dword ptr [ebp - 0x1c]
741a543d: mov eax, dword ptr [eax]
741a543f: push eax
741a5440: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a5446: jmp 0x741a544b
741a544b: pop edi
741a544c: pop esi
741a544d: pop ebx
741a544e: leave 
741a544f: ret 4
741a5452: push ebp
741a5453: mov ebp, esp
741a5455: sub esp, 0x70
741a5458: push ebx
741a5459: push esi
741a545a: push edi
741a545b: mov dword ptr [ebp - 0x70], ecx
741a545e: mov ecx, dword ptr [ebp - 0x70]
741a5461: call 0x741a5630
741a5466: mov dword ptr [ebp - 4], eax
741a5469: cmp dword ptr [ebp - 4], -1
741a546d: jne 0x741a547a
741a5473: xor eax, eax
741a5475: jmp 0x741a54be
741a547a: mov eax, dword ptr [ebp + 8]
741a547d: mov ecx, dword ptr [ebp - 0x70]
741a5480: sub eax, dword ptr [ecx + 0x10]
741a5483: mov dword ptr [ebp - 8], eax
741a5486: mov eax, dword ptr [ebp - 4]
741a5489: cmp dword ptr [ebp - 8], eax
741a548c: jae 0x741a549e
741a5492: xor eax, eax
741a5494: jmp 0x741a54be
741a5499: jmp 0x741a54be
741a549e: mov eax, dword ptr [ebp - 8]
741a54a1: push eax
741a54a2: push 0x741bf0d8
741a54a7: lea eax, [ebp - 0x6c]
741a54aa: push eax
741a54ab: call dword ptr [0x741c45e4]   ; USER32.dll!wsprintfA
741a54b1: add esp, 0xc
741a54b4: mov eax, 1
741a54b9: jmp 0x741a54be
741a54be: pop edi
741a54bf: pop esi
741a54c0: pop ebx
741a54c1: leave 
741a54c2: ret 4
741a54c5: push ebp
741a54c6: mov ebp, esp
741a54c8: sub esp, 4
741a54cb: push ebx
741a54cc: push esi
741a54cd: push edi
741a54ce: mov dword ptr [ebp - 4], ecx
741a54d1: call dword ptr [0x741c448c]   ; KERNEL32.dll!GetTickCount
741a54d7: mov ecx, dword ptr [ebp - 4]
741a54da: mov dword ptr [ecx + 0x10], eax
741a54dd: mov eax, dword ptr [ebp + 8]
741a54e0: push eax
741a54e1: mov ecx, dword ptr [ebp - 4]
741a54e4: call 0x741a5526
741a54e9: jmp 0x741a54ee
741a54ee: pop edi
741a54ef: pop esi
741a54f0: pop ebx
741a54f1: leave 
741a54f2: ret 4
741a54f5: push ebp
741a54f6: mov ebp, esp
741a54f8: sub esp, 4
741a54fb: push ebx
741a54fc: push esi
741a54fd: push edi
741a54fe: call 0x741b6170
741a5503: mov dword ptr [ebp - 4], eax
741a5506: mov eax, dword ptr [ebp + 8]
741a5509: imul eax, dword ptr [ebp - 4]
741a550d: mov ecx, 0x7fff
741a5512: sub edx, edx
741a5514: div ecx
741a5516: mov dword ptr [ebp - 4], eax
741a5519: mov eax, dword ptr [ebp - 4]
741a551c: jmp 0x741a5521
741a5521: pop edi
741a5522: pop esi
741a5523: pop ebx
741a5524: leave 
741a5525: ret 
741a5526: push ebp
741a5527: mov ebp, esp
741a5529: sub esp, 0x18
741a552c: push ebx
741a552d: push esi
741a552e: push edi
741a552f: mov dword ptr [ebp - 0x18], ecx
741a5532: mov eax, dword ptr [ebp + 8]
741a5535: mov byte ptr [eax], 0
741a5538: mov eax, dword ptr [ebp - 0x18]
741a553b: cmp dword ptr [eax + 4], 0
741a553f: je 0x741a5551
741a5545: mov eax, dword ptr [ebp - 0x18]
741a5548: cmp dword ptr [eax], 0
741a554b: jne 0x741a5556
741a5551: jmp 0x741a55ef
741a5556: mov eax, dword ptr [ebp - 0x18]
741a5559: mov eax, dword ptr [eax]
741a555b: push eax
741a555c: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a5562: mov dword ptr [ebp - 0x14], eax
741a5565: mov eax, dword ptr [ebp - 0x18]
741a5568: cmp dword ptr [eax + 4], 1
741a556c: jne 0x741a557e
741a5572: mov dword ptr [ebp - 0x10], 0
741a5579: jmp 0x741a55a4
741a557e: mov eax, dword ptr [ebp - 0x18]
741a5581: mov eax, dword ptr [eax + 4]
741a5584: push eax
741a5585: call 0x741a54f5
741a558a: add esp, 4
741a558d: mov dword ptr [ebp - 0x10], eax
741a5590: mov eax, dword ptr [ebp - 0x18]
741a5593: mov ecx, dword ptr [ebp - 0x10]
741a5596: cmp dword ptr [eax + 0x14], ecx
741a5599: jne 0x741a55a4
741a559f: jmp 0x741a557e
741a55a4: mov eax, dword ptr [ebp - 0x10]
741a55a7: mov ecx, dword ptr [ebp - 0x18]
741a55aa: mov dword ptr [ecx + 0x14], eax
741a55ad: mov eax, dword ptr [ebp - 0x10]
741a55b0: push eax
741a55b1: push 0x741bf0f0
741a55b6: lea eax, [ebp - 0xc]
741a55b9: push eax
741a55ba: call dword ptr [0x741c45e4]   ; USER32.dll!wsprintfA
741a55c0: add esp, 0xc
741a55c3: mov eax, dword ptr [ebp + 8]
741a55c6: push eax
741a55c7: mov eax, dword ptr [ebp - 0x10]
741a55ca: mov ecx, dword ptr [ebp - 0x14]
741a55cd: xor edx, edx
741a55cf: mov dx, word ptr [ecx + eax*2]
741a55d3: push edx
741a55d4: mov ecx, 0x741c15c8
741a55d9: call 0x741aa31c
741a55de: mov eax, dword ptr [ebp - 0x18]
741a55e1: mov eax, dword ptr [eax]
741a55e3: push eax
741a55e4: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a55ea: jmp 0x741a55ef
741a55ef: pop edi
741a55f0: pop esi
741a55f1: pop ebx
741a55f2: leave 
741a55f3: ret 4
741a55f6: int3 
741a55f7: int3 
741a55f8: int3 
741a55f9: int3 
741a55fa: int3 
741a55fb: int3 
741a55fc: int3 
741a55fd: int3 
741a55fe: int3 
741a55ff: int3 
741a5600: push ebp
741a5601: mov ebp, esp
741a5603: sub esp, 4
741a5606: push ebx
741a5607: push esi
741a5608: push edi
741a5609: mov dword ptr [ebp - 4], ecx
741a560c: push 0x741bf0f8
741a5611: mov ecx, dword ptr [ebp - 4]
741a5614: call 0x741aa1f6
741a5619: jmp 0x741a561e
741a561e: pop edi
741a561f: pop esi
741a5620: pop ebx
741a5621: leave 
741a5622: ret 
741a5623: int3 
741a5624: int3 
741a5625: int3 
741a5626: int3 
741a5627: int3 
741a5628: int3 
741a5629: int3 
741a562a: int3 
741a562b: int3 
741a562c: int3 
741a562d: int3 
741a562e: int3 
741a562f: int3 
741a5630: push ebp
741a5631: mov ebp, esp
741a5633: sub esp, 4
741a5636: push ebx
741a5637: push esi
741a5638: push edi
741a5639: mov dword ptr [ebp - 4], ecx
741a563c: mov eax, dword ptr [ebp - 4]
741a563f: mov eax, dword ptr [eax + 0xc]
741a5642: lea eax, [eax + eax*2]
741a5645: cmp dword ptr [eax*2 + 0x741bf092], -1
741a564d: jne 0x741a5662
741a5653: mov eax, 0xffffffff
741a5658: jmp 0x741a5683
741a565d: jmp 0x741a5683
741a5662: mov eax, dword ptr [ebp - 4]
741a5665: mov eax, dword ptr [eax + 0xc]
741a5668: lea eax, [eax + eax*2]
741a566b: mov eax, dword ptr [eax*2 + 0x741bf092]
741a5672: lea eax, [eax + eax*4]
741a5675: lea eax, [eax + eax*4]
741a5678: lea eax, [eax + eax*4]
741a567b: shl eax, 3
741a567e: jmp 0x741a5683
741a5683: pop edi
741a5684: pop esi
741a5685: pop ebx
741a5686: leave 
741a5687: ret 
741a5688: int3 
741a5689: int3 
741a568a: int3 
741a568b: int3 
741a568c: int3 
741a568d: int3 
741a568e: int3 
741a568f: int3 
741a5690: push ebp
741a5691: mov ebp, esp
741a5693: sub esp, 4
741a5696: push ebx
741a5697: push esi
741a5698: push edi
741a5699: mov dword ptr [ebp - 4], ecx
741a569c: mov eax, dword ptr [ebp - 4]
741a569f: cmp dword ptr [eax], 0
741a56a2: je 0x741a56b4
741a56a8: mov eax, dword ptr [ebp - 4]
741a56ab: mov eax, dword ptr [eax]
741a56ad: push eax
741a56ae: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a56b4: mov eax, dword ptr [ebp - 4]
741a56b7: mov dword ptr [eax], 0
741a56bd: jmp 0x741a56c2
741a56c2: pop edi
741a56c3: pop esi
741a56c4: pop ebx
741a56c5: leave 
741a56c6: ret 
741a56c7: int3 
741a56c8: int3 
741a56c9: int3 
741a56ca: int3 
741a56cb: int3 
741a56cc: int3 
741a56cd: int3 
741a56ce: int3 
741a56cf: int3 
741a56d0: push ebp
741a56d1: mov ebp, esp
741a56d3: sub esp, 4
741a56d6: push ebx
741a56d7: push esi
741a56d8: push edi
741a56d9: mov dword ptr [ebp - 4], ecx
741a56dc: cmp dword ptr [ebp + 8], 0
741a56e0: jne 0x741a56f5
741a56e6: mov ecx, dword ptr [ebp - 4]
741a56e9: call 0x741a5690
741a56ee: xor eax, eax
741a56f0: jmp 0x741a5751
741a56f5: mov eax, dword ptr [ebp - 4]
741a56f8: cmp dword ptr [eax], 0
741a56fb: jne 0x741a571a
741a5701: mov eax, dword ptr [ebp + 8]
741a5704: shl eax, 2
741a5707: push eax
741a5708: push 2
741a570a: call dword ptr [0x741c4494]   ; KERNEL32.dll!GlobalAlloc
741a5710: mov ecx, dword ptr [ebp - 4]
741a5713: mov dword ptr [ecx], eax
741a5715: jmp 0x741a5734
741a571a: push 2
741a571c: mov eax, dword ptr [ebp + 8]
741a571f: shl eax, 2
741a5722: push eax
741a5723: mov eax, dword ptr [ebp - 4]
741a5726: mov eax, dword ptr [eax]
741a5728: push eax
741a5729: call dword ptr [0x741c4484]   ; KERNEL32.dll!GlobalReAlloc
741a572f: mov ecx, dword ptr [ebp - 4]
741a5732: mov dword ptr [ecx], eax
741a5734: mov eax, dword ptr [ebp - 4]
741a5737: cmp dword ptr [eax], 0
741a573a: jne 0x741a5747
741a5740: xor eax, eax
741a5742: jmp 0x741a5751
741a5747: mov eax, 1
741a574c: jmp 0x741a5751
741a5751: pop edi
741a5752: pop esi
741a5753: pop ebx
741a5754: leave 
741a5755: ret 4
741a5758: int3 
741a5759: int3 
741a575a: int3 
741a575b: int3 
741a575c: int3 
741a575d: int3 
741a575e: int3 
741a575f: int3 
741a5760: push ebp
741a5761: mov ebp, esp
741a5763: sub esp, 8
741a5766: push ebx
741a5767: push esi
741a5768: push edi
741a5769: mov dword ptr [ebp - 8], ecx
741a576c: mov eax, dword ptr [ebp - 8]
741a576f: mov dword ptr [eax], 0
741a5775: mov eax, dword ptr [ebp - 8]
741a5778: mov dword ptr [eax + 4], 0
741a577f: mov eax, dword ptr [ebp - 8]
741a5782: mov dword ptr [eax + 8], 0
741a5789: mov eax, dword ptr [ebp - 8]
741a578c: mov dword ptr [eax + 0xc], 0
741a5793: mov eax, dword ptr [ebp - 8]
741a5796: mov dword ptr [eax + 0x10], 0
741a579d: call dword ptr [0x741c46f0]   ; WINMM.dll!waveOutGetNumDevs
741a57a3: test eax, eax
741a57a5: je 0x741a57ba
741a57ab: mov eax, dword ptr [ebp - 8]
741a57ae: mov dword ptr [eax + 0x14], 1
741a57b5: jmp 0x741a57c4
741a57ba: mov eax, dword ptr [ebp - 8]
741a57bd: mov dword ptr [eax + 0x14], 0
741a57c4: call dword ptr [0x741c46f4]   ; WINMM.dll!midiOutGetNumDevs
741a57ca: test eax, eax
741a57cc: je 0x741a57e1
741a57d2: mov eax, dword ptr [ebp - 8]
741a57d5: mov dword ptr [eax + 0x18], 1
741a57dc: jmp 0x741a57eb
741a57e1: mov eax, dword ptr [ebp - 8]
741a57e4: mov dword ptr [eax + 0x18], 0
741a57eb: push 0x8000
741a57f0: call dword ptr [0x741c4480]   ; KERNEL32.dll!SetErrorMode
741a57f6: mov dword ptr [ebp - 4], eax
741a57f9: mov eax, dword ptr [ebp - 8]
741a57fc: mov dword ptr [eax + 8], 0
741a5803: jmp 0x741a5808
741a5808: mov eax, dword ptr [ebp - 8]
741a580b: pop edi
741a580c: pop esi
741a580d: pop ebx
741a580e: leave 
741a580f: ret 
741a5810: push ebp
741a5811: mov ebp, esp
741a5813: sub esp, 4
741a5816: push ebx
741a5817: push esi
741a5818: push edi
741a5819: mov dword ptr [ebp - 4], ecx
741a581c: mov ecx, dword ptr [ebp - 4]
741a581f: call 0x741a5ca4
741a5824: mov ecx, dword ptr [ebp - 4]
741a5827: call 0x741a5f70
741a582c: mov eax, dword ptr [ebp - 4]
741a582f: cmp dword ptr [eax + 8], 0
741a5833: je 0x741a5846
741a5839: mov eax, dword ptr [ebp - 4]
741a583c: mov eax, dword ptr [eax + 8]
741a583f: push eax
741a5840: call dword ptr [0x741c44b0]   ; KERNEL32.dll!FreeLibrary
741a5846: jmp 0x741a584b
741a584b: pop edi
741a584c: pop esi
741a584d: pop ebx
741a584e: leave 
741a584f: ret 
741a5850: push ebp
741a5851: mov ebp, esp
741a5853: sub esp, 0x12c
741a5859: push ebx
741a585a: push esi
741a585b: push edi
741a585c: mov dword ptr [ebp - 0x12c], ecx
741a5862: cmp dword ptr [0x741bf294], 0
741a5869: je 0x741a5881
741a586f: cmp dword ptr [0x741c1474], 0
741a5876: je 0x741a5881
741a587c: jmp 0x741a59e5
741a5881: mov ecx, 0x741c15c8
741a5886: call 0x741a49a0
741a588b: cmp eax, 1
741a588e: jne 0x741a5899
741a5894: jmp 0x741a59e5
741a5899: mov ecx, dword ptr [0x741c15c0]
741a589f: call 0x741a5f50
741a58a4: cmp eax, 1
741a58a7: jne 0x741a58b2
741a58ad: jmp 0x741a59e5
741a58b2: mov ecx, dword ptr [0x741c15c0]
741a58b8: call 0x741a5f30
741a58bd: cmp eax, 1
741a58c0: jne 0x741a58cb
741a58c6: jmp 0x741a59e5
741a58cb: mov eax, dword ptr [ebp - 0x12c]
741a58d1: cmp dword ptr [eax], 0
741a58d4: jne 0x741a58e5
741a58da: mov ecx, dword ptr [ebp - 0x12c]
741a58e0: call 0x741a5af5
741a58e5: mov eax, dword ptr [ebp - 0x12c]
741a58eb: cmp dword ptr [eax + 4], 0
741a58ef: je 0x741a5900
741a58f5: mov ecx, dword ptr [ebp - 0x12c]
741a58fb: call 0x741a59ec
741a5900: mov eax, dword ptr [ebp - 0x12c]
741a5906: cmp dword ptr [eax + 0x18], 0
741a590a: jne 0x741a5915
741a5910: jmp 0x741a59e5
741a5915: lea eax, [ebp - 0x104]
741a591b: push eax
741a591c: mov ecx, dword ptr [0x741c15c0]
741a5922: call 0x741a5ee0
741a5927: mov eax, dword ptr [ebp + 8]
741a592a: push eax
741a592b: lea eax, [ebp - 0x104]
741a5931: push eax
741a5932: call 0x741b6310
741a5937: add esp, 8
741a593a: lea eax, [ebp - 0x104]
741a5940: mov dword ptr [ebp - 0x11c], eax
741a5946: lea eax, [ebp - 0x128]
741a594c: push eax
741a594d: push 0x200
741a5952: push 0x803
741a5957: push 0
741a5959: call dword ptr [0x741c46ec]   ; WINMM.dll!mciSendCommandA
741a595f: mov dword ptr [ebp - 0x114], eax
741a5965: cmp dword ptr [ebp - 0x114], 0
741a596c: je 0x741a5989
741a5972: mov eax, dword ptr [ebp - 0x114]
741a5978: push eax
741a5979: mov ecx, dword ptr [ebp - 0x12c]
741a597f: call 0x741a5ec7
741a5984: jmp 0x741a59e5
741a5989: mov eax, dword ptr [ebp - 0x124]
741a598f: mov ecx, dword ptr [ebp - 0x12c]
741a5995: mov dword ptr [ecx + 4], eax
741a5998: lea eax, [ebp - 0x110]
741a599e: push eax
741a599f: push 0
741a59a1: push 0x806
741a59a6: mov eax, dword ptr [ebp - 0x12c]
741a59ac: mov eax, dword ptr [eax + 4]
741a59af: push eax
741a59b0: call dword ptr [0x741c46ec]   ; WINMM.dll!mciSendCommandA
741a59b6: mov dword ptr [ebp - 0x114], eax
741a59bc: cmp dword ptr [ebp - 0x114], 0
741a59c3: je 0x741a59e0
741a59c9: mov eax, dword ptr [ebp - 0x114]
741a59cf: push eax
741a59d0: mov ecx, dword ptr [ebp - 0x12c]
741a59d6: call 0x741a5ec7
741a59db: jmp 0x741a59e5
741a59e0: jmp 0x741a59e5
741a59e5: pop edi
741a59e6: pop esi
741a59e7: pop ebx
741a59e8: leave 
741a59e9: ret 4
741a59ec: push ebp
741a59ed: mov ebp, esp
741a59ef: sub esp, 8
741a59f2: push ebx
741a59f3: push esi
741a59f4: push edi
741a59f5: mov dword ptr [ebp - 8], ecx
741a59f8: mov ecx, 0x741c15c8
741a59fd: call 0x741a49a0
741a5a02: cmp eax, 1
741a5a05: jne 0x741a5a10
741a5a0b: jmp 0x741a5a6d
741a5a10: mov eax, dword ptr [ebp - 8]
741a5a13: cmp dword ptr [eax + 0x18], 0
741a5a17: jne 0x741a5a22
741a5a1d: jmp 0x741a5a6d
741a5a22: mov eax, dword ptr [ebp - 8]
741a5a25: cmp dword ptr [eax + 4], 0
741a5a29: je 0x741a5a68
741a5a2f: push 0
741a5a31: push 0
741a5a33: push 0x804
741a5a38: mov eax, dword ptr [ebp - 8]
741a5a3b: mov eax, dword ptr [eax + 4]
741a5a3e: push eax
741a5a3f: call dword ptr [0x741c46ec]   ; WINMM.dll!mciSendCommandA
741a5a45: mov dword ptr [ebp - 4], eax
741a5a48: cmp dword ptr [ebp - 4], 0
741a5a4c: je 0x741a5a5e
741a5a52: mov eax, dword ptr [ebp - 4]
741a5a55: push eax
741a5a56: mov ecx, dword ptr [ebp - 8]
741a5a59: call 0x741a5ec7
741a5a5e: mov eax, dword ptr [ebp - 8]
741a5a61: mov dword ptr [eax + 4], 0
741a5a68: jmp 0x741a5a6d
741a5a6d: pop edi
741a5a6e: pop esi
741a5a6f: pop ebx
741a5a70: leave 
741a5a71: ret 
741a5a72: push ebp
741a5a73: mov ebp, esp
741a5a75: sub esp, 8
741a5a78: push ebx
741a5a79: push esi
741a5a7a: push edi
741a5a7b: mov dword ptr [ebp - 8], ecx
741a5a7e: mov ecx, 0x741c15c8
741a5a83: call 0x741a49a0
741a5a88: cmp eax, 1
741a5a8b: jne 0x741a5a96
741a5a91: jmp 0x741a5af0
741a5a96: mov eax, dword ptr [ebp - 8]
741a5a99: cmp dword ptr [eax + 0x18], 0
741a5a9d: jne 0x741a5aa8
741a5aa3: jmp 0x741a5af0
741a5aa8: mov eax, dword ptr [ebp - 8]
741a5aab: cmp dword ptr [eax], 0
741a5aae: je 0x741a5aeb
741a5ab4: push 0
741a5ab6: push 0
741a5ab8: push 0x804
741a5abd: mov eax, dword ptr [ebp - 8]
741a5ac0: mov eax, dword ptr [eax]
741a5ac2: push eax
741a5ac3: call dword ptr [0x741c46ec]   ; WINMM.dll!mciSendCommandA
741a5ac9: mov dword ptr [ebp - 4], eax
741a5acc: cmp dword ptr [ebp - 4], 0
741a5ad0: je 0x741a5ae2
741a5ad6: mov eax, dword ptr [ebp - 4]
741a5ad9: push eax
741a5ada: mov ecx, dword ptr [ebp - 8]
741a5add: call 0x741a5ec7
741a5ae2: mov eax, dword ptr [ebp - 8]
741a5ae5: mov dword ptr [eax], 0
741a5aeb: jmp 0x741a5af0
741a5af0: pop edi
741a5af1: pop esi
741a5af2: pop ebx
741a5af3: leave 
741a5af4: ret 
741a5af5: push ebp
741a5af6: mov ebp, esp
741a5af8: sub esp, 0x1c
741a5afb: push ebx
741a5afc: push esi
741a5afd: push edi
741a5afe: mov dword ptr [ebp - 0x1c], ecx
741a5b01: mov ecx, 0x741c15c8
741a5b06: call 0x741a49a0
741a5b0b: cmp eax, 1
741a5b0e: jne 0x741a5b19
741a5b14: jmp 0x741a5b84
741a5b19: mov eax, dword ptr [ebp - 0x1c]
741a5b1c: cmp dword ptr [eax + 0x18], 0
741a5b20: jne 0x741a5b2b
741a5b26: jmp 0x741a5b84
741a5b2b: mov eax, dword ptr [ebp - 0x1c]
741a5b2e: cmp dword ptr [eax], 0
741a5b31: je 0x741a5b3c
741a5b37: jmp 0x741a5b84
741a5b3c: mov dword ptr [ebp - 0x10], 0x741bf108
741a5b43: lea eax, [ebp - 0x18]
741a5b46: push eax
741a5b47: push 0x2000
741a5b4c: push 0x803
741a5b51: push 0
741a5b53: call dword ptr [0x741c46ec]   ; WINMM.dll!mciSendCommandA
741a5b59: mov dword ptr [ebp - 4], eax
741a5b5c: cmp dword ptr [ebp - 4], 0
741a5b60: je 0x741a5b77
741a5b66: mov eax, dword ptr [ebp - 4]
741a5b69: push eax
741a5b6a: mov ecx, dword ptr [ebp - 0x1c]
741a5b6d: call 0x741a5ec7
741a5b72: jmp 0x741a5b7f
741a5b77: mov eax, dword ptr [ebp - 0x14]
741a5b7a: mov ecx, dword ptr [ebp - 0x1c]
741a5b7d: mov dword ptr [ecx], eax
741a5b7f: jmp 0x741a5b84
741a5b84: pop edi
741a5b85: pop esi
741a5b86: pop ebx
741a5b87: leave 
741a5b88: ret 
741a5b89: push ebp
741a5b8a: mov ebp, esp
741a5b8c: sub esp, 8
741a5b8f: push ebx
741a5b90: push esi
741a5b91: push edi
741a5b92: mov dword ptr [ebp - 8], ecx
741a5b95: mov dword ptr [ebp - 4], 0
741a5b9c: cmp dword ptr [0x741bf294], 0
741a5ba3: je 0x741a5bbb
741a5ba9: cmp dword ptr [0x741c1474], 0
741a5bb0: je 0x741a5bbb
741a5bb6: jmp 0x741a5c9d
741a5bbb: mov ecx, 0x741c15c8
741a5bc0: call 0x741a49a0
741a5bc5: cmp eax, 1
741a5bc8: jne 0x741a5bd3
741a5bce: jmp 0x741a5c9d
741a5bd3: cmp dword ptr [ebp + 0xc], 0xffff
741a5bda: jne 0x741a5bed
741a5be0: mov ecx, dword ptr [ebp - 8]
741a5be3: call 0x741a5ca4
741a5be8: jmp 0x741a5c9d
741a5bed: mov eax, dword ptr [ebp - 8]
741a5bf0: cmp dword ptr [eax + 0x14], 0
741a5bf4: jne 0x741a5bff
741a5bfa: jmp 0x741a5c9d
741a5bff: mov ecx, dword ptr [0x741c15c0]
741a5c05: call 0x741a5f50
741a5c0a: cmp eax, 1
741a5c0d: jne 0x741a5c18
741a5c13: jmp 0x741a5c9d
741a5c18: mov ecx, dword ptr [0x741c15c0]
741a5c1e: call 0x741a5f30
741a5c23: cmp eax, 1
741a5c26: jne 0x741a5c31
741a5c2c: jmp 0x741a5c9d
741a5c31: cmp dword ptr [ebp + 0xc], 0
741a5c35: jne 0x741a5c40
741a5c3b: jmp 0x741a5c9d
741a5c40: mov ecx, dword ptr [ebp - 8]
741a5c43: call 0x741a5ca4
741a5c48: mov eax, dword ptr [ebp + 0xc]
741a5c4b: push eax
741a5c4c: mov eax, dword ptr [ebp + 8]
741a5c4f: push eax
741a5c50: mov ecx, dword ptr [ebp - 8]
741a5c53: call 0x741a5d48
741a5c58: mov dword ptr [ebp - 4], eax
741a5c5b: cmp dword ptr [ebp - 4], 0
741a5c5f: jne 0x741a5c87
741a5c65: mov eax, dword ptr [ebp + 0xc]
741a5c68: push eax
741a5c69: mov eax, dword ptr [ebp + 8]
741a5c6c: push eax
741a5c6d: mov ecx, dword ptr [ebp - 8]
741a5c70: call 0x741a5e30
741a5c75: mov dword ptr [ebp - 4], eax
741a5c78: cmp dword ptr [ebp - 4], 0
741a5c7c: jne 0x741a5c87
741a5c82: jmp 0x741a5c9d
741a5c87: mov eax, dword ptr [ebp + 0x10]
741a5c8a: or eax, 7
741a5c8d: push eax
741a5c8e: mov eax, dword ptr [ebp - 4]
741a5c91: push eax
741a5c92: call dword ptr [0x741c46e8]   ; WINMM.dll!sndPlaySoundA
741a5c98: jmp 0x741a5c9d
741a5c9d: pop edi
741a5c9e: pop esi
741a5c9f: pop ebx
741a5ca0: leave 
741a5ca1: ret 0xc
741a5ca4: push ebp
741a5ca5: mov ebp, esp
741a5ca7: sub esp, 4
741a5caa: push ebx
741a5cab: push esi
741a5cac: push edi
741a5cad: mov dword ptr [ebp - 4], ecx
741a5cb0: mov ecx, 0x741c15c8
741a5cb5: call 0x741a49a0
741a5cba: cmp eax, 1
741a5cbd: jne 0x741a5cc8
741a5cc3: jmp 0x741a5d43
741a5cc8: mov eax, dword ptr [ebp - 4]
741a5ccb: cmp dword ptr [eax + 0x14], 0
741a5ccf: jne 0x741a5cda
741a5cd5: jmp 0x741a5d43
741a5cda: mov eax, dword ptr [ebp - 4]
741a5cdd: cmp dword ptr [eax + 0xc], 0
741a5ce1: je 0x741a5d3e
741a5ce7: push 0
741a5ce9: push 0
741a5ceb: call dword ptr [0x741c46e8]   ; WINMM.dll!sndPlaySoundA
741a5cf1: mov eax, dword ptr [ebp - 4]
741a5cf4: cmp dword ptr [eax + 0x10], 0
741a5cf8: je 0x741a5d27
741a5cfe: mov eax, dword ptr [ebp - 4]
741a5d01: mov eax, dword ptr [eax + 0xc]
741a5d04: push eax
741a5d05: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a5d0b: mov eax, dword ptr [ebp - 4]
741a5d0e: mov eax, dword ptr [eax + 0xc]
741a5d11: push eax
741a5d12: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a5d18: mov eax, dword ptr [ebp - 4]
741a5d1b: mov dword ptr [eax + 0x10], 0
741a5d22: jmp 0x741a5d34
741a5d27: mov eax, dword ptr [ebp - 4]
741a5d2a: mov eax, dword ptr [eax + 0xc]
741a5d2d: push eax
741a5d2e: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a5d34: mov eax, dword ptr [ebp - 4]
741a5d37: mov dword ptr [eax + 0xc], 0
741a5d3e: jmp 0x741a5d43
741a5d43: pop edi
741a5d44: pop esi
741a5d45: pop ebx
741a5d46: leave 
741a5d47: ret 
741a5d48: push ebp
741a5d49: mov ebp, esp
741a5d4b: sub esp, 0x10
741a5d4e: push ebx
741a5d4f: push esi
741a5d50: push edi
741a5d51: mov dword ptr [ebp - 0x10], ecx
741a5d54: mov dword ptr [ebp - 8], 0
741a5d5b: mov dword ptr [ebp - 4], 0
741a5d62: push 0x106
741a5d67: mov eax, dword ptr [ebp + 0xc]
741a5d6a: and eax, 0xffff
741a5d6f: push eax
741a5d70: mov eax, dword ptr [ebp + 8]
741a5d73: push eax
741a5d74: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a5d7a: mov dword ptr [ebp - 4], eax
741a5d7d: cmp dword ptr [ebp - 4], 0
741a5d81: jne 0x741a5d8e
741a5d87: xor eax, eax
741a5d89: jmp 0x741a5e29
741a5d8e: mov eax, dword ptr [ebp - 4]
741a5d91: push eax
741a5d92: mov eax, dword ptr [ebp + 8]
741a5d95: push eax
741a5d96: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a5d9c: mov dword ptr [ebp - 8], eax
741a5d9f: cmp dword ptr [ebp - 8], 0
741a5da3: jne 0x741a5db0
741a5da9: xor eax, eax
741a5dab: jmp 0x741a5e29
741a5db0: mov eax, dword ptr [ebp - 4]
741a5db3: push eax
741a5db4: mov eax, dword ptr [ebp + 8]
741a5db7: push eax
741a5db8: mov eax, dword ptr [ebp - 8]
741a5dbb: push eax
741a5dbc: call 0x741a65c9
741a5dc1: add esp, 0xc
741a5dc4: mov ecx, dword ptr [ebp - 0x10]
741a5dc7: mov dword ptr [ecx + 0xc], eax
741a5dca: mov eax, dword ptr [ebp - 0x10]
741a5dcd: cmp dword ptr [eax + 0xc], 0
741a5dd1: jne 0x741a5de8
741a5dd7: mov eax, dword ptr [ebp - 8]
741a5dda: push eax
741a5ddb: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a5de1: xor eax, eax
741a5de3: jmp 0x741a5e29
741a5de8: mov eax, dword ptr [ebp - 8]
741a5deb: push eax
741a5dec: call dword ptr [0x741c44ac]   ; KERNEL32.dll!FreeResource
741a5df2: mov eax, dword ptr [ebp - 0x10]
741a5df5: mov eax, dword ptr [eax + 0xc]
741a5df8: push eax
741a5df9: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a5dff: mov dword ptr [ebp - 0xc], eax
741a5e02: cmp dword ptr [ebp - 0xc], 0
741a5e06: jne 0x741a5e13
741a5e0c: xor eax, eax
741a5e0e: jmp 0x741a5e29
741a5e13: mov eax, dword ptr [ebp - 0x10]
741a5e16: mov dword ptr [eax + 0x10], 1
741a5e1d: add dword ptr [ebp - 0xc], 4
741a5e21: mov eax, dword ptr [ebp - 0xc]
741a5e24: jmp 0x741a5e29
741a5e29: pop edi
741a5e2a: pop esi
741a5e2b: pop ebx
741a5e2c: leave 
741a5e2d: ret 8
741a5e30: push ebp
741a5e31: mov ebp, esp
741a5e33: sub esp, 0xc
741a5e36: push ebx
741a5e37: push esi
741a5e38: push edi
741a5e39: mov dword ptr [ebp - 0xc], ecx
741a5e3c: mov dword ptr [ebp - 4], 0
741a5e43: push 0x741bf114
741a5e48: mov eax, dword ptr [ebp + 0xc]
741a5e4b: and eax, 0xffff
741a5e50: push eax
741a5e51: mov eax, dword ptr [ebp + 8]
741a5e54: push eax
741a5e55: call dword ptr [0x741c44a0]   ; KERNEL32.dll!FindResourceA
741a5e5b: mov dword ptr [ebp - 4], eax
741a5e5e: cmp dword ptr [ebp - 4], 0
741a5e62: jne 0x741a5e6f
741a5e68: xor eax, eax
741a5e6a: jmp 0x741a5ec0
741a5e6f: mov eax, dword ptr [ebp - 4]
741a5e72: push eax
741a5e73: mov eax, dword ptr [ebp + 8]
741a5e76: push eax
741a5e77: call dword ptr [0x741c44a4]   ; KERNEL32.dll!LoadResource
741a5e7d: mov ecx, dword ptr [ebp - 0xc]
741a5e80: mov dword ptr [ecx + 0xc], eax
741a5e83: mov eax, dword ptr [ebp - 0xc]
741a5e86: cmp dword ptr [eax + 0xc], 0
741a5e8a: jne 0x741a5e97
741a5e90: xor eax, eax
741a5e92: jmp 0x741a5ec0
741a5e97: mov eax, dword ptr [ebp - 0xc]
741a5e9a: mov eax, dword ptr [eax + 0xc]
741a5e9d: push eax
741a5e9e: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a5ea4: mov dword ptr [ebp - 8], eax
741a5ea7: cmp dword ptr [ebp - 8], 0
741a5eab: jne 0x741a5eb8
741a5eb1: xor eax, eax
741a5eb3: jmp 0x741a5ec0
741a5eb8: mov eax, dword ptr [ebp - 8]
741a5ebb: jmp 0x741a5ec0
741a5ec0: pop edi
741a5ec1: pop esi
741a5ec2: pop ebx
741a5ec3: leave 
741a5ec4: ret 8
741a5ec7: push ebp
741a5ec8: mov ebp, esp
741a5eca: sub esp, 4
741a5ecd: push ebx
741a5ece: push esi
741a5ecf: push edi
741a5ed0: mov dword ptr [ebp - 4], ecx
741a5ed3: jmp 0x741a5ed8
741a5ed8: pop edi
741a5ed9: pop esi
741a5eda: pop ebx
741a5edb: leave 
741a5edc: ret 4
741a5edf: int3 
741a5ee0: push ebp
741a5ee1: mov ebp, esp
741a5ee3: sub esp, 8
741a5ee6: push ebx
741a5ee7: push esi
741a5ee8: push edi
741a5ee9: mov dword ptr [ebp - 8], ecx
741a5eec: mov eax, dword ptr [ebp - 8]
741a5eef: add eax, 0x104
741a5ef4: push eax
741a5ef5: mov eax, dword ptr [ebp + 8]
741a5ef8: push eax
741a5ef9: call 0x741b6300
741a5efe: add esp, 8
741a5f01: push 0x5c
741a5f03: mov eax, dword ptr [ebp + 8]
741a5f06: push eax
741a5f07: call 0x741b63f0
741a5f0c: add esp, 8
741a5f0f: mov dword ptr [ebp - 4], eax
741a5f12: mov eax, dword ptr [ebp - 4]
741a5f15: mov byte ptr [eax + 1], 0
741a5f19: jmp 0x741a5f1e
741a5f1e: pop edi
741a5f1f: pop esi
741a5f20: pop ebx
741a5f21: leave 
741a5f22: ret 4
741a5f25: int3 
741a5f26: int3 
741a5f27: int3 
741a5f28: int3 
741a5f29: int3 
741a5f2a: int3 
741a5f2b: int3 
741a5f2c: int3 
741a5f2d: int3 
741a5f2e: int3 
741a5f2f: int3 
741a5f30: push ebp
741a5f31: mov ebp, esp
741a5f33: sub esp, 4
741a5f36: push ebx
741a5f37: push esi
741a5f38: push edi
741a5f39: mov dword ptr [ebp - 4], ecx
741a5f3c: mov eax, dword ptr [ebp - 4]
741a5f3f: mov eax, dword ptr [eax + 0x248]
741a5f45: jmp 0x741a5f4a
741a5f4a: pop edi
741a5f4b: pop esi
741a5f4c: pop ebx
741a5f4d: leave 
741a5f4e: ret 
741a5f4f: int3 
741a5f50: push ebp
741a5f51: mov ebp, esp
741a5f53: sub esp, 4
741a5f56: push ebx
741a5f57: push esi
741a5f58: push edi
741a5f59: mov dword ptr [ebp - 4], ecx
741a5f5c: mov eax, dword ptr [ebp - 4]
741a5f5f: mov eax, dword ptr [eax + 0x244]
741a5f65: jmp 0x741a5f6a
741a5f6a: pop edi
741a5f6b: pop esi
741a5f6c: pop ebx
741a5f6d: leave 
741a5f6e: ret 
741a5f6f: int3 
741a5f70: push ebp
741a5f71: mov ebp, esp
741a5f73: sub esp, 4
741a5f76: push ebx
741a5f77: push esi
741a5f78: push edi
741a5f79: mov dword ptr [ebp - 4], ecx
741a5f7c: mov ecx, dword ptr [ebp - 4]
741a5f7f: call 0x741a59ec
741a5f84: mov ecx, dword ptr [ebp - 4]
741a5f87: call 0x741a5a72
741a5f8c: jmp 0x741a5f91
741a5f91: pop edi
741a5f92: pop esi
741a5f93: pop ebx
741a5f94: leave 
741a5f95: ret 
741a5f96: int3 
741a5f97: int3 
741a5f98: int3 
741a5f99: int3 
741a5f9a: int3 
741a5f9b: int3 
741a5f9c: int3 
741a5f9d: int3 
741a5f9e: int3 
741a5f9f: int3 
741a5fa0: push ebp
741a5fa1: mov ebp, esp
741a5fa3: sub esp, 0x84
741a5fa9: push ebx
741a5faa: push esi
741a5fab: push edi
741a5fac: mov dword ptr [ebp - 4], 0
741a5fb3: mov dword ptr [ebp - 0x50], 0
741a5fba: mov eax, dword ptr [ebp + 0xc]
741a5fbd: mov dword ptr [ebp - 0x84], eax
741a5fc3: jmp 0x741a61ad
741a5fc8: lea eax, [ebp - 0x4c]
741a5fcb: push eax
741a5fcc: mov eax, dword ptr [ebp + 8]
741a5fcf: push eax
741a5fd0: call dword ptr [0x741c460c]   ; USER32.dll!BeginPaint
741a5fd6: mov dword ptr [ebp - 0x7c], eax
741a5fd9: lea eax, [ebp - 0x78]
741a5fdc: push eax
741a5fdd: mov eax, dword ptr [ebp + 8]
741a5fe0: push eax
741a5fe1: call dword ptr [0x741c4698]   ; USER32.dll!GetClientRect
741a5fe7: lea eax, [ebp - 0x78]
741a5fea: push eax
741a5feb: call dword ptr [0x741c4400]   ; GDI32.dll!CreateRectRgnIndirect
741a5ff1: mov dword ptr [ebp - 0x80], eax
741a5ff4: mov eax, dword ptr [ebp - 0x80]
741a5ff7: push eax
741a5ff8: mov eax, dword ptr [ebp - 0x7c]
741a5ffb: push eax
741a5ffc: call dword ptr [0x741c43f4]   ; GDI32.dll!SelectClipRgn
741a6002: mov eax, dword ptr [ebp - 0x7c]
741a6005: push eax
741a6006: mov ecx, 0x741c15c8
741a600b: call 0x741aa154
741a6010: lea eax, [ebp - 0x4c]
741a6013: push eax
741a6014: mov eax, dword ptr [ebp + 8]
741a6017: push eax
741a6018: call dword ptr [0x741c45c0]   ; USER32.dll!EndPaint
741a601e: mov eax, dword ptr [ebp - 0x80]
741a6021: push eax
741a6022: call dword ptr [0x741c4434]   ; GDI32.dll!DeleteObject
741a6028: mov ecx, 0x741c15c8
741a602d: call 0x741a3a70
741a6032: mov dword ptr [ebp - 8], eax
741a6035: mov dword ptr [ebp - 0xc], 0
741a603c: jmp 0x741a6044
741a6041: inc dword ptr [ebp - 0xc]
741a6044: mov eax, dword ptr [ebp - 8]
741a6047: cmp dword ptr [ebp - 0xc], eax
741a604a: jge 0x741a606a
741a6050: mov eax, dword ptr [ebp - 0xc]
741a6053: push eax
741a6054: mov ecx, 0x741c15c8
741a6059: call 0x741a39d0
741a605e: mov ecx, eax
741a6060: call 0x741a6350
741a6065: jmp 0x741a6041
741a606a: jmp 0x741a620a
741a606f: mov eax, dword ptr [ebp + 8]
741a6072: push eax
741a6073: call dword ptr [0x741c469c]   ; USER32.dll!SetCapture
741a6079: jmp 0x741a620a
741a607e: call dword ptr [0x741c4694]   ; USER32.dll!GetCapture
741a6084: cmp eax, dword ptr [ebp + 8]
741a6087: je 0x741a6092
741a608d: jmp 0x741a620a
741a6092: call dword ptr [0x741c46a4]   ; USER32.dll!ReleaseCapture
741a6098: lea eax, [ebp - 0x68]
741a609b: push eax
741a609c: call dword ptr [0x741c45ec]   ; USER32.dll!GetCursorPos
741a60a2: lea eax, [ebp - 0x60]
741a60a5: push eax
741a60a6: mov eax, dword ptr [ebp + 8]
741a60a9: push eax
741a60aa: call dword ptr [0x741c45b8]   ; USER32.dll!GetWindowRect
741a60b0: mov eax, dword ptr [ebp - 0x68]
741a60b3: mov ecx, dword ptr [ebp - 0x64]
741a60b6: push ecx
741a60b7: push eax
741a60b8: lea eax, [ebp - 0x60]
741a60bb: push eax
741a60bc: call dword ptr [0x741c46a8]   ; USER32.dll!PtInRect
741a60c2: test eax, eax
741a60c4: je 0x741a612d
741a60ca: cmp dword ptr [0x741bf11c], 2
741a60d1: je 0x741a60e4
741a60d7: cmp dword ptr [0x741bf11c], 1
741a60de: jne 0x741a6102
741a60e4: mov eax, dword ptr [0x741bf11c]
741a60e9: push eax
741a60ea: push 2
741a60ec: push 0x400
741a60f1: mov eax, dword ptr [0x741bf248]
741a60f6: push eax
741a60f7: call dword ptr [0x741c46a0]   ; USER32.dll!PostMessageA
741a60fd: jmp 0x741a612d
741a6102: cmp dword ptr [0x741bf11c], 0
741a6109: jne 0x741a612d
741a610f: push 3
741a6111: mov ecx, 0x741c15c8
741a6116: call 0x741a6440
741a611b: test eax, eax
741a611d: je 0x741a612d
741a6123: mov ecx, 0x741c15c8
741a6128: call 0x741a63e0
741a612d: jmp 0x741a620a
741a6132: mov eax, dword ptr [ebp + 0x10]
741a6135: cmp dword ptr [0x741bf11c], eax
741a613b: jne 0x741a6150
741a6141: mov eax, dword ptr [ebp + 0x14]
741a6144: cmp dword ptr [0x741bf120], eax
741a614a: je 0x741a618a
741a6150: mov eax, dword ptr [ebp + 0x14]
741a6153: mov dword ptr [0x741bf120], eax
741a6158: mov eax, dword ptr [ebp + 0x10]
741a615b: mov dword ptr [0x741bf11c], eax
741a6160: mov eax, dword ptr [ebp + 0x14]
741a6163: push eax
741a6164: mov eax, dword ptr [ebp + 0x10]
741a6167: push eax
741a6168: mov ecx, 0x741c15c8
741a616d: call 0x741a9f1a
741a6172: push 1
741a6174: push 0
741a6176: mov eax, dword ptr [ebp + 8]
741a6179: push eax
741a617a: call dword ptr [0x741c45e0]   ; USER32.dll!InvalidateRect
741a6180: mov eax, dword ptr [ebp + 8]
741a6183: push eax
741a6184: call dword ptr [0x741c45f0]   ; USER32.dll!UpdateWindow
741a618a: jmp 0x741a620a
741a618f: mov eax, dword ptr [0x741bf11c]
741a6194: mov dword ptr [ebp - 0x50], eax
741a6197: jmp 0x741a620a
741a619c: mov dword ptr [ebp - 4], 1
741a61a3: jmp 0x741a620a
741a61a8: jmp 0x741a620a
741a61ad: cmp dword ptr [ebp - 0x84], 0x201
741a61b7: ja 0x741a61d5
741a61bd: je 0x741a606f
741a61c3: cmp dword ptr [ebp - 0x84], 0xf
741a61ca: je 0x741a5fc8
741a61d0: jmp 0x741a619c
741a61d5: cmp dword ptr [ebp - 0x84], 0x202
741a61df: je 0x741a607e
741a61e5: cmp dword ptr [ebp - 0x84], 0x400
741a61ef: je 0x741a6132
741a61f5: cmp dword ptr [ebp - 0x84], 0x401
741a61ff: je 0x741a618f
741a6205: jmp 0x741a619c
741a620a: cmp dword ptr [ebp - 4], 0
741a620e: je 0x741a622d
741a6214: mov eax, dword ptr [ebp + 0x14]
741a6217: push eax
741a6218: mov eax, dword ptr [ebp + 0x10]
741a621b: push eax
741a621c: mov eax, dword ptr [ebp + 0xc]
741a621f: push eax
741a6220: mov eax, dword ptr [ebp + 8]
741a6223: push eax
741a6224: call dword ptr [0x741c46b0]   ; USER32.dll!DefWindowProcA
741a622a: mov dword ptr [ebp - 0x50], eax
741a622d: mov eax, dword ptr [ebp - 0x50]
741a6230: jmp 0x741a6235
741a6235: pop edi
741a6236: pop esi
741a6237: pop ebx
741a6238: leave 
741a6239: ret 0x10
741a623c: push ebp
741a623d: mov ebp, esp
741a623f: sub esp, 0x44
741a6242: push ebx
741a6243: push esi
741a6244: push edi
741a6245: mov eax, 0x741bf124
741a624a: lea ecx, [ebp - 0x1c]
741a624d: mov edx, dword ptr [eax]
741a624f: mov dword ptr [ecx], edx
741a6251: mov eax, dword ptr [eax + 4]
741a6254: mov dword ptr [ecx + 4], eax
741a6257: lea eax, [ebp - 0x14]
741a625a: push eax
741a625b: push 0xcf
741a6260: mov eax, dword ptr [ebp + 8]
741a6263: push eax
741a6264: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a626a: push eax
741a626b: call dword ptr [0x741c45b8]   ; USER32.dll!GetWindowRect
741a6271: push 0xcf
741a6276: mov eax, dword ptr [ebp + 8]
741a6279: push eax
741a627a: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a6280: push eax
741a6281: call dword ptr [0x741c4684]   ; USER32.dll!DestroyWindow
741a6287: mov dword ptr [ebp - 0x44], 0x2000
741a628e: mov dword ptr [ebp - 0x40], 0x741a5fa0
741a6295: mov eax, dword ptr [0x741c1bac]
741a629a: mov dword ptr [ebp - 0x34], eax
741a629d: mov dword ptr [ebp - 0x3c], 0
741a62a4: mov dword ptr [ebp - 0x38], 0
741a62ab: mov dword ptr [ebp - 0x30], 0
741a62b2: push 0x65
741a62b4: mov eax, dword ptr [0x741c1bac]
741a62b9: push eax
741a62ba: call dword ptr [0x741c467c]   ; USER32.dll!LoadCursorA
741a62c0: mov dword ptr [ebp - 0x2c], eax
741a62c3: push 4
741a62c5: call dword ptr [0x741c4408]   ; GDI32.dll!GetStockObject
741a62cb: mov dword ptr [ebp - 0x28], eax
741a62ce: mov dword ptr [ebp - 0x24], 0
741a62d5: lea eax, [ebp - 0x1c]
741a62d8: mov dword ptr [ebp - 0x20], eax
741a62db: lea eax, [ebp - 0x44]
741a62de: push eax
741a62df: call dword ptr [0x741c468c]   ; USER32.dll!RegisterClassA
741a62e5: movzx eax, ax
741a62e8: test eax, eax
741a62ea: jne 0x741a62f7
741a62f0: xor eax, eax
741a62f2: jmp 0x741a633f
741a62f7: push 0
741a62f9: mov eax, dword ptr [0x741c1bac]
741a62fe: push eax
741a62ff: push 0xcf
741a6304: mov eax, dword ptr [ebp + 8]
741a6307: push eax
741a6308: push 0x78
741a630a: push 0xa0
741a630f: mov ebx, dword ptr [ebp - 0x10]
741a6312: push 4
741a6314: call dword ptr [0x741c4690]   ; USER32.dll!GetSystemMetrics
741a631a: sub ebx, eax
741a631c: push ebx
741a631d: mov eax, dword ptr [ebp - 0x14]
741a6320: push eax
741a6321: push 0x50000000
741a6326: push 0
741a6328: lea eax, [ebp - 0x1c]
741a632b: push eax
741a632c: push 0
741a632e: call dword ptr [0x741c4688]   ; USER32.dll!CreateWindowExA
741a6334: mov dword ptr [ebp - 4], eax
741a6337: mov eax, dword ptr [ebp - 4]
741a633a: jmp 0x741a633f
741a633f: pop edi
741a6340: pop esi
741a6341: pop ebx
741a6342: leave 
741a6343: ret 
741a6344: int3 
741a6345: int3 
741a6346: int3 
741a6347: int3 
741a6348: int3 
741a6349: int3 
741a634a: int3 
741a634b: int3 
741a634c: int3 
741a634d: int3 
741a634e: int3 
741a634f: int3 
741a6350: push ebp
741a6351: mov ebp, esp
741a6353: sub esp, 0x10
741a6356: push ebx
741a6357: push esi
741a6358: push edi
741a6359: mov dword ptr [ebp - 0x10], ecx
741a635c: lea eax, [ebp - 0xc]
741a635f: push eax
741a6360: mov ecx, dword ptr [ebp - 0x10]
741a6363: call 0x741a4710
741a6368: sub dword ptr [ebp - 0xc], 0x7d0
741a636f: sub dword ptr [ebp - 8], 0x7d0
741a6376: mov ecx, dword ptr [ebp - 0x10]
741a6379: call 0x741a47d0
741a637e: mov word ptr [ebp - 4], ax
741a6382: lea eax, [ebp - 0xc]
741a6385: push eax
741a6386: mov eax, dword ptr [ebp - 4]
741a6389: push eax
741a638a: mov ecx, dword ptr [ebp - 0x10]
741a638d: call 0x741a2bca
741a6392: push 1
741a6394: mov eax, dword ptr [ebp - 0x10]
741a6397: add eax, 0x16
741a639a: push eax
741a639b: mov eax, dword ptr [ebp - 0x10]
741a639e: mov eax, dword ptr [eax + 0x36]
741a63a1: push eax
741a63a2: call dword ptr [0x741c45e0]   ; USER32.dll!InvalidateRect
741a63a8: mov eax, dword ptr [ebp - 0x10]
741a63ab: mov eax, dword ptr [eax + 0x36]
741a63ae: push eax
741a63af: call dword ptr [0x741c45f0]   ; USER32.dll!UpdateWindow
741a63b5: add dword ptr [ebp - 0xc], 0x7d0
741a63bc: add dword ptr [ebp - 8], 0x7d0
741a63c3: lea eax, [ebp - 0xc]
741a63c6: push eax
741a63c7: mov eax, dword ptr [ebp - 4]
741a63ca: push eax
741a63cb: mov ecx, dword ptr [ebp - 0x10]
741a63ce: call 0x741a2bca
741a63d3: jmp 0x741a63d8
741a63d8: pop edi
741a63d9: pop esi
741a63da: pop ebx
741a63db: leave 
741a63dc: ret 
741a63dd: int3 
741a63de: int3 
741a63df: int3 
741a63e0: push ebp
741a63e1: mov ebp, esp
741a63e3: sub esp, 0xc
741a63e6: push ebx
741a63e7: push esi
741a63e8: push edi
741a63e9: mov dword ptr [ebp - 0xc], ecx
741a63ec: mov ecx, dword ptr [ebp - 0xc]
741a63ef: call 0x741a49c0
741a63f4: mov dword ptr [ebp - 8], eax
741a63f7: cmp dword ptr [ebp - 8], 0
741a63fb: jne 0x741a640f
741a6401: call dword ptr [0x741c45e8]   ; USER32.dll!GetDesktopWindow
741a6407: mov dword ptr [ebp - 4], eax
741a640a: jmp 0x741a641a
741a640f: mov ecx, dword ptr [ebp - 0xc]
741a6412: call 0x741a49e0
741a6417: mov dword ptr [ebp - 4], eax
741a641a: mov eax, dword ptr [ebp - 8]
741a641d: push eax
741a641e: mov eax, dword ptr [ebp - 4]
741a6421: push eax
741a6422: mov ecx, dword ptr [ebp - 0xc]
741a6425: call 0x741a98ee
741a642a: jmp 0x741a642f
741a642f: pop edi
741a6430: pop esi
741a6431: pop ebx
741a6432: leave 
741a6433: ret 
741a6434: int3 
741a6435: int3 
741a6436: int3 
741a6437: int3 
741a6438: int3 
741a6439: int3 
741a643a: int3 
741a643b: int3 
741a643c: int3 
741a643d: int3 
741a643e: int3 
741a643f: int3 
741a6440: push ebp
741a6441: mov ebp, esp
741a6443: sub esp, 4
741a6446: push ebx
741a6447: push esi
741a6448: push edi
741a6449: mov dword ptr [ebp - 4], ecx
741a644c: cmp dword ptr [ebp + 8], 3
741a6450: jne 0x741a6462
741a6456: mov eax, dword ptr [ebp - 4]
741a6459: mov eax, dword ptr [eax + 0x19b]
741a645f: mov dword ptr [ebp + 8], eax
741a6462: push 0x741bf0f8
741a6467: mov eax, dword ptr [ebp + 8]
741a646a: mov ecx, eax
741a646c: shl eax, 5
741a646f: add eax, ecx
741a6471: lea eax, [ecx + eax*2]
741a6474: shl eax, 2
741a6477: add eax, dword ptr [ebp - 4]
741a647a: add eax, 0x1a3
741a647f: push eax
741a6480: call 0x741bc930
741a6485: add esp, 8
741a6488: test eax, eax
741a648a: jne 0x741a649f
741a6490: mov eax, 1
741a6495: jmp 0x741a64a6
741a649a: jmp 0x741a64a6
741a649f: xor eax, eax
741a64a1: jmp 0x741a64a6
741a64a6: pop edi
741a64a7: pop esi
741a64a8: pop ebx
741a64a9: leave 
741a64aa: ret 4
741a64ad: int3 
741a64ae: int3 
741a64af: int3 
741a64b0: push ebp
741a64b1: mov ebp, esp
741a64b3: push ebx
741a64b4: push esi
741a64b5: push edi
741a64b6: cmp dword ptr [0x741c1488], 0
741a64bd: jne 0x741a64ca
741a64c3: xor eax, eax
741a64c5: jmp 0x741a6521
741a64ca: mov eax, dword ptr [ebp + 0xc]
741a64cd: mov ecx, dword ptr [0x741c1488]
741a64d3: cmp dword ptr [eax], ecx
741a64d5: jbe 0x741a64e5
741a64db: mov eax, dword ptr [0x741c1488]
741a64e0: mov ecx, dword ptr [ebp + 0xc]
741a64e3: mov dword ptr [ecx], eax
741a64e5: mov eax, dword ptr [ebp + 0xc]
741a64e8: mov eax, dword ptr [eax]
741a64ea: push eax
741a64eb: mov eax, dword ptr [0x741c1484]
741a64f0: push eax
741a64f1: mov eax, dword ptr [ebp + 8]
741a64f4: push eax
741a64f5: call 0x741a6fc2
741a64fa: add esp, 0xc
741a64fd: mov eax, dword ptr [ebp + 0xc]
741a6500: mov eax, dword ptr [eax]
741a6502: add dword ptr [0x741c1484], eax
741a6508: xor eax, eax
741a650a: mov ecx, dword ptr [ebp + 0xc]
741a650d: sub eax, dword ptr [ecx]
741a650f: neg eax
741a6511: sub dword ptr [0x741c1488], eax
741a6517: mov eax, dword ptr [ebp + 0xc]
741a651a: mov eax, dword ptr [eax]
741a651c: jmp 0x741a6521
741a6521: pop edi
741a6522: pop esi
741a6523: pop ebx
741a6524: leave 
741a6525: ret 
741a6526: push ebp
741a6527: mov ebp, esp
741a6529: push ebx
741a652a: push esi
741a652b: push edi
741a652c: mov eax, dword ptr [ebp + 0xc]
741a652f: mov eax, dword ptr [eax]
741a6531: add eax, dword ptr [0x741c148c]
741a6537: cmp eax, dword ptr [0x741c1480]
741a653d: jbe 0x741a6591
741a6543: push 0
741a6545: mov eax, dword ptr [ebp + 0xc]
741a6548: mov eax, dword ptr [eax]
741a654a: add eax, eax
741a654c: add eax, dword ptr [0x741c1480]
741a6552: push eax
741a6553: mov eax, dword ptr [0x741c147c]
741a6558: push eax
741a6559: call dword ptr [0x741c4484]   ; KERNEL32.dll!GlobalReAlloc
741a655f: mov dword ptr [0x741c147c], eax
741a6564: mov eax, dword ptr [0x741c147c]
741a6569: push eax
741a656a: call dword ptr [0x741c447c]   ; KERNEL32.dll!GlobalSize
741a6570: mov dword ptr [0x741c1480], eax
741a6575: mov eax, dword ptr [0x741c147c]
741a657a: push eax
741a657b: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a6581: mov dword ptr [0x741c1478], eax
741a6586: mov eax, dword ptr [0x741c148c]
741a658b: add dword ptr [0x741c1478], eax
741a6591: mov eax, dword ptr [ebp + 0xc]
741a6594: mov eax, dword ptr [eax]
741a6596: push eax
741a6597: mov eax, dword ptr [ebp + 8]
741a659a: push eax
741a659b: mov eax, dword ptr [0x741c1478]
741a65a0: push eax
741a65a1: call 0x741a6fc2
741a65a6: add esp, 0xc
741a65a9: mov eax, dword ptr [ebp + 0xc]
741a65ac: mov eax, dword ptr [eax]
741a65ae: add dword ptr [0x741c1478], eax
741a65b4: mov eax, dword ptr [ebp + 0xc]
741a65b7: mov eax, dword ptr [eax]
741a65b9: add dword ptr [0x741c148c], eax
741a65bf: jmp 0x741a65c4
741a65c4: pop edi
741a65c5: pop esi
741a65c6: pop ebx
741a65c7: leave 
741a65c8: ret 
741a65c9: push ebp
741a65ca: mov ebp, esp
741a65cc: sub esp, 0x10
741a65cf: push ebx
741a65d0: push esi
741a65d1: push edi
741a65d2: mov dword ptr [ebp - 4], 0
741a65d9: mov dword ptr [ebp - 0xc], 0
741a65e0: mov dword ptr [ebp - 8], 0
741a65e7: cmp dword ptr [ebp + 8], 0
741a65eb: jne 0x741a65f8
741a65f1: xor eax, eax
741a65f3: jmp 0x741a6761
741a65f8: mov eax, dword ptr [ebp + 0x10]
741a65fb: push eax
741a65fc: mov eax, dword ptr [ebp + 0xc]
741a65ff: push eax
741a6600: call dword ptr [0x741c4490]   ; KERNEL32.dll!SizeofResource
741a6606: mov dword ptr [0x741c1488], eax
741a660b: cmp dword ptr [0x741c1488], 0
741a6612: jne 0x741a661f
741a6618: xor eax, eax
741a661a: jmp 0x741a6761
741a661f: mov eax, dword ptr [ebp + 8]
741a6622: push eax
741a6623: call dword ptr [0x741c44a8]   ; KERNEL32.dll!LockResource
741a6629: mov dword ptr [0x741c1484], eax
741a662e: cmp dword ptr [0x741c1484], 0
741a6635: jne 0x741a6642
741a663b: xor eax, eax
741a663d: jmp 0x741a6761
741a6642: mov eax, dword ptr [0x741c1484]
741a6647: mov eax, dword ptr [eax]
741a6649: add eax, 4
741a664c: mov dword ptr [ebp - 4], eax
741a664f: add dword ptr [0x741c1484], 4
741a6656: mov eax, dword ptr [ebp - 4]
741a6659: push eax
741a665a: push 0x40
741a665c: call dword ptr [0x741c4494]   ; KERNEL32.dll!GlobalAlloc
741a6662: mov dword ptr [0x741c147c], eax
741a6667: cmp dword ptr [0x741c147c], 0
741a666e: jne 0x741a667b
741a6674: xor eax, eax
741a6676: jmp 0x741a6761
741a667b: mov eax, dword ptr [0x741c147c]
741a6680: push eax
741a6681: call dword ptr [0x741c447c]   ; KERNEL32.dll!GlobalSize
741a6687: mov dword ptr [0x741c1480], eax
741a668c: mov eax, dword ptr [0x741c147c]
741a6691: push eax
741a6692: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a6698: mov dword ptr [0x741c1478], eax
741a669d: mov eax, dword ptr [ebp - 4]
741a66a0: mov ecx, dword ptr [0x741c1478]
741a66a6: mov dword ptr [ecx], eax
741a66a8: add dword ptr [0x741c1478], 4
741a66af: mov dword ptr [0x741c148c], 4
741a66b9: push 0x3934
741a66be: push 2
741a66c0: call dword ptr [0x741c4494]   ; KERNEL32.dll!GlobalAlloc
741a66c6: mov dword ptr [ebp - 0xc], eax
741a66c9: cmp dword ptr [ebp - 0xc], 0
741a66cd: jne 0x741a66f2
741a66d3: mov eax, dword ptr [0x741c147c]
741a66d8: push eax
741a66d9: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a66df: mov eax, dword ptr [0x741c147c]
741a66e4: push eax
741a66e5: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a66eb: xor eax, eax
741a66ed: jmp 0x741a6761
741a66f2: mov eax, dword ptr [ebp - 0xc]
741a66f5: push eax
741a66f6: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a66fc: mov dword ptr [ebp - 8], eax
741a66ff: push 0
741a6701: mov eax, dword ptr [ebp - 8]
741a6704: push eax
741a6705: push 0x741a6526
741a670a: push 0x741a64b0
741a670f: call 0x741b5690
741a6714: add esp, 0x10
741a6717: mov dword ptr [ebp - 0x10], eax
741a671a: mov eax, dword ptr [ebp - 0xc]
741a671d: push eax
741a671e: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a6724: mov eax, dword ptr [ebp - 0xc]
741a6727: push eax
741a6728: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a672e: mov eax, dword ptr [0x741c147c]
741a6733: push eax
741a6734: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a673a: cmp dword ptr [ebp - 0x10], 0
741a673e: je 0x741a6757
741a6744: mov eax, dword ptr [0x741c147c]
741a6749: push eax
741a674a: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a6750: xor eax, eax
741a6752: jmp 0x741a6761
741a6757: mov eax, dword ptr [0x741c147c]
741a675c: jmp 0x741a6761
741a6761: pop edi
741a6762: pop esi
741a6763: pop ebx
741a6764: leave 
741a6765: ret 
741a6766: push ebp
741a6767: mov ebp, esp
741a6769: push ebx
741a676a: push esi
741a676b: push edi
741a676c: cmp dword ptr [ebp + 0xc], 0
741a6770: jne 0x741a6781
741a6776: mov eax, dword ptr [ebp + 8]
741a6779: mov byte ptr [eax], 0
741a677c: jmp 0x741a6795
741a6781: mov eax, dword ptr [ebp + 0x10]
741a6784: push eax
741a6785: mov eax, dword ptr [ebp + 0xc]
741a6788: push eax
741a6789: mov eax, dword ptr [ebp + 8]
741a678c: push eax
741a678d: call 0x741b6420
741a6792: add esp, 0xc
741a6795: mov eax, dword ptr [ebp + 0x10]
741a6798: mov ecx, dword ptr [ebp + 8]
741a679b: mov byte ptr [eax + ecx - 1], 0
741a67a0: mov eax, dword ptr [ebp + 8]
741a67a3: push eax
741a67a4: call 0x741b61a0
741a67a9: add esp, 4
741a67ac: jmp 0x741a67b1
741a67b1: pop edi
741a67b2: pop esi
741a67b3: pop ebx
741a67b4: leave 
741a67b5: ret 
741a67b6: push ebp
741a67b7: mov ebp, esp
741a67b9: push ebx
741a67ba: push esi
741a67bb: push edi
741a67bc: mov eax, dword ptr [ebp + 0xc]
741a67bf: mov byte ptr [eax], 0
741a67c2: mov eax, dword ptr [ebp + 0x10]
741a67c5: push eax
741a67c6: mov eax, dword ptr [ebp + 0xc]
741a67c9: push eax
741a67ca: mov eax, dword ptr [ebp + 8]
741a67cd: push eax
741a67ce: mov eax, dword ptr [0x741c1bac]
741a67d3: push eax
741a67d4: call dword ptr [0x741c45f8]   ; USER32.dll!LoadStringA
741a67da: mov eax, dword ptr [ebp + 0xc]
741a67dd: jmp 0x741a67e2
741a67e2: pop edi
741a67e3: pop esi
741a67e4: pop ebx
741a67e5: leave 
741a67e6: ret 
741a67e7: push ebp
741a67e8: mov ebp, esp
741a67ea: sub esp, 0x18
741a67ed: push ebx
741a67ee: push esi
741a67ef: push edi
741a67f0: mov dword ptr [ebp - 0xc], 0
741a67f7: mov eax, dword ptr [ebp + 8]
741a67fa: push eax
741a67fb: call dword ptr [0x741c4598]   ; USER32.dll!GetDC
741a6801: mov dword ptr [ebp - 0x10], eax
741a6804: push 0x26
741a6806: mov eax, dword ptr [ebp - 0x10]
741a6809: push eax
741a680a: call dword ptr [0x741c440c]   ; GDI32.dll!GetDeviceCaps
741a6810: mov dword ptr [ebp - 4], eax
741a6813: test byte ptr [ebp - 3], 1
741a6817: je 0x741a6831
741a681d: push 0x68
741a681f: mov eax, dword ptr [ebp - 0x10]
741a6822: push eax
741a6823: call dword ptr [0x741c440c]   ; GDI32.dll!GetDeviceCaps
741a6829: mov dword ptr [ebp - 0x18], eax
741a682c: jmp 0x741a6873
741a6831: push 0x18
741a6833: mov eax, dword ptr [ebp - 0x10]
741a6836: push eax
741a6837: call dword ptr [0x741c440c]   ; GDI32.dll!GetDeviceCaps
741a683d: mov dword ptr [ebp - 0x18], eax
741a6840: push 0xe
741a6842: mov eax, dword ptr [ebp - 0x10]
741a6845: push eax
741a6846: call dword ptr [0x741c440c]   ; GDI32.dll!GetDeviceCaps
741a684c: mov dword ptr [ebp - 0x14], eax
741a684f: push 0xc
741a6851: mov eax, dword ptr [ebp - 0x10]
741a6854: push eax
741a6855: call dword ptr [0x741c440c]   ; GDI32.dll!GetDeviceCaps
741a685b: imul eax, dword ptr [ebp - 0x14]
741a685f: mov dword ptr [ebp - 8], eax
741a6862: cmp dword ptr [ebp - 8], 8
741a6866: jle 0x741a6873
741a686c: mov dword ptr [ebp - 0x18], 0x1000
741a6873: cmp dword ptr [ebp - 0x18], 0x10
741a6877: jg 0x741a6884
741a687d: mov dword ptr [ebp - 0xc], 1
741a6884: mov eax, dword ptr [ebp - 0x10]
741a6887: push eax
741a6888: mov eax, dword ptr [ebp + 8]
741a688b: push eax
741a688c: call dword ptr [0x741c4594]   ; USER32.dll!ReleaseDC
741a6892: mov eax, dword ptr [ebp - 0xc]
741a6895: jmp 0x741a689a
741a689a: pop edi
741a689b: pop esi
741a689c: pop ebx
741a689d: leave 
741a689e: ret 
741a689f: push ebp
741a68a0: mov ebp, esp
741a68a2: sub esp, 8
741a68a5: push ebx
741a68a6: push esi
741a68a7: push edi
741a68a8: mov dword ptr [ebp - 8], 1
741a68af: mov dword ptr [ebp - 4], 1
741a68b6: cmp dword ptr [ebp - 4], 0
741a68ba: je 0x741a68d2
741a68c0: push 0
741a68c2: mov eax, dword ptr [ebp + 0xc]
741a68c5: push eax
741a68c6: push 0x30
741a68c8: mov eax, dword ptr [ebp + 8]
741a68cb: push eax
741a68cc: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a68d2: mov eax, dword ptr [ebp - 8]
741a68d5: jmp 0x741a68da
741a68da: pop edi
741a68db: pop esi
741a68dc: pop ebx
741a68dd: leave 
741a68de: ret 8
741a68e1: push ebp
741a68e2: mov ebp, esp
741a68e4: push ebx
741a68e5: push esi
741a68e6: push edi
741a68e7: push 0
741a68e9: push 0
741a68eb: push 0xf1
741a68f0: mov eax, dword ptr [ebp + 8]
741a68f3: push eax
741a68f4: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a68fa: jmp 0x741a68ff
741a68ff: pop edi
741a6900: pop esi
741a6901: pop ebx
741a6902: leave 
741a6903: ret 
741a6904: push ebp
741a6905: mov ebp, esp
741a6907: sub esp, 8
741a690a: push ebx
741a690b: push esi
741a690c: push edi
741a690d: push 0x8000
741a6912: call dword ptr [0x741c4480]   ; KERNEL32.dll!SetErrorMode
741a6918: mov dword ptr [ebp - 8], eax
741a691b: mov eax, dword ptr [ebp + 8]
741a691e: push eax
741a691f: call dword ptr [0x741c4478]   ; KERNEL32.dll!LoadLibraryA
741a6925: mov dword ptr [ebp - 4], eax
741a6928: mov eax, dword ptr [ebp - 8]
741a692b: push eax
741a692c: call dword ptr [0x741c4480]   ; KERNEL32.dll!SetErrorMode
741a6932: cmp dword ptr [ebp - 4], 0x20
741a6936: jae 0x741a6943
741a693c: mov dword ptr [ebp - 4], 0
741a6943: mov eax, dword ptr [ebp - 4]
741a6946: jmp 0x741a694b
741a694b: pop edi
741a694c: pop esi
741a694d: pop ebx
741a694e: leave 
741a694f: ret 
741a6950: push ebp
741a6951: mov ebp, esp
741a6953: sub esp, 0x10
741a6956: push ebx
741a6957: push esi
741a6958: push edi
741a6959: cmp dword ptr [ebp + 8], 0
741a695d: jne 0x741a696a
741a6963: xor eax, eax
741a6965: jmp 0x741a69e1
741a696a: mov eax, dword ptr [ebp + 8]
741a696d: push eax
741a696e: call dword ptr [0x741c447c]   ; KERNEL32.dll!GlobalSize
741a6974: mov dword ptr [ebp - 0xc], eax
741a6977: mov eax, dword ptr [ebp - 0xc]
741a697a: push eax
741a697b: push 2
741a697d: call dword ptr [0x741c4494]   ; KERNEL32.dll!GlobalAlloc
741a6983: mov dword ptr [ebp - 8], eax
741a6986: cmp dword ptr [ebp - 8], 0
741a698a: jne 0x741a6997
741a6990: xor eax, eax
741a6992: jmp 0x741a69e1
741a6997: mov eax, dword ptr [ebp + 8]
741a699a: push eax
741a699b: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a69a1: mov dword ptr [ebp - 4], eax
741a69a4: mov eax, dword ptr [ebp - 8]
741a69a7: push eax
741a69a8: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a69ae: mov dword ptr [ebp - 0x10], eax
741a69b1: mov eax, dword ptr [ebp - 0xc]
741a69b4: push eax
741a69b5: mov eax, dword ptr [ebp - 4]
741a69b8: push eax
741a69b9: mov eax, dword ptr [ebp - 0x10]
741a69bc: push eax
741a69bd: call 0x741a6fc2
741a69c2: add esp, 0xc
741a69c5: mov eax, dword ptr [ebp + 8]
741a69c8: push eax
741a69c9: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a69cf: mov eax, dword ptr [ebp - 8]
741a69d2: push eax
741a69d3: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a69d9: mov eax, dword ptr [ebp - 8]
741a69dc: jmp 0x741a69e1
741a69e1: pop edi
741a69e2: pop esi
741a69e3: pop ebx
741a69e4: leave 
741a69e5: ret 
741a69e6: push ebp
741a69e7: mov ebp, esp
741a69e9: sub esp, 4
741a69ec: push ebx
741a69ed: push esi
741a69ee: push edi
741a69ef: mov eax, dword ptr [ebp + 8]
741a69f2: cmp dword ptr [eax + 0x20], 0
741a69f6: je 0x741a6a07
741a69fc: mov eax, dword ptr [ebp + 8]
741a69ff: mov eax, dword ptr [eax + 0x20]
741a6a02: jmp 0x741a6a65
741a6a07: mov eax, dword ptr [ebp + 8]
741a6a0a: xor ecx, ecx
741a6a0c: mov cx, word ptr [eax + 0xe]
741a6a10: mov dword ptr [ebp - 4], ecx
741a6a13: jmp 0x741a6a42
741a6a18: mov eax, 2
741a6a1d: jmp 0x741a6a65
741a6a22: mov eax, 0x10
741a6a27: jmp 0x741a6a65
741a6a2c: mov eax, 0x100
741a6a31: jmp 0x741a6a65
741a6a36: xor eax, eax
741a6a38: jmp 0x741a6a65
741a6a3d: jmp 0x741a6a65
741a6a42: cmp dword ptr [ebp - 4], 1
741a6a46: je 0x741a6a18
741a6a4c: cmp dword ptr [ebp - 4], 4
741a6a50: je 0x741a6a22
741a6a56: cmp dword ptr [ebp - 4], 8
741a6a5a: je 0x741a6a2c
741a6a60: jmp 0x741a6a36
741a6a65: pop edi
741a6a66: pop esi
741a6a67: pop ebx
741a6a68: leave 
741a6a69: ret 
741a6a6a: push ebp
741a6a6b: mov ebp, esp
741a6a6d: sub esp, 0x14
741a6a70: push ebx
741a6a71: push esi
741a6a72: push edi
741a6a73: mov dword ptr [ebp - 8], 0
741a6a7a: mov eax, dword ptr [ebp + 8]
741a6a7d: push eax
741a6a7e: call 0x741a69e6
741a6a83: add esp, 4
741a6a86: mov dword ptr [ebp - 0x10], eax
741a6a89: cmp dword ptr [ebp - 0x10], 0
741a6a8d: je 0x741a6b60
741a6a93: mov eax, dword ptr [ebp - 0x10]
741a6a96: shl eax, 2
741a6a99: add eax, 8
741a6a9c: push eax
741a6a9d: push 0x42
741a6a9f: call dword ptr [0x741c4494]   ; KERNEL32.dll!GlobalAlloc
741a6aa5: mov dword ptr [ebp - 0x14], eax
741a6aa8: cmp dword ptr [ebp - 0x14], 0
741a6aac: jne 0x741a6ab9
741a6ab2: xor eax, eax
741a6ab4: jmp 0x741a6b68
741a6ab9: mov eax, dword ptr [ebp - 0x14]
741a6abc: push eax
741a6abd: call dword ptr [0x741c449c]   ; KERNEL32.dll!GlobalLock
741a6ac3: mov dword ptr [ebp - 4], eax
741a6ac6: mov eax, dword ptr [ebp - 4]
741a6ac9: mov word ptr [eax], 0x300
741a6ace: mov eax, dword ptr [ebp - 0x10]
741a6ad1: mov ecx, dword ptr [ebp - 4]
741a6ad4: mov word ptr [ecx + 2], ax
741a6ad8: mov dword ptr [ebp - 0xc], 0
741a6adf: jmp 0x741a6ae7
741a6ae4: inc dword ptr [ebp - 0xc]
741a6ae7: mov eax, dword ptr [ebp - 0x10]
741a6aea: cmp dword ptr [ebp - 0xc], eax
741a6aed: jge 0x741a6b3f
741a6af3: mov eax, dword ptr [ebp - 0xc]
741a6af6: mov ecx, dword ptr [ebp + 8]
741a6af9: mov al, byte ptr [ecx + eax*4 + 0x2a]
741a6afd: mov ecx, dword ptr [ebp - 0xc]
741a6b00: mov edx, dword ptr [ebp - 4]
741a6b03: mov byte ptr [edx + ecx*4 + 4], al
741a6b07: mov eax, dword ptr [ebp - 0xc]
741a6b0a: mov ecx, dword ptr [ebp + 8]
741a6b0d: mov al, byte ptr [ecx + eax*4 + 0x29]
741a6b11: mov ecx, dword ptr [ebp - 0xc]
741a6b14: mov edx, dword ptr [ebp - 4]
741a6b17: mov byte ptr [edx + ecx*4 + 5], al
741a6b1b: mov eax, dword ptr [ebp - 0xc]
741a6b1e: mov ecx, dword ptr [ebp + 8]
741a6b21: mov al, byte ptr [ecx + eax*4 + 0x28]
741a6b25: mov ecx, dword ptr [ebp - 0xc]
741a6b28: mov edx, dword ptr [ebp - 4]
741a6b2b: mov byte ptr [edx + ecx*4 + 6], al
741a6b2f: mov eax, dword ptr [ebp - 0xc]
741a6b32: mov ecx, dword ptr [ebp - 4]
741a6b35: mov byte ptr [ecx + eax*4 + 7], 0
741a6b3a: jmp 0x741a6ae4
741a6b3f: mov eax, dword ptr [ebp - 4]
741a6b42: push eax
741a6b43: call dword ptr [0x741c4410]   ; GDI32.dll!CreatePalette
741a6b49: mov dword ptr [ebp - 8], eax
741a6b4c: mov eax, dword ptr [ebp - 0x14]
741a6b4f: push eax
741a6b50: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a6b56: mov eax, dword ptr [ebp - 0x14]
741a6b59: push eax
741a6b5a: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a6b60: mov eax, dword ptr [ebp - 8]
741a6b63: jmp 0x741a6b68
741a6b68: pop edi
741a6b69: pop esi
741a6b6a: pop ebx
741a6b6b: leave 
741a6b6c: ret 
741a6b6d: push ebp
741a6b6e: mov ebp, esp
741a6b70: push ebx
741a6b71: push esi
741a6b72: push edi
741a6b73: cmp dword ptr [ebp + 8], 0
741a6b77: je 0x741a6b91
741a6b7d: mov eax, dword ptr [ebp + 8]
741a6b80: push eax
741a6b81: call dword ptr [0x741c4498]   ; KERNEL32.dll!GlobalUnlock
741a6b87: mov eax, dword ptr [ebp + 8]
741a6b8a: push eax
741a6b8b: call dword ptr [0x741c4488]   ; KERNEL32.dll!GlobalFree
741a6b91: jmp 0x741a6b96
741a6b96: pop edi
741a6b97: pop esi
741a6b98: pop ebx
741a6b99: leave 
741a6b9a: ret 
741a6b9b: push ebp
741a6b9c: mov ebp, esp
741a6b9e: sub esp, 0x10
741a6ba1: push ebx
741a6ba2: push esi
741a6ba3: push edi
741a6ba4: lea eax, [ebp - 0x10]
741a6ba7: push eax
741a6ba8: mov eax, dword ptr [ebp + 8]
741a6bab: push eax
741a6bac: call dword ptr [0x741c4414]   ; GDI32.dll!GetClipBox
741a6bb2: push 4
741a6bb4: call dword ptr [0x741c4408]   ; GDI32.dll!GetStockObject
741a6bba: push eax
741a6bbb: lea eax, [ebp - 0x10]
741a6bbe: push eax
741a6bbf: mov eax, dword ptr [ebp + 8]
741a6bc2: push eax
741a6bc3: call dword ptr [0x741c4680]   ; USER32.dll!FillRect
741a6bc9: jmp 0x741a6bce
741a6bce: pop edi
741a6bcf: pop esi
741a6bd0: pop ebx
741a6bd1: leave 
741a6bd2: ret 
741a6bd3: push ebp
741a6bd4: mov ebp, esp
741a6bd6: sub esp, 8
741a6bd9: push ebx
741a6bda: push esi
741a6bdb: push edi
741a6bdc: mov eax, dword ptr [ebp + 8]
741a6bdf: push eax
741a6be0: call 0x741a69e6
741a6be5: add esp, 4
741a6be8: mov dword ptr [ebp - 8], eax
741a6beb: mov eax, dword ptr [ebp + 8]
741a6bee: xor ecx, ecx
741a6bf0: mov cx, word ptr [eax]
741a6bf3: mov eax, dword ptr [ebp - 8]
741a6bf6: lea eax, [ecx + eax*4]
741a6bf9: add eax, dword ptr [ebp + 8]
741a6bfc: mov dword ptr [ebp - 4], eax
741a6bff: mov eax, dword ptr [ebp - 4]
741a6c02: jmp 0x741a6c07
741a6c07: pop edi
741a6c08: pop esi
741a6c09: pop ebx
741a6c0a: leave 
741a6c0b: ret 
741a6c0c: push ebp
741a6c0d: mov ebp, esp
741a6c0f: sub esp, 0x28
741a6c12: push ebx
741a6c13: push esi
741a6c14: push edi
741a6c15: push 0
741a6c17: push 0
741a6c19: push 0x18b
741a6c1e: mov eax, dword ptr [ebp + 0xc]
741a6c21: push eax
741a6c22: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6c28: mov dword ptr [ebp - 0x20], eax
741a6c2b: mov dword ptr [ebp - 0x1c], 0
741a6c32: jmp 0x741a6c3a
741a6c37: inc dword ptr [ebp - 0x1c]
741a6c3a: mov eax, dword ptr [ebp - 0x20]
741a6c3d: cmp dword ptr [ebp - 0x1c], eax
741a6c40: jge 0x741a6cd1
741a6c46: lea eax, [ebp - 0x18]
741a6c49: push eax
741a6c4a: mov eax, dword ptr [ebp - 0x1c]
741a6c4d: push eax
741a6c4e: push 0x189
741a6c53: mov eax, dword ptr [ebp + 0xc]
741a6c56: push eax
741a6c57: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6c5d: lea eax, [ebp - 0x18]
741a6c60: push eax
741a6c61: push -1
741a6c63: push 0x18f
741a6c68: mov eax, dword ptr [ebp + 8]
741a6c6b: push eax
741a6c6c: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6c72: cmp eax, -1
741a6c75: jne 0x741a6ccc
741a6c7b: lea eax, [ebp - 0x18]
741a6c7e: push eax
741a6c7f: push 0
741a6c81: push 0x180
741a6c86: mov eax, dword ptr [ebp + 8]
741a6c89: push eax
741a6c8a: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6c90: mov dword ptr [ebp - 0x24], eax
741a6c93: cmp dword ptr [ebp - 0x24], -1
741a6c97: je 0x741a6ccc
741a6c9d: push 0
741a6c9f: mov eax, dword ptr [ebp - 0x1c]
741a6ca2: push eax
741a6ca3: push 0x199
741a6ca8: mov eax, dword ptr [ebp + 0xc]
741a6cab: push eax
741a6cac: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6cb2: mov dword ptr [ebp - 0x28], eax
741a6cb5: mov eax, dword ptr [ebp - 0x28]
741a6cb8: push eax
741a6cb9: mov eax, dword ptr [ebp - 0x24]
741a6cbc: push eax
741a6cbd: push 0x19a
741a6cc2: mov eax, dword ptr [ebp + 8]
741a6cc5: push eax
741a6cc6: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6ccc: jmp 0x741a6c37
741a6cd1: jmp 0x741a6cd6
741a6cd6: pop edi
741a6cd7: pop esi
741a6cd8: pop ebx
741a6cd9: leave 
741a6cda: ret 
741a6cdb: push ebp
741a6cdc: mov ebp, esp
741a6cde: sub esp, 0x2c
741a6ce1: push ebx
741a6ce2: push esi
741a6ce3: push edi
741a6ce4: push 0
741a6ce6: push 0
741a6ce8: push 0x190
741a6ced: mov eax, dword ptr [ebp + 0xc]
741a6cf0: push eax
741a6cf1: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6cf7: mov dword ptr [ebp - 0x24], eax
741a6cfa: cmp dword ptr [ebp - 0x24], -1
741a6cfe: je 0x741a6d0e
741a6d04: cmp dword ptr [ebp - 0x24], 0
741a6d08: jne 0x741a6d13
741a6d0e: jmp 0x741a6e0f
741a6d13: mov eax, dword ptr [ebp - 0x24]
741a6d16: shl eax, 2
741a6d19: push eax
741a6d1a: push 0x40
741a6d1c: call dword ptr [0x741c4470]   ; KERNEL32.dll!LocalAlloc
741a6d22: mov dword ptr [ebp - 4], eax
741a6d25: cmp dword ptr [ebp - 4], 0
741a6d29: jne 0x741a6d34
741a6d2f: jmp 0x741a6e0f
741a6d34: mov eax, dword ptr [ebp - 4]
741a6d37: push eax
741a6d38: mov eax, dword ptr [ebp - 0x24]
741a6d3b: push eax
741a6d3c: push 0x191
741a6d41: mov eax, dword ptr [ebp + 0xc]
741a6d44: push eax
741a6d45: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6d4b: mov dword ptr [ebp - 0x24], eax
741a6d4e: mov dword ptr [ebp - 0x20], 0
741a6d55: jmp 0x741a6d5d
741a6d5a: inc dword ptr [ebp - 0x20]
741a6d5d: mov eax, dword ptr [ebp - 0x20]
741a6d60: cmp dword ptr [ebp - 0x24], eax
741a6d63: jle 0x741a6e00
741a6d69: lea eax, [ebp - 0x1c]
741a6d6c: push eax
741a6d6d: mov eax, dword ptr [ebp - 0x20]
741a6d70: mov ecx, dword ptr [ebp - 4]
741a6d73: mov eax, dword ptr [ecx + eax*4]
741a6d76: push eax
741a6d77: push 0x189
741a6d7c: mov eax, dword ptr [ebp + 0xc]
741a6d7f: push eax
741a6d80: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6d86: lea eax, [ebp - 0x1c]
741a6d89: push eax
741a6d8a: push -1
741a6d8c: push 0x18f
741a6d91: mov eax, dword ptr [ebp + 8]
741a6d94: push eax
741a6d95: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6d9b: cmp eax, -1
741a6d9e: jne 0x741a6dfb
741a6da4: lea eax, [ebp - 0x1c]
741a6da7: push eax
741a6da8: push 0
741a6daa: push 0x180
741a6daf: mov eax, dword ptr [ebp + 8]
741a6db2: push eax
741a6db3: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6db9: mov dword ptr [ebp - 0x28], eax
741a6dbc: cmp dword ptr [ebp - 0x28], -1
741a6dc0: je 0x741a6dfb
741a6dc6: push 0
741a6dc8: mov eax, dword ptr [ebp - 0x20]
741a6dcb: mov ecx, dword ptr [ebp - 4]
741a6dce: mov eax, dword ptr [ecx + eax*4]
741a6dd1: push eax
741a6dd2: push 0x199
741a6dd7: mov eax, dword ptr [ebp + 0xc]
741a6dda: push eax
741a6ddb: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6de1: mov dword ptr [ebp - 0x2c], eax
741a6de4: mov eax, dword ptr [ebp - 0x2c]
741a6de7: push eax
741a6de8: mov eax, dword ptr [ebp - 0x28]
741a6deb: push eax
741a6dec: push 0x19a
741a6df1: mov eax, dword ptr [ebp + 8]
741a6df4: push eax
741a6df5: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6dfb: jmp 0x741a6d5a
741a6e00: mov eax, dword ptr [ebp - 4]
741a6e03: push eax
741a6e04: call dword ptr [0x741c4474]   ; KERNEL32.dll!LocalFree
741a6e0a: jmp 0x741a6e0f
741a6e0f: pop edi
741a6e10: pop esi
741a6e11: pop ebx
741a6e12: leave 
741a6e13: ret 
741a6e14: push ebp
741a6e15: mov ebp, esp
741a6e17: sub esp, 0xc
741a6e1a: push ebx
741a6e1b: push esi
741a6e1c: push edi
741a6e1d: push 0
741a6e1f: push 0
741a6e21: push 0x190
741a6e26: mov eax, dword ptr [ebp + 8]
741a6e29: push eax
741a6e2a: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6e30: mov dword ptr [ebp - 0xc], eax
741a6e33: cmp dword ptr [ebp - 0xc], -1
741a6e37: je 0x741a6e47
741a6e3d: cmp dword ptr [ebp - 0xc], 0
741a6e41: jne 0x741a6e4c
741a6e47: jmp 0x741a6e9b
741a6e4c: mov dword ptr [ebp - 8], 0
741a6e53: jmp 0x741a6e5b
741a6e58: inc dword ptr [ebp - 8]
741a6e5b: mov eax, dword ptr [ebp - 8]
741a6e5e: cmp dword ptr [ebp - 0xc], eax
741a6e61: jle 0x741a6e96
741a6e67: mov eax, dword ptr [ebp - 4]
741a6e6a: push eax
741a6e6b: push 1
741a6e6d: push 0x191
741a6e72: mov eax, dword ptr [ebp + 8]
741a6e75: push eax
741a6e76: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6e7c: push 0
741a6e7e: mov eax, dword ptr [ebp - 4]
741a6e81: push eax
741a6e82: push 0x182
741a6e87: mov eax, dword ptr [ebp + 8]
741a6e8a: push eax
741a6e8b: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6e91: jmp 0x741a6e58
741a6e96: jmp 0x741a6e9b
741a6e9b: pop edi
741a6e9c: pop esi
741a6e9d: pop ebx
741a6e9e: leave 
741a6e9f: ret 
741a6ea0: push ebp
741a6ea1: mov ebp, esp
741a6ea3: push ebx
741a6ea4: push esi
741a6ea5: push edi
741a6ea6: push 0
741a6ea8: push 0
741a6eaa: push 0x184
741a6eaf: mov eax, dword ptr [ebp + 8]
741a6eb2: push eax
741a6eb3: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6eb9: jmp 0x741a6ebe
741a6ebe: pop edi
741a6ebf: pop esi
741a6ec0: pop ebx
741a6ec1: leave 
741a6ec2: ret 
741a6ec3: push ebp
741a6ec4: mov ebp, esp
741a6ec6: sub esp, 0x20
741a6ec9: push ebx
741a6eca: push esi
741a6ecb: push edi
741a6ecc: push 0
741a6ece: push 0
741a6ed0: push 0x18b
741a6ed5: mov eax, dword ptr [ebp + 8]
741a6ed8: push eax
741a6ed9: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6edf: mov dword ptr [ebp - 0x20], eax
741a6ee2: movsx eax, byte ptr [ebp + 0xc]
741a6ee6: test eax, eax
741a6ee8: jne 0x741a6ef8
741a6eee: jmp 0x741a6f5c
741a6ef3: jmp 0x741a6ef8
741a6ef8: mov eax, dword ptr [ebp - 0x20]
741a6efb: dec eax
741a6efc: mov dword ptr [ebp - 0x1c], eax
741a6eff: jmp 0x741a6f07
741a6f04: dec dword ptr [ebp - 0x1c]
741a6f07: cmp dword ptr [ebp - 0x1c], 0
741a6f0b: jl 0x741a6f57
741a6f11: lea eax, [ebp - 0x18]
741a6f14: push eax
741a6f15: mov eax, dword ptr [ebp - 0x1c]
741a6f18: push eax
741a6f19: push 0x189
741a6f1e: mov eax, dword ptr [ebp + 8]
741a6f21: push eax
741a6f22: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6f28: movsx eax, byte ptr [ebp - 0x18]
741a6f2c: movsx ecx, byte ptr [ebp + 0xc]
741a6f30: cmp eax, ecx
741a6f32: jne 0x741a6f52
741a6f38: push 0
741a6f3a: mov eax, dword ptr [ebp - 0x1c]
741a6f3d: push eax
741a6f3e: push 0x182
741a6f43: mov eax, dword ptr [ebp + 8]
741a6f46: push eax
741a6f47: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a6f4d: jmp 0x741a6f52
741a6f52: jmp 0x741a6f04
741a6f57: jmp 0x741a6f5c
741a6f5c: pop edi
741a6f5d: pop esi
741a6f5e: pop ebx
741a6f5f: leave 
741a6f60: ret 
741a6f61: push ebp
741a6f62: mov ebp, esp
741a6f64: sub esp, 0x10
741a6f67: push ebx
741a6f68: push esi
741a6f69: push edi
741a6f6a: lea eax, [ebp - 0x10]
741a6f6d: push eax
741a6f6e: mov eax, dword ptr [ebp + 8]
741a6f71: push eax
741a6f72: call dword ptr [0x741c45b8]   ; USER32.dll!GetWindowRect
741a6f78: push 5
741a6f7a: push 0
741a6f7c: push 0
741a6f7e: push 1
741a6f80: call dword ptr [0x741c4690]   ; USER32.dll!GetSystemMetrics
741a6f86: mov ecx, dword ptr [ebp - 4]
741a6f89: sub ecx, dword ptr [ebp - 0xc]
741a6f8c: sub eax, ecx
741a6f8e: cdq 
741a6f8f: sub eax, edx
741a6f91: sar eax, 1
741a6f94: push eax
741a6f95: push 0
741a6f97: call dword ptr [0x741c4690]   ; USER32.dll!GetSystemMetrics
741a6f9d: mov ecx, dword ptr [ebp - 8]
741a6fa0: sub ecx, dword ptr [ebp - 0x10]
741a6fa3: sub eax, ecx
741a6fa5: cdq 
741a6fa6: sub eax, edx
741a6fa8: sar eax, 1
741a6fab: push eax
741a6fac: push 0
741a6fae: mov eax, dword ptr [ebp + 8]
741a6fb1: push eax
741a6fb2: call dword ptr [0x741c45c4]   ; USER32.dll!SetWindowPos
741a6fb8: jmp 0x741a6fbd
741a6fbd: pop edi
741a6fbe: pop esi
741a6fbf: pop ebx
741a6fc0: leave 
741a6fc1: ret 
741a6fc2: push ebp
741a6fc3: mov ebp, esp
741a6fc5: sub esp, 8
741a6fc8: push ebx
741a6fc9: push esi
741a6fca: push edi
741a6fcb: mov eax, dword ptr [ebp + 8]
741a6fce: mov dword ptr [ebp - 8], eax
741a6fd1: mov eax, dword ptr [ebp + 0xc]
741a6fd4: mov dword ptr [ebp - 4], eax
741a6fd7: mov eax, dword ptr [ebp + 0x10]
741a6fda: push eax
741a6fdb: mov eax, dword ptr [ebp + 0xc]
741a6fde: push eax
741a6fdf: mov eax, dword ptr [ebp + 8]
741a6fe2: push eax
741a6fe3: call 0x741b6520
741a6fe8: add esp, 0xc
741a6feb: jmp 0x741a6ff0
741a6ff0: pop edi
741a6ff1: pop esi
741a6ff2: pop ebx
741a6ff3: leave 
741a6ff4: ret 
741a6ff5: push ebp
741a6ff6: mov ebp, esp
741a6ff8: sub esp, 0x8c
741a6ffe: push ebx
741a6fff: push esi
741a7000: push edi
741a7001: push 0x4000
741a7006: lea eax, [ebp - 0x88]
741a700c: push eax
741a700d: mov eax, dword ptr [ebp + 8]
741a7010: push eax
741a7011: call dword ptr [0x741c446c]   ; KERNEL32.dll!OpenFile
741a7017: mov dword ptr [ebp - 0x8c], eax
741a701d: cmp dword ptr [ebp - 0x8c], -1
741a7024: jne 0x741a7031
741a702a: xor eax, eax
741a702c: jmp 0x741a7036
741a7031: mov eax, 1
741a7036: jmp 0x741a703b
741a703b: pop edi
741a703c: pop esi
741a703d: pop ebx
741a703e: leave 
741a703f: ret 
741a7040: push ebp
741a7041: mov ebp, esp
741a7043: sub esp, 0x20
741a7046: push ebx
741a7047: push esi
741a7048: push edi
741a7049: cmp dword ptr [ebp + 0xc], 0
741a704d: jne 0x741a7058
741a7053: jmp 0x741a70dc
741a7058: lea eax, [ebp - 0x20]
741a705b: push eax
741a705c: push 0x18
741a705e: mov eax, dword ptr [ebp + 0xc]
741a7061: push eax
741a7062: call dword ptr [0x741c4418]   ; GDI32.dll!GetObjectA
741a7068: test eax, eax
741a706a: jne 0x741a7075
741a7070: jmp 0x741a70dc
741a7075: mov eax, dword ptr [ebp + 8]
741a7078: push eax
741a7079: call dword ptr [0x741c43e8]   ; GDI32.dll!CreateCompatibleDC
741a707f: mov dword ptr [ebp - 8], eax
741a7082: mov eax, dword ptr [ebp + 0xc]
741a7085: push eax
741a7086: mov eax, dword ptr [ebp - 8]
741a7089: push eax
741a708a: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a7090: mov dword ptr [ebp - 4], eax
741a7093: push 0xcc0020
741a7098: push 0
741a709a: push 0
741a709c: mov eax, dword ptr [ebp - 8]
741a709f: push eax
741a70a0: mov eax, dword ptr [ebp - 0x18]
741a70a3: push eax
741a70a4: mov eax, dword ptr [ebp - 0x1c]
741a70a7: push eax
741a70a8: mov eax, dword ptr [ebp + 0x10]
741a70ab: mov eax, dword ptr [eax + 4]
741a70ae: push eax
741a70af: mov eax, dword ptr [ebp + 0x10]
741a70b2: mov eax, dword ptr [eax]
741a70b4: push eax
741a70b5: mov eax, dword ptr [ebp + 8]
741a70b8: push eax
741a70b9: call dword ptr [0x741c43e4]   ; GDI32.dll!BitBlt
741a70bf: mov eax, dword ptr [ebp - 4]
741a70c2: push eax
741a70c3: mov eax, dword ptr [ebp - 8]
741a70c6: push eax
741a70c7: call dword ptr [0x741c43e0]   ; GDI32.dll!SelectObject
741a70cd: mov eax, dword ptr [ebp - 8]
741a70d0: push eax
741a70d1: call dword ptr [0x741c43dc]   ; GDI32.dll!DeleteDC
741a70d7: jmp 0x741a70dc
741a70dc: pop edi
741a70dd: pop esi
741a70de: pop ebx
741a70df: leave 
741a70e0: ret 
741a70e1: int3 
741a70e2: int3 
741a70e3: int3 
741a70e4: int3 
741a70e5: int3 
741a70e6: int3 
741a70e7: int3 
741a70e8: int3 
741a70e9: int3 
741a70ea: int3 
741a70eb: int3 
741a70ec: int3 
741a70ed: int3 
741a70ee: int3 
741a70ef: int3 
741a70f0: push ebp
741a70f1: mov ebp, esp
741a70f3: sub esp, 0x10
741a70f6: push ebx
741a70f7: push esi
741a70f8: push edi
741a70f9: mov dword ptr [ebp - 4], 1
741a7100: mov eax, dword ptr [ebp + 0xc]
741a7103: mov dword ptr [ebp - 0x10], eax
741a7106: jmp 0x741a72d8
741a710b: mov eax, dword ptr [ebp + 8]
741a710e: push eax
741a710f: call 0x741a6f61
741a7114: add esp, 4
741a7117: push 0
741a7119: push 0
741a711b: push 0x31
741a711d: push 0x4b1
741a7122: mov eax, dword ptr [0x741bf24c]
741a7127: push eax
741a7128: call dword ptr [0x741c45a0]   ; USER32.dll!SendDlgItemMessageA
741a712e: mov dword ptr [ebp - 0xc], eax
741a7131: cmp dword ptr [ebp - 0xc], 0
741a7135: je 0x741a714e
741a713b: mov eax, dword ptr [ebp - 0xc]
741a713e: push eax
741a713f: push 0x741a689f
741a7144: mov eax, dword ptr [ebp + 8]
741a7147: push eax
741a7148: call dword ptr [0x741c45a4]   ; USER32.dll!EnumChildWindows
741a714e: mov ecx, dword ptr [0x741c15c0]
741a7154: call 0x741a87d0
741a7159: mov dword ptr [0x741c1490], eax
741a715e: mov ecx, dword ptr [0x741c15c0]
741a7164: call 0x741a87f0
741a7169: mov dword ptr [0x741c1494], eax
741a716e: mov eax, dword ptr [ebp + 8]
741a7171: push eax
741a7172: mov ecx, dword ptr [0x741c15c0]
741a7178: call 0x741b3837
741a717d: mov ecx, dword ptr [0x741c15c0]
741a7183: call 0x741a88d0
741a7188: mov dword ptr [ebp - 8], eax
741a718b: mov eax, dword ptr [ebp - 8]
741a718e: push eax
741a718f: push 0x190
741a7194: mov eax, dword ptr [ebp + 8]
741a7197: push eax
741a7198: call dword ptr [0x741c4678]   ; USER32.dll!CheckDlgButton
741a719e: mov eax, dword ptr [ebp - 8]
741a71a1: push eax
741a71a2: push 0x12c
741a71a7: mov eax, dword ptr [ebp + 8]
741a71aa: push eax
741a71ab: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a71b1: push eax
741a71b2: call dword ptr [0x741c45d0]   ; USER32.dll!EnableWindow
741a71b8: mov ecx, dword ptr [0x741c15c0]
741a71be: call 0x741a8680
741a71c3: mov dword ptr [ebp - 8], eax
741a71c6: mov eax, dword ptr [ebp - 8]
741a71c9: push eax
741a71ca: push 0x13a
741a71cf: mov eax, dword ptr [ebp + 8]
741a71d2: push eax
741a71d3: call dword ptr [0x741c4678]   ; USER32.dll!CheckDlgButton
741a71d9: mov eax, dword ptr [ebp - 8]
741a71dc: push eax
741a71dd: push 0x138
741a71e2: mov eax, dword ptr [ebp + 8]
741a71e5: push eax
741a71e6: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a71ec: push eax
741a71ed: call dword ptr [0x741c45d0]   ; USER32.dll!EnableWindow
741a71f3: push 0
741a71f5: push 0
741a71f7: push 0
741a71f9: call dword ptr [0x741c4468]   ; KERNEL32.dll!WriteProfileStringA
741a71ff: call 0x741a840d
741a7204: mov dword ptr [ebp - 8], eax
741a7207: mov eax, dword ptr [ebp - 8]
741a720a: push eax
741a720b: push 0x13b
741a7210: mov eax, dword ptr [ebp + 8]
741a7213: push eax
741a7214: call dword ptr [0x741c4678]   ; USER32.dll!CheckDlgButton
741a721a: push 0x741a7e2f
741a721f: push -4
741a7221: push 0x12e
741a7226: mov eax, dword ptr [ebp + 8]
741a7229: push eax
741a722a: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a7230: push eax
741a7231: call dword ptr [0x741c4670]   ; USER32.dll!SetWindowLongA
741a7237: mov dword ptr [0x741c1498], eax
741a723c: push 0x741c14a0
741a7241: mov ecx, dword ptr [0x741c15c0]
741a7247: call 0x741a8750
741a724c: mov eax, dword ptr [0x741c14a4]
741a7251: push eax
741a7252: call 0x741a82fc
741a7257: add esp, 4
741a725a: test eax, eax
741a725c: jne 0x741a726c
741a7262: mov dword ptr [0x741c14a0], 0
741a726c: push 0x741c14a0
741a7271: push 0x12e
741a7276: mov eax, dword ptr [ebp + 8]
741a7279: push eax
741a727a: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a7280: push eax
741a7281: call 0x741a818a
741a7286: add esp, 8
741a7289: mov eax, dword ptr [ebp + 8]
741a728c: push eax
741a728d: call 0x741a8548
741a7292: add esp, 4
741a7295: jmp 0x741a72f7
741a729a: mov eax, dword ptr [ebp + 0x10]
741a729d: shr eax, 0x10
741a72a0: and eax, 0xffff
741a72a5: movzx eax, ax
741a72a8: push eax
741a72a9: mov eax, dword ptr [ebp + 0x14]
741a72ac: push eax
741a72ad: mov eax, dword ptr [ebp + 0x10]
741a72b0: and eax, 0xffff
741a72b5: push eax
741a72b6: mov eax, dword ptr [ebp + 8]
741a72b9: push eax
741a72ba: call 0x741a7306
741a72bf: add esp, 0x10
741a72c2: jmp 0x741a72f7
741a72c7: mov dword ptr [ebp - 4], 0
741a72ce: jmp 0x741a72f7
741a72d3: jmp 0x741a72f7
741a72d8: cmp dword ptr [ebp - 0x10], 0x110
741a72df: je 0x741a710b
741a72e5: cmp dword ptr [ebp - 0x10], 0x111
741a72ec: je 0x741a729a
741a72f2: jmp 0x741a72c7
741a72f7: mov eax, dword ptr [ebp - 4]
741a72fa: jmp 0x741a72ff
741a72ff: pop edi
741a7300: pop esi
741a7301: pop ebx
741a7302: leave 
741a7303: ret 0x10
741a7306: push ebp
741a7307: mov ebp, esp
741a7309: sub esp, 0x10
741a730c: push ebx
741a730d: push esi
741a730e: push edi
741a730f: mov eax, dword ptr [ebp + 0xc]
741a7312: mov dword ptr [ebp - 0x10], eax
741a7315: jmp 0x741a7d3e
741a731a: cmp dword ptr [0x741bf144], 0
741a7321: je 0x741a7370
741a7327: push 0
741a7329: push 0
741a732b: push 0xf0
741a7330: push 0x190
741a7335: mov eax, dword ptr [ebp + 8]
741a7338: push eax
741a7339: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a733f: push eax
741a7340: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7346: test eax, eax
741a7348: je 0x741a735a
741a734e: mov dword ptr [ebp - 0xc], 1
741a7355: jmp 0x741a7361
741a735a: mov dword ptr [ebp - 0xc], 0
741a7361: mov eax, dword ptr [ebp - 0xc]
741a7364: push eax
741a7365: mov ecx, dword ptr [0x741c15c0]
741a736b: call 0x741a88f0
741a7370: cmp dword ptr [0x741bf12c], 0
741a7377: je 0x741a73a8
741a737d: push 0
741a737f: push 0
741a7381: push 0x147
741a7386: push 0x130
741a738b: mov eax, dword ptr [ebp + 8]
741a738e: push eax
741a738f: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a7395: push eax
741a7396: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a739c: push eax
741a739d: mov ecx, dword ptr [0x741c15c0]
741a73a3: call 0x741a8980
741a73a8: cmp dword ptr [0x741bf150], 0
741a73af: je 0x741a73e0
741a73b5: push 0
741a73b7: push 0
741a73b9: push 0x147
741a73be: push 0x137
741a73c3: mov eax, dword ptr [ebp + 8]
741a73c6: push eax
741a73c7: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a73cd: push eax
741a73ce: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a73d4: push eax
741a73d5: mov ecx, dword ptr [0x741c15c0]
741a73db: call 0x741a8890
741a73e0: cmp dword ptr [0x741bf130], 0
741a73e7: je 0x741a7436
741a73ed: push 0
741a73ef: push 0
741a73f1: push 0xf0
741a73f6: push 0x12f
741a73fb: mov eax, dword ptr [ebp + 8]
741a73fe: push eax
741a73ff: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a7405: push eax
741a7406: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a740c: test eax, eax
741a740e: je 0x741a7420
741a7414: mov dword ptr [ebp - 8], 1
741a741b: jmp 0x741a7427
741a7420: mov dword ptr [ebp - 8], 0
741a7427: mov eax, dword ptr [ebp - 8]
741a742a: push eax
741a742b: mov ecx, dword ptr [0x741c15c0]
741a7431: call 0x741a8940
741a7436: cmp dword ptr [0x741bf148], 0
741a743d: je 0x741a748c
741a7443: push 0
741a7445: push 0
741a7447: push 0xf0
741a744c: push 0x132
741a7451: mov eax, dword ptr [ebp + 8]
741a7454: push eax
741a7455: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a745b: push eax
741a745c: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7462: test eax, eax
741a7464: je 0x741a7476
741a746a: mov dword ptr [ebp - 8], 1
741a7471: jmp 0x741a747d
741a7476: mov dword ptr [ebp - 8], 0
741a747d: mov eax, dword ptr [ebp - 8]
741a7480: push eax
741a7481: mov ecx, dword ptr [0x741c15c0]
741a7487: call 0x741a8810
741a748c: cmp dword ptr [0x741bf14c], 0
741a7493: je 0x741a74e2
741a7499: push 0
741a749b: push 0
741a749d: push 0xf0
741a74a2: push 0x133
741a74a7: mov eax, dword ptr [ebp + 8]
741a74aa: push eax
741a74ab: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a74b1: push eax
741a74b2: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a74b8: test eax, eax
741a74ba: je 0x741a74cc
741a74c0: mov dword ptr [ebp - 8], 1
741a74c7: jmp 0x741a74d3
741a74cc: mov dword ptr [ebp - 8], 0
741a74d3: mov eax, dword ptr [ebp - 8]
741a74d6: push eax
741a74d7: mov ecx, dword ptr [0x741c15c0]
741a74dd: call 0x741a8850
741a74e2: cmp dword ptr [0x741bf158], 0
741a74e9: je 0x741a7538
741a74ef: push 0
741a74f1: push 0
741a74f3: push 0xf0
741a74f8: push 0x13a
741a74fd: mov eax, dword ptr [ebp + 8]
741a7500: push eax
741a7501: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a7507: push eax
741a7508: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a750e: test eax, eax
741a7510: je 0x741a7522
741a7516: mov dword ptr [ebp - 8], 1
741a751d: jmp 0x741a7529
741a7522: mov dword ptr [ebp - 8], 0
741a7529: mov eax, dword ptr [ebp - 8]
741a752c: push eax
741a752d: mov ecx, dword ptr [0x741c15c0]
741a7533: call 0x741a8650
741a7538: cmp dword ptr [0x741bf15c], 0
741a753f: je 0x741a758b
741a7545: push 0
741a7547: push 0
741a7549: push 0xf0
741a754e: push 0x13b
741a7553: mov eax, dword ptr [ebp + 8]
741a7556: push eax
741a7557: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a755d: push eax
741a755e: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7564: test eax, eax
741a7566: je 0x741a7578
741a756c: mov dword ptr [ebp - 8], 1
741a7573: jmp 0x741a757f
741a7578: mov dword ptr [ebp - 8], 0
741a757f: mov eax, dword ptr [ebp - 8]
741a7582: push eax
741a7583: call 0x741a8425
741a7588: add esp, 4
741a758b: cmp dword ptr [0x741bf134], 0
741a7592: je 0x741a75a9
741a7598: mov eax, dword ptr [0x741bf164]
741a759d: push eax
741a759e: mov ecx, dword ptr [0x741c15c0]
741a75a4: call 0x741a86e0
741a75a9: cmp dword ptr [0x741bf154], 0
741a75b0: je 0x741a75c7
741a75b6: mov eax, dword ptr [0x741bf160]
741a75bb: push eax
741a75bc: mov ecx, dword ptr [0x741c15c0]
741a75c2: call 0x741a86a0
741a75c7: cmp dword ptr [0x741bf13c], 0
741a75ce: je 0x741a75e5
741a75d4: mov eax, dword ptr [0x741c1490]
741a75d9: push eax
741a75da: mov ecx, dword ptr [0x741c15c0]
741a75e0: call 0x741b3218
741a75e5: cmp dword ptr [0x741bf140], 0
741a75ec: je 0x741a7603
741a75f2: mov eax, dword ptr [0x741c1494]
741a75f7: push eax
741a75f8: mov ecx, dword ptr [0x741c15c0]
741a75fe: call 0x741b333c
741a7603: cmp dword ptr [0x741bf138], 0
741a760a: je 0x741a7620
741a7610: push 0x741c14a0
741a7615: mov ecx, dword ptr [0x741c15c0]
741a761b: call 0x741a8780
741a7620: mov ecx, dword ptr [0x741c15c0]
741a7626: call 0x741b289c
741a762b: mov dword ptr [0x741bf12c], 0
741a7635: mov dword ptr [0x741bf130], 0
741a763f: mov dword ptr [0x741bf134], 0
741a7649: mov dword ptr [0x741bf13c], 0
741a7653: mov dword ptr [0x741bf140], 0
741a765d: mov dword ptr [0x741bf138], 0
741a7667: mov dword ptr [0x741bf144], 0
741a7671: mov dword ptr [0x741bf148], 0
741a767b: mov dword ptr [0x741bf14c], 0
741a7685: mov dword ptr [0x741bf150], 0
741a768f: mov dword ptr [0x741bf154], 0
741a7699: mov dword ptr [0x741bf158], 0
741a76a3: mov dword ptr [0x741bf15c], 0
741a76ad: mov eax, dword ptr [ebp + 0xc]
741a76b0: push eax
741a76b1: mov eax, dword ptr [ebp + 8]
741a76b4: push eax
741a76b5: call dword ptr [0x741c459c]   ; USER32.dll!EndDialog
741a76bb: jmp 0x741a7e25
741a76c0: push 0
741a76c2: push 0x741b4a70
741a76c7: mov eax, dword ptr [ebp + 8]
741a76ca: push eax
741a76cb: push 0x741bf168
741a76d0: mov eax, dword ptr [0x741c1bac]
741a76d5: push eax
741a76d6: call dword ptr [0x741c4668]   ; USER32.dll!DialogBoxParamA
741a76dc: jmp 0x741a7e25
741a76e1: cmp dword ptr [ebp + 0x14], 1
741a76e5: jne 0x741a76f5
741a76eb: mov dword ptr [0x741bf12c], 1
741a76f5: jmp 0x741a7e25
741a76fa: mov dword ptr [0x741bf130], 1
741a7704: jmp 0x741a7e25
741a7709: cmp dword ptr [ebp + 0x14], 0x300
741a7710: jne 0x741a7720
741a7716: mov dword ptr [0x741bf138], 1
741a7720: jmp 0x741a7e25
741a7725: push 0
741a7727: push 0
741a7729: push 0xf0
741a772e: push 0x190
741a7733: mov eax, dword ptr [ebp + 8]
741a7736: push eax
741a7737: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a773d: push eax
741a773e: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7744: test eax, eax
741a7746: je 0x741a7758
741a774c: mov dword ptr [ebp - 8], 1
741a7753: jmp 0x741a775f
741a7758: mov dword ptr [ebp - 8], 0
741a775f: mov eax, dword ptr [ebp - 8]
741a7762: push eax
741a7763: push 0x12c
741a7768: mov eax, dword ptr [ebp + 8]
741a776b: push eax
741a776c: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a7772: push eax
741a7773: call dword ptr [0x741c45d0]   ; USER32.dll!EnableWindow
741a7779: mov dword ptr [0x741bf144], 1
741a7783: jmp 0x741a7e25
741a7788: mov dword ptr [0x741bf148], 1
741a7792: jmp 0x741a7e25
741a7797: mov dword ptr [0x741bf14c], 1
741a77a1: jmp 0x741a7e25
741a77a6: mov dword ptr [0x741bf15c], 1
741a77b0: jmp 0x741a7e25
741a77b5: cmp dword ptr [ebp + 0x14], 1
741a77b9: jne 0x741a77c9
741a77bf: mov dword ptr [0x741bf150], 1
741a77c9: jmp 0x741a7e25
741a77ce: cmp dword ptr [ebp + 0x14], 0x400
741a77d5: jne 0x741a7841
741a77db: mov dword ptr [0x741bf134], 1
741a77e5: push 0
741a77e7: lea eax, [ebp - 4]
741a77ea: push eax
741a77eb: push 0x131
741a77f0: mov eax, dword ptr [ebp + 8]
741a77f3: push eax
741a77f4: call dword ptr [0x741c466c]   ; USER32.dll!GetDlgItemInt
741a77fa: movzx eax, ax
741a77fd: mov dword ptr [0x741bf164], eax
741a7802: cmp dword ptr [ebp - 4], 0
741a7806: jne 0x741a7841
741a780c: mov eax, dword ptr [ebp + 0x10]
741a780f: push eax
741a7810: call dword ptr [0x741c4664]   ; USER32.dll!GetWindowTextLengthA
741a7816: test eax, eax
741a7818: jne 0x741a782d
741a781e: mov dword ptr [0x741bf164], 0
741a7828: jmp 0x741a7841
741a782d: push 0x741bf178
741a7832: push 0x131
741a7837: mov eax, dword ptr [ebp + 8]
741a783a: push eax
741a783b: call dword ptr [0x741c46b4]   ; USER32.dll!SetDlgItemTextA
741a7841: jmp 0x741a7e25
741a7846: cmp dword ptr [ebp + 0x14], 0x400
741a784d: jne 0x741a78b9
741a7853: mov dword ptr [0x741bf154], 1
741a785d: push 0
741a785f: lea eax, [ebp - 4]
741a7862: push eax
741a7863: push 0x138
741a7868: mov eax, dword ptr [ebp + 8]
741a786b: push eax
741a786c: call dword ptr [0x741c466c]   ; USER32.dll!GetDlgItemInt
741a7872: movzx eax, ax
741a7875: mov dword ptr [0x741bf160], eax
741a787a: cmp dword ptr [ebp - 4], 0
741a787e: jne 0x741a78b9
741a7884: mov eax, dword ptr [ebp + 0x10]
741a7887: push eax
741a7888: call dword ptr [0x741c4664]   ; USER32.dll!GetWindowTextLengthA
741a788e: test eax, eax
741a7890: jne 0x741a78a5
741a7896: mov dword ptr [0x741bf160], 0
741a78a0: jmp 0x741a78b9
741a78a5: push 0x741bf17c
741a78aa: push 0x138
741a78af: mov eax, dword ptr [ebp + 8]
741a78b2: push eax
741a78b3: call dword ptr [0x741c46b4]   ; USER32.dll!SetDlgItemTextA
741a78b9: jmp 0x741a7e25
741a78be: push 0
741a78c0: push 0
741a78c2: push 0xf0
741a78c7: push 0x13a
741a78cc: mov eax, dword ptr [ebp + 8]
741a78cf: push eax
741a78d0: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a78d6: push eax
741a78d7: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a78dd: test eax, eax
741a78df: je 0x741a78f1
741a78e5: mov dword ptr [ebp - 8], 1
741a78ec: jmp 0x741a78f8
741a78f1: mov dword ptr [ebp - 8], 0
741a78f8: mov eax, dword ptr [ebp - 8]
741a78fb: push eax
741a78fc: push 0x138
741a7901: mov eax, dword ptr [ebp + 8]
741a7904: push eax
741a7905: call dword ptr [0x741c45cc]   ; USER32.dll!GetDlgItem
741a790b: push eax
741a790c: call dword ptr [0x741c45d0]   ; USER32.dll!EnableWindow
741a7912: mov dword ptr [0x741bf158], 1
741a791c: jmp 0x741a7e25
741a7921: mov dword ptr [0x741bf13c], 1
741a792b: cmp dword ptr [0x741c1490], 0
741a7932: jne 0x741a7953
741a7938: mov eax, dword ptr [ebp + 0x10]
741a793b: push eax
741a793c: call 0x741a68e1
741a7941: add esp, 4
741a7944: mov dword ptr [0x741c1490], 4
741a794e: jmp 0x741a799f
741a7953: push 0x578
741a7958: push 0x57b
741a795d: push 0x578
741a7962: mov eax, dword ptr [ebp + 8]
741a7965: push eax
741a7966: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a796c: mov dword ptr [0x741c1490], 0
741a7976: mov eax, dword ptr [0x741c1494]
741a797b: cmp dword ptr [0x741c1490], eax
741a7981: jne 0x741a799f
741a7987: mov eax, dword ptr [ebp + 0x10]
741a798a: push eax
741a798b: push 0x584
741a7990: push 0x111
741a7995: mov eax, dword ptr [ebp + 8]
741a7998: push eax
741a7999: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a799f: jmp 0x741a7e25
741a79a4: mov dword ptr [0x741bf13c], 1
741a79ae: cmp dword ptr [0x741c1490], 2
741a79b5: jne 0x741a79d6
741a79bb: mov eax, dword ptr [ebp + 0x10]
741a79be: push eax
741a79bf: call 0x741a68e1
741a79c4: add esp, 4
741a79c7: mov dword ptr [0x741c1490], 4
741a79d1: jmp 0x741a7a22
741a79d6: push 0x579
741a79db: push 0x57b
741a79e0: push 0x578
741a79e5: mov eax, dword ptr [ebp + 8]
741a79e8: push eax
741a79e9: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a79ef: mov dword ptr [0x741c1490], 2
741a79f9: mov eax, dword ptr [0x741c1494]
741a79fe: cmp dword ptr [0x741c1490], eax
741a7a04: jne 0x741a7a22
741a7a0a: mov eax, dword ptr [ebp + 0x10]
741a7a0d: push eax
741a7a0e: push 0x582
741a7a13: push 0x111
741a7a18: mov eax, dword ptr [ebp + 8]
741a7a1b: push eax
741a7a1c: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7a22: jmp 0x741a7e25
741a7a27: mov dword ptr [0x741bf13c], 1
741a7a31: cmp dword ptr [0x741c1490], 1
741a7a38: jne 0x741a7a59
741a7a3e: mov eax, dword ptr [ebp + 0x10]
741a7a41: push eax
741a7a42: call 0x741a68e1
741a7a47: add esp, 4
741a7a4a: mov dword ptr [0x741c1490], 4
741a7a54: jmp 0x741a7aa5
741a7a59: push 0x57a
741a7a5e: push 0x57b
741a7a63: push 0x578
741a7a68: mov eax, dword ptr [ebp + 8]
741a7a6b: push eax
741a7a6c: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a7a72: mov dword ptr [0x741c1490], 1
741a7a7c: mov eax, dword ptr [0x741c1494]
741a7a81: cmp dword ptr [0x741c1490], eax
741a7a87: jne 0x741a7aa5
741a7a8d: mov eax, dword ptr [ebp + 0x10]
741a7a90: push eax
741a7a91: push 0x585
741a7a96: push 0x111
741a7a9b: mov eax, dword ptr [ebp + 8]
741a7a9e: push eax
741a7a9f: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7aa5: jmp 0x741a7e25
741a7aaa: mov dword ptr [0x741bf13c], 1
741a7ab4: cmp dword ptr [0x741c1490], 3
741a7abb: jne 0x741a7adc
741a7ac1: mov eax, dword ptr [ebp + 0x10]
741a7ac4: push eax
741a7ac5: call 0x741a68e1
741a7aca: add esp, 4
741a7acd: mov dword ptr [0x741c1490], 4
741a7ad7: jmp 0x741a7b28
741a7adc: push 0x57b
741a7ae1: push 0x57b
741a7ae6: push 0x578
741a7aeb: mov eax, dword ptr [ebp + 8]
741a7aee: push eax
741a7aef: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a7af5: mov dword ptr [0x741c1490], 3
741a7aff: mov eax, dword ptr [0x741c1494]
741a7b04: cmp dword ptr [0x741c1490], eax
741a7b0a: jne 0x741a7b28
741a7b10: mov eax, dword ptr [ebp + 0x10]
741a7b13: push eax
741a7b14: push 0x583
741a7b19: push 0x111
741a7b1e: mov eax, dword ptr [ebp + 8]
741a7b21: push eax
741a7b22: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7b28: jmp 0x741a7e25
741a7b2d: mov dword ptr [0x741bf140], 1
741a7b37: cmp dword ptr [0x741c1494], 0
741a7b3e: jne 0x741a7b5f
741a7b44: mov eax, dword ptr [ebp + 0x10]
741a7b47: push eax
741a7b48: call 0x741a68e1
741a7b4d: add esp, 4
741a7b50: mov dword ptr [0x741c1494], 4
741a7b5a: jmp 0x741a7bab
741a7b5f: push 0x582
741a7b64: push 0x585
741a7b69: push 0x582
741a7b6e: mov eax, dword ptr [ebp + 8]
741a7b71: push eax
741a7b72: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a7b78: mov dword ptr [0x741c1494], 0
741a7b82: mov eax, dword ptr [0x741c1494]
741a7b87: cmp dword ptr [0x741c1490], eax
741a7b8d: jne 0x741a7bab
741a7b93: mov eax, dword ptr [ebp + 0x10]
741a7b96: push eax
741a7b97: push 0x57a
741a7b9c: push 0x111
741a7ba1: mov eax, dword ptr [ebp + 8]
741a7ba4: push eax
741a7ba5: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7bab: jmp 0x741a7e25
741a7bb0: mov dword ptr [0x741bf140], 1
741a7bba: cmp dword ptr [0x741c1494], 2
741a7bc1: jne 0x741a7be2
741a7bc7: mov eax, dword ptr [ebp + 0x10]
741a7bca: push eax
741a7bcb: call 0x741a68e1
741a7bd0: add esp, 4
741a7bd3: mov dword ptr [0x741c1494], 4
741a7bdd: jmp 0x741a7c2e
741a7be2: push 0x583
741a7be7: push 0x585
741a7bec: push 0x582
741a7bf1: mov eax, dword ptr [ebp + 8]
741a7bf4: push eax
741a7bf5: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a7bfb: mov dword ptr [0x741c1494], 2
741a7c05: mov eax, dword ptr [0x741c1494]
741a7c0a: cmp dword ptr [0x741c1490], eax
741a7c10: jne 0x741a7c2e
741a7c16: mov eax, dword ptr [ebp + 0x10]
741a7c19: push eax
741a7c1a: push 0x578
741a7c1f: push 0x111
741a7c24: mov eax, dword ptr [ebp + 8]
741a7c27: push eax
741a7c28: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7c2e: jmp 0x741a7e25
741a7c33: mov dword ptr [0x741bf140], 1
741a7c3d: cmp dword ptr [0x741c1494], 1
741a7c44: jne 0x741a7c65
741a7c4a: mov eax, dword ptr [ebp + 0x10]
741a7c4d: push eax
741a7c4e: call 0x741a68e1
741a7c53: add esp, 4
741a7c56: mov dword ptr [0x741c1494], 4
741a7c60: jmp 0x741a7cb1
741a7c65: push 0x584
741a7c6a: push 0x585
741a7c6f: push 0x582
741a7c74: mov eax, dword ptr [ebp + 8]
741a7c77: push eax
741a7c78: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a7c7e: mov dword ptr [0x741c1494], 1
741a7c88: mov eax, dword ptr [0x741c1494]
741a7c8d: cmp dword ptr [0x741c1490], eax
741a7c93: jne 0x741a7cb1
741a7c99: mov eax, dword ptr [ebp + 0x10]
741a7c9c: push eax
741a7c9d: push 0x57b
741a7ca2: push 0x111
741a7ca7: mov eax, dword ptr [ebp + 8]
741a7caa: push eax
741a7cab: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7cb1: jmp 0x741a7e25
741a7cb6: mov dword ptr [0x741bf140], 1
741a7cc0: cmp dword ptr [0x741c1494], 3
741a7cc7: jne 0x741a7ce8
741a7ccd: mov eax, dword ptr [ebp + 0x10]
741a7cd0: push eax
741a7cd1: call 0x741a68e1
741a7cd6: add esp, 4
741a7cd9: mov dword ptr [0x741c1494], 4
741a7ce3: jmp 0x741a7d34
741a7ce8: push 0x585
741a7ced: push 0x585
741a7cf2: push 0x582
741a7cf7: mov eax, dword ptr [ebp + 8]
741a7cfa: push eax
741a7cfb: call dword ptr [0x741c4674]   ; USER32.dll!CheckRadioButton
741a7d01: mov dword ptr [0x741c1494], 3
741a7d0b: mov eax, dword ptr [0x741c1494]
741a7d10: cmp dword ptr [0x741c1490], eax
741a7d16: jne 0x741a7d34
741a7d1c: mov eax, dword ptr [ebp + 0x10]
741a7d1f: push eax
741a7d20: push 0x579
741a7d25: push 0x111
741a7d2a: mov eax, dword ptr [ebp + 8]
741a7d2d: push eax
741a7d2e: call dword ptr [0x741c45fc]   ; USER32.dll!SendMessageA
741a7d34: jmp 0x741a7e25
741a7d39: jmp 0x741a7e25
741a7d3e: cmp dword ptr [ebp - 0x10], 0x12c
741a7d45: jg 0x741a7d6a
741a7d4b: je 0x741a76c0
741a7d51: cmp dword ptr [ebp - 0x10], 1
741a7d55: je 0x741a731a
741a7d5b: cmp dword ptr [ebp - 0x10], 2
741a7d5f: je 0x741a762b
741a7d65: jmp 0x741a7e25
741a7d6a: cmp dword ptr [ebp - 0x10], 0x190
741a7d71: jg 0x741a7dd0
741a7d77: je 0x741a7725
741a7d7d: sub dword ptr [ebp - 0x10], 0x12e
741a7d84: cmp dword ptr [ebp - 0x10], 0xd
741a7d88: ja 0x741a7e25
741a7d8e: mov eax, dword ptr [ebp - 0x10]
741a7d91: jmp dword ptr [eax*4 + 0x741a7d98]
741a7d98: or dword ptr [edi + 0x1a], esi
741a7d9b: je 0x741a7d97
741a7d9d: jbe 0x741a7db9
741a7d9f: je 0x741a7d82
741a7da1: jbe 0x741a7dbd
741a7da3: je 0x741a7d73
741a7da5: ja 0x741a7dc1
741a7da7: je 0x741a7d31
741a7da9: ja 0x741a7dc5
741a7dab: je 0x741a7d44
741a7dad: ja 0x741a7dc9
741a7daf: je 0x741a7dd6
741a7db1: jle 0x741a7dcd
741a7db3: je 0x741a7dda
741a7db5: jle 0x741a7dd1
741a7db7: je 0x741a7dde
741a7db9: jle 0x741a7dd5
741a7dbb: je 0x741a7d72
741a7dbd: ja 0x741a7dd9
741a7dbf: je 0x741a7e07
741a7dc1: js 0x741a7ddd
741a7dc3: je 0x741a7dea
741a7dc5: jle 0x741a7de1
741a7dc7: je 0x741a7d87
741a7dc9: js 0x741a7de5
741a7dcb: je 0x741a7d73
741a7dcd: ja 0x741a7de9
741a7dcf: je 0x741a7d52
741a7dd1: insd dword ptr es:[edi], dx