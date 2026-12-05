
build/benchmark/c_O2:     file format elf32-i386


Disassembly of section .init:

00001000 <_init>:
    1000:	83 ec 0c             	sub    $0xc,%esp
    1003:	e8 58 07 00 00       	call   1760 <frame_dummy>
    1008:	e8 53 0a 00 00       	call   1a60 <__do_global_ctors_aux>
    100d:	83 c4 0c             	add    $0xc,%esp
    1010:	c3                   	ret    

Disassembly of section .plt:

00001020 <.plt>:
    1020:	ff b3 04 00 00 00    	pushl  0x4(%ebx)
    1026:	ff a3 08 00 00 00    	jmp    *0x8(%ebx)
    102c:	00 00                	add    %al,(%eax)
	...

00001030 <printf@plt>:
    1030:	ff a3 0c 00 00 00    	jmp    *0xc(%ebx)
    1036:	68 00 00 00 00       	push   $0x0
    103b:	e9 e0 ff ff ff       	jmp    1020 <.plt>

00001040 <memmove@plt>:
    1040:	ff a3 10 00 00 00    	jmp    *0x10(%ebx)
    1046:	68 08 00 00 00       	push   $0x8
    104b:	e9 d0 ff ff ff       	jmp    1020 <.plt>

00001050 <fgets@plt>:
    1050:	ff a3 14 00 00 00    	jmp    *0x14(%ebx)
    1056:	68 10 00 00 00       	push   $0x10
    105b:	e9 c0 ff ff ff       	jmp    1020 <.plt>

00001060 <perror@plt>:
    1060:	ff a3 18 00 00 00    	jmp    *0x18(%ebx)
    1066:	68 18 00 00 00       	push   $0x18
    106b:	e9 b0 ff ff ff       	jmp    1020 <.plt>

00001070 <puts@plt>:
    1070:	ff a3 1c 00 00 00    	jmp    *0x1c(%ebx)
    1076:	68 20 00 00 00       	push   $0x20
    107b:	e9 a0 ff ff ff       	jmp    1020 <.plt>

00001080 <fflush@plt>:
    1080:	ff a3 20 00 00 00    	jmp    *0x20(%ebx)
    1086:	68 28 00 00 00       	push   $0x28
    108b:	e9 90 ff ff ff       	jmp    1020 <.plt>

00001090 <__stack_chk_fail@plt>:
    1090:	ff a3 24 00 00 00    	jmp    *0x24(%ebx)
    1096:	68 30 00 00 00       	push   $0x30
    109b:	e9 80 ff ff ff       	jmp    1020 <.plt>

000010a0 <strtoull@plt>:
    10a0:	ff a3 28 00 00 00    	jmp    *0x28(%ebx)
    10a6:	68 38 00 00 00       	push   $0x38
    10ab:	e9 70 ff ff ff       	jmp    1020 <.plt>

000010b0 <getchar@plt>:
    10b0:	ff a3 2c 00 00 00    	jmp    *0x2c(%ebx)
    10b6:	68 40 00 00 00       	push   $0x40
    10bb:	e9 60 ff ff ff       	jmp    1020 <.plt>

000010c0 <strcmp@plt>:
    10c0:	ff a3 30 00 00 00    	jmp    *0x30(%ebx)
    10c6:	68 48 00 00 00       	push   $0x48
    10cb:	e9 50 ff ff ff       	jmp    1020 <.plt>

000010d0 <strspn@plt>:
    10d0:	ff a3 34 00 00 00    	jmp    *0x34(%ebx)
    10d6:	68 50 00 00 00       	push   $0x50
    10db:	e9 40 ff ff ff       	jmp    1020 <.plt>

000010e0 <__libc_start_main@plt>:
    10e0:	ff a3 38 00 00 00    	jmp    *0x38(%ebx)
    10e6:	68 58 00 00 00       	push   $0x58
    10eb:	e9 30 ff ff ff       	jmp    1020 <.plt>

000010f0 <strlen@plt>:
    10f0:	ff a3 3c 00 00 00    	jmp    *0x3c(%ebx)
    10f6:	68 60 00 00 00       	push   $0x60
    10fb:	e9 20 ff ff ff       	jmp    1020 <.plt>

00001100 <strchr@plt>:
    1100:	ff a3 40 00 00 00    	jmp    *0x40(%ebx)
    1106:	68 68 00 00 00       	push   $0x68
    110b:	e9 10 ff ff ff       	jmp    1020 <.plt>

00001110 <__clock_gettime64@plt>:
    1110:	ff a3 44 00 00 00    	jmp    *0x44(%ebx)
    1116:	68 70 00 00 00       	push   $0x70
    111b:	e9 00 ff ff ff       	jmp    1020 <.plt>

Disassembly of section .plt.got:

00001120 <__cxa_finalize@plt>:
    1120:	ff a3 4c 00 00 00    	jmp    *0x4c(%ebx)
    1126:	66 90                	xchg   %ax,%ax

00001128 <__register_frame_info_bases@plt>:
    1128:	ff a3 54 00 00 00    	jmp    *0x54(%ebx)
    112e:	66 90                	xchg   %ax,%ax

00001130 <__deregister_frame_info_bases@plt>:
    1130:	ff a3 60 00 00 00    	jmp    *0x60(%ebx)
    1136:	66 90                	xchg   %ax,%ax

Disassembly of section .text:

00001140 <main>:
    1140:	8d 4c 24 04          	lea    0x4(%esp),%ecx
    1144:	83 e4 f0             	and    $0xfffffff0,%esp
    1147:	ff 71 fc             	pushl  -0x4(%ecx)
    114a:	55                   	push   %ebp
    114b:	89 e5                	mov    %esp,%ebp
    114d:	57                   	push   %edi
    114e:	56                   	push   %esi
    114f:	53                   	push   %ebx
    1150:	e8 b8 04 00 00       	call   160d <__x86.get_pc_thunk.bx>
    1155:	81 c3 3b 2e 00 00    	add    $0x2e3b,%ebx
    115b:	51                   	push   %ecx
    115c:	81 ec 84 01 00 00    	sub    $0x184,%esp
    1162:	65 a1 14 00 00 00    	mov    %gs:0x14,%eax
    1168:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    116b:	31 c0                	xor    %eax,%eax
    116d:	8d b3 bc e1 ff ff    	lea    -0x1e44(%ebx),%esi
    1173:	56                   	push   %esi
    1174:	e8 f7 fe ff ff       	call   1070 <puts@plt>
    1179:	8d 83 7d e0 ff ff    	lea    -0x1f83(%ebx),%eax
    117f:	89 04 24             	mov    %eax,(%esp)
    1182:	e8 e9 fe ff ff       	call   1070 <puts@plt>
    1187:	8d 83 91 e0 ff ff    	lea    -0x1f6f(%ebx),%eax
    118d:	89 04 24             	mov    %eax,(%esp)
    1190:	e8 db fe ff ff       	call   1070 <puts@plt>
    1195:	8d 83 a3 e0 ff ff    	lea    -0x1f5d(%ebx),%eax
    119b:	89 04 24             	mov    %eax,(%esp)
    119e:	e8 cd fe ff ff       	call   1070 <puts@plt>
    11a3:	89 34 24             	mov    %esi,(%esp)
    11a6:	e8 c5 fe ff ff       	call   1070 <puts@plt>
    11ab:	8b 83 48 00 00 00    	mov    0x48(%ebx),%eax
    11b1:	83 c4 10             	add    $0x10,%esp
    11b4:	8b 00                	mov    (%eax),%eax
    11b6:	89 85 ac fe ff ff    	mov    %eax,-0x154(%ebp)
    11bc:	8d 83 dc e1 ff ff    	lea    -0x1e24(%ebx),%eax
    11c2:	89 85 8c fe ff ff    	mov    %eax,-0x174(%ebp)
    11c8:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    11ce:	89 85 a8 fe ff ff    	mov    %eax,-0x158(%ebp)
    11d4:	8d 83 8c e1 ff ff    	lea    -0x1e74(%ebx),%eax
    11da:	89 85 84 fe ff ff    	mov    %eax,-0x17c(%ebp)
    11e0:	83 ec 0c             	sub    $0xc,%esp
    11e3:	ff b5 8c fe ff ff    	pushl  -0x174(%ebp)
    11e9:	e8 42 fe ff ff       	call   1030 <printf@plt>
    11ee:	58                   	pop    %eax
    11ef:	ff b5 ac fe ff ff    	pushl  -0x154(%ebp)
    11f5:	e8 86 fe ff ff       	call   1080 <fflush@plt>
    11fa:	8b 85 a8 fe ff ff    	mov    -0x158(%ebp),%eax
    1200:	e8 bb 05 00 00       	call   17c0 <read_input.constprop.0>
    1205:	83 c4 10             	add    $0x10,%esp
    1208:	85 c0                	test   %eax,%eax
    120a:	75 34                	jne    1240 <main+0x100>
    120c:	83 ec 0c             	sub    $0xc,%esp
    120f:	8d 83 a7 e1 ff ff    	lea    -0x1e59(%ebx),%eax
    1215:	50                   	push   %eax
    1216:	e8 55 fe ff ff       	call   1070 <puts@plt>
    121b:	83 c4 10             	add    $0x10,%esp
    121e:	31 c0                	xor    %eax,%eax
    1220:	8b 55 e4             	mov    -0x1c(%ebp),%edx
    1223:	65 2b 15 14 00 00 00 	sub    %gs:0x14,%edx
    122a:	0f 85 86 03 00 00    	jne    15b6 <main+0x476>
    1230:	8d 65 f0             	lea    -0x10(%ebp),%esp
    1233:	59                   	pop    %ecx
    1234:	5b                   	pop    %ebx
    1235:	5e                   	pop    %esi
    1236:	5f                   	pop    %edi
    1237:	5d                   	pop    %ebp
    1238:	8d 61 fc             	lea    -0x4(%ecx),%esp
    123b:	c3                   	ret    
    123c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1240:	80 bd e4 fe ff ff 00 	cmpb   $0x0,-0x11c(%ebp)
    1247:	74 19                	je     1262 <main+0x122>
    1249:	8b bd a8 fe ff ff    	mov    -0x158(%ebp),%edi
    124f:	83 ec 0c             	sub    $0xc,%esp
    1252:	57                   	push   %edi
    1253:	e8 98 fe ff ff       	call   10f0 <strlen@plt>
    1258:	83 c4 10             	add    $0x10,%esp
    125b:	89 c6                	mov    %eax,%esi
    125d:	83 f8 07             	cmp    $0x7,%eax
    1260:	76 17                	jbe    1279 <main+0x139>
    1262:	83 ec 0c             	sub    $0xc,%esp
    1265:	8d 83 bd e0 ff ff    	lea    -0x1f43(%ebx),%eax
    126b:	50                   	push   %eax
    126c:	e8 ff fd ff ff       	call   1070 <puts@plt>
    1271:	83 c4 10             	add    $0x10,%esp
    1274:	e9 67 ff ff ff       	jmp    11e0 <main+0xa0>
    1279:	50                   	push   %eax
    127a:	50                   	push   %eax
    127b:	8d 83 b2 e0 ff ff    	lea    -0x1f4e(%ebx),%eax
    1281:	50                   	push   %eax
    1282:	57                   	push   %edi
    1283:	e8 48 fe ff ff       	call   10d0 <strspn@plt>
    1288:	83 c4 10             	add    $0x10,%esp
    128b:	39 c6                	cmp    %eax,%esi
    128d:	75 d3                	jne    1262 <main+0x122>
    128f:	57                   	push   %edi
    1290:	6a 0a                	push   $0xa
    1292:	6a 00                	push   $0x0
    1294:	ff b5 a8 fe ff ff    	pushl  -0x158(%ebp)
    129a:	e8 01 fe ff ff       	call   10a0 <strtoull@plt>
    129f:	89 d1                	mov    %edx,%ecx
    12a1:	89 c2                	mov    %eax,%edx
    12a3:	89 85 a0 fe ff ff    	mov    %eax,-0x160(%ebp)
    12a9:	b8 3f 42 0f 00       	mov    $0xf423f,%eax
    12ae:	83 c2 ff             	add    $0xffffffff,%edx
    12b1:	89 8d a4 fe ff ff    	mov    %ecx,-0x15c(%ebp)
    12b7:	83 d1 ff             	adc    $0xffffffff,%ecx
    12ba:	83 c4 10             	add    $0x10,%esp
    12bd:	39 d0                	cmp    %edx,%eax
    12bf:	b8 00 00 00 00       	mov    $0x0,%eax
    12c4:	19 c8                	sbb    %ecx,%eax
    12c6:	89 95 b0 fe ff ff    	mov    %edx,-0x150(%ebp)
    12cc:	89 8d b4 fe ff ff    	mov    %ecx,-0x14c(%ebp)
    12d2:	0f 82 ab 02 00 00    	jb     1583 <main+0x443>
    12d8:	83 ec 08             	sub    $0x8,%esp
    12db:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
    12e1:	50                   	push   %eax
    12e2:	6a 01                	push   $0x1
    12e4:	e8 27 fe ff ff       	call   1110 <__clock_gettime64@plt>
    12e9:	83 c4 10             	add    $0x10,%esp
    12ec:	85 c0                	test   %eax,%eax
    12ee:	0f 85 a6 02 00 00    	jne    159a <main+0x45a>
    12f4:	83 ec 08             	sub    $0x8,%esp
    12f7:	ff b5 a4 fe ff ff    	pushl  -0x15c(%ebp)
    12fd:	ff b5 a0 fe ff ff    	pushl  -0x160(%ebp)
    1303:	e8 98 05 00 00       	call   18a0 <compute_kernel>
    1308:	59                   	pop    %ecx
    1309:	5e                   	pop    %esi
    130a:	89 85 90 fe ff ff    	mov    %eax,-0x170(%ebp)
    1310:	8d 85 d4 fe ff ff    	lea    -0x12c(%ebp),%eax
    1316:	50                   	push   %eax
    1317:	6a 01                	push   $0x1
    1319:	89 95 94 fe ff ff    	mov    %edx,-0x16c(%ebp)
    131f:	e8 ec fd ff ff       	call   1110 <__clock_gettime64@plt>
    1324:	83 c4 10             	add    $0x10,%esp
    1327:	85 c0                	test   %eax,%eax
    1329:	0f 85 6b 02 00 00    	jne    159a <main+0x45a>
    132f:	bf 40 42 0f 00       	mov    $0xf4240,%edi
    1334:	8b 85 d4 fe ff ff    	mov    -0x12c(%ebp),%eax
    133a:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
    1340:	6a 00                	push   $0x0
    1342:	2b 85 c4 fe ff ff    	sub    -0x13c(%ebp),%eax
    1348:	1b 95 c8 fe ff ff    	sbb    -0x138(%ebp),%edx
    134e:	68 e8 03 00 00       	push   $0x3e8
    1353:	69 ca 40 42 0f 00    	imul   $0xf4240,%edx,%ecx
    1359:	f7 e7                	mul    %edi
    135b:	89 85 98 fe ff ff    	mov    %eax,-0x168(%ebp)
    1361:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
    1367:	89 95 9c fe ff ff    	mov    %edx,-0x164(%ebp)
    136d:	01 8d 9c fe ff ff    	add    %ecx,-0x164(%ebp)
    1373:	89 c1                	mov    %eax,%ecx
    1375:	89 c6                	mov    %eax,%esi
    1377:	c1 f9 1f             	sar    $0x1f,%ecx
    137a:	89 cf                	mov    %ecx,%edi
    137c:	8b 8d cc fe ff ff    	mov    -0x134(%ebp),%ecx
    1382:	89 ca                	mov    %ecx,%edx
    1384:	c1 f9 1f             	sar    $0x1f,%ecx
    1387:	29 d6                	sub    %edx,%esi
    1389:	19 cf                	sbb    %ecx,%edi
    138b:	57                   	push   %edi
    138c:	56                   	push   %esi
    138d:	e8 7e 05 00 00       	call   1910 <__divdi3>
    1392:	8b b5 98 fe ff ff    	mov    -0x168(%ebp),%esi
    1398:	8b bd 9c fe ff ff    	mov    -0x164(%ebp),%edi
    139e:	83 c4 10             	add    $0x10,%esp
    13a1:	01 c6                	add    %eax,%esi
    13a3:	11 d7                	adc    %edx,%edi
    13a5:	8b 95 b4 fe ff ff    	mov    -0x14c(%ebp),%edx
    13ab:	89 b5 98 fe ff ff    	mov    %esi,-0x168(%ebp)
    13b1:	8b b5 a0 fe ff ff    	mov    -0x160(%ebp),%esi
    13b7:	89 bd 9c fe ff ff    	mov    %edi,-0x164(%ebp)
    13bd:	89 d1                	mov    %edx,%ecx
    13bf:	8b bd a4 fe ff ff    	mov    -0x15c(%ebp),%edi
    13c5:	0f af ce             	imul   %esi,%ecx
    13c8:	89 8d 88 fe ff ff    	mov    %ecx,-0x178(%ebp)
    13ce:	8b 8d b0 fe ff ff    	mov    -0x150(%ebp),%ecx
    13d4:	0f af cf             	imul   %edi,%ecx
    13d7:	89 c8                	mov    %ecx,%eax
    13d9:	8b 8d 88 fe ff ff    	mov    -0x178(%ebp),%ecx
    13df:	01 c1                	add    %eax,%ecx
    13e1:	8b 85 b0 fe ff ff    	mov    -0x150(%ebp),%eax
    13e7:	f7 e6                	mul    %esi
    13e9:	01 ca                	add    %ecx,%edx
    13eb:	89 c6                	mov    %eax,%esi
    13ed:	8b 8d 94 fe ff ff    	mov    -0x16c(%ebp),%ecx
    13f3:	89 d7                	mov    %edx,%edi
    13f5:	8b 95 90 fe ff ff    	mov    -0x170(%ebp),%edx
    13fb:	0f ac fe 01          	shrd   $0x1,%edi,%esi
    13ff:	d1 ef                	shr    %edi
    1401:	89 d0                	mov    %edx,%eax
    1403:	31 f9                	xor    %edi,%ecx
    1405:	8d 93 73 e0 ff ff    	lea    -0x1f8d(%ebx),%edx
    140b:	31 f0                	xor    %esi,%eax
    140d:	09 c1                	or     %eax,%ecx
    140f:	74 06                	je     1417 <main+0x2d7>
    1411:	8d 93 78 e0 ff ff    	lea    -0x1f88(%ebx),%edx
    1417:	83 ec 0c             	sub    $0xc,%esp
    141a:	8d 83 fc e0 ff ff    	lea    -0x1f04(%ebx),%eax
    1420:	89 95 b0 fe ff ff    	mov    %edx,-0x150(%ebp)
    1426:	50                   	push   %eax
    1427:	e8 44 fc ff ff       	call   1070 <puts@plt>
    142c:	83 c4 0c             	add    $0xc,%esp
    142f:	8d 83 18 e1 ff ff    	lea    -0x1ee8(%ebx),%eax
    1435:	ff b5 a4 fe ff ff    	pushl  -0x15c(%ebp)
    143b:	ff b5 a0 fe ff ff    	pushl  -0x160(%ebp)
    1441:	50                   	push   %eax
    1442:	e8 e9 fb ff ff       	call   1030 <printf@plt>
    1447:	83 c4 0c             	add    $0xc,%esp
    144a:	8d 83 2a e1 ff ff    	lea    -0x1ed6(%ebx),%eax
    1450:	ff b5 94 fe ff ff    	pushl  -0x16c(%ebp)
    1456:	ff b5 90 fe ff ff    	pushl  -0x170(%ebp)
    145c:	50                   	push   %eax
    145d:	e8 ce fb ff ff       	call   1030 <printf@plt>
    1462:	83 c4 0c             	add    $0xc,%esp
    1465:	8d 83 3e e1 ff ff    	lea    -0x1ec2(%ebx),%eax
    146b:	57                   	push   %edi
    146c:	56                   	push   %esi
    146d:	50                   	push   %eax
    146e:	e8 bd fb ff ff       	call   1030 <printf@plt>
    1473:	8b b5 98 fe ff ff    	mov    -0x168(%ebp),%esi
    1479:	83 c4 0c             	add    $0xc,%esp
    147c:	8b bd 9c fe ff ff    	mov    -0x164(%ebp),%edi
    1482:	8d 83 52 e1 ff ff    	lea    -0x1eae(%ebx),%eax
    1488:	57                   	push   %edi
    1489:	56                   	push   %esi
    148a:	50                   	push   %eax
    148b:	e8 a0 fb ff ff       	call   1030 <printf@plt>
    1490:	58                   	pop    %eax
    1491:	5a                   	pop    %edx
    1492:	8d 83 6b e1 ff ff    	lea    -0x1e95(%ebx),%eax
    1498:	8b 95 b0 fe ff ff    	mov    -0x150(%ebp),%edx
    149e:	52                   	push   %edx
    149f:	50                   	push   %eax
    14a0:	e8 8b fb ff ff       	call   1030 <printf@plt>
    14a5:	83 c4 10             	add    $0x10,%esp
    14a8:	85 ff                	test   %edi,%edi
    14aa:	0f 88 bc 00 00 00    	js     156c <main+0x42c>
    14b0:	8d 83 8e e1 ff ff    	lea    -0x1e72(%ebx),%eax
    14b6:	8d bb 7b e1 ff ff    	lea    -0x1e85(%ebx),%edi
    14bc:	89 85 b0 fe ff ff    	mov    %eax,-0x150(%ebp)
    14c2:	8d b5 64 ff ff ff    	lea    -0x9c(%ebp),%esi
    14c8:	83 ec 0c             	sub    $0xc,%esp
    14cb:	57                   	push   %edi
    14cc:	e8 5f fb ff ff       	call   1030 <printf@plt>
    14d1:	58                   	pop    %eax
    14d2:	ff b5 ac fe ff ff    	pushl  -0x154(%ebp)
    14d8:	e8 a3 fb ff ff       	call   1080 <fflush@plt>
    14dd:	89 f0                	mov    %esi,%eax
    14df:	e8 dc 02 00 00       	call   17c0 <read_input.constprop.0>
    14e4:	83 c4 10             	add    $0x10,%esp
    14e7:	85 c0                	test   %eax,%eax
    14e9:	0f 84 1d fd ff ff    	je     120c <main+0xcc>
    14ef:	50                   	push   %eax
    14f0:	50                   	push   %eax
    14f1:	ff b5 84 fe ff ff    	pushl  -0x17c(%ebp)
    14f7:	56                   	push   %esi
    14f8:	e8 c3 fb ff ff       	call   10c0 <strcmp@plt>
    14fd:	83 c4 10             	add    $0x10,%esp
    1500:	85 c0                	test   %eax,%eax
    1502:	0f 84 d8 fc ff ff    	je     11e0 <main+0xa0>
    1508:	51                   	push   %ecx
    1509:	51                   	push   %ecx
    150a:	ff b5 b0 fe ff ff    	pushl  -0x150(%ebp)
    1510:	56                   	push   %esi
    1511:	e8 aa fb ff ff       	call   10c0 <strcmp@plt>
    1516:	83 c4 10             	add    $0x10,%esp
    1519:	85 c0                	test   %eax,%eax
    151b:	0f 84 bf fc ff ff    	je     11e0 <main+0xa0>
    1521:	8d 83 a1 e0 ff ff    	lea    -0x1f5f(%ebx),%eax
    1527:	52                   	push   %edx
    1528:	52                   	push   %edx
    1529:	50                   	push   %eax
    152a:	56                   	push   %esi
    152b:	e8 90 fb ff ff       	call   10c0 <strcmp@plt>
    1530:	83 c4 10             	add    $0x10,%esp
    1533:	85 c0                	test   %eax,%eax
    1535:	0f 84 d1 fc ff ff    	je     120c <main+0xcc>
    153b:	50                   	push   %eax
    153c:	50                   	push   %eax
    153d:	8d 83 90 e1 ff ff    	lea    -0x1e70(%ebx),%eax
    1543:	50                   	push   %eax
    1544:	56                   	push   %esi
    1545:	e8 76 fb ff ff       	call   10c0 <strcmp@plt>
    154a:	83 c4 10             	add    $0x10,%esp
    154d:	85 c0                	test   %eax,%eax
    154f:	0f 84 b7 fc ff ff    	je     120c <main+0xcc>
    1555:	83 ec 0c             	sub    $0xc,%esp
    1558:	8d 83 92 e1 ff ff    	lea    -0x1e6e(%ebx),%eax
    155e:	50                   	push   %eax
    155f:	e8 0c fb ff ff       	call   1070 <puts@plt>
    1564:	83 c4 10             	add    $0x10,%esp
    1567:	e9 5c ff ff ff       	jmp    14c8 <main+0x388>
    156c:	83 ec 0c             	sub    $0xc,%esp
    156f:	8d 83 fc e1 ff ff    	lea    -0x1e04(%ebx),%eax
    1575:	50                   	push   %eax
    1576:	e8 f5 fa ff ff       	call   1070 <puts@plt>
    157b:	83 c4 10             	add    $0x10,%esp
    157e:	e9 2d ff ff ff       	jmp    14b0 <main+0x370>
    1583:	83 ec 0c             	sub    $0xc,%esp
    1586:	8d 83 d3 e0 ff ff    	lea    -0x1f2d(%ebx),%eax
    158c:	50                   	push   %eax
    158d:	e8 de fa ff ff       	call   1070 <puts@plt>
    1592:	83 c4 10             	add    $0x10,%esp
    1595:	e9 46 fc ff ff       	jmp    11e0 <main+0xa0>
    159a:	83 ec 0c             	sub    $0xc,%esp
    159d:	8d 83 ee e0 ff ff    	lea    -0x1f12(%ebx),%eax
    15a3:	50                   	push   %eax
    15a4:	e8 b7 fa ff ff       	call   1060 <perror@plt>
    15a9:	83 c4 10             	add    $0x10,%esp
    15ac:	b8 01 00 00 00       	mov    $0x1,%eax
    15b1:	e9 6a fc ff ff       	jmp    1220 <main+0xe0>
    15b6:	e8 33 03 00 00       	call   18ee <__stack_chk_fail_local>

000015bb <_start>:
    15bb:	31 ed                	xor    %ebp,%ebp
    15bd:	89 e0                	mov    %esp,%eax
    15bf:	83 e4 f0             	and    $0xfffffff0,%esp
    15c2:	50                   	push   %eax
    15c3:	50                   	push   %eax
    15c4:	e8 00 00 00 00       	call   15c9 <_start+0xe>
    15c9:	81 04 24 07 29 00 00 	addl   $0x2907,(%esp)
    15d0:	50                   	push   %eax
    15d1:	e8 00 00 00 00       	call   15d6 <_start_c>

000015d6 <_start_c>:
    15d6:	53                   	push   %ebx
    15d7:	e8 31 00 00 00       	call   160d <__x86.get_pc_thunk.bx>
    15dc:	81 c3 b4 29 00 00    	add    $0x29b4,%ebx
    15e2:	83 ec 10             	sub    $0x10,%esp
    15e5:	8b 44 24 18          	mov    0x18(%esp),%eax
    15e9:	6a 00                	push   $0x0
    15eb:	8d 50 04             	lea    0x4(%eax),%edx
    15ee:	ff b3 6c 00 00 00    	pushl  0x6c(%ebx)
    15f4:	ff b3 50 00 00 00    	pushl  0x50(%ebx)
    15fa:	52                   	push   %edx
    15fb:	ff 30                	pushl  (%eax)
    15fd:	ff b3 68 00 00 00    	pushl  0x68(%ebx)
    1603:	e8 d8 fa ff ff       	call   10e0 <__libc_start_main@plt>
    1608:	83 c4 28             	add    $0x28,%esp
    160b:	5b                   	pop    %ebx
    160c:	c3                   	ret    

0000160d <__x86.get_pc_thunk.bx>:
    160d:	8b 1c 24             	mov    (%esp),%ebx
    1610:	c3                   	ret    
    1611:	66 90                	xchg   %ax,%ax
    1613:	66 90                	xchg   %ax,%ax
    1615:	66 90                	xchg   %ax,%ax
    1617:	66 90                	xchg   %ax,%ax
    1619:	66 90                	xchg   %ax,%ax
    161b:	66 90                	xchg   %ax,%ax
    161d:	66 90                	xchg   %ax,%ax
    161f:	90                   	nop

00001620 <deregister_tm_clones>:
    1620:	e8 85 01 00 00       	call   17aa <__x86.get_pc_thunk.dx>
    1625:	81 c2 6b 29 00 00    	add    $0x296b,%edx
    162b:	8d 8a 74 00 00 00    	lea    0x74(%edx),%ecx
    1631:	8d 82 74 00 00 00    	lea    0x74(%edx),%eax
    1637:	39 c8                	cmp    %ecx,%eax
    1639:	74 1d                	je     1658 <deregister_tm_clones+0x38>
    163b:	8b 82 64 00 00 00    	mov    0x64(%edx),%eax
    1641:	85 c0                	test   %eax,%eax
    1643:	74 13                	je     1658 <deregister_tm_clones+0x38>
    1645:	55                   	push   %ebp
    1646:	89 e5                	mov    %esp,%ebp
    1648:	83 ec 14             	sub    $0x14,%esp
    164b:	51                   	push   %ecx
    164c:	ff d0                	call   *%eax
    164e:	83 c4 10             	add    $0x10,%esp
    1651:	c9                   	leave  
    1652:	c3                   	ret    
    1653:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1657:	90                   	nop
    1658:	c3                   	ret    
    1659:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00001660 <register_tm_clones>:
    1660:	e8 45 01 00 00       	call   17aa <__x86.get_pc_thunk.dx>
    1665:	81 c2 2b 29 00 00    	add    $0x292b,%edx
    166b:	55                   	push   %ebp
    166c:	89 e5                	mov    %esp,%ebp
    166e:	53                   	push   %ebx
    166f:	8d 8a 74 00 00 00    	lea    0x74(%edx),%ecx
    1675:	8d 82 74 00 00 00    	lea    0x74(%edx),%eax
    167b:	83 ec 04             	sub    $0x4,%esp
    167e:	29 c8                	sub    %ecx,%eax
    1680:	89 c3                	mov    %eax,%ebx
    1682:	c1 e8 1f             	shr    $0x1f,%eax
    1685:	c1 fb 02             	sar    $0x2,%ebx
    1688:	01 d8                	add    %ebx,%eax
    168a:	d1 f8                	sar    %eax
    168c:	74 14                	je     16a2 <register_tm_clones+0x42>
    168e:	8b 92 58 00 00 00    	mov    0x58(%edx),%edx
    1694:	85 d2                	test   %edx,%edx
    1696:	74 0a                	je     16a2 <register_tm_clones+0x42>
    1698:	83 ec 08             	sub    $0x8,%esp
    169b:	50                   	push   %eax
    169c:	51                   	push   %ecx
    169d:	ff d2                	call   *%edx
    169f:	83 c4 10             	add    $0x10,%esp
    16a2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    16a5:	c9                   	leave  
    16a6:	c3                   	ret    
    16a7:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    16ae:	66 90                	xchg   %ax,%ax

000016b0 <__do_global_dtors_aux>:
    16b0:	55                   	push   %ebp
    16b1:	89 e5                	mov    %esp,%ebp
    16b3:	57                   	push   %edi
    16b4:	e8 f5 00 00 00       	call   17ae <__x86.get_pc_thunk.di>
    16b9:	81 c7 d7 28 00 00    	add    $0x28d7,%edi
    16bf:	56                   	push   %esi
    16c0:	53                   	push   %ebx
    16c1:	83 ec 0c             	sub    $0xc,%esp
    16c4:	80 bf 74 00 00 00 00 	cmpb   $0x0,0x74(%edi)
    16cb:	0f 85 7f 00 00 00    	jne    1750 <__do_global_dtors_aux+0xa0>
    16d1:	8b 97 4c 00 00 00    	mov    0x4c(%edi),%edx
    16d7:	85 d2                	test   %edx,%edx
    16d9:	74 13                	je     16ee <__do_global_dtors_aux+0x3e>
    16db:	83 ec 0c             	sub    $0xc,%esp
    16de:	ff b7 70 00 00 00    	pushl  0x70(%edi)
    16e4:	89 fb                	mov    %edi,%ebx
    16e6:	e8 35 fa ff ff       	call   1120 <__cxa_finalize@plt>
    16eb:	83 c4 10             	add    $0x10,%esp
    16ee:	8d b7 38 ff ff ff    	lea    -0xc8(%edi),%esi
    16f4:	8d 9f 3c ff ff ff    	lea    -0xc4(%edi),%ebx
    16fa:	8b 87 78 00 00 00    	mov    0x78(%edi),%eax
    1700:	29 f3                	sub    %esi,%ebx
    1702:	c1 fb 02             	sar    $0x2,%ebx
    1705:	83 eb 01             	sub    $0x1,%ebx
    1708:	39 d8                	cmp    %ebx,%eax
    170a:	73 1a                	jae    1726 <__do_global_dtors_aux+0x76>
    170c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1710:	83 c0 01             	add    $0x1,%eax
    1713:	89 87 78 00 00 00    	mov    %eax,0x78(%edi)
    1719:	ff 14 86             	call   *(%esi,%eax,4)
    171c:	8b 87 78 00 00 00    	mov    0x78(%edi),%eax
    1722:	39 d8                	cmp    %ebx,%eax
    1724:	72 ea                	jb     1710 <__do_global_dtors_aux+0x60>
    1726:	e8 f5 fe ff ff       	call   1620 <deregister_tm_clones>
    172b:	8b 87 60 00 00 00    	mov    0x60(%edi),%eax
    1731:	85 c0                	test   %eax,%eax
    1733:	74 14                	je     1749 <__do_global_dtors_aux+0x99>
    1735:	83 ec 0c             	sub    $0xc,%esp
    1738:	8d 87 b8 e2 ff ff    	lea    -0x1d48(%edi),%eax
    173e:	89 fb                	mov    %edi,%ebx
    1740:	50                   	push   %eax
    1741:	e8 ea f9 ff ff       	call   1130 <__deregister_frame_info_bases@plt>
    1746:	83 c4 10             	add    $0x10,%esp
    1749:	c6 87 74 00 00 00 01 	movb   $0x1,0x74(%edi)
    1750:	8d 65 f4             	lea    -0xc(%ebp),%esp
    1753:	5b                   	pop    %ebx
    1754:	5e                   	pop    %esi
    1755:	5f                   	pop    %edi
    1756:	5d                   	pop    %ebp
    1757:	c3                   	ret    
    1758:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    175f:	90                   	nop

00001760 <frame_dummy>:
    1760:	55                   	push   %ebp
    1761:	e8 00 00 00 00       	call   1766 <frame_dummy+0x6>
    1766:	5a                   	pop    %edx
    1767:	81 c2 2a 28 00 00    	add    $0x282a,%edx
    176d:	89 e5                	mov    %esp,%ebp
    176f:	53                   	push   %ebx
    1770:	e8 98 fe ff ff       	call   160d <__x86.get_pc_thunk.bx>
    1775:	81 c3 1b 28 00 00    	add    $0x281b,%ebx
    177b:	83 ec 04             	sub    $0x4,%esp
    177e:	8b 83 54 00 00 00    	mov    0x54(%ebx),%eax
    1784:	85 c0                	test   %eax,%eax
    1786:	74 19                	je     17a1 <frame_dummy+0x41>
    1788:	8d 83 7c 00 00 00    	lea    0x7c(%ebx),%eax
    178e:	52                   	push   %edx
    178f:	6a 00                	push   $0x0
    1791:	50                   	push   %eax
    1792:	8d 83 b8 e2 ff ff    	lea    -0x1d48(%ebx),%eax
    1798:	50                   	push   %eax
    1799:	e8 8a f9 ff ff       	call   1128 <__register_frame_info_bases@plt>
    179e:	83 c4 10             	add    $0x10,%esp
    17a1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    17a4:	c9                   	leave  
    17a5:	e9 b6 fe ff ff       	jmp    1660 <register_tm_clones>

000017aa <__x86.get_pc_thunk.dx>:
    17aa:	8b 14 24             	mov    (%esp),%edx
    17ad:	c3                   	ret    

000017ae <__x86.get_pc_thunk.di>:
    17ae:	8b 3c 24             	mov    (%esp),%edi
    17b1:	c3                   	ret    
    17b2:	66 90                	xchg   %ax,%ax
    17b4:	66 90                	xchg   %ax,%ax
    17b6:	66 90                	xchg   %ax,%ax
    17b8:	66 90                	xchg   %ax,%ax
    17ba:	66 90                	xchg   %ax,%ax
    17bc:	66 90                	xchg   %ax,%ax
    17be:	66 90                	xchg   %ax,%ax

000017c0 <read_input.constprop.0>:
    17c0:	57                   	push   %edi
    17c1:	56                   	push   %esi
    17c2:	89 c6                	mov    %eax,%esi
    17c4:	53                   	push   %ebx
    17c5:	e8 43 fe ff ff       	call   160d <__x86.get_pc_thunk.bx>
    17ca:	81 c3 c6 27 00 00    	add    $0x27c6,%ebx
    17d0:	83 ec 04             	sub    $0x4,%esp
    17d3:	8b 83 5c 00 00 00    	mov    0x5c(%ebx),%eax
    17d9:	ff 30                	pushl  (%eax)
    17db:	68 80 00 00 00       	push   $0x80
    17e0:	56                   	push   %esi
    17e1:	e8 6a f8 ff ff       	call   1050 <fgets@plt>
    17e6:	83 c4 10             	add    $0x10,%esp
    17e9:	85 c0                	test   %eax,%eax
    17eb:	0f 84 9f 00 00 00    	je     1890 <read_input.constprop.0+0xd0>
    17f1:	83 ec 08             	sub    $0x8,%esp
    17f4:	6a 0a                	push   $0xa
    17f6:	56                   	push   %esi
    17f7:	e8 04 f9 ff ff       	call   1100 <strchr@plt>
    17fc:	83 c4 10             	add    $0x10,%esp
    17ff:	85 c0                	test   %eax,%eax
    1801:	74 5a                	je     185d <read_input.constprop.0+0x9d>
    1803:	c6 00 00             	movb   $0x0,(%eax)
    1806:	83 ec 08             	sub    $0x8,%esp
    1809:	8d 83 70 e0 ff ff    	lea    -0x1f90(%ebx),%eax
    180f:	50                   	push   %eax
    1810:	56                   	push   %esi
    1811:	e8 ba f8 ff ff       	call   10d0 <strspn@plt>
    1816:	83 c4 10             	add    $0x10,%esp
    1819:	85 c0                	test   %eax,%eax
    181b:	75 53                	jne    1870 <read_input.constprop.0+0xb0>
    181d:	83 ec 0c             	sub    $0xc,%esp
    1820:	56                   	push   %esi
    1821:	e8 ca f8 ff ff       	call   10f0 <strlen@plt>
    1826:	83 c4 10             	add    $0x10,%esp
    1829:	85 c0                	test   %eax,%eax
    182b:	75 0b                	jne    1838 <read_input.constprop.0+0x78>
    182d:	eb 1a                	jmp    1849 <read_input.constprop.0+0x89>
    182f:	90                   	nop
    1830:	c6 04 06 00          	movb   $0x0,(%esi,%eax,1)
    1834:	85 c0                	test   %eax,%eax
    1836:	74 11                	je     1849 <read_input.constprop.0+0x89>
    1838:	83 e8 01             	sub    $0x1,%eax
    183b:	0f b6 14 06          	movzbl (%esi,%eax,1),%edx
    183f:	80 fa 20             	cmp    $0x20,%dl
    1842:	74 ec                	je     1830 <read_input.constprop.0+0x70>
    1844:	80 fa 09             	cmp    $0x9,%dl
    1847:	74 e7                	je     1830 <read_input.constprop.0+0x70>
    1849:	5b                   	pop    %ebx
    184a:	b8 01 00 00 00       	mov    $0x1,%eax
    184f:	5e                   	pop    %esi
    1850:	5f                   	pop    %edi
    1851:	c3                   	ret    
    1852:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    1858:	83 f8 0a             	cmp    $0xa,%eax
    185b:	74 0a                	je     1867 <read_input.constprop.0+0xa7>
    185d:	e8 4e f8 ff ff       	call   10b0 <getchar@plt>
    1862:	83 f8 ff             	cmp    $0xffffffff,%eax
    1865:	75 f1                	jne    1858 <read_input.constprop.0+0x98>
    1867:	c6 06 00             	movb   $0x0,(%esi)
    186a:	eb 9a                	jmp    1806 <read_input.constprop.0+0x46>
    186c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1870:	8d 3c 06             	lea    (%esi,%eax,1),%edi
    1873:	83 ec 0c             	sub    $0xc,%esp
    1876:	57                   	push   %edi
    1877:	e8 74 f8 ff ff       	call   10f0 <strlen@plt>
    187c:	83 c4 0c             	add    $0xc,%esp
    187f:	83 c0 01             	add    $0x1,%eax
    1882:	50                   	push   %eax
    1883:	57                   	push   %edi
    1884:	56                   	push   %esi
    1885:	e8 b6 f7 ff ff       	call   1040 <memmove@plt>
    188a:	83 c4 10             	add    $0x10,%esp
    188d:	eb 8e                	jmp    181d <read_input.constprop.0+0x5d>
    188f:	90                   	nop
    1890:	5b                   	pop    %ebx
    1891:	31 c0                	xor    %eax,%eax
    1893:	5e                   	pop    %esi
    1894:	5f                   	pop    %edi
    1895:	c3                   	ret    
    1896:	66 90                	xchg   %ax,%ax
    1898:	66 90                	xchg   %ax,%ax
    189a:	66 90                	xchg   %ax,%ax
    189c:	66 90                	xchg   %ax,%ax
    189e:	66 90                	xchg   %ax,%ax

000018a0 <compute_kernel>:
    18a0:	55                   	push   %ebp
    18a1:	57                   	push   %edi
    18a2:	56                   	push   %esi
    18a3:	53                   	push   %ebx
    18a4:	83 ec 0c             	sub    $0xc,%esp
    18a7:	8b 44 24 24          	mov    0x24(%esp),%eax
    18ab:	8b 6c 24 20          	mov    0x20(%esp),%ebp
    18af:	89 44 24 04          	mov    %eax,0x4(%esp)
    18b3:	09 e8                	or     %ebp,%eax
    18b5:	74 29                	je     18e0 <compute_kernel+0x40>
    18b7:	31 c9                	xor    %ecx,%ecx
    18b9:	31 db                	xor    %ebx,%ebx
    18bb:	31 c0                	xor    %eax,%eax
    18bd:	31 d2                	xor    %edx,%edx
    18bf:	90                   	nop
    18c0:	01 c8                	add    %ecx,%eax
    18c2:	8b 7c 24 04          	mov    0x4(%esp),%edi
    18c6:	89 ee                	mov    %ebp,%esi
    18c8:	11 da                	adc    %ebx,%edx
    18ca:	83 c1 01             	add    $0x1,%ecx
    18cd:	83 d3 00             	adc    $0x0,%ebx
    18d0:	31 ce                	xor    %ecx,%esi
    18d2:	31 df                	xor    %ebx,%edi
    18d4:	09 f7                	or     %esi,%edi
    18d6:	75 e8                	jne    18c0 <compute_kernel+0x20>
    18d8:	83 c4 0c             	add    $0xc,%esp
    18db:	5b                   	pop    %ebx
    18dc:	5e                   	pop    %esi
    18dd:	5f                   	pop    %edi
    18de:	5d                   	pop    %ebp
    18df:	c3                   	ret    
    18e0:	8b 54 24 04          	mov    0x4(%esp),%edx
    18e4:	83 c4 0c             	add    $0xc,%esp
    18e7:	89 e8                	mov    %ebp,%eax
    18e9:	5b                   	pop    %ebx
    18ea:	5e                   	pop    %esi
    18eb:	5f                   	pop    %edi
    18ec:	5d                   	pop    %ebp
    18ed:	c3                   	ret    

000018ee <__stack_chk_fail_local>:
    18ee:	53                   	push   %ebx
    18ef:	e8 19 fd ff ff       	call   160d <__x86.get_pc_thunk.bx>
    18f4:	81 c3 9c 26 00 00    	add    $0x269c,%ebx
    18fa:	83 ec 08             	sub    $0x8,%esp
    18fd:	e8 8e f7 ff ff       	call   1090 <__stack_chk_fail@plt>
    1902:	83 c4 08             	add    $0x8,%esp
    1905:	5b                   	pop    %ebx
    1906:	c3                   	ret    
    1907:	66 90                	xchg   %ax,%ax
    1909:	66 90                	xchg   %ax,%ax
    190b:	66 90                	xchg   %ax,%ax
    190d:	66 90                	xchg   %ax,%ax
    190f:	90                   	nop

00001910 <__divdi3>:
    1910:	55                   	push   %ebp
    1911:	57                   	push   %edi
    1912:	56                   	push   %esi
    1913:	53                   	push   %ebx
    1914:	83 ec 1c             	sub    $0x1c,%esp
    1917:	8b 5c 24 34          	mov    0x34(%esp),%ebx
    191b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
    191f:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
    1926:	00 
    1927:	8b 44 24 38          	mov    0x38(%esp),%eax
    192b:	8b 54 24 3c          	mov    0x3c(%esp),%edx
    192f:	89 0c 24             	mov    %ecx,(%esp)
    1932:	89 dd                	mov    %ebx,%ebp
    1934:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    1938:	85 db                	test   %ebx,%ebx
    193a:	79 18                	jns    1954 <__divdi3+0x44>
    193c:	f7 d9                	neg    %ecx
    193e:	c7 44 24 08 ff ff ff 	movl   $0xffffffff,0x8(%esp)
    1945:	ff 
    1946:	83 d3 00             	adc    $0x0,%ebx
    1949:	89 0c 24             	mov    %ecx,(%esp)
    194c:	f7 db                	neg    %ebx
    194e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    1952:	89 dd                	mov    %ebx,%ebp
    1954:	89 d3                	mov    %edx,%ebx
    1956:	85 d2                	test   %edx,%edx
    1958:	79 0d                	jns    1967 <__divdi3+0x57>
    195a:	f7 d8                	neg    %eax
    195c:	f7 54 24 08          	notl   0x8(%esp)
    1960:	83 d2 00             	adc    $0x0,%edx
    1963:	f7 da                	neg    %edx
    1965:	89 d3                	mov    %edx,%ebx
    1967:	89 c7                	mov    %eax,%edi
    1969:	8b 04 24             	mov    (%esp),%eax
    196c:	85 db                	test   %ebx,%ebx
    196e:	75 10                	jne    1980 <__divdi3+0x70>
    1970:	39 ef                	cmp    %ebp,%edi
    1972:	76 54                	jbe    19c8 <__divdi3+0xb8>
    1974:	89 ea                	mov    %ebp,%edx
    1976:	31 f6                	xor    %esi,%esi
    1978:	f7 f7                	div    %edi
    197a:	89 c1                	mov    %eax,%ecx
    197c:	eb 0a                	jmp    1988 <__divdi3+0x78>
    197e:	66 90                	xchg   %ax,%ax
    1980:	39 eb                	cmp    %ebp,%ebx
    1982:	76 24                	jbe    19a8 <__divdi3+0x98>
    1984:	31 f6                	xor    %esi,%esi
    1986:	31 c9                	xor    %ecx,%ecx
    1988:	89 c8                	mov    %ecx,%eax
    198a:	8b 4c 24 08          	mov    0x8(%esp),%ecx
    198e:	89 f2                	mov    %esi,%edx
    1990:	85 c9                	test   %ecx,%ecx
    1992:	74 07                	je     199b <__divdi3+0x8b>
    1994:	f7 d8                	neg    %eax
    1996:	83 d2 00             	adc    $0x0,%edx
    1999:	f7 da                	neg    %edx
    199b:	83 c4 1c             	add    $0x1c,%esp
    199e:	5b                   	pop    %ebx
    199f:	5e                   	pop    %esi
    19a0:	5f                   	pop    %edi
    19a1:	5d                   	pop    %ebp
    19a2:	c3                   	ret    
    19a3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    19a7:	90                   	nop
    19a8:	0f bd f3             	bsr    %ebx,%esi
    19ab:	83 f6 1f             	xor    $0x1f,%esi
    19ae:	75 40                	jne    19f0 <__divdi3+0xe0>
    19b0:	39 eb                	cmp    %ebp,%ebx
    19b2:	72 07                	jb     19bb <__divdi3+0xab>
    19b4:	31 c9                	xor    %ecx,%ecx
    19b6:	3b 3c 24             	cmp    (%esp),%edi
    19b9:	77 cd                	ja     1988 <__divdi3+0x78>
    19bb:	b9 01 00 00 00       	mov    $0x1,%ecx
    19c0:	eb c6                	jmp    1988 <__divdi3+0x78>
    19c2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    19c8:	85 ff                	test   %edi,%edi
    19ca:	75 0b                	jne    19d7 <__divdi3+0xc7>
    19cc:	b8 01 00 00 00       	mov    $0x1,%eax
    19d1:	31 d2                	xor    %edx,%edx
    19d3:	f7 f3                	div    %ebx
    19d5:	89 c7                	mov    %eax,%edi
    19d7:	31 d2                	xor    %edx,%edx
    19d9:	89 e8                	mov    %ebp,%eax
    19db:	f7 f7                	div    %edi
    19dd:	89 c6                	mov    %eax,%esi
    19df:	8b 04 24             	mov    (%esp),%eax
    19e2:	f7 f7                	div    %edi
    19e4:	89 c1                	mov    %eax,%ecx
    19e6:	eb a0                	jmp    1988 <__divdi3+0x78>
    19e8:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    19ef:	90                   	nop
    19f0:	b8 20 00 00 00       	mov    $0x20,%eax
    19f5:	89 f1                	mov    %esi,%ecx
    19f7:	89 fa                	mov    %edi,%edx
    19f9:	29 f0                	sub    %esi,%eax
    19fb:	d3 e3                	shl    %cl,%ebx
    19fd:	89 c1                	mov    %eax,%ecx
    19ff:	d3 ea                	shr    %cl,%edx
    1a01:	89 f1                	mov    %esi,%ecx
    1a03:	09 da                	or     %ebx,%edx
    1a05:	d3 e7                	shl    %cl,%edi
    1a07:	89 eb                	mov    %ebp,%ebx
    1a09:	89 c1                	mov    %eax,%ecx
    1a0b:	d3 eb                	shr    %cl,%ebx
    1a0d:	89 54 24 0c          	mov    %edx,0xc(%esp)
    1a11:	89 f1                	mov    %esi,%ecx
    1a13:	8b 14 24             	mov    (%esp),%edx
    1a16:	d3 e5                	shl    %cl,%ebp
    1a18:	89 c1                	mov    %eax,%ecx
    1a1a:	d3 ea                	shr    %cl,%edx
    1a1c:	09 d5                	or     %edx,%ebp
    1a1e:	89 da                	mov    %ebx,%edx
    1a20:	89 e8                	mov    %ebp,%eax
    1a22:	f7 74 24 0c          	divl   0xc(%esp)
    1a26:	89 d3                	mov    %edx,%ebx
    1a28:	89 c5                	mov    %eax,%ebp
    1a2a:	f7 e7                	mul    %edi
    1a2c:	39 d3                	cmp    %edx,%ebx
    1a2e:	72 20                	jb     1a50 <__divdi3+0x140>
    1a30:	8b 3c 24             	mov    (%esp),%edi
    1a33:	89 f1                	mov    %esi,%ecx
    1a35:	d3 e7                	shl    %cl,%edi
    1a37:	39 c7                	cmp    %eax,%edi
    1a39:	73 04                	jae    1a3f <__divdi3+0x12f>
    1a3b:	39 d3                	cmp    %edx,%ebx
    1a3d:	74 11                	je     1a50 <__divdi3+0x140>
    1a3f:	89 e9                	mov    %ebp,%ecx
    1a41:	31 f6                	xor    %esi,%esi
    1a43:	e9 40 ff ff ff       	jmp    1988 <__divdi3+0x78>
    1a48:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    1a4f:	90                   	nop
    1a50:	8d 4d ff             	lea    -0x1(%ebp),%ecx
    1a53:	31 f6                	xor    %esi,%esi
    1a55:	e9 2e ff ff ff       	jmp    1988 <__divdi3+0x78>
    1a5a:	66 90                	xchg   %ax,%ax
    1a5c:	66 90                	xchg   %ax,%ax
    1a5e:	66 90                	xchg   %ax,%ax

00001a60 <__do_global_ctors_aux>:
    1a60:	e8 45 fd ff ff       	call   17aa <__x86.get_pc_thunk.dx>
    1a65:	81 c2 2b 25 00 00    	add    $0x252b,%edx
    1a6b:	8b 82 30 ff ff ff    	mov    -0xd0(%edx),%eax
    1a71:	83 f8 ff             	cmp    $0xffffffff,%eax
    1a74:	74 2a                	je     1aa0 <__do_global_ctors_aux+0x40>
    1a76:	55                   	push   %ebp
    1a77:	89 e5                	mov    %esp,%ebp
    1a79:	53                   	push   %ebx
    1a7a:	8d 9a 30 ff ff ff    	lea    -0xd0(%edx),%ebx
    1a80:	83 ec 04             	sub    $0x4,%esp
    1a83:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1a87:	90                   	nop
    1a88:	ff d0                	call   *%eax
    1a8a:	8b 43 fc             	mov    -0x4(%ebx),%eax
    1a8d:	83 eb 04             	sub    $0x4,%ebx
    1a90:	83 f8 ff             	cmp    $0xffffffff,%eax
    1a93:	75 f3                	jne    1a88 <__do_global_ctors_aux+0x28>
    1a95:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    1a98:	c9                   	leave  
    1a99:	c3                   	ret    
    1a9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    1aa0:	c3                   	ret    

Disassembly of section .fini:

00001aa1 <_fini>:
    1aa1:	83 ec 0c             	sub    $0xc,%esp
    1aa4:	e8 07 fc ff ff       	call   16b0 <__do_global_dtors_aux>
    1aa9:	83 c4 0c             	add    $0xc,%esp
    1aac:	c3                   	ret    
