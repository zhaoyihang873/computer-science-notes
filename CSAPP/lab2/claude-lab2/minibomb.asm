
minibomb:     file format elf64-x86-64


Disassembly of section .init:

0000000000401000 <_init>:
  401000:	f3 0f 1e fa          	endbr64
  401004:	48 83 ec 08          	sub    $0x8,%rsp
  401008:	48 8b 05 d1 2f 00 00 	mov    0x2fd1(%rip),%rax        # 403fe0 <__gmon_start__@Base>
  40100f:	48 85 c0             	test   %rax,%rax
  401012:	74 02                	je     401016 <_init+0x16>
  401014:	ff d0                	call   *%rax
  401016:	48 83 c4 08          	add    $0x8,%rsp
  40101a:	c3                   	ret

Disassembly of section .plt:

0000000000401020 <puts@plt-0x10>:
  401020:	ff 35 ca 2f 00 00    	push   0x2fca(%rip)        # 403ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  401026:	ff 25 cc 2f 00 00    	jmp    *0x2fcc(%rip)        # 403ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
  40102c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401030 <puts@plt>:
  401030:	ff 25 ca 2f 00 00    	jmp    *0x2fca(%rip)        # 404000 <puts@GLIBC_2.2.5>
  401036:	68 00 00 00 00       	push   $0x0
  40103b:	e9 e0 ff ff ff       	jmp    401020 <_init+0x20>

0000000000401040 <strcspn@plt>:
  401040:	ff 25 c2 2f 00 00    	jmp    *0x2fc2(%rip)        # 404008 <strcspn@GLIBC_2.2.5>
  401046:	68 01 00 00 00       	push   $0x1
  40104b:	e9 d0 ff ff ff       	jmp    401020 <_init+0x20>

0000000000401050 <fgets@plt>:
  401050:	ff 25 ba 2f 00 00    	jmp    *0x2fba(%rip)        # 404010 <fgets@GLIBC_2.2.5>
  401056:	68 02 00 00 00       	push   $0x2
  40105b:	e9 c0 ff ff ff       	jmp    401020 <_init+0x20>

0000000000401060 <__isoc99_sscanf@plt>:
  401060:	ff 25 b2 2f 00 00    	jmp    *0x2fb2(%rip)        # 404018 <__isoc99_sscanf@GLIBC_2.7>
  401066:	68 03 00 00 00       	push   $0x3
  40106b:	e9 b0 ff ff ff       	jmp    401020 <_init+0x20>

0000000000401070 <__printf_chk@plt>:
  401070:	ff 25 aa 2f 00 00    	jmp    *0x2faa(%rip)        # 404020 <__printf_chk@GLIBC_2.3.4>
  401076:	68 04 00 00 00       	push   $0x4
  40107b:	e9 a0 ff ff ff       	jmp    401020 <_init+0x20>

0000000000401080 <fopen@plt>:
  401080:	ff 25 a2 2f 00 00    	jmp    *0x2fa2(%rip)        # 404028 <fopen@GLIBC_2.2.5>
  401086:	68 05 00 00 00       	push   $0x5
  40108b:	e9 90 ff ff ff       	jmp    401020 <_init+0x20>

0000000000401090 <perror@plt>:
  401090:	ff 25 9a 2f 00 00    	jmp    *0x2f9a(%rip)        # 404030 <perror@GLIBC_2.2.5>
  401096:	68 06 00 00 00       	push   $0x6
  40109b:	e9 80 ff ff ff       	jmp    401020 <_init+0x20>

00000000004010a0 <exit@plt>:
  4010a0:	ff 25 92 2f 00 00    	jmp    *0x2f92(%rip)        # 404038 <exit@GLIBC_2.2.5>
  4010a6:	68 07 00 00 00       	push   $0x7
  4010ab:	e9 70 ff ff ff       	jmp    401020 <_init+0x20>

Disassembly of section .text:

00000000004010b0 <_start>:
  4010b0:	f3 0f 1e fa          	endbr64
  4010b4:	31 ed                	xor    %ebp,%ebp
  4010b6:	49 89 d1             	mov    %rdx,%r9
  4010b9:	5e                   	pop    %rsi
  4010ba:	48 89 e2             	mov    %rsp,%rdx
  4010bd:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  4010c1:	50                   	push   %rax
  4010c2:	54                   	push   %rsp
  4010c3:	45 31 c0             	xor    %r8d,%r8d
  4010c6:	31 c9                	xor    %ecx,%ecx
  4010c8:	48 c7 c7 0d 15 40 00 	mov    $0x40150d,%rdi
  4010cf:	ff 15 03 2f 00 00    	call   *0x2f03(%rip)        # 403fd8 <__libc_start_main@GLIBC_2.34>
  4010d5:	f4                   	hlt
  4010d6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4010dd:	00 00 00 

00000000004010e0 <_dl_relocate_static_pie>:
  4010e0:	f3 0f 1e fa          	endbr64
  4010e4:	c3                   	ret
  4010e5:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4010ec:	00 00 00 
  4010ef:	90                   	nop

00000000004010f0 <deregister_tm_clones>:
  4010f0:	b8 b0 40 40 00       	mov    $0x4040b0,%eax
  4010f5:	48 3d b0 40 40 00    	cmp    $0x4040b0,%rax
  4010fb:	74 13                	je     401110 <deregister_tm_clones+0x20>
  4010fd:	b8 00 00 00 00       	mov    $0x0,%eax
  401102:	48 85 c0             	test   %rax,%rax
  401105:	74 09                	je     401110 <deregister_tm_clones+0x20>
  401107:	bf b0 40 40 00       	mov    $0x4040b0,%edi
  40110c:	ff e0                	jmp    *%rax
  40110e:	66 90                	xchg   %ax,%ax
  401110:	c3                   	ret
  401111:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401118:	00 00 00 00 
  40111c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401120 <register_tm_clones>:
  401120:	be b0 40 40 00       	mov    $0x4040b0,%esi
  401125:	48 81 ee b0 40 40 00 	sub    $0x4040b0,%rsi
  40112c:	48 89 f0             	mov    %rsi,%rax
  40112f:	48 c1 ee 3f          	shr    $0x3f,%rsi
  401133:	48 c1 f8 03          	sar    $0x3,%rax
  401137:	48 01 c6             	add    %rax,%rsi
  40113a:	48 d1 fe             	sar    $1,%rsi
  40113d:	74 11                	je     401150 <register_tm_clones+0x30>
  40113f:	b8 00 00 00 00       	mov    $0x0,%eax
  401144:	48 85 c0             	test   %rax,%rax
  401147:	74 07                	je     401150 <register_tm_clones+0x30>
  401149:	bf b0 40 40 00       	mov    $0x4040b0,%edi
  40114e:	ff e0                	jmp    *%rax
  401150:	c3                   	ret
  401151:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401158:	00 00 00 00 
  40115c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401160 <__do_global_dtors_aux>:
  401160:	f3 0f 1e fa          	endbr64
  401164:	80 3d 4d 2f 00 00 00 	cmpb   $0x0,0x2f4d(%rip)        # 4040b8 <completed.0>
  40116b:	75 13                	jne    401180 <__do_global_dtors_aux+0x20>
  40116d:	55                   	push   %rbp
  40116e:	48 89 e5             	mov    %rsp,%rbp
  401171:	e8 7a ff ff ff       	call   4010f0 <deregister_tm_clones>
  401176:	c6 05 3b 2f 00 00 01 	movb   $0x1,0x2f3b(%rip)        # 4040b8 <completed.0>
  40117d:	5d                   	pop    %rbp
  40117e:	c3                   	ret
  40117f:	90                   	nop
  401180:	c3                   	ret
  401181:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401188:	00 00 00 00 
  40118c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401190 <frame_dummy>:
  401190:	f3 0f 1e fa          	endbr64
  401194:	eb 8a                	jmp    401120 <register_tm_clones>

0000000000401196 <string_length>:
  401196:	b8 00 00 00 00       	mov    $0x0,%eax
  40119b:	eb 06                	jmp    4011a3 <string_length+0xd>
  40119d:	83 c0 01             	add    $0x1,%eax
  4011a0:	48 89 d7             	mov    %rdx,%rdi
  4011a3:	48 8d 57 01          	lea    0x1(%rdi),%rdx
  4011a7:	80 3f 00             	cmpb   $0x0,(%rdi)
  4011aa:	75 f1                	jne    40119d <string_length+0x7>
  4011ac:	c3                   	ret

00000000004011ad <ways>:
  4011ad:	85 ff                	test   %edi,%edi
  4011af:	0f 94 c0             	sete   %al
  4011b2:	85 f6                	test   %esi,%esi
  4011b4:	0f 94 c2             	sete   %dl
  4011b7:	08 d0                	or     %dl,%al
  4011b9:	74 06                	je     4011c1 <ways+0x14>
  4011bb:	b8 01 00 00 00       	mov    $0x1,%eax
  4011c0:	c3                   	ret
  4011c1:	41 54                	push   %r12
  4011c3:	55                   	push   %rbp
  4011c4:	53                   	push   %rbx
  4011c5:	89 fd                	mov    %edi,%ebp
  4011c7:	89 f3                	mov    %esi,%ebx
  4011c9:	8d 7f ff             	lea    -0x1(%rdi),%edi
  4011cc:	e8 dc ff ff ff       	call   4011ad <ways>
  4011d1:	41 89 c4             	mov    %eax,%r12d
  4011d4:	8d 73 ff             	lea    -0x1(%rbx),%esi
  4011d7:	89 ef                	mov    %ebp,%edi
  4011d9:	e8 cf ff ff ff       	call   4011ad <ways>
  4011de:	44 01 e0             	add    %r12d,%eax
  4011e1:	5b                   	pop    %rbx
  4011e2:	5d                   	pop    %rbp
  4011e3:	41 5c                	pop    %r12
  4011e5:	c3                   	ret

00000000004011e6 <explode_bomb>:
  4011e6:	50                   	push   %rax
  4011e7:	58                   	pop    %rax
  4011e8:	48 83 ec 08          	sub    $0x8,%rsp
  4011ec:	bf 04 20 40 00       	mov    $0x402004,%edi
  4011f1:	e8 3a fe ff ff       	call   401030 <puts@plt>
  4011f6:	bf 0d 20 40 00       	mov    $0x40200d,%edi
  4011fb:	e8 30 fe ff ff       	call   401030 <puts@plt>
  401200:	bf 08 00 00 00       	mov    $0x8,%edi
  401205:	e8 96 fe ff ff       	call   4010a0 <exit@plt>

000000000040120a <read_six_numbers>:
  40120a:	48 83 ec 08          	sub    $0x8,%rsp
  40120e:	48 89 f2             	mov    %rsi,%rdx
  401211:	48 8d 4e 04          	lea    0x4(%rsi),%rcx
  401215:	48 8d 46 14          	lea    0x14(%rsi),%rax
  401219:	50                   	push   %rax
  40121a:	48 8d 46 10          	lea    0x10(%rsi),%rax
  40121e:	50                   	push   %rax
  40121f:	4c 8d 4e 0c          	lea    0xc(%rsi),%r9
  401223:	4c 8d 46 08          	lea    0x8(%rsi),%r8
  401227:	be 29 20 40 00       	mov    $0x402029,%esi
  40122c:	b8 00 00 00 00       	mov    $0x0,%eax
  401231:	e8 2a fe ff ff       	call   401060 <__isoc99_sscanf@plt>
  401236:	48 83 c4 10          	add    $0x10,%rsp
  40123a:	83 f8 05             	cmp    $0x5,%eax
  40123d:	7e 05                	jle    401244 <read_six_numbers+0x3a>
  40123f:	48 83 c4 08          	add    $0x8,%rsp
  401243:	c3                   	ret
  401244:	e8 9d ff ff ff       	call   4011e6 <explode_bomb>

0000000000401249 <phase_2>:
  401249:	48 83 ec 28          	sub    $0x28,%rsp
  40124d:	48 89 e6             	mov    %rsp,%rsi
  401250:	e8 b5 ff ff ff       	call   40120a <read_six_numbers>
  401255:	8b 04 24             	mov    (%rsp),%eax
  401258:	83 f8 01             	cmp    $0x1,%eax
  40125b:	75 1e                	jne    40127b <phase_2+0x32>
  40125d:	83 f8 05             	cmp    $0x5,%eax
  401260:	7f 23                	jg     401285 <phase_2+0x3c>
  401262:	48 63 d0             	movslq %eax,%rdx
  401265:	8d 48 ff             	lea    -0x1(%rax),%ecx
  401268:	48 63 c9             	movslq %ecx,%rcx
  40126b:	8b 0c 8c             	mov    (%rsp,%rcx,4),%ecx
  40126e:	8d 0c 48             	lea    (%rax,%rcx,2),%ecx
  401271:	39 0c 94             	cmp    %ecx,(%rsp,%rdx,4)
  401274:	75 0a                	jne    401280 <phase_2+0x37>
  401276:	83 c0 01             	add    $0x1,%eax
  401279:	eb e2                	jmp    40125d <phase_2+0x14>
  40127b:	e8 66 ff ff ff       	call   4011e6 <explode_bomb>
  401280:	e8 61 ff ff ff       	call   4011e6 <explode_bomb>
  401285:	48 83 c4 28          	add    $0x28,%rsp
  401289:	c3                   	ret

000000000040128a <phase_3>:
  40128a:	48 83 ec 18          	sub    $0x18,%rsp
  40128e:	48 8d 4c 24 08       	lea    0x8(%rsp),%rcx
  401293:	48 8d 54 24 0c       	lea    0xc(%rsp),%rdx
  401298:	be 35 20 40 00       	mov    $0x402035,%esi
  40129d:	b8 00 00 00 00       	mov    $0x0,%eax
  4012a2:	e8 b9 fd ff ff       	call   401060 <__isoc99_sscanf@plt>
  4012a7:	83 f8 02             	cmp    $0x2,%eax
  4012aa:	75 12                	jne    4012be <phase_3+0x34>
  4012ac:	83 7c 24 0c 06       	cmpl   $0x6,0xc(%rsp)
  4012b1:	77 42                	ja     4012f5 <phase_3+0x6b>
  4012b3:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  4012b7:	ff 24 c5 70 20 40 00 	jmp    *0x402070(,%rax,8)
  4012be:	e8 23 ff ff ff       	call   4011e6 <explode_bomb>
  4012c3:	b8 00 00 00 00       	mov    $0x0,%eax
  4012c8:	83 c0 32             	add    $0x32,%eax
  4012cb:	83 c0 14             	add    $0x14,%eax
  4012ce:	39 44 24 08          	cmp    %eax,0x8(%rsp)
  4012d2:	75 34                	jne    401308 <phase_3+0x7e>
  4012d4:	48 83 c4 18          	add    $0x18,%rsp
  4012d8:	c3                   	ret
  4012d9:	b8 64 00 00 00       	mov    $0x64,%eax
  4012de:	eb e8                	jmp    4012c8 <phase_3+0x3e>
  4012e0:	b8 00 00 00 00       	mov    $0x0,%eax
  4012e5:	eb e4                	jmp    4012cb <phase_3+0x41>
  4012e7:	b8 63 01 00 00       	mov    $0x163,%eax
  4012ec:	eb e0                	jmp    4012ce <phase_3+0x44>
  4012ee:	b8 f9 ff ff ff       	mov    $0xfffffff9,%eax
  4012f3:	eb d9                	jmp    4012ce <phase_3+0x44>
  4012f5:	e8 ec fe ff ff       	call   4011e6 <explode_bomb>
  4012fa:	b8 d3 00 00 00       	mov    $0xd3,%eax
  4012ff:	eb cd                	jmp    4012ce <phase_3+0x44>
  401301:	b8 8d 00 00 00       	mov    $0x8d,%eax
  401306:	eb c6                	jmp    4012ce <phase_3+0x44>
  401308:	e8 d9 fe ff ff       	call   4011e6 <explode_bomb>

000000000040130d <phase_4>:
  40130d:	48 83 ec 18          	sub    $0x18,%rsp
  401311:	48 8d 4c 24 08       	lea    0x8(%rsp),%rcx
  401316:	48 8d 54 24 0c       	lea    0xc(%rsp),%rdx
  40131b:	be 35 20 40 00       	mov    $0x402035,%esi
  401320:	b8 00 00 00 00       	mov    $0x0,%eax
  401325:	e8 36 fd ff ff       	call   401060 <__isoc99_sscanf@plt>
  40132a:	83 f8 02             	cmp    $0x2,%eax
  40132d:	75 21                	jne    401350 <phase_4+0x43>
  40132f:	8b 7c 24 0c          	mov    0xc(%rsp),%edi
  401333:	83 ff 06             	cmp    $0x6,%edi
  401336:	77 1d                	ja     401355 <phase_4+0x48>
  401338:	8b 74 24 08          	mov    0x8(%rsp),%esi
  40133c:	83 fe 06             	cmp    $0x6,%esi
  40133f:	77 14                	ja     401355 <phase_4+0x48>
  401341:	e8 67 fe ff ff       	call   4011ad <ways>
  401346:	83 f8 14             	cmp    $0x14,%eax
  401349:	75 0f                	jne    40135a <phase_4+0x4d>
  40134b:	48 83 c4 18          	add    $0x18,%rsp
  40134f:	c3                   	ret
  401350:	e8 91 fe ff ff       	call   4011e6 <explode_bomb>
  401355:	e8 8c fe ff ff       	call   4011e6 <explode_bomb>
  40135a:	e8 87 fe ff ff       	call   4011e6 <explode_bomb>

000000000040135f <phase_6>:
  40135f:	48 83 ec 58          	sub    $0x58,%rsp
  401363:	48 8d 74 24 30       	lea    0x30(%rsp),%rsi
  401368:	e8 9d fe ff ff       	call   40120a <read_six_numbers>
  40136d:	be 00 00 00 00       	mov    $0x0,%esi
  401372:	83 fe 05             	cmp    $0x5,%esi
  401375:	7f 31                	jg     4013a8 <phase_6+0x49>
  401377:	48 63 c6             	movslq %esi,%rax
  40137a:	8b 4c 84 30          	mov    0x30(%rsp,%rax,4),%ecx
  40137e:	8d 41 ff             	lea    -0x1(%rcx),%eax
  401381:	83 f8 05             	cmp    $0x5,%eax
  401384:	77 07                	ja     40138d <phase_6+0x2e>
  401386:	83 c6 01             	add    $0x1,%esi
  401389:	89 f0                	mov    %esi,%eax
  40138b:	eb 08                	jmp    401395 <phase_6+0x36>
  40138d:	e8 54 fe ff ff       	call   4011e6 <explode_bomb>
  401392:	83 c0 01             	add    $0x1,%eax
  401395:	83 f8 05             	cmp    $0x5,%eax
  401398:	7f d8                	jg     401372 <phase_6+0x13>
  40139a:	48 63 d0             	movslq %eax,%rdx
  40139d:	3b 4c 94 30          	cmp    0x30(%rsp,%rdx,4),%ecx
  4013a1:	75 ef                	jne    401392 <phase_6+0x33>
  4013a3:	e8 3e fe ff ff       	call   4011e6 <explode_bomb>
  4013a8:	be 00 00 00 00       	mov    $0x0,%esi
  4013ad:	eb 07                	jmp    4013b6 <phase_6+0x57>
  4013af:	48 89 14 cc          	mov    %rdx,(%rsp,%rcx,8)
  4013b3:	83 c6 01             	add    $0x1,%esi
  4013b6:	83 fe 05             	cmp    $0x5,%esi
  4013b9:	7f 1c                	jg     4013d7 <phase_6+0x78>
  4013bb:	b8 01 00 00 00       	mov    $0x1,%eax
  4013c0:	ba 50 40 40 00       	mov    $0x404050,%edx
  4013c5:	48 63 ce             	movslq %esi,%rcx
  4013c8:	39 44 8c 30          	cmp    %eax,0x30(%rsp,%rcx,4)
  4013cc:	7e e1                	jle    4013af <phase_6+0x50>
  4013ce:	48 8b 52 08          	mov    0x8(%rdx),%rdx
  4013d2:	83 c0 01             	add    $0x1,%eax
  4013d5:	eb ee                	jmp    4013c5 <phase_6+0x66>
  4013d7:	b8 00 00 00 00       	mov    $0x0,%eax
  4013dc:	83 f8 04             	cmp    $0x4,%eax
  4013df:	7f 1c                	jg     4013fd <phase_6+0x9e>
  4013e1:	48 63 d0             	movslq %eax,%rdx
  4013e4:	48 8b 0c d4          	mov    (%rsp,%rdx,8),%rcx
  4013e8:	83 c0 01             	add    $0x1,%eax
  4013eb:	48 63 d0             	movslq %eax,%rdx
  4013ee:	48 8b 14 d4          	mov    (%rsp,%rdx,8),%rdx
  4013f2:	8b 3a                	mov    (%rdx),%edi
  4013f4:	39 39                	cmp    %edi,(%rcx)
  4013f6:	7d e4                	jge    4013dc <phase_6+0x7d>
  4013f8:	e8 e9 fd ff ff       	call   4011e6 <explode_bomb>
  4013fd:	48 83 c4 58          	add    $0x58,%rsp
  401401:	c3                   	ret

0000000000401402 <strings_not_equal>:
  401402:	41 54                	push   %r12
  401404:	55                   	push   %rbp
  401405:	53                   	push   %rbx
  401406:	48 89 fb             	mov    %rdi,%rbx
  401409:	48 89 f5             	mov    %rsi,%rbp
  40140c:	e8 85 fd ff ff       	call   401196 <string_length>
  401411:	41 89 c4             	mov    %eax,%r12d
  401414:	48 89 ef             	mov    %rbp,%rdi
  401417:	e8 7a fd ff ff       	call   401196 <string_length>
  40141c:	41 39 c4             	cmp    %eax,%r12d
  40141f:	74 12                	je     401433 <strings_not_equal+0x31>
  401421:	b8 01 00 00 00       	mov    $0x1,%eax
  401426:	5b                   	pop    %rbx
  401427:	5d                   	pop    %rbp
  401428:	41 5c                	pop    %r12
  40142a:	c3                   	ret
  40142b:	48 83 c3 01          	add    $0x1,%rbx
  40142f:	48 83 c5 01          	add    $0x1,%rbp
  401433:	0f b6 03             	movzbl (%rbx),%eax
  401436:	84 c0                	test   %al,%al
  401438:	74 0c                	je     401446 <strings_not_equal+0x44>
  40143a:	38 45 00             	cmp    %al,0x0(%rbp)
  40143d:	74 ec                	je     40142b <strings_not_equal+0x29>
  40143f:	b8 01 00 00 00       	mov    $0x1,%eax
  401444:	eb e0                	jmp    401426 <strings_not_equal+0x24>
  401446:	b8 00 00 00 00       	mov    $0x0,%eax
  40144b:	eb d9                	jmp    401426 <strings_not_equal+0x24>

000000000040144d <phase_1>:
  40144d:	48 83 ec 08          	sub    $0x8,%rsp
  401451:	be c8 20 40 00       	mov    $0x4020c8,%esi
  401456:	e8 a7 ff ff ff       	call   401402 <strings_not_equal>
  40145b:	85 c0                	test   %eax,%eax
  40145d:	75 05                	jne    401464 <phase_1+0x17>
  40145f:	48 83 c4 08          	add    $0x8,%rsp
  401463:	c3                   	ret
  401464:	e8 7d fd ff ff       	call   4011e6 <explode_bomb>

0000000000401469 <phase_5>:
  401469:	53                   	push   %rbx
  40146a:	48 83 ec 10          	sub    $0x10,%rsp
  40146e:	48 89 fb             	mov    %rdi,%rbx
  401471:	e8 20 fd ff ff       	call   401196 <string_length>
  401476:	83 f8 06             	cmp    $0x6,%eax
  401479:	75 07                	jne    401482 <phase_5+0x19>
  40147b:	b8 00 00 00 00       	mov    $0x0,%eax
  401480:	eb 1d                	jmp    40149f <phase_5+0x36>
  401482:	e8 5f fd ff ff       	call   4011e6 <explode_bomb>
  401487:	48 63 c8             	movslq %eax,%rcx
  40148a:	0f b6 14 0b          	movzbl (%rbx,%rcx,1),%edx
  40148e:	83 e2 0f             	and    $0xf,%edx
  401491:	0f b6 92 b0 20 40 00 	movzbl 0x4020b0(%rdx),%edx
  401498:	88 54 0c 09          	mov    %dl,0x9(%rsp,%rcx,1)
  40149c:	83 c0 01             	add    $0x1,%eax
  40149f:	83 f8 05             	cmp    $0x5,%eax
  4014a2:	7e e3                	jle    401487 <phase_5+0x1e>
  4014a4:	c6 44 24 0f 00       	movb   $0x0,0xf(%rsp)
  4014a9:	be 3b 20 40 00       	mov    $0x40203b,%esi
  4014ae:	48 8d 7c 24 09       	lea    0x9(%rsp),%rdi
  4014b3:	e8 4a ff ff ff       	call   401402 <strings_not_equal>
  4014b8:	85 c0                	test   %eax,%eax
  4014ba:	75 06                	jne    4014c2 <phase_5+0x59>
  4014bc:	48 83 c4 10          	add    $0x10,%rsp
  4014c0:	5b                   	pop    %rbx
  4014c1:	c3                   	ret
  4014c2:	e8 1f fd ff ff       	call   4011e6 <explode_bomb>

00000000004014c7 <phase_defused>:
  4014c7:	48 83 ec 08          	sub    $0x8,%rsp
  4014cb:	8b 05 eb 2b 00 00    	mov    0x2beb(%rip),%eax        # 4040bc <phases_done>
  4014d1:	8d 50 01             	lea    0x1(%rax),%edx
  4014d4:	89 15 e2 2b 00 00    	mov    %edx,0x2be2(%rip)        # 4040bc <phases_done>
  4014da:	be 58 20 40 00       	mov    $0x402058,%esi
  4014df:	bf 02 00 00 00       	mov    $0x2,%edi
  4014e4:	b8 00 00 00 00       	mov    $0x0,%eax
  4014e9:	e8 82 fb ff ff       	call   401070 <__printf_chk@plt>
  4014ee:	83 3d c7 2b 00 00 05 	cmpl   $0x5,0x2bc7(%rip)        # 4040bc <phases_done>
  4014f5:	7f 0f                	jg     401506 <phase_defused+0x3f>
  4014f7:	bf 42 20 40 00       	mov    $0x402042,%edi
  4014fc:	e8 2f fb ff ff       	call   401030 <puts@plt>
  401501:	48 83 c4 08          	add    $0x8,%rsp
  401505:	c3                   	ret
  401506:	bf f8 20 40 00       	mov    $0x4020f8,%edi
  40150b:	eb ef                	jmp    4014fc <phase_defused+0x35>

000000000040150d <main>:
  40150d:	55                   	push   %rbp
  40150e:	53                   	push   %rbx
  40150f:	48 81 ec b8 00 00 00 	sub    $0xb8,%rsp
  401516:	48 8b 2d 93 2b 00 00 	mov    0x2b93(%rip),%rbp        # 4040b0 <stdin@GLIBC_2.2.5>
  40151d:	48 c7 04 24 4d 14 40 	movq   $0x40144d,(%rsp)
  401524:	00 
  401525:	48 c7 44 24 08 49 12 	movq   $0x401249,0x8(%rsp)
  40152c:	40 00 
  40152e:	48 c7 44 24 10 8a 12 	movq   $0x40128a,0x10(%rsp)
  401535:	40 00 
  401537:	48 c7 44 24 18 0d 13 	movq   $0x40130d,0x18(%rsp)
  40153e:	40 00 
  401540:	48 c7 44 24 20 69 14 	movq   $0x401469,0x20(%rsp)
  401547:	40 00 
  401549:	48 c7 44 24 28 5f 13 	movq   $0x40135f,0x28(%rsp)
  401550:	40 00 
  401552:	83 ff 01             	cmp    $0x1,%edi
  401555:	7e 19                	jle    401570 <main+0x63>
  401557:	48 89 f3             	mov    %rsi,%rbx
  40155a:	48 8b 7e 08          	mov    0x8(%rsi),%rdi
  40155e:	be 6b 20 40 00       	mov    $0x40206b,%esi
  401563:	e8 18 fb ff ff       	call   401080 <fopen@plt>
  401568:	48 89 c5             	mov    %rax,%rbp
  40156b:	48 85 c0             	test   %rax,%rax
  40156e:	74 54                	je     4015c4 <main+0xb7>
  401570:	bf 28 21 40 00       	mov    $0x402128,%edi
  401575:	e8 b6 fa ff ff       	call   401030 <puts@plt>
  40157a:	bb 00 00 00 00       	mov    $0x0,%ebx
  40157f:	83 fb 05             	cmp    $0x5,%ebx
  401582:	7f 50                	jg     4015d4 <main+0xc7>
  401584:	48 89 ea             	mov    %rbp,%rdx
  401587:	be 80 00 00 00       	mov    $0x80,%esi
  40158c:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
  401591:	e8 ba fa ff ff       	call   401050 <fgets@plt>
  401596:	48 85 c0             	test   %rax,%rax
  401599:	74 48                	je     4015e3 <main+0xd6>
  40159b:	be 6d 20 40 00       	mov    $0x40206d,%esi
  4015a0:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
  4015a5:	e8 96 fa ff ff       	call   401040 <strcspn@plt>
  4015aa:	c6 44 04 30 00       	movb   $0x0,0x30(%rsp,%rax,1)
  4015af:	48 63 c3             	movslq %ebx,%rax
  4015b2:	48 8d 7c 24 30       	lea    0x30(%rsp),%rdi
  4015b7:	ff 14 c4             	call   *(%rsp,%rax,8)
  4015ba:	e8 08 ff ff ff       	call   4014c7 <phase_defused>
  4015bf:	83 c3 01             	add    $0x1,%ebx
  4015c2:	eb bb                	jmp    40157f <main+0x72>
  4015c4:	48 8b 7b 08          	mov    0x8(%rbx),%rdi
  4015c8:	e8 c3 fa ff ff       	call   401090 <perror@plt>
  4015cd:	b8 01 00 00 00       	mov    $0x1,%eax
  4015d2:	eb 05                	jmp    4015d9 <main+0xcc>
  4015d4:	b8 00 00 00 00       	mov    $0x0,%eax
  4015d9:	48 81 c4 b8 00 00 00 	add    $0xb8,%rsp
  4015e0:	5b                   	pop    %rbx
  4015e1:	5d                   	pop    %rbp
  4015e2:	c3                   	ret
  4015e3:	b8 00 00 00 00       	mov    $0x0,%eax
  4015e8:	eb ef                	jmp    4015d9 <main+0xcc>

Disassembly of section .fini:

00000000004015ec <_fini>:
  4015ec:	f3 0f 1e fa          	endbr64
  4015f0:	48 83 ec 08          	sub    $0x8,%rsp
  4015f4:	48 83 c4 08          	add    $0x8,%rsp
  4015f8:	c3                   	ret
