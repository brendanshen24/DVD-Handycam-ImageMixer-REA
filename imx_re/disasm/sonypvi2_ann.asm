Microsoft (R) COFF/PE Dumper Version 14.42.34435.0
Copyright (C) Microsoft Corporation.  All rights reserved.


Dump of file C:\Users\speak\.gemini\antigravity\scratch\xp_extract\WINDOWS\system32\sonypvi2.dll

PE signature found

File Type: DLL

FILE HEADER VALUES
             14C machine (x86)
               5 number of sections
        3F0181F9 time date stamp Tue Jul  1 06:43:37 2003
               0 file pointer to symbol table
               0 number of symbols
              E0 size of optional header
            210E characteristics
                   Executable
                   Line numbers stripped
                   Symbols stripped
                   32 bit word machine
                   DLL

OPTIONAL HEADER VALUES
             10B magic # (PE32)
            6.00 linker version
            7000 size of code
            7000 size of initialized data
               0 size of uninitialized data
            3C71 entry point (10003C71)
            1000 base of code
            8000 base of data
        10000000 image base (10000000 to 1000EFFF)
            1000 section alignment
            1000 file alignment
            4.00 operating system version
            0.00 image version
            4.00 subsystem version
               0 Win32 version
            F000 size of image
            1000 size of headers
               0 checksum
               2 subsystem (Windows GUI)
               0 DLL characteristics
          100000 size of stack reserve
            1000 size of stack commit
          100000 size of heap reserve
            1000 size of heap commit
               0 loader flags
              10 number of directories
            8B10 [     24D] RVA [size] of Export Directory
            8620 [      28] RVA [size] of Import Directory
            D000 [     3F8] RVA [size] of Resource Directory
               0 [       0] RVA [size] of Exception Directory
               0 [       0] RVA [size] of Certificates Directory
            E000 [     634] RVA [size] of Base Relocation Directory
               0 [       0] RVA [size] of Debug Directory
               0 [       0] RVA [size] of Architecture Directory
               0 [       0] RVA [size] of Global Pointer Directory
               0 [       0] RVA [size] of Thread Storage Directory
               0 [       0] RVA [size] of Load Configuration Directory
               0 [       0] RVA [size] of Bound Import Directory
            8000 [      E4] RVA [size] of Import Address Table Directory
               0 [       0] RVA [size] of Delay Import Directory
               0 [       0] RVA [size] of COM Descriptor Directory
               0 [       0] RVA [size] of Reserved Directory


SECTION HEADER #1
   .text name
    6716 virtual size
    1000 virtual address (10001000 to 10007715)
    7000 size of raw data
    1000 file pointer to raw data (00001000 to 00007FFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
60000020 flags
         Code
         Execute Read

  10001000: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001004: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001008: C7 01 00 00 00 00  mov         dword ptr [ecx],0
  1000100E: 66 3B 05 60 C4 00  cmp         ax,word ptr ds:[1000C460h]
            10
  10001015: 77 20              ja          10001037
  10001017: 25 FF FF 00 00     and         eax,0FFFFh
  1000101C: 8B 14 85 FC C3 00  mov         edx,dword ptr [eax*4+1000C3FCh]
            10
  10001023: 8D 04 85 FC C3 00  lea         eax,[eax*4+1000C3FCh]
            10
  1000102A: 85 D2              test        edx,edx
  1000102C: 74 06              je          10001034
  1000102E: C7 01 01 00 00 00  mov         dword ptr [ecx],1
  10001034: 8B 00              mov         eax,dword ptr [eax]
  10001036: C3                 ret
  10001037: 33 C0              xor         eax,eax
  10001039: C3                 ret
  1000103A: 90                 nop
  1000103B: 90                 nop
  1000103C: 90                 nop
  1000103D: 90                 nop
  1000103E: 90                 nop
  1000103F: 90                 nop
  10001040: FF 15 80 80 00 10  call        dword ptr ds:[10008080h]    ; KERNEL32.dll!GetLastError
  10001046: 83 F8 37           cmp         eax,37h
  10001049: 77 35              ja          10001080
  1000104B: 74 2D              je          1000107A
  1000104D: 48                 dec         eax
  1000104E: 83 F8 31           cmp         eax,31h
  10001051: 77 60              ja          100010B3
  10001053: 33 C9              xor         ecx,ecx
  10001055: 8A 88 E4 10 00 10  mov         cl,byte ptr [eax+100010E4h]
  1000105B: FF 24 8D C8 10 00  jmp         dword ptr [ecx*4+100010C8h]
            10
  10001062: B8 10 00 00 C0     mov         eax,0C0000010h
  10001067: C3                 ret
  10001068: B8 A2 00 00 C0     mov         eax,0C00000A2h
  1000106D: C3                 ret
  1000106E: B8 15 00 00 C0     mov         eax,0C0000015h
  10001073: C3                 ret
  10001074: B8 BB 00 00 C0     mov         eax,0C00000BBh
  10001079: C3                 ret
  1000107A: B8 08 00 00 C0     mov         eax,0C0000008h
  1000107F: C3                 ret
  10001080: 3D 56 04 00 00     cmp         eax,456h
  10001085: 77 1E              ja          100010A5
  10001087: 74 16              je          1000109F
  10001089: 2D 54 04 00 00     sub         eax,454h
  1000108E: 74 09              je          10001099
  10001090: 48                 dec         eax
  10001091: 75 20              jne         100010B3
  10001093: B8 76 01 00 C0     mov         eax,0C0000176h
  10001098: C3                 ret
  10001099: B8 75 01 00 C0     mov         eax,0C0000175h
  1000109E: C3                 ret
  1000109F: B8 A3 00 00 C0     mov         eax,0C00000A3h
  100010A4: C3                 ret
  100010A5: 3D 58 04 00 00     cmp         eax,458h
  100010AA: 74 13              je          100010BF
  100010AC: 3D F9 06 00 00     cmp         eax,6F9h
  100010B1: 74 06              je          100010B9
  100010B3: B8 01 00 00 C0     mov         eax,0C0000001h
  100010B8: C3                 ret
  100010B9: B8 14 00 00 C0     mov         eax,0C0000014h
  100010BE: C3                 ret
  100010BF: B8 13 00 00 C0     mov         eax,0C0000013h
  100010C4: C3                 ret
  100010C5: 8D 49 00           lea         ecx,[ecx]
  100010C8: 62 10              bound       edx,qword ptr [eax]
  100010CA: 00 10              add         byte ptr [eax],dl
  100010CC: 7A 10              jp          100010DE
  100010CE: 00 10              add         byte ptr [eax],dl
  100010D0: 68 10 00 10 9F     push        9F100010h
  100010D5: 10 00              adc         byte ptr [eax],al
  100010D7: 10 6E 10           adc         byte ptr [esi+10h],ch
  100010DA: 00 10              add         byte ptr [eax],dl
  100010DC: 74 10              je          100010EE
  100010DE: 00 10              add         byte ptr [eax],dl
  100010E0: B3 10              mov         bl,10h
  100010E2: 00 10              add         byte ptr [eax],dl
  100010E4: 00 06              add         byte ptr [esi],al
  100010E6: 06                 push        es
  100010E7: 06                 push        es
  100010E8: 06                 push        es
  100010E9: 01 06              add         dword ptr [esi],eax
  100010EB: 06                 push        es
  100010EC: 06                 push        es
  100010ED: 06                 push        es
  100010EE: 06                 push        es
  100010EF: 06                 push        es
  100010F0: 06                 push        es
  100010F1: 06                 push        es
  100010F2: 06                 push        es
  100010F3: 06                 push        es
  100010F4: 06                 push        es
  100010F5: 06                 push        es
  100010F6: 02 06              add         al,byte ptr [esi]
  100010F8: 03 06              add         eax,dword ptr [esi]
  100010FA: 06                 push        es
  100010FB: 06                 push        es
  100010FC: 06                 push        es
  100010FD: 06                 push        es
  100010FE: 04 06              add         al,6
  10001100: 06                 push        es
  10001101: 06                 push        es
  10001102: 06                 push        es
  10001103: 06                 push        es
  10001104: 06                 push        es
  10001105: 06                 push        es
  10001106: 06                 push        es
  10001107: 06                 push        es
  10001108: 06                 push        es
  10001109: 06                 push        es
  1000110A: 06                 push        es
  1000110B: 06                 push        es
  1000110C: 06                 push        es
  1000110D: 06                 push        es
  1000110E: 06                 push        es
  1000110F: 06                 push        es
  10001110: 06                 push        es
  10001111: 06                 push        es
  10001112: 06                 push        es
  10001113: 06                 push        es
  10001114: 06                 push        es
  10001115: 05 90 90 90 90     add         eax,90909090h
  1000111A: 90                 nop
  1000111B: 90                 nop
  1000111C: 90                 nop
  1000111D: 90                 nop
  1000111E: 90                 nop
  1000111F: 90                 nop
  10001120: 83 EC 08           sub         esp,8
  10001123: 53                 push        ebx
  10001124: 55                 push        ebp
  10001125: 8B 6C 24 14        mov         ebp,dword ptr [esp+14h]
  10001129: 56                 push        esi
  1000112A: 8B F5              mov         esi,ebp
  1000112C: 57                 push        edi
  1000112D: 81 E6 FF FF 00 00  and         esi,0FFFFh
  10001133: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1000113B: 8B 04 B5 AC C3 00  mov         eax,dword ptr [esi*4+1000C3ACh]
            10
  10001142: 8D 3C B5 AC C3 00  lea         edi,[esi*4+1000C3ACh]
            10
  10001149: 85 C0              test        eax,eax
  1000114B: 74 2F              je          1000117C
  1000114D: 8B 0C B5 FC C3 00  mov         ecx,dword ptr [esi*4+1000C3FCh]
            10
  10001154: 8D 44 24 1C        lea         eax,[esp+1Ch]
  10001158: 6A 00              push        0
  1000115A: 50                 push        eax
  1000115B: 6A 00              push        0
  1000115D: 6A 00              push        0
  1000115F: 6A 00              push        0
  10001161: 6A 00              push        0
  10001163: 68 18 00 09 00     push        90018h
  10001168: 51                 push        ecx
  10001169: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  1000116F: 85 C0              test        eax,eax
  10001171: 75 09              jne         1000117C
  10001173: E8 C8 FE FF FF     call        10001040
  10001178: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1000117C: 8B 04 B5 FC C3 00  mov         eax,dword ptr [esi*4+1000C3FCh]
            10
  10001183: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10001187: 6A 00              push        0
  10001189: 52                 push        edx
  1000118A: 8D 1C B5 FC C3 00  lea         ebx,[esi*4+1000C3FCh]
            10
  10001191: 6A 00              push        0
  10001193: 6A 00              push        0
  10001195: 6A 00              push        0
  10001197: 6A 00              push        0
  10001199: 68 00 24 56 D0     push        0D0562400h
  1000119E: 50                 push        eax
  1000119F: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  100011A5: 85 C0              test        eax,eax
  100011A7: 75 07              jne         100011B0
  100011A9: E8 92 FE FF FF     call        10001040
  100011AE: EB 04              jmp         100011B4
  100011B0: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100011B4: 3D 08 00 00 C0     cmp         eax,0C0000008h
  100011B9: 74 7E              je          10001239
  100011BB: 55                 push        ebp
  100011BC: E8 BF 1D 00 00     call        10002F80
  100011C1: 8B 17              mov         edx,dword ptr [edi]
  100011C3: 8D 4C 24 14        lea         ecx,[esp+14h]
  100011C7: 8D 04 76           lea         eax,[esi+esi*2]
  100011CA: 51                 push        ecx
  100011CB: 52                 push        edx
  100011CC: 8D 0C 86           lea         ecx,[esi+eax*4]
  100011CF: 8D 14 4D A8 BA 00  lea         edx,[ecx*2+1000BAA8h]
            10
  100011D6: 52                 push        edx
  100011D7: E8 74 1B 00 00     call        10002D50
  100011DC: 8B F0              mov         esi,eax
  100011DE: 85 F6              test        esi,esi
  100011E0: 75 57              jne         10001239
  100011E2: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100011E6: 66 3B E8           cmp         bp,ax
  100011E9: 74 17              je          10001202
  100011EB: 25 FF FF 00 00     and         eax,0FFFFh
  100011F0: 8B 0C 85 FC C3 00  mov         ecx,dword ptr [eax*4+1000C3FCh]
            10
  100011F7: 8D 04 85 FC C3 00  lea         eax,[eax*4+1000C3FCh]
            10
  100011FE: 89 0B              mov         dword ptr [ebx],ecx
  10001200: 89 30              mov         dword ptr [eax],esi
  10001202: 83 3F 00           cmp         dword ptr [edi],0
  10001205: 74 28              je          1000122F
  10001207: 8B 03              mov         eax,dword ptr [ebx]
  10001209: 8D 54 24 1C        lea         edx,[esp+1Ch]
  1000120D: 6A 00              push        0
  1000120F: 52                 push        edx
  10001210: 6A 00              push        0
  10001212: 6A 00              push        0
  10001214: 6A 00              push        0
  10001216: 6A 00              push        0
  10001218: 68 18 00 09 00     push        90018h
  1000121D: 50                 push        eax
  1000121E: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001224: 85 C0              test        eax,eax
  10001226: 75 07              jne         1000122F
  10001228: E8 13 FE FF FF     call        10001040
  1000122D: 8B F0              mov         esi,eax
  1000122F: 8B C6              mov         eax,esi
  10001231: 5F                 pop         edi
  10001232: 5E                 pop         esi
  10001233: 5D                 pop         ebp
  10001234: 5B                 pop         ebx
  10001235: 83 C4 08           add         esp,8
  10001238: C3                 ret
  10001239: 5F                 pop         edi
  1000123A: 5E                 pop         esi
  1000123B: 5D                 pop         ebp
  1000123C: B8 08 00 00 C0     mov         eax,0C0000008h
  10001241: 5B                 pop         ebx
  10001242: 83 C4 08           add         esp,8
  10001245: C3                 ret
  10001246: 90                 nop
  10001247: 90                 nop
  10001248: 90                 nop
  10001249: 90                 nop
  1000124A: 90                 nop
  1000124B: 90                 nop
  1000124C: 90                 nop
  1000124D: 90                 nop
  1000124E: 90                 nop
  1000124F: 90                 nop
  10001250: 51                 push        ecx
  10001251: 53                 push        ebx
  10001252: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10001256: 55                 push        ebp
  10001257: 56                 push        esi
  10001258: 8B F3              mov         esi,ebx
  1000125A: 57                 push        edi
  1000125B: 81 E6 FF FF 00 00  and         esi,0FFFFh
  10001261: 8D 44 24 10        lea         eax,[esp+10h]
  10001265: 6A 00              push        0
  10001267: 50                 push        eax
  10001268: 8B 0C B5 FC C3 00  mov         ecx,dword ptr [esi*4+1000C3FCh]
            10
  1000126F: 8D 3C B5 FC C3 00  lea         edi,[esi*4+1000C3FCh]
            10
  10001276: 6A 00              push        0
  10001278: 6A 00              push        0
  1000127A: 6A 00              push        0
  1000127C: 6A 00              push        0
  1000127E: 68 00 24 56 D0     push        0D0562400h
  10001283: 51                 push        ecx
  10001284: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  1000128A: 85 C0              test        eax,eax
  1000128C: 75 10              jne         1000129E
  1000128E: E8 AD FD FF FF     call        10001040
  10001293: 3D 08 00 00 C0     cmp         eax,0C0000008h
  10001298: 0F 84 89 00 00 00  je          10001327
  1000129E: 53                 push        ebx
  1000129F: E8 DC 1C 00 00     call        10002F80
  100012A4: 8B 04 B5 AC C3 00  mov         eax,dword ptr [esi*4+1000C3ACh]
            10
  100012AB: 8D 2C B5 AC C3 00  lea         ebp,[esi*4+1000C3ACh]
            10
  100012B2: 8D 54 24 18        lea         edx,[esp+18h]
  100012B6: 8D 0C 76           lea         ecx,[esi+esi*2]
  100012B9: 52                 push        edx
  100012BA: 50                 push        eax
  100012BB: 8D 14 8E           lea         edx,[esi+ecx*4]
  100012BE: 8D 04 55 A8 BA 00  lea         eax,[edx*2+1000BAA8h]
            10
  100012C5: 50                 push        eax
  100012C6: E8 85 1A 00 00     call        10002D50
  100012CB: 8B F0              mov         esi,eax
  100012CD: 85 F6              test        esi,esi
  100012CF: 75 56              jne         10001327
  100012D1: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  100012D5: 66 3B D8           cmp         bx,ax
  100012D8: 74 17              je          100012F1
  100012DA: 25 FF FF 00 00     and         eax,0FFFFh
  100012DF: 8B 0C 85 FC C3 00  mov         ecx,dword ptr [eax*4+1000C3FCh]
            10
  100012E6: 8D 04 85 FC C3 00  lea         eax,[eax*4+1000C3FCh]
            10
  100012ED: 89 0F              mov         dword ptr [edi],ecx
  100012EF: 89 30              mov         dword ptr [eax],esi
  100012F1: 83 7D 00 00        cmp         dword ptr [ebp],0
  100012F5: 74 28              je          1000131F
  100012F7: 8B 07              mov         eax,dword ptr [edi]
  100012F9: 8D 54 24 10        lea         edx,[esp+10h]
  100012FD: 6A 00              push        0
  100012FF: 52                 push        edx
  10001300: 6A 00              push        0
  10001302: 6A 00              push        0
  10001304: 6A 00              push        0
  10001306: 6A 00              push        0
  10001308: 68 18 00 09 00     push        90018h
  1000130D: 50                 push        eax
  1000130E: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001314: 85 C0              test        eax,eax
  10001316: 75 07              jne         1000131F
  10001318: E8 23 FD FF FF     call        10001040
  1000131D: 8B F0              mov         esi,eax
  1000131F: 8B C6              mov         eax,esi
  10001321: 5F                 pop         edi
  10001322: 5E                 pop         esi
  10001323: 5D                 pop         ebp
  10001324: 5B                 pop         ebx
  10001325: 59                 pop         ecx
  10001326: C3                 ret
  10001327: 5F                 pop         edi
  10001328: 5E                 pop         esi
  10001329: 5D                 pop         ebp
  1000132A: B8 08 00 00 C0     mov         eax,0C0000008h
  1000132F: 5B                 pop         ebx
  10001330: 59                 pop         ecx
  10001331: C3                 ret
  10001332: 90                 nop
  10001333: 90                 nop
  10001334: 90                 nop
  10001335: 90                 nop
  10001336: 90                 nop
  10001337: 90                 nop
  10001338: 90                 nop
  10001339: 90                 nop
  1000133A: 90                 nop
  1000133B: 90                 nop
  1000133C: 90                 nop
  1000133D: 90                 nop
  1000133E: 90                 nop
  1000133F: 90                 nop
  10001340: 51                 push        ecx
  10001341: 53                 push        ebx
  10001342: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10001346: 56                 push        esi
  10001347: 8B F3              mov         esi,ebx
  10001349: 57                 push        edi
  1000134A: 81 E6 FF FF 00 00  and         esi,0FFFFh
  10001350: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10001354: 6A 00              push        0
  10001356: 8B 0C B5 FC C3 00  mov         ecx,dword ptr [esi*4+1000C3FCh]
            10
  1000135D: 50                 push        eax
  1000135E: 8D 3C B5 FC C3 00  lea         edi,[esi*4+1000C3FCh]
            10
  10001365: 6A 00              push        0
  10001367: 6A 00              push        0
  10001369: 6A 00              push        0
  1000136B: 6A 00              push        0
  1000136D: 68 00 24 56 D0     push        0D0562400h
  10001372: 51                 push        ecx
  10001373: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001379: 85 C0              test        eax,eax
  1000137B: 75 0C              jne         10001389
  1000137D: E8 BE FC FF FF     call        10001040
  10001382: 3D 08 00 00 C0     cmp         eax,0C0000008h
  10001387: 74 50              je          100013D9
  10001389: 53                 push        ebx
  1000138A: E8 F1 1B 00 00     call        10002F80
  1000138F: 8B 04 B5 AC C3 00  mov         eax,dword ptr [esi*4+1000C3ACh]
            10
  10001396: 8D 54 24 14        lea         edx,[esp+14h]
  1000139A: 8D 0C 76           lea         ecx,[esi+esi*2]
  1000139D: 52                 push        edx
  1000139E: 50                 push        eax
  1000139F: 8D 14 8E           lea         edx,[esi+ecx*4]
  100013A2: 8D 04 55 A8 BA 00  lea         eax,[edx*2+1000BAA8h]
            10
  100013A9: 50                 push        eax
  100013AA: E8 A1 19 00 00     call        10002D50
  100013AF: 85 C0              test        eax,eax
  100013B1: 75 26              jne         100013D9
  100013B3: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100013B7: 66 3B D9           cmp         bx,cx
  100013BA: 74 22              je          100013DE
  100013BC: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  100013C2: 8B 14 8D FC C3 00  mov         edx,dword ptr [ecx*4+1000C3FCh]
            10
  100013C9: 8D 0C 8D FC C3 00  lea         ecx,[ecx*4+1000C3FCh]
            10
  100013D0: 89 17              mov         dword ptr [edi],edx
  100013D2: 5F                 pop         edi
  100013D3: 5E                 pop         esi
  100013D4: 89 01              mov         dword ptr [ecx],eax
  100013D6: 5B                 pop         ebx
  100013D7: 59                 pop         ecx
  100013D8: C3                 ret
  100013D9: B8 08 00 00 C0     mov         eax,0C0000008h
  100013DE: 5F                 pop         edi
  100013DF: 5E                 pop         esi
  100013E0: 5B                 pop         ebx
  100013E1: 59                 pop         ecx
  100013E2: C3                 ret
  100013E3: 90                 nop
  100013E4: 90                 nop
  100013E5: 90                 nop
  100013E6: 90                 nop
  100013E7: 90                 nop
  100013E8: 90                 nop
  100013E9: 90                 nop
  100013EA: 90                 nop
  100013EB: 90                 nop
  100013EC: 90                 nop
  100013ED: 90                 nop
  100013EE: 90                 nop
  100013EF: 90                 nop
  100013F0: 83 EC 50           sub         esp,50h
  100013F3: 8B 54 24 5C        mov         edx,dword ptr [esp+5Ch]
  100013F7: 53                 push        ebx
  100013F8: 56                 push        esi
  100013F9: 8B 74 24 60        mov         esi,dword ptr [esp+60h]
  100013FD: 57                 push        edi
  100013FE: B9 14 00 00 00     mov         ecx,14h
  10001403: 33 C0              xor         eax,eax
  10001405: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  10001409: F3 AB              rep stos    dword ptr es:[edi]
  1000140B: 8B CA              mov         ecx,edx
  1000140D: 8B FE              mov         edi,esi
  1000140F: 8B D9              mov         ebx,ecx
  10001411: 89 54 24 18        mov         dword ptr [esp+18h],edx
  10001415: C1 E9 02           shr         ecx,2
  10001418: F3 AB              rep stos    dword ptr es:[edi]
  1000141A: 8B CB              mov         ecx,ebx
  1000141C: 33 DB              xor         ebx,ebx
  1000141E: 83 E1 03           and         ecx,3
  10001421: 88 54 24 30        mov         byte ptr [esp+30h],dl
  10001425: F3 AA              rep stos    byte ptr es:[edi]
  10001427: B0 01              mov         al,1
  10001429: 8B CA              mov         ecx,edx
  1000142B: 88 44 24 10        mov         byte ptr [esp+10h],al
  1000142F: 88 44 24 14        mov         byte ptr [esp+14h],al
  10001433: 88 44 24 29        mov         byte ptr [esp+29h],al
  10001437: 8A 44 24 6C        mov         al,byte ptr [esp+6Ch]
  1000143B: 8D 54 24 6C        lea         edx,[esp+6Ch]
  1000143F: 88 44 24 2C        mov         byte ptr [esp+2Ch],al
  10001443: C1 E9 08           shr         ecx,8
  10001446: 53                 push        ebx
  10001447: 52                 push        edx
  10001448: 8B 54 24 68        mov         edx,dword ptr [esp+68h]
  1000144C: 8D 44 24 14        lea         eax,[esp+14h]
  10001450: 88 4C 24 37        mov         byte ptr [esp+37h],cl
  10001454: 6A 50              push        50h
  10001456: 50                 push        eax
  10001457: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  1000145B: 6A 50              push        50h
  1000145D: 51                 push        ecx
  1000145E: 68 14 D0 04 00     push        4D014h
  10001463: 52                 push        edx
  10001464: 66 C7 44 24 2C 2C  mov         word ptr [esp+2Ch],2Ch
            00
  1000146B: 88 5C 24 2F        mov         byte ptr [esp+2Fh],bl
  1000146F: 88 5C 24 31        mov         byte ptr [esp+31h],bl
  10001473: C6 44 24 32 0A     mov         byte ptr [esp+32h],0Ah
  10001478: C6 44 24 33 18     mov         byte ptr [esp+33h],18h
  1000147D: C7 44 24 3C 05 00  mov         dword ptr [esp+3Ch],5
            00 00
  10001485: 89 74 24 40        mov         dword ptr [esp+40h],esi
  10001489: C7 44 24 44 30 00  mov         dword ptr [esp+44h],30h
            00 00
  10001491: C6 44 24 48 4A     mov         byte ptr [esp+48h],4Ah
  10001496: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  1000149C: 38 5C 24 0E        cmp         byte ptr [esp+0Eh],bl
  100014A0: 75 0D              jne         100014AF
  100014A2: 3B C3              cmp         eax,ebx
  100014A4: 74 09              je          100014AF
  100014A6: 5F                 pop         edi
  100014A7: 5E                 pop         esi
  100014A8: 33 C0              xor         eax,eax
  100014AA: 5B                 pop         ebx
  100014AB: 83 C4 50           add         esp,50h
  100014AE: C3                 ret
  100014AF: E8 8C FB FF FF     call        10001040
  100014B4: 5F                 pop         edi
  100014B5: 5E                 pop         esi
  100014B6: 5B                 pop         ebx
  100014B7: 83 C4 50           add         esp,50h
  100014BA: C3                 ret
  100014BB: 90                 nop
  100014BC: 90                 nop
  100014BD: 90                 nop
  100014BE: 90                 nop
  100014BF: 90                 nop
  100014C0: 83 EC 50           sub         esp,50h
  100014C3: 8B 54 24 58        mov         edx,dword ptr [esp+58h]
  100014C7: 57                 push        edi
  100014C8: B9 14 00 00 00     mov         ecx,14h
  100014CD: 33 C0              xor         eax,eax
  100014CF: 8D 7C 24 04        lea         edi,[esp+4]
  100014D3: 6A 00              push        0
  100014D5: F3 AB              rep stos    dword ptr es:[edi]
  100014D7: B9 09 00 00 00     mov         ecx,9
  100014DC: 8B FA              mov         edi,edx
  100014DE: F3 AB              rep stos    dword ptr es:[edi]
  100014E0: 88 44 24 0B        mov         byte ptr [esp+0Bh],al
  100014E4: B0 01              mov         al,1
  100014E6: 88 44 24 0C        mov         byte ptr [esp+0Ch],al
  100014EA: 88 44 24 10        mov         byte ptr [esp+10h],al
  100014EE: 8A 44 24 68        mov         al,byte ptr [esp+68h]
  100014F2: 89 54 24 1C        mov         dword ptr [esp+1Ch],edx
  100014F6: 88 44 24 25        mov         byte ptr [esp+25h],al
  100014FA: 8B 44 24 64        mov         eax,dword ptr [esp+64h]
  100014FE: 8B D0              mov         edx,eax
  10001500: B9 24 00 00 00     mov         ecx,24h
  10001505: C1 EA 18           shr         edx,18h
  10001508: 88 54 24 26        mov         byte ptr [esp+26h],dl
  1000150C: 8B D0              mov         edx,eax
  1000150E: C1 EA 10           shr         edx,10h
  10001511: 88 54 24 27        mov         byte ptr [esp+27h],dl
  10001515: 8B D0              mov         edx,eax
  10001517: 88 44 24 29        mov         byte ptr [esp+29h],al
  1000151B: 8D 44 24 68        lea         eax,[esp+68h]
  1000151F: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  10001523: 88 4C 24 2C        mov         byte ptr [esp+2Ch],cl
  10001527: C1 EA 08           shr         edx,8
  1000152A: 50                 push        eax
  1000152B: 8B 44 24 60        mov         eax,dword ptr [esp+60h]
  1000152F: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10001533: 88 54 24 2C        mov         byte ptr [esp+2Ch],dl
  10001537: 6A 50              push        50h
  10001539: 51                 push        ecx
  1000153A: 8D 54 24 14        lea         edx,[esp+14h]
  1000153E: 6A 50              push        50h
  10001540: 52                 push        edx
  10001541: 68 14 D0 04 00     push        4D014h
  10001546: 50                 push        eax
  10001547: 66 C7 44 24 24 2C  mov         word ptr [esp+24h],2Ch
            00
  1000154E: C6 44 24 29 00     mov         byte ptr [esp+29h],0
  10001553: C6 44 24 2A 0A     mov         byte ptr [esp+2Ah],0Ah
  10001558: C6 44 24 2B 18     mov         byte ptr [esp+2Bh],18h
  1000155D: C7 44 24 34 05 00  mov         dword ptr [esp+34h],5
            00 00
  10001565: C7 44 24 3C 30 00  mov         dword ptr [esp+3Ch],30h
            00 00
  1000156D: C6 44 24 40 52     mov         byte ptr [esp+40h],52h
  10001572: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001578: 8A 4C 24 06        mov         cl,byte ptr [esp+6]
  1000157C: 5F                 pop         edi
  1000157D: 84 C9              test        cl,cl
  1000157F: 75 0A              jne         1000158B
  10001581: 85 C0              test        eax,eax
  10001583: 74 06              je          1000158B
  10001585: 33 C0              xor         eax,eax
  10001587: 83 C4 50           add         esp,50h
  1000158A: C3                 ret
  1000158B: B8 01 00 00 C0     mov         eax,0C0000001h
  10001590: 83 C4 50           add         esp,50h
  10001593: C3                 ret
  10001594: 90                 nop
  10001595: 90                 nop
  10001596: 90                 nop
  10001597: 90                 nop
  10001598: 90                 nop
  10001599: 90                 nop
  1000159A: 90                 nop
  1000159B: 90                 nop
  1000159C: 90                 nop
  1000159D: 90                 nop
  1000159E: 90                 nop
  1000159F: 90                 nop
  100015A0: 83 EC 50           sub         esp,50h
  100015A3: 8B 54 24 58        mov         edx,dword ptr [esp+58h]
  100015A7: 57                 push        edi
  100015A8: B9 14 00 00 00     mov         ecx,14h
  100015AD: 33 C0              xor         eax,eax
  100015AF: 8D 7C 24 04        lea         edi,[esp+4]
  100015B3: 6A 00              push        0
  100015B5: F3 AB              rep stos    dword ptr es:[edi]
  100015B7: B9 08 00 00 00     mov         ecx,8
  100015BC: 8B FA              mov         edi,edx
  100015BE: F3 AB              rep stos    dword ptr es:[edi]
  100015C0: 66 AB              stos        word ptr es:[edi]
  100015C2: B0 01              mov         al,1
  100015C4: 8D 4C 24 08        lea         ecx,[esp+8]
  100015C8: 88 44 24 0C        mov         byte ptr [esp+0Ch],al
  100015CC: 88 44 24 10        mov         byte ptr [esp+10h],al
  100015D0: B8 22 00 00 00     mov         eax,22h
  100015D5: 89 54 24 1C        mov         dword ptr [esp+1Ch],edx
  100015D9: 89 44 24 14        mov         dword ptr [esp+14h],eax
  100015DD: 88 44 24 2C        mov         byte ptr [esp+2Ch],al
  100015E1: 8D 44 24 60        lea         eax,[esp+60h]
  100015E5: 8D 54 24 08        lea         edx,[esp+8]
  100015E9: 50                 push        eax
  100015EA: 8B 44 24 60        mov         eax,dword ptr [esp+60h]
  100015EE: 6A 50              push        50h
  100015F0: 51                 push        ecx
  100015F1: 6A 50              push        50h
  100015F3: 52                 push        edx
  100015F4: 68 14 D0 04 00     push        4D014h
  100015F9: 50                 push        eax
  100015FA: 66 C7 44 24 24 2C  mov         word ptr [esp+24h],2Ch
            00
  10001601: C6 44 24 27 00     mov         byte ptr [esp+27h],0
  10001606: C6 44 24 29 00     mov         byte ptr [esp+29h],0
  1000160B: C6 44 24 2A 0A     mov         byte ptr [esp+2Ah],0Ah
  10001610: C6 44 24 2B 18     mov         byte ptr [esp+2Bh],18h
  10001615: C7 44 24 34 05 00  mov         dword ptr [esp+34h],5
            00 00
  1000161D: C7 44 24 3C 30 00  mov         dword ptr [esp+3Ch],30h
            00 00
  10001625: C6 44 24 40 51     mov         byte ptr [esp+40h],51h
  1000162A: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001630: 8A 4C 24 06        mov         cl,byte ptr [esp+6]
  10001634: 5F                 pop         edi
  10001635: 84 C9              test        cl,cl
  10001637: 75 0A              jne         10001643
  10001639: 85 C0              test        eax,eax
  1000163B: 74 06              je          10001643
  1000163D: 33 C0              xor         eax,eax
  1000163F: 83 C4 50           add         esp,50h
  10001642: C3                 ret
  10001643: B8 01 00 00 C0     mov         eax,0C0000001h
  10001648: 83 C4 50           add         esp,50h
  1000164B: C3                 ret
  1000164C: 90                 nop
  1000164D: 90                 nop
  1000164E: 90                 nop
  1000164F: 90                 nop
  10001650: 83 EC 50           sub         esp,50h
  10001653: 57                 push        edi
  10001654: B9 14 00 00 00     mov         ecx,14h
  10001659: 33 C0              xor         eax,eax
  1000165B: 8D 7C 24 04        lea         edi,[esp+4]
  1000165F: F3 AB              rep stos    dword ptr es:[edi]
  10001661: 8B 44 24 5C        mov         eax,dword ptr [esp+5Ch]
  10001665: 33 C9              xor         ecx,ecx
  10001667: 8B D0              mov         edx,eax
  10001669: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1000166D: 66 8B 44 24 60     mov         ax,word ptr [esp+60h]
  10001672: 6A 00              push        0
  10001674: 89 0A              mov         dword ptr [edx],ecx
  10001676: 88 44 24 27        mov         byte ptr [esp+27h],al
  1000167A: 66 C7 44 24 08 2C  mov         word ptr [esp+8],2Ch
            00
  10001681: C6 44 24 0D 00     mov         byte ptr [esp+0Dh],0
  10001686: 89 4A 04           mov         dword ptr [edx+4],ecx
  10001689: C6 44 24 0E 0A     mov         byte ptr [esp+0Eh],0Ah
  1000168E: 88 4C 24 0B        mov         byte ptr [esp+0Bh],cl
  10001692: C6 44 24 0F 18     mov         byte ptr [esp+0Fh],18h
  10001697: 89 4A 08           mov         dword ptr [edx+8],ecx
  1000169A: B1 01              mov         cl,1
  1000169C: 33 D2              xor         edx,edx
  1000169E: 88 4C 24 0C        mov         byte ptr [esp+0Ch],cl
  100016A2: 88 4C 24 10        mov         byte ptr [esp+10h],cl
  100016A6: B9 0C 00 00 00     mov         ecx,0Ch
  100016AB: 8A D4              mov         dl,ah
  100016AD: 8D 44 24 64        lea         eax,[esp+64h]
  100016B1: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  100016B5: 88 4C 24 2C        mov         byte ptr [esp+2Ch],cl
  100016B9: 50                 push        eax
  100016BA: 8B 44 24 60        mov         eax,dword ptr [esp+60h]
  100016BE: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  100016C2: 88 54 24 2A        mov         byte ptr [esp+2Ah],dl
  100016C6: 6A 50              push        50h
  100016C8: 51                 push        ecx
  100016C9: 8D 54 24 14        lea         edx,[esp+14h]
  100016CD: 6A 50              push        50h
  100016CF: 52                 push        edx
  100016D0: 68 14 D0 04 00     push        4D014h
  100016D5: 50                 push        eax
  100016D6: C7 44 24 34 05 00  mov         dword ptr [esp+34h],5
            00 00
  100016DE: C7 44 24 3C 30 00  mov         dword ptr [esp+3Ch],30h
            00 00
  100016E6: C6 44 24 40 46     mov         byte ptr [esp+40h],46h
  100016EB: C6 44 24 41 02     mov         byte ptr [esp+41h],2
  100016F0: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  100016F6: 8A 4C 24 06        mov         cl,byte ptr [esp+6]
  100016FA: 5F                 pop         edi
  100016FB: 84 C9              test        cl,cl
  100016FD: 75 0A              jne         10001709
  100016FF: 85 C0              test        eax,eax
  10001701: 74 06              je          10001709
  10001703: 33 C0              xor         eax,eax
  10001705: 83 C4 50           add         esp,50h
  10001708: C3                 ret
  10001709: B8 01 00 00 C0     mov         eax,0C0000001h
  1000170E: 83 C4 50           add         esp,50h
  10001711: C3                 ret
  10001712: 90                 nop
  10001713: 90                 nop
  10001714: 90                 nop
  10001715: 90                 nop
  10001716: 90                 nop
  10001717: 90                 nop
  10001718: 90                 nop
  10001719: 90                 nop
  1000171A: 90                 nop
  1000171B: 90                 nop
  1000171C: 90                 nop
  1000171D: 90                 nop
  1000171E: 90                 nop
  1000171F: 90                 nop
  10001720: 83 EC 50           sub         esp,50h
  10001723: 57                 push        edi
  10001724: B9 14 00 00 00     mov         ecx,14h
  10001729: 33 C0              xor         eax,eax
  1000172B: 8D 7C 24 04        lea         edi,[esp+4]
  1000172F: F3 AB              rep stos    dword ptr es:[edi]
  10001731: 8B 44 24 5C        mov         eax,dword ptr [esp+5Ch]
  10001735: 33 C9              xor         ecx,ecx
  10001737: 8B D0              mov         edx,eax
  10001739: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1000173D: 8D 44 24 5C        lea         eax,[esp+5Ch]
  10001741: 6A 00              push        0
  10001743: 89 0A              mov         dword ptr [edx],ecx
  10001745: 50                 push        eax
  10001746: 8B 44 24 60        mov         eax,dword ptr [esp+60h]
  1000174A: 6A 50              push        50h
  1000174C: 89 4A 04           mov         dword ptr [edx+4],ecx
  1000174F: 66 C7 44 24 10 2C  mov         word ptr [esp+10h],2Ch
            00
  10001756: 88 4C 24 13        mov         byte ptr [esp+13h],cl
  1000175A: C6 44 24 15 00     mov         byte ptr [esp+15h],0
  1000175F: 89 4A 08           mov         dword ptr [edx+8],ecx
  10001762: B1 01              mov         cl,1
  10001764: 88 4C 24 14        mov         byte ptr [esp+14h],cl
  10001768: 88 4C 24 18        mov         byte ptr [esp+18h],cl
  1000176C: B9 0C 00 00 00     mov         ecx,0Ch
  10001771: 8D 54 24 10        lea         edx,[esp+10h]
  10001775: 89 4C 24 1C        mov         dword ptr [esp+1Ch],ecx
  10001779: 88 4C 24 34        mov         byte ptr [esp+34h],cl
  1000177D: 8D 4C 24 10        lea         ecx,[esp+10h]
  10001781: C6 44 24 16 0A     mov         byte ptr [esp+16h],0Ah
  10001786: 51                 push        ecx
  10001787: 6A 50              push        50h
  10001789: 52                 push        edx
  1000178A: 68 14 D0 04 00     push        4D014h
  1000178F: 50                 push        eax
  10001790: C6 44 24 2B 18     mov         byte ptr [esp+2Bh],18h
  10001795: C7 44 24 34 05 00  mov         dword ptr [esp+34h],5
            00 00
  1000179D: C7 44 24 3C 30 00  mov         dword ptr [esp+3Ch],30h
            00 00
  100017A5: C6 44 24 40 23     mov         byte ptr [esp+40h],23h
  100017AA: C6 44 24 47 00     mov         byte ptr [esp+47h],0
  100017AF: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  100017B5: 8A 4C 24 06        mov         cl,byte ptr [esp+6]
  100017B9: 5F                 pop         edi
  100017BA: 84 C9              test        cl,cl
  100017BC: 75 0A              jne         100017C8
  100017BE: 85 C0              test        eax,eax
  100017C0: 74 06              je          100017C8
  100017C2: 33 C0              xor         eax,eax
  100017C4: 83 C4 50           add         esp,50h
  100017C7: C3                 ret
  100017C8: E8 73 F8 FF FF     call        10001040
  100017CD: 83 C4 50           add         esp,50h
  100017D0: C3                 ret
  100017D1: 90                 nop
  100017D2: 90                 nop
  100017D3: 90                 nop
  100017D4: 90                 nop
  100017D5: 90                 nop
  100017D6: 90                 nop
  100017D7: 90                 nop
  100017D8: 90                 nop
  100017D9: 90                 nop
  100017DA: 90                 nop
  100017DB: 90                 nop
  100017DC: 90                 nop
  100017DD: 90                 nop
  100017DE: 90                 nop
  100017DF: 90                 nop
  100017E0: 81 EC B4 00 00 00  sub         esp,0B4h
  100017E6: 57                 push        edi
  100017E7: B9 14 00 00 00     mov         ecx,14h
  100017EC: 33 C0              xor         eax,eax
  100017EE: 8D 7C 24 08        lea         edi,[esp+8]
  100017F2: F3 AB              rep stos    dword ptr es:[edi]
  100017F4: B9 00 02 00 00     mov         ecx,200h
  100017F9: BF AC BB 00 10     mov         edi,1000BBACh
  100017FE: F3 AB              rep stos    dword ptr es:[edi]
  10001800: 88 44 24 0B        mov         byte ptr [esp+0Bh],al
  10001804: B0 01              mov         al,1
  10001806: 88 44 24 0C        mov         byte ptr [esp+0Ch],al
  1000180A: 88 44 24 10        mov         byte ptr [esp+10h],al
  1000180E: B8 60 00 00 00     mov         eax,60h
  10001813: 8D 54 24 04        lea         edx,[esp+4]
  10001817: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1000181B: 8D 4C 24 58        lea         ecx,[esp+58h]
  1000181F: 88 44 24 28        mov         byte ptr [esp+28h],al
  10001823: 6A 00              push        0
  10001825: 52                 push        edx
  10001826: 8B 94 24 C4 00 00  mov         edx,dword ptr [esp+000000C4h]
            00
  1000182D: 8D 44 24 10        lea         eax,[esp+10h]
  10001831: 89 4C 24 24        mov         dword ptr [esp+24h],ecx
  10001835: 6A 50              push        50h
  10001837: 50                 push        eax
  10001838: 8D 4C 24 18        lea         ecx,[esp+18h]
  1000183C: 6A 50              push        50h
  1000183E: 51                 push        ecx
  1000183F: 68 14 D0 04 00     push        4D014h
  10001844: 52                 push        edx
  10001845: 66 C7 44 24 28 2C  mov         word ptr [esp+28h],2Ch
            00
  1000184C: C6 44 24 2D 00     mov         byte ptr [esp+2Dh],0
  10001851: C6 44 24 2E 06     mov         byte ptr [esp+2Eh],6
  10001856: C6 44 24 2F 18     mov         byte ptr [esp+2Fh],18h
  1000185B: C7 44 24 38 05 00  mov         dword ptr [esp+38h],5
            00 00
  10001863: C7 44 24 40 30 00  mov         dword ptr [esp+40h],30h
            00 00
  1000186B: C6 44 24 44 12     mov         byte ptr [esp+44h],12h
  10001870: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001876: 8A 4C 24 0A        mov         cl,byte ptr [esp+0Ah]
  1000187A: 84 C9              test        cl,cl
  1000187C: 75 3C              jne         100018BA
  1000187E: 85 C0              test        eax,eax
  10001880: 74 38              je          100018BA
  10001882: 8B BC 24 C0 00 00  mov         edi,dword ptr [esp+000000C0h]
            00
  10001889: 56                 push        esi
  1000188A: 8D 44 24 64        lea         eax,[esp+64h]
  1000188E: 6A 08              push        8
  10001890: 8D 4F 04           lea         ecx,[edi+4]
  10001893: 50                 push        eax
  10001894: 51                 push        ecx
  10001895: 33 F6              xor         esi,esi
  10001897: E8 34 1F 00 00     call        100037D0
  1000189C: 8D 54 24 78        lea         edx,[esp+78h]
  100018A0: 6A 10              push        10h
  100018A2: 83 C7 0C           add         edi,0Ch
  100018A5: 52                 push        edx
  100018A6: 57                 push        edi
  100018A7: E8 24 1F 00 00     call        100037D0
  100018AC: 83 C4 18           add         esp,18h
  100018AF: 8B C6              mov         eax,esi
  100018B1: 5E                 pop         esi
  100018B2: 5F                 pop         edi
  100018B3: 81 C4 B4 00 00 00  add         esp,0B4h
  100018B9: C3                 ret
  100018BA: E8 81 F7 FF FF     call        10001040
  100018BF: 5F                 pop         edi
  100018C0: 81 C4 B4 00 00 00  add         esp,0B4h
  100018C6: C3                 ret
  100018C7: 90                 nop
  100018C8: 90                 nop
  100018C9: 90                 nop
  100018CA: 90                 nop
  100018CB: 90                 nop
  100018CC: 90                 nop
  100018CD: 90                 nop
  100018CE: 90                 nop
  100018CF: 90                 nop
  100018D0: 83 EC 50           sub         esp,50h
  100018D3: 57                 push        edi
  100018D4: B9 14 00 00 00     mov         ecx,14h
  100018D9: 33 C0              xor         eax,eax
  100018DB: 8D 7C 24 04        lea         edi,[esp+4]
  100018DF: F3 AB              rep stos    dword ptr es:[edi]
  100018E1: 8B 44 24 5C        mov         eax,dword ptr [esp+5Ch]
  100018E5: 33 C9              xor         ecx,ecx
  100018E7: 8B D0              mov         edx,eax
  100018E9: 89 44 24 18        mov         dword ptr [esp+18h],eax
  100018ED: 8D 44 24 5C        lea         eax,[esp+5Ch]
  100018F1: 6A 00              push        0
  100018F3: 89 0A              mov         dword ptr [edx],ecx
  100018F5: 50                 push        eax
  100018F6: 8B 44 24 60        mov         eax,dword ptr [esp+60h]
  100018FA: 6A 50              push        50h
  100018FC: 89 4A 04           mov         dword ptr [edx+4],ecx
  100018FF: 66 C7 44 24 10 2C  mov         word ptr [esp+10h],2Ch
            00
  10001906: C6 44 24 15 00     mov         byte ptr [esp+15h],0
  1000190B: C6 44 24 16 06     mov         byte ptr [esp+16h],6
  10001910: 89 4A 08           mov         dword ptr [edx+8],ecx
  10001913: C6 44 24 17 18     mov         byte ptr [esp+17h],18h
  10001918: C7 44 24 20 05 00  mov         dword ptr [esp+20h],5
            00 00
  10001920: C7 44 24 28 30 00  mov         dword ptr [esp+28h],30h
            00 00
  10001928: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1000192B: C6 44 24 2C 03     mov         byte ptr [esp+2Ch],3
  10001930: 88 4C 24 13        mov         byte ptr [esp+13h],cl
  10001934: 66 89 4A 10        mov         word ptr [edx+10h],cx
  10001938: B1 01              mov         cl,1
  1000193A: 88 4C 24 14        mov         byte ptr [esp+14h],cl
  1000193E: 88 4C 24 18        mov         byte ptr [esp+18h],cl
  10001942: B9 12 00 00 00     mov         ecx,12h
  10001947: 8D 54 24 10        lea         edx,[esp+10h]
  1000194B: 89 4C 24 1C        mov         dword ptr [esp+1Ch],ecx
  1000194F: 88 4C 24 30        mov         byte ptr [esp+30h],cl
  10001953: 8D 4C 24 10        lea         ecx,[esp+10h]
  10001957: 51                 push        ecx
  10001958: 6A 50              push        50h
  1000195A: 52                 push        edx
  1000195B: 68 14 D0 04 00     push        4D014h
  10001960: 50                 push        eax
  10001961: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001967: 8A 4C 24 06        mov         cl,byte ptr [esp+6]
  1000196B: 5F                 pop         edi
  1000196C: 84 C9              test        cl,cl
  1000196E: 75 0A              jne         1000197A
  10001970: 85 C0              test        eax,eax
  10001972: 74 06              je          1000197A
  10001974: 33 C0              xor         eax,eax
  10001976: 83 C4 50           add         esp,50h
  10001979: C3                 ret
  1000197A: E8 C1 F6 FF FF     call        10001040
  1000197F: 83 C4 50           add         esp,50h
  10001982: C3                 ret
  10001983: 90                 nop
  10001984: 90                 nop
  10001985: 90                 nop
  10001986: 90                 nop
  10001987: 90                 nop
  10001988: 90                 nop
  10001989: 90                 nop
  1000198A: 90                 nop
  1000198B: 90                 nop
  1000198C: 90                 nop
  1000198D: 90                 nop
  1000198E: 90                 nop
  1000198F: 90                 nop
  10001990: 53                 push        ebx
  10001991: 57                 push        edi
  10001992: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10001996: 33 DB              xor         ebx,ebx
  10001998: 80 3F 00           cmp         byte ptr [edi],0
  1000199B: 76 3F              jbe         100019DC
  1000199D: 55                 push        ebp
  1000199E: 56                 push        esi
  1000199F: 8B 44 DF 08        mov         eax,dword ptr [edi+ebx*8+8]
  100019A3: 85 C0              test        eax,eax
  100019A5: 8D 34 38           lea         esi,[eax+edi]
  100019A8: 74 27              je          100019D1
  100019AA: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  100019AE: 8D 68 04           lea         ebp,[eax+4]
  100019B1: 8D 4E 14           lea         ecx,[esi+14h]
  100019B4: 6A 18              push        18h
  100019B6: 51                 push        ecx
  100019B7: 55                 push        ebp
  100019B8: E8 13 1E 00 00     call        100037D0
  100019BD: 8B 76 08           mov         esi,dword ptr [esi+8]
  100019C0: 83 C4 0C           add         esp,0Ch
  100019C3: 85 F6              test        esi,esi
  100019C5: 74 0A              je          100019D1
  100019C7: 8B 44 DF 08        mov         eax,dword ptr [edi+ebx*8+8]
  100019CB: 03 F7              add         esi,edi
  100019CD: 85 C0              test        eax,eax
  100019CF: 75 E0              jne         100019B1
  100019D1: 33 D2              xor         edx,edx
  100019D3: 43                 inc         ebx
  100019D4: 8A 17              mov         dl,byte ptr [edi]
  100019D6: 3B DA              cmp         ebx,edx
  100019D8: 72 C5              jb          1000199F
  100019DA: 5E                 pop         esi
  100019DB: 5D                 pop         ebp
  100019DC: 5F                 pop         edi
  100019DD: 5B                 pop         ebx
  100019DE: C3                 ret
  100019DF: 90                 nop
  100019E0: 56                 push        esi
  100019E1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100019E5: 8D 44 24 08        lea         eax,[esp+8]
  100019E9: 6A 00              push        0
  100019EB: 50                 push        eax
  100019EC: 68 00 08 00 00     push        800h
  100019F1: 68 AC BB 00 10     push        1000BBACh
  100019F6: 6A 00              push        0
  100019F8: 6A 00              push        0
  100019FA: 68 0C 10 04 00     push        4100Ch
  100019FF: 56                 push        esi
  10001A00: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001A06: 85 C0              test        eax,eax
  10001A08: 75 14              jne         10001A1E
  10001A0A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10001A0E: 51                 push        ecx
  10001A0F: 56                 push        esi
  10001A10: E8 CB FD FF FF     call        100017E0
  10001A15: 83 C4 08           add         esp,8
  10001A18: 85 C0              test        eax,eax
  10001A1A: 74 14              je          10001A30
  10001A1C: 5E                 pop         esi
  10001A1D: C3                 ret
  10001A1E: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10001A22: 52                 push        edx
  10001A23: 68 AC BB 00 10     push        1000BBACh
  10001A28: E8 63 FF FF FF     call        10001990
  10001A2D: 83 C4 08           add         esp,8
  10001A30: 33 C0              xor         eax,eax
  10001A32: 5E                 pop         esi
  10001A33: C3                 ret
  10001A34: 90                 nop
  10001A35: 90                 nop
  10001A36: 90                 nop
  10001A37: 90                 nop
  10001A38: 90                 nop
  10001A39: 90                 nop
  10001A3A: 90                 nop
  10001A3B: 90                 nop
  10001A3C: 90                 nop
  10001A3D: 90                 nop
  10001A3E: 90                 nop
  10001A3F: 90                 nop
  10001A40: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10001A44: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001A48: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10001A4C: 6A 40              push        40h
  10001A4E: 50                 push        eax
  10001A4F: 51                 push        ecx
  10001A50: 52                 push        edx
  10001A51: E8 9A F9 FF FF     call        100013F0
  10001A56: 83 C4 10           add         esp,10h
  10001A59: C3                 ret
  10001A5A: 90                 nop
  10001A5B: 90                 nop
  10001A5C: 90                 nop
  10001A5D: 90                 nop
  10001A5E: 90                 nop
  10001A5F: 90                 nop
  10001A60: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001A64: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10001A68: 50                 push        eax
  10001A69: 51                 push        ecx
  10001A6A: E8 B1 FC FF FF     call        10001720
  10001A6F: 83 C4 08           add         esp,8
  10001A72: C3                 ret
  10001A73: 90                 nop
  10001A74: 90                 nop
  10001A75: 90                 nop
  10001A76: 90                 nop
  10001A77: 90                 nop
  10001A78: 90                 nop
  10001A79: 90                 nop
  10001A7A: 90                 nop
  10001A7B: 90                 nop
  10001A7C: 90                 nop
  10001A7D: 90                 nop
  10001A7E: 90                 nop
  10001A7F: 90                 nop
  10001A80: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001A84: 56                 push        esi
  10001A85: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10001A89: 33 F6              xor         esi,esi
  10001A8B: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10001A8F: 56                 push        esi
  10001A90: 50                 push        eax
  10001A91: 6A 04              push        4
  10001A93: 51                 push        ecx
  10001A94: 56                 push        esi
  10001A95: 56                 push        esi
  10001A96: 68 00 48 2D 00     push        2D4800h
  10001A9B: 52                 push        edx
  10001A9C: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001AA2: 85 C0              test        eax,eax
  10001AA4: 75 07              jne         10001AAD
  10001AA6: E8 95 F5 FF FF     call        10001040
  10001AAB: 5E                 pop         esi
  10001AAC: C3                 ret
  10001AAD: 8B C6              mov         eax,esi
  10001AAF: 5E                 pop         esi
  10001AB0: C3                 ret
  10001AB1: 90                 nop
  10001AB2: 90                 nop
  10001AB3: 90                 nop
  10001AB4: 90                 nop
  10001AB5: 90                 nop
  10001AB6: 90                 nop
  10001AB7: 90                 nop
  10001AB8: 90                 nop
  10001AB9: 90                 nop
  10001ABA: 90                 nop
  10001ABB: 90                 nop
  10001ABC: 90                 nop
  10001ABD: 90                 nop
  10001ABE: 90                 nop
  10001ABF: 90                 nop
  10001AC0: 56                 push        esi
  10001AC1: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001AC5: 33 F6              xor         esi,esi
  10001AC7: 8D 44 24 08        lea         eax,[esp+8]
  10001ACB: 56                 push        esi
  10001ACC: 50                 push        eax
  10001ACD: 56                 push        esi
  10001ACE: 56                 push        esi
  10001ACF: 56                 push        esi
  10001AD0: 56                 push        esi
  10001AD1: 68 00 62 56 D0     push        0D0566200h
  10001AD6: 51                 push        ecx
  10001AD7: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001ADD: 85 C0              test        eax,eax
  10001ADF: 75 07              jne         10001AE8
  10001AE1: E8 5A F5 FF FF     call        10001040
  10001AE6: 5E                 pop         esi
  10001AE7: C3                 ret
  10001AE8: 8B C6              mov         eax,esi
  10001AEA: 5E                 pop         esi
  10001AEB: C3                 ret
  10001AEC: 90                 nop
  10001AED: 90                 nop
  10001AEE: 90                 nop
  10001AEF: 90                 nop
  10001AF0: 83 EC 18           sub         esp,18h
  10001AF3: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  10001AF7: 8B 4C 24 28        mov         ecx,dword ptr [esp+28h]
  10001AFB: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10001AFF: 89 54 24 0C        mov         dword ptr [esp+0Ch],edx
  10001B03: 8B 54 24 34        mov         edx,dword ptr [esp+34h]
  10001B07: 53                 push        ebx
  10001B08: 89 4C 24 0C        mov         dword ptr [esp+0Ch],ecx
  10001B0C: 55                 push        ebp
  10001B0D: 89 44 24 08        mov         dword ptr [esp+8],eax
  10001B11: 8A 44 24 38        mov         al,byte ptr [esp+38h]
  10001B15: 8B CA              mov         ecx,edx
  10001B17: 56                 push        esi
  10001B18: 8B 74 24 2C        mov         esi,dword ptr [esp+2Ch]
  10001B1C: 8B E9              mov         ebp,ecx
  10001B1E: 57                 push        edi
  10001B1F: 88 44 24 20        mov         byte ptr [esp+20h],al
  10001B23: 33 C0              xor         eax,eax
  10001B25: 8B FE              mov         edi,esi
  10001B27: C1 E9 02           shr         ecx,2
  10001B2A: F3 AB              rep stos    dword ptr es:[edi]
  10001B2C: 8B CD              mov         ecx,ebp
  10001B2E: 33 DB              xor         ebx,ebx
  10001B30: 83 E1 03           and         ecx,3
  10001B33: 53                 push        ebx
  10001B34: F3 AA              rep stos    byte ptr es:[edi]
  10001B36: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10001B3A: 8D 4C 24 44        lea         ecx,[esp+44h]
  10001B3E: 51                 push        ecx
  10001B3F: 52                 push        edx
  10001B40: 56                 push        esi
  10001B41: 8D 54 24 20        lea         edx,[esp+20h]
  10001B45: 6A 18              push        18h
  10001B47: 52                 push        edx
  10001B48: 68 40 51 33 00     push        335140h
  10001B4D: 50                 push        eax
  10001B4E: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001B54: 85 C0              test        eax,eax
  10001B56: 75 0D              jne         10001B65
  10001B58: E8 E3 F4 FF FF     call        10001040
  10001B5D: 5F                 pop         edi
  10001B5E: 5E                 pop         esi
  10001B5F: 5D                 pop         ebp
  10001B60: 5B                 pop         ebx
  10001B61: 83 C4 18           add         esp,18h
  10001B64: C3                 ret
  10001B65: 5F                 pop         edi
  10001B66: 5E                 pop         esi
  10001B67: 8B C3              mov         eax,ebx
  10001B69: 5D                 pop         ebp
  10001B6A: 5B                 pop         ebx
  10001B6B: 83 C4 18           add         esp,18h
  10001B6E: C3                 ret
  10001B6F: 90                 nop
  10001B70: 53                 push        ebx
  10001B71: 55                 push        ebp
  10001B72: 56                 push        esi
  10001B73: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10001B77: 8B CE              mov         ecx,esi
  10001B79: 33 C0              xor         eax,eax
  10001B7B: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  10001B7F: 57                 push        edi
  10001B80: 89 01              mov         dword ptr [ecx],eax
  10001B82: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10001B86: 8D 54 24 18        lea         edx,[esp+18h]
  10001B8A: 33 ED              xor         ebp,ebp
  10001B8C: 89 41 04           mov         dword ptr [ecx+4],eax
  10001B8F: 66 89 7C 24 1C     mov         word ptr [esp+1Ch],di
  10001B94: 50                 push        eax
  10001B95: 52                 push        edx
  10001B96: 89 41 08           mov         dword ptr [ecx+8],eax
  10001B99: 6A 0C              push        0Ch
  10001B9B: 56                 push        esi
  10001B9C: 8D 44 24 2C        lea         eax,[esp+2Ch]
  10001BA0: 6A 02              push        2
  10001BA2: 50                 push        eax
  10001BA3: 68 0C 62 56 D0     push        0D056620Ch
  10001BA8: 53                 push        ebx
  10001BA9: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001BAF: 85 C0              test        eax,eax
  10001BB1: 75 23              jne         10001BD6
  10001BB3: E8 88 F4 FF FF     call        10001040
  10001BB8: 3D 10 00 00 C0     cmp         eax,0C0000010h
  10001BBD: 74 07              je          10001BC6
  10001BBF: 3D BB 00 00 C0     cmp         eax,0C00000BBh
  10001BC4: 75 12              jne         10001BD8
  10001BC6: 57                 push        edi
  10001BC7: 56                 push        esi
  10001BC8: 53                 push        ebx
  10001BC9: E8 82 FA FF FF     call        10001650
  10001BCE: 83 C4 0C           add         esp,0Ch
  10001BD1: 5F                 pop         edi
  10001BD2: 5E                 pop         esi
  10001BD3: 5D                 pop         ebp
  10001BD4: 5B                 pop         ebx
  10001BD5: C3                 ret
  10001BD6: 8B C5              mov         eax,ebp
  10001BD8: 5F                 pop         edi
  10001BD9: 5E                 pop         esi
  10001BDA: 5D                 pop         ebp
  10001BDB: 5B                 pop         ebx
  10001BDC: C3                 ret
  10001BDD: 90                 nop
  10001BDE: 90                 nop
  10001BDF: 90                 nop
  10001BE0: 53                 push        ebx
  10001BE1: 56                 push        esi
  10001BE2: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10001BE6: 57                 push        edi
  10001BE7: B9 08 00 00 00     mov         ecx,8
  10001BEC: 33 C0              xor         eax,eax
  10001BEE: 8B FE              mov         edi,esi
  10001BF0: 33 DB              xor         ebx,ebx
  10001BF2: F3 AB              rep stos    dword ptr es:[edi]
  10001BF4: 66 AB              stos        word ptr es:[edi]
  10001BF6: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10001BFA: 8D 44 24 14        lea         eax,[esp+14h]
  10001BFE: 53                 push        ebx
  10001BFF: 50                 push        eax
  10001C00: 6A 22              push        22h
  10001C02: 56                 push        esi
  10001C03: 53                 push        ebx
  10001C04: 53                 push        ebx
  10001C05: 68 10 62 56 D0     push        0D0566210h
  10001C0A: 57                 push        edi
  10001C0B: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001C11: 85 C0              test        eax,eax
  10001C13: 75 21              jne         10001C36
  10001C15: E8 26 F4 FF FF     call        10001040
  10001C1A: 3D 10 00 00 C0     cmp         eax,0C0000010h
  10001C1F: 74 07              je          10001C28
  10001C21: 3D BB 00 00 C0     cmp         eax,0C00000BBh
  10001C26: 75 10              jne         10001C38
  10001C28: 56                 push        esi
  10001C29: 57                 push        edi
  10001C2A: E8 71 F9 FF FF     call        100015A0
  10001C2F: 83 C4 08           add         esp,8
  10001C32: 5F                 pop         edi
  10001C33: 5E                 pop         esi
  10001C34: 5B                 pop         ebx
  10001C35: C3                 ret
  10001C36: 8B C3              mov         eax,ebx
  10001C38: 5F                 pop         edi
  10001C39: 5E                 pop         esi
  10001C3A: 5B                 pop         ebx
  10001C3B: C3                 ret
  10001C3C: 90                 nop
  10001C3D: 90                 nop
  10001C3E: 90                 nop
  10001C3F: 90                 nop
  10001C40: 83 EC 08           sub         esp,8
  10001C43: 53                 push        ebx
  10001C44: 55                 push        ebp
  10001C45: 56                 push        esi
  10001C46: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  10001C4A: 57                 push        edi
  10001C4B: B9 09 00 00 00     mov         ecx,9
  10001C50: 33 C0              xor         eax,eax
  10001C52: 8B FE              mov         edi,esi
  10001C54: 8B 6C 24 24        mov         ebp,dword ptr [esp+24h]
  10001C58: 8B 5C 24 28        mov         ebx,dword ptr [esp+28h]
  10001C5C: F3 AB              rep stos    dword ptr es:[edi]
  10001C5E: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10001C62: 50                 push        eax
  10001C63: 8D 44 24 28        lea         eax,[esp+28h]
  10001C67: 8D 4C 24 14        lea         ecx,[esp+14h]
  10001C6B: 50                 push        eax
  10001C6C: 6A 24              push        24h
  10001C6E: 56                 push        esi
  10001C6F: 6A 08              push        8
  10001C71: 51                 push        ecx
  10001C72: 68 14 62 56 D0     push        0D0566214h
  10001C77: 57                 push        edi
  10001C78: 89 6C 24 30        mov         dword ptr [esp+30h],ebp
  10001C7C: 88 5C 24 34        mov         byte ptr [esp+34h],bl
  10001C80: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001C86: 85 C0              test        eax,eax
  10001C88: 75 27              jne         10001CB1
  10001C8A: E8 B1 F3 FF FF     call        10001040
  10001C8F: 3D 10 00 00 C0     cmp         eax,0C0000010h
  10001C94: 74 07              je          10001C9D
  10001C96: 3D BB 00 00 C0     cmp         eax,0C00000BBh
  10001C9B: 75 16              jne         10001CB3
  10001C9D: 53                 push        ebx
  10001C9E: 55                 push        ebp
  10001C9F: 56                 push        esi
  10001CA0: 57                 push        edi
  10001CA1: E8 1A F8 FF FF     call        100014C0
  10001CA6: 83 C4 10           add         esp,10h
  10001CA9: 5F                 pop         edi
  10001CAA: 5E                 pop         esi
  10001CAB: 5D                 pop         ebp
  10001CAC: 5B                 pop         ebx
  10001CAD: 83 C4 08           add         esp,8
  10001CB0: C3                 ret
  10001CB1: 33 C0              xor         eax,eax
  10001CB3: 5F                 pop         edi
  10001CB4: 5E                 pop         esi
  10001CB5: 5D                 pop         ebp
  10001CB6: 5B                 pop         ebx
  10001CB7: 83 C4 08           add         esp,8
  10001CBA: C3                 ret
  10001CBB: 90                 nop
  10001CBC: 90                 nop
  10001CBD: 90                 nop
  10001CBE: 90                 nop
  10001CBF: 90                 nop
  10001CC0: 53                 push        ebx
  10001CC1: 55                 push        ebp
  10001CC2: 56                 push        esi
  10001CC3: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10001CC7: 8B CE              mov         ecx,esi
  10001CC9: 33 C0              xor         eax,eax
  10001CCB: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10001CCF: 57                 push        edi
  10001CD0: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10001CD4: 89 01              mov         dword ptr [ecx],eax
  10001CD6: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10001CDA: 50                 push        eax
  10001CDB: 52                 push        edx
  10001CDC: 89 41 04           mov         dword ptr [ecx+4],eax
  10001CDF: 6A 08              push        8
  10001CE1: 56                 push        esi
  10001CE2: 8D 44 24 28        lea         eax,[esp+28h]
  10001CE6: 6A 01              push        1
  10001CE8: 50                 push        eax
  10001CE9: 68 08 62 56 D0     push        0D0566208h
  10001CEE: 57                 push        edi
  10001CEF: 33 ED              xor         ebp,ebp
  10001CF1: 88 5C 24 38        mov         byte ptr [esp+38h],bl
  10001CF5: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001CFB: 85 C0              test        eax,eax
  10001CFD: 75 12              jne         10001D11
  10001CFF: 53                 push        ebx
  10001D00: 6A 08              push        8
  10001D02: 56                 push        esi
  10001D03: 57                 push        edi
  10001D04: E8 E7 F6 FF FF     call        100013F0
  10001D09: 83 C4 10           add         esp,10h
  10001D0C: 5F                 pop         edi
  10001D0D: 5E                 pop         esi
  10001D0E: 5D                 pop         ebp
  10001D0F: 5B                 pop         ebx
  10001D10: C3                 ret
  10001D11: 5F                 pop         edi
  10001D12: 8B C5              mov         eax,ebp
  10001D14: 5E                 pop         esi
  10001D15: 5D                 pop         ebp
  10001D16: 5B                 pop         ebx
  10001D17: C3                 ret
  10001D18: 90                 nop
  10001D19: 90                 nop
  10001D1A: 90                 nop
  10001D1B: 90                 nop
  10001D1C: 90                 nop
  10001D1D: 90                 nop
  10001D1E: 90                 nop
  10001D1F: 90                 nop
  10001D20: 83 EC 14           sub         esp,14h
  10001D23: 8A 44 24 20        mov         al,byte ptr [esp+20h]
  10001D27: 8A 4C 24 24        mov         cl,byte ptr [esp+24h]
  10001D2B: 56                 push        esi
  10001D2C: 33 F6              xor         esi,esi
  10001D2E: 57                 push        edi
  10001D2F: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10001D33: 8D 54 24 2C        lea         edx,[esp+2Ch]
  10001D37: 88 44 24 28        mov         byte ptr [esp+28h],al
  10001D3B: 56                 push        esi
  10001D3C: 52                 push        edx
  10001D3D: 8D 44 24 10        lea         eax,[esp+10h]
  10001D41: 88 4C 24 31        mov         byte ptr [esp+31h],cl
  10001D45: 6A 12              push        12h
  10001D47: 50                 push        eax
  10001D48: 8D 4C 24 38        lea         ecx,[esp+38h]
  10001D4C: 6A 02              push        2
  10001D4E: 51                 push        ecx
  10001D4F: 68 44 22 56 D0     push        0D0562244h
  10001D54: 57                 push        edi
  10001D55: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001D5B: 85 C0              test        eax,eax
  10001D5D: 75 14              jne         10001D73
  10001D5F: 8D 54 24 08        lea         edx,[esp+8]
  10001D63: 52                 push        edx
  10001D64: 57                 push        edi
  10001D65: E8 66 FB FF FF     call        100018D0
  10001D6A: 8B F0              mov         esi,eax
  10001D6C: 83 C4 08           add         esp,8
  10001D6F: 85 F6              test        esi,esi
  10001D71: 75 1B              jne         10001D8E
  10001D73: 8A 4C 24 0A        mov         cl,byte ptr [esp+0Ah]
  10001D77: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10001D7B: 8A 54 24 14        mov         dl,byte ptr [esp+14h]
  10001D7F: 80 E1 0F           and         cl,0Fh
  10001D82: 88 08              mov         byte ptr [eax],cl
  10001D84: 8A 4C 24 15        mov         cl,byte ptr [esp+15h]
  10001D88: 88 50 01           mov         byte ptr [eax+1],dl
  10001D8B: 88 48 02           mov         byte ptr [eax+2],cl
  10001D8E: 8B C6              mov         eax,esi
  10001D90: 5F                 pop         edi
  10001D91: 5E                 pop         esi
  10001D92: 83 C4 14           add         esp,14h
  10001D95: C3                 ret
  10001D96: 90                 nop
  10001D97: 90                 nop
  10001D98: 90                 nop
  10001D99: 90                 nop
  10001D9A: 90                 nop
  10001D9B: 90                 nop
  10001D9C: 90                 nop
  10001D9D: 90                 nop
  10001D9E: 90                 nop
  10001D9F: 90                 nop
  10001DA0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001DA4: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10001DA8: 8D 44 24 08        lea         eax,[esp+8]
  10001DAC: 6A 00              push        0
  10001DAE: 50                 push        eax
  10001DAF: 6A 3A              push        3Ah
  10001DB1: 51                 push        ecx
  10001DB2: 6A 00              push        0
  10001DB4: 6A 00              push        0
  10001DB6: 68 58 62 56 D0     push        0D0566258h
  10001DBB: 52                 push        edx
  10001DBC: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001DC2: F7 D8              neg         eax
  10001DC4: 1B C0              sbb         eax,eax
  10001DC6: 25 FF FF FF 3F     and         eax,3FFFFFFFh
  10001DCB: 05 01 00 00 C0     add         eax,0C0000001h
  10001DD0: C3                 ret
  10001DD1: 90                 nop
  10001DD2: 90                 nop
  10001DD3: 90                 nop
  10001DD4: 90                 nop
  10001DD5: 90                 nop
  10001DD6: 90                 nop
  10001DD7: 90                 nop
  10001DD8: 90                 nop
  10001DD9: 90                 nop
  10001DDA: 90                 nop
  10001DDB: 90                 nop
  10001DDC: 90                 nop
  10001DDD: 90                 nop
  10001DDE: 90                 nop
  10001DDF: 90                 nop
  10001DE0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001DE4: 56                 push        esi
  10001DE5: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10001DE9: 33 F6              xor         esi,esi
  10001DEB: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10001DEF: 56                 push        esi
  10001DF0: 50                 push        eax
  10001DF1: 6A 20              push        20h
  10001DF3: 51                 push        ecx
  10001DF4: 56                 push        esi
  10001DF5: 56                 push        esi
  10001DF6: 68 04 40 07 00     push        74004h
  10001DFB: 52                 push        edx
  10001DFC: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10001E02: 85 C0              test        eax,eax
  10001E04: 75 07              jne         10001E0D
  10001E06: E8 35 F2 FF FF     call        10001040
  10001E0B: 5E                 pop         esi
  10001E0C: C3                 ret
  10001E0D: 8B C6              mov         eax,esi
  10001E0F: 5E                 pop         esi
  10001E10: C3                 ret
  10001E11: 90                 nop
  10001E12: 90                 nop
  10001E13: 90                 nop
  10001E14: 90                 nop
  10001E15: 90                 nop
  10001E16: 90                 nop
  10001E17: 90                 nop
  10001E18: 90                 nop
  10001E19: 90                 nop
  10001E1A: 90                 nop
  10001E1B: 90                 nop
  10001E1C: 90                 nop
  10001E1D: 90                 nop
  10001E1E: 90                 nop
  10001E1F: 90                 nop
  10001E20: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10001E24: 83 EC 08           sub         esp,8
  10001E27: 8D 44 24 00        lea         eax,[esp]
  10001E2B: 6A 08              push        8
  10001E2D: 50                 push        eax
  10001E2E: 51                 push        ecx
  10001E2F: E8 0C FC FF FF     call        10001A40
  10001E34: 83 C4 0C           add         esp,0Ch
  10001E37: 85 C0              test        eax,eax
  10001E39: 75 20              jne         10001E5B
  10001E3B: 8A 44 24 05        mov         al,byte ptr [esp+5]
  10001E3F: 84 C0              test        al,al
  10001E41: 74 0D              je          10001E50
  10001E43: 3C 04              cmp         al,4
  10001E45: 73 0F              jae         10001E56
  10001E47: B8 A3 00 00 C0     mov         eax,0C00000A3h
  10001E4C: 83 C4 08           add         esp,8
  10001E4F: C3                 ret
  10001E50: 33 C0              xor         eax,eax
  10001E52: 83 C4 08           add         esp,8
  10001E55: C3                 ret
  10001E56: B8 01 00 00 C0     mov         eax,0C0000001h
  10001E5B: 83 C4 08           add         esp,8
  10001E5E: C3                 ret
  10001E5F: 90                 nop
  10001E60: 81 EC 6C 08 00 00  sub         esp,86Ch
  10001E66: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10001E6A: 56                 push        esi
  10001E6B: 57                 push        edi
  10001E6C: 8B BC 24 78 08 00  mov         edi,dword ptr [esp+00000878h]
            00
  10001E73: 50                 push        eax
  10001E74: 57                 push        edi
  10001E75: E8 06 FC FF FF     call        10001A80
  10001E7A: 83 C4 08           add         esp,8
  10001E7D: 85 C0              test        eax,eax
  10001E7F: 0F 85 80 01 00 00  jne         10002005
  10001E85: 8B B4 24 7C 08 00  mov         esi,dword ptr [esp+0000087Ch]
            00
  10001E8C: 6A 16              push        16h
  10001E8E: 50                 push        eax
  10001E8F: 50                 push        eax
  10001E90: 50                 push        eax
  10001E91: 8D 4C 24 7C        lea         ecx,[esp+7Ch]
  10001E95: 50                 push        eax
  10001E96: 51                 push        ecx
  10001E97: 57                 push        edi
  10001E98: C6 06 01           mov         byte ptr [esi],1
  10001E9B: E8 50 FC FF FF     call        10001AF0
  10001EA0: 83 C4 1C           add         esp,1Ch
  10001EA3: 85 C0              test        eax,eax
  10001EA5: 0F 85 71 01 00 00  jne         1000201C
  10001EAB: 83 BC 24 80 08 00  cmp         dword ptr [esp+00000880h],1
            00 01
  10001EB3: 75 1E              jne         10001ED3
  10001EB5: 8A 44 24 70        mov         al,byte ptr [esp+70h]
  10001EB9: 8A D0              mov         dl,al
  10001EBB: C0 E8 04           shr         al,4
  10001EBE: 88 46 11           mov         byte ptr [esi+11h],al
  10001EC1: 8A 44 24 71        mov         al,byte ptr [esp+71h]
  10001EC5: 80 E2 0F           and         dl,0Fh
  10001EC8: C0 E8 04           shr         al,4
  10001ECB: 88 56 10           mov         byte ptr [esi+10h],dl
  10001ECE: 88 46 12           mov         byte ptr [esi+12h],al
  10001ED1: EB 1C              jmp         10001EEF
  10001ED3: 8A 44 24 71        mov         al,byte ptr [esp+71h]
  10001ED7: 8A 54 24 70        mov         dl,byte ptr [esp+70h]
  10001EDB: 8A C8              mov         cl,al
  10001EDD: 80 E1 0F           and         cl,0Fh
  10001EE0: C0 E8 04           shr         al,4
  10001EE3: C0 EA 04           shr         dl,4
  10001EE6: 88 4E 10           mov         byte ptr [esi+10h],cl
  10001EE9: 88 46 11           mov         byte ptr [esi+11h],al
  10001EEC: 88 56 12           mov         byte ptr [esi+12h],dl
  10001EEF: 8D 44 24 18        lea         eax,[esp+18h]
  10001EF3: 6A 00              push        0
  10001EF5: 50                 push        eax
  10001EF6: 57                 push        edi
  10001EF7: E8 74 FC FF FF     call        10001B70
  10001EFC: 83 C4 0C           add         esp,0Ch
  10001EFF: 85 C0              test        eax,eax
  10001F01: 0F 85 15 01 00 00  jne         1000201C
  10001F07: 8A 44 24 1F        mov         al,byte ptr [esp+1Fh]
  10001F0B: 3C 10              cmp         al,10h
  10001F0D: 88 46 01           mov         byte ptr [esi+1],al
  10001F10: 74 10              je          10001F22
  10001F12: 3C 11              cmp         al,11h
  10001F14: 74 0C              je          10001F22
  10001F16: 3C 13              cmp         al,13h
  10001F18: 74 08              je          10001F22
  10001F1A: 3C 14              cmp         al,14h
  10001F1C: 74 04              je          10001F22
  10001F1E: C6 46 01 FF        mov         byte ptr [esi+1],0FFh
  10001F22: 8D 4C 24 24        lea         ecx,[esp+24h]
  10001F26: 51                 push        ecx
  10001F27: 57                 push        edi
  10001F28: E8 B3 FC FF FF     call        10001BE0
  10001F2D: 83 C4 08           add         esp,8
  10001F30: 85 C0              test        eax,eax
  10001F32: 0F 85 E4 00 00 00  jne         1000201C
  10001F38: 8A 44 24 26        mov         al,byte ptr [esp+26h]
  10001F3C: 6A 01              push        1
  10001F3E: 8A D0              mov         dl,al
  10001F40: 66 0F B6 4C 24 2E  movzx       cx,byte ptr [esp+2Eh]
  10001F46: C0 E8 02           shr         al,2
  10001F49: 24 03              and         al,3
  10001F4B: 80 E2 03           and         dl,3
  10001F4E: 88 46 03           mov         byte ptr [esi+3],al
  10001F51: 88 56 02           mov         byte ptr [esi+2],dl
  10001F54: 66 0F B6 44 24 33  movzx       ax,byte ptr [esp+33h]
  10001F5A: C1 E0 08           shl         eax,8
  10001F5D: 03 C1              add         eax,ecx
  10001F5F: 8D 54 24 4C        lea         edx,[esp+4Ch]
  10001F63: 25 FF FF 00 00     and         eax,0FFFFh
  10001F68: 50                 push        eax
  10001F69: 52                 push        edx
  10001F6A: 57                 push        edi
  10001F6B: E8 D0 FC FF FF     call        10001C40
  10001F70: 83 C4 10           add         esp,10h
  10001F73: 85 C0              test        eax,eax
  10001F75: 0F 85 A1 00 00 00  jne         1000201C
  10001F7B: 8A 44 24 4E        mov         al,byte ptr [esp+4Eh]
  10001F7F: A8 20              test        al,20h
  10001F81: 75 06              jne         10001F89
  10001F83: C6 46 04 00        mov         byte ptr [esi+4],0
  10001F87: EB 0E              jmp         10001F97
  10001F89: A8 10              test        al,10h
  10001F8B: 75 06              jne         10001F93
  10001F8D: C6 46 04 01        mov         byte ptr [esi+4],1
  10001F91: EB 04              jmp         10001F97
  10001F93: C6 46 04 02        mov         byte ptr [esi+4],2
  10001F97: 8A 46 02           mov         al,byte ptr [esi+2]
  10001F9A: 84 C0              test        al,al
  10001F9C: 75 12              jne         10001FB0
  10001F9E: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  10001FA5: 5F                 pop         edi
  10001FA6: 33 C0              xor         eax,eax
  10001FA8: 5E                 pop         esi
  10001FA9: 81 C4 6C 08 00 00  add         esp,86Ch
  10001FAF: C3                 ret
  10001FB0: 8D 44 24 08        lea         eax,[esp+8]
  10001FB4: 50                 push        eax
  10001FB5: 57                 push        edi
  10001FB6: E8 A5 FA FF FF     call        10001A60
  10001FBB: 83 C4 08           add         esp,8
  10001FBE: 85 C0              test        eax,eax
  10001FC0: 75 5A              jne         1000201C
  10001FC2: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10001FC6: 8B 54 24 0D        mov         edx,dword ptr [esp+0Dh]
  10001FCA: 81 E1 FF 00 00 00  and         ecx,0FFh
  10001FD0: 81 E2 FF 00 00 00  and         edx,0FFh
  10001FD6: C1 E1 08           shl         ecx,8
  10001FD9: 03 CA              add         ecx,edx
  10001FDB: 8B 54 24 0E        mov         edx,dword ptr [esp+0Eh]
  10001FDF: C1 E1 08           shl         ecx,8
  10001FE2: 81 E2 FF 00 00 00  and         edx,0FFh
  10001FE8: 5F                 pop         edi
  10001FE9: 03 CA              add         ecx,edx
  10001FEB: 8B 54 24 0B        mov         edx,dword ptr [esp+0Bh]
  10001FEF: C1 E1 08           shl         ecx,8
  10001FF2: 81 E2 FF 00 00 00  and         edx,0FFh
  10001FF8: 03 CA              add         ecx,edx
  10001FFA: 89 4E 08           mov         dword ptr [esi+8],ecx
  10001FFD: 5E                 pop         esi
  10001FFE: 81 C4 6C 08 00 00  add         esp,86Ch
  10002004: C3                 ret
  10002005: 8B 94 24 7C 08 00  mov         edx,dword ptr [esp+0000087Ch]
            00
  1000200C: 33 C9              xor         ecx,ecx
  1000200E: 89 0A              mov         dword ptr [edx],ecx
  10002010: 89 4A 04           mov         dword ptr [edx+4],ecx
  10002013: 89 4A 08           mov         dword ptr [edx+8],ecx
  10002016: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  10002019: 89 4A 10           mov         dword ptr [edx+10h],ecx
  1000201C: 5F                 pop         edi
  1000201D: 5E                 pop         esi
  1000201E: 81 C4 6C 08 00 00  add         esp,86Ch
  10002024: C3                 ret
  10002025: 90                 nop
  10002026: 90                 nop
  10002027: 90                 nop
  10002028: 90                 nop
  10002029: 90                 nop
  1000202A: 90                 nop
  1000202B: 90                 nop
  1000202C: 90                 nop
  1000202D: 90                 nop
  1000202E: 90                 nop
  1000202F: 90                 nop
  10002030: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10002034: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002038: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000203C: 50                 push        eax
  1000203D: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002041: 51                 push        ecx
  10002042: 52                 push        edx
  10002043: 50                 push        eax
  10002044: E8 D7 FC FF FF     call        10001D20
  10002049: 83 C4 10           add         esp,10h
  1000204C: C3                 ret
  1000204D: 90                 nop
  1000204E: 90                 nop
  1000204F: 90                 nop
  10002050: 56                 push        esi
  10002051: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10002055: 33 F6              xor         esi,esi
  10002057: 8D 44 24 08        lea         eax,[esp+8]
  1000205B: 56                 push        esi
  1000205C: 50                 push        eax
  1000205D: 56                 push        esi
  1000205E: 56                 push        esi
  1000205F: 56                 push        esi
  10002060: 56                 push        esi
  10002061: 68 08 48 2D 00     push        2D4808h
  10002066: 51                 push        ecx
  10002067: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  1000206D: 85 C0              test        eax,eax
  1000206F: 75 07              jne         10002078
  10002071: E8 CA EF FF FF     call        10001040
  10002076: 5E                 pop         esi
  10002077: C3                 ret
  10002078: 8B C6              mov         eax,esi
  1000207A: 5E                 pop         esi
  1000207B: C3                 ret
  1000207C: 90                 nop
  1000207D: 90                 nop
  1000207E: 90                 nop
  1000207F: 90                 nop
  10002080: 51                 push        ecx
  10002081: 53                 push        ebx
  10002082: 55                 push        ebp
  10002083: 8B 6C 24 10        mov         ebp,dword ptr [esp+10h]
  10002087: 56                 push        esi
  10002088: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000208C: 57                 push        edi
  1000208D: 50                 push        eax
  1000208E: 55                 push        ebp
  1000208F: E8 EC F9 FF FF     call        10001A80
  10002094: 8B D8              mov         ebx,eax
  10002096: 83 C4 08           add         esp,8
  10002099: 85 DB              test        ebx,ebx
  1000209B: 0F 84 C7 00 00 00  je          10002168
  100020A1: 6A 00              push        0
  100020A3: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  100020A7: 6A 00              push        0
  100020A9: 51                 push        ecx
  100020AA: 55                 push        ebp
  100020AB: E8 80 FF FF FF     call        10002030
  100020B0: 83 C4 10           add         esp,10h
  100020B3: 85 C0              test        eax,eax
  100020B5: 0F 85 85 00 00 00  jne         10002140
  100020BB: 80 7C 24 18 02     cmp         byte ptr [esp+18h],2
  100020C0: 75 5D              jne         1000211F
  100020C2: 66 8B 44 24 19     mov         ax,word ptr [esp+19h]
  100020C7: 3C 3A              cmp         al,3Ah
  100020C9: 75 1A              jne         100020E5
  100020CB: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  100020CF: BB 13 00 00 C0     mov         ebx,0C0000013h
  100020D4: 8B D7              mov         edx,edi
  100020D6: 81 E2 FF FF 00 00  and         edx,0FFFFh
  100020DC: 8D 34 55 4C C4 00  lea         esi,[edx*2+1000C44Ch]
            10
  100020E3: EB 4D              jmp         10002132
  100020E5: 3C 04              cmp         al,4
  100020E7: 75 36              jne         1000211F
  100020E9: 80 FC 01           cmp         ah,1
  100020EC: 74 31              je          1000211F
  100020EE: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  100020F2: BB A3 00 00 C0     mov         ebx,0C00000A3h
  100020F7: 8B C7              mov         eax,edi
  100020F9: 25 FF FF 00 00     and         eax,0FFFFh
  100020FE: 8D 34 45 4C C4 00  lea         esi,[eax*2+1000C44Ch]
            10
  10002105: 66 8B 04 45 4C C4  mov         ax,word ptr [eax*2+1000C44Ch]
            00 10
  1000210D: A8 01              test        al,1
  1000210F: 0F 84 8E 00 00 00  je          100021A3
  10002115: 0C 02              or          al,2
  10002117: 66 89 06           mov         word ptr [esi],ax
  1000211A: E9 84 00 00 00     jmp         100021A3
  1000211F: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10002123: 8B CF              mov         ecx,edi
  10002125: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  1000212B: 8D 34 4D 4C C4 00  lea         esi,[ecx*2+1000C44Ch]
            10
  10002132: 66 8B 06           mov         ax,word ptr [esi]
  10002135: A8 01              test        al,1
  10002137: 74 6A              je          100021A3
  10002139: 0C 04              or          al,4
  1000213B: 66 89 06           mov         word ptr [esi],ax
  1000213E: EB 63              jmp         100021A3
  10002140: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10002144: 8B D7              mov         edx,edi
  10002146: 81 E2 FF FF 00 00  and         edx,0FFFFh
  1000214C: 66 8B 0C 55 4C C4  mov         cx,word ptr [edx*2+1000C44Ch]
            00 10
  10002154: 8D 34 55 4C C4 00  lea         esi,[edx*2+1000C44Ch]
            10
  1000215B: F6 C1 01           test        cl,1
  1000215E: 74 41              je          100021A1
  10002160: 83 C9 04           or          ecx,4
  10002163: 66 89 0E           mov         word ptr [esi],cx
  10002166: EB 39              jmp         100021A1
  10002168: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1000216C: 8B C7              mov         eax,edi
  1000216E: 25 FF FF 00 00     and         eax,0FFFFh
  10002173: 8D 34 45 4C C4 00  lea         esi,[eax*2+1000C44Ch]
            10
  1000217A: 66 8B 04 45 4C C4  mov         ax,word ptr [eax*2+1000C44Ch]
            00 10
  10002182: A8 01              test        al,1
  10002184: 74 05              je          1000218B
  10002186: 0C 04              or          al,4
  10002188: 66 89 06           mov         word ptr [esi],ax
  1000218B: 6A 00              push        0
  1000218D: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10002191: 6A 00              push        0
  10002193: 51                 push        ecx
  10002194: 55                 push        ebp
  10002195: E8 96 FE FF FF     call        10002030
  1000219A: 83 C4 10           add         esp,10h
  1000219D: 85 C0              test        eax,eax
  1000219F: 74 02              je          100021A3
  100021A1: 8B D8              mov         ebx,eax
  100021A3: F6 06 04           test        byte ptr [esi],4
  100021A6: 74 0E              je          100021B6
  100021A8: 57                 push        edi
  100021A9: E8 92 F1 FF FF     call        10001340
  100021AE: 83 C4 04           add         esp,4
  100021B1: 66 C7 06 00 00     mov         word ptr [esi],0
  100021B6: 5F                 pop         edi
  100021B7: 5E                 pop         esi
  100021B8: 8B C3              mov         eax,ebx
  100021BA: 5D                 pop         ebp
  100021BB: 5B                 pop         ebx
  100021BC: 59                 pop         ecx
  100021BD: C3                 ret
  100021BE: 90                 nop
  100021BF: 90                 nop
  100021C0: 83 EC 08           sub         esp,8
  100021C3: 56                 push        esi
  100021C4: 57                 push        edi
  100021C5: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  100021C9: 57                 push        edi
  100021CA: E8 B1 0D 00 00     call        10002F80
  100021CF: 8B F7              mov         esi,edi
  100021D1: 8D 44 24 08        lea         eax,[esp+8]
  100021D5: 81 E6 FF FF 00 00  and         esi,0FFFFh
  100021DB: 50                 push        eax
  100021DC: 8B 0C B5 AC C3 00  mov         ecx,dword ptr [esi*4+1000C3ACh]
            10
  100021E3: 8D 14 76           lea         edx,[esi+esi*2]
  100021E6: 51                 push        ecx
  100021E7: 8D 04 96           lea         eax,[esi+edx*4]
  100021EA: 8D 0C 45 A8 BA 00  lea         ecx,[eax*2+1000BAA8h]
            10
  100021F1: 51                 push        ecx
  100021F2: E8 59 0B 00 00     call        10002D50
  100021F7: 85 C0              test        eax,eax
  100021F9: 75 7E              jne         10002279
  100021FB: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100021FF: 66 3B F8           cmp         di,ax
  10002202: 74 20              je          10002224
  10002204: 25 FF FF 00 00     and         eax,0FFFFh
  10002209: 8B 14 85 FC C3 00  mov         edx,dword ptr [eax*4+1000C3FCh]
            10
  10002210: 8D 04 85 FC C3 00  lea         eax,[eax*4+1000C3FCh]
            10
  10002217: 89 14 B5 FC C3 00  mov         dword ptr [esi*4+1000C3FCh],edx
            10
  1000221E: C7 00 00 00 00 00  mov         dword ptr [eax],0
  10002224: 8A 44 24 18        mov         al,byte ptr [esp+18h]
  10002228: 33 FF              xor         edi,edi
  1000222A: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  1000222E: 57                 push        edi
  1000222F: 51                 push        ecx
  10002230: 57                 push        edi
  10002231: 57                 push        edi
  10002232: 8D 54 24 24        lea         edx,[esp+24h]
  10002236: 88 44 24 24        mov         byte ptr [esp+24h],al
  1000223A: 8B 04 B5 FC C3 00  mov         eax,dword ptr [esi*4+1000C3FCh]
            10
  10002241: 6A 01              push        1
  10002243: 52                 push        edx
  10002244: 68 04 48 2D 00     push        2D4804h
  10002249: 50                 push        eax
  1000224A: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10002250: 85 C0              test        eax,eax
  10002252: 75 1D              jne         10002271
  10002254: E8 E7 ED FF FF     call        10001040
  10002259: 8B F8              mov         edi,eax
  1000225B: 81 EF 08 00 00 C0  sub         edi,0C0000008h
  10002261: F7 DF              neg         edi
  10002263: 1B FF              sbb         edi,edi
  10002265: 81 E7 6D 01 00 00  and         edi,16Dh
  1000226B: 81 C7 08 00 00 C0  add         edi,0C0000008h
  10002271: 8B C7              mov         eax,edi
  10002273: 5F                 pop         edi
  10002274: 5E                 pop         esi
  10002275: 83 C4 08           add         esp,8
  10002278: C3                 ret
  10002279: 5F                 pop         edi
  1000227A: B8 08 00 00 C0     mov         eax,0C0000008h
  1000227F: 5E                 pop         esi
  10002280: 83 C4 08           add         esp,8
  10002283: C3                 ret
  10002284: 90                 nop
  10002285: 90                 nop
  10002286: 90                 nop
  10002287: 90                 nop
  10002288: 90                 nop
  10002289: 90                 nop
  1000228A: 90                 nop
  1000228B: 90                 nop
  1000228C: 90                 nop
  1000228D: 90                 nop
  1000228E: 90                 nop
  1000228F: 90                 nop
  10002290: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002294: 83 EC 08           sub         esp,8
  10002297: 8D 44 24 00        lea         eax,[esp]
  1000229B: 6A 10              push        10h
  1000229D: 50                 push        eax
  1000229E: 51                 push        ecx
  1000229F: E8 1C FA FF FF     call        10001CC0
  100022A4: 83 C4 0C           add         esp,0Ch
  100022A7: 85 C0              test        eax,eax
  100022A9: 75 16              jne         100022C1
  100022AB: 8A 54 24 04        mov         dl,byte ptr [esp+4]
  100022AF: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100022B3: 80 E2 0F           and         dl,0Fh
  100022B6: FE CA              dec         dl
  100022B8: F6 DA              neg         dl
  100022BA: 1B D2              sbb         edx,edx
  100022BC: 42                 inc         edx
  100022BD: 89 10              mov         dword ptr [eax],edx
  100022BF: 33 C0              xor         eax,eax
  100022C1: 83 C4 08           add         esp,8
  100022C4: C3                 ret
  100022C5: 90                 nop
  100022C6: 90                 nop
  100022C7: 90                 nop
  100022C8: 90                 nop
  100022C9: 90                 nop
  100022CA: 90                 nop
  100022CB: 90                 nop
  100022CC: 90                 nop
  100022CD: 90                 nop
  100022CE: 90                 nop
  100022CF: 90                 nop
  100022D0: 83 EC 0C           sub         esp,0Ch
  100022D3: 33 C0              xor         eax,eax
  100022D5: 53                 push        ebx
  100022D6: 56                 push        esi
  100022D7: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  100022DB: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  100022DF: 57                 push        edi
  100022E0: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  100022E4: 8B 3D 04 80 00 10  mov         edi,dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  100022EA: 50                 push        eax
  100022EB: 51                 push        ecx
  100022EC: 50                 push        eax
  100022ED: 50                 push        eax
  100022EE: 8D 54 24 20        lea         edx,[esp+20h]
  100022F2: 6A 05              push        5
  100022F4: 52                 push        edx
  100022F5: 68 24 22 56 D0     push        0D0562224h
  100022FA: 56                 push        esi
  100022FB: 33 DB              xor         ebx,ebx
  100022FD: 88 44 24 34        mov         byte ptr [esp+34h],al
  10002301: C6 44 24 30 02     mov         byte ptr [esp+30h],2
  10002306: FF D7              call        edi
  10002308: 85 C0              test        eax,eax
  1000230A: 75 0C              jne         10002318
  1000230C: E8 2F ED FF FF     call        10001040
  10002311: 5F                 pop         edi
  10002312: 5E                 pop         esi
  10002313: 5B                 pop         ebx
  10002314: 83 C4 0C           add         esp,0Ch
  10002317: C3                 ret
  10002318: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1000231C: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10002320: 6A 00              push        0
  10002322: 51                 push        ecx
  10002323: 6A 00              push        0
  10002325: 6A 00              push        0
  10002327: 8D 54 24 1C        lea         edx,[esp+1Ch]
  1000232B: 6A 04              push        4
  1000232D: 52                 push        edx
  1000232E: 68 40 22 56 D0     push        0D0562240h
  10002333: 56                 push        esi
  10002334: 89 44 24 2C        mov         dword ptr [esp+2Ch],eax
  10002338: FF D7              call        edi
  1000233A: 85 C0              test        eax,eax
  1000233C: 75 0C              jne         1000234A
  1000233E: E8 FD EC FF FF     call        10001040
  10002343: 5F                 pop         edi
  10002344: 5E                 pop         esi
  10002345: 5B                 pop         ebx
  10002346: 83 C4 0C           add         esp,0Ch
  10002349: C3                 ret
  1000234A: 5F                 pop         edi
  1000234B: 8B C3              mov         eax,ebx
  1000234D: 5E                 pop         esi
  1000234E: 5B                 pop         ebx
  1000234F: 83 C4 0C           add         esp,0Ch
  10002352: C3                 ret
  10002353: 90                 nop
  10002354: 90                 nop
  10002355: 90                 nop
  10002356: 90                 nop
  10002357: 90                 nop
  10002358: 90                 nop
  10002359: 90                 nop
  1000235A: 90                 nop
  1000235B: 90                 nop
  1000235C: 90                 nop
  1000235D: 90                 nop
  1000235E: 90                 nop
  1000235F: 90                 nop
  10002360: 83 EC 10           sub         esp,10h
  10002363: 55                 push        ebp
  10002364: 8B 6C 24 24        mov         ebp,dword ptr [esp+24h]
  10002368: 55                 push        ebp
  10002369: E8 B2 ED FF FF     call        10001120
  1000236E: 83 C4 04           add         esp,4
  10002371: 85 C0              test        eax,eax
  10002373: 0F 85 15 01 00 00  jne         1000248E
  10002379: 33 C9              xor         ecx,ecx
  1000237B: 53                 push        ebx
  1000237C: 8B C5              mov         eax,ebp
  1000237E: 56                 push        esi
  1000237F: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  10002383: 57                 push        edi
  10002384: 25 FF FF 00 00     and         eax,0FFFFh
  10002389: 8D 54 24 14        lea         edx,[esp+14h]
  1000238D: 51                 push        ecx
  1000238E: 52                 push        edx
  1000238F: 8B 3C 85 FC C3 00  mov         edi,dword ptr [eax*4+1000C3FCh]
            10
  10002396: 8D 1C 85 FC C3 00  lea         ebx,[eax*4+1000C3FCh]
            10
  1000239D: 51                 push        ecx
  1000239E: 51                 push        ecx
  1000239F: 8D 44 24 28        lea         eax,[esp+28h]
  100023A3: 6A 08              push        8
  100023A5: 50                 push        eax
  100023A6: 68 20 22 56 D0     push        0D0562220h
  100023AB: 89 4C 24 38        mov         dword ptr [esp+38h],ecx
  100023AF: 57                 push        edi
  100023B0: C6 44 24 3C 01     mov         byte ptr [esp+3Ch],1
  100023B5: 89 4C 24 38        mov         dword ptr [esp+38h],ecx
  100023B9: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  100023BF: 85 C0              test        eax,eax
  100023C1: 75 1A              jne         100023DD
  100023C3: E8 78 EC FF FF     call        10001040
  100023C8: 55                 push        ebp
  100023C9: 8B F0              mov         esi,eax
  100023CB: E8 70 EF FF FF     call        10001340
  100023D0: 83 C4 04           add         esp,4
  100023D3: 8B C6              mov         eax,esi
  100023D5: 5F                 pop         edi
  100023D6: 5E                 pop         esi
  100023D7: 5B                 pop         ebx
  100023D8: 5D                 pop         ebp
  100023D9: 83 C4 10           add         esp,10h
  100023DC: C3                 ret
  100023DD: 57                 push        edi
  100023DE: E8 DD F6 FF FF     call        10001AC0
  100023E3: 8B 2D 08 80 00 10  mov         ebp,dword ptr ds:[10008008h]    ; KERNEL32.dll!Sleep
  100023E9: 83 C4 04           add         esp,4
  100023EC: 8B F0              mov         esi,eax
  100023EE: 68 E8 03 00 00     push        3E8h
  100023F3: FF D5              call        ebp
  100023F5: 81 FE 08 00 00 C0  cmp         esi,0C0000008h
  100023FB: 74 4B              je          10002448
  100023FD: 85 F6              test        esi,esi
  100023FF: 74 4B              je          1000244C
  10002401: 6A 00              push        0
  10002403: 8D 4C 24 14        lea         ecx,[esp+14h]
  10002407: 6A 00              push        0
  10002409: 51                 push        ecx
  1000240A: 57                 push        edi
  1000240B: E8 20 FC FF FF     call        10002030
  10002410: 83 C4 10           add         esp,10h
  10002413: 85 C0              test        eax,eax
  10002415: 75 10              jne         10002427
  10002417: 80 7C 24 10 02     cmp         byte ptr [esp+10h],2
  1000241C: 75 2A              jne         10002448
  1000241E: 80 7C 24 11 04     cmp         byte ptr [esp+11h],4
  10002423: 75 23              jne         10002448
  10002425: EB 07              jmp         1000242E
  10002427: 3D 08 00 00 C0     cmp         eax,0C0000008h
  1000242C: 74 49              je          10002477
  1000242E: 57                 push        edi
  1000242F: E8 8C F6 FF FF     call        10001AC0
  10002434: 83 C4 04           add         esp,4
  10002437: 8B F0              mov         esi,eax
  10002439: 68 E8 03 00 00     push        3E8h
  1000243E: FF D5              call        ebp
  10002440: 81 FE 08 00 00 C0  cmp         esi,0C0000008h
  10002446: 75 B5              jne         100023FD
  10002448: 85 F6              test        esi,esi
  1000244A: 75 30              jne         1000247C
  1000244C: 83 7C 24 2C 01     cmp         dword ptr [esp+2Ch],1
  10002451: 74 29              je          1000247C
  10002453: 8B 54 24 30        mov         edx,dword ptr [esp+30h]
  10002457: 52                 push        edx
  10002458: E8 F3 ED FF FF     call        10001250
  1000245D: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10002461: 8B 0B              mov         ecx,dword ptr [ebx]
  10002463: 50                 push        eax
  10002464: 51                 push        ecx
  10002465: E8 66 FE FF FF     call        100022D0
  1000246A: 83 C4 0C           add         esp,0Ch
  1000246D: 8B F0              mov         esi,eax
  1000246F: 5F                 pop         edi
  10002470: 5E                 pop         esi
  10002471: 5B                 pop         ebx
  10002472: 5D                 pop         ebp
  10002473: 83 C4 10           add         esp,10h
  10002476: C3                 ret
  10002477: BE 08 00 00 C0     mov         esi,0C0000008h
  1000247C: 8B 54 24 30        mov         edx,dword ptr [esp+30h]
  10002480: 52                 push        edx
  10002481: E8 BA EE FF FF     call        10001340
  10002486: 83 C4 04           add         esp,4
  10002489: 8B C6              mov         eax,esi
  1000248B: 5F                 pop         edi
  1000248C: 5E                 pop         esi
  1000248D: 5B                 pop         ebx
  1000248E: 5D                 pop         ebp
  1000248F: 83 C4 10           add         esp,10h
  10002492: C3                 ret
  10002493: 90                 nop
  10002494: 90                 nop
  10002495: 90                 nop
  10002496: 90                 nop
  10002497: 90                 nop
  10002498: 90                 nop
  10002499: 90                 nop
  1000249A: 90                 nop
  1000249B: 90                 nop
  1000249C: 90                 nop
  1000249D: 90                 nop
  1000249E: 90                 nop
  1000249F: 90                 nop
  100024A0: 81 EC C8 00 00 00  sub         esp,0C8h
  100024A6: 53                 push        ebx
  100024A7: 8B 1D 14 80 00 10  mov         ebx,dword ptr ds:[10008014h]    ; KERNEL32.dll!SetFilePointer
  100024AD: 55                 push        ebp
  100024AE: 56                 push        esi
  100024AF: 8B B4 24 D8 00 00  mov         esi,dword ptr [esp+000000D8h]
            00
  100024B6: 57                 push        edi
  100024B7: B9 24 00 00 00     mov         ecx,24h
  100024BC: 33 C0              xor         eax,eax
  100024BE: 8D 7C 24 48        lea         edi,[esp+48h]
  100024C2: C7 44 24 44 94 00  mov         dword ptr [esp+44h],94h
            00 00
  100024CA: F3 AB              rep stos    dword ptr es:[edi]
  100024CC: 8B BC 24 E0 00 00  mov         edi,dword ptr [esp+000000E0h]
            00
  100024D3: C7 44 24 10 01 00  mov         dword ptr [esp+10h],1
            00 00
  100024DB: 33 ED              xor         ebp,ebp
  100024DD: 8D 44 24 44        lea         eax,[esp+44h]
  100024E1: 50                 push        eax
  100024E2: FF 15 10 80 00 10  call        dword ptr ds:[10008010h]    ; KERNEL32.dll!GetVersionExA
  100024E8: 8B 44 24 54        mov         eax,dword ptr [esp+54h]
  100024EC: 6A 00              push        0
  100024EE: 83 F8 02           cmp         eax,2
  100024F1: 75 2B              jne         1000251E
  100024F3: 68 00 08 00 00     push        800h
  100024F8: 6A 00              push        0
  100024FA: 57                 push        edi
  100024FB: E8 D0 13 00 00     call        100038D0
  10002500: 8D 4C 24 18        lea         ecx,[esp+18h]
  10002504: 6A 00              push        0
  10002506: 51                 push        ecx
  10002507: 50                 push        eax
  10002508: 56                 push        esi
  10002509: 89 44 24 24        mov         dword ptr [esp+24h],eax
  1000250D: 89 54 24 28        mov         dword ptr [esp+28h],edx
  10002511: FF D3              call        ebx
  10002513: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10002516: 0F 84 8B 00 00 00  je          100025A7
  1000251C: EB 10              jmp         1000252E
  1000251E: 8B D7              mov         edx,edi
  10002520: 6A 00              push        0
  10002522: C1 E2 0B           shl         edx,0Bh
  10002525: 52                 push        edx
  10002526: 56                 push        esi
  10002527: FF D3              call        ebx
  10002529: 83 F8 FF           cmp         eax,0FFFFFFFFh
  1000252C: 74 7F              je          100025AD
  1000252E: 8B 8C 24 E4 00 00  mov         ecx,dword ptr [esp+000000E4h]
            00
  10002535: 8B 94 24 E8 00 00  mov         edx,dword ptr [esp+000000E8h]
            00
  1000253C: 8D 44 24 20        lea         eax,[esp+20h]
  10002540: 6A 00              push        0
  10002542: C1 E1 0B           shl         ecx,0Bh
  10002545: 50                 push        eax
  10002546: 51                 push        ecx
  10002547: 52                 push        edx
  10002548: 56                 push        esi
  10002549: FF 15 0C 80 00 10  call        dword ptr ds:[1000800Ch]    ; KERNEL32.dll!ReadFile
  1000254F: 85 C0              test        eax,eax
  10002551: 75 6A              jne         100025BD
  10002553: E8 E8 EA FF FF     call        10001040
  10002558: 3D 08 00 00 C0     cmp         eax,0C0000008h
  1000255D: 74 07              je          10002566
  1000255F: B8 01 00 00 C0     mov         eax,0C0000001h
  10002564: EB 07              jmp         1000256D
  10002566: 3D 01 00 00 C0     cmp         eax,0C0000001h
  1000256B: 75 52              jne         100025BF
  1000256D: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10002571: 85 C9              test        ecx,ecx
  10002573: 76 4A              jbe         100025BF
  10002575: 8B D1              mov         edx,ecx
  10002577: 8D 44 24 1C        lea         eax,[esp+1Ch]
  1000257B: 4A                 dec         edx
  1000257C: 50                 push        eax
  1000257D: 56                 push        esi
  1000257E: 89 54 24 18        mov         dword ptr [esp+18h],edx
  10002582: E8 F9 F4 FF FF     call        10001A80
  10002587: 83 C4 08           add         esp,8
  1000258A: 85 C0              test        eax,eax
  1000258C: 75 31              jne         100025BF
  1000258E: 8D 4C 24 24        lea         ecx,[esp+24h]
  10002592: 51                 push        ecx
  10002593: 56                 push        esi
  10002594: E8 47 F8 FF FF     call        10001DE0
  10002599: 8B E8              mov         ebp,eax
  1000259B: 83 C4 08           add         esp,8
  1000259E: 85 ED              test        ebp,ebp
  100025A0: 75 1B              jne         100025BD
  100025A2: E9 36 FF FF FF     jmp         100024DD
  100025A7: FF 15 80 80 00 10  call        dword ptr ds:[10008080h]    ; KERNEL32.dll!GetLastError
  100025AD: 5F                 pop         edi
  100025AE: 5E                 pop         esi
  100025AF: 5D                 pop         ebp
  100025B0: B8 F0 00 00 C0     mov         eax,0C00000F0h
  100025B5: 5B                 pop         ebx
  100025B6: 81 C4 C8 00 00 00  add         esp,0C8h
  100025BC: C3                 ret
  100025BD: 8B C5              mov         eax,ebp
  100025BF: 5F                 pop         edi
  100025C0: 5E                 pop         esi
  100025C1: 5D                 pop         ebp
  100025C2: 5B                 pop         ebx
  100025C3: 81 C4 C8 00 00 00  add         esp,0C8h
  100025C9: C3                 ret
  100025CA: 90                 nop
  100025CB: 90                 nop
  100025CC: 90                 nop
  100025CD: 90                 nop
  100025CE: 90                 nop
  100025CF: 90                 nop
  100025D0: 81 EC A8 00 00 00  sub         esp,0A8h
  100025D6: 53                 push        ebx
  100025D7: 55                 push        ebp
  100025D8: 8B AC 24 BC 00 00  mov         ebp,dword ptr [esp+000000BCh]
            00
  100025DF: 56                 push        esi
  100025E0: 57                 push        edi
  100025E1: B9 24 00 00 00     mov         ecx,24h
  100025E6: 33 C0              xor         eax,eax
  100025E8: 8D 7C 24 28        lea         edi,[esp+28h]
  100025EC: C7 44 24 24 94 00  mov         dword ptr [esp+24h],94h
            00 00
  100025F4: 89 44 24 10        mov         dword ptr [esp+10h],eax
  100025F8: F3 AB              rep stos    dword ptr es:[edi]
  100025FA: 8D 44 24 24        lea         eax,[esp+24h]
  100025FE: 50                 push        eax
  100025FF: C1 E5 0B           shl         ebp,0Bh
  10002602: FF 15 10 80 00 10  call        dword ptr ds:[10008010h]    ; KERNEL32.dll!GetVersionExA
  10002608: 8B 44 24 34        mov         eax,dword ptr [esp+34h]
  1000260C: 6A 00              push        0
  1000260E: 83 F8 02           cmp         eax,2
  10002611: 75 47              jne         1000265A
  10002613: 8B 8C 24 C4 00 00  mov         ecx,dword ptr [esp+000000C4h]
            00
  1000261A: 68 00 08 00 00     push        800h
  1000261F: 6A 00              push        0
  10002621: 51                 push        ecx
  10002622: E8 A9 12 00 00     call        100038D0
  10002627: 8B B4 24 BC 00 00  mov         esi,dword ptr [esp+000000BCh]
            00
  1000262E: 89 54 24 1C        mov         dword ptr [esp+1Ch],edx
  10002632: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10002636: 6A 00              push        0
  10002638: 52                 push        edx
  10002639: 50                 push        eax
  1000263A: 56                 push        esi
  1000263B: 89 44 24 28        mov         dword ptr [esp+28h],eax
  1000263F: FF 15 14 80 00 10  call        dword ptr ds:[10008014h]    ; KERNEL32.dll!SetFilePointer
  10002645: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10002648: 75 37              jne         10002681
  1000264A: FF 15 80 80 00 10  call        dword ptr ds:[10008080h]    ; KERNEL32.dll!GetLastError
  10002650: BF F0 00 00 C0     mov         edi,0C00000F0h
  10002655: E9 9E 00 00 00     jmp         100026F8
  1000265A: 8B 84 24 C4 00 00  mov         eax,dword ptr [esp+000000C4h]
            00
  10002661: 8B B4 24 C0 00 00  mov         esi,dword ptr [esp+000000C0h]
            00
  10002668: C1 E0 0B           shl         eax,0Bh
  1000266B: 6A 00              push        0
  1000266D: 50                 push        eax
  1000266E: 56                 push        esi
  1000266F: FF 15 14 80 00 10  call        dword ptr ds:[10008014h]    ; KERNEL32.dll!SetFilePointer
  10002675: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10002678: 75 07              jne         10002681
  1000267A: BF F0 00 00 C0     mov         edi,0C00000F0h
  1000267F: EB 77              jmp         100026F8
  10002681: 8B 9C 24 C8 00 00  mov         ebx,dword ptr [esp+000000C8h]
            00
  10002688: 8D 4C 24 20        lea         ecx,[esp+20h]
  1000268C: 6A 00              push        0
  1000268E: 51                 push        ecx
  1000268F: 55                 push        ebp
  10002690: 53                 push        ebx
  10002691: 56                 push        esi
  10002692: FF 15 18 80 00 10  call        dword ptr ds:[10008018h]    ; KERNEL32.dll!WriteFile
  10002698: 85 C0              test        eax,eax
  1000269A: 75 5A              jne         100026F6
  1000269C: E8 9F E9 FF FF     call        10001040
  100026A1: 8B F8              mov         edi,eax
  100026A3: 81 FF 08 00 00 C0  cmp         edi,0C0000008h
  100026A9: 74 4D              je          100026F8
  100026AB: 8B 94 24 CC 00 00  mov         edx,dword ptr [esp+000000CCh]
            00
  100026B2: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100026B6: 3B C2              cmp         eax,edx
  100026B8: 73 3E              jae         100026F8
  100026BA: 6A 00              push        0
  100026BC: 8D 44 24 18        lea         eax,[esp+18h]
  100026C0: 6A 00              push        0
  100026C2: 50                 push        eax
  100026C3: 56                 push        esi
  100026C4: E8 67 F9 FF FF     call        10002030
  100026C9: 8A 44 24 24        mov         al,byte ptr [esp+24h]
  100026CD: 83 C4 10           add         esp,10h
  100026D0: 3C 02              cmp         al,2
  100026D2: 75 24              jne         100026F8
  100026D4: 66 8B 44 24 15     mov         ax,word ptr [esp+15h]
  100026D9: 3C 04              cmp         al,4
  100026DB: 75 1B              jne         100026F8
  100026DD: 80 FC 08           cmp         ah,8
  100026E0: 75 16              jne         100026F8
  100026E2: 8B 8C 24 D0 00 00  mov         ecx,dword ptr [esp+000000D0h]
            00
  100026E9: 51                 push        ecx
  100026EA: FF 15 08 80 00 10  call        dword ptr ds:[10008008h]    ; KERNEL32.dll!Sleep
  100026F0: FF 44 24 10        inc         dword ptr [esp+10h]
  100026F4: EB 92              jmp         10002688
  100026F6: 33 FF              xor         edi,edi
  100026F8: 8B 84 24 D4 00 00  mov         eax,dword ptr [esp+000000D4h]
            00
  100026FF: 8B 94 24 C0 00 00  mov         edx,dword ptr [esp+000000C0h]
            00
  10002706: 8B B4 24 C4 00 00  mov         esi,dword ptr [esp+000000C4h]
            00
  1000270D: 25 FF FF 00 00     and         eax,0FFFFh
  10002712: 03 F2              add         esi,edx
  10002714: BA 01 00 00 00     mov         edx,1
  10002719: 8B 0C 85 24 C4 00  mov         ecx,dword ptr [eax*4+1000C424h]
            10
  10002720: 3B F1              cmp         esi,ecx
  10002722: 72 17              jb          1000273B
  10002724: 85 C9              test        ecx,ecx
  10002726: 74 13              je          1000273B
  10002728: C7 04 85 24 C4 00  mov         dword ptr [eax*4+1000C424h],0
            10 00 00 00 00
  10002733: 66 89 14 45 4C C4  mov         word ptr [eax*2+1000C44Ch],dx
            00 10
  1000273B: 85 FF              test        edi,edi
  1000273D: 74 08              je          10002747
  1000273F: 66 89 14 45 4C C4  mov         word ptr [eax*2+1000C44Ch],dx
            00 10
  10002747: 8B C7              mov         eax,edi
  10002749: 5F                 pop         edi
  1000274A: 5E                 pop         esi
  1000274B: 5D                 pop         ebp
  1000274C: 5B                 pop         ebx
  1000274D: 81 C4 A8 00 00 00  add         esp,0A8h
  10002753: C3                 ret
  10002754: 90                 nop
  10002755: 90                 nop
  10002756: 90                 nop
  10002757: 90                 nop
  10002758: 90                 nop
  10002759: 90                 nop
  1000275A: 90                 nop
  1000275B: 90                 nop
  1000275C: 90                 nop
  1000275D: 90                 nop
  1000275E: 90                 nop
  1000275F: 90                 nop
  10002760: 81 EC 24 08 00 00  sub         esp,824h
  10002766: 56                 push        esi
  10002767: 57                 push        edi
  10002768: B9 06 00 00 00     mov         ecx,6
  1000276D: 33 C0              xor         eax,eax
  1000276F: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  10002773: 50                 push        eax
  10002774: F3 AB              rep stos    dword ptr es:[edi]
  10002776: 88 44 24 20        mov         byte ptr [esp+20h],al
  1000277A: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000277E: 50                 push        eax
  1000277F: 8B 84 24 38 08 00  mov         eax,dword ptr [esp+00000838h]
            00
  10002786: 8D 4C 24 2C        lea         ecx,[esp+2Ch]
  1000278A: 6A 08              push        8
  1000278C: 51                 push        ecx
  1000278D: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10002791: 6A 18              push        18h
  10002793: 52                 push        edx
  10002794: 68 40 51 33 00     push        335140h
  10002799: 50                 push        eax
  1000279A: 33 F6              xor         esi,esi
  1000279C: C7 44 24 34 01 00  mov         dword ptr [esp+34h],1
            00 00
  100027A4: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  100027AA: 85 C0              test        eax,eax
  100027AC: 75 0E              jne         100027BC
  100027AE: E8 8D E8 FF FF     call        10001040
  100027B3: 5F                 pop         edi
  100027B4: 5E                 pop         esi
  100027B5: 81 C4 24 08 00 00  add         esp,824h
  100027BB: C3                 ret
  100027BC: 8B 84 24 34 08 00  mov         eax,dword ptr [esp+00000834h]
            00
  100027C3: 8A 4C 24 28        mov         cl,byte ptr [esp+28h]
  100027C7: 8A 54 24 29        mov         dl,byte ptr [esp+29h]
  100027CB: 5F                 pop         edi
  100027CC: 88 08              mov         byte ptr [eax],cl
  100027CE: 88 50 01           mov         byte ptr [eax+1],dl
  100027D1: 8B C6              mov         eax,esi
  100027D3: 5E                 pop         esi
  100027D4: 81 C4 24 08 00 00  add         esp,824h
  100027DA: C3                 ret
  100027DB: 90                 nop
  100027DC: 90                 nop
  100027DD: 90                 nop
  100027DE: 90                 nop
  100027DF: 90                 nop
  100027E0: 81 EC 24 08 00 00  sub         esp,824h
  100027E6: 56                 push        esi
  100027E7: 57                 push        edi
  100027E8: 33 C0              xor         eax,eax
  100027EA: B9 06 00 00 00     mov         ecx,6
  100027EF: 8D 7C 24 08        lea         edi,[esp+8]
  100027F3: 50                 push        eax
  100027F4: F3 AB              rep stos    dword ptr es:[edi]
  100027F6: 68 00 08 00 00     push        800h
  100027FB: 88 44 24 20        mov         byte ptr [esp+20h],al
  100027FF: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10002803: 50                 push        eax
  10002804: 8B 84 24 40 08 00  mov         eax,dword ptr [esp+00000840h]
            00
  1000280B: 33 F6              xor         esi,esi
  1000280D: 50                 push        eax
  1000280E: C7 44 24 20 05 00  mov         dword ptr [esp+20h],5
            00 00
  10002816: E8 B5 10 00 00     call        100038D0
  1000281B: 8D 4C 24 20        lea         ecx,[esp+20h]
  1000281F: 89 54 24 0C        mov         dword ptr [esp+0Ch],edx
  10002823: 56                 push        esi
  10002824: 51                 push        ecx
  10002825: 8B 8C 24 38 08 00  mov         ecx,dword ptr [esp+00000838h]
            00
  1000282C: 8D 54 24 2C        lea         edx,[esp+2Ch]
  10002830: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10002834: 6A 08              push        8
  10002836: 52                 push        edx
  10002837: 8D 44 24 18        lea         eax,[esp+18h]
  1000283B: 6A 18              push        18h
  1000283D: 50                 push        eax
  1000283E: 68 40 51 33 00     push        335140h
  10002843: 51                 push        ecx
  10002844: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  1000284A: 85 C0              test        eax,eax
  1000284C: 75 0E              jne         1000285C
  1000284E: E8 ED E7 FF FF     call        10001040
  10002853: 5F                 pop         edi
  10002854: 5E                 pop         esi
  10002855: 81 C4 24 08 00 00  add         esp,824h
  1000285B: C3                 ret
  1000285C: 8B 94 24 38 08 00  mov         edx,dword ptr [esp+00000838h]
            00
  10002863: 8A 44 24 28        mov         al,byte ptr [esp+28h]
  10002867: 5F                 pop         edi
  10002868: 88 02              mov         byte ptr [edx],al
  1000286A: 8B C6              mov         eax,esi
  1000286C: 5E                 pop         esi
  1000286D: 81 C4 24 08 00 00  add         esp,824h
  10002873: C3                 ret
  10002874: 90                 nop
  10002875: 90                 nop
  10002876: 90                 nop
  10002877: 90                 nop
  10002878: 90                 nop
  10002879: 90                 nop
  1000287A: 90                 nop
  1000287B: 90                 nop
  1000287C: 90                 nop
  1000287D: 90                 nop
  1000287E: 90                 nop
  1000287F: 90                 nop
  10002880: 83 EC 48           sub         esp,48h
  10002883: 8D 44 24 00        lea         eax,[esp]
  10002887: 56                 push        esi
  10002888: 8B 74 24 50        mov         esi,dword ptr [esp+50h]
  1000288C: 50                 push        eax
  1000288D: 56                 push        esi
  1000288E: E8 4D F3 FF FF     call        10001BE0
  10002893: 83 C4 08           add         esp,8
  10002896: 85 C0              test        eax,eax
  10002898: 75 6A              jne         10002904
  1000289A: 8B 44 24 0F        mov         eax,dword ptr [esp+0Fh]
  1000289E: 8B 4C 24 0A        mov         ecx,dword ptr [esp+0Ah]
  100028A2: 25 FF 00 00 00     and         eax,0FFh
  100028A7: 81 E1 FF 00 00 00  and         ecx,0FFh
  100028AD: C1 E0 08           shl         eax,8
  100028B0: 03 C1              add         eax,ecx
  100028B2: 6A 01              push        1
  100028B4: 8D 54 24 2C        lea         edx,[esp+2Ch]
  100028B8: 50                 push        eax
  100028B9: 52                 push        edx
  100028BA: 56                 push        esi
  100028BB: E8 80 F3 FF FF     call        10001C40
  100028C0: 83 C4 10           add         esp,10h
  100028C3: 85 C0              test        eax,eax
  100028C5: 75 3D              jne         10002904
  100028C7: 8B 4C 24 44        mov         ecx,dword ptr [esp+44h]
  100028CB: 8B 54 24 45        mov         edx,dword ptr [esp+45h]
  100028CF: 81 E1 FF 00 00 00  and         ecx,0FFh
  100028D5: 81 E2 FF 00 00 00  and         edx,0FFh
  100028DB: C1 E1 08           shl         ecx,8
  100028DE: 03 CA              add         ecx,edx
  100028E0: 8B 54 24 46        mov         edx,dword ptr [esp+46h]
  100028E4: C1 E1 08           shl         ecx,8
  100028E7: 81 E2 FF 00 00 00  and         edx,0FFh
  100028ED: 03 CA              add         ecx,edx
  100028EF: 8B 54 24 47        mov         edx,dword ptr [esp+47h]
  100028F3: C1 E1 08           shl         ecx,8
  100028F6: 81 E2 FF 00 00 00  and         edx,0FFh
  100028FC: 03 CA              add         ecx,edx
  100028FE: 8B 54 24 54        mov         edx,dword ptr [esp+54h]
  10002902: 89 0A              mov         dword ptr [edx],ecx
  10002904: 5E                 pop         esi
  10002905: 83 C4 48           add         esp,48h
  10002908: C3                 ret
  10002909: 90                 nop
  1000290A: 90                 nop
  1000290B: 90                 nop
  1000290C: 90                 nop
  1000290D: 90                 nop
  1000290E: 90                 nop
  1000290F: 90                 nop
  10002910: 83 EC 48           sub         esp,48h
  10002913: 8D 44 24 00        lea         eax,[esp]
  10002917: 56                 push        esi
  10002918: 8B 74 24 50        mov         esi,dword ptr [esp+50h]
  1000291C: 50                 push        eax
  1000291D: 56                 push        esi
  1000291E: E8 BD F2 FF FF     call        10001BE0
  10002923: 83 C4 08           add         esp,8
  10002926: 85 C0              test        eax,eax
  10002928: 75 6A              jne         10002994
  1000292A: 8B 44 24 0F        mov         eax,dword ptr [esp+0Fh]
  1000292E: 8B 4C 24 0A        mov         ecx,dword ptr [esp+0Ah]
  10002932: 25 FF 00 00 00     and         eax,0FFh
  10002937: 81 E1 FF 00 00 00  and         ecx,0FFh
  1000293D: C1 E0 08           shl         eax,8
  10002940: 03 C1              add         eax,ecx
  10002942: 6A 01              push        1
  10002944: 8D 54 24 2C        lea         edx,[esp+2Ch]
  10002948: 50                 push        eax
  10002949: 52                 push        edx
  1000294A: 56                 push        esi
  1000294B: E8 F0 F2 FF FF     call        10001C40
  10002950: 83 C4 10           add         esp,10h
  10002953: 85 C0              test        eax,eax
  10002955: 75 3D              jne         10002994
  10002957: 8B 4C 24 34        mov         ecx,dword ptr [esp+34h]
  1000295B: 8B 54 24 35        mov         edx,dword ptr [esp+35h]
  1000295F: 81 E1 FF 00 00 00  and         ecx,0FFh
  10002965: 81 E2 FF 00 00 00  and         edx,0FFh
  1000296B: C1 E1 08           shl         ecx,8
  1000296E: 03 CA              add         ecx,edx
  10002970: 8B 54 24 36        mov         edx,dword ptr [esp+36h]
  10002974: C1 E1 08           shl         ecx,8
  10002977: 81 E2 FF 00 00 00  and         edx,0FFh
  1000297D: 03 CA              add         ecx,edx
  1000297F: 8B 54 24 37        mov         edx,dword ptr [esp+37h]
  10002983: C1 E1 08           shl         ecx,8
  10002986: 81 E2 FF 00 00 00  and         edx,0FFh
  1000298C: 03 CA              add         ecx,edx
  1000298E: 8B 54 24 54        mov         edx,dword ptr [esp+54h]
  10002992: 89 0A              mov         dword ptr [edx],ecx
  10002994: 5E                 pop         esi
  10002995: 83 C4 48           add         esp,48h
  10002998: C3                 ret
  10002999: 90                 nop
  1000299A: 90                 nop
  1000299B: 90                 nop
  1000299C: 90                 nop
  1000299D: 90                 nop
  1000299E: 90                 nop
  1000299F: 90                 nop
  100029A0: 83 EC 08           sub         esp,8
  100029A3: 56                 push        esi
  100029A4: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  100029A8: 8D 44 24 08        lea         eax,[esp+8]
  100029AC: 57                 push        edi
  100029AD: 50                 push        eax
  100029AE: 56                 push        esi
  100029AF: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  100029B7: E8 C4 F0 FF FF     call        10001A80
  100029BC: 8B F8              mov         edi,eax
  100029BE: 83 C4 08           add         esp,8
  100029C1: 85 FF              test        edi,edi
  100029C3: 74 45              je          10002A0A
  100029C5: 6A 00              push        0
  100029C7: 8D 4C 24 18        lea         ecx,[esp+18h]
  100029CB: 6A 00              push        0
  100029CD: 51                 push        ecx
  100029CE: 56                 push        esi
  100029CF: E8 5C F6 FF FF     call        10002030
  100029D4: 83 C4 10           add         esp,10h
  100029D7: 85 C0              test        eax,eax
  100029D9: 75 5D              jne         10002A38
  100029DB: 80 7C 24 14 02     cmp         byte ptr [esp+14h],2
  100029E0: 75 54              jne         10002A36
  100029E2: 66 8B 44 24 15     mov         ax,word ptr [esp+15h]
  100029E7: 3C 3A              cmp         al,3Ah
  100029E9: 75 0B              jne         100029F6
  100029EB: 5F                 pop         edi
  100029EC: B8 13 00 00 C0     mov         eax,0C0000013h
  100029F1: 5E                 pop         esi
  100029F2: 83 C4 08           add         esp,8
  100029F5: C3                 ret
  100029F6: 3C 04              cmp         al,4
  100029F8: 75 3C              jne         10002A36
  100029FA: 80 FC 01           cmp         ah,1
  100029FD: 74 37              je          10002A36
  100029FF: 5F                 pop         edi
  10002A00: B8 A3 00 00 C0     mov         eax,0C00000A3h
  10002A05: 5E                 pop         esi
  10002A06: 83 C4 08           add         esp,8
  10002A09: C3                 ret
  10002A0A: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10002A0E: 33 FF              xor         edi,edi
  10002A10: 8D 54 24 08        lea         edx,[esp+8]
  10002A14: 57                 push        edi
  10002A15: 52                 push        edx
  10002A16: 6A 04              push        4
  10002A18: 50                 push        eax
  10002A19: 57                 push        edi
  10002A1A: 57                 push        edi
  10002A1B: 68 4C E2 56 D0     push        0D056E24Ch
  10002A20: 56                 push        esi
  10002A21: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10002A27: 85 C0              test        eax,eax
  10002A29: 75 0B              jne         10002A36
  10002A2B: E8 10 E6 FF FF     call        10001040
  10002A30: 5F                 pop         edi
  10002A31: 5E                 pop         esi
  10002A32: 83 C4 08           add         esp,8
  10002A35: C3                 ret
  10002A36: 8B C7              mov         eax,edi
  10002A38: 5F                 pop         edi
  10002A39: 5E                 pop         esi
  10002A3A: 83 C4 08           add         esp,8
  10002A3D: C3                 ret
  10002A3E: 90                 nop
  10002A3F: 90                 nop
  10002A40: B8 20 81 00 00     mov         eax,8120h
  10002A45: E8 E6 10 00 00     call        10003B30
  10002A4A: 53                 push        ebx
  10002A4B: 55                 push        ebp
  10002A4C: 8B AC 24 2C 81 00  mov         ebp,dword ptr [esp+0000812Ch]
            00
  10002A53: 8D 44 24 24        lea         eax,[esp+24h]
  10002A57: 56                 push        esi
  10002A58: 50                 push        eax
  10002A59: 55                 push        ebp
  10002A5A: E8 21 F0 FF FF     call        10001A80
  10002A5F: 8B F0              mov         esi,eax
  10002A61: 33 DB              xor         ebx,ebx
  10002A63: 83 C4 08           add         esp,8
  10002A66: 3B F3              cmp         esi,ebx
  10002A68: 74 5D              je          10002AC7
  10002A6A: 53                 push        ebx
  10002A6B: 8D 4C 24 10        lea         ecx,[esp+10h]
  10002A6F: 53                 push        ebx
  10002A70: 51                 push        ecx
  10002A71: 55                 push        ebp
  10002A72: E8 B9 F5 FF FF     call        10002030
  10002A77: 83 C4 10           add         esp,10h
  10002A7A: 3B C3              cmp         eax,ebx
  10002A7C: 75 3B              jne         10002AB9
  10002A7E: 80 7C 24 0C 02     cmp         byte ptr [esp+0Ch],2
  10002A83: 75 36              jne         10002ABB
  10002A85: 66 8B 44 24 0D     mov         ax,word ptr [esp+0Dh]
  10002A8A: 3C 3A              cmp         al,3Ah
  10002A8C: 75 11              jne         10002A9F
  10002A8E: BE 13 00 00 C0     mov         esi,0C0000013h
  10002A93: 8B C6              mov         eax,esi
  10002A95: 5E                 pop         esi
  10002A96: 5D                 pop         ebp
  10002A97: 5B                 pop         ebx
  10002A98: 81 C4 20 81 00 00  add         esp,8120h
  10002A9E: C3                 ret
  10002A9F: 3C 04              cmp         al,4
  10002AA1: 75 18              jne         10002ABB
  10002AA3: 80 FC 01           cmp         ah,1
  10002AA6: 74 13              je          10002ABB
  10002AA8: BE A3 00 00 C0     mov         esi,0C00000A3h
  10002AAD: 8B C6              mov         eax,esi
  10002AAF: 5E                 pop         esi
  10002AB0: 5D                 pop         ebp
  10002AB1: 5B                 pop         ebx
  10002AB2: 81 C4 20 81 00 00  add         esp,8120h
  10002AB8: C3                 ret
  10002AB9: 8B F0              mov         esi,eax
  10002ABB: 8B C6              mov         eax,esi
  10002ABD: 5E                 pop         esi
  10002ABE: 5D                 pop         ebp
  10002ABF: 5B                 pop         ebx
  10002AC0: 81 C4 20 81 00 00  add         esp,8120h
  10002AC6: C3                 ret
  10002AC7: 8B 94 24 34 81 00  mov         edx,dword ptr [esp+00008134h]
            00
  10002ACE: 57                 push        edi
  10002ACF: B9 08 00 00 00     mov         ecx,8
  10002AD4: 33 C0              xor         eax,eax
  10002AD6: 8B FA              mov         edi,edx
  10002AD8: 50                 push        eax
  10002AD9: F3 AB              rep stos    dword ptr es:[edi]
  10002ADB: 8D 44 24 2C        lea         eax,[esp+2Ch]
  10002ADF: 89 5C 24 2C        mov         dword ptr [esp+2Ch],ebx
  10002AE3: 50                 push        eax
  10002AE4: 6A 20              push        20h
  10002AE6: 52                 push        edx
  10002AE7: 6A 00              push        0
  10002AE9: 6A 00              push        0
  10002AEB: 68 48 E2 56 D0     push        0D056E248h
  10002AF0: 55                 push        ebp
  10002AF1: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10002AF7: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  10002AFB: 85 C0              test        eax,eax
  10002AFD: 0F 85 31 01 00 00  jne         10002C34
  10002B03: B9 00 20 00 00     mov         ecx,2000h
  10002B08: 33 C0              xor         eax,eax
  10002B0A: 8D BC 24 30 01 00  lea         edi,[esp+00000130h]
            00
  10002B11: 8D 94 24 30 01 00  lea         edx,[esp+00000130h]
            00
  10002B18: F3 AB              rep stos    dword ptr es:[edi]
  10002B1A: 33 C9              xor         ecx,ecx
  10002B1C: 52                 push        edx
  10002B1D: 89 4C 24 18        mov         dword ptr [esp+18h],ecx
  10002B21: 8D 7C 24 34        lea         edi,[esp+34h]
  10002B25: 89 4C 24 1C        mov         dword ptr [esp+1Ch],ecx
  10002B29: 6A 01              push        1
  10002B2B: 89 4C 24 24        mov         dword ptr [esp+24h],ecx
  10002B2F: 6A 21              push        21h
  10002B31: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  10002B35: 55                 push        ebp
  10002B36: 88 4C 24 34        mov         byte ptr [esp+34h],cl
  10002B3A: B9 40 00 00 00     mov         ecx,40h
  10002B3F: F3 AB              rep stos    dword ptr es:[edi]
  10002B41: 33 F6              xor         esi,esi
  10002B43: E8 58 F9 FF FF     call        100024A0
  10002B48: 8B D8              mov         ebx,eax
  10002B4A: 83 C4 10           add         esp,10h
  10002B4D: 85 DB              test        ebx,ebx
  10002B4F: 0F 85 DF 00 00 00  jne         10002C34
  10002B55: 80 BC 34 30 01 00  cmp         byte ptr [esp+esi+00000130h],8
            00 08
  10002B5D: 74 09              je          10002B68
  10002B5F: 46                 inc         esi
  10002B60: 81 FE FF 07 00 00  cmp         esi,7FFh
  10002B66: 72 ED              jb          10002B55
  10002B68: 81 FE 00 08 00 00  cmp         esi,800h
  10002B6E: 0F 84 C0 00 00 00  je          10002C34
  10002B74: 8D 56 01           lea         edx,[esi+1]
  10002B77: 33 C9              xor         ecx,ecx
  10002B79: 8B C2              mov         eax,edx
  10002B7B: 3D FF 07 00 00     cmp         eax,7FFh
  10002B80: 73 6C              jae         10002BEE
  10002B82: 80 BC 04 30 01 00  cmp         byte ptr [esp+eax+00000130h],0
            00 00
  10002B8A: 74 09              je          10002B95
  10002B8C: 40                 inc         eax
  10002B8D: 41                 inc         ecx
  10002B8E: 3D FF 07 00 00     cmp         eax,7FFh
  10002B93: 72 ED              jb          10002B82
  10002B95: 83 F9 10           cmp         ecx,10h
  10002B98: 76 2E              jbe         10002BC8
  10002B9A: 8D 84 14 30 01 00  lea         eax,[esp+edx+00000130h]
            00
  10002BA1: 8B 8C 14 30 01 00  mov         ecx,dword ptr [esp+edx+00000130h]
            00
  10002BA8: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  10002BAC: 8B 0D 78 90 00 10  mov         ecx,dword ptr ds:[10009078h]    ; "#N1R"
  10002BB2: 66 8B 50 04        mov         dx,word ptr [eax+4]
  10002BB6: 89 4C 24 1B        mov         dword ptr [esp+1Bh],ecx
  10002BBA: 66 89 54 24 18     mov         word ptr [esp+18h],dx
  10002BBF: 8A 40 06           mov         al,byte ptr [eax+6]
  10002BC2: 88 44 24 1A        mov         byte ptr [esp+1Ah],al
  10002BC6: EB 3F              jmp         10002C07
  10002BC8: 75 24              jne         10002BEE
  10002BCA: 8D 94 14 30 01 00  lea         edx,[esp+edx+00000130h]
            00
  10002BD1: 8B 02              mov         eax,dword ptr [edx]
  10002BD3: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10002BD7: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  10002BDA: 89 4C 24 18        mov         dword ptr [esp+18h],ecx
  10002BDE: 8B 42 08           mov         eax,dword ptr [edx+8]
  10002BE1: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10002BE5: 8B 4A 0C           mov         ecx,dword ptr [edx+0Ch]
  10002BE8: 89 4C 24 20        mov         dword ptr [esp+20h],ecx
  10002BEC: EB 19              jmp         10002C07
  10002BEE: 8D B4 14 30 01 00  lea         esi,[esp+edx+00000130h]
            00
  10002BF5: 8B D1              mov         edx,ecx
  10002BF7: 8D 7C 24 14        lea         edi,[esp+14h]
  10002BFB: C1 E9 02           shr         ecx,2
  10002BFE: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002C00: 8B CA              mov         ecx,edx
  10002C02: 83 E1 03           and         ecx,3
  10002C05: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10002C07: 8D 44 24 30        lea         eax,[esp+30h]
  10002C0B: 68 00 01 00 00     push        100h
  10002C10: 50                 push        eax
  10002C11: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10002C15: 6A FF              push        0FFFFFFFFh
  10002C17: 51                 push        ecx
  10002C18: 6A 00              push        0
  10002C1A: 6A 00              push        0
  10002C1C: FF 15 1C 80 00 10  call        dword ptr ds:[1000801Ch]    ; KERNEL32.dll!MultiByteToWideChar
  10002C22: 8B BC 24 38 81 00  mov         edi,dword ptr [esp+00008138h]
            00
  10002C29: B9 08 00 00 00     mov         ecx,8
  10002C2E: 8D 74 24 30        lea         esi,[esp+30h]
  10002C32: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002C34: 5F                 pop         edi
  10002C35: 5E                 pop         esi
  10002C36: 8B C3              mov         eax,ebx
  10002C38: 5D                 pop         ebp
  10002C39: 5B                 pop         ebx
  10002C3A: 81 C4 20 81 00 00  add         esp,8120h
  10002C40: C3                 ret
  10002C41: 90                 nop
  10002C42: 90                 nop
  10002C43: 90                 nop
  10002C44: 90                 nop
  10002C45: 90                 nop
  10002C46: 90                 nop
  10002C47: 90                 nop
  10002C48: 90                 nop
  10002C49: 90                 nop
  10002C4A: 90                 nop
  10002C4B: 90                 nop
  10002C4C: 90                 nop
  10002C4D: 90                 nop
  10002C4E: 90                 nop
  10002C4F: 90                 nop
  10002C50: 83 EC 60           sub         esp,60h
  10002C53: B9 0A 00 00 00     mov         ecx,0Ah
  10002C58: 33 C0              xor         eax,eax
  10002C5A: 53                 push        ebx
  10002C5B: 8B 5C 24 68        mov         ebx,dword ptr [esp+68h]
  10002C5F: 56                 push        esi
  10002C60: 8B 74 24 70        mov         esi,dword ptr [esp+70h]
  10002C64: 57                 push        edi
  10002C65: 8B FE              mov         edi,esi
  10002C67: F3 AB              rep stos    dword ptr es:[edi]
  10002C69: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10002C6D: 50                 push        eax
  10002C6E: 53                 push        ebx
  10002C6F: E8 2C F1 FF FF     call        10001DA0
  10002C74: 8B F8              mov         edi,eax
  10002C76: 83 C4 08           add         esp,8
  10002C79: 85 FF              test        edi,edi
  10002C7B: 0F 85 8F 00 00 00  jne         10002D10
  10002C81: 8D 4C 24 14        lea         ecx,[esp+14h]
  10002C85: 6A 08              push        8
  10002C87: 8D 56 04           lea         edx,[esi+4]
  10002C8A: 51                 push        ecx
  10002C8B: 52                 push        edx
  10002C8C: E8 3F 0B 00 00     call        100037D0
  10002C91: 8D 44 24 28        lea         eax,[esp+28h]
  10002C95: 6A 10              push        10h
  10002C97: 8D 4E 0C           lea         ecx,[esi+0Ch]
  10002C9A: 50                 push        eax
  10002C9B: 51                 push        ecx
  10002C9C: E8 2F 0B 00 00     call        100037D0
  10002CA1: 8D 54 24 44        lea         edx,[esp+44h]
  10002CA5: 6A 04              push        4
  10002CA7: 8D 46 1C           lea         eax,[esi+1Ch]
  10002CAA: 52                 push        edx
  10002CAB: 50                 push        eax
  10002CAC: E8 1F 0B 00 00     call        100037D0
  10002CB1: 8D 4C 24 54        lea         ecx,[esp+54h]
  10002CB5: 6A 08              push        8
  10002CB7: 8D 56 20           lea         edx,[esi+20h]
  10002CBA: 51                 push        ecx
  10002CBB: 52                 push        edx
  10002CBC: E8 0F 0B 00 00     call        100037D0
  10002CC1: 8D 44 24 44        lea         eax,[esp+44h]
  10002CC5: 6A 04              push        4
  10002CC7: 50                 push        eax
  10002CC8: 68 88 90 00 10     push        10009088h    ; "PION"
  10002CCD: E8 8E 0E 00 00     call        10003B60
  10002CD2: 83 C4 3C           add         esp,3Ch
  10002CD5: 85 C0              test        eax,eax
  10002CD7: 75 0B              jne         10002CE4
  10002CD9: 66 C7 06 09 04     mov         word ptr [esi],409h
  10002CDE: 66 C7 46 02 6A 00  mov         word ptr [esi+2],6Ah
  10002CE4: 8D 4C 24 14        lea         ecx,[esp+14h]
  10002CE8: 6A 04              push        4
  10002CEA: 51                 push        ecx
  10002CEB: 68 80 90 00 10     push        10009080h    ; "SONY"
  10002CF0: E8 6B 0E 00 00     call        10003B60
  10002CF5: 83 C4 0C           add         esp,0Ch
  10002CF8: 85 C0              test        eax,eax
  10002CFA: 75 0B              jne         10002D07
  10002CFC: 66 C7 06 4C 05     mov         word ptr [esi],54Ch
  10002D01: 66 C7 46 02 C1 00  mov         word ptr [esi+2],0C1h
  10002D07: 8B C7              mov         eax,edi
  10002D09: 5F                 pop         edi
  10002D0A: 5E                 pop         esi
  10002D0B: 5B                 pop         ebx
  10002D0C: 83 C4 60           add         esp,60h
  10002D0F: C3                 ret
  10002D10: 56                 push        esi
  10002D11: 53                 push        ebx
  10002D12: E8 C9 EC FF FF     call        100019E0
  10002D17: 83 C4 08           add         esp,8
  10002D1A: 5F                 pop         edi
  10002D1B: 5E                 pop         esi
  10002D1C: 5B                 pop         ebx
  10002D1D: 83 C4 60           add         esp,60h
  10002D20: C3                 ret
  10002D21: 90                 nop
  10002D22: 90                 nop
  10002D23: 90                 nop
  10002D24: 90                 nop
  10002D25: 90                 nop
  10002D26: 90                 nop
  10002D27: 90                 nop
  10002D28: 90                 nop
  10002D29: 90                 nop
  10002D2A: 90                 nop
  10002D2B: 90                 nop
  10002D2C: 90                 nop
  10002D2D: 90                 nop
  10002D2E: 90                 nop
  10002D2F: 90                 nop

; === EXPORT: dvrOpen ===
  10002D30: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002D34: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002D38: 50                 push        eax
  10002D39: 6A 00              push        0
  10002D3B: 51                 push        ecx
  10002D3C: E8 0F 00 00 00     call        10002D50
  10002D41: C2 08 00           ret         8
  10002D44: 90                 nop
  10002D45: 90                 nop
  10002D46: 90                 nop
  10002D47: 90                 nop
  10002D48: 90                 nop
  10002D49: 90                 nop
  10002D4A: 90                 nop
  10002D4B: 90                 nop
  10002D4C: 90                 nop
  10002D4D: 90                 nop
  10002D4E: 90                 nop
  10002D4F: 90                 nop

; === EXPORT: dvrOpenEx ===
  10002D50: 83 EC 1C           sub         esp,1Ch
  10002D53: 83 C9 FF           or          ecx,0FFFFFFFFh
  10002D56: 33 C0              xor         eax,eax
  10002D58: 8D 54 24 00        lea         edx,[esp]
  10002D5C: 53                 push        ebx
  10002D5D: 55                 push        ebp
  10002D5E: 56                 push        esi
  10002D5F: 57                 push        edi
  10002D60: BF 90 90 00 10     mov         edi,10009090h    ; "\\.\"
  10002D65: 33 DB              xor         ebx,ebx
  10002D67: F2 AE              repne scas  byte ptr es:[edi]
  10002D69: F7 D1              not         ecx
  10002D6B: 2B F9              sub         edi,ecx
  10002D6D: 8D 6C 24 10        lea         ebp,[esp+10h]
  10002D71: 8B C1              mov         eax,ecx
  10002D73: 8B F7              mov         esi,edi
  10002D75: 8B FA              mov         edi,edx
  10002D77: 8B 54 24 30        mov         edx,dword ptr [esp+30h]
  10002D7B: C1 E9 02           shr         ecx,2
  10002D7E: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002D80: 8B C8              mov         ecx,eax
  10002D82: 33 C0              xor         eax,eax
  10002D84: 83 E1 03           and         ecx,3
  10002D87: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10002D89: 8B FA              mov         edi,edx
  10002D8B: 83 C9 FF           or          ecx,0FFFFFFFFh
  10002D8E: F2 AE              repne scas  byte ptr es:[edi]
  10002D90: F7 D1              not         ecx
  10002D92: 2B F9              sub         edi,ecx
  10002D94: 8B F7              mov         esi,edi
  10002D96: 8B FD              mov         edi,ebp
  10002D98: 8B E9              mov         ebp,ecx
  10002D9A: 83 C9 FF           or          ecx,0FFFFFFFFh
  10002D9D: F2 AE              repne scas  byte ptr es:[edi]
  10002D9F: 8B CD              mov         ecx,ebp
  10002DA1: 4F                 dec         edi
  10002DA2: C1 E9 02           shr         ecx,2
  10002DA5: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002DA7: 8B CD              mov         ecx,ebp
  10002DA9: 83 E1 03           and         ecx,3
  10002DAC: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10002DAE: 8B FA              mov         edi,edx
  10002DB0: 83 C9 FF           or          ecx,0FFFFFFFFh
  10002DB3: F2 AE              repne scas  byte ptr es:[edi]
  10002DB5: F7 D1              not         ecx
  10002DB7: 49                 dec         ecx
  10002DB8: 83 F9 1A           cmp         ecx,1Ah
  10002DBB: 72 0F              jb          10002DCC
  10002DBD: 5F                 pop         edi
  10002DBE: 5E                 pop         esi
  10002DBF: 5D                 pop         ebp
  10002DC0: B8 9D 00 00 C0     mov         eax,0C000009Dh
  10002DC5: 5B                 pop         ebx
  10002DC6: 83 C4 1C           add         esp,1Ch
  10002DC9: C2 0C 00           ret         0Ch
  10002DCC: 33 C0              xor         eax,eax
  10002DCE: 8B C8              mov         ecx,eax
  10002DD0: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  10002DD6: 8B 14 8D FC C3 00  mov         edx,dword ptr [ecx*4+1000C3FCh]
            10
  10002DDD: 85 D2              test        edx,edx
  10002DDF: 74 09              je          10002DEA
  10002DE1: 40                 inc         eax
  10002DE2: 66 3D 0A 00        cmp         ax,0Ah
  10002DE6: 72 E6              jb          10002DCE
  10002DE8: EB 06              jmp         10002DF0
  10002DEA: 66 A3 60 C4 00 10  mov         word ptr ds:[1000C460h],ax
  10002DF0: 66 3D 0A 00        cmp         ax,0Ah
  10002DF4: 75 0F              jne         10002E05
  10002DF6: 5F                 pop         edi
  10002DF7: 5E                 pop         esi
  10002DF8: 5D                 pop         ebp
  10002DF9: B8 01 00 00 C0     mov         eax,0C0000001h
  10002DFE: 5B                 pop         ebx
  10002DFF: 83 C4 1C           add         esp,1Ch
  10002E02: C2 0C 00           ret         0Ch
  10002E05: 8B 74 24 34        mov         esi,dword ptr [esp+34h]
  10002E09: 8B 3D 24 80 00 10  mov         edi,dword ptr ds:[10008024h]    ; KERNEL32.dll!CreateFileA
  10002E0F: 8B 2D 08 80 00 10  mov         ebp,dword ptr ds:[10008008h]    ; KERNEL32.dll!Sleep
  10002E15: 6A 00              push        0
  10002E17: 6A 00              push        0
  10002E19: 6A 03              push        3
  10002E1B: 6A 00              push        0
  10002E1D: 56                 push        esi
  10002E1E: 8D 54 24 24        lea         edx,[esp+24h]
  10002E22: 68 00 00 00 C0     push        0C0000000h
  10002E27: 52                 push        edx
  10002E28: FF D7              call        edi
  10002E2A: 8B 0D 60 C4 00 10  mov         ecx,dword ptr ds:[1000C460h]
  10002E30: 8B D1              mov         edx,ecx
  10002E32: 81 E2 FF FF 00 00  and         edx,0FFFFh
  10002E38: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10002E3B: 89 04 95 FC C3 00  mov         dword ptr [edx*4+1000C3FCh],eax
            10
  10002E42: 75 1F              jne         10002E63
  10002E44: FF 15 80 80 00 10  call        dword ptr ds:[10008080h]    ; KERNEL32.dll!GetLastError
  10002E4A: 83 F8 20           cmp         eax,20h
  10002E4D: 75 0E              jne         10002E5D
  10002E4F: 68 F4 01 00 00     push        1F4h
  10002E54: FF D5              call        ebp
  10002E56: 43                 inc         ebx
  10002E57: 66 83 FB 14        cmp         bx,14h
  10002E5B: 72 B8              jb          10002E15
  10002E5D: 8B 0D 60 C4 00 10  mov         ecx,dword ptr ds:[1000C460h]
  10002E63: 8B C1              mov         eax,ecx
  10002E65: 25 FF FF 00 00     and         eax,0FFFFh
  10002E6A: 8B 14 85 FC C3 00  mov         edx,dword ptr [eax*4+1000C3FCh]
            10
  10002E71: 8D 04 85 FC C3 00  lea         eax,[eax*4+1000C3FCh]
            10
  10002E78: 83 FA FF           cmp         edx,0FFFFFFFFh
  10002E7B: 75 15              jne         10002E92
  10002E7D: 5F                 pop         edi
  10002E7E: 5E                 pop         esi
  10002E7F: C7 00 00 00 00 00  mov         dword ptr [eax],0
  10002E85: 5D                 pop         ebp
  10002E86: B8 9D 00 00 C0     mov         eax,0C000009Dh
  10002E8B: 5B                 pop         ebx
  10002E8C: 83 C4 1C           add         esp,1Ch
  10002E8F: C2 0C 00           ret         0Ch
  10002E92: 33 DB              xor         ebx,ebx
  10002E94: 3B F3              cmp         esi,ebx
  10002E96: 75 65              jne         10002EFD
  10002E98: 8D 4C 24 34        lea         ecx,[esp+34h]
  10002E9C: 53                 push        ebx
  10002E9D: 51                 push        ecx
  10002E9E: 53                 push        ebx
  10002E9F: 53                 push        ebx
  10002EA0: 53                 push        ebx
  10002EA1: 53                 push        ebx
  10002EA2: 68 18 00 09 00     push        90018h
  10002EA7: 52                 push        edx
  10002EA8: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10002EAE: 3B C3              cmp         eax,ebx
  10002EB0: 89 44 24 34        mov         dword ptr [esp+34h],eax
  10002EB4: 75 41              jne         10002EF7
  10002EB6: E8 85 E1 FF FF     call        10001040
  10002EBB: 8B 15 60 C4 00 10  mov         edx,dword ptr ds:[1000C460h]
  10002EC1: 81 E2 FF FF 00 00  and         edx,0FFFFh
  10002EC7: 8B 04 95 FC C3 00  mov         eax,dword ptr [edx*4+1000C3FCh]
            10
  10002ECE: 50                 push        eax
  10002ECF: FF 15 20 80 00 10  call        dword ptr ds:[10008020h]    ; KERNEL32.dll!CloseHandle
  10002ED5: 8B 0D 60 C4 00 10  mov         ecx,dword ptr ds:[1000C460h]
  10002EDB: 5F                 pop         edi
  10002EDC: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  10002EE2: 5E                 pop         esi
  10002EE3: 5D                 pop         ebp
  10002EE4: B8 9D 00 00 C0     mov         eax,0C000009Dh
  10002EE9: 89 1C 8D FC C3 00  mov         dword ptr [ecx*4+1000C3FCh],ebx
            10
  10002EF0: 5B                 pop         ebx
  10002EF1: 83 C4 1C           add         esp,1Ch
  10002EF4: C2 0C 00           ret         0Ch
  10002EF7: 8B 0D 60 C4 00 10  mov         ecx,dword ptr ds:[1000C460h]
  10002EFD: 8B 7C 24 30        mov         edi,dword ptr [esp+30h]
  10002F01: 80 7F 01 3A        cmp         byte ptr [edi+1],3Ah
  10002F05: 75 0F              jne         10002F16
  10002F07: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  10002F0D: 89 1C 8D D4 C3 00  mov         dword ptr [ecx*4+1000C3D4h],ebx
            10
  10002F14: EB 11              jmp         10002F27
  10002F16: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  10002F1C: C7 04 8D D4 C3 00  mov         dword ptr [ecx*4+1000C3D4h],1
            10 01 00 00 00
  10002F27: 8B 54 24 38        mov         edx,dword ptr [esp+38h]
  10002F2B: 66 A1 60 C4 00 10  mov         ax,word ptr ds:[1000C460h]
  10002F31: 66 89 02           mov         word ptr [edx],ax
  10002F34: A1 60 C4 00 10     mov         eax,dword ptr ds:[1000C460h]
  10002F39: 25 FF FF 00 00     and         eax,0FFFFh
  10002F3E: 8D 0C 40           lea         ecx,[eax+eax*2]
  10002F41: 89 34 85 AC C3 00  mov         dword ptr [eax*4+1000C3ACh],esi
            10
  10002F48: 8D 14 88           lea         edx,[eax+ecx*4]
  10002F4B: 83 C9 FF           or          ecx,0FFFFFFFFh
  10002F4E: 33 C0              xor         eax,eax
  10002F50: F2 AE              repne scas  byte ptr es:[edi]
  10002F52: F7 D1              not         ecx
  10002F54: 2B F9              sub         edi,ecx
  10002F56: 8D 14 55 A8 BA 00  lea         edx,[edx*2+1000BAA8h]
            10
  10002F5D: 8B C1              mov         eax,ecx
  10002F5F: 8B F7              mov         esi,edi
  10002F61: 8B FA              mov         edi,edx
  10002F63: C1 E9 02           shr         ecx,2
  10002F66: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002F68: 8B C8              mov         ecx,eax
  10002F6A: 83 E1 03           and         ecx,3
  10002F6D: 33 C0              xor         eax,eax
  10002F6F: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10002F71: 5F                 pop         edi
  10002F72: 5E                 pop         esi
  10002F73: 5D                 pop         ebp
  10002F74: 5B                 pop         ebx
  10002F75: 83 C4 1C           add         esp,1Ch
  10002F78: C2 0C 00           ret         0Ch
  10002F7B: 90                 nop
  10002F7C: 90                 nop
  10002F7D: 90                 nop
  10002F7E: 90                 nop
  10002F7F: 90                 nop

; === EXPORT: dvrClose ===
  10002F80: 51                 push        ecx
  10002F81: 56                 push        esi
  10002F82: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10002F86: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10002F8A: 57                 push        edi
  10002F8B: 50                 push        eax
  10002F8C: 56                 push        esi
  10002F8D: 33 FF              xor         edi,edi
  10002F8F: E8 6C E0 FF FF     call        10001000
  10002F94: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10002F98: 83 C4 08           add         esp,8
  10002F9B: 83 F8 01           cmp         eax,1
  10002F9E: 75 3D              jne         10002FDD
  10002FA0: 81 E6 FF FF 00 00  and         esi,0FFFFh
  10002FA6: 8D 4C 24 08        lea         ecx,[esp+8]
  10002FAA: 57                 push        edi
  10002FAB: 51                 push        ecx
  10002FAC: 8B 14 B5 FC C3 00  mov         edx,dword ptr [esi*4+1000C3FCh]
            10
  10002FB3: 8D 34 B5 FC C3 00  lea         esi,[esi*4+1000C3FCh]
            10
  10002FBA: 57                 push        edi
  10002FBB: 57                 push        edi
  10002FBC: 57                 push        edi
  10002FBD: 57                 push        edi
  10002FBE: 68 1C 00 09 00     push        9001Ch
  10002FC3: 52                 push        edx
  10002FC4: FF 15 04 80 00 10  call        dword ptr ds:[10008004h]    ; KERNEL32.dll!DeviceIoControl
  10002FCA: 8B 06              mov         eax,dword ptr [esi]
  10002FCC: 50                 push        eax
  10002FCD: FF 15 20 80 00 10  call        dword ptr ds:[10008020h]    ; KERNEL32.dll!CloseHandle
  10002FD3: 89 3E              mov         dword ptr [esi],edi
  10002FD5: 8B C7              mov         eax,edi
  10002FD7: 5F                 pop         edi
  10002FD8: 5E                 pop         esi
  10002FD9: 59                 pop         ecx
  10002FDA: C2 04 00           ret         4
  10002FDD: 5F                 pop         edi
  10002FDE: B8 EF 00 00 C0     mov         eax,0C00000EFh
  10002FE3: 5E                 pop         esi
  10002FE4: 59                 pop         ecx
  10002FE5: C2 04 00           ret         4
  10002FE8: 90                 nop
  10002FE9: 90                 nop
  10002FEA: 90                 nop
  10002FEB: 90                 nop
  10002FEC: 90                 nop
  10002FED: 90                 nop
  10002FEE: 90                 nop
  10002FEF: 90                 nop

; === EXPORT: dvrMediaEject ===
  10002FF0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002FF4: 8D 44 24 04        lea         eax,[esp+4]
  10002FF8: 50                 push        eax
  10002FF9: 51                 push        ecx
  10002FFA: E8 01 E0 FF FF     call        10001000
  10002FFF: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003003: 83 C4 08           add         esp,8
  10003006: 83 F9 01           cmp         ecx,1
  10003009: 75 0C              jne         10003017
  1000300B: 50                 push        eax
  1000300C: E8 3F F0 FF FF     call        10002050
  10003011: 83 C4 04           add         esp,4
  10003014: C2 04 00           ret         4
  10003017: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000301C: C2 04 00           ret         4
  1000301F: 90                 nop

; === EXPORT: dvrMediaStatus ===
  10003020: 56                 push        esi
  10003021: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003025: 8D 44 24 08        lea         eax,[esp+8]
  10003029: 50                 push        eax
  1000302A: 56                 push        esi
  1000302B: E8 D0 DF FF FF     call        10001000
  10003030: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10003034: 83 C4 08           add         esp,8
  10003037: 85 C9              test        ecx,ecx
  10003039: 75 09              jne         10003044
  1000303B: B8 EF 00 00 C0     mov         eax,0C00000EFh
  10003040: 5E                 pop         esi
  10003041: C2 08 00           ret         8
  10003044: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003048: 85 C9              test        ecx,ecx
  1000304A: 75 09              jne         10003055
  1000304C: B8 F0 00 00 C0     mov         eax,0C00000F0h
  10003051: 5E                 pop         esi
  10003052: C2 08 00           ret         8
  10003055: 81 E6 FF FF 00 00  and         esi,0FFFFh
  1000305B: 8B 14 B5 D4 C3 00  mov         edx,dword ptr [esi*4+1000C3D4h]
            10
  10003062: 52                 push        edx
  10003063: 51                 push        ecx
  10003064: 50                 push        eax
  10003065: E8 F6 ED FF FF     call        10001E60
  1000306A: 83 C4 0C           add         esp,0Ch
  1000306D: 5E                 pop         esi
  1000306E: C2 08 00           ret         8
  10003071: 90                 nop
  10003072: 90                 nop
  10003073: 90                 nop
  10003074: 90                 nop
  10003075: 90                 nop
  10003076: 90                 nop
  10003077: 90                 nop
  10003078: 90                 nop
  10003079: 90                 nop
  1000307A: 90                 nop
  1000307B: 90                 nop
  1000307C: 90                 nop
  1000307D: 90                 nop
  1000307E: 90                 nop
  1000307F: 90                 nop

; === EXPORT: dvrTestUnit ===
  10003080: 56                 push        esi
  10003081: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003085: 8D 44 24 08        lea         eax,[esp+8]
  10003089: 50                 push        eax
  1000308A: 56                 push        esi
  1000308B: E8 70 DF FF FF     call        10001000
  10003090: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10003094: 83 C4 08           add         esp,8
  10003097: 83 F9 01           cmp         ecx,1
  1000309A: 75 0E              jne         100030AA
  1000309C: 56                 push        esi
  1000309D: 50                 push        eax
  1000309E: E8 DD EF FF FF     call        10002080
  100030A3: 83 C4 08           add         esp,8
  100030A6: 5E                 pop         esi
  100030A7: C2 04 00           ret         4
  100030AA: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100030AF: 5E                 pop         esi
  100030B0: C2 04 00           ret         4
  100030B3: 90                 nop
  100030B4: 90                 nop
  100030B5: 90                 nop
  100030B6: 90                 nop
  100030B7: 90                 nop
  100030B8: 90                 nop
  100030B9: 90                 nop
  100030BA: 90                 nop
  100030BB: 90                 nop
  100030BC: 90                 nop
  100030BD: 90                 nop
  100030BE: 90                 nop
  100030BF: 90                 nop

; === EXPORT: dvrMediaLock ===
  100030C0: 56                 push        esi
  100030C1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100030C5: 8D 44 24 08        lea         eax,[esp+8]
  100030C9: 50                 push        eax
  100030CA: 56                 push        esi
  100030CB: E8 30 DF FF FF     call        10001000
  100030D0: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100030D4: 83 C4 08           add         esp,8
  100030D7: 83 F8 01           cmp         eax,1
  100030DA: 75 12              jne         100030EE
  100030DC: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100030E0: 51                 push        ecx
  100030E1: 56                 push        esi
  100030E2: E8 D9 F0 FF FF     call        100021C0
  100030E7: 83 C4 08           add         esp,8
  100030EA: 5E                 pop         esi
  100030EB: C2 08 00           ret         8
  100030EE: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100030F3: 5E                 pop         esi
  100030F4: C2 08 00           ret         8
  100030F7: 90                 nop
  100030F8: 90                 nop
  100030F9: 90                 nop
  100030FA: 90                 nop
  100030FB: 90                 nop
  100030FC: 90                 nop
  100030FD: 90                 nop
  100030FE: 90                 nop
  100030FF: 90                 nop

; === EXPORT: dvrCheckEjectRequire ===
  10003100: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003104: 8D 44 24 04        lea         eax,[esp+4]
  10003108: 50                 push        eax
  10003109: 51                 push        ecx
  1000310A: E8 F1 DE FF FF     call        10001000
  1000310F: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003113: 83 C4 08           add         esp,8
  10003116: 85 C9              test        ecx,ecx
  10003118: 75 08              jne         10003122
  1000311A: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000311F: C2 08 00           ret         8
  10003122: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10003126: 85 C9              test        ecx,ecx
  10003128: 75 08              jne         10003132
  1000312A: B8 F0 00 00 C0     mov         eax,0C00000F0h
  1000312F: C2 08 00           ret         8
  10003132: 51                 push        ecx
  10003133: 50                 push        eax
  10003134: E8 57 F1 FF FF     call        10002290
  10003139: 83 C4 08           add         esp,8
  1000313C: C2 08 00           ret         8
  1000313F: 90                 nop

; === EXPORT: dvrMediaFormatR ===
  10003140: 53                 push        ebx
  10003141: 56                 push        esi
  10003142: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10003146: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000314A: 57                 push        edi
  1000314B: 50                 push        eax
  1000314C: 56                 push        esi
  1000314D: E8 AE DE FF FF     call        10001000
  10003152: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10003156: 83 C4 08           add         esp,8
  10003159: 83 F8 01           cmp         eax,1
  1000315C: 75 50              jne         100031AE
  1000315E: 56                 push        esi
  1000315F: E8 BC DF FF FF     call        10001120
  10003164: 83 C4 04           add         esp,4
  10003167: 85 C0              test        eax,eax
  10003169: 75 48              jne         100031B3
  1000316B: 8D 4C 24 10        lea         ecx,[esp+10h]
  1000316F: 51                 push        ecx
  10003170: 56                 push        esi
  10003171: E8 8A DE FF FF     call        10001000
  10003176: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  1000317A: 53                 push        ebx
  1000317B: 50                 push        eax
  1000317C: E8 4F F1 FF FF     call        100022D0
  10003181: 8B F8              mov         edi,eax
  10003183: 83 C4 10           add         esp,10h
  10003186: 85 FF              test        edi,edi
  10003188: 75 13              jne         1000319D
  1000318A: 81 E6 FF FF 00 00  and         esi,0FFFFh
  10003190: 5F                 pop         edi
  10003191: 89 1C B5 24 C4 00  mov         dword ptr [esi*4+1000C424h],ebx
            10
  10003198: 5E                 pop         esi
  10003199: 5B                 pop         ebx
  1000319A: C2 08 00           ret         8
  1000319D: 56                 push        esi
  1000319E: E8 9D E1 FF FF     call        10001340
  100031A3: 83 C4 04           add         esp,4
  100031A6: 8B C7              mov         eax,edi
  100031A8: 5F                 pop         edi
  100031A9: 5E                 pop         esi
  100031AA: 5B                 pop         ebx
  100031AB: C2 08 00           ret         8
  100031AE: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100031B3: 5F                 pop         edi
  100031B4: 5E                 pop         esi
  100031B5: 5B                 pop         ebx
  100031B6: C2 08 00           ret         8
  100031B9: 90                 nop
  100031BA: 90                 nop
  100031BB: 90                 nop
  100031BC: 90                 nop
  100031BD: 90                 nop
  100031BE: 90                 nop
  100031BF: 90                 nop

; === EXPORT: dvrMediaFormatBlank ===
  100031C0: 53                 push        ebx
  100031C1: 56                 push        esi
  100031C2: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  100031C6: 8D 44 24 0C        lea         eax,[esp+0Ch]
  100031CA: 57                 push        edi
  100031CB: 50                 push        eax
  100031CC: 56                 push        esi
  100031CD: E8 2E DE FF FF     call        10001000
  100031D2: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  100031D6: 83 C4 08           add         esp,8
  100031D9: 83 F9 01           cmp         ecx,1
  100031DC: 75 30              jne         1000320E
  100031DE: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  100031E2: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  100031E6: 56                 push        esi
  100031E7: 57                 push        edi
  100031E8: 53                 push        ebx
  100031E9: 50                 push        eax
  100031EA: E8 71 F1 FF FF     call        10002360
  100031EF: 83 C4 10           add         esp,10h
  100031F2: 85 C0              test        eax,eax
  100031F4: 75 1D              jne         10003213
  100031F6: 83 FF 01           cmp         edi,1
  100031F9: 74 18              je          10003213
  100031FB: 81 E6 FF FF 00 00  and         esi,0FFFFh
  10003201: 5F                 pop         edi
  10003202: 89 1C B5 24 C4 00  mov         dword ptr [esi*4+1000C424h],ebx
            10
  10003209: 5E                 pop         esi
  1000320A: 5B                 pop         ebx
  1000320B: C2 0C 00           ret         0Ch
  1000320E: B8 EF 00 00 C0     mov         eax,0C00000EFh
  10003213: 5F                 pop         edi
  10003214: 5E                 pop         esi
  10003215: 5B                 pop         ebx
  10003216: C2 0C 00           ret         0Ch
  10003219: 90                 nop
  1000321A: 90                 nop
  1000321B: 90                 nop
  1000321C: 90                 nop
  1000321D: 90                 nop
  1000321E: 90                 nop
  1000321F: 90                 nop

; === EXPORT: dvrRead ===
  10003220: 51                 push        ecx
  10003221: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10003225: 53                 push        ebx
  10003226: 55                 push        ebp
  10003227: 56                 push        esi
  10003228: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000322C: 57                 push        edi
  1000322D: 50                 push        eax
  1000322E: 51                 push        ecx
  1000322F: E8 CC DD FF FF     call        10001000
  10003234: 8B E8              mov         ebp,eax
  10003236: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000323A: 83 C4 08           add         esp,8
  1000323D: 83 F8 01           cmp         eax,1
  10003240: 0F 85 82 00 00 00  jne         100032C8
  10003246: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1000324A: 85 C0              test        eax,eax
  1000324C: 75 0D              jne         1000325B
  1000324E: 5F                 pop         edi
  1000324F: 5E                 pop         esi
  10003250: 5D                 pop         ebp
  10003251: B8 F1 00 00 C0     mov         eax,0C00000F1h
  10003256: 5B                 pop         ebx
  10003257: 59                 pop         ecx
  10003258: C2 10 00           ret         10h
  1000325B: 8B 5C 24 24        mov         ebx,dword ptr [esp+24h]
  1000325F: 85 DB              test        ebx,ebx
  10003261: 75 0D              jne         10003270
  10003263: 5F                 pop         edi
  10003264: 5E                 pop         esi
  10003265: 5D                 pop         ebp
  10003266: B8 F2 00 00 C0     mov         eax,0C00000F2h
  1000326B: 5B                 pop         ebx
  1000326C: 59                 pop         ecx
  1000326D: C2 10 00           ret         10h
  10003270: 8B F8              mov         edi,eax
  10003272: C1 EF 04           shr         edi,4
  10003275: 83 E0 0F           and         eax,0Fh
  10003278: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1000327C: 74 03              je          10003281
  1000327E: 47                 inc         edi
  1000327F: EB 08              jmp         10003289
  10003281: C7 44 24 18 10 00  mov         dword ptr [esp+18h],10h
            00 00
  10003289: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1000328D: 8B D7              mov         edx,edi
  1000328F: 4F                 dec         edi
  10003290: 85 D2              test        edx,edx
  10003292: 74 41              je          100032D5
  10003294: 85 FF              test        edi,edi
  10003296: 53                 push        ebx
  10003297: 75 07              jne         100032A0
  10003299: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1000329D: 50                 push        eax
  1000329E: EB 02              jmp         100032A2
  100032A0: 6A 10              push        10h
  100032A2: 56                 push        esi
  100032A3: 55                 push        ebp
  100032A4: E8 F7 F1 FF FF     call        100024A0
  100032A9: 83 C4 10           add         esp,10h
  100032AC: 85 C0              test        eax,eax
  100032AE: 75 29              jne         100032D9
  100032B0: 81 C3 00 80 00 00  add         ebx,8000h
  100032B6: 83 C6 10           add         esi,10h
  100032B9: 8B CF              mov         ecx,edi
  100032BB: 4F                 dec         edi
  100032BC: 85 C9              test        ecx,ecx
  100032BE: 75 D4              jne         10003294
  100032C0: 5F                 pop         edi
  100032C1: 5E                 pop         esi
  100032C2: 5D                 pop         ebp
  100032C3: 5B                 pop         ebx
  100032C4: 59                 pop         ecx
  100032C5: C2 10 00           ret         10h
  100032C8: 5F                 pop         edi
  100032C9: 5E                 pop         esi
  100032CA: 5D                 pop         ebp
  100032CB: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100032D0: 5B                 pop         ebx
  100032D1: 59                 pop         ecx
  100032D2: C2 10 00           ret         10h
  100032D5: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  100032D9: 5F                 pop         edi
  100032DA: 5E                 pop         esi
  100032DB: 5D                 pop         ebp
  100032DC: 5B                 pop         ebx
  100032DD: 59                 pop         ecx
  100032DE: C2 10 00           ret         10h
  100032E1: 90                 nop
  100032E2: 90                 nop
  100032E3: 90                 nop
  100032E4: 90                 nop
  100032E5: 90                 nop
  100032E6: 90                 nop
  100032E7: 90                 nop
  100032E8: 90                 nop
  100032E9: 90                 nop
  100032EA: 90                 nop
  100032EB: 90                 nop
  100032EC: 90                 nop
  100032ED: 90                 nop
  100032EE: 90                 nop
  100032EF: 90                 nop

; === EXPORT: dvrWrite ===
  100032F0: 83 EC 08           sub         esp,8
  100032F3: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100032F7: 53                 push        ebx
  100032F8: 55                 push        ebp
  100032F9: 56                 push        esi
  100032FA: 8D 44 24 0C        lea         eax,[esp+0Ch]
  100032FE: 57                 push        edi
  100032FF: 50                 push        eax
  10003300: 51                 push        ecx
  10003301: E8 FA DC FF FF     call        10001000
  10003306: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1000330A: 83 C4 08           add         esp,8
  1000330D: 83 F9 01           cmp         ecx,1
  10003310: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10003314: 0F 85 AD 00 00 00  jne         100033C7
  1000331A: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  1000331E: 85 D2              test        edx,edx
  10003320: 75 0F              jne         10003331
  10003322: 5F                 pop         edi
  10003323: 5E                 pop         esi
  10003324: 5D                 pop         ebp
  10003325: B8 F1 00 00 C0     mov         eax,0C00000F1h
  1000332A: 5B                 pop         ebx
  1000332B: 83 C4 08           add         esp,8
  1000332E: C2 18 00           ret         18h
  10003331: 8B 7C 24 28        mov         edi,dword ptr [esp+28h]
  10003335: 85 FF              test        edi,edi
  10003337: 75 0F              jne         10003348
  10003339: 5F                 pop         edi
  1000333A: 5E                 pop         esi
  1000333B: 5D                 pop         ebp
  1000333C: B8 F2 00 00 C0     mov         eax,0C00000F2h
  10003341: 5B                 pop         ebx
  10003342: 83 C4 08           add         esp,8
  10003345: C2 18 00           ret         18h
  10003348: 8B CA              mov         ecx,edx
  1000334A: C1 E9 04           shr         ecx,4
  1000334D: 83 E2 0F           and         edx,0Fh
  10003350: 89 54 24 28        mov         dword ptr [esp+28h],edx
  10003354: 74 03              je          10003359
  10003356: 41                 inc         ecx
  10003357: EB 08              jmp         10003361
  10003359: C7 44 24 28 10 00  mov         dword ptr [esp+28h],10h
            00 00
  10003361: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  10003365: 8B D1              mov         edx,ecx
  10003367: 49                 dec         ecx
  10003368: 85 D2              test        edx,edx
  1000336A: 89 4C 24 24        mov         dword ptr [esp+24h],ecx
  1000336E: 74 66              je          100033D6
  10003370: 8B 5C 24 30        mov         ebx,dword ptr [esp+30h]
  10003374: 8B 6C 24 2C        mov         ebp,dword ptr [esp+2Ch]
  10003378: EB 08              jmp         10003382
  1000337A: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000337E: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10003382: 85 C9              test        ecx,ecx
  10003384: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10003388: 51                 push        ecx
  10003389: 53                 push        ebx
  1000338A: 55                 push        ebp
  1000338B: 57                 push        edi
  1000338C: 75 07              jne         10003395
  1000338E: 8B 54 24 38        mov         edx,dword ptr [esp+38h]
  10003392: 52                 push        edx
  10003393: EB 02              jmp         10003397
  10003395: 6A 10              push        10h
  10003397: 56                 push        esi
  10003398: 50                 push        eax
  10003399: E8 32 F2 FF FF     call        100025D0
  1000339E: 83 C4 1C           add         esp,1Ch
  100033A1: 85 C0              test        eax,eax
  100033A3: 75 35              jne         100033DA
  100033A5: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  100033A9: 81 C7 00 80 00 00  add         edi,8000h
  100033AF: 83 C6 10           add         esi,10h
  100033B2: 8B D1              mov         edx,ecx
  100033B4: 49                 dec         ecx
  100033B5: 85 D2              test        edx,edx
  100033B7: 89 4C 24 24        mov         dword ptr [esp+24h],ecx
  100033BB: 75 BD              jne         1000337A
  100033BD: 5F                 pop         edi
  100033BE: 5E                 pop         esi
  100033BF: 5D                 pop         ebp
  100033C0: 5B                 pop         ebx
  100033C1: 83 C4 08           add         esp,8
  100033C4: C2 18 00           ret         18h
  100033C7: 5F                 pop         edi
  100033C8: 5E                 pop         esi
  100033C9: 5D                 pop         ebp
  100033CA: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100033CF: 5B                 pop         ebx
  100033D0: 83 C4 08           add         esp,8
  100033D3: C2 18 00           ret         18h
  100033D6: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  100033DA: 5F                 pop         edi
  100033DB: 5E                 pop         esi
  100033DC: 5D                 pop         ebp
  100033DD: 5B                 pop         ebx
  100033DE: 83 C4 08           add         esp,8
  100033E1: C2 18 00           ret         18h
  100033E4: 90                 nop
  100033E5: 90                 nop
  100033E6: 90                 nop
  100033E7: 90                 nop
  100033E8: 90                 nop
  100033E9: 90                 nop
  100033EA: 90                 nop
  100033EB: 90                 nop
  100033EC: 90                 nop
  100033ED: 90                 nop
  100033EE: 90                 nop
  100033EF: 90                 nop

; === EXPORT: dvrGetMediaCopyright ===
  100033F0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100033F4: 8D 44 24 04        lea         eax,[esp+4]
  100033F8: 50                 push        eax
  100033F9: 51                 push        ecx
  100033FA: E8 01 DC FF FF     call        10001000
  100033FF: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003403: 83 C4 08           add         esp,8
  10003406: 83 F9 01           cmp         ecx,1
  10003409: 75 1D              jne         10003428
  1000340B: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000340F: 85 C9              test        ecx,ecx
  10003411: 74 0D              je          10003420
  10003413: 51                 push        ecx
  10003414: 50                 push        eax
  10003415: E8 46 F3 FF FF     call        10002760
  1000341A: 83 C4 08           add         esp,8
  1000341D: C2 08 00           ret         8
  10003420: B8 F0 00 00 C0     mov         eax,0C00000F0h
  10003425: C2 08 00           ret         8
  10003428: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000342D: C2 08 00           ret         8

; === EXPORT: dvrGetSectorCopyright ===
  10003430: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003434: 8D 44 24 04        lea         eax,[esp+4]
  10003438: 50                 push        eax
  10003439: 51                 push        ecx
  1000343A: E8 C1 DB FF FF     call        10001000
  1000343F: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003443: 83 C4 08           add         esp,8
  10003446: 83 F9 01           cmp         ecx,1
  10003449: 75 22              jne         1000346D
  1000344B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000344F: 85 C9              test        ecx,ecx
  10003451: 74 12              je          10003465
  10003453: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10003457: 51                 push        ecx
  10003458: 52                 push        edx
  10003459: 50                 push        eax
  1000345A: E8 81 F3 FF FF     call        100027E0
  1000345F: 83 C4 0C           add         esp,0Ch
  10003462: C2 0C 00           ret         0Ch
  10003465: B8 F0 00 00 C0     mov         eax,0C00000F0h
  1000346A: C2 0C 00           ret         0Ch
  1000346D: B8 EF 00 00 C0     mov         eax,0C00000EFh
  10003472: C2 0C 00           ret         0Ch
  10003475: 90                 nop
  10003476: 90                 nop
  10003477: 90                 nop
  10003478: 90                 nop
  10003479: 90                 nop
  1000347A: 90                 nop
  1000347B: 90                 nop
  1000347C: 90                 nop
  1000347D: 90                 nop
  1000347E: 90                 nop
  1000347F: 90                 nop

; === EXPORT: dvrGetLastSense ===
  10003480: 83 EC 10           sub         esp,10h
  10003483: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10003487: 53                 push        ebx
  10003488: 55                 push        ebp
  10003489: 56                 push        esi
  1000348A: 8D 44 24 20        lea         eax,[esp+20h]
  1000348E: 57                 push        edi
  1000348F: 50                 push        eax
  10003490: 51                 push        ecx
  10003491: E8 6A DB FF FF     call        10001000
  10003496: 8B D8              mov         ebx,eax
  10003498: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1000349C: BE 01 00 00 00     mov         esi,1
  100034A1: 83 C4 08           add         esp,8
  100034A4: 3B C6              cmp         eax,esi
  100034A6: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  100034AA: 0F 85 92 01 00 00  jne         10003642
  100034B0: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  100034B4: 85 C0              test        eax,eax
  100034B6: 0F 84 77 01 00 00  je          10003633
  100034BC: 8D 44 24 15        lea         eax,[esp+15h]
  100034C0: B9 04 00 00 00     mov         ecx,4
  100034C5: B2 FF              mov         dl,0FFh
  100034C7: 88 50 FF           mov         byte ptr [eax-1],dl
  100034CA: 88 10              mov         byte ptr [eax],dl
  100034CC: 88 50 01           mov         byte ptr [eax+1],dl
  100034CF: 83 C0 03           add         eax,3
  100034D2: 49                 dec         ecx
  100034D3: 75 F2              jne         100034C7
  100034D5: A1 64 C4 00 10     mov         eax,dword ptr ds:[1000C464h]
  100034DA: 33 ED              xor         ebp,ebp
  100034DC: 3B C6              cmp         eax,esi
  100034DE: 75 09              jne         100034E9
  100034E0: 56                 push        esi
  100034E1: 8D 54 24 18        lea         edx,[esp+18h]
  100034E5: 55                 push        ebp
  100034E6: 52                 push        edx
  100034E7: EB 08              jmp         100034F1
  100034E9: 6A 00              push        0
  100034EB: 8D 44 24 18        lea         eax,[esp+18h]
  100034EF: 56                 push        esi
  100034F0: 50                 push        eax
  100034F1: 53                 push        ebx
  100034F2: E8 39 EB FF FF     call        10002030
  100034F7: 83 C4 10           add         esp,10h
  100034FA: 3D 08 00 00 C0     cmp         eax,0C0000008h
  100034FF: 75 0A              jne         1000350B
  10003501: 5F                 pop         edi
  10003502: 5E                 pop         esi
  10003503: 5D                 pop         ebp
  10003504: 5B                 pop         ebx
  10003505: 83 C4 10           add         esp,10h
  10003508: C2 08 00           ret         8
  1000350B: 66 8B 4C 24 14     mov         cx,word ptr [esp+14h]
  10003510: 84 C9              test        cl,cl
  10003512: 75 34              jne         10003548
  10003514: 84 ED              test        ch,ch
  10003516: 75 30              jne         10003548
  10003518: 8A 54 24 16        mov         dl,byte ptr [esp+16h]
  1000351C: 84 D2              test        dl,dl
  1000351E: 75 28              jne         10003548
  10003520: 6A 01              push        1
  10003522: 8D 4C 24 18        lea         ecx,[esp+18h]
  10003526: 6A 00              push        0
  10003528: 51                 push        ecx
  10003529: 53                 push        ebx
  1000352A: E8 01 EB FF FF     call        10002030
  1000352F: 83 C4 10           add         esp,10h
  10003532: 3D 08 00 00 C0     cmp         eax,0C0000008h
  10003537: 75 0A              jne         10003543
  10003539: 5F                 pop         edi
  1000353A: 5E                 pop         esi
  1000353B: 5D                 pop         ebp
  1000353C: 5B                 pop         ebx
  1000353D: 83 C4 10           add         esp,10h
  10003540: C2 08 00           ret         8
  10003543: 66 8B 4C 24 14     mov         cx,word ptr [esp+14h]
  10003548: 8B 74 24 28        mov         esi,dword ptr [esp+28h]
  1000354C: 8A 54 24 16        mov         dl,byte ptr [esp+16h]
  10003550: 84 C9              test        cl,cl
  10003552: 66 89 0E           mov         word ptr [esi],cx
  10003555: 88 56 02           mov         byte ptr [esi+2],dl
  10003558: 75 0C              jne         10003566
  1000355A: 84 ED              test        ch,ch
  1000355C: 75 08              jne         10003566
  1000355E: 84 D2              test        dl,dl
  10003560: 0F 84 E1 00 00 00  je          10003647
  10003566: 6A 01              push        1
  10003568: 8D 54 24 18        lea         edx,[esp+18h]
  1000356C: 6A 00              push        0
  1000356E: 52                 push        edx
  1000356F: 53                 push        ebx
  10003570: E8 BB EA FF FF     call        10002030
  10003575: 83 C4 10           add         esp,10h
  10003578: 3D 08 00 00 C0     cmp         eax,0C0000008h
  1000357D: 0F 84 C4 00 00 00  je          10003647
  10003583: 33 FF              xor         edi,edi
  10003585: 8D 74 24 14        lea         esi,[esp+14h]
  10003589: 8A 0E              mov         cl,byte ptr [esi]
  1000358B: 80 F9 03           cmp         cl,3
  1000358E: 75 1B              jne         100035AB
  10003590: 80 7C 3C 15 0C     cmp         byte ptr [esp+edi+15h],0Ch
  10003595: 75 14              jne         100035AB
  10003597: 8B 54 24 28        mov         edx,dword ptr [esp+28h]
  1000359B: 66 8B 1E           mov         bx,word ptr [esi]
  1000359E: 66 89 1A           mov         word ptr [edx],bx
  100035A1: 8A 5E 02           mov         bl,byte ptr [esi+2]
  100035A4: 88 5A 02           mov         byte ptr [edx+2],bl
  100035A7: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  100035AB: 84 C9              test        cl,cl
  100035AD: 75 14              jne         100035C3
  100035AF: 8A 4C 3C 15        mov         cl,byte ptr [esp+edi+15h]
  100035B3: 84 C9              test        cl,cl
  100035B5: 75 0C              jne         100035C3
  100035B7: 8A 4C 3C 16        mov         cl,byte ptr [esp+edi+16h]
  100035BB: 84 C9              test        cl,cl
  100035BD: 0F 84 84 00 00 00  je          10003647
  100035C3: 66 8B 4C 24 14     mov         cx,word ptr [esp+14h]
  100035C8: 8A 54 24 17        mov         dl,byte ptr [esp+17h]
  100035CC: 3A CA              cmp         cl,dl
  100035CE: 75 34              jne         10003604
  100035D0: 3A 6C 24 18        cmp         ch,byte ptr [esp+18h]
  100035D4: 75 2E              jne         10003604
  100035D6: 8A 54 24 16        mov         dl,byte ptr [esp+16h]
  100035DA: 3A 54 24 19        cmp         dl,byte ptr [esp+19h]
  100035DE: 75 24              jne         10003604
  100035E0: 3A 4C 24 1A        cmp         cl,byte ptr [esp+1Ah]
  100035E4: 75 1E              jne         10003604
  100035E6: 3A 6C 24 1B        cmp         ch,byte ptr [esp+1Bh]
  100035EA: 75 18              jne         10003604
  100035EC: 3A 54 24 1C        cmp         dl,byte ptr [esp+1Ch]
  100035F0: 75 12              jne         10003604
  100035F2: 3A 4C 24 1D        cmp         cl,byte ptr [esp+1Dh]
  100035F6: 75 0C              jne         10003604
  100035F8: 3A 6C 24 1E        cmp         ch,byte ptr [esp+1Eh]
  100035FC: 75 06              jne         10003604
  100035FE: 3A 54 24 1F        cmp         dl,byte ptr [esp+1Fh]
  10003602: 74 43              je          10003647
  10003604: 45                 inc         ebp
  10003605: 6A 01              push        1
  10003607: 83 E5 03           and         ebp,3
  1000360A: 6A 00              push        0
  1000360C: 8D 7C 6D 00        lea         edi,[ebp+ebp*2]
  10003610: 8D 74 3C 1C        lea         esi,[esp+edi+1Ch]
  10003614: 56                 push        esi
  10003615: 53                 push        ebx
  10003616: E8 15 EA FF FF     call        10002030
  1000361B: 83 C4 10           add         esp,10h
  1000361E: 3D 08 00 00 C0     cmp         eax,0C0000008h
  10003623: 0F 85 60 FF FF FF  jne         10003589
  10003629: 5F                 pop         edi
  1000362A: 5E                 pop         esi
  1000362B: 5D                 pop         ebp
  1000362C: 5B                 pop         ebx
  1000362D: 83 C4 10           add         esp,10h
  10003630: C2 08 00           ret         8
  10003633: 5F                 pop         edi
  10003634: 5E                 pop         esi
  10003635: 5D                 pop         ebp
  10003636: B8 F0 00 00 C0     mov         eax,0C00000F0h
  1000363B: 5B                 pop         ebx
  1000363C: 83 C4 10           add         esp,10h
  1000363F: C2 08 00           ret         8
  10003642: B8 EF 00 00 C0     mov         eax,0C00000EFh
  10003647: 5F                 pop         edi
  10003648: 5E                 pop         esi
  10003649: 5D                 pop         ebp
  1000364A: 5B                 pop         ebx
  1000364B: 83 C4 10           add         esp,10h
  1000364E: C2 08 00           ret         8
  10003651: 90                 nop
  10003652: 90                 nop
  10003653: 90                 nop
  10003654: 90                 nop
  10003655: 90                 nop
  10003656: 90                 nop
  10003657: 90                 nop
  10003658: 90                 nop
  10003659: 90                 nop
  1000365A: 90                 nop
  1000365B: 90                 nop
  1000365C: 90                 nop
  1000365D: 90                 nop
  1000365E: 90                 nop
  1000365F: 90                 nop

; === EXPORT: dvrGetWritedSectorforINC ===
  10003660: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003664: 8D 44 24 04        lea         eax,[esp+4]
  10003668: 50                 push        eax
  10003669: 51                 push        ecx
  1000366A: E8 91 D9 FF FF     call        10001000
  1000366F: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003673: 83 C4 08           add         esp,8
  10003676: 83 F9 01           cmp         ecx,1
  10003679: 75 1D              jne         10003698
  1000367B: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000367F: 85 C9              test        ecx,ecx
  10003681: 74 0D              je          10003690
  10003683: 51                 push        ecx
  10003684: 50                 push        eax
  10003685: E8 F6 F1 FF FF     call        10002880
  1000368A: 83 C4 08           add         esp,8
  1000368D: C2 08 00           ret         8
  10003690: B8 F0 00 00 C0     mov         eax,0C00000F0h
  10003695: C2 08 00           ret         8
  10003698: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000369D: C2 08 00           ret         8

; === EXPORT: dvrGetWritedSectorforROW ===
  100036A0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100036A4: 8D 44 24 04        lea         eax,[esp+4]
  100036A8: 50                 push        eax
  100036A9: 51                 push        ecx
  100036AA: E8 51 D9 FF FF     call        10001000
  100036AF: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100036B3: 83 C4 08           add         esp,8
  100036B6: 83 F9 01           cmp         ecx,1
  100036B9: 75 1D              jne         100036D8
  100036BB: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100036BF: 85 C9              test        ecx,ecx
  100036C1: 74 0D              je          100036D0
  100036C3: 51                 push        ecx
  100036C4: 50                 push        eax
  100036C5: E8 46 F2 FF FF     call        10002910
  100036CA: 83 C4 08           add         esp,8
  100036CD: C2 08 00           ret         8
  100036D0: B8 F0 00 00 C0     mov         eax,0C00000F0h
  100036D5: C2 08 00           ret         8
  100036D8: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100036DD: C2 08 00           ret         8

; === EXPORT: dvrTmpFormatInfo ===
  100036E0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100036E4: 8D 44 24 04        lea         eax,[esp+4]
  100036E8: 50                 push        eax
  100036E9: 51                 push        ecx
  100036EA: E8 11 D9 FF FF     call        10001000
  100036EF: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100036F3: 83 C4 08           add         esp,8
  100036F6: 83 F9 01           cmp         ecx,1
  100036F9: 75 1D              jne         10003718
  100036FB: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100036FF: 85 C9              test        ecx,ecx
  10003701: 74 0D              je          10003710
  10003703: 51                 push        ecx
  10003704: 50                 push        eax
  10003705: E8 96 F2 FF FF     call        100029A0
  1000370A: 83 C4 08           add         esp,8
  1000370D: C2 08 00           ret         8
  10003710: B8 F0 00 00 C0     mov         eax,0C00000F0h
  10003715: C2 08 00           ret         8
  10003718: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000371D: C2 08 00           ret         8

; === EXPORT: dvrGetVolInfo ===
  10003720: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003724: 8D 44 24 04        lea         eax,[esp+4]
  10003728: 50                 push        eax
  10003729: 51                 push        ecx
  1000372A: E8 D1 D8 FF FF     call        10001000
  1000372F: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003733: 83 C4 08           add         esp,8
  10003736: 83 F9 01           cmp         ecx,1
  10003739: 75 1D              jne         10003758
  1000373B: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000373F: 85 C9              test        ecx,ecx
  10003741: 74 0D              je          10003750
  10003743: 51                 push        ecx
  10003744: 50                 push        eax
  10003745: E8 F6 F2 FF FF     call        10002A40
  1000374A: 83 C4 08           add         esp,8
  1000374D: C2 08 00           ret         8
  10003750: B8 F0 00 00 C0     mov         eax,0C00000F0h
  10003755: C2 08 00           ret         8
  10003758: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000375D: C2 08 00           ret         8

; === EXPORT: dvrDeviceBusy ===
  10003760: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003764: 8D 44 24 04        lea         eax,[esp+4]
  10003768: 50                 push        eax
  10003769: 51                 push        ecx
  1000376A: E8 91 D8 FF FF     call        10001000
  1000376F: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003773: 83 C4 08           add         esp,8
  10003776: 83 F9 01           cmp         ecx,1
  10003779: 75 0C              jne         10003787
  1000377B: 50                 push        eax
  1000377C: E8 9F E6 FF FF     call        10001E20
  10003781: 83 C4 04           add         esp,4
  10003784: C2 04 00           ret         4
  10003787: B8 EF 00 00 C0     mov         eax,0C00000EFh
  1000378C: C2 04 00           ret         4
  1000378F: 90                 nop

; === EXPORT: dvrGetDeviceInfo ===
  10003790: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003794: 8D 44 24 04        lea         eax,[esp+4]
  10003798: 50                 push        eax
  10003799: 51                 push        ecx
  1000379A: E8 61 D8 FF FF     call        10001000
  1000379F: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100037A3: 83 C4 08           add         esp,8
  100037A6: 83 F9 01           cmp         ecx,1
  100037A9: 75 1D              jne         100037C8
  100037AB: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100037AF: 85 C9              test        ecx,ecx
  100037B1: 74 0D              je          100037C0
  100037B3: 51                 push        ecx
  100037B4: 50                 push        eax
  100037B5: E8 96 F4 FF FF     call        10002C50
  100037BA: 83 C4 08           add         esp,8
  100037BD: C2 08 00           ret         8
  100037C0: B8 F0 00 00 C0     mov         eax,0C00000F0h
  100037C5: C2 08 00           ret         8
  100037C8: B8 EF 00 00 C0     mov         eax,0C00000EFh
  100037CD: C2 08 00           ret         8
  100037D0: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100037D4: 57                 push        edi
  100037D5: 85 C9              test        ecx,ecx
  100037D7: 74 7A              je          10003853
  100037D9: 56                 push        esi
  100037DA: 53                 push        ebx
  100037DB: 8B D9              mov         ebx,ecx
  100037DD: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  100037E1: F7 C6 03 00 00 00  test        esi,3
  100037E7: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  100037EB: 75 07              jne         100037F4
  100037ED: C1 E9 02           shr         ecx,2
  100037F0: 75 6F              jne         10003861
  100037F2: EB 21              jmp         10003815
  100037F4: 8A 06              mov         al,byte ptr [esi]
  100037F6: 46                 inc         esi
  100037F7: 88 07              mov         byte ptr [edi],al
  100037F9: 47                 inc         edi
  100037FA: 49                 dec         ecx
  100037FB: 74 25              je          10003822
  100037FD: 84 C0              test        al,al
  100037FF: 74 29              je          1000382A
  10003801: F7 C6 03 00 00 00  test        esi,3
  10003807: 75 EB              jne         100037F4
  10003809: 8B D9              mov         ebx,ecx
  1000380B: C1 E9 02           shr         ecx,2
  1000380E: 75 51              jne         10003861
  10003810: 83 E3 03           and         ebx,3
  10003813: 74 0D              je          10003822
  10003815: 8A 06              mov         al,byte ptr [esi]
  10003817: 46                 inc         esi
  10003818: 88 07              mov         byte ptr [edi],al
  1000381A: 47                 inc         edi
  1000381B: 84 C0              test        al,al
  1000381D: 74 2F              je          1000384E
  1000381F: 4B                 dec         ebx
  10003820: 75 F3              jne         10003815
  10003822: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10003826: 5B                 pop         ebx
  10003827: 5E                 pop         esi
  10003828: 5F                 pop         edi
  10003829: C3                 ret
  1000382A: F7 C7 03 00 00 00  test        edi,3
  10003830: 74 12              je          10003844
  10003832: 88 07              mov         byte ptr [edi],al
  10003834: 47                 inc         edi
  10003835: 49                 dec         ecx
  10003836: 0F 84 8A 00 00 00  je          100038C6
  1000383C: F7 C7 03 00 00 00  test        edi,3
  10003842: 75 EE              jne         10003832
  10003844: 8B D9              mov         ebx,ecx
  10003846: C1 E9 02           shr         ecx,2
  10003849: 75 6C              jne         100038B7
  1000384B: 88 07              mov         byte ptr [edi],al
  1000384D: 47                 inc         edi
  1000384E: 4B                 dec         ebx
  1000384F: 75 FA              jne         1000384B
  10003851: 5B                 pop         ebx
  10003852: 5E                 pop         esi
  10003853: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10003857: 5F                 pop         edi
  10003858: C3                 ret
  10003859: 89 17              mov         dword ptr [edi],edx
  1000385B: 83 C7 04           add         edi,4
  1000385E: 49                 dec         ecx
  1000385F: 74 AF              je          10003810
  10003861: BA FF FE FE 7E     mov         edx,7EFEFEFFh
  10003866: 8B 06              mov         eax,dword ptr [esi]
  10003868: 03 D0              add         edx,eax
  1000386A: 83 F0 FF           xor         eax,0FFFFFFFFh
  1000386D: 33 C2              xor         eax,edx
  1000386F: 8B 16              mov         edx,dword ptr [esi]
  10003871: 83 C6 04           add         esi,4
  10003874: A9 00 01 01 81     test        eax,81010100h
  10003879: 74 DE              je          10003859
  1000387B: 84 D2              test        dl,dl
  1000387D: 74 2C              je          100038AB
  1000387F: 84 F6              test        dh,dh
  10003881: 74 1E              je          100038A1
  10003883: F7 C2 00 00 FF 00  test        edx,0FF0000h
  10003889: 74 0C              je          10003897
  1000388B: F7 C2 00 00 00 FF  test        edx,0FF000000h
  10003891: 75 C6              jne         10003859
  10003893: 89 17              mov         dword ptr [edi],edx
  10003895: EB 18              jmp         100038AF
  10003897: 81 E2 FF FF 00 00  and         edx,0FFFFh
  1000389D: 89 17              mov         dword ptr [edi],edx
  1000389F: EB 0E              jmp         100038AF
  100038A1: 81 E2 FF 00 00 00  and         edx,0FFh
  100038A7: 89 17              mov         dword ptr [edi],edx
  100038A9: EB 04              jmp         100038AF
  100038AB: 33 D2              xor         edx,edx
  100038AD: 89 17              mov         dword ptr [edi],edx
  100038AF: 83 C7 04           add         edi,4
  100038B2: 33 C0              xor         eax,eax
  100038B4: 49                 dec         ecx
  100038B5: 74 0A              je          100038C1
  100038B7: 33 C0              xor         eax,eax
  100038B9: 89 07              mov         dword ptr [edi],eax
  100038BB: 83 C7 04           add         edi,4
  100038BE: 49                 dec         ecx
  100038BF: 75 F8              jne         100038B9
  100038C1: 83 E3 03           and         ebx,3
  100038C4: 75 85              jne         1000384B
  100038C6: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100038CA: 5B                 pop         ebx
  100038CB: 5E                 pop         esi
  100038CC: 5F                 pop         edi
  100038CD: C3                 ret
  100038CE: CC                 int         3
  100038CF: CC                 int         3
  100038D0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100038D4: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100038D8: 0B C8              or          ecx,eax
  100038DA: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100038DE: 75 09              jne         100038E9
  100038E0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100038E4: F7 E1              mul         eax,ecx
  100038E6: C2 10 00           ret         10h
  100038E9: 53                 push        ebx
  100038EA: F7 E1              mul         eax,ecx
  100038EC: 8B D8              mov         ebx,eax
  100038EE: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100038F2: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  100038F6: 03 D8              add         ebx,eax
  100038F8: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100038FC: F7 E1              mul         eax,ecx
  100038FE: 03 D3              add         edx,ebx
  10003900: 5B                 pop         ebx
  10003901: C2 10 00           ret         10h
  10003904: 55                 push        ebp
  10003905: 8B EC              mov         ebp,esp
  10003907: 6A FF              push        0FFFFFFFFh
  10003909: 68 E8 80 00 10     push        100080E8h
  1000390E: 68 34 50 00 10     push        10005034h
  10003913: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003919: 50                 push        eax
  1000391A: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003921: 83 EC 18           sub         esp,18h
  10003924: 53                 push        ebx
  10003925: 56                 push        esi
  10003926: 57                 push        edi
  10003927: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1000392A: 85 F6              test        esi,esi
  1000392C: 0F 84 AC 00 00 00  je          100039DE
  10003932: A1 38 CB 00 10     mov         eax,dword ptr ds:[1000CB38h]
  10003937: 83 F8 03           cmp         eax,3
  1000393A: 75 3B              jne         10003977
  1000393C: 6A 09              push        9
  1000393E: E8 82 15 00 00     call        10004EC5
  10003943: 59                 pop         ecx
  10003944: 83 65 FC 00        and         dword ptr [ebp-4],0
  10003948: 56                 push        esi
  10003949: E8 B5 06 00 00     call        10004003
  1000394E: 59                 pop         ecx
  1000394F: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10003952: 85 C0              test        eax,eax
  10003954: 74 09              je          1000395F
  10003956: 56                 push        esi
  10003957: 50                 push        eax
  10003958: E8 D1 06 00 00     call        1000402E
  1000395D: 59                 pop         ecx
  1000395E: 59                 pop         ecx
  1000395F: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10003963: E8 06 00 00 00     call        1000396E
  10003968: 83 7D E4 00        cmp         dword ptr [ebp-1Ch],0
  1000396C: EB 51              jmp         100039BF
  1000396E: 6A 09              push        9
  10003970: E8 B1 15 00 00     call        10004F26
  10003975: 59                 pop         ecx
  10003976: C3                 ret
  10003977: 83 F8 02           cmp         eax,2
  1000397A: 75 53              jne         100039CF
  1000397C: 6A 09              push        9
  1000397E: E8 42 15 00 00     call        10004EC5
  10003983: 59                 pop         ecx
  10003984: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  1000398B: 8D 45 E0           lea         eax,[ebp-20h]
  1000398E: 50                 push        eax
  1000398F: 8D 45 D8           lea         eax,[ebp-28h]
  10003992: 50                 push        eax
  10003993: 56                 push        esi
  10003994: E8 CF 10 00 00     call        10004A68
  10003999: 83 C4 0C           add         esp,0Ch
  1000399C: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000399F: 85 C0              test        eax,eax
  100039A1: 74 0F              je          100039B2
  100039A3: 50                 push        eax
  100039A4: FF 75 E0           push        dword ptr [ebp-20h]
  100039A7: FF 75 D8           push        dword ptr [ebp-28h]
  100039AA: E8 10 11 00 00     call        10004ABF
  100039AF: 83 C4 0C           add         esp,0Ch
  100039B2: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  100039B6: E8 0B 00 00 00     call        100039C6
  100039BB: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  100039BF: 75 1D              jne         100039DE
  100039C1: FF 75 08           push        dword ptr [ebp+8]
  100039C4: EB 0A              jmp         100039D0
  100039C6: 6A 09              push        9
  100039C8: E8 59 15 00 00     call        10004F26
  100039CD: 59                 pop         ecx
  100039CE: C3                 ret
  100039CF: 56                 push        esi
  100039D0: 6A 00              push        0
  100039D2: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  100039D8: FF 15 28 80 00 10  call        dword ptr ds:[10008028h]    ; KERNEL32.dll!HeapFree
  100039DE: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  100039E1: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100039E8: 5F                 pop         edi
  100039E9: 5E                 pop         esi
  100039EA: 5B                 pop         ebx
  100039EB: C9                 leave
  100039EC: C3                 ret
  100039ED: FF 35 E0 C4 00 10  push        dword ptr ds:[1000C4E0h]
  100039F3: FF 74 24 08        push        dword ptr [esp+8]
  100039F7: E8 03 00 00 00     call        100039FF
  100039FC: 59                 pop         ecx
  100039FD: 59                 pop         ecx
  100039FE: C3                 ret
  100039FF: 83 7C 24 04 E0     cmp         dword ptr [esp+4],0FFFFFFE0h
  10003A04: 77 22              ja          10003A28
  10003A06: FF 74 24 04        push        dword ptr [esp+4]
  10003A0A: E8 1C 00 00 00     call        10003A2B
  10003A0F: 85 C0              test        eax,eax
  10003A11: 59                 pop         ecx
  10003A12: 75 16              jne         10003A2A
  10003A14: 39 44 24 08        cmp         dword ptr [esp+8],eax
  10003A18: 74 10              je          10003A2A
  10003A1A: FF 74 24 04        push        dword ptr [esp+4]
  10003A1E: E8 E9 16 00 00     call        1000510C
  10003A23: 85 C0              test        eax,eax
  10003A25: 59                 pop         ecx
  10003A26: 75 DE              jne         10003A06
  10003A28: 33 C0              xor         eax,eax
  10003A2A: C3                 ret
  10003A2B: 55                 push        ebp
  10003A2C: 8B EC              mov         ebp,esp
  10003A2E: 6A FF              push        0FFFFFFFFh
  10003A30: 68 00 81 00 10     push        10008100h
  10003A35: 68 34 50 00 10     push        10005034h
  10003A3A: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003A40: 50                 push        eax
  10003A41: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003A48: 83 EC 0C           sub         esp,0Ch
  10003A4B: 53                 push        ebx
  10003A4C: 56                 push        esi
  10003A4D: 57                 push        edi
  10003A4E: A1 38 CB 00 10     mov         eax,dword ptr ds:[1000CB38h]
  10003A53: 83 F8 03           cmp         eax,3
  10003A56: 75 43              jne         10003A9B
  10003A58: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10003A5B: 3B 35 30 CB 00 10  cmp         esi,dword ptr ds:[1000CB30h]
  10003A61: 0F 87 93 00 00 00  ja          10003AFA
  10003A67: 6A 09              push        9
  10003A69: E8 57 14 00 00     call        10004EC5
  10003A6E: 59                 pop         ecx
  10003A6F: 83 65 FC 00        and         dword ptr [ebp-4],0
  10003A73: 56                 push        esi
  10003A74: E8 DE 08 00 00     call        10004357
  10003A79: 59                 pop         ecx
  10003A7A: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10003A7D: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10003A81: E8 0C 00 00 00     call        10003A92
  10003A86: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  10003A89: 85 C0              test        eax,eax
  10003A8B: 74 6D              je          10003AFA
  10003A8D: E9 86 00 00 00     jmp         10003B18
  10003A92: 6A 09              push        9
  10003A94: E8 8D 14 00 00     call        10004F26
  10003A99: 59                 pop         ecx
  10003A9A: C3                 ret
  10003A9B: 83 F8 02           cmp         eax,2
  10003A9E: 75 5A              jne         10003AFA
  10003AA0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10003AA3: 85 C0              test        eax,eax
  10003AA5: 74 08              je          10003AAF
  10003AA7: 8D 70 0F           lea         esi,[eax+0Fh]
  10003AAA: 83 E6 F0           and         esi,0FFFFFFF0h
  10003AAD: EB 03              jmp         10003AB2
  10003AAF: 6A 10              push        10h
  10003AB1: 5E                 pop         esi
  10003AB2: 89 75 08           mov         dword ptr [ebp+8],esi
  10003AB5: 3B 35 CC B0 00 10  cmp         esi,dword ptr ds:[1000B0CCh]
  10003ABB: 77 2E              ja          10003AEB
  10003ABD: 6A 09              push        9
  10003ABF: E8 01 14 00 00     call        10004EC5
  10003AC4: 59                 pop         ecx
  10003AC5: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  10003ACC: 8B C6              mov         eax,esi
  10003ACE: C1 E8 04           shr         eax,4
  10003AD1: 50                 push        eax
  10003AD2: E8 2D 10 00 00     call        10004B04
  10003AD7: 59                 pop         ecx
  10003AD8: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10003ADB: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10003ADF: E8 0D 00 00 00     call        10003AF1
  10003AE4: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  10003AE7: 85 C0              test        eax,eax
  10003AE9: 75 2D              jne         10003B18
  10003AEB: 56                 push        esi
  10003AEC: EB 1C              jmp         10003B0A
  10003AEE: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10003AF1: 6A 09              push        9
  10003AF3: E8 2E 14 00 00     call        10004F26
  10003AF8: 59                 pop         ecx
  10003AF9: C3                 ret
  10003AFA: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10003AFD: 85 C0              test        eax,eax
  10003AFF: 75 03              jne         10003B04
  10003B01: 6A 01              push        1
  10003B03: 58                 pop         eax
  10003B04: 83 C0 0F           add         eax,0Fh
  10003B07: 24 F0              and         al,0F0h
  10003B09: 50                 push        eax
  10003B0A: 6A 00              push        0
  10003B0C: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10003B12: FF 15 2C 80 00 10  call        dword ptr ds:[1000802Ch]    ; KERNEL32.dll!HeapAlloc
  10003B18: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  10003B1B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003B22: 5F                 pop         edi
  10003B23: 5E                 pop         esi
  10003B24: 5B                 pop         ebx
  10003B25: C9                 leave
  10003B26: C3                 ret
  10003B27: CC                 int         3
  10003B28: CC                 int         3
  10003B29: CC                 int         3
  10003B2A: CC                 int         3
  10003B2B: CC                 int         3
  10003B2C: CC                 int         3
  10003B2D: CC                 int         3
  10003B2E: CC                 int         3
  10003B2F: CC                 int         3
  10003B30: 51                 push        ecx
  10003B31: 3D 00 10 00 00     cmp         eax,1000h
  10003B36: 8D 4C 24 08        lea         ecx,[esp+8]
  10003B3A: 72 14              jb          10003B50
  10003B3C: 81 E9 00 10 00 00  sub         ecx,1000h
  10003B42: 2D 00 10 00 00     sub         eax,1000h
  10003B47: 85 01              test        dword ptr [ecx],eax
  10003B49: 3D 00 10 00 00     cmp         eax,1000h
  10003B4E: 73 EC              jae         10003B3C
  10003B50: 2B C8              sub         ecx,eax
  10003B52: 8B C4              mov         eax,esp
  10003B54: 85 01              test        dword ptr [ecx],eax
  10003B56: 8B E1              mov         esp,ecx
  10003B58: 8B 08              mov         ecx,dword ptr [eax]
  10003B5A: 8B 40 04           mov         eax,dword ptr [eax+4]
  10003B5D: 50                 push        eax
  10003B5E: C3                 ret
  10003B5F: CC                 int         3
  10003B60: 55                 push        ebp
  10003B61: 8B EC              mov         ebp,esp
  10003B63: 57                 push        edi
  10003B64: 56                 push        esi
  10003B65: 53                 push        ebx
  10003B66: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10003B69: E3 26              jecxz       10003B91
  10003B6B: 8B D9              mov         ebx,ecx
  10003B6D: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10003B70: 8B F7              mov         esi,edi
  10003B72: 33 C0              xor         eax,eax
  10003B74: F2 AE              repne scas  byte ptr es:[edi]
  10003B76: F7 D9              neg         ecx
  10003B78: 03 CB              add         ecx,ebx
  10003B7A: 8B FE              mov         edi,esi
  10003B7C: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10003B7F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  10003B81: 8A 46 FF           mov         al,byte ptr [esi-1]
  10003B84: 33 C9              xor         ecx,ecx
  10003B86: 3A 47 FF           cmp         al,byte ptr [edi-1]
  10003B89: 77 04              ja          10003B8F
  10003B8B: 74 04              je          10003B91
  10003B8D: 49                 dec         ecx
  10003B8E: 49                 dec         ecx
  10003B8F: F7 D1              not         ecx
  10003B91: 8B C1              mov         eax,ecx
  10003B93: 5B                 pop         ebx
  10003B94: 5E                 pop         esi
  10003B95: 5F                 pop         edi
  10003B96: C9                 leave
  10003B97: C3                 ret
  10003B98: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10003B9C: 83 F8 01           cmp         eax,1
  10003B9F: 0F 85 88 00 00 00  jne         10003C2D
  10003BA5: FF 15 34 80 00 10  call        dword ptr ds:[10008034h]    ; KERNEL32.dll!GetVersion
  10003BAB: 6A 01              push        1
  10003BAD: A3 EC C4 00 10     mov         dword ptr ds:[1000C4ECh],eax
  10003BB2: E8 FF 02 00 00     call        10003EB6
  10003BB7: 85 C0              test        eax,eax
  10003BB9: 59                 pop         ecx
  10003BBA: 74 3C              je          10003BF8
  10003BBC: A1 EC C4 00 10     mov         eax,dword ptr ds:[1000C4ECh]
  10003BC1: 33 C9              xor         ecx,ecx
  10003BC3: 8A 0D ED C4 00 10  mov         cl,byte ptr ds:[1000C4EDh]
  10003BC9: 25 FF 00 00 00     and         eax,0FFh
  10003BCE: C1 2D EC C4 00 10  shr         dword ptr ds:[1000C4ECh],10h
            10
  10003BD5: A3 F4 C4 00 10     mov         dword ptr ds:[1000C4F4h],eax
  10003BDA: 89 0D F8 C4 00 10  mov         dword ptr ds:[1000C4F8h],ecx
  10003BE0: C1 E0 08           shl         eax,8
  10003BE3: 03 C1              add         eax,ecx
  10003BE5: A3 F0 C4 00 10     mov         dword ptr ds:[1000C4F0h],eax
  10003BEA: E8 56 16 00 00     call        10005245
  10003BEF: 85 C0              test        eax,eax
  10003BF1: 75 09              jne         10003BFC
  10003BF3: E8 1B 03 00 00     call        10003F13
  10003BF8: 33 C0              xor         eax,eax
  10003BFA: EB 72              jmp         10003C6E
  10003BFC: FF 15 30 80 00 10  call        dword ptr ds:[10008030h]    ; KERNEL32.dll!GetCommandLineA
  10003C02: A3 3C CB 00 10     mov         dword ptr ds:[1000CB3Ch],eax
  10003C07: E8 DB 1C 00 00     call        100058E7
  10003C0C: A3 6C C4 00 10     mov         dword ptr ds:[1000C46Ch],eax
  10003C11: E8 BB 17 00 00     call        100053D1
  10003C16: E8 7F 1A 00 00     call        1000569A
  10003C1B: E8 C1 19 00 00     call        100055E1
  10003C20: E8 02 15 00 00     call        10005127
  10003C25: FF 05 68 C4 00 10  inc         dword ptr ds:[1000C468h]
  10003C2B: EB 3E              jmp         10003C6B
  10003C2D: 33 C9              xor         ecx,ecx
  10003C2F: 3B C1              cmp         eax,ecx
  10003C31: 75 2C              jne         10003C5F
  10003C33: 39 0D 68 C4 00 10  cmp         dword ptr ds:[1000C468h],ecx
  10003C39: 7E BD              jle         10003BF8
  10003C3B: FF 0D 68 C4 00 10  dec         dword ptr ds:[1000C468h]
  10003C41: 39 0D 24 C5 00 10  cmp         dword ptr ds:[1000C524h],ecx
  10003C47: 75 05              jne         10003C4E
  10003C49: E8 17 15 00 00     call        10005165
  10003C4E: E8 3A 19 00 00     call        1000558D
  10003C53: E8 41 16 00 00     call        10005299
  10003C58: E8 B6 02 00 00     call        10003F13
  10003C5D: EB 0C              jmp         10003C6B
  10003C5F: 83 F8 03           cmp         eax,3
  10003C62: 75 07              jne         10003C6B
  10003C64: 51                 push        ecx
  10003C65: E8 C7 16 00 00     call        10005331
  10003C6A: 59                 pop         ecx
  10003C6B: 6A 01              push        1
  10003C6D: 58                 pop         eax
  10003C6E: C2 0C 00           ret         0Ch
  10003C71: 55                 push        ebp
  10003C72: 8B EC              mov         ebp,esp
  10003C74: 53                 push        ebx
  10003C75: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10003C78: 56                 push        esi
  10003C79: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10003C7C: 57                 push        edi
  10003C7D: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  10003C80: 85 F6              test        esi,esi
  10003C82: 75 09              jne         10003C8D
  10003C84: 83 3D 68 C4 00 10  cmp         dword ptr ds:[1000C468h],0
            00
  10003C8B: EB 26              jmp         10003CB3
  10003C8D: 83 FE 01           cmp         esi,1
  10003C90: 74 05              je          10003C97
  10003C92: 83 FE 02           cmp         esi,2
  10003C95: 75 22              jne         10003CB9
  10003C97: A1 40 CB 00 10     mov         eax,dword ptr ds:[1000CB40h]
  10003C9C: 85 C0              test        eax,eax
  10003C9E: 74 09              je          10003CA9
  10003CA0: 57                 push        edi
  10003CA1: 56                 push        esi
  10003CA2: 53                 push        ebx
  10003CA3: FF D0              call        eax
  10003CA5: 85 C0              test        eax,eax
  10003CA7: 74 0C              je          10003CB5
  10003CA9: 57                 push        edi
  10003CAA: 56                 push        esi
  10003CAB: 53                 push        ebx
  10003CAC: E8 E7 FE FF FF     call        10003B98
  10003CB1: 85 C0              test        eax,eax
  10003CB3: 75 04              jne         10003CB9
  10003CB5: 33 C0              xor         eax,eax
  10003CB7: EB 4E              jmp         10003D07
  10003CB9: 57                 push        edi
  10003CBA: 56                 push        esi
  10003CBB: 53                 push        ebx
  10003CBC: E8 58 1D 00 00     call        10005A19
  10003CC1: 83 FE 01           cmp         esi,1
  10003CC4: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  10003CC7: 75 0C              jne         10003CD5
  10003CC9: 85 C0              test        eax,eax
  10003CCB: 75 37              jne         10003D04
  10003CCD: 57                 push        edi
  10003CCE: 50                 push        eax
  10003CCF: 53                 push        ebx
  10003CD0: E8 C3 FE FF FF     call        10003B98
  10003CD5: 85 F6              test        esi,esi
  10003CD7: 74 05              je          10003CDE
  10003CD9: 83 FE 03           cmp         esi,3
  10003CDC: 75 26              jne         10003D04
  10003CDE: 57                 push        edi
  10003CDF: 56                 push        esi
  10003CE0: 53                 push        ebx
  10003CE1: E8 B2 FE FF FF     call        10003B98
  10003CE6: 85 C0              test        eax,eax
  10003CE8: 75 03              jne         10003CED
  10003CEA: 21 45 0C           and         dword ptr [ebp+0Ch],eax
  10003CED: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  10003CF1: 74 11              je          10003D04
  10003CF3: A1 40 CB 00 10     mov         eax,dword ptr ds:[1000CB40h]
  10003CF8: 85 C0              test        eax,eax
  10003CFA: 74 08              je          10003D04
  10003CFC: 57                 push        edi
  10003CFD: 56                 push        esi
  10003CFE: 53                 push        ebx
  10003CFF: FF D0              call        eax
  10003D01: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  10003D04: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10003D07: 5F                 pop         edi
  10003D08: 5E                 pop         esi
  10003D09: 5B                 pop         ebx
  10003D0A: 5D                 pop         ebp
  10003D0B: C2 0C 00           ret         0Ch
  10003D0E: A1 74 C4 00 10     mov         eax,dword ptr ds:[1000C474h]
  10003D13: 83 F8 01           cmp         eax,1
  10003D16: 74 0D              je          10003D25
  10003D18: 85 C0              test        eax,eax
  10003D1A: 75 0E              jne         10003D2A
  10003D1C: 83 3D 78 C4 00 10  cmp         dword ptr ds:[1000C478h],1
            01
  10003D23: 75 05              jne         10003D2A
  10003D25: E8 F5 1C 00 00     call        10005A1F
  10003D2A: FF 74 24 04        push        dword ptr [esp+4]
  10003D2E: E8 25 1D 00 00     call        10005A58
  10003D33: 68 FF 00 00 00     push        0FFh
  10003D38: FF 15 A0 90 00 10  call        dword ptr ds:[100090A0h]    ; "TQ"
  10003D3E: 59                 pop         ecx
  10003D3F: 59                 pop         ecx
  10003D40: C3                 ret
  10003D41: 56                 push        esi
  10003D42: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003D46: 6A 00              push        0
  10003D48: 83 26 00           and         dword ptr [esi],0
  10003D4B: FF 15 38 80 00 10  call        dword ptr ds:[10008038h]    ; KERNEL32.dll!GetModuleHandleA
  10003D51: 66 81 38 4D 5A     cmp         word ptr [eax],5A4Dh
  10003D56: 75 14              jne         10003D6C
  10003D58: 8B 48 3C           mov         ecx,dword ptr [eax+3Ch]
  10003D5B: 85 C9              test        ecx,ecx
  10003D5D: 74 0D              je          10003D6C
  10003D5F: 03 C1              add         eax,ecx
  10003D61: 8A 48 1A           mov         cl,byte ptr [eax+1Ah]
  10003D64: 88 0E              mov         byte ptr [esi],cl
  10003D66: 8A 40 1B           mov         al,byte ptr [eax+1Bh]
  10003D69: 88 46 01           mov         byte ptr [esi+1],al
  10003D6C: 5E                 pop         esi
  10003D6D: C3                 ret
  10003D6E: 55                 push        ebp
  10003D6F: 8B EC              mov         ebp,esp
  10003D71: B8 2C 12 00 00     mov         eax,122Ch
  10003D76: E8 B5 FD FF FF     call        10003B30
  10003D7B: 8D 85 68 FF FF FF  lea         eax,[ebp+FFFFFF68h]
  10003D81: 53                 push        ebx
  10003D82: 50                 push        eax
  10003D83: C7 85 68 FF FF FF  mov         dword ptr [ebp+FFFFFF68h],94h
            94 00 00 00
  10003D8D: FF 15 10 80 00 10  call        dword ptr ds:[10008010h]    ; KERNEL32.dll!GetVersionExA
  10003D93: 85 C0              test        eax,eax
  10003D95: 74 1A              je          10003DB1
  10003D97: 83 BD 78 FF FF FF  cmp         dword ptr [ebp+FFFFFF78h],2
            02
  10003D9E: 75 11              jne         10003DB1
  10003DA0: 83 BD 6C FF FF FF  cmp         dword ptr [ebp+FFFFFF6Ch],5
            05
  10003DA7: 72 08              jb          10003DB1
  10003DA9: 6A 01              push        1
  10003DAB: 58                 pop         eax
  10003DAC: E9 02 01 00 00     jmp         10003EB3
  10003DB1: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  10003DB7: 68 90 10 00 00     push        1090h
  10003DBC: 50                 push        eax
  10003DBD: 68 30 81 00 10     push        10008130h    ; "__MSVCRT_HEAP_SELECT"
  10003DC2: FF 15 40 80 00 10  call        dword ptr ds:[10008040h]    ; KERNEL32.dll!GetEnvironmentVariableA
  10003DC8: 85 C0              test        eax,eax
  10003DCA: 0F 84 D0 00 00 00  je          10003EA0
  10003DD0: 33 DB              xor         ebx,ebx
  10003DD2: 8D 8D D4 ED FF FF  lea         ecx,[ebp+FFFFEDD4h]
  10003DD8: 38 9D D4 ED FF FF  cmp         byte ptr [ebp+FFFFEDD4h],bl
  10003DDE: 74 13              je          10003DF3
  10003DE0: 8A 01              mov         al,byte ptr [ecx]
  10003DE2: 3C 61              cmp         al,61h
  10003DE4: 7C 08              jl          10003DEE
  10003DE6: 3C 7A              cmp         al,7Ah
  10003DE8: 7F 04              jg          10003DEE
  10003DEA: 2C 20              sub         al,20h
  10003DEC: 88 01              mov         byte ptr [ecx],al
  10003DEE: 41                 inc         ecx
  10003DEF: 38 19              cmp         byte ptr [ecx],bl
  10003DF1: 75 ED              jne         10003DE0
  10003DF3: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  10003DF9: 6A 16              push        16h
  10003DFB: 50                 push        eax
  10003DFC: 68 18 81 00 10     push        10008118h    ; "__GLOBAL_HEAP_SELECTED"
  10003E01: E8 5A FD FF FF     call        10003B60
  10003E06: 83 C4 0C           add         esp,0Ch
  10003E09: 85 C0              test        eax,eax
  10003E0B: 75 08              jne         10003E15
  10003E0D: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  10003E13: EB 49              jmp         10003E5E
  10003E15: 8D 85 64 FE FF FF  lea         eax,[ebp+FFFFFE64h]
  10003E1B: 68 04 01 00 00     push        104h
  10003E20: 50                 push        eax
  10003E21: 53                 push        ebx
  10003E22: FF 15 3C 80 00 10  call        dword ptr ds:[1000803Ch]    ; KERNEL32.dll!GetModuleFileNameA
  10003E28: 38 9D 64 FE FF FF  cmp         byte ptr [ebp+FFFFFE64h],bl
  10003E2E: 8D 8D 64 FE FF FF  lea         ecx,[ebp+FFFFFE64h]
  10003E34: 74 13              je          10003E49
  10003E36: 8A 01              mov         al,byte ptr [ecx]
  10003E38: 3C 61              cmp         al,61h
  10003E3A: 7C 08              jl          10003E44
  10003E3C: 3C 7A              cmp         al,7Ah
  10003E3E: 7F 04              jg          10003E44
  10003E40: 2C 20              sub         al,20h
  10003E42: 88 01              mov         byte ptr [ecx],al
  10003E44: 41                 inc         ecx
  10003E45: 38 19              cmp         byte ptr [ecx],bl
  10003E47: 75 ED              jne         10003E36
  10003E49: 8D 85 64 FE FF FF  lea         eax,[ebp+FFFFFE64h]
  10003E4F: 50                 push        eax
  10003E50: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  10003E56: 50                 push        eax
  10003E57: E8 44 20 00 00     call        10005EA0
  10003E5C: 59                 pop         ecx
  10003E5D: 59                 pop         ecx
  10003E5E: 3B C3              cmp         eax,ebx
  10003E60: 74 3E              je          10003EA0
  10003E62: 6A 2C              push        2Ch
  10003E64: 50                 push        eax
  10003E65: E8 76 1F 00 00     call        10005DE0
  10003E6A: 59                 pop         ecx
  10003E6B: 3B C3              cmp         eax,ebx
  10003E6D: 59                 pop         ecx
  10003E6E: 74 30              je          10003EA0
  10003E70: 40                 inc         eax
  10003E71: 8B C8              mov         ecx,eax
  10003E73: 38 18              cmp         byte ptr [eax],bl
  10003E75: 74 0E              je          10003E85
  10003E77: 80 39 3B           cmp         byte ptr [ecx],3Bh
  10003E7A: 75 04              jne         10003E80
  10003E7C: 88 19              mov         byte ptr [ecx],bl
  10003E7E: EB 01              jmp         10003E81
  10003E80: 41                 inc         ecx
  10003E81: 38 19              cmp         byte ptr [ecx],bl
  10003E83: 75 F2              jne         10003E77
  10003E85: 6A 0A              push        0Ah
  10003E87: 53                 push        ebx
  10003E88: 50                 push        eax
  10003E89: E8 1D 1D 00 00     call        10005BAB
  10003E8E: 83 C4 0C           add         esp,0Ch
  10003E91: 83 F8 02           cmp         eax,2
  10003E94: 74 1D              je          10003EB3
  10003E96: 83 F8 03           cmp         eax,3
  10003E99: 74 18              je          10003EB3
  10003E9B: 83 F8 01           cmp         eax,1
  10003E9E: 74 13              je          10003EB3
  10003EA0: 8D 45 FC           lea         eax,[ebp-4]
  10003EA3: 50                 push        eax
  10003EA4: E8 98 FE FF FF     call        10003D41
  10003EA9: 80 7D FC 06        cmp         byte ptr [ebp-4],6
  10003EAD: 59                 pop         ecx
  10003EAE: 1B C0              sbb         eax,eax
  10003EB0: 83 C0 03           add         eax,3
  10003EB3: 5B                 pop         ebx
  10003EB4: C9                 leave
  10003EB5: C3                 ret
  10003EB6: 33 C0              xor         eax,eax
  10003EB8: 6A 00              push        0
  10003EBA: 39 44 24 08        cmp         dword ptr [esp+8],eax
  10003EBE: 68 00 10 00 00     push        1000h
  10003EC3: 0F 94 C0           sete        al
  10003EC6: 50                 push        eax
  10003EC7: FF 15 48 80 00 10  call        dword ptr ds:[10008048h]    ; KERNEL32.dll!HeapCreate
  10003ECD: 85 C0              test        eax,eax
  10003ECF: A3 34 CB 00 10     mov         dword ptr ds:[1000CB34h],eax
  10003ED4: 74 36              je          10003F0C
  10003ED6: E8 93 FE FF FF     call        10003D6E
  10003EDB: 83 F8 03           cmp         eax,3
  10003EDE: A3 38 CB 00 10     mov         dword ptr ds:[1000CB38h],eax
  10003EE3: 75 0D              jne         10003EF2
  10003EE5: 68 F8 03 00 00     push        3F8h
  10003EEA: E8 CC 00 00 00     call        10003FBB
  10003EEF: 59                 pop         ecx
  10003EF0: EB 0A              jmp         10003EFC
  10003EF2: 83 F8 02           cmp         eax,2
  10003EF5: 75 18              jne         10003F0F
  10003EF7: E8 10 09 00 00     call        1000480C
  10003EFC: 85 C0              test        eax,eax
  10003EFE: 75 0F              jne         10003F0F
  10003F00: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10003F06: FF 15 44 80 00 10  call        dword ptr ds:[10008044h]    ; KERNEL32.dll!HeapDestroy
  10003F0C: 33 C0              xor         eax,eax
  10003F0E: C3                 ret
  10003F0F: 6A 01              push        1
  10003F11: 58                 pop         eax
  10003F12: C3                 ret
  10003F13: A1 38 CB 00 10     mov         eax,dword ptr ds:[1000CB38h]
  10003F18: 56                 push        esi
  10003F19: 83 F8 03           cmp         eax,3
  10003F1C: 57                 push        edi
  10003F1D: 75 66              jne         10003F85
  10003F1F: 53                 push        ebx
  10003F20: 33 DB              xor         ebx,ebx
  10003F22: 39 1D 28 CB 00 10  cmp         dword ptr ds:[1000CB28h],ebx
  10003F28: 55                 push        ebp
  10003F29: 8B 2D 28 80 00 10  mov         ebp,dword ptr ds:[10008028h]    ; KERNEL32.dll!HeapFree
  10003F2F: 7E 40              jle         10003F71
  10003F31: A1 2C CB 00 10     mov         eax,dword ptr ds:[1000CB2Ch]
  10003F36: 8B 3D 4C 80 00 10  mov         edi,dword ptr ds:[1000804Ch]    ; KERNEL32.dll!VirtualFree
  10003F3C: 8D 70 0C           lea         esi,[eax+0Ch]
  10003F3F: 68 00 40 00 00     push        4000h
  10003F44: 68 00 00 10 00     push        100000h
  10003F49: FF 36              push        dword ptr [esi]
  10003F4B: FF D7              call        edi
  10003F4D: 68 00 80 00 00     push        8000h
  10003F52: 6A 00              push        0
  10003F54: FF 36              push        dword ptr [esi]
  10003F56: FF D7              call        edi
  10003F58: FF 76 04           push        dword ptr [esi+4]
  10003F5B: 6A 00              push        0
  10003F5D: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10003F63: FF D5              call        ebp
  10003F65: 83 C6 14           add         esi,14h
  10003F68: 43                 inc         ebx
  10003F69: 3B 1D 28 CB 00 10  cmp         ebx,dword ptr ds:[1000CB28h]
  10003F6F: 7C CE              jl          10003F3F
  10003F71: FF 35 2C CB 00 10  push        dword ptr ds:[1000CB2Ch]
  10003F77: 6A 00              push        0
  10003F79: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10003F7F: FF D5              call        ebp
  10003F81: 5D                 pop         ebp
  10003F82: 5B                 pop         ebx
  10003F83: EB 27              jmp         10003FAC
  10003F85: 83 F8 02           cmp         eax,2
  10003F88: 75 22              jne         10003FAC
  10003F8A: BF A8 90 00 10     mov         edi,100090A8h
  10003F8F: 8B F7              mov         esi,edi
  10003F91: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10003F94: 85 C0              test        eax,eax
  10003F96: 74 0E              je          10003FA6
  10003F98: 68 00 80 00 00     push        8000h
  10003F9D: 6A 00              push        0
  10003F9F: 50                 push        eax
  10003FA0: FF 15 4C 80 00 10  call        dword ptr ds:[1000804Ch]    ; KERNEL32.dll!VirtualFree
  10003FA6: 8B 36              mov         esi,dword ptr [esi]
  10003FA8: 3B F7              cmp         esi,edi
  10003FAA: 75 E5              jne         10003F91
  10003FAC: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10003FB2: FF 15 44 80 00 10  call        dword ptr ds:[10008044h]    ; KERNEL32.dll!HeapDestroy
  10003FB8: 5F                 pop         edi
  10003FB9: 5E                 pop         esi
  10003FBA: C3                 ret
  10003FBB: 68 40 01 00 00     push        140h
  10003FC0: 6A 00              push        0
  10003FC2: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10003FC8: FF 15 2C 80 00 10  call        dword ptr ds:[1000802Ch]    ; KERNEL32.dll!HeapAlloc
  10003FCE: 85 C0              test        eax,eax
  10003FD0: A3 2C CB 00 10     mov         dword ptr ds:[1000CB2Ch],eax
  10003FD5: 75 01              jne         10003FD8
  10003FD7: C3                 ret
  10003FD8: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003FDC: 83 25 24 CB 00 10  and         dword ptr ds:[1000CB24h],0
            00
  10003FE3: 83 25 28 CB 00 10  and         dword ptr ds:[1000CB28h],0
            00
  10003FEA: 6A 01              push        1
  10003FEC: A3 20 CB 00 10     mov         dword ptr ds:[1000CB20h],eax
  10003FF1: 89 0D 30 CB 00 10  mov         dword ptr ds:[1000CB30h],ecx
  10003FF7: C7 05 18 CB 00 10  mov         dword ptr ds:[1000CB18h],10h
            10 00 00 00
  10004001: 58                 pop         eax
  10004002: C3                 ret
  10004003: A1 28 CB 00 10     mov         eax,dword ptr ds:[1000CB28h]
  10004008: 8D 0C 80           lea         ecx,[eax+eax*4]
  1000400B: A1 2C CB 00 10     mov         eax,dword ptr ds:[1000CB2Ch]
  10004010: 8D 0C 88           lea         ecx,[eax+ecx*4]
  10004013: 3B C1              cmp         eax,ecx
  10004015: 73 14              jae         1000402B
  10004017: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1000401B: 2B 50 0C           sub         edx,dword ptr [eax+0Ch]
  1000401E: 81 FA 00 00 10 00  cmp         edx,100000h
  10004024: 72 07              jb          1000402D
  10004026: 83 C0 14           add         eax,14h
  10004029: EB E8              jmp         10004013
  1000402B: 33 C0              xor         eax,eax
  1000402D: C3                 ret
  1000402E: 55                 push        ebp
  1000402F: 8B EC              mov         ebp,esp
  10004031: 83 EC 10           sub         esp,10h
  10004034: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10004037: 53                 push        ebx
  10004038: 56                 push        esi
  10004039: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000403C: 8B 41 10           mov         eax,dword ptr [ecx+10h]
  1000403F: 57                 push        edi
  10004040: 8B FE              mov         edi,esi
  10004042: 83 C6 FC           add         esi,0FFFFFFFCh
  10004045: 2B 79 0C           sub         edi,dword ptr [ecx+0Ch]
  10004048: C1 EF 0F           shr         edi,0Fh
  1000404B: 8B CF              mov         ecx,edi
  1000404D: 69 C9 04 02 00 00  imul        ecx,ecx,204h
  10004053: 8D 8C 01 44 01 00  lea         ecx,[ecx+eax+00000144h]
            00
  1000405A: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  1000405D: 8B 0E              mov         ecx,dword ptr [esi]
  1000405F: 49                 dec         ecx
  10004060: F6 C1 01           test        cl,1
  10004063: 89 4D FC           mov         dword ptr [ebp-4],ecx
  10004066: 0F 85 E6 02 00 00  jne         10004352
  1000406C: 8B 14 31           mov         edx,dword ptr [ecx+esi]
  1000406F: 8D 1C 31           lea         ebx,[ecx+esi]
  10004072: 89 55 F4           mov         dword ptr [ebp-0Ch],edx
  10004075: 8B 56 FC           mov         edx,dword ptr [esi-4]
  10004078: 89 55 F8           mov         dword ptr [ebp-8],edx
  1000407B: 8B 55 F4           mov         edx,dword ptr [ebp-0Ch]
  1000407E: F6 C2 01           test        dl,1
  10004081: 89 5D 0C           mov         dword ptr [ebp+0Ch],ebx
  10004084: 75 7E              jne         10004104
  10004086: C1 FA 04           sar         edx,4
  10004089: 4A                 dec         edx
  1000408A: 83 FA 3F           cmp         edx,3Fh
  1000408D: 76 03              jbe         10004092
  1000408F: 6A 3F              push        3Fh
  10004091: 5A                 pop         edx
  10004092: 8B 4B 04           mov         ecx,dword ptr [ebx+4]
  10004095: 3B 4B 08           cmp         ecx,dword ptr [ebx+8]
  10004098: 75 4C              jne         100040E6
  1000409A: 83 FA 20           cmp         edx,20h
  1000409D: 73 1E              jae         100040BD
  1000409F: BB 00 00 00 80     mov         ebx,80000000h
  100040A4: 8B CA              mov         ecx,edx
  100040A6: D3 EB              shr         ebx,cl
  100040A8: 8D 4C 02 04        lea         ecx,[edx+eax+4]
  100040AC: F7 D3              not         ebx
  100040AE: 21 5C B8 44        and         dword ptr [eax+edi*4+44h],ebx
  100040B2: FE 09              dec         byte ptr [ecx]
  100040B4: 75 28              jne         100040DE
  100040B6: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  100040B9: 21 19              and         dword ptr [ecx],ebx
  100040BB: EB 21              jmp         100040DE
  100040BD: 8D 4A E0           lea         ecx,[edx-20h]
  100040C0: BB 00 00 00 80     mov         ebx,80000000h
  100040C5: D3 EB              shr         ebx,cl
  100040C7: 8D 4C 02 04        lea         ecx,[edx+eax+4]
  100040CB: F7 D3              not         ebx
  100040CD: 21 9C B8 C4 00 00  and         dword ptr [eax+edi*4+000000C4h],ebx
            00
  100040D4: FE 09              dec         byte ptr [ecx]
  100040D6: 75 06              jne         100040DE
  100040D8: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  100040DB: 21 59 04           and         dword ptr [ecx+4],ebx
  100040DE: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  100040E1: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  100040E4: EB 03              jmp         100040E9
  100040E6: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  100040E9: 8B 53 08           mov         edx,dword ptr [ebx+8]
  100040EC: 8B 5B 04           mov         ebx,dword ptr [ebx+4]
  100040EF: 03 4D F4           add         ecx,dword ptr [ebp-0Ch]
  100040F2: 89 5A 04           mov         dword ptr [edx+4],ebx
  100040F5: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  100040F8: 89 4D FC           mov         dword ptr [ebp-4],ecx
  100040FB: 8B 5A 04           mov         ebx,dword ptr [edx+4]
  100040FE: 8B 52 08           mov         edx,dword ptr [edx+8]
  10004101: 89 53 08           mov         dword ptr [ebx+8],edx
  10004104: 8B D1              mov         edx,ecx
  10004106: C1 FA 04           sar         edx,4
  10004109: 4A                 dec         edx
  1000410A: 83 FA 3F           cmp         edx,3Fh
  1000410D: 76 03              jbe         10004112
  1000410F: 6A 3F              push        3Fh
  10004111: 5A                 pop         edx
  10004112: 8B 5D F8           mov         ebx,dword ptr [ebp-8]
  10004115: 83 E3 01           and         ebx,1
  10004118: 89 5D F4           mov         dword ptr [ebp-0Ch],ebx
  1000411B: 0F 85 94 00 00 00  jne         100041B5
  10004121: 2B 75 F8           sub         esi,dword ptr [ebp-8]
  10004124: 8B 5D F8           mov         ebx,dword ptr [ebp-8]
  10004127: C1 FB 04           sar         ebx,4
  1000412A: 6A 3F              push        3Fh
  1000412C: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000412F: 4B                 dec         ebx
  10004130: 5E                 pop         esi
  10004131: 3B DE              cmp         ebx,esi
  10004133: 76 02              jbe         10004137
  10004135: 8B DE              mov         ebx,esi
  10004137: 03 4D F8           add         ecx,dword ptr [ebp-8]
  1000413A: 8B D1              mov         edx,ecx
  1000413C: 89 4D FC           mov         dword ptr [ebp-4],ecx
  1000413F: C1 FA 04           sar         edx,4
  10004142: 4A                 dec         edx
  10004143: 3B D6              cmp         edx,esi
  10004145: 76 02              jbe         10004149
  10004147: 8B D6              mov         edx,esi
  10004149: 3B DA              cmp         ebx,edx
  1000414B: 74 63              je          100041B0
  1000414D: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  10004150: 8B 71 04           mov         esi,dword ptr [ecx+4]
  10004153: 3B 71 08           cmp         esi,dword ptr [ecx+8]
  10004156: 75 40              jne         10004198
  10004158: 83 FB 20           cmp         ebx,20h
  1000415B: 73 1C              jae         10004179
  1000415D: BE 00 00 00 80     mov         esi,80000000h
  10004162: 8B CB              mov         ecx,ebx
  10004164: D3 EE              shr         esi,cl
  10004166: F7 D6              not         esi
  10004168: 21 74 B8 44        and         dword ptr [eax+edi*4+44h],esi
  1000416C: FE 4C 03 04        dec         byte ptr [ebx+eax+4]
  10004170: 75 26              jne         10004198
  10004172: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10004175: 21 31              and         dword ptr [ecx],esi
  10004177: EB 1F              jmp         10004198
  10004179: 8D 4B E0           lea         ecx,[ebx-20h]
  1000417C: BE 00 00 00 80     mov         esi,80000000h
  10004181: D3 EE              shr         esi,cl
  10004183: F7 D6              not         esi
  10004185: 21 B4 B8 C4 00 00  and         dword ptr [eax+edi*4+000000C4h],esi
            00
  1000418C: FE 4C 03 04        dec         byte ptr [ebx+eax+4]
  10004190: 75 06              jne         10004198
  10004192: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10004195: 21 71 04           and         dword ptr [ecx+4],esi
  10004198: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1000419B: 8B 71 08           mov         esi,dword ptr [ecx+8]
  1000419E: 8B 49 04           mov         ecx,dword ptr [ecx+4]
  100041A1: 89 4E 04           mov         dword ptr [esi+4],ecx
  100041A4: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  100041A7: 8B 71 04           mov         esi,dword ptr [ecx+4]
  100041AA: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  100041AD: 89 4E 08           mov         dword ptr [esi+8],ecx
  100041B0: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  100041B3: EB 03              jmp         100041B8
  100041B5: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  100041B8: 83 7D F4 00        cmp         dword ptr [ebp-0Ch],0
  100041BC: 75 08              jne         100041C6
  100041BE: 3B DA              cmp         ebx,edx
  100041C0: 0F 84 81 00 00 00  je          10004247
  100041C6: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  100041C9: 8B 5C D1 04        mov         ebx,dword ptr [ecx+edx*8+4]
  100041CD: 8D 0C D1           lea         ecx,[ecx+edx*8]
  100041D0: 89 5E 04           mov         dword ptr [esi+4],ebx
  100041D3: 89 4E 08           mov         dword ptr [esi+8],ecx
  100041D6: 89 71 04           mov         dword ptr [ecx+4],esi
  100041D9: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100041DC: 89 71 08           mov         dword ptr [ecx+8],esi
  100041DF: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100041E2: 3B 4E 08           cmp         ecx,dword ptr [esi+8]
  100041E5: 75 60              jne         10004247
  100041E7: 8A 4C 02 04        mov         cl,byte ptr [edx+eax+4]
  100041EB: 83 FA 20           cmp         edx,20h
  100041EE: 88 4D 0F           mov         byte ptr [ebp+0Fh],cl
  100041F1: FE C1              inc         cl
  100041F3: 88 4C 02 04        mov         byte ptr [edx+eax+4],cl
  100041F7: 73 25              jae         1000421E
  100041F9: 80 7D 0F 00        cmp         byte ptr [ebp+0Fh],0
  100041FD: 75 0E              jne         1000420D
  100041FF: BB 00 00 00 80     mov         ebx,80000000h
  10004204: 8B CA              mov         ecx,edx
  10004206: D3 EB              shr         ebx,cl
  10004208: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000420B: 09 19              or          dword ptr [ecx],ebx
  1000420D: BB 00 00 00 80     mov         ebx,80000000h
  10004212: 8B CA              mov         ecx,edx
  10004214: D3 EB              shr         ebx,cl
  10004216: 8D 44 B8 44        lea         eax,[eax+edi*4+44h]
  1000421A: 09 18              or          dword ptr [eax],ebx
  1000421C: EB 29              jmp         10004247
  1000421E: 80 7D 0F 00        cmp         byte ptr [ebp+0Fh],0
  10004222: 75 10              jne         10004234
  10004224: 8D 4A E0           lea         ecx,[edx-20h]
  10004227: BB 00 00 00 80     mov         ebx,80000000h
  1000422C: D3 EB              shr         ebx,cl
  1000422E: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10004231: 09 59 04           or          dword ptr [ecx+4],ebx
  10004234: 8D 4A E0           lea         ecx,[edx-20h]
  10004237: BA 00 00 00 80     mov         edx,80000000h
  1000423C: D3 EA              shr         edx,cl
  1000423E: 8D 84 B8 C4 00 00  lea         eax,[eax+edi*4+000000C4h]
            00
  10004245: 09 10              or          dword ptr [eax],edx
  10004247: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1000424A: 89 06              mov         dword ptr [esi],eax
  1000424C: 89 44 30 FC        mov         dword ptr [eax+esi-4],eax
  10004250: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  10004253: FF 08              dec         dword ptr [eax]
  10004255: 0F 85 F7 00 00 00  jne         10004352
  1000425B: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  10004260: 85 C0              test        eax,eax
  10004262: 0F 84 DC 00 00 00  je          10004344
  10004268: 8B 0D 1C CB 00 10  mov         ecx,dword ptr ds:[1000CB1Ch]
  1000426E: 8B 35 4C 80 00 10  mov         esi,dword ptr ds:[1000804Ch]    ; KERNEL32.dll!VirtualFree
  10004274: C1 E1 0F           shl         ecx,0Fh
  10004277: 03 48 0C           add         ecx,dword ptr [eax+0Ch]
  1000427A: BB 00 80 00 00     mov         ebx,8000h
  1000427F: 68 00 40 00 00     push        4000h
  10004284: 53                 push        ebx
  10004285: 51                 push        ecx
  10004286: FF D6              call        esi
  10004288: 8B 0D 1C CB 00 10  mov         ecx,dword ptr ds:[1000CB1Ch]
  1000428E: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  10004293: BA 00 00 00 80     mov         edx,80000000h
  10004298: D3 EA              shr         edx,cl
  1000429A: 09 50 08           or          dword ptr [eax+8],edx
  1000429D: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  100042A2: 8B 0D 1C CB 00 10  mov         ecx,dword ptr ds:[1000CB1Ch]
  100042A8: 8B 40 10           mov         eax,dword ptr [eax+10h]
  100042AB: 83 A4 88 C4 00 00  and         dword ptr [eax+ecx*4+000000C4h],0
            00 00
  100042B3: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  100042B8: 8B 40 10           mov         eax,dword ptr [eax+10h]
  100042BB: FE 48 43           dec         byte ptr [eax+43h]
  100042BE: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  100042C3: 8B 48 10           mov         ecx,dword ptr [eax+10h]
  100042C6: 80 79 43 00        cmp         byte ptr [ecx+43h],0
  100042CA: 75 09              jne         100042D5
  100042CC: 83 60 04 FE        and         dword ptr [eax+4],0FFFFFFFEh
  100042D0: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  100042D5: 83 78 08 FF        cmp         dword ptr [eax+8],0FFFFFFFFh
  100042D9: 75 69              jne         10004344
  100042DB: 53                 push        ebx
  100042DC: 6A 00              push        0
  100042DE: FF 70 0C           push        dword ptr [eax+0Ch]
  100042E1: FF D6              call        esi
  100042E3: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  100042E8: FF 70 10           push        dword ptr [eax+10h]
  100042EB: 6A 00              push        0
  100042ED: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  100042F3: FF 15 28 80 00 10  call        dword ptr ds:[10008028h]    ; KERNEL32.dll!HeapFree
  100042F9: A1 28 CB 00 10     mov         eax,dword ptr ds:[1000CB28h]
  100042FE: 8B 15 2C CB 00 10  mov         edx,dword ptr ds:[1000CB2Ch]
  10004304: 8D 04 80           lea         eax,[eax+eax*4]
  10004307: C1 E0 02           shl         eax,2
  1000430A: 8B C8              mov         ecx,eax
  1000430C: A1 24 CB 00 10     mov         eax,dword ptr ds:[1000CB24h]
  10004311: 2B C8              sub         ecx,eax
  10004313: 8D 4C 11 EC        lea         ecx,[ecx+edx-14h]
  10004317: 51                 push        ecx
  10004318: 8D 48 14           lea         ecx,[eax+14h]
  1000431B: 51                 push        ecx
  1000431C: 50                 push        eax
  1000431D: E8 FE 1B 00 00     call        10005F20
  10004322: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10004325: 83 C4 0C           add         esp,0Ch
  10004328: FF 0D 28 CB 00 10  dec         dword ptr ds:[1000CB28h]
  1000432E: 3B 05 24 CB 00 10  cmp         eax,dword ptr ds:[1000CB24h]
  10004334: 76 04              jbe         1000433A
  10004336: 83 6D 08 14        sub         dword ptr [ebp+8],14h
  1000433A: A1 2C CB 00 10     mov         eax,dword ptr ds:[1000CB2Ch]
  1000433F: A3 20 CB 00 10     mov         dword ptr ds:[1000CB20h],eax
  10004344: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10004347: 89 3D 1C CB 00 10  mov         dword ptr ds:[1000CB1Ch],edi
  1000434D: A3 24 CB 00 10     mov         dword ptr ds:[1000CB24h],eax
  10004352: 5F                 pop         edi
  10004353: 5E                 pop         esi
  10004354: 5B                 pop         ebx
  10004355: C9                 leave
  10004356: C3                 ret
  10004357: 55                 push        ebp
  10004358: 8B EC              mov         ebp,esp
  1000435A: 83 EC 14           sub         esp,14h
  1000435D: A1 28 CB 00 10     mov         eax,dword ptr ds:[1000CB28h]
  10004362: 8B 15 2C CB 00 10  mov         edx,dword ptr ds:[1000CB2Ch]
  10004368: 53                 push        ebx
  10004369: 56                 push        esi
  1000436A: 8D 04 80           lea         eax,[eax+eax*4]
  1000436D: 57                 push        edi
  1000436E: 8D 3C 82           lea         edi,[edx+eax*4]
  10004371: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10004374: 89 7D FC           mov         dword ptr [ebp-4],edi
  10004377: 8D 48 17           lea         ecx,[eax+17h]
  1000437A: 83 E1 F0           and         ecx,0FFFFFFF0h
  1000437D: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  10004380: C1 F9 04           sar         ecx,4
  10004383: 49                 dec         ecx
  10004384: 83 F9 20           cmp         ecx,20h
  10004387: 7D 0E              jge         10004397
  10004389: 83 CE FF           or          esi,0FFFFFFFFh
  1000438C: D3 EE              shr         esi,cl
  1000438E: 83 4D F8 FF        or          dword ptr [ebp-8],0FFFFFFFFh
  10004392: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  10004395: EB 10              jmp         100043A7
  10004397: 83 C1 E0           add         ecx,0FFFFFFE0h
  1000439A: 83 C8 FF           or          eax,0FFFFFFFFh
  1000439D: 33 F6              xor         esi,esi
  1000439F: D3 E8              shr         eax,cl
  100043A1: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  100043A4: 89 45 F8           mov         dword ptr [ebp-8],eax
  100043A7: A1 20 CB 00 10     mov         eax,dword ptr ds:[1000CB20h]
  100043AC: 8B D8              mov         ebx,eax
  100043AE: 3B DF              cmp         ebx,edi
  100043B0: 89 5D 08           mov         dword ptr [ebp+8],ebx
  100043B3: 73 19              jae         100043CE
  100043B5: 8B 4B 04           mov         ecx,dword ptr [ebx+4]
  100043B8: 8B 3B              mov         edi,dword ptr [ebx]
  100043BA: 23 4D F8           and         ecx,dword ptr [ebp-8]
  100043BD: 23 FE              and         edi,esi
  100043BF: 0B CF              or          ecx,edi
  100043C1: 75 0B              jne         100043CE
  100043C3: 83 C3 14           add         ebx,14h
  100043C6: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  100043C9: 89 5D 08           mov         dword ptr [ebp+8],ebx
  100043CC: 72 E7              jb          100043B5
  100043CE: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  100043D1: 75 79              jne         1000444C
  100043D3: 8B DA              mov         ebx,edx
  100043D5: 3B D8              cmp         ebx,eax
  100043D7: 89 5D 08           mov         dword ptr [ebp+8],ebx
  100043DA: 73 15              jae         100043F1
  100043DC: 8B 4B 04           mov         ecx,dword ptr [ebx+4]
  100043DF: 8B 3B              mov         edi,dword ptr [ebx]
  100043E1: 23 4D F8           and         ecx,dword ptr [ebp-8]
  100043E4: 23 FE              and         edi,esi
  100043E6: 0B CF              or          ecx,edi
  100043E8: 75 05              jne         100043EF
  100043EA: 83 C3 14           add         ebx,14h
  100043ED: EB E6              jmp         100043D5
  100043EF: 3B D8              cmp         ebx,eax
  100043F1: 75 59              jne         1000444C
  100043F3: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  100043F6: 73 11              jae         10004409
  100043F8: 83 7B 08 00        cmp         dword ptr [ebx+8],0
  100043FC: 75 08              jne         10004406
  100043FE: 83 C3 14           add         ebx,14h
  10004401: 89 5D 08           mov         dword ptr [ebp+8],ebx
  10004404: EB ED              jmp         100043F3
  10004406: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  10004409: 75 26              jne         10004431
  1000440B: 8B DA              mov         ebx,edx
  1000440D: 3B D8              cmp         ebx,eax
  1000440F: 89 5D 08           mov         dword ptr [ebp+8],ebx
  10004412: 73 0D              jae         10004421
  10004414: 83 7B 08 00        cmp         dword ptr [ebx+8],0
  10004418: 75 05              jne         1000441F
  1000441A: 83 C3 14           add         ebx,14h
  1000441D: EB EE              jmp         1000440D
  1000441F: 3B D8              cmp         ebx,eax
  10004421: 75 0E              jne         10004431
  10004423: E8 38 02 00 00     call        10004660
  10004428: 8B D8              mov         ebx,eax
  1000442A: 85 DB              test        ebx,ebx
  1000442C: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000442F: 74 14              je          10004445
  10004431: 53                 push        ebx
  10004432: E8 DA 02 00 00     call        10004711
  10004437: 59                 pop         ecx
  10004438: 8B 4B 10           mov         ecx,dword ptr [ebx+10h]
  1000443B: 89 01              mov         dword ptr [ecx],eax
  1000443D: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  10004440: 83 38 FF           cmp         dword ptr [eax],0FFFFFFFFh
  10004443: 75 07              jne         1000444C
  10004445: 33 C0              xor         eax,eax
  10004447: E9 0F 02 00 00     jmp         1000465B
  1000444C: 89 1D 20 CB 00 10  mov         dword ptr ds:[1000CB20h],ebx
  10004452: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  10004455: 8B 10              mov         edx,dword ptr [eax]
  10004457: 83 FA FF           cmp         edx,0FFFFFFFFh
  1000445A: 89 55 FC           mov         dword ptr [ebp-4],edx
  1000445D: 74 14              je          10004473
  1000445F: 8B 8C 90 C4 00 00  mov         ecx,dword ptr [eax+edx*4+000000C4h]
            00
  10004466: 8B 7C 90 44        mov         edi,dword ptr [eax+edx*4+44h]
  1000446A: 23 4D F8           and         ecx,dword ptr [ebp-8]
  1000446D: 23 FE              and         edi,esi
  1000446F: 0B CF              or          ecx,edi
  10004471: 75 37              jne         100044AA
  10004473: 8B 90 C4 00 00 00  mov         edx,dword ptr [eax+000000C4h]
  10004479: 8B 70 44           mov         esi,dword ptr [eax+44h]
  1000447C: 23 55 F8           and         edx,dword ptr [ebp-8]
  1000447F: 23 75 F4           and         esi,dword ptr [ebp-0Ch]
  10004482: 83 65 FC 00        and         dword ptr [ebp-4],0
  10004486: 8D 48 44           lea         ecx,[eax+44h]
  10004489: 0B D6              or          edx,esi
  1000448B: 8B 75 F4           mov         esi,dword ptr [ebp-0Ch]
  1000448E: 75 17              jne         100044A7
  10004490: 8B 91 84 00 00 00  mov         edx,dword ptr [ecx+00000084h]
  10004496: FF 45 FC           inc         dword ptr [ebp-4]
  10004499: 23 55 F8           and         edx,dword ptr [ebp-8]
  1000449C: 83 C1 04           add         ecx,4
  1000449F: 8B FE              mov         edi,esi
  100044A1: 23 39              and         edi,dword ptr [ecx]
  100044A3: 0B D7              or          edx,edi
  100044A5: 74 E9              je          10004490
  100044A7: 8B 55 FC           mov         edx,dword ptr [ebp-4]
  100044AA: 8B CA              mov         ecx,edx
  100044AC: 33 FF              xor         edi,edi
  100044AE: 69 C9 04 02 00 00  imul        ecx,ecx,204h
  100044B4: 8D 8C 01 44 01 00  lea         ecx,[ecx+eax+00000144h]
            00
  100044BB: 89 4D F4           mov         dword ptr [ebp-0Ch],ecx
  100044BE: 8B 4C 90 44        mov         ecx,dword ptr [eax+edx*4+44h]
  100044C2: 23 CE              and         ecx,esi
  100044C4: 75 0D              jne         100044D3
  100044C6: 8B 8C 90 C4 00 00  mov         ecx,dword ptr [eax+edx*4+000000C4h]
            00
  100044CD: 6A 20              push        20h
  100044CF: 23 4D F8           and         ecx,dword ptr [ebp-8]
  100044D2: 5F                 pop         edi
  100044D3: 85 C9              test        ecx,ecx
  100044D5: 7C 05              jl          100044DC
  100044D7: D1 E1              shl         ecx,1
  100044D9: 47                 inc         edi
  100044DA: EB F7              jmp         100044D3
  100044DC: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  100044DF: 8B 54 F9 04        mov         edx,dword ptr [ecx+edi*8+4]
  100044E3: 8B 0A              mov         ecx,dword ptr [edx]
  100044E5: 2B 4D F0           sub         ecx,dword ptr [ebp-10h]
  100044E8: 8B F1              mov         esi,ecx
  100044EA: 89 4D F8           mov         dword ptr [ebp-8],ecx
  100044ED: C1 FE 04           sar         esi,4
  100044F0: 4E                 dec         esi
  100044F1: 83 FE 3F           cmp         esi,3Fh
  100044F4: 7E 03              jle         100044F9
  100044F6: 6A 3F              push        3Fh
  100044F8: 5E                 pop         esi
  100044F9: 3B F7              cmp         esi,edi
  100044FB: 0F 84 0D 01 00 00  je          1000460E
  10004501: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  10004504: 3B 4A 08           cmp         ecx,dword ptr [edx+8]
  10004507: 75 61              jne         1000456A
  10004509: 83 FF 20           cmp         edi,20h
  1000450C: 7D 2B              jge         10004539
  1000450E: BB 00 00 00 80     mov         ebx,80000000h
  10004513: 8B CF              mov         ecx,edi
  10004515: D3 EB              shr         ebx,cl
  10004517: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000451A: 8D 7C 38 04        lea         edi,[eax+edi+4]
  1000451E: F7 D3              not         ebx
  10004520: 89 5D EC           mov         dword ptr [ebp-14h],ebx
  10004523: 23 5C 88 44        and         ebx,dword ptr [eax+ecx*4+44h]
  10004527: 89 5C 88 44        mov         dword ptr [eax+ecx*4+44h],ebx
  1000452B: FE 0F              dec         byte ptr [edi]
  1000452D: 75 38              jne         10004567
  1000452F: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10004532: 8B 4D EC           mov         ecx,dword ptr [ebp-14h]
  10004535: 21 0B              and         dword ptr [ebx],ecx
  10004537: EB 31              jmp         1000456A
  10004539: 8D 4F E0           lea         ecx,[edi-20h]
  1000453C: BB 00 00 00 80     mov         ebx,80000000h
  10004541: D3 EB              shr         ebx,cl
  10004543: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  10004546: 8D 7C 38 04        lea         edi,[eax+edi+4]
  1000454A: 8D 8C 88 C4 00 00  lea         ecx,[eax+ecx*4+000000C4h]
            00
  10004551: F7 D3              not         ebx
  10004553: 21 19              and         dword ptr [ecx],ebx
  10004555: FE 0F              dec         byte ptr [edi]
  10004557: 89 5D EC           mov         dword ptr [ebp-14h],ebx
  1000455A: 75 0B              jne         10004567
  1000455C: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000455F: 8B 4D EC           mov         ecx,dword ptr [ebp-14h]
  10004562: 21 4B 04           and         dword ptr [ebx+4],ecx
  10004565: EB 03              jmp         1000456A
  10004567: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000456A: 8B 4A 08           mov         ecx,dword ptr [edx+8]
  1000456D: 8B 7A 04           mov         edi,dword ptr [edx+4]
  10004570: 83 7D F8 00        cmp         dword ptr [ebp-8],0
  10004574: 89 79 04           mov         dword ptr [ecx+4],edi
  10004577: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  1000457A: 8B 7A 08           mov         edi,dword ptr [edx+8]
  1000457D: 89 79 08           mov         dword ptr [ecx+8],edi
  10004580: 0F 84 94 00 00 00  je          1000461A
  10004586: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  10004589: 8B 7C F1 04        mov         edi,dword ptr [ecx+esi*8+4]
  1000458D: 8D 0C F1           lea         ecx,[ecx+esi*8]
  10004590: 89 7A 04           mov         dword ptr [edx+4],edi
  10004593: 89 4A 08           mov         dword ptr [edx+8],ecx
  10004596: 89 51 04           mov         dword ptr [ecx+4],edx
  10004599: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  1000459C: 89 51 08           mov         dword ptr [ecx+8],edx
  1000459F: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  100045A2: 3B 4A 08           cmp         ecx,dword ptr [edx+8]
  100045A5: 75 64              jne         1000460B
  100045A7: 8A 4C 06 04        mov         cl,byte ptr [esi+eax+4]
  100045AB: 83 FE 20           cmp         esi,20h
  100045AE: 88 4D 0B           mov         byte ptr [ebp+0Bh],cl
  100045B1: 7D 29              jge         100045DC
  100045B3: FE C1              inc         cl
  100045B5: 80 7D 0B 00        cmp         byte ptr [ebp+0Bh],0
  100045B9: 88 4C 06 04        mov         byte ptr [esi+eax+4],cl
  100045BD: 75 0B              jne         100045CA
  100045BF: BF 00 00 00 80     mov         edi,80000000h
  100045C4: 8B CE              mov         ecx,esi
  100045C6: D3 EF              shr         edi,cl
  100045C8: 09 3B              or          dword ptr [ebx],edi
  100045CA: BF 00 00 00 80     mov         edi,80000000h
  100045CF: 8B CE              mov         ecx,esi
  100045D1: D3 EF              shr         edi,cl
  100045D3: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  100045D6: 09 7C 88 44        or          dword ptr [eax+ecx*4+44h],edi
  100045DA: EB 2F              jmp         1000460B
  100045DC: FE C1              inc         cl
  100045DE: 80 7D 0B 00        cmp         byte ptr [ebp+0Bh],0
  100045E2: 88 4C 06 04        mov         byte ptr [esi+eax+4],cl
  100045E6: 75 0D              jne         100045F5
  100045E8: 8D 4E E0           lea         ecx,[esi-20h]
  100045EB: BF 00 00 00 80     mov         edi,80000000h
  100045F0: D3 EF              shr         edi,cl
  100045F2: 09 7B 04           or          dword ptr [ebx+4],edi
  100045F5: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  100045F8: 8D BC 88 C4 00 00  lea         edi,[eax+ecx*4+000000C4h]
            00
  100045FF: 8D 4E E0           lea         ecx,[esi-20h]
  10004602: BE 00 00 00 80     mov         esi,80000000h
  10004607: D3 EE              shr         esi,cl
  10004609: 09 37              or          dword ptr [edi],esi
  1000460B: 8B 4D F8           mov         ecx,dword ptr [ebp-8]
  1000460E: 85 C9              test        ecx,ecx
  10004610: 74 0B              je          1000461D
  10004612: 89 0A              mov         dword ptr [edx],ecx
  10004614: 89 4C 11 FC        mov         dword ptr [ecx+edx-4],ecx
  10004618: EB 03              jmp         1000461D
  1000461A: 8B 4D F8           mov         ecx,dword ptr [ebp-8]
  1000461D: 8B 75 F0           mov         esi,dword ptr [ebp-10h]
  10004620: 03 D1              add         edx,ecx
  10004622: 8D 4E 01           lea         ecx,[esi+1]
  10004625: 89 0A              mov         dword ptr [edx],ecx
  10004627: 89 4C 32 FC        mov         dword ptr [edx+esi-4],ecx
  1000462B: 8B 75 F4           mov         esi,dword ptr [ebp-0Ch]
  1000462E: 8B 0E              mov         ecx,dword ptr [esi]
  10004630: 85 C9              test        ecx,ecx
  10004632: 8D 79 01           lea         edi,[ecx+1]
  10004635: 89 3E              mov         dword ptr [esi],edi
  10004637: 75 1A              jne         10004653
  10004639: 3B 1D 24 CB 00 10  cmp         ebx,dword ptr ds:[1000CB24h]
  1000463F: 75 12              jne         10004653
  10004641: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  10004644: 3B 0D 1C CB 00 10  cmp         ecx,dword ptr ds:[1000CB1Ch]
  1000464A: 75 07              jne         10004653
  1000464C: 83 25 24 CB 00 10  and         dword ptr ds:[1000CB24h],0
            00
  10004653: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  10004656: 89 08              mov         dword ptr [eax],ecx
  10004658: 8D 42 04           lea         eax,[edx+4]
  1000465B: 5F                 pop         edi
  1000465C: 5E                 pop         esi
  1000465D: 5B                 pop         ebx
  1000465E: C9                 leave
  1000465F: C3                 ret
  10004660: A1 28 CB 00 10     mov         eax,dword ptr ds:[1000CB28h]
  10004665: 8B 0D 18 CB 00 10  mov         ecx,dword ptr ds:[1000CB18h]
  1000466B: 56                 push        esi
  1000466C: 57                 push        edi
  1000466D: 33 FF              xor         edi,edi
  1000466F: 3B C1              cmp         eax,ecx
  10004671: 75 30              jne         100046A3
  10004673: 8D 44 89 50        lea         eax,[ecx+ecx*4+50h]
  10004677: C1 E0 02           shl         eax,2
  1000467A: 50                 push        eax
  1000467B: FF 35 2C CB 00 10  push        dword ptr ds:[1000CB2Ch]
  10004681: 57                 push        edi
  10004682: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10004688: FF 15 54 80 00 10  call        dword ptr ds:[10008054h]    ; KERNEL32.dll!HeapReAlloc
  1000468E: 3B C7              cmp         eax,edi
  10004690: 74 61              je          100046F3
  10004692: 83 05 18 CB 00 10  add         dword ptr ds:[1000CB18h],10h
            10
  10004699: A3 2C CB 00 10     mov         dword ptr ds:[1000CB2Ch],eax
  1000469E: A1 28 CB 00 10     mov         eax,dword ptr ds:[1000CB28h]
  100046A3: 8B 0D 2C CB 00 10  mov         ecx,dword ptr ds:[1000CB2Ch]
  100046A9: 68 C4 41 00 00     push        41C4h
  100046AE: 6A 08              push        8
  100046B0: 8D 04 80           lea         eax,[eax+eax*4]
  100046B3: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  100046B9: 8D 34 81           lea         esi,[ecx+eax*4]
  100046BC: FF 15 2C 80 00 10  call        dword ptr ds:[1000802Ch]    ; KERNEL32.dll!HeapAlloc
  100046C2: 3B C7              cmp         eax,edi
  100046C4: 89 46 10           mov         dword ptr [esi+10h],eax
  100046C7: 74 2A              je          100046F3
  100046C9: 6A 04              push        4
  100046CB: 68 00 20 00 00     push        2000h
  100046D0: 68 00 00 10 00     push        100000h
  100046D5: 57                 push        edi
  100046D6: FF 15 50 80 00 10  call        dword ptr ds:[10008050h]    ; KERNEL32.dll!VirtualAlloc
  100046DC: 3B C7              cmp         eax,edi
  100046DE: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  100046E1: 75 14              jne         100046F7
  100046E3: FF 76 10           push        dword ptr [esi+10h]
  100046E6: 57                 push        edi
  100046E7: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  100046ED: FF 15 28 80 00 10  call        dword ptr ds:[10008028h]    ; KERNEL32.dll!HeapFree
  100046F3: 33 C0              xor         eax,eax
  100046F5: EB 17              jmp         1000470E
  100046F7: 83 4E 08 FF        or          dword ptr [esi+8],0FFFFFFFFh
  100046FB: 89 3E              mov         dword ptr [esi],edi
  100046FD: 89 7E 04           mov         dword ptr [esi+4],edi
  10004700: FF 05 28 CB 00 10  inc         dword ptr ds:[1000CB28h]
  10004706: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10004709: 83 08 FF           or          dword ptr [eax],0FFFFFFFFh
  1000470C: 8B C6              mov         eax,esi
  1000470E: 5F                 pop         edi
  1000470F: 5E                 pop         esi
  10004710: C3                 ret
  10004711: 55                 push        ebp
  10004712: 8B EC              mov         ebp,esp
  10004714: 51                 push        ecx
  10004715: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10004718: 53                 push        ebx
  10004719: 56                 push        esi
  1000471A: 57                 push        edi
  1000471B: 8B 71 10           mov         esi,dword ptr [ecx+10h]
  1000471E: 8B 41 08           mov         eax,dword ptr [ecx+8]
  10004721: 33 DB              xor         ebx,ebx
  10004723: 85 C0              test        eax,eax
  10004725: 7C 05              jl          1000472C
  10004727: D1 E0              shl         eax,1
  10004729: 43                 inc         ebx
  1000472A: EB F7              jmp         10004723
  1000472C: 8B C3              mov         eax,ebx
  1000472E: 6A 3F              push        3Fh
  10004730: 69 C0 04 02 00 00  imul        eax,eax,204h
  10004736: 5A                 pop         edx
  10004737: 8D 84 30 44 01 00  lea         eax,[eax+esi+00000144h]
            00
  1000473E: 89 45 FC           mov         dword ptr [ebp-4],eax
  10004741: 89 40 08           mov         dword ptr [eax+8],eax
  10004744: 89 40 04           mov         dword ptr [eax+4],eax
  10004747: 83 C0 08           add         eax,8
  1000474A: 4A                 dec         edx
  1000474B: 75 F4              jne         10004741
  1000474D: 8B FB              mov         edi,ebx
  1000474F: 6A 04              push        4
  10004751: C1 E7 0F           shl         edi,0Fh
  10004754: 03 79 0C           add         edi,dword ptr [ecx+0Ch]
  10004757: 68 00 10 00 00     push        1000h
  1000475C: 68 00 80 00 00     push        8000h
  10004761: 57                 push        edi
  10004762: FF 15 50 80 00 10  call        dword ptr ds:[10008050h]    ; KERNEL32.dll!VirtualAlloc
  10004768: 85 C0              test        eax,eax
  1000476A: 75 08              jne         10004774
  1000476C: 83 C8 FF           or          eax,0FFFFFFFFh
  1000476F: E9 93 00 00 00     jmp         10004807
  10004774: 8D 97 00 70 00 00  lea         edx,[edi+00007000h]
  1000477A: 3B FA              cmp         edi,edx
  1000477C: 77 3C              ja          100047BA
  1000477E: 8D 47 10           lea         eax,[edi+10h]
  10004781: 83 48 F8 FF        or          dword ptr [eax-8],0FFFFFFFFh
  10004785: 83 88 EC 0F 00 00  or          dword ptr [eax+00000FECh],0FFFFFFFFh
            FF
  1000478C: 8D 88 FC 0F 00 00  lea         ecx,[eax+00000FFCh]
  10004792: C7 40 FC F0 0F 00  mov         dword ptr [eax-4],0FF0h
            00
  10004799: 89 08              mov         dword ptr [eax],ecx
  1000479B: 8D 88 FC EF FF FF  lea         ecx,[eax+FFFFEFFCh]
  100047A1: 89 48 04           mov         dword ptr [eax+4],ecx
  100047A4: C7 80 E8 0F 00 00  mov         dword ptr [eax+00000FE8h],0FF0h
            F0 0F 00 00
  100047AE: 05 00 10 00 00     add         eax,1000h
  100047B3: 8D 48 F0           lea         ecx,[eax-10h]
  100047B6: 3B CA              cmp         ecx,edx
  100047B8: 76 C7              jbe         10004781
  100047BA: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  100047BD: 8D 4F 0C           lea         ecx,[edi+0Ch]
  100047C0: 05 F8 01 00 00     add         eax,1F8h
  100047C5: 6A 01              push        1
  100047C7: 5F                 pop         edi
  100047C8: 89 48 04           mov         dword ptr [eax+4],ecx
  100047CB: 89 41 08           mov         dword ptr [ecx+8],eax
  100047CE: 8D 4A 0C           lea         ecx,[edx+0Ch]
  100047D1: 89 48 08           mov         dword ptr [eax+8],ecx
  100047D4: 89 41 04           mov         dword ptr [ecx+4],eax
  100047D7: 83 64 9E 44 00     and         dword ptr [esi+ebx*4+44h],0
  100047DC: 89 BC 9E C4 00 00  mov         dword ptr [esi+ebx*4+000000C4h],edi
            00
  100047E3: 8A 46 43           mov         al,byte ptr [esi+43h]
  100047E6: 8A C8              mov         cl,al
  100047E8: FE C1              inc         cl
  100047EA: 84 C0              test        al,al
  100047EC: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100047EF: 88 4E 43           mov         byte ptr [esi+43h],cl
  100047F2: 75 03              jne         100047F7
  100047F4: 09 78 04           or          dword ptr [eax+4],edi
  100047F7: BA 00 00 00 80     mov         edx,80000000h
  100047FC: 8B CB              mov         ecx,ebx
  100047FE: D3 EA              shr         edx,cl
  10004800: F7 D2              not         edx
  10004802: 21 50 08           and         dword ptr [eax+8],edx
  10004805: 8B C3              mov         eax,ebx
  10004807: 5F                 pop         edi
  10004808: 5E                 pop         esi
  10004809: 5B                 pop         ebx
  1000480A: C9                 leave
  1000480B: C3                 ret
  1000480C: 83 3D B8 90 00 10  cmp         dword ptr ds:[100090B8h],0FFFFFFFFh
            FF
  10004813: 53                 push        ebx
  10004814: 55                 push        ebp
  10004815: 56                 push        esi
  10004816: 57                 push        edi
  10004817: 75 07              jne         10004820
  10004819: BE A8 90 00 10     mov         esi,100090A8h
  1000481E: EB 1D              jmp         1000483D
  10004820: 68 20 20 00 00     push        2020h
  10004825: 6A 00              push        0
  10004827: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  1000482D: FF 15 2C 80 00 10  call        dword ptr ds:[1000802Ch]    ; KERNEL32.dll!HeapAlloc
  10004833: 8B F0              mov         esi,eax
  10004835: 85 F6              test        esi,esi
  10004837: 0F 84 0C 01 00 00  je          10004949
  1000483D: 8B 2D 50 80 00 10  mov         ebp,dword ptr ds:[10008050h]    ; KERNEL32.dll!VirtualAlloc
  10004843: 6A 04              push        4
  10004845: 68 00 20 00 00     push        2000h
  1000484A: 68 00 00 40 00     push        400000h
  1000484F: 6A 00              push        0
  10004851: FF D5              call        ebp
  10004853: 8B F8              mov         edi,eax
  10004855: 85 FF              test        edi,edi
  10004857: 0F 84 D5 00 00 00  je          10004932
  1000485D: 6A 04              push        4
  1000485F: BB 00 00 01 00     mov         ebx,10000h
  10004864: 68 00 10 00 00     push        1000h
  10004869: 53                 push        ebx
  1000486A: 57                 push        edi
  1000486B: FF D5              call        ebp
  1000486D: 85 C0              test        eax,eax
  1000486F: 0F 84 AF 00 00 00  je          10004924
  10004875: B8 A8 90 00 10     mov         eax,100090A8h
  1000487A: 3B F0              cmp         esi,eax
  1000487C: 75 1E              jne         1000489C
  1000487E: 83 3D A8 90 00 10  cmp         dword ptr ds:[100090A8h],0
            00
  10004885: 75 05              jne         1000488C
  10004887: A3 A8 90 00 10     mov         dword ptr ds:[100090A8h],eax
  1000488C: 83 3D AC 90 00 10  cmp         dword ptr ds:[100090ACh],0
            00
  10004893: 75 1C              jne         100048B1
  10004895: A3 AC 90 00 10     mov         dword ptr ds:[100090ACh],eax
  1000489A: EB 15              jmp         100048B1
  1000489C: 89 06              mov         dword ptr [esi],eax
  1000489E: A1 AC 90 00 10     mov         eax,dword ptr ds:[100090ACh]
  100048A3: 89 46 04           mov         dword ptr [esi+4],eax
  100048A6: 89 35 AC 90 00 10  mov         dword ptr ds:[100090ACh],esi
  100048AC: 8B 46 04           mov         eax,dword ptr [esi+4]
  100048AF: 89 30              mov         dword ptr [eax],esi
  100048B1: 8D 87 00 00 40 00  lea         eax,[edi+00400000h]
  100048B7: 8D 8E 98 00 00 00  lea         ecx,[esi+00000098h]
  100048BD: 89 46 14           mov         dword ptr [esi+14h],eax
  100048C0: 8D 46 18           lea         eax,[esi+18h]
  100048C3: 89 4E 0C           mov         dword ptr [esi+0Ch],ecx
  100048C6: 89 7E 10           mov         dword ptr [esi+10h],edi
  100048C9: 89 46 08           mov         dword ptr [esi+8],eax
  100048CC: 33 ED              xor         ebp,ebp
  100048CE: B9 F1 00 00 00     mov         ecx,0F1h
  100048D3: 33 D2              xor         edx,edx
  100048D5: 83 FD 10           cmp         ebp,10h
  100048D8: 0F 9D C2           setge       dl
  100048DB: 4A                 dec         edx
  100048DC: 23 D1              and         edx,ecx
  100048DE: 4A                 dec         edx
  100048DF: 45                 inc         ebp
  100048E0: 89 10              mov         dword ptr [eax],edx
  100048E2: 89 48 04           mov         dword ptr [eax+4],ecx
  100048E5: 83 C0 08           add         eax,8
  100048E8: 81 FD 00 04 00 00  cmp         ebp,400h
  100048EE: 7C E3              jl          100048D3
  100048F0: 53                 push        ebx
  100048F1: 6A 00              push        0
  100048F3: 57                 push        edi
  100048F4: E8 67 19 00 00     call        10006260
  100048F9: 83 C4 0C           add         esp,0Ch
  100048FC: 8B 46 10           mov         eax,dword ptr [esi+10h]
  100048FF: 03 C3              add         eax,ebx
  10004901: 3B F8              cmp         edi,eax
  10004903: 73 1B              jae         10004920
  10004905: 80 8F F8 00 00 00  or          byte ptr [edi+000000F8h],0FFh
            FF
  1000490C: 8D 47 08           lea         eax,[edi+8]
  1000490F: 89 07              mov         dword ptr [edi],eax
  10004911: C7 47 04 F0 00 00  mov         dword ptr [edi+4],0F0h
            00
  10004918: 81 C7 00 10 00 00  add         edi,1000h
  1000491E: EB DC              jmp         100048FC
  10004920: 8B C6              mov         eax,esi
  10004922: EB 27              jmp         1000494B
  10004924: 68 00 80 00 00     push        8000h
  10004929: 6A 00              push        0
  1000492B: 57                 push        edi
  1000492C: FF 15 4C 80 00 10  call        dword ptr ds:[1000804Ch]    ; KERNEL32.dll!VirtualFree
  10004932: 81 FE A8 90 00 10  cmp         esi,100090A8h
  10004938: 74 0F              je          10004949
  1000493A: 56                 push        esi
  1000493B: 6A 00              push        0
  1000493D: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10004943: FF 15 28 80 00 10  call        dword ptr ds:[10008028h]    ; KERNEL32.dll!HeapFree
  10004949: 33 C0              xor         eax,eax
  1000494B: 5F                 pop         edi
  1000494C: 5E                 pop         esi
  1000494D: 5D                 pop         ebp
  1000494E: 5B                 pop         ebx
  1000494F: C3                 ret
  10004950: 56                 push        esi
  10004951: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10004955: 68 00 80 00 00     push        8000h
  1000495A: 6A 00              push        0
  1000495C: FF 76 10           push        dword ptr [esi+10h]
  1000495F: FF 15 4C 80 00 10  call        dword ptr ds:[1000804Ch]    ; KERNEL32.dll!VirtualFree
  10004965: 39 35 C8 B0 00 10  cmp         dword ptr ds:[1000B0C8h],esi
  1000496B: 75 08              jne         10004975
  1000496D: 8B 46 04           mov         eax,dword ptr [esi+4]
  10004970: A3 C8 B0 00 10     mov         dword ptr ds:[1000B0C8h],eax
  10004975: 81 FE A8 90 00 10  cmp         esi,100090A8h
  1000497B: 74 20              je          1000499D
  1000497D: 8B 46 04           mov         eax,dword ptr [esi+4]
  10004980: 8B 0E              mov         ecx,dword ptr [esi]
  10004982: 56                 push        esi
  10004983: 6A 00              push        0
  10004985: 89 08              mov         dword ptr [eax],ecx
  10004987: 8B 06              mov         eax,dword ptr [esi]
  10004989: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000498C: 89 48 04           mov         dword ptr [eax+4],ecx
  1000498F: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  10004995: FF 15 28 80 00 10  call        dword ptr ds:[10008028h]    ; KERNEL32.dll!HeapFree
  1000499B: 5E                 pop         esi
  1000499C: C3                 ret
  1000499D: 83 0D B8 90 00 10  or          dword ptr ds:[100090B8h],0FFFFFFFFh
            FF
  100049A4: 5E                 pop         esi
  100049A5: C3                 ret
  100049A6: 55                 push        ebp
  100049A7: 8B EC              mov         ebp,esp
  100049A9: 51                 push        ecx
  100049AA: 53                 push        ebx
  100049AB: 56                 push        esi
  100049AC: 8B 35 AC 90 00 10  mov         esi,dword ptr ds:[100090ACh]
  100049B2: 57                 push        edi
  100049B3: 83 7E 10 FF        cmp         dword ptr [esi+10h],0FFFFFFFFh
  100049B7: 0F 84 94 00 00 00  je          10004A51
  100049BD: 83 65 FC 00        and         dword ptr [ebp-4],0
  100049C1: 8D BE 10 20 00 00  lea         edi,[esi+00002010h]
  100049C7: BB 00 F0 3F 00     mov         ebx,3FF000h
  100049CC: 81 3F F0 00 00 00  cmp         dword ptr [edi],0F0h
  100049D2: 75 39              jne         10004A0D
  100049D4: 8B C3              mov         eax,ebx
  100049D6: 68 00 40 00 00     push        4000h
  100049DB: 03 46 10           add         eax,dword ptr [esi+10h]
  100049DE: 68 00 10 00 00     push        1000h
  100049E3: 50                 push        eax
  100049E4: FF 15 4C 80 00 10  call        dword ptr ds:[1000804Ch]    ; KERNEL32.dll!VirtualFree
  100049EA: 85 C0              test        eax,eax
  100049EC: 74 1F              je          10004A0D
  100049EE: 83 0F FF           or          dword ptr [edi],0FFFFFFFFh
  100049F1: FF 0D 7C C4 00 10  dec         dword ptr ds:[1000C47Ch]
  100049F7: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  100049FA: 85 C0              test        eax,eax
  100049FC: 74 04              je          10004A02
  100049FE: 3B C7              cmp         eax,edi
  10004A00: 76 03              jbe         10004A05
  10004A02: 89 7E 0C           mov         dword ptr [esi+0Ch],edi
  10004A05: FF 45 FC           inc         dword ptr [ebp-4]
  10004A08: FF 4D 08           dec         dword ptr [ebp+8]
  10004A0B: 74 0D              je          10004A1A
  10004A0D: 81 EB 00 10 00 00  sub         ebx,1000h
  10004A13: 83 EF 08           sub         edi,8
  10004A16: 85 DB              test        ebx,ebx
  10004A18: 7D B2              jge         100049CC
  10004A1A: 83 7D FC 00        cmp         dword ptr [ebp-4],0
  10004A1E: 8B CE              mov         ecx,esi
  10004A20: 8B 76 04           mov         esi,dword ptr [esi+4]
  10004A23: 74 2C              je          10004A51
  10004A25: 83 79 18 FF        cmp         dword ptr [ecx+18h],0FFFFFFFFh
  10004A29: 75 26              jne         10004A51
  10004A2B: 6A 01              push        1
  10004A2D: 8D 41 20           lea         eax,[ecx+20h]
  10004A30: 5A                 pop         edx
  10004A31: 83 38 FF           cmp         dword ptr [eax],0FFFFFFFFh
  10004A34: 75 0C              jne         10004A42
  10004A36: 42                 inc         edx
  10004A37: 83 C0 08           add         eax,8
  10004A3A: 81 FA 00 04 00 00  cmp         edx,400h
  10004A40: 7C EF              jl          10004A31
  10004A42: 81 FA 00 04 00 00  cmp         edx,400h
  10004A48: 75 07              jne         10004A51
  10004A4A: 51                 push        ecx
  10004A4B: E8 00 FF FF FF     call        10004950
  10004A50: 59                 pop         ecx
  10004A51: 3B 35 AC 90 00 10  cmp         esi,dword ptr ds:[100090ACh]
  10004A57: 74 0A              je          10004A63
  10004A59: 83 7D 08 00        cmp         dword ptr [ebp+8],0
  10004A5D: 0F 8F 50 FF FF FF  jg          100049B3
  10004A63: 5F                 pop         edi
  10004A64: 5E                 pop         esi
  10004A65: 5B                 pop         ebx
  10004A66: C9                 leave
  10004A67: C3                 ret
  10004A68: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004A6C: BA A8 90 00 10     mov         edx,100090A8h
  10004A71: 56                 push        esi
  10004A72: 8B CA              mov         ecx,edx
  10004A74: 3B 41 10           cmp         eax,dword ptr [ecx+10h]
  10004A77: 76 05              jbe         10004A7E
  10004A79: 3B 41 14           cmp         eax,dword ptr [ecx+14h]
  10004A7C: 72 08              jb          10004A86
  10004A7E: 8B 09              mov         ecx,dword ptr [ecx]
  10004A80: 3B CA              cmp         ecx,edx
  10004A82: 74 37              je          10004ABB
  10004A84: EB EE              jmp         10004A74
  10004A86: A8 0F              test        al,0Fh
  10004A88: 75 31              jne         10004ABB
  10004A8A: 8B F0              mov         esi,eax
  10004A8C: BA 00 01 00 00     mov         edx,100h
  10004A91: 81 E6 FF 0F 00 00  and         esi,0FFFh
  10004A97: 3B F2              cmp         esi,edx
  10004A99: 72 20              jb          10004ABB
  10004A9B: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10004A9F: 89 0E              mov         dword ptr [esi],ecx
  10004AA1: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10004AA5: 8B C8              mov         ecx,eax
  10004AA7: 66 81 E1 00 F0     and         cx,0F000h
  10004AAC: 2B C1              sub         eax,ecx
  10004AAE: 89 0E              mov         dword ptr [esi],ecx
  10004AB0: 2B C2              sub         eax,edx
  10004AB2: 5E                 pop         esi
  10004AB3: C1 F8 04           sar         eax,4
  10004AB6: 8D 44 08 08        lea         eax,[eax+ecx+8]
  10004ABA: C3                 ret
  10004ABB: 33 C0              xor         eax,eax
  10004ABD: 5E                 pop         esi
  10004ABE: C3                 ret
  10004ABF: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004AC3: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10004AC7: 2B 48 10           sub         ecx,dword ptr [eax+10h]
  10004ACA: C1 F9 0C           sar         ecx,0Ch
  10004ACD: 8D 44 C8 18        lea         eax,[eax+ecx*8+18h]
  10004AD1: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10004AD5: 0F B6 11           movzx       edx,byte ptr [ecx]
  10004AD8: 01 10              add         dword ptr [eax],edx
  10004ADA: 80 21 00           and         byte ptr [ecx],0
  10004ADD: 81 38 F0 00 00 00  cmp         dword ptr [eax],0F0h
  10004AE3: C7 40 04 F1 00 00  mov         dword ptr [eax+4],0F1h
            00
  10004AEA: 75 17              jne         10004B03
  10004AEC: FF 05 7C C4 00 10  inc         dword ptr ds:[1000C47Ch]
  10004AF2: 83 3D 7C C4 00 10  cmp         dword ptr ds:[1000C47Ch],20h
            20
  10004AF9: 75 08              jne         10004B03
  10004AFB: 6A 10              push        10h
  10004AFD: E8 A4 FE FF FF     call        100049A6
  10004B02: 59                 pop         ecx
  10004B03: C3                 ret
  10004B04: 55                 push        ebp
  10004B05: 8B EC              mov         ebp,esp
  10004B07: 51                 push        ecx
  10004B08: 51                 push        ecx
  10004B09: 53                 push        ebx
  10004B0A: 56                 push        esi
  10004B0B: 8B 35 C8 B0 00 10  mov         esi,dword ptr ds:[1000B0C8h]
  10004B11: 57                 push        edi
  10004B12: 8B 56 10           mov         edx,dword ptr [esi+10h]
  10004B15: 83 FA FF           cmp         edx,0FFFFFFFFh
  10004B18: 0F 84 9F 00 00 00  je          10004BBD
  10004B1E: 8B 7E 08           mov         edi,dword ptr [esi+8]
  10004B21: 8D 8E 18 20 00 00  lea         ecx,[esi+00002018h]
  10004B27: 8B C7              mov         eax,edi
  10004B29: 2B C6              sub         eax,esi
  10004B2B: 83 E8 18           sub         eax,18h
  10004B2E: C1 F8 03           sar         eax,3
  10004B31: C1 E0 0C           shl         eax,0Ch
  10004B34: 03 C2              add         eax,edx
  10004B36: 3B F9              cmp         edi,ecx
  10004B38: 89 45 FC           mov         dword ptr [ebp-4],eax
  10004B3B: 73 3A              jae         10004B77
  10004B3D: 8B 0F              mov         ecx,dword ptr [edi]
  10004B3F: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10004B42: 3B CB              cmp         ecx,ebx
  10004B44: 7C 1A              jl          10004B60
  10004B46: 39 5F 04           cmp         dword ptr [edi+4],ebx
  10004B49: 76 15              jbe         10004B60
  10004B4B: 53                 push        ebx
  10004B4C: 51                 push        ecx
  10004B4D: 50                 push        eax
  10004B4E: E8 B9 01 00 00     call        10004D0C
  10004B53: 83 C4 0C           add         esp,0Ch
  10004B56: 85 C0              test        eax,eax
  10004B58: 75 75              jne         10004BCF
  10004B5A: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10004B5D: 89 5F 04           mov         dword ptr [edi+4],ebx
  10004B60: 83 C7 08           add         edi,8
  10004B63: 8D 8E 18 20 00 00  lea         ecx,[esi+00002018h]
  10004B69: 05 00 10 00 00     add         eax,1000h
  10004B6E: 3B F9              cmp         edi,ecx
  10004B70: 89 45 FC           mov         dword ptr [ebp-4],eax
  10004B73: 72 C8              jb          10004B3D
  10004B75: EB 03              jmp         10004B7A
  10004B77: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10004B7A: 8B 46 08           mov         eax,dword ptr [esi+8]
  10004B7D: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  10004B80: 8D 7E 18           lea         edi,[esi+18h]
  10004B83: 89 45 F8           mov         dword ptr [ebp-8],eax
  10004B86: 3B F8              cmp         edi,eax
  10004B88: 89 4D FC           mov         dword ptr [ebp-4],ecx
  10004B8B: 73 33              jae         10004BC0
  10004B8D: 8B 07              mov         eax,dword ptr [edi]
  10004B8F: 3B C3              cmp         eax,ebx
  10004B91: 7C 19              jl          10004BAC
  10004B93: 39 5F 04           cmp         dword ptr [edi+4],ebx
  10004B96: 76 14              jbe         10004BAC
  10004B98: 53                 push        ebx
  10004B99: 50                 push        eax
  10004B9A: FF 75 FC           push        dword ptr [ebp-4]
  10004B9D: E8 6A 01 00 00     call        10004D0C
  10004BA2: 83 C4 0C           add         esp,0Ch
  10004BA5: 85 C0              test        eax,eax
  10004BA7: 75 26              jne         10004BCF
  10004BA9: 89 5F 04           mov         dword ptr [edi+4],ebx
  10004BAC: 81 45 FC 00 10 00  add         dword ptr [ebp-4],1000h
            00
  10004BB3: 83 C7 08           add         edi,8
  10004BB6: 3B 7D F8           cmp         edi,dword ptr [ebp-8]
  10004BB9: 72 D2              jb          10004B8D
  10004BBB: EB 03              jmp         10004BC0
  10004BBD: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10004BC0: 8B 36              mov         esi,dword ptr [esi]
  10004BC2: 3B 35 C8 B0 00 10  cmp         esi,dword ptr ds:[1000B0C8h]
  10004BC8: 74 15              je          10004BDF
  10004BCA: E9 43 FF FF FF     jmp         10004B12
  10004BCF: 89 35 C8 B0 00 10  mov         dword ptr ds:[1000B0C8h],esi
  10004BD5: 29 1F              sub         dword ptr [edi],ebx
  10004BD7: 89 7E 08           mov         dword ptr [esi+8],edi
  10004BDA: E9 28 01 00 00     jmp         10004D07
  10004BDF: B8 A8 90 00 10     mov         eax,100090A8h
  10004BE4: 8B F8              mov         edi,eax
  10004BE6: 83 7F 10 FF        cmp         dword ptr [edi+10h],0FFFFFFFFh
  10004BEA: 74 06              je          10004BF2
  10004BEC: 83 7F 0C 00        cmp         dword ptr [edi+0Ch],0
  10004BF0: 75 0C              jne         10004BFE
  10004BF2: 8B 3F              mov         edi,dword ptr [edi]
  10004BF4: 3B F8              cmp         edi,eax
  10004BF6: 0F 84 D7 00 00 00  je          10004CD3
  10004BFC: EB E8              jmp         10004BE6
  10004BFE: 8B 5F 0C           mov         ebx,dword ptr [edi+0Ch]
  10004C01: 83 65 FC 00        and         dword ptr [ebp-4],0
  10004C05: 8B F3              mov         esi,ebx
  10004C07: 8B C3              mov         eax,ebx
  10004C09: 2B F7              sub         esi,edi
  10004C0B: 83 EE 18           sub         esi,18h
  10004C0E: C1 FE 03           sar         esi,3
  10004C11: C1 E6 0C           shl         esi,0Ch
  10004C14: 03 77 10           add         esi,dword ptr [edi+10h]
  10004C17: 83 3B FF           cmp         dword ptr [ebx],0FFFFFFFFh
  10004C1A: 75 11              jne         10004C2D
  10004C1C: 83 7D FC 10        cmp         dword ptr [ebp-4],10h
  10004C20: 7D 0B              jge         10004C2D
  10004C22: 83 C0 08           add         eax,8
  10004C25: FF 45 FC           inc         dword ptr [ebp-4]
  10004C28: 83 38 FF           cmp         dword ptr [eax],0FFFFFFFFh
  10004C2B: 74 EF              je          10004C1C
  10004C2D: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10004C30: 6A 04              push        4
  10004C32: C1 E0 0C           shl         eax,0Ch
  10004C35: 68 00 10 00 00     push        1000h
  10004C3A: 50                 push        eax
  10004C3B: 56                 push        esi
  10004C3C: 89 45 F8           mov         dword ptr [ebp-8],eax
  10004C3F: FF 15 50 80 00 10  call        dword ptr ds:[10008050h]    ; KERNEL32.dll!VirtualAlloc
  10004C45: 3B C6              cmp         eax,esi
  10004C47: 0F 85 B8 00 00 00  jne         10004D05
  10004C4D: 6A 00              push        0
  10004C4F: FF 75 F8           push        dword ptr [ebp-8]
  10004C52: 56                 push        esi
  10004C53: E8 08 16 00 00     call        10006260
  10004C58: 8B 55 FC           mov         edx,dword ptr [ebp-4]
  10004C5B: 83 C4 0C           add         esp,0Ch
  10004C5E: 85 D2              test        edx,edx
  10004C60: 8B CB              mov         ecx,ebx
  10004C62: 7E 30              jle         10004C94
  10004C64: 8D 46 04           lea         eax,[esi+4]
  10004C67: 89 55 FC           mov         dword ptr [ebp-4],edx
  10004C6A: 80 88 F4 00 00 00  or          byte ptr [eax+000000F4h],0FFh
            FF
  10004C71: 8D 50 04           lea         edx,[eax+4]
  10004C74: 89 50 FC           mov         dword ptr [eax-4],edx
  10004C77: BA F0 00 00 00     mov         edx,0F0h
  10004C7C: 89 10              mov         dword ptr [eax],edx
  10004C7E: 89 11              mov         dword ptr [ecx],edx
  10004C80: C7 41 04 F1 00 00  mov         dword ptr [ecx+4],0F1h
            00
  10004C87: 05 00 10 00 00     add         eax,1000h
  10004C8C: 83 C1 08           add         ecx,8
  10004C8F: FF 4D FC           dec         dword ptr [ebp-4]
  10004C92: 75 D6              jne         10004C6A
  10004C94: 89 3D C8 B0 00 10  mov         dword ptr ds:[1000B0C8h],edi
  10004C9A: 8D 87 18 20 00 00  lea         eax,[edi+00002018h]
  10004CA0: 3B C8              cmp         ecx,eax
  10004CA2: 73 0C              jae         10004CB0
  10004CA4: 83 39 FF           cmp         dword ptr [ecx],0FFFFFFFFh
  10004CA7: 74 05              je          10004CAE
  10004CA9: 83 C1 08           add         ecx,8
  10004CAC: EB F2              jmp         10004CA0
  10004CAE: 3B C8              cmp         ecx,eax
  10004CB0: 1B C0              sbb         eax,eax
  10004CB2: 23 C1              and         eax,ecx
  10004CB4: 89 47 0C           mov         dword ptr [edi+0Ch],eax
  10004CB7: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10004CBA: 88 46 08           mov         byte ptr [esi+8],al
  10004CBD: 89 5F 08           mov         dword ptr [edi+8],ebx
  10004CC0: 29 03              sub         dword ptr [ebx],eax
  10004CC2: 29 46 04           sub         dword ptr [esi+4],eax
  10004CC5: 8D 4C 06 08        lea         ecx,[esi+eax+8]
  10004CC9: 8D 86 00 01 00 00  lea         eax,[esi+00000100h]
  10004CCF: 89 0E              mov         dword ptr [esi],ecx
  10004CD1: EB 34              jmp         10004D07
  10004CD3: E8 34 FB FF FF     call        1000480C
  10004CD8: 85 C0              test        eax,eax
  10004CDA: 74 29              je          10004D05
  10004CDC: 8B 48 10           mov         ecx,dword ptr [eax+10h]
  10004CDF: 88 59 08           mov         byte ptr [ecx+8],bl
  10004CE2: 8D 54 19 08        lea         edx,[ecx+ebx+8]
  10004CE6: A3 C8 B0 00 10     mov         dword ptr ds:[1000B0C8h],eax
  10004CEB: 89 11              mov         dword ptr [ecx],edx
  10004CED: BA F0 00 00 00     mov         edx,0F0h
  10004CF2: 2B D3              sub         edx,ebx
  10004CF4: 89 51 04           mov         dword ptr [ecx+4],edx
  10004CF7: 0F B6 D3           movzx       edx,bl
  10004CFA: 29 50 18           sub         dword ptr [eax+18h],edx
  10004CFD: 8D 81 00 01 00 00  lea         eax,[ecx+00000100h]
  10004D03: EB 02              jmp         10004D07
  10004D05: 33 C0              xor         eax,eax
  10004D07: 5F                 pop         edi
  10004D08: 5E                 pop         esi
  10004D09: 5B                 pop         ebx
  10004D0A: C9                 leave
  10004D0B: C3                 ret
  10004D0C: 55                 push        ebp
  10004D0D: 8B EC              mov         ebp,esp
  10004D0F: 51                 push        ecx
  10004D10: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10004D13: 8B 55 10           mov         edx,dword ptr [ebp+10h]
  10004D16: 53                 push        ebx
  10004D17: 56                 push        esi
  10004D18: 8B 71 04           mov         esi,dword ptr [ecx+4]
  10004D1B: 57                 push        edi
  10004D1C: 8B 39              mov         edi,dword ptr [ecx]
  10004D1E: 8D 99 F8 00 00 00  lea         ebx,[ecx+000000F8h]
  10004D24: 3B F2              cmp         esi,edx
  10004D26: 89 7D FC           mov         dword ptr [ebp-4],edi
  10004D29: 8B C7              mov         eax,edi
  10004D2B: 89 5D 08           mov         dword ptr [ebp+8],ebx
  10004D2E: 72 21              jb          10004D51
  10004D30: 8D 04 17           lea         eax,[edi+edx]
  10004D33: 88 17              mov         byte ptr [edi],dl
  10004D35: 3B C3              cmp         eax,ebx
  10004D37: 73 07              jae         10004D40
  10004D39: 01 11              add         dword ptr [ecx],edx
  10004D3B: 29 51 04           sub         dword ptr [ecx+4],edx
  10004D3E: EB 09              jmp         10004D49
  10004D40: 83 61 04 00        and         dword ptr [ecx+4],0
  10004D44: 8D 41 08           lea         eax,[ecx+8]
  10004D47: 89 01              mov         dword ptr [ecx],eax
  10004D49: 8D 47 08           lea         eax,[edi+8]
  10004D4C: E9 CE 00 00 00     jmp         10004E1F
  10004D51: 03 F7              add         esi,edi
  10004D53: 80 3E 00           cmp         byte ptr [esi],0
  10004D56: 74 02              je          10004D5A
  10004D58: 8B C6              mov         eax,esi
  10004D5A: 8D 34 10           lea         esi,[eax+edx]
  10004D5D: 3B F3              cmp         esi,ebx
  10004D5F: 73 43              jae         10004DA4
  10004D61: 8A 18              mov         bl,byte ptr [eax]
  10004D63: 84 DB              test        bl,bl
  10004D65: 75 30              jne         10004D97
  10004D67: 6A 01              push        1
  10004D69: 8D 58 01           lea         ebx,[eax+1]
  10004D6C: 5E                 pop         esi
  10004D6D: 80 3B 00           cmp         byte ptr [ebx],0
  10004D70: 75 04              jne         10004D76
  10004D72: 43                 inc         ebx
  10004D73: 46                 inc         esi
  10004D74: EB F7              jmp         10004D6D
  10004D76: 3B F2              cmp         esi,edx
  10004D78: 73 4E              jae         10004DC8
  10004D7A: 3B 45 FC           cmp         eax,dword ptr [ebp-4]
  10004D7D: 75 05              jne         10004D84
  10004D7F: 89 71 04           mov         dword ptr [ecx+4],esi
  10004D82: EB 0C              jmp         10004D90
  10004D84: 29 75 0C           sub         dword ptr [ebp+0Ch],esi
  10004D87: 39 55 0C           cmp         dword ptr [ebp+0Ch],edx
  10004D8A: 0F 82 99 00 00 00  jb          10004E29
  10004D90: 8B 7D FC           mov         edi,dword ptr [ebp-4]
  10004D93: 8B C3              mov         eax,ebx
  10004D95: EB 05              jmp         10004D9C
  10004D97: 0F B6 F3           movzx       esi,bl
  10004D9A: 03 C6              add         eax,esi
  10004D9C: 8D 34 10           lea         esi,[eax+edx]
  10004D9F: 3B 75 08           cmp         esi,dword ptr [ebp+8]
  10004DA2: 72 BD              jb          10004D61
  10004DA4: 8D 71 08           lea         esi,[ecx+8]
  10004DA7: 3B F7              cmp         esi,edi
  10004DA9: 73 7E              jae         10004E29
  10004DAB: 8D 04 16           lea         eax,[esi+edx]
  10004DAE: 3B 45 08           cmp         eax,dword ptr [ebp+8]
  10004DB1: 73 76              jae         10004E29
  10004DB3: 8A 06              mov         al,byte ptr [esi]
  10004DB5: 84 C0              test        al,al
  10004DB7: 75 40              jne         10004DF9
  10004DB9: 6A 01              push        1
  10004DBB: 8D 5E 01           lea         ebx,[esi+1]
  10004DBE: 58                 pop         eax
  10004DBF: 80 3B 00           cmp         byte ptr [ebx],0
  10004DC2: 75 25              jne         10004DE9
  10004DC4: 43                 inc         ebx
  10004DC5: 40                 inc         eax
  10004DC6: EB F7              jmp         10004DBF
  10004DC8: 8D 1C 10           lea         ebx,[eax+edx]
  10004DCB: 3B 5D 08           cmp         ebx,dword ptr [ebp+8]
  10004DCE: 73 09              jae         10004DD9
  10004DD0: 2B F2              sub         esi,edx
  10004DD2: 89 19              mov         dword ptr [ecx],ebx
  10004DD4: 89 71 04           mov         dword ptr [ecx+4],esi
  10004DD7: EB 09              jmp         10004DE2
  10004DD9: 83 61 04 00        and         dword ptr [ecx+4],0
  10004DDD: 8D 71 08           lea         esi,[ecx+8]
  10004DE0: 89 31              mov         dword ptr [ecx],esi
  10004DE2: 88 10              mov         byte ptr [eax],dl
  10004DE4: 83 C0 08           add         eax,8
  10004DE7: EB 36              jmp         10004E1F
  10004DE9: 3B C2              cmp         eax,edx
  10004DEB: 73 13              jae         10004E00
  10004DED: 29 45 0C           sub         dword ptr [ebp+0Ch],eax
  10004DF0: 39 55 0C           cmp         dword ptr [ebp+0Ch],edx
  10004DF3: 72 34              jb          10004E29
  10004DF5: 8B F3              mov         esi,ebx
  10004DF7: EB AE              jmp         10004DA7
  10004DF9: 0F B6 C0           movzx       eax,al
  10004DFC: 03 F0              add         esi,eax
  10004DFE: EB A7              jmp         10004DA7
  10004E00: 8D 1C 16           lea         ebx,[esi+edx]
  10004E03: 3B 5D 08           cmp         ebx,dword ptr [ebp+8]
  10004E06: 73 09              jae         10004E11
  10004E08: 2B C2              sub         eax,edx
  10004E0A: 89 19              mov         dword ptr [ecx],ebx
  10004E0C: 89 41 04           mov         dword ptr [ecx+4],eax
  10004E0F: EB 09              jmp         10004E1A
  10004E11: 83 61 04 00        and         dword ptr [ecx+4],0
  10004E15: 8D 41 08           lea         eax,[ecx+8]
  10004E18: 89 01              mov         dword ptr [ecx],eax
  10004E1A: 88 16              mov         byte ptr [esi],dl
  10004E1C: 8D 46 08           lea         eax,[esi+8]
  10004E1F: 6B C9 0F           imul        ecx,ecx,0Fh
  10004E22: C1 E0 04           shl         eax,4
  10004E25: 2B C1              sub         eax,ecx
  10004E27: EB 02              jmp         10004E2B
  10004E29: 33 C0              xor         eax,eax
  10004E2B: 5F                 pop         edi
  10004E2C: 5E                 pop         esi
  10004E2D: 5B                 pop         ebx
  10004E2E: C9                 leave
  10004E2F: C3                 ret
  10004E30: 56                 push        esi
  10004E31: 8B 35 58 80 00 10  mov         esi,dword ptr ds:[10008058h]    ; KERNEL32.dll!InitializeCriticalSection
  10004E37: FF 35 14 B1 00 10  push        dword ptr ds:[1000B114h]
  10004E3D: FF D6              call        esi
  10004E3F: FF 35 04 B1 00 10  push        dword ptr ds:[1000B104h]
  10004E45: FF D6              call        esi
  10004E47: FF 35 F4 B0 00 10  push        dword ptr ds:[1000B0F4h]
  10004E4D: FF D6              call        esi
  10004E4F: FF 35 D4 B0 00 10  push        dword ptr ds:[1000B0D4h]
  10004E55: FF D6              call        esi
  10004E57: 5E                 pop         esi
  10004E58: C3                 ret
  10004E59: 56                 push        esi
  10004E5A: 57                 push        edi
  10004E5B: 8B 3D 5C 80 00 10  mov         edi,dword ptr ds:[1000805Ch]    ; KERNEL32.dll!DeleteCriticalSection
  10004E61: BE D0 B0 00 10     mov         esi,1000B0D0h
  10004E66: 8B 06              mov         eax,dword ptr [esi]
  10004E68: 85 C0              test        eax,eax
  10004E6A: 74 2B              je          10004E97
  10004E6C: 81 FE 14 B1 00 10  cmp         esi,1000B114h
  10004E72: 74 23              je          10004E97
  10004E74: 81 FE 04 B1 00 10  cmp         esi,1000B104h
  10004E7A: 74 1B              je          10004E97
  10004E7C: 81 FE F4 B0 00 10  cmp         esi,1000B0F4h
  10004E82: 74 13              je          10004E97
  10004E84: 81 FE D4 B0 00 10  cmp         esi,1000B0D4h
  10004E8A: 74 0B              je          10004E97
  10004E8C: 50                 push        eax
  10004E8D: FF D7              call        edi
  10004E8F: FF 36              push        dword ptr [esi]
  10004E91: E8 6E EA FF FF     call        10003904
  10004E96: 59                 pop         ecx
  10004E97: 83 C6 04           add         esi,4
  10004E9A: 81 FE 90 B1 00 10  cmp         esi,1000B190h
  10004EA0: 7C C4              jl          10004E66
  10004EA2: FF 35 F4 B0 00 10  push        dword ptr ds:[1000B0F4h]
  10004EA8: FF D7              call        edi
  10004EAA: FF 35 04 B1 00 10  push        dword ptr ds:[1000B104h]
  10004EB0: FF D7              call        edi
  10004EB2: FF 35 14 B1 00 10  push        dword ptr ds:[1000B114h]
  10004EB8: FF D7              call        edi
  10004EBA: FF 35 D4 B0 00 10  push        dword ptr ds:[1000B0D4h]
  10004EC0: FF D7              call        edi
  10004EC2: 5F                 pop         edi
  10004EC3: 5E                 pop         esi
  10004EC4: C3                 ret
  10004EC5: 55                 push        ebp
  10004EC6: 8B EC              mov         ebp,esp
  10004EC8: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10004ECB: 56                 push        esi
  10004ECC: 83 3C 85 D0 B0 00  cmp         dword ptr [eax*4+1000B0D0h],0
            10 00
  10004ED4: 8D 34 85 D0 B0 00  lea         esi,[eax*4+1000B0D0h]
            10
  10004EDB: 75 3E              jne         10004F1B
  10004EDD: 57                 push        edi
  10004EDE: 6A 18              push        18h
  10004EE0: E8 08 EB FF FF     call        100039ED
  10004EE5: 8B F8              mov         edi,eax
  10004EE7: 59                 pop         ecx
  10004EE8: 85 FF              test        edi,edi
  10004EEA: 75 08              jne         10004EF4
  10004EEC: 6A 11              push        11h
  10004EEE: E8 1B EE FF FF     call        10003D0E
  10004EF3: 59                 pop         ecx
  10004EF4: 6A 11              push        11h
  10004EF6: E8 CA FF FF FF     call        10004EC5
  10004EFB: 83 3E 00           cmp         dword ptr [esi],0
  10004EFE: 59                 pop         ecx
  10004EFF: 57                 push        edi
  10004F00: 75 0A              jne         10004F0C
  10004F02: FF 15 58 80 00 10  call        dword ptr ds:[10008058h]    ; KERNEL32.dll!InitializeCriticalSection
  10004F08: 89 3E              mov         dword ptr [esi],edi
  10004F0A: EB 06              jmp         10004F12
  10004F0C: E8 F3 E9 FF FF     call        10003904
  10004F11: 59                 pop         ecx
  10004F12: 6A 11              push        11h
  10004F14: E8 0D 00 00 00     call        10004F26
  10004F19: 59                 pop         ecx
  10004F1A: 5F                 pop         edi
  10004F1B: FF 36              push        dword ptr [esi]
  10004F1D: FF 15 60 80 00 10  call        dword ptr ds:[10008060h]    ; KERNEL32.dll!EnterCriticalSection
  10004F23: 5E                 pop         esi
  10004F24: 5D                 pop         ebp
  10004F25: C3                 ret
  10004F26: 55                 push        ebp
  10004F27: 8B EC              mov         ebp,esp
  10004F29: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10004F2C: FF 34 85 D0 B0 00  push        dword ptr [eax*4+1000B0D0h]
            10
  10004F33: FF 15 64 80 00 10  call        dword ptr ds:[10008064h]    ; KERNEL32.dll!LeaveCriticalSection
  10004F39: 5D                 pop         ebp
  10004F3A: C3                 ret
  10004F3B: CC                 int         3
  10004F3C: 55                 push        ebp
  10004F3D: 8B EC              mov         ebp,esp
  10004F3F: 53                 push        ebx
  10004F40: 56                 push        esi
  10004F41: 57                 push        edi
  10004F42: 55                 push        ebp
  10004F43: 6A 00              push        0
  10004F45: 6A 00              push        0
  10004F47: 68 54 4F 00 10     push        10004F54h
  10004F4C: FF 75 08           push        dword ptr [ebp+8]
  10004F4F: E8 BC 27 00 00     call        10007710
  10004F54: 5D                 pop         ebp
  10004F55: 5F                 pop         edi
  10004F56: 5E                 pop         esi
  10004F57: 5B                 pop         ebx
  10004F58: 8B E5              mov         esp,ebp
  10004F5A: 5D                 pop         ebp
  10004F5B: C3                 ret
  10004F5C: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10004F60: F7 41 04 06 00 00  test        dword ptr [ecx+4],6
            00
  10004F67: B8 01 00 00 00     mov         eax,1
  10004F6C: 74 0F              je          10004F7D
  10004F6E: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004F72: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10004F76: 89 02              mov         dword ptr [edx],eax
  10004F78: B8 03 00 00 00     mov         eax,3
  10004F7D: C3                 ret
  10004F7E: 53                 push        ebx
  10004F7F: 56                 push        esi
  10004F80: 57                 push        edi
  10004F81: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10004F85: 50                 push        eax
  10004F86: 6A FE              push        0FFFFFFFEh
  10004F88: 68 5C 4F 00 10     push        10004F5Ch
  10004F8D: 64 FF 35 00 00 00  push        dword ptr fs:[00000000h]
            00
  10004F94: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10004F9B: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10004F9F: 8B 58 08           mov         ebx,dword ptr [eax+8]
  10004FA2: 8B 70 0C           mov         esi,dword ptr [eax+0Ch]
  10004FA5: 83 FE FF           cmp         esi,0FFFFFFFFh
  10004FA8: 74 2E              je          10004FD8
  10004FAA: 3B 74 24 24        cmp         esi,dword ptr [esp+24h]
  10004FAE: 74 28              je          10004FD8
  10004FB0: 8D 34 76           lea         esi,[esi+esi*2]
  10004FB3: 8B 0C B3           mov         ecx,dword ptr [ebx+esi*4]
  10004FB6: 89 4C 24 08        mov         dword ptr [esp+8],ecx
  10004FBA: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  10004FBD: 83 7C B3 04 00     cmp         dword ptr [ebx+esi*4+4],0
  10004FC2: 75 12              jne         10004FD6
  10004FC4: 68 01 01 00 00     push        101h
  10004FC9: 8B 44 B3 08        mov         eax,dword ptr [ebx+esi*4+8]
  10004FCD: E8 40 00 00 00     call        10005012
  10004FD2: FF 54 B3 08        call        dword ptr [ebx+esi*4+8]
  10004FD6: EB C3              jmp         10004F9B
  10004FD8: 64 8F 05 00 00 00  pop         dword ptr fs:[00000000h]
            00
  10004FDF: 83 C4 0C           add         esp,0Ch
  10004FE2: 5F                 pop         edi
  10004FE3: 5E                 pop         esi
  10004FE4: 5B                 pop         ebx
  10004FE5: C3                 ret
  10004FE6: 33 C0              xor         eax,eax
  10004FE8: 64 8B 0D 00 00 00  mov         ecx,dword ptr fs:[00000000h]
            00
  10004FEF: 81 79 04 5C 4F 00  cmp         dword ptr [ecx+4],10004F5Ch
            10
  10004FF6: 75 10              jne         10005008
  10004FF8: 8B 51 0C           mov         edx,dword ptr [ecx+0Ch]
  10004FFB: 8B 52 0C           mov         edx,dword ptr [edx+0Ch]
  10004FFE: 39 51 08           cmp         dword ptr [ecx+8],edx
  10005001: 75 05              jne         10005008
  10005003: B8 01 00 00 00     mov         eax,1
  10005008: C3                 ret
  10005009: 53                 push        ebx
  1000500A: 51                 push        ecx
  1000500B: BB 90 B1 00 10     mov         ebx,1000B190h
  10005010: EB 0A              jmp         1000501C
  10005012: 53                 push        ebx
  10005013: 51                 push        ecx
  10005014: BB 90 B1 00 10     mov         ebx,1000B190h
  10005019: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000501C: 89 4B 08           mov         dword ptr [ebx+8],ecx
  1000501F: 89 43 04           mov         dword ptr [ebx+4],eax
  10005022: 89 6B 0C           mov         dword ptr [ebx+0Ch],ebp
  10005025: 59                 pop         ecx
  10005026: 5B                 pop         ebx
  10005027: C2 04 00           ret         4
  1000502A: CC                 int         3
  1000502B: CC                 int         3
  1000502C: 56                 push        esi
  1000502D: 43                 inc         ebx
  1000502E: 32 30              xor         dh,byte ptr [eax]
  10005030: 58                 pop         eax
  10005031: 43                 inc         ebx
  10005032: 30 30              xor         byte ptr [eax],dh
  10005034: 55                 push        ebp
  10005035: 8B EC              mov         ebp,esp
  10005037: 83 EC 08           sub         esp,8
  1000503A: 53                 push        ebx
  1000503B: 56                 push        esi
  1000503C: 57                 push        edi
  1000503D: 55                 push        ebp
  1000503E: FC                 cld
  1000503F: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  10005042: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10005045: F7 40 04 06 00 00  test        dword ptr [eax+4],6
            00
  1000504C: 0F 85 82 00 00 00  jne         100050D4
  10005052: 89 45 F8           mov         dword ptr [ebp-8],eax
  10005055: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10005058: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000505B: 8D 45 F8           lea         eax,[ebp-8]
  1000505E: 89 43 FC           mov         dword ptr [ebx-4],eax
  10005061: 8B 73 0C           mov         esi,dword ptr [ebx+0Ch]
  10005064: 8B 7B 08           mov         edi,dword ptr [ebx+8]
  10005067: 83 FE FF           cmp         esi,0FFFFFFFFh
  1000506A: 74 61              je          100050CD
  1000506C: 8D 0C 76           lea         ecx,[esi+esi*2]
  1000506F: 83 7C 8F 04 00     cmp         dword ptr [edi+ecx*4+4],0
  10005074: 74 45              je          100050BB
  10005076: 56                 push        esi
  10005077: 55                 push        ebp
  10005078: 8D 6B 10           lea         ebp,[ebx+10h]
  1000507B: FF 54 8F 04        call        dword ptr [edi+ecx*4+4]
  1000507F: 5D                 pop         ebp
  10005080: 5E                 pop         esi
  10005081: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  10005084: 0B C0              or          eax,eax
  10005086: 74 33              je          100050BB
  10005088: 78 3C              js          100050C6
  1000508A: 8B 7B 08           mov         edi,dword ptr [ebx+8]
  1000508D: 53                 push        ebx
  1000508E: E8 A9 FE FF FF     call        10004F3C
  10005093: 83 C4 04           add         esp,4
  10005096: 8D 6B 10           lea         ebp,[ebx+10h]
  10005099: 56                 push        esi
  1000509A: 53                 push        ebx
  1000509B: E8 DE FE FF FF     call        10004F7E
  100050A0: 83 C4 08           add         esp,8
  100050A3: 8D 0C 76           lea         ecx,[esi+esi*2]
  100050A6: 6A 01              push        1
  100050A8: 8B 44 8F 08        mov         eax,dword ptr [edi+ecx*4+8]
  100050AC: E8 61 FF FF FF     call        10005012
  100050B1: 8B 04 8F           mov         eax,dword ptr [edi+ecx*4]
  100050B4: 89 43 0C           mov         dword ptr [ebx+0Ch],eax
  100050B7: FF 54 8F 08        call        dword ptr [edi+ecx*4+8]
  100050BB: 8B 7B 08           mov         edi,dword ptr [ebx+8]
  100050BE: 8D 0C 76           lea         ecx,[esi+esi*2]
  100050C1: 8B 34 8F           mov         esi,dword ptr [edi+ecx*4]
  100050C4: EB A1              jmp         10005067
  100050C6: B8 00 00 00 00     mov         eax,0
  100050CB: EB 1C              jmp         100050E9
  100050CD: B8 01 00 00 00     mov         eax,1
  100050D2: EB 15              jmp         100050E9
  100050D4: 55                 push        ebp
  100050D5: 8D 6B 10           lea         ebp,[ebx+10h]
  100050D8: 6A FF              push        0FFFFFFFFh
  100050DA: 53                 push        ebx
  100050DB: E8 9E FE FF FF     call        10004F7E
  100050E0: 83 C4 08           add         esp,8
  100050E3: 5D                 pop         ebp
  100050E4: B8 01 00 00 00     mov         eax,1
  100050E9: 5D                 pop         ebp
  100050EA: 5F                 pop         edi
  100050EB: 5E                 pop         esi
  100050EC: 5B                 pop         ebx
  100050ED: 8B E5              mov         esp,ebp
  100050EF: 5D                 pop         ebp
  100050F0: C3                 ret
  100050F1: 55                 push        ebp
  100050F2: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100050F6: 8B 29              mov         ebp,dword ptr [ecx]
  100050F8: 8B 41 1C           mov         eax,dword ptr [ecx+1Ch]
  100050FB: 50                 push        eax
  100050FC: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  100050FF: 50                 push        eax
  10005100: E8 79 FE FF FF     call        10004F7E
  10005105: 83 C4 08           add         esp,8
  10005108: 5D                 pop         ebp
  10005109: C2 04 00           ret         4
  1000510C: A1 E4 C4 00 10     mov         eax,dword ptr ds:[1000C4E4h]
  10005111: 85 C0              test        eax,eax
  10005113: 74 0F              je          10005124
  10005115: FF 74 24 04        push        dword ptr [esp+4]
  10005119: FF D0              call        eax
  1000511B: 85 C0              test        eax,eax
  1000511D: 59                 pop         ecx
  1000511E: 74 04              je          10005124
  10005120: 6A 01              push        1
  10005122: 58                 pop         eax
  10005123: C3                 ret
  10005124: 33 C0              xor         eax,eax
  10005126: C3                 ret
  10005127: A1 14 CB 00 10     mov         eax,dword ptr ds:[1000CB14h]
  1000512C: 85 C0              test        eax,eax
  1000512E: 74 02              je          10005132
  10005130: FF D0              call        eax
  10005132: 68 10 90 00 10     push        10009010h
  10005137: 68 08 90 00 10     push        10009008h
  1000513C: E8 EA 00 00 00     call        1000522B
  10005141: 68 04 90 00 10     push        10009004h
  10005146: 68 00 90 00 10     push        10009000h
  1000514B: E8 DB 00 00 00     call        1000522B
  10005150: 83 C4 10           add         esp,10h
  10005153: C3                 ret
  10005154: 6A 00              push        0
  10005156: 6A 01              push        1
  10005158: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1000515C: E8 13 00 00 00     call        10005174
  10005161: 83 C4 0C           add         esp,0Ch
  10005164: C3                 ret
  10005165: 6A 01              push        1
  10005167: 6A 00              push        0
  10005169: 6A 00              push        0
  1000516B: E8 04 00 00 00     call        10005174
  10005170: 83 C4 0C           add         esp,0Ch
  10005173: C3                 ret
  10005174: 57                 push        edi
  10005175: E8 9F 00 00 00     call        10005219
  1000517A: 6A 01              push        1
  1000517C: 5F                 pop         edi
  1000517D: 39 3D 28 C5 00 10  cmp         dword ptr ds:[1000C528h],edi
  10005183: 75 11              jne         10005196
  10005185: FF 74 24 08        push        dword ptr [esp+8]
  10005189: FF 15 74 80 00 10  call        dword ptr ds:[10008074h]    ; KERNEL32.dll!GetCurrentProcess
  1000518F: 50                 push        eax
  10005190: FF 15 70 80 00 10  call        dword ptr ds:[10008070h]    ; KERNEL32.dll!TerminateProcess
  10005196: 83 7C 24 0C 00     cmp         dword ptr [esp+0Ch],0
  1000519B: 53                 push        ebx
  1000519C: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  100051A0: 89 3D 24 C5 00 10  mov         dword ptr ds:[1000C524h],edi
  100051A6: 88 1D 20 C5 00 10  mov         byte ptr ds:[1000C520h],bl
  100051AC: 75 3C              jne         100051EA
  100051AE: A1 10 CB 00 10     mov         eax,dword ptr ds:[1000CB10h]
  100051B3: 85 C0              test        eax,eax
  100051B5: 74 22              je          100051D9
  100051B7: 8B 0D 0C CB 00 10  mov         ecx,dword ptr ds:[1000CB0Ch]
  100051BD: 56                 push        esi
  100051BE: 8D 71 FC           lea         esi,[ecx-4]
  100051C1: 3B F0              cmp         esi,eax
  100051C3: 72 13              jb          100051D8
  100051C5: 8B 06              mov         eax,dword ptr [esi]
  100051C7: 85 C0              test        eax,eax
  100051C9: 74 02              je          100051CD
  100051CB: FF D0              call        eax
  100051CD: 83 EE 04           sub         esi,4
  100051D0: 3B 35 10 CB 00 10  cmp         esi,dword ptr ds:[1000CB10h]
  100051D6: 73 ED              jae         100051C5
  100051D8: 5E                 pop         esi
  100051D9: 68 18 90 00 10     push        10009018h
  100051DE: 68 14 90 00 10     push        10009014h
  100051E3: E8 43 00 00 00     call        1000522B
  100051E8: 59                 pop         ecx
  100051E9: 59                 pop         ecx
  100051EA: 68 20 90 00 10     push        10009020h
  100051EF: 68 1C 90 00 10     push        1000901Ch
  100051F4: E8 32 00 00 00     call        1000522B
  100051F9: 59                 pop         ecx
  100051FA: 59                 pop         ecx
  100051FB: 85 DB              test        ebx,ebx
  100051FD: 5B                 pop         ebx
  100051FE: 74 07              je          10005207
  10005200: E8 1D 00 00 00     call        10005222
  10005205: 5F                 pop         edi
  10005206: C3                 ret
  10005207: FF 74 24 08        push        dword ptr [esp+8]
  1000520B: 89 3D 28 C5 00 10  mov         dword ptr ds:[1000C528h],edi
  10005211: FF 15 68 80 00 10  call        dword ptr ds:[10008068h]    ; KERNEL32.dll!ExitProcess
  10005217: 5F                 pop         edi
  10005218: C3                 ret
  10005219: 6A 0D              push        0Dh
  1000521B: E8 A5 FC FF FF     call        10004EC5
  10005220: 59                 pop         ecx
  10005221: C3                 ret
  10005222: 6A 0D              push        0Dh
  10005224: E8 FD FC FF FF     call        10004F26
  10005229: 59                 pop         ecx
  1000522A: C3                 ret
  1000522B: 56                 push        esi
  1000522C: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10005230: 3B 74 24 0C        cmp         esi,dword ptr [esp+0Ch]
  10005234: 73 0D              jae         10005243
  10005236: 8B 06              mov         eax,dword ptr [esi]
  10005238: 85 C0              test        eax,eax
  1000523A: 74 02              je          1000523E
  1000523C: FF D0              call        eax
  1000523E: 83 C6 04           add         esi,4
  10005241: EB ED              jmp         10005230
  10005243: 5E                 pop         esi
  10005244: C3                 ret
  10005245: 56                 push        esi
  10005246: E8 E5 FB FF FF     call        10004E30
  1000524B: FF 15 00 80 00 10  call        dword ptr ds:[10008000h]    ; KERNEL32.dll!TlsAlloc
  10005251: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10005254: A3 A0 B1 00 10     mov         dword ptr ds:[1000B1A0h],eax
  10005259: 74 3A              je          10005295
  1000525B: 6A 74              push        74h
  1000525D: 6A 01              push        1
  1000525F: E8 54 10 00 00     call        100062B8
  10005264: 8B F0              mov         esi,eax
  10005266: 59                 pop         ecx
  10005267: 85 F6              test        esi,esi
  10005269: 59                 pop         ecx
  1000526A: 74 29              je          10005295
  1000526C: 56                 push        esi
  1000526D: FF 35 A0 B1 00 10  push        dword ptr ds:[1000B1A0h]
  10005273: FF 15 7C 80 00 10  call        dword ptr ds:[1000807Ch]    ; KERNEL32.dll!TlsSetValue
  10005279: 85 C0              test        eax,eax
  1000527B: 74 18              je          10005295
  1000527D: 56                 push        esi
  1000527E: E8 34 00 00 00     call        100052B7
  10005283: 59                 pop         ecx
  10005284: FF 15 78 80 00 10  call        dword ptr ds:[10008078h]    ; KERNEL32.dll!GetCurrentThreadId
  1000528A: 83 4E 04 FF        or          dword ptr [esi+4],0FFFFFFFFh
  1000528E: 6A 01              push        1
  10005290: 89 06              mov         dword ptr [esi],eax
  10005292: 58                 pop         eax
  10005293: 5E                 pop         esi
  10005294: C3                 ret
  10005295: 33 C0              xor         eax,eax
  10005297: 5E                 pop         esi
  10005298: C3                 ret
  10005299: E8 BB FB FF FF     call        10004E59
  1000529E: A1 A0 B1 00 10     mov         eax,dword ptr ds:[1000B1A0h]
  100052A3: 83 F8 FF           cmp         eax,0FFFFFFFFh
  100052A6: 74 0E              je          100052B6
  100052A8: 50                 push        eax
  100052A9: FF 15 84 80 00 10  call        dword ptr ds:[10008084h]    ; KERNEL32.dll!TlsFree
  100052AF: 83 0D A0 B1 00 10  or          dword ptr ds:[1000B1A0h],0FFFFFFFFh
            FF
  100052B6: C3                 ret
  100052B7: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100052BB: C7 40 50 60 B2 00  mov         dword ptr [eax+50h],1000B260h
            10
  100052C2: C7 40 14 01 00 00  mov         dword ptr [eax+14h],1
            00
  100052C9: C3                 ret
  100052CA: 56                 push        esi
  100052CB: 57                 push        edi
  100052CC: FF 15 80 80 00 10  call        dword ptr ds:[10008080h]    ; KERNEL32.dll!GetLastError
  100052D2: FF 35 A0 B1 00 10  push        dword ptr ds:[1000B1A0h]
  100052D8: 8B F8              mov         edi,eax
  100052DA: FF 15 8C 80 00 10  call        dword ptr ds:[1000808Ch]    ; KERNEL32.dll!TlsGetValue
  100052E0: 8B F0              mov         esi,eax
  100052E2: 85 F6              test        esi,esi
  100052E4: 75 3F              jne         10005325
  100052E6: 6A 74              push        74h
  100052E8: 6A 01              push        1
  100052EA: E8 C9 0F 00 00     call        100062B8
  100052EF: 8B F0              mov         esi,eax
  100052F1: 59                 pop         ecx
  100052F2: 85 F6              test        esi,esi
  100052F4: 59                 pop         ecx
  100052F5: 74 26              je          1000531D
  100052F7: 56                 push        esi
  100052F8: FF 35 A0 B1 00 10  push        dword ptr ds:[1000B1A0h]
  100052FE: FF 15 7C 80 00 10  call        dword ptr ds:[1000807Ch]    ; KERNEL32.dll!TlsSetValue
  10005304: 85 C0              test        eax,eax
  10005306: 74 15              je          1000531D
  10005308: 56                 push        esi
  10005309: E8 A9 FF FF FF     call        100052B7
  1000530E: 59                 pop         ecx
  1000530F: FF 15 78 80 00 10  call        dword ptr ds:[10008078h]    ; KERNEL32.dll!GetCurrentThreadId
  10005315: 83 4E 04 FF        or          dword ptr [esi+4],0FFFFFFFFh
  10005319: 89 06              mov         dword ptr [esi],eax
  1000531B: EB 08              jmp         10005325
  1000531D: 6A 10              push        10h
  1000531F: E8 EA E9 FF FF     call        10003D0E
  10005324: 59                 pop         ecx
  10005325: 57                 push        edi
  10005326: FF 15 88 80 00 10  call        dword ptr ds:[10008088h]    ; KERNEL32.dll!SetLastError
  1000532C: 8B C6              mov         eax,esi
  1000532E: 5F                 pop         edi
  1000532F: 5E                 pop         esi
  10005330: C3                 ret
  10005331: A1 A0 B1 00 10     mov         eax,dword ptr ds:[1000B1A0h]
  10005336: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10005339: 0F 84 91 00 00 00  je          100053D0
  1000533F: 56                 push        esi
  10005340: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10005344: 85 F6              test        esi,esi
  10005346: 75 0D              jne         10005355
  10005348: 50                 push        eax
  10005349: FF 15 8C 80 00 10  call        dword ptr ds:[1000808Ch]    ; KERNEL32.dll!TlsGetValue
  1000534F: 8B F0              mov         esi,eax
  10005351: 85 F6              test        esi,esi
  10005353: 74 6C              je          100053C1
  10005355: 8B 46 24           mov         eax,dword ptr [esi+24h]
  10005358: 85 C0              test        eax,eax
  1000535A: 74 07              je          10005363
  1000535C: 50                 push        eax
  1000535D: E8 A2 E5 FF FF     call        10003904
  10005362: 59                 pop         ecx
  10005363: 8B 46 28           mov         eax,dword ptr [esi+28h]
  10005366: 85 C0              test        eax,eax
  10005368: 74 07              je          10005371
  1000536A: 50                 push        eax
  1000536B: E8 94 E5 FF FF     call        10003904
  10005370: 59                 pop         ecx
  10005371: 8B 46 30           mov         eax,dword ptr [esi+30h]
  10005374: 85 C0              test        eax,eax
  10005376: 74 07              je          1000537F
  10005378: 50                 push        eax
  10005379: E8 86 E5 FF FF     call        10003904
  1000537E: 59                 pop         ecx
  1000537F: 8B 46 38           mov         eax,dword ptr [esi+38h]
  10005382: 85 C0              test        eax,eax
  10005384: 74 07              je          1000538D
  10005386: 50                 push        eax
  10005387: E8 78 E5 FF FF     call        10003904
  1000538C: 59                 pop         ecx
  1000538D: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10005390: 85 C0              test        eax,eax
  10005392: 74 07              je          1000539B
  10005394: 50                 push        eax
  10005395: E8 6A E5 FF FF     call        10003904
  1000539A: 59                 pop         ecx
  1000539B: 8B 46 44           mov         eax,dword ptr [esi+44h]
  1000539E: 85 C0              test        eax,eax
  100053A0: 74 07              je          100053A9
  100053A2: 50                 push        eax
  100053A3: E8 5C E5 FF FF     call        10003904
  100053A8: 59                 pop         ecx
  100053A9: 8B 46 50           mov         eax,dword ptr [esi+50h]
  100053AC: 3D 60 B2 00 10     cmp         eax,1000B260h
  100053B1: 74 07              je          100053BA
  100053B3: 50                 push        eax
  100053B4: E8 4B E5 FF FF     call        10003904
  100053B9: 59                 pop         ecx
  100053BA: 56                 push        esi
  100053BB: E8 44 E5 FF FF     call        10003904
  100053C0: 59                 pop         ecx
  100053C1: 6A 00              push        0
  100053C3: FF 35 A0 B1 00 10  push        dword ptr ds:[1000B1A0h]
  100053C9: FF 15 7C 80 00 10  call        dword ptr ds:[1000807Ch]    ; KERNEL32.dll!TlsSetValue
  100053CF: 5E                 pop         esi
  100053D0: C3                 ret
  100053D1: 55                 push        ebp
  100053D2: 8B EC              mov         ebp,esp
  100053D4: 83 EC 48           sub         esp,48h
  100053D7: 53                 push        ebx
  100053D8: 56                 push        esi
  100053D9: 57                 push        edi
  100053DA: 68 80 04 00 00     push        480h
  100053DF: E8 09 E6 FF FF     call        100039ED
  100053E4: 8B F0              mov         esi,eax
  100053E6: 59                 pop         ecx
  100053E7: 85 F6              test        esi,esi
  100053E9: 75 08              jne         100053F3
  100053EB: 6A 1B              push        1Bh
  100053ED: E8 1C E9 FF FF     call        10003D0E
  100053F2: 59                 pop         ecx
  100053F3: 89 35 00 CA 00 10  mov         dword ptr ds:[1000CA00h],esi
  100053F9: C7 05 00 CB 00 10  mov         dword ptr ds:[1000CB00h],20h
            20 00 00 00
  10005403: 8D 86 80 04 00 00  lea         eax,[esi+00000480h]
  10005409: 3B F0              cmp         esi,eax
  1000540B: 73 1E              jae         1000542B
  1000540D: 80 66 04 00        and         byte ptr [esi+4],0
  10005411: 83 0E FF           or          dword ptr [esi],0FFFFFFFFh
  10005414: 83 66 08 00        and         dword ptr [esi+8],0
  10005418: C6 46 05 0A        mov         byte ptr [esi+5],0Ah
  1000541C: A1 00 CA 00 10     mov         eax,dword ptr ds:[1000CA00h]
  10005421: 83 C6 24           add         esi,24h
  10005424: 05 80 04 00 00     add         eax,480h
  10005429: EB DE              jmp         10005409
  1000542B: 8D 45 B8           lea         eax,[ebp-48h]
  1000542E: 50                 push        eax
  1000542F: FF 15 9C 80 00 10  call        dword ptr ds:[1000809Ch]    ; KERNEL32.dll!GetStartupInfoA
  10005435: 66 83 7D EA 00     cmp         word ptr [ebp-16h],0
  1000543A: 0F 84 D1 00 00 00  je          10005511
  10005440: 8B 45 EC           mov         eax,dword ptr [ebp-14h]
  10005443: 85 C0              test        eax,eax
  10005445: 0F 84 C6 00 00 00  je          10005511
  1000544B: 8B 38              mov         edi,dword ptr [eax]
  1000544D: 8D 58 04           lea         ebx,[eax+4]
  10005450: 8D 04 3B           lea         eax,[ebx+edi]
  10005453: 89 45 FC           mov         dword ptr [ebp-4],eax
  10005456: B8 00 08 00 00     mov         eax,800h
  1000545B: 3B F8              cmp         edi,eax
  1000545D: 7C 02              jl          10005461
  1000545F: 8B F8              mov         edi,eax
  10005461: 39 3D 00 CB 00 10  cmp         dword ptr ds:[1000CB00h],edi
  10005467: 7D 56              jge         100054BF
  10005469: BE 04 CA 00 10     mov         esi,1000CA04h
  1000546E: 68 80 04 00 00     push        480h
  10005473: E8 75 E5 FF FF     call        100039ED
  10005478: 85 C0              test        eax,eax
  1000547A: 59                 pop         ecx
  1000547B: 74 3C              je          100054B9
  1000547D: 83 05 00 CB 00 10  add         dword ptr ds:[1000CB00h],20h
            20
  10005484: 89 06              mov         dword ptr [esi],eax
  10005486: 8D 88 80 04 00 00  lea         ecx,[eax+00000480h]
  1000548C: 3B C1              cmp         eax,ecx
  1000548E: 73 1C              jae         100054AC
  10005490: 80 60 04 00        and         byte ptr [eax+4],0
  10005494: 83 08 FF           or          dword ptr [eax],0FFFFFFFFh
  10005497: 83 60 08 00        and         dword ptr [eax+8],0
  1000549B: C6 40 05 0A        mov         byte ptr [eax+5],0Ah
  1000549F: 8B 0E              mov         ecx,dword ptr [esi]
  100054A1: 83 C0 24           add         eax,24h
  100054A4: 81 C1 80 04 00 00  add         ecx,480h
  100054AA: EB E0              jmp         1000548C
  100054AC: 83 C6 04           add         esi,4
  100054AF: 39 3D 00 CB 00 10  cmp         dword ptr ds:[1000CB00h],edi
  100054B5: 7C B7              jl          1000546E
  100054B7: EB 06              jmp         100054BF
  100054B9: 8B 3D 00 CB 00 10  mov         edi,dword ptr ds:[1000CB00h]
  100054BF: 33 F6              xor         esi,esi
  100054C1: 85 FF              test        edi,edi
  100054C3: 7E 4C              jle         10005511
  100054C5: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  100054C8: 8B 08              mov         ecx,dword ptr [eax]
  100054CA: 83 F9 FF           cmp         ecx,0FFFFFFFFh
  100054CD: 74 38              je          10005507
  100054CF: 8A 03              mov         al,byte ptr [ebx]
  100054D1: A8 01              test        al,1
  100054D3: 74 32              je          10005507
  100054D5: A8 08              test        al,8
  100054D7: 75 0B              jne         100054E4
  100054D9: 51                 push        ecx
  100054DA: FF 15 98 80 00 10  call        dword ptr ds:[10008098h]    ; KERNEL32.dll!GetFileType
  100054E0: 85 C0              test        eax,eax
  100054E2: 74 23              je          10005507
  100054E4: 8B CE              mov         ecx,esi
  100054E6: 8B C6              mov         eax,esi
  100054E8: C1 F9 05           sar         ecx,5
  100054EB: 83 E0 1F           and         eax,1Fh
  100054EE: 8B 0C 8D 00 CA 00  mov         ecx,dword ptr [ecx*4+1000CA00h]
            10
  100054F5: 8D 04 C0           lea         eax,[eax+eax*8]
  100054F8: 8D 04 81           lea         eax,[ecx+eax*4]
  100054FB: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  100054FE: 8B 09              mov         ecx,dword ptr [ecx]
  10005500: 89 08              mov         dword ptr [eax],ecx
  10005502: 8A 0B              mov         cl,byte ptr [ebx]
  10005504: 88 48 04           mov         byte ptr [eax+4],cl
  10005507: 83 45 FC 04        add         dword ptr [ebp-4],4
  1000550B: 46                 inc         esi
  1000550C: 43                 inc         ebx
  1000550D: 3B F7              cmp         esi,edi
  1000550F: 7C B4              jl          100054C5
  10005511: 33 DB              xor         ebx,ebx
  10005513: 8B 0D 00 CA 00 10  mov         ecx,dword ptr ds:[1000CA00h]
  10005519: 8D 04 DB           lea         eax,[ebx+ebx*8]
  1000551C: 83 3C 81 FF        cmp         dword ptr [ecx+eax*4],0FFFFFFFFh
  10005520: 8D 34 81           lea         esi,[ecx+eax*4]
  10005523: 75 4D              jne         10005572
  10005525: 85 DB              test        ebx,ebx
  10005527: C6 46 04 81        mov         byte ptr [esi+4],81h
  1000552B: 75 05              jne         10005532
  1000552D: 6A F6              push        0FFFFFFF6h
  1000552F: 58                 pop         eax
  10005530: EB 0A              jmp         1000553C
  10005532: 8B C3              mov         eax,ebx
  10005534: 48                 dec         eax
  10005535: F7 D8              neg         eax
  10005537: 1B C0              sbb         eax,eax
  10005539: 83 C0 F5           add         eax,0FFFFFFF5h
  1000553C: 50                 push        eax
  1000553D: FF 15 94 80 00 10  call        dword ptr ds:[10008094h]    ; KERNEL32.dll!GetStdHandle
  10005543: 8B F8              mov         edi,eax
  10005545: 83 FF FF           cmp         edi,0FFFFFFFFh
  10005548: 74 17              je          10005561
  1000554A: 57                 push        edi
  1000554B: FF 15 98 80 00 10  call        dword ptr ds:[10008098h]    ; KERNEL32.dll!GetFileType
  10005551: 85 C0              test        eax,eax
  10005553: 74 0C              je          10005561
  10005555: 25 FF 00 00 00     and         eax,0FFh
  1000555A: 89 3E              mov         dword ptr [esi],edi
  1000555C: 83 F8 02           cmp         eax,2
  1000555F: 75 06              jne         10005567
  10005561: 80 4E 04 40        or          byte ptr [esi+4],40h
  10005565: EB 0F              jmp         10005576
  10005567: 83 F8 03           cmp         eax,3
  1000556A: 75 0A              jne         10005576
  1000556C: 80 4E 04 08        or          byte ptr [esi+4],8
  10005570: EB 04              jmp         10005576
  10005572: 80 4E 04 80        or          byte ptr [esi+4],80h
  10005576: 43                 inc         ebx
  10005577: 83 FB 03           cmp         ebx,3
  1000557A: 7C 97              jl          10005513
  1000557C: FF 35 00 CB 00 10  push        dword ptr ds:[1000CB00h]
  10005582: FF 15 90 80 00 10  call        dword ptr ds:[10008090h]    ; KERNEL32.dll!SetHandleCount
  10005588: 5F                 pop         edi
  10005589: 5E                 pop         esi
  1000558A: 5B                 pop         ebx
  1000558B: C9                 leave
  1000558C: C3                 ret
  1000558D: 53                 push        ebx
  1000558E: 56                 push        esi
  1000558F: 57                 push        edi
  10005590: BE 00 CA 00 10     mov         esi,1000CA00h
  10005595: 8B 06              mov         eax,dword ptr [esi]
  10005597: 85 C0              test        eax,eax
  10005599: 74 37              je          100055D2
  1000559B: 8B F8              mov         edi,eax
  1000559D: 05 80 04 00 00     add         eax,480h
  100055A2: 3B F8              cmp         edi,eax
  100055A4: 73 21              jae         100055C7
  100055A6: 8D 5F 0C           lea         ebx,[edi+0Ch]
  100055A9: 83 7B FC 00        cmp         dword ptr [ebx-4],0
  100055AD: 74 07              je          100055B6
  100055AF: 53                 push        ebx
  100055B0: FF 15 5C 80 00 10  call        dword ptr ds:[1000805Ch]    ; KERNEL32.dll!DeleteCriticalSection
  100055B6: 8B 06              mov         eax,dword ptr [esi]
  100055B8: 83 C7 24           add         edi,24h
  100055BB: 05 80 04 00 00     add         eax,480h
  100055C0: 83 C3 24           add         ebx,24h
  100055C3: 3B F8              cmp         edi,eax
  100055C5: 72 E2              jb          100055A9
  100055C7: FF 36              push        dword ptr [esi]
  100055C9: E8 36 E3 FF FF     call        10003904
  100055CE: 83 26 00           and         dword ptr [esi],0
  100055D1: 59                 pop         ecx
  100055D2: 83 C6 04           add         esi,4
  100055D5: 81 FE 00 CB 00 10  cmp         esi,1000CB00h
  100055DB: 7C B8              jl          10005595
  100055DD: 5F                 pop         edi
  100055DE: 5E                 pop         esi
  100055DF: 5B                 pop         ebx
  100055E0: C3                 ret
  100055E1: 53                 push        ebx
  100055E2: 33 DB              xor         ebx,ebx
  100055E4: 39 1D 08 CB 00 10  cmp         dword ptr ds:[1000CB08h],ebx
  100055EA: 56                 push        esi
  100055EB: 57                 push        edi
  100055EC: 75 05              jne         100055F3
  100055EE: E8 50 13 00 00     call        10006943
  100055F3: 8B 35 6C C4 00 10  mov         esi,dword ptr ds:[1000C46Ch]
  100055F9: 33 FF              xor         edi,edi
  100055FB: 8A 06              mov         al,byte ptr [esi]
  100055FD: 3A C3              cmp         al,bl
  100055FF: 74 12              je          10005613
  10005601: 3C 3D              cmp         al,3Dh
  10005603: 74 01              je          10005606
  10005605: 47                 inc         edi
  10005606: 56                 push        esi
  10005607: E8 E4 0E 00 00     call        100064F0
  1000560C: 59                 pop         ecx
  1000560D: 8D 74 06 01        lea         esi,[esi+eax+1]
  10005611: EB E8              jmp         100055FB
  10005613: 8D 04 BD 04 00 00  lea         eax,[edi*4+00000004h]
            00
  1000561A: 50                 push        eax
  1000561B: E8 CD E3 FF FF     call        100039ED
  10005620: 8B F0              mov         esi,eax
  10005622: 59                 pop         ecx
  10005623: 3B F3              cmp         esi,ebx
  10005625: 89 35 08 C5 00 10  mov         dword ptr ds:[1000C508h],esi
  1000562B: 75 08              jne         10005635
  1000562D: 6A 09              push        9
  1000562F: E8 DA E6 FF FF     call        10003D0E
  10005634: 59                 pop         ecx
  10005635: 8B 3D 6C C4 00 10  mov         edi,dword ptr ds:[1000C46Ch]
  1000563B: 38 1F              cmp         byte ptr [edi],bl
  1000563D: 74 39              je          10005678
  1000563F: 55                 push        ebp
  10005640: 57                 push        edi
  10005641: E8 AA 0E 00 00     call        100064F0
  10005646: 8B E8              mov         ebp,eax
  10005648: 59                 pop         ecx
  10005649: 45                 inc         ebp
  1000564A: 80 3F 3D           cmp         byte ptr [edi],3Dh
  1000564D: 74 22              je          10005671
  1000564F: 55                 push        ebp
  10005650: E8 98 E3 FF FF     call        100039ED
  10005655: 3B C3              cmp         eax,ebx
  10005657: 59                 pop         ecx
  10005658: 89 06              mov         dword ptr [esi],eax
  1000565A: 75 08              jne         10005664
  1000565C: 6A 09              push        9
  1000565E: E8 AB E6 FF FF     call        10003D0E
  10005663: 59                 pop         ecx
  10005664: 57                 push        edi
  10005665: FF 36              push        dword ptr [esi]
  10005667: E8 94 0D 00 00     call        10006400
  1000566C: 59                 pop         ecx
  1000566D: 83 C6 04           add         esi,4
  10005670: 59                 pop         ecx
  10005671: 03 FD              add         edi,ebp
  10005673: 38 1F              cmp         byte ptr [edi],bl
  10005675: 75 C9              jne         10005640
  10005677: 5D                 pop         ebp
  10005678: FF 35 6C C4 00 10  push        dword ptr ds:[1000C46Ch]
  1000567E: E8 81 E2 FF FF     call        10003904
  10005683: 59                 pop         ecx
  10005684: 89 1D 6C C4 00 10  mov         dword ptr ds:[1000C46Ch],ebx
  1000568A: 89 1E              mov         dword ptr [esi],ebx
  1000568C: 5F                 pop         edi
  1000568D: 5E                 pop         esi
  1000568E: C7 05 04 CB 00 10  mov         dword ptr ds:[1000CB04h],1
            01 00 00 00
  10005698: 5B                 pop         ebx
  10005699: C3                 ret
  1000569A: 55                 push        ebp
  1000569B: 8B EC              mov         ebp,esp
  1000569D: 51                 push        ecx
  1000569E: 51                 push        ecx
  1000569F: 53                 push        ebx
  100056A0: 33 DB              xor         ebx,ebx
  100056A2: 39 1D 08 CB 00 10  cmp         dword ptr ds:[1000CB08h],ebx
  100056A8: 56                 push        esi
  100056A9: 57                 push        edi
  100056AA: 75 05              jne         100056B1
  100056AC: E8 92 12 00 00     call        10006943
  100056B1: BE 2C C5 00 10     mov         esi,1000C52Ch
  100056B6: 68 04 01 00 00     push        104h
  100056BB: 56                 push        esi
  100056BC: 53                 push        ebx
  100056BD: FF 15 3C 80 00 10  call        dword ptr ds:[1000803Ch]    ; KERNEL32.dll!GetModuleFileNameA
  100056C3: A1 3C CB 00 10     mov         eax,dword ptr ds:[1000CB3Ch]
  100056C8: 89 35 18 C5 00 10  mov         dword ptr ds:[1000C518h],esi
  100056CE: 8B FE              mov         edi,esi
  100056D0: 38 18              cmp         byte ptr [eax],bl
  100056D2: 74 02              je          100056D6
  100056D4: 8B F8              mov         edi,eax
  100056D6: 8D 45 F8           lea         eax,[ebp-8]
  100056D9: 50                 push        eax
  100056DA: 8D 45 FC           lea         eax,[ebp-4]
  100056DD: 50                 push        eax
  100056DE: 53                 push        ebx
  100056DF: 53                 push        ebx
  100056E0: 57                 push        edi
  100056E1: E8 4D 00 00 00     call        10005733
  100056E6: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  100056E9: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  100056EC: 8D 04 88           lea         eax,[eax+ecx*4]
  100056EF: 50                 push        eax
  100056F0: E8 F8 E2 FF FF     call        100039ED
  100056F5: 8B F0              mov         esi,eax
  100056F7: 83 C4 18           add         esp,18h
  100056FA: 3B F3              cmp         esi,ebx
  100056FC: 75 08              jne         10005706
  100056FE: 6A 08              push        8
  10005700: E8 09 E6 FF FF     call        10003D0E
  10005705: 59                 pop         ecx
  10005706: 8D 45 F8           lea         eax,[ebp-8]
  10005709: 50                 push        eax
  1000570A: 8D 45 FC           lea         eax,[ebp-4]
  1000570D: 50                 push        eax
  1000570E: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10005711: 8D 04 86           lea         eax,[esi+eax*4]
  10005714: 50                 push        eax
  10005715: 56                 push        esi
  10005716: 57                 push        edi
  10005717: E8 17 00 00 00     call        10005733
  1000571C: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1000571F: 83 C4 14           add         esp,14h
  10005722: 48                 dec         eax
  10005723: 89 35 00 C5 00 10  mov         dword ptr ds:[1000C500h],esi
  10005729: 5F                 pop         edi
  1000572A: 5E                 pop         esi
  1000572B: A3 FC C4 00 10     mov         dword ptr ds:[1000C4FCh],eax
  10005730: 5B                 pop         ebx
  10005731: C9                 leave
  10005732: C3                 ret
  10005733: 55                 push        ebp
  10005734: 8B EC              mov         ebp,esp
  10005736: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  10005739: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1000573C: 53                 push        ebx
  1000573D: 56                 push        esi
  1000573E: 83 21 00           and         dword ptr [ecx],0
  10005741: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  10005744: 57                 push        edi
  10005745: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  10005748: C7 00 01 00 00 00  mov         dword ptr [eax],1
  1000574E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10005751: 85 FF              test        edi,edi
  10005753: 74 08              je          1000575D
  10005755: 89 37              mov         dword ptr [edi],esi
  10005757: 83 C7 04           add         edi,4
  1000575A: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000575D: 80 38 22           cmp         byte ptr [eax],22h
  10005760: 75 44              jne         100057A6
  10005762: 8A 50 01           mov         dl,byte ptr [eax+1]
  10005765: 40                 inc         eax
  10005766: 80 FA 22           cmp         dl,22h
  10005769: 74 29              je          10005794
  1000576B: 84 D2              test        dl,dl
  1000576D: 74 25              je          10005794
  1000576F: 0F B6 D2           movzx       edx,dl
  10005772: F6 82 E1 C8 00 10  test        byte ptr [edx+1000C8E1h],4
            04
  10005779: 74 0C              je          10005787
  1000577B: FF 01              inc         dword ptr [ecx]
  1000577D: 85 F6              test        esi,esi
  1000577F: 74 06              je          10005787
  10005781: 8A 10              mov         dl,byte ptr [eax]
  10005783: 88 16              mov         byte ptr [esi],dl
  10005785: 46                 inc         esi
  10005786: 40                 inc         eax
  10005787: FF 01              inc         dword ptr [ecx]
  10005789: 85 F6              test        esi,esi
  1000578B: 74 D5              je          10005762
  1000578D: 8A 10              mov         dl,byte ptr [eax]
  1000578F: 88 16              mov         byte ptr [esi],dl
  10005791: 46                 inc         esi
  10005792: EB CE              jmp         10005762
  10005794: FF 01              inc         dword ptr [ecx]
  10005796: 85 F6              test        esi,esi
  10005798: 74 04              je          1000579E
  1000579A: 80 26 00           and         byte ptr [esi],0
  1000579D: 46                 inc         esi
  1000579E: 80 38 22           cmp         byte ptr [eax],22h
  100057A1: 75 46              jne         100057E9
  100057A3: 40                 inc         eax
  100057A4: EB 43              jmp         100057E9
  100057A6: FF 01              inc         dword ptr [ecx]
  100057A8: 85 F6              test        esi,esi
  100057AA: 74 05              je          100057B1
  100057AC: 8A 10              mov         dl,byte ptr [eax]
  100057AE: 88 16              mov         byte ptr [esi],dl
  100057B0: 46                 inc         esi
  100057B1: 8A 10              mov         dl,byte ptr [eax]
  100057B3: 40                 inc         eax
  100057B4: 0F B6 DA           movzx       ebx,dl
  100057B7: F6 83 E1 C8 00 10  test        byte ptr [ebx+1000C8E1h],4
            04
  100057BE: 74 0C              je          100057CC
  100057C0: FF 01              inc         dword ptr [ecx]
  100057C2: 85 F6              test        esi,esi
  100057C4: 74 05              je          100057CB
  100057C6: 8A 18              mov         bl,byte ptr [eax]
  100057C8: 88 1E              mov         byte ptr [esi],bl
  100057CA: 46                 inc         esi
  100057CB: 40                 inc         eax
  100057CC: 80 FA 20           cmp         dl,20h
  100057CF: 74 09              je          100057DA
  100057D1: 84 D2              test        dl,dl
  100057D3: 74 09              je          100057DE
  100057D5: 80 FA 09           cmp         dl,9
  100057D8: 75 CC              jne         100057A6
  100057DA: 84 D2              test        dl,dl
  100057DC: 75 03              jne         100057E1
  100057DE: 48                 dec         eax
  100057DF: EB 08              jmp         100057E9
  100057E1: 85 F6              test        esi,esi
  100057E3: 74 04              je          100057E9
  100057E5: 80 66 FF 00        and         byte ptr [esi-1],0
  100057E9: 83 65 18 00        and         dword ptr [ebp+18h],0
  100057ED: 80 38 00           cmp         byte ptr [eax],0
  100057F0: 0F 84 E0 00 00 00  je          100058D6
  100057F6: 8A 10              mov         dl,byte ptr [eax]
  100057F8: 80 FA 20           cmp         dl,20h
  100057FB: 74 05              je          10005802
  100057FD: 80 FA 09           cmp         dl,9
  10005800: 75 03              jne         10005805
  10005802: 40                 inc         eax
  10005803: EB F1              jmp         100057F6
  10005805: 80 38 00           cmp         byte ptr [eax],0
  10005808: 0F 84 C8 00 00 00  je          100058D6
  1000580E: 85 FF              test        edi,edi
  10005810: 74 08              je          1000581A
  10005812: 89 37              mov         dword ptr [edi],esi
  10005814: 83 C7 04           add         edi,4
  10005817: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000581A: 8B 55 14           mov         edx,dword ptr [ebp+14h]
  1000581D: FF 02              inc         dword ptr [edx]
  1000581F: C7 45 08 01 00 00  mov         dword ptr [ebp+8],1
            00
  10005826: 33 DB              xor         ebx,ebx
  10005828: 80 38 5C           cmp         byte ptr [eax],5Ch
  1000582B: 75 04              jne         10005831
  1000582D: 40                 inc         eax
  1000582E: 43                 inc         ebx
  1000582F: EB F7              jmp         10005828
  10005831: 80 38 22           cmp         byte ptr [eax],22h
  10005834: 75 2C              jne         10005862
  10005836: F6 C3 01           test        bl,1
  10005839: 75 25              jne         10005860
  1000583B: 33 FF              xor         edi,edi
  1000583D: 39 7D 18           cmp         dword ptr [ebp+18h],edi
  10005840: 74 0D              je          1000584F
  10005842: 80 78 01 22        cmp         byte ptr [eax+1],22h
  10005846: 8D 50 01           lea         edx,[eax+1]
  10005849: 75 04              jne         1000584F
  1000584B: 8B C2              mov         eax,edx
  1000584D: EB 03              jmp         10005852
  1000584F: 89 7D 08           mov         dword ptr [ebp+8],edi
  10005852: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  10005855: 33 D2              xor         edx,edx
  10005857: 39 55 18           cmp         dword ptr [ebp+18h],edx
  1000585A: 0F 94 C2           sete        dl
  1000585D: 89 55 18           mov         dword ptr [ebp+18h],edx
  10005860: D1 EB              shr         ebx,1
  10005862: 8B D3              mov         edx,ebx
  10005864: 4B                 dec         ebx
  10005865: 85 D2              test        edx,edx
  10005867: 74 0E              je          10005877
  10005869: 43                 inc         ebx
  1000586A: 85 F6              test        esi,esi
  1000586C: 74 04              je          10005872
  1000586E: C6 06 5C           mov         byte ptr [esi],5Ch
  10005871: 46                 inc         esi
  10005872: FF 01              inc         dword ptr [ecx]
  10005874: 4B                 dec         ebx
  10005875: 75 F3              jne         1000586A
  10005877: 8A 10              mov         dl,byte ptr [eax]
  10005879: 84 D2              test        dl,dl
  1000587B: 74 4A              je          100058C7
  1000587D: 83 7D 18 00        cmp         dword ptr [ebp+18h],0
  10005881: 75 0A              jne         1000588D
  10005883: 80 FA 20           cmp         dl,20h
  10005886: 74 3F              je          100058C7
  10005888: 80 FA 09           cmp         dl,9
  1000588B: 74 3A              je          100058C7
  1000588D: 83 7D 08 00        cmp         dword ptr [ebp+8],0
  10005891: 74 2E              je          100058C1
  10005893: 85 F6              test        esi,esi
  10005895: 74 19              je          100058B0
  10005897: 0F B6 DA           movzx       ebx,dl
  1000589A: F6 83 E1 C8 00 10  test        byte ptr [ebx+1000C8E1h],4
            04
  100058A1: 74 06              je          100058A9
  100058A3: 88 16              mov         byte ptr [esi],dl
  100058A5: 46                 inc         esi
  100058A6: 40                 inc         eax
  100058A7: FF 01              inc         dword ptr [ecx]
  100058A9: 8A 10              mov         dl,byte ptr [eax]
  100058AB: 88 16              mov         byte ptr [esi],dl
  100058AD: 46                 inc         esi
  100058AE: EB 0F              jmp         100058BF
  100058B0: 0F B6 D2           movzx       edx,dl
  100058B3: F6 82 E1 C8 00 10  test        byte ptr [edx+1000C8E1h],4
            04
  100058BA: 74 03              je          100058BF
  100058BC: 40                 inc         eax
  100058BD: FF 01              inc         dword ptr [ecx]
  100058BF: FF 01              inc         dword ptr [ecx]
  100058C1: 40                 inc         eax
  100058C2: E9 58 FF FF FF     jmp         1000581F
  100058C7: 85 F6              test        esi,esi
  100058C9: 74 04              je          100058CF
  100058CB: 80 26 00           and         byte ptr [esi],0
  100058CE: 46                 inc         esi
  100058CF: FF 01              inc         dword ptr [ecx]
  100058D1: E9 17 FF FF FF     jmp         100057ED
  100058D6: 85 FF              test        edi,edi
  100058D8: 74 03              je          100058DD
  100058DA: 83 27 00           and         dword ptr [edi],0
  100058DD: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  100058E0: 5F                 pop         edi
  100058E1: 5E                 pop         esi
  100058E2: 5B                 pop         ebx
  100058E3: FF 00              inc         dword ptr [eax]
  100058E5: 5D                 pop         ebp
  100058E6: C3                 ret
  100058E7: 51                 push        ecx
  100058E8: 51                 push        ecx
  100058E9: A1 30 C6 00 10     mov         eax,dword ptr ds:[1000C630h]
  100058EE: 53                 push        ebx
  100058EF: 55                 push        ebp
  100058F0: 8B 2D B0 80 00 10  mov         ebp,dword ptr ds:[100080B0h]    ; KERNEL32.dll!GetEnvironmentStringsW
  100058F6: 56                 push        esi
  100058F7: 57                 push        edi
  100058F8: 33 DB              xor         ebx,ebx
  100058FA: 33 F6              xor         esi,esi
  100058FC: 33 FF              xor         edi,edi
  100058FE: 3B C3              cmp         eax,ebx
  10005900: 75 33              jne         10005935
  10005902: FF D5              call        ebp
  10005904: 8B F0              mov         esi,eax
  10005906: 3B F3              cmp         esi,ebx
  10005908: 74 0C              je          10005916
  1000590A: C7 05 30 C6 00 10  mov         dword ptr ds:[1000C630h],1
            01 00 00 00
  10005914: EB 28              jmp         1000593E
  10005916: FF 15 AC 80 00 10  call        dword ptr ds:[100080ACh]    ; KERNEL32.dll!GetEnvironmentStrings
  1000591C: 8B F8              mov         edi,eax
  1000591E: 3B FB              cmp         edi,ebx
  10005920: 0F 84 EA 00 00 00  je          10005A10
  10005926: C7 05 30 C6 00 10  mov         dword ptr ds:[1000C630h],2
            02 00 00 00
  10005930: E9 8F 00 00 00     jmp         100059C4
  10005935: 83 F8 01           cmp         eax,1
  10005938: 0F 85 81 00 00 00  jne         100059BF
  1000593E: 3B F3              cmp         esi,ebx
  10005940: 75 0C              jne         1000594E
  10005942: FF D5              call        ebp
  10005944: 8B F0              mov         esi,eax
  10005946: 3B F3              cmp         esi,ebx
  10005948: 0F 84 C2 00 00 00  je          10005A10
  1000594E: 66 39 1E           cmp         word ptr [esi],bx
  10005951: 8B C6              mov         eax,esi
  10005953: 74 0E              je          10005963
  10005955: 40                 inc         eax
  10005956: 40                 inc         eax
  10005957: 66 39 18           cmp         word ptr [eax],bx
  1000595A: 75 F9              jne         10005955
  1000595C: 40                 inc         eax
  1000595D: 40                 inc         eax
  1000595E: 66 39 18           cmp         word ptr [eax],bx
  10005961: 75 F2              jne         10005955
  10005963: 2B C6              sub         eax,esi
  10005965: 8B 3D A8 80 00 10  mov         edi,dword ptr ds:[100080A8h]    ; KERNEL32.dll!WideCharToMultiByte
  1000596B: D1 F8              sar         eax,1
  1000596D: 53                 push        ebx
  1000596E: 53                 push        ebx
  1000596F: 40                 inc         eax
  10005970: 53                 push        ebx
  10005971: 53                 push        ebx
  10005972: 50                 push        eax
  10005973: 56                 push        esi
  10005974: 53                 push        ebx
  10005975: 53                 push        ebx
  10005976: 89 44 24 34        mov         dword ptr [esp+34h],eax
  1000597A: FF D7              call        edi
  1000597C: 8B E8              mov         ebp,eax
  1000597E: 3B EB              cmp         ebp,ebx
  10005980: 74 32              je          100059B4
  10005982: 55                 push        ebp
  10005983: E8 65 E0 FF FF     call        100039ED
  10005988: 3B C3              cmp         eax,ebx
  1000598A: 59                 pop         ecx
  1000598B: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1000598F: 74 23              je          100059B4
  10005991: 53                 push        ebx
  10005992: 53                 push        ebx
  10005993: 55                 push        ebp
  10005994: 50                 push        eax
  10005995: FF 74 24 24        push        dword ptr [esp+24h]
  10005999: 56                 push        esi
  1000599A: 53                 push        ebx
  1000599B: 53                 push        ebx
  1000599C: FF D7              call        edi
  1000599E: 85 C0              test        eax,eax
  100059A0: 75 0E              jne         100059B0
  100059A2: FF 74 24 10        push        dword ptr [esp+10h]
  100059A6: E8 59 DF FF FF     call        10003904
  100059AB: 59                 pop         ecx
  100059AC: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  100059B0: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  100059B4: 56                 push        esi
  100059B5: FF 15 A4 80 00 10  call        dword ptr ds:[100080A4h]    ; KERNEL32.dll!FreeEnvironmentStringsW
  100059BB: 8B C3              mov         eax,ebx
  100059BD: EB 53              jmp         10005A12
  100059BF: 83 F8 02           cmp         eax,2
  100059C2: 75 4C              jne         10005A10
  100059C4: 3B FB              cmp         edi,ebx
  100059C6: 75 0C              jne         100059D4
  100059C8: FF 15 AC 80 00 10  call        dword ptr ds:[100080ACh]    ; KERNEL32.dll!GetEnvironmentStrings
  100059CE: 8B F8              mov         edi,eax
  100059D0: 3B FB              cmp         edi,ebx
  100059D2: 74 3C              je          10005A10
  100059D4: 38 1F              cmp         byte ptr [edi],bl
  100059D6: 8B C7              mov         eax,edi
  100059D8: 74 0A              je          100059E4
  100059DA: 40                 inc         eax
  100059DB: 38 18              cmp         byte ptr [eax],bl
  100059DD: 75 FB              jne         100059DA
  100059DF: 40                 inc         eax
  100059E0: 38 18              cmp         byte ptr [eax],bl
  100059E2: 75 F6              jne         100059DA
  100059E4: 2B C7              sub         eax,edi
  100059E6: 40                 inc         eax
  100059E7: 8B E8              mov         ebp,eax
  100059E9: 55                 push        ebp
  100059EA: E8 FE DF FF FF     call        100039ED
  100059EF: 8B F0              mov         esi,eax
  100059F1: 59                 pop         ecx
  100059F2: 3B F3              cmp         esi,ebx
  100059F4: 75 04              jne         100059FA
  100059F6: 33 F6              xor         esi,esi
  100059F8: EB 0B              jmp         10005A05
  100059FA: 55                 push        ebp
  100059FB: 57                 push        edi
  100059FC: 56                 push        esi
  100059FD: E8 5E 0F 00 00     call        10006960
  10005A02: 83 C4 0C           add         esp,0Ch
  10005A05: 57                 push        edi
  10005A06: FF 15 A0 80 00 10  call        dword ptr ds:[100080A0h]    ; KERNEL32.dll!FreeEnvironmentStringsA
  10005A0C: 8B C6              mov         eax,esi
  10005A0E: EB 02              jmp         10005A12
  10005A10: 33 C0              xor         eax,eax
  10005A12: 5F                 pop         edi
  10005A13: 5E                 pop         esi
  10005A14: 5D                 pop         ebp
  10005A15: 5B                 pop         ebx
  10005A16: 59                 pop         ecx
  10005A17: 59                 pop         ecx
  10005A18: C3                 ret
  10005A19: 6A 01              push        1
  10005A1B: 58                 pop         eax
  10005A1C: C2 0C 00           ret         0Ch
  10005A1F: A1 74 C4 00 10     mov         eax,dword ptr ds:[1000C474h]
  10005A24: 83 F8 01           cmp         eax,1
  10005A27: 74 0D              je          10005A36
  10005A29: 85 C0              test        eax,eax
  10005A2B: 75 2A              jne         10005A57
  10005A2D: 83 3D 78 C4 00 10  cmp         dword ptr ds:[1000C478h],1
            01
  10005A34: 75 21              jne         10005A57
  10005A36: 68 FC 00 00 00     push        0FCh
  10005A3B: E8 18 00 00 00     call        10005A58
  10005A40: A1 34 C6 00 10     mov         eax,dword ptr ds:[1000C634h]
  10005A45: 59                 pop         ecx
  10005A46: 85 C0              test        eax,eax
  10005A48: 74 02              je          10005A4C
  10005A4A: FF D0              call        eax
  10005A4C: 68 FF 00 00 00     push        0FFh
  10005A51: E8 02 00 00 00     call        10005A58
  10005A56: 59                 pop         ecx
  10005A57: C3                 ret
  10005A58: 55                 push        ebp
  10005A59: 8B EC              mov         ebp,esp
  10005A5B: 81 EC A4 01 00 00  sub         esp,1A4h
  10005A61: 8B 55 08           mov         edx,dword ptr [ebp+8]
  10005A64: 33 C9              xor         ecx,ecx
  10005A66: B8 D0 B1 00 10     mov         eax,1000B1D0h
  10005A6B: 3B 10              cmp         edx,dword ptr [eax]
  10005A6D: 74 0B              je          10005A7A
  10005A6F: 83 C0 08           add         eax,8
  10005A72: 41                 inc         ecx
  10005A73: 3D 60 B2 00 10     cmp         eax,1000B260h
  10005A78: 7C F1              jl          10005A6B
  10005A7A: 56                 push        esi
  10005A7B: 8B F1              mov         esi,ecx
  10005A7D: C1 E6 03           shl         esi,3
  10005A80: 3B 96 D0 B1 00 10  cmp         edx,dword ptr [esi+1000B1D0h]
  10005A86: 0F 85 1C 01 00 00  jne         10005BA8
  10005A8C: A1 74 C4 00 10     mov         eax,dword ptr ds:[1000C474h]
  10005A91: 83 F8 01           cmp         eax,1
  10005A94: 0F 84 E8 00 00 00  je          10005B82
  10005A9A: 85 C0              test        eax,eax
  10005A9C: 75 0D              jne         10005AAB
  10005A9E: 83 3D 78 C4 00 10  cmp         dword ptr ds:[1000C478h],1
            01
  10005AA5: 0F 84 D7 00 00 00  je          10005B82
  10005AAB: 81 FA FC 00 00 00  cmp         edx,0FCh
  10005AB1: 0F 84 F1 00 00 00  je          10005BA8
  10005AB7: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  10005ABD: 68 04 01 00 00     push        104h
  10005AC2: 50                 push        eax
  10005AC3: 6A 00              push        0
  10005AC5: FF 15 3C 80 00 10  call        dword ptr ds:[1000803Ch]    ; KERNEL32.dll!GetModuleFileNameA
  10005ACB: 85 C0              test        eax,eax
  10005ACD: 75 13              jne         10005AE2
  10005ACF: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  10005AD5: 68 20 84 00 10     push        10008420h    ; "<program name unknown>"
  10005ADA: 50                 push        eax
  10005ADB: E8 20 09 00 00     call        10006400
  10005AE0: 59                 pop         ecx
  10005AE1: 59                 pop         ecx
  10005AE2: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  10005AE8: 57                 push        edi
  10005AE9: 50                 push        eax
  10005AEA: 8D BD 5C FE FF FF  lea         edi,[ebp+FFFFFE5Ch]
  10005AF0: E8 FB 09 00 00     call        100064F0
  10005AF5: 40                 inc         eax
  10005AF6: 59                 pop         ecx
  10005AF7: 83 F8 3C           cmp         eax,3Ch
  10005AFA: 76 29              jbe         10005B25
  10005AFC: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  10005B02: 50                 push        eax
  10005B03: E8 E8 09 00 00     call        100064F0
  10005B08: 8B F8              mov         edi,eax
  10005B0A: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  10005B10: 83 E8 3B           sub         eax,3Bh
  10005B13: 6A 03              push        3
  10005B15: 03 F8              add         edi,eax
  10005B17: 68 1C 84 00 10     push        1000841Ch    ; "..."
  10005B1C: 57                 push        edi
  10005B1D: E8 AE DC FF FF     call        100037D0
  10005B22: 83 C4 10           add         esp,10h
  10005B25: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  10005B2B: 68 00 84 00 10     push        10008400h
  10005B30: 50                 push        eax
  10005B31: E8 CA 08 00 00     call        10006400
  10005B36: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  10005B3C: 57                 push        edi
  10005B3D: 50                 push        eax
  10005B3E: E8 CD 08 00 00     call        10006410
  10005B43: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  10005B49: 68 FC 83 00 10     push        100083FCh
  10005B4E: 50                 push        eax
  10005B4F: E8 BC 08 00 00     call        10006410
  10005B54: FF B6 D4 B1 00 10  push        dword ptr [esi+1000B1D4h]
  10005B5A: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  10005B60: 50                 push        eax
  10005B61: E8 AA 08 00 00     call        10006410
  10005B66: 68 10 20 01 00     push        12010h
  10005B6B: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  10005B71: 68 D4 83 00 10     push        100083D4h    ; "Microsoft Visual C++ Runtime Library"
  10005B76: 50                 push        eax
  10005B77: E8 19 11 00 00     call        10006C95
  10005B7C: 83 C4 2C           add         esp,2Ch
  10005B7F: 5F                 pop         edi
  10005B80: EB 26              jmp         10005BA8
  10005B82: 8D 45 08           lea         eax,[ebp+8]
  10005B85: 8D B6 D4 B1 00 10  lea         esi,[esi+1000B1D4h]
  10005B8B: 6A 00              push        0
  10005B8D: 50                 push        eax
  10005B8E: FF 36              push        dword ptr [esi]
  10005B90: E8 5B 09 00 00     call        100064F0
  10005B95: 59                 pop         ecx
  10005B96: 50                 push        eax
  10005B97: FF 36              push        dword ptr [esi]
  10005B99: 6A F4              push        0FFFFFFF4h
  10005B9B: FF 15 94 80 00 10  call        dword ptr ds:[10008094h]    ; KERNEL32.dll!GetStdHandle
  10005BA1: 50                 push        eax
  10005BA2: FF 15 18 80 00 10  call        dword ptr ds:[10008018h]    ; KERNEL32.dll!WriteFile
  10005BA8: 5E                 pop         esi
  10005BA9: C9                 leave
  10005BAA: C3                 ret
  10005BAB: 6A 00              push        0
  10005BAD: FF 74 24 10        push        dword ptr [esp+10h]
  10005BB1: FF 74 24 10        push        dword ptr [esp+10h]
  10005BB5: FF 74 24 10        push        dword ptr [esp+10h]
  10005BB9: E8 04 00 00 00     call        10005BC2
  10005BBE: 83 C4 10           add         esp,10h
  10005BC1: C3                 ret
  10005BC2: 55                 push        ebp
  10005BC3: 8B EC              mov         ebp,esp
  10005BC5: 83 EC 0C           sub         esp,0Ch
  10005BC8: 53                 push        ebx
  10005BC9: 83 65 F8 00        and         dword ptr [ebp-8],0
  10005BCD: 56                 push        esi
  10005BCE: 57                 push        edi
  10005BCF: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10005BD2: 8A 1F              mov         bl,byte ptr [edi]
  10005BD4: 8D 77 01           lea         esi,[edi+1]
  10005BD7: 89 75 FC           mov         dword ptr [ebp-4],esi
  10005BDA: 83 3D 64 B7 00 10  cmp         dword ptr ds:[1000B764h],1
            01
  10005BE1: 7E 0F              jle         10005BF2
  10005BE3: 0F B6 C3           movzx       eax,bl
  10005BE6: 6A 08              push        8
  10005BE8: 50                 push        eax
  10005BE9: E8 74 12 00 00     call        10006E62
  10005BEE: 59                 pop         ecx
  10005BEF: 59                 pop         ecx
  10005BF0: EB 0F              jmp         10005C01
  10005BF2: 8B 0D 58 B5 00 10  mov         ecx,dword ptr ds:[1000B558h]
  10005BF8: 0F B6 C3           movzx       eax,bl
  10005BFB: 8A 04 41           mov         al,byte ptr [ecx+eax*2]
  10005BFE: 83 E0 08           and         eax,8
  10005C01: 85 C0              test        eax,eax
  10005C03: 74 05              je          10005C0A
  10005C05: 8A 1E              mov         bl,byte ptr [esi]
  10005C07: 46                 inc         esi
  10005C08: EB D0              jmp         10005BDA
  10005C0A: 80 FB 2D           cmp         bl,2Dh
  10005C0D: 89 75 FC           mov         dword ptr [ebp-4],esi
  10005C10: 75 06              jne         10005C18
  10005C12: 83 4D 14 02        or          dword ptr [ebp+14h],2
  10005C16: EB 05              jmp         10005C1D
  10005C18: 80 FB 2B           cmp         bl,2Bh
  10005C1B: 75 06              jne         10005C23
  10005C1D: 8A 1E              mov         bl,byte ptr [esi]
  10005C1F: 46                 inc         esi
  10005C20: 89 75 FC           mov         dword ptr [ebp-4],esi
  10005C23: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10005C26: 85 C0              test        eax,eax
  10005C28: 0F 8C 89 01 00 00  jl          10005DB7
  10005C2E: 83 F8 01           cmp         eax,1
  10005C31: 0F 84 80 01 00 00  je          10005DB7
  10005C37: 83 F8 24           cmp         eax,24h
  10005C3A: 0F 8F 77 01 00 00  jg          10005DB7
  10005C40: 6A 10              push        10h
  10005C42: 85 C0              test        eax,eax
  10005C44: 59                 pop         ecx
  10005C45: 75 24              jne         10005C6B
  10005C47: 80 FB 30           cmp         bl,30h
  10005C4A: 74 09              je          10005C55
  10005C4C: C7 45 10 0A 00 00  mov         dword ptr [ebp+10h],0Ah
            00
  10005C53: EB 32              jmp         10005C87
  10005C55: 8A 06              mov         al,byte ptr [esi]
  10005C57: 3C 78              cmp         al,78h
  10005C59: 74 0D              je          10005C68
  10005C5B: 3C 58              cmp         al,58h
  10005C5D: 74 09              je          10005C68
  10005C5F: C7 45 10 08 00 00  mov         dword ptr [ebp+10h],8
            00
  10005C66: EB 1F              jmp         10005C87
  10005C68: 89 4D 10           mov         dword ptr [ebp+10h],ecx
  10005C6B: 39 4D 10           cmp         dword ptr [ebp+10h],ecx
  10005C6E: 75 17              jne         10005C87
  10005C70: 80 FB 30           cmp         bl,30h
  10005C73: 75 12              jne         10005C87
  10005C75: 8A 06              mov         al,byte ptr [esi]
  10005C77: 3C 78              cmp         al,78h
  10005C79: 74 04              je          10005C7F
  10005C7B: 3C 58              cmp         al,58h
  10005C7D: 75 08              jne         10005C87
  10005C7F: 8A 5E 01           mov         bl,byte ptr [esi+1]
  10005C82: 46                 inc         esi
  10005C83: 46                 inc         esi
  10005C84: 89 75 FC           mov         dword ptr [ebp-4],esi
  10005C87: 83 C8 FF           or          eax,0FFFFFFFFh
  10005C8A: 33 D2              xor         edx,edx
  10005C8C: F7 75 10           div         eax,dword ptr [ebp+10h]
  10005C8F: BF 03 01 00 00     mov         edi,103h
  10005C94: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  10005C97: 83 3D 64 B7 00 10  cmp         dword ptr ds:[1000B764h],1
            01
  10005C9E: 0F B6 F3           movzx       esi,bl
  10005CA1: 7E 0C              jle         10005CAF
  10005CA3: 6A 04              push        4
  10005CA5: 56                 push        esi
  10005CA6: E8 B7 11 00 00     call        10006E62
  10005CAB: 59                 pop         ecx
  10005CAC: 59                 pop         ecx
  10005CAD: EB 0B              jmp         10005CBA
  10005CAF: A1 58 B5 00 10     mov         eax,dword ptr ds:[1000B558h]
  10005CB4: 8A 04 70           mov         al,byte ptr [eax+esi*2]
  10005CB7: 83 E0 04           and         eax,4
  10005CBA: 85 C0              test        eax,eax
  10005CBC: 74 08              je          10005CC6
  10005CBE: 0F BE CB           movsx       ecx,bl
  10005CC1: 83 E9 30           sub         ecx,30h
  10005CC4: EB 32              jmp         10005CF8
  10005CC6: 83 3D 64 B7 00 10  cmp         dword ptr ds:[1000B764h],1
            01
  10005CCD: 7E 0B              jle         10005CDA
  10005CCF: 57                 push        edi
  10005CD0: 56                 push        esi
  10005CD1: E8 8C 11 00 00     call        10006E62
  10005CD6: 59                 pop         ecx
  10005CD7: 59                 pop         ecx
  10005CD8: EB 0B              jmp         10005CE5
  10005CDA: A1 58 B5 00 10     mov         eax,dword ptr ds:[1000B558h]
  10005CDF: 66 8B 04 70        mov         ax,word ptr [eax+esi*2]
  10005CE3: 23 C7              and         eax,edi
  10005CE5: 85 C0              test        eax,eax
  10005CE7: 74 4A              je          10005D33
  10005CE9: 0F BE C3           movsx       eax,bl
  10005CEC: 50                 push        eax
  10005CED: E8 35 10 00 00     call        10006D27
  10005CF2: 59                 pop         ecx
  10005CF3: 8B C8              mov         ecx,eax
  10005CF5: 83 E9 37           sub         ecx,37h
  10005CF8: 3B 4D 10           cmp         ecx,dword ptr [ebp+10h]
  10005CFB: 73 36              jae         10005D33
  10005CFD: 8B 75 F8           mov         esi,dword ptr [ebp-8]
  10005D00: 83 4D 14 08        or          dword ptr [ebp+14h],8
  10005D04: 3B 75 F4           cmp         esi,dword ptr [ebp-0Ch]
  10005D07: 72 14              jb          10005D1D
  10005D09: 75 0C              jne         10005D17
  10005D0B: 83 C8 FF           or          eax,0FFFFFFFFh
  10005D0E: 33 D2              xor         edx,edx
  10005D10: F7 75 10           div         eax,dword ptr [ebp+10h]
  10005D13: 3B CA              cmp         ecx,edx
  10005D15: 76 06              jbe         10005D1D
  10005D17: 83 4D 14 04        or          dword ptr [ebp+14h],4
  10005D1B: EB 09              jmp         10005D26
  10005D1D: 0F AF 75 10        imul        esi,dword ptr [ebp+10h]
  10005D21: 03 F1              add         esi,ecx
  10005D23: 89 75 F8           mov         dword ptr [ebp-8],esi
  10005D26: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10005D29: FF 45 FC           inc         dword ptr [ebp-4]
  10005D2C: 8A 18              mov         bl,byte ptr [eax]
  10005D2E: E9 64 FF FF FF     jmp         10005C97
  10005D33: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  10005D36: FF 4D FC           dec         dword ptr [ebp-4]
  10005D39: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  10005D3C: A8 08              test        al,8
  10005D3E: 75 10              jne         10005D50
  10005D40: 85 DB              test        ebx,ebx
  10005D42: 74 06              je          10005D4A
  10005D44: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10005D47: 89 45 FC           mov         dword ptr [ebp-4],eax
  10005D4A: 83 65 F8 00        and         dword ptr [ebp-8],0
  10005D4E: EB 4B              jmp         10005D9B
  10005D50: A8 04              test        al,4
  10005D52: BE FF FF FF 7F     mov         esi,7FFFFFFFh
  10005D57: 75 1B              jne         10005D74
  10005D59: A8 01              test        al,1
  10005D5B: 75 3E              jne         10005D9B
  10005D5D: 83 E0 02           and         eax,2
  10005D60: 74 09              je          10005D6B
  10005D62: 81 7D F8 00 00 00  cmp         dword ptr [ebp-8],80000000h
            80
  10005D69: 77 09              ja          10005D74
  10005D6B: 85 C0              test        eax,eax
  10005D6D: 75 2C              jne         10005D9B
  10005D6F: 39 75 F8           cmp         dword ptr [ebp-8],esi
  10005D72: 76 27              jbe         10005D9B
  10005D74: E8 A5 0F 00 00     call        10006D1E
  10005D79: F6 45 14 01        test        byte ptr [ebp+14h],1
  10005D7D: C7 00 22 00 00 00  mov         dword ptr [eax],22h
  10005D83: 74 06              je          10005D8B
  10005D85: 83 4D F8 FF        or          dword ptr [ebp-8],0FFFFFFFFh
  10005D89: EB 10              jmp         10005D9B
  10005D8B: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  10005D8E: 24 02              and         al,2
  10005D90: F6 D8              neg         al
  10005D92: 1B C0              sbb         eax,eax
  10005D94: F7 D8              neg         eax
  10005D96: 03 C6              add         eax,esi
  10005D98: 89 45 F8           mov         dword ptr [ebp-8],eax
  10005D9B: 85 DB              test        ebx,ebx
  10005D9D: 74 05              je          10005DA4
  10005D9F: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10005DA2: 89 03              mov         dword ptr [ebx],eax
  10005DA4: F6 45 14 02        test        byte ptr [ebp+14h],2
  10005DA8: 74 08              je          10005DB2
  10005DAA: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  10005DAD: F7 D8              neg         eax
  10005DAF: 89 45 F8           mov         dword ptr [ebp-8],eax
  10005DB2: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  10005DB5: EB 0B              jmp         10005DC2
  10005DB7: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10005DBA: 85 C0              test        eax,eax
  10005DBC: 74 02              je          10005DC0
  10005DBE: 89 38              mov         dword ptr [eax],edi
  10005DC0: 33 C0              xor         eax,eax
  10005DC2: 5F                 pop         edi
  10005DC3: 5E                 pop         esi
  10005DC4: 5B                 pop         ebx
  10005DC5: C9                 leave
  10005DC6: C3                 ret
  10005DC7: CC                 int         3
  10005DC8: CC                 int         3
  10005DC9: CC                 int         3
  10005DCA: CC                 int         3
  10005DCB: CC                 int         3
  10005DCC: CC                 int         3
  10005DCD: CC                 int         3
  10005DCE: CC                 int         3
  10005DCF: CC                 int         3
  10005DD0: 8D 42 FF           lea         eax,[edx-1]
  10005DD3: 5B                 pop         ebx
  10005DD4: C3                 ret
  10005DD5: 8D A4 24 00 00 00  lea         esp,[esp+00000000h]
            00
  10005DDC: 8D 64 24 00        lea         esp,[esp]
  10005DE0: 33 C0              xor         eax,eax
  10005DE2: 8A 44 24 08        mov         al,byte ptr [esp+8]
  10005DE6: 53                 push        ebx
  10005DE7: 8B D8              mov         ebx,eax
  10005DE9: C1 E0 08           shl         eax,8
  10005DEC: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10005DF0: F7 C2 03 00 00 00  test        edx,3
  10005DF6: 74 13              je          10005E0B
  10005DF8: 8A 0A              mov         cl,byte ptr [edx]
  10005DFA: 42                 inc         edx
  10005DFB: 38 D9              cmp         cl,bl
  10005DFD: 74 D1              je          10005DD0
  10005DFF: 84 C9              test        cl,cl
  10005E01: 74 51              je          10005E54
  10005E03: F7 C2 03 00 00 00  test        edx,3
  10005E09: 75 ED              jne         10005DF8
  10005E0B: 0B D8              or          ebx,eax
  10005E0D: 57                 push        edi
  10005E0E: 8B C3              mov         eax,ebx
  10005E10: C1 E3 10           shl         ebx,10h
  10005E13: 56                 push        esi
  10005E14: 0B D8              or          ebx,eax
  10005E16: 8B 0A              mov         ecx,dword ptr [edx]
  10005E18: BF FF FE FE 7E     mov         edi,7EFEFEFFh
  10005E1D: 8B C1              mov         eax,ecx
  10005E1F: 8B F7              mov         esi,edi
  10005E21: 33 CB              xor         ecx,ebx
  10005E23: 03 F0              add         esi,eax
  10005E25: 03 F9              add         edi,ecx
  10005E27: 83 F1 FF           xor         ecx,0FFFFFFFFh
  10005E2A: 83 F0 FF           xor         eax,0FFFFFFFFh
  10005E2D: 33 CF              xor         ecx,edi
  10005E2F: 33 C6              xor         eax,esi
  10005E31: 83 C2 04           add         edx,4
  10005E34: 81 E1 00 01 01 81  and         ecx,81010100h
  10005E3A: 75 1C              jne         10005E58
  10005E3C: 25 00 01 01 81     and         eax,81010100h
  10005E41: 74 D3              je          10005E16
  10005E43: 25 00 01 01 01     and         eax,1010100h
  10005E48: 75 08              jne         10005E52
  10005E4A: 81 E6 00 00 00 80  and         esi,80000000h
  10005E50: 75 C4              jne         10005E16
  10005E52: 5E                 pop         esi
  10005E53: 5F                 pop         edi
  10005E54: 5B                 pop         ebx
  10005E55: 33 C0              xor         eax,eax
  10005E57: C3                 ret
  10005E58: 8B 42 FC           mov         eax,dword ptr [edx-4]
  10005E5B: 38 D8              cmp         al,bl
  10005E5D: 74 36              je          10005E95
  10005E5F: 84 C0              test        al,al
  10005E61: 74 EF              je          10005E52
  10005E63: 38 DC              cmp         ah,bl
  10005E65: 74 27              je          10005E8E
  10005E67: 84 E4              test        ah,ah
  10005E69: 74 E7              je          10005E52
  10005E6B: C1 E8 10           shr         eax,10h
  10005E6E: 38 D8              cmp         al,bl
  10005E70: 74 15              je          10005E87
  10005E72: 84 C0              test        al,al
  10005E74: 74 DC              je          10005E52
  10005E76: 38 DC              cmp         ah,bl
  10005E78: 74 06              je          10005E80
  10005E7A: 84 E4              test        ah,ah
  10005E7C: 74 D4              je          10005E52
  10005E7E: EB 96              jmp         10005E16
  10005E80: 5E                 pop         esi
  10005E81: 5F                 pop         edi
  10005E82: 8D 42 FF           lea         eax,[edx-1]
  10005E85: 5B                 pop         ebx
  10005E86: C3                 ret
  10005E87: 8D 42 FE           lea         eax,[edx-2]
  10005E8A: 5E                 pop         esi
  10005E8B: 5F                 pop         edi
  10005E8C: 5B                 pop         ebx
  10005E8D: C3                 ret
  10005E8E: 8D 42 FD           lea         eax,[edx-3]
  10005E91: 5E                 pop         esi
  10005E92: 5F                 pop         edi
  10005E93: 5B                 pop         ebx
  10005E94: C3                 ret
  10005E95: 8D 42 FC           lea         eax,[edx-4]
  10005E98: 5E                 pop         esi
  10005E99: 5F                 pop         edi
  10005E9A: 5B                 pop         ebx
  10005E9B: C3                 ret
  10005E9C: CC                 int         3
  10005E9D: CC                 int         3
  10005E9E: CC                 int         3
  10005E9F: CC                 int         3
  10005EA0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10005EA4: 57                 push        edi
  10005EA5: 53                 push        ebx
  10005EA6: 56                 push        esi
  10005EA7: 8A 11              mov         dl,byte ptr [ecx]
  10005EA9: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10005EAD: 84 D2              test        dl,dl
  10005EAF: 74 69              je          10005F1A
  10005EB1: 8A 71 01           mov         dh,byte ptr [ecx+1]
  10005EB4: 84 F6              test        dh,dh
  10005EB6: 74 4F              je          10005F07
  10005EB8: 8B F7              mov         esi,edi
  10005EBA: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10005EBE: 8A 07              mov         al,byte ptr [edi]
  10005EC0: 46                 inc         esi
  10005EC1: 38 D0              cmp         al,dl
  10005EC3: 74 15              je          10005EDA
  10005EC5: 84 C0              test        al,al
  10005EC7: 74 0B              je          10005ED4
  10005EC9: 8A 06              mov         al,byte ptr [esi]
  10005ECB: 46                 inc         esi
  10005ECC: 38 D0              cmp         al,dl
  10005ECE: 74 0A              je          10005EDA
  10005ED0: 84 C0              test        al,al
  10005ED2: 75 F5              jne         10005EC9
  10005ED4: 5E                 pop         esi
  10005ED5: 5B                 pop         ebx
  10005ED6: 5F                 pop         edi
  10005ED7: 33 C0              xor         eax,eax
  10005ED9: C3                 ret
  10005EDA: 8A 06              mov         al,byte ptr [esi]
  10005EDC: 46                 inc         esi
  10005EDD: 38 F0              cmp         al,dh
  10005EDF: 75 EB              jne         10005ECC
  10005EE1: 8D 7E FF           lea         edi,[esi-1]
  10005EE4: 8A 61 02           mov         ah,byte ptr [ecx+2]
  10005EE7: 84 E4              test        ah,ah
  10005EE9: 74 28              je          10005F13
  10005EEB: 8A 06              mov         al,byte ptr [esi]
  10005EED: 83 C6 02           add         esi,2
  10005EF0: 38 E0              cmp         al,ah
  10005EF2: 75 C4              jne         10005EB8
  10005EF4: 8A 41 03           mov         al,byte ptr [ecx+3]
  10005EF7: 84 C0              test        al,al
  10005EF9: 74 18              je          10005F13
  10005EFB: 8A 66 FF           mov         ah,byte ptr [esi-1]
  10005EFE: 83 C1 02           add         ecx,2
  10005F01: 38 E0              cmp         al,ah
  10005F03: 74 DF              je          10005EE4
  10005F05: EB B1              jmp         10005EB8
  10005F07: 33 C0              xor         eax,eax
  10005F09: 5E                 pop         esi
  10005F0A: 5B                 pop         ebx
  10005F0B: 5F                 pop         edi
  10005F0C: 8A C2              mov         al,dl
  10005F0E: E9 D3 FE FF FF     jmp         10005DE6
  10005F13: 8D 47 FF           lea         eax,[edi-1]
  10005F16: 5E                 pop         esi
  10005F17: 5B                 pop         ebx
  10005F18: 5F                 pop         edi
  10005F19: C3                 ret
  10005F1A: 8B C7              mov         eax,edi
  10005F1C: 5E                 pop         esi
  10005F1D: 5B                 pop         ebx
  10005F1E: 5F                 pop         edi
  10005F1F: C3                 ret
  10005F20: 55                 push        ebp
  10005F21: 8B EC              mov         ebp,esp
  10005F23: 57                 push        edi
  10005F24: 56                 push        esi
  10005F25: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10005F28: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10005F2B: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10005F2E: 8B C1              mov         eax,ecx
  10005F30: 8B D1              mov         edx,ecx
  10005F32: 03 C6              add         eax,esi
  10005F34: 3B FE              cmp         edi,esi
  10005F36: 76 08              jbe         10005F40
  10005F38: 3B F8              cmp         edi,eax
  10005F3A: 0F 82 78 01 00 00  jb          100060B8
  10005F40: F7 C7 03 00 00 00  test        edi,3
  10005F46: 75 14              jne         10005F5C
  10005F48: C1 E9 02           shr         ecx,2
  10005F4B: 83 E2 03           and         edx,3
  10005F4E: 83 F9 08           cmp         ecx,8
  10005F51: 72 29              jb          10005F7C
  10005F53: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005F55: FF 24 95 68 60 00  jmp         dword ptr [edx*4+10006068h]    ; "x`"
            10
  10005F5C: 8B C7              mov         eax,edi
  10005F5E: BA 03 00 00 00     mov         edx,3
  10005F63: 83 E9 04           sub         ecx,4
  10005F66: 72 0C              jb          10005F74
  10005F68: 83 E0 03           and         eax,3
  10005F6B: 03 C8              add         ecx,eax
  10005F6D: FF 24 85 80 5F 00  jmp         dword ptr [eax*4+10005F80h]
            10
  10005F74: FF 24 8D 78 60 00  jmp         dword ptr [ecx*4+10006078h]
            10
  10005F7B: 90                 nop
  10005F7C: FF 24 8D FC 5F 00  jmp         dword ptr [ecx*4+10005FFCh]    ; "_`"
            10
  10005F83: 90                 nop
  10005F84: 90                 nop
  10005F85: 5F                 pop         edi
  10005F86: 00 10              add         byte ptr [eax],dl
  10005F88: BC 5F 00 10 E0     mov         esp,0E010005Fh
  10005F8D: 5F                 pop         edi
  10005F8E: 00 10              add         byte ptr [eax],dl
  10005F90: 23 D1              and         edx,ecx
  10005F92: 8A 06              mov         al,byte ptr [esi]
  10005F94: 88 07              mov         byte ptr [edi],al
  10005F96: 8A 46 01           mov         al,byte ptr [esi+1]
  10005F99: 88 47 01           mov         byte ptr [edi+1],al
  10005F9C: 8A 46 02           mov         al,byte ptr [esi+2]
  10005F9F: C1 E9 02           shr         ecx,2
  10005FA2: 88 47 02           mov         byte ptr [edi+2],al
  10005FA5: 83 C6 03           add         esi,3
  10005FA8: 83 C7 03           add         edi,3
  10005FAB: 83 F9 08           cmp         ecx,8
  10005FAE: 72 CC              jb          10005F7C
  10005FB0: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005FB2: FF 24 95 68 60 00  jmp         dword ptr [edx*4+10006068h]    ; "x`"
            10
  10005FB9: 8D 49 00           lea         ecx,[ecx]
  10005FBC: 23 D1              and         edx,ecx
  10005FBE: 8A 06              mov         al,byte ptr [esi]
  10005FC0: 88 07              mov         byte ptr [edi],al
  10005FC2: 8A 46 01           mov         al,byte ptr [esi+1]
  10005FC5: C1 E9 02           shr         ecx,2
  10005FC8: 88 47 01           mov         byte ptr [edi+1],al
  10005FCB: 83 C6 02           add         esi,2
  10005FCE: 83 C7 02           add         edi,2
  10005FD1: 83 F9 08           cmp         ecx,8
  10005FD4: 72 A6              jb          10005F7C
  10005FD6: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005FD8: FF 24 95 68 60 00  jmp         dword ptr [edx*4+10006068h]    ; "x`"
            10
  10005FDF: 90                 nop
  10005FE0: 23 D1              and         edx,ecx
  10005FE2: 8A 06              mov         al,byte ptr [esi]
  10005FE4: 88 07              mov         byte ptr [edi],al
  10005FE6: 46                 inc         esi
  10005FE7: C1 E9 02           shr         ecx,2
  10005FEA: 47                 inc         edi
  10005FEB: 83 F9 08           cmp         ecx,8
  10005FEE: 72 8C              jb          10005F7C
  10005FF0: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005FF2: FF 24 95 68 60 00  jmp         dword ptr [edx*4+10006068h]    ; "x`"
            10
  10005FF9: 8D 49 00           lea         ecx,[ecx]
  10005FFC: 5F                 pop         edi
  10005FFD: 60                 pushad
  10005FFE: 00 10              add         byte ptr [eax],dl
  10006000: 4C                 dec         esp
  10006001: 60                 pushad
  10006002: 00 10              add         byte ptr [eax],dl
  10006004: 44                 inc         esp
  10006005: 60                 pushad
  10006006: 00 10              add         byte ptr [eax],dl
  10006008: 3C 60              cmp         al,60h
  1000600A: 00 10              add         byte ptr [eax],dl
  1000600C: 34 60              xor         al,60h
  1000600E: 00 10              add         byte ptr [eax],dl
  10006010: 2C 60              sub         al,60h
  10006012: 00 10              add         byte ptr [eax],dl
  10006014: 24 60              and         al,60h
  10006016: 00 10              add         byte ptr [eax],dl
  10006018: 1C 60              sbb         al,60h
  1000601A: 00 10              add         byte ptr [eax],dl
  1000601C: 8B 44 8E E4        mov         eax,dword ptr [esi+ecx*4-1Ch]
  10006020: 89 44 8F E4        mov         dword ptr [edi+ecx*4-1Ch],eax
  10006024: 8B 44 8E E8        mov         eax,dword ptr [esi+ecx*4-18h]
  10006028: 89 44 8F E8        mov         dword ptr [edi+ecx*4-18h],eax
  1000602C: 8B 44 8E EC        mov         eax,dword ptr [esi+ecx*4-14h]
  10006030: 89 44 8F EC        mov         dword ptr [edi+ecx*4-14h],eax
  10006034: 8B 44 8E F0        mov         eax,dword ptr [esi+ecx*4-10h]
  10006038: 89 44 8F F0        mov         dword ptr [edi+ecx*4-10h],eax
  1000603C: 8B 44 8E F4        mov         eax,dword ptr [esi+ecx*4-0Ch]
  10006040: 89 44 8F F4        mov         dword ptr [edi+ecx*4-0Ch],eax
  10006044: 8B 44 8E F8        mov         eax,dword ptr [esi+ecx*4-8]
  10006048: 89 44 8F F8        mov         dword ptr [edi+ecx*4-8],eax
  1000604C: 8B 44 8E FC        mov         eax,dword ptr [esi+ecx*4-4]
  10006050: 89 44 8F FC        mov         dword ptr [edi+ecx*4-4],eax
  10006054: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  1000605B: 03 F0              add         esi,eax
  1000605D: 03 F8              add         edi,eax
  1000605F: FF 24 95 68 60 00  jmp         dword ptr [edx*4+10006068h]    ; "x`"
            10
  10006066: 8B FF              mov         edi,edi
  10006068: 78 60              js          100060CA
  1000606A: 00 10              add         byte ptr [eax],dl
  1000606C: 80 60 00 10        and         byte ptr [eax],10h
  10006070: 8C 60 00           mov         word ptr [eax],fs
  10006073: 10 A0 60 00 10 8B  adc         byte ptr [eax+8B100060h],ah
  10006079: 45                 inc         ebp
  1000607A: 08 5E 5F           or          byte ptr [esi+5Fh],bl
  1000607D: C9                 leave
  1000607E: C3                 ret
  1000607F: 90                 nop
  10006080: 8A 06              mov         al,byte ptr [esi]
  10006082: 88 07              mov         byte ptr [edi],al
  10006084: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006087: 5E                 pop         esi
  10006088: 5F                 pop         edi
  10006089: C9                 leave
  1000608A: C3                 ret
  1000608B: 90                 nop
  1000608C: 8A 06              mov         al,byte ptr [esi]
  1000608E: 88 07              mov         byte ptr [edi],al
  10006090: 8A 46 01           mov         al,byte ptr [esi+1]
  10006093: 88 47 01           mov         byte ptr [edi+1],al
  10006096: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006099: 5E                 pop         esi
  1000609A: 5F                 pop         edi
  1000609B: C9                 leave
  1000609C: C3                 ret
  1000609D: 8D 49 00           lea         ecx,[ecx]
  100060A0: 8A 06              mov         al,byte ptr [esi]
  100060A2: 88 07              mov         byte ptr [edi],al
  100060A4: 8A 46 01           mov         al,byte ptr [esi+1]
  100060A7: 88 47 01           mov         byte ptr [edi+1],al
  100060AA: 8A 46 02           mov         al,byte ptr [esi+2]
  100060AD: 88 47 02           mov         byte ptr [edi+2],al
  100060B0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100060B3: 5E                 pop         esi
  100060B4: 5F                 pop         edi
  100060B5: C9                 leave
  100060B6: C3                 ret
  100060B7: 90                 nop
  100060B8: 8D 74 31 FC        lea         esi,[ecx+esi-4]
  100060BC: 8D 7C 39 FC        lea         edi,[ecx+edi-4]
  100060C0: F7 C7 03 00 00 00  test        edi,3
  100060C6: 75 24              jne         100060EC
  100060C8: C1 E9 02           shr         ecx,2
  100060CB: 83 E2 03           and         edx,3
  100060CE: 83 F9 08           cmp         ecx,8
  100060D1: 72 0D              jb          100060E0
  100060D3: FD                 std
  100060D4: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100060D6: FC                 cld
  100060D7: FF 24 95 00 62 00  jmp         dword ptr [edx*4+10006200h]
            10
  100060DE: 8B FF              mov         edi,edi
  100060E0: F7 D9              neg         ecx
  100060E2: FF 24 8D B0 61 00  jmp         dword ptr [ecx*4+100061B0h]
            10
  100060E9: 8D 49 00           lea         ecx,[ecx]
  100060EC: 8B C7              mov         eax,edi
  100060EE: BA 03 00 00 00     mov         edx,3
  100060F3: 83 F9 04           cmp         ecx,4
  100060F6: 72 0C              jb          10006104
  100060F8: 83 E0 03           and         eax,3
  100060FB: 2B C8              sub         ecx,eax
  100060FD: FF 24 85 08 61 00  jmp         dword ptr [eax*4+10006108h]
            10
  10006104: FF 24 8D 00 62 00  jmp         dword ptr [ecx*4+10006200h]
            10
  1000610B: 90                 nop
  1000610C: 18 61 00           sbb         byte ptr [ecx],ah
  1000610F: 10 38              adc         byte ptr [eax],bh
  10006111: 61                 popad
  10006112: 00 10              add         byte ptr [eax],dl
  10006114: 60                 pushad
  10006115: 61                 popad
  10006116: 00 10              add         byte ptr [eax],dl
  10006118: 8A 46 03           mov         al,byte ptr [esi+3]
  1000611B: 23 D1              and         edx,ecx
  1000611D: 88 47 03           mov         byte ptr [edi+3],al
  10006120: 4E                 dec         esi
  10006121: C1 E9 02           shr         ecx,2
  10006124: 4F                 dec         edi
  10006125: 83 F9 08           cmp         ecx,8
  10006128: 72 B6              jb          100060E0
  1000612A: FD                 std
  1000612B: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000612D: FC                 cld
  1000612E: FF 24 95 00 62 00  jmp         dword ptr [edx*4+10006200h]
            10
  10006135: 8D 49 00           lea         ecx,[ecx]
  10006138: 8A 46 03           mov         al,byte ptr [esi+3]
  1000613B: 23 D1              and         edx,ecx
  1000613D: 88 47 03           mov         byte ptr [edi+3],al
  10006140: 8A 46 02           mov         al,byte ptr [esi+2]
  10006143: C1 E9 02           shr         ecx,2
  10006146: 88 47 02           mov         byte ptr [edi+2],al
  10006149: 83 EE 02           sub         esi,2
  1000614C: 83 EF 02           sub         edi,2
  1000614F: 83 F9 08           cmp         ecx,8
  10006152: 72 8C              jb          100060E0
  10006154: FD                 std
  10006155: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006157: FC                 cld
  10006158: FF 24 95 00 62 00  jmp         dword ptr [edx*4+10006200h]
            10
  1000615F: 90                 nop
  10006160: 8A 46 03           mov         al,byte ptr [esi+3]
  10006163: 23 D1              and         edx,ecx
  10006165: 88 47 03           mov         byte ptr [edi+3],al
  10006168: 8A 46 02           mov         al,byte ptr [esi+2]
  1000616B: 88 47 02           mov         byte ptr [edi+2],al
  1000616E: 8A 46 01           mov         al,byte ptr [esi+1]
  10006171: C1 E9 02           shr         ecx,2
  10006174: 88 47 01           mov         byte ptr [edi+1],al
  10006177: 83 EE 03           sub         esi,3
  1000617A: 83 EF 03           sub         edi,3
  1000617D: 83 F9 08           cmp         ecx,8
  10006180: 0F 82 5A FF FF FF  jb          100060E0
  10006186: FD                 std
  10006187: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006189: FC                 cld
  1000618A: FF 24 95 00 62 00  jmp         dword ptr [edx*4+10006200h]
            10
  10006191: 8D 49 00           lea         ecx,[ecx]
  10006194: B4 61              mov         ah,61h
  10006196: 00 10              add         byte ptr [eax],dl
  10006198: BC 61 00 10 C4     mov         esp,0C4100061h
  1000619D: 61                 popad
  1000619E: 00 10              add         byte ptr [eax],dl
  100061A0: CC                 int         3
  100061A1: 61                 popad
  100061A2: 00 10              add         byte ptr [eax],dl
  100061A4: D4 61              aamb        61h
  100061A6: 00 10              add         byte ptr [eax],dl
  100061A8: DC 61 00           fsub        qword ptr [ecx]
  100061AB: 10 E4              adc         ah,ah
  100061AD: 61                 popad
  100061AE: 00 10              add         byte ptr [eax],dl
  100061B0: F7 61 00           mul         eax,dword ptr [ecx]
  100061B3: 10 8B 44 8E 1C 89  adc         byte ptr [ebx+891C8E44h],cl
  100061B9: 44                 inc         esp
  100061BA: 8F
  100061BB: 1C 8B              sbb         al,8Bh
  100061BD: 44                 inc         esp
  100061BE: 8E 18              mov         ds,word ptr [eax]
  100061C0: 89 44 8F 18        mov         dword ptr [edi+ecx*4+18h],eax
  100061C4: 8B 44 8E 14        mov         eax,dword ptr [esi+ecx*4+14h]
  100061C8: 89 44 8F 14        mov         dword ptr [edi+ecx*4+14h],eax
  100061CC: 8B 44 8E 10        mov         eax,dword ptr [esi+ecx*4+10h]
  100061D0: 89 44 8F 10        mov         dword ptr [edi+ecx*4+10h],eax
  100061D4: 8B 44 8E 0C        mov         eax,dword ptr [esi+ecx*4+0Ch]
  100061D8: 89 44 8F 0C        mov         dword ptr [edi+ecx*4+0Ch],eax
  100061DC: 8B 44 8E 08        mov         eax,dword ptr [esi+ecx*4+8]
  100061E0: 89 44 8F 08        mov         dword ptr [edi+ecx*4+8],eax
  100061E4: 8B 44 8E 04        mov         eax,dword ptr [esi+ecx*4+4]
  100061E8: 89 44 8F 04        mov         dword ptr [edi+ecx*4+4],eax
  100061EC: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  100061F3: 03 F0              add         esi,eax
  100061F5: 03 F8              add         edi,eax
  100061F7: FF 24 95 00 62 00  jmp         dword ptr [edx*4+10006200h]
            10
  100061FE: 8B FF              mov         edi,edi
  10006200: 10 62 00           adc         byte ptr [edx],ah
  10006203: 10 18              adc         byte ptr [eax],bl
  10006205: 62 00              bound       eax,qword ptr [eax]
  10006207: 10 28              adc         byte ptr [eax],ch
  10006209: 62 00              bound       eax,qword ptr [eax]
  1000620B: 10 3C 62           adc         byte ptr [edx],bh
  1000620E: 00 10              add         byte ptr [eax],dl
  10006210: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006213: 5E                 pop         esi
  10006214: 5F                 pop         edi
  10006215: C9                 leave
  10006216: C3                 ret
  10006217: 90                 nop
  10006218: 8A 46 03           mov         al,byte ptr [esi+3]
  1000621B: 88 47 03           mov         byte ptr [edi+3],al
  1000621E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006221: 5E                 pop         esi
  10006222: 5F                 pop         edi
  10006223: C9                 leave
  10006224: C3                 ret
  10006225: 8D 49 00           lea         ecx,[ecx]
  10006228: 8A 46 03           mov         al,byte ptr [esi+3]
  1000622B: 88 47 03           mov         byte ptr [edi+3],al
  1000622E: 8A 46 02           mov         al,byte ptr [esi+2]
  10006231: 88 47 02           mov         byte ptr [edi+2],al
  10006234: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006237: 5E                 pop         esi
  10006238: 5F                 pop         edi
  10006239: C9                 leave
  1000623A: C3                 ret
  1000623B: 90                 nop
  1000623C: 8A 46 03           mov         al,byte ptr [esi+3]
  1000623F: 88 47 03           mov         byte ptr [edi+3],al
  10006242: 8A 46 02           mov         al,byte ptr [esi+2]
  10006245: 88 47 02           mov         byte ptr [edi+2],al
  10006248: 8A 46 01           mov         al,byte ptr [esi+1]
  1000624B: 88 47 01           mov         byte ptr [edi+1],al
  1000624E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006251: 5E                 pop         esi
  10006252: 5F                 pop         edi
  10006253: C9                 leave
  10006254: C3                 ret
  10006255: CC                 int         3
  10006256: CC                 int         3
  10006257: CC                 int         3
  10006258: CC                 int         3
  10006259: CC                 int         3
  1000625A: CC                 int         3
  1000625B: CC                 int         3
  1000625C: CC                 int         3
  1000625D: CC                 int         3
  1000625E: CC                 int         3
  1000625F: CC                 int         3
  10006260: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10006264: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006268: 85 D2              test        edx,edx
  1000626A: 74 47              je          100062B3
  1000626C: 33 C0              xor         eax,eax
  1000626E: 8A 44 24 08        mov         al,byte ptr [esp+8]
  10006272: 57                 push        edi
  10006273: 8B F9              mov         edi,ecx
  10006275: 83 FA 04           cmp         edx,4
  10006278: 72 2D              jb          100062A7
  1000627A: F7 D9              neg         ecx
  1000627C: 83 E1 03           and         ecx,3
  1000627F: 74 08              je          10006289
  10006281: 2B D1              sub         edx,ecx
  10006283: 88 07              mov         byte ptr [edi],al
  10006285: 47                 inc         edi
  10006286: 49                 dec         ecx
  10006287: 75 FA              jne         10006283
  10006289: 8B C8              mov         ecx,eax
  1000628B: C1 E0 08           shl         eax,8
  1000628E: 03 C1              add         eax,ecx
  10006290: 8B C8              mov         ecx,eax
  10006292: C1 E0 10           shl         eax,10h
  10006295: 03 C1              add         eax,ecx
  10006297: 8B CA              mov         ecx,edx
  10006299: 83 E2 03           and         edx,3
  1000629C: C1 E9 02           shr         ecx,2
  1000629F: 74 06              je          100062A7
  100062A1: F3 AB              rep stos    dword ptr es:[edi]
  100062A3: 85 D2              test        edx,edx
  100062A5: 74 06              je          100062AD
  100062A7: 88 07              mov         byte ptr [edi],al
  100062A9: 47                 inc         edi
  100062AA: 4A                 dec         edx
  100062AB: 75 FA              jne         100062A7
  100062AD: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100062B1: 5F                 pop         edi
  100062B2: C3                 ret
  100062B3: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100062B7: C3                 ret
  100062B8: 55                 push        ebp
  100062B9: 8B EC              mov         ebp,esp
  100062BB: 6A FF              push        0FFFFFFFFh
  100062BD: 68 38 84 00 10     push        10008438h
  100062C2: 68 34 50 00 10     push        10005034h
  100062C7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100062CD: 50                 push        eax
  100062CE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100062D5: 83 EC 18           sub         esp,18h
  100062D8: 53                 push        ebx
  100062D9: 56                 push        esi
  100062DA: 57                 push        edi
  100062DB: 8B 75 08           mov         esi,dword ptr [ebp+8]
  100062DE: 0F AF 75 0C        imul        esi,dword ptr [ebp+0Ch]
  100062E2: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  100062E5: 89 75 E4           mov         dword ptr [ebp-1Ch],esi
  100062E8: 83 FE E0           cmp         esi,0FFFFFFE0h
  100062EB: 77 14              ja          10006301
  100062ED: 33 DB              xor         ebx,ebx
  100062EF: 3B F3              cmp         esi,ebx
  100062F1: 75 03              jne         100062F6
  100062F3: 6A 01              push        1
  100062F5: 5E                 pop         esi
  100062F6: 83 C6 0F           add         esi,0Fh
  100062F9: 83 E6 F0           and         esi,0FFFFFFF0h
  100062FC: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  100062FF: EB 02              jmp         10006303
  10006301: 33 DB              xor         ebx,ebx
  10006303: 89 5D E0           mov         dword ptr [ebp-20h],ebx
  10006306: 83 FE E0           cmp         esi,0FFFFFFE0h
  10006309: 0F 87 A8 00 00 00  ja          100063B7
  1000630F: A1 38 CB 00 10     mov         eax,dword ptr ds:[1000CB38h]
  10006314: 83 F8 03           cmp         eax,3
  10006317: 75 41              jne         1000635A
  10006319: 8B 7D E4           mov         edi,dword ptr [ebp-1Ch]
  1000631C: 3B 3D 30 CB 00 10  cmp         edi,dword ptr ds:[1000CB30h]
  10006322: 77 7C              ja          100063A0
  10006324: 6A 09              push        9
  10006326: E8 9A EB FF FF     call        10004EC5
  1000632B: 59                 pop         ecx
  1000632C: 89 5D FC           mov         dword ptr [ebp-4],ebx
  1000632F: 57                 push        edi
  10006330: E8 22 E0 FF FF     call        10004357
  10006335: 59                 pop         ecx
  10006336: 89 45 E0           mov         dword ptr [ebp-20h],eax
  10006339: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000633D: E8 0F 00 00 00     call        10006351
  10006342: 39 5D E0           cmp         dword ptr [ebp-20h],ebx
  10006345: 74 5E              je          100063A5
  10006347: FF 75 E4           push        dword ptr [ebp-1Ch]
  1000634A: EB 48              jmp         10006394
  1000634C: 33 DB              xor         ebx,ebx
  1000634E: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10006351: 6A 09              push        9
  10006353: E8 CE EB FF FF     call        10004F26
  10006358: 59                 pop         ecx
  10006359: C3                 ret
  1000635A: 83 F8 02           cmp         eax,2
  1000635D: 75 41              jne         100063A0
  1000635F: 3B 35 CC B0 00 10  cmp         esi,dword ptr ds:[1000B0CCh]
  10006365: 77 39              ja          100063A0
  10006367: 6A 09              push        9
  10006369: E8 57 EB FF FF     call        10004EC5
  1000636E: 59                 pop         ecx
  1000636F: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  10006376: 8B C6              mov         eax,esi
  10006378: C1 E8 04           shr         eax,4
  1000637B: 50                 push        eax
  1000637C: E8 83 E7 FF FF     call        10004B04
  10006381: 59                 pop         ecx
  10006382: 89 45 E0           mov         dword ptr [ebp-20h],eax
  10006385: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10006389: E8 4C 00 00 00     call        100063DA
  1000638E: 39 5D E0           cmp         dword ptr [ebp-20h],ebx
  10006391: 74 12              je          100063A5
  10006393: 56                 push        esi
  10006394: 53                 push        ebx
  10006395: FF 75 E0           push        dword ptr [ebp-20h]
  10006398: E8 C3 FE FF FF     call        10006260
  1000639D: 83 C4 0C           add         esp,0Ch
  100063A0: 39 5D E0           cmp         dword ptr [ebp-20h],ebx
  100063A3: 75 3E              jne         100063E3
  100063A5: 56                 push        esi
  100063A6: 6A 08              push        8
  100063A8: FF 35 34 CB 00 10  push        dword ptr ds:[1000CB34h]
  100063AE: FF 15 2C 80 00 10  call        dword ptr ds:[1000802Ch]    ; KERNEL32.dll!HeapAlloc
  100063B4: 89 45 E0           mov         dword ptr [ebp-20h],eax
  100063B7: 39 5D E0           cmp         dword ptr [ebp-20h],ebx
  100063BA: 75 27              jne         100063E3
  100063BC: 39 1D E0 C4 00 10  cmp         dword ptr ds:[1000C4E0h],ebx
  100063C2: 74 1F              je          100063E3
  100063C4: 56                 push        esi
  100063C5: E8 42 ED FF FF     call        1000510C
  100063CA: 59                 pop         ecx
  100063CB: 85 C0              test        eax,eax
  100063CD: 0F 85 30 FF FF FF  jne         10006303
  100063D3: EB 11              jmp         100063E6
  100063D5: 33 DB              xor         ebx,ebx
  100063D7: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  100063DA: 6A 09              push        9
  100063DC: E8 45 EB FF FF     call        10004F26
  100063E1: 59                 pop         ecx
  100063E2: C3                 ret
  100063E3: 8B 45 E0           mov         eax,dword ptr [ebp-20h]
  100063E6: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  100063E9: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100063F0: 5F                 pop         edi
  100063F1: 5E                 pop         esi
  100063F2: 5B                 pop         ebx
  100063F3: C9                 leave
  100063F4: C3                 ret
  100063F5: CC                 int         3
  100063F6: CC                 int         3
  100063F7: CC                 int         3
  100063F8: CC                 int         3
  100063F9: CC                 int         3
  100063FA: CC                 int         3
  100063FB: CC                 int         3
  100063FC: CC                 int         3
  100063FD: CC                 int         3
  100063FE: CC                 int         3
  100063FF: CC                 int         3
  10006400: 57                 push        edi
  10006401: 8B 7C 24 08        mov         edi,dword ptr [esp+8]
  10006405: EB 6A              jmp         10006471
  10006407: 8D A4 24 00 00 00  lea         esp,[esp+00000000h]
            00
  1000640E: 8B FF              mov         edi,edi
  10006410: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006414: 57                 push        edi
  10006415: F7 C1 03 00 00 00  test        ecx,3
  1000641B: 74 0F              je          1000642C
  1000641D: 8A 01              mov         al,byte ptr [ecx]
  1000641F: 41                 inc         ecx
  10006420: 84 C0              test        al,al
  10006422: 74 3B              je          1000645F
  10006424: F7 C1 03 00 00 00  test        ecx,3
  1000642A: 75 F1              jne         1000641D
  1000642C: 8B 01              mov         eax,dword ptr [ecx]
  1000642E: BA FF FE FE 7E     mov         edx,7EFEFEFFh
  10006433: 03 D0              add         edx,eax
  10006435: 83 F0 FF           xor         eax,0FFFFFFFFh
  10006438: 33 C2              xor         eax,edx
  1000643A: 83 C1 04           add         ecx,4
  1000643D: A9 00 01 01 81     test        eax,81010100h
  10006442: 74 E8              je          1000642C
  10006444: 8B 41 FC           mov         eax,dword ptr [ecx-4]
  10006447: 84 C0              test        al,al
  10006449: 74 23              je          1000646E
  1000644B: 84 E4              test        ah,ah
  1000644D: 74 1A              je          10006469
  1000644F: A9 00 00 FF 00     test        eax,0FF0000h
  10006454: 74 0E              je          10006464
  10006456: A9 00 00 00 FF     test        eax,0FF000000h
  1000645B: 74 02              je          1000645F
  1000645D: EB CD              jmp         1000642C
  1000645F: 8D 79 FF           lea         edi,[ecx-1]
  10006462: EB 0D              jmp         10006471
  10006464: 8D 79 FE           lea         edi,[ecx-2]
  10006467: EB 08              jmp         10006471
  10006469: 8D 79 FD           lea         edi,[ecx-3]
  1000646C: EB 03              jmp         10006471
  1000646E: 8D 79 FC           lea         edi,[ecx-4]
  10006471: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006475: F7 C1 03 00 00 00  test        ecx,3
  1000647B: 74 19              je          10006496
  1000647D: 8A 11              mov         dl,byte ptr [ecx]
  1000647F: 41                 inc         ecx
  10006480: 84 D2              test        dl,dl
  10006482: 74 64              je          100064E8
  10006484: 88 17              mov         byte ptr [edi],dl
  10006486: 47                 inc         edi
  10006487: F7 C1 03 00 00 00  test        ecx,3
  1000648D: 75 EE              jne         1000647D
  1000648F: EB 05              jmp         10006496
  10006491: 89 17              mov         dword ptr [edi],edx
  10006493: 83 C7 04           add         edi,4
  10006496: BA FF FE FE 7E     mov         edx,7EFEFEFFh
  1000649B: 8B 01              mov         eax,dword ptr [ecx]
  1000649D: 03 D0              add         edx,eax
  1000649F: 83 F0 FF           xor         eax,0FFFFFFFFh
  100064A2: 33 C2              xor         eax,edx
  100064A4: 8B 11              mov         edx,dword ptr [ecx]
  100064A6: 83 C1 04           add         ecx,4
  100064A9: A9 00 01 01 81     test        eax,81010100h
  100064AE: 74 E1              je          10006491
  100064B0: 84 D2              test        dl,dl
  100064B2: 74 34              je          100064E8
  100064B4: 84 F6              test        dh,dh
  100064B6: 74 27              je          100064DF
  100064B8: F7 C2 00 00 FF 00  test        edx,0FF0000h
  100064BE: 74 12              je          100064D2
  100064C0: F7 C2 00 00 00 FF  test        edx,0FF000000h
  100064C6: 74 02              je          100064CA
  100064C8: EB C7              jmp         10006491
  100064CA: 89 17              mov         dword ptr [edi],edx
  100064CC: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100064D0: 5F                 pop         edi
  100064D1: C3                 ret
  100064D2: 66 89 17           mov         word ptr [edi],dx
  100064D5: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100064D9: C6 47 02 00        mov         byte ptr [edi+2],0
  100064DD: 5F                 pop         edi
  100064DE: C3                 ret
  100064DF: 66 89 17           mov         word ptr [edi],dx
  100064E2: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100064E6: 5F                 pop         edi
  100064E7: C3                 ret
  100064E8: 88 17              mov         byte ptr [edi],dl
  100064EA: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100064EE: 5F                 pop         edi
  100064EF: C3                 ret
  100064F0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100064F4: F7 C1 03 00 00 00  test        ecx,3
  100064FA: 74 14              je          10006510
  100064FC: 8A 01              mov         al,byte ptr [ecx]
  100064FE: 41                 inc         ecx
  100064FF: 84 C0              test        al,al
  10006501: 74 40              je          10006543
  10006503: F7 C1 03 00 00 00  test        ecx,3
  10006509: 75 F1              jne         100064FC
  1000650B: 05 00 00 00 00     add         eax,0
  10006510: 8B 01              mov         eax,dword ptr [ecx]
  10006512: BA FF FE FE 7E     mov         edx,7EFEFEFFh
  10006517: 03 D0              add         edx,eax
  10006519: 83 F0 FF           xor         eax,0FFFFFFFFh
  1000651C: 33 C2              xor         eax,edx
  1000651E: 83 C1 04           add         ecx,4
  10006521: A9 00 01 01 81     test        eax,81010100h
  10006526: 74 E8              je          10006510
  10006528: 8B 41 FC           mov         eax,dword ptr [ecx-4]
  1000652B: 84 C0              test        al,al
  1000652D: 74 32              je          10006561
  1000652F: 84 E4              test        ah,ah
  10006531: 74 24              je          10006557
  10006533: A9 00 00 FF 00     test        eax,0FF0000h
  10006538: 74 13              je          1000654D
  1000653A: A9 00 00 00 FF     test        eax,0FF000000h
  1000653F: 74 02              je          10006543
  10006541: EB CD              jmp         10006510
  10006543: 8D 41 FF           lea         eax,[ecx-1]
  10006546: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000654A: 2B C1              sub         eax,ecx
  1000654C: C3                 ret
  1000654D: 8D 41 FE           lea         eax,[ecx-2]
  10006550: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006554: 2B C1              sub         eax,ecx
  10006556: C3                 ret
  10006557: 8D 41 FD           lea         eax,[ecx-3]
  1000655A: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000655E: 2B C1              sub         eax,ecx
  10006560: C3                 ret
  10006561: 8D 41 FC           lea         eax,[ecx-4]
  10006564: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006568: 2B C1              sub         eax,ecx
  1000656A: C3                 ret
  1000656B: 55                 push        ebp
  1000656C: 8B EC              mov         ebp,esp
  1000656E: 83 EC 18           sub         esp,18h
  10006571: 53                 push        ebx
  10006572: 56                 push        esi
  10006573: 57                 push        edi
  10006574: 6A 19              push        19h
  10006576: E8 4A E9 FF FF     call        10004EC5
  1000657B: FF 75 08           push        dword ptr [ebp+8]
  1000657E: E8 95 01 00 00     call        10006718
  10006583: 8B D8              mov         ebx,eax
  10006585: 59                 pop         ecx
  10006586: 3B 1D C0 C7 00 10  cmp         ebx,dword ptr ds:[1000C7C0h]
  1000658C: 59                 pop         ecx
  1000658D: 89 5D 08           mov         dword ptr [ebp+8],ebx
  10006590: 75 07              jne         10006599
  10006592: 33 F6              xor         esi,esi
  10006594: E9 70 01 00 00     jmp         10006709
  10006599: 85 DB              test        ebx,ebx
  1000659B: 0F 84 56 01 00 00  je          100066F7
  100065A1: 33 D2              xor         edx,edx
  100065A3: B8 F8 B2 00 10     mov         eax,1000B2F8h
  100065A8: 39 18              cmp         dword ptr [eax],ebx
  100065AA: 74 74              je          10006620
  100065AC: 83 C0 30           add         eax,30h
  100065AF: 42                 inc         edx
  100065B0: 3D E8 B3 00 10     cmp         eax,1000B3E8h
  100065B5: 7C F1              jl          100065A8
  100065B7: 8D 45 E8           lea         eax,[ebp-18h]
  100065BA: 50                 push        eax
  100065BB: 53                 push        ebx
  100065BC: FF 15 B4 80 00 10  call        dword ptr ds:[100080B4h]    ; KERNEL32.dll!GetCPInfo
  100065C2: 6A 01              push        1
  100065C4: 5E                 pop         esi
  100065C5: 3B C6              cmp         eax,esi
  100065C7: 0F 85 21 01 00 00  jne         100066EE
  100065CD: 6A 40              push        40h
  100065CF: 83 25 E4 C9 00 10  and         dword ptr ds:[1000C9E4h],0
            00
  100065D6: 59                 pop         ecx
  100065D7: 33 C0              xor         eax,eax
  100065D9: BF E0 C8 00 10     mov         edi,1000C8E0h
  100065DE: 39 75 E8           cmp         dword ptr [ebp-18h],esi
  100065E1: F3 AB              rep stos    dword ptr es:[edi]
  100065E3: AA                 stos        byte ptr es:[edi]
  100065E4: 89 1D C0 C7 00 10  mov         dword ptr ds:[1000C7C0h],ebx
  100065EA: 0F 86 EB 00 00 00  jbe         100066DB
  100065F0: 80 7D EE 00        cmp         byte ptr [ebp-12h],0
  100065F4: 0F 84 BC 00 00 00  je          100066B6
  100065FA: 8D 4D EF           lea         ecx,[ebp-11h]
  100065FD: 8A 11              mov         dl,byte ptr [ecx]
  100065FF: 84 D2              test        dl,dl
  10006601: 0F 84 AF 00 00 00  je          100066B6
  10006607: 0F B6 41 FF        movzx       eax,byte ptr [ecx-1]
  1000660B: 0F B6 D2           movzx       edx,dl
  1000660E: 3B C2              cmp         eax,edx
  10006610: 0F 87 94 00 00 00  ja          100066AA
  10006616: 80 88 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],4
            04
  1000661D: 40                 inc         eax
  1000661E: EB EE              jmp         1000660E
  10006620: 83 65 FC 00        and         dword ptr [ebp-4],0
  10006624: 6A 40              push        40h
  10006626: 59                 pop         ecx
  10006627: 33 C0              xor         eax,eax
  10006629: BF E0 C8 00 10     mov         edi,1000C8E0h
  1000662E: 8D 34 52           lea         esi,[edx+edx*2]
  10006631: F3 AB              rep stos    dword ptr es:[edi]
  10006633: C1 E6 04           shl         esi,4
  10006636: AA                 stos        byte ptr es:[edi]
  10006637: 8D 9E 08 B3 00 10  lea         ebx,[esi+1000B308h]
  1000663D: 80 3B 00           cmp         byte ptr [ebx],0
  10006640: 8B CB              mov         ecx,ebx
  10006642: 74 2C              je          10006670
  10006644: 8A 51 01           mov         dl,byte ptr [ecx+1]
  10006647: 84 D2              test        dl,dl
  10006649: 74 25              je          10006670
  1000664B: 0F B6 01           movzx       eax,byte ptr [ecx]
  1000664E: 0F B6 FA           movzx       edi,dl
  10006651: 3B C7              cmp         eax,edi
  10006653: 77 14              ja          10006669
  10006655: 8B 55 FC           mov         edx,dword ptr [ebp-4]
  10006658: 8A 92 F0 B2 00 10  mov         dl,byte ptr [edx+1000B2F0h]
  1000665E: 08 90 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],dl
  10006664: 40                 inc         eax
  10006665: 3B C7              cmp         eax,edi
  10006667: 76 F5              jbe         1000665E
  10006669: 41                 inc         ecx
  1000666A: 41                 inc         ecx
  1000666B: 80 39 00           cmp         byte ptr [ecx],0
  1000666E: 75 D4              jne         10006644
  10006670: FF 45 FC           inc         dword ptr [ebp-4]
  10006673: 83 C3 08           add         ebx,8
  10006676: 83 7D FC 04        cmp         dword ptr [ebp-4],4
  1000667A: 72 C1              jb          1000663D
  1000667C: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000667F: C7 05 DC C7 00 10  mov         dword ptr ds:[1000C7DCh],1
            01 00 00 00
  10006689: 50                 push        eax
  1000668A: A3 C0 C7 00 10     mov         dword ptr ds:[1000C7C0h],eax
  1000668F: E8 CE 00 00 00     call        10006762
  10006694: 8D B6 FC B2 00 10  lea         esi,[esi+1000B2FCh]
  1000669A: BF D0 C7 00 10     mov         edi,1000C7D0h
  1000669F: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100066A0: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100066A1: 59                 pop         ecx
  100066A2: A3 E4 C9 00 10     mov         dword ptr ds:[1000C9E4h],eax
  100066A7: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100066A8: EB 52              jmp         100066FC
  100066AA: 41                 inc         ecx
  100066AB: 41                 inc         ecx
  100066AC: 80 79 FF 00        cmp         byte ptr [ecx-1],0
  100066B0: 0F 85 47 FF FF FF  jne         100065FD
  100066B6: 8B C6              mov         eax,esi
  100066B8: 80 88 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],8
            08
  100066BF: 40                 inc         eax
  100066C0: 3D FF 00 00 00     cmp         eax,0FFh
  100066C5: 72 F1              jb          100066B8
  100066C7: 53                 push        ebx
  100066C8: E8 95 00 00 00     call        10006762
  100066CD: 59                 pop         ecx
  100066CE: A3 E4 C9 00 10     mov         dword ptr ds:[1000C9E4h],eax
  100066D3: 89 35 DC C7 00 10  mov         dword ptr ds:[1000C7DCh],esi
  100066D9: EB 07              jmp         100066E2
  100066DB: 83 25 DC C7 00 10  and         dword ptr ds:[1000C7DCh],0
            00
  100066E2: 33 C0              xor         eax,eax
  100066E4: BF D0 C7 00 10     mov         edi,1000C7D0h
  100066E9: AB                 stos        dword ptr es:[edi]
  100066EA: AB                 stos        dword ptr es:[edi]
  100066EB: AB                 stos        dword ptr es:[edi]
  100066EC: EB 0E              jmp         100066FC
  100066EE: 83 3D 38 C6 00 10  cmp         dword ptr ds:[1000C638h],0
            00
  100066F5: 74 0F              je          10006706
  100066F7: E8 99 00 00 00     call        10006795
  100066FC: E8 BD 00 00 00     call        100067BE
  10006701: E9 8C FE FF FF     jmp         10006592
  10006706: 83 CE FF           or          esi,0FFFFFFFFh
  10006709: 6A 19              push        19h
  1000670B: E8 16 E8 FF FF     call        10004F26
  10006710: 59                 pop         ecx
  10006711: 8B C6              mov         eax,esi
  10006713: 5F                 pop         edi
  10006714: 5E                 pop         esi
  10006715: 5B                 pop         ebx
  10006716: C9                 leave
  10006717: C3                 ret
  10006718: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000671C: 83 25 38 C6 00 10  and         dword ptr ds:[1000C638h],0
            00
  10006723: 83 F8 FE           cmp         eax,0FFFFFFFEh
  10006726: 75 10              jne         10006738
  10006728: C7 05 38 C6 00 10  mov         dword ptr ds:[1000C638h],1
            01 00 00 00
  10006732: FF 25 BC 80 00 10  jmp         dword ptr ds:[100080BCh]    ; KERNEL32.dll!GetOEMCP
  10006738: 83 F8 FD           cmp         eax,0FFFFFFFDh
  1000673B: 75 10              jne         1000674D
  1000673D: C7 05 38 C6 00 10  mov         dword ptr ds:[1000C638h],1
            01 00 00 00
  10006747: FF 25 B8 80 00 10  jmp         dword ptr ds:[100080B8h]    ; KERNEL32.dll!GetACP
  1000674D: 83 F8 FC           cmp         eax,0FFFFFFFCh
  10006750: 75 0F              jne         10006761
  10006752: A1 60 C6 00 10     mov         eax,dword ptr ds:[1000C660h]
  10006757: C7 05 38 C6 00 10  mov         dword ptr ds:[1000C638h],1
            01 00 00 00
  10006761: C3                 ret
  10006762: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10006766: 2D A4 03 00 00     sub         eax,3A4h
  1000676B: 74 22              je          1000678F
  1000676D: 83 E8 04           sub         eax,4
  10006770: 74 17              je          10006789
  10006772: 83 E8 0D           sub         eax,0Dh
  10006775: 74 0C              je          10006783
  10006777: 48                 dec         eax
  10006778: 74 03              je          1000677D
  1000677A: 33 C0              xor         eax,eax
  1000677C: C3                 ret
  1000677D: B8 04 04 00 00     mov         eax,404h
  10006782: C3                 ret
  10006783: B8 12 04 00 00     mov         eax,412h
  10006788: C3                 ret
  10006789: B8 04 08 00 00     mov         eax,804h
  1000678E: C3                 ret
  1000678F: B8 11 04 00 00     mov         eax,411h
  10006794: C3                 ret
  10006795: 57                 push        edi
  10006796: 6A 40              push        40h
  10006798: 59                 pop         ecx
  10006799: 33 C0              xor         eax,eax
  1000679B: BF E0 C8 00 10     mov         edi,1000C8E0h
  100067A0: F3 AB              rep stos    dword ptr es:[edi]
  100067A2: AA                 stos        byte ptr es:[edi]
  100067A3: 33 C0              xor         eax,eax
  100067A5: BF D0 C7 00 10     mov         edi,1000C7D0h
  100067AA: A3 C0 C7 00 10     mov         dword ptr ds:[1000C7C0h],eax
  100067AF: A3 DC C7 00 10     mov         dword ptr ds:[1000C7DCh],eax
  100067B4: A3 E4 C9 00 10     mov         dword ptr ds:[1000C9E4h],eax
  100067B9: AB                 stos        dword ptr es:[edi]
  100067BA: AB                 stos        dword ptr es:[edi]
  100067BB: AB                 stos        dword ptr es:[edi]
  100067BC: 5F                 pop         edi
  100067BD: C3                 ret
  100067BE: 55                 push        ebp
  100067BF: 8B EC              mov         ebp,esp
  100067C1: 81 EC 14 05 00 00  sub         esp,514h
  100067C7: 8D 45 EC           lea         eax,[ebp-14h]
  100067CA: 56                 push        esi
  100067CB: 50                 push        eax
  100067CC: FF 35 C0 C7 00 10  push        dword ptr ds:[1000C7C0h]
  100067D2: FF 15 B4 80 00 10  call        dword ptr ds:[100080B4h]    ; KERNEL32.dll!GetCPInfo
  100067D8: 83 F8 01           cmp         eax,1
  100067DB: 0F 85 16 01 00 00  jne         100068F7
  100067E1: 33 C0              xor         eax,eax
  100067E3: BE 00 01 00 00     mov         esi,100h
  100067E8: 88 84 05 EC FE FF  mov         byte ptr [ebp+eax+FFFFFEECh],al
            FF
  100067EF: 40                 inc         eax
  100067F0: 3B C6              cmp         eax,esi
  100067F2: 72 F4              jb          100067E8
  100067F4: 8A 45 F2           mov         al,byte ptr [ebp-0Eh]
  100067F7: C6 85 EC FE FF FF  mov         byte ptr [ebp+FFFFFEECh],20h
            20
  100067FE: 84 C0              test        al,al
  10006800: 74 37              je          10006839
  10006802: 53                 push        ebx
  10006803: 57                 push        edi
  10006804: 8D 55 F3           lea         edx,[ebp-0Dh]
  10006807: 0F B6 0A           movzx       ecx,byte ptr [edx]
  1000680A: 0F B6 C0           movzx       eax,al
  1000680D: 3B C1              cmp         eax,ecx
  1000680F: 77 1D              ja          1000682E
  10006811: 2B C8              sub         ecx,eax
  10006813: 8D BC 05 EC FE FF  lea         edi,[ebp+eax+FFFFFEECh]
            FF
  1000681A: 41                 inc         ecx
  1000681B: B8 20 20 20 20     mov         eax,20202020h
  10006820: 8B D9              mov         ebx,ecx
  10006822: C1 E9 02           shr         ecx,2
  10006825: F3 AB              rep stos    dword ptr es:[edi]
  10006827: 8B CB              mov         ecx,ebx
  10006829: 83 E1 03           and         ecx,3
  1000682C: F3 AA              rep stos    byte ptr es:[edi]
  1000682E: 42                 inc         edx
  1000682F: 42                 inc         edx
  10006830: 8A 42 FF           mov         al,byte ptr [edx-1]
  10006833: 84 C0              test        al,al
  10006835: 75 D0              jne         10006807
  10006837: 5F                 pop         edi
  10006838: 5B                 pop         ebx
  10006839: 6A 00              push        0
  1000683B: 8D 85 EC FA FF FF  lea         eax,[ebp+FFFFFAECh]
  10006841: FF 35 E4 C9 00 10  push        dword ptr ds:[1000C9E4h]
  10006847: FF 35 C0 C7 00 10  push        dword ptr ds:[1000C7C0h]
  1000684D: 50                 push        eax
  1000684E: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  10006854: 56                 push        esi
  10006855: 50                 push        eax
  10006856: 6A 01              push        1
  10006858: E8 C9 08 00 00     call        10007126
  1000685D: 6A 00              push        0
  1000685F: 8D 85 EC FD FF FF  lea         eax,[ebp+FFFFFDECh]
  10006865: FF 35 C0 C7 00 10  push        dword ptr ds:[1000C7C0h]
  1000686B: 56                 push        esi
  1000686C: 50                 push        eax
  1000686D: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  10006873: 56                 push        esi
  10006874: 50                 push        eax
  10006875: 56                 push        esi
  10006876: FF 35 E4 C9 00 10  push        dword ptr ds:[1000C9E4h]
  1000687C: E8 56 06 00 00     call        10006ED7
  10006881: 6A 00              push        0
  10006883: 8D 85 EC FC FF FF  lea         eax,[ebp+FFFFFCECh]
  10006889: FF 35 C0 C7 00 10  push        dword ptr ds:[1000C7C0h]
  1000688F: 56                 push        esi
  10006890: 50                 push        eax
  10006891: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  10006897: 56                 push        esi
  10006898: 50                 push        eax
  10006899: 68 00 02 00 00     push        200h
  1000689E: FF 35 E4 C9 00 10  push        dword ptr ds:[1000C9E4h]
  100068A4: E8 2E 06 00 00     call        10006ED7
  100068A9: 83 C4 5C           add         esp,5Ch
  100068AC: 33 C0              xor         eax,eax
  100068AE: 8D 8D EC FA FF FF  lea         ecx,[ebp+FFFFFAECh]
  100068B4: 66 8B 11           mov         dx,word ptr [ecx]
  100068B7: F6 C2 01           test        dl,1
  100068BA: 74 16              je          100068D2
  100068BC: 80 88 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],10h
            10
  100068C3: 8A 94 05 EC FD FF  mov         dl,byte ptr [ebp+eax+FFFFFDECh]
            FF
  100068CA: 88 90 E0 C7 00 10  mov         byte ptr [eax+1000C7E0h],dl
  100068D0: EB 1C              jmp         100068EE
  100068D2: F6 C2 02           test        dl,2
  100068D5: 74 10              je          100068E7
  100068D7: 80 88 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],20h
            20
  100068DE: 8A 94 05 EC FC FF  mov         dl,byte ptr [ebp+eax+FFFFFCECh]
            FF
  100068E5: EB E3              jmp         100068CA
  100068E7: 80 A0 E0 C7 00 10  and         byte ptr [eax+1000C7E0h],0
            00
  100068EE: 40                 inc         eax
  100068EF: 41                 inc         ecx
  100068F0: 41                 inc         ecx
  100068F1: 3B C6              cmp         eax,esi
  100068F3: 72 BF              jb          100068B4
  100068F5: EB 49              jmp         10006940
  100068F7: 33 C0              xor         eax,eax
  100068F9: BE 00 01 00 00     mov         esi,100h
  100068FE: 83 F8 41           cmp         eax,41h
  10006901: 72 19              jb          1000691C
  10006903: 83 F8 5A           cmp         eax,5Ah
  10006906: 77 14              ja          1000691C
  10006908: 80 88 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],10h
            10
  1000690F: 8A C8              mov         cl,al
  10006911: 80 C1 20           add         cl,20h
  10006914: 88 88 E0 C7 00 10  mov         byte ptr [eax+1000C7E0h],cl
  1000691A: EB 1F              jmp         1000693B
  1000691C: 83 F8 61           cmp         eax,61h
  1000691F: 72 13              jb          10006934
  10006921: 83 F8 7A           cmp         eax,7Ah
  10006924: 77 0E              ja          10006934
  10006926: 80 88 E1 C8 00 10  or          byte ptr [eax+1000C8E1h],20h
            20
  1000692D: 8A C8              mov         cl,al
  1000692F: 80 E9 20           sub         cl,20h
  10006932: EB E0              jmp         10006914
  10006934: 80 A0 E0 C7 00 10  and         byte ptr [eax+1000C7E0h],0
            00
  1000693B: 40                 inc         eax
  1000693C: 3B C6              cmp         eax,esi
  1000693E: 72 BE              jb          100068FE
  10006940: 5E                 pop         esi
  10006941: C9                 leave
  10006942: C3                 ret
  10006943: 83 3D 08 CB 00 10  cmp         dword ptr ds:[1000CB08h],0
            00
  1000694A: 75 12              jne         1000695E
  1000694C: 6A FD              push        0FFFFFFFDh
  1000694E: E8 18 FC FF FF     call        1000656B
  10006953: 59                 pop         ecx
  10006954: C7 05 08 CB 00 10  mov         dword ptr ds:[1000CB08h],1
            01 00 00 00
  1000695E: C3                 ret
  1000695F: CC                 int         3
  10006960: 55                 push        ebp
  10006961: 8B EC              mov         ebp,esp
  10006963: 57                 push        edi
  10006964: 56                 push        esi
  10006965: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10006968: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000696B: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000696E: 8B C1              mov         eax,ecx
  10006970: 8B D1              mov         edx,ecx
  10006972: 03 C6              add         eax,esi
  10006974: 3B FE              cmp         edi,esi
  10006976: 76 08              jbe         10006980
  10006978: 3B F8              cmp         edi,eax
  1000697A: 0F 82 78 01 00 00  jb          10006AF8
  10006980: F7 C7 03 00 00 00  test        edi,3
  10006986: 75 14              jne         1000699C
  10006988: C1 E9 02           shr         ecx,2
  1000698B: 83 E2 03           and         edx,3
  1000698E: 83 F9 08           cmp         ecx,8
  10006991: 72 29              jb          100069BC
  10006993: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006995: FF 24 95 A8 6A 00  jmp         dword ptr [edx*4+10006AA8h]
            10
  1000699C: 8B C7              mov         eax,edi
  1000699E: BA 03 00 00 00     mov         edx,3
  100069A3: 83 E9 04           sub         ecx,4
  100069A6: 72 0C              jb          100069B4
  100069A8: 83 E0 03           and         eax,3
  100069AB: 03 C8              add         ecx,eax
  100069AD: FF 24 85 C0 69 00  jmp         dword ptr [eax*4+100069C0h]
            10
  100069B4: FF 24 8D B8 6A 00  jmp         dword ptr [ecx*4+10006AB8h]
            10
  100069BB: 90                 nop
  100069BC: FF 24 8D 3C 6A 00  jmp         dword ptr [ecx*4+10006A3Ch]
            10
  100069C3: 90                 nop
  100069C4: D0 69 00           shr         byte ptr [ecx],1
  100069C7: 10 FC              adc         ah,bh
  100069C9: 69 00 10 20 6A 00  imul        eax,dword ptr [eax],6A2010h
  100069CF: 10 23              adc         byte ptr [ebx],ah
  100069D1: D1 8A 06 88 07 8A  ror         dword ptr [edx+8A078806h],1
  100069D7: 46                 inc         esi
  100069D8: 01 88 47 01 8A 46  add         dword ptr [eax+468A0147h],ecx
  100069DE: 02 C1              add         al,cl
  100069E0: E9 02 88 47 02     jmp         1247F1E7
  100069E5: 83 C6 03           add         esi,3
  100069E8: 83 C7 03           add         edi,3
  100069EB: 83 F9 08           cmp         ecx,8
  100069EE: 72 CC              jb          100069BC
  100069F0: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100069F2: FF 24 95 A8 6A 00  jmp         dword ptr [edx*4+10006AA8h]
            10
  100069F9: 8D 49 00           lea         ecx,[ecx]
  100069FC: 23 D1              and         edx,ecx
  100069FE: 8A 06              mov         al,byte ptr [esi]
  10006A00: 88 07              mov         byte ptr [edi],al
  10006A02: 8A 46 01           mov         al,byte ptr [esi+1]
  10006A05: C1 E9 02           shr         ecx,2
  10006A08: 88 47 01           mov         byte ptr [edi+1],al
  10006A0B: 83 C6 02           add         esi,2
  10006A0E: 83 C7 02           add         edi,2
  10006A11: 83 F9 08           cmp         ecx,8
  10006A14: 72 A6              jb          100069BC
  10006A16: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006A18: FF 24 95 A8 6A 00  jmp         dword ptr [edx*4+10006AA8h]
            10
  10006A1F: 90                 nop
  10006A20: 23 D1              and         edx,ecx
  10006A22: 8A 06              mov         al,byte ptr [esi]
  10006A24: 88 07              mov         byte ptr [edi],al
  10006A26: 46                 inc         esi
  10006A27: C1 E9 02           shr         ecx,2
  10006A2A: 47                 inc         edi
  10006A2B: 83 F9 08           cmp         ecx,8
  10006A2E: 72 8C              jb          100069BC
  10006A30: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006A32: FF 24 95 A8 6A 00  jmp         dword ptr [edx*4+10006AA8h]
            10
  10006A39: 8D 49 00           lea         ecx,[ecx]
  10006A3C: 9F                 lahf
  10006A3D: 6A 00              push        0
  10006A3F: 10 8C 6A 00 10 84  adc         byte ptr [edx+ebp*2+6A841000h],cl
            6A
  10006A46: 00 10              add         byte ptr [eax],dl
  10006A48: 7C 6A              jl          10006AB4
  10006A4A: 00 10              add         byte ptr [eax],dl
  10006A4C: 74 6A              je          10006AB8
  10006A4E: 00 10              add         byte ptr [eax],dl
  10006A50: 6C                 ins         byte ptr es:[edi],dx
  10006A51: 6A 00              push        0
  10006A53: 10 64 6A 00        adc         byte ptr [edx+ebp*2],ah
  10006A57: 10 5C 6A 00        adc         byte ptr [edx+ebp*2],bl
  10006A5B: 10 8B 44 8E E4 89  adc         byte ptr [ebx+89E48E44h],cl
  10006A61: 44                 inc         esp
  10006A62: 8F
  10006A63: E4 8B              in          al,8Bh
  10006A65: 44                 inc         esp
  10006A66: 8E E8              mov         gs,ax
  10006A68: 89 44 8F E8        mov         dword ptr [edi+ecx*4-18h],eax
  10006A6C: 8B 44 8E EC        mov         eax,dword ptr [esi+ecx*4-14h]
  10006A70: 89 44 8F EC        mov         dword ptr [edi+ecx*4-14h],eax
  10006A74: 8B 44 8E F0        mov         eax,dword ptr [esi+ecx*4-10h]
  10006A78: 89 44 8F F0        mov         dword ptr [edi+ecx*4-10h],eax
  10006A7C: 8B 44 8E F4        mov         eax,dword ptr [esi+ecx*4-0Ch]
  10006A80: 89 44 8F F4        mov         dword ptr [edi+ecx*4-0Ch],eax
  10006A84: 8B 44 8E F8        mov         eax,dword ptr [esi+ecx*4-8]
  10006A88: 89 44 8F F8        mov         dword ptr [edi+ecx*4-8],eax
  10006A8C: 8B 44 8E FC        mov         eax,dword ptr [esi+ecx*4-4]
  10006A90: 89 44 8F FC        mov         dword ptr [edi+ecx*4-4],eax
  10006A94: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  10006A9B: 03 F0              add         esi,eax
  10006A9D: 03 F8              add         edi,eax
  10006A9F: FF 24 95 A8 6A 00  jmp         dword ptr [edx*4+10006AA8h]
            10
  10006AA6: 8B FF              mov         edi,edi
  10006AA8: B8 6A 00 10 C0     mov         eax,0C010006Ah
  10006AAD: 6A 00              push        0
  10006AAF: 10 CC              adc         ah,cl
  10006AB1: 6A 00              push        0
  10006AB3: 10 E0              adc         al,ah
  10006AB5: 6A 00              push        0
  10006AB7: 10 8B 45 08 5E 5F  adc         byte ptr [ebx+5F5E0845h],cl
  10006ABD: C9                 leave
  10006ABE: C3                 ret
  10006ABF: 90                 nop
  10006AC0: 8A 06              mov         al,byte ptr [esi]
  10006AC2: 88 07              mov         byte ptr [edi],al
  10006AC4: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006AC7: 5E                 pop         esi
  10006AC8: 5F                 pop         edi
  10006AC9: C9                 leave
  10006ACA: C3                 ret
  10006ACB: 90                 nop
  10006ACC: 8A 06              mov         al,byte ptr [esi]
  10006ACE: 88 07              mov         byte ptr [edi],al
  10006AD0: 8A 46 01           mov         al,byte ptr [esi+1]
  10006AD3: 88 47 01           mov         byte ptr [edi+1],al
  10006AD6: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006AD9: 5E                 pop         esi
  10006ADA: 5F                 pop         edi
  10006ADB: C9                 leave
  10006ADC: C3                 ret
  10006ADD: 8D 49 00           lea         ecx,[ecx]
  10006AE0: 8A 06              mov         al,byte ptr [esi]
  10006AE2: 88 07              mov         byte ptr [edi],al
  10006AE4: 8A 46 01           mov         al,byte ptr [esi+1]
  10006AE7: 88 47 01           mov         byte ptr [edi+1],al
  10006AEA: 8A 46 02           mov         al,byte ptr [esi+2]
  10006AED: 88 47 02           mov         byte ptr [edi+2],al
  10006AF0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006AF3: 5E                 pop         esi
  10006AF4: 5F                 pop         edi
  10006AF5: C9                 leave
  10006AF6: C3                 ret
  10006AF7: 90                 nop
  10006AF8: 8D 74 31 FC        lea         esi,[ecx+esi-4]
  10006AFC: 8D 7C 39 FC        lea         edi,[ecx+edi-4]
  10006B00: F7 C7 03 00 00 00  test        edi,3
  10006B06: 75 24              jne         10006B2C
  10006B08: C1 E9 02           shr         ecx,2
  10006B0B: 83 E2 03           and         edx,3
  10006B0E: 83 F9 08           cmp         ecx,8
  10006B11: 72 0D              jb          10006B20
  10006B13: FD                 std
  10006B14: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006B16: FC                 cld
  10006B17: FF 24 95 40 6C 00  jmp         dword ptr [edx*4+10006C40h]    ; "Pl"
            10
  10006B1E: 8B FF              mov         edi,edi
  10006B20: F7 D9              neg         ecx
  10006B22: FF 24 8D F0 6B 00  jmp         dword ptr [ecx*4+10006BF0h]    ; "7l"
            10
  10006B29: 8D 49 00           lea         ecx,[ecx]
  10006B2C: 8B C7              mov         eax,edi
  10006B2E: BA 03 00 00 00     mov         edx,3
  10006B33: 83 F9 04           cmp         ecx,4
  10006B36: 72 0C              jb          10006B44
  10006B38: 83 E0 03           and         eax,3
  10006B3B: 2B C8              sub         ecx,eax
  10006B3D: FF 24 85 48 6B 00  jmp         dword ptr [eax*4+10006B48h]
            10
  10006B44: FF 24 8D 40 6C 00  jmp         dword ptr [ecx*4+10006C40h]    ; "Pl"
            10
  10006B4B: 90                 nop
  10006B4C: 58                 pop         eax
  10006B4D: 6B 00 10           imul        eax,dword ptr [eax],10h
  10006B50: 78 6B              js          10006BBD
  10006B52: 00 10              add         byte ptr [eax],dl
  10006B54: A0 6B 00 10 8A     mov         al,byte ptr ds:[8A10006Bh]
  10006B59: 46                 inc         esi
  10006B5A: 03 23              add         esp,dword ptr [ebx]
  10006B5C: D1 88 47 03 4E C1  ror         dword ptr [eax+C14E0347h],1
  10006B62: E9 02 4F 83 F9     jmp         0983BA69
  10006B67: 08 72 B6           or          byte ptr [edx-4Ah],dh
  10006B6A: FD                 std
  10006B6B: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006B6D: FC                 cld
  10006B6E: FF 24 95 40 6C 00  jmp         dword ptr [edx*4+10006C40h]    ; "Pl"
            10
  10006B75: 8D 49 00           lea         ecx,[ecx]
  10006B78: 8A 46 03           mov         al,byte ptr [esi+3]
  10006B7B: 23 D1              and         edx,ecx
  10006B7D: 88 47 03           mov         byte ptr [edi+3],al
  10006B80: 8A 46 02           mov         al,byte ptr [esi+2]
  10006B83: C1 E9 02           shr         ecx,2
  10006B86: 88 47 02           mov         byte ptr [edi+2],al
  10006B89: 83 EE 02           sub         esi,2
  10006B8C: 83 EF 02           sub         edi,2
  10006B8F: 83 F9 08           cmp         ecx,8
  10006B92: 72 8C              jb          10006B20
  10006B94: FD                 std
  10006B95: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006B97: FC                 cld
  10006B98: FF 24 95 40 6C 00  jmp         dword ptr [edx*4+10006C40h]    ; "Pl"
            10
  10006B9F: 90                 nop
  10006BA0: 8A 46 03           mov         al,byte ptr [esi+3]
  10006BA3: 23 D1              and         edx,ecx
  10006BA5: 88 47 03           mov         byte ptr [edi+3],al
  10006BA8: 8A 46 02           mov         al,byte ptr [esi+2]
  10006BAB: 88 47 02           mov         byte ptr [edi+2],al
  10006BAE: 8A 46 01           mov         al,byte ptr [esi+1]
  10006BB1: C1 E9 02           shr         ecx,2
  10006BB4: 88 47 01           mov         byte ptr [edi+1],al
  10006BB7: 83 EE 03           sub         esi,3
  10006BBA: 83 EF 03           sub         edi,3
  10006BBD: 83 F9 08           cmp         ecx,8
  10006BC0: 0F 82 5A FF FF FF  jb          10006B20
  10006BC6: FD                 std
  10006BC7: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006BC9: FC                 cld
  10006BCA: FF 24 95 40 6C 00  jmp         dword ptr [edx*4+10006C40h]    ; "Pl"
            10
  10006BD1: 8D 49 00           lea         ecx,[ecx]
  10006BD4: F4                 hlt
  10006BD5: 6B 00 10           imul        eax,dword ptr [eax],10h
  10006BD8: FC                 cld
  10006BD9: 6B 00 10           imul        eax,dword ptr [eax],10h
  10006BDC: 04 6C              add         al,6Ch
  10006BDE: 00 10              add         byte ptr [eax],dl
  10006BE0: 0C 6C              or          al,6Ch
  10006BE2: 00 10              add         byte ptr [eax],dl
  10006BE4: 14 6C              adc         al,6Ch
  10006BE6: 00 10              add         byte ptr [eax],dl
  10006BE8: 1C 6C              sbb         al,6Ch
  10006BEA: 00 10              add         byte ptr [eax],dl
  10006BEC: 24 6C              and         al,6Ch
  10006BEE: 00 10              add         byte ptr [eax],dl
  10006BF0: 37                 aaa
  10006BF1: 6C                 ins         byte ptr es:[edi],dx
  10006BF2: 00 10              add         byte ptr [eax],dl
  10006BF4: 8B 44 8E 1C        mov         eax,dword ptr [esi+ecx*4+1Ch]
  10006BF8: 89 44 8F 1C        mov         dword ptr [edi+ecx*4+1Ch],eax
  10006BFC: 8B 44 8E 18        mov         eax,dword ptr [esi+ecx*4+18h]
  10006C00: 89 44 8F 18        mov         dword ptr [edi+ecx*4+18h],eax
  10006C04: 8B 44 8E 14        mov         eax,dword ptr [esi+ecx*4+14h]
  10006C08: 89 44 8F 14        mov         dword ptr [edi+ecx*4+14h],eax
  10006C0C: 8B 44 8E 10        mov         eax,dword ptr [esi+ecx*4+10h]
  10006C10: 89 44 8F 10        mov         dword ptr [edi+ecx*4+10h],eax
  10006C14: 8B 44 8E 0C        mov         eax,dword ptr [esi+ecx*4+0Ch]
  10006C18: 89 44 8F 0C        mov         dword ptr [edi+ecx*4+0Ch],eax
  10006C1C: 8B 44 8E 08        mov         eax,dword ptr [esi+ecx*4+8]
  10006C20: 89 44 8F 08        mov         dword ptr [edi+ecx*4+8],eax
  10006C24: 8B 44 8E 04        mov         eax,dword ptr [esi+ecx*4+4]
  10006C28: 89 44 8F 04        mov         dword ptr [edi+ecx*4+4],eax
  10006C2C: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  10006C33: 03 F0              add         esi,eax
  10006C35: 03 F8              add         edi,eax
  10006C37: FF 24 95 40 6C 00  jmp         dword ptr [edx*4+10006C40h]    ; "Pl"
            10
  10006C3E: 8B FF              mov         edi,edi
  10006C40: 50                 push        eax
  10006C41: 6C                 ins         byte ptr es:[edi],dx
  10006C42: 00 10              add         byte ptr [eax],dl
  10006C44: 58                 pop         eax
  10006C45: 6C                 ins         byte ptr es:[edi],dx
  10006C46: 00 10              add         byte ptr [eax],dl
  10006C48: 68 6C 00 10 7C     push        7C10006Ch
  10006C4D: 6C                 ins         byte ptr es:[edi],dx
  10006C4E: 00 10              add         byte ptr [eax],dl
  10006C50: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006C53: 5E                 pop         esi
  10006C54: 5F                 pop         edi
  10006C55: C9                 leave
  10006C56: C3                 ret
  10006C57: 90                 nop
  10006C58: 8A 46 03           mov         al,byte ptr [esi+3]
  10006C5B: 88 47 03           mov         byte ptr [edi+3],al
  10006C5E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006C61: 5E                 pop         esi
  10006C62: 5F                 pop         edi
  10006C63: C9                 leave
  10006C64: C3                 ret
  10006C65: 8D 49 00           lea         ecx,[ecx]
  10006C68: 8A 46 03           mov         al,byte ptr [esi+3]
  10006C6B: 88 47 03           mov         byte ptr [edi+3],al
  10006C6E: 8A 46 02           mov         al,byte ptr [esi+2]
  10006C71: 88 47 02           mov         byte ptr [edi+2],al
  10006C74: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006C77: 5E                 pop         esi
  10006C78: 5F                 pop         edi
  10006C79: C9                 leave
  10006C7A: C3                 ret
  10006C7B: 90                 nop
  10006C7C: 8A 46 03           mov         al,byte ptr [esi+3]
  10006C7F: 88 47 03           mov         byte ptr [edi+3],al
  10006C82: 8A 46 02           mov         al,byte ptr [esi+2]
  10006C85: 88 47 02           mov         byte ptr [edi+2],al
  10006C88: 8A 46 01           mov         al,byte ptr [esi+1]
  10006C8B: 88 47 01           mov         byte ptr [edi+1],al
  10006C8E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006C91: 5E                 pop         esi
  10006C92: 5F                 pop         edi
  10006C93: C9                 leave
  10006C94: C3                 ret
  10006C95: 53                 push        ebx
  10006C96: 33 DB              xor         ebx,ebx
  10006C98: 39 1D 3C C6 00 10  cmp         dword ptr ds:[1000C63Ch],ebx
  10006C9E: 56                 push        esi
  10006C9F: 57                 push        edi
  10006CA0: 75 42              jne         10006CE4
  10006CA2: 68 80 84 00 10     push        10008480h    ; "user32.dll"
  10006CA7: FF 15 C4 80 00 10  call        dword ptr ds:[100080C4h]    ; KERNEL32.dll!LoadLibraryA
  10006CAD: 8B F8              mov         edi,eax
  10006CAF: 3B FB              cmp         edi,ebx
  10006CB1: 74 67              je          10006D1A
  10006CB3: 8B 35 C0 80 00 10  mov         esi,dword ptr ds:[100080C0h]    ; KERNEL32.dll!GetProcAddress
  10006CB9: 68 74 84 00 10     push        10008474h    ; "MessageBoxA"
  10006CBE: 57                 push        edi
  10006CBF: FF D6              call        esi
  10006CC1: 85 C0              test        eax,eax
  10006CC3: A3 3C C6 00 10     mov         dword ptr ds:[1000C63Ch],eax
  10006CC8: 74 50              je          10006D1A
  10006CCA: 68 64 84 00 10     push        10008464h    ; "GetActiveWindow"
  10006CCF: 57                 push        edi
  10006CD0: FF D6              call        esi
  10006CD2: 68 50 84 00 10     push        10008450h    ; "GetLastActivePopup"
  10006CD7: 57                 push        edi
  10006CD8: A3 40 C6 00 10     mov         dword ptr ds:[1000C640h],eax
  10006CDD: FF D6              call        esi
  10006CDF: A3 44 C6 00 10     mov         dword ptr ds:[1000C644h],eax
  10006CE4: A1 40 C6 00 10     mov         eax,dword ptr ds:[1000C640h]
  10006CE9: 85 C0              test        eax,eax
  10006CEB: 74 16              je          10006D03
  10006CED: FF D0              call        eax
  10006CEF: 8B D8              mov         ebx,eax
  10006CF1: 85 DB              test        ebx,ebx
  10006CF3: 74 0E              je          10006D03
  10006CF5: A1 44 C6 00 10     mov         eax,dword ptr ds:[1000C644h]
  10006CFA: 85 C0              test        eax,eax
  10006CFC: 74 05              je          10006D03
  10006CFE: 53                 push        ebx
  10006CFF: FF D0              call        eax
  10006D01: 8B D8              mov         ebx,eax
  10006D03: FF 74 24 18        push        dword ptr [esp+18h]
  10006D07: FF 74 24 18        push        dword ptr [esp+18h]
  10006D0B: FF 74 24 18        push        dword ptr [esp+18h]
  10006D0F: 53                 push        ebx
  10006D10: FF 15 3C C6 00 10  call        dword ptr ds:[1000C63Ch]
  10006D16: 5F                 pop         edi
  10006D17: 5E                 pop         esi
  10006D18: 5B                 pop         ebx
  10006D19: C3                 ret
  10006D1A: 33 C0              xor         eax,eax
  10006D1C: EB F8              jmp         10006D16
  10006D1E: E8 A7 E5 FF FF     call        100052CA
  10006D23: 83 C0 08           add         eax,8
  10006D26: C3                 ret
  10006D27: 53                 push        ebx
  10006D28: 33 DB              xor         ebx,ebx
  10006D2A: 39 1D 50 C6 00 10  cmp         dword ptr ds:[1000C650h],ebx
  10006D30: 75 13              jne         10006D45
  10006D32: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10006D36: 83 F8 61           cmp         eax,61h
  10006D39: 7C 59              jl          10006D94
  10006D3B: 83 F8 7A           cmp         eax,7Ah
  10006D3E: 7F 54              jg          10006D94
  10006D40: 83 E8 20           sub         eax,20h
  10006D43: 5B                 pop         ebx
  10006D44: C3                 ret
  10006D45: 56                 push        esi
  10006D46: BE BC C7 00 10     mov         esi,1000C7BCh
  10006D4B: 57                 push        edi
  10006D4C: 56                 push        esi
  10006D4D: FF 15 CC 80 00 10  call        dword ptr ds:[100080CCh]    ; KERNEL32.dll!InterlockedIncrement
  10006D53: 39 1D B8 C7 00 10  cmp         dword ptr ds:[1000C7B8h],ebx
  10006D59: 8B 3D C8 80 00 10  mov         edi,dword ptr ds:[100080C8h]    ; KERNEL32.dll!InterlockedDecrement
  10006D5F: 74 0E              je          10006D6F
  10006D61: 56                 push        esi
  10006D62: FF D7              call        edi
  10006D64: 6A 13              push        13h
  10006D66: E8 5A E1 FF FF     call        10004EC5
  10006D6B: 59                 pop         ecx
  10006D6C: 6A 01              push        1
  10006D6E: 5B                 pop         ebx
  10006D6F: FF 74 24 10        push        dword ptr [esp+10h]
  10006D73: E8 1E 00 00 00     call        10006D96
  10006D78: 85 DB              test        ebx,ebx
  10006D7A: 59                 pop         ecx
  10006D7B: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10006D7F: 74 0A              je          10006D8B
  10006D81: 6A 13              push        13h
  10006D83: E8 9E E1 FF FF     call        10004F26
  10006D88: 59                 pop         ecx
  10006D89: EB 03              jmp         10006D8E
  10006D8B: 56                 push        esi
  10006D8C: FF D7              call        edi
  10006D8E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10006D92: 5F                 pop         edi
  10006D93: 5E                 pop         esi
  10006D94: 5B                 pop         ebx
  10006D95: C3                 ret
  10006D96: 55                 push        ebp
  10006D97: 8B EC              mov         ebp,esp
  10006D99: 51                 push        ecx
  10006D9A: 83 3D 50 C6 00 10  cmp         dword ptr ds:[1000C650h],0
            00
  10006DA1: 53                 push        ebx
  10006DA2: 75 1D              jne         10006DC1
  10006DA4: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006DA7: 83 F8 61           cmp         eax,61h
  10006DAA: 0F 8C AF 00 00 00  jl          10006E5F
  10006DB0: 83 F8 7A           cmp         eax,7Ah
  10006DB3: 0F 8F A6 00 00 00  jg          10006E5F
  10006DB9: 83 E8 20           sub         eax,20h
  10006DBC: E9 9E 00 00 00     jmp         10006E5F
  10006DC1: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10006DC4: 81 FB 00 01 00 00  cmp         ebx,100h
  10006DCA: 7D 28              jge         10006DF4
  10006DCC: 83 3D 64 B7 00 10  cmp         dword ptr ds:[1000B764h],1
            01
  10006DD3: 7E 0C              jle         10006DE1
  10006DD5: 6A 02              push        2
  10006DD7: 53                 push        ebx
  10006DD8: E8 85 00 00 00     call        10006E62
  10006DDD: 59                 pop         ecx
  10006DDE: 59                 pop         ecx
  10006DDF: EB 0B              jmp         10006DEC
  10006DE1: A1 58 B5 00 10     mov         eax,dword ptr ds:[1000B558h]
  10006DE6: 8A 04 58           mov         al,byte ptr [eax+ebx*2]
  10006DE9: 83 E0 02           and         eax,2
  10006DEC: 85 C0              test        eax,eax
  10006DEE: 75 04              jne         10006DF4
  10006DF0: 8B C3              mov         eax,ebx
  10006DF2: EB 6B              jmp         10006E5F
  10006DF4: 8B 15 58 B5 00 10  mov         edx,dword ptr ds:[1000B558h]
  10006DFA: 8B C3              mov         eax,ebx
  10006DFC: C1 F8 08           sar         eax,8
  10006DFF: 0F B6 C8           movzx       ecx,al
  10006E02: F6 44 4A 01 80     test        byte ptr [edx+ecx*2+1],80h
  10006E07: 74 0E              je          10006E17
  10006E09: 80 65 0A 00        and         byte ptr [ebp+0Ah],0
  10006E0D: 88 45 08           mov         byte ptr [ebp+8],al
  10006E10: 88 5D 09           mov         byte ptr [ebp+9],bl
  10006E13: 6A 02              push        2
  10006E15: EB 09              jmp         10006E20
  10006E17: 80 65 09 00        and         byte ptr [ebp+9],0
  10006E1B: 88 5D 08           mov         byte ptr [ebp+8],bl
  10006E1E: 6A 01              push        1
  10006E20: 58                 pop         eax
  10006E21: 8D 4D FC           lea         ecx,[ebp-4]
  10006E24: 6A 01              push        1
  10006E26: 6A 00              push        0
  10006E28: 6A 03              push        3
  10006E2A: 51                 push        ecx
  10006E2B: 50                 push        eax
  10006E2C: 8D 45 08           lea         eax,[ebp+8]
  10006E2F: 50                 push        eax
  10006E30: 68 00 02 00 00     push        200h
  10006E35: FF 35 50 C6 00 10  push        dword ptr ds:[1000C650h]
  10006E3B: E8 97 00 00 00     call        10006ED7
  10006E40: 83 C4 20           add         esp,20h
  10006E43: 85 C0              test        eax,eax
  10006E45: 74 A9              je          10006DF0
  10006E47: 83 F8 01           cmp         eax,1
  10006E4A: 75 06              jne         10006E52
  10006E4C: 0F B6 45 FC        movzx       eax,byte ptr [ebp-4]
  10006E50: EB 0D              jmp         10006E5F
  10006E52: 0F B6 45 FD        movzx       eax,byte ptr [ebp-3]
  10006E56: 0F B6 4D FC        movzx       ecx,byte ptr [ebp-4]
  10006E5A: C1 E0 08           shl         eax,8
  10006E5D: 0B C1              or          eax,ecx
  10006E5F: 5B                 pop         ebx
  10006E60: C9                 leave
  10006E61: C3                 ret
  10006E62: 55                 push        ebp
  10006E63: 8B EC              mov         ebp,esp
  10006E65: 51                 push        ecx
  10006E66: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10006E69: 8D 48 01           lea         ecx,[eax+1]
  10006E6C: 81 F9 00 01 00 00  cmp         ecx,100h
  10006E72: 77 0C              ja          10006E80
  10006E74: 8B 0D 58 B5 00 10  mov         ecx,dword ptr ds:[1000B558h]
  10006E7A: 0F B7 04 41        movzx       eax,word ptr [ecx+eax*2]
  10006E7E: EB 52              jmp         10006ED2
  10006E80: 8B C8              mov         ecx,eax
  10006E82: 56                 push        esi
  10006E83: 8B 35 58 B5 00 10  mov         esi,dword ptr ds:[1000B558h]
  10006E89: C1 F9 08           sar         ecx,8
  10006E8C: 0F B6 D1           movzx       edx,cl
  10006E8F: F6 44 56 01 80     test        byte ptr [esi+edx*2+1],80h
  10006E94: 5E                 pop         esi
  10006E95: 74 0E              je          10006EA5
  10006E97: 80 65 FE 00        and         byte ptr [ebp-2],0
  10006E9B: 88 4D FC           mov         byte ptr [ebp-4],cl
  10006E9E: 88 45 FD           mov         byte ptr [ebp-3],al
  10006EA1: 6A 02              push        2
  10006EA3: EB 09              jmp         10006EAE
  10006EA5: 80 65 FD 00        and         byte ptr [ebp-3],0
  10006EA9: 88 45 FC           mov         byte ptr [ebp-4],al
  10006EAC: 6A 01              push        1
  10006EAE: 58                 pop         eax
  10006EAF: 8D 4D 0A           lea         ecx,[ebp+0Ah]
  10006EB2: 6A 01              push        1
  10006EB4: 6A 00              push        0
  10006EB6: 6A 00              push        0
  10006EB8: 51                 push        ecx
  10006EB9: 50                 push        eax
  10006EBA: 8D 45 FC           lea         eax,[ebp-4]
  10006EBD: 50                 push        eax
  10006EBE: 6A 01              push        1
  10006EC0: E8 61 02 00 00     call        10007126
  10006EC5: 83 C4 1C           add         esp,1Ch
  10006EC8: 85 C0              test        eax,eax
  10006ECA: 75 02              jne         10006ECE
  10006ECC: C9                 leave
  10006ECD: C3                 ret
  10006ECE: 0F B7 45 0A        movzx       eax,word ptr [ebp+0Ah]
  10006ED2: 23 45 0C           and         eax,dword ptr [ebp+0Ch]
  10006ED5: C9                 leave
  10006ED6: C3                 ret
  10006ED7: 55                 push        ebp
  10006ED8: 8B EC              mov         ebp,esp
  10006EDA: 6A FF              push        0FFFFFFFFh
  10006EDC: 68 98 84 00 10     push        10008498h
  10006EE1: 68 34 50 00 10     push        10005034h
  10006EE6: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006EEC: 50                 push        eax
  10006EED: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006EF4: 83 EC 1C           sub         esp,1Ch
  10006EF7: 53                 push        ebx
  10006EF8: 56                 push        esi
  10006EF9: 57                 push        edi
  10006EFA: 89 65 E8           mov         dword ptr [ebp-18h],esp
  10006EFD: 33 FF              xor         edi,edi
  10006EFF: 39 3D 68 C6 00 10  cmp         dword ptr ds:[1000C668h],edi
  10006F05: 75 46              jne         10006F4D
  10006F07: 57                 push        edi
  10006F08: 57                 push        edi
  10006F09: 6A 01              push        1
  10006F0B: 5B                 pop         ebx
  10006F0C: 53                 push        ebx
  10006F0D: 68 90 84 00 10     push        10008490h
  10006F12: BE 00 01 00 00     mov         esi,100h
  10006F17: 56                 push        esi
  10006F18: 57                 push        edi
  10006F19: FF 15 D4 80 00 10  call        dword ptr ds:[100080D4h]    ; KERNEL32.dll!LCMapStringW
  10006F1F: 85 C0              test        eax,eax
  10006F21: 74 08              je          10006F2B
  10006F23: 89 1D 68 C6 00 10  mov         dword ptr ds:[1000C668h],ebx
  10006F29: EB 22              jmp         10006F4D
  10006F2B: 57                 push        edi
  10006F2C: 57                 push        edi
  10006F2D: 53                 push        ebx
  10006F2E: 68 8C 84 00 10     push        1000848Ch
  10006F33: 56                 push        esi
  10006F34: 57                 push        edi
  10006F35: FF 15 D0 80 00 10  call        dword ptr ds:[100080D0h]    ; KERNEL32.dll!LCMapStringA
  10006F3B: 85 C0              test        eax,eax
  10006F3D: 0F 84 22 01 00 00  je          10007065
  10006F43: C7 05 68 C6 00 10  mov         dword ptr ds:[1000C668h],2
            02 00 00 00
  10006F4D: 39 7D 14           cmp         dword ptr [ebp+14h],edi
  10006F50: 7E 10              jle         10006F62
  10006F52: FF 75 14           push        dword ptr [ebp+14h]
  10006F55: FF 75 10           push        dword ptr [ebp+10h]
  10006F58: E8 9E 01 00 00     call        100070FB
  10006F5D: 59                 pop         ecx
  10006F5E: 59                 pop         ecx
  10006F5F: 89 45 14           mov         dword ptr [ebp+14h],eax
  10006F62: A1 68 C6 00 10     mov         eax,dword ptr ds:[1000C668h]
  10006F67: 83 F8 02           cmp         eax,2
  10006F6A: 75 1D              jne         10006F89
  10006F6C: FF 75 1C           push        dword ptr [ebp+1Ch]
  10006F6F: FF 75 18           push        dword ptr [ebp+18h]
  10006F72: FF 75 14           push        dword ptr [ebp+14h]
  10006F75: FF 75 10           push        dword ptr [ebp+10h]
  10006F78: FF 75 0C           push        dword ptr [ebp+0Ch]
  10006F7B: FF 75 08           push        dword ptr [ebp+8]
  10006F7E: FF 15 D0 80 00 10  call        dword ptr ds:[100080D0h]    ; KERNEL32.dll!LCMapStringA
  10006F84: E9 DE 00 00 00     jmp         10007067
  10006F89: 83 F8 01           cmp         eax,1
  10006F8C: 0F 85 D3 00 00 00  jne         10007065
  10006F92: 39 7D 20           cmp         dword ptr [ebp+20h],edi
  10006F95: 75 08              jne         10006F9F
  10006F97: A1 60 C6 00 10     mov         eax,dword ptr ds:[1000C660h]
  10006F9C: 89 45 20           mov         dword ptr [ebp+20h],eax
  10006F9F: 57                 push        edi
  10006FA0: 57                 push        edi
  10006FA1: FF 75 14           push        dword ptr [ebp+14h]
  10006FA4: FF 75 10           push        dword ptr [ebp+10h]
  10006FA7: 8B 45 24           mov         eax,dword ptr [ebp+24h]
  10006FAA: F7 D8              neg         eax
  10006FAC: 1B C0              sbb         eax,eax
  10006FAE: 83 E0 08           and         eax,8
  10006FB1: 40                 inc         eax
  10006FB2: 50                 push        eax
  10006FB3: FF 75 20           push        dword ptr [ebp+20h]
  10006FB6: FF 15 1C 80 00 10  call        dword ptr ds:[1000801Ch]    ; KERNEL32.dll!MultiByteToWideChar
  10006FBC: 8B D8              mov         ebx,eax
  10006FBE: 89 5D E4           mov         dword ptr [ebp-1Ch],ebx
  10006FC1: 3B DF              cmp         ebx,edi
  10006FC3: 0F 84 9C 00 00 00  je          10007065
  10006FC9: 89 7D FC           mov         dword ptr [ebp-4],edi
  10006FCC: 8D 04 1B           lea         eax,[ebx+ebx]
  10006FCF: 83 C0 03           add         eax,3
  10006FD2: 24 FC              and         al,0FCh
  10006FD4: E8 57 CB FF FF     call        10003B30
  10006FD9: 89 65 E8           mov         dword ptr [ebp-18h],esp
  10006FDC: 8B C4              mov         eax,esp
  10006FDE: 89 45 DC           mov         dword ptr [ebp-24h],eax
  10006FE1: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10006FE5: EB 13              jmp         10006FFA
  10006FE7: 6A 01              push        1
  10006FE9: 58                 pop         eax
  10006FEA: C3                 ret
  10006FEB: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  10006FEE: 33 FF              xor         edi,edi
  10006FF0: 89 7D DC           mov         dword ptr [ebp-24h],edi
  10006FF3: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10006FF7: 8B 5D E4           mov         ebx,dword ptr [ebp-1Ch]
  10006FFA: 39 7D DC           cmp         dword ptr [ebp-24h],edi
  10006FFD: 74 66              je          10007065
  10006FFF: 53                 push        ebx
  10007000: FF 75 DC           push        dword ptr [ebp-24h]
  10007003: FF 75 14           push        dword ptr [ebp+14h]
  10007006: FF 75 10           push        dword ptr [ebp+10h]
  10007009: 6A 01              push        1
  1000700B: FF 75 20           push        dword ptr [ebp+20h]
  1000700E: FF 15 1C 80 00 10  call        dword ptr ds:[1000801Ch]    ; KERNEL32.dll!MultiByteToWideChar
  10007014: 85 C0              test        eax,eax
  10007016: 74 4D              je          10007065
  10007018: 57                 push        edi
  10007019: 57                 push        edi
  1000701A: 53                 push        ebx
  1000701B: FF 75 DC           push        dword ptr [ebp-24h]
  1000701E: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007021: FF 75 08           push        dword ptr [ebp+8]
  10007024: FF 15 D4 80 00 10  call        dword ptr ds:[100080D4h]    ; KERNEL32.dll!LCMapStringW
  1000702A: 8B F0              mov         esi,eax
  1000702C: 89 75 D8           mov         dword ptr [ebp-28h],esi
  1000702F: 3B F7              cmp         esi,edi
  10007031: 74 32              je          10007065
  10007033: F6 45 0D 04        test        byte ptr [ebp+0Dh],4
  10007037: 74 40              je          10007079
  10007039: 39 7D 1C           cmp         dword ptr [ebp+1Ch],edi
  1000703C: 0F 84 B2 00 00 00  je          100070F4
  10007042: 3B 75 1C           cmp         esi,dword ptr [ebp+1Ch]
  10007045: 7F 1E              jg          10007065
  10007047: FF 75 1C           push        dword ptr [ebp+1Ch]
  1000704A: FF 75 18           push        dword ptr [ebp+18h]
  1000704D: 53                 push        ebx
  1000704E: FF 75 DC           push        dword ptr [ebp-24h]
  10007051: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007054: FF 75 08           push        dword ptr [ebp+8]
  10007057: FF 15 D4 80 00 10  call        dword ptr ds:[100080D4h]    ; KERNEL32.dll!LCMapStringW
  1000705D: 85 C0              test        eax,eax
  1000705F: 0F 85 8F 00 00 00  jne         100070F4
  10007065: 33 C0              xor         eax,eax
  10007067: 8D 65 C8           lea         esp,[ebp-38h]
  1000706A: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000706D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007074: 5F                 pop         edi
  10007075: 5E                 pop         esi
  10007076: 5B                 pop         ebx
  10007077: C9                 leave
  10007078: C3                 ret
  10007079: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  10007080: 8D 04 36           lea         eax,[esi+esi]
  10007083: 83 C0 03           add         eax,3
  10007086: 24 FC              and         al,0FCh
  10007088: E8 A3 CA FF FF     call        10003B30
  1000708D: 89 65 E8           mov         dword ptr [ebp-18h],esp
  10007090: 8B DC              mov         ebx,esp
  10007092: 89 5D E0           mov         dword ptr [ebp-20h],ebx
  10007095: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10007099: EB 12              jmp         100070AD
  1000709B: 6A 01              push        1
  1000709D: 58                 pop         eax
  1000709E: C3                 ret
  1000709F: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  100070A2: 33 FF              xor         edi,edi
  100070A4: 33 DB              xor         ebx,ebx
  100070A6: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  100070AA: 8B 75 D8           mov         esi,dword ptr [ebp-28h]
  100070AD: 3B DF              cmp         ebx,edi
  100070AF: 74 B4              je          10007065
  100070B1: 56                 push        esi
  100070B2: 53                 push        ebx
  100070B3: FF 75 E4           push        dword ptr [ebp-1Ch]
  100070B6: FF 75 DC           push        dword ptr [ebp-24h]
  100070B9: FF 75 0C           push        dword ptr [ebp+0Ch]
  100070BC: FF 75 08           push        dword ptr [ebp+8]
  100070BF: FF 15 D4 80 00 10  call        dword ptr ds:[100080D4h]    ; KERNEL32.dll!LCMapStringW
  100070C5: 85 C0              test        eax,eax
  100070C7: 74 9C              je          10007065
  100070C9: 39 7D 1C           cmp         dword ptr [ebp+1Ch],edi
  100070CC: 57                 push        edi
  100070CD: 57                 push        edi
  100070CE: 75 04              jne         100070D4
  100070D0: 57                 push        edi
  100070D1: 57                 push        edi
  100070D2: EB 06              jmp         100070DA
  100070D4: FF 75 1C           push        dword ptr [ebp+1Ch]
  100070D7: FF 75 18           push        dword ptr [ebp+18h]
  100070DA: 56                 push        esi
  100070DB: 53                 push        ebx
  100070DC: 68 20 02 00 00     push        220h
  100070E1: FF 75 20           push        dword ptr [ebp+20h]
  100070E4: FF 15 A8 80 00 10  call        dword ptr ds:[100080A8h]    ; KERNEL32.dll!WideCharToMultiByte
  100070EA: 8B F0              mov         esi,eax
  100070EC: 3B F7              cmp         esi,edi
  100070EE: 0F 84 71 FF FF FF  je          10007065
  100070F4: 8B C6              mov         eax,esi
  100070F6: E9 6C FF FF FF     jmp         10007067
  100070FB: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  100070FF: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007103: 85 D2              test        edx,edx
  10007105: 56                 push        esi
  10007106: 8D 4A FF           lea         ecx,[edx-1]
  10007109: 74 0D              je          10007118
  1000710B: 80 38 00           cmp         byte ptr [eax],0
  1000710E: 74 08              je          10007118
  10007110: 40                 inc         eax
  10007111: 8B F1              mov         esi,ecx
  10007113: 49                 dec         ecx
  10007114: 85 F6              test        esi,esi
  10007116: 75 F3              jne         1000710B
  10007118: 80 38 00           cmp         byte ptr [eax],0
  1000711B: 5E                 pop         esi
  1000711C: 75 05              jne         10007123
  1000711E: 2B 44 24 04        sub         eax,dword ptr [esp+4]
  10007122: C3                 ret
  10007123: 8B C2              mov         eax,edx
  10007125: C3                 ret
  10007126: 55                 push        ebp
  10007127: 8B EC              mov         ebp,esp
  10007129: 6A FF              push        0FFFFFFFFh
  1000712B: 68 B0 84 00 10     push        100084B0h
  10007130: 68 34 50 00 10     push        10005034h
  10007135: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000713B: 50                 push        eax
  1000713C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10007143: 83 EC 18           sub         esp,18h
  10007146: 53                 push        ebx
  10007147: 56                 push        esi
  10007148: 57                 push        edi
  10007149: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000714C: A1 6C C6 00 10     mov         eax,dword ptr ds:[1000C66Ch]
  10007151: 33 DB              xor         ebx,ebx
  10007153: 3B C3              cmp         eax,ebx
  10007155: 75 3E              jne         10007195
  10007157: 8D 45 E4           lea         eax,[ebp-1Ch]
  1000715A: 50                 push        eax
  1000715B: 6A 01              push        1
  1000715D: 5E                 pop         esi
  1000715E: 56                 push        esi
  1000715F: 68 90 84 00 10     push        10008490h
  10007164: 56                 push        esi
  10007165: FF 15 DC 80 00 10  call        dword ptr ds:[100080DCh]    ; KERNEL32.dll!GetStringTypeW
  1000716B: 85 C0              test        eax,eax
  1000716D: 74 04              je          10007173
  1000716F: 8B C6              mov         eax,esi
  10007171: EB 1D              jmp         10007190
  10007173: 8D 45 E4           lea         eax,[ebp-1Ch]
  10007176: 50                 push        eax
  10007177: 56                 push        esi
  10007178: 68 8C 84 00 10     push        1000848Ch
  1000717D: 56                 push        esi
  1000717E: 53                 push        ebx
  1000717F: FF 15 D8 80 00 10  call        dword ptr ds:[100080D8h]    ; KERNEL32.dll!GetStringTypeA
  10007185: 85 C0              test        eax,eax
  10007187: 0F 84 CE 00 00 00  je          1000725B
  1000718D: 6A 02              push        2
  1000718F: 58                 pop         eax
  10007190: A3 6C C6 00 10     mov         dword ptr ds:[1000C66Ch],eax
  10007195: 83 F8 02           cmp         eax,2
  10007198: 75 24              jne         100071BE
  1000719A: 8B 45 1C           mov         eax,dword ptr [ebp+1Ch]
  1000719D: 3B C3              cmp         eax,ebx
  1000719F: 75 05              jne         100071A6
  100071A1: A1 50 C6 00 10     mov         eax,dword ptr ds:[1000C650h]
  100071A6: FF 75 14           push        dword ptr [ebp+14h]
  100071A9: FF 75 10           push        dword ptr [ebp+10h]
  100071AC: FF 75 0C           push        dword ptr [ebp+0Ch]
  100071AF: FF 75 08           push        dword ptr [ebp+8]
  100071B2: 50                 push        eax
  100071B3: FF 15 D8 80 00 10  call        dword ptr ds:[100080D8h]    ; KERNEL32.dll!GetStringTypeA
  100071B9: E9 9F 00 00 00     jmp         1000725D
  100071BE: 83 F8 01           cmp         eax,1
  100071C1: 0F 85 94 00 00 00  jne         1000725B
  100071C7: 39 5D 18           cmp         dword ptr [ebp+18h],ebx
  100071CA: 75 08              jne         100071D4
  100071CC: A1 60 C6 00 10     mov         eax,dword ptr ds:[1000C660h]
  100071D1: 89 45 18           mov         dword ptr [ebp+18h],eax
  100071D4: 53                 push        ebx
  100071D5: 53                 push        ebx
  100071D6: FF 75 10           push        dword ptr [ebp+10h]
  100071D9: FF 75 0C           push        dword ptr [ebp+0Ch]
  100071DC: 8B 45 20           mov         eax,dword ptr [ebp+20h]
  100071DF: F7 D8              neg         eax
  100071E1: 1B C0              sbb         eax,eax
  100071E3: 83 E0 08           and         eax,8
  100071E6: 40                 inc         eax
  100071E7: 50                 push        eax
  100071E8: FF 75 18           push        dword ptr [ebp+18h]
  100071EB: FF 15 1C 80 00 10  call        dword ptr ds:[1000801Ch]    ; KERNEL32.dll!MultiByteToWideChar
  100071F1: 89 45 E0           mov         dword ptr [ebp-20h],eax
  100071F4: 3B C3              cmp         eax,ebx
  100071F6: 74 63              je          1000725B
  100071F8: 89 5D FC           mov         dword ptr [ebp-4],ebx
  100071FB: 8D 3C 00           lea         edi,[eax+eax]
  100071FE: 8B C7              mov         eax,edi
  10007200: 83 C0 03           add         eax,3
  10007203: 24 FC              and         al,0FCh
  10007205: E8 26 C9 FF FF     call        10003B30
  1000720A: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000720D: 8B F4              mov         esi,esp
  1000720F: 89 75 DC           mov         dword ptr [ebp-24h],esi
  10007212: 57                 push        edi
  10007213: 53                 push        ebx
  10007214: 56                 push        esi
  10007215: E8 46 F0 FF FF     call        10006260
  1000721A: 83 C4 0C           add         esp,0Ch
  1000721D: EB 0B              jmp         1000722A
  1000721F: 6A 01              push        1
  10007221: 58                 pop         eax
  10007222: C3                 ret
  10007223: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  10007226: 33 DB              xor         ebx,ebx
  10007228: 33 F6              xor         esi,esi
  1000722A: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000722E: 3B F3              cmp         esi,ebx
  10007230: 74 29              je          1000725B
  10007232: FF 75 E0           push        dword ptr [ebp-20h]
  10007235: 56                 push        esi
  10007236: FF 75 10           push        dword ptr [ebp+10h]
  10007239: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000723C: 6A 01              push        1
  1000723E: FF 75 18           push        dword ptr [ebp+18h]
  10007241: FF 15 1C 80 00 10  call        dword ptr ds:[1000801Ch]    ; KERNEL32.dll!MultiByteToWideChar
  10007247: 3B C3              cmp         eax,ebx
  10007249: 74 10              je          1000725B
  1000724B: FF 75 14           push        dword ptr [ebp+14h]
  1000724E: 50                 push        eax
  1000724F: 56                 push        esi
  10007250: FF 75 08           push        dword ptr [ebp+8]
  10007253: FF 15 DC 80 00 10  call        dword ptr ds:[100080DCh]    ; KERNEL32.dll!GetStringTypeW
  10007259: EB 02              jmp         1000725D
  1000725B: 33 C0              xor         eax,eax
  1000725D: 8D 65 CC           lea         esp,[ebp-34h]
  10007260: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  10007263: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000726A: 5F                 pop         edi
  1000726B: 5E                 pop         esi
  1000726C: 5B                 pop         ebx
  1000726D: C9                 leave
  1000726E: C3                 ret
  1000726F: CC                 int         3
  10007270: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10007274: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10007278: F7 C2 03 00 00 00  test        edx,3
  1000727E: 75 3C              jne         100072BC
  10007280: 8B 02              mov         eax,dword ptr [edx]
  10007282: 3A 01              cmp         al,byte ptr [ecx]
  10007284: 75 2E              jne         100072B4
  10007286: 0A C0              or          al,al
  10007288: 74 26              je          100072B0
  1000728A: 3A 61 01           cmp         ah,byte ptr [ecx+1]
  1000728D: 75 25              jne         100072B4
  1000728F: 0A E4              or          ah,ah
  10007291: 74 1D              je          100072B0
  10007293: C1 E8 10           shr         eax,10h
  10007296: 3A 41 02           cmp         al,byte ptr [ecx+2]
  10007299: 75 19              jne         100072B4
  1000729B: 0A C0              or          al,al
  1000729D: 74 11              je          100072B0
  1000729F: 3A 61 03           cmp         ah,byte ptr [ecx+3]
  100072A2: 75 10              jne         100072B4
  100072A4: 83 C1 04           add         ecx,4
  100072A7: 83 C2 04           add         edx,4
  100072AA: 0A E4              or          ah,ah
  100072AC: 75 D2              jne         10007280
  100072AE: 8B FF              mov         edi,edi
  100072B0: 33 C0              xor         eax,eax
  100072B2: C3                 ret
  100072B3: 90                 nop
  100072B4: 1B C0              sbb         eax,eax
  100072B6: D1 E0              shl         eax,1
  100072B8: 40                 inc         eax
  100072B9: C3                 ret
  100072BA: 8B FF              mov         edi,edi
  100072BC: F7 C2 01 00 00 00  test        edx,1
  100072C2: 74 14              je          100072D8
  100072C4: 8A 02              mov         al,byte ptr [edx]
  100072C6: 42                 inc         edx
  100072C7: 3A 01              cmp         al,byte ptr [ecx]
  100072C9: 75 E9              jne         100072B4
  100072CB: 41                 inc         ecx
  100072CC: 0A C0              or          al,al
  100072CE: 74 E0              je          100072B0
  100072D0: F7 C2 02 00 00 00  test        edx,2
  100072D6: 74 A8              je          10007280
  100072D8: 66 8B 02           mov         ax,word ptr [edx]
  100072DB: 83 C2 02           add         edx,2
  100072DE: 3A 01              cmp         al,byte ptr [ecx]
  100072E0: 75 D2              jne         100072B4
  100072E2: 0A C0              or          al,al
  100072E4: 74 CA              je          100072B0
  100072E6: 3A 61 01           cmp         ah,byte ptr [ecx+1]
  100072E9: 75 C9              jne         100072B4
  100072EB: 0A E4              or          ah,ah
  100072ED: 74 C1              je          100072B0
  100072EF: 83 C1 02           add         ecx,2
  100072F2: EB 8C              jmp         10007280
  100072F4: CC                 int         3
  100072F5: CC                 int         3
  100072F6: CC                 int         3
  100072F7: CC                 int         3
  100072F8: CC                 int         3
  100072F9: CC                 int         3
  100072FA: CC                 int         3
  100072FB: CC                 int         3
  100072FC: CC                 int         3
  100072FD: CC                 int         3
  100072FE: CC                 int         3
  100072FF: CC                 int         3
  10007300: 55                 push        ebp
  10007301: 8B EC              mov         ebp,esp
  10007303: 56                 push        esi
  10007304: 33 C0              xor         eax,eax
  10007306: 50                 push        eax
  10007307: 50                 push        eax
  10007308: 50                 push        eax
  10007309: 50                 push        eax
  1000730A: 50                 push        eax
  1000730B: 50                 push        eax
  1000730C: 50                 push        eax
  1000730D: 50                 push        eax
  1000730E: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  10007311: 8D 49 00           lea         ecx,[ecx]
  10007314: 8A 02              mov         al,byte ptr [edx]
  10007316: 0A C0              or          al,al
  10007318: 74 07              je          10007321
  1000731A: 42                 inc         edx
  1000731B: 0F AB 04 24        bts         dword ptr [esp],eax
  1000731F: EB F3              jmp         10007314
  10007321: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10007324: 83 C9 FF           or          ecx,0FFFFFFFFh
  10007327: 90                 nop
  10007328: 41                 inc         ecx
  10007329: 8A 06              mov         al,byte ptr [esi]
  1000732B: 0A C0              or          al,al
  1000732D: 74 07              je          10007336
  1000732F: 46                 inc         esi
  10007330: 0F A3 04 24        bt          dword ptr [esp],eax
  10007334: 73 F2              jae         10007328
  10007336: 8B C1              mov         eax,ecx
  10007338: 83 C4 20           add         esp,20h
  1000733B: 5E                 pop         esi
  1000733C: C9                 leave
  1000733D: C3                 ret
  1000733E: CC                 int         3
  1000733F: CC                 int         3
  10007340: 55                 push        ebp
  10007341: 8B EC              mov         ebp,esp
  10007343: 56                 push        esi
  10007344: 33 C0              xor         eax,eax
  10007346: 50                 push        eax
  10007347: 50                 push        eax
  10007348: 50                 push        eax
  10007349: 50                 push        eax
  1000734A: 50                 push        eax
  1000734B: 50                 push        eax
  1000734C: 50                 push        eax
  1000734D: 50                 push        eax
  1000734E: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  10007351: 8D 49 00           lea         ecx,[ecx]
  10007354: 8A 02              mov         al,byte ptr [edx]
  10007356: 0A C0              or          al,al
  10007358: 74 07              je          10007361
  1000735A: 42                 inc         edx
  1000735B: 0F AB 04 24        bts         dword ptr [esp],eax
  1000735F: EB F3              jmp         10007354
  10007361: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10007364: 8A 06              mov         al,byte ptr [esi]
  10007366: 0A C0              or          al,al
  10007368: 74 0A              je          10007374
  1000736A: 46                 inc         esi
  1000736B: 0F A3 04 24        bt          dword ptr [esp],eax
  1000736F: 73 F3              jae         10007364
  10007371: 8D 46 FF           lea         eax,[esi-1]
  10007374: 83 C4 20           add         esp,20h
  10007377: 5E                 pop         esi
  10007378: C9                 leave
  10007379: C3                 ret
  1000737A: CC                 int         3
  1000737B: CC                 int         3
  1000737C: CC                 int         3
  1000737D: CC                 int         3
  1000737E: CC                 int         3
  1000737F: CC                 int         3
  10007380: 55                 push        ebp
  10007381: 8B EC              mov         ebp,esp
  10007383: 57                 push        edi
  10007384: 56                 push        esi
  10007385: 53                 push        ebx
  10007386: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10007389: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000738C: 8D 05 48 C6 00 10  lea         eax,ds:[1000C648h]
  10007392: 83 78 08 00        cmp         dword ptr [eax+8],0
  10007396: 75 3B              jne         100073D3
  10007398: B0 FF              mov         al,0FFh
  1000739A: 8B FF              mov         edi,edi
  1000739C: 0A C0              or          al,al
  1000739E: 74 2E              je          100073CE
  100073A0: 8A 06              mov         al,byte ptr [esi]
  100073A2: 46                 inc         esi
  100073A3: 8A 27              mov         ah,byte ptr [edi]
  100073A5: 47                 inc         edi
  100073A6: 38 C4              cmp         ah,al
  100073A8: 74 F2              je          1000739C
  100073AA: 2C 41              sub         al,41h
  100073AC: 3C 1A              cmp         al,1Ah
  100073AE: 1A C9              sbb         cl,cl
  100073B0: 80 E1 20           and         cl,20h
  100073B3: 02 C1              add         al,cl
  100073B5: 04 41              add         al,41h
  100073B7: 86 E0              xchg        ah,al
  100073B9: 2C 41              sub         al,41h
  100073BB: 3C 1A              cmp         al,1Ah
  100073BD: 1A C9              sbb         cl,cl
  100073BF: 80 E1 20           and         cl,20h
  100073C2: 02 C1              add         al,cl
  100073C4: 04 41              add         al,41h
  100073C6: 38 E0              cmp         al,ah
  100073C8: 74 D2              je          1000739C
  100073CA: 1A C0              sbb         al,al
  100073CC: 1C FF              sbb         al,0FFh
  100073CE: 0F BE C0           movsx       eax,al
  100073D1: EB 78              jmp         1000744B
  100073D3: F0 FF 05 BC C7 00  lock inc    dword ptr ds:[1000C7BCh]
            10
  100073DA: 83 3D B8 C7 00 10  cmp         dword ptr ds:[1000C7B8h],0
            00
  100073E1: 7F 04              jg          100073E7
  100073E3: 6A 00              push        0
  100073E5: EB 15              jmp         100073FC
  100073E7: F0 FF 0D BC C7 00  lock dec    dword ptr ds:[1000C7BCh]
            10
  100073EE: 6A 13              push        13h
  100073F0: E8 D0 DA FF FF     call        10004EC5
  100073F5: C7 04 24 01 00 00  mov         dword ptr [esp],1
            00
  100073FC: B8 FF 00 00 00     mov         eax,0FFh
  10007401: 33 DB              xor         ebx,ebx
  10007403: 90                 nop
  10007404: 0A C0              or          al,al
  10007406: 74 27              je          1000742F
  10007408: 8A 06              mov         al,byte ptr [esi]
  1000740A: 46                 inc         esi
  1000740B: 8A 1F              mov         bl,byte ptr [edi]
  1000740D: 47                 inc         edi
  1000740E: 38 D8              cmp         al,bl
  10007410: 74 F2              je          10007404
  10007412: 50                 push        eax
  10007413: 53                 push        ebx
  10007414: E8 2C 02 00 00     call        10007645
  10007419: 8B D8              mov         ebx,eax
  1000741B: 83 C4 04           add         esp,4
  1000741E: E8 22 02 00 00     call        10007645
  10007423: 83 C4 04           add         esp,4
  10007426: 38 C3              cmp         bl,al
  10007428: 74 DA              je          10007404
  1000742A: 1B C0              sbb         eax,eax
  1000742C: 83 D8 FF           sbb         eax,0FFFFFFFFh
  1000742F: 8B D8              mov         ebx,eax
  10007431: 58                 pop         eax
  10007432: 0B C0              or          eax,eax
  10007434: 75 09              jne         1000743F
  10007436: F0 FF 0D BC C7 00  lock dec    dword ptr ds:[1000C7BCh]
            10
  1000743D: EB 0A              jmp         10007449
  1000743F: 6A 13              push        13h
  10007441: E8 E0 DA FF FF     call        10004F26
  10007446: 83 C4 04           add         esp,4
  10007449: 8B C3              mov         eax,ebx
  1000744B: 5B                 pop         ebx
  1000744C: 5E                 pop         esi
  1000744D: 5F                 pop         edi
  1000744E: C9                 leave
  1000744F: C3                 ret
  10007450: 55                 push        ebp
  10007451: 8B EC              mov         ebp,esp
  10007453: 57                 push        edi
  10007454: 56                 push        esi
  10007455: 53                 push        ebx
  10007456: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10007459: 0B C9              or          ecx,ecx
  1000745B: 0F 84 E9 00 00 00  je          1000754A
  10007461: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10007464: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  10007467: 8D 05 48 C6 00 10  lea         eax,ds:[1000C648h]
  1000746D: 83 78 08 00        cmp         dword ptr [eax+8],0
  10007471: 75 4E              jne         100074C1
  10007473: B7 41              mov         bh,41h
  10007475: B3 5A              mov         bl,5Ah
  10007477: B6 20              mov         dh,20h
  10007479: 8D 49 00           lea         ecx,[ecx]
  1000747C: 8A 26              mov         ah,byte ptr [esi]
  1000747E: 0A E4              or          ah,ah
  10007480: 8A 07              mov         al,byte ptr [edi]
  10007482: 74 21              je          100074A5
  10007484: 0A C0              or          al,al
  10007486: 74 1D              je          100074A5
  10007488: 46                 inc         esi
  10007489: 47                 inc         edi
  1000748A: 38 FC              cmp         ah,bh
  1000748C: 72 06              jb          10007494
  1000748E: 38 DC              cmp         ah,bl
  10007490: 77 02              ja          10007494
  10007492: 02 E6              add         ah,dh
  10007494: 38 F8              cmp         al,bh
  10007496: 72 06              jb          1000749E
  10007498: 38 D8              cmp         al,bl
  1000749A: 77 02              ja          1000749E
  1000749C: 02 C6              add         al,dh
  1000749E: 38 C4              cmp         ah,al
  100074A0: 75 0D              jne         100074AF
  100074A2: 49                 dec         ecx
  100074A3: 75 D7              jne         1000747C
  100074A5: 33 C9              xor         ecx,ecx
  100074A7: 38 C4              cmp         ah,al
  100074A9: 0F 84 9B 00 00 00  je          1000754A
  100074AF: B9 FF FF FF FF     mov         ecx,0FFFFFFFFh
  100074B4: 0F 82 90 00 00 00  jb          1000754A
  100074BA: F7 D9              neg         ecx
  100074BC: E9 89 00 00 00     jmp         1000754A
  100074C1: F0 FF 05 BC C7 00  lock inc    dword ptr ds:[1000C7BCh]
            10
  100074C8: 83 3D B8 C7 00 10  cmp         dword ptr ds:[1000C7B8h],0
            00
  100074CF: 7F 04              jg          100074D5
  100074D1: 6A 00              push        0
  100074D3: EB 19              jmp         100074EE
  100074D5: F0 FF 0D BC C7 00  lock dec    dword ptr ds:[1000C7BCh]
            10
  100074DC: 8B D9              mov         ebx,ecx
  100074DE: 6A 13              push        13h
  100074E0: E8 E0 D9 FF FF     call        10004EC5
  100074E5: C7 04 24 01 00 00  mov         dword ptr [esp],1
            00
  100074EC: 8B CB              mov         ecx,ebx
  100074EE: 33 C0              xor         eax,eax
  100074F0: 33 DB              xor         ebx,ebx
  100074F2: 8B FF              mov         edi,edi
  100074F4: 8A 06              mov         al,byte ptr [esi]
  100074F6: 0B C0              or          eax,eax
  100074F8: 8A 1F              mov         bl,byte ptr [edi]
  100074FA: 74 23              je          1000751F
  100074FC: 0B DB              or          ebx,ebx
  100074FE: 74 1F              je          1000751F
  10007500: 46                 inc         esi
  10007501: 47                 inc         edi
  10007502: 51                 push        ecx
  10007503: 50                 push        eax
  10007504: 53                 push        ebx
  10007505: E8 3B 01 00 00     call        10007645
  1000750A: 8B D8              mov         ebx,eax
  1000750C: 83 C4 04           add         esp,4
  1000750F: E8 31 01 00 00     call        10007645
  10007514: 83 C4 04           add         esp,4
  10007517: 59                 pop         ecx
  10007518: 3B C3              cmp         eax,ebx
  1000751A: 75 09              jne         10007525
  1000751C: 49                 dec         ecx
  1000751D: 75 D5              jne         100074F4
  1000751F: 33 C9              xor         ecx,ecx
  10007521: 3B C3              cmp         eax,ebx
  10007523: 74 09              je          1000752E
  10007525: B9 FF FF FF FF     mov         ecx,0FFFFFFFFh
  1000752A: 72 02              jb          1000752E
  1000752C: F7 D9              neg         ecx
  1000752E: 58                 pop         eax
  1000752F: 0B C0              or          eax,eax
  10007531: 75 09              jne         1000753C
  10007533: F0 FF 0D BC C7 00  lock dec    dword ptr ds:[1000C7BCh]
            10
  1000753A: EB 0E              jmp         1000754A
  1000753C: 8B D9              mov         ebx,ecx
  1000753E: 6A 13              push        13h
  10007540: E8 E1 D9 FF FF     call        10004F26
  10007545: 83 C4 04           add         esp,4
  10007548: 8B CB              mov         ecx,ebx
  1000754A: 8B C1              mov         eax,ecx
  1000754C: 5B                 pop         ebx
  1000754D: 5E                 pop         esi
  1000754E: 5F                 pop         edi
  1000754F: C9                 leave
  10007550: C3                 ret
  10007551: CC                 int         3
  10007552: CC                 int         3
  10007553: CC                 int         3
  10007554: CC                 int         3
  10007555: CC                 int         3
  10007556: CC                 int         3
  10007557: CC                 int         3
  10007558: CC                 int         3
  10007559: CC                 int         3
  1000755A: CC                 int         3
  1000755B: CC                 int         3
  1000755C: CC                 int         3
  1000755D: CC                 int         3
  1000755E: CC                 int         3
  1000755F: CC                 int         3
  10007560: 53                 push        ebx
  10007561: 56                 push        esi
  10007562: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10007566: 0B C0              or          eax,eax
  10007568: 75 18              jne         10007582
  1000756A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000756E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007572: 33 D2              xor         edx,edx
  10007574: F7 F1              div         eax,ecx
  10007576: 8B D8              mov         ebx,eax
  10007578: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000757C: F7 F1              div         eax,ecx
  1000757E: 8B D3              mov         edx,ebx
  10007580: EB 41              jmp         100075C3
  10007582: 8B C8              mov         ecx,eax
  10007584: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  10007588: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000758C: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007590: D1 E9              shr         ecx,1
  10007592: D1 DB              rcr         ebx,1
  10007594: D1 EA              shr         edx,1
  10007596: D1 D8              rcr         eax,1
  10007598: 0B C9              or          ecx,ecx
  1000759A: 75 F4              jne         10007590
  1000759C: F7 F3              div         eax,ebx
  1000759E: 8B F0              mov         esi,eax
  100075A0: F7 64 24 18        mul         eax,dword ptr [esp+18h]
  100075A4: 8B C8              mov         ecx,eax
  100075A6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100075AA: F7 E6              mul         eax,esi
  100075AC: 03 D1              add         edx,ecx
  100075AE: 72 0E              jb          100075BE
  100075B0: 3B 54 24 10        cmp         edx,dword ptr [esp+10h]
  100075B4: 77 08              ja          100075BE
  100075B6: 72 07              jb          100075BF
  100075B8: 3B 44 24 0C        cmp         eax,dword ptr [esp+0Ch]
  100075BC: 76 01              jbe         100075BF
  100075BE: 4E                 dec         esi
  100075BF: 33 D2              xor         edx,edx
  100075C1: 8B C6              mov         eax,esi
  100075C3: 5E                 pop         esi
  100075C4: 5B                 pop         ebx
  100075C5: C2 10 00           ret         10h
  100075C8: CC                 int         3
  100075C9: CC                 int         3
  100075CA: CC                 int         3
  100075CB: CC                 int         3
  100075CC: CC                 int         3
  100075CD: CC                 int         3
  100075CE: CC                 int         3
  100075CF: CC                 int         3
  100075D0: 53                 push        ebx
  100075D1: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100075D5: 0B C0              or          eax,eax
  100075D7: 75 18              jne         100075F1
  100075D9: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100075DD: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100075E1: 33 D2              xor         edx,edx
  100075E3: F7 F1              div         eax,ecx
  100075E5: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100075E9: F7 F1              div         eax,ecx
  100075EB: 8B C2              mov         eax,edx
  100075ED: 33 D2              xor         edx,edx
  100075EF: EB 50              jmp         10007641
  100075F1: 8B C8              mov         ecx,eax
  100075F3: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  100075F7: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  100075FB: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100075FF: D1 E9              shr         ecx,1
  10007601: D1 DB              rcr         ebx,1
  10007603: D1 EA              shr         edx,1
  10007605: D1 D8              rcr         eax,1
  10007607: 0B C9              or          ecx,ecx
  10007609: 75 F4              jne         100075FF
  1000760B: F7 F3              div         eax,ebx
  1000760D: 8B C8              mov         ecx,eax
  1000760F: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  10007613: 91                 xchg        eax,ecx
  10007614: F7 64 24 10        mul         eax,dword ptr [esp+10h]
  10007618: 03 D1              add         edx,ecx
  1000761A: 72 0E              jb          1000762A
  1000761C: 3B 54 24 0C        cmp         edx,dword ptr [esp+0Ch]
  10007620: 77 08              ja          1000762A
  10007622: 72 0E              jb          10007632
  10007624: 3B 44 24 08        cmp         eax,dword ptr [esp+8]
  10007628: 76 08              jbe         10007632
  1000762A: 2B 44 24 10        sub         eax,dword ptr [esp+10h]
  1000762E: 1B 54 24 14        sbb         edx,dword ptr [esp+14h]
  10007632: 2B 44 24 08        sub         eax,dword ptr [esp+8]
  10007636: 1B 54 24 0C        sbb         edx,dword ptr [esp+0Ch]
  1000763A: F7 DA              neg         edx
  1000763C: F7 D8              neg         eax
  1000763E: 83 DA 00           sbb         edx,0
  10007641: 5B                 pop         ebx
  10007642: C2 10 00           ret         10h
  10007645: 55                 push        ebp
  10007646: 8B EC              mov         ebp,esp
  10007648: 51                 push        ecx
  10007649: 83 3D 50 C6 00 10  cmp         dword ptr ds:[1000C650h],0
            00
  10007650: 53                 push        ebx
  10007651: 56                 push        esi
  10007652: 57                 push        edi
  10007653: 75 1D              jne         10007672
  10007655: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007658: 83 F8 41           cmp         eax,41h
  1000765B: 0F 8C AA 00 00 00  jl          1000770B
  10007661: 83 F8 5A           cmp         eax,5Ah
  10007664: 0F 8F A1 00 00 00  jg          1000770B
  1000766A: 83 C0 20           add         eax,20h
  1000766D: E9 99 00 00 00     jmp         1000770B
  10007672: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10007675: BF 00 01 00 00     mov         edi,100h
  1000767A: 6A 01              push        1
  1000767C: 3B DF              cmp         ebx,edi
  1000767E: 5E                 pop         esi
  1000767F: 7D 25              jge         100076A6
  10007681: 39 35 64 B7 00 10  cmp         dword ptr ds:[1000B764h],esi
  10007687: 7E 0B              jle         10007694
  10007689: 56                 push        esi
  1000768A: 53                 push        ebx
  1000768B: E8 D2 F7 FF FF     call        10006E62
  10007690: 59                 pop         ecx
  10007691: 59                 pop         ecx
  10007692: EB 0A              jmp         1000769E
  10007694: A1 58 B5 00 10     mov         eax,dword ptr ds:[1000B558h]
  10007699: 8A 04 58           mov         al,byte ptr [eax+ebx*2]
  1000769C: 23 C6              and         eax,esi
  1000769E: 85 C0              test        eax,eax
  100076A0: 75 04              jne         100076A6
  100076A2: 8B C3              mov         eax,ebx
  100076A4: EB 65              jmp         1000770B
  100076A6: 8B 15 58 B5 00 10  mov         edx,dword ptr ds:[1000B558h]
  100076AC: 8B C3              mov         eax,ebx
  100076AE: C1 F8 08           sar         eax,8
  100076B1: 0F B6 C8           movzx       ecx,al
  100076B4: F6 44 4A 01 80     test        byte ptr [edx+ecx*2+1],80h
  100076B9: 74 0F              je          100076CA
  100076BB: 80 65 0A 00        and         byte ptr [ebp+0Ah],0
  100076BF: 6A 02              push        2
  100076C1: 88 45 08           mov         byte ptr [ebp+8],al
  100076C4: 88 5D 09           mov         byte ptr [ebp+9],bl
  100076C7: 58                 pop         eax
  100076C8: EB 09              jmp         100076D3
  100076CA: 80 65 09 00        and         byte ptr [ebp+9],0
  100076CE: 88 5D 08           mov         byte ptr [ebp+8],bl
  100076D1: 8B C6              mov         eax,esi
  100076D3: 56                 push        esi
  100076D4: 6A 00              push        0
  100076D6: 8D 4D FC           lea         ecx,[ebp-4]
  100076D9: 6A 03              push        3
  100076DB: 51                 push        ecx
  100076DC: 50                 push        eax
  100076DD: 8D 45 08           lea         eax,[ebp+8]
  100076E0: 50                 push        eax
  100076E1: 57                 push        edi
  100076E2: FF 35 50 C6 00 10  push        dword ptr ds:[1000C650h]
  100076E8: E8 EA F7 FF FF     call        10006ED7
  100076ED: 83 C4 20           add         esp,20h
  100076F0: 85 C0              test        eax,eax
  100076F2: 74 AE              je          100076A2
  100076F4: 3B C6              cmp         eax,esi
  100076F6: 75 06              jne         100076FE
  100076F8: 0F B6 45 FC        movzx       eax,byte ptr [ebp-4]
  100076FC: EB 0D              jmp         1000770B
  100076FE: 0F B6 45 FD        movzx       eax,byte ptr [ebp-3]
  10007702: 0F B6 4D FC        movzx       ecx,byte ptr [ebp-4]
  10007706: C1 E0 08           shl         eax,8
  10007709: 0B C1              or          eax,ecx
  1000770B: 5F                 pop         edi
  1000770C: 5E                 pop         esi
  1000770D: 5B                 pop         ebx
  1000770E: C9                 leave
  1000770F: C3                 ret
  10007710: FF 25 6C 80 00 10  jmp         dword ptr ds:[1000806Ch]    ; KERNEL32.dll!RtlUnwind

SECTION HEADER #2
  .rdata name
     D5D virtual size
    8000 virtual address (10008000 to 10008D5C)
    1000 size of raw data
    8000 file pointer to raw data (00008000 to 00008FFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

  Section contains the following exports for sonypvi2.dll

    00000000 characteristics
    3F0181F9 time date stamp Tue Jul  1 06:43:37 2003
        0.00 version
           1 ordinal base
          21 number of functions
          21 number of names

    ordinal hint RVA      name

          1    0 00003100 dvrCheckEjectRequire
          2    1 00002F80 dvrClose
          3    2 00003760 dvrDeviceBusy
          4    3 00003790 dvrGetDeviceInfo
          5    4 00003480 dvrGetLastSense
          6    5 000033F0 dvrGetMediaCopyright
          7    6 00003430 dvrGetSectorCopyright
          8    7 00003720 dvrGetVolInfo
          9    8 00003660 dvrGetWritedSectorforINC
         10    9 000036A0 dvrGetWritedSectorforROW
         11    A 00002FF0 dvrMediaEject
         12    B 000031C0 dvrMediaFormatBlank
         13    C 00003140 dvrMediaFormatR
         14    D 000030C0 dvrMediaLock
         15    E 00003020 dvrMediaStatus
         16    F 00002D30 dvrOpen
         17   10 00002D50 dvrOpenEx
         18   11 00003220 dvrRead
         19   12 00003080 dvrTestUnit
         20   13 000036E0 dvrTmpFormatInfo
         21   14 000032F0 dvrWrite

  Section contains the following imports:

    KERNEL32.dll
              10008000 Import Address Table
              10008648 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  2A2 TlsAlloc
                   5C DeviceIoControl
                  296 Sleep
                  218 ReadFile
                  175 GetVersionExA
                  26A SetFilePointer
                  2DF WriteFile
                  1E4 MultiByteToWideChar
                   1B CloseHandle
                   34 CreateFileA
                  19F HeapFree
                  199 HeapAlloc
                   CA GetCommandLineA
                  174 GetVersion
                  126 GetModuleHandleA
                  124 GetModuleFileNameA
                  109 GetEnvironmentVariableA
                  19D HeapDestroy
                  19B HeapCreate
                  2BF VirtualFree
                  2BB VirtualAlloc
                  1A2 HeapReAlloc
                  1AA InitializeCriticalSection
                   55 DeleteCriticalSection
                   66 EnterCriticalSection
                  1C1 LeaveCriticalSection
                   7D ExitProcess
                  22F RtlUnwind
                  29E TerminateProcess
                   F7 GetCurrentProcess
                   FA GetCurrentThreadId
                  2A5 TlsSetValue
                  11A GetLastError
                  2A3 TlsFree
                  271 SetLastError
                  2A4 TlsGetValue
                  26D SetHandleCount
                  152 GetStdHandle
                  115 GetFileType
                  150 GetStartupInfoA
                   B2 FreeEnvironmentStringsA
                   B3 FreeEnvironmentStringsW
                  2D2 WideCharToMultiByte
                  106 GetEnvironmentStrings
                  108 GetEnvironmentStringsW
                   BF GetCPInfo
                   B9 GetACP
                  131 GetOEMCP
                  13E GetProcAddress
                  1C2 LoadLibraryA
                  1AD InterlockedDecrement
                  1B0 InterlockedIncrement
                  1BF LCMapStringA
                  1C0 LCMapStringW
                  153 GetStringTypeA
                  156 GetStringTypeW

SECTION HEADER #3
   .data name
    3B44 virtual size
    9000 virtual address (10009000 to 1000CB43)
    3000 size of raw data
    9000 file pointer to raw data (00009000 to 0000BFFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
C0000040 flags
         Initialized Data
         Read Write

SECTION HEADER #4
   .rsrc name
     3F8 virtual size
    D000 virtual address (1000D000 to 1000D3F7)
    1000 size of raw data
    C000 file pointer to raw data (0000C000 to 0000CFFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

SECTION HEADER #5
  .reloc name
     D2C virtual size
    E000 virtual address (1000E000 to 1000ED2B)
    1000 size of raw data
    D000 file pointer to raw data (0000D000 to 0000DFFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
42000040 flags
         Initialized Data
         Discardable
         Read Only

  Summary

        4000 .data
        1000 .rdata
        1000 .reloc
        1000 .rsrc
        7000 .text
