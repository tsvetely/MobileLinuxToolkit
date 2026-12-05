
build/benchmark/c_O0:     file format elf32-i386


Disassembly of section .init:

00001000 <_init>:
    1000:	83 ec 0c             	sub    $0xc,%esp
    1003:	e8 d8 02 00 00       	call   12e0 <frame_dummy>
    1008:	e8 83 0c 00 00       	call   1c90 <__do_global_ctors_aux>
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

00001140 <_start>:
    1140:	31 ed                	xor    %ebp,%ebp
    1142:	89 e0                	mov    %esp,%eax
    1144:	83 e4 f0             	and    $0xfffffff0,%esp
    1147:	50                   	push   %eax
    1148:	50                   	push   %eax
    1149:	e8 00 00 00 00       	call   114e <_start+0xe>
    114e:	81 04 24 82 2d 00 00 	addl   $0x2d82,(%esp)
    1155:	50                   	push   %eax
    1156:	e8 00 00 00 00       	call   115b <_start_c>

0000115b <_start_c>:
    115b:	53                   	push   %ebx
    115c:	e8 31 00 00 00       	call   1192 <__x86.get_pc_thunk.bx>
    1161:	81 c3 2f 2e 00 00    	add    $0x2e2f,%ebx
    1167:	83 ec 10             	sub    $0x10,%esp
    116a:	8b 44 24 18          	mov    0x18(%esp),%eax
    116e:	6a 00                	push   $0x0
    1170:	8d 50 04             	lea    0x4(%eax),%edx
    1173:	ff b3 6c 00 00 00    	pushl  0x6c(%ebx)
    1179:	ff b3 50 00 00 00    	pushl  0x50(%ebx)
    117f:	52                   	push   %edx
    1180:	ff 30                	pushl  (%eax)
    1182:	ff b3 68 00 00 00    	pushl  0x68(%ebx)
    1188:	e8 53 ff ff ff       	call   10e0 <__libc_start_main@plt>
    118d:	83 c4 28             	add    $0x28,%esp
    1190:	5b                   	pop    %ebx
    1191:	c3                   	ret    

00001192 <__x86.get_pc_thunk.bx>:
    1192:	8b 1c 24             	mov    (%esp),%ebx
    1195:	c3                   	ret    
    1196:	66 90                	xchg   %ax,%ax
    1198:	66 90                	xchg   %ax,%ax
    119a:	66 90                	xchg   %ax,%ax
    119c:	66 90                	xchg   %ax,%ax
    119e:	66 90                	xchg   %ax,%ax

000011a0 <deregister_tm_clones>:
    11a0:	e8 85 01 00 00       	call   132a <__x86.get_pc_thunk.dx>
    11a5:	81 c2 eb 2d 00 00    	add    $0x2deb,%edx
    11ab:	8d 8a 74 00 00 00    	lea    0x74(%edx),%ecx
    11b1:	8d 82 74 00 00 00    	lea    0x74(%edx),%eax
    11b7:	39 c8                	cmp    %ecx,%eax
    11b9:	74 1d                	je     11d8 <deregister_tm_clones+0x38>
    11bb:	8b 82 64 00 00 00    	mov    0x64(%edx),%eax
    11c1:	85 c0                	test   %eax,%eax
    11c3:	74 13                	je     11d8 <deregister_tm_clones+0x38>
    11c5:	55                   	push   %ebp
    11c6:	89 e5                	mov    %esp,%ebp
    11c8:	83 ec 14             	sub    $0x14,%esp
    11cb:	51                   	push   %ecx
    11cc:	ff d0                	call   *%eax
    11ce:	83 c4 10             	add    $0x10,%esp
    11d1:	c9                   	leave  
    11d2:	c3                   	ret    
    11d3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    11d7:	90                   	nop
    11d8:	c3                   	ret    
    11d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

000011e0 <register_tm_clones>:
    11e0:	e8 45 01 00 00       	call   132a <__x86.get_pc_thunk.dx>
    11e5:	81 c2 ab 2d 00 00    	add    $0x2dab,%edx
    11eb:	55                   	push   %ebp
    11ec:	89 e5                	mov    %esp,%ebp
    11ee:	53                   	push   %ebx
    11ef:	8d 8a 74 00 00 00    	lea    0x74(%edx),%ecx
    11f5:	8d 82 74 00 00 00    	lea    0x74(%edx),%eax
    11fb:	83 ec 04             	sub    $0x4,%esp
    11fe:	29 c8                	sub    %ecx,%eax
    1200:	89 c3                	mov    %eax,%ebx
    1202:	c1 e8 1f             	shr    $0x1f,%eax
    1205:	c1 fb 02             	sar    $0x2,%ebx
    1208:	01 d8                	add    %ebx,%eax
    120a:	d1 f8                	sar    %eax
    120c:	74 14                	je     1222 <register_tm_clones+0x42>
    120e:	8b 92 58 00 00 00    	mov    0x58(%edx),%edx
    1214:	85 d2                	test   %edx,%edx
    1216:	74 0a                	je     1222 <register_tm_clones+0x42>
    1218:	83 ec 08             	sub    $0x8,%esp
    121b:	50                   	push   %eax
    121c:	51                   	push   %ecx
    121d:	ff d2                	call   *%edx
    121f:	83 c4 10             	add    $0x10,%esp
    1222:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    1225:	c9                   	leave  
    1226:	c3                   	ret    
    1227:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    122e:	66 90                	xchg   %ax,%ax

00001230 <__do_global_dtors_aux>:
    1230:	55                   	push   %ebp
    1231:	89 e5                	mov    %esp,%ebp
    1233:	57                   	push   %edi
    1234:	e8 f5 00 00 00       	call   132e <__x86.get_pc_thunk.di>
    1239:	81 c7 57 2d 00 00    	add    $0x2d57,%edi
    123f:	56                   	push   %esi
    1240:	53                   	push   %ebx
    1241:	83 ec 0c             	sub    $0xc,%esp
    1244:	80 bf 74 00 00 00 00 	cmpb   $0x0,0x74(%edi)
    124b:	0f 85 7f 00 00 00    	jne    12d0 <__do_global_dtors_aux+0xa0>
    1251:	8b 97 4c 00 00 00    	mov    0x4c(%edi),%edx
    1257:	85 d2                	test   %edx,%edx
    1259:	74 13                	je     126e <__do_global_dtors_aux+0x3e>
    125b:	83 ec 0c             	sub    $0xc,%esp
    125e:	ff b7 70 00 00 00    	pushl  0x70(%edi)
    1264:	89 fb                	mov    %edi,%ebx
    1266:	e8 b5 fe ff ff       	call   1120 <__cxa_finalize@plt>
    126b:	83 c4 10             	add    $0x10,%esp
    126e:	8d b7 38 ff ff ff    	lea    -0xc8(%edi),%esi
    1274:	8d 9f 3c ff ff ff    	lea    -0xc4(%edi),%ebx
    127a:	8b 87 78 00 00 00    	mov    0x78(%edi),%eax
    1280:	29 f3                	sub    %esi,%ebx
    1282:	c1 fb 02             	sar    $0x2,%ebx
    1285:	83 eb 01             	sub    $0x1,%ebx
    1288:	39 d8                	cmp    %ebx,%eax
    128a:	73 1a                	jae    12a6 <__do_global_dtors_aux+0x76>
    128c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1290:	83 c0 01             	add    $0x1,%eax
    1293:	89 87 78 00 00 00    	mov    %eax,0x78(%edi)
    1299:	ff 14 86             	call   *(%esi,%eax,4)
    129c:	8b 87 78 00 00 00    	mov    0x78(%edi),%eax
    12a2:	39 d8                	cmp    %ebx,%eax
    12a4:	72 ea                	jb     1290 <__do_global_dtors_aux+0x60>
    12a6:	e8 f5 fe ff ff       	call   11a0 <deregister_tm_clones>
    12ab:	8b 87 60 00 00 00    	mov    0x60(%edi),%eax
    12b1:	85 c0                	test   %eax,%eax
    12b3:	74 14                	je     12c9 <__do_global_dtors_aux+0x99>
    12b5:	83 ec 0c             	sub    $0xc,%esp
    12b8:	8d 87 ec e2 ff ff    	lea    -0x1d14(%edi),%eax
    12be:	89 fb                	mov    %edi,%ebx
    12c0:	50                   	push   %eax
    12c1:	e8 6a fe ff ff       	call   1130 <__deregister_frame_info_bases@plt>
    12c6:	83 c4 10             	add    $0x10,%esp
    12c9:	c6 87 74 00 00 00 01 	movb   $0x1,0x74(%edi)
    12d0:	8d 65 f4             	lea    -0xc(%ebp),%esp
    12d3:	5b                   	pop    %ebx
    12d4:	5e                   	pop    %esi
    12d5:	5f                   	pop    %edi
    12d6:	5d                   	pop    %ebp
    12d7:	c3                   	ret    
    12d8:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    12df:	90                   	nop

000012e0 <frame_dummy>:
    12e0:	55                   	push   %ebp
    12e1:	e8 00 00 00 00       	call   12e6 <frame_dummy+0x6>
    12e6:	5a                   	pop    %edx
    12e7:	81 c2 aa 2c 00 00    	add    $0x2caa,%edx
    12ed:	89 e5                	mov    %esp,%ebp
    12ef:	53                   	push   %ebx
    12f0:	e8 9d fe ff ff       	call   1192 <__x86.get_pc_thunk.bx>
    12f5:	81 c3 9b 2c 00 00    	add    $0x2c9b,%ebx
    12fb:	83 ec 04             	sub    $0x4,%esp
    12fe:	8b 83 54 00 00 00    	mov    0x54(%ebx),%eax
    1304:	85 c0                	test   %eax,%eax
    1306:	74 19                	je     1321 <frame_dummy+0x41>
    1308:	8d 83 7c 00 00 00    	lea    0x7c(%ebx),%eax
    130e:	52                   	push   %edx
    130f:	6a 00                	push   $0x0
    1311:	50                   	push   %eax
    1312:	8d 83 ec e2 ff ff    	lea    -0x1d14(%ebx),%eax
    1318:	50                   	push   %eax
    1319:	e8 0a fe ff ff       	call   1128 <__register_frame_info_bases@plt>
    131e:	83 c4 10             	add    $0x10,%esp
    1321:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    1324:	c9                   	leave  
    1325:	e9 b6 fe ff ff       	jmp    11e0 <register_tm_clones>

0000132a <__x86.get_pc_thunk.dx>:
    132a:	8b 14 24             	mov    (%esp),%edx
    132d:	c3                   	ret    

0000132e <__x86.get_pc_thunk.di>:
    132e:	8b 3c 24             	mov    (%esp),%edi
    1331:	c3                   	ret    

00001332 <read_input>:
    1332:	55                   	push   %ebp
    1333:	89 e5                	mov    %esp,%ebp
    1335:	53                   	push   %ebx
    1336:	83 ec 14             	sub    $0x14,%esp
    1339:	e8 54 fe ff ff       	call   1192 <__x86.get_pc_thunk.bx>
    133e:	81 c3 52 2c 00 00    	add    $0x2c52,%ebx
    1344:	8b 83 5c 00 00 00    	mov    0x5c(%ebx),%eax
    134a:	8b 10                	mov    (%eax),%edx
    134c:	8b 45 0c             	mov    0xc(%ebp),%eax
    134f:	83 ec 04             	sub    $0x4,%esp
    1352:	52                   	push   %edx
    1353:	50                   	push   %eax
    1354:	ff 75 08             	pushl  0x8(%ebp)
    1357:	e8 f4 fc ff ff       	call   1050 <fgets@plt>
    135c:	83 c4 10             	add    $0x10,%esp
    135f:	85 c0                	test   %eax,%eax
    1361:	75 0a                	jne    136d <read_input+0x3b>
    1363:	b8 00 00 00 00       	mov    $0x0,%eax
    1368:	e9 da 00 00 00       	jmp    1447 <read_input+0x115>
    136d:	83 ec 08             	sub    $0x8,%esp
    1370:	6a 0a                	push   $0xa
    1372:	ff 75 08             	pushl  0x8(%ebp)
    1375:	e8 86 fd ff ff       	call   1100 <strchr@plt>
    137a:	83 c4 10             	add    $0x10,%esp
    137d:	89 45 ec             	mov    %eax,-0x14(%ebp)
    1380:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
    1384:	74 08                	je     138e <read_input+0x5c>
    1386:	8b 45 ec             	mov    -0x14(%ebp),%eax
    1389:	c6 00 00             	movb   $0x0,(%eax)
    138c:	eb 1b                	jmp    13a9 <read_input+0x77>
    138e:	90                   	nop
    138f:	e8 1c fd ff ff       	call   10b0 <getchar@plt>
    1394:	89 45 f0             	mov    %eax,-0x10(%ebp)
    1397:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
    139b:	74 06                	je     13a3 <read_input+0x71>
    139d:	83 7d f0 ff          	cmpl   $0xffffffff,-0x10(%ebp)
    13a1:	75 ec                	jne    138f <read_input+0x5d>
    13a3:	8b 45 08             	mov    0x8(%ebp),%eax
    13a6:	c6 00 00             	movb   $0x0,(%eax)
    13a9:	83 ec 08             	sub    $0x8,%esp
    13ac:	8d 83 70 e0 ff ff    	lea    -0x1f90(%ebx),%eax
    13b2:	50                   	push   %eax
    13b3:	ff 75 08             	pushl  0x8(%ebp)
    13b6:	e8 15 fd ff ff       	call   10d0 <strspn@plt>
    13bb:	83 c4 10             	add    $0x10,%esp
    13be:	89 45 f4             	mov    %eax,-0xc(%ebp)
    13c1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
    13c5:	74 2f                	je     13f6 <read_input+0xc4>
    13c7:	8b 55 08             	mov    0x8(%ebp),%edx
    13ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
    13cd:	01 d0                	add    %edx,%eax
    13cf:	83 ec 0c             	sub    $0xc,%esp
    13d2:	50                   	push   %eax
    13d3:	e8 18 fd ff ff       	call   10f0 <strlen@plt>
    13d8:	83 c4 10             	add    $0x10,%esp
    13db:	8d 50 01             	lea    0x1(%eax),%edx
    13de:	8b 4d 08             	mov    0x8(%ebp),%ecx
    13e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
    13e4:	01 c8                	add    %ecx,%eax
    13e6:	83 ec 04             	sub    $0x4,%esp
    13e9:	52                   	push   %edx
    13ea:	50                   	push   %eax
    13eb:	ff 75 08             	pushl  0x8(%ebp)
    13ee:	e8 4d fc ff ff       	call   1040 <memmove@plt>
    13f3:	83 c4 10             	add    $0x10,%esp
    13f6:	83 ec 0c             	sub    $0xc,%esp
    13f9:	ff 75 08             	pushl  0x8(%ebp)
    13fc:	e8 ef fc ff ff       	call   10f0 <strlen@plt>
    1401:	83 c4 10             	add    $0x10,%esp
    1404:	89 45 e8             	mov    %eax,-0x18(%ebp)
    1407:	eb 0f                	jmp    1418 <read_input+0xe6>
    1409:	83 6d e8 01          	subl   $0x1,-0x18(%ebp)
    140d:	8b 55 08             	mov    0x8(%ebp),%edx
    1410:	8b 45 e8             	mov    -0x18(%ebp),%eax
    1413:	01 d0                	add    %edx,%eax
    1415:	c6 00 00             	movb   $0x0,(%eax)
    1418:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
    141c:	74 24                	je     1442 <read_input+0x110>
    141e:	8b 45 e8             	mov    -0x18(%ebp),%eax
    1421:	8d 50 ff             	lea    -0x1(%eax),%edx
    1424:	8b 45 08             	mov    0x8(%ebp),%eax
    1427:	01 d0                	add    %edx,%eax
    1429:	0f b6 00             	movzbl (%eax),%eax
    142c:	3c 20                	cmp    $0x20,%al
    142e:	74 d9                	je     1409 <read_input+0xd7>
    1430:	8b 45 e8             	mov    -0x18(%ebp),%eax
    1433:	8d 50 ff             	lea    -0x1(%eax),%edx
    1436:	8b 45 08             	mov    0x8(%ebp),%eax
    1439:	01 d0                	add    %edx,%eax
    143b:	0f b6 00             	movzbl (%eax),%eax
    143e:	3c 09                	cmp    $0x9,%al
    1440:	74 c7                	je     1409 <read_input+0xd7>
    1442:	b8 01 00 00 00       	mov    $0x1,%eax
    1447:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    144a:	c9                   	leave  
    144b:	c3                   	ret    

0000144c <main>:
    144c:	8d 4c 24 04          	lea    0x4(%esp),%ecx
    1450:	83 e4 f0             	and    $0xfffffff0,%esp
    1453:	ff 71 fc             	pushl  -0x4(%ecx)
    1456:	55                   	push   %ebp
    1457:	89 e5                	mov    %esp,%ebp
    1459:	57                   	push   %edi
    145a:	56                   	push   %esi
    145b:	53                   	push   %ebx
    145c:	51                   	push   %ecx
    145d:	81 ec 88 01 00 00    	sub    $0x188,%esp
    1463:	e8 2a fd ff ff       	call   1192 <__x86.get_pc_thunk.bx>
    1468:	81 c3 28 2b 00 00    	add    $0x2b28,%ebx
    146e:	65 a1 14 00 00 00    	mov    %gs:0x14,%eax
    1474:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    1477:	31 c0                	xor    %eax,%eax
    1479:	c7 85 94 fe ff ff 00 	movl   $0x0,-0x16c(%ebp)
    1480:	00 00 00 
    1483:	c7 85 98 fe ff ff 00 	movl   $0x0,-0x168(%ebp)
    148a:	00 00 00 
    148d:	c7 85 a0 fe ff ff 00 	movl   $0x0,-0x160(%ebp)
    1494:	00 00 00 
    1497:	c7 85 a4 fe ff ff 00 	movl   $0x0,-0x15c(%ebp)
    149e:	00 00 00 
    14a1:	c7 85 a8 fe ff ff 00 	movl   $0x0,-0x158(%ebp)
    14a8:	00 00 00 
    14ab:	c7 85 ac fe ff ff 00 	movl   $0x0,-0x154(%ebp)
    14b2:	00 00 00 
    14b5:	c7 85 b8 fe ff ff 00 	movl   $0x0,-0x148(%ebp)
    14bc:	00 00 00 
    14bf:	c7 85 bc fe ff ff 00 	movl   $0x0,-0x144(%ebp)
    14c6:	00 00 00 
    14c9:	c7 85 b0 fe ff ff 00 	movl   $0x0,-0x150(%ebp)
    14d0:	00 00 00 
    14d3:	c7 85 b4 fe ff ff 00 	movl   $0x0,-0x14c(%ebp)
    14da:	00 00 00 
    14dd:	8d 83 73 e0 ff ff    	lea    -0x1f8d(%ebx),%eax
    14e3:	89 85 9c fe ff ff    	mov    %eax,-0x164(%ebp)
    14e9:	83 ec 0c             	sub    $0xc,%esp
    14ec:	8d 83 74 e0 ff ff    	lea    -0x1f8c(%ebx),%eax
    14f2:	50                   	push   %eax
    14f3:	e8 78 fb ff ff       	call   1070 <puts@plt>
    14f8:	83 c4 10             	add    $0x10,%esp
    14fb:	83 ec 0c             	sub    $0xc,%esp
    14fe:	8d 83 93 e0 ff ff    	lea    -0x1f6d(%ebx),%eax
    1504:	50                   	push   %eax
    1505:	e8 66 fb ff ff       	call   1070 <puts@plt>
    150a:	83 c4 10             	add    $0x10,%esp
    150d:	83 ec 0c             	sub    $0xc,%esp
    1510:	8d 83 a7 e0 ff ff    	lea    -0x1f59(%ebx),%eax
    1516:	50                   	push   %eax
    1517:	e8 54 fb ff ff       	call   1070 <puts@plt>
    151c:	83 c4 10             	add    $0x10,%esp
    151f:	83 ec 0c             	sub    $0xc,%esp
    1522:	8d 83 b9 e0 ff ff    	lea    -0x1f47(%ebx),%eax
    1528:	50                   	push   %eax
    1529:	e8 42 fb ff ff       	call   1070 <puts@plt>
    152e:	83 c4 10             	add    $0x10,%esp
    1531:	83 ec 0c             	sub    $0xc,%esp
    1534:	8d 83 74 e0 ff ff    	lea    -0x1f8c(%ebx),%eax
    153a:	50                   	push   %eax
    153b:	e8 30 fb ff ff       	call   1070 <puts@plt>
    1540:	83 c4 10             	add    $0x10,%esp
    1543:	e9 34 05 00 00       	jmp    1a7c <.L16+0x121>
    1548:	83 bd 94 fe ff ff 04 	cmpl   $0x4,-0x16c(%ebp)
    154f:	0f 87 02 05 00 00    	ja     1a57 <.L16+0xfc>
    1555:	8b 85 94 fe ff ff    	mov    -0x16c(%ebp),%eax
    155b:	c1 e0 02             	shl    $0x2,%eax
    155e:	8b 84 18 3c e2 ff ff 	mov    -0x1dc4(%eax,%ebx,1),%eax
    1565:	01 d8                	add    %ebx,%eax
    1567:	ff e0                	jmp    *%eax

00001569 <.L21>:
    1569:	83 ec 0c             	sub    $0xc,%esp
    156c:	8d 83 c8 e0 ff ff    	lea    -0x1f38(%ebx),%eax
    1572:	50                   	push   %eax
    1573:	e8 b8 fa ff ff       	call   1030 <printf@plt>
    1578:	83 c4 10             	add    $0x10,%esp
    157b:	8b 83 48 00 00 00    	mov    0x48(%ebx),%eax
    1581:	8b 00                	mov    (%eax),%eax
    1583:	83 ec 0c             	sub    $0xc,%esp
    1586:	50                   	push   %eax
    1587:	e8 f4 fa ff ff       	call   1080 <fflush@plt>
    158c:	83 c4 10             	add    $0x10,%esp
    158f:	83 ec 08             	sub    $0x8,%esp
    1592:	68 80 00 00 00       	push   $0x80
    1597:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    159d:	50                   	push   %eax
    159e:	e8 8f fd ff ff       	call   1332 <read_input>
    15a3:	83 c4 10             	add    $0x10,%esp
    15a6:	85 c0                	test   %eax,%eax
    15a8:	74 0f                	je     15b9 <.L21+0x50>
    15aa:	c7 85 98 fe ff ff 01 	movl   $0x1,-0x168(%ebp)
    15b1:	00 00 00 
    15b4:	e9 b7 04 00 00       	jmp    1a70 <.L16+0x115>
    15b9:	c7 85 98 fe ff ff 05 	movl   $0x5,-0x168(%ebp)
    15c0:	00 00 00 
    15c3:	e9 a8 04 00 00       	jmp    1a70 <.L16+0x115>

000015c8 <.L20>:
    15c8:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    15ce:	0f b6 00             	movzbl (%eax),%eax
    15d1:	84 c0                	test   %al,%al
    15d3:	74 48                	je     161d <.L20+0x55>
    15d5:	83 ec 0c             	sub    $0xc,%esp
    15d8:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    15de:	50                   	push   %eax
    15df:	e8 0c fb ff ff       	call   10f0 <strlen@plt>
    15e4:	83 c4 10             	add    $0x10,%esp
    15e7:	83 f8 07             	cmp    $0x7,%eax
    15ea:	77 31                	ja     161d <.L20+0x55>
    15ec:	83 ec 08             	sub    $0x8,%esp
    15ef:	8d 83 e8 e0 ff ff    	lea    -0x1f18(%ebx),%eax
    15f5:	50                   	push   %eax
    15f6:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    15fc:	50                   	push   %eax
    15fd:	e8 ce fa ff ff       	call   10d0 <strspn@plt>
    1602:	83 c4 10             	add    $0x10,%esp
    1605:	89 c6                	mov    %eax,%esi
    1607:	83 ec 0c             	sub    $0xc,%esp
    160a:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    1610:	50                   	push   %eax
    1611:	e8 da fa ff ff       	call   10f0 <strlen@plt>
    1616:	83 c4 10             	add    $0x10,%esp
    1619:	39 c6                	cmp    %eax,%esi
    161b:	74 21                	je     163e <.L20+0x76>
    161d:	83 ec 0c             	sub    $0xc,%esp
    1620:	8d 83 f3 e0 ff ff    	lea    -0x1f0d(%ebx),%eax
    1626:	50                   	push   %eax
    1627:	e8 44 fa ff ff       	call   1070 <puts@plt>
    162c:	83 c4 10             	add    $0x10,%esp
    162f:	c7 85 98 fe ff ff 00 	movl   $0x0,-0x168(%ebp)
    1636:	00 00 00 
    1639:	e9 99 00 00 00       	jmp    16d7 <.L20+0x10f>
    163e:	83 ec 04             	sub    $0x4,%esp
    1641:	6a 0a                	push   $0xa
    1643:	6a 00                	push   $0x0
    1645:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
    164b:	50                   	push   %eax
    164c:	e8 4f fa ff ff       	call   10a0 <strtoull@plt>
    1651:	83 c4 10             	add    $0x10,%esp
    1654:	89 85 a0 fe ff ff    	mov    %eax,-0x160(%ebp)
    165a:	89 95 a4 fe ff ff    	mov    %edx,-0x15c(%ebp)
    1660:	8b 85 a0 fe ff ff    	mov    -0x160(%ebp),%eax
    1666:	80 f4 00             	xor    $0x0,%ah
    1669:	89 85 78 fe ff ff    	mov    %eax,-0x188(%ebp)
    166f:	8b 85 a4 fe ff ff    	mov    -0x15c(%ebp),%eax
    1675:	80 f4 00             	xor    $0x0,%ah
    1678:	89 85 7c fe ff ff    	mov    %eax,-0x184(%ebp)
    167e:	8b b5 78 fe ff ff    	mov    -0x188(%ebp),%esi
    1684:	8b bd 7c fe ff ff    	mov    -0x184(%ebp),%edi
    168a:	89 f8                	mov    %edi,%eax
    168c:	09 f0                	or     %esi,%eax
    168e:	85 c0                	test   %eax,%eax
    1690:	74 18                	je     16aa <.L20+0xe2>
    1692:	ba 40 42 0f 00       	mov    $0xf4240,%edx
    1697:	b8 00 00 00 00       	mov    $0x0,%eax
    169c:	3b 95 a0 fe ff ff    	cmp    -0x160(%ebp),%edx
    16a2:	1b 85 a4 fe ff ff    	sbb    -0x15c(%ebp),%eax
    16a8:	73 1e                	jae    16c8 <.L20+0x100>
    16aa:	83 ec 0c             	sub    $0xc,%esp
    16ad:	8d 83 09 e1 ff ff    	lea    -0x1ef7(%ebx),%eax
    16b3:	50                   	push   %eax
    16b4:	e8 b7 f9 ff ff       	call   1070 <puts@plt>
    16b9:	83 c4 10             	add    $0x10,%esp
    16bc:	c7 85 98 fe ff ff 00 	movl   $0x0,-0x168(%ebp)
    16c3:	00 00 00 
    16c6:	eb 0f                	jmp    16d7 <.L20+0x10f>
    16c8:	c7 85 98 fe ff ff 02 	movl   $0x2,-0x168(%ebp)
    16cf:	00 00 00 
    16d2:	e9 99 03 00 00       	jmp    1a70 <.L16+0x115>
    16d7:	e9 94 03 00 00       	jmp    1a70 <.L16+0x115>

000016dc <.L19>:
    16dc:	83 ec 08             	sub    $0x8,%esp
    16df:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
    16e5:	50                   	push   %eax
    16e6:	6a 01                	push   $0x1
    16e8:	e8 23 fa ff ff       	call   1110 <__clock_gettime64@plt>
    16ed:	83 c4 10             	add    $0x10,%esp
    16f0:	85 c0                	test   %eax,%eax
    16f2:	74 1c                	je     1710 <.L19+0x34>
    16f4:	83 ec 0c             	sub    $0xc,%esp
    16f7:	8d 83 24 e1 ff ff    	lea    -0x1edc(%ebx),%eax
    16fd:	50                   	push   %eax
    16fe:	e8 5d f9 ff ff       	call   1060 <perror@plt>
    1703:	83 c4 10             	add    $0x10,%esp
    1706:	b8 01 00 00 00       	mov    $0x1,%eax
    170b:	e9 90 03 00 00       	jmp    1aa0 <.L16+0x145>
    1710:	83 ec 08             	sub    $0x8,%esp
    1713:	ff b5 a4 fe ff ff    	pushl  -0x15c(%ebp)
    1719:	ff b5 a0 fe ff ff    	pushl  -0x160(%ebp)
    171f:	e8 99 03 00 00       	call   1abd <compute_kernel>
    1724:	83 c4 10             	add    $0x10,%esp
    1727:	89 85 a8 fe ff ff    	mov    %eax,-0x158(%ebp)
    172d:	89 95 ac fe ff ff    	mov    %edx,-0x154(%ebp)
    1733:	83 ec 08             	sub    $0x8,%esp
    1736:	8d 85 d4 fe ff ff    	lea    -0x12c(%ebp),%eax
    173c:	50                   	push   %eax
    173d:	6a 01                	push   $0x1
    173f:	e8 cc f9 ff ff       	call   1110 <__clock_gettime64@plt>
    1744:	83 c4 10             	add    $0x10,%esp
    1747:	85 c0                	test   %eax,%eax
    1749:	74 1c                	je     1767 <.L19+0x8b>
    174b:	83 ec 0c             	sub    $0xc,%esp
    174e:	8d 83 24 e1 ff ff    	lea    -0x1edc(%ebx),%eax
    1754:	50                   	push   %eax
    1755:	e8 06 f9 ff ff       	call   1060 <perror@plt>
    175a:	83 c4 10             	add    $0x10,%esp
    175d:	b8 01 00 00 00       	mov    $0x1,%eax
    1762:	e9 39 03 00 00       	jmp    1aa0 <.L16+0x145>
    1767:	8b 85 d4 fe ff ff    	mov    -0x12c(%ebp),%eax
    176d:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
    1773:	8b b5 c4 fe ff ff    	mov    -0x13c(%ebp),%esi
    1779:	8b bd c8 fe ff ff    	mov    -0x138(%ebp),%edi
    177f:	29 f0                	sub    %esi,%eax
    1781:	19 fa                	sbb    %edi,%edx
    1783:	69 f2 40 42 0f 00    	imul   $0xf4240,%edx,%esi
    1789:	6b c8 00             	imul   $0x0,%eax,%ecx
    178c:	01 ce                	add    %ecx,%esi
    178e:	b9 40 42 0f 00       	mov    $0xf4240,%ecx
    1793:	f7 e1                	mul    %ecx
    1795:	89 85 80 fe ff ff    	mov    %eax,-0x180(%ebp)
    179b:	89 95 84 fe ff ff    	mov    %edx,-0x17c(%ebp)
    17a1:	89 d0                	mov    %edx,%eax
    17a3:	01 f0                	add    %esi,%eax
    17a5:	89 85 84 fe ff ff    	mov    %eax,-0x17c(%ebp)
    17ab:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
    17b1:	99                   	cltd   
    17b2:	8b 8d cc fe ff ff    	mov    -0x134(%ebp),%ecx
    17b8:	89 ce                	mov    %ecx,%esi
    17ba:	89 cf                	mov    %ecx,%edi
    17bc:	c1 ff 1f             	sar    $0x1f,%edi
    17bf:	29 f0                	sub    %esi,%eax
    17c1:	19 fa                	sbb    %edi,%edx
    17c3:	6a 00                	push   $0x0
    17c5:	68 e8 03 00 00       	push   $0x3e8
    17ca:	52                   	push   %edx
    17cb:	50                   	push   %eax
    17cc:	e8 6f 03 00 00       	call   1b40 <__divdi3>
    17d1:	83 c4 10             	add    $0x10,%esp
    17d4:	03 85 80 fe ff ff    	add    -0x180(%ebp),%eax
    17da:	13 95 84 fe ff ff    	adc    -0x17c(%ebp),%edx
    17e0:	89 85 b0 fe ff ff    	mov    %eax,-0x150(%ebp)
    17e6:	89 95 b4 fe ff ff    	mov    %edx,-0x14c(%ebp)
    17ec:	c7 85 98 fe ff ff 03 	movl   $0x3,-0x168(%ebp)
    17f3:	00 00 00 
    17f6:	e9 75 02 00 00       	jmp    1a70 <.L16+0x115>

000017fb <.L18>:
    17fb:	8b 85 a0 fe ff ff    	mov    -0x160(%ebp),%eax
    1801:	8b 95 a4 fe ff ff    	mov    -0x15c(%ebp),%edx
    1807:	83 c0 ff             	add    $0xffffffff,%eax
    180a:	83 d2 ff             	adc    $0xffffffff,%edx
    180d:	8b 8d a0 fe ff ff    	mov    -0x160(%ebp),%ecx
    1813:	89 ce                	mov    %ecx,%esi
    1815:	0f af f2             	imul   %edx,%esi
    1818:	8b 8d a4 fe ff ff    	mov    -0x15c(%ebp),%ecx
    181e:	0f af c8             	imul   %eax,%ecx
    1821:	01 f1                	add    %esi,%ecx
    1823:	f7 a5 a0 fe ff ff    	mull   -0x160(%ebp)
    1829:	01 d1                	add    %edx,%ecx
    182b:	89 ca                	mov    %ecx,%edx
    182d:	0f ac d0 01          	shrd   $0x1,%edx,%eax
    1831:	d1 ea                	shr    %edx
    1833:	89 85 b8 fe ff ff    	mov    %eax,-0x148(%ebp)
    1839:	89 95 bc fe ff ff    	mov    %edx,-0x144(%ebp)
    183f:	8b 85 a8 fe ff ff    	mov    -0x158(%ebp),%eax
    1845:	8b 95 ac fe ff ff    	mov    -0x154(%ebp),%edx
    184b:	89 c7                	mov    %eax,%edi
    184d:	33 bd b8 fe ff ff    	xor    -0x148(%ebp),%edi
    1853:	89 bd 70 fe ff ff    	mov    %edi,-0x190(%ebp)
    1859:	89 d0                	mov    %edx,%eax
    185b:	33 85 bc fe ff ff    	xor    -0x144(%ebp),%eax
    1861:	89 85 74 fe ff ff    	mov    %eax,-0x18c(%ebp)
    1867:	8b 95 70 fe ff ff    	mov    -0x190(%ebp),%edx
    186d:	8b 8d 74 fe ff ff    	mov    -0x18c(%ebp),%ecx
    1873:	89 c8                	mov    %ecx,%eax
    1875:	09 d0                	or     %edx,%eax
    1877:	85 c0                	test   %eax,%eax
    1879:	75 08                	jne    1883 <.L18+0x88>
    187b:	8d 83 32 e1 ff ff    	lea    -0x1ece(%ebx),%eax
    1881:	eb 06                	jmp    1889 <.L18+0x8e>
    1883:	8d 83 37 e1 ff ff    	lea    -0x1ec9(%ebx),%eax
    1889:	89 85 9c fe ff ff    	mov    %eax,-0x164(%ebp)
    188f:	83 ec 0c             	sub    $0xc,%esp
    1892:	8d 83 3c e1 ff ff    	lea    -0x1ec4(%ebx),%eax
    1898:	50                   	push   %eax
    1899:	e8 d2 f7 ff ff       	call   1070 <puts@plt>
    189e:	83 c4 10             	add    $0x10,%esp
    18a1:	83 ec 04             	sub    $0x4,%esp
    18a4:	ff b5 a4 fe ff ff    	pushl  -0x15c(%ebp)
    18aa:	ff b5 a0 fe ff ff    	pushl  -0x160(%ebp)
    18b0:	8d 83 58 e1 ff ff    	lea    -0x1ea8(%ebx),%eax
    18b6:	50                   	push   %eax
    18b7:	e8 74 f7 ff ff       	call   1030 <printf@plt>
    18bc:	83 c4 10             	add    $0x10,%esp
    18bf:	83 ec 04             	sub    $0x4,%esp
    18c2:	ff b5 ac fe ff ff    	pushl  -0x154(%ebp)
    18c8:	ff b5 a8 fe ff ff    	pushl  -0x158(%ebp)
    18ce:	8d 83 6a e1 ff ff    	lea    -0x1e96(%ebx),%eax
    18d4:	50                   	push   %eax
    18d5:	e8 56 f7 ff ff       	call   1030 <printf@plt>
    18da:	83 c4 10             	add    $0x10,%esp
    18dd:	83 ec 04             	sub    $0x4,%esp
    18e0:	ff b5 bc fe ff ff    	pushl  -0x144(%ebp)
    18e6:	ff b5 b8 fe ff ff    	pushl  -0x148(%ebp)
    18ec:	8d 83 7e e1 ff ff    	lea    -0x1e82(%ebx),%eax
    18f2:	50                   	push   %eax
    18f3:	e8 38 f7 ff ff       	call   1030 <printf@plt>
    18f8:	83 c4 10             	add    $0x10,%esp
    18fb:	83 ec 04             	sub    $0x4,%esp
    18fe:	ff b5 b4 fe ff ff    	pushl  -0x14c(%ebp)
    1904:	ff b5 b0 fe ff ff    	pushl  -0x150(%ebp)
    190a:	8d 83 92 e1 ff ff    	lea    -0x1e6e(%ebx),%eax
    1910:	50                   	push   %eax
    1911:	e8 1a f7 ff ff       	call   1030 <printf@plt>
    1916:	83 c4 10             	add    $0x10,%esp
    1919:	83 ec 08             	sub    $0x8,%esp
    191c:	ff b5 9c fe ff ff    	pushl  -0x164(%ebp)
    1922:	8d 83 ab e1 ff ff    	lea    -0x1e55(%ebx),%eax
    1928:	50                   	push   %eax
    1929:	e8 02 f7 ff ff       	call   1030 <printf@plt>
    192e:	83 c4 10             	add    $0x10,%esp
    1931:	83 bd b4 fe ff ff 00 	cmpl   $0x0,-0x14c(%ebp)
    1938:	79 12                	jns    194c <.L18+0x151>
    193a:	83 ec 0c             	sub    $0xc,%esp
    193d:	8d 83 bc e1 ff ff    	lea    -0x1e44(%ebx),%eax
    1943:	50                   	push   %eax
    1944:	e8 27 f7 ff ff       	call   1070 <puts@plt>
    1949:	83 c4 10             	add    $0x10,%esp
    194c:	c7 85 98 fe ff ff 04 	movl   $0x4,-0x168(%ebp)
    1953:	00 00 00 
    1956:	e9 15 01 00 00       	jmp    1a70 <.L16+0x115>

0000195b <.L16>:
    195b:	83 ec 0c             	sub    $0xc,%esp
    195e:	8d 83 e1 e1 ff ff    	lea    -0x1e1f(%ebx),%eax
    1964:	50                   	push   %eax
    1965:	e8 c6 f6 ff ff       	call   1030 <printf@plt>
    196a:	83 c4 10             	add    $0x10,%esp
    196d:	8b 83 48 00 00 00    	mov    0x48(%ebx),%eax
    1973:	8b 00                	mov    (%eax),%eax
    1975:	83 ec 0c             	sub    $0xc,%esp
    1978:	50                   	push   %eax
    1979:	e8 02 f7 ff ff       	call   1080 <fflush@plt>
    197e:	83 c4 10             	add    $0x10,%esp
    1981:	83 ec 08             	sub    $0x8,%esp
    1984:	68 80 00 00 00       	push   $0x80
    1989:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
    198f:	50                   	push   %eax
    1990:	e8 9d f9 ff ff       	call   1332 <read_input>
    1995:	83 c4 10             	add    $0x10,%esp
    1998:	85 c0                	test   %eax,%eax
    199a:	75 0f                	jne    19ab <.L16+0x50>
    199c:	c7 85 98 fe ff ff 05 	movl   $0x5,-0x168(%ebp)
    19a3:	00 00 00 
    19a6:	e9 c5 00 00 00       	jmp    1a70 <.L16+0x115>
    19ab:	83 ec 08             	sub    $0x8,%esp
    19ae:	8d 83 f2 e1 ff ff    	lea    -0x1e0e(%ebx),%eax
    19b4:	50                   	push   %eax
    19b5:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
    19bb:	50                   	push   %eax
    19bc:	e8 ff f6 ff ff       	call   10c0 <strcmp@plt>
    19c1:	83 c4 10             	add    $0x10,%esp
    19c4:	85 c0                	test   %eax,%eax
    19c6:	74 1d                	je     19e5 <.L16+0x8a>
    19c8:	83 ec 08             	sub    $0x8,%esp
    19cb:	8d 83 f4 e1 ff ff    	lea    -0x1e0c(%ebx),%eax
    19d1:	50                   	push   %eax
    19d2:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
    19d8:	50                   	push   %eax
    19d9:	e8 e2 f6 ff ff       	call   10c0 <strcmp@plt>
    19de:	83 c4 10             	add    $0x10,%esp
    19e1:	85 c0                	test   %eax,%eax
    19e3:	75 0c                	jne    19f1 <.L16+0x96>
    19e5:	c7 85 98 fe ff ff 00 	movl   $0x0,-0x168(%ebp)
    19ec:	00 00 00 
    19ef:	eb 64                	jmp    1a55 <.L16+0xfa>
    19f1:	83 ec 08             	sub    $0x8,%esp
    19f4:	8d 83 f6 e1 ff ff    	lea    -0x1e0a(%ebx),%eax
    19fa:	50                   	push   %eax
    19fb:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
    1a01:	50                   	push   %eax
    1a02:	e8 b9 f6 ff ff       	call   10c0 <strcmp@plt>
    1a07:	83 c4 10             	add    $0x10,%esp
    1a0a:	85 c0                	test   %eax,%eax
    1a0c:	74 1d                	je     1a2b <.L16+0xd0>
    1a0e:	83 ec 08             	sub    $0x8,%esp
    1a11:	8d 83 f8 e1 ff ff    	lea    -0x1e08(%ebx),%eax
    1a17:	50                   	push   %eax
    1a18:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
    1a1e:	50                   	push   %eax
    1a1f:	e8 9c f6 ff ff       	call   10c0 <strcmp@plt>
    1a24:	83 c4 10             	add    $0x10,%esp
    1a27:	85 c0                	test   %eax,%eax
    1a29:	75 0c                	jne    1a37 <.L16+0xdc>
    1a2b:	c7 85 98 fe ff ff 05 	movl   $0x5,-0x168(%ebp)
    1a32:	00 00 00 
    1a35:	eb 1e                	jmp    1a55 <.L16+0xfa>
    1a37:	83 ec 0c             	sub    $0xc,%esp
    1a3a:	8d 83 fa e1 ff ff    	lea    -0x1e06(%ebx),%eax
    1a40:	50                   	push   %eax
    1a41:	e8 2a f6 ff ff       	call   1070 <puts@plt>
    1a46:	83 c4 10             	add    $0x10,%esp
    1a49:	c7 85 98 fe ff ff 04 	movl   $0x4,-0x168(%ebp)
    1a50:	00 00 00 
    1a53:	eb 1b                	jmp    1a70 <.L16+0x115>
    1a55:	eb 19                	jmp    1a70 <.L16+0x115>
    1a57:	83 ec 0c             	sub    $0xc,%esp
    1a5a:	8d 83 0f e2 ff ff    	lea    -0x1df1(%ebx),%eax
    1a60:	50                   	push   %eax
    1a61:	e8 0a f6 ff ff       	call   1070 <puts@plt>
    1a66:	83 c4 10             	add    $0x10,%esp
    1a69:	b8 01 00 00 00       	mov    $0x1,%eax
    1a6e:	eb 30                	jmp    1aa0 <.L16+0x145>
    1a70:	8b 85 98 fe ff ff    	mov    -0x168(%ebp),%eax
    1a76:	89 85 94 fe ff ff    	mov    %eax,-0x16c(%ebp)
    1a7c:	83 bd 94 fe ff ff 05 	cmpl   $0x5,-0x16c(%ebp)
    1a83:	0f 85 bf fa ff ff    	jne    1548 <main+0xfc>
    1a89:	83 ec 0c             	sub    $0xc,%esp
    1a8c:	8d 83 25 e2 ff ff    	lea    -0x1ddb(%ebx),%eax
    1a92:	50                   	push   %eax
    1a93:	e8 d8 f5 ff ff       	call   1070 <puts@plt>
    1a98:	83 c4 10             	add    $0x10,%esp
    1a9b:	b8 00 00 00 00       	mov    $0x0,%eax
    1aa0:	8b 7d e4             	mov    -0x1c(%ebp),%edi
    1aa3:	65 2b 3d 14 00 00 00 	sub    %gs:0x14,%edi
    1aaa:	74 05                	je     1ab1 <.L16+0x156>
    1aac:	e8 76 00 00 00       	call   1b27 <__stack_chk_fail_local>
    1ab1:	8d 65 f0             	lea    -0x10(%ebp),%esp
    1ab4:	59                   	pop    %ecx
    1ab5:	5b                   	pop    %ebx
    1ab6:	5e                   	pop    %esi
    1ab7:	5f                   	pop    %edi
    1ab8:	5d                   	pop    %ebp
    1ab9:	8d 61 fc             	lea    -0x4(%ecx),%esp
    1abc:	c3                   	ret    

00001abd <compute_kernel>:
    1abd:	55                   	push   %ebp
    1abe:	89 e5                	mov    %esp,%ebp
    1ac0:	83 ec 18             	sub    $0x18,%esp
    1ac3:	e8 5b 00 00 00       	call   1b23 <__x86.get_pc_thunk.ax>
    1ac8:	05 c8 24 00 00       	add    $0x24c8,%eax
    1acd:	8b 45 08             	mov    0x8(%ebp),%eax
    1ad0:	89 45 e8             	mov    %eax,-0x18(%ebp)
    1ad3:	8b 45 0c             	mov    0xc(%ebp),%eax
    1ad6:	89 45 ec             	mov    %eax,-0x14(%ebp)
    1ad9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
    1ae0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
    1ae7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
    1aee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    1af5:	eb 14                	jmp    1b0b <compute_kernel+0x4e>
    1af7:	8b 45 f8             	mov    -0x8(%ebp),%eax
    1afa:	8b 55 fc             	mov    -0x4(%ebp),%edx
    1afd:	01 45 f0             	add    %eax,-0x10(%ebp)
    1b00:	11 55 f4             	adc    %edx,-0xc(%ebp)
    1b03:	83 45 f8 01          	addl   $0x1,-0x8(%ebp)
    1b07:	83 55 fc 00          	adcl   $0x0,-0x4(%ebp)
    1b0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
    1b0e:	8b 55 fc             	mov    -0x4(%ebp),%edx
    1b11:	3b 45 e8             	cmp    -0x18(%ebp),%eax
    1b14:	89 d0                	mov    %edx,%eax
    1b16:	1b 45 ec             	sbb    -0x14(%ebp),%eax
    1b19:	72 dc                	jb     1af7 <compute_kernel+0x3a>
    1b1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
    1b1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
    1b21:	c9                   	leave  
    1b22:	c3                   	ret    

00001b23 <__x86.get_pc_thunk.ax>:
    1b23:	8b 04 24             	mov    (%esp),%eax
    1b26:	c3                   	ret    

00001b27 <__stack_chk_fail_local>:
    1b27:	53                   	push   %ebx
    1b28:	e8 65 f6 ff ff       	call   1192 <__x86.get_pc_thunk.bx>
    1b2d:	81 c3 63 24 00 00    	add    $0x2463,%ebx
    1b33:	83 ec 08             	sub    $0x8,%esp
    1b36:	e8 55 f5 ff ff       	call   1090 <__stack_chk_fail@plt>
    1b3b:	83 c4 08             	add    $0x8,%esp
    1b3e:	5b                   	pop    %ebx
    1b3f:	c3                   	ret    

00001b40 <__divdi3>:
    1b40:	55                   	push   %ebp
    1b41:	57                   	push   %edi
    1b42:	56                   	push   %esi
    1b43:	53                   	push   %ebx
    1b44:	83 ec 1c             	sub    $0x1c,%esp
    1b47:	8b 5c 24 34          	mov    0x34(%esp),%ebx
    1b4b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
    1b4f:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
    1b56:	00 
    1b57:	8b 44 24 38          	mov    0x38(%esp),%eax
    1b5b:	8b 54 24 3c          	mov    0x3c(%esp),%edx
    1b5f:	89 0c 24             	mov    %ecx,(%esp)
    1b62:	89 dd                	mov    %ebx,%ebp
    1b64:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    1b68:	85 db                	test   %ebx,%ebx
    1b6a:	79 18                	jns    1b84 <__divdi3+0x44>
    1b6c:	f7 d9                	neg    %ecx
    1b6e:	c7 44 24 08 ff ff ff 	movl   $0xffffffff,0x8(%esp)
    1b75:	ff 
    1b76:	83 d3 00             	adc    $0x0,%ebx
    1b79:	89 0c 24             	mov    %ecx,(%esp)
    1b7c:	f7 db                	neg    %ebx
    1b7e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    1b82:	89 dd                	mov    %ebx,%ebp
    1b84:	89 d3                	mov    %edx,%ebx
    1b86:	85 d2                	test   %edx,%edx
    1b88:	79 0d                	jns    1b97 <__divdi3+0x57>
    1b8a:	f7 d8                	neg    %eax
    1b8c:	f7 54 24 08          	notl   0x8(%esp)
    1b90:	83 d2 00             	adc    $0x0,%edx
    1b93:	f7 da                	neg    %edx
    1b95:	89 d3                	mov    %edx,%ebx
    1b97:	89 c7                	mov    %eax,%edi
    1b99:	8b 04 24             	mov    (%esp),%eax
    1b9c:	85 db                	test   %ebx,%ebx
    1b9e:	75 10                	jne    1bb0 <__divdi3+0x70>
    1ba0:	39 ef                	cmp    %ebp,%edi
    1ba2:	76 54                	jbe    1bf8 <__divdi3+0xb8>
    1ba4:	89 ea                	mov    %ebp,%edx
    1ba6:	31 f6                	xor    %esi,%esi
    1ba8:	f7 f7                	div    %edi
    1baa:	89 c1                	mov    %eax,%ecx
    1bac:	eb 0a                	jmp    1bb8 <__divdi3+0x78>
    1bae:	66 90                	xchg   %ax,%ax
    1bb0:	39 eb                	cmp    %ebp,%ebx
    1bb2:	76 24                	jbe    1bd8 <__divdi3+0x98>
    1bb4:	31 f6                	xor    %esi,%esi
    1bb6:	31 c9                	xor    %ecx,%ecx
    1bb8:	89 c8                	mov    %ecx,%eax
    1bba:	8b 4c 24 08          	mov    0x8(%esp),%ecx
    1bbe:	89 f2                	mov    %esi,%edx
    1bc0:	85 c9                	test   %ecx,%ecx
    1bc2:	74 07                	je     1bcb <__divdi3+0x8b>
    1bc4:	f7 d8                	neg    %eax
    1bc6:	83 d2 00             	adc    $0x0,%edx
    1bc9:	f7 da                	neg    %edx
    1bcb:	83 c4 1c             	add    $0x1c,%esp
    1bce:	5b                   	pop    %ebx
    1bcf:	5e                   	pop    %esi
    1bd0:	5f                   	pop    %edi
    1bd1:	5d                   	pop    %ebp
    1bd2:	c3                   	ret    
    1bd3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1bd7:	90                   	nop
    1bd8:	0f bd f3             	bsr    %ebx,%esi
    1bdb:	83 f6 1f             	xor    $0x1f,%esi
    1bde:	75 40                	jne    1c20 <__divdi3+0xe0>
    1be0:	39 eb                	cmp    %ebp,%ebx
    1be2:	72 07                	jb     1beb <__divdi3+0xab>
    1be4:	31 c9                	xor    %ecx,%ecx
    1be6:	3b 3c 24             	cmp    (%esp),%edi
    1be9:	77 cd                	ja     1bb8 <__divdi3+0x78>
    1beb:	b9 01 00 00 00       	mov    $0x1,%ecx
    1bf0:	eb c6                	jmp    1bb8 <__divdi3+0x78>
    1bf2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    1bf8:	85 ff                	test   %edi,%edi
    1bfa:	75 0b                	jne    1c07 <__divdi3+0xc7>
    1bfc:	b8 01 00 00 00       	mov    $0x1,%eax
    1c01:	31 d2                	xor    %edx,%edx
    1c03:	f7 f3                	div    %ebx
    1c05:	89 c7                	mov    %eax,%edi
    1c07:	31 d2                	xor    %edx,%edx
    1c09:	89 e8                	mov    %ebp,%eax
    1c0b:	f7 f7                	div    %edi
    1c0d:	89 c6                	mov    %eax,%esi
    1c0f:	8b 04 24             	mov    (%esp),%eax
    1c12:	f7 f7                	div    %edi
    1c14:	89 c1                	mov    %eax,%ecx
    1c16:	eb a0                	jmp    1bb8 <__divdi3+0x78>
    1c18:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    1c1f:	90                   	nop
    1c20:	b8 20 00 00 00       	mov    $0x20,%eax
    1c25:	89 f1                	mov    %esi,%ecx
    1c27:	89 fa                	mov    %edi,%edx
    1c29:	29 f0                	sub    %esi,%eax
    1c2b:	d3 e3                	shl    %cl,%ebx
    1c2d:	89 c1                	mov    %eax,%ecx
    1c2f:	d3 ea                	shr    %cl,%edx
    1c31:	89 f1                	mov    %esi,%ecx
    1c33:	09 da                	or     %ebx,%edx
    1c35:	d3 e7                	shl    %cl,%edi
    1c37:	89 eb                	mov    %ebp,%ebx
    1c39:	89 c1                	mov    %eax,%ecx
    1c3b:	d3 eb                	shr    %cl,%ebx
    1c3d:	89 54 24 0c          	mov    %edx,0xc(%esp)
    1c41:	89 f1                	mov    %esi,%ecx
    1c43:	8b 14 24             	mov    (%esp),%edx
    1c46:	d3 e5                	shl    %cl,%ebp
    1c48:	89 c1                	mov    %eax,%ecx
    1c4a:	d3 ea                	shr    %cl,%edx
    1c4c:	09 d5                	or     %edx,%ebp
    1c4e:	89 da                	mov    %ebx,%edx
    1c50:	89 e8                	mov    %ebp,%eax
    1c52:	f7 74 24 0c          	divl   0xc(%esp)
    1c56:	89 d3                	mov    %edx,%ebx
    1c58:	89 c5                	mov    %eax,%ebp
    1c5a:	f7 e7                	mul    %edi
    1c5c:	39 d3                	cmp    %edx,%ebx
    1c5e:	72 20                	jb     1c80 <__divdi3+0x140>
    1c60:	8b 3c 24             	mov    (%esp),%edi
    1c63:	89 f1                	mov    %esi,%ecx
    1c65:	d3 e7                	shl    %cl,%edi
    1c67:	39 c7                	cmp    %eax,%edi
    1c69:	73 04                	jae    1c6f <__divdi3+0x12f>
    1c6b:	39 d3                	cmp    %edx,%ebx
    1c6d:	74 11                	je     1c80 <__divdi3+0x140>
    1c6f:	89 e9                	mov    %ebp,%ecx
    1c71:	31 f6                	xor    %esi,%esi
    1c73:	e9 40 ff ff ff       	jmp    1bb8 <__divdi3+0x78>
    1c78:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    1c7f:	90                   	nop
    1c80:	8d 4d ff             	lea    -0x1(%ebp),%ecx
    1c83:	31 f6                	xor    %esi,%esi
    1c85:	e9 2e ff ff ff       	jmp    1bb8 <__divdi3+0x78>
    1c8a:	66 90                	xchg   %ax,%ax
    1c8c:	66 90                	xchg   %ax,%ax
    1c8e:	66 90                	xchg   %ax,%ax

00001c90 <__do_global_ctors_aux>:
    1c90:	e8 95 f6 ff ff       	call   132a <__x86.get_pc_thunk.dx>
    1c95:	81 c2 fb 22 00 00    	add    $0x22fb,%edx
    1c9b:	8b 82 30 ff ff ff    	mov    -0xd0(%edx),%eax
    1ca1:	83 f8 ff             	cmp    $0xffffffff,%eax
    1ca4:	74 2a                	je     1cd0 <__do_global_ctors_aux+0x40>
    1ca6:	55                   	push   %ebp
    1ca7:	89 e5                	mov    %esp,%ebp
    1ca9:	53                   	push   %ebx
    1caa:	8d 9a 30 ff ff ff    	lea    -0xd0(%edx),%ebx
    1cb0:	83 ec 04             	sub    $0x4,%esp
    1cb3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1cb7:	90                   	nop
    1cb8:	ff d0                	call   *%eax
    1cba:	8b 43 fc             	mov    -0x4(%ebx),%eax
    1cbd:	83 eb 04             	sub    $0x4,%ebx
    1cc0:	83 f8 ff             	cmp    $0xffffffff,%eax
    1cc3:	75 f3                	jne    1cb8 <__do_global_ctors_aux+0x28>
    1cc5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    1cc8:	c9                   	leave  
    1cc9:	c3                   	ret    
    1cca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    1cd0:	c3                   	ret    

Disassembly of section .fini:

00001cd1 <_fini>:
    1cd1:	83 ec 0c             	sub    $0xc,%esp
    1cd4:	e8 57 f5 ff ff       	call   1230 <__do_global_dtors_aux>
    1cd9:	83 c4 0c             	add    $0xc,%esp
    1cdc:	c3                   	ret    
