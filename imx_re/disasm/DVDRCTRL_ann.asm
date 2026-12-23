Microsoft (R) COFF/PE Dumper Version 14.42.34435.0
Copyright (C) Microsoft Corporation.  All rights reserved.


Dump of file C:\Users\speak\.gemini\antigravity\scratch\xp_extract\Program Files\PIXELA\ImageMixer\DVDRCTRL.dll

PE signature found

File Type: DLL

FILE HEADER VALUES
             14C machine (x86)
               5 number of sections
        3EFF9228 time date stamp Sun Jun 29 19:28:08 2003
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
           18000 size of code
           13000 size of initialized data
               0 size of uninitialized data
            8493 entry point (10008493)
            1000 base of code
           19000 base of data
        10000000 image base (10000000 to 1002BFFF)
            1000 section alignment
            1000 file alignment
            4.00 operating system version
            0.00 image version
            4.00 subsystem version
               0 Win32 version
           2C000 size of image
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
           1D390 [     120] RVA [size] of Export Directory
           1C0E8 [      8C] RVA [size] of Import Directory
           26000 [    21F8] RVA [size] of Resource Directory
               0 [       0] RVA [size] of Exception Directory
               0 [       0] RVA [size] of Certificates Directory
           29000 [    1BB0] RVA [size] of Base Relocation Directory
               0 [       0] RVA [size] of Debug Directory
               0 [       0] RVA [size] of Architecture Directory
               0 [       0] RVA [size] of Global Pointer Directory
               0 [       0] RVA [size] of Thread Storage Directory
               0 [       0] RVA [size] of Load Configuration Directory
               0 [       0] RVA [size] of Bound Import Directory
           19000 [     380] RVA [size] of Import Address Table Directory
               0 [       0] RVA [size] of Delay Import Directory
               0 [       0] RVA [size] of COM Descriptor Directory
               0 [       0] RVA [size] of Reserved Directory


SECTION HEADER #1
   .text name
   17452 virtual size
    1000 virtual address (10001000 to 10018451)
   18000 size of raw data
    1000 file pointer to raw data (00001000 to 00018FFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
60000020 flags
         Code
         Execute Read

  10001000: 6A FF              push        0FFFFFFFFh
  10001002: 68 68 7F 01 10     push        10017F68h
  10001007: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000100D: 50                 push        eax
  1000100E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10001015: 51                 push        ecx
  10001016: 56                 push        esi
  10001017: 8B F1              mov         esi,ecx
  10001019: 57                 push        edi
  1000101A: 89 74 24 08        mov         dword ptr [esp+8],esi
  1000101E: E8 2D 40 00 00     call        10005050
  10001023: 8D 7E 04           lea         edi,[esi+4]
  10001026: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1000102E: 8B CF              mov         ecx,edi
  10001030: E8 9B 5B 00 00     call        10006BD0
  10001035: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10001039: C7 07 8C 93 01 10  mov         dword ptr [edi],1001938Ch
  1000103F: C7 06 80 93 01 10  mov         dword ptr [esi],10019380h
  10001045: 8B C6              mov         eax,esi
  10001047: 5F                 pop         edi
  10001048: 5E                 pop         esi
  10001049: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10001050: 83 C4 10           add         esp,10h
  10001053: C3                 ret
  10001054: 90                 nop
  10001055: 90                 nop
  10001056: 90                 nop
  10001057: 90                 nop
  10001058: 90                 nop
  10001059: 90                 nop
  1000105A: 90                 nop
  1000105B: 90                 nop
  1000105C: 90                 nop
  1000105D: 90                 nop
  1000105E: 90                 nop
  1000105F: 90                 nop
  10001060: 56                 push        esi
  10001061: 8B F1              mov         esi,ecx
  10001063: E8 18 00 00 00     call        10001080
  10001068: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000106D: 74 09              je          10001078
  1000106F: 56                 push        esi
  10001070: E8 1F 0B 01 00     call        10011B94
  10001075: 83 C4 04           add         esp,4
  10001078: 8B C6              mov         eax,esi
  1000107A: 5E                 pop         esi
  1000107B: C2 04 00           ret         4
  1000107E: 90                 nop
  1000107F: 90                 nop
  10001080: 6A FF              push        0FFFFFFFFh
  10001082: 68 88 7F 01 10     push        10017F88h
  10001087: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000108D: 50                 push        eax
  1000108E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10001095: 51                 push        ecx
  10001096: 56                 push        esi
  10001097: 8B F1              mov         esi,ecx
  10001099: 89 74 24 04        mov         dword ptr [esp+4],esi
  1000109D: 8D 46 04           lea         eax,[esi+4]
  100010A0: C7 06 80 93 01 10  mov         dword ptr [esi],10019380h
  100010A6: C7 00 8C 93 01 10  mov         dword ptr [eax],1001938Ch
  100010AC: F7 D9              neg         ecx
  100010AE: 1B C9              sbb         ecx,ecx
  100010B0: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  100010B8: 23 C8              and         ecx,eax
  100010BA: E8 41 5B 00 00     call        10006C00
  100010BF: 8B CE              mov         ecx,esi
  100010C1: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  100010C9: E8 82 40 00 00     call        10005150
  100010CE: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100010D2: 5E                 pop         esi
  100010D3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100010DA: 83 C4 10           add         esp,10h
  100010DD: C3                 ret
  100010DE: 90                 nop
  100010DF: 90                 nop
  100010E0: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  100010E4: 53                 push        ebx
  100010E5: 56                 push        esi
  100010E6: 8A 5C 24 14        mov         bl,byte ptr [esp+14h]
  100010EA: 57                 push        edi
  100010EB: B9 0E 00 00 00     mov         ecx,0Eh
  100010F0: 33 C0              xor         eax,eax
  100010F2: 8B FA              mov         edi,edx
  100010F4: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  100010F8: 80 FB 08           cmp         bl,8
  100010FB: F3 AB              rep stos    dword ptr es:[edi]
  100010FD: AA                 stos        byte ptr es:[edi]
  100010FE: 75 1C              jne         1000111C
  10001100: 85 F6              test        esi,esi
  10001102: 74 18              je          1000111C
  10001104: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  10001108: 55                 push        ebp
  10001109: 8B E9              mov         ebp,ecx
  1000110B: 33 C0              xor         eax,eax
  1000110D: 8B FE              mov         edi,esi
  1000110F: C1 E9 02           shr         ecx,2
  10001112: F3 AB              rep stos    dword ptr es:[edi]
  10001114: 8B CD              mov         ecx,ebp
  10001116: 5D                 pop         ebp
  10001117: 83 E1 03           and         ecx,3
  1000111A: F3 AA              rep stos    byte ptr es:[edi]
  1000111C: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10001120: 8A 4C 24 24        mov         cl,byte ptr [esp+24h]
  10001124: 89 42 10           mov         dword ptr [edx+10h],eax
  10001127: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000112B: 89 72 14           mov         dword ptr [edx+14h],esi
  1000112E: 5F                 pop         edi
  1000112F: 88 5A 01           mov         byte ptr [edx+1],bl
  10001132: 5E                 pop         esi
  10001133: 85 C0              test        eax,eax
  10001135: C6 02 02           mov         byte ptr [edx],2
  10001138: 88 4A 18           mov         byte ptr [edx+18h],cl
  1000113B: 5B                 pop         ebx
  1000113C: 74 17              je          10001155
  1000113E: 8A 48 01           mov         cl,byte ptr [eax+1]
  10001141: 88 4A 05           mov         byte ptr [edx+5],cl
  10001144: 8A 48 02           mov         cl,byte ptr [eax+2]
  10001147: 88 4A 06           mov         byte ptr [edx+6],cl
  1000114A: 8A 48 03           mov         cl,byte ptr [eax+3]
  1000114D: 88 4A 07           mov         byte ptr [edx+7],cl
  10001150: 8A 00              mov         al,byte ptr [eax]
  10001152: 88 42 08           mov         byte ptr [edx+8],al
  10001155: C2 18 00           ret         18h
  10001158: 90                 nop
  10001159: 90                 nop
  1000115A: 90                 nop
  1000115B: 90                 nop
  1000115C: 90                 nop
  1000115D: 90                 nop
  1000115E: 90                 nop
  1000115F: 90                 nop
  10001160: 83 EC 08           sub         esp,8
  10001163: 53                 push        ebx
  10001164: 55                 push        ebp
  10001165: 8B 6C 24 14        mov         ebp,dword ptr [esp+14h]
  10001169: 32 DB              xor         bl,bl
  1000116B: 56                 push        esi
  1000116C: 57                 push        edi
  1000116D: 85 ED              test        ebp,ebp
  1000116F: 8B F1              mov         esi,ecx
  10001171: 74 4B              je          100011BE
  10001173: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10001177: 85 FF              test        edi,edi
  10001179: 74 43              je          100011BE
  1000117B: 55                 push        ebp
  1000117C: E8 CF 06 00 00     call        10001850
  10001181: 33 C0              xor         eax,eax
  10001183: 33 C9              xor         ecx,ecx
  10001185: 8A 66 3D           mov         ah,byte ptr [esi+3Dh]
  10001188: 8D 54 24 10        lea         edx,[esp+10h]
  1000118C: 8A 46 3E           mov         al,byte ptr [esi+3Eh]
  1000118F: 52                 push        edx
  10001190: 89 07              mov         dword ptr [edi],eax
  10001192: 8A 4E 0C           mov         cl,byte ptr [esi+0Ch]
  10001195: 89 4F 04           mov         dword ptr [edi+4],ecx
  10001198: 55                 push        ebp
  10001199: 8B CE              mov         ecx,esi
  1000119B: E8 30 0C 00 00     call        10001DD0
  100011A0: 84 C0              test        al,al
  100011A2: 74 1A              je          100011BE
  100011A4: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100011A8: 8A 4C 24 15        mov         cl,byte ptr [esp+15h]
  100011AC: 89 47 08           mov         dword ptr [edi+8],eax
  100011AF: 88 4F 0C           mov         byte ptr [edi+0Ch],cl
  100011B2: 5F                 pop         edi
  100011B3: 5E                 pop         esi
  100011B4: 5D                 pop         ebp
  100011B5: B0 01              mov         al,1
  100011B7: 5B                 pop         ebx
  100011B8: 83 C4 08           add         esp,8
  100011BB: C2 08 00           ret         8
  100011BE: 5F                 pop         edi
  100011BF: 5E                 pop         esi
  100011C0: 8A C3              mov         al,bl
  100011C2: 5D                 pop         ebp
  100011C3: 5B                 pop         ebx
  100011C4: 83 C4 08           add         esp,8
  100011C7: C2 08 00           ret         8
  100011CA: 90                 nop
  100011CB: 90                 nop
  100011CC: 90                 nop
  100011CD: 90                 nop
  100011CE: 90                 nop
  100011CF: 90                 nop
  100011D0: 56                 push        esi
  100011D1: 8B F1              mov         esi,ecx
  100011D3: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100011D7: 32 C0              xor         al,al
  100011D9: 85 C9              test        ecx,ecx
  100011DB: 74 55              je          10001232
  100011DD: 57                 push        edi
  100011DE: 6A 0C              push        0Ch
  100011E0: 6A 00              push        0
  100011E2: 6A 00              push        0
  100011E4: 8D 7E 08           lea         edi,[esi+8]
  100011E7: 6A 00              push        0
  100011E9: 51                 push        ecx
  100011EA: 57                 push        edi
  100011EB: 8B CE              mov         ecx,esi
  100011ED: E8 EE FE FF FF     call        100010E0
  100011F2: 8A 44 24 10        mov         al,byte ptr [esp+10h]
  100011F6: 8A 4C 24 14        mov         cl,byte ptr [esp+14h]
  100011FA: D0 E0              shl         al,1
  100011FC: 0A C1              or          al,cl
  100011FE: 8A 4C 24 18        mov         cl,byte ptr [esp+18h]
  10001202: D0 E0              shl         al,1
  10001204: 0A C1              or          al,cl
  10001206: 57                 push        edi
  10001207: 88 46 23           mov         byte ptr [esi+23h],al
  1000120A: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1000120E: 8B C8              mov         ecx,eax
  10001210: 8B D0              mov         edx,eax
  10001212: C1 E9 10           shr         ecx,10h
  10001215: C1 EA 08           shr         edx,8
  10001218: C6 46 21 EA        mov         byte ptr [esi+21h],0EAh
  1000121C: C6 46 22 01        mov         byte ptr [esi+22h],1
  10001220: 88 4E 24           mov         byte ptr [esi+24h],cl
  10001223: 88 56 25           mov         byte ptr [esi+25h],dl
  10001226: 88 46 26           mov         byte ptr [esi+26h],al
  10001229: E8 72 3F 00 00     call        100051A0
  1000122E: 83 C4 04           add         esp,4
  10001231: 5F                 pop         edi
  10001232: 5E                 pop         esi
  10001233: C2 14 00           ret         14h
  10001236: 90                 nop
  10001237: 90                 nop
  10001238: 90                 nop
  10001239: 90                 nop
  1000123A: 90                 nop
  1000123B: 90                 nop
  1000123C: 90                 nop
  1000123D: 90                 nop
  1000123E: 90                 nop
  1000123F: 90                 nop
  10001240: 56                 push        esi
  10001241: 8B F1              mov         esi,ecx
  10001243: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001247: 32 C0              xor         al,al
  10001249: 85 C9              test        ecx,ecx
  1000124B: 74 2A              je          10001277
  1000124D: 57                 push        edi
  1000124E: 6A 0C              push        0Ch
  10001250: 6A 00              push        0
  10001252: 6A 00              push        0
  10001254: 8D 7E 08           lea         edi,[esi+8]
  10001257: 6A 00              push        0
  10001259: 51                 push        ecx
  1000125A: 57                 push        edi
  1000125B: 8B CE              mov         ecx,esi
  1000125D: E8 7E FE FF FF     call        100010E0
  10001262: 8A 44 24 10        mov         al,byte ptr [esp+10h]
  10001266: 57                 push        edi
  10001267: C6 46 21 35        mov         byte ptr [esi+21h],35h
  1000126B: 88 46 22           mov         byte ptr [esi+22h],al
  1000126E: E8 2D 3F 00 00     call        100051A0
  10001273: 83 C4 04           add         esp,4
  10001276: 5F                 pop         edi
  10001277: 5E                 pop         esi
  10001278: C2 08 00           ret         8
  1000127B: 90                 nop
  1000127C: 90                 nop
  1000127D: 90                 nop
  1000127E: 90                 nop
  1000127F: 90                 nop
  10001280: 56                 push        esi
  10001281: 8B F1              mov         esi,ecx
  10001283: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001287: 32 C0              xor         al,al
  10001289: 85 C9              test        ecx,ecx
  1000128B: 74 35              je          100012C2
  1000128D: 57                 push        edi
  1000128E: 6A 0C              push        0Ch
  10001290: 6A 00              push        0
  10001292: 6A 00              push        0
  10001294: 8D 7E 08           lea         edi,[esi+8]
  10001297: 6A 00              push        0
  10001299: 51                 push        ecx
  1000129A: 57                 push        edi
  1000129B: 8B CE              mov         ecx,esi
  1000129D: E8 3E FE FF FF     call        100010E0
  100012A2: 8A 44 24 14        mov         al,byte ptr [esp+14h]
  100012A6: 8A 4C 24 10        mov         cl,byte ptr [esp+10h]
  100012AA: 57                 push        edi
  100012AB: C6 46 21 5B        mov         byte ptr [esi+21h],5Bh
  100012AF: C6 46 22 01        mov         byte ptr [esi+22h],1
  100012B3: 88 46 23           mov         byte ptr [esi+23h],al
  100012B6: 88 4E 26           mov         byte ptr [esi+26h],cl
  100012B9: E8 E2 3E 00 00     call        100051A0
  100012BE: 83 C4 04           add         esp,4
  100012C1: 5F                 pop         edi
  100012C2: 5E                 pop         esi
  100012C3: C2 0C 00           ret         0Ch
  100012C6: 90                 nop
  100012C7: 90                 nop
  100012C8: 90                 nop
  100012C9: 90                 nop
  100012CA: 90                 nop
  100012CB: 90                 nop
  100012CC: 90                 nop
  100012CD: 90                 nop
  100012CE: 90                 nop
  100012CF: 90                 nop
  100012D0: 83 EC 1C           sub         esp,1Ch
  100012D3: 53                 push        ebx
  100012D4: 56                 push        esi
  100012D5: 57                 push        edi
  100012D6: 8B F9              mov         edi,ecx
  100012D8: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  100012DC: 32 DB              xor         bl,bl
  100012DE: E8 9D 5E 00 00     call        10007180
  100012E3: 8B F0              mov         esi,eax
  100012E5: 33 C0              xor         eax,eax
  100012E7: 8B CE              mov         ecx,esi
  100012E9: 89 01              mov         dword ptr [ecx],eax
  100012EB: 89 41 04           mov         dword ptr [ecx+4],eax
  100012EE: 89 41 08           mov         dword ptr [ecx+8],eax
  100012F1: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  100012F5: 85 C0              test        eax,eax
  100012F7: 74 5C              je          10001355
  100012F9: 6A 0C              push        0Ch
  100012FB: 6A 0C              push        0Ch
  100012FD: 56                 push        esi
  100012FE: 8D 5F 08           lea         ebx,[edi+8]
  10001301: 6A 10              push        10h
  10001303: 50                 push        eax
  10001304: 53                 push        ebx
  10001305: 8B CF              mov         ecx,edi
  10001307: E8 D4 FD FF FF     call        100010E0
  1000130C: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10001310: C6 47 21 04        mov         byte ptr [edi+21h],4
  10001314: 8B D0              mov         edx,eax
  10001316: C6 47 22 11        mov         byte ptr [edi+22h],11h
  1000131A: C1 EA 18           shr         edx,18h
  1000131D: 88 56 04           mov         byte ptr [esi+4],dl
  10001320: 8B C8              mov         ecx,eax
  10001322: 8B D0              mov         edx,eax
  10001324: 53                 push        ebx
  10001325: C1 E9 10           shr         ecx,10h
  10001328: C1 EA 08           shr         edx,8
  1000132B: C6 46 01 82        mov         byte ptr [esi+1],82h
  1000132F: C6 46 02 00        mov         byte ptr [esi+2],0
  10001333: C6 46 03 08        mov         byte ptr [esi+3],8
  10001337: 88 4E 05           mov         byte ptr [esi+5],cl
  1000133A: 88 56 06           mov         byte ptr [esi+6],dl
  1000133D: 88 46 07           mov         byte ptr [esi+7],al
  10001340: C6 46 08 98        mov         byte ptr [esi+8],98h
  10001344: E8 57 3E 00 00     call        100051A0
  10001349: 83 C4 04           add         esp,4
  1000134C: 5F                 pop         edi
  1000134D: 5E                 pop         esi
  1000134E: 5B                 pop         ebx
  1000134F: 83 C4 1C           add         esp,1Ch
  10001352: C2 08 00           ret         8
  10001355: 5F                 pop         edi
  10001356: 8A C3              mov         al,bl
  10001358: 5E                 pop         esi
  10001359: 5B                 pop         ebx
  1000135A: 83 C4 1C           add         esp,1Ch
  1000135D: C2 08 00           ret         8
  10001360: 56                 push        esi
  10001361: 8B F1              mov         esi,ecx
  10001363: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001367: 32 C0              xor         al,al
  10001369: 85 C9              test        ecx,ecx
  1000136B: 74 4F              je          100013BC
  1000136D: 57                 push        edi
  1000136E: 6A 0C              push        0Ch
  10001370: 6A 00              push        0
  10001372: 6A 00              push        0
  10001374: 8D 7E 08           lea         edi,[esi+8]
  10001377: 6A 00              push        0
  10001379: 51                 push        ecx
  1000137A: 57                 push        edi
  1000137B: 8B CE              mov         ecx,esi
  1000137D: E8 5E FD FF FF     call        100010E0
  10001382: 8A 44 24 14        mov         al,byte ptr [esp+14h]
  10001386: 8A 4C 24 10        mov         cl,byte ptr [esp+10h]
  1000138A: 0A C1              or          al,cl
  1000138C: 57                 push        edi
  1000138D: 88 46 22           mov         byte ptr [esi+22h],al
  10001390: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10001394: 8B C8              mov         ecx,eax
  10001396: 8B D0              mov         edx,eax
  10001398: C1 E9 18           shr         ecx,18h
  1000139B: 88 4E 23           mov         byte ptr [esi+23h],cl
  1000139E: 8B C8              mov         ecx,eax
  100013A0: C1 EA 10           shr         edx,10h
  100013A3: C1 E9 08           shr         ecx,8
  100013A6: C6 46 21 A1        mov         byte ptr [esi+21h],0A1h
  100013AA: 88 56 24           mov         byte ptr [esi+24h],dl
  100013AD: 88 4E 25           mov         byte ptr [esi+25h],cl
  100013B0: 88 46 26           mov         byte ptr [esi+26h],al
  100013B3: E8 E8 3D 00 00     call        100051A0
  100013B8: 83 C4 04           add         esp,4
  100013BB: 5F                 pop         edi
  100013BC: 5E                 pop         esi
  100013BD: C2 10 00           ret         10h
  100013C0: 81 EC 4C 02 00 00  sub         esp,24Ch
  100013C6: 8D 4C 24 3C        lea         ecx,[esp+3Ch]
  100013CA: 53                 push        ebx
  100013CB: 55                 push        ebp
  100013CC: 57                 push        edi
  100013CD: E8 AE 5D 00 00     call        10007180
  100013D2: 8A 94 24 60 02 00  mov         dl,byte ptr [esp+00000260h]
            00
  100013D9: 8B E8              mov         ebp,eax
  100013DB: 80 FA 3F           cmp         dl,3Fh
  100013DE: 75 0F              jne         100013EF
  100013E0: 5F                 pop         edi
  100013E1: 5D                 pop         ebp
  100013E2: 66 33 C0           xor         ax,ax
  100013E5: 5B                 pop         ebx
  100013E6: 81 C4 4C 02 00 00  add         esp,24Ch
  100013EC: C2 1C 00           ret         1Ch
  100013EF: B9 0E 00 00 00     mov         ecx,0Eh
  100013F4: 33 C0              xor         eax,eax
  100013F6: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  100013FA: 8A 9C 24 64 02 00  mov         bl,byte ptr [esp+00000264h]
            00
  10001401: F3 AB              rep stos    dword ptr es:[edi]
  10001403: AA                 stos        byte ptr es:[edi]
  10001404: 8B 84 24 5C 02 00  mov         eax,dword ptr [esp+0000025Ch]
            00
  1000140B: 80 E2 3F           and         dl,3Fh
  1000140E: 0A D3              or          dl,bl
  10001410: 8B 9C 24 74 02 00  mov         ebx,dword ptr [esp+00000274h]
            00
  10001417: 8A 48 01           mov         cl,byte ptr [eax+1]
  1000141A: 88 54 24 27        mov         byte ptr [esp+27h],dl
  1000141E: 88 4C 24 11        mov         byte ptr [esp+11h],cl
  10001422: 8A 48 02           mov         cl,byte ptr [eax+2]
  10001425: 88 4C 24 12        mov         byte ptr [esp+12h],cl
  10001429: 8A 48 03           mov         cl,byte ptr [eax+3]
  1000142C: 8A 00              mov         al,byte ptr [eax]
  1000142E: 88 4C 24 13        mov         byte ptr [esp+13h],cl
  10001432: C0 E1 05           shl         cl,5
  10001435: 88 4C 24 26        mov         byte ptr [esp+26h],cl
  10001439: 8B CB              mov         ecx,ebx
  1000143B: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1000143F: C6 44 24 0C 02     mov         byte ptr [esp+0Ch],2
  10001444: C1 E9 08           shr         ecx,8
  10001447: 52                 push        edx
  10001448: C6 44 24 11 08     mov         byte ptr [esp+11h],8
  1000144D: 88 44 24 18        mov         byte ptr [esp+18h],al
  10001451: 89 6C 24 24        mov         dword ptr [esp+24h],ebp
  10001455: C7 44 24 20 00 02  mov         dword ptr [esp+20h],200h
            00 00
  1000145D: C6 44 24 28 0A     mov         byte ptr [esp+28h],0Ah
  10001462: C6 44 24 29 5A     mov         byte ptr [esp+29h],5Ah
  10001467: 88 4C 24 30        mov         byte ptr [esp+30h],cl
  1000146B: 88 5C 24 31        mov         byte ptr [esp+31h],bl
  1000146F: E8 2C 3D 00 00     call        100051A0
  10001474: 83 C4 04           add         esp,4
  10001477: 84 C0              test        al,al
  10001479: 75 0F              jne         1000148A
  1000147B: 5F                 pop         edi
  1000147C: 5D                 pop         ebp
  1000147D: 66 33 C0           xor         ax,ax
  10001480: 5B                 pop         ebx
  10001481: 81 C4 4C 02 00 00  add         esp,24Ch
  10001487: C2 1C 00           ret         1Ch
  1000148A: 8B 84 24 68 02 00  mov         eax,dword ptr [esp+00000268h]
            00
  10001491: 8B 4D 00           mov         ecx,dword ptr [ebp]
  10001494: 8B BC 24 6C 02 00  mov         edi,dword ptr [esp+0000026Ch]
            00
  1000149B: 56                 push        esi
  1000149C: 89 08              mov         dword ptr [eax],ecx
  1000149E: 8B 55 04           mov         edx,dword ptr [ebp+4]
  100014A1: 33 C9              xor         ecx,ecx
  100014A3: 89 50 04           mov         dword ptr [eax+4],edx
  100014A6: 8A 4D 07           mov         cl,byte ptr [ebp+7]
  100014A9: 8D 75 08           lea         esi,[ebp+8]
  100014AC: 8B C1              mov         eax,ecx
  100014AE: C1 E9 02           shr         ecx,2
  100014B1: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100014B3: 8B C8              mov         ecx,eax
  100014B5: 83 E1 03           and         ecx,3
  100014B8: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  100014BA: 66 0F B6 4D 06     movzx       cx,byte ptr [ebp+6]
  100014BF: 66 0F B6 55 07     movzx       dx,byte ptr [ebp+7]
  100014C4: C1 E1 08           shl         ecx,8
  100014C7: 8D 44 11 08        lea         eax,[ecx+edx+8]
  100014CB: 25 FF FF 00 00     and         eax,0FFFFh
  100014D0: 8D 34 28           lea         esi,[eax+ebp]
  100014D3: 33 C0              xor         eax,eax
  100014D5: 8A 46 01           mov         al,byte ptr [esi+1]
  100014D8: 83 C0 02           add         eax,2
  100014DB: 3B C3              cmp         eax,ebx
  100014DD: 72 02              jb          100014E1
  100014DF: 8B C3              mov         eax,ebx
  100014E1: 8B BC 24 74 02 00  mov         edi,dword ptr [esp+00000274h]
            00
  100014E8: 8B C8              mov         ecx,eax
  100014EA: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  100014F0: 8B D1              mov         edx,ecx
  100014F2: C1 E9 02           shr         ecx,2
  100014F5: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100014F7: 8B CA              mov         ecx,edx
  100014F9: 83 E1 03           and         ecx,3
  100014FC: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  100014FE: 5E                 pop         esi
  100014FF: 5F                 pop         edi
  10001500: 5D                 pop         ebp
  10001501: 5B                 pop         ebx
  10001502: 81 C4 4C 02 00 00  add         esp,24Ch
  10001508: C2 1C 00           ret         1Ch
  1000150B: 90                 nop
  1000150C: 90                 nop
  1000150D: 90                 nop
  1000150E: 90                 nop
  1000150F: 90                 nop
  10001510: 81 EC 4C 02 00 00  sub         esp,24Ch
  10001516: 8D 4C 24 3C        lea         ecx,[esp+3Ch]
  1000151A: 53                 push        ebx
  1000151B: 56                 push        esi
  1000151C: 57                 push        edi
  1000151D: E8 5E 5C 00 00     call        10007180
  10001522: 8B D0              mov         edx,eax
  10001524: 8B 84 24 60 02 00  mov         eax,dword ptr [esp+00000260h]
            00
  1000152B: 8B FA              mov         edi,edx
  1000152D: 66 0F B6 08        movzx       cx,byte ptr [eax]
  10001531: 66 0F B6 40 01     movzx       ax,byte ptr [eax+1]
  10001536: C1 E1 08           shl         ecx,8
  10001539: 8D 5C 01 02        lea         ebx,[ecx+eax+2]
  1000153D: B9 80 00 00 00     mov         ecx,80h
  10001542: 33 C0              xor         eax,eax
  10001544: F3 AB              rep stos    dword ptr es:[edi]
  10001546: 8A 42 07           mov         al,byte ptr [edx+7]
  10001549: 84 C0              test        al,al
  1000154B: 74 25              je          10001572
  1000154D: 8B 84 24 64 02 00  mov         eax,dword ptr [esp+00000264h]
            00
  10001554: 8B B4 24 68 02 00  mov         esi,dword ptr [esp+00000268h]
            00
  1000155B: 8D 7A 10           lea         edi,[edx+10h]
  1000155E: 8B 08              mov         ecx,dword ptr [eax]
  10001560: 89 4A 08           mov         dword ptr [edx+8],ecx
  10001563: 8B 40 04           mov         eax,dword ptr [eax+4]
  10001566: 8B 8C 24 6C 02 00  mov         ecx,dword ptr [esp+0000026Ch]
            00
  1000156D: 89 42 0C           mov         dword ptr [edx+0Ch],eax
  10001570: EB 11              jmp         10001583
  10001572: 8B 8C 24 6C 02 00  mov         ecx,dword ptr [esp+0000026Ch]
            00
  10001579: 8B B4 24 68 02 00  mov         esi,dword ptr [esp+00000268h]
            00
  10001580: 8D 7A 08           lea         edi,[edx+8]
  10001583: 8B C1              mov         eax,ecx
  10001585: C1 E9 02           shr         ecx,2
  10001588: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000158A: 8B C8              mov         ecx,eax
  1000158C: 33 C0              xor         eax,eax
  1000158E: 83 E1 03           and         ecx,3
  10001591: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10001593: B9 0E 00 00 00     mov         ecx,0Eh
  10001598: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  1000159C: F3 AB              rep stos    dword ptr es:[edi]
  1000159E: AA                 stos        byte ptr es:[edi]
  1000159F: 8B 84 24 5C 02 00  mov         eax,dword ptr [esp+0000025Ch]
            00
  100015A6: 89 54 24 20        mov         dword ptr [esp+20h],edx
  100015AA: 33 D2              xor         edx,edx
  100015AC: C6 44 24 0C 02     mov         byte ptr [esp+0Ch],2
  100015B1: 8A 48 01           mov         cl,byte ptr [eax+1]
  100015B4: 8A D7              mov         dl,bh
  100015B6: 88 4C 24 11        mov         byte ptr [esp+11h],cl
  100015BA: 8A 48 02           mov         cl,byte ptr [eax+2]
  100015BD: 88 4C 24 12        mov         byte ptr [esp+12h],cl
  100015C1: 8A 48 03           mov         cl,byte ptr [eax+3]
  100015C4: 8A 00              mov         al,byte ptr [eax]
  100015C6: 88 4C 24 13        mov         byte ptr [esp+13h],cl
  100015CA: 88 44 24 14        mov         byte ptr [esp+14h],al
  100015CE: 8B CB              mov         ecx,ebx
  100015D0: 8D 44 24 0C        lea         eax,[esp+0Ch]
  100015D4: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  100015DA: 50                 push        eax
  100015DB: C6 44 24 11 10     mov         byte ptr [esp+11h],10h
  100015E0: 89 4C 24 20        mov         dword ptr [esp+20h],ecx
  100015E4: C6 44 24 28 0A     mov         byte ptr [esp+28h],0Ah
  100015E9: C6 44 24 29 55     mov         byte ptr [esp+29h],55h
  100015EE: C6 44 24 2A 10     mov         byte ptr [esp+2Ah],10h
  100015F3: 88 54 24 30        mov         byte ptr [esp+30h],dl
  100015F7: 88 5C 24 31        mov         byte ptr [esp+31h],bl
  100015FB: E8 A0 3B 00 00     call        100051A0
  10001600: 83 C4 04           add         esp,4
  10001603: 84 C0              test        al,al
  10001605: 5F                 pop         edi
  10001606: 5E                 pop         esi
  10001607: 5B                 pop         ebx
  10001608: 74 26              je          10001630
  1000160A: 8B 4C 24 35        mov         ecx,dword ptr [esp+35h]
  1000160E: 8B 54 24 36        mov         edx,dword ptr [esp+36h]
  10001612: 81 E1 FF 00 00 00  and         ecx,0FFh
  10001618: 81 E2 FF 00 00 00  and         edx,0FFh
  1000161E: C1 E1 08           shl         ecx,8
  10001621: 0B CA              or          ecx,edx
  10001623: 75 0B              jne         10001630
  10001625: B0 01              mov         al,1
  10001627: 81 C4 4C 02 00 00  add         esp,24Ch
  1000162D: C2 14 00           ret         14h
  10001630: 32 C0              xor         al,al
  10001632: 81 C4 4C 02 00 00  add         esp,24Ch
  10001638: C2 14 00           ret         14h
  1000163B: 90                 nop
  1000163C: 90                 nop
  1000163D: 90                 nop
  1000163E: 90                 nop
  1000163F: 90                 nop
  10001640: 56                 push        esi
  10001641: 8B F1              mov         esi,ecx
  10001643: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001647: 32 C0              xor         al,al
  10001649: 85 C9              test        ecx,ecx
  1000164B: 74 3D              je          1000168A
  1000164D: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10001651: 53                 push        ebx
  10001652: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10001656: 57                 push        edi
  10001657: 6A 0C              push        0Ch
  10001659: 53                 push        ebx
  1000165A: 50                 push        eax
  1000165B: 8D 7E 08           lea         edi,[esi+8]
  1000165E: 6A 10              push        10h
  10001660: 51                 push        ecx
  10001661: 57                 push        edi
  10001662: 8B CE              mov         ecx,esi
  10001664: E8 77 FA FF FF     call        100010E0
  10001669: 8A 4C 24 14        mov         cl,byte ptr [esp+14h]
  1000166D: 8B D3              mov         edx,ebx
  1000166F: C1 EA 08           shr         edx,8
  10001672: 57                 push        edi
  10001673: C6 46 21 BF        mov         byte ptr [esi+21h],0BFh
  10001677: 88 4E 28           mov         byte ptr [esi+28h],cl
  1000167A: 88 56 29           mov         byte ptr [esi+29h],dl
  1000167D: 88 5E 2A           mov         byte ptr [esi+2Ah],bl
  10001680: E8 1B 3B 00 00     call        100051A0
  10001685: 83 C4 04           add         esp,4
  10001688: 5F                 pop         edi
  10001689: 5B                 pop         ebx
  1000168A: 5E                 pop         esi
  1000168B: C2 10 00           ret         10h
  1000168E: 90                 nop
  1000168F: 90                 nop
  10001690: 56                 push        esi
  10001691: 8B F1              mov         esi,ecx
  10001693: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001697: 32 C0              xor         al,al
  10001699: 85 C9              test        ecx,ecx
  1000169B: 74 3D              je          100016DA
  1000169D: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100016A1: 53                 push        ebx
  100016A2: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  100016A6: 57                 push        edi
  100016A7: 6A 0C              push        0Ch
  100016A9: 53                 push        ebx
  100016AA: 50                 push        eax
  100016AB: 8D 7E 08           lea         edi,[esi+8]
  100016AE: 6A 08              push        8
  100016B0: 51                 push        ecx
  100016B1: 57                 push        edi
  100016B2: 8B CE              mov         ecx,esi
  100016B4: E8 27 FA FF FF     call        100010E0
  100016B9: 8A 4C 24 14        mov         cl,byte ptr [esp+14h]
  100016BD: 8B D3              mov         edx,ebx
  100016BF: C1 EA 08           shr         edx,8
  100016C2: 57                 push        edi
  100016C3: C6 46 21 AD        mov         byte ptr [esi+21h],0ADh
  100016C7: 88 4E 28           mov         byte ptr [esi+28h],cl
  100016CA: 88 56 29           mov         byte ptr [esi+29h],dl
  100016CD: 88 5E 2A           mov         byte ptr [esi+2Ah],bl
  100016D0: E8 CB 3A 00 00     call        100051A0
  100016D5: 83 C4 04           add         esp,4
  100016D8: 5F                 pop         edi
  100016D9: 5B                 pop         ebx
  100016DA: 5E                 pop         esi
  100016DB: C2 10 00           ret         10h
  100016DE: 90                 nop
  100016DF: 90                 nop
  100016E0: 56                 push        esi
  100016E1: 8B F1              mov         esi,ecx
  100016E3: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100016E7: 32 C0              xor         al,al
  100016E9: 85 C9              test        ecx,ecx
  100016EB: 74 39              je          10001726
  100016ED: 57                 push        edi
  100016EE: 6A 06              push        6
  100016F0: 6A 00              push        0
  100016F2: 6A 00              push        0
  100016F4: 8D 7E 08           lea         edi,[esi+8]
  100016F7: 6A 10              push        10h
  100016F9: 51                 push        ecx
  100016FA: 57                 push        edi
  100016FB: 8B CE              mov         ecx,esi
  100016FD: E8 DE F9 FF FF     call        100010E0
  10001702: 8A 4C 24 10        mov         cl,byte ptr [esp+10h]
  10001706: 57                 push        edi
  10001707: 84 C9              test        cl,cl
  10001709: 8A 4C 24 18        mov         cl,byte ptr [esp+18h]
  1000170D: C6 46 21 1B        mov         byte ptr [esi+21h],1Bh
  10001711: 0F 95 C0           setne       al
  10001714: 80 E1 03           and         cl,3
  10001717: 88 46 22           mov         byte ptr [esi+22h],al
  1000171A: 88 4E 25           mov         byte ptr [esi+25h],cl
  1000171D: E8 7E 3A 00 00     call        100051A0
  10001722: 83 C4 04           add         esp,4
  10001725: 5F                 pop         edi
  10001726: 5E                 pop         esi
  10001727: C2 0C 00           ret         0Ch
  1000172A: 90                 nop
  1000172B: 90                 nop
  1000172C: 90                 nop
  1000172D: 90                 nop
  1000172E: 90                 nop
  1000172F: 90                 nop
  10001730: 56                 push        esi
  10001731: 8B F1              mov         esi,ecx
  10001733: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001737: 32 C0              xor         al,al
  10001739: 85 C9              test        ecx,ecx
  1000173B: 74 2F              je          1000176C
  1000173D: 57                 push        edi
  1000173E: 6A 06              push        6
  10001740: 6A 00              push        0
  10001742: 6A 00              push        0
  10001744: 8D 7E 08           lea         edi,[esi+8]
  10001747: 6A 10              push        10h
  10001749: 51                 push        ecx
  1000174A: 57                 push        edi
  1000174B: 8B CE              mov         ecx,esi
  1000174D: E8 8E F9 FF FF     call        100010E0
  10001752: 8A 44 24 10        mov         al,byte ptr [esp+10h]
  10001756: 57                 push        edi
  10001757: 84 C0              test        al,al
  10001759: 0F 95 C0           setne       al
  1000175C: C6 46 21 1E        mov         byte ptr [esi+21h],1Eh
  10001760: 88 46 25           mov         byte ptr [esi+25h],al
  10001763: E8 38 3A 00 00     call        100051A0
  10001768: 83 C4 04           add         esp,4
  1000176B: 5F                 pop         edi
  1000176C: 5E                 pop         esi
  1000176D: C2 08 00           ret         8
  10001770: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001774: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10001778: 6A 02              push        2
  1000177A: 50                 push        eax
  1000177B: 52                 push        edx
  1000177C: E8 5F FF FF FF     call        100016E0
  10001781: C2 08 00           ret         8
  10001784: 90                 nop
  10001785: 90                 nop
  10001786: 90                 nop
  10001787: 90                 nop
  10001788: 90                 nop
  10001789: 90                 nop
  1000178A: 90                 nop
  1000178B: 90                 nop
  1000178C: 90                 nop
  1000178D: 90                 nop
  1000178E: 90                 nop
  1000178F: 90                 nop
  10001790: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001794: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10001798: 6A 03              push        3
  1000179A: 50                 push        eax
  1000179B: 52                 push        edx
  1000179C: E8 3F FF FF FF     call        100016E0
  100017A1: C2 08 00           ret         8
  100017A4: 90                 nop
  100017A5: 90                 nop
  100017A6: 90                 nop
  100017A7: 90                 nop
  100017A8: 90                 nop
  100017A9: 90                 nop
  100017AA: 90                 nop
  100017AB: 90                 nop
  100017AC: 90                 nop
  100017AD: 90                 nop
  100017AE: 90                 nop
  100017AF: 90                 nop
  100017B0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100017B4: 6A 01              push        1
  100017B6: 50                 push        eax
  100017B7: E8 74 FF FF FF     call        10001730
  100017BC: C2 04 00           ret         4
  100017BF: 90                 nop
  100017C0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100017C4: 6A 00              push        0
  100017C6: 50                 push        eax
  100017C7: E8 64 FF FF FF     call        10001730
  100017CC: C2 04 00           ret         4
  100017CF: 90                 nop
  100017D0: 83 EC 18           sub         esp,18h
  100017D3: 55                 push        ebp
  100017D4: 56                 push        esi
  100017D5: 8B F1              mov         esi,ecx
  100017D7: 57                 push        edi
  100017D8: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  100017DC: E8 9F 59 00 00     call        10007180
  100017E1: 8B F8              mov         edi,eax
  100017E3: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  100017E7: 33 ED              xor         ebp,ebp
  100017E9: 85 C0              test        eax,eax
  100017EB: 74 4B              je          10001838
  100017ED: 53                 push        ebx
  100017EE: 6A 0A              push        0Ah
  100017F0: 6A 08              push        8
  100017F2: 57                 push        edi
  100017F3: 8D 5E 08           lea         ebx,[esi+8]
  100017F6: 6A 08              push        8
  100017F8: 50                 push        eax
  100017F9: 53                 push        ebx
  100017FA: 8B CE              mov         ecx,esi
  100017FC: E8 DF F8 FF FF     call        100010E0
  10001801: 53                 push        ebx
  10001802: C6 46 21 25        mov         byte ptr [esi+21h],25h
  10001806: E8 95 39 00 00     call        100051A0
  1000180B: 83 C4 04           add         esp,4
  1000180E: 84 C0              test        al,al
  10001810: 5B                 pop         ebx
  10001811: 74 25              je          10001838
  10001813: 33 C0              xor         eax,eax
  10001815: 33 C9              xor         ecx,ecx
  10001817: 8A 27              mov         ah,byte ptr [edi]
  10001819: 8A 4F 02           mov         cl,byte ptr [edi+2]
  1000181C: 8A 47 01           mov         al,byte ptr [edi+1]
  1000181F: 33 D2              xor         edx,edx
  10001821: 8A 57 03           mov         dl,byte ptr [edi+3]
  10001824: 5F                 pop         edi
  10001825: C1 E0 08           shl         eax,8
  10001828: 0B C1              or          eax,ecx
  1000182A: 5E                 pop         esi
  1000182B: C1 E0 08           shl         eax,8
  1000182E: 0B C2              or          eax,edx
  10001830: 5D                 pop         ebp
  10001831: 40                 inc         eax
  10001832: 83 C4 18           add         esp,18h
  10001835: C2 04 00           ret         4
  10001838: 5F                 pop         edi
  10001839: 8B C5              mov         eax,ebp
  1000183B: 5E                 pop         esi
  1000183C: 5D                 pop         ebp
  1000183D: 83 C4 18           add         esp,18h
  10001840: C2 04 00           ret         4
  10001843: 90                 nop
  10001844: 90                 nop
  10001845: 90                 nop
  10001846: 90                 nop
  10001847: 90                 nop
  10001848: 90                 nop
  10001849: 90                 nop
  1000184A: 90                 nop
  1000184B: 90                 nop
  1000184C: 90                 nop
  1000184D: 90                 nop
  1000184E: 90                 nop
  1000184F: 90                 nop
  10001850: 56                 push        esi
  10001851: 8B F1              mov         esi,ecx
  10001853: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001857: 32 C0              xor         al,al
  10001859: 85 C9              test        ecx,ecx
  1000185B: 74 23              je          10001880
  1000185D: 57                 push        edi
  1000185E: 6A 06              push        6
  10001860: 6A 00              push        0
  10001862: 6A 00              push        0
  10001864: 8D 7E 08           lea         edi,[esi+8]
  10001867: 6A 00              push        0
  10001869: 51                 push        ecx
  1000186A: 57                 push        edi
  1000186B: 8B CE              mov         ecx,esi
  1000186D: E8 6E F8 FF FF     call        100010E0
  10001872: 57                 push        edi
  10001873: C6 46 21 00        mov         byte ptr [esi+21h],0
  10001877: E8 24 39 00 00     call        100051A0
  1000187C: 83 C4 04           add         esp,4
  1000187F: 5F                 pop         edi
  10001880: 5E                 pop         esi
  10001881: C2 04 00           ret         4
  10001884: 90                 nop
  10001885: 90                 nop
  10001886: 90                 nop
  10001887: 90                 nop
  10001888: 90                 nop
  10001889: 90                 nop
  1000188A: 90                 nop
  1000188B: 90                 nop
  1000188C: 90                 nop
  1000188D: 90                 nop
  1000188E: 90                 nop
  1000188F: 90                 nop
  10001890: 83 EC 70           sub         esp,70h
  10001893: 53                 push        ebx
  10001894: 56                 push        esi
  10001895: 57                 push        edi
  10001896: 8B F9              mov         edi,ecx
  10001898: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  1000189C: E8 DF 58 00 00     call        10007180
  100018A1: 8B F0              mov         esi,eax
  100018A3: 8B 84 24 80 00 00  mov         eax,dword ptr [esp+00000080h]
            00
  100018AA: 32 DB              xor         bl,bl
  100018AC: 85 C0              test        eax,eax
  100018AE: 0F 84 82 00 00 00  je          10001936
  100018B4: 55                 push        ebp
  100018B5: 6A 06              push        6
  100018B7: 6A 60              push        60h
  100018B9: 56                 push        esi
  100018BA: 8D 6F 08           lea         ebp,[edi+8]
  100018BD: 6A 08              push        8
  100018BF: 50                 push        eax
  100018C0: 55                 push        ebp
  100018C1: 8B CF              mov         ecx,edi
  100018C3: E8 18 F8 FF FF     call        100010E0
  100018C8: 55                 push        ebp
  100018C9: C6 47 21 12        mov         byte ptr [edi+21h],12h
  100018CD: C6 47 25 60        mov         byte ptr [edi+25h],60h
  100018D1: E8 CA 38 00 00     call        100051A0
  100018D6: 83 C4 04           add         esp,4
  100018D9: 84 C0              test        al,al
  100018DB: 5D                 pop         ebp
  100018DC: 74 58              je          10001936
  100018DE: 8B 94 24 84 00 00  mov         edx,dword ptr [esp+00000084h]
            00
  100018E5: B9 09 00 00 00     mov         ecx,9
  100018EA: 33 C0              xor         eax,eax
  100018EC: 8B FA              mov         edi,edx
  100018EE: F3 AB              rep stos    dword ptr es:[edi]
  100018F0: 66 AB              stos        word ptr es:[edi]
  100018F2: AA                 stos        byte ptr es:[edi]
  100018F3: 8B 06              mov         eax,dword ptr [esi]
  100018F5: 89 02              mov         dword ptr [edx],eax
  100018F7: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100018FA: 89 4A 04           mov         dword ptr [edx+4],ecx
  100018FD: 8B 46 08           mov         eax,dword ptr [esi+8]
  10001900: 89 42 08           mov         dword ptr [edx+8],eax
  10001903: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10001906: 8D 46 10           lea         eax,[esi+10h]
  10001909: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1000190C: 8D 4A 11           lea         ecx,[edx+11h]
  1000190F: 8B 38              mov         edi,dword ptr [eax]
  10001911: 89 39              mov         dword ptr [ecx],edi
  10001913: 8B 78 04           mov         edi,dword ptr [eax+4]
  10001916: 89 79 04           mov         dword ptr [ecx+4],edi
  10001919: 8B 78 08           mov         edi,dword ptr [eax+8]
  1000191C: 89 79 08           mov         dword ptr [ecx+8],edi
  1000191F: 5F                 pop         edi
  10001920: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10001923: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10001926: 8B 4E 20           mov         ecx,dword ptr [esi+20h]
  10001929: 5E                 pop         esi
  1000192A: 89 4A 22           mov         dword ptr [edx+22h],ecx
  1000192D: B0 01              mov         al,1
  1000192F: 5B                 pop         ebx
  10001930: 83 C4 70           add         esp,70h
  10001933: C2 08 00           ret         8
  10001936: 5F                 pop         edi
  10001937: 8A C3              mov         al,bl
  10001939: 5E                 pop         esi
  1000193A: 5B                 pop         ebx
  1000193B: 83 C4 70           add         esp,70h
  1000193E: C2 08 00           ret         8
  10001941: 90                 nop
  10001942: 90                 nop
  10001943: 90                 nop
  10001944: 90                 nop
  10001945: 90                 nop
  10001946: 90                 nop
  10001947: 90                 nop
  10001948: 90                 nop
  10001949: 90                 nop
  1000194A: 90                 nop
  1000194B: 90                 nop
  1000194C: 90                 nop
  1000194D: 90                 nop
  1000194E: 90                 nop
  1000194F: 90                 nop
  10001950: 56                 push        esi
  10001951: 8B F1              mov         esi,ecx
  10001953: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001957: 32 C0              xor         al,al
  10001959: 85 C9              test        ecx,ecx
  1000195B: 74 5E              je          100019BB
  1000195D: 53                 push        ebx
  1000195E: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  10001962: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10001966: 8B C3              mov         eax,ebx
  10001968: 25 FF FF 00 00     and         eax,0FFFFh
  1000196D: 57                 push        edi
  1000196E: C1 E0 0B           shl         eax,0Bh
  10001971: 6A 0A              push        0Ah
  10001973: 50                 push        eax
  10001974: 52                 push        edx
  10001975: 8D 7E 08           lea         edi,[esi+8]
  10001978: 6A 08              push        8
  1000197A: 51                 push        ecx
  1000197B: 57                 push        edi
  1000197C: 8B CE              mov         ecx,esi
  1000197E: E8 5D F7 FF FF     call        100010E0
  10001983: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10001987: 57                 push        edi
  10001988: 8B C8              mov         ecx,eax
  1000198A: 8B D0              mov         edx,eax
  1000198C: C1 E9 18           shr         ecx,18h
  1000198F: C1 EA 10           shr         edx,10h
  10001992: 88 4E 23           mov         byte ptr [esi+23h],cl
  10001995: 88 56 24           mov         byte ptr [esi+24h],dl
  10001998: 8B C8              mov         ecx,eax
  1000199A: 33 D2              xor         edx,edx
  1000199C: C1 E9 08           shr         ecx,8
  1000199F: 8A D7              mov         dl,bh
  100019A1: C6 46 21 28        mov         byte ptr [esi+21h],28h
  100019A5: 88 4E 25           mov         byte ptr [esi+25h],cl
  100019A8: 88 46 26           mov         byte ptr [esi+26h],al
  100019AB: 88 56 28           mov         byte ptr [esi+28h],dl
  100019AE: 88 5E 29           mov         byte ptr [esi+29h],bl
  100019B1: E8 EA 37 00 00     call        100051A0
  100019B6: 83 C4 04           add         esp,4
  100019B9: 5F                 pop         edi
  100019BA: 5B                 pop         ebx
  100019BB: 5E                 pop         esi
  100019BC: C2 10 00           ret         10h
  100019BF: 90                 nop
  100019C0: 56                 push        esi
  100019C1: 8B F1              mov         esi,ecx
  100019C3: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100019C7: 32 C0              xor         al,al
  100019C9: 85 C9              test        ecx,ecx
  100019CB: 74 5E              je          10001A2B
  100019CD: 53                 push        ebx
  100019CE: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  100019D2: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  100019D6: 8B C3              mov         eax,ebx
  100019D8: 25 FF FF 00 00     and         eax,0FFFFh
  100019DD: 57                 push        edi
  100019DE: C1 E0 0B           shl         eax,0Bh
  100019E1: 6A 0A              push        0Ah
  100019E3: 50                 push        eax
  100019E4: 52                 push        edx
  100019E5: 8D 7E 08           lea         edi,[esi+8]
  100019E8: 6A 10              push        10h
  100019EA: 51                 push        ecx
  100019EB: 57                 push        edi
  100019EC: 8B CE              mov         ecx,esi
  100019EE: E8 ED F6 FF FF     call        100010E0
  100019F3: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100019F7: 57                 push        edi
  100019F8: 8B C8              mov         ecx,eax
  100019FA: 8B D0              mov         edx,eax
  100019FC: C1 E9 18           shr         ecx,18h
  100019FF: C1 EA 10           shr         edx,10h
  10001A02: 88 4E 23           mov         byte ptr [esi+23h],cl
  10001A05: 88 56 24           mov         byte ptr [esi+24h],dl
  10001A08: 8B C8              mov         ecx,eax
  10001A0A: 33 D2              xor         edx,edx
  10001A0C: C1 E9 08           shr         ecx,8
  10001A0F: 8A D7              mov         dl,bh
  10001A11: C6 46 21 2A        mov         byte ptr [esi+21h],2Ah
  10001A15: 88 4E 25           mov         byte ptr [esi+25h],cl
  10001A18: 88 46 26           mov         byte ptr [esi+26h],al
  10001A1B: 88 56 28           mov         byte ptr [esi+28h],dl
  10001A1E: 88 5E 29           mov         byte ptr [esi+29h],bl
  10001A21: E8 7A 37 00 00     call        100051A0
  10001A26: 83 C4 04           add         esp,4
  10001A29: 5F                 pop         edi
  10001A2A: 5B                 pop         ebx
  10001A2B: 5E                 pop         esi
  10001A2C: C2 10 00           ret         10h
  10001A2F: 90                 nop
  10001A30: 83 EC 24           sub         esp,24h
  10001A33: 53                 push        ebx
  10001A34: 56                 push        esi
  10001A35: 57                 push        edi
  10001A36: 8B F9              mov         edi,ecx
  10001A38: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10001A3C: 32 DB              xor         bl,bl
  10001A3E: E8 3D 57 00 00     call        10007180
  10001A43: 8B F0              mov         esi,eax
  10001A45: 8B 44 24 34        mov         eax,dword ptr [esp+34h]
  10001A49: 85 C0              test        eax,eax
  10001A4B: 74 57              je          10001AA4
  10001A4D: 6A 06              push        6
  10001A4F: 6A 13              push        13h
  10001A51: 56                 push        esi
  10001A52: 8D 5F 08           lea         ebx,[edi+8]
  10001A55: 6A 08              push        8
  10001A57: 50                 push        eax
  10001A58: 53                 push        ebx
  10001A59: 8B CF              mov         ecx,edi
  10001A5B: E8 80 F6 FF FF     call        100010E0
  10001A60: 53                 push        ebx
  10001A61: C6 47 21 03        mov         byte ptr [edi+21h],3
  10001A65: C6 47 25 13        mov         byte ptr [edi+25h],13h
  10001A69: E8 32 37 00 00     call        100051A0
  10001A6E: 8B 44 24 3C        mov         eax,dword ptr [esp+3Ch]
  10001A72: 8B 0E              mov         ecx,dword ptr [esi]
  10001A74: 83 C4 04           add         esp,4
  10001A77: 89 08              mov         dword ptr [eax],ecx
  10001A79: 8B 56 04           mov         edx,dword ptr [esi+4]
  10001A7C: 5F                 pop         edi
  10001A7D: 89 50 04           mov         dword ptr [eax+4],edx
  10001A80: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10001A83: 89 48 08           mov         dword ptr [eax+8],ecx
  10001A86: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  10001A89: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  10001A8C: 66 8B 4E 10        mov         cx,word ptr [esi+10h]
  10001A90: 66 89 48 10        mov         word ptr [eax+10h],cx
  10001A94: 8A 56 12           mov         dl,byte ptr [esi+12h]
  10001A97: 5E                 pop         esi
  10001A98: 5B                 pop         ebx
  10001A99: 88 50 12           mov         byte ptr [eax+12h],dl
  10001A9C: B0 01              mov         al,1
  10001A9E: 83 C4 24           add         esp,24h
  10001AA1: C2 08 00           ret         8
  10001AA4: 5F                 pop         edi
  10001AA5: 8A C3              mov         al,bl
  10001AA7: 5E                 pop         esi
  10001AA8: 5B                 pop         ebx
  10001AA9: 83 C4 24           add         esp,24h
  10001AAC: C2 08 00           ret         8
  10001AAF: 90                 nop
  10001AB0: 83 EC 34           sub         esp,34h
  10001AB3: 53                 push        ebx
  10001AB4: 56                 push        esi
  10001AB5: 8B F1              mov         esi,ecx
  10001AB7: 57                 push        edi
  10001AB8: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10001ABC: E8 BF 56 00 00     call        10007180
  10001AC1: 8B 4C 24 44        mov         ecx,dword ptr [esp+44h]
  10001AC5: 8B F8              mov         edi,eax
  10001AC7: 33 DB              xor         ebx,ebx
  10001AC9: 32 C0              xor         al,al
  10001ACB: 3B CB              cmp         ecx,ebx
  10001ACD: 0F 84 BD 00 00 00  je          10001B90
  10001AD3: 55                 push        ebp
  10001AD4: 6A 0A              push        0Ah
  10001AD6: 6A 24              push        24h
  10001AD8: 57                 push        edi
  10001AD9: 8D 6E 08           lea         ebp,[esi+8]
  10001ADC: 6A 08              push        8
  10001ADE: 51                 push        ecx
  10001ADF: 55                 push        ebp
  10001AE0: 8B CE              mov         ecx,esi
  10001AE2: E8 F9 F5 FF FF     call        100010E0
  10001AE7: 55                 push        ebp
  10001AE8: C6 46 21 52        mov         byte ptr [esi+21h],52h
  10001AEC: C6 46 22 01        mov         byte ptr [esi+22h],1
  10001AF0: 88 5E 23           mov         byte ptr [esi+23h],bl
  10001AF3: 88 5E 24           mov         byte ptr [esi+24h],bl
  10001AF6: 88 5E 25           mov         byte ptr [esi+25h],bl
  10001AF9: C6 46 26 01        mov         byte ptr [esi+26h],1
  10001AFD: 88 5E 28           mov         byte ptr [esi+28h],bl
  10001B00: C6 46 29 24        mov         byte ptr [esi+29h],24h
  10001B04: E8 97 36 00 00     call        100051A0
  10001B09: 83 C4 04           add         esp,4
  10001B0C: 84 C0              test        al,al
  10001B0E: 5D                 pop         ebp
  10001B0F: 74 7D              je          10001B8E
  10001B11: 33 C0              xor         eax,eax
  10001B13: 8A 66 3D           mov         ah,byte ptr [esi+3Dh]
  10001B16: 8A 46 3E           mov         al,byte ptr [esi+3Eh]
  10001B19: 66 3D 00 20        cmp         ax,2000h
  10001B1D: 74 6F              je          10001B8E
  10001B1F: 8B 44 24 48        mov         eax,dword ptr [esp+48h]
  10001B23: 33 C9              xor         ecx,ecx
  10001B25: 8A 4F 06           mov         cl,byte ptr [edi+6]
  10001B28: 33 D2              xor         edx,edx
  10001B2A: C1 E9 05           shr         ecx,5
  10001B2D: 89 08              mov         dword ptr [eax],ecx
  10001B2F: 8A 77 10           mov         dh,byte ptr [edi+10h]
  10001B32: 8A 57 11           mov         dl,byte ptr [edi+11h]
  10001B35: 33 C9              xor         ecx,ecx
  10001B37: 8A 4F 12           mov         cl,byte ptr [edi+12h]
  10001B3A: C1 E2 08           shl         edx,8
  10001B3D: 0B D1              or          edx,ecx
  10001B3F: 33 C9              xor         ecx,ecx
  10001B41: 8A 4F 13           mov         cl,byte ptr [edi+13h]
  10001B44: C1 E2 08           shl         edx,8
  10001B47: 0B D1              or          edx,ecx
  10001B49: 33 C9              xor         ecx,ecx
  10001B4B: 89 50 04           mov         dword ptr [eax+4],edx
  10001B4E: 8A 4F 0E           mov         cl,byte ptr [edi+0Eh]
  10001B51: 33 D2              xor         edx,edx
  10001B53: 8A 77 0C           mov         dh,byte ptr [edi+0Ch]
  10001B56: 8A 57 0D           mov         dl,byte ptr [edi+0Dh]
  10001B59: C1 E2 08           shl         edx,8
  10001B5C: 0B D1              or          edx,ecx
  10001B5E: 33 C9              xor         ecx,ecx
  10001B60: 8A 4F 0F           mov         cl,byte ptr [edi+0Fh]
  10001B63: C1 E2 08           shl         edx,8
  10001B66: 0B D1              or          edx,ecx
  10001B68: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  10001B6B: 33 D2              xor         edx,edx
  10001B6D: 8A 77 20           mov         dh,byte ptr [edi+20h]
  10001B70: 33 C9              xor         ecx,ecx
  10001B72: 8A 57 02           mov         dl,byte ptr [edi+2]
  10001B75: 66 89 50 08        mov         word ptr [eax+8],dx
  10001B79: 8A 6F 21           mov         ch,byte ptr [edi+21h]
  10001B7C: 8A 4F 03           mov         cl,byte ptr [edi+3]
  10001B7F: 5F                 pop         edi
  10001B80: 66 89 48 0A        mov         word ptr [eax+0Ah],cx
  10001B84: 5E                 pop         esi
  10001B85: B0 01              mov         al,1
  10001B87: 5B                 pop         ebx
  10001B88: 83 C4 34           add         esp,34h
  10001B8B: C2 08 00           ret         8
  10001B8E: 32 C0              xor         al,al
  10001B90: 5F                 pop         edi
  10001B91: 5E                 pop         esi
  10001B92: 5B                 pop         ebx
  10001B93: 83 C4 34           add         esp,34h
  10001B96: C2 08 00           ret         8
  10001B99: 90                 nop
  10001B9A: 90                 nop
  10001B9B: 90                 nop
  10001B9C: 90                 nop
  10001B9D: 90                 nop
  10001B9E: 90                 nop
  10001B9F: 90                 nop
  10001BA0: 83 EC 10           sub         esp,10h
  10001BA3: 32 C0              xor         al,al
  10001BA5: 53                 push        ebx
  10001BA6: 55                 push        ebp
  10001BA7: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  10001BAB: 56                 push        esi
  10001BAC: 85 ED              test        ebp,ebp
  10001BAE: 8B F1              mov         esi,ecx
  10001BB0: 0F 84 8E 00 00 00  je          10001C44
  10001BB6: 57                 push        edi
  10001BB7: 6A 0A              push        0Ah
  10001BB9: 6A 00              push        0
  10001BBB: 6A 00              push        0
  10001BBD: 8D 7E 08           lea         edi,[esi+8]
  10001BC0: 6A 00              push        0
  10001BC2: 55                 push        ebp
  10001BC3: 57                 push        edi
  10001BC4: E8 17 F5 FF FF     call        100010E0
  10001BC9: 8B 5C 24 28        mov         ebx,dword ptr [esp+28h]
  10001BCD: 57                 push        edi
  10001BCE: 8B C3              mov         eax,ebx
  10001BD0: 8B CB              mov         ecx,ebx
  10001BD2: 8B D3              mov         edx,ebx
  10001BD4: C6 46 21 53        mov         byte ptr [esi+21h],53h
  10001BD8: C1 E8 18           shr         eax,18h
  10001BDB: C1 E9 10           shr         ecx,10h
  10001BDE: C1 EA 08           shr         edx,8
  10001BE1: 88 46 26           mov         byte ptr [esi+26h],al
  10001BE4: 88 4E 27           mov         byte ptr [esi+27h],cl
  10001BE7: 88 56 28           mov         byte ptr [esi+28h],dl
  10001BEA: 88 5E 29           mov         byte ptr [esi+29h],bl
  10001BED: E8 AE 35 00 00     call        100051A0
  10001BF2: 83 C4 04           add         esp,4
  10001BF5: 84 C0              test        al,al
  10001BF7: 5F                 pop         edi
  10001BF8: 74 4A              je          10001C44
  10001BFA: 33 C9              xor         ecx,ecx
  10001BFC: 8A 6E 3D           mov         ch,byte ptr [esi+3Dh]
  10001BFF: 8A 4E 3E           mov         cl,byte ptr [esi+3Eh]
  10001C02: 66 81 F9 00 20     cmp         cx,2000h
  10001C07: 74 3B              je          10001C44
  10001C09: 8D 54 24 0C        lea         edx,[esp+0Ch]
  10001C0D: 8B CE              mov         ecx,esi
  10001C0F: 52                 push        edx
  10001C10: 55                 push        ebp
  10001C11: E8 9A FE FF FF     call        10001AB0
  10001C16: 83 7C 24 0C 06     cmp         dword ptr [esp+0Ch],6
  10001C1B: 75 25              jne         10001C42
  10001C1D: 8A 44 24 28        mov         al,byte ptr [esp+28h]
  10001C21: 84 C0              test        al,al
  10001C23: 75 0B              jne         10001C30
  10001C25: 5E                 pop         esi
  10001C26: 5D                 pop         ebp
  10001C27: B0 01              mov         al,1
  10001C29: 5B                 pop         ebx
  10001C2A: 83 C4 10           add         esp,10h
  10001C2D: C2 0C 00           ret         0Ch
  10001C30: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10001C34: 5E                 pop         esi
  10001C35: 3B C3              cmp         eax,ebx
  10001C37: 5D                 pop         ebp
  10001C38: 0F 94 C0           sete        al
  10001C3B: 5B                 pop         ebx
  10001C3C: 83 C4 10           add         esp,10h
  10001C3F: C2 0C 00           ret         0Ch
  10001C42: 32 C0              xor         al,al
  10001C44: 5E                 pop         esi
  10001C45: 5D                 pop         ebp
  10001C46: 5B                 pop         ebx
  10001C47: 83 C4 10           add         esp,10h
  10001C4A: C2 0C 00           ret         0Ch
  10001C4D: 90                 nop
  10001C4E: 90                 nop
  10001C4F: 90                 nop
  10001C50: 83 EC 34           sub         esp,34h
  10001C53: 53                 push        ebx
  10001C54: 56                 push        esi
  10001C55: 57                 push        edi
  10001C56: 8B F9              mov         edi,ecx
  10001C58: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10001C5C: 32 DB              xor         bl,bl
  10001C5E: E8 1D 55 00 00     call        10007180
  10001C63: 8B F0              mov         esi,eax
  10001C65: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  10001C69: 85 C0              test        eax,eax
  10001C6B: 0F 84 CF 00 00 00  je          10001D40
  10001C71: 55                 push        ebp
  10001C72: 6A 0A              push        0Ah
  10001C74: 6A 22              push        22h
  10001C76: 56                 push        esi
  10001C77: 8D 6F 08           lea         ebp,[edi+8]
  10001C7A: 6A 08              push        8
  10001C7C: 50                 push        eax
  10001C7D: 55                 push        ebp
  10001C7E: 8B CF              mov         ecx,edi
  10001C80: E8 5B F4 FF FF     call        100010E0
  10001C85: 55                 push        ebp
  10001C86: C6 47 21 51        mov         byte ptr [edi+21h],51h
  10001C8A: C6 47 29 22        mov         byte ptr [edi+29h],22h
  10001C8E: E8 0D 35 00 00     call        100051A0
  10001C93: 83 C4 04           add         esp,4
  10001C96: 84 C0              test        al,al
  10001C98: 5D                 pop         ebp
  10001C99: 0F 84 88 00 00 00  je          10001D27
  10001C9F: 33 C0              xor         eax,eax
  10001CA1: 8A 67 3D           mov         ah,byte ptr [edi+3Dh]
  10001CA4: 8A 47 3E           mov         al,byte ptr [edi+3Eh]
  10001CA7: 66 3D 00 20        cmp         ax,2000h
  10001CAB: 74 7A              je          10001D27
  10001CAD: 8A 4E 02           mov         cl,byte ptr [esi+2]
  10001CB0: 8B 44 24 48        mov         eax,dword ptr [esp+48h]
  10001CB4: 83 E1 03           and         ecx,3
  10001CB7: 89 08              mov         dword ptr [eax],ecx
  10001CB9: 8A 56 02           mov         dl,byte ptr [esi+2]
  10001CBC: C1 EA 02           shr         edx,2
  10001CBF: 83 E2 03           and         edx,3
  10001CC2: 89 50 04           mov         dword ptr [eax+4],edx
  10001CC5: 8A 4E 02           mov         cl,byte ptr [esi+2]
  10001CC8: 80 E1 10           and         cl,10h
  10001CCB: 80 F9 10           cmp         cl,10h
  10001CCE: 0F 94 C2           sete        dl
  10001CD1: 88 50 09           mov         byte ptr [eax+9],dl
  10001CD4: 8A 4E 07           mov         cl,byte ptr [esi+7]
  10001CD7: 83 E1 03           and         ecx,3
  10001CDA: BA 01 00 00 00     mov         edx,1
  10001CDF: 89 48 0A           mov         dword ptr [eax+0Ah],ecx
  10001CE2: 8B 08              mov         ecx,dword ptr [eax]
  10001CE4: 83 F9 03           cmp         ecx,3
  10001CE7: 75 0E              jne         10001CF7
  10001CE9: 5F                 pop         edi
  10001CEA: 88 50 08           mov         byte ptr [eax+8],dl
  10001CED: 5E                 pop         esi
  10001CEE: 8A C2              mov         al,dl
  10001CF0: 5B                 pop         ebx
  10001CF1: 83 C4 34           add         esp,34h
  10001CF4: C2 08 00           ret         8
  10001CF7: F6 46 02 0F        test        byte ptr [esi+2],0Fh
  10001CFB: 75 1A              jne         10001D17
  10001CFD: 38 56 03           cmp         byte ptr [esi+3],dl
  10001D00: 75 15              jne         10001D17
  10001D02: 38 56 04           cmp         byte ptr [esi+4],dl
  10001D05: 75 10              jne         10001D17
  10001D07: 8B CA              mov         ecx,edx
  10001D09: 5F                 pop         edi
  10001D0A: 88 48 08           mov         byte ptr [eax+8],cl
  10001D0D: 5E                 pop         esi
  10001D0E: 8A C2              mov         al,dl
  10001D10: 5B                 pop         ebx
  10001D11: 83 C4 34           add         esp,34h
  10001D14: C2 08 00           ret         8
  10001D17: 33 C9              xor         ecx,ecx
  10001D19: 5F                 pop         edi
  10001D1A: 88 48 08           mov         byte ptr [eax+8],cl
  10001D1D: 5E                 pop         esi
  10001D1E: 8A C2              mov         al,dl
  10001D20: 5B                 pop         ebx
  10001D21: 83 C4 34           add         esp,34h
  10001D24: C2 08 00           ret         8
  10001D27: 8B 44 24 48        mov         eax,dword ptr [esp+48h]
  10001D2B: 32 C9              xor         cl,cl
  10001D2D: C7 00 04 00 00 00  mov         dword ptr [eax],4
  10001D33: C7 40 04 04 00 00  mov         dword ptr [eax+4],4
            00
  10001D3A: 88 48 08           mov         byte ptr [eax+8],cl
  10001D3D: 88 48 09           mov         byte ptr [eax+9],cl
  10001D40: 5F                 pop         edi
  10001D41: 8A C3              mov         al,bl
  10001D43: 5E                 pop         esi
  10001D44: 5B                 pop         ebx
  10001D45: 83 C4 34           add         esp,34h
  10001D48: C2 08 00           ret         8
  10001D4B: 90                 nop
  10001D4C: 90                 nop
  10001D4D: 90                 nop
  10001D4E: 90                 nop
  10001D4F: 90                 nop
  10001D50: 56                 push        esi
  10001D51: 8B F1              mov         esi,ecx
  10001D53: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001D57: 32 C0              xor         al,al
  10001D59: 85 C9              test        ecx,ecx
  10001D5B: 74 69              je          10001DC6
  10001D5D: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10001D61: 53                 push        ebx
  10001D62: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10001D66: 57                 push        edi
  10001D67: 8B C3              mov         eax,ebx
  10001D69: 6A 0A              push        0Ah
  10001D6B: 25 FF FF 00 00     and         eax,0FFFFh
  10001D70: 8D 7E 08           lea         edi,[esi+8]
  10001D73: 50                 push        eax
  10001D74: 52                 push        edx
  10001D75: 6A 08              push        8
  10001D77: 51                 push        ecx
  10001D78: 57                 push        edi
  10001D79: 8B CE              mov         ecx,esi
  10001D7B: E8 60 F3 FF FF     call        100010E0
  10001D80: 66 8B 44 24 14     mov         ax,word ptr [esp+14h]
  10001D85: 33 C9              xor         ecx,ecx
  10001D87: 33 D2              xor         edx,edx
  10001D89: 8A CC              mov         cl,ah
  10001D8B: 8A D7              mov         dl,bh
  10001D8D: 57                 push        edi
  10001D8E: C6 46 21 46        mov         byte ptr [esi+21h],46h
  10001D92: C6 46 22 02        mov         byte ptr [esi+22h],2
  10001D96: 88 4E 23           mov         byte ptr [esi+23h],cl
  10001D99: 88 46 24           mov         byte ptr [esi+24h],al
  10001D9C: 88 56 28           mov         byte ptr [esi+28h],dl
  10001D9F: 88 5E 29           mov         byte ptr [esi+29h],bl
  10001DA2: E8 F9 33 00 00     call        100051A0
  10001DA7: 83 C4 04           add         esp,4
  10001DAA: 84 C0              test        al,al
  10001DAC: 5F                 pop         edi
  10001DAD: 5B                 pop         ebx
  10001DAE: 74 14              je          10001DC4
  10001DB0: 33 C0              xor         eax,eax
  10001DB2: 8A 66 3D           mov         ah,byte ptr [esi+3Dh]
  10001DB5: 8A 46 3E           mov         al,byte ptr [esi+3Eh]
  10001DB8: 66 3D 00 20        cmp         ax,2000h
  10001DBC: 74 06              je          10001DC4
  10001DBE: B0 01              mov         al,1
  10001DC0: 5E                 pop         esi
  10001DC1: C2 10 00           ret         10h
  10001DC4: 32 C0              xor         al,al
  10001DC6: 5E                 pop         esi
  10001DC7: C2 10 00           ret         10h
  10001DCA: 90                 nop
  10001DCB: 90                 nop
  10001DCC: 90                 nop
  10001DCD: 90                 nop
  10001DCE: 90                 nop
  10001DCF: 90                 nop
  10001DD0: 83 EC 20           sub         esp,20h
  10001DD3: 56                 push        esi
  10001DD4: 8B F1              mov         esi,ecx
  10001DD6: 57                 push        edi
  10001DD7: 8D 4C 24 08        lea         ecx,[esp+8]
  10001DDB: E8 A0 53 00 00     call        10007180
  10001DE0: 8B F8              mov         edi,eax
  10001DE2: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10001DE6: 32 C9              xor         cl,cl
  10001DE8: 85 C0              test        eax,eax
  10001DEA: 0F 84 82 00 00 00  je          10001E72
  10001DF0: 55                 push        ebp
  10001DF1: 6A 0A              push        0Ah
  10001DF3: 6A 10              push        10h
  10001DF5: 57                 push        edi
  10001DF6: 8D 6E 08           lea         ebp,[esi+8]
  10001DF9: 6A 08              push        8
  10001DFB: 50                 push        eax
  10001DFC: 55                 push        ebp
  10001DFD: 8B CE              mov         ecx,esi
  10001DFF: E8 DC F2 FF FF     call        100010E0
  10001E04: 55                 push        ebp
  10001E05: C6 46 21 4A        mov         byte ptr [esi+21h],4Ah
  10001E09: C6 46 22 01        mov         byte ptr [esi+22h],1
  10001E0D: C6 46 25 10        mov         byte ptr [esi+25h],10h
  10001E11: C6 46 28 00        mov         byte ptr [esi+28h],0
  10001E15: C6 46 29 10        mov         byte ptr [esi+29h],10h
  10001E19: E8 82 33 00 00     call        100051A0
  10001E1E: 83 C4 04           add         esp,4
  10001E21: 84 C0              test        al,al
  10001E23: 5D                 pop         ebp
  10001E24: 74 42              je          10001E68
  10001E26: 33 C0              xor         eax,eax
  10001E28: 8A 66 3D           mov         ah,byte ptr [esi+3Dh]
  10001E2B: 8A 46 3E           mov         al,byte ptr [esi+3Eh]
  10001E2E: 66 3D 00 20        cmp         ax,2000h
  10001E32: 74 34              je          10001E68
  10001E34: 8A 4F 04           mov         cl,byte ptr [edi+4]
  10001E37: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10001E3B: 83 E1 0F           and         ecx,0Fh
  10001E3E: 89 08              mov         dword ptr [eax],ecx
  10001E40: 8A 57 05           mov         dl,byte ptr [edi+5]
  10001E43: 80 E2 02           and         dl,2
  10001E46: 80 FA 02           cmp         dl,2
  10001E49: 0F 94 C1           sete        cl
  10001E4C: 88 48 04           mov         byte ptr [eax+4],cl
  10001E4F: 8A 57 05           mov         dl,byte ptr [edi+5]
  10001E52: 80 E2 01           and         dl,1
  10001E55: 5F                 pop         edi
  10001E56: 80 FA 01           cmp         dl,1
  10001E59: 5E                 pop         esi
  10001E5A: 0F 94 C1           sete        cl
  10001E5D: 88 48 05           mov         byte ptr [eax+5],cl
  10001E60: B0 01              mov         al,1
  10001E62: 83 C4 20           add         esp,20h
  10001E65: C2 08 00           ret         8
  10001E68: 5F                 pop         edi
  10001E69: 32 C0              xor         al,al
  10001E6B: 5E                 pop         esi
  10001E6C: 83 C4 20           add         esp,20h
  10001E6F: C2 08 00           ret         8
  10001E72: 5F                 pop         edi
  10001E73: 8A C1              mov         al,cl
  10001E75: 5E                 pop         esi
  10001E76: 83 C4 20           add         esp,20h
  10001E79: C2 08 00           ret         8
  10001E7C: 90                 nop
  10001E7D: 90                 nop
  10001E7E: 90                 nop
  10001E7F: 90                 nop
  10001E80: 83 EC 20           sub         esp,20h
  10001E83: 53                 push        ebx
  10001E84: 55                 push        ebp
  10001E85: 56                 push        esi
  10001E86: 8B F1              mov         esi,ecx
  10001E88: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10001E8C: E8 EF 52 00 00     call        10007180
  10001E91: 8B E8              mov         ebp,eax
  10001E93: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10001E97: 32 DB              xor         bl,bl
  10001E99: 85 C0              test        eax,eax
  10001E9B: 74 58              je          10001EF5
  10001E9D: 57                 push        edi
  10001E9E: 6A 0A              push        0Ah
  10001EA0: 6A 10              push        10h
  10001EA2: 55                 push        ebp
  10001EA3: 8D 7E 08           lea         edi,[esi+8]
  10001EA6: 6A 08              push        8
  10001EA8: 50                 push        eax
  10001EA9: 57                 push        edi
  10001EAA: 8B CE              mov         ecx,esi
  10001EAC: E8 2F F2 FF FF     call        100010E0
  10001EB1: 57                 push        edi
  10001EB2: C6 46 21 4A        mov         byte ptr [esi+21h],4Ah
  10001EB6: C6 46 22 01        mov         byte ptr [esi+22h],1
  10001EBA: C6 46 25 02        mov         byte ptr [esi+25h],2
  10001EBE: 88 5E 28           mov         byte ptr [esi+28h],bl
  10001EC1: C6 46 29 10        mov         byte ptr [esi+29h],10h
  10001EC5: E8 D6 32 00 00     call        100051A0
  10001ECA: 83 C4 04           add         esp,4
  10001ECD: 84 C0              test        al,al
  10001ECF: 5F                 pop         edi
  10001ED0: 74 23              je          10001EF5
  10001ED2: 33 C0              xor         eax,eax
  10001ED4: 8A 66 3D           mov         ah,byte ptr [esi+3Dh]
  10001ED7: 8A 46 3E           mov         al,byte ptr [esi+3Eh]
  10001EDA: 66 3D 00 20        cmp         ax,2000h
  10001EDE: 74 15              je          10001EF5
  10001EE0: 8A 4D 05           mov         cl,byte ptr [ebp+5]
  10001EE3: 5E                 pop         esi
  10001EE4: 80 E1 0F           and         cl,0Fh
  10001EE7: 5D                 pop         ebp
  10001EE8: 80 F9 01           cmp         cl,1
  10001EEB: 5B                 pop         ebx
  10001EEC: 0F 94 C0           sete        al
  10001EEF: 83 C4 20           add         esp,20h
  10001EF2: C2 04 00           ret         4
  10001EF5: 5E                 pop         esi
  10001EF6: 8A C3              mov         al,bl
  10001EF8: 5D                 pop         ebp
  10001EF9: 5B                 pop         ebx
  10001EFA: 83 C4 20           add         esp,20h
  10001EFD: C2 04 00           ret         4
  10001F00: 83 E9 04           sub         ecx,4
  10001F03: E9 58 F1 FF FF     jmp         10001060
  10001F08: CC                 int         3
  10001F09: CC                 int         3
  10001F0A: CC                 int         3
  10001F0B: CC                 int         3
  10001F0C: CC                 int         3
  10001F0D: CC                 int         3
  10001F0E: CC                 int         3
  10001F0F: CC                 int         3
  10001F10: 6A FF              push        0FFFFFFFFh
  10001F12: 68 C4 7F 01 10     push        10017FC4h
  10001F17: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10001F1D: 50                 push        eax
  10001F1E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10001F25: 81 EC C4 00 00 00  sub         esp,0C4h
  10001F2B: 53                 push        ebx
  10001F2C: 55                 push        ebp
  10001F2D: 56                 push        esi
  10001F2E: 57                 push        edi
  10001F2F: 8B E9              mov         ebp,ecx
  10001F31: 83 EC 20           sub         esp,20h
  10001F34: B9 07 00 00 00     mov         ecx,7
  10001F39: 8D B4 24 08 01 00  lea         esi,[esp+00000108h]
            00
  10001F40: 8B FC              mov         edi,esp
  10001F42: 8B 84 24 04 01 00  mov         eax,dword ptr [esp+00000104h]
            00
  10001F49: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10001F4B: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10001F4D: 50                 push        eax
  10001F4E: 8B CD              mov         ecx,ebp
  10001F50: 89 6C 24 38        mov         dword ptr [esp+38h],ebp
  10001F54: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10001F55: E8 76 1A 00 00     call        100039D0
  10001F5A: 8B 0D B8 E4 01 10  mov         ecx,dword ptr ds:[1001E4B8h]
  10001F60: 33 F6              xor         esi,esi
  10001F62: 89 B4 24 DC 00 00  mov         dword ptr [esp+000000DCh],esi
            00
  10001F69: 89 4D 4C           mov         dword ptr [ebp+4Ch],ecx
  10001F6C: 8D 5D 4A           lea         ebx,[ebp+4Ah]
  10001F6F: C7 45 00 90 93 01  mov         dword ptr [ebp],10019390h
            10
  10001F76: C6 84 24 DC 00 00  mov         byte ptr [esp+000000DCh],1
            00 01
  10001F7E: 66 C7 03 FF FF     mov         word ptr [ebx],0FFFFh
  10001F83: A1 5C 19 02 10     mov         eax,dword ptr ds:[1002195Ch]
  10001F88: 3B C6              cmp         eax,esi
  10001F8A: 0F 85 24 03 00 00  jne         100022B4
  10001F90: B9 25 00 00 00     mov         ecx,25h
  10001F95: 33 C0              xor         eax,eax
  10001F97: 8D 7C 24 40        lea         edi,[esp+40h]
  10001F9B: 8D 54 24 40        lea         edx,[esp+40h]
  10001F9F: F3 AB              rep stos    dword ptr es:[edi]
  10001FA1: 52                 push        edx
  10001FA2: C6 05 58 19 02 10  mov         byte ptr ds:[10021958h],0
            00
  10001FA9: 89 35 54 19 02 10  mov         dword ptr ds:[10021954h],esi
  10001FAF: C7 44 24 44 94 00  mov         dword ptr [esp+44h],94h
            00 00
  10001FB7: FF 15 80 91 01 10  call        dword ptr ds:[10019180h]    ; KERNEL32.dll!GetVersionExA
  10001FBD: 8B 44 24 50        mov         eax,dword ptr [esp+50h]
  10001FC1: 83 F8 02           cmp         eax,2
  10001FC4: 75 12              jne         10001FD8
  10001FC6: 68 2C E2 01 10     push        1001E22Ch    ; "sonypvi2.dll"
  10001FCB: FF 15 08 92 01 10  call        dword ptr ds:[10019208h]    ; KERNEL32.dll!LoadLibraryA
  10001FD1: A3 54 19 02 10     mov         dword ptr ds:[10021954h],eax
  10001FD6: EB 23              jmp         10001FFB
  10001FD8: 83 F8 01           cmp         eax,1
  10001FDB: 75 19              jne         10001FF6
  10001FDD: 83 7C 24 48 5A     cmp         dword ptr [esp+48h],5Ah
  10001FE2: 75 12              jne         10001FF6
  10001FE4: 68 1C E2 01 10     push        1001E21Ch    ; "sonypvi1.dll"
  10001FE9: FF 15 08 92 01 10  call        dword ptr ds:[10019208h]    ; KERNEL32.dll!LoadLibraryA
  10001FEF: A3 54 19 02 10     mov         dword ptr ds:[10021954h],eax
  10001FF4: EB 05              jmp         10001FFB
  10001FF6: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  10001FFB: 3B C6              cmp         eax,esi
  10001FFD: 0F 84 CC 03 00 00  je          100023CF
  10002003: 8B 35 8C 91 01 10  mov         esi,dword ptr ds:[1001918Ch]    ; KERNEL32.dll!GetProcAddress
  10002009: 68 14 E2 01 10     push        1001E214h    ; "dvrOpen"
  1000200E: 50                 push        eax
  1000200F: FF D6              call        esi
  10002011: A3 50 19 02 10     mov         dword ptr ds:[10021950h],eax
  10002016: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  1000201B: 68 08 E2 01 10     push        1001E208h    ; "dvrOpenEx"
  10002020: 50                 push        eax
  10002021: FF D6              call        esi
  10002023: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  10002029: 68 FC E1 01 10     push        1001E1FCh    ; "dvrClose"
  1000202E: 51                 push        ecx
  1000202F: A3 4C 19 02 10     mov         dword ptr ds:[1002194Ch],eax
  10002034: FF D6              call        esi
  10002036: 8B 15 54 19 02 10  mov         edx,dword ptr ds:[10021954h]
  1000203C: 68 EC E1 01 10     push        1001E1ECh    ; "dvrMediaEject"
  10002041: 52                 push        edx
  10002042: A3 48 19 02 10     mov         dword ptr ds:[10021948h],eax
  10002047: FF D6              call        esi
  10002049: A3 44 19 02 10     mov         dword ptr ds:[10021944h],eax
  1000204E: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  10002053: 68 DC E1 01 10     push        1001E1DCh    ; "dvrMediaStatus"
  10002058: 50                 push        eax
  10002059: FF D6              call        esi
  1000205B: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  10002061: 68 D0 E1 01 10     push        1001E1D0h    ; "dvrTestUnit"
  10002066: 51                 push        ecx
  10002067: A3 40 19 02 10     mov         dword ptr ds:[10021940h],eax
  1000206C: FF D6              call        esi
  1000206E: 8B 15 54 19 02 10  mov         edx,dword ptr ds:[10021954h]
  10002074: 68 C0 E1 01 10     push        1001E1C0h    ; "dvrMediaLock"
  10002079: 52                 push        edx
  1000207A: A3 3C 19 02 10     mov         dword ptr ds:[1002193Ch],eax
  1000207F: FF D6              call        esi
  10002081: A3 38 19 02 10     mov         dword ptr ds:[10021938h],eax
  10002086: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  1000208B: 68 A8 E1 01 10     push        1001E1A8h    ; "dvrCheckEjectRequire"
  10002090: 50                 push        eax
  10002091: FF D6              call        esi
  10002093: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  10002099: 68 98 E1 01 10     push        1001E198h    ; "dvrMediaFormatR"
  1000209E: 51                 push        ecx
  1000209F: A3 34 19 02 10     mov         dword ptr ds:[10021934h],eax
  100020A4: FF D6              call        esi
  100020A6: 8B 15 54 19 02 10  mov         edx,dword ptr ds:[10021954h]
  100020AC: 68 84 E1 01 10     push        1001E184h    ; "dvrMediaFormatBlank"
  100020B1: 52                 push        edx
  100020B2: A3 30 19 02 10     mov         dword ptr ds:[10021930h],eax
  100020B7: FF D6              call        esi
  100020B9: A3 2C 19 02 10     mov         dword ptr ds:[1002192Ch],eax
  100020BE: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  100020C3: 68 78 E1 01 10     push        1001E178h    ; "dvrWrite"
  100020C8: 50                 push        eax
  100020C9: FF D6              call        esi
  100020CB: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  100020D1: 68 78 E1 01 10     push        1001E178h    ; "dvrWrite"
  100020D6: 51                 push        ecx
  100020D7: A3 28 19 02 10     mov         dword ptr ds:[10021928h],eax
  100020DC: FF D6              call        esi
  100020DE: 8B 15 54 19 02 10  mov         edx,dword ptr ds:[10021954h]
  100020E4: 68 60 E1 01 10     push        1001E160h    ; "dvrGetMediaCopyright"
  100020E9: 52                 push        edx
  100020EA: A3 24 19 02 10     mov         dword ptr ds:[10021924h],eax
  100020EF: FF D6              call        esi
  100020F1: A3 20 19 02 10     mov         dword ptr ds:[10021920h],eax
  100020F6: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  100020FB: 68 48 E1 01 10     push        1001E148h    ; "dvrGetSectorCopyright"
  10002100: 50                 push        eax
  10002101: FF D6              call        esi
  10002103: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  10002109: 68 38 E1 01 10     push        1001E138h    ; "dvrGetLastSense"
  1000210E: 51                 push        ecx
  1000210F: A3 1C 19 02 10     mov         dword ptr ds:[1002191Ch],eax
  10002114: FF D6              call        esi
  10002116: 8B 15 54 19 02 10  mov         edx,dword ptr ds:[10021954h]
  1000211C: 68 1C E1 01 10     push        1001E11Ch    ; "dvrGetWritedSectorforINC"
  10002121: 52                 push        edx
  10002122: A3 18 19 02 10     mov         dword ptr ds:[10021918h],eax
  10002127: FF D6              call        esi
  10002129: A3 14 19 02 10     mov         dword ptr ds:[10021914h],eax
  1000212E: 68 00 E1 01 10     push        1001E100h    ; "dvrGetWritedSectorforROW"
  10002133: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  10002138: 50                 push        eax
  10002139: FF D6              call        esi
  1000213B: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  10002141: 68 EC E0 01 10     push        1001E0ECh    ; "dvrTmpFormatInfo"
  10002146: 51                 push        ecx
  10002147: A3 10 19 02 10     mov         dword ptr ds:[10021910h],eax
  1000214C: FF D6              call        esi
  1000214E: 8B 15 54 19 02 10  mov         edx,dword ptr ds:[10021954h]
  10002154: 68 DC E0 01 10     push        1001E0DCh    ; "dvrGetVolInfo"
  10002159: 52                 push        edx
  1000215A: A3 0C 19 02 10     mov         dword ptr ds:[1002190Ch],eax
  1000215F: FF D6              call        esi
  10002161: A3 08 19 02 10     mov         dword ptr ds:[10021908h],eax
  10002166: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  1000216B: 68 CC E0 01 10     push        1001E0CCh    ; "dvrDeviceBusy"
  10002170: 50                 push        eax
  10002171: FF D6              call        esi
  10002173: 8B 0D 54 19 02 10  mov         ecx,dword ptr ds:[10021954h]
  10002179: 68 B8 E0 01 10     push        1001E0B8h    ; "dvrGetDeviceInfo"
  1000217E: 51                 push        ecx
  1000217F: A3 04 19 02 10     mov         dword ptr ds:[10021904h],eax
  10002184: FF D6              call        esi
  10002186: 8B 0D 50 19 02 10  mov         ecx,dword ptr ds:[10021950h]
  1000218C: A3 00 19 02 10     mov         dword ptr ds:[10021900h],eax
  10002191: 85 C9              test        ecx,ecx
  10002193: 0F 84 36 02 00 00  je          100023CF
  10002199: 8B 0D 4C 19 02 10  mov         ecx,dword ptr ds:[1002194Ch]
  1000219F: 85 C9              test        ecx,ecx
  100021A1: 0F 84 28 02 00 00  je          100023CF
  100021A7: 8B 0D 48 19 02 10  mov         ecx,dword ptr ds:[10021948h]
  100021AD: 85 C9              test        ecx,ecx
  100021AF: 0F 84 1A 02 00 00  je          100023CF
  100021B5: 8B 0D 44 19 02 10  mov         ecx,dword ptr ds:[10021944h]
  100021BB: 85 C9              test        ecx,ecx
  100021BD: 0F 84 0C 02 00 00  je          100023CF
  100021C3: 8B 0D 40 19 02 10  mov         ecx,dword ptr ds:[10021940h]
  100021C9: 85 C9              test        ecx,ecx
  100021CB: 0F 84 FE 01 00 00  je          100023CF
  100021D1: 8B 0D 3C 19 02 10  mov         ecx,dword ptr ds:[1002193Ch]
  100021D7: 85 C9              test        ecx,ecx
  100021D9: 0F 84 F0 01 00 00  je          100023CF
  100021DF: 8B 0D 38 19 02 10  mov         ecx,dword ptr ds:[10021938h]
  100021E5: 85 C9              test        ecx,ecx
  100021E7: 0F 84 E2 01 00 00  je          100023CF
  100021ED: 8B 0D 34 19 02 10  mov         ecx,dword ptr ds:[10021934h]
  100021F3: 85 C9              test        ecx,ecx
  100021F5: 0F 84 D4 01 00 00  je          100023CF
  100021FB: 8B 0D 30 19 02 10  mov         ecx,dword ptr ds:[10021930h]
  10002201: 85 C9              test        ecx,ecx
  10002203: 0F 84 C6 01 00 00  je          100023CF
  10002209: 8B 0D 2C 19 02 10  mov         ecx,dword ptr ds:[1002192Ch]
  1000220F: 85 C9              test        ecx,ecx
  10002211: 0F 84 B8 01 00 00  je          100023CF
  10002217: 8B 0D 28 19 02 10  mov         ecx,dword ptr ds:[10021928h]
  1000221D: 85 C9              test        ecx,ecx
  1000221F: 0F 84 AA 01 00 00  je          100023CF
  10002225: 8B 0D 24 19 02 10  mov         ecx,dword ptr ds:[10021924h]
  1000222B: 85 C9              test        ecx,ecx
  1000222D: 0F 84 9C 01 00 00  je          100023CF
  10002233: 8B 0D 20 19 02 10  mov         ecx,dword ptr ds:[10021920h]
  10002239: 85 C9              test        ecx,ecx
  1000223B: 0F 84 8E 01 00 00  je          100023CF
  10002241: 8B 0D 1C 19 02 10  mov         ecx,dword ptr ds:[1002191Ch]
  10002247: 85 C9              test        ecx,ecx
  10002249: 0F 84 80 01 00 00  je          100023CF
  1000224F: 8B 0D 18 19 02 10  mov         ecx,dword ptr ds:[10021918h]
  10002255: 85 C9              test        ecx,ecx
  10002257: 0F 84 72 01 00 00  je          100023CF
  1000225D: 8B 0D 14 19 02 10  mov         ecx,dword ptr ds:[10021914h]
  10002263: 85 C9              test        ecx,ecx
  10002265: 0F 84 64 01 00 00  je          100023CF
  1000226B: 8B 0D 10 19 02 10  mov         ecx,dword ptr ds:[10021910h]
  10002271: 85 C9              test        ecx,ecx
  10002273: 0F 84 56 01 00 00  je          100023CF
  10002279: 8B 0D 0C 19 02 10  mov         ecx,dword ptr ds:[1002190Ch]
  1000227F: 85 C9              test        ecx,ecx
  10002281: 0F 84 48 01 00 00  je          100023CF
  10002287: 8B 0D 08 19 02 10  mov         ecx,dword ptr ds:[10021908h]
  1000228D: 85 C9              test        ecx,ecx
  1000228F: 0F 84 3A 01 00 00  je          100023CF
  10002295: 8B 0D 04 19 02 10  mov         ecx,dword ptr ds:[10021904h]
  1000229B: 85 C9              test        ecx,ecx
  1000229D: 0F 84 2C 01 00 00  je          100023CF
  100022A3: 85 C0              test        eax,eax
  100022A5: 0F 84 24 01 00 00  je          100023CF
  100022AB: C6 05 58 19 02 10  mov         byte ptr ds:[10021958h],1
            01
  100022B2: EB 0D              jmp         100022C1
  100022B4: A0 58 19 02 10     mov         al,byte ptr ds:[10021958h]
  100022B9: 84 C0              test        al,al
  100022BB: 0F 84 0E 01 00 00  je          100023CF
  100022C1: 8B 15 5C 19 02 10  mov         edx,dword ptr ds:[1002195Ch]
  100022C7: 42                 inc         edx
  100022C8: 89 15 5C 19 02 10  mov         dword ptr ds:[1002195Ch],edx
  100022CE: 8B 15 B8 E4 01 10  mov         edx,dword ptr ds:[1001E4B8h]
  100022D4: 89 54 24 10        mov         dword ptr [esp+10h],edx
  100022D8: 8B 84 24 EA 00 00  mov         eax,dword ptr [esp+000000EAh]
            00
  100022DF: 8D 4C 24 10        lea         ecx,[esp+10h]
  100022E3: 25 FF 00 00 00     and         eax,0FFh
  100022E8: C6 84 24 DC 00 00  mov         byte ptr [esp+000000DCh],2
            00 02
  100022F0: 50                 push        eax
  100022F1: 68 B0 E0 01 10     push        1001E0B0h    ; "Ddx%d"
  100022F6: 51                 push        ecx
  100022F7: E8 7F F4 00 00     call        1001177B
  100022FC: 83 C4 0C           add         esp,0Ch
  100022FF: 8D 4C 24 10        lea         ecx,[esp+10h]
  10002303: 53                 push        ebx
  10002304: 6A 05              push        5
  10002306: E8 EE FB 00 00     call        10011EF9
  1000230B: 50                 push        eax
  1000230C: FF 15 50 19 02 10  call        dword ptr ds:[10021950h]
  10002312: 6A 05              push        5
  10002314: 8D 4C 24 14        lea         ecx,[esp+14h]
  10002318: 8B F0              mov         esi,eax
  1000231A: E8 29 FC 00 00     call        10011F48
  1000231F: 85 F6              test        esi,esi
  10002321: 0F 85 97 00 00 00  jne         100023BE
  10002327: 6A 01              push        1
  10002329: 8B CD              mov         ecx,ebp
  1000232B: E8 70 02 00 00     call        100025A0
  10002330: 8D 54 24 10        lea         edx,[esp+10h]
  10002334: 8D 4D 4C           lea         ecx,[ebp+4Ch]
  10002337: 52                 push        edx
  10002338: E8 45 FB 00 00     call        10011E82
  1000233D: 66 8B 0B           mov         cx,word ptr [ebx]
  10002340: 8D 44 24 18        lea         eax,[esp+18h]
  10002344: 50                 push        eax
  10002345: 51                 push        ecx
  10002346: FF 15 00 19 02 10  call        dword ptr ds:[10021900h]
  1000234C: 85 C0              test        eax,eax
  1000234E: 75 6E              jne         100023BE
  10002350: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10002354: 8B 54 24 1C        mov         edx,dword ptr [esp+1Ch]
  10002358: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1000235C: 89 8C 24 F6 00 00  mov         dword ptr [esp+000000F6h],ecx
            00
  10002363: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  10002367: 89 94 24 ED 00 00  mov         dword ptr [esp+000000EDh],edx
            00
  1000236E: 8B 54 24 28        mov         edx,dword ptr [esp+28h]
  10002372: 89 84 24 F1 00 00  mov         dword ptr [esp+000000F1h],eax
            00
  10002379: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1000237D: 89 8C 24 02 01 00  mov         dword ptr [esp+00000102h],ecx
            00
  10002384: 8D 7D 08           lea         edi,[ebp+8]
  10002387: B9 07 00 00 00     mov         ecx,7
  1000238C: 8D B4 24 E8 00 00  lea         esi,[esp+000000E8h]
            00
  10002393: 89 94 24 FA 00 00  mov         dword ptr [esp+000000FAh],edx
            00
  1000239A: 89 84 24 FE 00 00  mov         dword ptr [esp+000000FEh],eax
            00
  100023A1: C6 84 24 F5 00 00  mov         byte ptr [esp+000000F5h],0
            00 00
  100023A9: C6 84 24 06 01 00  mov         byte ptr [esp+00000106h],0
            00 00
  100023B1: C6 84 24 EC 00 00  mov         byte ptr [esp+000000ECh],5
            00 05
  100023B9: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100023BB: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100023BD: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100023BE: 8D 4C 24 10        lea         ecx,[esp+10h]
  100023C2: C6 84 24 DC 00 00  mov         byte ptr [esp+000000DCh],1
            00 01
  100023CA: E8 0A FA 00 00     call        10011DD9
  100023CF: 8B 8C 24 D4 00 00  mov         ecx,dword ptr [esp+000000D4h]
            00
  100023D6: 5F                 pop         edi
  100023D7: 8B C5              mov         eax,ebp
  100023D9: 5E                 pop         esi
  100023DA: 5D                 pop         ebp
  100023DB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100023E2: 5B                 pop         ebx
  100023E3: 81 C4 D0 00 00 00  add         esp,0D0h
  100023E9: C2 24 00           ret         24h
  100023EC: 90                 nop
  100023ED: 90                 nop
  100023EE: 90                 nop
  100023EF: 90                 nop
  100023F0: B8 30 00 00 00     mov         eax,30h
  100023F5: C2 08 00           ret         8
  100023F8: 90                 nop
  100023F9: 90                 nop
  100023FA: 90                 nop
  100023FB: 90                 nop
  100023FC: 90                 nop
  100023FD: 90                 nop
  100023FE: 90                 nop
  100023FF: 90                 nop
  10002400: 8A 44 24 04        mov         al,byte ptr [esp+4]
  10002404: 56                 push        esi
  10002405: 8B F1              mov         esi,ecx
  10002407: A8 01              test        al,1
  10002409: C7 06 F0 93 01 10  mov         dword ptr [esi],100193F0h
  1000240F: 74 09              je          1000241A
  10002411: 56                 push        esi
  10002412: E8 7D F7 00 00     call        10011B94
  10002417: 83 C4 04           add         esp,4
  1000241A: 8B C6              mov         eax,esi
  1000241C: 5E                 pop         esi
  1000241D: C2 04 00           ret         4
  10002420: 56                 push        esi
  10002421: 8B F1              mov         esi,ecx
  10002423: E8 18 00 00 00     call        10002440
  10002428: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000242D: 74 09              je          10002438
  1000242F: 56                 push        esi
  10002430: E8 5F F7 00 00     call        10011B94
  10002435: 83 C4 04           add         esp,4
  10002438: 8B C6              mov         eax,esi
  1000243A: 5E                 pop         esi
  1000243B: C2 04 00           ret         4
  1000243E: 90                 nop
  1000243F: 90                 nop
  10002440: 6A FF              push        0FFFFFFFFh
  10002442: 68 E3 7F 01 10     push        10017FE3h
  10002447: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000244D: 50                 push        eax
  1000244E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002455: 51                 push        ecx
  10002456: 56                 push        esi
  10002457: 8B F1              mov         esi,ecx
  10002459: 89 74 24 04        mov         dword ptr [esp+4],esi
  1000245D: C7 06 90 93 01 10  mov         dword ptr [esi],10019390h
  10002463: 66 81 7E 4A FF FF  cmp         word ptr [esi+4Ah],0FFFFh
  10002469: C7 44 24 10 01 00  mov         dword ptr [esp+10h],1
            00 00
  10002471: 74 18              je          1000248B
  10002473: 6A 00              push        0
  10002475: E8 26 01 00 00     call        100025A0
  1000247A: 66 8B 46 4A        mov         ax,word ptr [esi+4Ah]
  1000247E: 50                 push        eax
  1000247F: FF 15 48 19 02 10  call        dword ptr ds:[10021948h]
  10002485: 66 C7 46 4A FF FF  mov         word ptr [esi+4Ah],0FFFFh
  1000248B: A1 5C 19 02 10     mov         eax,dword ptr ds:[1002195Ch]
  10002490: 48                 dec         eax
  10002491: A3 5C 19 02 10     mov         dword ptr ds:[1002195Ch],eax
  10002496: 75 17              jne         100024AF
  10002498: A1 54 19 02 10     mov         eax,dword ptr ds:[10021954h]
  1000249D: 85 C0              test        eax,eax
  1000249F: 74 0E              je          100024AF
  100024A1: 50                 push        eax
  100024A2: C6 05 58 19 02 10  mov         byte ptr ds:[10021958h],0
            00
  100024A9: FF 15 7C 91 01 10  call        dword ptr ds:[1001917Ch]    ; KERNEL32.dll!FreeLibrary
  100024AF: 8D 4E 4C           lea         ecx,[esi+4Ch]
  100024B2: C6 44 24 10 00     mov         byte ptr [esp+10h],0
  100024B7: E8 1D F9 00 00     call        10011DD9
  100024BC: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100024C0: C7 06 F0 93 01 10  mov         dword ptr [esi],100193F0h
  100024C6: 5E                 pop         esi
  100024C7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100024CE: 83 C4 10           add         esp,10h
  100024D1: C3                 ret
  100024D2: 90                 nop
  100024D3: 90                 nop
  100024D4: 90                 nop
  100024D5: 90                 nop
  100024D6: 90                 nop
  100024D7: 90                 nop
  100024D8: 90                 nop
  100024D9: 90                 nop
  100024DA: 90                 nop
  100024DB: 90                 nop
  100024DC: 90                 nop
  100024DD: 90                 nop
  100024DE: 90                 nop
  100024DF: 90                 nop
  100024E0: A0 58 19 02 10     mov         al,byte ptr ds:[10021958h]
  100024E5: C3                 ret
  100024E6: 90                 nop
  100024E7: 90                 nop
  100024E8: 90                 nop
  100024E9: 90                 nop
  100024EA: 90                 nop
  100024EB: 90                 nop
  100024EC: 90                 nop
  100024ED: 90                 nop
  100024EE: 90                 nop
  100024EF: 90                 nop
  100024F0: 51                 push        ecx
  100024F1: 66 8B 49 4A        mov         cx,word ptr [ecx+4Ah]
  100024F5: 8D 44 24 02        lea         eax,[esp+2]
  100024F9: 53                 push        ebx
  100024FA: 33 DB              xor         ebx,ebx
  100024FC: 50                 push        eax
  100024FD: 51                 push        ecx
  100024FE: 66 89 5C 24 0E     mov         word ptr [esp+0Eh],bx
  10002503: FF 15 20 19 02 10  call        dword ptr ds:[10021920h]
  10002509: 85 C0              test        eax,eax
  1000250B: 75 0E              jne         1000251B
  1000250D: 8A 44 24 06        mov         al,byte ptr [esp+6]
  10002511: 3A C3              cmp         al,bl
  10002513: 5B                 pop         ebx
  10002514: 0F 95 C0           setne       al
  10002517: 59                 pop         ecx
  10002518: C2 04 00           ret         4
  1000251B: 8A C3              mov         al,bl
  1000251D: 5B                 pop         ebx
  1000251E: 59                 pop         ecx
  1000251F: C2 04 00           ret         4
  10002522: 90                 nop
  10002523: 90                 nop
  10002524: 90                 nop
  10002525: 90                 nop
  10002526: 90                 nop
  10002527: 90                 nop
  10002528: 90                 nop
  10002529: 90                 nop
  1000252A: 90                 nop
  1000252B: 90                 nop
  1000252C: 90                 nop
  1000252D: 90                 nop
  1000252E: 90                 nop
  1000252F: 90                 nop
  10002530: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002534: 57                 push        edi
  10002535: 3D 08 00 00 C0     cmp         eax,0C0000008h
  1000253A: 8B F9              mov         edi,ecx
  1000253C: 74 07              je          10002545
  1000253E: 3D EF 00 00 C0     cmp         eax,0C00000EFh
  10002543: 75 52              jne         10002597
  10002545: 66 81 7F 4A FF FF  cmp         word ptr [edi+4Ah],0FFFFh
  1000254B: 53                 push        ebx
  1000254C: 56                 push        esi
  1000254D: 8D 77 4A           lea         esi,[edi+4Ah]
  10002550: 74 13              je          10002565
  10002552: 6A 00              push        0
  10002554: 8B CF              mov         ecx,edi
  10002556: E8 45 00 00 00     call        100025A0
  1000255B: 66 8B 06           mov         ax,word ptr [esi]
  1000255E: 50                 push        eax
  1000255F: FF 15 48 19 02 10  call        dword ptr ds:[10021948h]
  10002565: 8D 5F 4C           lea         ebx,[edi+4Ch]
  10002568: 56                 push        esi
  10002569: 6A 05              push        5
  1000256B: 8B CB              mov         ecx,ebx
  1000256D: E8 87 F9 00 00     call        10011EF9
  10002572: 50                 push        eax
  10002573: FF 15 50 19 02 10  call        dword ptr ds:[10021950h]
  10002579: 6A FF              push        0FFFFFFFFh
  1000257B: 8B CB              mov         ecx,ebx
  1000257D: E8 C6 F9 00 00     call        10011F48
  10002582: 6A 01              push        1
  10002584: 8B CF              mov         ecx,edi
  10002586: E8 15 00 00 00     call        100025A0
  1000258B: 66 8B 0E           mov         cx,word ptr [esi]
  1000258E: 51                 push        ecx
  1000258F: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  10002595: 5E                 pop         esi
  10002596: 5B                 pop         ebx
  10002597: 5F                 pop         edi
  10002598: C2 04 00           ret         4
  1000259B: 90                 nop
  1000259C: 90                 nop
  1000259D: 90                 nop
  1000259E: 90                 nop
  1000259F: 90                 nop
  100025A0: 8A 54 24 04        mov         dl,byte ptr [esp+4]
  100025A4: 66 8B 49 4A        mov         cx,word ptr [ecx+4Ah]
  100025A8: 33 C0              xor         eax,eax
  100025AA: 80 FA 01           cmp         dl,1
  100025AD: 0F 94 C0           sete        al
  100025B0: 50                 push        eax
  100025B1: 51                 push        ecx
  100025B2: FF 15 38 19 02 10  call        dword ptr ds:[10021938h]
  100025B8: F7 D8              neg         eax
  100025BA: 1B C0              sbb         eax,eax
  100025BC: 40                 inc         eax
  100025BD: C2 04 00           ret         4
  100025C0: 8A 44 24 04        mov         al,byte ptr [esp+4]
  100025C4: 53                 push        ebx
  100025C5: 32 DB              xor         bl,bl
  100025C7: 56                 push        esi
  100025C8: 84 C0              test        al,al
  100025CA: 8B F1              mov         esi,ecx
  100025CC: 74 5A              je          10002628
  100025CE: 55                 push        ebp
  100025CF: 8B 2D 34 91 01 10  mov         ebp,dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  100025D5: 57                 push        edi
  100025D6: 33 FF              xor         edi,edi
  100025D8: 66 8B 46 4A        mov         ax,word ptr [esi+4Ah]
  100025DC: 6A 00              push        0
  100025DE: 50                 push        eax
  100025DF: FF 15 38 19 02 10  call        dword ptr ds:[10021938h]
  100025E5: 66 8B 4E 4A        mov         cx,word ptr [esi+4Ah]
  100025E9: 51                 push        ecx
  100025EA: FF 15 44 19 02 10  call        dword ptr ds:[10021944h]
  100025F0: 3D 10 00 00 C0     cmp         eax,0C0000010h
  100025F5: 75 09              jne         10002600
  100025F7: 68 F4 01 00 00     push        1F4h
  100025FC: FF D5              call        ebp
  100025FE: EB 04              jmp         10002604
  10002600: 85 C0              test        eax,eax
  10002602: 74 08              je          1000260C
  10002604: 47                 inc         edi
  10002605: 83 FF 03           cmp         edi,3
  10002608: 7C CE              jl          100025D8
  1000260A: EB 02              jmp         1000260E
  1000260C: B3 01              mov         bl,1
  1000260E: 66 8B 56 4A        mov         dx,word ptr [esi+4Ah]
  10002612: 52                 push        edx
  10002613: FF 15 48 19 02 10  call        dword ptr ds:[10021948h]
  10002619: 5F                 pop         edi
  1000261A: 66 C7 46 4A FF FF  mov         word ptr [esi+4Ah],0FFFFh
  10002620: 5D                 pop         ebp
  10002621: 8A C3              mov         al,bl
  10002623: 5E                 pop         esi
  10002624: 5B                 pop         ebx
  10002625: C2 04 00           ret         4
  10002628: 8A C3              mov         al,bl
  1000262A: 5E                 pop         esi
  1000262B: 5B                 pop         ebx
  1000262C: C2 04 00           ret         4
  1000262F: 90                 nop
  10002630: 83 EC 0C           sub         esp,0Ch
  10002633: 53                 push        ebx
  10002634: 56                 push        esi
  10002635: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  10002639: 57                 push        edi
  1000263A: 8B F9              mov         edi,ecx
  1000263C: 33 DB              xor         ebx,ebx
  1000263E: 89 5E 08           mov         dword ptr [esi+8],ebx
  10002641: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10002645: 66 8B 4F 4A        mov         cx,word ptr [edi+4Ah]
  10002649: 50                 push        eax
  1000264A: 51                 push        ecx
  1000264B: 89 5C 24 14        mov         dword ptr [esp+14h],ebx
  1000264F: FF 15 34 19 02 10  call        dword ptr ds:[10021934h]
  10002655: 39 5C 24 0C        cmp         dword ptr [esp+0Ch],ebx
  10002659: 74 14              je          1000266F
  1000265B: 3B C3              cmp         eax,ebx
  1000265D: 75 10              jne         1000266F
  1000265F: C7 46 08 01 00 00  mov         dword ptr [esi+8],1
            00
  10002666: 8B 17              mov         edx,dword ptr [edi]
  10002668: 6A 01              push        1
  1000266A: 8B CF              mov         ecx,edi
  1000266C: FF 52 50           call        dword ptr [edx+50h]
  1000266F: 66 8B 47 4A        mov         ax,word ptr [edi+4Ah]
  10002673: 50                 push        eax
  10002674: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  1000267A: 50                 push        eax
  1000267B: 8B CF              mov         ecx,edi
  1000267D: E8 AE FE FF FF     call        10002530
  10002682: 66 8B 47 4A        mov         ax,word ptr [edi+4Ah]
  10002686: 33 C9              xor         ecx,ecx
  10002688: 8D 54 24 10        lea         edx,[esp+10h]
  1000268C: 66 89 4C 24 10     mov         word ptr [esp+10h],cx
  10002691: 52                 push        edx
  10002692: 50                 push        eax
  10002693: 88 4C 24 1A        mov         byte ptr [esp+1Ah],cl
  10002697: FF 15 18 19 02 10  call        dword ptr ds:[10021918h]
  1000269D: 85 C0              test        eax,eax
  1000269F: 75 3E              jne         100026DF
  100026A1: 8B 44 24 11        mov         eax,dword ptr [esp+11h]
  100026A5: 8B 4C 24 12        mov         ecx,dword ptr [esp+12h]
  100026A9: 8A 54 24 10        mov         dl,byte ptr [esp+10h]
  100026AD: 25 FF 00 00 00     and         eax,0FFh
  100026B2: C1 E0 08           shl         eax,8
  100026B5: 81 E1 FF 00 00 00  and         ecx,0FFh
  100026BB: 5F                 pop         edi
  100026BC: 0B C1              or          eax,ecx
  100026BE: F6 DA              neg         dl
  100026C0: 1B D2              sbb         edx,edx
  100026C2: 89 06              mov         dword ptr [esi],eax
  100026C4: 83 E2 02           and         edx,2
  100026C7: 3D 02 3A 00 00     cmp         eax,3A02h
  100026CC: 0F 94 C0           sete        al
  100026CF: 89 56 04           mov         dword ptr [esi+4],edx
  100026D2: 88 46 0C           mov         byte ptr [esi+0Ch],al
  100026D5: 5E                 pop         esi
  100026D6: B0 01              mov         al,1
  100026D8: 5B                 pop         ebx
  100026D9: 83 C4 0C           add         esp,0Ch
  100026DC: C2 04 00           ret         4
  100026DF: 5F                 pop         edi
  100026E0: 8A C3              mov         al,bl
  100026E2: 5E                 pop         esi
  100026E3: 5B                 pop         ebx
  100026E4: 83 C4 0C           add         esp,0Ch
  100026E7: C2 04 00           ret         4
  100026EA: 90                 nop
  100026EB: 90                 nop
  100026EC: 90                 nop
  100026ED: 90                 nop
  100026EE: 90                 nop
  100026EF: 90                 nop
  100026F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100026F4: 33 C9              xor         ecx,ecx
  100026F6: 8B D0              mov         edx,eax
  100026F8: 89 0A              mov         dword ptr [edx],ecx
  100026FA: 89 4A 04           mov         dword ptr [edx+4],ecx
  100026FD: 89 4A 08           mov         dword ptr [edx+8],ecx
  10002700: 8B 08              mov         ecx,dword ptr [eax]
  10002702: 81 C9 18 10 00 00  or          ecx,1018h
  10002708: 89 08              mov         dword ptr [eax],ecx
  1000270A: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1000270D: 80 E1 5F           and         cl,5Fh
  10002710: 81 C9 41 00 20 00  or          ecx,200041h
  10002716: 89 48 04           mov         dword ptr [eax+4],ecx
  10002719: 32 C0              xor         al,al
  1000271B: C2 04 00           ret         4
  1000271E: 90                 nop
  1000271F: 90                 nop
  10002720: 83 EC 28           sub         esp,28h
  10002723: 8D 44 24 00        lea         eax,[esp]
  10002727: 53                 push        ebx
  10002728: 56                 push        esi
  10002729: 8B F1              mov         esi,ecx
  1000272B: 50                 push        eax
  1000272C: 32 DB              xor         bl,bl
  1000272E: 66 8B 4E 4A        mov         cx,word ptr [esi+4Ah]
  10002732: 51                 push        ecx
  10002733: FF 15 00 19 02 10  call        dword ptr ds:[10021900h]
  10002739: 85 C0              test        eax,eax
  1000273B: 75 59              jne         10002796
  1000273D: 8B 54 24 34        mov         edx,dword ptr [esp+34h]
  10002741: 57                 push        edi
  10002742: B9 09 00 00 00     mov         ecx,9
  10002747: 52                 push        edx
  10002748: 8D 7A 0C           lea         edi,[edx+0Ch]
  1000274B: F3 AB              rep stos    dword ptr es:[edi]
  1000274D: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10002751: 66 AB              stos        word ptr es:[edi]
  10002753: AA                 stos        byte ptr es:[edi]
  10002754: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10002758: 89 42 14           mov         dword ptr [edx+14h],eax
  1000275B: 89 4A 18           mov         dword ptr [edx+18h],ecx
  1000275E: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10002762: 8D 42 1D           lea         eax,[edx+1Dh]
  10002765: 89 4A 1D           mov         dword ptr [edx+1Dh],ecx
  10002768: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  1000276C: 89 48 04           mov         dword ptr [eax+4],ecx
  1000276F: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10002773: 89 48 08           mov         dword ptr [eax+8],ecx
  10002776: 8B 4C 24 28        mov         ecx,dword ptr [esp+28h]
  1000277A: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  1000277D: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10002781: 89 42 2E           mov         dword ptr [edx+2Eh],eax
  10002784: 8B 06              mov         eax,dword ptr [esi]
  10002786: 8B CE              mov         ecx,esi
  10002788: FF 50 24           call        dword ptr [eax+24h]
  1000278B: 5F                 pop         edi
  1000278C: 5E                 pop         esi
  1000278D: B0 01              mov         al,1
  1000278F: 5B                 pop         ebx
  10002790: 83 C4 28           add         esp,28h
  10002793: C2 04 00           ret         4
  10002796: 8A C3              mov         al,bl
  10002798: 5E                 pop         esi
  10002799: 5B                 pop         ebx
  1000279A: 83 C4 28           add         esp,28h
  1000279D: C2 04 00           ret         4
  100027A0: 83 EC 14           sub         esp,14h
  100027A3: 53                 push        ebx
  100027A4: 57                 push        edi
  100027A5: 8B F9              mov         edi,ecx
  100027A7: 66 8B 47 4A        mov         ax,word ptr [edi+4Ah]
  100027AB: 50                 push        eax
  100027AC: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  100027B2: 50                 push        eax
  100027B3: 8B CF              mov         ecx,edi
  100027B5: E8 76 FD FF FF     call        10002530
  100027BA: 66 8B 47 4A        mov         ax,word ptr [edi+4Ah]
  100027BE: 33 C9              xor         ecx,ecx
  100027C0: 89 4C 24 08        mov         dword ptr [esp+8],ecx
  100027C4: 8D 54 24 08        lea         edx,[esp+8]
  100027C8: 89 4C 24 0C        mov         dword ptr [esp+0Ch],ecx
  100027CC: 52                 push        edx
  100027CD: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  100027D1: 50                 push        eax
  100027D2: 89 4C 24 1C        mov         dword ptr [esp+1Ch],ecx
  100027D6: 33 DB              xor         ebx,ebx
  100027D8: 89 4C 24 20        mov         dword ptr [esp+20h],ecx
  100027DC: FF 15 40 19 02 10  call        dword ptr ds:[10021940h]
  100027E2: 85 C0              test        eax,eax
  100027E4: 0F 85 8E 00 00 00  jne         10002878
  100027EA: 8A 44 24 08        mov         al,byte ptr [esp+8]
  100027EE: 56                 push        esi
  100027EF: 3A C3              cmp         al,bl
  100027F1: 74 74              je          10002867
  100027F3: 8B 4C 24 0D        mov         ecx,dword ptr [esp+0Dh]
  100027F7: 8B 74 24 28        mov         esi,dword ptr [esp+28h]
  100027FB: 8B 54 24 0E        mov         edx,dword ptr [esp+0Eh]
  100027FF: 8B 44 24 0F        mov         eax,dword ptr [esp+0Fh]
  10002803: 81 E1 FF 00 00 00  and         ecx,0FFh
  10002809: 81 E2 FF 00 00 00  and         edx,0FFh
  1000280F: 89 0E              mov         dword ptr [esi],ecx
  10002811: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10002815: 89 56 04           mov         dword ptr [esi+4],edx
  10002818: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000281C: 25 FF 00 00 00     and         eax,0FFh
  10002821: 89 4E 0C           mov         dword ptr [esi+0Ch],ecx
  10002824: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10002828: 89 46 08           mov         dword ptr [esi+8],eax
  1000282B: 89 56 10           mov         dword ptr [esi+10h],edx
  1000282E: 8B 07              mov         eax,dword ptr [edi]
  10002830: 51                 push        ecx
  10002831: 8B CF              mov         ecx,edi
  10002833: FF 50 38           call        dword ptr [eax+38h]
  10002836: 88 46 16           mov         byte ptr [esi+16h],al
  10002839: 8B 06              mov         eax,dword ptr [esi]
  1000283B: 83 F8 11           cmp         eax,11h
  1000283E: 88 5E 15           mov         byte ptr [esi+15h],bl
  10002841: 88 5E 14           mov         byte ptr [esi+14h],bl
  10002844: C6 46 17 01        mov         byte ptr [esi+17h],1
  10002848: 74 0E              je          10002858
  1000284A: 83 F8 12           cmp         eax,12h
  1000284D: 7E 1E              jle         1000286D
  1000284F: 83 F8 14           cmp         eax,14h
  10002852: 7F 19              jg          1000286D
  10002854: C6 46 15 01        mov         byte ptr [esi+15h],1
  10002858: C6 46 14 01        mov         byte ptr [esi+14h],1
  1000285C: 5E                 pop         esi
  1000285D: 5F                 pop         edi
  1000285E: B0 01              mov         al,1
  10002860: 5B                 pop         ebx
  10002861: 83 C4 14           add         esp,14h
  10002864: C2 08 00           ret         8
  10002867: 8B 54 24 28        mov         edx,dword ptr [esp+28h]
  1000286B: 89 1A              mov         dword ptr [edx],ebx
  1000286D: 5E                 pop         esi
  1000286E: 5F                 pop         edi
  1000286F: B0 01              mov         al,1
  10002871: 5B                 pop         ebx
  10002872: 83 C4 14           add         esp,14h
  10002875: C2 08 00           ret         8
  10002878: 66 8B 4F 4A        mov         cx,word ptr [edi+4Ah]
  1000287C: 8D 44 24 20        lea         eax,[esp+20h]
  10002880: 50                 push        eax
  10002881: 51                 push        ecx
  10002882: FF 15 18 19 02 10  call        dword ptr ds:[10021918h]
  10002888: 85 C0              test        eax,eax
  1000288A: 75 17              jne         100028A3
  1000288C: 80 7C 24 21 3A     cmp         byte ptr [esp+21h],3Ah
  10002891: 75 10              jne         100028A3
  10002893: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  10002897: 5F                 pop         edi
  10002898: B0 01              mov         al,1
  1000289A: 89 1A              mov         dword ptr [edx],ebx
  1000289C: 5B                 pop         ebx
  1000289D: 83 C4 14           add         esp,14h
  100028A0: C2 08 00           ret         8
  100028A3: 8A C3              mov         al,bl
  100028A5: 5F                 pop         edi
  100028A6: 5B                 pop         ebx
  100028A7: 83 C4 14           add         esp,14h
  100028AA: C2 08 00           ret         8
  100028AD: 90                 nop
  100028AE: 90                 nop
  100028AF: 90                 nop
  100028B0: 56                 push        esi
  100028B1: 8B F1              mov         esi,ecx
  100028B3: 66 8B 46 4A        mov         ax,word ptr [esi+4Ah]
  100028B7: 50                 push        eax
  100028B8: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  100028BE: 50                 push        eax
  100028BF: 8B CE              mov         ecx,esi
  100028C1: E8 6A FC FF FF     call        10002530
  100028C6: 3D 13 00 00 C0     cmp         eax,0C0000013h
  100028CB: 5E                 pop         esi
  100028CC: 77 23              ja          100028F1
  100028CE: 74 1E              je          100028EE
  100028D0: 85 C0              test        eax,eax
  100028D2: 74 1A              je          100028EE
  100028D4: 3D 20 00 00 80     cmp         eax,80000020h
  100028D9: 74 0D              je          100028E8
  100028DB: 3D 01 00 00 C0     cmp         eax,0C0000001h
  100028E0: 74 30              je          10002912
  100028E2: B8 09 00 00 00     mov         eax,9
  100028E7: C3                 ret
  100028E8: B8 11 00 00 00     mov         eax,11h
  100028ED: C3                 ret
  100028EE: 33 C0              xor         eax,eax
  100028F0: C3                 ret
  100028F1: 3D 14 00 00 C0     cmp         eax,0C0000014h
  100028F6: 74 20              je          10002918
  100028F8: 3D 9D 00 00 C0     cmp         eax,0C000009Dh
  100028FD: 74 13              je          10002912
  100028FF: 3D EF 00 00 C0     cmp         eax,0C00000EFh
  10002904: 74 06              je          1000290C
  10002906: B8 09 00 00 00     mov         eax,9
  1000290B: C3                 ret
  1000290C: B8 0C 00 00 00     mov         eax,0Ch
  10002911: C3                 ret
  10002912: B8 13 00 00 00     mov         eax,13h
  10002917: C3                 ret
  10002918: B8 0A 00 00 00     mov         eax,0Ah
  1000291D: C3                 ret
  1000291E: 90                 nop
  1000291F: 90                 nop
  10002920: 83 EC 18           sub         esp,18h
  10002923: 53                 push        ebx
  10002924: 8B 5C 24 28        mov         ebx,dword ptr [esp+28h]
  10002928: 56                 push        esi
  10002929: 57                 push        edi
  1000292A: 6A 00              push        0
  1000292C: 8B F1              mov         esi,ecx
  1000292E: 6A 00              push        0
  10002930: FF D3              call        ebx
  10002932: 84 C0              test        al,al
  10002934: 75 0E              jne         10002944
  10002936: 5F                 pop         edi
  10002937: 5E                 pop         esi
  10002938: B8 08 00 00 00     mov         eax,8
  1000293D: 5B                 pop         ebx
  1000293E: 83 C4 18           add         esp,18h
  10002941: C2 0C 00           ret         0Ch
  10002944: 8B CE              mov         ecx,esi
  10002946: E8 C5 11 00 00     call        10003B10
  1000294B: 84 C0              test        al,al
  1000294D: 0F 84 E8 00 00 00  je          10002A3B
  10002953: 8B CE              mov         ecx,esi
  10002955: E8 F6 10 00 00     call        10003A50
  1000295A: 85 C0              test        eax,eax
  1000295C: 0F 84 D9 00 00 00  je          10002A3B
  10002962: 83 7E 04 01        cmp         dword ptr [esi+4],1
  10002966: 0F 84 CF 00 00 00  je          10002A3B
  1000296C: 8B 06              mov         eax,dword ptr [esi]
  1000296E: 8B CE              mov         ecx,esi
  10002970: FF 50 34           call        dword ptr [eax+34h]
  10002973: 85 C0              test        eax,eax
  10002975: 0F 85 C5 00 00 00  jne         10002A40
  1000297B: 8B 16              mov         edx,dword ptr [esi]
  1000297D: B9 06 00 00 00     mov         ecx,6
  10002982: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  10002986: F3 AB              rep stos    dword ptr es:[edi]
  10002988: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000298C: 8D 4E 08           lea         ecx,[esi+8]
  1000298F: 50                 push        eax
  10002990: 51                 push        ecx
  10002991: 8B CE              mov         ecx,esi
  10002993: FF 52 4C           call        dword ptr [edx+4Ch]
  10002996: 84 C0              test        al,al
  10002998: 75 0E              jne         100029A8
  1000299A: 5F                 pop         edi
  1000299B: 5E                 pop         esi
  1000299C: B8 07 00 00 00     mov         eax,7
  100029A1: 5B                 pop         ebx
  100029A2: 83 C4 18           add         esp,18h
  100029A5: C2 0C 00           ret         0Ch
  100029A8: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100029AC: 83 F8 14           cmp         eax,14h
  100029AF: 77 32              ja          100029E3
  100029B1: 33 D2              xor         edx,edx
  100029B3: 8A 90 5C 2A 00 10  mov         dl,byte ptr [eax+10002A5Ch]
  100029B9: FF 24 95 4C 2A 00  jmp         dword ptr [edx*4+10002A4Ch]
            10
  100029C0: 6A 00              push        0
  100029C2: 6A 32              push        32h
  100029C4: FF D3              call        ebx
  100029C6: 8B 4C 24 28        mov         ecx,dword ptr [esp+28h]
  100029CA: 8B 06              mov         eax,dword ptr [esi]
  100029CC: 51                 push        ecx
  100029CD: 8B CE              mov         ecx,esi
  100029CF: FF 10              call        dword ptr [eax]
  100029D1: 8B F8              mov         edi,eax
  100029D3: EB 13              jmp         100029E8
  100029D5: BF 0B 00 00 00     mov         edi,0Bh
  100029DA: EB 0C              jmp         100029E8
  100029DC: BF 02 00 00 00     mov         edi,2
  100029E1: EB 05              jmp         100029E8
  100029E3: BF 0A 00 00 00     mov         edi,0Ah
  100029E8: 6A 00              push        0
  100029EA: 6A 64              push        64h
  100029EC: FF D3              call        ebx
  100029EE: 84 C0              test        al,al
  100029F0: 75 0E              jne         10002A00
  100029F2: 5F                 pop         edi
  100029F3: 5E                 pop         esi
  100029F4: B8 08 00 00 00     mov         eax,8
  100029F9: 5B                 pop         ebx
  100029FA: 83 C4 18           add         esp,18h
  100029FD: C2 0C 00           ret         0Ch
  10002A00: 85 FF              test        edi,edi
  10002A02: 75 2C              jne         10002A30
  10002A04: 8B 16              mov         edx,dword ptr [esi]
  10002A06: 53                 push        ebx
  10002A07: 8B CE              mov         ecx,esi
  10002A09: FF 52 0C           call        dword ptr [edx+0Ch]
  10002A0C: 8B F8              mov         edi,eax
  10002A0E: 85 FF              test        edi,edi
  10002A10: 75 0C              jne         10002A1E
  10002A12: 8B 06              mov         eax,dword ptr [esi]
  10002A14: 53                 push        ebx
  10002A15: 8B CE              mov         ecx,esi
  10002A17: FF 50 10           call        dword ptr [eax+10h]
  10002A1A: 8B F8              mov         edi,eax
  10002A1C: EB 08              jmp         10002A26
  10002A1E: 8B 16              mov         edx,dword ptr [esi]
  10002A20: 53                 push        ebx
  10002A21: 8B CE              mov         ecx,esi
  10002A23: FF 52 10           call        dword ptr [edx+10h]
  10002A26: 85 FF              test        edi,edi
  10002A28: 75 06              jne         10002A30
  10002A2A: 6A 0F              push        0Fh
  10002A2C: 6A 64              push        64h
  10002A2E: FF D3              call        ebx
  10002A30: 8B C7              mov         eax,edi
  10002A32: 5F                 pop         edi
  10002A33: 5E                 pop         esi
  10002A34: 5B                 pop         ebx
  10002A35: 83 C4 18           add         esp,18h
  10002A38: C2 0C 00           ret         0Ch
  10002A3B: B8 03 00 00 00     mov         eax,3
  10002A40: 5F                 pop         edi
  10002A41: 5E                 pop         esi
  10002A42: 5B                 pop         ebx
  10002A43: 83 C4 18           add         esp,18h
  10002A46: C2 0C 00           ret         0Ch
  10002A49: 8D 49 00           lea         ecx,[ecx]
  10002A4C: D5 29              aadb        29h
  10002A4E: 00 10              add         byte ptr [eax],dl
  10002A50: DC 29              fsubr       qword ptr [ecx]
  10002A52: 00 10              add         byte ptr [eax],dl
  10002A54: C0 29 00           shr         byte ptr [ecx],0
  10002A57: 10 E3              adc         bl,ah
  10002A59: 29 00              sub         dword ptr [eax],eax
  10002A5B: 10 00              adc         byte ptr [eax],al
  10002A5D: 03 03              add         eax,dword ptr [ebx]
  10002A5F: 03 03              add         eax,dword ptr [ebx]
  10002A61: 03 03              add         eax,dword ptr [ebx]
  10002A63: 03 03              add         eax,dword ptr [ebx]
  10002A65: 03 03              add         eax,dword ptr [ebx]
  10002A67: 03 03              add         eax,dword ptr [ebx]
  10002A69: 03 03              add         eax,dword ptr [ebx]
  10002A6B: 03 01              add         eax,dword ptr [ecx]
  10002A6D: 02 03              add         al,byte ptr [ebx]
  10002A6F: 02 02              add         al,byte ptr [edx]
  10002A71: 90                 nop
  10002A72: 90                 nop
  10002A73: 90                 nop
  10002A74: 90                 nop
  10002A75: 90                 nop
  10002A76: 90                 nop
  10002A77: 90                 nop
  10002A78: 90                 nop
  10002A79: 90                 nop
  10002A7A: 90                 nop
  10002A7B: 90                 nop
  10002A7C: 90                 nop
  10002A7D: 90                 nop
  10002A7E: 90                 nop
  10002A7F: 90                 nop
  10002A80: 8A 44 24 04        mov         al,byte ptr [esp+4]
  10002A84: 83 EC 18           sub         esp,18h
  10002A87: 84 C0              test        al,al
  10002A89: 56                 push        esi
  10002A8A: 8B F1              mov         esi,ecx
  10002A8C: 74 0C              je          10002A9A
  10002A8E: B8 0E 00 00 00     mov         eax,0Eh
  10002A93: 5E                 pop         esi
  10002A94: 83 C4 18           add         esp,18h
  10002A97: C2 04 00           ret         4
  10002A9A: 57                 push        edi
  10002A9B: B9 06 00 00 00     mov         ecx,6
  10002AA0: 33 C0              xor         eax,eax
  10002AA2: 8D 7C 24 08        lea         edi,[esp+8]
  10002AA6: F3 AB              rep stos    dword ptr es:[edi]
  10002AA8: 8B 06              mov         eax,dword ptr [esi]
  10002AAA: 8D 4C 24 08        lea         ecx,[esp+8]
  10002AAE: 8D 56 08           lea         edx,[esi+8]
  10002AB1: 51                 push        ecx
  10002AB2: 52                 push        edx
  10002AB3: 8B CE              mov         ecx,esi
  10002AB5: FF 50 4C           call        dword ptr [eax+4Ch]
  10002AB8: 84 C0              test        al,al
  10002ABA: 5F                 pop         edi
  10002ABB: 75 0C              jne         10002AC9
  10002ABD: B8 07 00 00 00     mov         eax,7
  10002AC2: 5E                 pop         esi
  10002AC3: 83 C4 18           add         esp,18h
  10002AC6: C2 04 00           ret         4
  10002AC9: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002ACD: 83 F8 11           cmp         eax,11h
  10002AD0: 75 14              jne         10002AE6
  10002AD2: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002AD6: 85 C0              test        eax,eax
  10002AD8: 74 47              je          10002B21
  10002ADA: B8 02 00 00 00     mov         eax,2
  10002ADF: 5E                 pop         esi
  10002AE0: 83 C4 18           add         esp,18h
  10002AE3: C2 04 00           ret         4
  10002AE6: 83 F8 12           cmp         eax,12h
  10002AE9: 7E 2A              jle         10002B15
  10002AEB: 83 F8 14           cmp         eax,14h
  10002AEE: 7F 25              jg          10002B15
  10002AF0: 6A 00              push        0
  10002AF2: 8B CE              mov         ecx,esi
  10002AF4: E8 57 0F 00 00     call        10003A50
  10002AF9: 50                 push        eax
  10002AFA: 66 8B 46 4A        mov         ax,word ptr [esi+4Ah]
  10002AFE: 50                 push        eax
  10002AFF: FF 15 2C 19 02 10  call        dword ptr ds:[1002192Ch]
  10002B05: 85 C0              test        eax,eax
  10002B07: 74 3B              je          10002B44
  10002B09: B8 06 00 00 00     mov         eax,6
  10002B0E: 5E                 pop         esi
  10002B0F: 83 C4 18           add         esp,18h
  10002B12: C2 04 00           ret         4
  10002B15: B8 0A 00 00 00     mov         eax,0Ah
  10002B1A: 5E                 pop         esi
  10002B1B: 83 C4 18           add         esp,18h
  10002B1E: C2 04 00           ret         4
  10002B21: 8B CE              mov         ecx,esi
  10002B23: E8 28 0F 00 00     call        10003A50
  10002B28: 66 8B 4E 4A        mov         cx,word ptr [esi+4Ah]
  10002B2C: 50                 push        eax
  10002B2D: 51                 push        ecx
  10002B2E: FF 15 30 19 02 10  call        dword ptr ds:[10021930h]
  10002B34: 85 C0              test        eax,eax
  10002B36: 74 0C              je          10002B44
  10002B38: B8 06 00 00 00     mov         eax,6
  10002B3D: 5E                 pop         esi
  10002B3E: 83 C4 18           add         esp,18h
  10002B41: C2 04 00           ret         4
  10002B44: 33 C0              xor         eax,eax
  10002B46: 5E                 pop         esi
  10002B47: 83 C4 18           add         esp,18h
  10002B4A: C2 04 00           ret         4
  10002B4D: 90                 nop
  10002B4E: 90                 nop
  10002B4F: 90                 nop
  10002B50: 83 EC 20           sub         esp,20h
  10002B53: 53                 push        ebx
  10002B54: 55                 push        ebp
  10002B55: 56                 push        esi
  10002B56: 33 F6              xor         esi,esi
  10002B58: 57                 push        edi
  10002B59: 8B E9              mov         ebp,ecx
  10002B5B: 89 74 24 18        mov         dword ptr [esp+18h],esi
  10002B5F: E8 EC 0E 00 00     call        10003A50
  10002B64: 6A 40              push        40h
  10002B66: 68 00 30 00 00     push        3000h
  10002B6B: 8B F8              mov         edi,eax
  10002B6D: 68 00 80 00 00     push        8000h
  10002B72: 56                 push        esi
  10002B73: 89 7C 24 2C        mov         dword ptr [esp+2Ch],edi
  10002B77: 89 74 24 30        mov         dword ptr [esp+30h],esi
  10002B7B: C7 44 24 3C 64 00  mov         dword ptr [esp+3Ch],64h
            00 00
  10002B83: C6 44 24 23 01     mov         byte ptr [esp+23h],1
  10002B88: 89 74 24 34        mov         dword ptr [esp+34h],esi
  10002B8C: FF 15 2C 91 01 10  call        dword ptr ds:[1001912Ch]    ; KERNEL32.dll!VirtualAlloc
  10002B92: 8B D8              mov         ebx,eax
  10002B94: 3B DE              cmp         ebx,esi
  10002B96: 75 0F              jne         10002BA7
  10002B98: 5F                 pop         edi
  10002B99: 5E                 pop         esi
  10002B9A: 5D                 pop         ebp
  10002B9B: B8 1A 00 00 00     mov         eax,1Ah
  10002BA0: 5B                 pop         ebx
  10002BA1: 83 C4 20           add         esp,20h
  10002BA4: C2 04 00           ret         4
  10002BA7: 8B 75 04           mov         esi,dword ptr [ebp+4]
  10002BAA: 8B CD              mov         ecx,ebp
  10002BAC: F7 DE              neg         esi
  10002BAE: 1B F6              sbb         esi,esi
  10002BB0: 83 E6 04           and         esi,4
  10002BB3: 46                 inc         esi
  10002BB4: 89 74 24 28        mov         dword ptr [esp+28h],esi
  10002BB8: E8 53 0E 00 00     call        10003A10
  10002BBD: 84 C0              test        al,al
  10002BBF: 75 0F              jne         10002BD0
  10002BC1: 5F                 pop         edi
  10002BC2: 5E                 pop         esi
  10002BC3: 5D                 pop         ebp
  10002BC4: B8 03 00 00 00     mov         eax,3
  10002BC9: 5B                 pop         ebx
  10002BCA: 83 C4 20           add         esp,20h
  10002BCD: C2 04 00           ret         4
  10002BD0: 56                 push        esi
  10002BD1: 6A 00              push        0
  10002BD3: FF 54 24 3C        call        dword ptr [esp+3Ch]
  10002BD7: 33 F6              xor         esi,esi
  10002BD9: 85 FF              test        edi,edi
  10002BDB: 0F 86 17 01 00 00  jbe         10002CF8
  10002BE1: 8D 46 10           lea         eax,[esi+10h]
  10002BE4: 3B C7              cmp         eax,edi
  10002BE6: 77 07              ja          10002BEF
  10002BE8: B8 10 00 00 00     mov         eax,10h
  10002BED: EB 04              jmp         10002BF3
  10002BEF: 8B C7              mov         eax,edi
  10002BF1: 2B C6              sub         eax,esi
  10002BF3: 66 81 7C 24 24 08  cmp         word ptr [esp+24h],408h
            04
  10002BFA: 74 15              je          10002C11
  10002BFC: 8D 4C 24 20        lea         ecx,[esp+20h]
  10002C00: 6A 00              push        0
  10002C02: 51                 push        ecx
  10002C03: 53                 push        ebx
  10002C04: 50                 push        eax
  10002C05: 56                 push        esi
  10002C06: 8B CD              mov         ecx,ebp
  10002C08: E8 83 0E 00 00     call        10003A90
  10002C0D: 88 44 24 13        mov         byte ptr [esp+13h],al
  10002C11: 8A 44 24 13        mov         al,byte ptr [esp+13h]
  10002C15: 84 C0              test        al,al
  10002C17: 0F 84 C0 00 00 00  je          10002CDD
  10002C1D: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10002C21: 66 8B 55 4A        mov         dx,word ptr [ebp+4Ah]
  10002C25: 6A 32              push        32h
  10002C27: 68 DC 05 00 00     push        5DCh
  10002C2C: C1 EF 0B           shr         edi,0Bh
  10002C2F: 53                 push        ebx
  10002C30: 57                 push        edi
  10002C31: 56                 push        esi
  10002C32: 52                 push        edx
  10002C33: FF 15 24 19 02 10  call        dword ptr ds:[10021924h]
  10002C39: 85 C0              test        eax,eax
  10002C3B: 74 5D              je          10002C9A
  10002C3D: 66 8B 55 4A        mov         dx,word ptr [ebp+4Ah]
  10002C41: 33 C0              xor         eax,eax
  10002C43: 8D 4C 24 14        lea         ecx,[esp+14h]
  10002C47: 66 89 44 24 14     mov         word ptr [esp+14h],ax
  10002C4C: 51                 push        ecx
  10002C4D: 52                 push        edx
  10002C4E: 88 44 24 1E        mov         byte ptr [esp+1Eh],al
  10002C52: FF 15 18 19 02 10  call        dword ptr ds:[10021918h]
  10002C58: 85 C0              test        eax,eax
  10002C5A: 75 36              jne         10002C92
  10002C5C: 66 0F B6 4C 24 16  movzx       cx,byte ptr [esp+16h]
  10002C62: 8A 64 24 15        mov         ah,byte ptr [esp+15h]
  10002C66: 0B C1              or          eax,ecx
  10002C68: 66 3D 08 04        cmp         ax,408h
  10002C6C: 89 44 24 24        mov         dword ptr [esp+24h],eax
  10002C70: 75 20              jne         10002C92
  10002C72: 66 8B 55 4A        mov         dx,word ptr [ebp+4Ah]
  10002C76: 52                 push        edx
  10002C77: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  10002C7D: 85 C0              test        eax,eax
  10002C7F: 75 11              jne         10002C92
  10002C81: 6A 32              push        32h
  10002C83: 2B F7              sub         esi,edi
  10002C85: C6 44 24 17 01     mov         byte ptr [esp+17h],1
  10002C8A: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10002C90: EB 30              jmp         10002CC2
  10002C92: C7 44 24 18 0F 00  mov         dword ptr [esp+18h],0Fh
            00 00
  10002C9A: 8B 44 24 34        mov         eax,dword ptr [esp+34h]
  10002C9E: 8B 4C 24 28        mov         ecx,dword ptr [esp+28h]
  10002CA2: 50                 push        eax
  10002CA3: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10002CA7: 8D 54 24 30        lea         edx,[esp+30h]
  10002CAB: 51                 push        ecx
  10002CAC: 52                 push        edx
  10002CAD: 50                 push        eax
  10002CAE: 56                 push        esi
  10002CAF: 8B CD              mov         ecx,ebp
  10002CB1: E8 1A 17 00 00     call        100043D0
  10002CB6: 84 C0              test        al,al
  10002CB8: 74 19              je          10002CD3
  10002CBA: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10002CBE: 85 C0              test        eax,eax
  10002CC0: 75 23              jne         10002CE5
  10002CC2: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10002CC6: 03 F7              add         esi,edi
  10002CC8: 3B F0              cmp         esi,eax
  10002CCA: 73 2C              jae         10002CF8
  10002CCC: 8B F8              mov         edi,eax
  10002CCE: E9 0E FF FF FF     jmp         10002BE1
  10002CD3: C7 44 24 18 08 00  mov         dword ptr [esp+18h],8
            00 00
  10002CDB: EB 08              jmp         10002CE5
  10002CDD: C7 44 24 18 16 00  mov         dword ptr [esp+18h],16h
            00 00
  10002CE5: 66 8B 4D 4A        mov         cx,word ptr [ebp+4Ah]
  10002CE9: 51                 push        ecx
  10002CEA: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  10002CF0: 50                 push        eax
  10002CF1: 8B CD              mov         ecx,ebp
  10002CF3: E8 38 F8 FF FF     call        10002530
  10002CF8: 8B 35 30 91 01 10  mov         esi,dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  10002CFE: 68 00 40 00 00     push        4000h
  10002D03: 68 00 80 00 00     push        8000h
  10002D08: 53                 push        ebx
  10002D09: FF D6              call        esi
  10002D0B: 68 00 80 00 00     push        8000h
  10002D10: 6A 00              push        0
  10002D12: 53                 push        ebx
  10002D13: FF D6              call        esi
  10002D15: 8B CD              mov         ecx,ebp
  10002D17: E8 14 0D 00 00     call        10003A30
  10002D1C: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10002D20: 5F                 pop         edi
  10002D21: 5E                 pop         esi
  10002D22: 5D                 pop         ebp
  10002D23: 5B                 pop         ebx
  10002D24: 83 C4 20           add         esp,20h
  10002D27: C2 04 00           ret         4
  10002D2A: 90                 nop
  10002D2B: 90                 nop
  10002D2C: 90                 nop
  10002D2D: 90                 nop
  10002D2E: 90                 nop
  10002D2F: 90                 nop
  10002D30: 6A FF              push        0FFFFFFFFh
  10002D32: 68 F8 7F 01 10     push        10017FF8h
  10002D37: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002D3D: 50                 push        eax
  10002D3E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002D45: 51                 push        ecx
  10002D46: A1 B8 E4 01 10     mov         eax,dword ptr ds:[1001E4B8h]
  10002D4B: 53                 push        ebx
  10002D4C: 55                 push        ebp
  10002D4D: 56                 push        esi
  10002D4E: 57                 push        edi
  10002D4F: 8B D9              mov         ebx,ecx
  10002D51: 33 F6              xor         esi,esi
  10002D53: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10002D57: 8B 7C 24 24        mov         edi,dword ptr [esp+24h]
  10002D5B: 8B 2D 34 91 01 10  mov         ebp,dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10002D61: 89 74 24 1C        mov         dword ptr [esp+1Ch],esi
  10002D65: 85 FF              test        edi,edi
  10002D67: 74 05              je          10002D6E
  10002D69: 6A 03              push        3
  10002D6B: 56                 push        esi
  10002D6C: FF D7              call        edi
  10002D6E: 68 F4 01 00 00     push        1F4h
  10002D73: FF D5              call        ebp
  10002D75: 83 FE 63           cmp         esi,63h
  10002D78: 76 04              jbe         10002D7E
  10002D7A: 33 F6              xor         esi,esi
  10002D7C: EB 01              jmp         10002D7F
  10002D7E: 46                 inc         esi
  10002D7F: 66 8B 4B 4A        mov         cx,word ptr [ebx+4Ah]
  10002D83: 51                 push        ecx
  10002D84: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  10002D8A: 50                 push        eax
  10002D8B: 8B CB              mov         ecx,ebx
  10002D8D: E8 9E F7 FF FF     call        10002530
  10002D92: 3D A3 00 00 C0     cmp         eax,0C00000A3h
  10002D97: 74 CC              je          10002D65
  10002D99: 3D 13 00 00 C0     cmp         eax,0C0000013h
  10002D9E: 77 26              ja          10002DC6
  10002DA0: 74 1D              je          10002DBF
  10002DA2: 85 C0              test        eax,eax
  10002DA4: 74 15              je          10002DBB
  10002DA6: 3D 08 00 00 C0     cmp         eax,0C0000008h
  10002DAB: 74 2E              je          10002DDB
  10002DAD: 3D 0D 00 00 C0     cmp         eax,0C000000Dh
  10002DB2: 74 27              je          10002DDB
  10002DB4: BE 0F 00 00 00     mov         esi,0Fh
  10002DB9: EB 25              jmp         10002DE0
  10002DBB: 33 F6              xor         esi,esi
  10002DBD: EB 21              jmp         10002DE0
  10002DBF: BE 0B 00 00 00     mov         esi,0Bh
  10002DC4: EB 1A              jmp         10002DE0
  10002DC6: 3D 9D 00 00 C0     cmp         eax,0C000009Dh
  10002DCB: 74 0E              je          10002DDB
  10002DCD: 3D EF 00 00 C0     cmp         eax,0C00000EFh
  10002DD2: 74 07              je          10002DDB
  10002DD4: BE 0F 00 00 00     mov         esi,0Fh
  10002DD9: EB 05              jmp         10002DE0
  10002DDB: BE 13 00 00 00     mov         esi,13h
  10002DE0: 8D 4C 24 10        lea         ecx,[esp+10h]
  10002DE4: C7 44 24 1C FF FF  mov         dword ptr [esp+1Ch],0FFFFFFFFh
            FF FF
  10002DEC: E8 E8 EF 00 00     call        10011DD9
  10002DF1: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002DF5: 8B C6              mov         eax,esi
  10002DF7: 5F                 pop         edi
  10002DF8: 5E                 pop         esi
  10002DF9: 5D                 pop         ebp
  10002DFA: 5B                 pop         ebx
  10002DFB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002E02: 83 C4 10           add         esp,10h
  10002E05: C2 04 00           ret         4
  10002E08: 90                 nop
  10002E09: 90                 nop
  10002E0A: 90                 nop
  10002E0B: 90                 nop
  10002E0C: 90                 nop
  10002E0D: 90                 nop
  10002E0E: 90                 nop
  10002E0F: 90                 nop
  10002E10: B8 30 00 00 00     mov         eax,30h
  10002E15: C2 04 00           ret         4
  10002E18: 90                 nop
  10002E19: 90                 nop
  10002E1A: 90                 nop
  10002E1B: 90                 nop
  10002E1C: 90                 nop
  10002E1D: 90                 nop
  10002E1E: 90                 nop
  10002E1F: 90                 nop
  10002E20: B8 30 00 00 00     mov         eax,30h
  10002E25: C2 08 00           ret         8
  10002E28: 90                 nop
  10002E29: 90                 nop
  10002E2A: 90                 nop
  10002E2B: 90                 nop
  10002E2C: 90                 nop
  10002E2D: 90                 nop
  10002E2E: 90                 nop
  10002E2F: 90                 nop
  10002E30: B8 28 80 00 00     mov         eax,8028h
  10002E35: E8 26 4F 00 00     call        10007D60
  10002E3A: 53                 push        ebx
  10002E3B: 8B 9C 24 34 80 00  mov         ebx,dword ptr [esp+00008034h]
            00
  10002E42: 56                 push        esi
  10002E43: 6A 20              push        20h
  10002E45: 8B F1              mov         esi,ecx
  10002E47: 6A 00              push        0
  10002E49: FF D3              call        ebx
  10002E4B: 84 C0              test        al,al
  10002E4D: 75 10              jne         10002E5F
  10002E4F: 5E                 pop         esi
  10002E50: B8 08 00 00 00     mov         eax,8
  10002E55: 5B                 pop         ebx
  10002E56: 81 C4 28 80 00 00  add         esp,8028h
  10002E5C: C2 08 00           ret         8
  10002E5F: 57                 push        edi
  10002E60: B9 06 00 00 00     mov         ecx,6
  10002E65: 33 C0              xor         eax,eax
  10002E67: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  10002E6B: F3 AB              rep stos    dword ptr es:[edi]
  10002E6D: 8B 06              mov         eax,dword ptr [esi]
  10002E6F: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10002E73: 8D 56 08           lea         edx,[esi+8]
  10002E76: 51                 push        ecx
  10002E77: 52                 push        edx
  10002E78: 8B CE              mov         ecx,esi
  10002E7A: FF 50 4C           call        dword ptr [eax+4Ch]
  10002E7D: 84 C0              test        al,al
  10002E7F: 5F                 pop         edi
  10002E80: 75 10              jne         10002E92
  10002E82: 5E                 pop         esi
  10002E83: B8 07 00 00 00     mov         eax,7
  10002E88: 5B                 pop         ebx
  10002E89: 81 C4 28 80 00 00  add         esp,8028h
  10002E8F: C2 08 00           ret         8
  10002E92: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002E96: 83 F8 13           cmp         eax,13h
  10002E99: 7C 7F              jl          10002F1A
  10002E9B: 83 F8 14           cmp         eax,14h
  10002E9E: 7F 7A              jg          10002F1A
  10002EA0: 8A 44 24 1D        mov         al,byte ptr [esp+1Dh]
  10002EA4: 84 C0              test        al,al
  10002EA6: 74 72              je          10002F1A
  10002EA8: 8D 4C 24 20        lea         ecx,[esp+20h]
  10002EAC: E8 CF 42 00 00     call        10007180
  10002EB1: 6A 20              push        20h
  10002EB3: 6A 64              push        64h
  10002EB5: FF D3              call        ebx
  10002EB7: 84 C0              test        al,al
  10002EB9: 75 10              jne         10002ECB
  10002EBB: 5E                 pop         esi
  10002EBC: B8 08 00 00 00     mov         eax,8
  10002EC1: 5B                 pop         ebx
  10002EC2: 81 C4 28 80 00 00  add         esp,8028h
  10002EC8: C2 08 00           ret         8
  10002ECB: 6A 22              push        22h
  10002ECD: 6A 64              push        64h
  10002ECF: FF D3              call        ebx
  10002ED1: 66 8B 46 4A        mov         ax,word ptr [esi+4Ah]
  10002ED5: 6A 01              push        1
  10002ED7: 6A 00              push        0
  10002ED9: 50                 push        eax
  10002EDA: FF 15 2C 19 02 10  call        dword ptr ds:[1002192Ch]
  10002EE0: 85 C0              test        eax,eax
  10002EE2: 74 10              je          10002EF4
  10002EE4: 5E                 pop         esi
  10002EE5: B8 30 00 00 00     mov         eax,30h
  10002EEA: 5B                 pop         ebx
  10002EEB: 81 C4 28 80 00 00  add         esp,8028h
  10002EF1: C2 08 00           ret         8
  10002EF4: 6A 0F              push        0Fh
  10002EF6: 6A 00              push        0
  10002EF8: FF D3              call        ebx
  10002EFA: 66 8B 4E 4A        mov         cx,word ptr [esi+4Ah]
  10002EFE: 51                 push        ecx
  10002EFF: FF 15 3C 19 02 10  call        dword ptr ds:[1002193Ch]
  10002F05: 50                 push        eax
  10002F06: 8B CE              mov         ecx,esi
  10002F08: E8 23 F6 FF FF     call        10002530
  10002F0D: 5E                 pop         esi
  10002F0E: 33 C0              xor         eax,eax
  10002F10: 5B                 pop         ebx
  10002F11: 81 C4 28 80 00 00  add         esp,8028h
  10002F17: C2 08 00           ret         8
  10002F1A: 5E                 pop         esi
  10002F1B: B8 32 00 00 00     mov         eax,32h
  10002F20: 5B                 pop         ebx
  10002F21: 81 C4 28 80 00 00  add         esp,8028h
  10002F27: C2 08 00           ret         8
  10002F2A: 90                 nop
  10002F2B: 90                 nop
  10002F2C: 90                 nop
  10002F2D: 90                 nop
  10002F2E: 90                 nop
  10002F2F: 90                 nop
  10002F30: 53                 push        ebx
  10002F31: 56                 push        esi
  10002F32: 57                 push        edi
  10002F33: 8B D9              mov         ebx,ecx
  10002F35: 83 EC 20           sub         esp,20h
  10002F38: B9 07 00 00 00     mov         ecx,7
  10002F3D: 8D 74 24 34        lea         esi,[esp+34h]
  10002F41: 8B FC              mov         edi,esp
  10002F43: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002F45: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10002F49: 8B CB              mov         ecx,ebx
  10002F4B: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10002F4D: 50                 push        eax
  10002F4E: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10002F4F: E8 FC 03 00 00     call        10003350
  10002F54: 5F                 pop         edi
  10002F55: C7 03 4C 94 01 10  mov         dword ptr [ebx],1001944Ch    ; "p/"
  10002F5B: 8B C3              mov         eax,ebx
  10002F5D: 5E                 pop         esi
  10002F5E: 5B                 pop         ebx
  10002F5F: C2 24 00           ret         24h
  10002F62: 90                 nop
  10002F63: 90                 nop
  10002F64: 90                 nop
  10002F65: 90                 nop
  10002F66: 90                 nop
  10002F67: 90                 nop
  10002F68: 90                 nop
  10002F69: 90                 nop
  10002F6A: 90                 nop
  10002F6B: 90                 nop
  10002F6C: 90                 nop
  10002F6D: 90                 nop
  10002F6E: 90                 nop
  10002F6F: 90                 nop
  10002F70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002F74: 83 EC 10           sub         esp,10h
  10002F77: 56                 push        esi
  10002F78: 57                 push        edi
  10002F79: 8B F1              mov         esi,ecx
  10002F7B: 50                 push        eax
  10002F7C: E8 5F 17 00 00     call        100046E0
  10002F81: 8B F8              mov         edi,eax
  10002F83: 83 FF 06           cmp         edi,6
  10002F86: 75 21              jne         10002FA9
  10002F88: 8D 4C 24 08        lea         ecx,[esp+8]
  10002F8C: 8D 56 08           lea         edx,[esi+8]
  10002F8F: 51                 push        ecx
  10002F90: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10002F93: 52                 push        edx
  10002F94: E8 17 EB FF FF     call        10001AB0
  10002F99: 39 7C 24 08        cmp         dword ptr [esp+8],edi
  10002F9D: 75 0A              jne         10002FA9
  10002F9F: 5F                 pop         edi
  10002FA0: 33 C0              xor         eax,eax
  10002FA2: 5E                 pop         esi
  10002FA3: 83 C4 10           add         esp,10h
  10002FA6: C2 04 00           ret         4
  10002FA9: 8B C7              mov         eax,edi
  10002FAB: 5F                 pop         edi
  10002FAC: 5E                 pop         esi
  10002FAD: 83 C4 10           add         esp,10h
  10002FB0: C2 04 00           ret         4
  10002FB3: 90                 nop
  10002FB4: 90                 nop
  10002FB5: 90                 nop
  10002FB6: 90                 nop
  10002FB7: 90                 nop
  10002FB8: 90                 nop
  10002FB9: 90                 nop
  10002FBA: 90                 nop
  10002FBB: 90                 nop
  10002FBC: 90                 nop
  10002FBD: 90                 nop
  10002FBE: 90                 nop
  10002FBF: 90                 nop
  10002FC0: 53                 push        ebx
  10002FC1: 55                 push        ebp
  10002FC2: 8B 2D 34 91 01 10  mov         ebp,dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10002FC8: 56                 push        esi
  10002FC9: 57                 push        edi
  10002FCA: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10002FCE: 8B D9              mov         ebx,ecx
  10002FD0: 33 F6              xor         esi,esi
  10002FD2: 85 FF              test        edi,edi
  10002FD4: 74 05              je          10002FDB
  10002FD6: 6A 03              push        3
  10002FD8: 56                 push        esi
  10002FD9: FF D7              call        edi
  10002FDB: 68 F4 01 00 00     push        1F4h
  10002FE0: FF D5              call        ebp
  10002FE2: 83 FE 63           cmp         esi,63h
  10002FE5: 76 04              jbe         10002FEB
  10002FE7: 33 F6              xor         esi,esi
  10002FE9: EB 01              jmp         10002FEC
  10002FEB: 46                 inc         esi
  10002FEC: 8B 4B 46           mov         ecx,dword ptr [ebx+46h]
  10002FEF: 8D 43 08           lea         eax,[ebx+8]
  10002FF2: 50                 push        eax
  10002FF3: E8 88 EE FF FF     call        10001E80
  10002FF8: 84 C0              test        al,al
  10002FFA: 75 D6              jne         10002FD2
  10002FFC: 83 FE 64           cmp         esi,64h
  10002FFF: 77 0B              ja          1000300C
  10003001: 6A 03              push        3
  10003003: 56                 push        esi
  10003004: FF D7              call        edi
  10003006: 46                 inc         esi
  10003007: 83 FE 64           cmp         esi,64h
  1000300A: 76 F5              jbe         10003001
  1000300C: 5F                 pop         edi
  1000300D: 5E                 pop         esi
  1000300E: 5D                 pop         ebp
  1000300F: 33 C0              xor         eax,eax
  10003011: 5B                 pop         ebx
  10003012: C2 04 00           ret         4
  10003015: 90                 nop
  10003016: 90                 nop
  10003017: 90                 nop
  10003018: 90                 nop
  10003019: 90                 nop
  1000301A: 90                 nop
  1000301B: 90                 nop
  1000301C: 90                 nop
  1000301D: 90                 nop
  1000301E: 90                 nop
  1000301F: 90                 nop
  10003020: 53                 push        ebx
  10003021: 56                 push        esi
  10003022: 57                 push        edi
  10003023: 8B D9              mov         ebx,ecx
  10003025: 83 EC 20           sub         esp,20h
  10003028: B9 07 00 00 00     mov         ecx,7
  1000302D: 8D 74 24 34        lea         esi,[esp+34h]
  10003031: 8B FC              mov         edi,esp
  10003033: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003035: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10003039: 8B CB              mov         ecx,ebx
  1000303B: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  1000303D: 50                 push        eax
  1000303E: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000303F: E8 8C 09 00 00     call        100039D0
  10003044: 5F                 pop         edi
  10003045: C7 03 AC 94 01 10  mov         dword ptr [ebx],100194ACh
  1000304B: 8B C3              mov         eax,ebx
  1000304D: 5E                 pop         esi
  1000304E: 5B                 pop         ebx
  1000304F: C2 24 00           ret         24h
  10003052: 90                 nop
  10003053: 90                 nop
  10003054: 90                 nop
  10003055: 90                 nop
  10003056: 90                 nop
  10003057: 90                 nop
  10003058: 90                 nop
  10003059: 90                 nop
  1000305A: 90                 nop
  1000305B: 90                 nop
  1000305C: 90                 nop
  1000305D: 90                 nop
  1000305E: 90                 nop
  1000305F: 90                 nop
  10003060: 56                 push        esi
  10003061: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003065: 56                 push        esi
  10003066: E8 B5 0D 00 00     call        10003E20
  1000306B: 8B 0E              mov         ecx,dword ptr [esi]
  1000306D: 80 E5 FB           and         ch,0FBh
  10003070: 89 0E              mov         dword ptr [esi],ecx
  10003072: 5E                 pop         esi
  10003073: C2 04 00           ret         4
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
  10003080: 83 EC 20           sub         esp,20h
  10003083: 53                 push        ebx
  10003084: 55                 push        ebp
  10003085: 56                 push        esi
  10003086: 8B F1              mov         esi,ecx
  10003088: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  1000308C: 8B 06              mov         eax,dword ptr [esi]
  1000308E: 51                 push        ecx
  1000308F: 8B CE              mov         ecx,esi
  10003091: FF 50 24           call        dword ptr [eax+24h]
  10003094: 8A 44 24 34        mov         al,byte ptr [esp+34h]
  10003098: 84 C0              test        al,al
  1000309A: 74 17              je          100030B3
  1000309C: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100030A0: F6 C4 04           test        ah,4
  100030A3: 75 0E              jne         100030B3
  100030A5: 5E                 pop         esi
  100030A6: 5D                 pop         ebp
  100030A7: B8 0E 00 00 00     mov         eax,0Eh
  100030AC: 5B                 pop         ebx
  100030AD: 83 C4 20           add         esp,20h
  100030B0: C2 08 00           ret         8
  100030B3: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100030B6: 8D 54 24 18        lea         edx,[esp+18h]
  100030BA: 8D 5E 08           lea         ebx,[esi+8]
  100030BD: 52                 push        edx
  100030BE: 53                 push        ebx
  100030BF: E8 8C EB FF FF     call        10001C50
  100030C4: 84 C0              test        al,al
  100030C6: 75 0E              jne         100030D6
  100030C8: 5E                 pop         esi
  100030C9: 5D                 pop         ebp
  100030CA: B8 07 00 00 00     mov         eax,7
  100030CF: 5B                 pop         ebx
  100030D0: 83 C4 20           add         esp,20h
  100030D3: C2 08 00           ret         8
  100030D6: 8B 06              mov         eax,dword ptr [esi]
  100030D8: 8B CE              mov         ecx,esi
  100030DA: FF 50 20           call        dword ptr [eax+20h]
  100030DD: 8B 44 24 22        mov         eax,dword ptr [esp+22h]
  100030E1: 8B 6C 24 30        mov         ebp,dword ptr [esp+30h]
  100030E5: 83 E8 00           sub         eax,0
  100030E8: 74 10              je          100030FA
  100030EA: 83 E8 02           sub         eax,2
  100030ED: 74 60              je          1000314F
  100030EF: 5E                 pop         esi
  100030F0: 5D                 pop         ebp
  100030F1: 33 C0              xor         eax,eax
  100030F3: 5B                 pop         ebx
  100030F4: 83 C4 20           add         esp,20h
  100030F7: C2 08 00           ret         8
  100030FA: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100030FD: 68 40 05 23 00     push        230540h
  10003102: 53                 push        ebx
  10003103: E8 C8 E1 FF FF     call        100012D0
  10003108: 84 C0              test        al,al
  1000310A: 74 70              je          1000317C
  1000310C: 8B 46 46           mov         eax,dword ptr [esi+46h]
  1000310F: 33 C9              xor         ecx,ecx
  10003111: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  10003114: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  10003117: 66 85 C9           test        cx,cx
  1000311A: 75 60              jne         1000317C
  1000311C: 57                 push        edi
  1000311D: 33 FF              xor         edi,edi
  1000311F: 83 FF 63           cmp         edi,63h
  10003122: 76 04              jbe         10003128
  10003124: 33 FF              xor         edi,edi
  10003126: EB 01              jmp         10003129
  10003128: 47                 inc         edi
  10003129: 6A 32              push        32h
  1000312B: 57                 push        edi
  1000312C: FF D5              call        ebp
  1000312E: 68 F4 01 00 00     push        1F4h
  10003133: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10003139: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000313C: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10003140: 52                 push        edx
  10003141: 53                 push        ebx
  10003142: E8 09 EB FF FF     call        10001C50
  10003147: 83 7C 24 26 02     cmp         dword ptr [esp+26h],2
  1000314C: 75 D1              jne         1000311F
  1000314E: 5F                 pop         edi
  1000314F: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003152: 6A 00              push        0
  10003154: 6A 00              push        0
  10003156: 53                 push        ebx
  10003157: E8 24 E1 FF FF     call        10001280
  1000315C: 8B 06              mov         eax,dword ptr [esi]
  1000315E: 6A 33              push        33h
  10003160: 55                 push        ebp
  10003161: 8B CE              mov         ecx,esi
  10003163: FF 50 30           call        dword ptr [eax+30h]
  10003166: 68 E8 03 00 00     push        3E8h
  1000316B: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10003171: 5E                 pop         esi
  10003172: 5D                 pop         ebp
  10003173: 33 C0              xor         eax,eax
  10003175: 5B                 pop         ebx
  10003176: 83 C4 20           add         esp,20h
  10003179: C2 08 00           ret         8
  1000317C: 5E                 pop         esi
  1000317D: 5D                 pop         ebp
  1000317E: B8 34 00 00 00     mov         eax,34h
  10003183: 5B                 pop         ebx
  10003184: 83 C4 20           add         esp,20h
  10003187: C2 08 00           ret         8
  1000318A: 90                 nop
  1000318B: 90                 nop
  1000318C: 90                 nop
  1000318D: 90                 nop
  1000318E: 90                 nop
  1000318F: 90                 nop
  10003190: 83 EC 30           sub         esp,30h
  10003193: 56                 push        esi
  10003194: 8B F1              mov         esi,ecx
  10003196: 8D 4C 24 04        lea         ecx,[esp+4]
  1000319A: 57                 push        edi
  1000319B: 8B 06              mov         eax,dword ptr [esi]
  1000319D: 51                 push        ecx
  1000319E: 8B CE              mov         ecx,esi
  100031A0: FF 50 24           call        dword ptr [eax+24h]
  100031A3: 8A 44 24 3C        mov         al,byte ptr [esp+3Ch]
  100031A7: 84 C0              test        al,al
  100031A9: 74 16              je          100031C1
  100031AB: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100031AF: F6 C4 04           test        ah,4
  100031B2: 75 0D              jne         100031C1
  100031B4: 5F                 pop         edi
  100031B5: B8 0E 00 00 00     mov         eax,0Eh
  100031BA: 5E                 pop         esi
  100031BB: 83 C4 30           add         esp,30h
  100031BE: C2 04 00           ret         4
  100031C1: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100031C4: 8D 54 24 24        lea         edx,[esp+24h]
  100031C8: 8D 7E 08           lea         edi,[esi+8]
  100031CB: 52                 push        edx
  100031CC: 57                 push        edi
  100031CD: E8 7E EA FF FF     call        10001C50
  100031D2: 84 C0              test        al,al
  100031D4: 75 0D              jne         100031E3
  100031D6: 5F                 pop         edi
  100031D7: B8 07 00 00 00     mov         eax,7
  100031DC: 5E                 pop         esi
  100031DD: 83 C4 30           add         esp,30h
  100031E0: C2 04 00           ret         4
  100031E3: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100031E6: 8D 44 24 14        lea         eax,[esp+14h]
  100031EA: 50                 push        eax
  100031EB: 57                 push        edi
  100031EC: E8 BF E8 FF FF     call        10001AB0
  100031F1: 84 C0              test        al,al
  100031F3: 75 0D              jne         10003202
  100031F5: 5F                 pop         edi
  100031F6: B8 07 00 00 00     mov         eax,7
  100031FB: 5E                 pop         esi
  100031FC: 83 C4 30           add         esp,30h
  100031FF: C2 04 00           ret         4
  10003202: 66 83 7C 24 1C 01  cmp         word ptr [esp+1Ch],1
  10003208: 75 43              jne         1000324D
  1000320A: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1000320E: 85 C0              test        eax,eax
  10003210: 75 3B              jne         1000324D
  10003212: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  10003216: 85 C0              test        eax,eax
  10003218: 75 33              jne         1000324D
  1000321A: 8A 44 24 2C        mov         al,byte ptr [esp+2Ch]
  1000321E: 84 C0              test        al,al
  10003220: 74 2B              je          1000324D
  10003222: 8B CE              mov         ecx,esi
  10003224: E8 27 08 00 00     call        10003A50
  10003229: 39 44 24 18        cmp         dword ptr [esp+18h],eax
  1000322D: 73 0D              jae         1000323C
  1000322F: 5F                 pop         edi
  10003230: B8 04 00 00 00     mov         eax,4
  10003235: 5E                 pop         esi
  10003236: 83 C4 30           add         esp,30h
  10003239: C2 04 00           ret         4
  1000323C: 8B 16              mov         edx,dword ptr [esi]
  1000323E: 8B CE              mov         ecx,esi
  10003240: FF 52 20           call        dword ptr [edx+20h]
  10003243: 5F                 pop         edi
  10003244: 33 C0              xor         eax,eax
  10003246: 5E                 pop         esi
  10003247: 83 C4 30           add         esp,30h
  1000324A: C2 04 00           ret         4
  1000324D: 5F                 pop         edi
  1000324E: B8 02 00 00 00     mov         eax,2
  10003253: 5E                 pop         esi
  10003254: 83 C4 30           add         esp,30h
  10003257: C2 04 00           ret         4
  1000325A: 90                 nop
  1000325B: 90                 nop
  1000325C: 90                 nop
  1000325D: 90                 nop
  1000325E: 90                 nop
  1000325F: 90                 nop
  10003260: 53                 push        ebx
  10003261: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  10003265: 55                 push        ebp
  10003266: 56                 push        esi
  10003267: 8B F1              mov         esi,ecx
  10003269: 53                 push        ebx
  1000326A: E8 B1 15 00 00     call        10004820
  1000326F: 8B E8              mov         ebp,eax
  10003271: 85 ED              test        ebp,ebp
  10003273: 75 4B              jne         100032C0
  10003275: 57                 push        edi
  10003276: 6A 06              push        6
  10003278: 50                 push        eax
  10003279: FF D3              call        ebx
  1000327B: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000327E: 8D 7E 08           lea         edi,[esi+8]
  10003281: 6A 10              push        10h
  10003283: 57                 push        edi
  10003284: E8 B7 DF FF FF     call        10001240
  10003289: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000328C: 6A 01              push        1
  1000328E: 6A 01              push        1
  10003290: 57                 push        edi
  10003291: E8 EA DF FF FF     call        10001280
  10003296: 8B 06              mov         eax,dword ptr [esi]
  10003298: 6A 30              push        30h
  1000329A: 53                 push        ebx
  1000329B: 8B CE              mov         ecx,esi
  1000329D: FF 50 30           call        dword ptr [eax+30h]
  100032A0: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100032A3: 6A 05              push        5
  100032A5: 6A 01              push        1
  100032A7: 57                 push        edi
  100032A8: E8 D3 DF FF FF     call        10001280
  100032AD: 8B 16              mov         edx,dword ptr [esi]
  100032AF: 6A 31              push        31h
  100032B1: 53                 push        ebx
  100032B2: 8B CE              mov         ecx,esi
  100032B4: FF 52 30           call        dword ptr [edx+30h]
  100032B7: 5F                 pop         edi
  100032B8: 8B C5              mov         eax,ebp
  100032BA: 5E                 pop         esi
  100032BB: 5D                 pop         ebp
  100032BC: 5B                 pop         ebx
  100032BD: C2 04 00           ret         4
  100032C0: 8B C5              mov         eax,ebp
  100032C2: 5E                 pop         esi
  100032C3: 5D                 pop         ebp
  100032C4: 5B                 pop         ebx
  100032C5: C2 04 00           ret         4
  100032C8: 90                 nop
  100032C9: 90                 nop
  100032CA: 90                 nop
  100032CB: 90                 nop
  100032CC: 90                 nop
  100032CD: 90                 nop
  100032CE: 90                 nop
  100032CF: 90                 nop
  100032D0: 83 EC 10           sub         esp,10h
  100032D3: 53                 push        ebx
  100032D4: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  100032D8: 55                 push        ebp
  100032D9: 56                 push        esi
  100032DA: 57                 push        edi
  100032DB: 8B 7C 24 24        mov         edi,dword ptr [esp+24h]
  100032DF: 8B E9              mov         ebp,ecx
  100032E1: 33 F6              xor         esi,esi
  100032E3: 85 FF              test        edi,edi
  100032E5: 74 04              je          100032EB
  100032E7: 53                 push        ebx
  100032E8: 56                 push        esi
  100032E9: FF D7              call        edi
  100032EB: 68 F4 01 00 00     push        1F4h
  100032F0: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  100032F6: 83 FE 63           cmp         esi,63h
  100032F9: 76 04              jbe         100032FF
  100032FB: 33 F6              xor         esi,esi
  100032FD: EB 01              jmp         10003300
  100032FF: 46                 inc         esi
  10003300: 33 C0              xor         eax,eax
  10003302: 8D 4C 24 10        lea         ecx,[esp+10h]
  10003306: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1000330A: 8D 55 08           lea         edx,[ebp+8]
  1000330D: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10003311: 51                 push        ecx
  10003312: 8B 4D 46           mov         ecx,dword ptr [ebp+46h]
  10003315: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10003319: 52                 push        edx
  1000331A: 88 44 24 24        mov         byte ptr [esp+24h],al
  1000331E: E8 3D DE FF FF     call        10001160
  10003323: 66 8B 44 24 10     mov         ax,word ptr [esp+10h]
  10003328: 66 3D 07 04        cmp         ax,407h
  1000332C: 74 B5              je          100032E3
  1000332E: 66 3D 08 04        cmp         ax,408h
  10003332: 74 AF              je          100032E3
  10003334: 83 FE 64           cmp         esi,64h
  10003337: 77 0A              ja          10003343
  10003339: 53                 push        ebx
  1000333A: 56                 push        esi
  1000333B: FF D7              call        edi
  1000333D: 46                 inc         esi
  1000333E: 83 FE 64           cmp         esi,64h
  10003341: 76 F6              jbe         10003339
  10003343: 5F                 pop         edi
  10003344: 5E                 pop         esi
  10003345: 5D                 pop         ebp
  10003346: 5B                 pop         ebx
  10003347: 83 C4 10           add         esp,10h
  1000334A: C2 08 00           ret         8
  1000334D: 90                 nop
  1000334E: 90                 nop
  1000334F: 90                 nop
  10003350: 53                 push        ebx
  10003351: 56                 push        esi
  10003352: 57                 push        edi
  10003353: 8B D9              mov         ebx,ecx
  10003355: 83 EC 20           sub         esp,20h
  10003358: B9 07 00 00 00     mov         ecx,7
  1000335D: 8D 74 24 34        lea         esi,[esp+34h]
  10003361: 8B FC              mov         edi,esp
  10003363: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003365: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10003369: 8B CB              mov         ecx,ebx
  1000336B: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  1000336D: 50                 push        eax
  1000336E: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000336F: E8 5C 06 00 00     call        100039D0
  10003374: 5F                 pop         edi
  10003375: C7 03 08 95 01 10  mov         dword ptr [ebx],10019508h
  1000337B: 8B C3              mov         eax,ebx
  1000337D: 5E                 pop         esi
  1000337E: 5B                 pop         ebx
  1000337F: C2 24 00           ret         24h
  10003382: 90                 nop
  10003383: 90                 nop
  10003384: 90                 nop
  10003385: 90                 nop
  10003386: 90                 nop
  10003387: 90                 nop
  10003388: 90                 nop
  10003389: 90                 nop
  1000338A: 90                 nop
  1000338B: 90                 nop
  1000338C: 90                 nop
  1000338D: 90                 nop
  1000338E: 90                 nop
  1000338F: 90                 nop
  10003390: B8 28 80 00 00     mov         eax,8028h
  10003395: E8 C6 49 00 00     call        10007D60
  1000339A: 53                 push        ebx
  1000339B: 55                 push        ebp
  1000339C: 8B AC 24 38 80 00  mov         ebp,dword ptr [esp+00008038h]
            00
  100033A3: 56                 push        esi
  100033A4: 57                 push        edi
  100033A5: 6A 20              push        20h
  100033A7: 8B F1              mov         esi,ecx
  100033A9: 6A 00              push        0
  100033AB: FF D5              call        ebp
  100033AD: 84 C0              test        al,al
  100033AF: 75 12              jne         100033C3
  100033B1: 5F                 pop         edi
  100033B2: 5E                 pop         esi
  100033B3: 5D                 pop         ebp
  100033B4: B8 08 00 00 00     mov         eax,8
  100033B9: 5B                 pop         ebx
  100033BA: 81 C4 28 80 00 00  add         esp,8028h
  100033C0: C2 08 00           ret         8
  100033C3: B9 06 00 00 00     mov         ecx,6
  100033C8: 33 C0              xor         eax,eax
  100033CA: 8D 7C 24 10        lea         edi,[esp+10h]
  100033CE: 8D 5E 08           lea         ebx,[esi+8]
  100033D1: F3 AB              rep stos    dword ptr es:[edi]
  100033D3: 8B 06              mov         eax,dword ptr [esi]
  100033D5: 8D 4C 24 10        lea         ecx,[esp+10h]
  100033D9: 51                 push        ecx
  100033DA: 53                 push        ebx
  100033DB: 8B CE              mov         ecx,esi
  100033DD: FF 50 4C           call        dword ptr [eax+4Ch]
  100033E0: 84 C0              test        al,al
  100033E2: 75 12              jne         100033F6
  100033E4: 5F                 pop         edi
  100033E5: 5E                 pop         esi
  100033E6: 5D                 pop         ebp
  100033E7: B8 07 00 00 00     mov         eax,7
  100033EC: 5B                 pop         ebx
  100033ED: 81 C4 28 80 00 00  add         esp,8028h
  100033F3: C2 08 00           ret         8
  100033F6: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100033FA: 83 F8 13           cmp         eax,13h
  100033FD: 0F 8C FA 00 00 00  jl          100034FD
  10003403: 83 F8 14           cmp         eax,14h
  10003406: 0F 8F F1 00 00 00  jg          100034FD
  1000340C: 8A 44 24 25        mov         al,byte ptr [esp+25h]
  10003410: 84 C0              test        al,al
  10003412: 0F 84 E5 00 00 00  je          100034FD
  10003418: 8D 4C 24 28        lea         ecx,[esp+28h]
  1000341C: E8 5F 3D 00 00     call        10007180
  10003421: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003424: 8B F8              mov         edi,eax
  10003426: 68 00 80 00 00     push        8000h
  1000342B: 57                 push        edi
  1000342C: 68 C0 00 00 00     push        0C0h
  10003431: 53                 push        ebx
  10003432: E8 59 E2 FF FF     call        10001690
  10003437: 84 C0              test        al,al
  10003439: 75 12              jne         1000344D
  1000343B: 5F                 pop         edi
  1000343C: 5E                 pop         esi
  1000343D: 5D                 pop         ebp
  1000343E: B8 07 00 00 00     mov         eax,7
  10003443: 5B                 pop         ebx
  10003444: 81 C4 28 80 00 00  add         esp,8028h
  1000344A: C2 08 00           ret         8
  1000344D: F6 47 04 0F        test        byte ptr [edi+4],0Fh
  10003451: 74 12              je          10003465
  10003453: 5F                 pop         edi
  10003454: 5E                 pop         esi
  10003455: 5D                 pop         ebp
  10003456: B8 33 00 00 00     mov         eax,33h
  1000345B: 5B                 pop         ebx
  1000345C: 81 C4 28 80 00 00  add         esp,8028h
  10003462: C2 08 00           ret         8
  10003465: 8B 16              mov         edx,dword ptr [esi]
  10003467: 6A 00              push        0
  10003469: 8B CE              mov         ecx,esi
  1000346B: FF 52 18           call        dword ptr [edx+18h]
  1000346E: 84 C0              test        al,al
  10003470: 75 12              jne         10003484
  10003472: 5F                 pop         edi
  10003473: 5E                 pop         esi
  10003474: 5D                 pop         ebp
  10003475: B8 01 00 00 00     mov         eax,1
  1000347A: 5B                 pop         ebx
  1000347B: 81 C4 28 80 00 00  add         esp,8028h
  10003481: C2 08 00           ret         8
  10003484: 6A 20              push        20h
  10003486: 6A 64              push        64h
  10003488: FF D5              call        ebp
  1000348A: 84 C0              test        al,al
  1000348C: 75 12              jne         100034A0
  1000348E: 5F                 pop         edi
  1000348F: 5E                 pop         esi
  10003490: 5D                 pop         ebp
  10003491: B8 08 00 00 00     mov         eax,8
  10003496: 5B                 pop         ebx
  10003497: 81 C4 28 80 00 00  add         esp,8028h
  1000349D: C2 08 00           ret         8
  100034A0: 8B 84 24 3C 80 00  mov         eax,dword ptr [esp+0000803Ch]
            00
  100034A7: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100034AA: 6A 00              push        0
  100034AC: 50                 push        eax
  100034AD: 6A 10              push        10h
  100034AF: 53                 push        ebx
  100034B0: E8 AB DE FF FF     call        10001360
  100034B5: 84 C0              test        al,al
  100034B7: 74 32              je          100034EB
  100034B9: 8B 46 46           mov         eax,dword ptr [esi+46h]
  100034BC: 33 C9              xor         ecx,ecx
  100034BE: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  100034C1: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  100034C4: 66 85 C9           test        cx,cx
  100034C7: 75 22              jne         100034EB
  100034C9: 8B 16              mov         edx,dword ptr [esi]
  100034CB: 55                 push        ebp
  100034CC: 8B CE              mov         ecx,esi
  100034CE: FF 52 5C           call        dword ptr [edx+5Ch]
  100034D1: 8B F0              mov         esi,eax
  100034D3: 85 F6              test        esi,esi
  100034D5: 75 05              jne         100034DC
  100034D7: 6A 0F              push        0Fh
  100034D9: 50                 push        eax
  100034DA: FF D5              call        ebp
  100034DC: 8B C6              mov         eax,esi
  100034DE: 5F                 pop         edi
  100034DF: 5E                 pop         esi
  100034E0: 5D                 pop         ebp
  100034E1: 5B                 pop         ebx
  100034E2: 81 C4 28 80 00 00  add         esp,8028h
  100034E8: C2 08 00           ret         8
  100034EB: 5F                 pop         edi
  100034EC: 5E                 pop         esi
  100034ED: 5D                 pop         ebp
  100034EE: B8 30 00 00 00     mov         eax,30h
  100034F3: 5B                 pop         ebx
  100034F4: 81 C4 28 80 00 00  add         esp,8028h
  100034FA: C2 08 00           ret         8
  100034FD: 5F                 pop         edi
  100034FE: 5E                 pop         esi
  100034FF: 5D                 pop         ebp
  10003500: B8 32 00 00 00     mov         eax,32h
  10003505: 5B                 pop         ebx
  10003506: 81 C4 28 80 00 00  add         esp,8028h
  1000350C: C2 08 00           ret         8
  1000350F: 90                 nop
  10003510: 83 EC 18           sub         esp,18h
  10003513: 53                 push        ebx
  10003514: 55                 push        ebp
  10003515: 56                 push        esi
  10003516: 57                 push        edi
  10003517: 8B F9              mov         edi,ecx
  10003519: 33 F6              xor         esi,esi
  1000351B: BD 22 00 00 00     mov         ebp,22h
  10003520: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003523: E8 68 1C 00 00     call        10005190
  10003528: 83 F8 02           cmp         eax,2
  1000352B: 0F 85 9F 00 00 00  jne         100035D0
  10003531: 33 C0              xor         eax,eax
  10003533: 8B 5C 24 2C        mov         ebx,dword ptr [esp+2Ch]
  10003537: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1000353B: C7 44 24 10 21 00  mov         dword ptr [esp+10h],21h
            00 00
  10003543: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10003547: 8D 6F 08           lea         ebp,[edi+8]
  1000354A: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  1000354E: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10003552: 66 89 44 24 24     mov         word ptr [esp+24h],ax
  10003557: 88 44 24 26        mov         byte ptr [esp+26h],al
  1000355B: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1000355F: 81 E1 FF 00 00 00  and         ecx,0FFh
  10003565: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  10003569: DB 44 24 2C        fild        dword ptr [esp+2Ch]
  1000356D: DC 0D 70 95 01 10  fmul        qword ptr ds:[10019570h]
  10003573: DC 0D 68 95 01 10  fmul        qword ptr ds:[10019568h]
  10003579: E8 62 48 00 00     call        10007DE0
  1000357E: 8B F0              mov         esi,eax
  10003580: 6A 21              push        21h
  10003582: 56                 push        esi
  10003583: FF D3              call        ebx
  10003585: 6A 64              push        64h
  10003587: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  1000358D: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003590: 8D 54 24 14        lea         edx,[esp+14h]
  10003594: 52                 push        edx
  10003595: 55                 push        ebp
  10003596: E8 95 E4 FF FF     call        10001A30
  1000359B: 8A 44 24 16        mov         al,byte ptr [esp+16h]
  1000359F: 24 0F              and         al,0Fh
  100035A1: 3C 02              cmp         al,2
  100035A3: 75 0C              jne         100035B1
  100035A5: 8A 4C 24 23        mov         cl,byte ptr [esp+23h]
  100035A9: 80 E1 80           and         cl,80h
  100035AC: 80 F9 80           cmp         cl,80h
  100035AF: 74 AA              je          1000355B
  100035B1: 83 FE 64           cmp         esi,64h
  100035B4: 77 0E              ja          100035C4
  100035B6: 8B 6C 24 10        mov         ebp,dword ptr [esp+10h]
  100035BA: 55                 push        ebp
  100035BB: 56                 push        esi
  100035BC: FF D3              call        ebx
  100035BE: 46                 inc         esi
  100035BF: 83 FE 64           cmp         esi,64h
  100035C2: 76 F6              jbe         100035BA
  100035C4: 5F                 pop         edi
  100035C5: 5E                 pop         esi
  100035C6: 5D                 pop         ebp
  100035C7: 33 C0              xor         eax,eax
  100035C9: 5B                 pop         ebx
  100035CA: 83 C4 18           add         esp,18h
  100035CD: C2 04 00           ret         4
  100035D0: 8B 5C 24 2C        mov         ebx,dword ptr [esp+2Ch]
  100035D4: 8B 17              mov         edx,dword ptr [edi]
  100035D6: 6A 22              push        22h
  100035D8: 53                 push        ebx
  100035D9: 8B CF              mov         ecx,edi
  100035DB: FF 52 30           call        dword ptr [edx+30h]
  100035DE: EB DA              jmp         100035BA
  100035E0: 8B 01              mov         eax,dword ptr [ecx]
  100035E2: 56                 push        esi
  100035E3: 57                 push        edi
  100035E4: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  100035E8: 6A 03              push        3
  100035EA: 57                 push        edi
  100035EB: 33 F6              xor         esi,esi
  100035ED: FF 50 30           call        dword ptr [eax+30h]
  100035F0: 6A 03              push        3
  100035F2: 56                 push        esi
  100035F3: FF D7              call        edi
  100035F5: 46                 inc         esi
  100035F6: 83 FE 64           cmp         esi,64h
  100035F9: 76 F5              jbe         100035F0
  100035FB: 5F                 pop         edi
  100035FC: 33 C0              xor         eax,eax
  100035FE: 5E                 pop         esi
  100035FF: C2 04 00           ret         4
  10003602: 90                 nop
  10003603: 90                 nop
  10003604: 90                 nop
  10003605: 90                 nop
  10003606: 90                 nop
  10003607: 90                 nop
  10003608: 90                 nop
  10003609: 90                 nop
  1000360A: 90                 nop
  1000360B: 90                 nop
  1000360C: 90                 nop
  1000360D: 90                 nop
  1000360E: 90                 nop
  1000360F: 90                 nop
  10003610: 53                 push        ebx
  10003611: 56                 push        esi
  10003612: 57                 push        edi
  10003613: 8B D9              mov         ebx,ecx
  10003615: 83 EC 20           sub         esp,20h
  10003618: B9 07 00 00 00     mov         ecx,7
  1000361D: 8D 74 24 34        lea         esi,[esp+34h]
  10003621: 8B FC              mov         edi,esp
  10003623: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003625: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10003629: 8B CB              mov         ecx,ebx
  1000362B: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  1000362D: 50                 push        eax
  1000362E: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000362F: E8 EC F9 FF FF     call        10003020
  10003634: 5F                 pop         edi
  10003635: C7 03 78 95 01 10  mov         dword ptr [ebx],10019578h
  1000363B: 8B C3              mov         eax,ebx
  1000363D: 5E                 pop         esi
  1000363E: 5B                 pop         ebx
  1000363F: C2 24 00           ret         24h
  10003642: 90                 nop
  10003643: 90                 nop
  10003644: 90                 nop
  10003645: 90                 nop
  10003646: 90                 nop
  10003647: 90                 nop
  10003648: 90                 nop
  10003649: 90                 nop
  1000364A: 90                 nop
  1000364B: 90                 nop
  1000364C: 90                 nop
  1000364D: 90                 nop
  1000364E: 90                 nop
  1000364F: 90                 nop
  10003650: C7 01 F0 93 01 10  mov         dword ptr [ecx],100193F0h
  10003656: C3                 ret
  10003657: 90                 nop
  10003658: 90                 nop
  10003659: 90                 nop
  1000365A: 90                 nop
  1000365B: 90                 nop
  1000365C: 90                 nop
  1000365D: 90                 nop
  1000365E: 90                 nop
  1000365F: 90                 nop
  10003660: 8B 01              mov         eax,dword ptr [ecx]
  10003662: 56                 push        esi
  10003663: 57                 push        edi
  10003664: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10003668: 6A 22              push        22h
  1000366A: 57                 push        edi
  1000366B: 33 F6              xor         esi,esi
  1000366D: FF 50 30           call        dword ptr [eax+30h]
  10003670: 6A 22              push        22h
  10003672: 56                 push        esi
  10003673: FF D7              call        edi
  10003675: 46                 inc         esi
  10003676: 83 FE 64           cmp         esi,64h
  10003679: 76 F5              jbe         10003670
  1000367B: 5F                 pop         edi
  1000367C: 33 C0              xor         eax,eax
  1000367E: 5E                 pop         esi
  1000367F: C2 04 00           ret         4
  10003682: 90                 nop
  10003683: 90                 nop
  10003684: 90                 nop
  10003685: 90                 nop
  10003686: 90                 nop
  10003687: 90                 nop
  10003688: 90                 nop
  10003689: 90                 nop
  1000368A: 90                 nop
  1000368B: 90                 nop
  1000368C: 90                 nop
  1000368D: 90                 nop
  1000368E: 90                 nop
  1000368F: 90                 nop
  10003690: 53                 push        ebx
  10003691: 56                 push        esi
  10003692: 57                 push        edi
  10003693: 8B D9              mov         ebx,ecx
  10003695: 83 EC 20           sub         esp,20h
  10003698: B9 07 00 00 00     mov         ecx,7
  1000369D: 8D 74 24 34        lea         esi,[esp+34h]
  100036A1: 8B FC              mov         edi,esp
  100036A3: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100036A5: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  100036A9: 8B CB              mov         ecx,ebx
  100036AB: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100036AD: 50                 push        eax
  100036AE: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100036AF: E8 1C 03 00 00     call        100039D0
  100036B4: 5F                 pop         edi
  100036B5: C7 03 D4 95 01 10  mov         dword ptr [ebx],100195D4h
  100036BB: 8B C3              mov         eax,ebx
  100036BD: 5E                 pop         esi
  100036BE: 5B                 pop         ebx
  100036BF: C2 24 00           ret         24h
  100036C2: 90                 nop
  100036C3: 90                 nop
  100036C4: 90                 nop
  100036C5: 90                 nop
  100036C6: 90                 nop
  100036C7: 90                 nop
  100036C8: 90                 nop
  100036C9: 90                 nop
  100036CA: 90                 nop
  100036CB: 90                 nop
  100036CC: 90                 nop
  100036CD: 90                 nop
  100036CE: 90                 nop
  100036CF: 90                 nop
  100036D0: 53                 push        ebx
  100036D1: 56                 push        esi
  100036D2: 57                 push        edi
  100036D3: 8B D9              mov         ebx,ecx
  100036D5: 83 EC 20           sub         esp,20h
  100036D8: B9 07 00 00 00     mov         ecx,7
  100036DD: 8D 74 24 34        lea         esi,[esp+34h]
  100036E1: 8B FC              mov         edi,esp
  100036E3: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100036E5: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  100036E9: 8B CB              mov         ecx,ebx
  100036EB: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100036ED: 50                 push        eax
  100036EE: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100036EF: E8 2C F9 FF FF     call        10003020
  100036F4: 5F                 pop         edi
  100036F5: C7 03 30 96 01 10  mov         dword ptr [ebx],10019630h
  100036FB: 8B C3              mov         eax,ebx
  100036FD: 5E                 pop         esi
  100036FE: 5B                 pop         ebx
  100036FF: C2 24 00           ret         24h
  10003702: 90                 nop
  10003703: 90                 nop
  10003704: 90                 nop
  10003705: 90                 nop
  10003706: 90                 nop
  10003707: 90                 nop
  10003708: 90                 nop
  10003709: 90                 nop
  1000370A: 90                 nop
  1000370B: 90                 nop
  1000370C: 90                 nop
  1000370D: 90                 nop
  1000370E: 90                 nop
  1000370F: 90                 nop
  10003710: B8 28 80 00 00     mov         eax,8028h
  10003715: E8 46 46 00 00     call        10007D60
  1000371A: 53                 push        ebx
  1000371B: 8B 9C 24 34 80 00  mov         ebx,dword ptr [esp+00008034h]
            00
  10003722: 56                 push        esi
  10003723: 57                 push        edi
  10003724: 6A 20              push        20h
  10003726: 8B F1              mov         esi,ecx
  10003728: 6A 00              push        0
  1000372A: FF D3              call        ebx
  1000372C: 84 C0              test        al,al
  1000372E: 75 11              jne         10003741
  10003730: 5F                 pop         edi
  10003731: 5E                 pop         esi
  10003732: B8 08 00 00 00     mov         eax,8
  10003737: 5B                 pop         ebx
  10003738: 81 C4 28 80 00 00  add         esp,8028h
  1000373E: C2 08 00           ret         8
  10003741: B9 06 00 00 00     mov         ecx,6
  10003746: 33 C0              xor         eax,eax
  10003748: 8D 7C 24 0C        lea         edi,[esp+0Ch]
  1000374C: F3 AB              rep stos    dword ptr es:[edi]
  1000374E: 8B 06              mov         eax,dword ptr [esi]
  10003750: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10003754: 8D 7E 08           lea         edi,[esi+8]
  10003757: 51                 push        ecx
  10003758: 57                 push        edi
  10003759: 8B CE              mov         ecx,esi
  1000375B: FF 50 4C           call        dword ptr [eax+4Ch]
  1000375E: 84 C0              test        al,al
  10003760: 75 11              jne         10003773
  10003762: 5F                 pop         edi
  10003763: 5E                 pop         esi
  10003764: B8 07 00 00 00     mov         eax,7
  10003769: 5B                 pop         ebx
  1000376A: 81 C4 28 80 00 00  add         esp,8028h
  10003770: C2 08 00           ret         8
  10003773: 83 7C 24 0C 1A     cmp         dword ptr [esp+0Ch],1Ah
  10003778: 74 11              je          1000378B
  1000377A: 5F                 pop         edi
  1000377B: 5E                 pop         esi
  1000377C: B8 32 00 00 00     mov         eax,32h
  10003781: 5B                 pop         ebx
  10003782: 81 C4 28 80 00 00  add         esp,8028h
  10003788: C2 08 00           ret         8
  1000378B: 8D 4C 24 24        lea         ecx,[esp+24h]
  1000378F: E8 EC 39 00 00     call        10007180
  10003794: 6A 20              push        20h
  10003796: 6A 64              push        64h
  10003798: FF D3              call        ebx
  1000379A: 84 C0              test        al,al
  1000379C: 75 11              jne         100037AF
  1000379E: 5F                 pop         edi
  1000379F: 5E                 pop         esi
  100037A0: B8 08 00 00 00     mov         eax,8
  100037A5: 5B                 pop         ebx
  100037A6: 81 C4 28 80 00 00  add         esp,8028h
  100037AC: C2 08 00           ret         8
  100037AF: 8B 84 24 38 80 00  mov         eax,dword ptr [esp+00008038h]
            00
  100037B6: 55                 push        ebp
  100037B7: 48                 dec         eax
  100037B8: BD 90 C0 26 00     mov         ebp,26C090h
  100037BD: 75 05              jne         100037C4
  100037BF: BD 00 00 03 00     mov         ebp,30000h
  100037C4: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100037C7: 57                 push        edi
  100037C8: E8 E3 DF FF FF     call        100017B0
  100037CD: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100037D0: 55                 push        ebp
  100037D1: 6A 00              push        0
  100037D3: 6A 00              push        0
  100037D5: 6A 01              push        1
  100037D7: 57                 push        edi
  100037D8: E8 F3 D9 FF FF     call        100011D0
  100037DD: 84 C0              test        al,al
  100037DF: 5D                 pop         ebp
  100037E0: 74 49              je          1000382B
  100037E2: 8B 46 46           mov         eax,dword ptr [esi+46h]
  100037E5: 33 D2              xor         edx,edx
  100037E7: 8A 70 3D           mov         dh,byte ptr [eax+3Dh]
  100037EA: 8A 50 3E           mov         dl,byte ptr [eax+3Eh]
  100037ED: 66 85 D2           test        dx,dx
  100037F0: 75 39              jne         1000382B
  100037F2: 53                 push        ebx
  100037F3: 8B CE              mov         ecx,esi
  100037F5: E8 46 00 00 00     call        10003840
  100037FA: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100037FD: 57                 push        edi
  100037FE: E8 4D E0 FF FF     call        10001850
  10003803: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003806: 57                 push        edi
  10003807: E8 B4 DF FF FF     call        100017C0
  1000380C: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000380F: 6A 01              push        1
  10003811: 57                 push        edi
  10003812: E8 59 DF FF FF     call        10001770
  10003817: 6A 0F              push        0Fh
  10003819: 6A 64              push        64h
  1000381B: FF D3              call        ebx
  1000381D: 5F                 pop         edi
  1000381E: 5E                 pop         esi
  1000381F: 33 C0              xor         eax,eax
  10003821: 5B                 pop         ebx
  10003822: 81 C4 28 80 00 00  add         esp,8028h
  10003828: C2 08 00           ret         8
  1000382B: 5F                 pop         edi
  1000382C: 5E                 pop         esi
  1000382D: B8 30 00 00 00     mov         eax,30h
  10003832: 5B                 pop         ebx
  10003833: 81 C4 28 80 00 00  add         esp,8028h
  10003839: C2 08 00           ret         8
  1000383C: 90                 nop
  1000383D: 90                 nop
  1000383E: 90                 nop
  1000383F: 90                 nop
  10003840: 83 EC 10           sub         esp,10h
  10003843: 53                 push        ebx
  10003844: 55                 push        ebp
  10003845: 8B 2D 34 91 01 10  mov         ebp,dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  1000384B: 56                 push        esi
  1000384C: 57                 push        edi
  1000384D: 8B 7C 24 24        mov         edi,dword ptr [esp+24h]
  10003851: 8B D9              mov         ebx,ecx
  10003853: 33 F6              xor         esi,esi
  10003855: 85 FF              test        edi,edi
  10003857: 74 05              je          1000385E
  10003859: 6A 22              push        22h
  1000385B: 56                 push        esi
  1000385C: FF D7              call        edi
  1000385E: 68 F4 01 00 00     push        1F4h
  10003863: FF D5              call        ebp
  10003865: 83 FE 63           cmp         esi,63h
  10003868: 76 04              jbe         1000386E
  1000386A: 33 F6              xor         esi,esi
  1000386C: EB 01              jmp         1000386F
  1000386E: 46                 inc         esi
  1000386F: 33 C0              xor         eax,eax
  10003871: 8D 4C 24 10        lea         ecx,[esp+10h]
  10003875: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10003879: 8D 53 08           lea         edx,[ebx+8]
  1000387C: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10003880: 51                 push        ecx
  10003881: 8B 4B 46           mov         ecx,dword ptr [ebx+46h]
  10003884: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10003888: 52                 push        edx
  10003889: 88 44 24 24        mov         byte ptr [esp+24h],al
  1000388D: E8 CE D8 FF FF     call        10001160
  10003892: 66 8B 44 24 10     mov         ax,word ptr [esp+10h]
  10003897: 66 3D 07 04        cmp         ax,407h
  1000389B: 74 B8              je          10003855
  1000389D: 66 3D 08 04        cmp         ax,408h
  100038A1: 74 B2              je          10003855
  100038A3: 83 FE 64           cmp         esi,64h
  100038A6: 77 0B              ja          100038B3
  100038A8: 6A 22              push        22h
  100038AA: 56                 push        esi
  100038AB: FF D7              call        edi
  100038AD: 46                 inc         esi
  100038AE: 83 FE 64           cmp         esi,64h
  100038B1: 76 F5              jbe         100038A8
  100038B3: 5F                 pop         edi
  100038B4: 5E                 pop         esi
  100038B5: 5D                 pop         ebp
  100038B6: 33 C0              xor         eax,eax
  100038B8: 5B                 pop         ebx
  100038B9: 83 C4 10           add         esp,10h
  100038BC: C2 04 00           ret         4
  100038BF: 90                 nop
  100038C0: 83 EC 38           sub         esp,38h
  100038C3: 53                 push        ebx
  100038C4: 55                 push        ebp
  100038C5: 56                 push        esi
  100038C6: 8B F1              mov         esi,ecx
  100038C8: 57                 push        edi
  100038C9: 33 FF              xor         edi,edi
  100038CB: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100038CE: BB 22 00 00 00     mov         ebx,22h
  100038D3: E8 B8 18 00 00     call        10005190
  100038D8: 83 F8 02           cmp         eax,2
  100038DB: 0F 85 D3 00 00 00  jne         100039B4
  100038E1: 33 C0              xor         eax,eax
  100038E3: 8B 6C 24 4C        mov         ebp,dword ptr [esp+4Ch]
  100038E7: 89 44 24 30        mov         dword ptr [esp+30h],eax
  100038EB: C7 44 24 10 21 00  mov         dword ptr [esp+10h],21h
            00 00
  100038F3: 89 44 24 34        mov         dword ptr [esp+34h],eax
  100038F7: 8D 5E 08           lea         ebx,[esi+8]
  100038FA: 89 44 24 38        mov         dword ptr [esp+38h],eax
  100038FE: 89 44 24 3C        mov         dword ptr [esp+3Ch],eax
  10003902: 66 89 44 24 40     mov         word ptr [esp+40h],ax
  10003907: 88 44 24 42        mov         byte ptr [esp+42h],al
  1000390B: 8B 4C 24 40        mov         ecx,dword ptr [esp+40h]
  1000390F: 8B 54 24 41        mov         edx,dword ptr [esp+41h]
  10003913: 81 E1 FF 00 00 00  and         ecx,0FFh
  10003919: 81 E2 FF 00 00 00  and         edx,0FFh
  1000391F: C1 E1 08           shl         ecx,8
  10003922: 0B CA              or          ecx,edx
  10003924: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  1000392C: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  10003930: DF 6C 24 14        fild        qword ptr [esp+14h]
  10003934: DC 0D 90 96 01 10  fmul        qword ptr ds:[10019690h]
  1000393A: DC 0D 68 95 01 10  fmul        qword ptr ds:[10019568h]
  10003940: E8 9B 44 00 00     call        10007DE0
  10003945: 8B F8              mov         edi,eax
  10003947: 6A 21              push        21h
  10003949: 57                 push        edi
  1000394A: FF D5              call        ebp
  1000394C: 68 2C 01 00 00     push        12Ch
  10003951: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10003957: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000395A: 8D 44 24 30        lea         eax,[esp+30h]
  1000395E: 50                 push        eax
  1000395F: 53                 push        ebx
  10003960: E8 CB E0 FF FF     call        10001A30
  10003965: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10003969: 51                 push        ecx
  1000396A: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000396D: 53                 push        ebx
  1000396E: E8 DD E2 FF FF     call        10001C50
  10003973: 8B 56 46           mov         edx,dword ptr [esi+46h]
  10003976: 8A 42 33           mov         al,byte ptr [edx+33h]
  10003979: 24 0F              and         al,0Fh
  1000397B: 3C 02              cmp         al,2
  1000397D: 75 0C              jne         1000398B
  1000397F: 8A 4C 24 3F        mov         cl,byte ptr [esp+3Fh]
  10003983: 80 E1 80           and         cl,80h
  10003986: 80 F9 80           cmp         cl,80h
  10003989: 74 80              je          1000390B
  1000398B: 8B 16              mov         edx,dword ptr [esi]
  1000398D: 6A 0E              push        0Eh
  1000398F: 55                 push        ebp
  10003990: 8B CE              mov         ecx,esi
  10003992: FF 52 30           call        dword ptr [edx+30h]
  10003995: 83 FF 64           cmp         edi,64h
  10003998: 77 0E              ja          100039A8
  1000399A: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1000399E: 53                 push        ebx
  1000399F: 57                 push        edi
  100039A0: FF D5              call        ebp
  100039A2: 47                 inc         edi
  100039A3: 83 FF 64           cmp         edi,64h
  100039A6: 76 F6              jbe         1000399E
  100039A8: 5F                 pop         edi
  100039A9: 5E                 pop         esi
  100039AA: 5D                 pop         ebp
  100039AB: 33 C0              xor         eax,eax
  100039AD: 5B                 pop         ebx
  100039AE: 83 C4 38           add         esp,38h
  100039B1: C2 04 00           ret         4
  100039B4: 8B 6C 24 4C        mov         ebp,dword ptr [esp+4Ch]
  100039B8: 8B 06              mov         eax,dword ptr [esi]
  100039BA: 6A 22              push        22h
  100039BC: 55                 push        ebp
  100039BD: 8B CE              mov         ecx,esi
  100039BF: FF 50 30           call        dword ptr [eax+30h]
  100039C2: EB DA              jmp         1000399E
  100039C4: 90                 nop
  100039C5: 90                 nop
  100039C6: 90                 nop
  100039C7: 90                 nop
  100039C8: 90                 nop
  100039C9: 90                 nop
  100039CA: 90                 nop
  100039CB: 90                 nop
  100039CC: 90                 nop
  100039CD: 90                 nop
  100039CE: 90                 nop
  100039CF: 90                 nop
  100039D0: 8B C1              mov         eax,ecx
  100039D2: 56                 push        esi
  100039D3: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100039D7: 57                 push        edi
  100039D8: 89 48 46           mov         dword ptr [eax+46h],ecx
  100039DB: 8D 78 08           lea         edi,[eax+8]
  100039DE: B9 07 00 00 00     mov         ecx,7
  100039E3: 8D 74 24 10        lea         esi,[esp+10h]
  100039E7: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100039E9: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100039EB: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100039EC: 8D 78 27           lea         edi,[eax+27h]
  100039EF: B9 07 00 00 00     mov         ecx,7
  100039F4: 8D 74 24 10        lea         esi,[esp+10h]
  100039F8: C7 00 F0 93 01 10  mov         dword ptr [eax],100193F0h
  100039FE: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003A00: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10003A02: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10003A03: 5F                 pop         edi
  10003A04: C7 40 04 00 00 00  mov         dword ptr [eax+4],0
            00
  10003A0B: 5E                 pop         esi
  10003A0C: C2 24 00           ret         24h
  10003A0F: 90                 nop
  10003A10: 8B 51 04           mov         edx,dword ptr [ecx+4]
  10003A13: B0 01              mov         al,1
  10003A15: 85 D2              test        edx,edx
  10003A17: 75 0D              jne         10003A26
  10003A19: 8B 49 46           mov         ecx,dword ptr [ecx+46h]
  10003A1C: 6A 00              push        0
  10003A1E: 83 C1 04           add         ecx,4
  10003A21: E8 7A 34 00 00     call        10006EA0
  10003A26: C3                 ret
  10003A27: 90                 nop
  10003A28: 90                 nop
  10003A29: 90                 nop
  10003A2A: 90                 nop
  10003A2B: 90                 nop
  10003A2C: 90                 nop
  10003A2D: 90                 nop
  10003A2E: 90                 nop
  10003A2F: 90                 nop
  10003A30: 8B 51 04           mov         edx,dword ptr [ecx+4]
  10003A33: B0 01              mov         al,1
  10003A35: 85 D2              test        edx,edx
  10003A37: 75 0B              jne         10003A44
  10003A39: 8B 49 46           mov         ecx,dword ptr [ecx+46h]
  10003A3C: 83 C1 04           add         ecx,4
  10003A3F: E9 AC 34 00 00     jmp         10006EF0
  10003A44: C3                 ret
  10003A45: 90                 nop
  10003A46: 90                 nop
  10003A47: 90                 nop
  10003A48: 90                 nop
  10003A49: 90                 nop
  10003A4A: 90                 nop
  10003A4B: 90                 nop
  10003A4C: 90                 nop
  10003A4D: 90                 nop
  10003A4E: 90                 nop
  10003A4F: 90                 nop
  10003A50: 8B 51 04           mov         edx,dword ptr [ecx+4]
  10003A53: 33 C0              xor         eax,eax
  10003A55: 83 EC 18           sub         esp,18h
  10003A58: 2B D0              sub         edx,eax
  10003A5A: 74 19              je          10003A75
  10003A5C: 4A                 dec         edx
  10003A5D: 75 21              jne         10003A80
  10003A5F: 8B 01              mov         eax,dword ptr [ecx]
  10003A61: 8D 54 24 00        lea         edx,[esp]
  10003A65: 52                 push        edx
  10003A66: 8D 51 27           lea         edx,[ecx+27h]
  10003A69: 52                 push        edx
  10003A6A: FF 50 4C           call        dword ptr [eax+4Ch]
  10003A6D: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10003A71: 83 C4 18           add         esp,18h
  10003A74: C3                 ret
  10003A75: 8B 49 46           mov         ecx,dword ptr [ecx+46h]
  10003A78: 83 C1 04           add         ecx,4
  10003A7B: E8 10 35 00 00     call        10006F90
  10003A80: 83 C4 18           add         esp,18h
  10003A83: C3                 ret
  10003A84: 90                 nop
  10003A85: 90                 nop
  10003A86: 90                 nop
  10003A87: 90                 nop
  10003A88: 90                 nop
  10003A89: 90                 nop
  10003A8A: 90                 nop
  10003A8B: 90                 nop
  10003A8C: 90                 nop
  10003A8D: 90                 nop
  10003A8E: 90                 nop
  10003A8F: 90                 nop
  10003A90: 8B C1              mov         eax,ecx
  10003A92: 53                 push        ebx
  10003A93: 32 DB              xor         bl,bl
  10003A95: 56                 push        esi
  10003A96: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10003A99: 83 E9 00           sub         ecx,0
  10003A9C: 74 3F              je          10003ADD
  10003A9E: 49                 dec         ecx
  10003A9F: 75 35              jne         10003AD6
  10003AA1: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10003AA5: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10003AA9: 8B 48 46           mov         ecx,dword ptr [eax+46h]
  10003AAC: 52                 push        edx
  10003AAD: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10003AB1: 56                 push        esi
  10003AB2: 83 C0 27           add         eax,27h
  10003AB5: 52                 push        edx
  10003AB6: 50                 push        eax
  10003AB7: E8 94 DE FF FF     call        10001950
  10003ABC: 84 C0              test        al,al
  10003ABE: 74 10              je          10003AD0
  10003AC0: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10003AC4: C1 E6 0B           shl         esi,0Bh
  10003AC7: 89 30              mov         dword ptr [eax],esi
  10003AC9: 5E                 pop         esi
  10003ACA: B0 01              mov         al,1
  10003ACC: 5B                 pop         ebx
  10003ACD: C2 14 00           ret         14h
  10003AD0: FF 15 28 91 01 10  call        dword ptr ds:[10019128h]    ; KERNEL32.dll!GetLastError
  10003AD6: 8A C3              mov         al,bl
  10003AD8: 5E                 pop         esi
  10003AD9: 5B                 pop         ebx
  10003ADA: C2 14 00           ret         14h
  10003ADD: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10003AE1: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10003AE5: 8B 40 46           mov         eax,dword ptr [eax+46h]
  10003AE8: 51                 push        ecx
  10003AE9: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10003AED: 52                 push        edx
  10003AEE: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10003AF2: 51                 push        ecx
  10003AF3: 52                 push        edx
  10003AF4: 8D 48 04           lea         ecx,[eax+4]
  10003AF7: E8 64 35 00 00     call        10007060
  10003AFC: 5E                 pop         esi
  10003AFD: 5B                 pop         ebx
  10003AFE: C2 14 00           ret         14h
  10003B01: 90                 nop
  10003B02: 90                 nop
  10003B03: 90                 nop
  10003B04: 90                 nop
  10003B05: 90                 nop
  10003B06: 90                 nop
  10003B07: 90                 nop
  10003B08: 90                 nop
  10003B09: 90                 nop
  10003B0A: 90                 nop
  10003B0B: 90                 nop
  10003B0C: 90                 nop
  10003B0D: 90                 nop
  10003B0E: 90                 nop
  10003B0F: 90                 nop
  10003B10: 8B 41 04           mov         eax,dword ptr [ecx+4]
  10003B13: 83 EC 18           sub         esp,18h
  10003B16: 53                 push        ebx
  10003B17: 32 DB              xor         bl,bl
  10003B19: 83 E8 00           sub         eax,0
  10003B1C: 74 40              je          10003B5E
  10003B1E: 48                 dec         eax
  10003B1F: 75 5A              jne         10003B7B
  10003B21: 8B 01              mov         eax,dword ptr [ecx]
  10003B23: 8D 54 24 04        lea         edx,[esp+4]
  10003B27: 52                 push        edx
  10003B28: 8D 51 27           lea         edx,[ecx+27h]
  10003B2B: 52                 push        edx
  10003B2C: FF 50 4C           call        dword ptr [eax+4Ch]
  10003B2F: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003B33: 83 F8 10           cmp         eax,10h
  10003B36: 74 18              je          10003B50
  10003B38: 83 F8 14           cmp         eax,14h
  10003B3B: 74 05              je          10003B42
  10003B3D: 83 F8 1A           cmp         eax,1Ah
  10003B40: 75 39              jne         10003B7B
  10003B42: 83 7C 24 08 02     cmp         dword ptr [esp+8],2
  10003B47: 75 32              jne         10003B7B
  10003B49: B0 01              mov         al,1
  10003B4B: 5B                 pop         ebx
  10003B4C: 83 C4 18           add         esp,18h
  10003B4F: C3                 ret
  10003B50: 80 7C 24 1B 02     cmp         byte ptr [esp+1Bh],2
  10003B55: 74 24              je          10003B7B
  10003B57: B0 01              mov         al,1
  10003B59: 5B                 pop         ebx
  10003B5A: 83 C4 18           add         esp,18h
  10003B5D: C3                 ret
  10003B5E: A1 7C 1A 02 10     mov         eax,dword ptr ds:[10021A7Ch]
  10003B63: 68 60 19 02 10     push        10021960h
  10003B68: 50                 push        eax
  10003B69: E8 99 42 00 00     call        10007E07
  10003B6E: 83 C4 08           add         esp,8
  10003B71: 85 C0              test        eax,eax
  10003B73: 0F 95 C0           setne       al
  10003B76: 5B                 pop         ebx
  10003B77: 83 C4 18           add         esp,18h
  10003B7A: C3                 ret
  10003B7B: 8A C3              mov         al,bl
  10003B7D: 5B                 pop         ebx
  10003B7E: 83 C4 18           add         esp,18h
  10003B81: C3                 ret
  10003B82: 90                 nop
  10003B83: 90                 nop
  10003B84: 90                 nop
  10003B85: 90                 nop
  10003B86: 90                 nop
  10003B87: 90                 nop
  10003B88: 90                 nop
  10003B89: 90                 nop
  10003B8A: 90                 nop
  10003B8B: 90                 nop
  10003B8C: 90                 nop
  10003B8D: 90                 nop
  10003B8E: 90                 nop
  10003B8F: 90                 nop
  10003B90: B8 10 80 00 00     mov         eax,8010h
  10003B95: E8 C6 41 00 00     call        10007D60
  10003B9A: 53                 push        ebx
  10003B9B: 55                 push        ebp
  10003B9C: 8B E9              mov         ebp,ecx
  10003B9E: 56                 push        esi
  10003B9F: 57                 push        edi
  10003BA0: 8D 4C 24 10        lea         ecx,[esp+10h]
  10003BA4: BB 01 00 00 00     mov         ebx,1
  10003BA9: E8 D2 35 00 00     call        10007180
  10003BAE: 8B F0              mov         esi,eax
  10003BB0: B9 00 20 00 00     mov         ecx,2000h
  10003BB5: 33 C0              xor         eax,eax
  10003BB7: 8B FE              mov         edi,esi
  10003BB9: F3 AB              rep stos    dword ptr es:[edi]
  10003BBB: 8B 84 24 24 80 00  mov         eax,dword ptr [esp+00008024h]
            00
  10003BC2: 8B 4D 46           mov         ecx,dword ptr [ebp+46h]
  10003BC5: 6A 08              push        8
  10003BC7: 56                 push        esi
  10003BC8: 53                 push        ebx
  10003BC9: 50                 push        eax
  10003BCA: E8 C1 DA FF FF     call        10001690
  10003BCF: 84 C0              test        al,al
  10003BD1: 74 15              je          10003BE8
  10003BD3: 8A 46 04           mov         al,byte ptr [esi+4]
  10003BD6: 5F                 pop         edi
  10003BD7: 3A C3              cmp         al,bl
  10003BD9: 5E                 pop         esi
  10003BDA: 5D                 pop         ebp
  10003BDB: 5B                 pop         ebx
  10003BDC: 0F 94 C0           sete        al
  10003BDF: 81 C4 10 80 00 00  add         esp,8010h
  10003BE5: C2 04 00           ret         4
  10003BE8: 5F                 pop         edi
  10003BE9: 5E                 pop         esi
  10003BEA: 8A C3              mov         al,bl
  10003BEC: 5D                 pop         ebp
  10003BED: 5B                 pop         ebx
  10003BEE: 81 C4 10 80 00 00  add         esp,8010h
  10003BF4: C2 04 00           ret         4
  10003BF7: 90                 nop
  10003BF8: 90                 nop
  10003BF9: 90                 nop
  10003BFA: 90                 nop
  10003BFB: 90                 nop
  10003BFC: 90                 nop
  10003BFD: 90                 nop
  10003BFE: 90                 nop
  10003BFF: 90                 nop
  10003C00: B8 10 80 00 00     mov         eax,8010h
  10003C05: E8 56 41 00 00     call        10007D60
  10003C0A: 53                 push        ebx
  10003C0B: 55                 push        ebp
  10003C0C: 8B E9              mov         ebp,ecx
  10003C0E: 56                 push        esi
  10003C0F: 57                 push        edi
  10003C10: 8D 4C 24 10        lea         ecx,[esp+10h]
  10003C14: 32 DB              xor         bl,bl
  10003C16: E8 65 35 00 00     call        10007180
  10003C1B: 8B F0              mov         esi,eax
  10003C1D: B9 00 20 00 00     mov         ecx,2000h
  10003C22: 33 C0              xor         eax,eax
  10003C24: 8B FE              mov         edi,esi
  10003C26: 68 00 08 00 00     push        800h
  10003C2B: 56                 push        esi
  10003C2C: F3 AB              rep stos    dword ptr es:[edi]
  10003C2E: 8B 4D 46           mov         ecx,dword ptr [ebp+46h]
  10003C31: 50                 push        eax
  10003C32: 8B 84 24 30 80 00  mov         eax,dword ptr [esp+00008030h]
            00
  10003C39: 50                 push        eax
  10003C3A: E8 51 DA FF FF     call        10001690
  10003C3F: 84 C0              test        al,al
  10003C41: 74 17              je          10003C5A
  10003C43: 8A 46 06           mov         al,byte ptr [esi+6]
  10003C46: 5F                 pop         edi
  10003C47: C0 E8 05           shr         al,5
  10003C4A: 24 03              and         al,3
  10003C4C: 5E                 pop         esi
  10003C4D: 5D                 pop         ebp
  10003C4E: FE C0              inc         al
  10003C50: 5B                 pop         ebx
  10003C51: 81 C4 10 80 00 00  add         esp,8010h
  10003C57: C2 04 00           ret         4
  10003C5A: 5F                 pop         edi
  10003C5B: 5E                 pop         esi
  10003C5C: 8A C3              mov         al,bl
  10003C5E: 5D                 pop         ebp
  10003C5F: 5B                 pop         ebx
  10003C60: 81 C4 10 80 00 00  add         esp,8010h
  10003C66: C2 04 00           ret         4
  10003C69: 90                 nop
  10003C6A: 90                 nop
  10003C6B: 90                 nop
  10003C6C: 90                 nop
  10003C6D: 90                 nop
  10003C6E: 90                 nop
  10003C6F: 90                 nop
  10003C70: 83 EC 30           sub         esp,30h
  10003C73: 53                 push        ebx
  10003C74: 56                 push        esi
  10003C75: 57                 push        edi
  10003C76: 8B F9              mov         edi,ecx
  10003C78: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10003C7C: 32 DB              xor         bl,bl
  10003C7E: E8 FD 34 00 00     call        10007180
  10003C83: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003C86: 8B F0              mov         esi,eax
  10003C88: 8B 44 24 40        mov         eax,dword ptr [esp+40h]
  10003C8C: 6A 20              push        20h
  10003C8E: 56                 push        esi
  10003C8F: 6A 00              push        0
  10003C91: 50                 push        eax
  10003C92: E8 B9 E0 FF FF     call        10001D50
  10003C97: 84 C0              test        al,al
  10003C99: 74 22              je          10003CBD
  10003C9B: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  10003C9F: 33 C9              xor         ecx,ecx
  10003CA1: 8A 6E 08           mov         ch,byte ptr [esi+8]
  10003CA4: 5F                 pop         edi
  10003CA5: 8A 4E 07           mov         cl,byte ptr [esi+7]
  10003CA8: 89 08              mov         dword ptr [eax],ecx
  10003CAA: 8A 56 0A           mov         dl,byte ptr [esi+0Ah]
  10003CAD: 80 E2 01           and         dl,1
  10003CB0: 5E                 pop         esi
  10003CB1: 88 50 04           mov         byte ptr [eax+4],dl
  10003CB4: B0 01              mov         al,1
  10003CB6: 5B                 pop         ebx
  10003CB7: 83 C4 30           add         esp,30h
  10003CBA: C2 08 00           ret         8
  10003CBD: 5F                 pop         edi
  10003CBE: 8A C3              mov         al,bl
  10003CC0: 5E                 pop         esi
  10003CC1: 5B                 pop         ebx
  10003CC2: 83 C4 30           add         esp,30h
  10003CC5: C2 08 00           ret         8
  10003CC8: 90                 nop
  10003CC9: 90                 nop
  10003CCA: 90                 nop
  10003CCB: 90                 nop
  10003CCC: 90                 nop
  10003CCD: 90                 nop
  10003CCE: 90                 nop
  10003CCF: 90                 nop
  10003CD0: 83 EC 30           sub         esp,30h
  10003CD3: 53                 push        ebx
  10003CD4: 8B 5C 24 3C        mov         ebx,dword ptr [esp+3Ch]
  10003CD8: 55                 push        ebp
  10003CD9: 56                 push        esi
  10003CDA: 57                 push        edi
  10003CDB: 8B F9              mov         edi,ecx
  10003CDD: 8D 4C 24 10        lea         ecx,[esp+10h]
  10003CE1: C7 03 00 00 00 00  mov         dword ptr [ebx],0
  10003CE7: E8 94 34 00 00     call        10007180
  10003CEC: 8B 6C 24 44        mov         ebp,dword ptr [esp+44h]
  10003CF0: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003CF3: 8B F0              mov         esi,eax
  10003CF5: 6A 20              push        20h
  10003CF7: 56                 push        esi
  10003CF8: 6A 2A              push        2Ah
  10003CFA: 55                 push        ebp
  10003CFB: E8 50 E0 FF FF     call        10001D50
  10003D00: 84 C0              test        al,al
  10003D02: 74 1A              je          10003D1E
  10003D04: 33 C0              xor         eax,eax
  10003D06: 8A 66 08           mov         ah,byte ptr [esi+8]
  10003D09: 8A 46 09           mov         al,byte ptr [esi+9]
  10003D0C: 83 F8 2A           cmp         eax,2Ah
  10003D0F: 75 0D              jne         10003D1E
  10003D11: C6 43 01 01        mov         byte ptr [ebx+1],1
  10003D15: 8A 4E 0C           mov         cl,byte ptr [esi+0Ch]
  10003D18: 80 E1 01           and         cl,1
  10003D1B: 88 4B 03           mov         byte ptr [ebx+3],cl
  10003D1E: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003D21: 6A 20              push        20h
  10003D23: 56                 push        esi
  10003D24: 6A 2B              push        2Bh
  10003D26: 55                 push        ebp
  10003D27: E8 24 E0 FF FF     call        10001D50
  10003D2C: 84 C0              test        al,al
  10003D2E: 74 18              je          10003D48
  10003D30: 33 D2              xor         edx,edx
  10003D32: 8A 76 08           mov         dh,byte ptr [esi+8]
  10003D35: 8A 56 09           mov         dl,byte ptr [esi+9]
  10003D38: 83 FA 2B           cmp         edx,2Bh
  10003D3B: 75 0B              jne         10003D48
  10003D3D: C6 03 01           mov         byte ptr [ebx],1
  10003D40: 8A 46 0C           mov         al,byte ptr [esi+0Ch]
  10003D43: 24 01              and         al,1
  10003D45: 88 43 02           mov         byte ptr [ebx+2],al
  10003D48: 5F                 pop         edi
  10003D49: 5E                 pop         esi
  10003D4A: 5D                 pop         ebp
  10003D4B: B0 01              mov         al,1
  10003D4D: 5B                 pop         ebx
  10003D4E: 83 C4 30           add         esp,30h
  10003D51: C2 08 00           ret         8
  10003D54: 90                 nop
  10003D55: 90                 nop
  10003D56: 90                 nop
  10003D57: 90                 nop
  10003D58: 90                 nop
  10003D59: 90                 nop
  10003D5A: 90                 nop
  10003D5B: 90                 nop
  10003D5C: 90                 nop
  10003D5D: 90                 nop
  10003D5E: 90                 nop
  10003D5F: 90                 nop
  10003D60: 83 EC 30           sub         esp,30h
  10003D63: 53                 push        ebx
  10003D64: 56                 push        esi
  10003D65: 57                 push        edi
  10003D66: 8B F9              mov         edi,ecx
  10003D68: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10003D6C: E8 0F 34 00 00     call        10007180
  10003D71: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003D74: 8B F0              mov         esi,eax
  10003D76: 8B 44 24 40        mov         eax,dword ptr [esp+40h]
  10003D7A: 6A 20              push        20h
  10003D7C: 56                 push        esi
  10003D7D: 6A 2F              push        2Fh
  10003D7F: 50                 push        eax
  10003D80: 32 DB              xor         bl,bl
  10003D82: E8 C9 DF FF FF     call        10001D50
  10003D87: 84 C0              test        al,al
  10003D89: 74 22              je          10003DAD
  10003D8B: 33 C9              xor         ecx,ecx
  10003D8D: 8A 6E 08           mov         ch,byte ptr [esi+8]
  10003D90: 8A 4E 09           mov         cl,byte ptr [esi+9]
  10003D93: 83 F9 2F           cmp         ecx,2Fh
  10003D96: 75 15              jne         10003DAD
  10003D98: 8A 56 0C           mov         dl,byte ptr [esi+0Ch]
  10003D9B: 5F                 pop         edi
  10003D9C: 80 E2 02           and         dl,2
  10003D9F: 5E                 pop         esi
  10003DA0: 80 FA 02           cmp         dl,2
  10003DA3: 5B                 pop         ebx
  10003DA4: 0F 94 C0           sete        al
  10003DA7: 83 C4 30           add         esp,30h
  10003DAA: C2 04 00           ret         4
  10003DAD: 5F                 pop         edi
  10003DAE: 8A C3              mov         al,bl
  10003DB0: 5E                 pop         esi
  10003DB1: 5B                 pop         ebx
  10003DB2: 83 C4 30           add         esp,30h
  10003DB5: C2 04 00           ret         4
  10003DB8: 90                 nop
  10003DB9: 90                 nop
  10003DBA: 90                 nop
  10003DBB: 90                 nop
  10003DBC: 90                 nop
  10003DBD: 90                 nop
  10003DBE: 90                 nop
  10003DBF: 90                 nop
  10003DC0: 8A 44 24 04        mov         al,byte ptr [esp+4]
  10003DC4: 56                 push        esi
  10003DC5: 84 C0              test        al,al
  10003DC7: 8B F1              mov         esi,ecx
  10003DC9: 74 1D              je          10003DE8
  10003DCB: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003DCE: 57                 push        edi
  10003DCF: 8D 7E 08           lea         edi,[esi+8]
  10003DD2: 57                 push        edi
  10003DD3: E8 E8 D9 FF FF     call        100017C0
  10003DD8: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003DDB: 6A 01              push        1
  10003DDD: 57                 push        edi
  10003DDE: E8 8D D9 FF FF     call        10001770
  10003DE3: 5F                 pop         edi
  10003DE4: 5E                 pop         esi
  10003DE5: C2 04 00           ret         4
  10003DE8: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003DEB: 83 C6 08           add         esi,8
  10003DEE: 6A 01              push        1
  10003DF0: 56                 push        esi
  10003DF1: E8 9A D9 FF FF     call        10001790
  10003DF6: 5E                 pop         esi
  10003DF7: C2 04 00           ret         4
  10003DFA: 90                 nop
  10003DFB: 90                 nop
  10003DFC: 90                 nop
  10003DFD: 90                 nop
  10003DFE: 90                 nop
  10003DFF: 90                 nop
  10003E00: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10003E04: 8B C1              mov         eax,ecx
  10003E06: 52                 push        edx
  10003E07: 8B 48 46           mov         ecx,dword ptr [eax+46h]
  10003E0A: 83 C0 08           add         eax,8
  10003E0D: 50                 push        eax
  10003E0E: E8 4D D3 FF FF     call        10001160
  10003E13: C2 04 00           ret         4
  10003E16: 90                 nop
  10003E17: 90                 nop
  10003E18: 90                 nop
  10003E19: 90                 nop
  10003E1A: 90                 nop
  10003E1B: 90                 nop
  10003E1C: 90                 nop
  10003E1D: 90                 nop
  10003E1E: 90                 nop
  10003E1F: 90                 nop
  10003E20: 81 EC 14 04 00 00  sub         esp,414h
  10003E26: 8D 44 24 14        lea         eax,[esp+14h]
  10003E2A: 8D 54 24 04        lea         edx,[esp+4]
  10003E2E: 53                 push        ebx
  10003E2F: 55                 push        ebp
  10003E30: 57                 push        edi
  10003E31: 68 00 04 00 00     push        400h
  10003E36: 50                 push        eax
  10003E37: 8B F9              mov         edi,ecx
  10003E39: 8D 44 24 20        lea         eax,[esp+20h]
  10003E3D: 52                 push        edx
  10003E3E: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003E41: 50                 push        eax
  10003E42: 8D 6F 08           lea         ebp,[edi+8]
  10003E45: 6A 00              push        0
  10003E47: 6A 2A              push        2Ah
  10003E49: 55                 push        ebp
  10003E4A: 32 DB              xor         bl,bl
  10003E4C: E8 6F D5 FF FF     call        100013C0
  10003E51: 66 85 C0           test        ax,ax
  10003E54: 0F 84 B1 00 00 00  je          10003F0B
  10003E5A: 8A 4C 24 22        mov         cl,byte ptr [esp+22h]
  10003E5E: 8A 54 24 23        mov         dl,byte ptr [esp+23h]
  10003E62: 8A 44 24 24        mov         al,byte ptr [esp+24h]
  10003E66: 56                 push        esi
  10003E67: 8B B4 24 28 04 00  mov         esi,dword ptr [esp+00000428h]
            00
  10003E6E: 88 0E              mov         byte ptr [esi],cl
  10003E70: 8A 4C 24 29        mov         cl,byte ptr [esp+29h]
  10003E74: 88 56 01           mov         byte ptr [esi+1],dl
  10003E77: 8A 54 24 2A        mov         dl,byte ptr [esp+2Ah]
  10003E7B: 88 4E 03           mov         byte ptr [esi+3],cl
  10003E7E: 88 56 04           mov         byte ptr [esi+4],dl
  10003E81: 66 0F B6 54 24 31  movzx       dx,byte ptr [esp+31h]
  10003E87: 88 46 02           mov         byte ptr [esi+2],al
  10003E8A: 8A 44 24 2B        mov         al,byte ptr [esp+2Bh]
  10003E8E: 33 C9              xor         ecx,ecx
  10003E90: 88 46 05           mov         byte ptr [esi+5],al
  10003E93: 8A 6C 24 30        mov         ch,byte ptr [esp+30h]
  10003E97: 8D 44 24 10        lea         eax,[esp+10h]
  10003E9B: 0B CA              or          ecx,edx
  10003E9D: 50                 push        eax
  10003E9E: 66 89 4E 08        mov         word ptr [esi+8],cx
  10003EA2: 55                 push        ebp
  10003EA3: 8B CF              mov         ecx,edi
  10003EA5: E8 26 FE FF FF     call        10003CD0
  10003EAA: 66 8B 44 24 12     mov         ax,word ptr [esp+12h]
  10003EAF: 55                 push        ebp
  10003EB0: 8A CC              mov         cl,ah
  10003EB2: 83 E0 01           and         eax,1
  10003EB5: 83 E1 01           and         ecx,1
  10003EB8: D1 E1              shl         ecx,1
  10003EBA: 0B C8              or          ecx,eax
  10003EBC: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10003EC0: 8A D4              mov         dl,ah
  10003EC2: 83 E0 01           and         eax,1
  10003EC5: C1 E1 02           shl         ecx,2
  10003EC8: 83 E2 01           and         edx,1
  10003ECB: 0B CA              or          ecx,edx
  10003ECD: D1 E1              shl         ecx,1
  10003ECF: 0B C8              or          ecx,eax
  10003ED1: 8B 46 04           mov         eax,dword ptr [esi+4]
  10003ED4: C1 E1 0E           shl         ecx,0Eh
  10003ED7: 25 FF 3F F9 FF     and         eax,0FFF93FFFh
  10003EDC: 0B C8              or          ecx,eax
  10003EDE: 89 4E 04           mov         dword ptr [esi+4],ecx
  10003EE1: 8B 17              mov         edx,dword ptr [edi]
  10003EE3: 8B CF              mov         ecx,edi
  10003EE5: FF 52 28           call        dword ptr [edx+28h]
  10003EE8: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10003EEB: 83 E0 01           and         eax,1
  10003EEE: C1 E0 15           shl         eax,15h
  10003EF1: 81 E1 FF FF DF FF  and         ecx,0FFDFFFFFh
  10003EF7: 0B C1              or          eax,ecx
  10003EF9: 89 46 04           mov         dword ptr [esi+4],eax
  10003EFC: 5E                 pop         esi
  10003EFD: 5F                 pop         edi
  10003EFE: 5D                 pop         ebp
  10003EFF: B0 01              mov         al,1
  10003F01: 5B                 pop         ebx
  10003F02: 81 C4 14 04 00 00  add         esp,414h
  10003F08: C2 04 00           ret         4
  10003F0B: 5F                 pop         edi
  10003F0C: 8A C3              mov         al,bl
  10003F0E: 5D                 pop         ebp
  10003F0F: 5B                 pop         ebx
  10003F10: 81 C4 14 04 00 00  add         esp,414h
  10003F16: C2 04 00           ret         4
  10003F19: 90                 nop
  10003F1A: 90                 nop
  10003F1B: 90                 nop
  10003F1C: 90                 nop
  10003F1D: 90                 nop
  10003F1E: 90                 nop
  10003F1F: 90                 nop
  10003F20: 53                 push        ebx
  10003F21: 56                 push        esi
  10003F22: 57                 push        edi
  10003F23: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10003F27: 8B F1              mov         esi,ecx
  10003F29: 8D 47 0C           lea         eax,[edi+0Ch]
  10003F2C: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10003F2F: 8D 56 08           lea         edx,[esi+8]
  10003F32: 50                 push        eax
  10003F33: 52                 push        edx
  10003F34: E8 57 D9 FF FF     call        10001890
  10003F39: 8A D8              mov         bl,al
  10003F3B: 8B 06              mov         eax,dword ptr [esi]
  10003F3D: 57                 push        edi
  10003F3E: 8B CE              mov         ecx,esi
  10003F40: FF 50 24           call        dword ptr [eax+24h]
  10003F43: 23 D8              and         ebx,eax
  10003F45: 5F                 pop         edi
  10003F46: 8A C3              mov         al,bl
  10003F48: 5E                 pop         esi
  10003F49: 5B                 pop         ebx
  10003F4A: C2 04 00           ret         4
  10003F4D: 90                 nop
  10003F4E: 90                 nop
  10003F4F: 90                 nop
  10003F50: 83 EC 44           sub         esp,44h
  10003F53: 53                 push        ebx
  10003F54: 55                 push        ebp
  10003F55: 8B 6C 24 50        mov         ebp,dword ptr [esp+50h]
  10003F59: 56                 push        esi
  10003F5A: 33 C0              xor         eax,eax
  10003F5C: 57                 push        edi
  10003F5D: 8B F9              mov         edi,ecx
  10003F5F: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10003F63: 89 44 24 24        mov         dword ptr [esp+24h],eax
  10003F67: 8D 4C 24 20        lea         ecx,[esp+20h]
  10003F6B: 89 44 24 28        mov         dword ptr [esp+28h],eax
  10003F6F: 51                 push        ecx
  10003F70: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003F73: 55                 push        ebp
  10003F74: 32 DB              xor         bl,bl
  10003F76: 88 44 24 34        mov         byte ptr [esp+34h],al
  10003F7A: E8 E1 D1 FF FF     call        10001160
  10003F7F: 8B 74 24 5C        mov         esi,dword ptr [esp+5Ch]
  10003F83: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10003F87: 3D 00 3A 00 00     cmp         eax,3A00h
  10003F8C: C7 06 00 00 00 00  mov         dword ptr [esi],0
  10003F92: 75 0C              jne         10003FA0
  10003F94: 5F                 pop         edi
  10003F95: 5E                 pop         esi
  10003F96: 5D                 pop         ebp
  10003F97: B0 01              mov         al,1
  10003F99: 5B                 pop         ebx
  10003F9A: 83 C4 44           add         esp,44h
  10003F9D: C2 08 00           ret         8
  10003FA0: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10003FA3: 8D 54 24 18        lea         edx,[esp+18h]
  10003FA7: 52                 push        edx
  10003FA8: 55                 push        ebp
  10003FA9: E8 22 DE FF FF     call        10001DD0
  10003FAE: 8D 44 24 10        lea         eax,[esp+10h]
  10003FB2: 8B CF              mov         ecx,edi
  10003FB4: 50                 push        eax
  10003FB5: 55                 push        ebp
  10003FB6: E8 B5 FC FF FF     call        10003C70
  10003FBB: 84 C0              test        al,al
  10003FBD: 74 1A              je          10003FD9
  10003FBF: 8B 47 46           mov         eax,dword ptr [edi+46h]
  10003FC2: 33 C9              xor         ecx,ecx
  10003FC4: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  10003FC7: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  10003FCA: 66 81 F9 00 20     cmp         cx,2000h
  10003FCF: 74 08              je          10003FD9
  10003FD1: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10003FD5: 89 16              mov         dword ptr [esi],edx
  10003FD7: EB 37              jmp         10004010
  10003FD9: 8B 47 46           mov         eax,dword ptr [edi+46h]
  10003FDC: 33 C9              xor         ecx,ecx
  10003FDE: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  10003FE1: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  10003FE4: 66 81 F9 00 20     cmp         cx,2000h
  10003FE9: 75 25              jne         10004010
  10003FEB: 8A 44 24 1C        mov         al,byte ptr [esp+1Ch]
  10003FEF: 84 C0              test        al,al
  10003FF1: 74 1D              je          10004010
  10003FF3: 33 C0              xor         eax,eax
  10003FF5: 8A 47 0C           mov         al,byte ptr [edi+0Ch]
  10003FF8: 83 E8 05           sub         eax,5
  10003FFB: 74 0D              je          1000400A
  10003FFD: 83 E8 02           sub         eax,2
  10004000: 75 0E              jne         10004010
  10004002: C7 06 02 00 00 00  mov         dword ptr [esi],2
  10004008: EB 06              jmp         10004010
  1000400A: C7 06 08 00 00 00  mov         dword ptr [esi],8
  10004010: 83 3E 00           cmp         dword ptr [esi],0
  10004013: 0F 84 CD 00 00 00  je          100040E6
  10004019: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  1000401C: 8D 54 24 40        lea         edx,[esp+40h]
  10004020: 52                 push        edx
  10004021: 55                 push        ebp
  10004022: E8 29 DC FF FF     call        10001C50
  10004027: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  1000402A: 8D 44 24 30        lea         eax,[esp+30h]
  1000402E: 50                 push        eax
  1000402F: 55                 push        ebp
  10004030: E8 7B DA FF FF     call        10001AB0
  10004035: 8B 4C 24 40        mov         ecx,dword ptr [esp+40h]
  10004039: 8B 54 24 44        mov         edx,dword ptr [esp+44h]
  1000403D: 8A 44 24 48        mov         al,byte ptr [esp+48h]
  10004041: 89 4E 04           mov         dword ptr [esi+4],ecx
  10004044: 8A 4C 24 49        mov         cl,byte ptr [esp+49h]
  10004048: 89 56 08           mov         dword ptr [esi+8],edx
  1000404B: 88 46 14           mov         byte ptr [esi+14h],al
  1000404E: 88 4E 15           mov         byte ptr [esi+15h],cl
  10004051: 8B 17              mov         edx,dword ptr [edi]
  10004053: 55                 push        ebp
  10004054: 8B CF              mov         ecx,edi
  10004056: FF 52 38           call        dword ptr [edx+38h]
  10004059: 55                 push        ebp
  1000405A: 8B CF              mov         ecx,edi
  1000405C: 88 46 16           mov         byte ptr [esi+16h],al
  1000405F: E8 9C FB FF FF     call        10003C00
  10004064: 88 46 17           mov         byte ptr [esi+17h],al
  10004067: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  1000406A: 55                 push        ebp
  1000406B: E8 60 D7 FF FF     call        100017D0
  10004070: 8B 0E              mov         ecx,dword ptr [esi]
  10004072: 83 F9 1B           cmp         ecx,1Bh
  10004075: 77 59              ja          100040D0
  10004077: 33 D2              xor         edx,edx
  10004079: 8A 91 08 41 00 10  mov         dl,byte ptr [ecx+10004108h]
  1000407F: FF 24 95 F4 40 00  jmp         dword ptr [edx*4+100040F4h]
            10
  10004086: 8B 44 24 34        mov         eax,dword ptr [esp+34h]
  1000408A: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000408D: 89 46 10           mov         dword ptr [esi+10h],eax
  10004090: 5F                 pop         edi
  10004091: 5E                 pop         esi
  10004092: 5D                 pop         ebp
  10004093: B0 01              mov         al,1
  10004095: 5B                 pop         ebx
  10004096: 83 C4 44           add         esp,44h
  10004099: C2 08 00           ret         8
  1000409C: 8B 56 04           mov         edx,dword ptr [esi+4]
  1000409F: 8B 4C 24 34        mov         ecx,dword ptr [esp+34h]
  100040A3: 83 FA 02           cmp         edx,2
  100040A6: 89 4E 0C           mov         dword ptr [esi+0Ch],ecx
  100040A9: 74 2C              je          100040D7
  100040AB: 8B C1              mov         eax,ecx
  100040AD: 5F                 pop         edi
  100040AE: 89 46 10           mov         dword ptr [esi+10h],eax
  100040B1: 5E                 pop         esi
  100040B2: 5D                 pop         ebp
  100040B3: B0 01              mov         al,1
  100040B5: 5B                 pop         ebx
  100040B6: 83 C4 44           add         esp,44h
  100040B9: C2 08 00           ret         8
  100040BC: 33 C0              xor         eax,eax
  100040BE: 5F                 pop         edi
  100040BF: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  100040C2: 89 46 10           mov         dword ptr [esi+10h],eax
  100040C5: 5E                 pop         esi
  100040C6: 5D                 pop         ebp
  100040C7: B0 01              mov         al,1
  100040C9: 5B                 pop         ebx
  100040CA: 83 C4 44           add         esp,44h
  100040CD: C2 08 00           ret         8
  100040D0: C7 46 0C 00 00 00  mov         dword ptr [esi+0Ch],0
            00
  100040D7: 89 46 10           mov         dword ptr [esi+10h],eax
  100040DA: 5F                 pop         edi
  100040DB: 5E                 pop         esi
  100040DC: 5D                 pop         ebp
  100040DD: B0 01              mov         al,1
  100040DF: 5B                 pop         ebx
  100040E0: 83 C4 44           add         esp,44h
  100040E3: C2 08 00           ret         8
  100040E6: 5F                 pop         edi
  100040E7: 5E                 pop         esi
  100040E8: 8A C3              mov         al,bl
  100040EA: 5D                 pop         ebp
  100040EB: 5B                 pop         ebx
  100040EC: 83 C4 44           add         esp,44h
  100040EF: C2 08 00           ret         8
  100040F2: 8B FF              mov         edi,edi
  100040F4: BC 40 00 10 8A     mov         esp,8A100040h
  100040F9: 40                 inc         eax
  100040FA: 00 10              add         byte ptr [eax],dl
  100040FC: 86 40 00           xchg        al,byte ptr [eax]
  100040FF: 10 9C 40 00 10 D0  adc         byte ptr [eax+eax*2+40D01000h],bl
            40
  10004106: 00 10              add         byte ptr [eax],dl
  10004108: 00 04 01           add         byte ptr [ecx+eax],al
  1000410B: 04 04              add         al,4
  1000410D: 04 04              add         al,4
  1000410F: 04 04              add         al,4
  10004111: 04 04              add         al,4
  10004113: 04 04              add         al,4
  10004115: 04 04              add         al,4
  10004117: 04 04              add         al,4
  10004119: 02 01              add         al,byte ptr [ecx]
  1000411B: 03 03              add         eax,dword ptr [ebx]
  1000411D: 04 04              add         al,4
  1000411F: 04 04              add         al,4
  10004121: 04 03              add         al,3
  10004123: 03 90 90 90 90 90  add         edx,dword ptr [eax+90909090h]
  10004129: 90                 nop
  1000412A: 90                 nop
  1000412B: 90                 nop
  1000412C: 90                 nop
  1000412D: 90                 nop
  1000412E: 90                 nop
  1000412F: 90                 nop
  10004130: 83 EC 44           sub         esp,44h
  10004133: 8B D1              mov         edx,ecx
  10004135: B9 0D 00 00 00     mov         ecx,0Dh
  1000413A: 33 C0              xor         eax,eax
  1000413C: 53                 push        ebx
  1000413D: 57                 push        edi
  1000413E: 8D 7C 24 18        lea         edi,[esp+18h]
  10004142: 6A 34              push        34h
  10004144: F3 AB              rep stos    dword ptr es:[edi]
  10004146: 8B 4A 46           mov         ecx,dword ptr [edx+46h]
  10004149: 8D 44 24 1C        lea         eax,[esp+1Ch]
  1000414D: 50                 push        eax
  1000414E: 8D 44 24 10        lea         eax,[esp+10h]
  10004152: 50                 push        eax
  10004153: 8D 44 24 1C        lea         eax,[esp+1Ch]
  10004157: 50                 push        eax
  10004158: 6A 00              push        0
  1000415A: 83 C2 08           add         edx,8
  1000415D: 6A 05              push        5
  1000415F: 52                 push        edx
  10004160: 32 DB              xor         bl,bl
  10004162: E8 59 D2 FF FF     call        100013C0
  10004167: 66 85 C0           test        ax,ax
  1000416A: 74 3C              je          100041A8
  1000416C: 8A 4C 24 1A        mov         cl,byte ptr [esp+1Ah]
  10004170: B0 01              mov         al,1
  10004172: 80 E1 0F           and         cl,0Fh
  10004175: 80 F9 02           cmp         cl,2
  10004178: 74 02              je          1000417C
  1000417A: 32 C0              xor         al,al
  1000417C: 80 7C 24 1B 25     cmp         byte ptr [esp+1Bh],25h
  10004181: 74 02              je          10004185
  10004183: 32 C0              xor         al,al
  10004185: 80 7C 24 1C 08     cmp         byte ptr [esp+1Ch],8
  1000418A: 74 02              je          1000418E
  1000418C: 32 C0              xor         al,al
  1000418E: 8A 54 24 1D        mov         dl,byte ptr [esp+1Dh]
  10004192: B1 10              mov         cl,10h
  10004194: 3A D1              cmp         dl,cl
  10004196: 74 02              je          1000419A
  10004198: 32 C0              xor         al,al
  1000419A: 38 4C 24 25        cmp         byte ptr [esp+25h],cl
  1000419E: 74 0A              je          100041AA
  100041A0: 5F                 pop         edi
  100041A1: 32 C0              xor         al,al
  100041A3: 5B                 pop         ebx
  100041A4: 83 C4 44           add         esp,44h
  100041A7: C3                 ret
  100041A8: 8A C3              mov         al,bl
  100041AA: 5F                 pop         edi
  100041AB: 5B                 pop         ebx
  100041AC: 83 C4 44           add         esp,44h
  100041AF: C3                 ret
  100041B0: 83 EC 44           sub         esp,44h
  100041B3: 8D 44 24 10        lea         eax,[esp+10h]
  100041B7: 8D 54 24 00        lea         edx,[esp]
  100041BB: 53                 push        ebx
  100041BC: 56                 push        esi
  100041BD: 57                 push        edi
  100041BE: 6A 34              push        34h
  100041C0: 50                 push        eax
  100041C1: 8B F1              mov         esi,ecx
  100041C3: 8D 44 24 1C        lea         eax,[esp+1Ch]
  100041C7: 33 DB              xor         ebx,ebx
  100041C9: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100041CC: 52                 push        edx
  100041CD: 50                 push        eax
  100041CE: 8D 7E 08           lea         edi,[esi+8]
  100041D1: 53                 push        ebx
  100041D2: 6A 05              push        5
  100041D4: 57                 push        edi
  100041D5: E8 E6 D1 FF FF     call        100013C0
  100041DA: 66 85 C0           test        ax,ax
  100041DD: 74 5F              je          1000423E
  100041DF: 8A 4C 24 54        mov         cl,byte ptr [esp+54h]
  100041E3: B0 10              mov         al,10h
  100041E5: F6 D9              neg         cl
  100041E7: 1A C9              sbb         cl,cl
  100041E9: 8D 54 24 1C        lea         edx,[esp+1Ch]
  100041ED: 22 C8              and         cl,al
  100041EF: 88 44 24 21        mov         byte ptr [esp+21h],al
  100041F3: 88 44 24 29        mov         byte ptr [esp+29h],al
  100041F7: 6A 34              push        34h
  100041F9: 52                 push        edx
  100041FA: 8D 44 24 14        lea         eax,[esp+14h]
  100041FE: 80 C1 62           add         cl,62h
  10004201: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10004205: 50                 push        eax
  10004206: 88 4C 24 2A        mov         byte ptr [esp+2Ah],cl
  1000420A: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000420D: 52                 push        edx
  1000420E: 57                 push        edi
  1000420F: C6 44 24 33 25     mov         byte ptr [esp+33h],25h
  10004214: C6 44 24 34 08     mov         byte ptr [esp+34h],8
  10004219: 88 5C 24 3A        mov         byte ptr [esp+3Ah],bl
  1000421D: 88 5C 24 3B        mov         byte ptr [esp+3Bh],bl
  10004221: 88 5C 24 3C        mov         byte ptr [esp+3Ch],bl
  10004225: E8 E6 D2 FF FF     call        10001510
  1000422A: 84 C0              test        al,al
  1000422C: 74 10              je          1000423E
  1000422E: 8B 06              mov         eax,dword ptr [esi]
  10004230: 8B CE              mov         ecx,esi
  10004232: FF 50 1C           call        dword ptr [eax+1Ch]
  10004235: 5F                 pop         edi
  10004236: 5E                 pop         esi
  10004237: 5B                 pop         ebx
  10004238: 83 C4 44           add         esp,44h
  1000423B: C2 04 00           ret         4
  1000423E: 5F                 pop         edi
  1000423F: 8A C3              mov         al,bl
  10004241: 5E                 pop         esi
  10004242: 5B                 pop         ebx
  10004243: 83 C4 44           add         esp,44h
  10004246: C2 04 00           ret         4
  10004249: 90                 nop
  1000424A: 90                 nop
  1000424B: 90                 nop
  1000424C: 90                 nop
  1000424D: 90                 nop
  1000424E: 90                 nop
  1000424F: 90                 nop
  10004250: 81 EC A0 00 00 00  sub         esp,0A0h
  10004256: 53                 push        ebx
  10004257: 8B D9              mov         ebx,ecx
  10004259: 56                 push        esi
  1000425A: 57                 push        edi
  1000425B: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  1000425F: E8 1C 2F 00 00     call        10007180
  10004264: 8B F0              mov         esi,eax
  10004266: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000426A: 50                 push        eax
  1000426B: FF 15 24 91 01 10  call        dword ptr ds:[10019124h]    ; KERNEL32.dll!GetLocalTime
  10004271: B9 20 00 00 00     mov         ecx,20h
  10004276: 33 C0              xor         eax,eax
  10004278: 8B FE              mov         edi,esi
  1000427A: 8D 56 08           lea         edx,[esi+8]
  1000427D: F3 AB              rep stos    dword ptr es:[edi]
  1000427F: 88 06              mov         byte ptr [esi],al
  10004281: C6 46 01 14        mov         byte ptr [esi+1],14h
  10004285: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10004289: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  1000428F: 51                 push        ecx
  10004290: 68 44 E2 01 10     push        1001E244h    ; "%04d"
  10004295: 52                 push        edx
  10004296: E8 1B 3C 00 00     call        10007EB6
  1000429B: 8B 44 24 1A        mov         eax,dword ptr [esp+1Ah]
  1000429F: 83 C4 0C           add         esp,0Ch
  100042A2: 25 FF FF 00 00     and         eax,0FFFFh
  100042A7: 8D 4E 0C           lea         ecx,[esi+0Ch]
  100042AA: 50                 push        eax
  100042AB: 68 3C E2 01 10     push        1001E23Ch    ; "%02d"
  100042B0: 51                 push        ecx
  100042B1: E8 00 3C 00 00     call        10007EB6
  100042B6: 8B 54 24 1E        mov         edx,dword ptr [esp+1Eh]
  100042BA: 83 C4 0C           add         esp,0Ch
  100042BD: 81 E2 FF FF 00 00  and         edx,0FFFFh
  100042C3: 8D 46 0E           lea         eax,[esi+0Eh]
  100042C6: 52                 push        edx
  100042C7: 68 3C E2 01 10     push        1001E23Ch    ; "%02d"
  100042CC: 50                 push        eax
  100042CD: E8 E4 3B 00 00     call        10007EB6
  100042D2: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  100042D6: 83 C4 0C           add         esp,0Ch
  100042D9: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  100042DF: 8D 56 10           lea         edx,[esi+10h]
  100042E2: 51                 push        ecx
  100042E3: 68 3C E2 01 10     push        1001E23Ch    ; "%02d"
  100042E8: 52                 push        edx
  100042E9: E8 C8 3B 00 00     call        10007EB6
  100042EE: 8B 44 24 22        mov         eax,dword ptr [esp+22h]
  100042F2: 83 C4 0C           add         esp,0Ch
  100042F5: 25 FF FF 00 00     and         eax,0FFFFh
  100042FA: 8D 4E 12           lea         ecx,[esi+12h]
  100042FD: 50                 push        eax
  100042FE: 68 3C E2 01 10     push        1001E23Ch    ; "%02d"
  10004303: 51                 push        ecx
  10004304: E8 AD 3B 00 00     call        10007EB6
  10004309: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  1000430D: 83 C4 0C           add         esp,0Ch
  10004310: 81 E2 FF FF 00 00  and         edx,0FFFFh
  10004316: 8D 46 14           lea         eax,[esi+14h]
  10004319: 52                 push        edx
  1000431A: 68 3C E2 01 10     push        1001E23Ch    ; "%02d"
  1000431F: 50                 push        eax
  10004320: E8 91 3B 00 00     call        10007EB6
  10004325: 0F BE 56 01        movsx       edx,byte ptr [esi+1]
  10004329: 8B 4B 46           mov         ecx,dword ptr [ebx+46h]
  1000432C: 83 C4 0C           add         esp,0Ch
  1000432F: 83 C2 02           add         edx,2
  10004332: 83 C3 08           add         ebx,8
  10004335: 52                 push        edx
  10004336: 56                 push        esi
  10004337: 6A 0F              push        0Fh
  10004339: 53                 push        ebx
  1000433A: E8 01 D3 FF FF     call        10001640
  1000433F: 5F                 pop         edi
  10004340: 5E                 pop         esi
  10004341: 5B                 pop         ebx
  10004342: 81 C4 A0 00 00 00  add         esp,0A0h
  10004348: C3                 ret
  10004349: 90                 nop
  1000434A: 90                 nop
  1000434B: 90                 nop
  1000434C: 90                 nop
  1000434D: 90                 nop
  1000434E: 90                 nop
  1000434F: 90                 nop
  10004350: 56                 push        esi
  10004351: 8B F1              mov         esi,ecx
  10004353: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10004356: 8D 46 08           lea         eax,[esi+8]
  10004359: 50                 push        eax
  1000435A: E8 F1 D4 FF FF     call        10001850
  1000435F: 8B 76 46           mov         esi,dword ptr [esi+46h]
  10004362: 8A 46 0C           mov         al,byte ptr [esi+0Ch]
  10004365: 84 C0              test        al,al
  10004367: 74 56              je          100043BF
  10004369: 33 C0              xor         eax,eax
  1000436B: 33 C9              xor         ecx,ecx
  1000436D: 8A 66 3D           mov         ah,byte ptr [esi+3Dh]
  10004370: 8A 4E 3E           mov         cl,byte ptr [esi+3Eh]
  10004373: 25 FF FF 00 00     and         eax,0FFFFh
  10004378: 0B C1              or          eax,ecx
  1000437A: 3D 00 30 00 00     cmp         eax,3000h
  1000437F: 7F 22              jg          100043A3
  10004381: 74 35              je          100043B8
  10004383: 85 C0              test        eax,eax
  10004385: 74 38              je          100043BF
  10004387: 3D 01 04 00 00     cmp         eax,401h
  1000438C: 74 0E              je          1000439C
  1000438E: 3D 00 28 00 00     cmp         eax,2800h
  10004393: 75 1C              jne         100043B1
  10004395: B8 11 00 00 00     mov         eax,11h
  1000439A: 5E                 pop         esi
  1000439B: C3                 ret
  1000439C: B8 12 00 00 00     mov         eax,12h
  100043A1: 5E                 pop         esi
  100043A2: C3                 ret
  100043A3: 3D 02 30 00 00     cmp         eax,3002h
  100043A8: 74 0E              je          100043B8
  100043AA: 3D 00 3A 00 00     cmp         eax,3A00h
  100043AF: 74 0E              je          100043BF
  100043B1: B8 09 00 00 00     mov         eax,9
  100043B6: 5E                 pop         esi
  100043B7: C3                 ret
  100043B8: B8 0A 00 00 00     mov         eax,0Ah
  100043BD: 5E                 pop         esi
  100043BE: C3                 ret
  100043BF: 33 C0              xor         eax,eax
  100043C1: 5E                 pop         esi
  100043C2: C3                 ret
  100043C3: 90                 nop
  100043C4: 90                 nop
  100043C5: 90                 nop
  100043C6: 90                 nop
  100043C7: 90                 nop
  100043C8: 90                 nop
  100043C9: 90                 nop
  100043CA: 90                 nop
  100043CB: 90                 nop
  100043CC: 90                 nop
  100043CD: 90                 nop
  100043CE: 90                 nop
  100043CF: 90                 nop
  100043D0: 83 EC 08           sub         esp,8
  100043D3: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100043D7: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100043DB: 83 C0 10           add         eax,10h
  100043DE: 53                 push        ebx
  100043DF: 89 44 24 04        mov         dword ptr [esp+4],eax
  100043E3: 33 C0              xor         eax,eax
  100043E5: 89 44 24 08        mov         dword ptr [esp+8],eax
  100043E9: B3 01              mov         bl,1
  100043EB: DF 6C 24 04        fild        qword ptr [esp+4]
  100043EF: 89 4C 24 04        mov         dword ptr [esp+4],ecx
  100043F3: 89 44 24 08        mov         dword ptr [esp+8],eax
  100043F7: DF 6C 24 04        fild        qword ptr [esp+4]
  100043FB: DE F9              fdivp       st(1),st
  100043FD: DC 0D 68 95 01 10  fmul        qword ptr ds:[10019568h]
  10004403: DC 05 98 96 01 10  fadd        qword ptr ds:[10019698h]
  10004409: E8 D2 39 00 00     call        10007DE0
  1000440E: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10004412: 3B 01              cmp         eax,dword ptr [ecx]
  10004414: 74 13              je          10004429
  10004416: 8B 54 24 1C        mov         edx,dword ptr [esp+1Ch]
  1000441A: 89 01              mov         dword ptr [ecx],eax
  1000441C: 52                 push        edx
  1000441D: 50                 push        eax
  1000441E: FF 54 24 28        call        dword ptr [esp+28h]
  10004422: 5B                 pop         ebx
  10004423: 83 C4 08           add         esp,8
  10004426: C2 14 00           ret         14h
  10004429: 8A C3              mov         al,bl
  1000442B: 5B                 pop         ebx
  1000442C: 83 C4 08           add         esp,8
  1000442F: C2 14 00           ret         14h
  10004432: 90                 nop
  10004433: 90                 nop
  10004434: 90                 nop
  10004435: 90                 nop
  10004436: 90                 nop
  10004437: 90                 nop
  10004438: 90                 nop
  10004439: 90                 nop
  1000443A: 90                 nop
  1000443B: 90                 nop
  1000443C: 90                 nop
  1000443D: 90                 nop
  1000443E: 90                 nop
  1000443F: 90                 nop
  10004440: 83 EC 14           sub         esp,14h
  10004443: 53                 push        ebx
  10004444: 55                 push        ebp
  10004445: 8B 6C 24 20        mov         ebp,dword ptr [esp+20h]
  10004449: 56                 push        esi
  1000444A: 8B F1              mov         esi,ecx
  1000444C: 57                 push        edi
  1000444D: 33 FF              xor         edi,edi
  1000444F: 8D 5E 08           lea         ebx,[esi+8]
  10004452: 85 ED              test        ebp,ebp
  10004454: 74 08              je          1000445E
  10004456: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1000445A: 50                 push        eax
  1000445B: 57                 push        edi
  1000445C: FF D5              call        ebp
  1000445E: 68 F4 01 00 00     push        1F4h
  10004463: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10004469: 83 FF 63           cmp         edi,63h
  1000446C: 76 04              jbe         10004472
  1000446E: 33 FF              xor         edi,edi
  10004470: EB 01              jmp         10004473
  10004472: 47                 inc         edi
  10004473: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004477: 51                 push        ecx
  10004478: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000447B: 53                 push        ebx
  1000447C: E8 CF D7 FF FF     call        10001C50
  10004481: 8B 46 46           mov         eax,dword ptr [esi+46h]
  10004484: 33 C9              xor         ecx,ecx
  10004486: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  10004489: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  1000448C: 8A 40 33           mov         al,byte ptr [eax+33h]
  1000448F: 24 0F              and         al,0Fh
  10004491: 66 81 F9 07 04     cmp         cx,407h
  10004496: 74 07              je          1000449F
  10004498: 66 81 F9 08 04     cmp         cx,408h
  1000449D: 75 04              jne         100044A3
  1000449F: 3C 02              cmp         al,2
  100044A1: 74 AF              je          10004452
  100044A3: 5F                 pop         edi
  100044A4: 5E                 pop         esi
  100044A5: 5D                 pop         ebp
  100044A6: 5B                 pop         ebx
  100044A7: 83 C4 14           add         esp,14h
  100044AA: C2 08 00           ret         8
  100044AD: 90                 nop
  100044AE: 90                 nop
  100044AF: 90                 nop
  100044B0: 83 EC 08           sub         esp,8
  100044B3: 53                 push        ebx
  100044B4: 55                 push        ebp
  100044B5: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  100044B9: 56                 push        esi
  100044BA: 57                 push        edi
  100044BB: 6A 00              push        0
  100044BD: 8B F1              mov         esi,ecx
  100044BF: 6A 00              push        0
  100044C1: FF D5              call        ebp
  100044C3: 84 C0              test        al,al
  100044C5: 75 0F              jne         100044D6
  100044C7: 5F                 pop         edi
  100044C8: 5E                 pop         esi
  100044C9: 5D                 pop         ebp
  100044CA: B8 08 00 00 00     mov         eax,8
  100044CF: 5B                 pop         ebx
  100044D0: 83 C4 08           add         esp,8
  100044D3: C2 0C 00           ret         0Ch
  100044D6: 8B CE              mov         ecx,esi
  100044D8: E8 33 F6 FF FF     call        10003B10
  100044DD: 84 C0              test        al,al
  100044DF: 0F 84 52 01 00 00  je          10004637
  100044E5: 8B CE              mov         ecx,esi
  100044E7: E8 64 F5 FF FF     call        10003A50
  100044EC: 85 C0              test        eax,eax
  100044EE: 0F 84 43 01 00 00  je          10004637
  100044F4: 83 7E 04 01        cmp         dword ptr [esi+4],1
  100044F8: 75 34              jne         1000452E
  100044FA: 8D 46 27           lea         eax,[esi+27h]
  100044FD: 8D 4E 08           lea         ecx,[esi+8]
  10004500: 3B C8              cmp         ecx,eax
  10004502: 75 0F              jne         10004513
  10004504: 5F                 pop         edi
  10004505: 5E                 pop         esi
  10004506: 5D                 pop         ebp
  10004507: B8 15 00 00 00     mov         eax,15h
  1000450C: 5B                 pop         ebx
  1000450D: 83 C4 08           add         esp,8
  10004510: C2 0C 00           ret         0Ch
  10004513: 8B 16              mov         edx,dword ptr [esi]
  10004515: 50                 push        eax
  10004516: 8B CE              mov         ecx,esi
  10004518: FF 52 38           call        dword ptr [edx+38h]
  1000451B: 84 C0              test        al,al
  1000451D: 74 0F              je          1000452E
  1000451F: 5F                 pop         edi
  10004520: 5E                 pop         esi
  10004521: 5D                 pop         ebp
  10004522: B8 22 00 00 00     mov         eax,22h
  10004527: 5B                 pop         ebx
  10004528: 83 C4 08           add         esp,8
  1000452B: C2 0C 00           ret         0Ch
  1000452E: 8B 06              mov         eax,dword ptr [esi]
  10004530: 8B CE              mov         ecx,esi
  10004532: FF 50 34           call        dword ptr [eax+34h]
  10004535: 85 C0              test        eax,eax
  10004537: 0F 85 FF 00 00 00  jne         1000463C
  1000453D: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004541: 8D 5E 08           lea         ebx,[esi+8]
  10004544: 51                 push        ecx
  10004545: 53                 push        ebx
  10004546: 8B CE              mov         ecx,esi
  10004548: E8 23 F7 FF FF     call        10003C70
  1000454D: 84 C0              test        al,al
  1000454F: 75 0F              jne         10004560
  10004551: 5F                 pop         edi
  10004552: 5E                 pop         esi
  10004553: 5D                 pop         ebp
  10004554: B8 07 00 00 00     mov         eax,7
  10004559: 5B                 pop         ebx
  1000455A: 83 C4 08           add         esp,8
  1000455D: C2 0C 00           ret         0Ch
  10004560: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10004563: 53                 push        ebx
  10004564: E8 47 D2 FF FF     call        100017B0
  10004569: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000456D: 83 F8 1B           cmp         eax,1Bh
  10004570: 77 3D              ja          100045AF
  10004572: 33 D2              xor         edx,edx
  10004574: 8A 90 5C 46 00 10  mov         dl,byte ptr [eax+1000465Ch]
  1000457A: FF 24 95 48 46 00  jmp         dword ptr [edx*4+10004648h]
            10
  10004581: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10004585: 8B 06              mov         eax,dword ptr [esi]
  10004587: 51                 push        ecx
  10004588: 55                 push        ebp
  10004589: 8B CE              mov         ecx,esi
  1000458B: FF 50 08           call        dword ptr [eax+8]
  1000458E: 8B F8              mov         edi,eax
  10004590: EB 22              jmp         100045B4
  10004592: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10004596: 8B 16              mov         edx,dword ptr [esi]
  10004598: 50                 push        eax
  10004599: 8B CE              mov         ecx,esi
  1000459B: FF 12              call        dword ptr [edx]
  1000459D: 8B F8              mov         edi,eax
  1000459F: EB 13              jmp         100045B4
  100045A1: BF 0B 00 00 00     mov         edi,0Bh
  100045A6: EB 0C              jmp         100045B4
  100045A8: BF 02 00 00 00     mov         edi,2
  100045AD: EB 05              jmp         100045B4
  100045AF: BF 0A 00 00 00     mov         edi,0Ah
  100045B4: 6A 00              push        0
  100045B6: 6A 64              push        64h
  100045B8: FF D5              call        ebp
  100045BA: 84 C0              test        al,al
  100045BC: 75 0F              jne         100045CD
  100045BE: 5F                 pop         edi
  100045BF: 5E                 pop         esi
  100045C0: 5D                 pop         ebp
  100045C1: B8 08 00 00 00     mov         eax,8
  100045C6: 5B                 pop         ebx
  100045C7: 83 C4 08           add         esp,8
  100045CA: C2 0C 00           ret         0Ch
  100045CD: 85 FF              test        edi,edi
  100045CF: 75 36              jne         10004607
  100045D1: 8B 16              mov         edx,dword ptr [esi]
  100045D3: 55                 push        ebp
  100045D4: 8B CE              mov         ecx,esi
  100045D6: FF 52 0C           call        dword ptr [edx+0Ch]
  100045D9: 8B F8              mov         edi,eax
  100045DB: 85 FF              test        edi,edi
  100045DD: 75 28              jne         10004607
  100045DF: 8B 06              mov         eax,dword ptr [esi]
  100045E1: 55                 push        ebp
  100045E2: 8B CE              mov         ecx,esi
  100045E4: FF 50 10           call        dword ptr [eax+10h]
  100045E7: 8B F8              mov         edi,eax
  100045E9: 85 FF              test        edi,edi
  100045EB: 75 1A              jne         10004607
  100045ED: 8A 44 24 1C        mov         al,byte ptr [esp+1Ch]
  100045F1: 84 C0              test        al,al
  100045F3: 75 12              jne         10004607
  100045F5: 8A 44 24 20        mov         al,byte ptr [esp+20h]
  100045F9: 84 C0              test        al,al
  100045FB: 74 0A              je          10004607
  100045FD: 8B 16              mov         edx,dword ptr [esi]
  100045FF: 55                 push        ebp
  10004600: 8B CE              mov         ecx,esi
  10004602: FF 52 14           call        dword ptr [edx+14h]
  10004605: 8B F8              mov         edi,eax
  10004607: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000460A: 53                 push        ebx
  1000460B: E8 40 D2 FF FF     call        10001850
  10004610: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  10004613: 53                 push        ebx
  10004614: E8 A7 D1 FF FF     call        100017C0
  10004619: 85 FF              test        edi,edi
  1000461B: 75 0E              jne         1000462B
  1000461D: 8B 06              mov         eax,dword ptr [esi]
  1000461F: 55                 push        ebp
  10004620: 8B CE              mov         ecx,esi
  10004622: FF 50 2C           call        dword ptr [eax+2Ch]
  10004625: 6A 0F              push        0Fh
  10004627: 6A 64              push        64h
  10004629: FF D5              call        ebp
  1000462B: 8B C7              mov         eax,edi
  1000462D: 5F                 pop         edi
  1000462E: 5E                 pop         esi
  1000462F: 5D                 pop         ebp
  10004630: 5B                 pop         ebx
  10004631: 83 C4 08           add         esp,8
  10004634: C2 0C 00           ret         0Ch
  10004637: B8 03 00 00 00     mov         eax,3
  1000463C: 5F                 pop         edi
  1000463D: 5E                 pop         esi
  1000463E: 5D                 pop         ebp
  1000463F: 5B                 pop         ebx
  10004640: 83 C4 08           add         esp,8
  10004643: C2 0C 00           ret         0Ch
  10004646: 8B FF              mov         edi,edi
  10004648: A1 45 00 10 A8     mov         eax,dword ptr ds:[A8100045h]
  1000464D: 45                 inc         ebp
  1000464E: 00 10              add         byte ptr [eax],dl
  10004650: 92                 xchg        eax,edx
  10004651: 45                 inc         ebp
  10004652: 00 10              add         byte ptr [eax],dl
  10004654: 81 45 00 10 AF 45  add         dword ptr [ebp],45AF10h
            00
  1000465B: 10 00              adc         byte ptr [eax],al
  1000465D: 04 04              add         al,4
  1000465F: 04 04              add         al,4
  10004661: 04 04              add         al,4
  10004663: 04 04              add         al,4
  10004665: 04 04              add         al,4
  10004667: 04 04              add         al,4
  10004669: 04 04              add         al,4
  1000466B: 04 01              add         al,1
  1000466D: 02 04 04           add         al,byte ptr [esp+eax]
  10004670: 02 04 04           add         al,byte ptr [esp+eax]
  10004673: 04 04              add         al,4
  10004675: 04 03              add         al,3
  10004677: 02 90 90 90 90 90  add         dl,byte ptr [eax+90909090h]
  1000467D: 90                 nop
  1000467E: 90                 nop
  1000467F: 90                 nop
  10004680: 53                 push        ebx
  10004681: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  10004685: 55                 push        ebp
  10004686: 56                 push        esi
  10004687: 57                 push        edi
  10004688: 6A 0E              push        0Eh
  1000468A: 8B F9              mov         edi,ecx
  1000468C: 6A 00              push        0
  1000468E: FF D3              call        ebx
  10004690: 33 F6              xor         esi,esi
  10004692: 8D 6F 08           lea         ebp,[edi+8]
  10004695: 6A 0E              push        0Eh
  10004697: 56                 push        esi
  10004698: FF D3              call        ebx
  1000469A: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  1000469D: 6A 01              push        1
  1000469F: 55                 push        ebp
  100046A0: E8 CB D0 FF FF     call        10001770
  100046A5: 68 F4 01 00 00     push        1F4h
  100046AA: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  100046B0: 83 FE 63           cmp         esi,63h
  100046B3: 76 04              jbe         100046B9
  100046B5: 33 F6              xor         esi,esi
  100046B7: EB 01              jmp         100046BA
  100046B9: 46                 inc         esi
  100046BA: 8B 47 46           mov         eax,dword ptr [edi+46h]
  100046BD: 33 C9              xor         ecx,ecx
  100046BF: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  100046C2: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  100046C5: 66 81 F9 07 04     cmp         cx,407h
  100046CA: 74 C9              je          10004695
  100046CC: 6A 0E              push        0Eh
  100046CE: 6A 64              push        64h
  100046D0: FF D3              call        ebx
  100046D2: 5F                 pop         edi
  100046D3: 5E                 pop         esi
  100046D4: 5D                 pop         ebp
  100046D5: 5B                 pop         ebx
  100046D6: C2 04 00           ret         4
  100046D9: 90                 nop
  100046DA: 90                 nop
  100046DB: 90                 nop
  100046DC: 90                 nop
  100046DD: 90                 nop
  100046DE: 90                 nop
  100046DF: 90                 nop
  100046E0: 83 EC 30           sub         esp,30h
  100046E3: 56                 push        esi
  100046E4: 8B F1              mov         esi,ecx
  100046E6: 8D 4C 24 04        lea         ecx,[esp+4]
  100046EA: 57                 push        edi
  100046EB: 8B 06              mov         eax,dword ptr [esi]
  100046ED: 51                 push        ecx
  100046EE: 8B CE              mov         ecx,esi
  100046F0: FF 50 24           call        dword ptr [eax+24h]
  100046F3: 8B 44 24 3C        mov         eax,dword ptr [esp+3Ch]
  100046F7: 84 C0              test        al,al
  100046F9: 74 16              je          10004711
  100046FB: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100046FF: F6 C5 04           test        ch,4
  10004702: 75 0D              jne         10004711
  10004704: 5F                 pop         edi
  10004705: B8 0E 00 00 00     mov         eax,0Eh
  1000470A: 5E                 pop         esi
  1000470B: 83 C4 30           add         esp,30h
  1000470E: C2 04 00           ret         4
  10004711: 8B 16              mov         edx,dword ptr [esi]
  10004713: 50                 push        eax
  10004714: 8B CE              mov         ecx,esi
  10004716: FF 52 18           call        dword ptr [edx+18h]
  10004719: 84 C0              test        al,al
  1000471B: 75 0D              jne         1000472A
  1000471D: 5F                 pop         edi
  1000471E: B8 01 00 00 00     mov         eax,1
  10004723: 5E                 pop         esi
  10004724: 83 C4 30           add         esp,30h
  10004727: C2 04 00           ret         4
  1000472A: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000472D: 8D 44 24 24        lea         eax,[esp+24h]
  10004731: 8D 7E 08           lea         edi,[esi+8]
  10004734: 50                 push        eax
  10004735: 57                 push        edi
  10004736: E8 15 D5 FF FF     call        10001C50
  1000473B: 84 C0              test        al,al
  1000473D: 75 0D              jne         1000474C
  1000473F: 5F                 pop         edi
  10004740: B8 07 00 00 00     mov         eax,7
  10004745: 5E                 pop         esi
  10004746: 83 C4 30           add         esp,30h
  10004749: C2 04 00           ret         4
  1000474C: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  1000474F: 8D 54 24 14        lea         edx,[esp+14h]
  10004753: 52                 push        edx
  10004754: 57                 push        edi
  10004755: E8 56 D3 FF FF     call        10001AB0
  1000475A: 84 C0              test        al,al
  1000475C: 75 0D              jne         1000476B
  1000475E: 5F                 pop         edi
  1000475F: B8 07 00 00 00     mov         eax,7
  10004764: 5E                 pop         esi
  10004765: 83 C4 30           add         esp,30h
  10004768: C2 04 00           ret         4
  1000476B: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000476F: B8 02 00 00 00     mov         eax,2
  10004774: 3B C8              cmp         ecx,eax
  10004776: 75 5A              jne         100047D2
  10004778: 8A 4C 24 2C        mov         cl,byte ptr [esp+2Ch]
  1000477C: 84 C9              test        cl,cl
  1000477E: 74 52              je          100047D2
  10004780: 8B CE              mov         ecx,esi
  10004782: E8 C9 F2 FF FF     call        10003A50
  10004787: 39 44 24 18        cmp         dword ptr [esp+18h],eax
  1000478B: 73 0D              jae         1000479A
  1000478D: 5F                 pop         edi
  1000478E: B8 04 00 00 00     mov         eax,4
  10004793: 5E                 pop         esi
  10004794: 83 C4 30           add         esp,30h
  10004797: C2 04 00           ret         4
  1000479A: 8B 06              mov         eax,dword ptr [esi]
  1000479C: 8B CE              mov         ecx,esi
  1000479E: FF 50 20           call        dword ptr [eax+20h]
  100047A1: 84 C0              test        al,al
  100047A3: 75 0D              jne         100047B2
  100047A5: 5F                 pop         edi
  100047A6: B8 05 00 00 00     mov         eax,5
  100047AB: 5E                 pop         esi
  100047AC: 83 C4 30           add         esp,30h
  100047AF: C2 04 00           ret         4
  100047B2: 53                 push        ebx
  100047B3: 8B 5E 46           mov         ebx,dword ptr [esi+46h]
  100047B6: 6A 01              push        1
  100047B8: 8B CE              mov         ecx,esi
  100047BA: E8 91 F2 FF FF     call        10003A50
  100047BF: 50                 push        eax
  100047C0: 57                 push        edi
  100047C1: 8B CB              mov         ecx,ebx
  100047C3: E8 D8 D3 FF FF     call        10001BA0
  100047C8: F6 D8              neg         al
  100047CA: 1B C0              sbb         eax,eax
  100047CC: 5B                 pop         ebx
  100047CD: 24 FA              and         al,0FAh
  100047CF: 83 C0 06           add         eax,6
  100047D2: 5F                 pop         edi
  100047D3: 5E                 pop         esi
  100047D4: 83 C4 30           add         esp,30h
  100047D7: C2 04 00           ret         4
  100047DA: 90                 nop
  100047DB: 90                 nop
  100047DC: 90                 nop
  100047DD: 90                 nop
  100047DE: 90                 nop
  100047DF: 90                 nop
  100047E0: 8A 44 24 04        mov         al,byte ptr [esp+4]
  100047E4: 56                 push        esi
  100047E5: 84 C0              test        al,al
  100047E7: 8B F1              mov         esi,ecx
  100047E9: 74 09              je          100047F4
  100047EB: B8 0E 00 00 00     mov         eax,0Eh
  100047F0: 5E                 pop         esi
  100047F1: C2 04 00           ret         4
  100047F4: 8B 4E 46           mov         ecx,dword ptr [esi+46h]
  100047F7: 8D 46 08           lea         eax,[esi+8]
  100047FA: 57                 push        edi
  100047FB: 50                 push        eax
  100047FC: E8 CF CF FF FF     call        100017D0
  10004801: 8B CE              mov         ecx,esi
  10004803: 8B F8              mov         edi,eax
  10004805: E8 46 F2 FF FF     call        10003A50
  1000480A: 3B F8              cmp         edi,eax
  1000480C: 5F                 pop         edi
  1000480D: 1B C0              sbb         eax,eax
  1000480F: 5E                 pop         esi
  10004810: 83 E0 04           and         eax,4
  10004813: C2 04 00           ret         4
  10004816: 90                 nop
  10004817: 90                 nop
  10004818: 90                 nop
  10004819: 90                 nop
  1000481A: 90                 nop
  1000481B: 90                 nop
  1000481C: 90                 nop
  1000481D: 90                 nop
  1000481E: 90                 nop
  1000481F: 90                 nop
  10004820: 83 EC 1C           sub         esp,1Ch
  10004823: 53                 push        ebx
  10004824: 55                 push        ebp
  10004825: 56                 push        esi
  10004826: 57                 push        edi
  10004827: 33 ED              xor         ebp,ebp
  10004829: 8B F9              mov         edi,ecx
  1000482B: 89 6C 24 10        mov         dword ptr [esp+10h],ebp
  1000482F: E8 1C F2 FF FF     call        10003A50
  10004834: 6A 40              push        40h
  10004836: 68 00 30 00 00     push        3000h
  1000483B: 8B F0              mov         esi,eax
  1000483D: 68 00 80 00 00     push        8000h
  10004842: 55                 push        ebp
  10004843: 89 74 24 24        mov         dword ptr [esp+24h],esi
  10004847: 89 6C 24 2C        mov         dword ptr [esp+2Ch],ebp
  1000484B: C7 44 24 38 64 00  mov         dword ptr [esp+38h],64h
            00 00
  10004853: B3 01              mov         bl,1
  10004855: 89 6C 24 30        mov         dword ptr [esp+30h],ebp
  10004859: FF 15 2C 91 01 10  call        dword ptr ds:[1001912Ch]    ; KERNEL32.dll!VirtualAlloc
  1000485F: 3B C5              cmp         eax,ebp
  10004861: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10004865: 75 0F              jne         10004876
  10004867: 5F                 pop         edi
  10004868: 5E                 pop         esi
  10004869: 5D                 pop         ebp
  1000486A: B8 1A 00 00 00     mov         eax,1Ah
  1000486F: 5B                 pop         ebx
  10004870: 83 C4 1C           add         esp,1Ch
  10004873: C2 04 00           ret         4
  10004876: 8B 6F 04           mov         ebp,dword ptr [edi+4]
  10004879: 8B CF              mov         ecx,edi
  1000487B: F7 DD              neg         ebp
  1000487D: 1B ED              sbb         ebp,ebp
  1000487F: 83 E5 04           and         ebp,4
  10004882: 45                 inc         ebp
  10004883: 89 6C 24 24        mov         dword ptr [esp+24h],ebp
  10004887: E8 84 F1 FF FF     call        10003A10
  1000488C: 84 C0              test        al,al
  1000488E: 75 0F              jne         1000489F
  10004890: 5F                 pop         edi
  10004891: 5E                 pop         esi
  10004892: 5D                 pop         ebp
  10004893: B8 03 00 00 00     mov         eax,3
  10004898: 5B                 pop         ebx
  10004899: 83 C4 1C           add         esp,1Ch
  1000489C: C2 04 00           ret         4
  1000489F: 55                 push        ebp
  100048A0: 6A 00              push        0
  100048A2: FF 54 24 38        call        dword ptr [esp+38h]
  100048A6: 33 ED              xor         ebp,ebp
  100048A8: 85 F6              test        esi,esi
  100048AA: 0F 86 D7 00 00 00  jbe         10004987
  100048B0: 8D 45 10           lea         eax,[ebp+10h]
  100048B3: 3B C6              cmp         eax,esi
  100048B5: 77 07              ja          100048BE
  100048B7: B8 10 00 00 00     mov         eax,10h
  100048BC: EB 04              jmp         100048C2
  100048BE: 8B C6              mov         eax,esi
  100048C0: 2B C5              sub         eax,ebp
  100048C2: 66 81 7C 24 20 08  cmp         word ptr [esp+20h],408h
            04
  100048C9: 74 17              je          100048E2
  100048CB: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  100048CF: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  100048D3: 6A 00              push        0
  100048D5: 51                 push        ecx
  100048D6: 52                 push        edx
  100048D7: 50                 push        eax
  100048D8: 55                 push        ebp
  100048D9: 8B CF              mov         ecx,edi
  100048DB: E8 B0 F1 FF FF     call        10003A90
  100048E0: 8A D8              mov         bl,al
  100048E2: 84 DB              test        bl,bl
  100048E4: 0F 84 95 00 00 00  je          1000497F
  100048EA: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  100048EE: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  100048F2: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  100048F5: 50                 push        eax
  100048F6: C1 EE 0B           shr         esi,0Bh
  100048F9: 56                 push        esi
  100048FA: 8D 57 08           lea         edx,[edi+8]
  100048FD: 55                 push        ebp
  100048FE: 52                 push        edx
  100048FF: E8 BC D0 FF FF     call        100019C0
  10004904: 8A D8              mov         bl,al
  10004906: 8B 47 46           mov         eax,dword ptr [edi+46h]
  10004909: 33 C9              xor         ecx,ecx
  1000490B: 8A 68 3D           mov         ch,byte ptr [eax+3Dh]
  1000490E: 8A 48 3E           mov         cl,byte ptr [eax+3Eh]
  10004911: 8B C1              mov         eax,ecx
  10004913: 66 85 C0           test        ax,ax
  10004916: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1000491A: 75 04              jne         10004920
  1000491C: 84 DB              test        bl,bl
  1000491E: 75 1C              jne         1000493C
  10004920: 66 3D 08 04        cmp         ax,408h
  10004924: 75 0E              jne         10004934
  10004926: 6A 32              push        32h
  10004928: 2B EE              sub         ebp,esi
  1000492A: B3 01              mov         bl,1
  1000492C: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10004932: EB 30              jmp         10004964
  10004934: C7 44 24 10 0F 00  mov         dword ptr [esp+10h],0Fh
            00 00
  1000493C: 8B 54 24 30        mov         edx,dword ptr [esp+30h]
  10004940: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10004944: 52                 push        edx
  10004945: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10004949: 8D 4C 24 2C        lea         ecx,[esp+2Ch]
  1000494D: 50                 push        eax
  1000494E: 51                 push        ecx
  1000494F: 52                 push        edx
  10004950: 55                 push        ebp
  10004951: 8B CF              mov         ecx,edi
  10004953: E8 78 FA FF FF     call        100043D0
  10004958: 84 C0              test        al,al
  1000495A: 74 19              je          10004975
  1000495C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10004960: 85 C0              test        eax,eax
  10004962: 75 23              jne         10004987
  10004964: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004968: 03 EE              add         ebp,esi
  1000496A: 3B E8              cmp         ebp,eax
  1000496C: 73 19              jae         10004987
  1000496E: 8B F0              mov         esi,eax
  10004970: E9 3B FF FF FF     jmp         100048B0
  10004975: C7 44 24 10 08 00  mov         dword ptr [esp+10h],8
            00 00
  1000497D: EB 08              jmp         10004987
  1000497F: C7 44 24 10 16 00  mov         dword ptr [esp+10h],16h
            00 00
  10004987: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000498B: 68 00 C0 00 00     push        0C000h
  10004990: 68 00 80 00 00     push        8000h
  10004995: 50                 push        eax
  10004996: FF 15 30 91 01 10  call        dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  1000499C: 8B CF              mov         ecx,edi
  1000499E: E8 8D F0 FF FF     call        10003A30
  100049A3: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100049A7: 5F                 pop         edi
  100049A8: 5E                 pop         esi
  100049A9: 5D                 pop         ebp
  100049AA: 5B                 pop         ebx
  100049AB: 83 C4 1C           add         esp,1Ch
  100049AE: C2 04 00           ret         4
  100049B1: 90                 nop
  100049B2: 90                 nop
  100049B3: 90                 nop
  100049B4: 90                 nop
  100049B5: 90                 nop
  100049B6: 90                 nop
  100049B7: 90                 nop
  100049B8: 90                 nop
  100049B9: 90                 nop
  100049BA: 90                 nop
  100049BB: 90                 nop
  100049BC: 90                 nop
  100049BD: 90                 nop
  100049BE: 90                 nop
  100049BF: 90                 nop
  100049C0: 83 EC 18           sub         esp,18h
  100049C3: 53                 push        ebx
  100049C4: 55                 push        ebp
  100049C5: 56                 push        esi
  100049C6: 57                 push        edi
  100049C7: 8B F9              mov         edi,ecx
  100049C9: 33 F6              xor         esi,esi
  100049CB: BD 03 00 00 00     mov         ebp,3
  100049D0: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  100049D3: E8 B8 07 00 00     call        10005190
  100049D8: 83 F8 02           cmp         eax,2
  100049DB: 0F 85 9E 00 00 00  jne         10004A7F
  100049E1: 89 44 24 10        mov         dword ptr [esp+10h],eax
  100049E5: 33 C0              xor         eax,eax
  100049E7: 89 44 24 14        mov         dword ptr [esp+14h],eax
  100049EB: 8B 5C 24 2C        mov         ebx,dword ptr [esp+2Ch]
  100049EF: 89 44 24 18        mov         dword ptr [esp+18h],eax
  100049F3: 8D 6F 08           lea         ebp,[edi+8]
  100049F6: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  100049FA: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100049FE: 66 89 44 24 24     mov         word ptr [esp+24h],ax
  10004A03: 88 44 24 26        mov         byte ptr [esp+26h],al
  10004A07: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10004A0B: 81 E1 FF 00 00 00  and         ecx,0FFh
  10004A11: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  10004A15: DB 44 24 2C        fild        dword ptr [esp+2Ch]
  10004A19: DC 0D 70 95 01 10  fmul        qword ptr ds:[10019570h]
  10004A1F: DC 0D 68 95 01 10  fmul        qword ptr ds:[10019568h]
  10004A25: E8 B6 33 00 00     call        10007DE0
  10004A2A: 8B F0              mov         esi,eax
  10004A2C: 6A 02              push        2
  10004A2E: 56                 push        esi
  10004A2F: FF D3              call        ebx
  10004A31: 68 F4 01 00 00     push        1F4h
  10004A36: FF 15 34 91 01 10  call        dword ptr ds:[10019134h]    ; KERNEL32.dll!Sleep
  10004A3C: 8B 4F 46           mov         ecx,dword ptr [edi+46h]
  10004A3F: 8D 54 24 14        lea         edx,[esp+14h]
  10004A43: 52                 push        edx
  10004A44: 55                 push        ebp
  10004A45: E8 E6 CF FF FF     call        10001A30
  10004A4A: 8A 44 24 16        mov         al,byte ptr [esp+16h]
  10004A4E: 24 0F              and         al,0Fh
  10004A50: 3C 02              cmp         al,2
  10004A52: 75 0C              jne         10004A60
  10004A54: 8A 4C 24 23        mov         cl,byte ptr [esp+23h]
  10004A58: 80 E1 80           and         cl,80h
  10004A5B: 80 F9 80           cmp         cl,80h
  10004A5E: 74 A7              je          10004A07
  10004A60: 83 FE 64           cmp         esi,64h
  10004A63: 77 0E              ja          10004A73
  10004A65: 8B 6C 24 10        mov         ebp,dword ptr [esp+10h]
  10004A69: 55                 push        ebp
  10004A6A: 56                 push        esi
  10004A6B: FF D3              call        ebx
  10004A6D: 46                 inc         esi
  10004A6E: 83 FE 64           cmp         esi,64h
  10004A71: 76 F6              jbe         10004A69
  10004A73: 5F                 pop         edi
  10004A74: 5E                 pop         esi
  10004A75: 5D                 pop         ebp
  10004A76: 33 C0              xor         eax,eax
  10004A78: 5B                 pop         ebx
  10004A79: 83 C4 18           add         esp,18h
  10004A7C: C2 04 00           ret         4
  10004A7F: 8B 5C 24 2C        mov         ebx,dword ptr [esp+2Ch]
  10004A83: 8B 17              mov         edx,dword ptr [edi]
  10004A85: 6A 03              push        3
  10004A87: 53                 push        ebx
  10004A88: 8B CF              mov         ecx,edi
  10004A8A: FF 52 30           call        dword ptr [edx+30h]
  10004A8D: EB DA              jmp         10004A69
  10004A8F: 90                 nop
  10004A90: B8 30 80 00 00     mov         eax,8030h
  10004A95: E8 C6 32 00 00     call        10007D60
  10004A9A: 53                 push        ebx
  10004A9B: 55                 push        ebp
  10004A9C: 33 ED              xor         ebp,ebp
  10004A9E: 56                 push        esi
  10004A9F: 8B D9              mov         ebx,ecx
  10004AA1: 89 6C 24 10        mov         dword ptr [esp+10h],ebp
  10004AA5: E8 A6 EF FF FF     call        10003A50
  10004AAA: 8B F0              mov         esi,eax
  10004AAC: 8D 4C 24 2C        lea         ecx,[esp+2Ch]
  10004AB0: 89 74 24 20        mov         dword ptr [esp+20h],esi
  10004AB4: 89 6C 24 1C        mov         dword ptr [esp+1Ch],ebp
  10004AB8: 89 6C 24 24        mov         dword ptr [esp+24h],ebp
  10004ABC: E8 BF 26 00 00     call        10007180
  10004AC1: 6A 40              push        40h
  10004AC3: 68 00 30 00 00     push        3000h
  10004AC8: 68 00 80 00 00     push        8000h
  10004ACD: 55                 push        ebp
  10004ACE: 89 44 24 28        mov         dword ptr [esp+28h],eax
  10004AD2: FF 15 2C 91 01 10  call        dword ptr ds:[1001912Ch]    ; KERNEL32.dll!VirtualAlloc
  10004AD8: 3B C5              cmp         eax,ebp
  10004ADA: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10004ADE: 75 11              jne         10004AF1
  10004AE0: 5E                 pop         esi
  10004AE1: 5D                 pop         ebp
  10004AE2: B8 1A 00 00 00     mov         eax,1Ah
  10004AE7: 5B                 pop         ebx
  10004AE8: 81 C4 30 80 00 00  add         esp,8030h
  10004AEE: C2 04 00           ret         4
  10004AF1: 8B CB              mov         ecx,ebx
  10004AF3: E8 18 EF FF FF     call        10003A10
  10004AF8: 84 C0              test        al,al
  10004AFA: 75 11              jne         10004B0D
  10004AFC: 5E                 pop         esi
  10004AFD: 5D                 pop         ebp
  10004AFE: B8 03 00 00 00     mov         eax,3
  10004B03: 5B                 pop         ebx
  10004B04: 81 C4 30 80 00 00  add         esp,8030h
  10004B0A: C2 04 00           ret         4
  10004B0D: 3B F5              cmp         esi,ebp
  10004B0F: 57                 push        edi
  10004B10: 89 6C 24 28        mov         dword ptr [esp+28h],ebp
  10004B14: 0F 86 EA 00 00 00  jbe         10004C04
  10004B1A: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  10004B1E: B9 00 20 00 00     mov         ecx,2000h
  10004B23: 83 C8 FF           or          eax,0FFFFFFFFh
  10004B26: F3 AB              rep stos    dword ptr es:[edi]
  10004B28: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10004B2C: B9 00 20 00 00     mov         ecx,2000h
  10004B31: 83 C8 FF           or          eax,0FFFFFFFFh
  10004B34: F3 AB              rep stos    dword ptr es:[edi]
  10004B36: 8D 45 10           lea         eax,[ebp+10h]
  10004B39: 3B C6              cmp         eax,esi
  10004B3B: 77 07              ja          10004B44
  10004B3D: B8 10 00 00 00     mov         eax,10h
  10004B42: EB 04              jmp         10004B48
  10004B44: 8B C6              mov         eax,esi
  10004B46: 2B C5              sub         eax,ebp
  10004B48: 8D 4C 24 13        lea         ecx,[esp+13h]
  10004B4C: 8D 54 24 20        lea         edx,[esp+20h]
  10004B50: 51                 push        ecx
  10004B51: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10004B55: 52                 push        edx
  10004B56: 51                 push        ecx
  10004B57: 50                 push        eax
  10004B58: 55                 push        ebp
  10004B59: 8B CB              mov         ecx,ebx
  10004B5B: C6 44 24 27 00     mov         byte ptr [esp+27h],0
  10004B60: E8 2B EF FF FF     call        10003A90
  10004B65: 84 C0              test        al,al
  10004B67: 0F 84 8F 00 00 00  je          10004BFC
  10004B6D: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10004B71: 8A 44 24 13        mov         al,byte ptr [esp+13h]
  10004B75: C1 EF 0B           shr         edi,0Bh
  10004B78: 84 C0              test        al,al
  10004B7A: 89 7C 24 2C        mov         dword ptr [esp+2Ch],edi
  10004B7E: 75 43              jne         10004BC3
  10004B80: 8B 54 24 1C        mov         edx,dword ptr [esp+1Ch]
  10004B84: 8B 4B 46           mov         ecx,dword ptr [ebx+46h]
  10004B87: 52                 push        edx
  10004B88: 57                 push        edi
  10004B89: 8D 43 08           lea         eax,[ebx+8]
  10004B8C: 55                 push        ebp
  10004B8D: 50                 push        eax
  10004B8E: E8 BD CD FF FF     call        10001950
  10004B93: 84 C0              test        al,al
  10004B95: 75 0A              jne         10004BA1
  10004B97: C7 44 24 14 10 00  mov         dword ptr [esp+14h],10h
            00 00
  10004B9F: EB 22              jmp         10004BC3
  10004BA1: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  10004BA5: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  10004BA9: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  10004BAD: 33 D2              xor         edx,edx
  10004BAF: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  10004BB1: 74 08              je          10004BBB
  10004BB3: C7 44 24 14 14 00  mov         dword ptr [esp+14h],14h
            00 00
  10004BBB: 8B 7C 24 2C        mov         edi,dword ptr [esp+2Ch]
  10004BBF: 8B 74 24 24        mov         esi,dword ptr [esp+24h]
  10004BC3: 8B 84 24 44 80 00  mov         eax,dword ptr [esp+00008044h]
            00
  10004BCA: 8D 4C 24 28        lea         ecx,[esp+28h]
  10004BCE: 50                 push        eax
  10004BCF: 6A 04              push        4
  10004BD1: 51                 push        ecx
  10004BD2: 56                 push        esi
  10004BD3: 55                 push        ebp
  10004BD4: 8B CB              mov         ecx,ebx
  10004BD6: E8 F5 F7 FF FF     call        100043D0
  10004BDB: 84 C0              test        al,al
  10004BDD: 74 13              je          10004BF2
  10004BDF: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004BE3: 85 C0              test        eax,eax
  10004BE5: 75 1D              jne         10004C04
  10004BE7: 03 EF              add         ebp,edi
  10004BE9: 3B EE              cmp         ebp,esi
  10004BEB: 73 17              jae         10004C04
  10004BED: E9 28 FF FF FF     jmp         10004B1A
  10004BF2: C7 44 24 14 08 00  mov         dword ptr [esp+14h],8
            00 00
  10004BFA: EB 08              jmp         10004C04
  10004BFC: C7 44 24 14 16 00  mov         dword ptr [esp+14h],16h
            00 00
  10004C04: FF 15 28 91 01 10  call        dword ptr ds:[10019128h]    ; KERNEL32.dll!GetLastError
  10004C0A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10004C0E: 68 00 C0 00 00     push        0C000h
  10004C13: 68 00 80 00 00     push        8000h
  10004C18: 52                 push        edx
  10004C19: FF 15 30 91 01 10  call        dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  10004C1F: 8B CB              mov         ecx,ebx
  10004C21: E8 0A EE FF FF     call        10003A30
  10004C26: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004C2A: 5F                 pop         edi
  10004C2B: 5E                 pop         esi
  10004C2C: 5D                 pop         ebp
  10004C2D: 5B                 pop         ebx
  10004C2E: 81 C4 30 80 00 00  add         esp,8030h
  10004C34: C2 04 00           ret         4
  10004C37: 90                 nop
  10004C38: 90                 nop
  10004C39: 90                 nop
  10004C3A: 90                 nop
  10004C3B: 90                 nop
  10004C3C: 90                 nop
  10004C3D: 90                 nop
  10004C3E: 90                 nop
  10004C3F: 90                 nop
  10004C40: 6A FF              push        0FFFFFFFFh
  10004C42: 68 18 80 01 10     push        10018018h
  10004C47: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10004C4D: 50                 push        eax
  10004C4E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10004C55: 83 EC 50           sub         esp,50h
  10004C58: 53                 push        ebx
  10004C59: 55                 push        ebp
  10004C5A: 56                 push        esi
  10004C5B: 57                 push        edi
  10004C5C: 33 ED              xor         ebp,ebp
  10004C5E: 8B F1              mov         esi,ecx
  10004C60: 6A 10              push        10h
  10004C62: 55                 push        ebp
  10004C63: 89 74 24 34        mov         dword ptr [esp+34h],esi
  10004C67: FF 54 24 7C        call        dword ptr [esp+7Ch]
  10004C6B: 84 C0              test        al,al
  10004C6D: 75 0A              jne         10004C79
  10004C6F: B8 08 00 00 00     mov         eax,8
  10004C74: E9 9C 03 00 00     jmp         10005015
  10004C79: 8B 06              mov         eax,dword ptr [esi]
  10004C7B: 8B CE              mov         ecx,esi
  10004C7D: FF 50 34           call        dword ptr [eax+34h]
  10004C80: 3B C5              cmp         eax,ebp
  10004C82: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10004C86: 0F 85 89 03 00 00  jne         10005015
  10004C8C: 8B 16              mov         edx,dword ptr [esi]
  10004C8E: B9 06 00 00 00     mov         ecx,6
  10004C93: 33 C0              xor         eax,eax
  10004C95: 8D 7C 24 48        lea         edi,[esp+48h]
  10004C99: F3 AB              rep stos    dword ptr es:[edi]
  10004C9B: 8D 44 24 48        lea         eax,[esp+48h]
  10004C9F: 8D 7E 08           lea         edi,[esi+8]
  10004CA2: 50                 push        eax
  10004CA3: 57                 push        edi
  10004CA4: 8B CE              mov         ecx,esi
  10004CA6: FF 52 4C           call        dword ptr [edx+4Ch]
  10004CA9: 84 C0              test        al,al
  10004CAB: 75 0A              jne         10004CB7
  10004CAD: B8 07 00 00 00     mov         eax,7
  10004CB2: E9 5E 03 00 00     jmp         10005015
  10004CB7: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  10004CBB: 8D 41 F0           lea         eax,[ecx-10h]
  10004CBE: 83 F8 0B           cmp         eax,0Bh
  10004CC1: 0F 87 49 03 00 00  ja          10005010
  10004CC7: 33 D2              xor         edx,edx
  10004CC9: 8A 90 38 50 00 10  mov         dl,byte ptr [eax+10005038h]
  10004CCF: FF 24 95 2C 50 00  jmp         dword ptr [edx*4+1000502Ch]
            10
  10004CD6: 83 7C 24 4C 02     cmp         dword ptr [esp+4Ch],2
  10004CDB: 0F 85 2F 03 00 00  jne         10005010
  10004CE1: 80 7C 24 5F 02     cmp         byte ptr [esp+5Fh],2
  10004CE6: 75 0A              jne         10004CF2
  10004CE8: B8 23 00 00 00     mov         eax,23h
  10004CED: E9 23 03 00 00     jmp         10005015
  10004CF2: 8B 06              mov         eax,dword ptr [esi]
  10004CF4: 57                 push        edi
  10004CF5: 8B CE              mov         ecx,esi
  10004CF7: FF 50 38           call        dword ptr [eax+38h]
  10004CFA: 84 C0              test        al,al
  10004CFC: 74 0A              je          10004D08
  10004CFE: B8 22 00 00 00     mov         eax,22h
  10004D03: E9 0D 03 00 00     jmp         10005015
  10004D08: 8B 5C 24 70        mov         ebx,dword ptr [esp+70h]
  10004D0C: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004D10: 53                 push        ebx
  10004D11: E8 ED D0 00 00     call        10011E03
  10004D16: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10004D1A: 89 6C 24 68        mov         dword ptr [esp+68h],ebp
  10004D1E: 8B 41 F8           mov         eax,dword ptr [ecx-8]
  10004D21: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004D25: 50                 push        eax
  10004D26: E8 CE D1 00 00     call        10011EF9
  10004D2B: 50                 push        eax
  10004D2C: E8 5F 24 00 00     call        10007190
  10004D31: 83 C4 04           add         esp,4
  10004D34: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004D38: 6A FF              push        0FFFFFFFFh
  10004D3A: E8 09 D2 00 00     call        10011F48
  10004D3F: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10004D43: 8D 54 24 40        lea         edx,[esp+40h]
  10004D47: 55                 push        ebp
  10004D48: 8D 44 24 3C        lea         eax,[esp+3Ch]
  10004D4C: 52                 push        edx
  10004D4D: 50                 push        eax
  10004D4E: 51                 push        ecx
  10004D4F: FF 15 F8 91 01 10  call        dword ptr ds:[100191F8h]    ; KERNEL32.dll!GetDiskFreeSpaceExA
  10004D55: 8B 54 24 3C        mov         edx,dword ptr [esp+3Ch]
  10004D59: 8B 44 24 38        mov         eax,dword ptr [esp+38h]
  10004D5D: 8B 7C 24 58        mov         edi,dword ptr [esp+58h]
  10004D61: 55                 push        ebp
  10004D62: 68 00 08 00 00     push        800h
  10004D67: 52                 push        edx
  10004D68: 50                 push        eax
  10004D69: 33 F6              xor         esi,esi
  10004D6B: E8 E0 31 00 00     call        10007F50
  10004D70: 3B D6              cmp         edx,esi
  10004D72: 7F 21              jg          10004D95
  10004D74: 7C 04              jl          10004D7A
  10004D76: 3B C7              cmp         eax,edi
  10004D78: 73 1B              jae         10004D95
  10004D7A: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004D7E: C7 44 24 68 FF FF  mov         dword ptr [esp+68h],0FFFFFFFFh
            FF FF
  10004D86: E8 4E D0 00 00     call        10011DD9
  10004D8B: B8 04 00 00 00     mov         eax,4
  10004D90: E9 80 02 00 00     jmp         10005015
  10004D95: 6A 10              push        10h
  10004D97: 6A 64              push        64h
  10004D99: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  10004D9D: 89 6C 24 30        mov         dword ptr [esp+30h],ebp
  10004DA1: 89 6C 24 38        mov         dword ptr [esp+38h],ebp
  10004DA5: 89 6C 24 24        mov         dword ptr [esp+24h],ebp
  10004DA9: C7 44 24 2C 01 00  mov         dword ptr [esp+2Ch],1
            00 00
  10004DB1: FF 54 24 7C        call        dword ptr [esp+7Ch]
  10004DB5: 84 C0              test        al,al
  10004DB7: 75 1B              jne         10004DD4
  10004DB9: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004DBD: C7 44 24 68 FF FF  mov         dword ptr [esp+68h],0FFFFFFFFh
            FF FF
  10004DC5: E8 0F D0 00 00     call        10011DD9
  10004DCA: B8 08 00 00 00     mov         eax,8
  10004DCF: E9 41 02 00 00     jmp         10005015
  10004DD4: 55                 push        ebp
  10004DD5: 68 00 08 00 00     push        800h
  10004DDA: 56                 push        esi
  10004DDB: 57                 push        edi
  10004DDC: E8 2F 31 00 00     call        10007F10
  10004DE1: 3B D5              cmp         edx,ebp
  10004DE3: 7C 1F              jl          10004E04
  10004DE5: 7F 07              jg          10004DEE
  10004DE7: 3D 00 00 00 80     cmp         eax,80000000h
  10004DEC: 72 16              jb          10004E04
  10004DEE: 55                 push        ebp
  10004DEF: 53                 push        ebx
  10004DF0: 8D 4C 24 18        lea         ecx,[esp+18h]
  10004DF4: 68 4C E2 01 10     push        1001E24Ch    ; "%s%03d"
  10004DF9: 51                 push        ecx
  10004DFA: E8 7C C9 00 00     call        1001177B
  10004DFF: 83 C4 10           add         esp,10h
  10004E02: EB 0A              jmp         10004E0E
  10004E04: 53                 push        ebx
  10004E05: 8D 4C 24 14        lea         ecx,[esp+14h]
  10004E09: E8 C4 D0 00 00     call        10011ED2
  10004E0E: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10004E12: 55                 push        ebp
  10004E13: 68 80 00 00 28     push        28000080h
  10004E18: 6A 02              push        2
  10004E1A: 55                 push        ebp
  10004E1B: 55                 push        ebp
  10004E1C: 68 00 00 00 40     push        40000000h
  10004E21: 52                 push        edx
  10004E22: FF 15 18 91 01 10  call        dword ptr ds:[10019118h]    ; KERNEL32.dll!CreateFileA
  10004E28: 8B F0              mov         esi,eax
  10004E2A: 83 FE FF           cmp         esi,0FFFFFFFFh
  10004E2D: 75 17              jne         10004E46
  10004E2F: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004E33: 89 44 24 68        mov         dword ptr [esp+68h],eax
  10004E37: E8 9D CF 00 00     call        10011DD9
  10004E3C: B8 20 00 00 00     mov         eax,20h
  10004E41: E9 CF 01 00 00     jmp         10005015
  10004E46: 6A 40              push        40h
  10004E48: 68 00 30 00 00     push        3000h
  10004E4D: 68 00 80 00 00     push        8000h
  10004E52: 55                 push        ebp
  10004E53: FF 15 2C 91 01 10  call        dword ptr ds:[1001912Ch]    ; KERNEL32.dll!VirtualAlloc
  10004E59: 8B D8              mov         ebx,eax
  10004E5B: 3B DD              cmp         ebx,ebp
  10004E5D: 89 5C 24 20        mov         dword ptr [esp+20h],ebx
  10004E61: 75 22              jne         10004E85
  10004E63: 56                 push        esi
  10004E64: FF 15 1C 91 01 10  call        dword ptr ds:[1001911Ch]    ; KERNEL32.dll!CloseHandle
  10004E6A: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004E6E: C7 44 24 68 FF FF  mov         dword ptr [esp+68h],0FFFFFFFFh
            FF FF
  10004E76: E8 5E CF 00 00     call        10011DD9
  10004E7B: B8 1A 00 00 00     mov         eax,1Ah
  10004E80: E9 90 01 00 00     jmp         10005015
  10004E85: B9 00 20 00 00     mov         ecx,2000h
  10004E8A: 33 C0              xor         eax,eax
  10004E8C: 8B FB              mov         edi,ebx
  10004E8E: F3 AB              rep stos    dword ptr es:[edi]
  10004E90: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  10004E94: 3B FD              cmp         edi,ebp
  10004E96: 0F 86 37 01 00 00  jbe         10004FD3
  10004E9C: EB 04              jmp         10004EA2
  10004E9E: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  10004EA2: 8D 45 10           lea         eax,[ebp+10h]
  10004EA5: 3B C7              cmp         eax,edi
  10004EA7: 89 44 24 34        mov         dword ptr [esp+34h],eax
  10004EAB: 77 07              ja          10004EB4
  10004EAD: BF 10 00 00 00     mov         edi,10h
  10004EB2: EB 02              jmp         10004EB6
  10004EB4: 2B FD              sub         edi,ebp
  10004EB6: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10004EBA: 8B DF              mov         ebx,edi
  10004EBC: C1 E3 0B           shl         ebx,0Bh
  10004EBF: 8D 0C 03           lea         ecx,[ebx+eax]
  10004EC2: 81 F9 00 00 00 80  cmp         ecx,80000000h
  10004EC8: 76 69              jbe         10004F33
  10004ECA: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10004ECE: 8D 14 2F           lea         edx,[edi+ebp]
  10004ED1: 3B D0              cmp         edx,eax
  10004ED3: 77 5E              ja          10004F33
  10004ED5: 56                 push        esi
  10004ED6: C7 44 24 20 00 00  mov         dword ptr [esp+20h],0
            00 00
  10004EDE: FF 15 1C 91 01 10  call        dword ptr ds:[1001911Ch]    ; KERNEL32.dll!CloseHandle
  10004EE4: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10004EE8: 8B C1              mov         eax,ecx
  10004EEA: 41                 inc         ecx
  10004EEB: 50                 push        eax
  10004EEC: 8B 44 24 74        mov         eax,dword ptr [esp+74h]
  10004EF0: 89 4C 24 28        mov         dword ptr [esp+28h],ecx
  10004EF4: 50                 push        eax
  10004EF5: 8D 4C 24 18        lea         ecx,[esp+18h]
  10004EF9: 68 4C E2 01 10     push        1001E24Ch    ; "%s%03d"
  10004EFE: 51                 push        ecx
  10004EFF: E8 77 C8 00 00     call        1001177B
  10004F04: 8B 54 24 20        mov         edx,dword ptr [esp+20h]
  10004F08: 83 C4 10           add         esp,10h
  10004F0B: 6A 00              push        0
  10004F0D: 68 80 00 00 28     push        28000080h
  10004F12: 6A 02              push        2
  10004F14: 6A 00              push        0
  10004F16: 6A 00              push        0
  10004F18: 68 00 00 00 40     push        40000000h
  10004F1D: 52                 push        edx
  10004F1E: FF 15 18 91 01 10  call        dword ptr ds:[10019118h]    ; KERNEL32.dll!CreateFileA
  10004F24: 8B F0              mov         esi,eax
  10004F26: 83 FE FF           cmp         esi,0FFFFFFFFh
  10004F29: 75 08              jne         10004F33
  10004F2B: C7 44 24 14 20 00  mov         dword ptr [esp+14h],20h
            00 00
  10004F33: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10004F37: 8B 54 24 20        mov         edx,dword ptr [esp+20h]
  10004F3B: 52                 push        edx
  10004F3C: 57                 push        edi
  10004F3D: 8B 48 46           mov         ecx,dword ptr [eax+46h]
  10004F40: 83 C0 08           add         eax,8
  10004F43: 55                 push        ebp
  10004F44: 50                 push        eax
  10004F45: E8 06 CA FF FF     call        10001950
  10004F4A: 84 C0              test        al,al
  10004F4C: 74 59              je          10004FA7
  10004F4E: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  10004F52: 8D 44 24 28        lea         eax,[esp+28h]
  10004F56: 6A 00              push        0
  10004F58: 50                 push        eax
  10004F59: 53                 push        ebx
  10004F5A: 51                 push        ecx
  10004F5B: 56                 push        esi
  10004F5C: FF 15 20 91 01 10  call        dword ptr ds:[10019120h]    ; KERNEL32.dll!WriteFile
  10004F62: 85 C0              test        eax,eax
  10004F64: 74 10              je          10004F76
  10004F66: 8B 54 24 28        mov         edx,dword ptr [esp+28h]
  10004F6A: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10004F6E: 03 C2              add         eax,edx
  10004F70: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10004F74: EB 08              jmp         10004F7E
  10004F76: C7 44 24 14 17 00  mov         dword ptr [esp+14h],17h
            00 00
  10004F7E: 8B 44 24 74        mov         eax,dword ptr [esp+74h]
  10004F82: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10004F86: 50                 push        eax
  10004F87: 8D 4C 24 34        lea         ecx,[esp+34h]
  10004F8B: 6A 11              push        11h
  10004F8D: 51                 push        ecx
  10004F8E: 8B 4C 24 38        mov         ecx,dword ptr [esp+38h]
  10004F92: 52                 push        edx
  10004F93: 55                 push        ebp
  10004F94: E8 37 F4 FF FF     call        100043D0
  10004F99: 84 C0              test        al,al
  10004F9B: 75 12              jne         10004FAF
  10004F9D: C7 44 24 14 08 00  mov         dword ptr [esp+14h],8
            00 00
  10004FA5: EB 08              jmp         10004FAF
  10004FA7: C7 44 24 14 10 00  mov         dword ptr [esp+14h],10h
            00 00
  10004FAF: FF 15 28 91 01 10  call        dword ptr ds:[10019128h]    ; KERNEL32.dll!GetLastError
  10004FB5: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004FB9: 85 C0              test        eax,eax
  10004FBB: 75 10              jne         10004FCD
  10004FBD: 8B 6C 24 34        mov         ebp,dword ptr [esp+34h]
  10004FC1: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10004FC5: 3B E8              cmp         ebp,eax
  10004FC7: 0F 82 D1 FE FF FF  jb          10004E9E
  10004FCD: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  10004FD1: 33 ED              xor         ebp,ebp
  10004FD3: 56                 push        esi
  10004FD4: FF 15 1C 91 01 10  call        dword ptr ds:[1001911Ch]    ; KERNEL32.dll!CloseHandle
  10004FDA: 68 00 C0 00 00     push        0C000h
  10004FDF: 68 00 80 00 00     push        8000h
  10004FE4: 53                 push        ebx
  10004FE5: FF 15 30 91 01 10  call        dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  10004FEB: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10004FEF: 3B F5              cmp         esi,ebp
  10004FF1: 75 08              jne         10004FFB
  10004FF3: 6A 0F              push        0Fh
  10004FF5: 6A 64              push        64h
  10004FF7: FF 54 24 7C        call        dword ptr [esp+7Ch]
  10004FFB: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004FFF: C7 44 24 68 FF FF  mov         dword ptr [esp+68h],0FFFFFFFFh
            FF FF
  10005007: E8 CD CD 00 00     call        10011DD9
  1000500C: 8B C6              mov         eax,esi
  1000500E: EB 05              jmp         10005015
  10005010: B8 21 00 00 00     mov         eax,21h
  10005015: 8B 4C 24 60        mov         ecx,dword ptr [esp+60h]
  10005019: 5F                 pop         edi
  1000501A: 5E                 pop         esi
  1000501B: 5D                 pop         ebp
  1000501C: 5B                 pop         ebx
  1000501D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005024: 83 C4 5C           add         esp,5Ch
  10005027: C2 08 00           ret         8
  1000502A: 8B FF              mov         edi,edi
  1000502C: E1 4C              loope       1000507A
  1000502E: 00 10              add         byte ptr [eax],dl
  10005030: D6
  10005031: 4C                 dec         esp
  10005032: 00 10              add         byte ptr [eax],dl
  10005034: 10 50 00           adc         byte ptr [eax],dl
  10005037: 10 00              adc         byte ptr [eax],al
  10005039: 02 02              add         al,byte ptr [edx]
  1000503B: 02 01              add         al,byte ptr [ecx]
  1000503D: 02 02              add         al,byte ptr [edx]
  1000503F: 02 02              add         al,byte ptr [edx]
  10005041: 02 01              add         al,byte ptr [ecx]
  10005043: 01 90 90 90 90 90  add         dword ptr [eax+90909090h],edx
  10005049: 90                 nop
  1000504A: 90                 nop
  1000504B: 90                 nop
  1000504C: 90                 nop
  1000504D: 90                 nop
  1000504E: 90                 nop
  1000504F: 90                 nop
  10005050: 81 EC 94 00 00 00  sub         esp,94h
  10005056: 53                 push        ebx
  10005057: 8B D9              mov         ebx,ecx
  10005059: C7 03 A0 96 01 10  mov         dword ptr [ebx],100196A0h    ; "0Q"
  1000505F: A1 7C 19 02 10     mov         eax,dword ptr ds:[1002197Ch]
  10005064: 85 C0              test        eax,eax
  10005066: 0F 85 AE 00 00 00  jne         1000511A
  1000506C: 57                 push        edi
  1000506D: B9 25 00 00 00     mov         ecx,25h
  10005072: 33 C0              xor         eax,eax
  10005074: 8D 7C 24 08        lea         edi,[esp+8]
  10005078: F3 AB              rep stos    dword ptr es:[edi]
  1000507A: 8D 44 24 08        lea         eax,[esp+8]
  1000507E: C6 05 78 19 02 10  mov         byte ptr ds:[10021978h],0
            00
  10005085: 50                 push        eax
  10005086: C7 44 24 0C 94 00  mov         dword ptr [esp+0Ch],94h
            00 00
  1000508E: FF 15 80 91 01 10  call        dword ptr ds:[10019180h]    ; KERNEL32.dll!GetVersionExA
  10005094: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10005098: 5F                 pop         edi
  10005099: 83 F8 02           cmp         eax,2
  1000509C: A3 70 19 02 10     mov         dword ptr ds:[10021970h],eax
  100050A1: 75 07              jne         100050AA
  100050A3: 68 90 E2 01 10     push        1001E290h    ; "PxNT2KCL.dll"
  100050A8: EB 05              jmp         100050AF
  100050AA: 68 80 E2 01 10     push        1001E280h    ; "PxWn9xCL.dll"
  100050AF: FF 15 08 92 01 10  call        dword ptr ds:[10019208h]    ; KERNEL32.dll!LoadLibraryA
  100050B5: 85 C0              test        eax,eax
  100050B7: A3 74 19 02 10     mov         dword ptr ds:[10021974h],eax
  100050BC: 74 62              je          10005120
  100050BE: 56                 push        esi
  100050BF: 8B 35 8C 91 01 10  mov         esi,dword ptr ds:[1001918Ch]    ; KERNEL32.dll!GetProcAddress
  100050C5: 68 70 E2 01 10     push        1001E270h    ; "executeCommand"
  100050CA: 50                 push        eax
  100050CB: FF D6              call        esi
  100050CD: 8B 0D 74 19 02 10  mov         ecx,dword ptr ds:[10021974h]
  100050D3: 68 60 E2 01 10     push        1001E260h    ; "initialization"
  100050D8: 51                 push        ecx
  100050D9: A3 6C 19 02 10     mov         dword ptr ds:[1002196Ch],eax
  100050DE: FF D6              call        esi
  100050E0: 8B 15 74 19 02 10  mov         edx,dword ptr ds:[10021974h]
  100050E6: 68 54 E2 01 10     push        1001E254h    ; "termination"
  100050EB: 52                 push        edx
  100050EC: A3 68 19 02 10     mov         dword ptr ds:[10021968h],eax
  100050F1: FF D6              call        esi
  100050F3: 8B 0D 6C 19 02 10  mov         ecx,dword ptr ds:[1002196Ch]
  100050F9: A3 64 19 02 10     mov         dword ptr ds:[10021964h],eax
  100050FE: 85 C9              test        ecx,ecx
  10005100: 5E                 pop         esi
  10005101: 74 1D              je          10005120
  10005103: 8B 0D 68 19 02 10  mov         ecx,dword ptr ds:[10021968h]
  10005109: 85 C9              test        ecx,ecx
  1000510B: 74 13              je          10005120
  1000510D: 85 C0              test        eax,eax
  1000510F: 74 0F              je          10005120
  10005111: FF D1              call        ecx
  10005113: C6 05 78 19 02 10  mov         byte ptr ds:[10021978h],1
            01
  1000511A: FF 05 7C 19 02 10  inc         dword ptr ds:[1002197Ch]
  10005120: 8B C3              mov         eax,ebx
  10005122: 5B                 pop         ebx
  10005123: 81 C4 94 00 00 00  add         esp,94h
  10005129: C3                 ret
  1000512A: 90                 nop
  1000512B: 90                 nop
  1000512C: 90                 nop
  1000512D: 90                 nop
  1000512E: 90                 nop
  1000512F: 90                 nop
  10005130: 56                 push        esi
  10005131: 8B F1              mov         esi,ecx
  10005133: E8 18 00 00 00     call        10005150
  10005138: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000513D: 74 09              je          10005148
  1000513F: 56                 push        esi
  10005140: E8 4F CA 00 00     call        10011B94
  10005145: 83 C4 04           add         esp,4
  10005148: 8B C6              mov         eax,esi
  1000514A: 5E                 pop         esi
  1000514B: C2 04 00           ret         4
  1000514E: 90                 nop
  1000514F: 90                 nop
  10005150: C7 01 A0 96 01 10  mov         dword ptr [ecx],100196A0h    ; "0Q"
  10005156: A1 7C 19 02 10     mov         eax,dword ptr ds:[1002197Ch]
  1000515B: 48                 dec         eax
  1000515C: A3 7C 19 02 10     mov         dword ptr ds:[1002197Ch],eax
  10005161: 75 12              jne         10005175
  10005163: FF 15 64 19 02 10  call        dword ptr ds:[10021964h]
  10005169: A1 74 19 02 10     mov         eax,dword ptr ds:[10021974h]
  1000516E: 50                 push        eax
  1000516F: FF 15 7C 91 01 10  call        dword ptr ds:[1001917Ch]    ; KERNEL32.dll!FreeLibrary
  10005175: C3                 ret
  10005176: 90                 nop
  10005177: 90                 nop
  10005178: 90                 nop
  10005179: 90                 nop
  1000517A: 90                 nop
  1000517B: 90                 nop
  1000517C: 90                 nop
  1000517D: 90                 nop
  1000517E: 90                 nop
  1000517F: 90                 nop
  10005180: A0 78 19 02 10     mov         al,byte ptr ds:[10021978h]
  10005185: C3                 ret
  10005186: 90                 nop
  10005187: 90                 nop
  10005188: 90                 nop
  10005189: 90                 nop
  1000518A: 90                 nop
  1000518B: 90                 nop
  1000518C: 90                 nop
  1000518D: 90                 nop
  1000518E: 90                 nop
  1000518F: 90                 nop
  10005190: A1 70 19 02 10     mov         eax,dword ptr ds:[10021970h]
  10005195: C3                 ret
  10005196: 90                 nop
  10005197: 90                 nop
  10005198: 90                 nop
  10005199: 90                 nop
  1000519A: 90                 nop
  1000519B: 90                 nop
  1000519C: 90                 nop
  1000519D: 90                 nop
  1000519E: 90                 nop
  1000519F: 90                 nop
  100051A0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100051A4: 50                 push        eax
  100051A5: FF 15 6C 19 02 10  call        dword ptr ds:[1002196Ch]
  100051AB: 83 C4 04           add         esp,4
  100051AE: C3                 ret
  100051AF: 90                 nop
  100051B0: B8 B0 96 01 10     mov         eax,100196B0h
  100051B5: C3                 ret
  100051B6: 90                 nop
  100051B7: 90                 nop
  100051B8: 90                 nop
  100051B9: 90                 nop
  100051BA: 90                 nop
  100051BB: 90                 nop
  100051BC: 90                 nop
  100051BD: 90                 nop
  100051BE: 90                 nop
  100051BF: 90                 nop
  100051C0: 51                 push        ecx
  100051C1: 53                 push        ebx
  100051C2: 33 DB              xor         ebx,ebx
  100051C4: 56                 push        esi
  100051C5: 8B F1              mov         esi,ecx
  100051C7: 53                 push        ebx
  100051C8: E8 D5 12 01 00     call        100164A2
  100051CD: 8A 44 24 0B        mov         al,byte ptr [esp+0Bh]
  100051D1: 89 9E C4 00 00 00  mov         dword ptr [esi+000000C4h],ebx
  100051D7: 88 86 C0 00 00 00  mov         byte ptr [esi+000000C0h],al
  100051DD: 89 9E C8 00 00 00  mov         dword ptr [esi+000000C8h],ebx
  100051E3: 89 9E CC 00 00 00  mov         dword ptr [esi+000000CCh],ebx
  100051E9: C7 06 D0 96 01 10  mov         dword ptr [esi],100196D0h
  100051EF: 88 9E D4 00 00 00  mov         byte ptr [esi+000000D4h],bl
  100051F5: C7 86 D5 00 00 00  mov         dword ptr [esi+000000D5h],0FFFFFFFFh
            FF FF FF FF
  100051FF: 89 9E D0 00 00 00  mov         dword ptr [esi+000000D0h],ebx
  10005205: 8B C6              mov         eax,esi
  10005207: 5E                 pop         esi
  10005208: 5B                 pop         ebx
  10005209: 59                 pop         ecx
  1000520A: C3                 ret
  1000520B: 90                 nop
  1000520C: 90                 nop
  1000520D: 90                 nop
  1000520E: 90                 nop
  1000520F: 90                 nop
  10005210: C2 04 00           ret         4
  10005213: 90                 nop
  10005214: 90                 nop
  10005215: 90                 nop
  10005216: 90                 nop
  10005217: 90                 nop
  10005218: 90                 nop
  10005219: 90                 nop
  1000521A: 90                 nop
  1000521B: 90                 nop
  1000521C: 90                 nop
  1000521D: 90                 nop
  1000521E: 90                 nop
  1000521F: 90                 nop
  10005220: 56                 push        esi
  10005221: 8B F1              mov         esi,ecx
  10005223: E8 18 00 00 00     call        10005240
  10005228: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000522D: 74 09              je          10005238
  1000522F: 56                 push        esi
  10005230: E8 5F C9 00 00     call        10011B94
  10005235: 83 C4 04           add         esp,4
  10005238: 8B C6              mov         eax,esi
  1000523A: 5E                 pop         esi
  1000523B: C2 04 00           ret         4
  1000523E: 90                 nop
  1000523F: 90                 nop
  10005240: 51                 push        ecx
  10005241: 56                 push        esi
  10005242: 8B F1              mov         esi,ecx
  10005244: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  1000524A: 50                 push        eax
  1000524B: 89 44 24 08        mov         dword ptr [esp+8],eax
  1000524F: E8 40 C9 00 00     call        10011B94
  10005254: 33 C0              xor         eax,eax
  10005256: 83 C4 04           add         esp,4
  10005259: 8B CE              mov         ecx,esi
  1000525B: 89 86 C4 00 00 00  mov         dword ptr [esi+000000C4h],eax
  10005261: 89 86 C8 00 00 00  mov         dword ptr [esi+000000C8h],eax
  10005267: 89 86 CC 00 00 00  mov         dword ptr [esi+000000CCh],eax
  1000526D: E8 7A 13 01 00     call        100165EC
  10005272: 5E                 pop         esi
  10005273: 59                 pop         ecx
  10005274: C3                 ret
  10005275: 90                 nop
  10005276: 90                 nop
  10005277: 90                 nop
  10005278: 90                 nop
  10005279: 90                 nop
  1000527A: 90                 nop
  1000527B: 90                 nop
  1000527C: 90                 nop
  1000527D: 90                 nop
  1000527E: 90                 nop
  1000527F: 90                 nop
  10005280: E8 0B 00 00 00     call        10005290
  10005285: E9 16 00 00 00     jmp         100052A0
  1000528A: 90                 nop
  1000528B: 90                 nop
  1000528C: 90                 nop
  1000528D: 90                 nop
  1000528E: 90                 nop
  1000528F: 90                 nop
  10005290: B9 80 19 02 10     mov         ecx,10021980h
  10005295: E9 26 FF FF FF     jmp         100051C0
  1000529A: 90                 nop
  1000529B: 90                 nop
  1000529C: 90                 nop
  1000529D: 90                 nop
  1000529E: 90                 nop
  1000529F: 90                 nop
  100052A0: 68 B0 52 00 10     push        100052B0h
  100052A5: E8 CE 2D 00 00     call        10008078
  100052AA: 59                 pop         ecx
  100052AB: C3                 ret
  100052AC: 90                 nop
  100052AD: 90                 nop
  100052AE: 90                 nop
  100052AF: 90                 nop
  100052B0: B9 80 19 02 10     mov         ecx,10021980h
  100052B5: E9 86 FF FF FF     jmp         10005240
  100052BA: 90                 nop
  100052BB: 90                 nop
  100052BC: 90                 nop
  100052BD: 90                 nop
  100052BE: 90                 nop
  100052BF: 90                 nop
  100052C0: 56                 push        esi
  100052C1: 8B F1              mov         esi,ecx
  100052C3: 68 60 1A 02 10     push        10021A60h
  100052C8: FF 15 F4 91 01 10  call        dword ptr ds:[100191F4h]    ; KERNEL32.dll!InitializeCriticalSection
  100052CE: 8B CE              mov         ecx,esi
  100052D0: E8 13 13 01 00     call        100165E8
  100052D5: 5E                 pop         esi
  100052D6: C3                 ret
  100052D7: 90                 nop
  100052D8: 90                 nop
  100052D9: 90                 nop
  100052DA: 90                 nop
  100052DB: 90                 nop
  100052DC: 90                 nop
  100052DD: 90                 nop
  100052DE: 90                 nop
  100052DF: 90                 nop
  100052E0: 51                 push        ecx
  100052E1: 56                 push        esi
  100052E2: 57                 push        edi
  100052E3: 8B F1              mov         esi,ecx
  100052E5: 68 60 1A 02 10     push        10021A60h
  100052EA: FF 15 F0 91 01 10  call        dword ptr ds:[100191F0h]    ; KERNEL32.dll!DeleteCriticalSection
  100052F0: 33 FF              xor         edi,edi
  100052F2: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  100052F8: 85 C0              test        eax,eax
  100052FA: 74 22              je          1000531E
  100052FC: 8B 8E C8 00 00 00  mov         ecx,dword ptr [esi+000000C8h]
  10005302: 2B C8              sub         ecx,eax
  10005304: C1 F9 02           sar         ecx,2
  10005307: 3B F9              cmp         edi,ecx
  10005309: 73 13              jae         1000531E
  1000530B: 8B D0              mov         edx,eax
  1000530D: 8B 0C BA           mov         ecx,dword ptr [edx+edi*4]
  10005310: 85 C9              test        ecx,ecx
  10005312: 74 07              je          1000531B
  10005314: 8B 01              mov         eax,dword ptr [ecx]
  10005316: 6A 01              push        1
  10005318: FF 50 58           call        dword ptr [eax+58h]
  1000531B: 47                 inc         edi
  1000531C: EB D4              jmp         100052F2
  1000531E: 8B 96 C8 00 00 00  mov         edx,dword ptr [esi+000000C8h]
  10005324: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  1000532A: 8B C2              mov         eax,edx
  1000532C: 3B C2              cmp         eax,edx
  1000532E: 74 0E              je          1000533E
  10005330: 8B 38              mov         edi,dword ptr [eax]
  10005332: 83 C0 04           add         eax,4
  10005335: 89 39              mov         dword ptr [ecx],edi
  10005337: 83 C1 04           add         ecx,4
  1000533A: 3B C2              cmp         eax,edx
  1000533C: 75 F2              jne         10005330
  1000533E: 8B 96 C8 00 00 00  mov         edx,dword ptr [esi+000000C8h]
  10005344: 89 8E C8 00 00 00  mov         dword ptr [esi+000000C8h],ecx
  1000534A: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  10005350: 89 54 24 08        mov         dword ptr [esp+8],edx
  10005354: 85 C9              test        ecx,ecx
  10005356: 74 10              je          10005368
  10005358: 8B 01              mov         eax,dword ptr [ecx]
  1000535A: 6A 01              push        1
  1000535C: FF 10              call        dword ptr [eax]
  1000535E: C7 86 D0 00 00 00  mov         dword ptr [esi+000000D0h],0
            00 00 00 00
  10005368: 8B CE              mov         ecx,esi
  1000536A: E8 E3 13 01 00     call        10016752
  1000536F: 5F                 pop         edi
  10005370: 5E                 pop         esi
  10005371: 59                 pop         ecx
  10005372: C3                 ret
  10005373: 90                 nop
  10005374: 90                 nop
  10005375: 90                 nop
  10005376: 90                 nop
  10005377: 90                 nop
  10005378: 90                 nop
  10005379: 90                 nop
  1000537A: 90                 nop
  1000537B: 90                 nop
  1000537C: 90                 nop
  1000537D: 90                 nop
  1000537E: 90                 nop
  1000537F: 90                 nop
  10005380: 53                 push        ebx
  10005381: 56                 push        esi
  10005382: 8B F1              mov         esi,ecx
  10005384: 68 60 1A 02 10     push        10021A60h
  10005389: FF 15 E8 91 01 10  call        dword ptr ds:[100191E8h]    ; KERNEL32.dll!EnterCriticalSection
  1000538F: 8A 9E D4 00 00 00  mov         bl,byte ptr [esi+000000D4h]
  10005395: 68 60 1A 02 10     push        10021A60h
  1000539A: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  100053A0: 8A C3              mov         al,bl
  100053A2: 5E                 pop         esi
  100053A3: 5B                 pop         ebx
  100053A4: C3                 ret
  100053A5: 90                 nop
  100053A6: 90                 nop
  100053A7: 90                 nop
  100053A8: 90                 nop
  100053A9: 90                 nop
  100053AA: 90                 nop
  100053AB: 90                 nop
  100053AC: 90                 nop
  100053AD: 90                 nop
  100053AE: 90                 nop
  100053AF: 90                 nop
  100053B0: 56                 push        esi
  100053B1: 8B F1              mov         esi,ecx
  100053B3: 68 60 1A 02 10     push        10021A60h
  100053B8: FF 15 E8 91 01 10  call        dword ptr ds:[100191E8h]    ; KERNEL32.dll!EnterCriticalSection
  100053BE: 8A 44 24 08        mov         al,byte ptr [esp+8]
  100053C2: 68 60 1A 02 10     push        10021A60h
  100053C7: 88 86 D4 00 00 00  mov         byte ptr [esi+000000D4h],al
  100053CD: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  100053D3: 5E                 pop         esi
  100053D4: C2 04 00           ret         4
  100053D7: 90                 nop
  100053D8: 90                 nop
  100053D9: 90                 nop
  100053DA: 90                 nop
  100053DB: 90                 nop
  100053DC: 90                 nop
  100053DD: 90                 nop
  100053DE: 90                 nop
  100053DF: 90                 nop
  100053E0: 6A FF              push        0FFFFFFFFh
  100053E2: 68 3B 80 01 10     push        1001803Bh
  100053E7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100053ED: 50                 push        eax
  100053EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100053F5: 51                 push        ecx
  100053F6: 56                 push        esi
  100053F7: 8B F1              mov         esi,ecx
  100053F9: E8 82 FF FF FF     call        10005380
  100053FE: 84 C0              test        al,al
  10005400: 74 12              je          10005414
  10005402: 32 C0              xor         al,al
  10005404: 5E                 pop         esi
  10005405: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10005409: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005410: 83 C4 10           add         esp,10h
  10005413: C3                 ret
  10005414: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  1000541A: B0 01              mov         al,1
  1000541C: 85 C9              test        ecx,ecx
  1000541E: 75 3A              jne         1000545A
  10005420: 6A 41              push        41h
  10005422: E8 44 C7 00 00     call        10011B6B
  10005427: 83 C4 04           add         esp,4
  1000542A: 89 44 24 04        mov         dword ptr [esp+4],eax
  1000542E: 85 C0              test        eax,eax
  10005430: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10005438: 74 09              je          10005443
  1000543A: 8B C8              mov         ecx,eax
  1000543C: E8 BF BB FF FF     call        10001000
  10005441: EB 02              jmp         10005445
  10005443: 33 C0              xor         eax,eax
  10005445: 89 86 D0 00 00 00  mov         dword ptr [esi+000000D0h],eax
  1000544B: 8B 10              mov         edx,dword ptr [eax]
  1000544D: 8B C8              mov         ecx,eax
  1000544F: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  10005457: FF 52 04           call        dword ptr [edx+4]
  1000545A: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000545E: 5E                 pop         esi
  1000545F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005466: 83 C4 10           add         esp,10h
  10005469: C3                 ret
  1000546A: 90                 nop
  1000546B: 90                 nop
  1000546C: 90                 nop
  1000546D: 90                 nop
  1000546E: 90                 nop
  1000546F: 90                 nop
  10005470: 53                 push        ebx
  10005471: 56                 push        esi
  10005472: 57                 push        edi
  10005473: 8B F1              mov         esi,ecx
  10005475: 32 DB              xor         bl,bl
  10005477: E8 C4 0F 00 00     call        10006440
  1000547C: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10005480: 3B C8              cmp         ecx,eax
  10005482: 73 26              jae         100054AA
  10005484: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10005488: 85 FF              test        edi,edi
  1000548A: 74 1E              je          100054AA
  1000548C: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  10005492: 8B 34 88           mov         esi,dword ptr [eax+ecx*4]
  10005495: B9 07 00 00 00     mov         ecx,7
  1000549A: 83 C6 08           add         esi,8
  1000549D: B0 01              mov         al,1
  1000549F: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100054A1: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100054A3: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100054A4: 5F                 pop         edi
  100054A5: 5E                 pop         esi
  100054A6: 5B                 pop         ebx
  100054A7: C2 08 00           ret         8
  100054AA: 5F                 pop         edi
  100054AB: 8A C3              mov         al,bl
  100054AD: 5E                 pop         esi
  100054AE: 5B                 pop         ebx
  100054AF: C2 08 00           ret         8
  100054B2: 90                 nop
  100054B3: 90                 nop
  100054B4: 90                 nop
  100054B5: 90                 nop
  100054B6: 90                 nop
  100054B7: 90                 nop
  100054B8: 90                 nop
  100054B9: 90                 nop
  100054BA: 90                 nop
  100054BB: 90                 nop
  100054BC: 90                 nop
  100054BD: 90                 nop
  100054BE: 90                 nop
  100054BF: 90                 nop
  100054C0: 6A FF              push        0FFFFFFFFh
  100054C2: 68 5B 80 01 10     push        1001805Bh
  100054C7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100054CD: 50                 push        eax
  100054CE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100054D5: 83 EC 3C           sub         esp,3Ch
  100054D8: 8B 44 24 4C        mov         eax,dword ptr [esp+4Ch]
  100054DC: 53                 push        ebx
  100054DD: 55                 push        ebp
  100054DE: 56                 push        esi
  100054DF: 57                 push        edi
  100054E0: 89 4C 24 10        mov         dword ptr [esp+10h],ecx
  100054E4: 8D 70 0E           lea         esi,[eax+0Eh]
  100054E7: BB A0 E2 01 10     mov         ebx,1001E2A0h
  100054EC: 8B 13              mov         edx,dword ptr [ebx]
  100054EE: 83 C9 FF           or          ecx,0FFFFFFFFh
  100054F1: 8B FA              mov         edi,edx
  100054F3: 33 C0              xor         eax,eax
  100054F5: F2 AE              repne scas  byte ptr es:[edi]
  100054F7: F7 D1              not         ecx
  100054F9: 49                 dec         ecx
  100054FA: 51                 push        ecx
  100054FB: 52                 push        edx
  100054FC: 56                 push        esi
  100054FD: E8 BE 2B 00 00     call        100080C0
  10005502: 83 C4 0C           add         esp,0Ch
  10005505: 85 C0              test        eax,eax
  10005507: 74 3D              je          10005546
  10005509: 83 C3 04           add         ebx,4
  1000550C: 81 FB A4 E2 01 10  cmp         ebx,1001E2A4h
  10005512: 7C D8              jl          100054EC
  10005514: BD A4 E2 01 10     mov         ebp,1001E2A4h
  10005519: 8B 7D 00           mov         edi,dword ptr [ebp]
  1000551C: 8B C6              mov         eax,esi
  1000551E: 8A 10              mov         dl,byte ptr [eax]
  10005520: 8A 1F              mov         bl,byte ptr [edi]
  10005522: 8A CA              mov         cl,dl
  10005524: 3A D3              cmp         dl,bl
  10005526: 75 25              jne         1000554D
  10005528: 84 C9              test        cl,cl
  1000552A: 74 16              je          10005542
  1000552C: 8A 50 01           mov         dl,byte ptr [eax+1]
  1000552F: 8A 5F 01           mov         bl,byte ptr [edi+1]
  10005532: 8A CA              mov         cl,dl
  10005534: 3A D3              cmp         dl,bl
  10005536: 75 15              jne         1000554D
  10005538: 83 C0 02           add         eax,2
  1000553B: 83 C7 02           add         edi,2
  1000553E: 84 C9              test        cl,cl
  10005540: 75 DC              jne         1000551E
  10005542: 33 C0              xor         eax,eax
  10005544: EB 0C              jmp         10005552
  10005546: B0 01              mov         al,1
  10005548: E9 38 02 00 00     jmp         10005785
  1000554D: 1B C0              sbb         eax,eax
  1000554F: 83 D8 FF           sbb         eax,0FFFFFFFFh
  10005552: 85 C0              test        eax,eax
  10005554: 74 3D              je          10005593
  10005556: 83 C5 04           add         ebp,4
  10005559: 81 FD C4 E2 01 10  cmp         ebp,1001E2C4h
  1000555F: 7C B8              jl          10005519
  10005561: BD C4 E2 01 10     mov         ebp,1001E2C4h
  10005566: 8B 7D 00           mov         edi,dword ptr [ebp]
  10005569: 8B C6              mov         eax,esi
  1000556B: 8A 10              mov         dl,byte ptr [eax]
  1000556D: 8A 1F              mov         bl,byte ptr [edi]
  1000556F: 8A CA              mov         cl,dl
  10005571: 3A D3              cmp         dl,bl
  10005573: 75 25              jne         1000559A
  10005575: 84 C9              test        cl,cl
  10005577: 74 16              je          1000558F
  10005579: 8A 50 01           mov         dl,byte ptr [eax+1]
  1000557C: 8A 5F 01           mov         bl,byte ptr [edi+1]
  1000557F: 8A CA              mov         cl,dl
  10005581: 3A D3              cmp         dl,bl
  10005583: 75 15              jne         1000559A
  10005585: 83 C0 02           add         eax,2
  10005588: 83 C7 02           add         edi,2
  1000558B: 84 C9              test        cl,cl
  1000558D: 75 DC              jne         1000556B
  1000558F: 33 C0              xor         eax,eax
  10005591: EB 0C              jmp         1000559F
  10005593: B0 02              mov         al,2
  10005595: E9 EB 01 00 00     jmp         10005785
  1000559A: 1B C0              sbb         eax,eax
  1000559C: 83 D8 FF           sbb         eax,0FFFFFFFFh
  1000559F: 85 C0              test        eax,eax
  100055A1: 74 3D              je          100055E0
  100055A3: 83 C5 04           add         ebp,4
  100055A6: 81 FD D4 E2 01 10  cmp         ebp,1001E2D4h
  100055AC: 7C B8              jl          10005566
  100055AE: BD D4 E2 01 10     mov         ebp,1001E2D4h
  100055B3: 8B 7D 00           mov         edi,dword ptr [ebp]
  100055B6: 8B C6              mov         eax,esi
  100055B8: 8A 10              mov         dl,byte ptr [eax]
  100055BA: 8A 1F              mov         bl,byte ptr [edi]
  100055BC: 8A CA              mov         cl,dl
  100055BE: 3A D3              cmp         dl,bl
  100055C0: 75 25              jne         100055E7
  100055C2: 84 C9              test        cl,cl
  100055C4: 74 16              je          100055DC
  100055C6: 8A 50 01           mov         dl,byte ptr [eax+1]
  100055C9: 8A 5F 01           mov         bl,byte ptr [edi+1]
  100055CC: 8A CA              mov         cl,dl
  100055CE: 3A D3              cmp         dl,bl
  100055D0: 75 15              jne         100055E7
  100055D2: 83 C0 02           add         eax,2
  100055D5: 83 C7 02           add         edi,2
  100055D8: 84 C9              test        cl,cl
  100055DA: 75 DC              jne         100055B8
  100055DC: 33 C0              xor         eax,eax
  100055DE: EB 0C              jmp         100055EC
  100055E0: B0 03              mov         al,3
  100055E2: E9 9E 01 00 00     jmp         10005785
  100055E7: 1B C0              sbb         eax,eax
  100055E9: 83 D8 FF           sbb         eax,0FFFFFFFFh
  100055EC: 85 C0              test        eax,eax
  100055EE: 74 3D              je          1000562D
  100055F0: 83 C5 04           add         ebp,4
  100055F3: 81 FD D8 E2 01 10  cmp         ebp,1001E2D8h
  100055F9: 7C B8              jl          100055B3
  100055FB: BD D8 E2 01 10     mov         ebp,1001E2D8h
  10005600: 8B 7D 00           mov         edi,dword ptr [ebp]
  10005603: 8B C6              mov         eax,esi
  10005605: 8A 10              mov         dl,byte ptr [eax]
  10005607: 8A 1F              mov         bl,byte ptr [edi]
  10005609: 8A CA              mov         cl,dl
  1000560B: 3A D3              cmp         dl,bl
  1000560D: 75 25              jne         10005634
  1000560F: 84 C9              test        cl,cl
  10005611: 74 16              je          10005629
  10005613: 8A 50 01           mov         dl,byte ptr [eax+1]
  10005616: 8A 5F 01           mov         bl,byte ptr [edi+1]
  10005619: 8A CA              mov         cl,dl
  1000561B: 3A D3              cmp         dl,bl
  1000561D: 75 15              jne         10005634
  1000561F: 83 C0 02           add         eax,2
  10005622: 83 C7 02           add         edi,2
  10005625: 84 C9              test        cl,cl
  10005627: 75 DC              jne         10005605
  10005629: 33 C0              xor         eax,eax
  1000562B: EB 0C              jmp         10005639
  1000562D: B0 04              mov         al,4
  1000562F: E9 51 01 00 00     jmp         10005785
  10005634: 1B C0              sbb         eax,eax
  10005636: 83 D8 FF           sbb         eax,0FFFFFFFFh
  10005639: 85 C0              test        eax,eax
  1000563B: 74 3D              je          1000567A
  1000563D: 83 C5 04           add         ebp,4
  10005640: 81 FD E0 E2 01 10  cmp         ebp,1001E2E0h
  10005646: 7C B8              jl          10005600
  10005648: BD E0 E2 01 10     mov         ebp,1001E2E0h
  1000564D: 8B 7D 00           mov         edi,dword ptr [ebp]
  10005650: 8B C6              mov         eax,esi
  10005652: 8A 10              mov         dl,byte ptr [eax]
  10005654: 8A 1F              mov         bl,byte ptr [edi]
  10005656: 8A CA              mov         cl,dl
  10005658: 3A D3              cmp         dl,bl
  1000565A: 75 25              jne         10005681
  1000565C: 84 C9              test        cl,cl
  1000565E: 74 16              je          10005676
  10005660: 8A 50 01           mov         dl,byte ptr [eax+1]
  10005663: 8A 5F 01           mov         bl,byte ptr [edi+1]
  10005666: 8A CA              mov         cl,dl
  10005668: 3A D3              cmp         dl,bl
  1000566A: 75 15              jne         10005681
  1000566C: 83 C0 02           add         eax,2
  1000566F: 83 C7 02           add         edi,2
  10005672: 84 C9              test        cl,cl
  10005674: 75 DC              jne         10005652
  10005676: 33 C0              xor         eax,eax
  10005678: EB 0C              jmp         10005686
  1000567A: B0 05              mov         al,5
  1000567C: E9 04 01 00 00     jmp         10005785
  10005681: 1B C0              sbb         eax,eax
  10005683: 83 D8 FF           sbb         eax,0FFFFFFFFh
  10005686: 85 C0              test        eax,eax
  10005688: 74 3D              je          100056C7
  1000568A: 83 C5 04           add         ebp,4
  1000568D: 81 FD E8 E2 01 10  cmp         ebp,1001E2E8h
  10005693: 7C B8              jl          1000564D
  10005695: BD E8 E2 01 10     mov         ebp,1001E2E8h
  1000569A: 8B 7D 00           mov         edi,dword ptr [ebp]
  1000569D: 8B C6              mov         eax,esi
  1000569F: 8A 10              mov         dl,byte ptr [eax]
  100056A1: 8A 1F              mov         bl,byte ptr [edi]
  100056A3: 8A CA              mov         cl,dl
  100056A5: 3A D3              cmp         dl,bl
  100056A7: 75 25              jne         100056CE
  100056A9: 84 C9              test        cl,cl
  100056AB: 74 16              je          100056C3
  100056AD: 8A 50 01           mov         dl,byte ptr [eax+1]
  100056B0: 8A 5F 01           mov         bl,byte ptr [edi+1]
  100056B3: 8A CA              mov         cl,dl
  100056B5: 3A D3              cmp         dl,bl
  100056B7: 75 15              jne         100056CE
  100056B9: 83 C0 02           add         eax,2
  100056BC: 83 C7 02           add         edi,2
  100056BF: 84 C9              test        cl,cl
  100056C1: 75 DC              jne         1000569F
  100056C3: 33 C0              xor         eax,eax
  100056C5: EB 0C              jmp         100056D3
  100056C7: B0 06              mov         al,6
  100056C9: E9 B7 00 00 00     jmp         10005785
  100056CE: 1B C0              sbb         eax,eax
  100056D0: 83 D8 FF           sbb         eax,0FFFFFFFFh
  100056D3: 85 C0              test        eax,eax
  100056D5: 74 4E              je          10005725
  100056D7: 83 C5 04           add         ebp,4
  100056DA: 81 FD EC E2 01 10  cmp         ebp,1001E2ECh    ; "DVDRAM GMA-4020B"
  100056E0: 7C B8              jl          1000569A
  100056E2: 6A 4A              push        4Ah
  100056E4: E8 82 C4 00 00     call        10011B6B
  100056E9: 83 C4 04           add         esp,4
  100056EC: 89 44 24 14        mov         dword ptr [esp+14h],eax
  100056F0: 85 C0              test        eax,eax
  100056F2: C7 44 24 54 00 00  mov         dword ptr [esp+54h],0
            00 00
  100056FA: 74 2D              je          10005729
  100056FC: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10005700: 8B 74 24 5C        mov         esi,dword ptr [esp+5Ch]
  10005704: 83 EC 20           sub         esp,20h
  10005707: 8B 91 D0 00 00 00  mov         edx,dword ptr [ecx+000000D0h]
  1000570D: B9 07 00 00 00     mov         ecx,7
  10005712: 8B FC              mov         edi,esp
  10005714: 52                 push        edx
  10005715: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005717: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005719: 8B C8              mov         ecx,eax
  1000571B: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000571C: E8 AF E2 FF FF     call        100039D0
  10005721: 8B F0              mov         esi,eax
  10005723: EB 06              jmp         1000572B
  10005725: B0 07              mov         al,7
  10005727: EB 5C              jmp         10005785
  10005729: 33 F6              xor         esi,esi
  1000572B: B9 0C 00 00 00     mov         ecx,0Ch
  10005730: 33 C0              xor         eax,eax
  10005732: 8D 7C 24 18        lea         edi,[esp+18h]
  10005736: C7 44 24 54 FF FF  mov         dword ptr [esp+54h],0FFFFFFFFh
            FF FF
  1000573E: F3 AB              rep stos    dword ptr es:[edi]
  10005740: 66 AB              stos        word ptr es:[edi]
  10005742: AA                 stos        byte ptr es:[edi]
  10005743: 8B 16              mov         edx,dword ptr [esi]
  10005745: 8D 44 24 18        lea         eax,[esp+18h]
  10005749: 50                 push        eax
  1000574A: 8B CE              mov         ecx,esi
  1000574C: FF 52 48           call        dword ptr [edx+48h]
  1000574F: 85 F6              test        esi,esi
  10005751: 74 09              je          1000575C
  10005753: 8B 16              mov         edx,dword ptr [esi]
  10005755: 6A 01              push        1
  10005757: 8B CE              mov         ecx,esi
  10005759: FF 52 58           call        dword ptr [edx+58h]
  1000575C: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10005760: A9 00 00 04 00     test        eax,40000h
  10005765: 74 04              je          1000576B
  10005767: B0 E0              mov         al,0E0h
  10005769: EB 1A              jmp         10005785
  1000576B: A9 00 00 20 00     test        eax,200000h
  10005770: 74 04              je          10005776
  10005772: B0 D0              mov         al,0D0h
  10005774: EB 0F              jmp         10005785
  10005776: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000577A: 24 08              and         al,8
  1000577C: F6 D8              neg         al
  1000577E: 1A C0              sbb         al,al
  10005780: 25 F0 00 00 00     and         eax,0F0h
  10005785: 8B 4C 24 4C        mov         ecx,dword ptr [esp+4Ch]
  10005789: 5F                 pop         edi
  1000578A: 5E                 pop         esi
  1000578B: 5D                 pop         ebp
  1000578C: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005793: 5B                 pop         ebx
  10005794: 83 C4 48           add         esp,48h
  10005797: C2 04 00           ret         4
  1000579A: 90                 nop
  1000579B: 90                 nop
  1000579C: 90                 nop
  1000579D: 90                 nop
  1000579E: 90                 nop
  1000579F: 90                 nop
  100057A0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100057A6: 6A FF              push        0FFFFFFFFh
  100057A8: 68 DE 80 01 10     push        100180DEh
  100057AD: 50                 push        eax
  100057AE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100057B5: 53                 push        ebx
  100057B6: 55                 push        ebp
  100057B7: 56                 push        esi
  100057B8: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  100057BC: 57                 push        edi
  100057BD: 8B D9              mov         ebx,ecx
  100057BF: 56                 push        esi
  100057C0: 33 FF              xor         edi,edi
  100057C2: E8 F9 FC FF FF     call        100054C0
  100057C7: 25 FF 00 00 00     and         eax,0FFh
  100057CC: 48                 dec         eax
  100057CD: 3D EF 00 00 00     cmp         eax,0EFh
  100057D2: 0F 87 9B 02 00 00  ja          10005A73
  100057D8: 33 C9              xor         ecx,ecx
  100057DA: 8A 88 B8 5A 00 10  mov         cl,byte ptr [eax+10005AB8h]
  100057E0: FF 24 8D 8C 5A 00  jmp         dword ptr [ecx*4+10005A8Ch]
            10
  100057E7: 6A 4A              push        4Ah
  100057E9: E8 7D C3 00 00     call        10011B6B
  100057EE: 83 C4 04           add         esp,4
  100057F1: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100057F5: 3B C7              cmp         eax,edi
  100057F7: 89 7C 24 18        mov         dword ptr [esp+18h],edi
  100057FB: 0F 84 6E 02 00 00  je          10005A6F
  10005801: 83 EC 20           sub         esp,20h
  10005804: B9 07 00 00 00     mov         ecx,7
  10005809: 8B FC              mov         edi,esp
  1000580B: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  10005811: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005813: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005815: 53                 push        ebx
  10005816: 8B C8              mov         ecx,eax
  10005818: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10005819: E8 72 DE FF FF     call        10003690
  1000581E: E9 4E 02 00 00     jmp         10005A71
  10005823: 6A 4A              push        4Ah
  10005825: E8 41 C3 00 00     call        10011B6B
  1000582A: 8B E8              mov         ebp,eax
  1000582C: 83 C4 04           add         esp,4
  1000582F: 89 6C 24 20        mov         dword ptr [esp+20h],ebp
  10005833: 3B EF              cmp         ebp,edi
  10005835: C7 44 24 18 01 00  mov         dword ptr [esp+18h],1
            00 00
  1000583D: 0F 84 30 02 00 00  je          10005A73
  10005843: 83 EC 20           sub         esp,20h
  10005846: B9 07 00 00 00     mov         ecx,7
  1000584B: 8B FC              mov         edi,esp
  1000584D: 8B 93 D0 00 00 00  mov         edx,dword ptr [ebx+000000D0h]
  10005853: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005855: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005857: 52                 push        edx
  10005858: 8B CD              mov         ecx,ebp
  1000585A: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000585B: E8 F0 DA FF FF     call        10003350
  10005860: C7 45 00 2C 98 01  mov         dword ptr [ebp],1001982Ch
            10
  10005867: 8B FD              mov         edi,ebp
  10005869: E9 05 02 00 00     jmp         10005A73
  1000586E: 6A 4A              push        4Ah
  10005870: E8 F6 C2 00 00     call        10011B6B
  10005875: 83 C4 04           add         esp,4
  10005878: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1000587C: 3B C7              cmp         eax,edi
  1000587E: C7 44 24 18 02 00  mov         dword ptr [esp+18h],2
            00 00
  10005886: 0F 84 E3 01 00 00  je          10005A6F
  1000588C: 83 EC 20           sub         esp,20h
  1000588F: B9 07 00 00 00     mov         ecx,7
  10005894: 8B FC              mov         edi,esp
  10005896: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  1000589C: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000589E: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100058A0: 53                 push        ebx
  100058A1: 8B C8              mov         ecx,eax
  100058A3: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100058A4: E8 87 D6 FF FF     call        10002F30
  100058A9: E9 C3 01 00 00     jmp         10005A71
  100058AE: 6A 4A              push        4Ah
  100058B0: E8 B6 C2 00 00     call        10011B6B
  100058B5: 83 C4 04           add         esp,4
  100058B8: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100058BC: 3B C7              cmp         eax,edi
  100058BE: C7 44 24 18 03 00  mov         dword ptr [esp+18h],3
            00 00
  100058C6: 0F 84 A3 01 00 00  je          10005A6F
  100058CC: 83 EC 20           sub         esp,20h
  100058CF: B9 07 00 00 00     mov         ecx,7
  100058D4: 8B FC              mov         edi,esp
  100058D6: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  100058DC: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100058DE: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100058E0: 53                 push        ebx
  100058E1: 8B C8              mov         ecx,eax
  100058E3: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100058E4: E8 27 DD FF FF     call        10003610
  100058E9: E9 83 01 00 00     jmp         10005A71
  100058EE: 6A 4A              push        4Ah
  100058F0: E8 76 C2 00 00     call        10011B6B
  100058F5: 83 C4 04           add         esp,4
  100058F8: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100058FC: 3B C7              cmp         eax,edi
  100058FE: C7 44 24 18 04 00  mov         dword ptr [esp+18h],4
            00 00
  10005906: 0F 84 63 01 00 00  je          10005A6F
  1000590C: 83 EC 20           sub         esp,20h
  1000590F: B9 07 00 00 00     mov         ecx,7
  10005914: 8B FC              mov         edi,esp
  10005916: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  1000591C: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000591E: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005920: 53                 push        ebx
  10005921: 8B C8              mov         ecx,eax
  10005923: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10005924: E8 A7 DD FF FF     call        100036D0
  10005929: E9 43 01 00 00     jmp         10005A71
  1000592E: 6A 4A              push        4Ah
  10005930: E8 36 C2 00 00     call        10011B6B
  10005935: 8B E8              mov         ebp,eax
  10005937: 83 C4 04           add         esp,4
  1000593A: 89 6C 24 20        mov         dword ptr [esp+20h],ebp
  1000593E: 3B EF              cmp         ebp,edi
  10005940: C7 44 24 18 05 00  mov         dword ptr [esp+18h],5
            00 00
  10005948: 0F 84 25 01 00 00  je          10005A73
  1000594E: 83 EC 20           sub         esp,20h
  10005951: B9 07 00 00 00     mov         ecx,7
  10005956: 8B FC              mov         edi,esp
  10005958: 8B 83 D0 00 00 00  mov         eax,dword ptr [ebx+000000D0h]
  1000595E: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005960: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005962: 50                 push        eax
  10005963: 8B CD              mov         ecx,ebp
  10005965: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10005966: E8 E5 D9 FF FF     call        10003350
  1000596B: C7 45 00 CC 97 01  mov         dword ptr [ebp],100197CCh
            10
  10005972: 8B FD              mov         edi,ebp
  10005974: E9 FA 00 00 00     jmp         10005A73
  10005979: 6A 4A              push        4Ah
  1000597B: E8 EB C1 00 00     call        10011B6B
  10005980: 8B E8              mov         ebp,eax
  10005982: 83 C4 04           add         esp,4
  10005985: 89 6C 24 20        mov         dword ptr [esp+20h],ebp
  10005989: 3B EF              cmp         ebp,edi
  1000598B: C7 44 24 18 06 00  mov         dword ptr [esp+18h],6
            00 00
  10005993: 0F 84 DA 00 00 00  je          10005A73
  10005999: 83 EC 20           sub         esp,20h
  1000599C: B9 07 00 00 00     mov         ecx,7
  100059A1: 8B FC              mov         edi,esp
  100059A3: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100059A5: 8B 8B D0 00 00 00  mov         ecx,dword ptr [ebx+000000D0h]
  100059AB: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100059AD: 51                 push        ecx
  100059AE: 8B CD              mov         ecx,ebp
  100059B0: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100059B1: E8 9A D9 FF FF     call        10003350
  100059B6: C7 45 00 6C 97 01  mov         dword ptr [ebp],1001976Ch
            10
  100059BD: 8B FD              mov         edi,ebp
  100059BF: E9 AF 00 00 00     jmp         10005A73
  100059C4: 6A 4A              push        4Ah
  100059C6: E8 A0 C1 00 00     call        10011B6B
  100059CB: 83 C4 04           add         esp,4
  100059CE: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100059D2: B9 07 00 00 00     mov         ecx,7
  100059D7: 3B C7              cmp         eax,edi
  100059D9: 89 4C 24 18        mov         dword ptr [esp+18h],ecx
  100059DD: 0F 84 8C 00 00 00  je          10005A6F
  100059E3: 83 EC 20           sub         esp,20h
  100059E6: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  100059EC: 8B FC              mov         edi,esp
  100059EE: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100059F0: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  100059F2: 53                 push        ebx
  100059F3: 8B C8              mov         ecx,eax
  100059F5: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  100059F6: E8 55 D9 FF FF     call        10003350
  100059FB: EB 74              jmp         10005A71
  100059FD: 6A 4A              push        4Ah
  100059FF: E8 67 C1 00 00     call        10011B6B
  10005A04: 83 C4 04           add         esp,4
  10005A07: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10005A0B: 3B C7              cmp         eax,edi
  10005A0D: C7 44 24 18 08 00  mov         dword ptr [esp+18h],8
            00 00
  10005A15: 74 58              je          10005A6F
  10005A17: 83 EC 20           sub         esp,20h
  10005A1A: B9 07 00 00 00     mov         ecx,7
  10005A1F: 8B FC              mov         edi,esp
  10005A21: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  10005A27: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005A29: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005A2B: 53                 push        ebx
  10005A2C: 8B C8              mov         ecx,eax
  10005A2E: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10005A2F: E8 EC D5 FF FF     call        10003020
  10005A34: EB 3B              jmp         10005A71
  10005A36: 6A 4A              push        4Ah
  10005A38: E8 2E C1 00 00     call        10011B6B
  10005A3D: 83 C4 04           add         esp,4
  10005A40: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10005A44: 3B C7              cmp         eax,edi
  10005A46: C7 44 24 18 09 00  mov         dword ptr [esp+18h],9
            00 00
  10005A4E: 74 1F              je          10005A6F
  10005A50: 83 EC 20           sub         esp,20h
  10005A53: B9 07 00 00 00     mov         ecx,7
  10005A58: 8B FC              mov         edi,esp
  10005A5A: 8B 9B D0 00 00 00  mov         ebx,dword ptr [ebx+000000D0h]
  10005A60: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005A62: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10005A64: 53                 push        ebx
  10005A65: 8B C8              mov         ecx,eax
  10005A67: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10005A68: E8 63 DF FF FF     call        100039D0
  10005A6D: EB 02              jmp         10005A71
  10005A6F: 33 C0              xor         eax,eax
  10005A71: 8B F8              mov         edi,eax
  10005A73: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10005A77: 8B C7              mov         eax,edi
  10005A79: 5F                 pop         edi
  10005A7A: 5E                 pop         esi
  10005A7B: 5D                 pop         ebp
  10005A7C: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005A83: 5B                 pop         ebx
  10005A84: 83 C4 0C           add         esp,0Ch
  10005A87: C2 04 00           ret         4
  10005A8A: 8B FF              mov         edi,edi
  10005A8C: E7 57              out         57h,eax
  10005A8E: 00 10              add         byte ptr [eax],dl
  10005A90: 23 58 00           and         ebx,dword ptr [eax]
  10005A93: 10 6E 58           adc         byte ptr [esi+58h],ch
  10005A96: 00 10              add         byte ptr [eax],dl
  10005A98: AE                 scas        byte ptr es:[edi]
  10005A99: 58                 pop         eax
  10005A9A: 00 10              add         byte ptr [eax],dl
  10005A9C: EE                 out         dx,al
  10005A9D: 58                 pop         eax
  10005A9E: 00 10              add         byte ptr [eax],dl
  10005AA0: 2E 59              pop         ecx
  10005AA2: 00 10              add         byte ptr [eax],dl
  10005AA4: 79 59              jns         10005AFF
  10005AA6: 00 10              add         byte ptr [eax],dl
  10005AA8: C4 59 00           les         ebx,fword ptr [ecx]
  10005AAB: 10 FD              adc         ch,bh
  10005AAD: 59                 pop         ecx
  10005AAE: 00 10              add         byte ptr [eax],dl
  10005AB0: 36 5A              pop         edx
  10005AB2: 00 10              add         byte ptr [eax],dl
  10005AB4: 73 5A              jae         10005B10
  10005AB6: 00 10              add         byte ptr [eax],dl
  10005AB8: 00 01              add         byte ptr [ecx],al
  10005ABA: 02 03              add         al,byte ptr [ebx]
  10005ABC: 04 05              add         al,5
  10005ABE: 06                 push        es
  10005ABF: 0A 0A              or          cl,byte ptr [edx]
  10005AC1: 0A 0A              or          cl,byte ptr [edx]
  10005AC3: 0A 0A              or          cl,byte ptr [edx]
  10005AC5: 0A 0A              or          cl,byte ptr [edx]
  10005AC7: 0A 0A              or          cl,byte ptr [edx]
  10005AC9: 0A 0A              or          cl,byte ptr [edx]
  10005ACB: 0A 0A              or          cl,byte ptr [edx]
  10005ACD: 0A 0A              or          cl,byte ptr [edx]
  10005ACF: 0A 0A              or          cl,byte ptr [edx]
  10005AD1: 0A 0A              or          cl,byte ptr [edx]
  10005AD3: 0A 0A              or          cl,byte ptr [edx]
  10005AD5: 0A 0A              or          cl,byte ptr [edx]
  10005AD7: 0A 0A              or          cl,byte ptr [edx]
  10005AD9: 0A 0A              or          cl,byte ptr [edx]
  10005ADB: 0A 0A              or          cl,byte ptr [edx]
  10005ADD: 0A 0A              or          cl,byte ptr [edx]
  10005ADF: 0A 0A              or          cl,byte ptr [edx]
  10005AE1: 0A 0A              or          cl,byte ptr [edx]
  10005AE3: 0A 0A              or          cl,byte ptr [edx]
  10005AE5: 0A 0A              or          cl,byte ptr [edx]
  10005AE7: 0A 0A              or          cl,byte ptr [edx]
  10005AE9: 0A 0A              or          cl,byte ptr [edx]
  10005AEB: 0A 0A              or          cl,byte ptr [edx]
  10005AED: 0A 0A              or          cl,byte ptr [edx]
  10005AEF: 0A 0A              or          cl,byte ptr [edx]
  10005AF1: 0A 0A              or          cl,byte ptr [edx]
  10005AF3: 0A 0A              or          cl,byte ptr [edx]
  10005AF5: 0A 0A              or          cl,byte ptr [edx]
  10005AF7: 0A 0A              or          cl,byte ptr [edx]
  10005AF9: 0A 0A              or          cl,byte ptr [edx]
  10005AFB: 0A 0A              or          cl,byte ptr [edx]
  10005AFD: 0A 0A              or          cl,byte ptr [edx]
  10005AFF: 0A 0A              or          cl,byte ptr [edx]
  10005B01: 0A 0A              or          cl,byte ptr [edx]
  10005B03: 0A 0A              or          cl,byte ptr [edx]
  10005B05: 0A 0A              or          cl,byte ptr [edx]
  10005B07: 0A 0A              or          cl,byte ptr [edx]
  10005B09: 0A 0A              or          cl,byte ptr [edx]
  10005B0B: 0A 0A              or          cl,byte ptr [edx]
  10005B0D: 0A 0A              or          cl,byte ptr [edx]
  10005B0F: 0A 0A              or          cl,byte ptr [edx]
  10005B11: 0A 0A              or          cl,byte ptr [edx]
  10005B13: 0A 0A              or          cl,byte ptr [edx]
  10005B15: 0A 0A              or          cl,byte ptr [edx]
  10005B17: 0A 0A              or          cl,byte ptr [edx]
  10005B19: 0A 0A              or          cl,byte ptr [edx]
  10005B1B: 0A 0A              or          cl,byte ptr [edx]
  10005B1D: 0A 0A              or          cl,byte ptr [edx]
  10005B1F: 0A 0A              or          cl,byte ptr [edx]
  10005B21: 0A 0A              or          cl,byte ptr [edx]
  10005B23: 0A 0A              or          cl,byte ptr [edx]
  10005B25: 0A 0A              or          cl,byte ptr [edx]
  10005B27: 0A 0A              or          cl,byte ptr [edx]
  10005B29: 0A 0A              or          cl,byte ptr [edx]
  10005B2B: 0A 0A              or          cl,byte ptr [edx]
  10005B2D: 0A 0A              or          cl,byte ptr [edx]
  10005B2F: 0A 0A              or          cl,byte ptr [edx]
  10005B31: 0A 0A              or          cl,byte ptr [edx]
  10005B33: 0A 0A              or          cl,byte ptr [edx]
  10005B35: 0A 0A              or          cl,byte ptr [edx]
  10005B37: 0A 0A              or          cl,byte ptr [edx]
  10005B39: 0A 0A              or          cl,byte ptr [edx]
  10005B3B: 0A 0A              or          cl,byte ptr [edx]
  10005B3D: 0A 0A              or          cl,byte ptr [edx]
  10005B3F: 0A 0A              or          cl,byte ptr [edx]
  10005B41: 0A 0A              or          cl,byte ptr [edx]
  10005B43: 0A 0A              or          cl,byte ptr [edx]
  10005B45: 0A 0A              or          cl,byte ptr [edx]
  10005B47: 0A 0A              or          cl,byte ptr [edx]
  10005B49: 0A 0A              or          cl,byte ptr [edx]
  10005B4B: 0A 0A              or          cl,byte ptr [edx]
  10005B4D: 0A 0A              or          cl,byte ptr [edx]
  10005B4F: 0A 0A              or          cl,byte ptr [edx]
  10005B51: 0A 0A              or          cl,byte ptr [edx]
  10005B53: 0A 0A              or          cl,byte ptr [edx]
  10005B55: 0A 0A              or          cl,byte ptr [edx]
  10005B57: 0A 0A              or          cl,byte ptr [edx]
  10005B59: 0A 0A              or          cl,byte ptr [edx]
  10005B5B: 0A 0A              or          cl,byte ptr [edx]
  10005B5D: 0A 0A              or          cl,byte ptr [edx]
  10005B5F: 0A 0A              or          cl,byte ptr [edx]
  10005B61: 0A 0A              or          cl,byte ptr [edx]
  10005B63: 0A 0A              or          cl,byte ptr [edx]
  10005B65: 0A 0A              or          cl,byte ptr [edx]
  10005B67: 0A 0A              or          cl,byte ptr [edx]
  10005B69: 0A 0A              or          cl,byte ptr [edx]
  10005B6B: 0A 0A              or          cl,byte ptr [edx]
  10005B6D: 0A 0A              or          cl,byte ptr [edx]
  10005B6F: 0A 0A              or          cl,byte ptr [edx]
  10005B71: 0A 0A              or          cl,byte ptr [edx]
  10005B73: 0A 0A              or          cl,byte ptr [edx]
  10005B75: 0A 0A              or          cl,byte ptr [edx]
  10005B77: 0A 0A              or          cl,byte ptr [edx]
  10005B79: 0A 0A              or          cl,byte ptr [edx]
  10005B7B: 0A 0A              or          cl,byte ptr [edx]
  10005B7D: 0A 0A              or          cl,byte ptr [edx]
  10005B7F: 0A 0A              or          cl,byte ptr [edx]
  10005B81: 0A 0A              or          cl,byte ptr [edx]
  10005B83: 0A 0A              or          cl,byte ptr [edx]
  10005B85: 0A 0A              or          cl,byte ptr [edx]
  10005B87: 07                 pop         es
  10005B88: 0A 0A              or          cl,byte ptr [edx]
  10005B8A: 0A 0A              or          cl,byte ptr [edx]
  10005B8C: 0A 0A              or          cl,byte ptr [edx]
  10005B8E: 0A 0A              or          cl,byte ptr [edx]
  10005B90: 0A 0A              or          cl,byte ptr [edx]
  10005B92: 0A 0A              or          cl,byte ptr [edx]
  10005B94: 0A 0A              or          cl,byte ptr [edx]
  10005B96: 0A 08              or          cl,byte ptr [eax]
  10005B98: 0A 0A              or          cl,byte ptr [edx]
  10005B9A: 0A 0A              or          cl,byte ptr [edx]
  10005B9C: 0A 0A              or          cl,byte ptr [edx]
  10005B9E: 0A 0A              or          cl,byte ptr [edx]
  10005BA0: 0A 0A              or          cl,byte ptr [edx]
  10005BA2: 0A 0A              or          cl,byte ptr [edx]
  10005BA4: 0A 0A              or          cl,byte ptr [edx]
  10005BA6: 0A 09              or          cl,byte ptr [ecx]
  10005BA8: 90                 nop
  10005BA9: 90                 nop
  10005BAA: 90                 nop
  10005BAB: 90                 nop
  10005BAC: 90                 nop
  10005BAD: 90                 nop
  10005BAE: 90                 nop
  10005BAF: 90                 nop
  10005BB0: 56                 push        esi
  10005BB1: 8B F1              mov         esi,ecx
  10005BB3: E8 98 DA FF FF     call        10003650
  10005BB8: F6 44 24 08 01     test        byte ptr [esp+8],1
  10005BBD: 74 09              je          10005BC8
  10005BBF: 56                 push        esi
  10005BC0: E8 CF BF 00 00     call        10011B94
  10005BC5: 83 C4 04           add         esp,4
  10005BC8: 8B C6              mov         eax,esi
  10005BCA: 5E                 pop         esi
  10005BCB: C2 04 00           ret         4
  10005BCE: 90                 nop
  10005BCF: 90                 nop
  10005BD0: 81 EC 64 01 00 00  sub         esp,164h
  10005BD6: 53                 push        ebx
  10005BD7: 55                 push        ebp
  10005BD8: 56                 push        esi
  10005BD9: 8B F1              mov         esi,ecx
  10005BDB: 57                 push        edi
  10005BDC: 8D 8C 24 04 01 00  lea         ecx,[esp+00000104h]
            00
  10005BE3: 89 74 24 18        mov         dword ptr [esp+18h],esi
  10005BE7: E8 94 15 00 00     call        10007180
  10005BEC: 8B E8              mov         ebp,eax
  10005BEE: 89 6C 24 2C        mov         dword ptr [esp+2Ch],ebp
  10005BF2: C6 84 24 C8 00 00  mov         byte ptr [esp+000000C8h],0
            00 00
  10005BFA: C6 84 24 8C 00 00  mov         byte ptr [esp+0000008Ch],1
            00 01
  10005C02: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  10005C08: 6A 06              push        6
  10005C0A: 6A 60              push        60h
  10005C0C: 55                 push        ebp
  10005C0D: 6A 08              push        8
  10005C0F: 8D 44 24 60        lea         eax,[esp+60h]
  10005C13: 6A 00              push        0
  10005C15: 50                 push        eax
  10005C16: E8 C5 B4 FF FF     call        100010E0
  10005C1B: 33 DB              xor         ebx,ebx
  10005C1D: C6 44 24 69 12     mov         byte ptr [esp+69h],12h
  10005C22: 89 5C 24 1C        mov         dword ptr [esp+1Ch],ebx
  10005C26: 88 9C 24 CD 00 00  mov         byte ptr [esp+000000CDh],bl
            00
  10005C2D: 8D 8C 24 C8 00 00  lea         ecx,[esp+000000C8h]
            00
  10005C34: 51                 push        ecx
  10005C35: E8 66 F5 FF FF     call        100051A0
  10005C3A: 83 C4 04           add         esp,4
  10005C3D: 84 C0              test        al,al
  10005C3F: 0F 84 BB 02 00 00  je          10005F00
  10005C45: 88 9C 24 91 00 00  mov         byte ptr [esp+00000091h],bl
            00
  10005C4C: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10005C54: 8A 54 24 10        mov         dl,byte ptr [esp+10h]
  10005C58: 88 94 24 92 00 00  mov         byte ptr [esp+00000092h],dl
            00
  10005C5F: 33 DB              xor         ebx,ebx
  10005C61: 89 5C 24 24        mov         dword ptr [esp+24h],ebx
  10005C65: EB 1B              jmp         10005C82
  10005C67: 8A 54 24 10        mov         dl,byte ptr [esp+10h]
  10005C6B: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  10005C6F: 88 94 24 92 00 00  mov         byte ptr [esp+00000092h],dl
            00
  10005C76: 33 DB              xor         ebx,ebx
  10005C78: 89 5C 24 24        mov         dword ptr [esp+24h],ebx
  10005C7C: EB 04              jmp         10005C82
  10005C7E: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  10005C82: 88 9C 24 93 00 00  mov         byte ptr [esp+00000093h],bl
            00
  10005C89: 8D 84 24 8C 00 00  lea         eax,[esp+0000008Ch]
            00
  10005C90: 50                 push        eax
  10005C91: E8 0A F5 FF FF     call        100051A0
  10005C96: 83 C4 04           add         esp,4
  10005C99: 84 C0              test        al,al
  10005C9B: 0F 84 37 02 00 00  je          10005ED8
  10005CA1: 8A 84 24 95 00 00  mov         al,byte ptr [esp+00000095h]
            00
  10005CA8: 3C 05              cmp         al,5
  10005CAA: 0F 85 28 02 00 00  jne         10005ED8
  10005CB0: 8A 8C 24 95 00 00  mov         cl,byte ptr [esp+00000095h]
            00
  10005CB7: 8A 44 24 1C        mov         al,byte ptr [esp+1Ch]
  10005CBB: 88 44 24 31        mov         byte ptr [esp+31h],al
  10005CBF: 88 44 24 55        mov         byte ptr [esp+55h],al
  10005CC3: 8A 44 24 10        mov         al,byte ptr [esp+10h]
  10005CC7: 8A D3              mov         dl,bl
  10005CC9: 88 44 24 32        mov         byte ptr [esp+32h],al
  10005CCD: 88 44 24 56        mov         byte ptr [esp+56h],al
  10005CD1: 8A 44 24 6A        mov         al,byte ptr [esp+6Ah]
  10005CD5: 88 4C 24 34        mov         byte ptr [esp+34h],cl
  10005CD9: C0 E2 05           shl         dl,5
  10005CDC: 0A C2              or          al,dl
  10005CDE: 88 5C 24 33        mov         byte ptr [esp+33h],bl
  10005CE2: 88 44 24 6A        mov         byte ptr [esp+6Ah],al
  10005CE6: 8D 44 24 50        lea         eax,[esp+50h]
  10005CEA: 50                 push        eax
  10005CEB: 88 5C 24 5B        mov         byte ptr [esp+5Bh],bl
  10005CEF: C6 44 24 71 60     mov         byte ptr [esp+71h],60h
  10005CF4: E8 A7 F4 FF FF     call        100051A0
  10005CF9: 83 C4 04           add         esp,4
  10005CFC: 84 C0              test        al,al
  10005CFE: 0F 84 D4 01 00 00  je          10005ED8
  10005D04: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10005D07: 8D 45 10           lea         eax,[ebp+10h]
  10005D0A: 89 4C 24 35        mov         dword ptr [esp+35h],ecx
  10005D0E: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  10005D11: 89 54 24 39        mov         dword ptr [esp+39h],edx
  10005D15: 8B 08              mov         ecx,dword ptr [eax]
  10005D17: 89 4C 24 3E        mov         dword ptr [esp+3Eh],ecx
  10005D1B: 8B 50 04           mov         edx,dword ptr [eax+4]
  10005D1E: 89 54 24 42        mov         dword ptr [esp+42h],edx
  10005D22: 8B 48 08           mov         ecx,dword ptr [eax+8]
  10005D25: 89 4C 24 46        mov         dword ptr [esp+46h],ecx
  10005D29: 8B CE              mov         ecx,esi
  10005D2B: 8B 50 0C           mov         edx,dword ptr [eax+0Ch]
  10005D2E: 8D 44 24 30        lea         eax,[esp+30h]
  10005D32: 50                 push        eax
  10005D33: 89 54 24 4E        mov         dword ptr [esp+4Eh],edx
  10005D37: C6 44 24 41 00     mov         byte ptr [esp+41h],0
  10005D3C: C6 44 24 52 00     mov         byte ptr [esp+52h],0
  10005D41: E8 5A FA FF FF     call        100057A0
  10005D46: 85 C0              test        eax,eax
  10005D48: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10005D4C: 0F 84 86 01 00 00  je          10005ED8
  10005D52: 8B 86 C8 00 00 00  mov         eax,dword ptr [esi+000000C8h]
  10005D58: 8B 8E CC 00 00 00  mov         ecx,dword ptr [esi+000000CCh]
  10005D5E: 81 C6 C0 00 00 00  add         esi,0C0h
  10005D64: 2B C8              sub         ecx,eax
  10005D66: C1 F9 02           sar         ecx,2
  10005D69: 83 F9 01           cmp         ecx,1
  10005D6C: 8B F8              mov         edi,eax
  10005D6E: 0F 83 D4 00 00 00  jae         10005E48
  10005D74: 8B 56 04           mov         edx,dword ptr [esi+4]
  10005D77: 85 D2              test        edx,edx
  10005D79: 74 0C              je          10005D87
  10005D7B: 8B C8              mov         ecx,eax
  10005D7D: 2B CA              sub         ecx,edx
  10005D7F: C1 F9 02           sar         ecx,2
  10005D82: 83 F9 01           cmp         ecx,1
  10005D85: 77 05              ja          10005D8C
  10005D87: B9 01 00 00 00     mov         ecx,1
  10005D8C: 85 D2              test        edx,edx
  10005D8E: 75 04              jne         10005D94
  10005D90: 33 C0              xor         eax,eax
  10005D92: EB 05              jmp         10005D99
  10005D94: 2B C2              sub         eax,edx
  10005D96: C1 F8 02           sar         eax,2
  10005D99: 03 C1              add         eax,ecx
  10005D9B: 85 C0              test        eax,eax
  10005D9D: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10005DA1: 7D 02              jge         10005DA5
  10005DA3: 33 C0              xor         eax,eax
  10005DA5: 8D 14 85 00 00 00  lea         edx,[eax*4+00000000h]
            00
  10005DAC: 52                 push        edx
  10005DAD: E8 B9 BD 00 00     call        10011B6B
  10005DB2: 8B 5E 04           mov         ebx,dword ptr [esi+4]
  10005DB5: 83 C4 04           add         esp,4
  10005DB8: 3B DF              cmp         ebx,edi
  10005DBA: 89 44 24 28        mov         dword ptr [esp+28h],eax
  10005DBE: 8B E8              mov         ebp,eax
  10005DC0: 74 14              je          10005DD6
  10005DC2: 53                 push        ebx
  10005DC3: 55                 push        ebp
  10005DC4: E8 77 0D 00 00     call        10006B40
  10005DC9: 83 C3 04           add         ebx,4
  10005DCC: 83 C4 08           add         esp,8
  10005DCF: 83 C5 04           add         ebp,4
  10005DD2: 3B DF              cmp         ebx,edi
  10005DD4: 75 EC              jne         10005DC2
  10005DD6: 8D 44 24 14        lea         eax,[esp+14h]
  10005DDA: 8B CE              mov         ecx,esi
  10005DDC: 50                 push        eax
  10005DDD: 6A 01              push        1
  10005DDF: 55                 push        ebp
  10005DE0: E8 2B 0D 00 00     call        10006B10
  10005DE5: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10005DE8: 83 C5 04           add         ebp,4
  10005DEB: 55                 push        ebp
  10005DEC: 51                 push        ecx
  10005DED: 57                 push        edi
  10005DEE: 8B CE              mov         ecx,esi
  10005DF0: E8 EB 0C 00 00     call        10006AE0
  10005DF5: 8B 56 08           mov         edx,dword ptr [esi+8]
  10005DF8: 8B 46 04           mov         eax,dword ptr [esi+4]
  10005DFB: 52                 push        edx
  10005DFC: 50                 push        eax
  10005DFD: 8B CE              mov         ecx,esi
  10005DFF: E8 CC 0C 00 00     call        10006AD0
  10005E04: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10005E07: 51                 push        ecx
  10005E08: E8 87 BD 00 00     call        10011B94
  10005E0D: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10005E11: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  10005E15: 83 C4 04           add         esp,4
  10005E18: 8D 0C 90           lea         ecx,[eax+edx*4]
  10005E1B: 89 4E 0C           mov         dword ptr [esi+0Ch],ecx
  10005E1E: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10005E21: 85 C9              test        ecx,ecx
  10005E23: 75 04              jne         10005E29
  10005E25: 33 D2              xor         edx,edx
  10005E27: EB 08              jmp         10005E31
  10005E29: 8B 56 08           mov         edx,dword ptr [esi+8]
  10005E2C: 2B D1              sub         edx,ecx
  10005E2E: C1 FA 02           sar         edx,2
  10005E31: 8B 5C 24 24        mov         ebx,dword ptr [esp+24h]
  10005E35: 8B 6C 24 2C        mov         ebp,dword ptr [esp+2Ch]
  10005E39: 8D 54 90 04        lea         edx,[eax+edx*4+4]
  10005E3D: 89 46 04           mov         dword ptr [esi+4],eax
  10005E40: 89 56 08           mov         dword ptr [esi+8],edx
  10005E43: E9 90 00 00 00     jmp         10005ED8
  10005E48: 8B C8              mov         ecx,eax
  10005E4A: 2B CF              sub         ecx,edi
  10005E4C: C1 F9 02           sar         ecx,2
  10005E4F: 83 F9 01           cmp         ecx,1
  10005E52: 73 42              jae         10005E96
  10005E54: 8D 4F 04           lea         ecx,[edi+4]
  10005E57: 51                 push        ecx
  10005E58: 50                 push        eax
  10005E59: 57                 push        edi
  10005E5A: 8B CE              mov         ecx,esi
  10005E5C: E8 7F 0C 00 00     call        10006AE0
  10005E61: 8B 46 08           mov         eax,dword ptr [esi+8]
  10005E64: 8D 54 24 14        lea         edx,[esp+14h]
  10005E68: 8B C8              mov         ecx,eax
  10005E6A: 52                 push        edx
  10005E6B: 2B CF              sub         ecx,edi
  10005E6D: BA 01 00 00 00     mov         edx,1
  10005E72: C1 F9 02           sar         ecx,2
  10005E75: 2B D1              sub         edx,ecx
  10005E77: 8B CE              mov         ecx,esi
  10005E79: 52                 push        edx
  10005E7A: 50                 push        eax
  10005E7B: E8 90 0C 00 00     call        10006B10
  10005E80: 8B 46 08           mov         eax,dword ptr [esi+8]
  10005E83: 3B F8              cmp         edi,eax
  10005E85: 74 4D              je          10005ED4
  10005E87: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10005E8B: 89 0F              mov         dword ptr [edi],ecx
  10005E8D: 83 C7 04           add         edi,4
  10005E90: 3B F8              cmp         edi,eax
  10005E92: 75 F3              jne         10005E87
  10005E94: EB 3E              jmp         10005ED4
  10005E96: 8D 48 FC           lea         ecx,[eax-4]
  10005E99: 50                 push        eax
  10005E9A: 50                 push        eax
  10005E9B: 89 4C 24 28        mov         dword ptr [esp+28h],ecx
  10005E9F: 51                 push        ecx
  10005EA0: 8B CE              mov         ecx,esi
  10005EA2: E8 39 0C 00 00     call        10006AE0
  10005EA7: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10005EAA: 8D 41 FC           lea         eax,[ecx-4]
  10005EAD: 3B F8              cmp         edi,eax
  10005EAF: 74 0F              je          10005EC0
  10005EB1: 8B 50 FC           mov         edx,dword ptr [eax-4]
  10005EB4: 83 E8 04           sub         eax,4
  10005EB7: 83 E9 04           sub         ecx,4
  10005EBA: 3B C7              cmp         eax,edi
  10005EBC: 89 11              mov         dword ptr [ecx],edx
  10005EBE: 75 F1              jne         10005EB1
  10005EC0: 8D 47 04           lea         eax,[edi+4]
  10005EC3: 3B F8              cmp         edi,eax
  10005EC5: 74 0D              je          10005ED4
  10005EC7: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10005ECB: 89 0F              mov         dword ptr [edi],ecx
  10005ECD: 83 C7 04           add         edi,4
  10005ED0: 3B F8              cmp         edi,eax
  10005ED2: 75 F3              jne         10005EC7
  10005ED4: 83 46 08 04        add         dword ptr [esi+8],4
  10005ED8: 43                 inc         ebx
  10005ED9: 83 FB 08           cmp         ebx,8
  10005EDC: 89 5C 24 24        mov         dword ptr [esp+24h],ebx
  10005EE0: 0F 82 98 FD FF FF  jb          10005C7E
  10005EE6: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10005EEA: 40                 inc         eax
  10005EEB: 83 F8 10           cmp         eax,10h
  10005EEE: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10005EF2: 0F 82 6F FD FF FF  jb          10005C67
  10005EF8: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  10005EFC: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  10005F00: 43                 inc         ebx
  10005F01: 81 FB 00 01 00 00  cmp         ebx,100h
  10005F07: 89 5C 24 1C        mov         dword ptr [esp+1Ch],ebx
  10005F0B: 0F 82 15 FD FF FF  jb          10005C26
  10005F11: 5F                 pop         edi
  10005F12: 5E                 pop         esi
  10005F13: 5D                 pop         ebp
  10005F14: 5B                 pop         ebx
  10005F15: 81 C4 64 01 00 00  add         esp,164h
  10005F1B: C3                 ret
  10005F1C: 90                 nop
  10005F1D: 90                 nop
  10005F1E: 90                 nop
  10005F1F: 90                 nop
  10005F20: 81 EC 60 01 00 00  sub         esp,160h
  10005F26: 53                 push        ebx
  10005F27: 55                 push        ebp
  10005F28: 8B D9              mov         ebx,ecx
  10005F2A: 56                 push        esi
  10005F2B: 57                 push        edi
  10005F2C: 8D 8C 24 00 01 00  lea         ecx,[esp+00000100h]
            00
  10005F33: 89 5C 24 20        mov         dword ptr [esp+20h],ebx
  10005F37: E8 44 12 00 00     call        10007180
  10005F3C: 8B E8              mov         ebp,eax
  10005F3E: B9 1E 00 00 00     mov         ecx,1Eh
  10005F43: 33 C0              xor         eax,eax
  10005F45: 8D BC 24 88 00 00  lea         edi,[esp+00000088h]
            00
  10005F4C: F3 AB              rep stos    dword ptr es:[edi]
  10005F4E: 8D 84 24 88 00 00  lea         eax,[esp+00000088h]
            00
  10005F55: 89 6C 24 28        mov         dword ptr [esp+28h],ebp
  10005F59: 50                 push        eax
  10005F5A: 6A 78              push        78h
  10005F5C: FF 15 E0 91 01 10  call        dword ptr ds:[100191E0h]    ; KERNEL32.dll!GetLogicalDriveStringsA
  10005F62: 8D 84 24 88 00 00  lea         eax,[esp+00000088h]
            00
  10005F69: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10005F6D: 8A 08              mov         cl,byte ptr [eax]
  10005F6F: 50                 push        eax
  10005F70: 88 4C 24 17        mov         byte ptr [esp+17h],cl
  10005F74: FF 15 E4 91 01 10  call        dword ptr ds:[100191E4h]    ; KERNEL32.dll!GetDriveTypeA
  10005F7A: 83 F8 05           cmp         eax,5
  10005F7D: 0F 85 33 02 00 00  jne         100061B6
  10005F83: 8B 8B D0 00 00 00  mov         ecx,dword ptr [ebx+000000D0h]
  10005F89: 6A 06              push        6
  10005F8B: 6A 60              push        60h
  10005F8D: 55                 push        ebp
  10005F8E: 6A 08              push        8
  10005F90: 8D 54 24 5C        lea         edx,[esp+5Ch]
  10005F94: 6A 00              push        0
  10005F96: 52                 push        edx
  10005F97: E8 44 B1 FF FF     call        100010E0
  10005F9C: 8A 44 24 13        mov         al,byte ptr [esp+13h]
  10005FA0: 8D 4C 24 4C        lea         ecx,[esp+4Ch]
  10005FA4: 51                 push        ecx
  10005FA5: 88 44 24 58        mov         byte ptr [esp+58h],al
  10005FA9: C6 44 24 69 12     mov         byte ptr [esp+69h],12h
  10005FAE: C6 44 24 6D 60     mov         byte ptr [esp+6Dh],60h
  10005FB3: E8 E8 F1 FF FF     call        100051A0
  10005FB8: 83 C4 04           add         esp,4
  10005FBB: 84 C0              test        al,al
  10005FBD: 0F 84 F3 01 00 00  je          100061B6
  10005FC3: B9 07 00 00 00     mov         ecx,7
  10005FC8: 33 C0              xor         eax,eax
  10005FCA: 8D 7C 24 2C        lea         edi,[esp+2Ch]
  10005FCE: F3 AB              rep stos    dword ptr es:[edi]
  10005FD0: 66 AB              stos        word ptr es:[edi]
  10005FD2: AA                 stos        byte ptr es:[edi]
  10005FD3: 8B 55 08           mov         edx,dword ptr [ebp+8]
  10005FD6: 8D 4D 10           lea         ecx,[ebp+10h]
  10005FD9: 89 54 24 31        mov         dword ptr [esp+31h],edx
  10005FDD: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10005FE0: 89 44 24 35        mov         dword ptr [esp+35h],eax
  10005FE4: 8B 11              mov         edx,dword ptr [ecx]
  10005FE6: 89 54 24 3A        mov         dword ptr [esp+3Ah],edx
  10005FEA: 8B 41 04           mov         eax,dword ptr [ecx+4]
  10005FED: 89 44 24 3E        mov         dword ptr [esp+3Eh],eax
  10005FF1: 8B 51 08           mov         edx,dword ptr [ecx+8]
  10005FF4: 89 54 24 42        mov         dword ptr [esp+42h],edx
  10005FF8: 8A 54 24 13        mov         dl,byte ptr [esp+13h]
  10005FFC: 8B 41 0C           mov         eax,dword ptr [ecx+0Ch]
  10005FFF: C6 44 24 39 00     mov         byte ptr [esp+39h],0
  10006004: 89 44 24 46        mov         dword ptr [esp+46h],eax
  10006008: C6 44 24 4A 00     mov         byte ptr [esp+4Ah],0
  1000600D: 8A 4D 00           mov         cl,byte ptr [ebp]
  10006010: 8D 44 24 2C        lea         eax,[esp+2Ch]
  10006014: 88 4C 24 30        mov         byte ptr [esp+30h],cl
  10006018: 50                 push        eax
  10006019: 8B CB              mov         ecx,ebx
  1000601B: 88 54 24 30        mov         byte ptr [esp+30h],dl
  1000601F: E8 7C F7 FF FF     call        100057A0
  10006024: 85 C0              test        eax,eax
  10006026: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1000602A: 0F 84 86 01 00 00  je          100061B6
  10006030: 8B 83 C8 00 00 00  mov         eax,dword ptr [ebx+000000C8h]
  10006036: 8B 8B CC 00 00 00  mov         ecx,dword ptr [ebx+000000CCh]
  1000603C: 8D B3 C0 00 00 00  lea         esi,[ebx+000000C0h]
  10006042: 2B C8              sub         ecx,eax
  10006044: C1 F9 02           sar         ecx,2
  10006047: 83 F9 01           cmp         ecx,1
  1000604A: 8B F8              mov         edi,eax
  1000604C: 0F 83 D4 00 00 00  jae         10006126
  10006052: 8B 56 04           mov         edx,dword ptr [esi+4]
  10006055: 85 D2              test        edx,edx
  10006057: 74 0C              je          10006065
  10006059: 8B C8              mov         ecx,eax
  1000605B: 2B CA              sub         ecx,edx
  1000605D: C1 F9 02           sar         ecx,2
  10006060: 83 F9 01           cmp         ecx,1
  10006063: 77 05              ja          1000606A
  10006065: B9 01 00 00 00     mov         ecx,1
  1000606A: 85 D2              test        edx,edx
  1000606C: 75 04              jne         10006072
  1000606E: 33 C0              xor         eax,eax
  10006070: EB 05              jmp         10006077
  10006072: 2B C2              sub         eax,edx
  10006074: C1 F8 02           sar         eax,2
  10006077: 03 C1              add         eax,ecx
  10006079: 85 C0              test        eax,eax
  1000607B: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  1000607F: 7D 02              jge         10006083
  10006081: 33 C0              xor         eax,eax
  10006083: 8D 14 85 00 00 00  lea         edx,[eax*4+00000000h]
            00
  1000608A: 52                 push        edx
  1000608B: E8 DB BA 00 00     call        10011B6B
  10006090: 8B 5E 04           mov         ebx,dword ptr [esi+4]
  10006093: 83 C4 04           add         esp,4
  10006096: 3B DF              cmp         ebx,edi
  10006098: 89 44 24 24        mov         dword ptr [esp+24h],eax
  1000609C: 8B E8              mov         ebp,eax
  1000609E: 74 14              je          100060B4
  100060A0: 53                 push        ebx
  100060A1: 55                 push        ebp
  100060A2: E8 99 0A 00 00     call        10006B40
  100060A7: 83 C3 04           add         ebx,4
  100060AA: 83 C4 08           add         esp,8
  100060AD: 83 C5 04           add         ebp,4
  100060B0: 3B DF              cmp         ebx,edi
  100060B2: 75 EC              jne         100060A0
  100060B4: 8D 44 24 14        lea         eax,[esp+14h]
  100060B8: 8B CE              mov         ecx,esi
  100060BA: 50                 push        eax
  100060BB: 6A 01              push        1
  100060BD: 55                 push        ebp
  100060BE: E8 4D 0A 00 00     call        10006B10
  100060C3: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  100060C6: 83 C5 04           add         ebp,4
  100060C9: 55                 push        ebp
  100060CA: 51                 push        ecx
  100060CB: 57                 push        edi
  100060CC: 8B CE              mov         ecx,esi
  100060CE: E8 0D 0A 00 00     call        10006AE0
  100060D3: 8B 56 08           mov         edx,dword ptr [esi+8]
  100060D6: 8B 46 04           mov         eax,dword ptr [esi+4]
  100060D9: 52                 push        edx
  100060DA: 50                 push        eax
  100060DB: 8B CE              mov         ecx,esi
  100060DD: E8 EE 09 00 00     call        10006AD0
  100060E2: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100060E5: 51                 push        ecx
  100060E6: E8 A9 BA 00 00     call        10011B94
  100060EB: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  100060EF: 8B 54 24 20        mov         edx,dword ptr [esp+20h]
  100060F3: 83 C4 04           add         esp,4
  100060F6: 8D 0C 90           lea         ecx,[eax+edx*4]
  100060F9: 89 4E 0C           mov         dword ptr [esi+0Ch],ecx
  100060FC: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100060FF: 85 C9              test        ecx,ecx
  10006101: 75 04              jne         10006107
  10006103: 33 D2              xor         edx,edx
  10006105: EB 08              jmp         1000610F
  10006107: 8B 56 08           mov         edx,dword ptr [esi+8]
  1000610A: 2B D1              sub         edx,ecx
  1000610C: C1 FA 02           sar         edx,2
  1000610F: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  10006113: 8B 6C 24 28        mov         ebp,dword ptr [esp+28h]
  10006117: 8D 54 90 04        lea         edx,[eax+edx*4+4]
  1000611B: 89 46 04           mov         dword ptr [esi+4],eax
  1000611E: 89 56 08           mov         dword ptr [esi+8],edx
  10006121: E9 90 00 00 00     jmp         100061B6
  10006126: 8B C8              mov         ecx,eax
  10006128: 2B CF              sub         ecx,edi
  1000612A: C1 F9 02           sar         ecx,2
  1000612D: 83 F9 01           cmp         ecx,1
  10006130: 73 42              jae         10006174
  10006132: 8D 4F 04           lea         ecx,[edi+4]
  10006135: 51                 push        ecx
  10006136: 50                 push        eax
  10006137: 57                 push        edi
  10006138: 8B CE              mov         ecx,esi
  1000613A: E8 A1 09 00 00     call        10006AE0
  1000613F: 8B 46 08           mov         eax,dword ptr [esi+8]
  10006142: 8D 54 24 14        lea         edx,[esp+14h]
  10006146: 8B C8              mov         ecx,eax
  10006148: 52                 push        edx
  10006149: 2B CF              sub         ecx,edi
  1000614B: BA 01 00 00 00     mov         edx,1
  10006150: C1 F9 02           sar         ecx,2
  10006153: 2B D1              sub         edx,ecx
  10006155: 8B CE              mov         ecx,esi
  10006157: 52                 push        edx
  10006158: 50                 push        eax
  10006159: E8 B2 09 00 00     call        10006B10
  1000615E: 8B 46 08           mov         eax,dword ptr [esi+8]
  10006161: 3B F8              cmp         edi,eax
  10006163: 74 4D              je          100061B2
  10006165: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10006169: 89 0F              mov         dword ptr [edi],ecx
  1000616B: 83 C7 04           add         edi,4
  1000616E: 3B F8              cmp         edi,eax
  10006170: 75 F3              jne         10006165
  10006172: EB 3E              jmp         100061B2
  10006174: 8D 48 FC           lea         ecx,[eax-4]
  10006177: 50                 push        eax
  10006178: 50                 push        eax
  10006179: 89 4C 24 24        mov         dword ptr [esp+24h],ecx
  1000617D: 51                 push        ecx
  1000617E: 8B CE              mov         ecx,esi
  10006180: E8 5B 09 00 00     call        10006AE0
  10006185: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10006188: 8D 41 FC           lea         eax,[ecx-4]
  1000618B: 3B F8              cmp         edi,eax
  1000618D: 74 0F              je          1000619E
  1000618F: 8B 50 FC           mov         edx,dword ptr [eax-4]
  10006192: 83 E8 04           sub         eax,4
  10006195: 83 E9 04           sub         ecx,4
  10006198: 3B C7              cmp         eax,edi
  1000619A: 89 11              mov         dword ptr [ecx],edx
  1000619C: 75 F1              jne         1000618F
  1000619E: 8D 47 04           lea         eax,[edi+4]
  100061A1: 3B F8              cmp         edi,eax
  100061A3: 74 0D              je          100061B2
  100061A5: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100061A9: 89 0F              mov         dword ptr [edi],ecx
  100061AB: 83 C7 04           add         edi,4
  100061AE: 3B F8              cmp         edi,eax
  100061B0: 75 F3              jne         100061A5
  100061B2: 83 46 08 04        add         dword ptr [esi+8],4
  100061B6: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  100061BA: 8A 4C 24 13        mov         cl,byte ptr [esp+13h]
  100061BE: 83 C0 04           add         eax,4
  100061C1: 84 C9              test        cl,cl
  100061C3: 89 44 24 18        mov         dword ptr [esp+18h],eax
  100061C7: 0F 85 A0 FD FF FF  jne         10005F6D
  100061CD: 5F                 pop         edi
  100061CE: 5E                 pop         esi
  100061CF: 5D                 pop         ebp
  100061D0: 5B                 pop         ebx
  100061D1: 81 C4 60 01 00 00  add         esp,160h
  100061D7: C3                 ret
  100061D8: 90                 nop
  100061D9: 90                 nop
  100061DA: 90                 nop
  100061DB: 90                 nop
  100061DC: 90                 nop
  100061DD: 90                 nop
  100061DE: 90                 nop
  100061DF: 90                 nop
  100061E0: 6A FF              push        0FFFFFFFFh
  100061E2: 68 FB 80 01 10     push        100180FBh
  100061E7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100061ED: 50                 push        eax
  100061EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100061F5: 83 EC 34           sub         esp,34h
  100061F8: 53                 push        ebx
  100061F9: 55                 push        ebp
  100061FA: 8B E9              mov         ebp,ecx
  100061FC: 32 DB              xor         bl,bl
  100061FE: 56                 push        esi
  100061FF: 57                 push        edi
  10006200: 89 6C 24 20        mov         dword ptr [esp+20h],ebp
  10006204: 88 5C 24 13        mov         byte ptr [esp+13h],bl
  10006208: B9 07 00 00 00     mov         ecx,7
  1000620D: 33 C0              xor         eax,eax
  1000620F: 8D 7C 24 24        lea         edi,[esp+24h]
  10006213: 6A 50              push        50h
  10006215: F3 AB              rep stos    dword ptr es:[edi]
  10006217: 66 AB              stos        word ptr es:[edi]
  10006219: AA                 stos        byte ptr es:[edi]
  1000621A: 88 5C 24 2A        mov         byte ptr [esp+2Ah],bl
  1000621E: E8 48 B9 00 00     call        10011B6B
  10006223: 83 C4 04           add         esp,4
  10006226: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  1000622A: 85 C0              test        eax,eax
  1000622C: C7 44 24 4C 00 00  mov         dword ptr [esp+4Ch],0
            00 00
  10006234: 74 23              je          10006259
  10006236: 83 EC 20           sub         esp,20h
  10006239: B9 07 00 00 00     mov         ecx,7
  1000623E: 8D 74 24 44        lea         esi,[esp+44h]
  10006242: 8B FC              mov         edi,esp
  10006244: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006246: 8B 95 D0 00 00 00  mov         edx,dword ptr [ebp+000000D0h]
  1000624C: 8B C8              mov         ecx,eax
  1000624E: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10006250: 52                 push        edx
  10006251: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10006252: E8 B9 BC FF FF     call        10001F10
  10006257: EB 02              jmp         1000625B
  10006259: 33 C0              xor         eax,eax
  1000625B: 8D 70 08           lea         esi,[eax+8]
  1000625E: B9 07 00 00 00     mov         ecx,7
  10006263: 8D 7C 24 24        lea         edi,[esp+24h]
  10006267: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1000626B: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000626D: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  1000626F: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10006270: 8A 4C 24 32        mov         cl,byte ptr [esp+32h]
  10006274: C7 44 24 4C FF FF  mov         dword ptr [esp+4Ch],0FFFFFFFFh
            FF FF
  1000627C: 84 C9              test        cl,cl
  1000627E: 75 16              jne         10006296
  10006280: 85 C0              test        eax,eax
  10006282: 0F 84 94 01 00 00  je          1000641C
  10006288: 8B 10              mov         edx,dword ptr [eax]
  1000628A: 6A 01              push        1
  1000628C: 8B C8              mov         ecx,eax
  1000628E: FF 52 58           call        dword ptr [edx+58h]
  10006291: E9 86 01 00 00     jmp         1000641C
  10006296: 8B 85 C8 00 00 00  mov         eax,dword ptr [ebp+000000C8h]
  1000629C: 8B 8D CC 00 00 00  mov         ecx,dword ptr [ebp+000000CCh]
  100062A2: 8D B5 C0 00 00 00  lea         esi,[ebp+000000C0h]
  100062A8: 2B C8              sub         ecx,eax
  100062AA: C1 F9 02           sar         ecx,2
  100062AD: 83 F9 01           cmp         ecx,1
  100062B0: 8B F8              mov         edi,eax
  100062B2: 0F 83 D4 00 00 00  jae         1000638C
  100062B8: 8B 56 04           mov         edx,dword ptr [esi+4]
  100062BB: 85 D2              test        edx,edx
  100062BD: 74 0C              je          100062CB
  100062BF: 8B C8              mov         ecx,eax
  100062C1: 2B CA              sub         ecx,edx
  100062C3: C1 F9 02           sar         ecx,2
  100062C6: 83 F9 01           cmp         ecx,1
  100062C9: 77 05              ja          100062D0
  100062CB: B9 01 00 00 00     mov         ecx,1
  100062D0: 85 D2              test        edx,edx
  100062D2: 75 04              jne         100062D8
  100062D4: 33 C0              xor         eax,eax
  100062D6: EB 05              jmp         100062DD
  100062D8: 2B C2              sub         eax,edx
  100062DA: C1 F8 02           sar         eax,2
  100062DD: 03 C1              add         eax,ecx
  100062DF: 85 C0              test        eax,eax
  100062E1: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  100062E5: 7D 02              jge         100062E9
  100062E7: 33 C0              xor         eax,eax
  100062E9: 8D 14 85 00 00 00  lea         edx,[eax*4+00000000h]
            00
  100062F0: 52                 push        edx
  100062F1: E8 75 B8 00 00     call        10011B6B
  100062F6: 8B 5E 04           mov         ebx,dword ptr [esi+4]
  100062F9: 83 C4 04           add         esp,4
  100062FC: 3B DF              cmp         ebx,edi
  100062FE: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10006302: 8B E8              mov         ebp,eax
  10006304: 74 14              je          1000631A
  10006306: 53                 push        ebx
  10006307: 55                 push        ebp
  10006308: E8 33 08 00 00     call        10006B40
  1000630D: 83 C3 04           add         ebx,4
  10006310: 83 C4 08           add         esp,8
  10006313: 83 C5 04           add         ebp,4
  10006316: 3B DF              cmp         ebx,edi
  10006318: 75 EC              jne         10006306
  1000631A: 8D 44 24 14        lea         eax,[esp+14h]
  1000631E: 8B CE              mov         ecx,esi
  10006320: 50                 push        eax
  10006321: 6A 01              push        1
  10006323: 55                 push        ebp
  10006324: E8 E7 07 00 00     call        10006B10
  10006329: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000632C: 83 C5 04           add         ebp,4
  1000632F: 55                 push        ebp
  10006330: 51                 push        ecx
  10006331: 57                 push        edi
  10006332: 8B CE              mov         ecx,esi
  10006334: E8 A7 07 00 00     call        10006AE0
  10006339: 8B 56 08           mov         edx,dword ptr [esi+8]
  1000633C: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000633F: 52                 push        edx
  10006340: 50                 push        eax
  10006341: 8B CE              mov         ecx,esi
  10006343: E8 88 07 00 00     call        10006AD0
  10006348: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000634B: 51                 push        ecx
  1000634C: E8 43 B8 00 00     call        10011B94
  10006351: 8B 54 24 1C        mov         edx,dword ptr [esp+1Ch]
  10006355: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10006359: 83 C4 04           add         esp,4
  1000635C: 8D 0C 82           lea         ecx,[edx+eax*4]
  1000635F: 8B 46 04           mov         eax,dword ptr [esi+4]
  10006362: 85 C0              test        eax,eax
  10006364: 89 4E 0C           mov         dword ptr [esi+0Ch],ecx
  10006367: 75 04              jne         1000636D
  10006369: 33 C9              xor         ecx,ecx
  1000636B: EB 08              jmp         10006375
  1000636D: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10006370: 2B C8              sub         ecx,eax
  10006372: C1 F9 02           sar         ecx,2
  10006375: 8B 6C 24 20        mov         ebp,dword ptr [esp+20h]
  10006379: 8A 5C 24 13        mov         bl,byte ptr [esp+13h]
  1000637D: 8D 44 8A 04        lea         eax,[edx+ecx*4+4]
  10006381: 89 56 04           mov         dword ptr [esi+4],edx
  10006384: 89 46 08           mov         dword ptr [esi+8],eax
  10006387: E9 90 00 00 00     jmp         1000641C
  1000638C: 8B C8              mov         ecx,eax
  1000638E: 2B CF              sub         ecx,edi
  10006390: C1 F9 02           sar         ecx,2
  10006393: 83 F9 01           cmp         ecx,1
  10006396: 73 42              jae         100063DA
  10006398: 8D 4F 04           lea         ecx,[edi+4]
  1000639B: 51                 push        ecx
  1000639C: 50                 push        eax
  1000639D: 57                 push        edi
  1000639E: 8B CE              mov         ecx,esi
  100063A0: E8 3B 07 00 00     call        10006AE0
  100063A5: 8B 46 08           mov         eax,dword ptr [esi+8]
  100063A8: 8D 54 24 14        lea         edx,[esp+14h]
  100063AC: 8B C8              mov         ecx,eax
  100063AE: 52                 push        edx
  100063AF: 2B CF              sub         ecx,edi
  100063B1: BA 01 00 00 00     mov         edx,1
  100063B6: C1 F9 02           sar         ecx,2
  100063B9: 2B D1              sub         edx,ecx
  100063BB: 8B CE              mov         ecx,esi
  100063BD: 52                 push        edx
  100063BE: 50                 push        eax
  100063BF: E8 4C 07 00 00     call        10006B10
  100063C4: 8B 46 08           mov         eax,dword ptr [esi+8]
  100063C7: 3B F8              cmp         edi,eax
  100063C9: 74 4D              je          10006418
  100063CB: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100063CF: 89 0F              mov         dword ptr [edi],ecx
  100063D1: 83 C7 04           add         edi,4
  100063D4: 3B F8              cmp         edi,eax
  100063D6: 75 F3              jne         100063CB
  100063D8: EB 3E              jmp         10006418
  100063DA: 8D 48 FC           lea         ecx,[eax-4]
  100063DD: 50                 push        eax
  100063DE: 50                 push        eax
  100063DF: 89 4C 24 24        mov         dword ptr [esp+24h],ecx
  100063E3: 51                 push        ecx
  100063E4: 8B CE              mov         ecx,esi
  100063E6: E8 F5 06 00 00     call        10006AE0
  100063EB: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  100063EE: 8D 41 FC           lea         eax,[ecx-4]
  100063F1: 3B F8              cmp         edi,eax
  100063F3: 74 0F              je          10006404
  100063F5: 8B 50 FC           mov         edx,dword ptr [eax-4]
  100063F8: 83 E8 04           sub         eax,4
  100063FB: 83 E9 04           sub         ecx,4
  100063FE: 3B C7              cmp         eax,edi
  10006400: 89 11              mov         dword ptr [ecx],edx
  10006402: 75 F1              jne         100063F5
  10006404: 8D 47 04           lea         eax,[edi+4]
  10006407: 3B F8              cmp         edi,eax
  10006409: 74 0D              je          10006418
  1000640B: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000640F: 89 0F              mov         dword ptr [edi],ecx
  10006411: 83 C7 04           add         edi,4
  10006414: 3B F8              cmp         edi,eax
  10006416: 75 F3              jne         1000640B
  10006418: 83 46 08 04        add         dword ptr [esi+8],4
  1000641C: FE C3              inc         bl
  1000641E: 80 FB 09           cmp         bl,9
  10006421: 88 5C 24 13        mov         byte ptr [esp+13h],bl
  10006425: 0F 86 DD FD FF FF  jbe         10006208
  1000642B: 8B 4C 24 44        mov         ecx,dword ptr [esp+44h]
  1000642F: 5F                 pop         edi
  10006430: 5E                 pop         esi
  10006431: 5D                 pop         ebp
  10006432: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006439: 5B                 pop         ebx
  1000643A: 83 C4 40           add         esp,40h
  1000643D: C3                 ret
  1000643E: 90                 nop
  1000643F: 90                 nop
  10006440: 8B 91 C4 00 00 00  mov         edx,dword ptr [ecx+000000C4h]
  10006446: 85 D2              test        edx,edx
  10006448: 75 03              jne         1000644D
  1000644A: 33 C0              xor         eax,eax
  1000644C: C3                 ret
  1000644D: 8B 81 C8 00 00 00  mov         eax,dword ptr [ecx+000000C8h]
  10006453: 2B C2              sub         eax,edx
  10006455: C1 F8 02           sar         eax,2
  10006458: C3                 ret
  10006459: 90                 nop
  1000645A: 90                 nop
  1000645B: 90                 nop
  1000645C: 90                 nop
  1000645D: 90                 nop
  1000645E: 90                 nop
  1000645F: 90                 nop
  10006460: 83 EC 44           sub         esp,44h
  10006463: 53                 push        ebx
  10006464: 56                 push        esi
  10006465: 57                 push        edi
  10006466: 8B F1              mov         esi,ecx
  10006468: 33 FF              xor         edi,edi
  1000646A: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  10006470: 85 C0              test        eax,eax
  10006472: 74 22              je          10006496
  10006474: 8B 8E C8 00 00 00  mov         ecx,dword ptr [esi+000000C8h]
  1000647A: 2B C8              sub         ecx,eax
  1000647C: C1 F9 02           sar         ecx,2
  1000647F: 3B F9              cmp         edi,ecx
  10006481: 73 13              jae         10006496
  10006483: 8B D0              mov         edx,eax
  10006485: 8B 0C BA           mov         ecx,dword ptr [edx+edi*4]
  10006488: 85 C9              test        ecx,ecx
  1000648A: 74 07              je          10006493
  1000648C: 8B 01              mov         eax,dword ptr [ecx]
  1000648E: 6A 01              push        1
  10006490: FF 50 58           call        dword ptr [eax+58h]
  10006493: 47                 inc         edi
  10006494: EB D4              jmp         1000646A
  10006496: 8B 96 C8 00 00 00  mov         edx,dword ptr [esi+000000C8h]
  1000649C: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  100064A2: 8B C2              mov         eax,edx
  100064A4: 3B C2              cmp         eax,edx
  100064A6: 74 0E              je          100064B6
  100064A8: 8B 38              mov         edi,dword ptr [eax]
  100064AA: 83 C0 04           add         eax,4
  100064AD: 89 39              mov         dword ptr [ecx],edi
  100064AF: 83 C1 04           add         ecx,4
  100064B2: 3B C2              cmp         eax,edx
  100064B4: 75 F2              jne         100064A8
  100064B6: 8B 96 C8 00 00 00  mov         edx,dword ptr [esi+000000C8h]
  100064BC: 89 8E C8 00 00 00  mov         dword ptr [esi+000000C8h],ecx
  100064C2: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  100064C8: 89 54 24 0C        mov         dword ptr [esp+0Ch],edx
  100064CC: 8B 01              mov         eax,dword ptr [ecx]
  100064CE: FF 50 04           call        dword ptr [eax+4]
  100064D1: 84 C0              test        al,al
  100064D3: 75 0B              jne         100064E0
  100064D5: 5F                 pop         edi
  100064D6: 5E                 pop         esi
  100064D7: 32 C0              xor         al,al
  100064D9: 5B                 pop         ebx
  100064DA: 83 C4 44           add         esp,44h
  100064DD: C2 04 00           ret         4
  100064E0: 6A 01              push        1
  100064E2: 8B CE              mov         ecx,esi
  100064E4: E8 C7 EE FF FF     call        100053B0
  100064E9: 8B CE              mov         ecx,esi
  100064EB: E8 F0 FC FF FF     call        100061E0
  100064F0: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  100064F6: E8 95 EC FF FF     call        10005190
  100064FB: 83 F8 02           cmp         eax,2
  100064FE: 8B CE              mov         ecx,esi
  10006500: 75 07              jne         10006509
  10006502: E8 19 FA FF FF     call        10005F20
  10006507: EB 05              jmp         1000650E
  10006509: E8 C2 F6 FF FF     call        10005BD0
  1000650E: 6A 00              push        0
  10006510: 8B CE              mov         ecx,esi
  10006512: E8 99 EE FF FF     call        100053B0
  10006517: 8B CE              mov         ecx,esi
  10006519: 33 FF              xor         edi,edi
  1000651B: E8 20 FF FF FF     call        10006440
  10006520: 8B 5C 24 54        mov         ebx,dword ptr [esp+54h]
  10006524: 85 C0              test        eax,eax
  10006526: 76 6C              jbe         10006594
  10006528: 8D 4C 24 30        lea         ecx,[esp+30h]
  1000652C: 51                 push        ecx
  1000652D: 57                 push        edi
  1000652E: 8B CE              mov         ecx,esi
  10006530: E8 3B EF FF FF     call        10005470
  10006535: 8A 4C 24 3D        mov         cl,byte ptr [esp+3Dh]
  10006539: 8B 54 24 35        mov         edx,dword ptr [esp+35h]
  1000653D: 8B 44 24 39        mov         eax,dword ptr [esp+39h]
  10006541: 88 4C 24 1C        mov         byte ptr [esp+1Ch],cl
  10006545: 8B 4C 24 46        mov         ecx,dword ptr [esp+46h]
  10006549: 89 54 24 14        mov         dword ptr [esp+14h],edx
  1000654D: 8B 54 24 3E        mov         edx,dword ptr [esp+3Eh]
  10006551: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10006555: 8B 44 24 42        mov         eax,dword ptr [esp+42h]
  10006559: 89 4C 24 25        mov         dword ptr [esp+25h],ecx
  1000655D: 89 54 24 1D        mov         dword ptr [esp+1Dh],edx
  10006561: 8B 54 24 4A        mov         edx,dword ptr [esp+4Ah]
  10006565: 89 44 24 21        mov         dword ptr [esp+21h],eax
  10006569: 8A 44 24 4E        mov         al,byte ptr [esp+4Eh]
  1000656D: 8D 4C 24 10        lea         ecx,[esp+10h]
  10006571: 89 7C 24 10        mov         dword ptr [esp+10h],edi
  10006575: 51                 push        ecx
  10006576: 89 54 24 2D        mov         dword ptr [esp+2Dh],edx
  1000657A: 88 44 24 31        mov         byte ptr [esp+31h],al
  1000657E: FF D3              call        ebx
  10006580: 84 C0              test        al,al
  10006582: 0F 84 4D FF FF FF  je          100064D5
  10006588: 8B CE              mov         ecx,esi
  1000658A: 47                 inc         edi
  1000658B: E8 B0 FE FF FF     call        10006440
  10006590: 3B F8              cmp         edi,eax
  10006592: 72 94              jb          10006528
  10006594: 6A 00              push        0
  10006596: FF D3              call        ebx
  10006598: 5F                 pop         edi
  10006599: 5E                 pop         esi
  1000659A: B0 01              mov         al,1
  1000659C: 5B                 pop         ebx
  1000659D: 83 C4 44           add         esp,44h
  100065A0: C2 04 00           ret         4
  100065A3: 90                 nop
  100065A4: 90                 nop
  100065A5: 90                 nop
  100065A6: 90                 nop
  100065A7: 90                 nop
  100065A8: 90                 nop
  100065A9: 90                 nop
  100065AA: 90                 nop
  100065AB: 90                 nop
  100065AC: 90                 nop
  100065AD: 90                 nop
  100065AE: 90                 nop
  100065AF: 90                 nop
  100065B0: 56                 push        esi
  100065B1: 8B F1              mov         esi,ecx
  100065B3: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  100065B9: 8B 01              mov         eax,dword ptr [ecx]
  100065BB: FF 50 04           call        dword ptr [eax+4]
  100065BE: 84 C0              test        al,al
  100065C0: 75 09              jne         100065CB
  100065C2: B8 13 00 00 00     mov         eax,13h
  100065C7: 5E                 pop         esi
  100065C8: C2 0C 00           ret         0Ch
  100065CB: 8B CE              mov         ecx,esi
  100065CD: E8 AE ED FF FF     call        10005380
  100065D2: 84 C0              test        al,al
  100065D4: 74 09              je          100065DF
  100065D6: B8 19 00 00 00     mov         eax,19h
  100065DB: 5E                 pop         esi
  100065DC: C2 0C 00           ret         0Ch
  100065DF: 53                 push        ebx
  100065E0: 57                 push        edi
  100065E1: 8B CE              mov         ecx,esi
  100065E3: BF 0C 00 00 00     mov         edi,0Ch
  100065E8: E8 53 FE FF FF     call        10006440
  100065ED: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  100065F1: 3B D8              cmp         ebx,eax
  100065F3: 73 2C              jae         10006621
  100065F5: 6A 01              push        1
  100065F7: 8B CE              mov         ecx,esi
  100065F9: E8 B2 ED FF FF     call        100053B0
  100065FE: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  10006604: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10006608: 50                 push        eax
  10006609: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000660D: 8B 0C 99           mov         ecx,dword ptr [ecx+ebx*4]
  10006610: 50                 push        eax
  10006611: 8B 11              mov         edx,dword ptr [ecx]
  10006613: FF 52 44           call        dword ptr [edx+44h]
  10006616: 6A 00              push        0
  10006618: 8B CE              mov         ecx,esi
  1000661A: 8B F8              mov         edi,eax
  1000661C: E8 8F ED FF FF     call        100053B0
  10006621: 8B C7              mov         eax,edi
  10006623: 5F                 pop         edi
  10006624: 5B                 pop         ebx
  10006625: 5E                 pop         esi
  10006626: C2 0C 00           ret         0Ch
  10006629: 90                 nop
  1000662A: 90                 nop
  1000662B: 90                 nop
  1000662C: 90                 nop
  1000662D: 90                 nop
  1000662E: 90                 nop
  1000662F: 90                 nop
  10006630: 56                 push        esi
  10006631: 8B F1              mov         esi,ecx
  10006633: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  10006639: 8B 01              mov         eax,dword ptr [ecx]
  1000663B: FF 50 04           call        dword ptr [eax+4]
  1000663E: 84 C0              test        al,al
  10006640: 75 09              jne         1000664B
  10006642: B8 13 00 00 00     mov         eax,13h
  10006647: 5E                 pop         esi
  10006648: C2 0C 00           ret         0Ch
  1000664B: 8B CE              mov         ecx,esi
  1000664D: E8 2E ED FF FF     call        10005380
  10006652: 84 C0              test        al,al
  10006654: 74 09              je          1000665F
  10006656: B8 19 00 00 00     mov         eax,19h
  1000665B: 5E                 pop         esi
  1000665C: C2 0C 00           ret         0Ch
  1000665F: 53                 push        ebx
  10006660: 57                 push        edi
  10006661: 8B CE              mov         ecx,esi
  10006663: BF 0C 00 00 00     mov         edi,0Ch
  10006668: E8 D3 FD FF FF     call        10006440
  1000666D: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  10006671: 3B D8              cmp         ebx,eax
  10006673: 73 39              jae         100066AE
  10006675: 6A 01              push        1
  10006677: 8B CE              mov         ecx,esi
  10006679: E8 32 ED FF FF     call        100053B0
  1000667E: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  10006684: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10006688: 50                 push        eax
  10006689: 8B 0C 99           mov         ecx,dword ptr [ecx+ebx*4]
  1000668C: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10006690: 53                 push        ebx
  10006691: 8B 11              mov         edx,dword ptr [ecx]
  10006693: FF 52 40           call        dword ptr [edx+40h]
  10006696: 8B F8              mov         edi,eax
  10006698: 85 FF              test        edi,edi
  1000669A: 74 09              je          100066A5
  1000669C: 53                 push        ebx
  1000669D: E8 56 1A 00 00     call        100080F8
  100066A2: 83 C4 04           add         esp,4
  100066A5: 6A 00              push        0
  100066A7: 8B CE              mov         ecx,esi
  100066A9: E8 02 ED FF FF     call        100053B0
  100066AE: 8B C7              mov         eax,edi
  100066B0: 5F                 pop         edi
  100066B1: 5B                 pop         ebx
  100066B2: 5E                 pop         esi
  100066B3: C2 0C 00           ret         0Ch
  100066B6: 90                 nop
  100066B7: 90                 nop
  100066B8: 90                 nop
  100066B9: 90                 nop
  100066BA: 90                 nop
  100066BB: 90                 nop
  100066BC: 90                 nop
  100066BD: 90                 nop
  100066BE: 90                 nop
  100066BF: 90                 nop
  100066C0: 83 EC 20           sub         esp,20h
  100066C3: 53                 push        ebx
  100066C4: 8B D9              mov         ebx,ecx
  100066C6: 8B 8B D0 00 00 00  mov         ecx,dword ptr [ebx+000000D0h]
  100066CC: 8B 01              mov         eax,dword ptr [ecx]
  100066CE: FF 50 04           call        dword ptr [eax+4]
  100066D1: 84 C0              test        al,al
  100066D3: 75 0C              jne         100066E1
  100066D5: B8 13 00 00 00     mov         eax,13h
  100066DA: 5B                 pop         ebx
  100066DB: 83 C4 20           add         esp,20h
  100066DE: C2 14 00           ret         14h
  100066E1: 8B CB              mov         ecx,ebx
  100066E3: E8 98 EC FF FF     call        10005380
  100066E8: 84 C0              test        al,al
  100066EA: 74 0C              je          100066F8
  100066EC: B8 19 00 00 00     mov         eax,19h
  100066F1: 5B                 pop         ebx
  100066F2: 83 C4 20           add         esp,20h
  100066F5: C2 14 00           ret         14h
  100066F8: 55                 push        ebp
  100066F9: 56                 push        esi
  100066FA: 57                 push        edi
  100066FB: 8B CB              mov         ecx,ebx
  100066FD: BF 0C 00 00 00     mov         edi,0Ch
  10006702: E8 39 FD FF FF     call        10006440
  10006707: 8B 6C 24 34        mov         ebp,dword ptr [esp+34h]
  1000670B: 3B E8              cmp         ebp,eax
  1000670D: 0F 83 AE 00 00 00  jae         100067C1
  10006713: 8B CB              mov         ecx,ebx
  10006715: E8 26 FD FF FF     call        10006440
  1000671A: 8B 74 24 44        mov         esi,dword ptr [esp+44h]
  1000671E: 3B F0              cmp         esi,eax
  10006720: 72 09              jb          1000672B
  10006722: 83 FE FF           cmp         esi,0FFFFFFFFh
  10006725: 0F 85 96 00 00 00  jne         100067C1
  1000672B: 6A 01              push        1
  1000672D: 8B CB              mov         ecx,ebx
  1000672F: E8 7C EC FF FF     call        100053B0
  10006734: 83 FE FF           cmp         esi,0FFFFFFFFh
  10006737: 74 47              je          10006780
  10006739: 8B 93 C4 00 00 00  mov         edx,dword ptr [ebx+000000C4h]
  1000673F: B9 07 00 00 00     mov         ecx,7
  10006744: 8D 7C 24 10        lea         edi,[esp+10h]
  10006748: 8D 04 AD 00 00 00  lea         eax,[ebp*4+00000000h]
            00
  1000674F: 8B 34 B2           mov         esi,dword ptr [edx+esi*4]
  10006752: 83 C6 08           add         esi,8
  10006755: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10006757: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  10006759: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000675A: 8B 3C 10           mov         edi,dword ptr [eax+edx]
  1000675D: B9 07 00 00 00     mov         ecx,7
  10006762: 83 C7 27           add         edi,27h
  10006765: 8D 74 24 10        lea         esi,[esp+10h]
  10006769: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000676B: 66 A5              movs        word ptr es:[edi],word ptr [esi]
  1000676D: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  1000676E: 8B 8B C4 00 00 00  mov         ecx,dword ptr [ebx+000000C4h]
  10006774: 8B 14 01           mov         edx,dword ptr [ecx+eax]
  10006777: C7 42 04 01 00 00  mov         dword ptr [edx+4],1
            00
  1000677E: EB 17              jmp         10006797
  10006780: 8B 8B C4 00 00 00  mov         ecx,dword ptr [ebx+000000C4h]
  10006786: 8D 04 AD 00 00 00  lea         eax,[ebp*4+00000000h]
            00
  1000678D: 8B 14 01           mov         edx,dword ptr [ecx+eax]
  10006790: C7 42 04 00 00 00  mov         dword ptr [edx+4],0
            00
  10006797: 8B 8B C4 00 00 00  mov         ecx,dword ptr [ebx+000000C4h]
  1000679D: 8B 04 01           mov         eax,dword ptr [ecx+eax]
  100067A0: 8B 4C 24 40        mov         ecx,dword ptr [esp+40h]
  100067A4: 51                 push        ecx
  100067A5: 8B 4C 24 40        mov         ecx,dword ptr [esp+40h]
  100067A9: 8B 10              mov         edx,dword ptr [eax]
  100067AB: 51                 push        ecx
  100067AC: 8B 4C 24 40        mov         ecx,dword ptr [esp+40h]
  100067B0: 51                 push        ecx
  100067B1: 8B C8              mov         ecx,eax
  100067B3: FF 52 3C           call        dword ptr [edx+3Ch]
  100067B6: 6A 00              push        0
  100067B8: 8B CB              mov         ecx,ebx
  100067BA: 8B F8              mov         edi,eax
  100067BC: E8 EF EB FF FF     call        100053B0
  100067C1: 8B C7              mov         eax,edi
  100067C3: 5F                 pop         edi
  100067C4: 5E                 pop         esi
  100067C5: 5D                 pop         ebp
  100067C6: 5B                 pop         ebx
  100067C7: 83 C4 20           add         esp,20h
  100067CA: C2 14 00           ret         14h
  100067CD: 90                 nop
  100067CE: 90                 nop
  100067CF: 90                 nop
  100067D0: 53                 push        ebx
  100067D1: 56                 push        esi
  100067D2: 8B F1              mov         esi,ecx
  100067D4: 57                 push        edi
  100067D5: 32 DB              xor         bl,bl
  100067D7: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  100067DD: 8B 01              mov         eax,dword ptr [ecx]
  100067DF: FF 50 04           call        dword ptr [eax+4]
  100067E2: 84 C0              test        al,al
  100067E4: 74 41              je          10006827
  100067E6: 8B CE              mov         ecx,esi
  100067E8: E8 53 FC FF FF     call        10006440
  100067ED: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  100067F1: 3B F8              cmp         edi,eax
  100067F3: 73 32              jae         10006827
  100067F5: 8B CE              mov         ecx,esi
  100067F7: E8 84 EB FF FF     call        10005380
  100067FC: 84 C0              test        al,al
  100067FE: 75 27              jne         10006827
  10006800: 6A 01              push        1
  10006802: 8B CE              mov         ecx,esi
  10006804: E8 A7 EB FF FF     call        100053B0
  10006809: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  1000680F: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10006813: 50                 push        eax
  10006814: 8B 0C B9           mov         ecx,dword ptr [ecx+edi*4]
  10006817: 8B 11              mov         edx,dword ptr [ecx]
  10006819: FF 52 48           call        dword ptr [edx+48h]
  1000681C: 6A 00              push        0
  1000681E: 8B CE              mov         ecx,esi
  10006820: 8A D8              mov         bl,al
  10006822: E8 89 EB FF FF     call        100053B0
  10006827: 5F                 pop         edi
  10006828: 8A C3              mov         al,bl
  1000682A: 5E                 pop         esi
  1000682B: 5B                 pop         ebx
  1000682C: C2 08 00           ret         8
  1000682F: 90                 nop
  10006830: 53                 push        ebx
  10006831: 56                 push        esi
  10006832: 8B F1              mov         esi,ecx
  10006834: 57                 push        edi
  10006835: 32 DB              xor         bl,bl
  10006837: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  1000683D: 8B 01              mov         eax,dword ptr [ecx]
  1000683F: FF 50 04           call        dword ptr [eax+4]
  10006842: 84 C0              test        al,al
  10006844: 74 49              je          1000688F
  10006846: 8B CE              mov         ecx,esi
  10006848: E8 F3 FB FF FF     call        10006440
  1000684D: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10006851: 3B F8              cmp         edi,eax
  10006853: 73 3A              jae         1000688F
  10006855: 8B CE              mov         ecx,esi
  10006857: E8 24 EB FF FF     call        10005380
  1000685C: 84 C0              test        al,al
  1000685E: 75 2F              jne         1000688F
  10006860: 6A 01              push        1
  10006862: 8B CE              mov         ecx,esi
  10006864: E8 47 EB FF FF     call        100053B0
  10006869: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  1000686F: 8D 04 B9           lea         eax,[ecx+edi*4]
  10006872: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10006876: 57                 push        edi
  10006877: 8B 08              mov         ecx,dword ptr [eax]
  10006879: 8B C1              mov         eax,ecx
  1000687B: 8B 11              mov         edx,dword ptr [ecx]
  1000687D: 83 C0 08           add         eax,8
  10006880: 50                 push        eax
  10006881: FF 52 4C           call        dword ptr [edx+4Ch]
  10006884: 6A 00              push        0
  10006886: 8B CE              mov         ecx,esi
  10006888: 8A D8              mov         bl,al
  1000688A: E8 21 EB FF FF     call        100053B0
  1000688F: 5F                 pop         edi
  10006890: 8A C3              mov         al,bl
  10006892: 5E                 pop         esi
  10006893: 5B                 pop         ebx
  10006894: C2 08 00           ret         8
  10006897: 90                 nop
  10006898: 90                 nop
  10006899: 90                 nop
  1000689A: 90                 nop
  1000689B: 90                 nop
  1000689C: 90                 nop
  1000689D: 90                 nop
  1000689E: 90                 nop
  1000689F: 90                 nop
  100068A0: 53                 push        ebx
  100068A1: 56                 push        esi
  100068A2: 8B F1              mov         esi,ecx
  100068A4: 57                 push        edi
  100068A5: 32 DB              xor         bl,bl
  100068A7: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  100068AD: 8B 01              mov         eax,dword ptr [ecx]
  100068AF: FF 50 04           call        dword ptr [eax+4]
  100068B2: 84 C0              test        al,al
  100068B4: 74 49              je          100068FF
  100068B6: 8B CE              mov         ecx,esi
  100068B8: E8 83 FB FF FF     call        10006440
  100068BD: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  100068C1: 3B F8              cmp         edi,eax
  100068C3: 73 3A              jae         100068FF
  100068C5: 8B CE              mov         ecx,esi
  100068C7: E8 B4 EA FF FF     call        10005380
  100068CC: 84 C0              test        al,al
  100068CE: 75 2F              jne         100068FF
  100068D0: 6A 01              push        1
  100068D2: 8B CE              mov         ecx,esi
  100068D4: E8 D7 EA FF FF     call        100053B0
  100068D9: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  100068DF: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100068E3: 50                 push        eax
  100068E4: 8B 0C B9           mov         ecx,dword ptr [ecx+edi*4]
  100068E7: 8B 11              mov         edx,dword ptr [ecx]
  100068E9: FF 52 54           call        dword ptr [edx+54h]
  100068EC: 6A 00              push        0
  100068EE: 8B CE              mov         ecx,esi
  100068F0: 8A D8              mov         bl,al
  100068F2: E8 B9 EA FF FF     call        100053B0
  100068F7: 5F                 pop         edi
  100068F8: 8A C3              mov         al,bl
  100068FA: 5E                 pop         esi
  100068FB: 5B                 pop         ebx
  100068FC: C2 08 00           ret         8
  100068FF: 8B CE              mov         ecx,esi
  10006901: E8 7A EA FF FF     call        10005380
  10006906: 84 C0              test        al,al
  10006908: 74 ED              je          100068F7
  1000690A: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000690E: 5F                 pop         edi
  1000690F: 5E                 pop         esi
  10006910: 5B                 pop         ebx
  10006911: C7 00 07 04 00 00  mov         dword ptr [eax],407h
  10006917: C7 40 04 02 00 00  mov         dword ptr [eax+4],2
            00
  1000691E: C7 40 08 00 00 00  mov         dword ptr [eax+8],0
            00
  10006925: C6 40 0C 00        mov         byte ptr [eax+0Ch],0
  10006929: B0 01              mov         al,1
  1000692B: C2 08 00           ret         8
  1000692E: 90                 nop
  1000692F: 90                 nop
  10006930: 53                 push        ebx
  10006931: 56                 push        esi
  10006932: 8B F1              mov         esi,ecx
  10006934: 57                 push        edi
  10006935: 32 DB              xor         bl,bl
  10006937: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  1000693D: 8B 01              mov         eax,dword ptr [ecx]
  1000693F: FF 50 04           call        dword ptr [eax+4]
  10006942: 84 C0              test        al,al
  10006944: 74 41              je          10006987
  10006946: 8B CE              mov         ecx,esi
  10006948: E8 F3 FA FF FF     call        10006440
  1000694D: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10006951: 3B F8              cmp         edi,eax
  10006953: 73 32              jae         10006987
  10006955: 8B CE              mov         ecx,esi
  10006957: E8 24 EA FF FF     call        10005380
  1000695C: 84 C0              test        al,al
  1000695E: 75 27              jne         10006987
  10006960: 6A 01              push        1
  10006962: 8B CE              mov         ecx,esi
  10006964: E8 47 EA FF FF     call        100053B0
  10006969: 8B 8E C4 00 00 00  mov         ecx,dword ptr [esi+000000C4h]
  1000696F: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10006973: 50                 push        eax
  10006974: 8B 0C B9           mov         ecx,dword ptr [ecx+edi*4]
  10006977: 8B 11              mov         edx,dword ptr [ecx]
  10006979: FF 52 50           call        dword ptr [edx+50h]
  1000697C: 6A 00              push        0
  1000697E: 8B CE              mov         ecx,esi
  10006980: 8A D8              mov         bl,al
  10006982: E8 29 EA FF FF     call        100053B0
  10006987: 5F                 pop         edi
  10006988: 8A C3              mov         al,bl
  1000698A: 5E                 pop         esi
  1000698B: 5B                 pop         ebx
  1000698C: C2 08 00           ret         8
  1000698F: 90                 nop

; === EXPORT: enumDevice ===
  10006990: E8 2D 03 01 00     call        10016CC2
  10006995: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006999: 8B 40 04           mov         eax,dword ptr [eax+4]
  1000699C: 51                 push        ecx
  1000699D: 8B C8              mov         ecx,eax
  1000699F: E8 BC FA FF FF     call        10006460
  100069A4: C3                 ret
  100069A5: 90                 nop
  100069A6: 90                 nop
  100069A7: 90                 nop
  100069A8: 90                 nop
  100069A9: 90                 nop
  100069AA: 90                 nop
  100069AB: 90                 nop
  100069AC: 90                 nop
  100069AD: 90                 nop
  100069AE: 90                 nop
  100069AF: 90                 nop

; === EXPORT: dataWriting ===
  100069B0: E8 0D 03 01 00     call        10016CC2
  100069B5: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100069B9: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  100069BD: 8B 40 04           mov         eax,dword ptr [eax+4]
  100069C0: 51                 push        ecx
  100069C1: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100069C5: 52                 push        edx
  100069C6: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  100069CA: 51                 push        ecx
  100069CB: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100069CF: 52                 push        edx
  100069D0: 51                 push        ecx
  100069D1: 8B C8              mov         ecx,eax
  100069D3: E8 E8 FC FF FF     call        100066C0
  100069D8: C3                 ret
  100069D9: 90                 nop
  100069DA: 90                 nop
  100069DB: 90                 nop
  100069DC: 90                 nop
  100069DD: 90                 nop
  100069DE: 90                 nop
  100069DF: 90                 nop

; === EXPORT: captureDVD ===
  100069E0: E8 DD 02 01 00     call        10016CC2
  100069E5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100069E9: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  100069ED: 8B 40 04           mov         eax,dword ptr [eax+4]
  100069F0: 51                 push        ecx
  100069F1: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100069F5: 52                 push        edx
  100069F6: 51                 push        ecx
  100069F7: 8B C8              mov         ecx,eax
  100069F9: E8 32 FC FF FF     call        10006630
  100069FE: C3                 ret
  100069FF: 90                 nop

; === EXPORT: setImageFile ===
  10006A00: E8 BD 02 01 00     call        10016CC2
  10006A05: 8B 40 04           mov         eax,dword ptr [eax+4]
  10006A08: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006A0C: 51                 push        ecx
  10006A0D: 8B 80 D0 00 00 00  mov         eax,dword ptr [eax+000000D0h]
  10006A13: 8D 48 04           lea         ecx,[eax+4]
  10006A16: E8 B5 05 00 00     call        10006FD0
  10006A1B: C3                 ret
  10006A1C: 90                 nop
  10006A1D: 90                 nop
  10006A1E: 90                 nop
  10006A1F: 90                 nop

; === EXPORT: initializeModule ===
  10006A20: E8 9D 02 01 00     call        10016CC2
  10006A25: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10006A28: E9 B3 E9 FF FF     jmp         100053E0
  10006A2D: 90                 nop
  10006A2E: 90                 nop
  10006A2F: 90                 nop

; === EXPORT: getDeviceDetail ===
  10006A30: E8 8D 02 01 00     call        10016CC2
  10006A35: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006A39: 8B 40 04           mov         eax,dword ptr [eax+4]
  10006A3C: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10006A40: 51                 push        ecx
  10006A41: 52                 push        edx
  10006A42: 8B C8              mov         ecx,eax
  10006A44: E8 87 FD FF FF     call        100067D0
  10006A49: C3                 ret
  10006A4A: 90                 nop
  10006A4B: 90                 nop
  10006A4C: 90                 nop
  10006A4D: 90                 nop
  10006A4E: 90                 nop
  10006A4F: 90                 nop

; === EXPORT: getMediumStatus ===
  10006A50: E8 6D 02 01 00     call        10016CC2
  10006A55: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006A59: 8B 40 04           mov         eax,dword ptr [eax+4]
  10006A5C: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10006A60: 51                 push        ecx
  10006A61: 52                 push        edx
  10006A62: 8B C8              mov         ecx,eax
  10006A64: E8 C7 FD FF FF     call        10006830
  10006A69: C3                 ret
  10006A6A: 90                 nop
  10006A6B: 90                 nop
  10006A6C: 90                 nop
  10006A6D: 90                 nop
  10006A6E: 90                 nop
  10006A6F: 90                 nop

; === EXPORT: conditionCheck ===
  10006A70: E8 4D 02 01 00     call        10016CC2
  10006A75: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006A79: 8B 40 04           mov         eax,dword ptr [eax+4]
  10006A7C: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10006A80: 51                 push        ecx
  10006A81: 52                 push        edx
  10006A82: 8B C8              mov         ecx,eax
  10006A84: E8 17 FE FF FF     call        100068A0
  10006A89: C3                 ret
  10006A8A: 90                 nop
  10006A8B: 90                 nop
  10006A8C: 90                 nop
  10006A8D: 90                 nop
  10006A8E: 90                 nop
  10006A8F: 90                 nop

; === EXPORT: doorControl ===
  10006A90: E8 2D 02 01 00     call        10016CC2
  10006A95: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006A99: 8B 40 04           mov         eax,dword ptr [eax+4]
  10006A9C: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10006AA0: 51                 push        ecx
  10006AA1: 52                 push        edx
  10006AA2: 8B C8              mov         ecx,eax
  10006AA4: E8 87 FE FF FF     call        10006930
  10006AA9: C3                 ret
  10006AAA: 90                 nop
  10006AAB: 90                 nop
  10006AAC: 90                 nop
  10006AAD: 90                 nop
  10006AAE: 90                 nop
  10006AAF: 90                 nop

; === EXPORT: blankMedium ===
  10006AB0: E8 0D 02 01 00     call        10016CC2
  10006AB5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006AB9: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10006ABD: 8B 40 04           mov         eax,dword ptr [eax+4]
  10006AC0: 51                 push        ecx
  10006AC1: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006AC5: 52                 push        edx
  10006AC6: 51                 push        ecx
  10006AC7: 8B C8              mov         ecx,eax
  10006AC9: E8 E2 FA FF FF     call        100065B0
  10006ACE: C3                 ret
  10006ACF: 90                 nop
  10006AD0: C2 08 00           ret         8
  10006AD3: 90                 nop
  10006AD4: 90                 nop
  10006AD5: 90                 nop
  10006AD6: 90                 nop
  10006AD7: 90                 nop
  10006AD8: 90                 nop
  10006AD9: 90                 nop
  10006ADA: 90                 nop
  10006ADB: 90                 nop
  10006ADC: 90                 nop
  10006ADD: 90                 nop
  10006ADE: 90                 nop
  10006ADF: 90                 nop
  10006AE0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006AE4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10006AE8: 3B CA              cmp         ecx,edx
  10006AEA: 74 1B              je          10006B07
  10006AEC: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006AF0: 56                 push        esi
  10006AF1: 85 C0              test        eax,eax
  10006AF3: 74 04              je          10006AF9
  10006AF5: 8B 31              mov         esi,dword ptr [ecx]
  10006AF7: 89 30              mov         dword ptr [eax],esi
  10006AF9: 83 C1 04           add         ecx,4
  10006AFC: 83 C0 04           add         eax,4
  10006AFF: 3B CA              cmp         ecx,edx
  10006B01: 75 EE              jne         10006AF1
  10006B03: 5E                 pop         esi
  10006B04: C2 0C 00           ret         0Ch
  10006B07: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006B0B: C2 0C 00           ret         0Ch
  10006B0E: 90                 nop
  10006B0F: 90                 nop
  10006B10: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10006B14: 85 C0              test        eax,eax
  10006B16: 76 1A              jbe         10006B32
  10006B18: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10006B1C: 8B C8              mov         ecx,eax
  10006B1E: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10006B22: 56                 push        esi
  10006B23: 85 C0              test        eax,eax
  10006B25: 74 04              je          10006B2B
  10006B27: 8B 32              mov         esi,dword ptr [edx]
  10006B29: 89 30              mov         dword ptr [eax],esi
  10006B2B: 83 C0 04           add         eax,4
  10006B2E: 49                 dec         ecx
  10006B2F: 75 F2              jne         10006B23
  10006B31: 5E                 pop         esi
  10006B32: C2 0C 00           ret         0Ch
  10006B35: 90                 nop
  10006B36: 90                 nop
  10006B37: 90                 nop
  10006B38: 90                 nop
  10006B39: 90                 nop
  10006B3A: 90                 nop
  10006B3B: 90                 nop
  10006B3C: 90                 nop
  10006B3D: 90                 nop
  10006B3E: 90                 nop
  10006B3F: 90                 nop
  10006B40: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10006B44: 85 C0              test        eax,eax
  10006B46: 74 08              je          10006B50
  10006B48: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006B4C: 8B 11              mov         edx,dword ptr [ecx]
  10006B4E: 89 10              mov         dword ptr [eax],edx
  10006B50: C3                 ret
  10006B51: 90                 nop
  10006B52: 90                 nop
  10006B53: 90                 nop
  10006B54: 90                 nop
  10006B55: 90                 nop
  10006B56: 90                 nop
  10006B57: 90                 nop
  10006B58: 90                 nop
  10006B59: 90                 nop
  10006B5A: 90                 nop
  10006B5B: 90                 nop
  10006B5C: 90                 nop
  10006B5D: 90                 nop
  10006B5E: 90                 nop
  10006B5F: 90                 nop
  10006B60: E8 0B 00 00 00     call        10006B70
  10006B65: E9 26 00 00 00     jmp         10006B90
  10006B6A: 90                 nop
  10006B6B: 90                 nop
  10006B6C: 90                 nop
  10006B6D: 90                 nop
  10006B6E: 90                 nop
  10006B6F: 90                 nop
  10006B70: 68 D9 1D 01 10     push        10011DD9h
  10006B75: 68 70 71 00 10     push        10007170h
  10006B7A: 6A 04              push        4
  10006B7C: 6A 04              push        4
  10006B7E: 68 7C 1A 02 10     push        10021A7Ch
  10006B83: E8 9A 15 00 00     call        10008122
  10006B88: C3                 ret
  10006B89: 90                 nop
  10006B8A: 90                 nop
  10006B8B: 90                 nop
  10006B8C: 90                 nop
  10006B8D: 90                 nop
  10006B8E: 90                 nop
  10006B8F: 90                 nop
  10006B90: 68 A0 6B 00 10     push        10006BA0h
  10006B95: E8 DE 14 00 00     call        10008078
  10006B9A: 59                 pop         ecx
  10006B9B: C3                 ret
  10006B9C: 90                 nop
  10006B9D: 90                 nop
  10006B9E: 90                 nop
  10006B9F: 90                 nop
  10006BA0: 8A 0D 78 1A 02 10  mov         cl,byte ptr ds:[10021A78h]
  10006BA6: B0 01              mov         al,1
  10006BA8: 84 C8              test        al,cl
  10006BAA: 75 1B              jne         10006BC7
  10006BAC: 68 D9 1D 01 10     push        10011DD9h
  10006BB1: 6A 04              push        4
  10006BB3: 0A C8              or          cl,al
  10006BB5: 6A 04              push        4
  10006BB7: 68 7C 1A 02 10     push        10021A7Ch
  10006BBC: 88 0D 78 1A 02 10  mov         byte ptr ds:[10021A78h],cl
  10006BC2: E8 DD 15 00 00     call        100081A4
  10006BC7: C3                 ret
  10006BC8: 90                 nop
  10006BC9: 90                 nop
  10006BCA: 90                 nop
  10006BCB: 90                 nop
  10006BCC: 90                 nop
  10006BCD: 90                 nop
  10006BCE: 90                 nop
  10006BCF: 90                 nop
  10006BD0: 8B C1              mov         eax,ecx
  10006BD2: C7 00 8C 98 01 10  mov         dword ptr [eax],1001988Ch
  10006BD8: C3                 ret
  10006BD9: 90                 nop
  10006BDA: 90                 nop
  10006BDB: 90                 nop
  10006BDC: 90                 nop
  10006BDD: 90                 nop
  10006BDE: 90                 nop
  10006BDF: 90                 nop
  10006BE0: 56                 push        esi
  10006BE1: 8B F1              mov         esi,ecx
  10006BE3: E8 18 00 00 00     call        10006C00
  10006BE8: F6 44 24 08 01     test        byte ptr [esp+8],1
  10006BED: 74 09              je          10006BF8
  10006BEF: 56                 push        esi
  10006BF0: E8 9F AF 00 00     call        10011B94
  10006BF5: 83 C4 04           add         esp,4
  10006BF8: 8B C6              mov         eax,esi
  10006BFA: 5E                 pop         esi
  10006BFB: C2 04 00           ret         4
  10006BFE: 90                 nop
  10006BFF: 90                 nop
  10006C00: C7 01 8C 98 01 10  mov         dword ptr [ecx],1001988Ch
  10006C06: C3                 ret
  10006C07: 90                 nop
  10006C08: 90                 nop
  10006C09: 90                 nop
  10006C0A: 90                 nop
  10006C0B: 90                 nop
  10006C0C: 90                 nop
  10006C0D: 90                 nop
  10006C0E: 90                 nop
  10006C0F: 90                 nop
  10006C10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10006C14: 53                 push        ebx
  10006C15: 55                 push        ebp
  10006C16: 56                 push        esi
  10006C17: 6A 00              push        0
  10006C19: 68 80 00 00 10     push        10000080h
  10006C1E: 6A 03              push        3
  10006C20: 6A 00              push        0
  10006C22: 6A 00              push        0
  10006C24: 68 00 00 00 80     push        80000000h
  10006C29: 8B E9              mov         ebp,ecx
  10006C2B: 50                 push        eax
  10006C2C: 32 DB              xor         bl,bl
  10006C2E: FF 15 18 91 01 10  call        dword ptr ds:[10019118h]    ; KERNEL32.dll!CreateFileA
  10006C34: 8B F0              mov         esi,eax
  10006C36: 83 FE FF           cmp         esi,0FFFFFFFFh
  10006C39: 74 63              je          10006C9E
  10006C3B: 57                 push        edi
  10006C3C: 68 00 08 00 00     push        800h
  10006C41: 6A 40              push        40h
  10006C43: FF 15 D4 91 01 10  call        dword ptr ds:[100191D4h]    ; KERNEL32.dll!GlobalAlloc
  10006C49: 6A 00              push        0
  10006C4B: 6A 00              push        0
  10006C4D: 68 00 80 00 00     push        8000h
  10006C52: 56                 push        esi
  10006C53: 8B F8              mov         edi,eax
  10006C55: FF 15 D8 91 01 10  call        dword ptr ds:[100191D8h]    ; KERNEL32.dll!SetFilePointer
  10006C5B: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10006C5E: 74 27              je          10006C87
  10006C60: 57                 push        edi
  10006C61: 56                 push        esi
  10006C62: 8B CD              mov         ecx,ebp
  10006C64: E8 47 00 00 00     call        10006CB0
  10006C69: 3C 01              cmp         al,1
  10006C6B: 75 1A              jne         10006C87
  10006C6D: 57                 push        edi
  10006C6E: 56                 push        esi
  10006C6F: 8B CD              mov         ecx,ebp
  10006C71: E8 5A 01 00 00     call        10006DD0
  10006C76: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10006C79: 74 0C              je          10006C87
  10006C7B: 50                 push        eax
  10006C7C: 57                 push        edi
  10006C7D: 56                 push        esi
  10006C7E: 8B CD              mov         ecx,ebp
  10006C80: E8 AB 01 00 00     call        10006E30
  10006C85: 8A D8              mov         bl,al
  10006C87: 57                 push        edi
  10006C88: FF 15 DC 91 01 10  call        dword ptr ds:[100191DCh]    ; KERNEL32.dll!GlobalFree
  10006C8E: 56                 push        esi
  10006C8F: FF 15 1C 91 01 10  call        dword ptr ds:[1001911Ch]    ; KERNEL32.dll!CloseHandle
  10006C95: 5F                 pop         edi
  10006C96: 5E                 pop         esi
  10006C97: 8A C3              mov         al,bl
  10006C99: 5D                 pop         ebp
  10006C9A: 5B                 pop         ebx
  10006C9B: C2 04 00           ret         4
  10006C9E: 5E                 pop         esi
  10006C9F: 8A C3              mov         al,bl
  10006CA1: 5D                 pop         ebp
  10006CA2: 5B                 pop         ebx
  10006CA3: C2 04 00           ret         4
  10006CA6: 90                 nop
  10006CA7: 90                 nop
  10006CA8: 90                 nop
  10006CA9: 90                 nop
  10006CAA: 90                 nop
  10006CAB: 90                 nop
  10006CAC: 90                 nop
  10006CAD: 90                 nop
  10006CAE: 90                 nop
  10006CAF: 90                 nop
  10006CB0: 6A FF              push        0FFFFFFFFh
  10006CB2: 68 20 81 01 10     push        10018120h
  10006CB7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006CBD: 50                 push        eax
  10006CBE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006CC5: 83 EC 0C           sub         esp,0Ch
  10006CC8: 53                 push        ebx
  10006CC9: 55                 push        ebp
  10006CCA: 56                 push        esi
  10006CCB: 57                 push        edi
  10006CCC: 68 60 19 02 10     push        10021960h
  10006CD1: 8D 4C 24 14        lea         ecx,[esp+14h]
  10006CD5: E8 29 B1 00 00     call        10011E03
  10006CDA: 33 F6              xor         esi,esi
  10006CDC: 68 AC E4 01 10     push        1001E4ACh    ; "NSR02"
  10006CE1: 8D 4C 24 18        lea         ecx,[esp+18h]
  10006CE5: 89 74 24 28        mov         dword ptr [esp+28h],esi
  10006CE9: E8 15 B1 00 00     call        10011E03
  10006CEE: 89 74 24 18        mov         dword ptr [esp+18h],esi
  10006CF2: 8B 74 24 30        mov         esi,dword ptr [esp+30h]
  10006CF6: C6 44 24 24 01     mov         byte ptr [esp+24h],1
  10006CFB: BF 10 00 00 00     mov         edi,10h
  10006D00: 8B 4C 24 2C        mov         ecx,dword ptr [esp+2Ch]
  10006D04: 8D 44 24 18        lea         eax,[esp+18h]
  10006D08: 6A 00              push        0
  10006D0A: 50                 push        eax
  10006D0B: 68 00 08 00 00     push        800h
  10006D10: 56                 push        esi
  10006D11: 51                 push        ecx
  10006D12: FF 15 D0 91 01 10  call        dword ptr ds:[100191D0h]    ; KERNEL32.dll!ReadFile
  10006D18: 85 C0              test        eax,eax
  10006D1A: 0F 95 C3           setne       bl
  10006D1D: 84 DB              test        bl,bl
  10006D1F: 74 7D              je          10006D9E
  10006D21: 81 7C 24 18 00 08  cmp         dword ptr [esp+18h],800h
            00 00
  10006D29: 75 73              jne         10006D9E
  10006D2B: 6A 05              push        5
  10006D2D: 8D 4C 24 14        lea         ecx,[esp+14h]
  10006D31: 8D 6E 01           lea         ebp,[esi+1]
  10006D34: E8 C0 B1 00 00     call        10011EF9
  10006D39: 8B 55 00           mov         edx,dword ptr [ebp]
  10006D3C: 89 10              mov         dword ptr [eax],edx
  10006D3E: 8A 4D 04           mov         cl,byte ptr [ebp+4]
  10006D41: 88 48 04           mov         byte ptr [eax+4],cl
  10006D44: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10006D48: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10006D4C: 52                 push        edx
  10006D4D: 50                 push        eax
  10006D4E: E8 B4 10 00 00     call        10007E07
  10006D53: 83 C4 08           add         esp,8
  10006D56: 85 C0              test        eax,eax
  10006D58: 75 07              jne         10006D61
  10006D5A: B3 01              mov         bl,1
  10006D5C: BF 20 00 00 00     mov         edi,20h
  10006D61: 47                 inc         edi
  10006D62: 66 83 FF 1F        cmp         di,1Fh
  10006D66: 7E 98              jle         10006D00
  10006D68: 8D 4C 24 14        lea         ecx,[esp+14h]
  10006D6C: C6 44 24 24 00     mov         byte ptr [esp+24h],0
  10006D71: E8 63 B0 00 00     call        10011DD9
  10006D76: 8D 4C 24 10        lea         ecx,[esp+10h]
  10006D7A: C7 44 24 24 FF FF  mov         dword ptr [esp+24h],0FFFFFFFFh
            FF FF
  10006D82: E8 52 B0 00 00     call        10011DD9
  10006D87: 8A C3              mov         al,bl
  10006D89: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10006D8D: 5F                 pop         edi
  10006D8E: 5E                 pop         esi
  10006D8F: 5D                 pop         ebp
  10006D90: 5B                 pop         ebx
  10006D91: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006D98: 83 C4 18           add         esp,18h
  10006D9B: C2 08 00           ret         8
  10006D9E: 8D 4C 24 14        lea         ecx,[esp+14h]
  10006DA2: C6 44 24 24 00     mov         byte ptr [esp+24h],0
  10006DA7: E8 2D B0 00 00     call        10011DD9
  10006DAC: 8D 4C 24 10        lea         ecx,[esp+10h]
  10006DB0: C7 44 24 24 FF FF  mov         dword ptr [esp+24h],0FFFFFFFFh
            FF FF
  10006DB8: E8 1C B0 00 00     call        10011DD9
  10006DBD: 32 C0              xor         al,al
  10006DBF: EB C8              jmp         10006D89
  10006DC1: 90                 nop
  10006DC2: 90                 nop
  10006DC3: 90                 nop
  10006DC4: 90                 nop
  10006DC5: 90                 nop
  10006DC6: 90                 nop
  10006DC7: 90                 nop
  10006DC8: 90                 nop
  10006DC9: 90                 nop
  10006DCA: 90                 nop
  10006DCB: 90                 nop
  10006DCC: 90                 nop
  10006DCD: 90                 nop
  10006DCE: 90                 nop
  10006DCF: 90                 nop
  10006DD0: 53                 push        ebx
  10006DD1: 56                 push        esi
  10006DD2: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10006DD6: 57                 push        edi
  10006DD7: 6A 00              push        0
  10006DD9: 6A 00              push        0
  10006DDB: 68 00 00 08 00     push        80000h
  10006DE0: 56                 push        esi
  10006DE1: 83 CB FF           or          ebx,0FFFFFFFFh
  10006DE4: FF 15 D8 91 01 10  call        dword ptr ds:[100191D8h]    ; KERNEL32.dll!SetFilePointer
  10006DEA: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10006DED: 74 36              je          10006E25
  10006DEF: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10006DF3: 8D 44 24 10        lea         eax,[esp+10h]
  10006DF7: 6A 00              push        0
  10006DF9: 50                 push        eax
  10006DFA: 68 00 08 00 00     push        800h
  10006DFF: 57                 push        edi
  10006E00: 56                 push        esi
  10006E01: FF 15 D0 91 01 10  call        dword ptr ds:[100191D0h]    ; KERNEL32.dll!ReadFile
  10006E07: 83 F8 01           cmp         eax,1
  10006E0A: 75 19              jne         10006E25
  10006E0C: 81 7C 24 10 00 08  cmp         dword ptr [esp+10h],800h
            00 00
  10006E14: 75 0F              jne         10006E25
  10006E16: 66 83 3F 02        cmp         word ptr [edi],2
  10006E1A: 75 09              jne         10006E25
  10006E1C: 8B 47 14           mov         eax,dword ptr [edi+14h]
  10006E1F: 5F                 pop         edi
  10006E20: 5E                 pop         esi
  10006E21: 5B                 pop         ebx
  10006E22: C2 08 00           ret         8
  10006E25: 5F                 pop         edi
  10006E26: 8B C3              mov         eax,ebx
  10006E28: 5E                 pop         esi
  10006E29: 5B                 pop         ebx
  10006E2A: C2 08 00           ret         8
  10006E2D: 90                 nop
  10006E2E: 90                 nop
  10006E2F: 90                 nop
  10006E30: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006E34: 53                 push        ebx
  10006E35: 56                 push        esi
  10006E36: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10006E3A: 57                 push        edi
  10006E3B: 6A 00              push        0
  10006E3D: C1 E0 0B           shl         eax,0Bh
  10006E40: 6A 00              push        0
  10006E42: 50                 push        eax
  10006E43: 56                 push        esi
  10006E44: 32 DB              xor         bl,bl
  10006E46: FF 15 D8 91 01 10  call        dword ptr ds:[100191D8h]    ; KERNEL32.dll!SetFilePointer
  10006E4C: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10006E4F: 74 38              je          10006E89
  10006E51: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10006E55: 8D 4C 24 18        lea         ecx,[esp+18h]
  10006E59: 6A 00              push        0
  10006E5B: 51                 push        ecx
  10006E5C: 68 00 08 00 00     push        800h
  10006E61: 57                 push        edi
  10006E62: 56                 push        esi
  10006E63: FF 15 D0 91 01 10  call        dword ptr ds:[100191D0h]    ; KERNEL32.dll!ReadFile
  10006E69: 85 C0              test        eax,eax
  10006E6B: 0F 95 C0           setne       al
  10006E6E: 3C 01              cmp         al,1
  10006E70: 75 19              jne         10006E8B
  10006E72: 81 7C 24 18 00 08  cmp         dword ptr [esp+18h],800h
            00 00
  10006E7A: 75 0F              jne         10006E8B
  10006E7C: 66 83 3F 01        cmp         word ptr [edi],1
  10006E80: 5F                 pop         edi
  10006E81: 5E                 pop         esi
  10006E82: 5B                 pop         ebx
  10006E83: 0F 94 C0           sete        al
  10006E86: C2 0C 00           ret         0Ch
  10006E89: 8A C3              mov         al,bl
  10006E8B: 5F                 pop         edi
  10006E8C: 5E                 pop         esi
  10006E8D: 5B                 pop         ebx
  10006E8E: C2 0C 00           ret         0Ch
  10006E91: 90                 nop
  10006E92: 90                 nop
  10006E93: 90                 nop
  10006E94: 90                 nop
  10006E95: 90                 nop
  10006E96: 90                 nop
  10006E97: 90                 nop
  10006E98: 90                 nop
  10006E99: 90                 nop
  10006E9A: 90                 nop
  10006E9B: 90                 nop
  10006E9C: 90                 nop
  10006E9D: 90                 nop
  10006E9E: 90                 nop
  10006E9F: 90                 nop
  10006EA0: E8 4B 00 00 00     call        10006EF0
  10006EA5: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10006EA9: 6A 00              push        0
  10006EAB: A2 8C 1A 02 10     mov         byte ptr ds:[10021A8Ch],al
  10006EB0: 25 FF 00 00 00     and         eax,0FFh
  10006EB5: 68 80 00 00 28     push        28000080h
  10006EBA: 6A 03              push        3
  10006EBC: 8B 04 85 7C 1A 02  mov         eax,dword ptr [eax*4+10021A7Ch]
            10
  10006EC3: 6A 00              push        0
  10006EC5: 6A 00              push        0
  10006EC7: 68 00 00 00 80     push        80000000h
  10006ECC: 50                 push        eax
  10006ECD: FF 15 18 91 01 10  call        dword ptr ds:[10019118h]    ; KERNEL32.dll!CreateFileA
  10006ED3: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10006ED6: A3 90 1A 02 10     mov         dword ptr ds:[10021A90h],eax
  10006EDB: 0F 95 C0           setne       al
  10006EDE: C2 04 00           ret         4
  10006EE1: 90                 nop
  10006EE2: 90                 nop
  10006EE3: 90                 nop
  10006EE4: 90                 nop
  10006EE5: 90                 nop
  10006EE6: 90                 nop
  10006EE7: 90                 nop
  10006EE8: 90                 nop
  10006EE9: 90                 nop
  10006EEA: 90                 nop
  10006EEB: 90                 nop
  10006EEC: 90                 nop
  10006EED: 90                 nop
  10006EEE: 90                 nop
  10006EEF: 90                 nop
  10006EF0: A1 90 1A 02 10     mov         eax,dword ptr ds:[10021A90h]
  10006EF5: 85 C0              test        eax,eax
  10006EF7: 74 11              je          10006F0A
  10006EF9: 50                 push        eax
  10006EFA: FF 15 1C 91 01 10  call        dword ptr ds:[1001911Ch]    ; KERNEL32.dll!CloseHandle
  10006F00: C7 05 90 1A 02 10  mov         dword ptr ds:[10021A90h],0
            00 00 00 00
  10006F0A: B0 01              mov         al,1
  10006F0C: C3                 ret
  10006F0D: 90                 nop
  10006F0E: 90                 nop
  10006F0F: 90                 nop
  10006F10: 51                 push        ecx
  10006F11: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10006F15: 56                 push        esi
  10006F16: 57                 push        edi
  10006F17: 8B F1              mov         esi,ecx
  10006F19: 50                 push        eax
  10006F1A: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  10006F22: 33 FF              xor         edi,edi
  10006F24: E8 77 FF FF FF     call        10006EA0
  10006F29: 84 C0              test        al,al
  10006F2B: 74 4F              je          10006F7C
  10006F2D: 8B 15 90 1A 02 10  mov         edx,dword ptr ds:[10021A90h]
  10006F33: 8D 4C 24 08        lea         ecx,[esp+8]
  10006F37: 53                 push        ebx
  10006F38: 51                 push        ecx
  10006F39: 52                 push        edx
  10006F3A: FF 15 CC 91 01 10  call        dword ptr ds:[100191CCh]    ; KERNEL32.dll!GetFileSize
  10006F40: 8B CE              mov         ecx,esi
  10006F42: 8B D8              mov         ebx,eax
  10006F44: E8 A7 FF FF FF     call        10006EF0
  10006F49: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10006F4D: 33 F6              xor         esi,esi
  10006F4F: 33 C0              xor         eax,eax
  10006F51: 0B F3              or          esi,ebx
  10006F53: 0B F8              or          edi,eax
  10006F55: B9 0B 00 00 00     mov         ecx,0Bh
  10006F5A: 8B C6              mov         eax,esi
  10006F5C: 8B D7              mov         edx,edi
  10006F5E: E8 2D 13 00 00     call        10008290
  10006F63: 8B C8              mov         ecx,eax
  10006F65: 33 D2              xor         edx,edx
  10006F67: C1 E1 0B           shl         ecx,0Bh
  10006F6A: 3B CE              cmp         ecx,esi
  10006F6C: 5B                 pop         ebx
  10006F6D: 75 04              jne         10006F73
  10006F6F: 3B D7              cmp         edx,edi
  10006F71: 74 0B              je          10006F7E
  10006F73: 5F                 pop         edi
  10006F74: 83 C8 FF           or          eax,0FFFFFFFFh
  10006F77: 5E                 pop         esi
  10006F78: 59                 pop         ecx
  10006F79: C2 04 00           ret         4
  10006F7C: 8B C7              mov         eax,edi
  10006F7E: 5F                 pop         edi
  10006F7F: 5E                 pop         esi
  10006F80: 59                 pop         ecx
  10006F81: C2 04 00           ret         4
  10006F84: 90                 nop
  10006F85: 90                 nop
  10006F86: 90                 nop
  10006F87: 90                 nop
  10006F88: 90                 nop
  10006F89: 90                 nop
  10006F8A: 90                 nop
  10006F8B: 90                 nop
  10006F8C: 90                 nop
  10006F8D: 90                 nop
  10006F8E: 90                 nop
  10006F8F: 90                 nop
  10006F90: 53                 push        ebx
  10006F91: 56                 push        esi
  10006F92: 57                 push        edi
  10006F93: 33 DB              xor         ebx,ebx
  10006F95: 8B F9              mov         edi,ecx
  10006F97: 33 F6              xor         esi,esi
  10006F99: 56                 push        esi
  10006F9A: 8B CF              mov         ecx,edi
  10006F9C: E8 6F FF FF FF     call        10006F10
  10006FA1: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10006FA4: 74 02              je          10006FA8
  10006FA6: 03 D8              add         ebx,eax
  10006FA8: 46                 inc         esi
  10006FA9: 83 FE 04           cmp         esi,4
  10006FAC: 7C EB              jl          10006F99
  10006FAE: 81 FB 00 00 08 00  cmp         ebx,80000h
  10006FB4: B8 00 00 08 00     mov         eax,80000h
  10006FB9: 72 02              jb          10006FBD
  10006FBB: 8B C3              mov         eax,ebx
  10006FBD: 5F                 pop         edi
  10006FBE: 5E                 pop         esi
  10006FBF: 5B                 pop         ebx
  10006FC0: C3                 ret
  10006FC1: 90                 nop
  10006FC2: 90                 nop
  10006FC3: 90                 nop
  10006FC4: 90                 nop
  10006FC5: 90                 nop
  10006FC6: 90                 nop
  10006FC7: 90                 nop
  10006FC8: 90                 nop
  10006FC9: 90                 nop
  10006FCA: 90                 nop
  10006FCB: 90                 nop
  10006FCC: 90                 nop
  10006FCD: 90                 nop
  10006FCE: 90                 nop
  10006FCF: 90                 nop
  10006FD0: 83 EC 08           sub         esp,8
  10006FD3: 57                 push        edi
  10006FD4: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10006FD8: 57                 push        edi
  10006FD9: 89 4C 24 0C        mov         dword ptr [esp+0Ch],ecx
  10006FDD: E8 2E FC FF FF     call        10006C10
  10006FE2: 84 C0              test        al,al
  10006FE4: 88 44 24 07        mov         byte ptr [esp+7],al
  10006FE8: 74 61              je          1000704B
  10006FEA: 53                 push        ebx
  10006FEB: 55                 push        ebp
  10006FEC: 56                 push        esi
  10006FED: 57                 push        edi
  10006FEE: B9 7C 1A 02 10     mov         ecx,10021A7Ch
  10006FF3: E8 DA AE 00 00     call        10011ED2
  10006FF8: 33 ED              xor         ebp,ebp
  10006FFA: 33 DB              xor         ebx,ebx
  10006FFC: BE 7C 1A 02 10     mov         esi,10021A7Ch
  10007001: EB 04              jmp         10007007
  10007003: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10007007: 03 FD              add         edi,ebp
  10007009: 8B CE              mov         ecx,esi
  1000700B: 57                 push        edi
  1000700C: E8 C1 AE 00 00     call        10011ED2
  10007011: 80 3F 00           cmp         byte ptr [edi],0
  10007014: 74 0E              je          10007024
  10007016: 83 C9 FF           or          ecx,0FFFFFFFFh
  10007019: 33 C0              xor         eax,eax
  1000701B: F2 AE              repne scas  byte ptr es:[edi]
  1000701D: F7 D1              not         ecx
  1000701F: 49                 dec         ecx
  10007020: 8D 6C 29 01        lea         ebp,[ecx+ebp+1]
  10007024: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10007028: 53                 push        ebx
  10007029: E8 E2 FE FF FF     call        10006F10
  1000702E: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10007031: 75 05              jne         10007038
  10007033: C6 44 24 13 00     mov         byte ptr [esp+13h],0
  10007038: 83 C6 04           add         esi,4
  1000703B: 43                 inc         ebx
  1000703C: 81 FE 8C 1A 02 10  cmp         esi,10021A8Ch
  10007042: 7C BF              jl          10007003
  10007044: 8A 44 24 13        mov         al,byte ptr [esp+13h]
  10007048: 5E                 pop         esi
  10007049: 5D                 pop         ebp
  1000704A: 5B                 pop         ebx
  1000704B: 5F                 pop         edi
  1000704C: 83 C4 08           add         esp,8
  1000704F: C2 04 00           ret         4
  10007052: 90                 nop
  10007053: 90                 nop
  10007054: 90                 nop
  10007055: 90                 nop
  10007056: 90                 nop
  10007057: 90                 nop
  10007058: 90                 nop
  10007059: 90                 nop
  1000705A: 90                 nop
  1000705B: 90                 nop
  1000705C: 90                 nop
  1000705D: 90                 nop
  1000705E: 90                 nop
  1000705F: 90                 nop
  10007060: 51                 push        ecx
  10007061: 89 4C 24 00        mov         dword ptr [esp],ecx
  10007065: 53                 push        ebx
  10007066: 8B 0D 90 1A 02 10  mov         ecx,dword ptr ds:[10021A90h]
  1000706C: 55                 push        ebp
  1000706D: 32 C0              xor         al,al
  1000706F: 56                 push        esi
  10007070: 85 C9              test        ecx,ecx
  10007072: 57                 push        edi
  10007073: 0F 84 EF 00 00 00  je          10007168
  10007079: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1000707D: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10007081: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  10007085: 8B F3              mov         esi,ebx
  10007087: C1 E6 0B           shl         esi,0Bh
  1000708A: 6A 00              push        0
  1000708C: 57                 push        edi
  1000708D: 56                 push        esi
  1000708E: 55                 push        ebp
  1000708F: 51                 push        ecx
  10007090: FF 15 D0 91 01 10  call        dword ptr ds:[100191D0h]    ; KERNEL32.dll!ReadFile
  10007096: 85 C0              test        eax,eax
  10007098: 0F 95 44 24 18     setne       byte ptr [esp+18h]
  1000709D: FF 15 28 91 01 10  call        dword ptr ds:[10019128h]    ; KERNEL32.dll!GetLastError
  100070A3: 8A 44 24 18        mov         al,byte ptr [esp+18h]
  100070A7: 84 C0              test        al,al
  100070A9: 0F 84 B9 00 00 00  je          10007168
  100070AF: 83 3F 00           cmp         dword ptr [edi],0
  100070B2: 0F 85 B0 00 00 00  jne         10007168
  100070B8: A1 8C 1A 02 10     mov         eax,dword ptr ds:[10021A8Ch]
  100070BD: 68 60 19 02 10     push        10021960h
  100070C2: 25 FF 00 00 00     and         eax,0FFh
  100070C7: 8B 04 85 80 1A 02  mov         eax,dword ptr [eax*4+10021A80h]
            10
  100070CE: 50                 push        eax
  100070CF: E8 33 0D 00 00     call        10007E07
  100070D4: 83 C4 08           add         esp,8
  100070D7: 85 C0              test        eax,eax
  100070D9: 74 34              je          1000710F
  100070DB: 8A 0D 8C 1A 02 10  mov         cl,byte ptr ds:[10021A8Ch]
  100070E1: FE C1              inc         cl
  100070E3: 51                 push        ecx
  100070E4: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100070E8: E8 B3 FD FF FF     call        10006EA0
  100070ED: A1 90 1A 02 10     mov         eax,dword ptr ds:[10021A90h]
  100070F2: 85 C0              test        eax,eax
  100070F4: 74 6E              je          10007164
  100070F6: 6A 00              push        0
  100070F8: 57                 push        edi
  100070F9: 56                 push        esi
  100070FA: 55                 push        ebp
  100070FB: 50                 push        eax
  100070FC: FF 15 D0 91 01 10  call        dword ptr ds:[100191D0h]    ; KERNEL32.dll!ReadFile
  10007102: 5F                 pop         edi
  10007103: 5E                 pop         esi
  10007104: 85 C0              test        eax,eax
  10007106: 5D                 pop         ebp
  10007107: 5B                 pop         ebx
  10007108: 0F 95 C0           setne       al
  1000710B: 59                 pop         ecx
  1000710C: C2 10 00           ret         10h
  1000710F: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10007113: 85 C0              test        eax,eax
  10007115: 74 03              je          1000711A
  10007117: C6 00 01           mov         byte ptr [eax],1
  1000711A: 8B CE              mov         ecx,esi
  1000711C: 89 37              mov         dword ptr [edi],esi
  1000711E: 8B D1              mov         edx,ecx
  10007120: 33 C0              xor         eax,eax
  10007122: 8B FD              mov         edi,ebp
  10007124: 6A 00              push        0
  10007126: C1 E9 02           shr         ecx,2
  10007129: F3 AB              rep stos    dword ptr es:[edi]
  1000712B: 8B CA              mov         ecx,edx
  1000712D: 83 E1 03           and         ecx,3
  10007130: F3 AA              rep stos    byte ptr es:[edi]
  10007132: E8 A7 11 00 00     call        100082DE
  10007137: 50                 push        eax
  10007138: E8 72 11 00 00     call        100082AF
  1000713D: 83 C4 08           add         esp,8
  10007140: 85 DB              test        ebx,ebx
  10007142: 76 20              jbe         10007164
  10007144: 8D B5 FD 07 00 00  lea         esi,[ebp+000007FDh]
  1000714A: E8 6D 11 00 00     call        100082BC
  1000714F: 66 89 46 FE        mov         word ptr [esi-2],ax
  10007153: E8 64 11 00 00     call        100082BC
  10007158: 66 89 06           mov         word ptr [esi],ax
  1000715B: 81 C6 00 08 00 00  add         esi,800h
  10007161: 4B                 dec         ebx
  10007162: 75 E6              jne         1000714A
  10007164: 8A 44 24 18        mov         al,byte ptr [esp+18h]
  10007168: 5F                 pop         edi
  10007169: 5E                 pop         esi
  1000716A: 5D                 pop         ebp
  1000716B: 5B                 pop         ebx
  1000716C: 59                 pop         ecx
  1000716D: C2 10 00           ret         10h
  10007170: 8B C1              mov         eax,ecx
  10007172: 8B 0D B8 E4 01 10  mov         ecx,dword ptr ds:[1001E4B8h]
  10007178: 89 08              mov         dword ptr [eax],ecx
  1000717A: C3                 ret
  1000717B: 90                 nop
  1000717C: 90                 nop
  1000717D: 90                 nop
  1000717E: 90                 nop
  1000717F: 90                 nop
  10007180: 8D 41 10           lea         eax,[ecx+10h]
  10007183: 24 F0              and         al,0F0h
  10007185: C3                 ret
  10007186: 90                 nop
  10007187: 90                 nop
  10007188: 90                 nop
  10007189: 90                 nop
  1000718A: 90                 nop
  1000718B: 90                 nop
  1000718C: 90                 nop
  1000718D: 90                 nop
  1000718E: 90                 nop
  1000718F: 90                 nop
  10007190: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10007194: 57                 push        edi
  10007195: 8B FA              mov         edi,edx
  10007197: 83 C9 FF           or          ecx,0FFFFFFFFh
  1000719A: 33 C0              xor         eax,eax
  1000719C: F2 AE              repne scas  byte ptr es:[edi]
  1000719E: F7 D1              not         ecx
  100071A0: 83 C1 FE           add         ecx,0FFFFFFFEh
  100071A3: 5F                 pop         edi
  100071A4: 85 C9              test        ecx,ecx
  100071A6: 7E 11              jle         100071B9
  100071A8: 80 3C 11 5C        cmp         byte ptr [ecx+edx],5Ch
  100071AC: 74 06              je          100071B4
  100071AE: 49                 dec         ecx
  100071AF: 85 C9              test        ecx,ecx
  100071B1: 7F F5              jg          100071A8
  100071B3: C3                 ret
  100071B4: C6 44 11 01 00     mov         byte ptr [ecx+edx+1],0
  100071B9: C3                 ret
  100071BA: 90                 nop
  100071BB: 90                 nop
  100071BC: 90                 nop
  100071BD: 90                 nop
  100071BE: 90                 nop
  100071BF: 90                 nop
  100071C0: 55                 push        ebp
  100071C1: 8B EC              mov         ebp,esp
  100071C3: 83 7D 0C 01        cmp         dword ptr [ebp+0Ch],1
  100071C7: 75 69              jne         10007232
  100071C9: 53                 push        ebx
  100071CA: 56                 push        esi
  100071CB: 33 DB              xor         ebx,ebx
  100071CD: 57                 push        edi
  100071CE: 89 5D 0C           mov         dword ptr [ebp+0Ch],ebx
  100071D1: E8 B5 F8 00 00     call        10016A8B
  100071D6: 53                 push        ebx
  100071D7: 68 60 19 02 10     push        10021960h
  100071DC: 53                 push        ebx
  100071DD: 8B F0              mov         esi,eax
  100071DF: FF 75 08           push        dword ptr [ebp+8]
  100071E2: 8B 7E 08           mov         edi,dword ptr [esi+8]
  100071E5: E8 FF 01 01 00     call        100173E9
  100071EA: 85 C0              test        eax,eax
  100071EC: 75 07              jne         100071F5
  100071EE: E8 AA 0C 01 00     call        10017E9D
  100071F3: EB 32              jmp         10007227
  100071F5: E8 C8 FA 00 00     call        10016CC2
  100071FA: 8B 58 04           mov         ebx,dword ptr [eax+4]
  100071FD: 85 DB              test        ebx,ebx
  100071FF: 74 14              je          10007215
  10007201: 8B 03              mov         eax,dword ptr [ebx]
  10007203: 8B CB              mov         ecx,ebx
  10007205: FF 50 50           call        dword ptr [eax+50h]
  10007208: 85 C0              test        eax,eax
  1000720A: 75 09              jne         10007215
  1000720C: 8B 03              mov         eax,dword ptr [ebx]
  1000720E: 8B CB              mov         ecx,ebx
  10007210: FF 50 68           call        dword ptr [eax+68h]
  10007213: EB D9              jmp         100071EE
  10007215: FF 75 08           push        dword ptr [ebp+8]
  10007218: 89 7E 08           mov         dword ptr [esi+8],edi
  1000721B: E8 6A 01 01 00     call        1001738A
  10007220: C7 45 0C 01 00 00  mov         dword ptr [ebp+0Ch],1
            00
  10007227: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000722A: 89 7E 08           mov         dword ptr [esi+8],edi
  1000722D: 5F                 pop         edi
  1000722E: 5E                 pop         esi
  1000722F: 5B                 pop         ebx
  10007230: EB 53              jmp         10007285
  10007232: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  10007236: 75 30              jne         10007268
  10007238: E8 85 FA 00 00     call        10016CC2
  1000723D: 8B 40 04           mov         eax,dword ptr [eax+4]
  10007240: 85 C0              test        eax,eax
  10007242: 74 07              je          1000724B
  10007244: 8B 10              mov         edx,dword ptr [eax]
  10007246: 8B C8              mov         ecx,eax
  10007248: FF 52 68           call        dword ptr [edx+68h]
  1000724B: E8 01 BA 00 00     call        10012C51
  10007250: 6A FF              push        0FFFFFFFFh
  10007252: E8 03 BA 00 00     call        10012C5A
  10007257: E8 41 0C 01 00     call        10017E9D
  1000725C: 6A 01              push        1
  1000725E: FF 75 08           push        dword ptr [ebp+8]
  10007261: E8 3A 01 01 00     call        100173A0
  10007266: EB 1A              jmp         10007282
  10007268: 83 7D 0C 03        cmp         dword ptr [ebp+0Ch],3
  1000726C: 75 14              jne         10007282
  1000726E: E8 DE B9 00 00     call        10012C51
  10007273: 6A FF              push        0FFFFFFFFh
  10007275: E8 E0 B9 00 00     call        10012C5A
  1000727A: FF 75 08           push        dword ptr [ebp+8]
  1000727D: E8 4F AF 00 00     call        100121D1
  10007282: 6A 01              push        1
  10007284: 58                 pop         eax
  10007285: 5D                 pop         ebp
  10007286: C2 0C 00           ret         0Ch
  10007289: 6A 01              push        1
  1000728B: 6A 00              push        0
  1000728D: E8 0E 01 01 00     call        100173A0
  10007292: E8 6D 03 01 00     call        10017604
  10007297: E9 25 01 01 00     jmp         100173C1
  1000729C: E9 00 00 00 00     jmp         100072A1
  100072A1: E8 14 01 01 00     call        100173BA
  100072A6: 68 89 72 00 10     push        10007289h
  100072AB: E8 C8 0D 00 00     call        10008078
  100072B0: 59                 pop         ecx
  100072B1: A2 98 1A 02 10     mov         byte ptr ds:[10021A98h],al
  100072B6: C3                 ret
  100072B7: C3                 ret
  100072B8: E8 A0 AE 00 00     call        1001215D
  100072BD: 85 C0              test        eax,eax
  100072BF: 74 08              je          100072C9
  100072C1: 8B 10              mov         edx,dword ptr [eax]
  100072C3: 8B C8              mov         ecx,eax
  100072C5: FF 52 74           call        dword ptr [edx+74h]
  100072C8: C3                 ret
  100072C9: 33 C0              xor         eax,eax
  100072CB: C3                 ret
  100072CC: FF 74 24 04        push        dword ptr [esp+4]
  100072D0: E8 BF A8 00 00     call        10011B94
  100072D5: 59                 pop         ecx
  100072D6: C2 04 00           ret         4
  100072D9: 56                 push        esi
  100072DA: 8B F1              mov         esi,ecx
  100072DC: E8 14 00 00 00     call        100072F5
  100072E1: F6 44 24 08 01     test        byte ptr [esp+8],1
  100072E6: 74 07              je          100072EF
  100072E8: 56                 push        esi
  100072E9: E8 A6 A8 00 00     call        10011B94
  100072EE: 59                 pop         ecx
  100072EF: 8B C6              mov         eax,esi
  100072F1: 5E                 pop         esi
  100072F2: C2 04 00           ret         4
  100072F5: B8 82 82 01 10     mov         eax,10018282h
  100072FA: E8 E5 17 00 00     call        10008AE4
  100072FF: 51                 push        ecx
  10007300: 56                 push        esi
  10007301: 8B F1              mov         esi,ecx
  10007303: 89 75 F0           mov         dword ptr [ebp-10h],esi
  10007306: C7 06 DC 9B 01 10  mov         dword ptr [esi],10019BDCh
  1000730C: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  10007313: E8 60 BB 00 00     call        10012E78
  10007318: 80 65 FC 00        and         byte ptr [ebp-4],0
  1000731C: 8D 4E 20           lea         ecx,[esi+20h]
  1000731F: E8 35 A6 00 00     call        10011959
  10007324: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10007328: 8D 4E 04           lea         ecx,[esi+4]
  1000732B: E8 29 A6 00 00     call        10011959
  10007330: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  10007333: 5E                 pop         esi
  10007334: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000733B: C9                 leave
  1000733C: C3                 ret
  1000733D: 56                 push        esi
  1000733E: 8B F1              mov         esi,ecx
  10007340: FF 74 24 08        push        dword ptr [esp+8]
  10007344: E8 94 BB 00 00     call        10012EDD
  10007349: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000734D: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  10007351: 83 66 10 00        and         dword ptr [esi+10h],0
  10007355: 89 86 94 00 00 00  mov         dword ptr [esi+00000094h],eax
  1000735B: C7 06 78 9C 01 10  mov         dword ptr [esi],10019C78h
  10007361: 8B C6              mov         eax,esi
  10007363: 5E                 pop         esi
  10007364: C2 08 00           ret         8
  10007367: 56                 push        esi
  10007368: 8B F1              mov         esi,ecx
  1000736A: E8 14 00 00 00     call        10007383
  1000736F: F6 44 24 08 01     test        byte ptr [esp+8],1
  10007374: 74 07              je          1000737D
  10007376: 56                 push        esi
  10007377: E8 18 A8 00 00     call        10011B94
  1000737C: 59                 pop         ecx
  1000737D: 8B C6              mov         eax,esi
  1000737F: 5E                 pop         esi
  10007380: C2 04 00           ret         4
  10007383: C7 01 78 9C 01 10  mov         dword ptr [ecx],10019C78h
  10007389: C3                 ret
  1000738A: 56                 push        esi
  1000738B: 8B F1              mov         esi,ecx
  1000738D: FF 74 24 08        push        dword ptr [esp+8]
  10007391: E8 47 BB 00 00     call        10012EDD
  10007396: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000739A: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  1000739E: 83 66 10 00        and         dword ptr [esi+10h],0
  100073A2: 89 86 94 00 00 00  mov         dword ptr [esi+00000094h],eax
  100073A8: C7 06 90 9C 01 10  mov         dword ptr [esi],10019C90h
  100073AE: 8B C6              mov         eax,esi
  100073B0: 5E                 pop         esi
  100073B1: C2 08 00           ret         8
  100073B4: 56                 push        esi
  100073B5: 8B F1              mov         esi,ecx
  100073B7: E8 14 00 00 00     call        100073D0
  100073BC: F6 44 24 08 01     test        byte ptr [esp+8],1
  100073C1: 74 07              je          100073CA
  100073C3: 56                 push        esi
  100073C4: E8 CB A7 00 00     call        10011B94
  100073C9: 59                 pop         ecx
  100073CA: 8B C6              mov         eax,esi
  100073CC: 5E                 pop         esi
  100073CD: C2 04 00           ret         4
  100073D0: C7 01 90 9C 01 10  mov         dword ptr [ecx],10019C90h
  100073D6: C3                 ret
  100073D7: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100073DB: 56                 push        esi
  100073DC: 8B F1              mov         esi,ecx
  100073DE: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  100073E2: 83 66 08 00        and         dword ptr [esi+8],0
  100073E6: 89 06              mov         dword ptr [esi],eax
  100073E8: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100073EC: 89 46 04           mov         dword ptr [esi+4],eax
  100073EF: 8D 46 10           lea         eax,[esi+10h]
  100073F2: 50                 push        eax
  100073F3: FF 15 F4 91 01 10  call        dword ptr ds:[100191F4h]    ; KERNEL32.dll!InitializeCriticalSection
  100073F9: 8B C6              mov         eax,esi
  100073FB: 5E                 pop         esi
  100073FC: C2 08 00           ret         8
  100073FF: 56                 push        esi
  10007400: 8B F1              mov         esi,ecx
  10007402: E8 0C 00 00 00     call        10007413
  10007407: 83 C6 10           add         esi,10h
  1000740A: 56                 push        esi
  1000740B: FF 15 F0 91 01 10  call        dword ptr ds:[100191F0h]    ; KERNEL32.dll!DeleteCriticalSection
  10007411: 5E                 pop         esi
  10007412: C3                 ret
  10007413: 56                 push        esi
  10007414: 8B F1              mov         esi,ecx
  10007416: 57                 push        edi
  10007417: 8D 7E 10           lea         edi,[esi+10h]
  1000741A: 57                 push        edi
  1000741B: FF 15 E8 91 01 10  call        dword ptr ds:[100191E8h]    ; KERNEL32.dll!EnterCriticalSection
  10007421: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10007424: E8 67 A4 00 00     call        10011890
  10007429: 83 66 08 00        and         dword ptr [esi+8],0
  1000742D: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  10007431: 57                 push        edi
  10007432: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  10007438: 5F                 pop         edi
  10007439: 5E                 pop         esi
  1000743A: C3                 ret
  1000743B: B8 8C 82 01 10     mov         eax,1001828Ch
  10007440: E8 9F 16 00 00     call        10008AE4
  10007445: 83 EC 0C           sub         esp,0Ch
  10007448: 53                 push        ebx
  10007449: 56                 push        esi
  1000744A: 8B F1              mov         esi,ecx
  1000744C: 57                 push        edi
  1000744D: 89 65 F0           mov         dword ptr [ebp-10h],esp
  10007450: 89 75 EC           mov         dword ptr [ebp-14h],esi
  10007453: 8D 5E 10           lea         ebx,[esi+10h]
  10007456: 53                 push        ebx
  10007457: FF 15 E8 91 01 10  call        dword ptr ds:[100191E8h]    ; KERNEL32.dll!EnterCriticalSection
  1000745D: 83 7E 0C 00        cmp         dword ptr [esi+0Ch],0
  10007461: 75 31              jne         10007494
  10007463: FF 36              push        dword ptr [esi]
  10007465: 83 65 FC 00        and         dword ptr [ebp-4],0
  10007469: 8D 46 08           lea         eax,[esi+8]
  1000746C: FF 76 04           push        dword ptr [esi+4]
  1000746F: 50                 push        eax
  10007470: E8 FB A3 00 00     call        10011870
  10007475: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10007478: 49                 dec         ecx
  10007479: 8B D1              mov         edx,ecx
  1000747B: 0F AF 16           imul        edx,dword ptr [esi]
  1000747E: 85 C9              test        ecx,ecx
  10007480: 8D 44 02 04        lea         eax,[edx+eax+4]
  10007484: 7C 0E              jl          10007494
  10007486: 41                 inc         ecx
  10007487: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1000748A: 89 10              mov         dword ptr [eax],edx
  1000748C: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000748F: 2B 06              sub         eax,dword ptr [esi]
  10007491: 49                 dec         ecx
  10007492: 75 F3              jne         10007487
  10007494: 8B 7E 0C           mov         edi,dword ptr [esi+0Ch]
  10007497: 53                 push        ebx
  10007498: 8B 07              mov         eax,dword ptr [edi]
  1000749A: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000749D: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  100074A3: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  100074A6: 8B C7              mov         eax,edi
  100074A8: 5F                 pop         edi
  100074A9: 5E                 pop         esi
  100074AA: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100074B1: 5B                 pop         ebx
  100074B2: C9                 leave
  100074B3: C3                 ret
  100074B4: 8B 45 EC           mov         eax,dword ptr [ebp-14h]
  100074B7: 83 C0 10           add         eax,10h
  100074BA: 50                 push        eax
  100074BB: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  100074C1: 6A 00              push        0
  100074C3: 6A 00              push        0
  100074C5: E8 22 20 00 00     call        100094EC
  100074CA: 56                 push        esi
  100074CB: 57                 push        edi
  100074CC: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  100074D0: 8B F1              mov         esi,ecx
  100074D2: 85 FF              test        edi,edi
  100074D4: 74 1B              je          100074F1
  100074D6: 53                 push        ebx
  100074D7: 8D 5E 10           lea         ebx,[esi+10h]
  100074DA: 53                 push        ebx
  100074DB: FF 15 E8 91 01 10  call        dword ptr ds:[100191E8h]    ; KERNEL32.dll!EnterCriticalSection
  100074E1: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  100074E4: 53                 push        ebx
  100074E5: 89 07              mov         dword ptr [edi],eax
  100074E7: 89 7E 0C           mov         dword ptr [esi+0Ch],edi
  100074EA: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  100074F0: 5B                 pop         ebx
  100074F1: 5F                 pop         edi
  100074F2: 5E                 pop         esi
  100074F3: C2 04 00           ret         4
  100074F6: 56                 push        esi
  100074F7: 8B F1              mov         esi,ecx
  100074F9: FF 74 24 08        push        dword ptr [esp+8]
  100074FD: E8 DB B9 00 00     call        10012EDD
  10007502: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007506: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  1000750A: 83 66 10 00        and         dword ptr [esi+10h],0
  1000750E: 89 86 94 00 00 00  mov         dword ptr [esi+00000094h],eax
  10007514: C7 06 D8 9E 01 10  mov         dword ptr [esi],10019ED8h
  1000751A: 8B C6              mov         eax,esi
  1000751C: 5E                 pop         esi
  1000751D: C2 08 00           ret         8
  10007520: 56                 push        esi
  10007521: 8B F1              mov         esi,ecx
  10007523: E8 14 00 00 00     call        1000753C
  10007528: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000752D: 74 07              je          10007536
  1000752F: 56                 push        esi
  10007530: E8 5F A6 00 00     call        10011B94
  10007535: 59                 pop         ecx
  10007536: 8B C6              mov         eax,esi
  10007538: 5E                 pop         esi
  10007539: C2 04 00           ret         4
  1000753C: C7 01 D8 9E 01 10  mov         dword ptr [ecx],10019ED8h
  10007542: C3                 ret
  10007543: 56                 push        esi
  10007544: 8B F1              mov         esi,ecx
  10007546: FF 74 24 08        push        dword ptr [esp+8]
  1000754A: E8 8E B9 00 00     call        10012EDD
  1000754F: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007553: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  10007557: 83 66 10 00        and         dword ptr [esi+10h],0
  1000755B: 89 86 94 00 00 00  mov         dword ptr [esi+00000094h],eax
  10007561: C7 06 F0 9E 01 10  mov         dword ptr [esi],10019EF0h
  10007567: 8B C6              mov         eax,esi
  10007569: 5E                 pop         esi
  1000756A: C2 08 00           ret         8
  1000756D: 56                 push        esi
  1000756E: 8B F1              mov         esi,ecx
  10007570: E8 14 00 00 00     call        10007589
  10007575: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000757A: 74 07              je          10007583
  1000757C: 56                 push        esi
  1000757D: E8 12 A6 00 00     call        10011B94
  10007582: 59                 pop         ecx
  10007583: 8B C6              mov         eax,esi
  10007585: 5E                 pop         esi
  10007586: C2 04 00           ret         4
  10007589: C7 01 F0 9E 01 10  mov         dword ptr [ecx],10019EF0h
  1000758F: C3                 ret
  10007590: 56                 push        esi
  10007591: 8B F1              mov         esi,ecx
  10007593: E8 14 00 00 00     call        100075AC
  10007598: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000759D: 74 07              je          100075A6
  1000759F: 56                 push        esi
  100075A0: E8 EF A5 00 00     call        10011B94
  100075A5: 59                 pop         ecx
  100075A6: 8B C6              mov         eax,esi
  100075A8: 5E                 pop         esi
  100075A9: C2 04 00           ret         4
  100075AC: B8 FC 82 01 10     mov         eax,100182FCh
  100075B1: E8 2E 15 00 00     call        10008AE4
  100075B6: 51                 push        ecx
  100075B7: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  100075BA: C7 01 40 9E 01 10  mov         dword ptr [ecx],10019E40h
  100075C0: 83 65 FC 00        and         dword ptr [ebp-4],0
  100075C4: E8 BA EA 00 00     call        10016083
  100075C9: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  100075CC: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100075D3: C9                 leave
  100075D4: C3                 ret
  100075D5: FF 74 24 08        push        dword ptr [esp+8]
  100075D9: FF 74 24 08        push        dword ptr [esp+8]
  100075DD: FF 71 04           push        dword ptr [ecx+4]
  100075E0: FF 15 5C 90 01 10  call        dword ptr ds:[1001905Ch]    ; GDI32.dll!PtVisible
  100075E6: C2 08 00           ret         8
  100075E9: FF 74 24 04        push        dword ptr [esp+4]
  100075ED: FF 71 04           push        dword ptr [ecx+4]
  100075F0: FF 15 68 90 01 10  call        dword ptr ds:[10019068h]    ; GDI32.dll!RectVisible
  100075F6: C2 04 00           ret         4
  100075F9: FF 74 24 10        push        dword ptr [esp+10h]
  100075FD: FF 74 24 10        push        dword ptr [esp+10h]
  10007601: FF 74 24 10        push        dword ptr [esp+10h]
  10007605: FF 74 24 10        push        dword ptr [esp+10h]
  10007609: FF 71 04           push        dword ptr [ecx+4]
  1000760C: FF 15 60 90 01 10  call        dword ptr ds:[10019060h]    ; GDI32.dll!TextOutA
  10007612: C2 10 00           ret         10h
  10007615: 55                 push        ebp
  10007616: 8B EC              mov         ebp,esp
  10007618: FF 75 20           push        dword ptr [ebp+20h]
  1000761B: FF 75 1C           push        dword ptr [ebp+1Ch]
  1000761E: FF 75 18           push        dword ptr [ebp+18h]
  10007621: FF 75 14           push        dword ptr [ebp+14h]
  10007624: FF 75 10           push        dword ptr [ebp+10h]
  10007627: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000762A: FF 75 08           push        dword ptr [ebp+8]
  1000762D: FF 71 04           push        dword ptr [ecx+4]
  10007630: FF 15 64 90 01 10  call        dword ptr ds:[10019064h]    ; GDI32.dll!ExtTextOutA
  10007636: 5D                 pop         ebp
  10007637: C2 1C 00           ret         1Ch
  1000763A: 55                 push        ebp
  1000763B: 8B EC              mov         ebp,esp
  1000763D: FF 75 24           push        dword ptr [ebp+24h]
  10007640: FF 75 20           push        dword ptr [ebp+20h]
  10007643: FF 75 1C           push        dword ptr [ebp+1Ch]
  10007646: FF 75 18           push        dword ptr [ebp+18h]
  10007649: FF 75 14           push        dword ptr [ebp+14h]
  1000764C: FF 75 10           push        dword ptr [ebp+10h]
  1000764F: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007652: FF 71 04           push        dword ptr [ecx+4]
  10007655: FF 15 B4 92 01 10  call        dword ptr ds:[100192B4h]    ; USER32.dll!TabbedTextOutA
  1000765B: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000765E: 0F BF D0           movsx       edx,ax
  10007661: C1 E8 10           shr         eax,10h
  10007664: 0F BF C0           movsx       eax,ax
  10007667: 89 41 04           mov         dword ptr [ecx+4],eax
  1000766A: 89 11              mov         dword ptr [ecx],edx
  1000766C: 8B C1              mov         eax,ecx
  1000766E: 5D                 pop         ebp
  1000766F: C2 20 00           ret         20h
  10007672: FF 74 24 10        push        dword ptr [esp+10h]
  10007676: FF 74 24 10        push        dword ptr [esp+10h]
  1000767A: FF 74 24 10        push        dword ptr [esp+10h]
  1000767E: FF 74 24 10        push        dword ptr [esp+10h]
  10007682: FF 71 04           push        dword ptr [ecx+4]
  10007685: FF 15 B0 92 01 10  call        dword ptr ds:[100192B0h]    ; USER32.dll!DrawTextA
  1000768B: C2 10 00           ret         10h
  1000768E: 55                 push        ebp
  1000768F: 8B EC              mov         ebp,esp
  10007691: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007694: 85 C0              test        eax,eax
  10007696: 74 03              je          1000769B
  10007698: 8B 40 04           mov         eax,dword ptr [eax+4]
  1000769B: FF 75 24           push        dword ptr [ebp+24h]
  1000769E: FF 75 20           push        dword ptr [ebp+20h]
  100076A1: FF 75 1C           push        dword ptr [ebp+1Ch]
  100076A4: FF 75 18           push        dword ptr [ebp+18h]
  100076A7: FF 75 14           push        dword ptr [ebp+14h]
  100076AA: FF 75 10           push        dword ptr [ebp+10h]
  100076AD: FF 75 0C           push        dword ptr [ebp+0Ch]
  100076B0: 50                 push        eax
  100076B1: FF 71 04           push        dword ptr [ecx+4]
  100076B4: FF 15 AC 92 01 10  call        dword ptr ds:[100192ACh]    ; USER32.dll!GrayStringA
  100076BA: 5D                 pop         ebp
  100076BB: C2 20 00           ret         20h
  100076BE: FF 74 24 10        push        dword ptr [esp+10h]
  100076C2: FF 74 24 10        push        dword ptr [esp+10h]
  100076C6: FF 74 24 10        push        dword ptr [esp+10h]
  100076CA: FF 74 24 10        push        dword ptr [esp+10h]
  100076CE: FF 71 04           push        dword ptr [ecx+4]
  100076D1: FF 15 70 90 01 10  call        dword ptr ds:[10019070h]    ; GDI32.dll!Escape
  100076D7: C2 10 00           ret         10h
  100076DA: 53                 push        ebx
  100076DB: 33 DB              xor         ebx,ebx
  100076DD: 39 1D 90 39 02 10  cmp         dword ptr ds:[10023990h],ebx
  100076E3: 56                 push        esi
  100076E4: 57                 push        edi
  100076E5: 74 10              je          100076F7
  100076E7: 33 C0              xor         eax,eax
  100076E9: 39 1D 88 39 02 10  cmp         dword ptr ds:[10023988h],ebx
  100076EF: 0F 95 C0           setne       al
  100076F2: E9 B7 00 00 00     jmp         100077AE
  100076F7: 68 D4 A2 01 10     push        1001A2D4h    ; "USER32"
  100076FC: FF 15 48 91 01 10  call        dword ptr ds:[10019148h]    ; KERNEL32.dll!GetModuleHandleA
  10007702: 8B F8              mov         edi,eax
  10007704: 3B FB              cmp         edi,ebx
  10007706: 74 76              je          1000777E
  10007708: 8B 35 8C 91 01 10  mov         esi,dword ptr ds:[1001918Ch]    ; KERNEL32.dll!GetProcAddress
  1000770E: 68 C0 A2 01 10     push        1001A2C0h    ; "GetSystemMetrics"
  10007713: 57                 push        edi
  10007714: FF D6              call        esi
  10007716: 3B C3              cmp         eax,ebx
  10007718: A3 78 39 02 10     mov         dword ptr ds:[10023978h],eax
  1000771D: 74 5F              je          1000777E
  1000771F: 68 AC A2 01 10     push        1001A2ACh    ; "MonitorFromWindow"
  10007724: 57                 push        edi
  10007725: FF D6              call        esi
  10007727: 3B C3              cmp         eax,ebx
  10007729: A3 7C 39 02 10     mov         dword ptr ds:[1002397Ch],eax
  1000772E: 74 4E              je          1000777E
  10007730: 68 9C A2 01 10     push        1001A29Ch    ; "MonitorFromRect"
  10007735: 57                 push        edi
  10007736: FF D6              call        esi
  10007738: 3B C3              cmp         eax,ebx
  1000773A: A3 80 39 02 10     mov         dword ptr ds:[10023980h],eax
  1000773F: 74 3D              je          1000777E
  10007741: 68 88 A2 01 10     push        1001A288h    ; "MonitorFromPoint"
  10007746: 57                 push        edi
  10007747: FF D6              call        esi
  10007749: 3B C3              cmp         eax,ebx
  1000774B: A3 84 39 02 10     mov         dword ptr ds:[10023984h],eax
  10007750: 74 2C              je          1000777E
  10007752: 68 74 A2 01 10     push        1001A274h    ; "EnumDisplayMonitors"
  10007757: 57                 push        edi
  10007758: FF D6              call        esi
  1000775A: 3B C3              cmp         eax,ebx
  1000775C: A3 8C 39 02 10     mov         dword ptr ds:[1002398Ch],eax
  10007761: 74 1B              je          1000777E
  10007763: 68 64 A2 01 10     push        1001A264h    ; "GetMonitorInfoA"
  10007768: 57                 push        edi
  10007769: FF D6              call        esi
  1000776B: 3B C3              cmp         eax,ebx
  1000776D: A3 88 39 02 10     mov         dword ptr ds:[10023988h],eax
  10007772: 74 0A              je          1000777E
  10007774: 6A 01              push        1
  10007776: 58                 pop         eax
  10007777: A3 90 39 02 10     mov         dword ptr ds:[10023990h],eax
  1000777C: EB 30              jmp         100077AE
  1000777E: 89 1D 78 39 02 10  mov         dword ptr ds:[10023978h],ebx
  10007784: 89 1D 7C 39 02 10  mov         dword ptr ds:[1002397Ch],ebx
  1000778A: 89 1D 80 39 02 10  mov         dword ptr ds:[10023980h],ebx
  10007790: 89 1D 84 39 02 10  mov         dword ptr ds:[10023984h],ebx
  10007796: 89 1D 88 39 02 10  mov         dword ptr ds:[10023988h],ebx
  1000779C: 89 1D 8C 39 02 10  mov         dword ptr ds:[1002398Ch],ebx
  100077A2: C7 05 90 39 02 10  mov         dword ptr ds:[10023990h],1
            01 00 00 00
  100077AC: 33 C0              xor         eax,eax
  100077AE: 5F                 pop         edi
  100077AF: 5E                 pop         esi
  100077B0: 5B                 pop         ebx
  100077B1: C3                 ret
  100077B2: 56                 push        esi
  100077B3: 57                 push        edi
  100077B4: E8 21 FF FF FF     call        100076DA
  100077B9: 85 C0              test        eax,eax
  100077BB: 74 10              je          100077CD
  100077BD: FF 74 24 10        push        dword ptr [esp+10h]
  100077C1: FF 74 24 10        push        dword ptr [esp+10h]
  100077C5: FF 15 80 39 02 10  call        dword ptr ds:[10023980h]
  100077CB: EB 36              jmp         10007803
  100077CD: F6 44 24 10 03     test        byte ptr [esp+10h],3
  100077D2: 75 2A              jne         100077FE
  100077D4: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  100077D8: 33 C0              xor         eax,eax
  100077DA: 39 46 08           cmp         dword ptr [esi+8],eax
  100077DD: 7E 1B              jle         100077FA
  100077DF: 39 46 0C           cmp         dword ptr [esi+0Ch],eax
  100077E2: 7E 16              jle         100077FA
  100077E4: 8B 3D 8C 92 01 10  mov         edi,dword ptr ds:[1001928Ch]    ; USER32.dll!GetSystemMetrics
  100077EA: 50                 push        eax
  100077EB: FF D7              call        edi
  100077ED: 39 06              cmp         dword ptr [esi],eax
  100077EF: 7D 09              jge         100077FA
  100077F1: 6A 01              push        1
  100077F3: FF D7              call        edi
  100077F5: 39 46 04           cmp         dword ptr [esi+4],eax
  100077F8: 7C 04              jl          100077FE
  100077FA: 33 C0              xor         eax,eax
  100077FC: EB 05              jmp         10007803
  100077FE: B8 42 00 34 12     mov         eax,12340042h
  10007803: 5F                 pop         edi
  10007804: 5E                 pop         esi
  10007805: C2 08 00           ret         8
  10007808: 55                 push        ebp
  10007809: 8B EC              mov         ebp,esp
  1000780B: 83 EC 2C           sub         esp,2Ch
  1000780E: E8 C7 FE FF FF     call        100076DA
  10007813: 85 C0              test        eax,eax
  10007815: 74 0E              je          10007825
  10007817: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000781A: FF 75 08           push        dword ptr [ebp+8]
  1000781D: FF 15 7C 39 02 10  call        dword ptr ds:[1002397Ch]
  10007823: EB 4A              jmp         1000786F
  10007825: F6 45 0C 03        test        byte ptr [ebp+0Ch],3
  10007829: 74 07              je          10007832
  1000782B: B8 42 00 34 12     mov         eax,12340042h
  10007830: EB 3D              jmp         1000786F
  10007832: FF 75 08           push        dword ptr [ebp+8]
  10007835: FF 15 A4 92 01 10  call        dword ptr ds:[100192A4h]    ; USER32.dll!IsIconic
  1000783B: 85 C0              test        eax,eax
  1000783D: 74 0F              je          1000784E
  1000783F: 8D 45 D4           lea         eax,[ebp-2Ch]
  10007842: 50                 push        eax
  10007843: FF 75 08           push        dword ptr [ebp+8]
  10007846: FF 15 88 92 01 10  call        dword ptr ds:[10019288h]    ; USER32.dll!GetWindowPlacement
  1000784C: EB 0D              jmp         1000785B
  1000784E: 8D 45 F0           lea         eax,[ebp-10h]
  10007851: 50                 push        eax
  10007852: FF 75 08           push        dword ptr [ebp+8]
  10007855: FF 15 DC 92 01 10  call        dword ptr ds:[100192DCh]    ; USER32.dll!GetWindowRect
  1000785B: 85 C0              test        eax,eax
  1000785D: 74 0E              je          1000786D
  1000785F: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007862: 8D 45 F0           lea         eax,[ebp-10h]
  10007865: 50                 push        eax
  10007866: E8 47 FF FF FF     call        100077B2
  1000786B: EB 02              jmp         1000786F
  1000786D: 33 C0              xor         eax,eax
  1000786F: C9                 leave
  10007870: C2 08 00           ret         8
  10007873: 55                 push        ebp
  10007874: 8B EC              mov         ebp,esp
  10007876: 83 EC 10           sub         esp,10h
  10007879: 53                 push        ebx
  1000787A: 56                 push        esi
  1000787B: E8 5A FE FF FF     call        100076DA
  10007880: 85 C0              test        eax,eax
  10007882: 74 0E              je          10007892
  10007884: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007887: FF 75 08           push        dword ptr [ebp+8]
  1000788A: FF 15 88 39 02 10  call        dword ptr ds:[10023988h]
  10007890: EB 6E              jmp         10007900
  10007892: 81 7D 08 42 00 34  cmp         dword ptr [ebp+8],12340042h
            12
  10007899: 75 63              jne         100078FE
  1000789B: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  1000789E: 33 F6              xor         esi,esi
  100078A0: 3B DE              cmp         ebx,esi
  100078A2: 74 5A              je          100078FE
  100078A4: 83 3B 28           cmp         dword ptr [ebx],28h
  100078A7: 72 55              jb          100078FE
  100078A9: 8D 45 F0           lea         eax,[ebp-10h]
  100078AC: 56                 push        esi
  100078AD: 50                 push        eax
  100078AE: 56                 push        esi
  100078AF: 6A 30              push        30h
  100078B1: FF 15 A0 92 01 10  call        dword ptr ds:[100192A0h]    ; USER32.dll!SystemParametersInfoA
  100078B7: 85 C0              test        eax,eax
  100078B9: 74 43              je          100078FE
  100078BB: 57                 push        edi
  100078BC: 89 73 04           mov         dword ptr [ebx+4],esi
  100078BF: 89 73 08           mov         dword ptr [ebx+8],esi
  100078C2: 56                 push        esi
  100078C3: 8B 35 8C 92 01 10  mov         esi,dword ptr ds:[1001928Ch]    ; USER32.dll!GetSystemMetrics
  100078C9: FF D6              call        esi
  100078CB: 6A 01              push        1
  100078CD: 89 43 0C           mov         dword ptr [ebx+0Ch],eax
  100078D0: FF D6              call        esi
  100078D2: 8D 7B 14           lea         edi,[ebx+14h]
  100078D5: 8D 75 F0           lea         esi,[ebp-10h]
  100078D8: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100078D9: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100078DA: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100078DB: 83 3B 48           cmp         dword ptr [ebx],48h
  100078DE: 6A 01              push        1
  100078E0: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100078E1: 5E                 pop         esi
  100078E2: 89 43 10           mov         dword ptr [ebx+10h],eax
  100078E5: 89 73 24           mov         dword ptr [ebx+24h],esi
  100078E8: 5F                 pop         edi
  100078E9: 72 0F              jb          100078FA
  100078EB: 83 C3 28           add         ebx,28h
  100078EE: 68 DC A2 01 10     push        1001A2DCh    ; "DISPLAY"
  100078F3: 53                 push        ebx
  100078F4: FF 15 60 91 01 10  call        dword ptr ds:[10019160h]    ; KERNEL32.dll!lstrcpyA
  100078FA: 8B C6              mov         eax,esi
  100078FC: EB 02              jmp         10007900
  100078FE: 33 C0              xor         eax,eax
  10007900: 5E                 pop         esi
  10007901: 5B                 pop         ebx
  10007902: C9                 leave
  10007903: C2 08 00           ret         8
  10007906: 8B 41 20           mov         eax,dword ptr [ecx+20h]
  10007909: 85 C0              test        eax,eax
  1000790B: 75 09              jne         10007916
  1000790D: FF 71 1C           push        dword ptr [ecx+1Ch]
  10007910: FF 15 38 93 01 10  call        dword ptr ds:[10019338h]    ; USER32.dll!GetParent
  10007916: 50                 push        eax
  10007917: E8 5D BD 00 00     call        10013679
  1000791C: C3                 ret
  1000791D: C2 04 00           ret         4
  10007920: 6A 00              push        0
  10007922: FF 71 1C           push        dword ptr [ecx+1Ch]
  10007925: FF 15 4C 93 01 10  call        dword ptr ds:[1001934Ch]    ; USER32.dll!EnableWindow
  1000792B: C3                 ret
  1000792C: 6A 01              push        1
  1000792E: FF 71 1C           push        dword ptr [ecx+1Ch]
  10007931: FF 15 4C 93 01 10  call        dword ptr ds:[1001934Ch]    ; USER32.dll!EnableWindow
  10007937: C3                 ret
  10007938: E8 85 F3 00 00     call        10016CC2
  1000793D: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10007940: E9 D8 B0 00 00     jmp         10012A1D
  10007945: 56                 push        esi
  10007946: 8B F1              mov         esi,ecx
  10007948: E8 14 00 00 00     call        10007961
  1000794D: F6 44 24 08 01     test        byte ptr [esp+8],1
  10007952: 74 07              je          1000795B
  10007954: 56                 push        esi
  10007955: E8 3A A2 00 00     call        10011B94
  1000795A: 59                 pop         ecx
  1000795B: 8B C6              mov         eax,esi
  1000795D: 5E                 pop         esi
  1000795E: C2 04 00           ret         4
  10007961: B8 48 84 01 10     mov         eax,10018448h
  10007966: E8 79 11 00 00     call        10008AE4
  1000796B: 51                 push        ecx
  1000796C: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  1000796F: C7 01 3C A5 01 10  mov         dword ptr [ecx],1001A53Ch
  10007975: 83 65 FC 00        and         dword ptr [ebp-4],0
  10007979: E8 CA DF 00 00     call        10015948
  1000797E: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  10007981: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007988: C9                 leave
  10007989: C3                 ret
  1000798A: 55                 push        ebp
  1000798B: 8B EC              mov         ebp,esp
  1000798D: 51                 push        ecx
  1000798E: 53                 push        ebx
  1000798F: 56                 push        esi
  10007990: 57                 push        edi
  10007991: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007994: 83 C0 0C           add         eax,0Ch
  10007997: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000799A: 64 8B 1D 00 00 00  mov         ebx,dword ptr fs:[00000000h]
            00
  100079A1: 8B 03              mov         eax,dword ptr [ebx]
  100079A3: 64 A3 00 00 00 00  mov         dword ptr fs:[00000000h],eax
  100079A9: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100079AC: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  100079AF: 8B 63 FC           mov         esp,dword ptr [ebx-4]
  100079B2: 8B 6D FC           mov         ebp,dword ptr [ebp-4]
  100079B5: FF E0              jmp         eax
  100079B7: 5F                 pop         edi
  100079B8: 5E                 pop         esi
  100079B9: 5B                 pop         ebx
  100079BA: C9                 leave
  100079BB: C2 08 00           ret         8
  100079BE: 58                 pop         eax
  100079BF: 59                 pop         ecx
  100079C0: 87 04 24           xchg        eax,dword ptr [esp]
  100079C3: FF E0              jmp         eax
  100079C5: 58                 pop         eax
  100079C6: 59                 pop         ecx
  100079C7: 87 04 24           xchg        eax,dword ptr [esp]
  100079CA: FF E0              jmp         eax
  100079CC: 55                 push        ebp
  100079CD: 8B EC              mov         ebp,esp
  100079CF: 51                 push        ecx
  100079D0: 51                 push        ecx
  100079D1: 53                 push        ebx
  100079D2: 56                 push        esi
  100079D3: 57                 push        edi
  100079D4: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100079DA: 89 45 F8           mov         dword ptr [ebp-8],eax
  100079DD: C7 45 FC F4 79 00  mov         dword ptr [ebp-4],100079F4h
            10
  100079E4: 6A 00              push        0
  100079E6: FF 75 0C           push        dword ptr [ebp+0Ch]
  100079E9: FF 75 FC           push        dword ptr [ebp-4]
  100079EC: FF 75 08           push        dword ptr [ebp+8]
  100079EF: E8 22 9A 00 00     call        10011416
  100079F4: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  100079F7: 8B 40 04           mov         eax,dword ptr [eax+4]
  100079FA: 24 FD              and         al,0FDh
  100079FC: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  100079FF: 89 41 04           mov         dword ptr [ecx+4],eax
  10007A02: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10007A08: 8B 5D F8           mov         ebx,dword ptr [ebp-8]
  10007A0B: 89 03              mov         dword ptr [ebx],eax
  10007A0D: 64 89 1D 00 00 00  mov         dword ptr fs:[00000000h],ebx
            00
  10007A14: 5F                 pop         edi
  10007A15: 5E                 pop         esi
  10007A16: 5B                 pop         ebx
  10007A17: C9                 leave
  10007A18: C2 08 00           ret         8
  10007A1B: 55                 push        ebp
  10007A1C: 8B EC              mov         ebp,esp
  10007A1E: 83 EC 04           sub         esp,4
  10007A21: 53                 push        ebx
  10007A22: 56                 push        esi
  10007A23: 57                 push        edi
  10007A24: FC                 cld
  10007A25: 89 45 FC           mov         dword ptr [ebp-4],eax
  10007A28: 33 C0              xor         eax,eax
  10007A2A: 50                 push        eax
  10007A2B: 50                 push        eax
  10007A2C: 50                 push        eax
  10007A2D: FF 75 FC           push        dword ptr [ebp-4]
  10007A30: FF 75 14           push        dword ptr [ebp+14h]
  10007A33: FF 75 10           push        dword ptr [ebp+10h]
  10007A36: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007A39: FF 75 08           push        dword ptr [ebp+8]
  10007A3C: E8 B0 21 00 00     call        10009BF1
  10007A41: 83 C4 20           add         esp,20h
  10007A44: 89 45 14           mov         dword ptr [ebp+14h],eax
  10007A47: 5F                 pop         edi
  10007A48: 5E                 pop         esi
  10007A49: 5B                 pop         ebx
  10007A4A: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  10007A4D: 8B E5              mov         esp,ebp
  10007A4F: 5D                 pop         ebp
  10007A50: C3                 ret
  10007A51: 55                 push        ebp
  10007A52: 8B EC              mov         ebp,esp
  10007A54: 83 EC 14           sub         esp,14h
  10007A57: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007A5A: 83 65 EC 00        and         dword ptr [ebp-14h],0
  10007A5E: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10007A61: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  10007A64: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  10007A67: C7 45 F0 A5 7A 00  mov         dword ptr [ebp-10h],10007AA5h
            10
  10007A6E: 40                 inc         eax
  10007A6F: 89 4D F8           mov         dword ptr [ebp-8],ecx
  10007A72: 89 45 FC           mov         dword ptr [ebp-4],eax
  10007A75: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10007A7B: 89 45 EC           mov         dword ptr [ebp-14h],eax
  10007A7E: 8D 85 EC FF FF FF  lea         eax,[ebp+FFFFFFECh]
  10007A84: 64 A3 00 00 00 00  mov         dword ptr fs:[00000000h],eax
  10007A8A: FF 75 18           push        dword ptr [ebp+18h]
  10007A8D: 51                 push        ecx
  10007A8E: FF 75 10           push        dword ptr [ebp+10h]
  10007A91: E8 7A 29 00 00     call        1000A410
  10007A96: 8B C8              mov         ecx,eax
  10007A98: 8B 45 EC           mov         eax,dword ptr [ebp-14h]
  10007A9B: 64 A3 00 00 00 00  mov         dword ptr fs:[00000000h],eax
  10007AA1: 8B C1              mov         eax,ecx
  10007AA3: C9                 leave
  10007AA4: C3                 ret
  10007AA5: 55                 push        ebp
  10007AA6: 8B EC              mov         ebp,esp
  10007AA8: FC                 cld
  10007AA9: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007AAC: 6A 00              push        0
  10007AAE: 50                 push        eax
  10007AAF: FF 70 10           push        dword ptr [eax+10h]
  10007AB2: FF 70 08           push        dword ptr [eax+8]
  10007AB5: 6A 00              push        0
  10007AB7: FF 75 10           push        dword ptr [ebp+10h]
  10007ABA: FF 70 0C           push        dword ptr [eax+0Ch]
  10007ABD: FF 75 08           push        dword ptr [ebp+8]
  10007AC0: E8 2C 21 00 00     call        10009BF1
  10007AC5: 83 C4 20           add         esp,20h
  10007AC8: 5D                 pop         ebp
  10007AC9: C3                 ret
  10007ACA: 55                 push        ebp
  10007ACB: 8B EC              mov         ebp,esp
  10007ACD: 83 EC 34           sub         esp,34h
  10007AD0: 53                 push        ebx
  10007AD1: 56                 push        esi
  10007AD2: 57                 push        edi
  10007AD3: 83 65 D8 00        and         dword ptr [ebp-28h],0
  10007AD7: C7 45 DC 80 7B 00  mov         dword ptr [ebp-24h],10007B80h
            10
  10007ADE: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  10007AE1: 89 45 E0           mov         dword ptr [ebp-20h],eax
  10007AE4: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007AE7: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10007AEA: 8B 45 1C           mov         eax,dword ptr [ebp+1Ch]
  10007AED: 89 45 E8           mov         dword ptr [ebp-18h],eax
  10007AF0: 8B 45 20           mov         eax,dword ptr [ebp+20h]
  10007AF3: 89 45 EC           mov         dword ptr [ebp-14h],eax
  10007AF6: 83 65 F0 00        and         dword ptr [ebp-10h],0
  10007AFA: 83 65 F4 00        and         dword ptr [ebp-0Ch],0
  10007AFE: 83 65 F8 00        and         dword ptr [ebp-8],0
  10007B02: 83 65 FC 00        and         dword ptr [ebp-4],0
  10007B06: C7 45 F0 52 7B 00  mov         dword ptr [ebp-10h],10007B52h
            10
  10007B0D: 89 65 F4           mov         dword ptr [ebp-0Ch],esp
  10007B10: 89 6D F8           mov         dword ptr [ebp-8],ebp
  10007B13: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10007B19: 89 45 D8           mov         dword ptr [ebp-28h],eax
  10007B1C: 8D 85 D8 FF FF FF  lea         eax,[ebp+FFFFFFD8h]
  10007B22: 64 A3 00 00 00 00  mov         dword ptr fs:[00000000h],eax
  10007B28: C7 45 CC 01 00 00  mov         dword ptr [ebp-34h],1
            00
  10007B2F: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007B32: 89 45 D0           mov         dword ptr [ebp-30h],eax
  10007B35: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10007B38: 89 45 D4           mov         dword ptr [ebp-2Ch],eax
  10007B3B: 8D 45 D0           lea         eax,[ebp-30h]
  10007B3E: 50                 push        eax
  10007B3F: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007B42: FF 30              push        dword ptr [eax]
  10007B44: E8 98 29 00 00     call        1000A4E1
  10007B49: FF 50 68           call        dword ptr [eax+68h]
  10007B4C: 59                 pop         ecx
  10007B4D: 59                 pop         ecx
  10007B4E: 83 65 CC 00        and         dword ptr [ebp-34h],0
  10007B52: 83 7D FC 00        cmp         dword ptr [ebp-4],0
  10007B56: 74 17              je          10007B6F
  10007B58: 64 8B 1D 00 00 00  mov         ebx,dword ptr fs:[00000000h]
            00
  10007B5F: 8B 03              mov         eax,dword ptr [ebx]
  10007B61: 8B 5D D8           mov         ebx,dword ptr [ebp-28h]
  10007B64: 89 03              mov         dword ptr [ebx],eax
  10007B66: 64 89 1D 00 00 00  mov         dword ptr fs:[00000000h],ebx
            00
  10007B6D: EB 09              jmp         10007B78
  10007B6F: 8B 45 D8           mov         eax,dword ptr [ebp-28h]
  10007B72: 64 A3 00 00 00 00  mov         dword ptr fs:[00000000h],eax
  10007B78: 8B 45 CC           mov         eax,dword ptr [ebp-34h]
  10007B7B: 5F                 pop         edi
  10007B7C: 5E                 pop         esi
  10007B7D: 5B                 pop         ebx
  10007B7E: C9                 leave
  10007B7F: C3                 ret
  10007B80: 55                 push        ebp
  10007B81: 8B EC              mov         ebp,esp
  10007B83: 53                 push        ebx
  10007B84: 56                 push        esi
  10007B85: 57                 push        edi
  10007B86: FC                 cld
  10007B87: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007B8A: 8B 40 04           mov         eax,dword ptr [eax+4]
  10007B8D: 83 E0 66           and         eax,66h
  10007B90: 85 C0              test        eax,eax
  10007B92: 74 0F              je          10007BA3
  10007B94: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007B97: C7 40 24 01 00 00  mov         dword ptr [eax+24h],1
            00
  10007B9E: 6A 01              push        1
  10007BA0: 58                 pop         eax
  10007BA1: EB 4D              jmp         10007BF0
  10007BA3: 6A 01              push        1
  10007BA5: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007BA8: FF 70 14           push        dword ptr [eax+14h]
  10007BAB: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007BAE: FF 70 10           push        dword ptr [eax+10h]
  10007BB1: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007BB4: FF 70 08           push        dword ptr [eax+8]
  10007BB7: 6A 00              push        0
  10007BB9: FF 75 10           push        dword ptr [ebp+10h]
  10007BBC: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007BBF: FF 70 0C           push        dword ptr [eax+0Ch]
  10007BC2: FF 75 08           push        dword ptr [ebp+8]
  10007BC5: E8 27 20 00 00     call        10009BF1
  10007BCA: 83 C4 20           add         esp,20h
  10007BCD: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10007BD0: 83 78 24 00        cmp         dword ptr [eax+24h],0
  10007BD4: 75 0B              jne         10007BE1
  10007BD6: FF 75 08           push        dword ptr [ebp+8]
  10007BD9: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007BDC: E8 EB FD FF FF     call        100079CC
  10007BE1: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  10007BE4: 8B 63 1C           mov         esp,dword ptr [ebx+1Ch]
  10007BE7: 8B 6B 20           mov         ebp,dword ptr [ebx+20h]
  10007BEA: FF 63 18           jmp         dword ptr [ebx+18h]
  10007BED: 6A 01              push        1
  10007BEF: 58                 pop         eax
  10007BF0: 5F                 pop         edi
  10007BF1: 5E                 pop         esi
  10007BF2: 5B                 pop         ebx
  10007BF3: 5D                 pop         ebp
  10007BF4: C3                 ret
  10007BF5: 55                 push        ebp
  10007BF6: 8B EC              mov         ebp,esp
  10007BF8: 51                 push        ecx
  10007BF9: 53                 push        ebx
  10007BFA: 56                 push        esi
  10007BFB: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  10007BFF: 57                 push        edi
  10007C00: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10007C03: 8B 77 0C           mov         esi,dword ptr [edi+0Ch]
  10007C06: 8B 5F 10           mov         ebx,dword ptr [edi+10h]
  10007C09: 8B C6              mov         eax,esi
  10007C0B: 89 75 08           mov         dword ptr [ebp+8],esi
  10007C0E: 89 45 FC           mov         dword ptr [ebp-4],eax
  10007C11: 7C 39              jl          10007C4C
  10007C13: 83 FE FF           cmp         esi,0FFFFFFFFh
  10007C16: 75 05              jne         10007C1D
  10007C18: E8 2C 2A 00 00     call        1000A649
  10007C1D: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10007C20: 4E                 dec         esi
  10007C21: 8D 04 B6           lea         eax,[esi+esi*4]
  10007C24: 39 4C 83 04        cmp         dword ptr [ebx+eax*4+4],ecx
  10007C28: 8D 04 83           lea         eax,[ebx+eax*4]
  10007C2B: 7D 05              jge         10007C32
  10007C2D: 3B 48 08           cmp         ecx,dword ptr [eax+8]
  10007C30: 7E 05              jle         10007C37
  10007C32: 83 FE FF           cmp         esi,0FFFFFFFFh
  10007C35: 75 0C              jne         10007C43
  10007C37: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007C3A: FF 4D 0C           dec         dword ptr [ebp+0Ch]
  10007C3D: 89 45 FC           mov         dword ptr [ebp-4],eax
  10007C40: 89 75 08           mov         dword ptr [ebp+8],esi
  10007C43: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  10007C47: 7D CA              jge         10007C13
  10007C49: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10007C4C: 8B 4D 14           mov         ecx,dword ptr [ebp+14h]
  10007C4F: 46                 inc         esi
  10007C50: 89 31              mov         dword ptr [ecx],esi
  10007C52: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  10007C55: 89 01              mov         dword ptr [ecx],eax
  10007C57: 3B 47 0C           cmp         eax,dword ptr [edi+0Ch]
  10007C5A: 77 04              ja          10007C60
  10007C5C: 3B F0              cmp         esi,eax
  10007C5E: 76 05              jbe         10007C65
  10007C60: E8 E4 29 00 00     call        1000A649
  10007C65: 8D 04 B6           lea         eax,[esi+esi*4]
  10007C68: 5F                 pop         edi
  10007C69: 5E                 pop         esi
  10007C6A: 8D 04 83           lea         eax,[ebx+eax*4]
  10007C6D: 5B                 pop         ebx
  10007C6E: C9                 leave
  10007C6F: C3                 ret
  10007C70: 55                 push        ebp
  10007C71: 8B EC              mov         ebp,esp
  10007C73: 53                 push        ebx
  10007C74: 56                 push        esi
  10007C75: 57                 push        edi
  10007C76: 55                 push        ebp
  10007C77: 6A 00              push        0
  10007C79: 6A 00              push        0
  10007C7B: 68 88 7C 00 10     push        10007C88h
  10007C80: FF 75 08           push        dword ptr [ebp+8]
  10007C83: E8 8E 97 00 00     call        10011416
  10007C88: 5D                 pop         ebp
  10007C89: 5F                 pop         edi
  10007C8A: 5E                 pop         esi
  10007C8B: 5B                 pop         ebx
  10007C8C: 8B E5              mov         esp,ebp
  10007C8E: 5D                 pop         ebp
  10007C8F: C3                 ret
  10007C90: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10007C94: F7 41 04 06 00 00  test        dword ptr [ecx+4],6
            00
  10007C9B: B8 01 00 00 00     mov         eax,1
  10007CA0: 74 0F              je          10007CB1
  10007CA2: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007CA6: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10007CAA: 89 02              mov         dword ptr [edx],eax
  10007CAC: B8 03 00 00 00     mov         eax,3
  10007CB1: C3                 ret
  10007CB2: 53                 push        ebx
  10007CB3: 56                 push        esi
  10007CB4: 57                 push        edi
  10007CB5: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007CB9: 50                 push        eax
  10007CBA: 6A FE              push        0FFFFFFFEh
  10007CBC: 68 90 7C 00 10     push        10007C90h
  10007CC1: 64 FF 35 00 00 00  push        dword ptr fs:[00000000h]
            00
  10007CC8: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10007CCF: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10007CD3: 8B 58 08           mov         ebx,dword ptr [eax+8]
  10007CD6: 8B 70 0C           mov         esi,dword ptr [eax+0Ch]
  10007CD9: 83 FE FF           cmp         esi,0FFFFFFFFh
  10007CDC: 74 2E              je          10007D0C
  10007CDE: 3B 74 24 24        cmp         esi,dword ptr [esp+24h]
  10007CE2: 74 28              je          10007D0C
  10007CE4: 8D 34 76           lea         esi,[esi+esi*2]
  10007CE7: 8B 0C B3           mov         ecx,dword ptr [ebx+esi*4]
  10007CEA: 89 4C 24 08        mov         dword ptr [esp+8],ecx
  10007CEE: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  10007CF1: 83 7C B3 04 00     cmp         dword ptr [ebx+esi*4+4],0
  10007CF6: 75 12              jne         10007D0A
  10007CF8: 68 01 01 00 00     push        101h
  10007CFD: 8B 44 B3 08        mov         eax,dword ptr [ebx+esi*4+8]
  10007D01: E8 40 00 00 00     call        10007D46
  10007D06: FF 54 B3 08        call        dword ptr [ebx+esi*4+8]
  10007D0A: EB C3              jmp         10007CCF
  10007D0C: 64 8F 05 00 00 00  pop         dword ptr fs:[00000000h]
            00
  10007D13: 83 C4 0C           add         esp,0Ch
  10007D16: 5F                 pop         edi
  10007D17: 5E                 pop         esi
  10007D18: 5B                 pop         ebx
  10007D19: C3                 ret
  10007D1A: 33 C0              xor         eax,eax
  10007D1C: 64 8B 0D 00 00 00  mov         ecx,dword ptr fs:[00000000h]
            00
  10007D23: 81 79 04 90 7C 00  cmp         dword ptr [ecx+4],10007C90h
            10
  10007D2A: 75 10              jne         10007D3C
  10007D2C: 8B 51 0C           mov         edx,dword ptr [ecx+0Ch]
  10007D2F: 8B 52 0C           mov         edx,dword ptr [edx+0Ch]
  10007D32: 39 51 08           cmp         dword ptr [ecx+8],edx
  10007D35: 75 05              jne         10007D3C
  10007D37: B8 01 00 00 00     mov         eax,1
  10007D3C: C3                 ret
  10007D3D: 53                 push        ebx
  10007D3E: 51                 push        ecx
  10007D3F: BB 28 E9 01 10     mov         ebx,1001E928h
  10007D44: EB 0A              jmp         10007D50
  10007D46: 53                 push        ebx
  10007D47: 51                 push        ecx
  10007D48: BB 28 E9 01 10     mov         ebx,1001E928h
  10007D4D: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10007D50: 89 4B 08           mov         dword ptr [ebx+8],ecx
  10007D53: 89 43 04           mov         dword ptr [ebx+4],eax
  10007D56: 89 6B 0C           mov         dword ptr [ebx+0Ch],ebp
  10007D59: 59                 pop         ecx
  10007D5A: 5B                 pop         ebx
  10007D5B: C2 04 00           ret         4
  10007D5E: CC                 int         3
  10007D5F: CC                 int         3
  10007D60: 51                 push        ecx
  10007D61: 3D 00 10 00 00     cmp         eax,1000h
  10007D66: 8D 4C 24 08        lea         ecx,[esp+8]
  10007D6A: 72 14              jb          10007D80
  10007D6C: 81 E9 00 10 00 00  sub         ecx,1000h
  10007D72: 2D 00 10 00 00     sub         eax,1000h
  10007D77: 85 01              test        dword ptr [ecx],eax
  10007D79: 3D 00 10 00 00     cmp         eax,1000h
  10007D7E: 73 EC              jae         10007D6C
  10007D80: 2B C8              sub         ecx,eax
  10007D82: 8B C4              mov         eax,esp
  10007D84: 85 01              test        dword ptr [ecx],eax
  10007D86: 8B E1              mov         esp,ecx
  10007D88: 8B 08              mov         ecx,dword ptr [eax]
  10007D8A: 8B 40 04           mov         eax,dword ptr [eax+4]
  10007D8D: 50                 push        eax
  10007D8E: C3                 ret
  10007D8F: E8 13 00 00 00     call        10007DA7
  10007D94: E8 56 29 00 00     call        1000A6EF
  10007D99: A3 44 3A 02 10     mov         dword ptr ds:[10023A44h],eax
  10007D9E: E8 FC 28 00 00     call        1000A69F
  10007DA3: DB E2              fnclex
  10007DA5: C3                 ret
  10007DA6: C3                 ret
  10007DA7: B8 C8 AA 00 10     mov         eax,1000AAC8h
  10007DAC: C7 05 BC EC 01 10  mov         dword ptr ds:[1001ECBCh],1000A772h
            72 A7 00 10
  10007DB6: A3 B8 EC 01 10     mov         dword ptr ds:[1001ECB8h],eax
  10007DBB: C7 05 C0 EC 01 10  mov         dword ptr ds:[1001ECC0h],1000A7D8h
            D8 A7 00 10
  10007DC5: C7 05 C4 EC 01 10  mov         dword ptr ds:[1001ECC4h],1000A718h
            18 A7 00 10
  10007DCF: C7 05 C8 EC 01 10  mov         dword ptr ds:[1001ECC8h],1000A7C0h
            C0 A7 00 10
  10007DD9: A3 CC EC 01 10     mov         dword ptr ds:[1001ECCCh],eax
  10007DDE: C3                 ret
  10007DDF: CC                 int         3
  10007DE0: 55                 push        ebp
  10007DE1: 8B EC              mov         ebp,esp
  10007DE3: 83 C4 F4           add         esp,0FFFFFFF4h
  10007DE6: 9B                 wait
  10007DE7: D9 7D FE           fnstcw      word ptr [ebp-2]
  10007DEA: 9B                 wait
  10007DEB: 66 8B 45 FE        mov         ax,word ptr [ebp-2]
  10007DEF: 80 CC 0C           or          ah,0Ch
  10007DF2: 66 89 45 FC        mov         word ptr [ebp-4],ax
  10007DF6: D9 6D FC           fldcw       word ptr [ebp-4]
  10007DF9: DF 7D F4           fistp       qword ptr [ebp-0Ch]
  10007DFC: D9 6D FE           fldcw       word ptr [ebp-2]
  10007DFF: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  10007E02: 8B 55 F8           mov         edx,dword ptr [ebp-8]
  10007E05: C9                 leave
  10007E06: C3                 ret
  10007E07: 55                 push        ebp
  10007E08: 8B EC              mov         ebp,esp
  10007E0A: 83 3D 5C 4F 02 10  cmp         dword ptr ds:[10024F5Ch],0
            00
  10007E11: 53                 push        ebx
  10007E12: 56                 push        esi
  10007E13: 57                 push        edi
  10007E14: 75 12              jne         10007E28
  10007E16: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007E19: FF 75 08           push        dword ptr [ebp+8]
  10007E1C: E8 2F 2E 00 00     call        1000AC50
  10007E21: 59                 pop         ecx
  10007E22: 59                 pop         ecx
  10007E23: E9 89 00 00 00     jmp         10007EB1
  10007E28: 6A 19              push        19h
  10007E2A: E8 A4 2D 00 00     call        1000ABD3
  10007E2F: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10007E32: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10007E35: 59                 pop         ecx
  10007E36: 66 0F B6 0F        movzx       cx,byte ptr [edi]
  10007E3A: 0F B6 C1           movzx       eax,cl
  10007E3D: 47                 inc         edi
  10007E3E: 89 4D 0C           mov         dword ptr [ebp+0Ch],ecx
  10007E41: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  10007E48: 74 16              je          10007E60
  10007E4A: 8A 07              mov         al,byte ptr [edi]
  10007E4C: 84 C0              test        al,al
  10007E4E: 75 06              jne         10007E56
  10007E50: 83 65 0C 00        and         dword ptr [ebp+0Ch],0
  10007E54: EB 0A              jmp         10007E60
  10007E56: 33 D2              xor         edx,edx
  10007E58: 47                 inc         edi
  10007E59: 8A F1              mov         dh,cl
  10007E5B: 8A D0              mov         dl,al
  10007E5D: 89 55 0C           mov         dword ptr [ebp+0Ch],edx
  10007E60: 66 0F B6 1E        movzx       bx,byte ptr [esi]
  10007E64: 0F B6 C3           movzx       eax,bl
  10007E67: 46                 inc         esi
  10007E68: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  10007E6F: 74 13              je          10007E84
  10007E71: 8A 06              mov         al,byte ptr [esi]
  10007E73: 84 C0              test        al,al
  10007E75: 75 04              jne         10007E7B
  10007E77: 33 DB              xor         ebx,ebx
  10007E79: EB 09              jmp         10007E84
  10007E7B: 33 C9              xor         ecx,ecx
  10007E7D: 46                 inc         esi
  10007E7E: 8A EB              mov         ch,bl
  10007E80: 8A C8              mov         cl,al
  10007E82: 8B D9              mov         ebx,ecx
  10007E84: 66 39 5D 0C        cmp         word ptr [ebp+0Ch],bx
  10007E88: 75 09              jne         10007E93
  10007E8A: 66 83 7D 0C 00     cmp         word ptr [ebp+0Ch],0
  10007E8F: 74 16              je          10007EA7
  10007E91: EB A3              jmp         10007E36
  10007E93: 6A 19              push        19h
  10007E95: E8 9A 2D 00 00     call        1000AC34
  10007E9A: 66 3B 5D 0C        cmp         bx,word ptr [ebp+0Ch]
  10007E9E: 59                 pop         ecx
  10007E9F: 1B C0              sbb         eax,eax
  10007EA1: 83 E0 02           and         eax,2
  10007EA4: 48                 dec         eax
  10007EA5: EB 0A              jmp         10007EB1
  10007EA7: 6A 19              push        19h
  10007EA9: E8 86 2D 00 00     call        1000AC34
  10007EAE: 59                 pop         ecx
  10007EAF: 33 C0              xor         eax,eax
  10007EB1: 5F                 pop         edi
  10007EB2: 5E                 pop         esi
  10007EB3: 5B                 pop         ebx
  10007EB4: 5D                 pop         ebp
  10007EB5: C3                 ret
  10007EB6: 55                 push        ebp
  10007EB7: 8B EC              mov         ebp,esp
  10007EB9: 83 EC 20           sub         esp,20h
  10007EBC: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10007EBF: 56                 push        esi
  10007EC0: 89 45 E8           mov         dword ptr [ebp-18h],eax
  10007EC3: 89 45 E0           mov         dword ptr [ebp-20h],eax
  10007EC6: 8D 45 10           lea         eax,[ebp+10h]
  10007EC9: C7 45 EC 42 00 00  mov         dword ptr [ebp-14h],42h
            00
  10007ED0: 50                 push        eax
  10007ED1: 8D 45 E0           lea         eax,[ebp-20h]
  10007ED4: FF 75 0C           push        dword ptr [ebp+0Ch]
  10007ED7: C7 45 E4 FF FF FF  mov         dword ptr [ebp-1Ch],7FFFFFFFh
            7F
  10007EDE: 50                 push        eax
  10007EDF: E8 08 2F 00 00     call        1000ADEC
  10007EE4: 83 C4 0C           add         esp,0Ch
  10007EE7: FF 4D E4           dec         dword ptr [ebp-1Ch]
  10007EEA: 8B F0              mov         esi,eax
  10007EEC: 78 08              js          10007EF6
  10007EEE: 8B 45 E0           mov         eax,dword ptr [ebp-20h]
  10007EF1: 80 20 00           and         byte ptr [eax],0
  10007EF4: EB 0D              jmp         10007F03
  10007EF6: 8D 45 E0           lea         eax,[ebp-20h]
  10007EF9: 50                 push        eax
  10007EFA: 6A 00              push        0
  10007EFC: E8 D3 2D 00 00     call        1000ACD4
  10007F01: 59                 pop         ecx
  10007F02: 59                 pop         ecx
  10007F03: 8B C6              mov         eax,esi
  10007F05: 5E                 pop         esi
  10007F06: C9                 leave
  10007F07: C3                 ret
  10007F08: CC                 int         3
  10007F09: CC                 int         3
  10007F0A: CC                 int         3
  10007F0B: CC                 int         3
  10007F0C: CC                 int         3
  10007F0D: CC                 int         3
  10007F0E: CC                 int         3
  10007F0F: CC                 int         3
  10007F10: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007F14: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10007F18: 0B C8              or          ecx,eax
  10007F1A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10007F1E: 75 09              jne         10007F29
  10007F20: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007F24: F7 E1              mul         eax,ecx
  10007F26: C2 10 00           ret         10h
  10007F29: 53                 push        ebx
  10007F2A: F7 E1              mul         eax,ecx
  10007F2C: 8B D8              mov         ebx,eax
  10007F2E: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007F32: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  10007F36: 03 D8              add         ebx,eax
  10007F38: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007F3C: F7 E1              mul         eax,ecx
  10007F3E: 03 D3              add         edx,ebx
  10007F40: 5B                 pop         ebx
  10007F41: C2 10 00           ret         10h
  10007F44: CC                 int         3
  10007F45: CC                 int         3
  10007F46: CC                 int         3
  10007F47: CC                 int         3
  10007F48: CC                 int         3
  10007F49: CC                 int         3
  10007F4A: CC                 int         3
  10007F4B: CC                 int         3
  10007F4C: CC                 int         3
  10007F4D: CC                 int         3
  10007F4E: CC                 int         3
  10007F4F: CC                 int         3
  10007F50: 57                 push        edi
  10007F51: 56                 push        esi
  10007F52: 53                 push        ebx
  10007F53: 33 FF              xor         edi,edi
  10007F55: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10007F59: 0B C0              or          eax,eax
  10007F5B: 7D 14              jge         10007F71
  10007F5D: 47                 inc         edi
  10007F5E: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10007F62: F7 D8              neg         eax
  10007F64: F7 DA              neg         edx
  10007F66: 83 D8 00           sbb         eax,0
  10007F69: 89 44 24 14        mov         dword ptr [esp+14h],eax
  10007F6D: 89 54 24 10        mov         dword ptr [esp+10h],edx
  10007F71: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10007F75: 0B C0              or          eax,eax
  10007F77: 7D 14              jge         10007F8D
  10007F79: 47                 inc         edi
  10007F7A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10007F7E: F7 D8              neg         eax
  10007F80: F7 DA              neg         edx
  10007F82: 83 D8 00           sbb         eax,0
  10007F85: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10007F89: 89 54 24 18        mov         dword ptr [esp+18h],edx
  10007F8D: 0B C0              or          eax,eax
  10007F8F: 75 18              jne         10007FA9
  10007F91: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10007F95: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10007F99: 33 D2              xor         edx,edx
  10007F9B: F7 F1              div         eax,ecx
  10007F9D: 8B D8              mov         ebx,eax
  10007F9F: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007FA3: F7 F1              div         eax,ecx
  10007FA5: 8B D3              mov         edx,ebx
  10007FA7: EB 41              jmp         10007FEA
  10007FA9: 8B D8              mov         ebx,eax
  10007FAB: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10007FAF: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10007FB3: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007FB7: D1 EB              shr         ebx,1
  10007FB9: D1 D9              rcr         ecx,1
  10007FBB: D1 EA              shr         edx,1
  10007FBD: D1 D8              rcr         eax,1
  10007FBF: 0B DB              or          ebx,ebx
  10007FC1: 75 F4              jne         10007FB7
  10007FC3: F7 F1              div         eax,ecx
  10007FC5: 8B F0              mov         esi,eax
  10007FC7: F7 64 24 1C        mul         eax,dword ptr [esp+1Ch]
  10007FCB: 8B C8              mov         ecx,eax
  10007FCD: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10007FD1: F7 E6              mul         eax,esi
  10007FD3: 03 D1              add         edx,ecx
  10007FD5: 72 0E              jb          10007FE5
  10007FD7: 3B 54 24 14        cmp         edx,dword ptr [esp+14h]
  10007FDB: 77 08              ja          10007FE5
  10007FDD: 72 07              jb          10007FE6
  10007FDF: 3B 44 24 10        cmp         eax,dword ptr [esp+10h]
  10007FE3: 76 01              jbe         10007FE6
  10007FE5: 4E                 dec         esi
  10007FE6: 33 D2              xor         edx,edx
  10007FE8: 8B C6              mov         eax,esi
  10007FEA: 4F                 dec         edi
  10007FEB: 75 07              jne         10007FF4
  10007FED: F7 DA              neg         edx
  10007FEF: F7 D8              neg         eax
  10007FF1: 83 DA 00           sbb         edx,0
  10007FF4: 5B                 pop         ebx
  10007FF5: 5E                 pop         esi
  10007FF6: 5F                 pop         edi
  10007FF7: C2 10 00           ret         10h
  10007FFA: 56                 push        esi
  10007FFB: E8 11 14 00 00     call        10009411
  10008000: FF 35 74 51 02 10  push        dword ptr ds:[10025174h]
  10008006: E8 1B 15 00 00     call        10009526
  1000800B: 8B 15 74 51 02 10  mov         edx,dword ptr ds:[10025174h]
  10008011: 59                 pop         ecx
  10008012: 8B 0D 70 51 02 10  mov         ecx,dword ptr ds:[10025170h]
  10008018: 8B F1              mov         esi,ecx
  1000801A: 2B F2              sub         esi,edx
  1000801C: 83 C6 04           add         esi,4
  1000801F: 3B C6              cmp         eax,esi
  10008021: 73 3D              jae         10008060
  10008023: 52                 push        edx
  10008024: E8 FD 14 00 00     call        10009526
  10008029: 83 C0 10           add         eax,10h
  1000802C: 50                 push        eax
  1000802D: FF 35 74 51 02 10  push        dword ptr ds:[10025174h]
  10008033: E8 BE 35 00 00     call        1000B5F6
  10008038: 83 C4 0C           add         esp,0Ch
  1000803B: 85 C0              test        eax,eax
  1000803D: 75 04              jne         10008043
  1000803F: 33 F6              xor         esi,esi
  10008041: EB 2C              jmp         1000806F
  10008043: 8B 0D 70 51 02 10  mov         ecx,dword ptr ds:[10025170h]
  10008049: 2B 0D 74 51 02 10  sub         ecx,dword ptr ds:[10025174h]
  1000804F: A3 74 51 02 10     mov         dword ptr ds:[10025174h],eax
  10008054: C1 F9 02           sar         ecx,2
  10008057: 8D 0C 88           lea         ecx,[eax+ecx*4]
  1000805A: 89 0D 70 51 02 10  mov         dword ptr ds:[10025170h],ecx
  10008060: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008064: 89 01              mov         dword ptr [ecx],eax
  10008066: 83 05 70 51 02 10  add         dword ptr ds:[10025170h],4
            04
  1000806D: 8B F0              mov         esi,eax
  1000806F: E8 A6 13 00 00     call        1000941A
  10008074: 8B C6              mov         eax,esi
  10008076: 5E                 pop         esi
  10008077: C3                 ret
  10008078: FF 74 24 04        push        dword ptr [esp+4]
  1000807C: E8 79 FF FF FF     call        10007FFA
  10008081: F7 D8              neg         eax
  10008083: 1B C0              sbb         eax,eax
  10008085: 59                 pop         ecx
  10008086: F7 D8              neg         eax
  10008088: 48                 dec         eax
  10008089: C3                 ret
  1000808A: 68 80 00 00 00     push        80h
  1000808F: E8 CF 04 00 00     call        10008563
  10008094: 85 C0              test        eax,eax
  10008096: 59                 pop         ecx
  10008097: A3 74 51 02 10     mov         dword ptr ds:[10025174h],eax
  1000809C: 75 0D              jne         100080AB
  1000809E: 6A 18              push        18h
  100080A0: E8 8B 04 00 00     call        10008530
  100080A5: A1 74 51 02 10     mov         eax,dword ptr ds:[10025174h]
  100080AA: 59                 pop         ecx
  100080AB: 83 20 00           and         dword ptr [eax],0
  100080AE: A1 74 51 02 10     mov         eax,dword ptr ds:[10025174h]
  100080B3: A3 70 51 02 10     mov         dword ptr ds:[10025170h],eax
  100080B8: C3                 ret
  100080B9: CC                 int         3
  100080BA: CC                 int         3
  100080BB: CC                 int         3
  100080BC: CC                 int         3
  100080BD: CC                 int         3
  100080BE: CC                 int         3
  100080BF: CC                 int         3
  100080C0: 55                 push        ebp
  100080C1: 8B EC              mov         ebp,esp
  100080C3: 57                 push        edi
  100080C4: 56                 push        esi
  100080C5: 53                 push        ebx
  100080C6: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  100080C9: E3 26              jecxz       100080F1
  100080CB: 8B D9              mov         ebx,ecx
  100080CD: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  100080D0: 8B F7              mov         esi,edi
  100080D2: 33 C0              xor         eax,eax
  100080D4: F2 AE              repne scas  byte ptr es:[edi]
  100080D6: F7 D9              neg         ecx
  100080D8: 03 CB              add         ecx,ebx
  100080DA: 8B FE              mov         edi,esi
  100080DC: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  100080DF: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  100080E1: 8A 46 FF           mov         al,byte ptr [esi-1]
  100080E4: 33 C9              xor         ecx,ecx
  100080E6: 3A 47 FF           cmp         al,byte ptr [edi-1]
  100080E9: 77 04              ja          100080EF
  100080EB: 74 04              je          100080F1
  100080ED: 49                 dec         ecx
  100080EE: 49                 dec         ecx
  100080EF: F7 D1              not         ecx
  100080F1: 8B C1              mov         eax,ecx
  100080F3: 5B                 pop         ebx
  100080F4: 5E                 pop         esi
  100080F5: 5F                 pop         edi
  100080F6: C9                 leave
  100080F7: C3                 ret
  100080F8: FF 74 24 04        push        dword ptr [esp+4]
  100080FC: FF 15 80 90 01 10  call        dword ptr ds:[10019080h]    ; KERNEL32.dll!DeleteFileA
  10008102: 85 C0              test        eax,eax
  10008104: 75 08              jne         1000810E
  10008106: FF 15 28 91 01 10  call        dword ptr ds:[10019128h]    ; KERNEL32.dll!GetLastError
  1000810C: EB 02              jmp         10008110
  1000810E: 33 C0              xor         eax,eax
  10008110: 85 C0              test        eax,eax
  10008112: 74 0B              je          1000811F
  10008114: 50                 push        eax
  10008115: E8 52 1A 00 00     call        10009B6C
  1000811A: 59                 pop         ecx
  1000811B: 83 C8 FF           or          eax,0FFFFFFFFh
  1000811E: C3                 ret
  1000811F: 33 C0              xor         eax,eax
  10008121: C3                 ret
  10008122: 55                 push        ebp
  10008123: 8B EC              mov         ebp,esp
  10008125: 6A FF              push        0FFFFFFFFh
  10008127: 68 68 A5 01 10     push        1001A568h
  1000812C: 68 30 B9 00 10     push        1000B930h
  10008131: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10008137: 50                 push        eax
  10008138: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000813F: 83 EC 10           sub         esp,10h
  10008142: 53                 push        ebx
  10008143: 56                 push        esi
  10008144: 57                 push        edi
  10008145: 33 C0              xor         eax,eax
  10008147: 89 45 E0           mov         dword ptr [ebp-20h],eax
  1000814A: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000814D: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10008150: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  10008153: 3B 45 10           cmp         eax,dword ptr [ebp+10h]
  10008156: 7D 13              jge         1000816B
  10008158: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1000815B: 8B CE              mov         ecx,esi
  1000815D: FF 55 14           call        dword ptr [ebp+14h]
  10008160: 03 75 0C           add         esi,dword ptr [ebp+0Ch]
  10008163: 89 75 08           mov         dword ptr [ebp+8],esi
  10008166: FF 45 E4           inc         dword ptr [ebp-1Ch]
  10008169: EB E5              jmp         10008150
  1000816B: C7 45 E0 01 00 00  mov         dword ptr [ebp-20h],1
            00
  10008172: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10008176: E8 11 00 00 00     call        1000818C
  1000817B: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000817E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10008185: 5F                 pop         edi
  10008186: 5E                 pop         esi
  10008187: 5B                 pop         ebx
  10008188: C9                 leave
  10008189: C2 14 00           ret         14h
  1000818C: 83 7D E0 00        cmp         dword ptr [ebp-20h],0
  10008190: 75 11              jne         100081A3
  10008192: FF 75 18           push        dword ptr [ebp+18h]
  10008195: FF 75 E4           push        dword ptr [ebp-1Ch]
  10008198: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000819B: FF 75 08           push        dword ptr [ebp+8]
  1000819E: E8 81 00 00 00     call        10008224
  100081A3: C3                 ret
  100081A4: 55                 push        ebp
  100081A5: 8B EC              mov         ebp,esp
  100081A7: 6A FF              push        0FFFFFFFFh
  100081A9: 68 78 A5 01 10     push        1001A578h
  100081AE: 68 30 B9 00 10     push        1000B930h
  100081B3: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100081B9: 50                 push        eax
  100081BA: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100081C1: 83 EC 0C           sub         esp,0Ch
  100081C4: 53                 push        ebx
  100081C5: 56                 push        esi
  100081C6: 57                 push        edi
  100081C7: 83 65 E4 00        and         dword ptr [ebp-1Ch],0
  100081CB: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  100081CE: 8B C6              mov         eax,esi
  100081D0: 0F AF 45 10        imul        eax,dword ptr [ebp+10h]
  100081D4: 01 45 08           add         dword ptr [ebp+8],eax
  100081D7: 83 65 FC 00        and         dword ptr [ebp-4],0
  100081DB: FF 4D 10           dec         dword ptr [ebp+10h]
  100081DE: 78 0B              js          100081EB
  100081E0: 29 75 08           sub         dword ptr [ebp+8],esi
  100081E3: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  100081E6: FF 55 14           call        dword ptr [ebp+14h]
  100081E9: EB F0              jmp         100081DB
  100081EB: C7 45 E4 01 00 00  mov         dword ptr [ebp-1Ch],1
            00
  100081F2: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  100081F6: E8 11 00 00 00     call        1000820C
  100081FB: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  100081FE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10008205: 5F                 pop         edi
  10008206: 5E                 pop         esi
  10008207: 5B                 pop         ebx
  10008208: C9                 leave
  10008209: C2 10 00           ret         10h
  1000820C: 83 7D E4 00        cmp         dword ptr [ebp-1Ch],0
  10008210: 75 11              jne         10008223
  10008212: FF 75 14           push        dword ptr [ebp+14h]
  10008215: FF 75 10           push        dword ptr [ebp+10h]
  10008218: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000821B: FF 75 08           push        dword ptr [ebp+8]
  1000821E: E8 01 00 00 00     call        10008224
  10008223: C3                 ret
  10008224: 55                 push        ebp
  10008225: 8B EC              mov         ebp,esp
  10008227: 6A FF              push        0FFFFFFFFh
  10008229: 68 88 A5 01 10     push        1001A588h
  1000822E: 68 30 B9 00 10     push        1000B930h
  10008233: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10008239: 50                 push        eax
  1000823A: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10008241: 51                 push        ecx
  10008242: 51                 push        ecx
  10008243: 53                 push        ebx
  10008244: 56                 push        esi
  10008245: 57                 push        edi
  10008246: 89 65 E8           mov         dword ptr [ebp-18h],esp
  10008249: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000824D: FF 4D 10           dec         dword ptr [ebp+10h]
  10008250: 78 1B              js          1000826D
  10008252: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10008255: 2B 4D 0C           sub         ecx,dword ptr [ebp+0Ch]
  10008258: 89 4D 08           mov         dword ptr [ebp+8],ecx
  1000825B: FF 55 14           call        dword ptr [ebp+14h]
  1000825E: EB ED              jmp         1000824D
  10008260: FF 75 EC           push        dword ptr [ebp-14h]
  10008263: E8 7C 1D 00 00     call        10009FE4
  10008268: 59                 pop         ecx
  10008269: C3                 ret
  1000826A: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  1000826D: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10008271: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  10008274: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000827B: 5F                 pop         edi
  1000827C: 5E                 pop         esi
  1000827D: 5B                 pop         ebx
  1000827E: C9                 leave
  1000827F: C2 10 00           ret         10h
  10008282: CC                 int         3
  10008283: CC                 int         3
  10008284: CC                 int         3
  10008285: CC                 int         3
  10008286: CC                 int         3
  10008287: CC                 int         3
  10008288: CC                 int         3
  10008289: CC                 int         3
  1000828A: CC                 int         3
  1000828B: CC                 int         3
  1000828C: CC                 int         3
  1000828D: CC                 int         3
  1000828E: CC                 int         3
  1000828F: CC                 int         3
  10008290: 80 F9 40           cmp         cl,40h
  10008293: 73 15              jae         100082AA
  10008295: 80 F9 20           cmp         cl,20h
  10008298: 73 06              jae         100082A0
  1000829A: 0F AD D0           shrd        eax,edx,cl
  1000829D: D3 EA              shr         edx,cl
  1000829F: C3                 ret
  100082A0: 8B C2              mov         eax,edx
  100082A2: 33 D2              xor         edx,edx
  100082A4: 80 E1 1F           and         cl,1Fh
  100082A7: D3 E8              shr         eax,cl
  100082A9: C3                 ret
  100082AA: 33 C0              xor         eax,eax
  100082AC: 33 D2              xor         edx,edx
  100082AE: C3                 ret
  100082AF: E8 2D 22 00 00     call        1000A4E1
  100082B4: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100082B8: 89 48 14           mov         dword ptr [eax+14h],ecx
  100082BB: C3                 ret
  100082BC: E8 20 22 00 00     call        1000A4E1
  100082C1: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  100082C4: 69 C9 FD 43 03 00  imul        ecx,ecx,343FDh
  100082CA: 81 C1 C3 9E 26 00  add         ecx,269EC3h
  100082D0: 89 48 14           mov         dword ptr [eax+14h],ecx
  100082D3: 8B C1              mov         eax,ecx
  100082D5: C1 E8 10           shr         eax,10h
  100082D8: 25 FF 7F 00 00     and         eax,7FFFh
  100082DD: C3                 ret
  100082DE: 55                 push        ebp
  100082DF: 8B EC              mov         ebp,esp
  100082E1: 81 EC CC 00 00 00  sub         esp,0CCh
  100082E7: 8D 45 F0           lea         eax,[ebp-10h]
  100082EA: 50                 push        eax
  100082EB: FF 15 24 91 01 10  call        dword ptr ds:[10019124h]    ; KERNEL32.dll!GetLocalTime
  100082F1: 8D 45 E0           lea         eax,[ebp-20h]
  100082F4: 50                 push        eax
  100082F5: FF 15 98 90 01 10  call        dword ptr ds:[10019098h]    ; KERNEL32.dll!GetSystemTime
  100082FB: 66 8B 45 EA        mov         ax,word ptr [ebp-16h]
  100082FF: 66 3B 05 5A 3A 02  cmp         ax,word ptr ds:[10023A5Ah]
            10
  10008306: 75 3B              jne         10008343
  10008308: 66 8B 45 E8        mov         ax,word ptr [ebp-18h]
  1000830C: 66 3B 05 58 3A 02  cmp         ax,word ptr ds:[10023A58h]
            10
  10008313: 75 2E              jne         10008343
  10008315: 66 8B 45 E6        mov         ax,word ptr [ebp-1Ah]
  10008319: 66 3B 05 56 3A 02  cmp         ax,word ptr ds:[10023A56h]
            10
  10008320: 75 21              jne         10008343
  10008322: 66 8B 45 E2        mov         ax,word ptr [ebp-1Eh]
  10008326: 66 3B 05 52 3A 02  cmp         ax,word ptr ds:[10023A52h]
            10
  1000832D: 75 14              jne         10008343
  1000832F: 66 8B 45 E0        mov         ax,word ptr [ebp-20h]
  10008333: 66 3B 05 50 3A 02  cmp         ax,word ptr ds:[10023A50h]
            10
  1000833A: 75 07              jne         10008343
  1000833C: A1 48 3A 02 10     mov         eax,dword ptr ds:[10023A48h]
  10008341: EB 45              jmp         10008388
  10008343: 8D 85 34 FF FF FF  lea         eax,[ebp+FFFFFF34h]
  10008349: 50                 push        eax
  1000834A: FF 15 94 90 01 10  call        dword ptr ds:[10019094h]    ; KERNEL32.dll!GetTimeZoneInformation
  10008350: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10008353: 74 1B              je          10008370
  10008355: 83 F8 02           cmp         eax,2
  10008358: 75 12              jne         1000836C
  1000835A: 66 83 7D CE 00     cmp         word ptr [ebp-32h],0
  1000835F: 74 0B              je          1000836C
  10008361: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  10008365: 74 05              je          1000836C
  10008367: 6A 01              push        1
  10008369: 58                 pop         eax
  1000836A: EB 07              jmp         10008373
  1000836C: 33 C0              xor         eax,eax
  1000836E: EB 03              jmp         10008373
  10008370: 83 C8 FF           or          eax,0FFFFFFFFh
  10008373: 56                 push        esi
  10008374: 57                 push        edi
  10008375: 8D 75 E0           lea         esi,[ebp-20h]
  10008378: BF 50 3A 02 10     mov         edi,10023A50h
  1000837D: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000837E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000837F: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10008380: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10008381: 5F                 pop         edi
  10008382: A3 48 3A 02 10     mov         dword ptr ds:[10023A48h],eax
  10008387: 5E                 pop         esi
  10008388: 50                 push        eax
  10008389: 0F B7 45 FC        movzx       eax,word ptr [ebp-4]
  1000838D: 50                 push        eax
  1000838E: 0F B7 45 FA        movzx       eax,word ptr [ebp-6]
  10008392: 50                 push        eax
  10008393: 0F B7 45 F8        movzx       eax,word ptr [ebp-8]
  10008397: 50                 push        eax
  10008398: 0F B7 45 F6        movzx       eax,word ptr [ebp-0Ah]
  1000839C: 50                 push        eax
  1000839D: 0F B7 45 F2        movzx       eax,word ptr [ebp-0Eh]
  100083A1: 50                 push        eax
  100083A2: 0F B7 45 F0        movzx       eax,word ptr [ebp-10h]
  100083A6: 50                 push        eax
  100083A7: E8 5C 36 00 00     call        1000BA08
  100083AC: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  100083AF: 83 C4 1C           add         esp,1Ch
  100083B2: 85 C9              test        ecx,ecx
  100083B4: 74 02              je          100083B8
  100083B6: 89 01              mov         dword ptr [ecx],eax
  100083B8: C9                 leave
  100083B9: C3                 ret
  100083BA: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100083BE: 83 F8 01           cmp         eax,1
  100083C1: 0F 85 88 00 00 00  jne         1000844F
  100083C7: FF 15 50 91 01 10  call        dword ptr ds:[10019150h]    ; KERNEL32.dll!GetVersion
  100083CD: 6A 01              push        1
  100083CF: A3 78 3A 02 10     mov         dword ptr ds:[10023A78h],eax
  100083D4: E8 AE 3E 00 00     call        1000C287
  100083D9: 85 C0              test        eax,eax
  100083DB: 59                 pop         ecx
  100083DC: 74 3C              je          1000841A
  100083DE: A1 78 3A 02 10     mov         eax,dword ptr ds:[10023A78h]
  100083E3: 33 C9              xor         ecx,ecx
  100083E5: 8A 0D 79 3A 02 10  mov         cl,byte ptr ds:[10023A79h]
  100083EB: 25 FF 00 00 00     and         eax,0FFh
  100083F0: C1 2D 78 3A 02 10  shr         dword ptr ds:[10023A78h],10h
            10
  100083F7: A3 80 3A 02 10     mov         dword ptr ds:[10023A80h],eax
  100083FC: 89 0D 84 3A 02 10  mov         dword ptr ds:[10023A84h],ecx
  10008402: C1 E0 08           shl         eax,8
  10008405: 03 C1              add         eax,ecx
  10008407: A3 7C 3A 02 10     mov         dword ptr ds:[10023A7Ch],eax
  1000840C: E8 4B 20 00 00     call        1000A45C
  10008411: 85 C0              test        eax,eax
  10008413: 75 09              jne         1000841E
  10008415: E8 CA 3E 00 00     call        1000C2E4
  1000841A: 33 C0              xor         eax,eax
  1000841C: EB 72              jmp         10008490
  1000841E: FF 15 9C 90 01 10  call        dword ptr ds:[1001909Ch]    ; KERNEL32.dll!GetCommandLineA
  10008424: A3 78 51 02 10     mov         dword ptr ds:[10025178h],eax
  10008429: E8 B2 3B 00 00     call        1000BFE0
  1000842E: A3 64 3A 02 10     mov         dword ptr ds:[10023A64h],eax
  10008433: E8 92 36 00 00     call        1000BACA
  10008438: E8 56 39 00 00     call        1000BD93
  1000843D: E8 98 38 00 00     call        1000BCDA
  10008442: E8 D8 0E 00 00     call        1000931F
  10008447: FF 05 60 3A 02 10  inc         dword ptr ds:[10023A60h]
  1000844D: EB 3E              jmp         1000848D
  1000844F: 33 C9              xor         ecx,ecx
  10008451: 3B C1              cmp         eax,ecx
  10008453: 75 2C              jne         10008481
  10008455: 39 0D 60 3A 02 10  cmp         dword ptr ds:[10023A60h],ecx
  1000845B: 7E BD              jle         1000841A
  1000845D: FF 0D 60 3A 02 10  dec         dword ptr ds:[10023A60h]
  10008463: 39 0D B0 3A 02 10  cmp         dword ptr ds:[10023AB0h],ecx
  10008469: 75 05              jne         10008470
  1000846B: E8 ED 0E 00 00     call        1000935D
  10008470: E8 11 38 00 00     call        1000BC86
  10008475: E8 36 20 00 00     call        1000A4B0
  1000847A: E8 65 3E 00 00     call        1000C2E4
  1000847F: EB 0C              jmp         1000848D
  10008481: 83 F8 03           cmp         eax,3
  10008484: 75 07              jne         1000848D
  10008486: 51                 push        ecx
  10008487: E8 BC 20 00 00     call        1000A548
  1000848C: 59                 pop         ecx
  1000848D: 6A 01              push        1
  1000848F: 58                 pop         eax
  10008490: C2 0C 00           ret         0Ch
  10008493: 55                 push        ebp
  10008494: 8B EC              mov         ebp,esp
  10008496: 53                 push        ebx
  10008497: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000849A: 56                 push        esi
  1000849B: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000849E: 57                 push        edi
  1000849F: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  100084A2: 85 F6              test        esi,esi
  100084A4: 75 09              jne         100084AF
  100084A6: 83 3D 60 3A 02 10  cmp         dword ptr ds:[10023A60h],0
            00
  100084AD: EB 26              jmp         100084D5
  100084AF: 83 FE 01           cmp         esi,1
  100084B2: 74 05              je          100084B9
  100084B4: 83 FE 02           cmp         esi,2
  100084B7: 75 22              jne         100084DB
  100084B9: A1 7C 51 02 10     mov         eax,dword ptr ds:[1002517Ch]
  100084BE: 85 C0              test        eax,eax
  100084C0: 74 09              je          100084CB
  100084C2: 57                 push        edi
  100084C3: 56                 push        esi
  100084C4: 53                 push        ebx
  100084C5: FF D0              call        eax
  100084C7: 85 C0              test        eax,eax
  100084C9: 74 0C              je          100084D7
  100084CB: 57                 push        edi
  100084CC: 56                 push        esi
  100084CD: 53                 push        ebx
  100084CE: E8 E7 FE FF FF     call        100083BA
  100084D3: 85 C0              test        eax,eax
  100084D5: 75 04              jne         100084DB
  100084D7: 33 C0              xor         eax,eax
  100084D9: EB 4E              jmp         10008529
  100084DB: 57                 push        edi
  100084DC: 56                 push        esi
  100084DD: 53                 push        ebx
  100084DE: E8 DD EC FF FF     call        100071C0
  100084E3: 83 FE 01           cmp         esi,1
  100084E6: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  100084E9: 75 0C              jne         100084F7
  100084EB: 85 C0              test        eax,eax
  100084ED: 75 37              jne         10008526
  100084EF: 57                 push        edi
  100084F0: 50                 push        eax
  100084F1: 53                 push        ebx
  100084F2: E8 C3 FE FF FF     call        100083BA
  100084F7: 85 F6              test        esi,esi
  100084F9: 74 05              je          10008500
  100084FB: 83 FE 03           cmp         esi,3
  100084FE: 75 26              jne         10008526
  10008500: 57                 push        edi
  10008501: 56                 push        esi
  10008502: 53                 push        ebx
  10008503: E8 B2 FE FF FF     call        100083BA
  10008508: 85 C0              test        eax,eax
  1000850A: 75 03              jne         1000850F
  1000850C: 21 45 0C           and         dword ptr [ebp+0Ch],eax
  1000850F: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  10008513: 74 11              je          10008526
  10008515: A1 7C 51 02 10     mov         eax,dword ptr ds:[1002517Ch]
  1000851A: 85 C0              test        eax,eax
  1000851C: 74 08              je          10008526
  1000851E: 57                 push        edi
  1000851F: 56                 push        esi
  10008520: 53                 push        ebx
  10008521: FF D0              call        eax
  10008523: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  10008526: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10008529: 5F                 pop         edi
  1000852A: 5E                 pop         esi
  1000852B: 5B                 pop         ebx
  1000852C: 5D                 pop         ebp
  1000852D: C2 0C 00           ret         0Ch
  10008530: A1 6C 3A 02 10     mov         eax,dword ptr ds:[10023A6Ch]
  10008535: 83 F8 01           cmp         eax,1
  10008538: 74 0D              je          10008547
  1000853A: 85 C0              test        eax,eax
  1000853C: 75 0E              jne         1000854C
  1000853E: 83 3D 70 3A 02 10  cmp         dword ptr ds:[10023A70h],1
            01
  10008545: 75 05              jne         1000854C
  10008547: E8 40 3E 00 00     call        1000C38C
  1000854C: FF 74 24 04        push        dword ptr [esp+4]
  10008550: E8 70 3E 00 00     call        1000C3C5
  10008555: 68 FF 00 00 00     push        0FFh
  1000855A: FF 15 60 E9 01 10  call        dword ptr ds:[1001E960h]
  10008560: 59                 pop         ecx
  10008561: 59                 pop         ecx
  10008562: C3                 ret
  10008563: FF 35 54 3C 02 10  push        dword ptr ds:[10023C54h]
  10008569: FF 74 24 08        push        dword ptr [esp+8]
  1000856D: E8 03 00 00 00     call        10008575
  10008572: 59                 pop         ecx
  10008573: 59                 pop         ecx
  10008574: C3                 ret
  10008575: 83 7C 24 04 E0     cmp         dword ptr [esp+4],0FFFFFFE0h
  1000857A: 77 22              ja          1000859E
  1000857C: FF 74 24 04        push        dword ptr [esp+4]
  10008580: E8 1C 00 00 00     call        100085A1
  10008585: 85 C0              test        eax,eax
  10008587: 59                 pop         ecx
  10008588: 75 16              jne         100085A0
  1000858A: 39 44 24 08        cmp         dword ptr [esp+8],eax
  1000858E: 74 10              je          100085A0
  10008590: FF 74 24 04        push        dword ptr [esp+4]
  10008594: E8 7F 3F 00 00     call        1000C518
  10008599: 85 C0              test        eax,eax
  1000859B: 59                 pop         ecx
  1000859C: 75 DE              jne         1000857C
  1000859E: 33 C0              xor         eax,eax
  100085A0: C3                 ret
  100085A1: 55                 push        ebp
  100085A2: 8B EC              mov         ebp,esp
  100085A4: 6A FF              push        0FFFFFFFFh
  100085A6: 68 98 A5 01 10     push        1001A598h
  100085AB: 68 30 B9 00 10     push        1000B930h
  100085B0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100085B6: 50                 push        eax
  100085B7: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100085BE: 83 EC 0C           sub         esp,0Ch
  100085C1: 53                 push        ebx
  100085C2: 56                 push        esi
  100085C3: 57                 push        edi
  100085C4: A1 2C 4E 02 10     mov         eax,dword ptr ds:[10024E2Ch]
  100085C9: 83 F8 03           cmp         eax,3
  100085CC: 75 43              jne         10008611
  100085CE: 8B 75 08           mov         esi,dword ptr [ebp+8]
  100085D1: 3B 35 24 4E 02 10  cmp         esi,dword ptr ds:[10024E24h]
  100085D7: 0F 87 93 00 00 00  ja          10008670
  100085DD: 6A 09              push        9
  100085DF: E8 EF 25 00 00     call        1000ABD3
  100085E4: 59                 pop         ecx
  100085E5: 83 65 FC 00        and         dword ptr [ebp-4],0
  100085E9: 56                 push        esi
  100085EA: E8 E0 42 00 00     call        1000C8CF
  100085EF: 59                 pop         ecx
  100085F0: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  100085F3: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  100085F7: E8 0C 00 00 00     call        10008608
  100085FC: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  100085FF: 85 C0              test        eax,eax
  10008601: 74 6D              je          10008670
  10008603: E9 86 00 00 00     jmp         1000868E
  10008608: 6A 09              push        9
  1000860A: E8 25 26 00 00     call        1000AC34
  1000860F: 59                 pop         ecx
  10008610: C3                 ret
  10008611: 83 F8 02           cmp         eax,2
  10008614: 75 5A              jne         10008670
  10008616: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008619: 85 C0              test        eax,eax
  1000861B: 74 08              je          10008625
  1000861D: 8D 70 0F           lea         esi,[eax+0Fh]
  10008620: 83 E6 F0           and         esi,0FFFFFFF0h
  10008623: EB 03              jmp         10008628
  10008625: 6A 10              push        10h
  10008627: 5E                 pop         esi
  10008628: 89 75 08           mov         dword ptr [ebp+8],esi
  1000862B: 3B 35 74 0E 02 10  cmp         esi,dword ptr ds:[10020E74h]
  10008631: 77 2E              ja          10008661
  10008633: 6A 09              push        9
  10008635: E8 99 25 00 00     call        1000ABD3
  1000863A: 59                 pop         ecx
  1000863B: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  10008642: 8B C6              mov         eax,esi
  10008644: C1 E8 04           shr         eax,4
  10008647: 50                 push        eax
  10008648: E8 25 4D 00 00     call        1000D372
  1000864D: 59                 pop         ecx
  1000864E: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10008651: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10008655: E8 0D 00 00 00     call        10008667
  1000865A: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  1000865D: 85 C0              test        eax,eax
  1000865F: 75 2D              jne         1000868E
  10008661: 56                 push        esi
  10008662: EB 1C              jmp         10008680
  10008664: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10008667: 6A 09              push        9
  10008669: E8 C6 25 00 00     call        1000AC34
  1000866E: 59                 pop         ecx
  1000866F: C3                 ret
  10008670: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008673: 85 C0              test        eax,eax
  10008675: 75 03              jne         1000867A
  10008677: 6A 01              push        1
  10008679: 58                 pop         eax
  1000867A: 83 C0 0F           add         eax,0Fh
  1000867D: 24 F0              and         al,0F0h
  1000867F: 50                 push        eax
  10008680: 6A 00              push        0
  10008682: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  10008688: FF 15 A0 90 01 10  call        dword ptr ds:[100190A0h]    ; KERNEL32.dll!HeapAlloc
  1000868E: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  10008691: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10008698: 5F                 pop         edi
  10008699: 5E                 pop         esi
  1000869A: 5B                 pop         ebx
  1000869B: C9                 leave
  1000869C: C3                 ret
  1000869D: 55                 push        ebp
  1000869E: 8B EC              mov         ebp,esp
  100086A0: 6A FF              push        0FFFFFFFFh
  100086A2: 68 B0 A5 01 10     push        1001A5B0h
  100086A7: 68 30 B9 00 10     push        1000B930h
  100086AC: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100086B2: 50                 push        eax
  100086B3: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100086BA: 83 EC 18           sub         esp,18h
  100086BD: 53                 push        ebx
  100086BE: 56                 push        esi
  100086BF: 57                 push        edi
  100086C0: 8B 75 08           mov         esi,dword ptr [ebp+8]
  100086C3: 85 F6              test        esi,esi
  100086C5: 0F 84 AC 00 00 00  je          10008777
  100086CB: A1 2C 4E 02 10     mov         eax,dword ptr ds:[10024E2Ch]
  100086D0: 83 F8 03           cmp         eax,3
  100086D3: 75 3B              jne         10008710
  100086D5: 6A 09              push        9
  100086D7: E8 F7 24 00 00     call        1000ABD3
  100086DC: 59                 pop         ecx
  100086DD: 83 65 FC 00        and         dword ptr [ebp-4],0
  100086E1: 56                 push        esi
  100086E2: E8 94 3E 00 00     call        1000C57B
  100086E7: 59                 pop         ecx
  100086E8: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  100086EB: 85 C0              test        eax,eax
  100086ED: 74 09              je          100086F8
  100086EF: 56                 push        esi
  100086F0: 50                 push        eax
  100086F1: E8 B0 3E 00 00     call        1000C5A6
  100086F6: 59                 pop         ecx
  100086F7: 59                 pop         ecx
  100086F8: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  100086FC: E8 06 00 00 00     call        10008707
  10008701: 83 7D E4 00        cmp         dword ptr [ebp-1Ch],0
  10008705: EB 51              jmp         10008758
  10008707: 6A 09              push        9
  10008709: E8 26 25 00 00     call        1000AC34
  1000870E: 59                 pop         ecx
  1000870F: C3                 ret
  10008710: 83 F8 02           cmp         eax,2
  10008713: 75 53              jne         10008768
  10008715: 6A 09              push        9
  10008717: E8 B7 24 00 00     call        1000ABD3
  1000871C: 59                 pop         ecx
  1000871D: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  10008724: 8D 45 E0           lea         eax,[ebp-20h]
  10008727: 50                 push        eax
  10008728: 8D 45 D8           lea         eax,[ebp-28h]
  1000872B: 50                 push        eax
  1000872C: 56                 push        esi
  1000872D: E8 A4 4B 00 00     call        1000D2D6
  10008732: 83 C4 0C           add         esp,0Ch
  10008735: 89 45 DC           mov         dword ptr [ebp-24h],eax
  10008738: 85 C0              test        eax,eax
  1000873A: 74 0F              je          1000874B
  1000873C: 50                 push        eax
  1000873D: FF 75 E0           push        dword ptr [ebp-20h]
  10008740: FF 75 D8           push        dword ptr [ebp-28h]
  10008743: E8 E5 4B 00 00     call        1000D32D
  10008748: 83 C4 0C           add         esp,0Ch
  1000874B: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000874F: E8 0B 00 00 00     call        1000875F
  10008754: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  10008758: 75 1D              jne         10008777
  1000875A: FF 75 08           push        dword ptr [ebp+8]
  1000875D: EB 0A              jmp         10008769
  1000875F: 6A 09              push        9
  10008761: E8 CE 24 00 00     call        1000AC34
  10008766: 59                 pop         ecx
  10008767: C3                 ret
  10008768: 56                 push        esi
  10008769: 6A 00              push        0
  1000876B: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  10008771: FF 15 A4 90 01 10  call        dword ptr ds:[100190A4h]    ; KERNEL32.dll!HeapFree
  10008777: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000877A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10008781: 5F                 pop         edi
  10008782: 5E                 pop         esi
  10008783: 5B                 pop         ebx
  10008784: C9                 leave
  10008785: C3                 ret
  10008786: CC                 int         3
  10008787: CC                 int         3
  10008788: CC                 int         3
  10008789: CC                 int         3
  1000878A: CC                 int         3
  1000878B: CC                 int         3
  1000878C: CC                 int         3
  1000878D: CC                 int         3
  1000878E: CC                 int         3
  1000878F: CC                 int         3
  10008790: 55                 push        ebp
  10008791: 8B EC              mov         ebp,esp
  10008793: 57                 push        edi
  10008794: 56                 push        esi
  10008795: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10008798: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000879B: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000879E: 8B C1              mov         eax,ecx
  100087A0: 8B D1              mov         edx,ecx
  100087A2: 03 C6              add         eax,esi
  100087A4: 3B FE              cmp         edi,esi
  100087A6: 76 08              jbe         100087B0
  100087A8: 3B F8              cmp         edi,eax
  100087AA: 0F 82 78 01 00 00  jb          10008928
  100087B0: F7 C7 03 00 00 00  test        edi,3
  100087B6: 75 14              jne         100087CC
  100087B8: C1 E9 02           shr         ecx,2
  100087BB: 83 E2 03           and         edx,3
  100087BE: 83 F9 08           cmp         ecx,8
  100087C1: 72 29              jb          100087EC
  100087C3: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100087C5: FF 24 95 D8 88 00  jmp         dword ptr [edx*4+100088D8h]
            10
  100087CC: 8B C7              mov         eax,edi
  100087CE: BA 03 00 00 00     mov         edx,3
  100087D3: 83 E9 04           sub         ecx,4
  100087D6: 72 0C              jb          100087E4
  100087D8: 83 E0 03           and         eax,3
  100087DB: 03 C8              add         ecx,eax
  100087DD: FF 24 85 F0 87 00  jmp         dword ptr [eax*4+100087F0h]
            10
  100087E4: FF 24 8D E8 88 00  jmp         dword ptr [ecx*4+100088E8h]
            10
  100087EB: 90                 nop
  100087EC: FF 24 8D 6C 88 00  jmp         dword ptr [ecx*4+1000886Ch]
            10
  100087F3: 90                 nop
  100087F4: 00 88 00 10 2C 88  add         byte ptr [eax+882C1000h],cl
  100087FA: 00 10              add         byte ptr [eax],dl
  100087FC: 50                 push        eax
  100087FD: 88 00              mov         byte ptr [eax],al
  100087FF: 10 23              adc         byte ptr [ebx],ah
  10008801: D1 8A 06 88 07 8A  ror         dword ptr [edx+8A078806h],1
  10008807: 46                 inc         esi
  10008808: 01 88 47 01 8A 46  add         dword ptr [eax+468A0147h],ecx
  1000880E: 02 C1              add         al,cl
  10008810: E9 02 88 47 02     jmp         12481017
  10008815: 83 C6 03           add         esi,3
  10008818: 83 C7 03           add         edi,3
  1000881B: 83 F9 08           cmp         ecx,8
  1000881E: 72 CC              jb          100087EC
  10008820: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008822: FF 24 95 D8 88 00  jmp         dword ptr [edx*4+100088D8h]
            10
  10008829: 8D 49 00           lea         ecx,[ecx]
  1000882C: 23 D1              and         edx,ecx
  1000882E: 8A 06              mov         al,byte ptr [esi]
  10008830: 88 07              mov         byte ptr [edi],al
  10008832: 8A 46 01           mov         al,byte ptr [esi+1]
  10008835: C1 E9 02           shr         ecx,2
  10008838: 88 47 01           mov         byte ptr [edi+1],al
  1000883B: 83 C6 02           add         esi,2
  1000883E: 83 C7 02           add         edi,2
  10008841: 83 F9 08           cmp         ecx,8
  10008844: 72 A6              jb          100087EC
  10008846: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008848: FF 24 95 D8 88 00  jmp         dword ptr [edx*4+100088D8h]
            10
  1000884F: 90                 nop
  10008850: 23 D1              and         edx,ecx
  10008852: 8A 06              mov         al,byte ptr [esi]
  10008854: 88 07              mov         byte ptr [edi],al
  10008856: 46                 inc         esi
  10008857: C1 E9 02           shr         ecx,2
  1000885A: 47                 inc         edi
  1000885B: 83 F9 08           cmp         ecx,8
  1000885E: 72 8C              jb          100087EC
  10008860: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008862: FF 24 95 D8 88 00  jmp         dword ptr [edx*4+100088D8h]
            10
  10008869: 8D 49 00           lea         ecx,[ecx]
  1000886C: CF                 iretd
  1000886D: 88 00              mov         byte ptr [eax],al
  1000886F: 10 BC 88 00 10 B4  adc         byte ptr [eax+ecx*4+88B41000h],bh
            88
  10008876: 00 10              add         byte ptr [eax],dl
  10008878: AC                 lods        byte ptr [esi]
  10008879: 88 00              mov         byte ptr [eax],al
  1000887B: 10 A4 88 00 10 9C  adc         byte ptr [eax+ecx*4+889C1000h],ah
            88
  10008882: 00 10              add         byte ptr [eax],dl
  10008884: 94                 xchg        eax,esp
  10008885: 88 00              mov         byte ptr [eax],al
  10008887: 10 8C 88 00 10 8B  adc         byte ptr [eax+ecx*4+448B1000h],cl
            44
  1000888E: 8E E4              mov         fs,sp
  10008890: 89 44 8F E4        mov         dword ptr [edi+ecx*4-1Ch],eax
  10008894: 8B 44 8E E8        mov         eax,dword ptr [esi+ecx*4-18h]
  10008898: 89 44 8F E8        mov         dword ptr [edi+ecx*4-18h],eax
  1000889C: 8B 44 8E EC        mov         eax,dword ptr [esi+ecx*4-14h]
  100088A0: 89 44 8F EC        mov         dword ptr [edi+ecx*4-14h],eax
  100088A4: 8B 44 8E F0        mov         eax,dword ptr [esi+ecx*4-10h]
  100088A8: 89 44 8F F0        mov         dword ptr [edi+ecx*4-10h],eax
  100088AC: 8B 44 8E F4        mov         eax,dword ptr [esi+ecx*4-0Ch]
  100088B0: 89 44 8F F4        mov         dword ptr [edi+ecx*4-0Ch],eax
  100088B4: 8B 44 8E F8        mov         eax,dword ptr [esi+ecx*4-8]
  100088B8: 89 44 8F F8        mov         dword ptr [edi+ecx*4-8],eax
  100088BC: 8B 44 8E FC        mov         eax,dword ptr [esi+ecx*4-4]
  100088C0: 89 44 8F FC        mov         dword ptr [edi+ecx*4-4],eax
  100088C4: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  100088CB: 03 F0              add         esi,eax
  100088CD: 03 F8              add         edi,eax
  100088CF: FF 24 95 D8 88 00  jmp         dword ptr [edx*4+100088D8h]
            10
  100088D6: 8B FF              mov         edi,edi
  100088D8: E8 88 00 10 F0     call        00108965
  100088DD: 88 00              mov         byte ptr [eax],al
  100088DF: 10 FC              adc         ah,bh
  100088E1: 88 00              mov         byte ptr [eax],al
  100088E3: 10 10              adc         byte ptr [eax],dl
  100088E5: 89 00              mov         dword ptr [eax],eax
  100088E7: 10 8B 45 08 5E 5F  adc         byte ptr [ebx+5F5E0845h],cl
  100088ED: C9                 leave
  100088EE: C3                 ret
  100088EF: 90                 nop
  100088F0: 8A 06              mov         al,byte ptr [esi]
  100088F2: 88 07              mov         byte ptr [edi],al
  100088F4: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100088F7: 5E                 pop         esi
  100088F8: 5F                 pop         edi
  100088F9: C9                 leave
  100088FA: C3                 ret
  100088FB: 90                 nop
  100088FC: 8A 06              mov         al,byte ptr [esi]
  100088FE: 88 07              mov         byte ptr [edi],al
  10008900: 8A 46 01           mov         al,byte ptr [esi+1]
  10008903: 88 47 01           mov         byte ptr [edi+1],al
  10008906: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008909: 5E                 pop         esi
  1000890A: 5F                 pop         edi
  1000890B: C9                 leave
  1000890C: C3                 ret
  1000890D: 8D 49 00           lea         ecx,[ecx]
  10008910: 8A 06              mov         al,byte ptr [esi]
  10008912: 88 07              mov         byte ptr [edi],al
  10008914: 8A 46 01           mov         al,byte ptr [esi+1]
  10008917: 88 47 01           mov         byte ptr [edi+1],al
  1000891A: 8A 46 02           mov         al,byte ptr [esi+2]
  1000891D: 88 47 02           mov         byte ptr [edi+2],al
  10008920: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008923: 5E                 pop         esi
  10008924: 5F                 pop         edi
  10008925: C9                 leave
  10008926: C3                 ret
  10008927: 90                 nop
  10008928: 8D 74 31 FC        lea         esi,[ecx+esi-4]
  1000892C: 8D 7C 39 FC        lea         edi,[ecx+edi-4]
  10008930: F7 C7 03 00 00 00  test        edi,3
  10008936: 75 24              jne         1000895C
  10008938: C1 E9 02           shr         ecx,2
  1000893B: 83 E2 03           and         edx,3
  1000893E: 83 F9 08           cmp         ecx,8
  10008941: 72 0D              jb          10008950
  10008943: FD                 std
  10008944: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008946: FC                 cld
  10008947: FF 24 95 70 8A 00  jmp         dword ptr [edx*4+10008A70h]
            10
  1000894E: 8B FF              mov         edi,edi
  10008950: F7 D9              neg         ecx
  10008952: FF 24 8D 20 8A 00  jmp         dword ptr [ecx*4+10008A20h]
            10
  10008959: 8D 49 00           lea         ecx,[ecx]
  1000895C: 8B C7              mov         eax,edi
  1000895E: BA 03 00 00 00     mov         edx,3
  10008963: 83 F9 04           cmp         ecx,4
  10008966: 72 0C              jb          10008974
  10008968: 83 E0 03           and         eax,3
  1000896B: 2B C8              sub         ecx,eax
  1000896D: FF 24 85 78 89 00  jmp         dword ptr [eax*4+10008978h]
            10
  10008974: FF 24 8D 70 8A 00  jmp         dword ptr [ecx*4+10008A70h]
            10
  1000897B: 90                 nop
  1000897C: 88 89 00 10 A8 89  mov         byte ptr [ecx+89A81000h],cl
  10008982: 00 10              add         byte ptr [eax],dl
  10008984: D0 89 00 10 8A 46  ror         byte ptr [ecx+468A1000h],1
  1000898A: 03 23              add         esp,dword ptr [ebx]
  1000898C: D1 88 47 03 4E C1  ror         dword ptr [eax+C14E0347h],1
  10008992: E9 02 4F 83 F9     jmp         0983D899
  10008997: 08 72 B6           or          byte ptr [edx-4Ah],dh
  1000899A: FD                 std
  1000899B: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1000899D: FC                 cld
  1000899E: FF 24 95 70 8A 00  jmp         dword ptr [edx*4+10008A70h]
            10
  100089A5: 8D 49 00           lea         ecx,[ecx]
  100089A8: 8A 46 03           mov         al,byte ptr [esi+3]
  100089AB: 23 D1              and         edx,ecx
  100089AD: 88 47 03           mov         byte ptr [edi+3],al
  100089B0: 8A 46 02           mov         al,byte ptr [esi+2]
  100089B3: C1 E9 02           shr         ecx,2
  100089B6: 88 47 02           mov         byte ptr [edi+2],al
  100089B9: 83 EE 02           sub         esi,2
  100089BC: 83 EF 02           sub         edi,2
  100089BF: 83 F9 08           cmp         ecx,8
  100089C2: 72 8C              jb          10008950
  100089C4: FD                 std
  100089C5: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100089C7: FC                 cld
  100089C8: FF 24 95 70 8A 00  jmp         dword ptr [edx*4+10008A70h]
            10
  100089CF: 90                 nop
  100089D0: 8A 46 03           mov         al,byte ptr [esi+3]
  100089D3: 23 D1              and         edx,ecx
  100089D5: 88 47 03           mov         byte ptr [edi+3],al
  100089D8: 8A 46 02           mov         al,byte ptr [esi+2]
  100089DB: 88 47 02           mov         byte ptr [edi+2],al
  100089DE: 8A 46 01           mov         al,byte ptr [esi+1]
  100089E1: C1 E9 02           shr         ecx,2
  100089E4: 88 47 01           mov         byte ptr [edi+1],al
  100089E7: 83 EE 03           sub         esi,3
  100089EA: 83 EF 03           sub         edi,3
  100089ED: 83 F9 08           cmp         ecx,8
  100089F0: 0F 82 5A FF FF FF  jb          10008950
  100089F6: FD                 std
  100089F7: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100089F9: FC                 cld
  100089FA: FF 24 95 70 8A 00  jmp         dword ptr [edx*4+10008A70h]
            10
  10008A01: 8D 49 00           lea         ecx,[ecx]
  10008A04: 24 8A              and         al,8Ah
  10008A06: 00 10              add         byte ptr [eax],dl
  10008A08: 2C 8A              sub         al,8Ah
  10008A0A: 00 10              add         byte ptr [eax],dl
  10008A0C: 34 8A              xor         al,8Ah
  10008A0E: 00 10              add         byte ptr [eax],dl
  10008A10: 3C 8A              cmp         al,8Ah
  10008A12: 00 10              add         byte ptr [eax],dl
  10008A14: 44                 inc         esp
  10008A15: 8A 00              mov         al,byte ptr [eax]
  10008A17: 10 4C 8A 00        adc         byte ptr [edx+ecx*4],cl
  10008A1B: 10 54 8A 00        adc         byte ptr [edx+ecx*4],dl
  10008A1F: 10 67 8A           adc         byte ptr [edi-76h],ah
  10008A22: 00 10              add         byte ptr [eax],dl
  10008A24: 8B 44 8E 1C        mov         eax,dword ptr [esi+ecx*4+1Ch]
  10008A28: 89 44 8F 1C        mov         dword ptr [edi+ecx*4+1Ch],eax
  10008A2C: 8B 44 8E 18        mov         eax,dword ptr [esi+ecx*4+18h]
  10008A30: 89 44 8F 18        mov         dword ptr [edi+ecx*4+18h],eax
  10008A34: 8B 44 8E 14        mov         eax,dword ptr [esi+ecx*4+14h]
  10008A38: 89 44 8F 14        mov         dword ptr [edi+ecx*4+14h],eax
  10008A3C: 8B 44 8E 10        mov         eax,dword ptr [esi+ecx*4+10h]
  10008A40: 89 44 8F 10        mov         dword ptr [edi+ecx*4+10h],eax
  10008A44: 8B 44 8E 0C        mov         eax,dword ptr [esi+ecx*4+0Ch]
  10008A48: 89 44 8F 0C        mov         dword ptr [edi+ecx*4+0Ch],eax
  10008A4C: 8B 44 8E 08        mov         eax,dword ptr [esi+ecx*4+8]
  10008A50: 89 44 8F 08        mov         dword ptr [edi+ecx*4+8],eax
  10008A54: 8B 44 8E 04        mov         eax,dword ptr [esi+ecx*4+4]
  10008A58: 89 44 8F 04        mov         dword ptr [edi+ecx*4+4],eax
  10008A5C: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  10008A63: 03 F0              add         esi,eax
  10008A65: 03 F8              add         edi,eax
  10008A67: FF 24 95 70 8A 00  jmp         dword ptr [edx*4+10008A70h]
            10
  10008A6E: 8B FF              mov         edi,edi
  10008A70: 80 8A 00 10 88 8A  or          byte ptr [edx+8A881000h],0
            00
  10008A77: 10 98 8A 00 10 AC  adc         byte ptr [eax+AC10008Ah],bl
  10008A7D: 8A 00              mov         al,byte ptr [eax]
  10008A7F: 10 8B 45 08 5E 5F  adc         byte ptr [ebx+5F5E0845h],cl
  10008A85: C9                 leave
  10008A86: C3                 ret
  10008A87: 90                 nop
  10008A88: 8A 46 03           mov         al,byte ptr [esi+3]
  10008A8B: 88 47 03           mov         byte ptr [edi+3],al
  10008A8E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008A91: 5E                 pop         esi
  10008A92: 5F                 pop         edi
  10008A93: C9                 leave
  10008A94: C3                 ret
  10008A95: 8D 49 00           lea         ecx,[ecx]
  10008A98: 8A 46 03           mov         al,byte ptr [esi+3]
  10008A9B: 88 47 03           mov         byte ptr [edi+3],al
  10008A9E: 8A 46 02           mov         al,byte ptr [esi+2]
  10008AA1: 88 47 02           mov         byte ptr [edi+2],al
  10008AA4: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008AA7: 5E                 pop         esi
  10008AA8: 5F                 pop         edi
  10008AA9: C9                 leave
  10008AAA: C3                 ret
  10008AAB: 90                 nop
  10008AAC: 8A 46 03           mov         al,byte ptr [esi+3]
  10008AAF: 88 47 03           mov         byte ptr [edi+3],al
  10008AB2: 8A 46 02           mov         al,byte ptr [esi+2]
  10008AB5: 88 47 02           mov         byte ptr [edi+2],al
  10008AB8: 8A 46 01           mov         al,byte ptr [esi+1]
  10008ABB: 88 47 01           mov         byte ptr [edi+1],al
  10008ABE: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008AC1: 5E                 pop         esi
  10008AC2: 5F                 pop         edi
  10008AC3: C9                 leave
  10008AC4: C3                 ret
  10008AC5: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10008AC9: 66 83 39 00        cmp         word ptr [ecx],0
  10008ACD: 8D 41 02           lea         eax,[ecx+2]
  10008AD0: 74 0A              je          10008ADC
  10008AD2: 66 8B 10           mov         dx,word ptr [eax]
  10008AD5: 40                 inc         eax
  10008AD6: 40                 inc         eax
  10008AD7: 66 85 D2           test        dx,dx
  10008ADA: 75 F6              jne         10008AD2
  10008ADC: 2B C1              sub         eax,ecx
  10008ADE: D1 F8              sar         eax,1
  10008AE0: 48                 dec         eax
  10008AE1: C3                 ret
  10008AE2: CC                 int         3
  10008AE3: CC                 int         3
  10008AE4: 6A FF              push        0FFFFFFFFh
  10008AE6: 50                 push        eax
  10008AE7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10008AED: 50                 push        eax
  10008AEE: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10008AF2: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10008AF9: 89 6C 24 0C        mov         dword ptr [esp+0Ch],ebp
  10008AFD: 8D 6C 24 0C        lea         ebp,[esp+0Ch]
  10008B01: 50                 push        eax
  10008B02: C3                 ret
  10008B03: 55                 push        ebp
  10008B04: 8B EC              mov         ebp,esp
  10008B06: 83 3D 5C 4F 02 10  cmp         dword ptr ds:[10024F5Ch],0
            00
  10008B0D: 53                 push        ebx
  10008B0E: 56                 push        esi
  10008B0F: 75 0F              jne         10008B20
  10008B11: FF 75 0C           push        dword ptr [ebp+0Ch]
  10008B14: FF 75 08           push        dword ptr [ebp+8]
  10008B17: E8 44 4C 00 00     call        1000D760
  10008B1C: 59                 pop         ecx
  10008B1D: 59                 pop         ecx
  10008B1E: EB 76              jmp         10008B96
  10008B20: 6A 19              push        19h
  10008B22: E8 AC 20 00 00     call        1000ABD3
  10008B27: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10008B2A: 59                 pop         ecx
  10008B2B: 66 0F B6 1E        movzx       bx,byte ptr [esi]
  10008B2F: 66 85 DB           test        bx,bx
  10008B32: 74 4A              je          10008B7E
  10008B34: 0F B6 C3           movzx       eax,bl
  10008B37: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  10008B3E: 74 1A              je          10008B5A
  10008B40: 8A 46 01           mov         al,byte ptr [esi+1]
  10008B43: 46                 inc         esi
  10008B44: 84 C0              test        al,al
  10008B46: 74 1D              je          10008B65
  10008B48: 0F B7 CB           movzx       ecx,bx
  10008B4B: 0F B6 C0           movzx       eax,al
  10008B4E: C1 E1 08           shl         ecx,8
  10008B51: 0B C8              or          ecx,eax
  10008B53: 39 4D 0C           cmp         dword ptr [ebp+0Ch],ecx
  10008B56: 74 19              je          10008B71
  10008B58: EB 08              jmp         10008B62
  10008B5A: 0F B7 C3           movzx       eax,bx
  10008B5D: 39 45 0C           cmp         dword ptr [ebp+0Ch],eax
  10008B60: 74 1C              je          10008B7E
  10008B62: 46                 inc         esi
  10008B63: EB C6              jmp         10008B2B
  10008B65: 6A 19              push        19h
  10008B67: E8 C8 20 00 00     call        1000AC34
  10008B6C: 59                 pop         ecx
  10008B6D: 33 C0              xor         eax,eax
  10008B6F: EB 25              jmp         10008B96
  10008B71: 6A 19              push        19h
  10008B73: E8 BC 20 00 00     call        1000AC34
  10008B78: 59                 pop         ecx
  10008B79: 8D 46 FF           lea         eax,[esi-1]
  10008B7C: EB 18              jmp         10008B96
  10008B7E: 6A 19              push        19h
  10008B80: E8 AF 20 00 00     call        1000AC34
  10008B85: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10008B88: 59                 pop         ecx
  10008B89: 0F B7 CB           movzx       ecx,bx
  10008B8C: 2B C1              sub         eax,ecx
  10008B8E: F7 D8              neg         eax
  10008B90: 1B C0              sbb         eax,eax
  10008B92: F7 D0              not         eax
  10008B94: 23 C6              and         eax,esi
  10008B96: 5E                 pop         esi
  10008B97: 5B                 pop         ebx
  10008B98: 5D                 pop         ebp
  10008B99: C3                 ret
  10008B9A: CC                 int         3
  10008B9B: CC                 int         3
  10008B9C: CC                 int         3
  10008B9D: CC                 int         3
  10008B9E: CC                 int         3
  10008B9F: CC                 int         3
  10008BA0: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10008BA4: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10008BA8: 85 D2              test        edx,edx
  10008BAA: 74 47              je          10008BF3
  10008BAC: 33 C0              xor         eax,eax
  10008BAE: 8A 44 24 08        mov         al,byte ptr [esp+8]
  10008BB2: 57                 push        edi
  10008BB3: 8B F9              mov         edi,ecx
  10008BB5: 83 FA 04           cmp         edx,4
  10008BB8: 72 2D              jb          10008BE7
  10008BBA: F7 D9              neg         ecx
  10008BBC: 83 E1 03           and         ecx,3
  10008BBF: 74 08              je          10008BC9
  10008BC1: 2B D1              sub         edx,ecx
  10008BC3: 88 07              mov         byte ptr [edi],al
  10008BC5: 47                 inc         edi
  10008BC6: 49                 dec         ecx
  10008BC7: 75 FA              jne         10008BC3
  10008BC9: 8B C8              mov         ecx,eax
  10008BCB: C1 E0 08           shl         eax,8
  10008BCE: 03 C1              add         eax,ecx
  10008BD0: 8B C8              mov         ecx,eax
  10008BD2: C1 E0 10           shl         eax,10h
  10008BD5: 03 C1              add         eax,ecx
  10008BD7: 8B CA              mov         ecx,edx
  10008BD9: 83 E2 03           and         edx,3
  10008BDC: C1 E9 02           shr         ecx,2
  10008BDF: 74 06              je          10008BE7
  10008BE1: F3 AB              rep stos    dword ptr es:[edi]
  10008BE3: 85 D2              test        edx,edx
  10008BE5: 74 06              je          10008BED
  10008BE7: 88 07              mov         byte ptr [edi],al
  10008BE9: 47                 inc         edi
  10008BEA: 4A                 dec         edx
  10008BEB: 75 FA              jne         10008BE7
  10008BED: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008BF1: 5F                 pop         edi
  10008BF2: C3                 ret
  10008BF3: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10008BF7: C3                 ret
  10008BF8: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10008BFC: 0F B6 08           movzx       ecx,byte ptr [eax]
  10008BFF: 8A 89 61 50 02 10  mov         cl,byte ptr [ecx+10025061h]
  10008C05: 80 E1 04           and         cl,4
  10008C08: 40                 inc         eax
  10008C09: 84 C9              test        cl,cl
  10008C0B: 74 01              je          10008C0E
  10008C0D: 40                 inc         eax
  10008C0E: C3                 ret
  10008C0F: CC                 int         3
  10008C10: 55                 push        ebp
  10008C11: 8B EC              mov         ebp,esp
  10008C13: 57                 push        edi
  10008C14: 56                 push        esi
  10008C15: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10008C18: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10008C1B: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10008C1E: 8B C1              mov         eax,ecx
  10008C20: 8B D1              mov         edx,ecx
  10008C22: 03 C6              add         eax,esi
  10008C24: 3B FE              cmp         edi,esi
  10008C26: 76 08              jbe         10008C30
  10008C28: 3B F8              cmp         edi,eax
  10008C2A: 0F 82 78 01 00 00  jb          10008DA8
  10008C30: F7 C7 03 00 00 00  test        edi,3
  10008C36: 75 14              jne         10008C4C
  10008C38: C1 E9 02           shr         ecx,2
  10008C3B: 83 E2 03           and         edx,3
  10008C3E: 83 F9 08           cmp         ecx,8
  10008C41: 72 29              jb          10008C6C
  10008C43: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008C45: FF 24 95 58 8D 00  jmp         dword ptr [edx*4+10008D58h]
            10
  10008C4C: 8B C7              mov         eax,edi
  10008C4E: BA 03 00 00 00     mov         edx,3
  10008C53: 83 E9 04           sub         ecx,4
  10008C56: 72 0C              jb          10008C64
  10008C58: 83 E0 03           and         eax,3
  10008C5B: 03 C8              add         ecx,eax
  10008C5D: FF 24 85 70 8C 00  jmp         dword ptr [eax*4+10008C70h]
            10
  10008C64: FF 24 8D 68 8D 00  jmp         dword ptr [ecx*4+10008D68h]
            10
  10008C6B: 90                 nop
  10008C6C: FF 24 8D EC 8C 00  jmp         dword ptr [ecx*4+10008CECh]
            10
  10008C73: 90                 nop
  10008C74: 80 8C 00 10 AC 8C  or          byte ptr [eax+eax+008CAC10h],10h
            00 10
  10008C7C: D0 8C 00 10 23 D1  ror         byte ptr [eax+eax+8AD12310h],1
            8A
  10008C83: 06                 push        es
  10008C84: 88 07              mov         byte ptr [edi],al
  10008C86: 8A 46 01           mov         al,byte ptr [esi+1]
  10008C89: 88 47 01           mov         byte ptr [edi+1],al
  10008C8C: 8A 46 02           mov         al,byte ptr [esi+2]
  10008C8F: C1 E9 02           shr         ecx,2
  10008C92: 88 47 02           mov         byte ptr [edi+2],al
  10008C95: 83 C6 03           add         esi,3
  10008C98: 83 C7 03           add         edi,3
  10008C9B: 83 F9 08           cmp         ecx,8
  10008C9E: 72 CC              jb          10008C6C
  10008CA0: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008CA2: FF 24 95 58 8D 00  jmp         dword ptr [edx*4+10008D58h]
            10
  10008CA9: 8D 49 00           lea         ecx,[ecx]
  10008CAC: 23 D1              and         edx,ecx
  10008CAE: 8A 06              mov         al,byte ptr [esi]
  10008CB0: 88 07              mov         byte ptr [edi],al
  10008CB2: 8A 46 01           mov         al,byte ptr [esi+1]
  10008CB5: C1 E9 02           shr         ecx,2
  10008CB8: 88 47 01           mov         byte ptr [edi+1],al
  10008CBB: 83 C6 02           add         esi,2
  10008CBE: 83 C7 02           add         edi,2
  10008CC1: 83 F9 08           cmp         ecx,8
  10008CC4: 72 A6              jb          10008C6C
  10008CC6: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008CC8: FF 24 95 58 8D 00  jmp         dword ptr [edx*4+10008D58h]
            10
  10008CCF: 90                 nop
  10008CD0: 23 D1              and         edx,ecx
  10008CD2: 8A 06              mov         al,byte ptr [esi]
  10008CD4: 88 07              mov         byte ptr [edi],al
  10008CD6: 46                 inc         esi
  10008CD7: C1 E9 02           shr         ecx,2
  10008CDA: 47                 inc         edi
  10008CDB: 83 F9 08           cmp         ecx,8
  10008CDE: 72 8C              jb          10008C6C
  10008CE0: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008CE2: FF 24 95 58 8D 00  jmp         dword ptr [edx*4+10008D58h]
            10
  10008CE9: 8D 49 00           lea         ecx,[ecx]
  10008CEC: 4F                 dec         edi
  10008CED: 8D 00              lea         eax,[eax]
  10008CEF: 10 3C 8D 00 10 34  adc         byte ptr [ecx*4+8D341000h],bh
            8D
  10008CF6: 00 10              add         byte ptr [eax],dl
  10008CF8: 2C 8D              sub         al,8Dh
  10008CFA: 00 10              add         byte ptr [eax],dl
  10008CFC: 24 8D              and         al,8Dh
  10008CFE: 00 10              add         byte ptr [eax],dl
  10008D00: 1C 8D              sbb         al,8Dh
  10008D02: 00 10              add         byte ptr [eax],dl
  10008D04: 14 8D              adc         al,8Dh
  10008D06: 00 10              add         byte ptr [eax],dl
  10008D08: 0C 8D              or          al,8Dh
  10008D0A: 00 10              add         byte ptr [eax],dl
  10008D0C: 8B 44 8E E4        mov         eax,dword ptr [esi+ecx*4-1Ch]
  10008D10: 89 44 8F E4        mov         dword ptr [edi+ecx*4-1Ch],eax
  10008D14: 8B 44 8E E8        mov         eax,dword ptr [esi+ecx*4-18h]
  10008D18: 89 44 8F E8        mov         dword ptr [edi+ecx*4-18h],eax
  10008D1C: 8B 44 8E EC        mov         eax,dword ptr [esi+ecx*4-14h]
  10008D20: 89 44 8F EC        mov         dword ptr [edi+ecx*4-14h],eax
  10008D24: 8B 44 8E F0        mov         eax,dword ptr [esi+ecx*4-10h]
  10008D28: 89 44 8F F0        mov         dword ptr [edi+ecx*4-10h],eax
  10008D2C: 8B 44 8E F4        mov         eax,dword ptr [esi+ecx*4-0Ch]
  10008D30: 89 44 8F F4        mov         dword ptr [edi+ecx*4-0Ch],eax
  10008D34: 8B 44 8E F8        mov         eax,dword ptr [esi+ecx*4-8]
  10008D38: 89 44 8F F8        mov         dword ptr [edi+ecx*4-8],eax
  10008D3C: 8B 44 8E FC        mov         eax,dword ptr [esi+ecx*4-4]
  10008D40: 89 44 8F FC        mov         dword ptr [edi+ecx*4-4],eax
  10008D44: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  10008D4B: 03 F0              add         esi,eax
  10008D4D: 03 F8              add         edi,eax
  10008D4F: FF 24 95 58 8D 00  jmp         dword ptr [edx*4+10008D58h]
            10
  10008D56: 8B FF              mov         edi,edi
  10008D58: 68 8D 00 10 70     push        7010008Dh
  10008D5D: 8D 00              lea         eax,[eax]
  10008D5F: 10 7C 8D 00        adc         byte ptr [ebp+ecx*4],bh
  10008D63: 10 90 8D 00 10 8B  adc         byte ptr [eax+8B10008Dh],dl
  10008D69: 45                 inc         ebp
  10008D6A: 08 5E 5F           or          byte ptr [esi+5Fh],bl
  10008D6D: C9                 leave
  10008D6E: C3                 ret
  10008D6F: 90                 nop
  10008D70: 8A 06              mov         al,byte ptr [esi]
  10008D72: 88 07              mov         byte ptr [edi],al
  10008D74: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008D77: 5E                 pop         esi
  10008D78: 5F                 pop         edi
  10008D79: C9                 leave
  10008D7A: C3                 ret
  10008D7B: 90                 nop
  10008D7C: 8A 06              mov         al,byte ptr [esi]
  10008D7E: 88 07              mov         byte ptr [edi],al
  10008D80: 8A 46 01           mov         al,byte ptr [esi+1]
  10008D83: 88 47 01           mov         byte ptr [edi+1],al
  10008D86: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008D89: 5E                 pop         esi
  10008D8A: 5F                 pop         edi
  10008D8B: C9                 leave
  10008D8C: C3                 ret
  10008D8D: 8D 49 00           lea         ecx,[ecx]
  10008D90: 8A 06              mov         al,byte ptr [esi]
  10008D92: 88 07              mov         byte ptr [edi],al
  10008D94: 8A 46 01           mov         al,byte ptr [esi+1]
  10008D97: 88 47 01           mov         byte ptr [edi+1],al
  10008D9A: 8A 46 02           mov         al,byte ptr [esi+2]
  10008D9D: 88 47 02           mov         byte ptr [edi+2],al
  10008DA0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008DA3: 5E                 pop         esi
  10008DA4: 5F                 pop         edi
  10008DA5: C9                 leave
  10008DA6: C3                 ret
  10008DA7: 90                 nop
  10008DA8: 8D 74 31 FC        lea         esi,[ecx+esi-4]
  10008DAC: 8D 7C 39 FC        lea         edi,[ecx+edi-4]
  10008DB0: F7 C7 03 00 00 00  test        edi,3
  10008DB6: 75 24              jne         10008DDC
  10008DB8: C1 E9 02           shr         ecx,2
  10008DBB: 83 E2 03           and         edx,3
  10008DBE: 83 F9 08           cmp         ecx,8
  10008DC1: 72 0D              jb          10008DD0
  10008DC3: FD                 std
  10008DC4: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008DC6: FC                 cld
  10008DC7: FF 24 95 F0 8E 00  jmp         dword ptr [edx*4+10008EF0h]
            10
  10008DCE: 8B FF              mov         edi,edi
  10008DD0: F7 D9              neg         ecx
  10008DD2: FF 24 8D A0 8E 00  jmp         dword ptr [ecx*4+10008EA0h]
            10
  10008DD9: 8D 49 00           lea         ecx,[ecx]
  10008DDC: 8B C7              mov         eax,edi
  10008DDE: BA 03 00 00 00     mov         edx,3
  10008DE3: 83 F9 04           cmp         ecx,4
  10008DE6: 72 0C              jb          10008DF4
  10008DE8: 83 E0 03           and         eax,3
  10008DEB: 2B C8              sub         ecx,eax
  10008DED: FF 24 85 F8 8D 00  jmp         dword ptr [eax*4+10008DF8h]
            10
  10008DF4: FF 24 8D F0 8E 00  jmp         dword ptr [ecx*4+10008EF0h]
            10
  10008DFB: 90                 nop
  10008DFC: 08 8E 00 10 28 8E  or          byte ptr [esi+8E281000h],cl
  10008E02: 00 10              add         byte ptr [eax],dl
  10008E04: 50                 push        eax
  10008E05: 8E 00              mov         es,word ptr [eax]
  10008E07: 10 8A 46 03 23 D1  adc         byte ptr [edx+D1230346h],cl
  10008E0D: 88 47 03           mov         byte ptr [edi+3],al
  10008E10: 4E                 dec         esi
  10008E11: C1 E9 02           shr         ecx,2
  10008E14: 4F                 dec         edi
  10008E15: 83 F9 08           cmp         ecx,8
  10008E18: 72 B6              jb          10008DD0
  10008E1A: FD                 std
  10008E1B: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008E1D: FC                 cld
  10008E1E: FF 24 95 F0 8E 00  jmp         dword ptr [edx*4+10008EF0h]
            10
  10008E25: 8D 49 00           lea         ecx,[ecx]
  10008E28: 8A 46 03           mov         al,byte ptr [esi+3]
  10008E2B: 23 D1              and         edx,ecx
  10008E2D: 88 47 03           mov         byte ptr [edi+3],al
  10008E30: 8A 46 02           mov         al,byte ptr [esi+2]
  10008E33: C1 E9 02           shr         ecx,2
  10008E36: 88 47 02           mov         byte ptr [edi+2],al
  10008E39: 83 EE 02           sub         esi,2
  10008E3C: 83 EF 02           sub         edi,2
  10008E3F: 83 F9 08           cmp         ecx,8
  10008E42: 72 8C              jb          10008DD0
  10008E44: FD                 std
  10008E45: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008E47: FC                 cld
  10008E48: FF 24 95 F0 8E 00  jmp         dword ptr [edx*4+10008EF0h]
            10
  10008E4F: 90                 nop
  10008E50: 8A 46 03           mov         al,byte ptr [esi+3]
  10008E53: 23 D1              and         edx,ecx
  10008E55: 88 47 03           mov         byte ptr [edi+3],al
  10008E58: 8A 46 02           mov         al,byte ptr [esi+2]
  10008E5B: 88 47 02           mov         byte ptr [edi+2],al
  10008E5E: 8A 46 01           mov         al,byte ptr [esi+1]
  10008E61: C1 E9 02           shr         ecx,2
  10008E64: 88 47 01           mov         byte ptr [edi+1],al
  10008E67: 83 EE 03           sub         esi,3
  10008E6A: 83 EF 03           sub         edi,3
  10008E6D: 83 F9 08           cmp         ecx,8
  10008E70: 0F 82 5A FF FF FF  jb          10008DD0
  10008E76: FD                 std
  10008E77: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008E79: FC                 cld
  10008E7A: FF 24 95 F0 8E 00  jmp         dword ptr [edx*4+10008EF0h]
            10
  10008E81: 8D 49 00           lea         ecx,[ecx]
  10008E84: A4                 movs        byte ptr es:[edi],byte ptr [esi]
  10008E85: 8E 00              mov         es,word ptr [eax]
  10008E87: 10 AC 8E 00 10 B4  adc         byte ptr [esi+ecx*4+8EB41000h],ch
            8E
  10008E8E: 00 10              add         byte ptr [eax],dl
  10008E90: BC 8E 00 10 C4     mov         esp,0C410008Eh
  10008E95: 8E 00              mov         es,word ptr [eax]
  10008E97: 10 CC              adc         ah,cl
  10008E99: 8E 00              mov         es,word ptr [eax]
  10008E9B: 10 D4              adc         ah,dl
  10008E9D: 8E 00              mov         es,word ptr [eax]
  10008E9F: 10 E7              adc         bh,ah
  10008EA1: 8E 00              mov         es,word ptr [eax]
  10008EA3: 10 8B 44 8E 1C 89  adc         byte ptr [ebx+891C8E44h],cl
  10008EA9: 44                 inc         esp
  10008EAA: 8F
  10008EAB: 1C 8B              sbb         al,8Bh
  10008EAD: 44                 inc         esp
  10008EAE: 8E 18              mov         ds,word ptr [eax]
  10008EB0: 89 44 8F 18        mov         dword ptr [edi+ecx*4+18h],eax
  10008EB4: 8B 44 8E 14        mov         eax,dword ptr [esi+ecx*4+14h]
  10008EB8: 89 44 8F 14        mov         dword ptr [edi+ecx*4+14h],eax
  10008EBC: 8B 44 8E 10        mov         eax,dword ptr [esi+ecx*4+10h]
  10008EC0: 89 44 8F 10        mov         dword ptr [edi+ecx*4+10h],eax
  10008EC4: 8B 44 8E 0C        mov         eax,dword ptr [esi+ecx*4+0Ch]
  10008EC8: 89 44 8F 0C        mov         dword ptr [edi+ecx*4+0Ch],eax
  10008ECC: 8B 44 8E 08        mov         eax,dword ptr [esi+ecx*4+8]
  10008ED0: 89 44 8F 08        mov         dword ptr [edi+ecx*4+8],eax
  10008ED4: 8B 44 8E 04        mov         eax,dword ptr [esi+ecx*4+4]
  10008ED8: 89 44 8F 04        mov         dword ptr [edi+ecx*4+4],eax
  10008EDC: 8D 04 8D 00 00 00  lea         eax,[ecx*4+00000000h]
            00
  10008EE3: 03 F0              add         esi,eax
  10008EE5: 03 F8              add         edi,eax
  10008EE7: FF 24 95 F0 8E 00  jmp         dword ptr [edx*4+10008EF0h]
            10
  10008EEE: 8B FF              mov         edi,edi
  10008EF0: 00 8F 00 10 08 8F  add         byte ptr [edi+8F081000h],cl
  10008EF6: 00 10              add         byte ptr [eax],dl
  10008EF8: 18 8F 00 10 2C 8F  sbb         byte ptr [edi+8F2C1000h],cl
  10008EFE: 00 10              add         byte ptr [eax],dl
  10008F00: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008F03: 5E                 pop         esi
  10008F04: 5F                 pop         edi
  10008F05: C9                 leave
  10008F06: C3                 ret
  10008F07: 90                 nop
  10008F08: 8A 46 03           mov         al,byte ptr [esi+3]
  10008F0B: 88 47 03           mov         byte ptr [edi+3],al
  10008F0E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008F11: 5E                 pop         esi
  10008F12: 5F                 pop         edi
  10008F13: C9                 leave
  10008F14: C3                 ret
  10008F15: 8D 49 00           lea         ecx,[ecx]
  10008F18: 8A 46 03           mov         al,byte ptr [esi+3]
  10008F1B: 88 47 03           mov         byte ptr [edi+3],al
  10008F1E: 8A 46 02           mov         al,byte ptr [esi+2]
  10008F21: 88 47 02           mov         byte ptr [edi+2],al
  10008F24: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008F27: 5E                 pop         esi
  10008F28: 5F                 pop         edi
  10008F29: C9                 leave
  10008F2A: C3                 ret
  10008F2B: 90                 nop
  10008F2C: 8A 46 03           mov         al,byte ptr [esi+3]
  10008F2F: 88 47 03           mov         byte ptr [edi+3],al
  10008F32: 8A 46 02           mov         al,byte ptr [esi+2]
  10008F35: 88 47 02           mov         byte ptr [edi+2],al
  10008F38: 8A 46 01           mov         al,byte ptr [esi+1]
  10008F3B: 88 47 01           mov         byte ptr [edi+1],al
  10008F3E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008F41: 5E                 pop         esi
  10008F42: 5F                 pop         edi
  10008F43: C9                 leave
  10008F44: C3                 ret
  10008F45: 55                 push        ebp
  10008F46: 8B EC              mov         ebp,esp
  10008F48: 56                 push        esi
  10008F49: 33 F6              xor         esi,esi
  10008F4B: 39 35 5C 4F 02 10  cmp         dword ptr ds:[10024F5Ch],esi
  10008F51: 75 0F              jne         10008F62
  10008F53: FF 75 0C           push        dword ptr [ebp+0Ch]
  10008F56: FF 75 08           push        dword ptr [ebp+8]
  10008F59: E8 52 4C 00 00     call        1000DBB0
  10008F5E: 59                 pop         ecx
  10008F5F: 59                 pop         ecx
  10008F60: EB 52              jmp         10008FB4
  10008F62: 57                 push        edi
  10008F63: 6A 19              push        19h
  10008F65: E8 69 1C 00 00     call        1000ABD3
  10008F6A: 59                 pop         ecx
  10008F6B: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10008F6E: 8A 11              mov         dl,byte ptr [ecx]
  10008F70: 0F B6 C2           movzx       eax,dl
  10008F73: 0F B6 F8           movzx       edi,al
  10008F76: F6 87 61 50 02 10  test        byte ptr [edi+10025061h],4
            04
  10008F7D: 74 1E              je          10008F9D
  10008F7F: 8A 51 01           mov         dl,byte ptr [ecx+1]
  10008F82: 41                 inc         ecx
  10008F83: 84 D2              test        dl,dl
  10008F85: 74 12              je          10008F99
  10008F87: 0F B6 FA           movzx       edi,dl
  10008F8A: C1 E0 08           shl         eax,8
  10008F8D: 0B C7              or          eax,edi
  10008F8F: 39 45 0C           cmp         dword ptr [ebp+0Ch],eax
  10008F92: 75 10              jne         10008FA4
  10008F94: 8D 71 FF           lea         esi,[ecx-1]
  10008F97: EB 0B              jmp         10008FA4
  10008F99: 85 F6              test        esi,esi
  10008F9B: EB 03              jmp         10008FA0
  10008F9D: 39 45 0C           cmp         dword ptr [ebp+0Ch],eax
  10008FA0: 75 02              jne         10008FA4
  10008FA2: 8B F1              mov         esi,ecx
  10008FA4: 41                 inc         ecx
  10008FA5: 84 D2              test        dl,dl
  10008FA7: 75 C5              jne         10008F6E
  10008FA9: 6A 19              push        19h
  10008FAB: E8 84 1C 00 00     call        1000AC34
  10008FB0: 59                 pop         ecx
  10008FB1: 8B C6              mov         eax,esi
  10008FB3: 5F                 pop         edi
  10008FB4: 5E                 pop         esi
  10008FB5: 5D                 pop         ebp
  10008FB6: C3                 ret
  10008FB7: 55                 push        ebp
  10008FB8: 8B EC              mov         ebp,esp
  10008FBA: 83 EC 20           sub         esp,20h
  10008FBD: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10008FC0: 56                 push        esi
  10008FC1: FF 75 10           push        dword ptr [ebp+10h]
  10008FC4: 89 45 E8           mov         dword ptr [ebp-18h],eax
  10008FC7: 89 45 E0           mov         dword ptr [ebp-20h],eax
  10008FCA: 8D 45 E0           lea         eax,[ebp-20h]
  10008FCD: FF 75 0C           push        dword ptr [ebp+0Ch]
  10008FD0: C7 45 EC 42 00 00  mov         dword ptr [ebp-14h],42h
            00
  10008FD7: C7 45 E4 FF FF FF  mov         dword ptr [ebp-1Ch],7FFFFFFFh
            7F
  10008FDE: 50                 push        eax
  10008FDF: E8 08 1E 00 00     call        1000ADEC
  10008FE4: 83 C4 0C           add         esp,0Ch
  10008FE7: FF 4D E4           dec         dword ptr [ebp-1Ch]
  10008FEA: 8B F0              mov         esi,eax
  10008FEC: 78 08              js          10008FF6
  10008FEE: 8B 45 E0           mov         eax,dword ptr [ebp-20h]
  10008FF1: 80 20 00           and         byte ptr [eax],0
  10008FF4: EB 0D              jmp         10009003
  10008FF6: 8D 45 E0           lea         eax,[ebp-20h]
  10008FF9: 50                 push        eax
  10008FFA: 6A 00              push        0
  10008FFC: E8 D3 1C 00 00     call        1000ACD4
  10009001: 59                 pop         ecx
  10009002: 59                 pop         ecx
  10009003: 8B C6              mov         eax,esi
  10009005: 5E                 pop         esi
  10009006: C9                 leave
  10009007: C3                 ret
  10009008: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000900C: 6A 00              push        0
  1000900E: 0F B6 00           movzx       eax,byte ptr [eax]
  10009011: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  10009018: 58                 pop         eax
  10009019: 0F 95 C0           setne       al
  1000901C: 40                 inc         eax
  1000901D: C3                 ret
  1000901E: CC                 int         3
  1000901F: CC                 int         3
  10009020: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10009024: F7 C1 03 00 00 00  test        ecx,3
  1000902A: 74 14              je          10009040
  1000902C: 8A 01              mov         al,byte ptr [ecx]
  1000902E: 41                 inc         ecx
  1000902F: 84 C0              test        al,al
  10009031: 74 40              je          10009073
  10009033: F7 C1 03 00 00 00  test        ecx,3
  10009039: 75 F1              jne         1000902C
  1000903B: 05 00 00 00 00     add         eax,0
  10009040: 8B 01              mov         eax,dword ptr [ecx]
  10009042: BA FF FE FE 7E     mov         edx,7EFEFEFFh
  10009047: 03 D0              add         edx,eax
  10009049: 83 F0 FF           xor         eax,0FFFFFFFFh
  1000904C: 33 C2              xor         eax,edx
  1000904E: 83 C1 04           add         ecx,4
  10009051: A9 00 01 01 81     test        eax,81010100h
  10009056: 74 E8              je          10009040
  10009058: 8B 41 FC           mov         eax,dword ptr [ecx-4]
  1000905B: 84 C0              test        al,al
  1000905D: 74 32              je          10009091
  1000905F: 84 E4              test        ah,ah
  10009061: 74 24              je          10009087
  10009063: A9 00 00 FF 00     test        eax,0FF0000h
  10009068: 74 13              je          1000907D
  1000906A: A9 00 00 00 FF     test        eax,0FF000000h
  1000906F: 74 02              je          10009073
  10009071: EB CD              jmp         10009040
  10009073: 8D 41 FF           lea         eax,[ecx-1]
  10009076: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000907A: 2B C1              sub         eax,ecx
  1000907C: C3                 ret
  1000907D: 8D 41 FE           lea         eax,[ecx-2]
  10009080: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10009084: 2B C1              sub         eax,ecx
  10009086: C3                 ret
  10009087: 8D 41 FD           lea         eax,[ecx-3]
  1000908A: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000908E: 2B C1              sub         eax,ecx
  10009090: C3                 ret
  10009091: 8D 41 FC           lea         eax,[ecx-4]
  10009094: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10009098: 2B C1              sub         eax,ecx
  1000909A: C3                 ret
  1000909B: 55                 push        ebp
  1000909C: 8B EC              mov         ebp,esp
  1000909E: 53                 push        ebx
  1000909F: 33 DB              xor         ebx,ebx
  100090A1: 39 5D 10           cmp         dword ptr [ebp+10h],ebx
  100090A4: 56                 push        esi
  100090A5: 57                 push        edi
  100090A6: 0F 84 D7 00 00 00  je          10009183
  100090AC: 39 1D 5C 4F 02 10  cmp         dword ptr ds:[10024F5Ch],ebx
  100090B2: 75 16              jne         100090CA
  100090B4: FF 75 10           push        dword ptr [ebp+10h]
  100090B7: FF 75 0C           push        dword ptr [ebp+0Ch]
  100090BA: FF 75 08           push        dword ptr [ebp+8]
  100090BD: E8 FE EF FF FF     call        100080C0
  100090C2: 83 C4 0C           add         esp,0Ch
  100090C5: E9 BB 00 00 00     jmp         10009185
  100090CA: 6A 19              push        19h
  100090CC: E8 02 1B 00 00     call        1000ABD3
  100090D1: FF 4D 10           dec         dword ptr [ebp+10h]
  100090D4: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  100090D7: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  100090DA: 59                 pop         ecx
  100090DB: 66 0F B6 0F        movzx       cx,byte ptr [edi]
  100090DF: 0F B6 C1           movzx       eax,cl
  100090E2: 47                 inc         edi
  100090E3: 89 4D 0C           mov         dword ptr [ebp+0Ch],ecx
  100090E6: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  100090ED: 74 2D              je          1000911C
  100090EF: 39 5D 10           cmp         dword ptr [ebp+10h],ebx
  100090F2: 75 13              jne         10009107
  100090F4: 0F B6 06           movzx       eax,byte ptr [esi]
  100090F7: 89 5D 0C           mov         dword ptr [ebp+0Ch],ebx
  100090FA: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  10009101: 75 78              jne         1000917B
  10009103: 8B D8              mov         ebx,eax
  10009105: EB 42              jmp         10009149
  10009107: 8A 07              mov         al,byte ptr [edi]
  10009109: 84 C0              test        al,al
  1000910B: 75 05              jne         10009112
  1000910D: 89 5D 0C           mov         dword ptr [ebp+0Ch],ebx
  10009110: EB 0A              jmp         1000911C
  10009112: 33 D2              xor         edx,edx
  10009114: 47                 inc         edi
  10009115: 8A F1              mov         dh,cl
  10009117: 8A D0              mov         dl,al
  10009119: 89 55 0C           mov         dword ptr [ebp+0Ch],edx
  1000911C: 66 0F B6 1E        movzx       bx,byte ptr [esi]
  10009120: 0F B6 C3           movzx       eax,bl
  10009123: 46                 inc         esi
  10009124: F6 80 61 50 02 10  test        byte ptr [eax+10025061h],4
            04
  1000912B: 74 1C              je          10009149
  1000912D: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  10009131: 74 09              je          1000913C
  10009133: 8A 06              mov         al,byte ptr [esi]
  10009135: FF 4D 10           dec         dword ptr [ebp+10h]
  10009138: 84 C0              test        al,al
  1000913A: 75 04              jne         10009140
  1000913C: 33 DB              xor         ebx,ebx
  1000913E: EB 09              jmp         10009149
  10009140: 33 C9              xor         ecx,ecx
  10009142: 46                 inc         esi
  10009143: 8A EB              mov         ch,bl
  10009145: 8A C8              mov         cl,al
  10009147: 8B D9              mov         ebx,ecx
  10009149: 66 39 5D 0C        cmp         word ptr [ebp+0Ch],bx
  1000914D: 75 18              jne         10009167
  1000914F: 66 83 7D 0C 00     cmp         word ptr [ebp+0Ch],0
  10009154: 74 25              je          1000917B
  10009156: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10009159: FF 4D 10           dec         dword ptr [ebp+10h]
  1000915C: 85 C0              test        eax,eax
  1000915E: 74 1B              je          1000917B
  10009160: 33 DB              xor         ebx,ebx
  10009162: E9 74 FF FF FF     jmp         100090DB
  10009167: 6A 19              push        19h
  10009169: E8 C6 1A 00 00     call        1000AC34
  1000916E: 66 3B 5D 0C        cmp         bx,word ptr [ebp+0Ch]
  10009172: 59                 pop         ecx
  10009173: 1B C0              sbb         eax,eax
  10009175: 83 E0 02           and         eax,2
  10009178: 48                 dec         eax
  10009179: EB 0A              jmp         10009185
  1000917B: 6A 19              push        19h
  1000917D: E8 B2 1A 00 00     call        1000AC34
  10009182: 59                 pop         ecx
  10009183: 33 C0              xor         eax,eax
  10009185: 5F                 pop         edi
  10009186: 5E                 pop         esi
  10009187: 5B                 pop         ebx
  10009188: 5D                 pop         ebp
  10009189: C3                 ret
  1000918A: 55                 push        ebp
  1000918B: 8B EC              mov         ebp,esp
  1000918D: 51                 push        ecx
  1000918E: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10009191: 81 F9 FF 00 00 00  cmp         ecx,0FFh
  10009197: 76 5E              jbe         100091F7
  10009199: 66 83 65 FC 00     and         word ptr [ebp-4],0
  1000919E: 57                 push        edi
  1000919F: 33 C0              xor         eax,eax
  100091A1: 8D 7D FE           lea         edi,[ebp-2]
  100091A4: 66 AB              stos        word ptr es:[edi]
  100091A6: 8B C1              mov         eax,ecx
  100091A8: 88 4D 0B           mov         byte ptr [ebp+0Bh],cl
  100091AB: C1 E8 08           shr         eax,8
  100091AE: 83 3D 5C 4F 02 10  cmp         dword ptr ds:[10024F5Ch],0
            00
  100091B5: 88 45 0A           mov         byte ptr [ebp+0Ah],al
  100091B8: 5F                 pop         edi
  100091B9: 75 04              jne         100091BF
  100091BB: 33 C0              xor         eax,eax
  100091BD: C9                 leave
  100091BE: C3                 ret
  100091BF: 6A 01              push        1
  100091C1: 8D 45 FC           lea         eax,[ebp-4]
  100091C4: FF 35 64 51 02 10  push        dword ptr ds:[10025164h]
  100091CA: FF 35 44 4F 02 10  push        dword ptr ds:[10024F44h]
  100091D0: 50                 push        eax
  100091D1: 8D 45 0A           lea         eax,[ebp+0Ah]
  100091D4: 6A 02              push        2
  100091D6: 50                 push        eax
  100091D7: 6A 01              push        1
  100091D9: E8 6E 4A 00 00     call        1000DC4C
  100091DE: 83 C4 1C           add         esp,1Ch
  100091E1: 85 C0              test        eax,eax
  100091E3: 74 D6              je          100091BB
  100091E5: 66 83 7D FE 00     cmp         word ptr [ebp-2],0
  100091EA: 75 CF              jne         100091BB
  100091EC: F6 45 FC 04        test        byte ptr [ebp-4],4
  100091F0: 74 C9              je          100091BB
  100091F2: 6A 01              push        1
  100091F4: 58                 pop         eax
  100091F5: C9                 leave
  100091F6: C3                 ret
  100091F7: 83 3D 8C 10 02 10  cmp         dword ptr ds:[1002108Ch],1
            01
  100091FE: 7E 0C              jle         1000920C
  10009200: 6A 04              push        4
  10009202: 51                 push        ecx
  10009203: E8 CF 49 00 00     call        1000DBD7
  10009208: 59                 pop         ecx
  10009209: 59                 pop         ecx
  1000920A: C9                 leave
  1000920B: C3                 ret
  1000920C: A1 80 0E 02 10     mov         eax,dword ptr ds:[10020E80h]
  10009211: 8A 04 48           mov         al,byte ptr [eax+ecx*2]
  10009214: 83 E0 04           and         eax,4
  10009217: C9                 leave
  10009218: C3                 ret
  10009219: 53                 push        ebx
  1000921A: 55                 push        ebp
  1000921B: 56                 push        esi
  1000921C: 57                 push        edi
  1000921D: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10009221: 83 3D 8C 10 02 10  cmp         dword ptr ds:[1002108Ch],1
            01
  10009228: 7E 0F              jle         10009239
  1000922A: 0F B6 07           movzx       eax,byte ptr [edi]
  1000922D: 6A 08              push        8
  1000922F: 50                 push        eax
  10009230: E8 A2 49 00 00     call        1000DBD7
  10009235: 59                 pop         ecx
  10009236: 59                 pop         ecx
  10009237: EB 0F              jmp         10009248
  10009239: 0F B6 07           movzx       eax,byte ptr [edi]
  1000923C: 8B 0D 80 0E 02 10  mov         ecx,dword ptr ds:[10020E80h]
  10009242: 8A 04 41           mov         al,byte ptr [ecx+eax*2]
  10009245: 83 E0 08           and         eax,8
  10009248: 85 C0              test        eax,eax
  1000924A: 74 03              je          1000924F
  1000924C: 47                 inc         edi
  1000924D: EB D2              jmp         10009221
  1000924F: 0F B6 37           movzx       esi,byte ptr [edi]
  10009252: 47                 inc         edi
  10009253: 83 FE 2D           cmp         esi,2Dh
  10009256: 8B EE              mov         ebp,esi
  10009258: 74 05              je          1000925F
  1000925A: 83 FE 2B           cmp         esi,2Bh
  1000925D: 75 04              jne         10009263
  1000925F: 0F B6 37           movzx       esi,byte ptr [edi]
  10009262: 47                 inc         edi
  10009263: 33 DB              xor         ebx,ebx
  10009265: 83 3D 8C 10 02 10  cmp         dword ptr ds:[1002108Ch],1
            01
  1000926C: 7E 0C              jle         1000927A
  1000926E: 6A 04              push        4
  10009270: 56                 push        esi
  10009271: E8 61 49 00 00     call        1000DBD7
  10009276: 59                 pop         ecx
  10009277: 59                 pop         ecx
  10009278: EB 0B              jmp         10009285
  1000927A: A1 80 0E 02 10     mov         eax,dword ptr ds:[10020E80h]
  1000927F: 8A 04 70           mov         al,byte ptr [eax+esi*2]
  10009282: 83 E0 04           and         eax,4
  10009285: 85 C0              test        eax,eax
  10009287: 74 0D              je          10009296
  10009289: 8D 04 9B           lea         eax,[ebx+ebx*4]
  1000928C: 8D 5C 46 D0        lea         ebx,[esi+eax*2-30h]
  10009290: 0F B6 37           movzx       esi,byte ptr [edi]
  10009293: 47                 inc         edi
  10009294: EB CF              jmp         10009265
  10009296: 83 FD 2D           cmp         ebp,2Dh
  10009299: 8B C3              mov         eax,ebx
  1000929B: 75 02              jne         1000929F
  1000929D: F7 D8              neg         eax
  1000929F: 5F                 pop         edi
  100092A0: 5E                 pop         esi
  100092A1: 5D                 pop         ebp
  100092A2: 5B                 pop         ebx
  100092A3: C3                 ret
  100092A4: FF 74 24 04        push        dword ptr [esp+4]
  100092A8: E8 6C FF FF FF     call        10009219
  100092AD: 59                 pop         ecx
  100092AE: C3                 ret
  100092AF: 56                 push        esi
  100092B0: 8B F1              mov         esi,ecx
  100092B2: 6A 1B              push        1Bh
  100092B4: C7 06 CC A5 01 10  mov         dword ptr [esi],1001A5CCh
  100092BA: E8 14 19 00 00     call        1000ABD3
  100092BF: 8B 76 04           mov         esi,dword ptr [esi+4]
  100092C2: 59                 pop         ecx
  100092C3: 85 F6              test        esi,esi
  100092C5: 74 07              je          100092CE
  100092C7: 56                 push        esi
  100092C8: E8 D0 F3 FF FF     call        1000869D
  100092CD: 59                 pop         ecx
  100092CE: 6A 1B              push        1Bh
  100092D0: E8 5F 19 00 00     call        1000AC34
  100092D5: 59                 pop         ecx
  100092D6: 5E                 pop         esi
  100092D7: C3                 ret
  100092D8: 56                 push        esi
  100092D9: 8B F1              mov         esi,ecx
  100092DB: E8 CF FF FF FF     call        100092AF
  100092E0: F6 44 24 08 01     test        byte ptr [esp+8],1
  100092E5: 74 07              je          100092EE
  100092E7: 56                 push        esi
  100092E8: E8 A7 88 00 00     call        10011B94
  100092ED: 59                 pop         ecx
  100092EE: 8B C6              mov         eax,esi
  100092F0: 5E                 pop         esi
  100092F1: C2 04 00           ret         4
  100092F4: 56                 push        esi
  100092F5: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100092F9: 85 F6              test        esi,esi
  100092FB: 74 1E              je          1000931B
  100092FD: 56                 push        esi
  100092FE: E8 1D FD FF FF     call        10009020
  10009303: 40                 inc         eax
  10009304: 50                 push        eax
  10009305: E8 59 F2 FF FF     call        10008563
  1000930A: 59                 pop         ecx
  1000930B: 85 C0              test        eax,eax
  1000930D: 59                 pop         ecx
  1000930E: 74 0B              je          1000931B
  10009310: 56                 push        esi
  10009311: 50                 push        eax
  10009312: E8 89 4A 00 00     call        1000DDA0
  10009317: 59                 pop         ecx
  10009318: 59                 pop         ecx
  10009319: 5E                 pop         esi
  1000931A: C3                 ret
  1000931B: 33 C0              xor         eax,eax
  1000931D: 5E                 pop         esi
  1000931E: C3                 ret
  1000931F: A1 48 E9 01 10     mov         eax,dword ptr ds:[1001E948h]
  10009324: 85 C0              test        eax,eax
  10009326: 74 02              je          1000932A
  10009328: FF D0              call        eax
  1000932A: 68 88 E0 01 10     push        1001E088h
  1000932F: 68 74 E0 01 10     push        1001E074h
  10009334: E8 EA 00 00 00     call        10009423
  10009339: 68 70 E0 01 10     push        1001E070h
  1000933E: 68 00 E0 01 10     push        1001E000h
  10009343: E8 DB 00 00 00     call        10009423
  10009348: 83 C4 10           add         esp,10h
  1000934B: C3                 ret
  1000934C: 6A 00              push        0
  1000934E: 6A 01              push        1
  10009350: FF 74 24 0C        push        dword ptr [esp+0Ch]
  10009354: E8 13 00 00 00     call        1000936C
  10009359: 83 C4 0C           add         esp,0Ch
  1000935C: C3                 ret
  1000935D: 6A 01              push        1
  1000935F: 6A 00              push        0
  10009361: 6A 00              push        0
  10009363: E8 04 00 00 00     call        1000936C
  10009368: 83 C4 0C           add         esp,0Ch
  1000936B: C3                 ret
  1000936C: 57                 push        edi
  1000936D: E8 9F 00 00 00     call        10009411
  10009372: 6A 01              push        1
  10009374: 5F                 pop         edi
  10009375: 39 3D B4 3A 02 10  cmp         dword ptr ds:[10023AB4h],edi
  1000937B: 75 11              jne         1000938E
  1000937D: FF 74 24 08        push        dword ptr [esp+8]
  10009381: FF 15 C0 90 01 10  call        dword ptr ds:[100190C0h]    ; KERNEL32.dll!GetCurrentProcess
  10009387: 50                 push        eax
  10009388: FF 15 AC 90 01 10  call        dword ptr ds:[100190ACh]    ; KERNEL32.dll!TerminateProcess
  1000938E: 83 7C 24 0C 00     cmp         dword ptr [esp+0Ch],0
  10009393: 53                 push        ebx
  10009394: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  10009398: 89 3D B0 3A 02 10  mov         dword ptr ds:[10023AB0h],edi
  1000939E: 88 1D AC 3A 02 10  mov         byte ptr ds:[10023AACh],bl
  100093A4: 75 3C              jne         100093E2
  100093A6: A1 74 51 02 10     mov         eax,dword ptr ds:[10025174h]
  100093AB: 85 C0              test        eax,eax
  100093AD: 74 22              je          100093D1
  100093AF: 8B 0D 70 51 02 10  mov         ecx,dword ptr ds:[10025170h]
  100093B5: 56                 push        esi
  100093B6: 8D 71 FC           lea         esi,[ecx-4]
  100093B9: 3B F0              cmp         esi,eax
  100093BB: 72 13              jb          100093D0
  100093BD: 8B 06              mov         eax,dword ptr [esi]
  100093BF: 85 C0              test        eax,eax
  100093C1: 74 02              je          100093C5
  100093C3: FF D0              call        eax
  100093C5: 83 EE 04           sub         esi,4
  100093C8: 3B 35 74 51 02 10  cmp         esi,dword ptr ds:[10025174h]
  100093CE: 73 ED              jae         100093BD
  100093D0: 5E                 pop         esi
  100093D1: 68 94 E0 01 10     push        1001E094h
  100093D6: 68 8C E0 01 10     push        1001E08Ch
  100093DB: E8 43 00 00 00     call        10009423
  100093E0: 59                 pop         ecx
  100093E1: 59                 pop         ecx
  100093E2: 68 A0 E0 01 10     push        1001E0A0h
  100093E7: 68 98 E0 01 10     push        1001E098h
  100093EC: E8 32 00 00 00     call        10009423
  100093F1: 59                 pop         ecx
  100093F2: 59                 pop         ecx
  100093F3: 85 DB              test        ebx,ebx
  100093F5: 5B                 pop         ebx
  100093F6: 74 07              je          100093FF
  100093F8: E8 1D 00 00 00     call        1000941A
  100093FD: 5F                 pop         edi
  100093FE: C3                 ret
  100093FF: FF 74 24 08        push        dword ptr [esp+8]
  10009403: 89 3D B4 3A 02 10  mov         dword ptr ds:[10023AB4h],edi
  10009409: FF 15 A8 90 01 10  call        dword ptr ds:[100190A8h]    ; KERNEL32.dll!ExitProcess
  1000940F: 5F                 pop         edi
  10009410: C3                 ret
  10009411: 6A 0D              push        0Dh
  10009413: E8 BB 17 00 00     call        1000ABD3
  10009418: 59                 pop         ecx
  10009419: C3                 ret
  1000941A: 6A 0D              push        0Dh
  1000941C: E8 13 18 00 00     call        1000AC34
  10009421: 59                 pop         ecx
  10009422: C3                 ret
  10009423: 56                 push        esi
  10009424: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10009428: 3B 74 24 0C        cmp         esi,dword ptr [esp+0Ch]
  1000942C: 73 0D              jae         1000943B
  1000942E: 8B 06              mov         eax,dword ptr [esi]
  10009430: 85 C0              test        eax,eax
  10009432: 74 02              je          10009436
  10009434: FF D0              call        eax
  10009436: 83 C6 04           add         esi,4
  10009439: EB ED              jmp         10009428
  1000943B: 5E                 pop         esi
  1000943C: C3                 ret
  1000943D: CC                 int         3
  1000943E: CC                 int         3
  1000943F: CC                 int         3
  10009440: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10009444: 85 C0              test        eax,eax
  10009446: 74 44              je          1000948C
  10009448: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1000944C: 56                 push        esi
  1000944D: 57                 push        edi
  1000944E: 8B F2              mov         esi,edx
  10009450: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10009454: 0B D7              or          edx,edi
  10009456: 83 E2 03           and         edx,3
  10009459: 74 32              je          1000948D
  1000945B: A9 01 00 00 00     test        eax,1
  10009460: 74 0B              je          1000946D
  10009462: 8A 0E              mov         cl,byte ptr [esi]
  10009464: 3A 0F              cmp         cl,byte ptr [edi]
  10009466: 75 52              jne         100094BA
  10009468: 46                 inc         esi
  10009469: 47                 inc         edi
  1000946A: 48                 dec         eax
  1000946B: 74 1D              je          1000948A
  1000946D: 8A 0E              mov         cl,byte ptr [esi]
  1000946F: 8A 17              mov         dl,byte ptr [edi]
  10009471: 38 D1              cmp         cl,dl
  10009473: 75 45              jne         100094BA
  10009475: 8A 4E 01           mov         cl,byte ptr [esi+1]
  10009478: 8A 57 01           mov         dl,byte ptr [edi+1]
  1000947B: 38 D1              cmp         cl,dl
  1000947D: 75 3B              jne         100094BA
  1000947F: 83 C7 02           add         edi,2
  10009482: 83 C6 02           add         esi,2
  10009485: 83 E8 02           sub         eax,2
  10009488: 75 E3              jne         1000946D
  1000948A: 5F                 pop         edi
  1000948B: 5E                 pop         esi
  1000948C: C3                 ret
  1000948D: 8B C8              mov         ecx,eax
  1000948F: 83 E0 03           and         eax,3
  10009492: C1 E9 02           shr         ecx,2
  10009495: 74 2B              je          100094C2
  10009497: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10009499: 74 27              je          100094C2
  1000949B: 8B 4E FC           mov         ecx,dword ptr [esi-4]
  1000949E: 8B 57 FC           mov         edx,dword ptr [edi-4]
  100094A1: 38 D1              cmp         cl,dl
  100094A3: 75 10              jne         100094B5
  100094A5: 38 F5              cmp         ch,dh
  100094A7: 75 0C              jne         100094B5
  100094A9: C1 E9 10           shr         ecx,10h
  100094AC: C1 EA 10           shr         edx,10h
  100094AF: 38 D1              cmp         cl,dl
  100094B1: 75 02              jne         100094B5
  100094B3: 38 F5              cmp         ch,dh
  100094B5: B8 00 00 00 00     mov         eax,0
  100094BA: 1B C0              sbb         eax,eax
  100094BC: 5F                 pop         edi
  100094BD: 83 D8 FF           sbb         eax,0FFFFFFFFh
  100094C0: 5E                 pop         esi
  100094C1: C3                 ret
  100094C2: 85 C0              test        eax,eax
  100094C4: 74 C4              je          1000948A
  100094C6: 8B 16              mov         edx,dword ptr [esi]
  100094C8: 8B 0F              mov         ecx,dword ptr [edi]
  100094CA: 38 CA              cmp         dl,cl
  100094CC: 75 E7              jne         100094B5
  100094CE: 48                 dec         eax
  100094CF: 74 18              je          100094E9
  100094D1: 38 EE              cmp         dh,ch
  100094D3: 75 E0              jne         100094B5
  100094D5: 48                 dec         eax
  100094D6: 74 11              je          100094E9
  100094D8: 81 E1 00 00 FF 00  and         ecx,0FF0000h
  100094DE: 81 E2 00 00 FF 00  and         edx,0FF0000h
  100094E4: 3B D1              cmp         edx,ecx
  100094E6: 75 CD              jne         100094B5
  100094E8: 48                 dec         eax
  100094E9: 5F                 pop         edi
  100094EA: 5E                 pop         esi
  100094EB: C3                 ret
  100094EC: 55                 push        ebp
  100094ED: 8B EC              mov         ebp,esp
  100094EF: 83 EC 20           sub         esp,20h
  100094F2: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100094F5: 56                 push        esi
  100094F6: 57                 push        edi
  100094F7: 6A 08              push        8
  100094F9: 59                 pop         ecx
  100094FA: BE D0 A5 01 10     mov         esi,1001A5D0h
  100094FF: 8D 7D E0           lea         edi,[ebp-20h]
  10009502: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10009504: 89 45 F8           mov         dword ptr [ebp-8],eax
  10009507: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000950A: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000950D: 8D 45 F4           lea         eax,[ebp-0Ch]
  10009510: 50                 push        eax
  10009511: FF 75 F0           push        dword ptr [ebp-10h]
  10009514: FF 75 E4           push        dword ptr [ebp-1Ch]
  10009517: FF 75 E0           push        dword ptr [ebp-20h]
  1000951A: FF 15 B0 90 01 10  call        dword ptr ds:[100190B0h]    ; KERNEL32.dll!RaiseException
  10009520: 5F                 pop         edi
  10009521: 5E                 pop         esi
  10009522: C9                 leave
  10009523: C2 08 00           ret         8
  10009526: 55                 push        ebp
  10009527: 8B EC              mov         ebp,esp
  10009529: 6A FF              push        0FFFFFFFFh
  1000952B: 68 F0 A5 01 10     push        1001A5F0h
  10009530: 68 30 B9 00 10     push        1000B930h
  10009535: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000953B: 50                 push        eax
  1000953C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10009543: 83 EC 1C           sub         esp,1Ch
  10009546: 53                 push        ebx
  10009547: 56                 push        esi
  10009548: 57                 push        edi
  10009549: A1 2C 4E 02 10     mov         eax,dword ptr ds:[10024E2Ch]
  1000954E: 83 F8 03           cmp         eax,3
  10009551: 75 46              jne         10009599
  10009553: 6A 09              push        9
  10009555: E8 79 16 00 00     call        1000ABD3
  1000955A: 59                 pop         ecx
  1000955B: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000955F: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10009562: 56                 push        esi
  10009563: E8 13 30 00 00     call        1000C57B
  10009568: 59                 pop         ecx
  10009569: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  1000956C: 85 C0              test        eax,eax
  1000956E: 74 0B              je          1000957B
  10009570: 8B 76 FC           mov         esi,dword ptr [esi-4]
  10009573: 83 EE 09           sub         esi,9
  10009576: 89 75 E0           mov         dword ptr [ebp-20h],esi
  10009579: EB 03              jmp         1000957E
  1000957B: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  1000957E: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10009582: E8 09 00 00 00     call        10009590
  10009587: 83 7D E4 00        cmp         dword ptr [ebp-1Ch],0
  1000958B: EB 55              jmp         100095E2
  1000958D: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  10009590: 6A 09              push        9
  10009592: E8 9D 16 00 00     call        1000AC34
  10009597: 59                 pop         ecx
  10009598: C3                 ret
  10009599: 83 F8 02           cmp         eax,2
  1000959C: 75 46              jne         100095E4
  1000959E: 6A 09              push        9
  100095A0: E8 2E 16 00 00     call        1000ABD3
  100095A5: 59                 pop         ecx
  100095A6: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  100095AD: 8D 45 DC           lea         eax,[ebp-24h]
  100095B0: 50                 push        eax
  100095B1: 8D 45 D4           lea         eax,[ebp-2Ch]
  100095B4: 50                 push        eax
  100095B5: FF 75 08           push        dword ptr [ebp+8]
  100095B8: E8 19 3D 00 00     call        1000D2D6
  100095BD: 83 C4 0C           add         esp,0Ch
  100095C0: 89 45 D8           mov         dword ptr [ebp-28h],eax
  100095C3: 85 C0              test        eax,eax
  100095C5: 74 0B              je          100095D2
  100095C7: 0F B6 30           movzx       esi,byte ptr [eax]
  100095CA: C1 E6 04           shl         esi,4
  100095CD: 89 75 E0           mov         dword ptr [ebp-20h],esi
  100095D0: EB 03              jmp         100095D5
  100095D2: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  100095D5: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  100095D9: E8 2D 00 00 00     call        1000960B
  100095DE: 83 7D D8 00        cmp         dword ptr [ebp-28h],0
  100095E2: 75 13              jne         100095F7
  100095E4: FF 75 08           push        dword ptr [ebp+8]
  100095E7: 6A 00              push        0
  100095E9: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  100095EF: FF 15 B4 90 01 10  call        dword ptr ds:[100190B4h]    ; KERNEL32.dll!HeapSize
  100095F5: 8B F0              mov         esi,eax
  100095F7: 8B C6              mov         eax,esi
  100095F9: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  100095FC: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10009603: 5F                 pop         edi
  10009604: 5E                 pop         esi
  10009605: 5B                 pop         ebx
  10009606: C9                 leave
  10009607: C3                 ret
  10009608: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  1000960B: 6A 09              push        9
  1000960D: E8 22 16 00 00     call        1000AC34
  10009612: 59                 pop         ecx
  10009613: C3                 ret
  10009614: 55                 push        ebp
  10009615: 8B EC              mov         ebp,esp
  10009617: 6A FF              push        0FFFFFFFFh
  10009619: 68 08 A6 01 10     push        1001A608h
  1000961E: 68 30 B9 00 10     push        1000B930h
  10009623: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10009629: 50                 push        eax
  1000962A: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10009631: 83 EC 1C           sub         esp,1Ch
  10009634: 53                 push        ebx
  10009635: 56                 push        esi
  10009636: 57                 push        edi
  10009637: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000963A: 83 FE E0           cmp         esi,0FFFFFFE0h
  1000963D: 76 07              jbe         10009646
  1000963F: 33 C0              xor         eax,eax
  10009641: E9 23 01 00 00     jmp         10009769
  10009646: A1 2C 4E 02 10     mov         eax,dword ptr ds:[10024E2Ch]
  1000964B: 83 F8 03           cmp         eax,3
  1000964E: 75 5F              jne         100096AF
  10009650: 6A 09              push        9
  10009652: E8 7C 15 00 00     call        1000ABD3
  10009657: 59                 pop         ecx
  10009658: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000965C: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000965F: 57                 push        edi
  10009660: E8 16 2F 00 00     call        1000C57B
  10009665: 59                 pop         ecx
  10009666: 89 45 E0           mov         dword ptr [ebp-20h],eax
  10009669: 85 C0              test        eax,eax
  1000966B: 74 1E              je          1000968B
  1000966D: 83 65 E4 00        and         dword ptr [ebp-1Ch],0
  10009671: 3B 35 24 4E 02 10  cmp         esi,dword ptr ds:[10024E24h]
  10009677: 77 12              ja          1000968B
  10009679: 56                 push        esi
  1000967A: 57                 push        edi
  1000967B: 50                 push        eax
  1000967C: E8 03 37 00 00     call        1000CD84
  10009681: 83 C4 0C           add         esp,0Ch
  10009684: 85 C0              test        eax,eax
  10009686: 74 03              je          1000968B
  10009688: 89 7D E4           mov         dword ptr [ebp-1Ch],edi
  1000968B: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000968F: E8 12 00 00 00     call        100096A6
  10009694: 83 7D E0 00        cmp         dword ptr [ebp-20h],0
  10009698: 0F 85 C8 00 00 00  jne         10009766
  1000969E: E9 A1 00 00 00     jmp         10009744
  100096A3: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  100096A6: 6A 09              push        9
  100096A8: E8 87 15 00 00     call        1000AC34
  100096AD: 59                 pop         ecx
  100096AE: C3                 ret
  100096AF: 83 F8 02           cmp         eax,2
  100096B2: 0F 85 8C 00 00 00  jne         10009744
  100096B8: 85 F6              test        esi,esi
  100096BA: 75 03              jne         100096BF
  100096BC: 6A 01              push        1
  100096BE: 5E                 pop         esi
  100096BF: 83 C6 0F           add         esi,0Fh
  100096C2: 83 E6 F0           and         esi,0FFFFFFF0h
  100096C5: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  100096C8: 6A 09              push        9
  100096CA: E8 04 15 00 00     call        1000ABD3
  100096CF: 59                 pop         ecx
  100096D0: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  100096D7: 8D 45 DC           lea         eax,[ebp-24h]
  100096DA: 50                 push        eax
  100096DB: 8D 45 D4           lea         eax,[ebp-2Ch]
  100096DE: 50                 push        eax
  100096DF: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  100096E2: 57                 push        edi
  100096E3: E8 EE 3B 00 00     call        1000D2D6
  100096E8: 83 C4 0C           add         esp,0Ch
  100096EB: 89 45 D8           mov         dword ptr [ebp-28h],eax
  100096EE: 85 C0              test        eax,eax
  100096F0: 74 35              je          10009727
  100096F2: 83 65 E4 00        and         dword ptr [ebp-1Ch],0
  100096F6: 3B 35 74 0E 02 10  cmp         esi,dword ptr ds:[10020E74h]
  100096FC: 77 1A              ja          10009718
  100096FE: C1 EE 04           shr         esi,4
  10009701: 56                 push        esi
  10009702: 50                 push        eax
  10009703: FF 75 DC           push        dword ptr [ebp-24h]
  10009706: FF 75 D4           push        dword ptr [ebp-2Ch]
  10009709: E8 90 3F 00 00     call        1000D69E
  1000970E: 83 C4 10           add         esp,10h
  10009711: 85 C0              test        eax,eax
  10009713: 74 03              je          10009718
  10009715: 89 7D E4           mov         dword ptr [ebp-1Ch],edi
  10009718: 6A FF              push        0FFFFFFFFh
  1000971A: 8D 45 F0           lea         eax,[ebp-10h]
  1000971D: 50                 push        eax
  1000971E: E8 8F E5 FF FF     call        10007CB2
  10009723: 59                 pop         ecx
  10009724: 59                 pop         ecx
  10009725: EB 3F              jmp         10009766
  10009727: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000972B: E8 0B 00 00 00     call        1000973B
  10009730: 83 7D D8 00        cmp         dword ptr [ebp-28h],0
  10009734: 75 30              jne         10009766
  10009736: EB 19              jmp         10009751
  10009738: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000973B: 6A 09              push        9
  1000973D: E8 F2 14 00 00     call        1000AC34
  10009742: 59                 pop         ecx
  10009743: C3                 ret
  10009744: 85 F6              test        esi,esi
  10009746: 75 03              jne         1000974B
  10009748: 6A 01              push        1
  1000974A: 5E                 pop         esi
  1000974B: 83 C6 0F           add         esi,0Fh
  1000974E: 83 E6 F0           and         esi,0FFFFFFF0h
  10009751: 56                 push        esi
  10009752: FF 75 08           push        dword ptr [ebp+8]
  10009755: 6A 10              push        10h
  10009757: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000975D: FF 15 B8 90 01 10  call        dword ptr ds:[100190B8h]    ; KERNEL32.dll!HeapReAlloc
  10009763: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  10009766: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  10009769: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000976C: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10009773: 5F                 pop         edi
  10009774: 5E                 pop         esi
  10009775: 5B                 pop         ebx
  10009776: C9                 leave
  10009777: C3                 ret
  10009778: 55                 push        ebp
  10009779: 8B EC              mov         ebp,esp
  1000977B: 83 EC 18           sub         esp,18h
  1000977E: 53                 push        ebx
  1000977F: 56                 push        esi
  10009780: 57                 push        edi
  10009781: 6A 19              push        19h
  10009783: E8 4B 14 00 00     call        1000ABD3
  10009788: FF 75 08           push        dword ptr [ebp+8]
  1000978B: E8 95 01 00 00     call        10009925
  10009790: 8B D8              mov         ebx,eax
  10009792: 59                 pop         ecx
  10009793: 3B 1D 44 4F 02 10  cmp         ebx,dword ptr ds:[10024F44h]
  10009799: 59                 pop         ecx
  1000979A: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000979D: 75 07              jne         100097A6
  1000979F: 33 F6              xor         esi,esi
  100097A1: E9 70 01 00 00     jmp         10009916
  100097A6: 85 DB              test        ebx,ebx
  100097A8: 0F 84 56 01 00 00  je          10009904
  100097AE: 33 D2              xor         edx,edx
  100097B0: B8 A0 E9 01 10     mov         eax,1001E9A0h
  100097B5: 39 18              cmp         dword ptr [eax],ebx
  100097B7: 74 74              je          1000982D
  100097B9: 83 C0 30           add         eax,30h
  100097BC: 42                 inc         edx
  100097BD: 3D 90 EA 01 10     cmp         eax,1001EA90h
  100097C2: 7C F1              jl          100097B5
  100097C4: 8D 45 E8           lea         eax,[ebp-18h]
  100097C7: 50                 push        eax
  100097C8: 53                 push        ebx
  100097C9: FF 15 84 90 01 10  call        dword ptr ds:[10019084h]    ; KERNEL32.dll!GetCPInfo
  100097CF: 6A 01              push        1
  100097D1: 5E                 pop         esi
  100097D2: 3B C6              cmp         eax,esi
  100097D4: 0F 85 21 01 00 00  jne         100098FB
  100097DA: 6A 40              push        40h
  100097DC: 83 25 64 51 02 10  and         dword ptr ds:[10025164h],0
            00
  100097E3: 59                 pop         ecx
  100097E4: 33 C0              xor         eax,eax
  100097E6: BF 60 50 02 10     mov         edi,10025060h
  100097EB: 39 75 E8           cmp         dword ptr [ebp-18h],esi
  100097EE: F3 AB              rep stos    dword ptr es:[edi]
  100097F0: AA                 stos        byte ptr es:[edi]
  100097F1: 89 1D 44 4F 02 10  mov         dword ptr ds:[10024F44h],ebx
  100097F7: 0F 86 EB 00 00 00  jbe         100098E8
  100097FD: 80 7D EE 00        cmp         byte ptr [ebp-12h],0
  10009801: 0F 84 BC 00 00 00  je          100098C3
  10009807: 8D 4D EF           lea         ecx,[ebp-11h]
  1000980A: 8A 11              mov         dl,byte ptr [ecx]
  1000980C: 84 D2              test        dl,dl
  1000980E: 0F 84 AF 00 00 00  je          100098C3
  10009814: 0F B6 41 FF        movzx       eax,byte ptr [ecx-1]
  10009818: 0F B6 D2           movzx       edx,dl
  1000981B: 3B C2              cmp         eax,edx
  1000981D: 0F 87 94 00 00 00  ja          100098B7
  10009823: 80 88 61 50 02 10  or          byte ptr [eax+10025061h],4
            04
  1000982A: 40                 inc         eax
  1000982B: EB EE              jmp         1000981B
  1000982D: 83 65 FC 00        and         dword ptr [ebp-4],0
  10009831: 6A 40              push        40h
  10009833: 59                 pop         ecx
  10009834: 33 C0              xor         eax,eax
  10009836: BF 60 50 02 10     mov         edi,10025060h
  1000983B: 8D 34 52           lea         esi,[edx+edx*2]
  1000983E: F3 AB              rep stos    dword ptr es:[edi]
  10009840: C1 E6 04           shl         esi,4
  10009843: AA                 stos        byte ptr es:[edi]
  10009844: 8D 9E B0 E9 01 10  lea         ebx,[esi+1001E9B0h]
  1000984A: 80 3B 00           cmp         byte ptr [ebx],0
  1000984D: 8B CB              mov         ecx,ebx
  1000984F: 74 2C              je          1000987D
  10009851: 8A 51 01           mov         dl,byte ptr [ecx+1]
  10009854: 84 D2              test        dl,dl
  10009856: 74 25              je          1000987D
  10009858: 0F B6 01           movzx       eax,byte ptr [ecx]
  1000985B: 0F B6 FA           movzx       edi,dl
  1000985E: 3B C7              cmp         eax,edi
  10009860: 77 14              ja          10009876
  10009862: 8B 55 FC           mov         edx,dword ptr [ebp-4]
  10009865: 8A 92 98 E9 01 10  mov         dl,byte ptr [edx+1001E998h]
  1000986B: 08 90 61 50 02 10  or          byte ptr [eax+10025061h],dl
  10009871: 40                 inc         eax
  10009872: 3B C7              cmp         eax,edi
  10009874: 76 F5              jbe         1000986B
  10009876: 41                 inc         ecx
  10009877: 41                 inc         ecx
  10009878: 80 39 00           cmp         byte ptr [ecx],0
  1000987B: 75 D4              jne         10009851
  1000987D: FF 45 FC           inc         dword ptr [ebp-4]
  10009880: 83 C3 08           add         ebx,8
  10009883: 83 7D FC 04        cmp         dword ptr [ebp-4],4
  10009887: 72 C1              jb          1000984A
  10009889: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000988C: C7 05 5C 4F 02 10  mov         dword ptr ds:[10024F5Ch],1
            01 00 00 00
  10009896: 50                 push        eax
  10009897: A3 44 4F 02 10     mov         dword ptr ds:[10024F44h],eax
  1000989C: E8 CE 00 00 00     call        1000996F
  100098A1: 8D B6 A4 E9 01 10  lea         esi,[esi+1001E9A4h]
  100098A7: BF 50 4F 02 10     mov         edi,10024F50h
  100098AC: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100098AD: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100098AE: 59                 pop         ecx
  100098AF: A3 64 51 02 10     mov         dword ptr ds:[10025164h],eax
  100098B4: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100098B5: EB 52              jmp         10009909
  100098B7: 41                 inc         ecx
  100098B8: 41                 inc         ecx
  100098B9: 80 79 FF 00        cmp         byte ptr [ecx-1],0
  100098BD: 0F 85 47 FF FF FF  jne         1000980A
  100098C3: 8B C6              mov         eax,esi
  100098C5: 80 88 61 50 02 10  or          byte ptr [eax+10025061h],8
            08
  100098CC: 40                 inc         eax
  100098CD: 3D FF 00 00 00     cmp         eax,0FFh
  100098D2: 72 F1              jb          100098C5
  100098D4: 53                 push        ebx
  100098D5: E8 95 00 00 00     call        1000996F
  100098DA: 59                 pop         ecx
  100098DB: A3 64 51 02 10     mov         dword ptr ds:[10025164h],eax
  100098E0: 89 35 5C 4F 02 10  mov         dword ptr ds:[10024F5Ch],esi
  100098E6: EB 07              jmp         100098EF
  100098E8: 83 25 5C 4F 02 10  and         dword ptr ds:[10024F5Ch],0
            00
  100098EF: 33 C0              xor         eax,eax
  100098F1: BF 50 4F 02 10     mov         edi,10024F50h
  100098F6: AB                 stos        dword ptr es:[edi]
  100098F7: AB                 stos        dword ptr es:[edi]
  100098F8: AB                 stos        dword ptr es:[edi]
  100098F9: EB 0E              jmp         10009909
  100098FB: 83 3D B8 3A 02 10  cmp         dword ptr ds:[10023AB8h],0
            00
  10009902: 74 0F              je          10009913
  10009904: E8 99 00 00 00     call        100099A2
  10009909: E8 BD 00 00 00     call        100099CB
  1000990E: E9 8C FE FF FF     jmp         1000979F
  10009913: 83 CE FF           or          esi,0FFFFFFFFh
  10009916: 6A 19              push        19h
  10009918: E8 17 13 00 00     call        1000AC34
  1000991D: 59                 pop         ecx
  1000991E: 8B C6              mov         eax,esi
  10009920: 5F                 pop         edi
  10009921: 5E                 pop         esi
  10009922: 5B                 pop         ebx
  10009923: C9                 leave
  10009924: C3                 ret
  10009925: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10009929: 83 25 B8 3A 02 10  and         dword ptr ds:[10023AB8h],0
            00
  10009930: 83 F8 FE           cmp         eax,0FFFFFFFEh
  10009933: 75 10              jne         10009945
  10009935: C7 05 B8 3A 02 10  mov         dword ptr ds:[10023AB8h],1
            01 00 00 00
  1000993F: FF 25 88 90 01 10  jmp         dword ptr ds:[10019088h]    ; KERNEL32.dll!GetOEMCP
  10009945: 83 F8 FD           cmp         eax,0FFFFFFFDh
  10009948: 75 10              jne         1000995A
  1000994A: C7 05 B8 3A 02 10  mov         dword ptr ds:[10023AB8h],1
            01 00 00 00
  10009954: FF 25 04 92 01 10  jmp         dword ptr ds:[10019204h]    ; KERNEL32.dll!GetACP
  1000995A: 83 F8 FC           cmp         eax,0FFFFFFFCh
  1000995D: 75 0F              jne         1000996E
  1000995F: A1 84 3C 02 10     mov         eax,dword ptr ds:[10023C84h]
  10009964: C7 05 B8 3A 02 10  mov         dword ptr ds:[10023AB8h],1
            01 00 00 00
  1000996E: C3                 ret
  1000996F: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10009973: 2D A4 03 00 00     sub         eax,3A4h
  10009978: 74 22              je          1000999C
  1000997A: 83 E8 04           sub         eax,4
  1000997D: 74 17              je          10009996
  1000997F: 83 E8 0D           sub         eax,0Dh
  10009982: 74 0C              je          10009990
  10009984: 48                 dec         eax
  10009985: 74 03              je          1000998A
  10009987: 33 C0              xor         eax,eax
  10009989: C3                 ret
  1000998A: B8 04 04 00 00     mov         eax,404h
  1000998F: C3                 ret
  10009990: B8 12 04 00 00     mov         eax,412h
  10009995: C3                 ret
  10009996: B8 04 08 00 00     mov         eax,804h
  1000999B: C3                 ret
  1000999C: B8 11 04 00 00     mov         eax,411h
  100099A1: C3                 ret
  100099A2: 57                 push        edi
  100099A3: 6A 40              push        40h
  100099A5: 59                 pop         ecx
  100099A6: 33 C0              xor         eax,eax
  100099A8: BF 60 50 02 10     mov         edi,10025060h
  100099AD: F3 AB              rep stos    dword ptr es:[edi]
  100099AF: AA                 stos        byte ptr es:[edi]
  100099B0: 33 C0              xor         eax,eax
  100099B2: BF 50 4F 02 10     mov         edi,10024F50h
  100099B7: A3 44 4F 02 10     mov         dword ptr ds:[10024F44h],eax
  100099BC: A3 5C 4F 02 10     mov         dword ptr ds:[10024F5Ch],eax
  100099C1: A3 64 51 02 10     mov         dword ptr ds:[10025164h],eax
  100099C6: AB                 stos        dword ptr es:[edi]
  100099C7: AB                 stos        dword ptr es:[edi]
  100099C8: AB                 stos        dword ptr es:[edi]
  100099C9: 5F                 pop         edi
  100099CA: C3                 ret
  100099CB: 55                 push        ebp
  100099CC: 8B EC              mov         ebp,esp
  100099CE: 81 EC 14 05 00 00  sub         esp,514h
  100099D4: 8D 45 EC           lea         eax,[ebp-14h]
  100099D7: 56                 push        esi
  100099D8: 50                 push        eax
  100099D9: FF 35 44 4F 02 10  push        dword ptr ds:[10024F44h]
  100099DF: FF 15 84 90 01 10  call        dword ptr ds:[10019084h]    ; KERNEL32.dll!GetCPInfo
  100099E5: 83 F8 01           cmp         eax,1
  100099E8: 0F 85 16 01 00 00  jne         10009B04
  100099EE: 33 C0              xor         eax,eax
  100099F0: BE 00 01 00 00     mov         esi,100h
  100099F5: 88 84 05 EC FE FF  mov         byte ptr [ebp+eax+FFFFFEECh],al
            FF
  100099FC: 40                 inc         eax
  100099FD: 3B C6              cmp         eax,esi
  100099FF: 72 F4              jb          100099F5
  10009A01: 8A 45 F2           mov         al,byte ptr [ebp-0Eh]
  10009A04: C6 85 EC FE FF FF  mov         byte ptr [ebp+FFFFFEECh],20h
            20
  10009A0B: 84 C0              test        al,al
  10009A0D: 74 37              je          10009A46
  10009A0F: 53                 push        ebx
  10009A10: 57                 push        edi
  10009A11: 8D 55 F3           lea         edx,[ebp-0Dh]
  10009A14: 0F B6 0A           movzx       ecx,byte ptr [edx]
  10009A17: 0F B6 C0           movzx       eax,al
  10009A1A: 3B C1              cmp         eax,ecx
  10009A1C: 77 1D              ja          10009A3B
  10009A1E: 2B C8              sub         ecx,eax
  10009A20: 8D BC 05 EC FE FF  lea         edi,[ebp+eax+FFFFFEECh]
            FF
  10009A27: 41                 inc         ecx
  10009A28: B8 20 20 20 20     mov         eax,20202020h
  10009A2D: 8B D9              mov         ebx,ecx
  10009A2F: C1 E9 02           shr         ecx,2
  10009A32: F3 AB              rep stos    dword ptr es:[edi]
  10009A34: 8B CB              mov         ecx,ebx
  10009A36: 83 E1 03           and         ecx,3
  10009A39: F3 AA              rep stos    byte ptr es:[edi]
  10009A3B: 42                 inc         edx
  10009A3C: 42                 inc         edx
  10009A3D: 8A 42 FF           mov         al,byte ptr [edx-1]
  10009A40: 84 C0              test        al,al
  10009A42: 75 D0              jne         10009A14
  10009A44: 5F                 pop         edi
  10009A45: 5B                 pop         ebx
  10009A46: 6A 00              push        0
  10009A48: 8D 85 EC FA FF FF  lea         eax,[ebp+FFFFFAECh]
  10009A4E: FF 35 64 51 02 10  push        dword ptr ds:[10025164h]
  10009A54: FF 35 44 4F 02 10  push        dword ptr ds:[10024F44h]
  10009A5A: 50                 push        eax
  10009A5B: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  10009A61: 56                 push        esi
  10009A62: 50                 push        eax
  10009A63: 6A 01              push        1
  10009A65: E8 E2 41 00 00     call        1000DC4C
  10009A6A: 6A 00              push        0
  10009A6C: 8D 85 EC FD FF FF  lea         eax,[ebp+FFFFFDECh]
  10009A72: FF 35 44 4F 02 10  push        dword ptr ds:[10024F44h]
  10009A78: 56                 push        esi
  10009A79: 50                 push        eax
  10009A7A: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  10009A80: 56                 push        esi
  10009A81: 50                 push        eax
  10009A82: 56                 push        esi
  10009A83: FF 35 64 51 02 10  push        dword ptr ds:[10025164h]
  10009A89: E8 CC 3D 00 00     call        1000D85A
  10009A8E: 6A 00              push        0
  10009A90: 8D 85 EC FC FF FF  lea         eax,[ebp+FFFFFCECh]
  10009A96: FF 35 44 4F 02 10  push        dword ptr ds:[10024F44h]
  10009A9C: 56                 push        esi
  10009A9D: 50                 push        eax
  10009A9E: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  10009AA4: 56                 push        esi
  10009AA5: 50                 push        eax
  10009AA6: 68 00 02 00 00     push        200h
  10009AAB: FF 35 64 51 02 10  push        dword ptr ds:[10025164h]
  10009AB1: E8 A4 3D 00 00     call        1000D85A
  10009AB6: 83 C4 5C           add         esp,5Ch
  10009AB9: 33 C0              xor         eax,eax
  10009ABB: 8D 8D EC FA FF FF  lea         ecx,[ebp+FFFFFAECh]
  10009AC1: 66 8B 11           mov         dx,word ptr [ecx]
  10009AC4: F6 C2 01           test        dl,1
  10009AC7: 74 16              je          10009ADF
  10009AC9: 80 88 61 50 02 10  or          byte ptr [eax+10025061h],10h
            10
  10009AD0: 8A 94 05 EC FD FF  mov         dl,byte ptr [ebp+eax+FFFFFDECh]
            FF
  10009AD7: 88 90 60 4F 02 10  mov         byte ptr [eax+10024F60h],dl
  10009ADD: EB 1C              jmp         10009AFB
  10009ADF: F6 C2 02           test        dl,2
  10009AE2: 74 10              je          10009AF4
  10009AE4: 80 88 61 50 02 10  or          byte ptr [eax+10025061h],20h
            20
  10009AEB: 8A 94 05 EC FC FF  mov         dl,byte ptr [ebp+eax+FFFFFCECh]
            FF
  10009AF2: EB E3              jmp         10009AD7
  10009AF4: 80 A0 60 4F 02 10  and         byte ptr [eax+10024F60h],0
            00
  10009AFB: 40                 inc         eax
  10009AFC: 41                 inc         ecx
  10009AFD: 41                 inc         ecx
  10009AFE: 3B C6              cmp         eax,esi
  10009B00: 72 BF              jb          10009AC1
  10009B02: EB 49              jmp         10009B4D
  10009B04: 33 C0              xor         eax,eax
  10009B06: BE 00 01 00 00     mov         esi,100h
  10009B0B: 83 F8 41           cmp         eax,41h
  10009B0E: 72 19              jb          10009B29
  10009B10: 83 F8 5A           cmp         eax,5Ah
  10009B13: 77 14              ja          10009B29
  10009B15: 80 88 61 50 02 10  or          byte ptr [eax+10025061h],10h
            10
  10009B1C: 8A C8              mov         cl,al
  10009B1E: 80 C1 20           add         cl,20h
  10009B21: 88 88 60 4F 02 10  mov         byte ptr [eax+10024F60h],cl
  10009B27: EB 1F              jmp         10009B48
  10009B29: 83 F8 61           cmp         eax,61h
  10009B2C: 72 13              jb          10009B41
  10009B2E: 83 F8 7A           cmp         eax,7Ah
  10009B31: 77 0E              ja          10009B41
  10009B33: 80 88 61 50 02 10  or          byte ptr [eax+10025061h],20h
            20
  10009B3A: 8A C8              mov         cl,al
  10009B3C: 80 E9 20           sub         cl,20h
  10009B3F: EB E0              jmp         10009B21
  10009B41: 80 A0 60 4F 02 10  and         byte ptr [eax+10024F60h],0
            00
  10009B48: 40                 inc         eax
  10009B49: 3B C6              cmp         eax,esi
  10009B4B: 72 BE              jb          10009B0B
  10009B4D: 5E                 pop         esi
  10009B4E: C9                 leave
  10009B4F: C3                 ret
  10009B50: 83 3D 6C 51 02 10  cmp         dword ptr ds:[1002516Ch],0
            00
  10009B57: 75 12              jne         10009B6B
  10009B59: 6A FD              push        0FFFFFFFDh
  10009B5B: E8 18 FC FF FF     call        10009778
  10009B60: 59                 pop         ecx
  10009B61: C7 05 6C 51 02 10  mov         dword ptr ds:[1002516Ch],1
            01 00 00 00
  10009B6B: C3                 ret
  10009B6C: 56                 push        esi
  10009B6D: E8 76 00 00 00     call        10009BE8
  10009B72: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10009B76: 33 F6              xor         esi,esi
  10009B78: 89 08              mov         dword ptr [eax],ecx
  10009B7A: B8 90 EA 01 10     mov         eax,1001EA90h
  10009B7F: 3B 08              cmp         ecx,dword ptr [eax]
  10009B81: 74 22              je          10009BA5
  10009B83: 83 C0 08           add         eax,8
  10009B86: 46                 inc         esi
  10009B87: 3D F8 EB 01 10     cmp         eax,1001EBF8h
  10009B8C: 7C F1              jl          10009B7F
  10009B8E: 83 F9 13           cmp         ecx,13h
  10009B91: 72 22              jb          10009BB5
  10009B93: 83 F9 24           cmp         ecx,24h
  10009B96: 77 1D              ja          10009BB5
  10009B98: E8 42 00 00 00     call        10009BDF
  10009B9D: C7 00 0D 00 00 00  mov         dword ptr [eax],0Dh
  10009BA3: 5E                 pop         esi
  10009BA4: C3                 ret
  10009BA5: E8 35 00 00 00     call        10009BDF
  10009BAA: 8B 0C F5 94 EA 01  mov         ecx,dword ptr [esi*8+1001EA94h]
            10
  10009BB1: 5E                 pop         esi
  10009BB2: 89 08              mov         dword ptr [eax],ecx
  10009BB4: C3                 ret
  10009BB5: 81 F9 BC 00 00 00  cmp         ecx,0BCh
  10009BBB: 72 15              jb          10009BD2
  10009BBD: 81 F9 CA 00 00 00  cmp         ecx,0CAh
  10009BC3: 77 0D              ja          10009BD2
  10009BC5: E8 15 00 00 00     call        10009BDF
  10009BCA: C7 00 08 00 00 00  mov         dword ptr [eax],8
  10009BD0: 5E                 pop         esi
  10009BD1: C3                 ret
  10009BD2: E8 08 00 00 00     call        10009BDF
  10009BD7: C7 00 16 00 00 00  mov         dword ptr [eax],16h
  10009BDD: 5E                 pop         esi
  10009BDE: C3                 ret
  10009BDF: E8 FD 08 00 00     call        1000A4E1
  10009BE4: 83 C0 08           add         eax,8
  10009BE7: C3                 ret
  10009BE8: E8 F4 08 00 00     call        1000A4E1
  10009BED: 83 C0 0C           add         eax,0Ch
  10009BF0: C3                 ret
  10009BF1: 55                 push        ebp
  10009BF2: 8B EC              mov         ebp,esp
  10009BF4: 56                 push        esi
  10009BF5: 8B 75 18           mov         esi,dword ptr [ebp+18h]
  10009BF8: 57                 push        edi
  10009BF9: BF 20 05 93 19     mov         edi,19930520h
  10009BFE: 39 3E              cmp         dword ptr [esi],edi
  10009C00: 74 05              je          10009C07
  10009C02: E8 42 0A 00 00     call        1000A649
  10009C07: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10009C0A: F6 40 04 66        test        byte ptr [eax+4],66h
  10009C0E: 74 1F              je          10009C2F
  10009C10: 83 7E 04 00        cmp         dword ptr [esi+4],0
  10009C14: 74 6F              je          10009C85
  10009C16: 83 7D 1C 00        cmp         dword ptr [ebp+1Ch],0
  10009C1A: 75 69              jne         10009C85
  10009C1C: 6A FF              push        0FFFFFFFFh
  10009C1E: 56                 push        esi
  10009C1F: FF 75 14           push        dword ptr [ebp+14h]
  10009C22: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009C25: E8 1C 03 00 00     call        10009F46
  10009C2A: 83 C4 10           add         esp,10h
  10009C2D: EB 56              jmp         10009C85
  10009C2F: 83 7E 0C 00        cmp         dword ptr [esi+0Ch],0
  10009C33: 74 50              je          10009C85
  10009C35: 81 38 63 73 6D E0  cmp         dword ptr [eax],0E06D7363h
  10009C3B: 75 2C              jne         10009C69
  10009C3D: 39 78 14           cmp         dword ptr [eax+14h],edi
  10009C40: 76 27              jbe         10009C69
  10009C42: 8B 48 1C           mov         ecx,dword ptr [eax+1Ch]
  10009C45: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  10009C48: 85 C9              test        ecx,ecx
  10009C4A: 74 1D              je          10009C69
  10009C4C: 0F B6 55 24        movzx       edx,byte ptr [ebp+24h]
  10009C50: 52                 push        edx
  10009C51: FF 75 20           push        dword ptr [ebp+20h]
  10009C54: FF 75 1C           push        dword ptr [ebp+1Ch]
  10009C57: 56                 push        esi
  10009C58: FF 75 14           push        dword ptr [ebp+14h]
  10009C5B: FF 75 10           push        dword ptr [ebp+10h]
  10009C5E: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009C61: 50                 push        eax
  10009C62: FF D1              call        ecx
  10009C64: 83 C4 20           add         esp,20h
  10009C67: EB 1F              jmp         10009C88
  10009C69: FF 75 20           push        dword ptr [ebp+20h]
  10009C6C: FF 75 1C           push        dword ptr [ebp+1Ch]
  10009C6F: FF 75 24           push        dword ptr [ebp+24h]
  10009C72: 56                 push        esi
  10009C73: FF 75 14           push        dword ptr [ebp+14h]
  10009C76: FF 75 10           push        dword ptr [ebp+10h]
  10009C79: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009C7C: 50                 push        eax
  10009C7D: E8 0A 00 00 00     call        10009C8C
  10009C82: 83 C4 20           add         esp,20h
  10009C85: 6A 01              push        1
  10009C87: 58                 pop         eax
  10009C88: 5F                 pop         edi
  10009C89: 5E                 pop         esi
  10009C8A: 5D                 pop         ebp
  10009C8B: C3                 ret
  10009C8C: 55                 push        ebp
  10009C8D: 8B EC              mov         ebp,esp
  10009C8F: 83 EC 18           sub         esp,18h
  10009C92: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10009C95: 80 65 EC 00        and         byte ptr [ebp-14h],0
  10009C99: 8B 40 08           mov         eax,dword ptr [eax+8]
  10009C9C: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10009C9F: 89 45 F0           mov         dword ptr [ebp-10h],eax
  10009CA2: 7C 08              jl          10009CAC
  10009CA4: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  10009CA7: 3B 41 04           cmp         eax,dword ptr [ecx+4]
  10009CAA: 7C 05              jl          10009CB1
  10009CAC: E8 98 09 00 00     call        1000A649
  10009CB1: 53                 push        ebx
  10009CB2: 56                 push        esi
  10009CB3: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10009CB6: BB 63 73 6D E0     mov         ebx,0E06D7363h
  10009CBB: 57                 push        edi
  10009CBC: BF 20 05 93 19     mov         edi,19930520h
  10009CC1: 39 1E              cmp         dword ptr [esi],ebx
  10009CC3: 0F 85 4B 01 00 00  jne         10009E14
  10009CC9: 83 7E 10 03        cmp         dword ptr [esi+10h],3
  10009CCD: 75 62              jne         10009D31
  10009CCF: 39 7E 14           cmp         dword ptr [esi+14h],edi
  10009CD2: 75 5D              jne         10009D31
  10009CD4: 83 7E 1C 00        cmp         dword ptr [esi+1Ch],0
  10009CD8: 75 57              jne         10009D31
  10009CDA: E8 02 08 00 00     call        1000A4E1
  10009CDF: 83 78 6C 00        cmp         dword ptr [eax+6Ch],0
  10009CE3: 0F 84 26 01 00 00  je          10009E0F
  10009CE9: E8 F3 07 00 00     call        1000A4E1
  10009CEE: 8B 70 6C           mov         esi,dword ptr [eax+6Ch]
  10009CF1: E8 EB 07 00 00     call        1000A4E1
  10009CF6: 8B 40 70           mov         eax,dword ptr [eax+70h]
  10009CF9: 6A 01              push        1
  10009CFB: 56                 push        esi
  10009CFC: 89 45 10           mov         dword ptr [ebp+10h],eax
  10009CFF: C6 45 EC 01        mov         byte ptr [ebp-14h],1
  10009D03: E8 C8 49 00 00     call        1000E6D0
  10009D08: 59                 pop         ecx
  10009D09: 85 C0              test        eax,eax
  10009D0B: 59                 pop         ecx
  10009D0C: 75 05              jne         10009D13
  10009D0E: E8 36 09 00 00     call        1000A649
  10009D13: 39 1E              cmp         dword ptr [esi],ebx
  10009D15: 0F 85 F9 00 00 00  jne         10009E14
  10009D1B: 83 7E 10 03        cmp         dword ptr [esi+10h],3
  10009D1F: 75 10              jne         10009D31
  10009D21: 39 7E 14           cmp         dword ptr [esi+14h],edi
  10009D24: 75 0B              jne         10009D31
  10009D26: 83 7E 1C 00        cmp         dword ptr [esi+1Ch],0
  10009D2A: 75 05              jne         10009D31
  10009D2C: E8 18 09 00 00     call        1000A649
  10009D31: 39 1E              cmp         dword ptr [esi],ebx
  10009D33: 0F 85 DB 00 00 00  jne         10009E14
  10009D39: 83 7E 10 03        cmp         dword ptr [esi+10h],3
  10009D3D: 0F 85 D1 00 00 00  jne         10009E14
  10009D43: 39 7E 14           cmp         dword ptr [esi+14h],edi
  10009D46: 0F 85 C8 00 00 00  jne         10009E14
  10009D4C: 8B 7D F0           mov         edi,dword ptr [ebp-10h]
  10009D4F: 8D 45 E8           lea         eax,[ebp-18h]
  10009D52: 50                 push        eax
  10009D53: 8D 45 FC           lea         eax,[ebp-4]
  10009D56: 50                 push        eax
  10009D57: 57                 push        edi
  10009D58: FF 75 20           push        dword ptr [ebp+20h]
  10009D5B: FF 75 18           push        dword ptr [ebp+18h]
  10009D5E: E8 92 DE FF FF     call        10007BF5
  10009D63: 83 C4 14           add         esp,14h
  10009D66: 8B D8              mov         ebx,eax
  10009D68: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10009D6B: 3B 45 E8           cmp         eax,dword ptr [ebp-18h]
  10009D6E: 0F 83 8B 00 00 00  jae         10009DFF
  10009D74: 39 3B              cmp         dword ptr [ebx],edi
  10009D76: 7F 7C              jg          10009DF4
  10009D78: 3B 7B 04           cmp         edi,dword ptr [ebx+4]
  10009D7B: 7F 77              jg          10009DF4
  10009D7D: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  10009D80: 89 45 08           mov         dword ptr [ebp+8],eax
  10009D83: 8B 43 0C           mov         eax,dword ptr [ebx+0Ch]
  10009D86: 85 C0              test        eax,eax
  10009D88: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  10009D8B: 7E 64              jle         10009DF1
  10009D8D: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  10009D90: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10009D93: 8D 78 04           lea         edi,[eax+4]
  10009D96: 8B 00              mov         eax,dword ptr [eax]
  10009D98: 85 C0              test        eax,eax
  10009D9A: 89 45 F8           mov         dword ptr [ebp-8],eax
  10009D9D: 7E 1F              jle         10009DBE
  10009D9F: FF 76 1C           push        dword ptr [esi+1Ch]
  10009DA2: FF 37              push        dword ptr [edi]
  10009DA4: FF 75 08           push        dword ptr [ebp+8]
  10009DA7: E8 3D 01 00 00     call        10009EE9
  10009DAC: 83 C4 0C           add         esp,0Ch
  10009DAF: 85 C0              test        eax,eax
  10009DB1: 75 1A              jne         10009DCD
  10009DB3: FF 4D F8           dec         dword ptr [ebp-8]
  10009DB6: 83 C7 04           add         edi,4
  10009DB9: 39 45 F8           cmp         dword ptr [ebp-8],eax
  10009DBC: 7F E1              jg          10009D9F
  10009DBE: FF 4D F4           dec         dword ptr [ebp-0Ch]
  10009DC1: 83 45 08 10        add         dword ptr [ebp+8],10h
  10009DC5: 83 7D F4 00        cmp         dword ptr [ebp-0Ch],0
  10009DC9: 7F C2              jg          10009D8D
  10009DCB: EB 24              jmp         10009DF1
  10009DCD: FF 75 EC           push        dword ptr [ebp-14h]
  10009DD0: FF 75 24           push        dword ptr [ebp+24h]
  10009DD3: FF 75 20           push        dword ptr [ebp+20h]
  10009DD6: 53                 push        ebx
  10009DD7: FF 37              push        dword ptr [edi]
  10009DD9: FF 75 08           push        dword ptr [ebp+8]
  10009DDC: FF 75 18           push        dword ptr [ebp+18h]
  10009DDF: FF 75 14           push        dword ptr [ebp+14h]
  10009DE2: FF 75 10           push        dword ptr [ebp+10h]
  10009DE5: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009DE8: 56                 push        esi
  10009DE9: E8 0C 02 00 00     call        10009FFA
  10009DEE: 83 C4 2C           add         esp,2Ch
  10009DF1: 8B 7D F0           mov         edi,dword ptr [ebp-10h]
  10009DF4: FF 45 FC           inc         dword ptr [ebp-4]
  10009DF7: 83 C3 14           add         ebx,14h
  10009DFA: E9 69 FF FF FF     jmp         10009D68
  10009DFF: 80 7D 1C 00        cmp         byte ptr [ebp+1Ch],0
  10009E03: 74 0A              je          10009E0F
  10009E05: 6A 01              push        1
  10009E07: 56                 push        esi
  10009E08: E8 71 05 00 00     call        1000A37E
  10009E0D: 59                 pop         ecx
  10009E0E: 59                 pop         ecx
  10009E0F: 5F                 pop         edi
  10009E10: 5E                 pop         esi
  10009E11: 5B                 pop         ebx
  10009E12: C9                 leave
  10009E13: C3                 ret
  10009E14: 80 7D 1C 00        cmp         byte ptr [ebp+1Ch],0
  10009E18: 75 20              jne         10009E3A
  10009E1A: FF 75 24           push        dword ptr [ebp+24h]
  10009E1D: FF 75 20           push        dword ptr [ebp+20h]
  10009E20: FF 75 F0           push        dword ptr [ebp-10h]
  10009E23: FF 75 18           push        dword ptr [ebp+18h]
  10009E26: FF 75 14           push        dword ptr [ebp+14h]
  10009E29: FF 75 10           push        dword ptr [ebp+10h]
  10009E2C: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009E2F: 56                 push        esi
  10009E30: E8 0A 00 00 00     call        10009E3F
  10009E35: 83 C4 20           add         esp,20h
  10009E38: EB D5              jmp         10009E0F
  10009E3A: E9 A9 07 00 00     jmp         1000A5E8
  10009E3F: 55                 push        ebp
  10009E40: 8B EC              mov         ebp,esp
  10009E42: 51                 push        ecx
  10009E43: 51                 push        ecx
  10009E44: 56                 push        esi
  10009E45: 57                 push        edi
  10009E46: E8 96 06 00 00     call        1000A4E1
  10009E4B: 83 78 68 00        cmp         dword ptr [eax+68h],0
  10009E4F: 74 21              je          10009E72
  10009E51: FF 75 24           push        dword ptr [ebp+24h]
  10009E54: FF 75 20           push        dword ptr [ebp+20h]
  10009E57: FF 75 18           push        dword ptr [ebp+18h]
  10009E5A: FF 75 14           push        dword ptr [ebp+14h]
  10009E5D: FF 75 10           push        dword ptr [ebp+10h]
  10009E60: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009E63: FF 75 08           push        dword ptr [ebp+8]
  10009E66: E8 5F DC FF FF     call        10007ACA
  10009E6B: 83 C4 1C           add         esp,1Ch
  10009E6E: 85 C0              test        eax,eax
  10009E70: 75 73              jne         10009EE5
  10009E72: 8B 7D 1C           mov         edi,dword ptr [ebp+1Ch]
  10009E75: 8D 45 F8           lea         eax,[ebp-8]
  10009E78: 50                 push        eax
  10009E79: 8D 45 FC           lea         eax,[ebp-4]
  10009E7C: 50                 push        eax
  10009E7D: 57                 push        edi
  10009E7E: FF 75 20           push        dword ptr [ebp+20h]
  10009E81: FF 75 18           push        dword ptr [ebp+18h]
  10009E84: E8 6C DD FF FF     call        10007BF5
  10009E89: 83 C4 14           add         esp,14h
  10009E8C: 8B F0              mov         esi,eax
  10009E8E: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  10009E91: 3B 45 F8           cmp         eax,dword ptr [ebp-8]
  10009E94: 73 4F              jae         10009EE5
  10009E96: 3B 3E              cmp         edi,dword ptr [esi]
  10009E98: 7C 43              jl          10009EDD
  10009E9A: 3B 7E 04           cmp         edi,dword ptr [esi+4]
  10009E9D: 7F 3E              jg          10009EDD
  10009E9F: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  10009EA2: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  10009EA5: C1 E0 04           shl         eax,4
  10009EA8: 03 C1              add         eax,ecx
  10009EAA: 8B 48 F4           mov         ecx,dword ptr [eax-0Ch]
  10009EAD: 85 C9              test        ecx,ecx
  10009EAF: 74 06              je          10009EB7
  10009EB1: 80 79 08 00        cmp         byte ptr [ecx+8],0
  10009EB5: 75 26              jne         10009EDD
  10009EB7: 6A 01              push        1
  10009EB9: 83 C0 F0           add         eax,0FFFFFFF0h
  10009EBC: FF 75 24           push        dword ptr [ebp+24h]
  10009EBF: FF 75 20           push        dword ptr [ebp+20h]
  10009EC2: 56                 push        esi
  10009EC3: 6A 00              push        0
  10009EC5: 50                 push        eax
  10009EC6: FF 75 18           push        dword ptr [ebp+18h]
  10009EC9: FF 75 14           push        dword ptr [ebp+14h]
  10009ECC: FF 75 10           push        dword ptr [ebp+10h]
  10009ECF: FF 75 0C           push        dword ptr [ebp+0Ch]
  10009ED2: FF 75 08           push        dword ptr [ebp+8]
  10009ED5: E8 20 01 00 00     call        10009FFA
  10009EDA: 83 C4 2C           add         esp,2Ch
  10009EDD: FF 45 FC           inc         dword ptr [ebp-4]
  10009EE0: 83 C6 14           add         esi,14h
  10009EE3: EB A9              jmp         10009E8E
  10009EE5: 5F                 pop         edi
  10009EE6: 5E                 pop         esi
  10009EE7: C9                 leave
  10009EE8: C3                 ret
  10009EE9: 56                 push        esi
  10009EEA: 57                 push        edi
  10009EEB: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10009EEF: 8B 47 04           mov         eax,dword ptr [edi+4]
  10009EF2: 85 C0              test        eax,eax
  10009EF4: 74 4A              je          10009F40
  10009EF6: 80 78 08 00        cmp         byte ptr [eax+8],0
  10009EFA: 8D 50 08           lea         edx,[eax+8]
  10009EFD: 74 41              je          10009F40
  10009EFF: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10009F03: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10009F06: 3B C1              cmp         eax,ecx
  10009F08: 74 10              je          10009F1A
  10009F0A: 83 C1 08           add         ecx,8
  10009F0D: 51                 push        ecx
  10009F0E: 52                 push        edx
  10009F0F: E8 3C 0D 00 00     call        1000AC50
  10009F14: 59                 pop         ecx
  10009F15: 85 C0              test        eax,eax
  10009F17: 59                 pop         ecx
  10009F18: 75 22              jne         10009F3C
  10009F1A: F6 06 02           test        byte ptr [esi],2
  10009F1D: 74 05              je          10009F24
  10009F1F: F6 07 08           test        byte ptr [edi],8
  10009F22: 74 18              je          10009F3C
  10009F24: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10009F28: 8B 00              mov         eax,dword ptr [eax]
  10009F2A: A8 01              test        al,1
  10009F2C: 74 05              je          10009F33
  10009F2E: F6 07 01           test        byte ptr [edi],1
  10009F31: 74 09              je          10009F3C
  10009F33: A8 02              test        al,2
  10009F35: 74 09              je          10009F40
  10009F37: F6 07 02           test        byte ptr [edi],2
  10009F3A: 75 04              jne         10009F40
  10009F3C: 33 C0              xor         eax,eax
  10009F3E: EB 03              jmp         10009F43
  10009F40: 6A 01              push        1
  10009F42: 58                 pop         eax
  10009F43: 5F                 pop         edi
  10009F44: 5E                 pop         esi
  10009F45: C3                 ret
  10009F46: 55                 push        ebp
  10009F47: 8B EC              mov         ebp,esp
  10009F49: 6A FF              push        0FFFFFFFFh
  10009F4B: 68 48 A7 01 10     push        1001A748h
  10009F50: 68 30 B9 00 10     push        1000B930h
  10009F55: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10009F5B: 50                 push        eax
  10009F5C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10009F63: 83 EC 0C           sub         esp,0Ch
  10009F66: 53                 push        ebx
  10009F67: 56                 push        esi
  10009F68: 57                 push        edi
  10009F69: 89 65 E8           mov         dword ptr [ebp-18h],esp
  10009F6C: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10009F6F: 8B 73 08           mov         esi,dword ptr [ebx+8]
  10009F72: 89 75 E4           mov         dword ptr [ebp-1Ch],esi
  10009F75: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  10009F78: 3B 75 14           cmp         esi,dword ptr [ebp+14h]
  10009F7B: 74 55              je          10009FD2
  10009F7D: 83 FE FF           cmp         esi,0FFFFFFFFh
  10009F80: 7E 05              jle         10009F87
  10009F82: 3B 77 04           cmp         esi,dword ptr [edi+4]
  10009F85: 7C 05              jl          10009F8C
  10009F87: E8 BD 06 00 00     call        1000A649
  10009F8C: 83 65 FC 00        and         dword ptr [ebp-4],0
  10009F90: 8B 47 08           mov         eax,dword ptr [edi+8]
  10009F93: 8B 44 F0 04        mov         eax,dword ptr [eax+esi*8+4]
  10009F97: 85 C0              test        eax,eax
  10009F99: 74 0C              je          10009FA7
  10009F9B: 68 03 01 00 00     push        103h
  10009FA0: 53                 push        ebx
  10009FA1: 50                 push        eax
  10009FA2: E8 69 04 00 00     call        1000A410
  10009FA7: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10009FAB: EB 1A              jmp         10009FC7
  10009FAD: FF 75 EC           push        dword ptr [ebp-14h]
  10009FB0: E8 2F 00 00 00     call        10009FE4
  10009FB5: 59                 pop         ecx
  10009FB6: C3                 ret
  10009FB7: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  10009FBA: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  10009FBE: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  10009FC1: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10009FC4: 8B 75 E4           mov         esi,dword ptr [ebp-1Ch]
  10009FC7: 8B 47 08           mov         eax,dword ptr [edi+8]
  10009FCA: 8B 34 F0           mov         esi,dword ptr [eax+esi*8]
  10009FCD: 89 75 E4           mov         dword ptr [ebp-1Ch],esi
  10009FD0: EB A6              jmp         10009F78
  10009FD2: 89 73 08           mov         dword ptr [ebx+8],esi
  10009FD5: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  10009FD8: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10009FDF: 5F                 pop         edi
  10009FE0: 5E                 pop         esi
  10009FE1: 5B                 pop         ebx
  10009FE2: C9                 leave
  10009FE3: C3                 ret
  10009FE4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10009FE8: 8B 00              mov         eax,dword ptr [eax]
  10009FEA: 81 38 63 73 6D E0  cmp         dword ptr [eax],0E06D7363h
  10009FF0: 74 03              je          10009FF5
  10009FF2: 33 C0              xor         eax,eax
  10009FF4: C3                 ret
  10009FF5: E9 EE 05 00 00     jmp         1000A5E8
  10009FFA: 55                 push        ebp
  10009FFB: 8B EC              mov         ebp,esp
  10009FFD: 83 7D 20 00        cmp         dword ptr [ebp+20h],0
  1000A001: 53                 push        ebx
  1000A002: 8B 5D 1C           mov         ebx,dword ptr [ebp+1Ch]
  1000A005: 56                 push        esi
  1000A006: 57                 push        edi
  1000A007: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1000A00A: 74 10              je          1000A01C
  1000A00C: FF 75 20           push        dword ptr [ebp+20h]
  1000A00F: 53                 push        ebx
  1000A010: 57                 push        edi
  1000A011: FF 75 08           push        dword ptr [ebp+8]
  1000A014: E8 A1 01 00 00     call        1000A1BA
  1000A019: 83 C4 10           add         esp,10h
  1000A01C: 83 7D 2C 00        cmp         dword ptr [ebp+2Ch],0
  1000A020: FF 75 08           push        dword ptr [ebp+8]
  1000A023: 75 03              jne         1000A028
  1000A025: 57                 push        edi
  1000A026: EB 03              jmp         1000A02B
  1000A028: FF 75 2C           push        dword ptr [ebp+2Ch]
  1000A02B: E8 9C D9 FF FF     call        100079CC
  1000A030: 8B 75 24           mov         esi,dword ptr [ebp+24h]
  1000A033: FF 36              push        dword ptr [esi]
  1000A035: FF 75 18           push        dword ptr [ebp+18h]
  1000A038: FF 75 14           push        dword ptr [ebp+14h]
  1000A03B: 57                 push        edi
  1000A03C: E8 05 FF FF FF     call        10009F46
  1000A041: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000A044: 68 00 01 00 00     push        100h
  1000A049: FF 75 28           push        dword ptr [ebp+28h]
  1000A04C: 40                 inc         eax
  1000A04D: 89 47 08           mov         dword ptr [edi+8],eax
  1000A050: FF 73 0C           push        dword ptr [ebx+0Ch]
  1000A053: FF 75 18           push        dword ptr [ebp+18h]
  1000A056: FF 75 10           push        dword ptr [ebp+10h]
  1000A059: 57                 push        edi
  1000A05A: FF 75 08           push        dword ptr [ebp+8]
  1000A05D: E8 13 00 00 00     call        1000A075
  1000A062: 83 C4 2C           add         esp,2Ch
  1000A065: 85 C0              test        eax,eax
  1000A067: 74 07              je          1000A070
  1000A069: 57                 push        edi
  1000A06A: 50                 push        eax
  1000A06B: E8 1A D9 FF FF     call        1000798A
  1000A070: 5F                 pop         edi
  1000A071: 5E                 pop         esi
  1000A072: 5B                 pop         ebx
  1000A073: 5D                 pop         ebp
  1000A074: C3                 ret
  1000A075: 55                 push        ebp
  1000A076: 8B EC              mov         ebp,esp
  1000A078: 6A FF              push        0FFFFFFFFh
  1000A07A: 68 58 A7 01 10     push        1001A758h
  1000A07F: 68 30 B9 00 10     push        1000B930h
  1000A084: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000A08A: 50                 push        eax
  1000A08B: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000A092: 83 EC 1C           sub         esp,1Ch
  1000A095: 53                 push        ebx
  1000A096: 56                 push        esi
  1000A097: 57                 push        edi
  1000A098: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000A09B: 8B 5D 18           mov         ebx,dword ptr [ebp+18h]
  1000A09E: 89 5D D4           mov         dword ptr [ebp-2Ch],ebx
  1000A0A1: 83 65 DC 00        and         dword ptr [ebp-24h],0
  1000A0A5: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000A0A8: 8B 46 FC           mov         eax,dword ptr [esi-4]
  1000A0AB: 89 45 D8           mov         dword ptr [ebp-28h],eax
  1000A0AE: E8 2E 04 00 00     call        1000A4E1
  1000A0B3: 8B 40 6C           mov         eax,dword ptr [eax+6Ch]
  1000A0B6: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  1000A0B9: E8 23 04 00 00     call        1000A4E1
  1000A0BE: 8B 40 70           mov         eax,dword ptr [eax+70h]
  1000A0C1: 89 45 E0           mov         dword ptr [ebp-20h],eax
  1000A0C4: E8 18 04 00 00     call        1000A4E1
  1000A0C9: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000A0CC: 89 78 6C           mov         dword ptr [eax+6Ch],edi
  1000A0CF: E8 0D 04 00 00     call        1000A4E1
  1000A0D4: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000A0D7: 89 48 70           mov         dword ptr [eax+70h],ecx
  1000A0DA: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A0DE: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  1000A0E5: FF 75 20           push        dword ptr [ebp+20h]
  1000A0E8: FF 75 1C           push        dword ptr [ebp+1Ch]
  1000A0EB: 53                 push        ebx
  1000A0EC: FF 75 14           push        dword ptr [ebp+14h]
  1000A0EF: 56                 push        esi
  1000A0F0: E8 5C D9 FF FF     call        10007A51
  1000A0F5: 83 C4 14           add         esp,14h
  1000A0F8: 89 45 D4           mov         dword ptr [ebp-2Ch],eax
  1000A0FB: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A0FF: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000A103: E8 3A 00 00 00     call        1000A142
  1000A108: 8B 45 D4           mov         eax,dword ptr [ebp-2Ch]
  1000A10B: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000A10E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000A115: 5F                 pop         edi
  1000A116: 5E                 pop         esi
  1000A117: 5B                 pop         ebx
  1000A118: C9                 leave
  1000A119: C3                 ret
  1000A11A: FF 75 EC           push        dword ptr [ebp-14h]
  1000A11D: E8 6E 00 00 00     call        1000A190
  1000A122: 59                 pop         ecx
  1000A123: C3                 ret
  1000A124: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  1000A127: 83 65 D4 00        and         dword ptr [ebp-2Ch],0
  1000A12B: 6A FF              push        0FFFFFFFFh
  1000A12D: 8D 45 F0           lea         eax,[ebp-10h]
  1000A130: 50                 push        eax
  1000A131: E8 7C DB FF FF     call        10007CB2
  1000A136: 59                 pop         ecx
  1000A137: 59                 pop         ecx
  1000A138: 33 C0              xor         eax,eax
  1000A13A: EB CF              jmp         1000A10B
  1000A13C: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000A13F: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000A142: 8B 45 D8           mov         eax,dword ptr [ebp-28h]
  1000A145: 89 46 FC           mov         dword ptr [esi-4],eax
  1000A148: E8 94 03 00 00     call        1000A4E1
  1000A14D: 8B 4D E4           mov         ecx,dword ptr [ebp-1Ch]
  1000A150: 89 48 6C           mov         dword ptr [eax+6Ch],ecx
  1000A153: E8 89 03 00 00     call        1000A4E1
  1000A158: 8B 4D E0           mov         ecx,dword ptr [ebp-20h]
  1000A15B: 89 48 70           mov         dword ptr [eax+70h],ecx
  1000A15E: 81 3F 63 73 6D E0  cmp         dword ptr [edi],0E06D7363h
  1000A164: 75 29              jne         1000A18F
  1000A166: 83 7F 10 03        cmp         dword ptr [edi+10h],3
  1000A16A: 75 23              jne         1000A18F
  1000A16C: 81 7F 14 20 05 93  cmp         dword ptr [edi+14h],19930520h
            19
  1000A173: 75 1A              jne         1000A18F
  1000A175: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  1000A179: 75 14              jne         1000A18F
  1000A17B: 83 7D D4 00        cmp         dword ptr [ebp-2Ch],0
  1000A17F: 74 0E              je          1000A18F
  1000A181: E8 94 DB FF FF     call        10007D1A
  1000A186: 50                 push        eax
  1000A187: 57                 push        edi
  1000A188: E8 F1 01 00 00     call        1000A37E
  1000A18D: 59                 pop         ecx
  1000A18E: 59                 pop         ecx
  1000A18F: C3                 ret
  1000A190: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A194: 8B 00              mov         eax,dword ptr [eax]
  1000A196: 81 38 63 73 6D E0  cmp         dword ptr [eax],0E06D7363h
  1000A19C: 75 19              jne         1000A1B7
  1000A19E: 83 78 10 03        cmp         dword ptr [eax+10h],3
  1000A1A2: 75 13              jne         1000A1B7
  1000A1A4: 81 78 14 20 05 93  cmp         dword ptr [eax+14h],19930520h
            19
  1000A1AB: 75 0A              jne         1000A1B7
  1000A1AD: 83 78 1C 00        cmp         dword ptr [eax+1Ch],0
  1000A1B1: 75 04              jne         1000A1B7
  1000A1B3: 6A 01              push        1
  1000A1B5: 58                 pop         eax
  1000A1B6: C3                 ret
  1000A1B7: 33 C0              xor         eax,eax
  1000A1B9: C3                 ret
  1000A1BA: 55                 push        ebp
  1000A1BB: 8B EC              mov         ebp,esp
  1000A1BD: 6A FF              push        0FFFFFFFFh
  1000A1BF: 68 70 A7 01 10     push        1001A770h
  1000A1C4: 68 30 B9 00 10     push        1000B930h
  1000A1C9: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000A1CF: 50                 push        eax
  1000A1D0: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000A1D7: 83 EC 0C           sub         esp,0Ch
  1000A1DA: 53                 push        ebx
  1000A1DB: 56                 push        esi
  1000A1DC: 57                 push        edi
  1000A1DD: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000A1E0: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000A1E3: 8B 41 04           mov         eax,dword ptr [ecx+4]
  1000A1E6: 85 C0              test        eax,eax
  1000A1E8: 0F 84 75 01 00 00  je          1000A363
  1000A1EE: 80 78 08 00        cmp         byte ptr [eax+8],0
  1000A1F2: 0F 84 6B 01 00 00  je          1000A363
  1000A1F8: 8B 41 08           mov         eax,dword ptr [ecx+8]
  1000A1FB: 85 C0              test        eax,eax
  1000A1FD: 0F 84 60 01 00 00  je          1000A363
  1000A203: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  1000A206: 8D 7C 10 0C        lea         edi,[eax+edx+0Ch]
  1000A20A: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A20E: F6 01 08           test        byte ptr [ecx],8
  1000A211: 74 44              je          1000A257
  1000A213: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1000A216: 6A 01              push        1
  1000A218: FF 76 18           push        dword ptr [esi+18h]
  1000A21B: E8 B0 44 00 00     call        1000E6D0
  1000A220: 59                 pop         ecx
  1000A221: 59                 pop         ecx
  1000A222: 85 C0              test        eax,eax
  1000A224: 0F 84 30 01 00 00  je          1000A35A
  1000A22A: 6A 01              push        1
  1000A22C: 57                 push        edi
  1000A22D: E8 BA 44 00 00     call        1000E6EC
  1000A232: 59                 pop         ecx
  1000A233: 59                 pop         ecx
  1000A234: 85 C0              test        eax,eax
  1000A236: 0F 84 1E 01 00 00  je          1000A35A
  1000A23C: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1000A23F: 89 07              mov         dword ptr [edi],eax
  1000A241: 8B 4D 14           mov         ecx,dword ptr [ebp+14h]
  1000A244: 83 C1 08           add         ecx,8
  1000A247: 51                 push        ecx
  1000A248: 50                 push        eax
  1000A249: E8 97 01 00 00     call        1000A3E5
  1000A24E: 59                 pop         ecx
  1000A24F: 59                 pop         ecx
  1000A250: 89 07              mov         dword ptr [edi],eax
  1000A252: E9 08 01 00 00     jmp         1000A35F
  1000A257: 8B 75 14           mov         esi,dword ptr [ebp+14h]
  1000A25A: F6 06 01           test        byte ptr [esi],1
  1000A25D: 74 52              je          1000A2B1
  1000A25F: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000A262: 6A 01              push        1
  1000A264: FF 73 18           push        dword ptr [ebx+18h]
  1000A267: E8 64 44 00 00     call        1000E6D0
  1000A26C: 59                 pop         ecx
  1000A26D: 59                 pop         ecx
  1000A26E: 85 C0              test        eax,eax
  1000A270: 0F 84 E4 00 00 00  je          1000A35A
  1000A276: 6A 01              push        1
  1000A278: 57                 push        edi
  1000A279: E8 6E 44 00 00     call        1000E6EC
  1000A27E: 59                 pop         ecx
  1000A27F: 59                 pop         ecx
  1000A280: 85 C0              test        eax,eax
  1000A282: 0F 84 D2 00 00 00  je          1000A35A
  1000A288: FF 76 14           push        dword ptr [esi+14h]
  1000A28B: FF 73 18           push        dword ptr [ebx+18h]
  1000A28E: 57                 push        edi
  1000A28F: E8 7C E9 FF FF     call        10008C10
  1000A294: 83 C4 0C           add         esp,0Ch
  1000A297: 83 7E 14 04        cmp         dword ptr [esi+14h],4
  1000A29B: 0F 85 BE 00 00 00  jne         1000A35F
  1000A2A1: 8B 07              mov         eax,dword ptr [edi]
  1000A2A3: 85 C0              test        eax,eax
  1000A2A5: 0F 84 B4 00 00 00  je          1000A35F
  1000A2AB: 83 C6 08           add         esi,8
  1000A2AE: 56                 push        esi
  1000A2AF: EB 97              jmp         1000A248
  1000A2B1: 83 7E 18 00        cmp         dword ptr [esi+18h],0
  1000A2B5: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000A2B8: 6A 01              push        1
  1000A2BA: FF 73 18           push        dword ptr [ebx+18h]
  1000A2BD: 75 3A              jne         1000A2F9
  1000A2BF: E8 0C 44 00 00     call        1000E6D0
  1000A2C4: 59                 pop         ecx
  1000A2C5: 59                 pop         ecx
  1000A2C6: 85 C0              test        eax,eax
  1000A2C8: 0F 84 8C 00 00 00  je          1000A35A
  1000A2CE: 6A 01              push        1
  1000A2D0: 57                 push        edi
  1000A2D1: E8 16 44 00 00     call        1000E6EC
  1000A2D6: 59                 pop         ecx
  1000A2D7: 59                 pop         ecx
  1000A2D8: 85 C0              test        eax,eax
  1000A2DA: 74 7E              je          1000A35A
  1000A2DC: FF 76 14           push        dword ptr [esi+14h]
  1000A2DF: 83 C6 08           add         esi,8
  1000A2E2: 56                 push        esi
  1000A2E3: FF 73 18           push        dword ptr [ebx+18h]
  1000A2E6: E8 FA 00 00 00     call        1000A3E5
  1000A2EB: 59                 pop         ecx
  1000A2EC: 59                 pop         ecx
  1000A2ED: 50                 push        eax
  1000A2EE: 57                 push        edi
  1000A2EF: E8 1C E9 FF FF     call        10008C10
  1000A2F4: 83 C4 0C           add         esp,0Ch
  1000A2F7: EB 66              jmp         1000A35F
  1000A2F9: E8 D2 43 00 00     call        1000E6D0
  1000A2FE: 59                 pop         ecx
  1000A2FF: 59                 pop         ecx
  1000A300: 85 C0              test        eax,eax
  1000A302: 74 56              je          1000A35A
  1000A304: 6A 01              push        1
  1000A306: 57                 push        edi
  1000A307: E8 E0 43 00 00     call        1000E6EC
  1000A30C: 59                 pop         ecx
  1000A30D: 59                 pop         ecx
  1000A30E: 85 C0              test        eax,eax
  1000A310: 74 48              je          1000A35A
  1000A312: FF 76 18           push        dword ptr [esi+18h]
  1000A315: E8 EE 43 00 00     call        1000E708
  1000A31A: 59                 pop         ecx
  1000A31B: 85 C0              test        eax,eax
  1000A31D: 74 3B              je          1000A35A
  1000A31F: F6 06 04           test        byte ptr [esi],4
  1000A322: 74 1C              je          1000A340
  1000A324: 6A 01              push        1
  1000A326: 8D 46 08           lea         eax,[esi+8]
  1000A329: 50                 push        eax
  1000A32A: FF 73 18           push        dword ptr [ebx+18h]
  1000A32D: E8 B3 00 00 00     call        1000A3E5
  1000A332: 59                 pop         ecx
  1000A333: 59                 pop         ecx
  1000A334: 50                 push        eax
  1000A335: FF 76 18           push        dword ptr [esi+18h]
  1000A338: 57                 push        edi
  1000A339: E8 87 D6 FF FF     call        100079C5
  1000A33E: EB 1F              jmp         1000A35F
  1000A340: 8D 46 08           lea         eax,[esi+8]
  1000A343: 50                 push        eax
  1000A344: FF 73 18           push        dword ptr [ebx+18h]
  1000A347: E8 99 00 00 00     call        1000A3E5
  1000A34C: 59                 pop         ecx
  1000A34D: 59                 pop         ecx
  1000A34E: 50                 push        eax
  1000A34F: FF 76 18           push        dword ptr [esi+18h]
  1000A352: 57                 push        edi
  1000A353: E8 66 D6 FF FF     call        100079BE
  1000A358: EB 05              jmp         1000A35F
  1000A35A: E8 EA 02 00 00     call        1000A649
  1000A35F: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000A363: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000A366: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000A36D: 5F                 pop         edi
  1000A36E: 5E                 pop         esi
  1000A36F: 5B                 pop         ebx
  1000A370: C9                 leave
  1000A371: C3                 ret
  1000A372: 6A 01              push        1
  1000A374: 58                 pop         eax
  1000A375: C3                 ret
  1000A376: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  1000A379: E9 6A 02 00 00     jmp         1000A5E8
  1000A37E: 55                 push        ebp
  1000A37F: 8B EC              mov         ebp,esp
  1000A381: 6A FF              push        0FFFFFFFFh
  1000A383: 68 80 A7 01 10     push        1001A780h
  1000A388: 68 30 B9 00 10     push        1000B930h
  1000A38D: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000A393: 50                 push        eax
  1000A394: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000A39B: 51                 push        ecx
  1000A39C: 51                 push        ecx
  1000A39D: 53                 push        ebx
  1000A39E: 56                 push        esi
  1000A39F: 57                 push        edi
  1000A3A0: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000A3A3: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000A3A6: 85 C0              test        eax,eax
  1000A3A8: 74 1B              je          1000A3C5
  1000A3AA: 8B 48 1C           mov         ecx,dword ptr [eax+1Ch]
  1000A3AD: 8B 49 04           mov         ecx,dword ptr [ecx+4]
  1000A3B0: 85 C9              test        ecx,ecx
  1000A3B2: 74 11              je          1000A3C5
  1000A3B4: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A3B8: 51                 push        ecx
  1000A3B9: FF 70 18           push        dword ptr [eax+18h]
  1000A3BC: E8 FD D5 FF FF     call        100079BE
  1000A3C1: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000A3C5: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000A3C8: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000A3CF: 5F                 pop         edi
  1000A3D0: 5E                 pop         esi
  1000A3D1: 5B                 pop         ebx
  1000A3D2: C9                 leave
  1000A3D3: C3                 ret
  1000A3D4: 33 C0              xor         eax,eax
  1000A3D6: 38 45 0C           cmp         byte ptr [ebp+0Ch],al
  1000A3D9: 0F 95 C0           setne       al
  1000A3DC: C3                 ret
  1000A3DD: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  1000A3E0: E9 03 02 00 00     jmp         1000A5E8
  1000A3E5: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000A3E9: 56                 push        esi
  1000A3EA: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000A3EE: 8B 01              mov         eax,dword ptr [ecx]
  1000A3F0: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1000A3F3: 03 C6              add         eax,esi
  1000A3F5: 85 D2              test        edx,edx
  1000A3F7: 7C 0D              jl          1000A406
  1000A3F9: 8B 34 32           mov         esi,dword ptr [edx+esi]
  1000A3FC: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  1000A3FF: 8B 0C 0E           mov         ecx,dword ptr [esi+ecx]
  1000A402: 03 CA              add         ecx,edx
  1000A404: 03 C1              add         eax,ecx
  1000A406: 5E                 pop         esi
  1000A407: C3                 ret
  1000A408: CC                 int         3
  1000A409: CC                 int         3
  1000A40A: CC                 int         3
  1000A40B: CC                 int         3
  1000A40C: CC                 int         3
  1000A40D: CC                 int         3
  1000A40E: CC                 int         3
  1000A40F: CC                 int         3
  1000A410: 55                 push        ebp
  1000A411: 8B EC              mov         ebp,esp
  1000A413: 83 EC 04           sub         esp,4
  1000A416: 53                 push        ebx
  1000A417: 51                 push        ecx
  1000A418: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000A41B: 83 C0 0C           add         eax,0Ch
  1000A41E: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000A421: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000A424: 55                 push        ebp
  1000A425: FF 75 10           push        dword ptr [ebp+10h]
  1000A428: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000A42B: 8B 6D FC           mov         ebp,dword ptr [ebp-4]
  1000A42E: E8 0A D9 FF FF     call        10007D3D
  1000A433: 56                 push        esi
  1000A434: 57                 push        edi
  1000A435: FF D0              call        eax
  1000A437: 5F                 pop         edi
  1000A438: 5E                 pop         esi
  1000A439: 8B DD              mov         ebx,ebp
  1000A43B: 5D                 pop         ebp
  1000A43C: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000A43F: 55                 push        ebp
  1000A440: 8B EB              mov         ebp,ebx
  1000A442: 81 F9 00 01 00 00  cmp         ecx,100h
  1000A448: 75 05              jne         1000A44F
  1000A44A: B9 02 00 00 00     mov         ecx,2
  1000A44F: 51                 push        ecx
  1000A450: E8 E8 D8 FF FF     call        10007D3D
  1000A455: 5D                 pop         ebp
  1000A456: 59                 pop         ecx
  1000A457: 5B                 pop         ebx
  1000A458: C9                 leave
  1000A459: C2 0C 00           ret         0Ch
  1000A45C: 56                 push        esi
  1000A45D: E8 DC 06 00 00     call        1000AB3E
  1000A462: FF 15 90 91 01 10  call        dword ptr ds:[10019190h]    ; KERNEL32.dll!TlsAlloc
  1000A468: 83 F8 FF           cmp         eax,0FFFFFFFFh
  1000A46B: A3 B0 EC 01 10     mov         dword ptr ds:[1001ECB0h],eax
  1000A470: 74 3A              je          1000A4AC
  1000A472: 6A 74              push        74h
  1000A474: 6A 01              push        1
  1000A476: E8 15 3A 00 00     call        1000DE90
  1000A47B: 8B F0              mov         esi,eax
  1000A47D: 59                 pop         ecx
  1000A47E: 85 F6              test        esi,esi
  1000A480: 59                 pop         ecx
  1000A481: 74 29              je          1000A4AC
  1000A483: 56                 push        esi
  1000A484: FF 35 B0 EC 01 10  push        dword ptr ds:[1001ECB0h]
  1000A48A: FF 15 C4 90 01 10  call        dword ptr ds:[100190C4h]    ; KERNEL32.dll!TlsSetValue
  1000A490: 85 C0              test        eax,eax
  1000A492: 74 18              je          1000A4AC
  1000A494: 56                 push        esi
  1000A495: E8 34 00 00 00     call        1000A4CE
  1000A49A: 59                 pop         ecx
  1000A49B: FF 15 B0 91 01 10  call        dword ptr ds:[100191B0h]    ; KERNEL32.dll!GetCurrentThreadId
  1000A4A1: 83 4E 04 FF        or          dword ptr [esi+4],0FFFFFFFFh
  1000A4A5: 6A 01              push        1
  1000A4A7: 89 06              mov         dword ptr [esi],eax
  1000A4A9: 58                 pop         eax
  1000A4AA: 5E                 pop         esi
  1000A4AB: C3                 ret
  1000A4AC: 33 C0              xor         eax,eax
  1000A4AE: 5E                 pop         esi
  1000A4AF: C3                 ret
  1000A4B0: E8 B2 06 00 00     call        1000AB67
  1000A4B5: A1 B0 EC 01 10     mov         eax,dword ptr ds:[1001ECB0h]
  1000A4BA: 83 F8 FF           cmp         eax,0FFFFFFFFh
  1000A4BD: 74 0E              je          1000A4CD
  1000A4BF: 50                 push        eax
  1000A4C0: FF 15 74 91 01 10  call        dword ptr ds:[10019174h]    ; KERNEL32.dll!TlsFree
  1000A4C6: 83 0D B0 EC 01 10  or          dword ptr ds:[1001ECB0h],0FFFFFFFFh
            FF
  1000A4CD: C3                 ret
  1000A4CE: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A4D2: C7 40 50 A0 10 02  mov         dword ptr [eax+50h],100210A0h
            10
  1000A4D9: C7 40 14 01 00 00  mov         dword ptr [eax+14h],1
            00
  1000A4E0: C3                 ret
  1000A4E1: 56                 push        esi
  1000A4E2: 57                 push        edi
  1000A4E3: FF 15 28 91 01 10  call        dword ptr ds:[10019128h]    ; KERNEL32.dll!GetLastError
  1000A4E9: FF 35 B0 EC 01 10  push        dword ptr ds:[1001ECB0h]
  1000A4EF: 8B F8              mov         edi,eax
  1000A4F1: FF 15 6C 91 01 10  call        dword ptr ds:[1001916Ch]    ; KERNEL32.dll!TlsGetValue
  1000A4F7: 8B F0              mov         esi,eax
  1000A4F9: 85 F6              test        esi,esi
  1000A4FB: 75 3F              jne         1000A53C
  1000A4FD: 6A 74              push        74h
  1000A4FF: 6A 01              push        1
  1000A501: E8 8A 39 00 00     call        1000DE90
  1000A506: 8B F0              mov         esi,eax
  1000A508: 59                 pop         ecx
  1000A509: 85 F6              test        esi,esi
  1000A50B: 59                 pop         ecx
  1000A50C: 74 26              je          1000A534
  1000A50E: 56                 push        esi
  1000A50F: FF 35 B0 EC 01 10  push        dword ptr ds:[1001ECB0h]
  1000A515: FF 15 C4 90 01 10  call        dword ptr ds:[100190C4h]    ; KERNEL32.dll!TlsSetValue
  1000A51B: 85 C0              test        eax,eax
  1000A51D: 74 15              je          1000A534
  1000A51F: 56                 push        esi
  1000A520: E8 A9 FF FF FF     call        1000A4CE
  1000A525: 59                 pop         ecx
  1000A526: FF 15 B0 91 01 10  call        dword ptr ds:[100191B0h]    ; KERNEL32.dll!GetCurrentThreadId
  1000A52C: 83 4E 04 FF        or          dword ptr [esi+4],0FFFFFFFFh
  1000A530: 89 06              mov         dword ptr [esi],eax
  1000A532: EB 08              jmp         1000A53C
  1000A534: 6A 10              push        10h
  1000A536: E8 F5 DF FF FF     call        10008530
  1000A53B: 59                 pop         ecx
  1000A53C: 57                 push        edi
  1000A53D: FF 15 54 91 01 10  call        dword ptr ds:[10019154h]    ; KERNEL32.dll!SetLastError
  1000A543: 8B C6              mov         eax,esi
  1000A545: 5F                 pop         edi
  1000A546: 5E                 pop         esi
  1000A547: C3                 ret
  1000A548: A1 B0 EC 01 10     mov         eax,dword ptr ds:[1001ECB0h]
  1000A54D: 83 F8 FF           cmp         eax,0FFFFFFFFh
  1000A550: 0F 84 91 00 00 00  je          1000A5E7
  1000A556: 56                 push        esi
  1000A557: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000A55B: 85 F6              test        esi,esi
  1000A55D: 75 0D              jne         1000A56C
  1000A55F: 50                 push        eax
  1000A560: FF 15 6C 91 01 10  call        dword ptr ds:[1001916Ch]    ; KERNEL32.dll!TlsGetValue
  1000A566: 8B F0              mov         esi,eax
  1000A568: 85 F6              test        esi,esi
  1000A56A: 74 6C              je          1000A5D8
  1000A56C: 8B 46 24           mov         eax,dword ptr [esi+24h]
  1000A56F: 85 C0              test        eax,eax
  1000A571: 74 07              je          1000A57A
  1000A573: 50                 push        eax
  1000A574: E8 24 E1 FF FF     call        1000869D
  1000A579: 59                 pop         ecx
  1000A57A: 8B 46 28           mov         eax,dword ptr [esi+28h]
  1000A57D: 85 C0              test        eax,eax
  1000A57F: 74 07              je          1000A588
  1000A581: 50                 push        eax
  1000A582: E8 16 E1 FF FF     call        1000869D
  1000A587: 59                 pop         ecx
  1000A588: 8B 46 30           mov         eax,dword ptr [esi+30h]
  1000A58B: 85 C0              test        eax,eax
  1000A58D: 74 07              je          1000A596
  1000A58F: 50                 push        eax
  1000A590: E8 08 E1 FF FF     call        1000869D
  1000A595: 59                 pop         ecx
  1000A596: 8B 46 38           mov         eax,dword ptr [esi+38h]
  1000A599: 85 C0              test        eax,eax
  1000A59B: 74 07              je          1000A5A4
  1000A59D: 50                 push        eax
  1000A59E: E8 FA E0 FF FF     call        1000869D
  1000A5A3: 59                 pop         ecx
  1000A5A4: 8B 46 40           mov         eax,dword ptr [esi+40h]
  1000A5A7: 85 C0              test        eax,eax
  1000A5A9: 74 07              je          1000A5B2
  1000A5AB: 50                 push        eax
  1000A5AC: E8 EC E0 FF FF     call        1000869D
  1000A5B1: 59                 pop         ecx
  1000A5B2: 8B 46 44           mov         eax,dword ptr [esi+44h]
  1000A5B5: 85 C0              test        eax,eax
  1000A5B7: 74 07              je          1000A5C0
  1000A5B9: 50                 push        eax
  1000A5BA: E8 DE E0 FF FF     call        1000869D
  1000A5BF: 59                 pop         ecx
  1000A5C0: 8B 46 50           mov         eax,dword ptr [esi+50h]
  1000A5C3: 3D A0 10 02 10     cmp         eax,100210A0h
  1000A5C8: 74 07              je          1000A5D1
  1000A5CA: 50                 push        eax
  1000A5CB: E8 CD E0 FF FF     call        1000869D
  1000A5D0: 59                 pop         ecx
  1000A5D1: 56                 push        esi
  1000A5D2: E8 C6 E0 FF FF     call        1000869D
  1000A5D7: 59                 pop         ecx
  1000A5D8: 6A 00              push        0
  1000A5DA: FF 35 B0 EC 01 10  push        dword ptr ds:[1001ECB0h]
  1000A5E0: FF 15 C4 90 01 10  call        dword ptr ds:[100190C4h]    ; KERNEL32.dll!TlsSetValue
  1000A5E6: 5E                 pop         esi
  1000A5E7: C3                 ret
  1000A5E8: 55                 push        ebp
  1000A5E9: 8B EC              mov         ebp,esp
  1000A5EB: 6A FF              push        0FFFFFFFFh
  1000A5ED: 68 90 A7 01 10     push        1001A790h
  1000A5F2: 68 30 B9 00 10     push        1000B930h
  1000A5F7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000A5FD: 50                 push        eax
  1000A5FE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000A605: 51                 push        ecx
  1000A606: 51                 push        ecx
  1000A607: 53                 push        ebx
  1000A608: 56                 push        esi
  1000A609: 57                 push        edi
  1000A60A: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000A60D: 33 F6              xor         esi,esi
  1000A60F: 89 75 FC           mov         dword ptr [ebp-4],esi
  1000A612: E8 CA FE FF FF     call        1000A4E1
  1000A617: 39 70 60           cmp         dword ptr [eax+60h],esi
  1000A61A: 74 1F              je          1000A63B
  1000A61C: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  1000A623: E8 B9 FE FF FF     call        1000A4E1
  1000A628: FF 50 60           call        dword ptr [eax+60h]
  1000A62B: 89 75 FC           mov         dword ptr [ebp-4],esi
  1000A62E: EB 0B              jmp         1000A63B
  1000A630: 6A 01              push        1
  1000A632: 58                 pop         eax
  1000A633: C3                 ret
  1000A634: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  1000A637: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A63B: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000A63F: E8 00 00 00 00     call        1000A644
  1000A644: E9 D7 40 00 00     jmp         1000E720
  1000A649: 55                 push        ebp
  1000A64A: 8B EC              mov         ebp,esp
  1000A64C: 6A FF              push        0FFFFFFFFh
  1000A64E: 68 A8 A7 01 10     push        1001A7A8h
  1000A653: 68 30 B9 00 10     push        1000B930h
  1000A658: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000A65E: 50                 push        eax
  1000A65F: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000A666: 51                 push        ecx
  1000A667: 51                 push        ecx
  1000A668: 53                 push        ebx
  1000A669: 56                 push        esi
  1000A66A: 57                 push        edi
  1000A66B: 89 65 E8           mov         dword ptr [ebp-18h],esp
  1000A66E: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A672: A1 B4 EC 01 10     mov         eax,dword ptr ds:[1001ECB4h]
  1000A677: 85 C0              test        eax,eax
  1000A679: 74 16              je          1000A691
  1000A67B: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  1000A682: FF D0              call        eax
  1000A684: EB 07              jmp         1000A68D
  1000A686: 6A 01              push        1
  1000A688: 58                 pop         eax
  1000A689: C3                 ret
  1000A68A: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  1000A68D: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000A691: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000A695: E8 00 00 00 00     call        1000A69A
  1000A69A: E9 49 FF FF FF     jmp         1000A5E8
  1000A69F: 68 00 00 03 00     push        30000h
  1000A6A4: 68 00 00 01 00     push        10000h
  1000A6A9: E8 BE 40 00 00     call        1000E76C
  1000A6AE: 59                 pop         ecx
  1000A6AF: 59                 pop         ecx
  1000A6B0: C3                 ret
  1000A6B1: 55                 push        ebp
  1000A6B2: 8B EC              mov         ebp,esp
  1000A6B4: 83 EC 18           sub         esp,18h
  1000A6B7: DD 05 D0 A7 01 10  fld         qword ptr ds:[1001A7D0h]
  1000A6BD: DD 5D F8           fstp        qword ptr [ebp-8]
  1000A6C0: DD 05 C8 A7 01 10  fld         qword ptr ds:[1001A7C8h]
  1000A6C6: DD 5D F0           fstp        qword ptr [ebp-10h]
  1000A6C9: DD 45 F0           fld         qword ptr [ebp-10h]
  1000A6CC: DC 75 F8           fdiv        qword ptr [ebp-8]
  1000A6CF: DC 4D F8           fmul        qword ptr [ebp-8]
  1000A6D2: DC 6D F0           fsubr       qword ptr [ebp-10h]
  1000A6D5: DD 5D E8           fstp        qword ptr [ebp-18h]
  1000A6D8: DD 45 E8           fld         qword ptr [ebp-18h]
  1000A6DB: DC 1D C0 A7 01 10  fcomp       qword ptr ds:[1001A7C0h]
  1000A6E1: DF E0              fnstsw      ax
  1000A6E3: 9E                 sahf
  1000A6E4: 76 05              jbe         1000A6EB
  1000A6E6: 6A 01              push        1
  1000A6E8: 58                 pop         eax
  1000A6E9: C9                 leave
  1000A6EA: C3                 ret
  1000A6EB: 33 C0              xor         eax,eax
  1000A6ED: C9                 leave
  1000A6EE: C3                 ret
  1000A6EF: 68 F4 A7 01 10     push        1001A7F4h    ; "KERNEL32"
  1000A6F4: FF 15 48 91 01 10  call        dword ptr ds:[10019148h]    ; KERNEL32.dll!GetModuleHandleA
  1000A6FA: 85 C0              test        eax,eax
  1000A6FC: 74 15              je          1000A713
  1000A6FE: 68 D8 A7 01 10     push        1001A7D8h    ; "IsProcessorFeaturePresent"
  1000A703: 50                 push        eax
  1000A704: FF 15 8C 91 01 10  call        dword ptr ds:[1001918Ch]    ; KERNEL32.dll!GetProcAddress
  1000A70A: 85 C0              test        eax,eax
  1000A70C: 74 05              je          1000A713
  1000A70E: 6A 00              push        0
  1000A710: FF D0              call        eax
  1000A712: C3                 ret
  1000A713: E9 99 FF FF FF     jmp         1000A6B1
  1000A718: 56                 push        esi
  1000A719: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000A71D: 0F BE 06           movsx       eax,byte ptr [esi]
  1000A720: 50                 push        eax
  1000A721: E8 77 41 00 00     call        1000E89D
  1000A726: 83 F8 65           cmp         eax,65h
  1000A729: 59                 pop         ecx
  1000A72A: 74 2C              je          1000A758
  1000A72C: 46                 inc         esi
  1000A72D: 83 3D 8C 10 02 10  cmp         dword ptr ds:[1002108Ch],1
            01
  1000A734: 7E 0F              jle         1000A745
  1000A736: 0F BE 06           movsx       eax,byte ptr [esi]
  1000A739: 6A 04              push        4
  1000A73B: 50                 push        eax
  1000A73C: E8 96 34 00 00     call        1000DBD7
  1000A741: 59                 pop         ecx
  1000A742: 59                 pop         ecx
  1000A743: EB 0F              jmp         1000A754
  1000A745: 0F BE 06           movsx       eax,byte ptr [esi]
  1000A748: 8B 0D 80 0E 02 10  mov         ecx,dword ptr ds:[10020E80h]
  1000A74E: 8A 04 41           mov         al,byte ptr [ecx+eax*2]
  1000A751: 83 E0 04           and         eax,4
  1000A754: 85 C0              test        eax,eax
  1000A756: 75 D4              jne         1000A72C
  1000A758: 8A 0D 90 10 02 10  mov         cl,byte ptr ds:[10021090h]
  1000A75E: 8A 06              mov         al,byte ptr [esi]
  1000A760: 88 0E              mov         byte ptr [esi],cl
  1000A762: 46                 inc         esi
  1000A763: 8A 0E              mov         cl,byte ptr [esi]
  1000A765: 88 06              mov         byte ptr [esi],al
  1000A767: 8A C1              mov         al,cl
  1000A769: 8A 0E              mov         cl,byte ptr [esi]
  1000A76B: 46                 inc         esi
  1000A76C: 84 C9              test        cl,cl
  1000A76E: 75 F3              jne         1000A763
  1000A770: 5E                 pop         esi
  1000A771: C3                 ret
  1000A772: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A776: 8A 15 90 10 02 10  mov         dl,byte ptr ds:[10021090h]
  1000A77C: 8A 08              mov         cl,byte ptr [eax]
  1000A77E: 84 C9              test        cl,cl
  1000A780: 74 0C              je          1000A78E
  1000A782: 3A CA              cmp         cl,dl
  1000A784: 74 08              je          1000A78E
  1000A786: 8A 48 01           mov         cl,byte ptr [eax+1]
  1000A789: 40                 inc         eax
  1000A78A: 84 C9              test        cl,cl
  1000A78C: 75 F4              jne         1000A782
  1000A78E: 8A 08              mov         cl,byte ptr [eax]
  1000A790: 40                 inc         eax
  1000A791: 84 C9              test        cl,cl
  1000A793: 74 2A              je          1000A7BF
  1000A795: 8A 08              mov         cl,byte ptr [eax]
  1000A797: 84 C9              test        cl,cl
  1000A799: 74 0D              je          1000A7A8
  1000A79B: 80 F9 65           cmp         cl,65h
  1000A79E: 74 08              je          1000A7A8
  1000A7A0: 80 F9 45           cmp         cl,45h
  1000A7A3: 74 03              je          1000A7A8
  1000A7A5: 40                 inc         eax
  1000A7A6: EB ED              jmp         1000A795
  1000A7A8: 8B C8              mov         ecx,eax
  1000A7AA: 48                 dec         eax
  1000A7AB: 80 38 30           cmp         byte ptr [eax],30h
  1000A7AE: 74 FA              je          1000A7AA
  1000A7B0: 38 10              cmp         byte ptr [eax],dl
  1000A7B2: 75 01              jne         1000A7B5
  1000A7B4: 48                 dec         eax
  1000A7B5: 8A 11              mov         dl,byte ptr [ecx]
  1000A7B7: 40                 inc         eax
  1000A7B8: 41                 inc         ecx
  1000A7B9: 84 D2              test        dl,dl
  1000A7BB: 88 10              mov         byte ptr [eax],dl
  1000A7BD: 75 F6              jne         1000A7B5
  1000A7BF: C3                 ret
  1000A7C0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A7C4: DD 00              fld         qword ptr [eax]
  1000A7C6: DC 1D 00 A8 01 10  fcomp       qword ptr ds:[1001A800h]
  1000A7CC: DF E0              fnstsw      ax
  1000A7CE: 9E                 sahf
  1000A7CF: 72 04              jb          1000A7D5
  1000A7D1: 6A 01              push        1
  1000A7D3: 58                 pop         eax
  1000A7D4: C3                 ret
  1000A7D5: 33 C0              xor         eax,eax
  1000A7D7: C3                 ret
  1000A7D8: 55                 push        ebp
  1000A7D9: 8B EC              mov         ebp,esp
  1000A7DB: 51                 push        ecx
  1000A7DC: 51                 push        ecx
  1000A7DD: 83 7D 08 00        cmp         dword ptr [ebp+8],0
  1000A7E1: FF 75 10           push        dword ptr [ebp+10h]
  1000A7E4: 74 1B              je          1000A801
  1000A7E6: 8D 45 F8           lea         eax,[ebp-8]
  1000A7E9: 50                 push        eax
  1000A7EA: E8 7A 45 00 00     call        1000ED69
  1000A7EF: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000A7F2: 59                 pop         ecx
  1000A7F3: 59                 pop         ecx
  1000A7F4: 8B 4D F8           mov         ecx,dword ptr [ebp-8]
  1000A7F7: 89 08              mov         dword ptr [eax],ecx
  1000A7F9: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000A7FC: 89 48 04           mov         dword ptr [eax+4],ecx
  1000A7FF: C9                 leave
  1000A800: C3                 ret
  1000A801: 8D 45 10           lea         eax,[ebp+10h]
  1000A804: 50                 push        eax
  1000A805: E8 8C 45 00 00     call        1000ED96
  1000A80A: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000A80D: 59                 pop         ecx
  1000A80E: 59                 pop         ecx
  1000A80F: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000A812: 89 08              mov         dword ptr [eax],ecx
  1000A814: C9                 leave
  1000A815: C3                 ret
  1000A816: 55                 push        ebp
  1000A817: 8B EC              mov         ebp,esp
  1000A819: 83 EC 28           sub         esp,28h
  1000A81C: 8D 45 D8           lea         eax,[ebp-28h]
  1000A81F: 56                 push        esi
  1000A820: 50                 push        eax
  1000A821: 8D 45 F0           lea         eax,[ebp-10h]
  1000A824: 50                 push        eax
  1000A825: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000A828: 51                 push        ecx
  1000A829: 51                 push        ecx
  1000A82A: DD 00              fld         qword ptr [eax]
  1000A82C: DD 1C 24           fstp        qword ptr [esp]
  1000A82F: E8 06 46 00 00     call        1000EE3A
  1000A834: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1000A837: 8D 45 F0           lea         eax,[ebp-10h]
  1000A83A: 50                 push        eax
  1000A83B: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  1000A83E: 8D 46 01           lea         eax,[esi+1]
  1000A841: 50                 push        eax
  1000A842: 33 C0              xor         eax,eax
  1000A844: 83 7D F0 2D        cmp         dword ptr [ebp-10h],2Dh
  1000A848: 0F 94 C0           sete        al
  1000A84B: 33 C9              xor         ecx,ecx
  1000A84D: 85 F6              test        esi,esi
  1000A84F: 0F 9F C1           setg        cl
  1000A852: 03 D0              add         edx,eax
  1000A854: 03 CA              add         ecx,edx
  1000A856: 51                 push        ecx
  1000A857: E8 67 45 00 00     call        1000EDC3
  1000A85C: 8D 45 F0           lea         eax,[ebp-10h]
  1000A85F: 6A 00              push        0
  1000A861: 50                 push        eax
  1000A862: FF 75 14           push        dword ptr [ebp+14h]
  1000A865: 56                 push        esi
  1000A866: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000A869: E8 09 00 00 00     call        1000A877
  1000A86E: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000A871: 83 C4 30           add         esp,30h
  1000A874: 5E                 pop         esi
  1000A875: C9                 leave
  1000A876: C3                 ret
  1000A877: 55                 push        ebp
  1000A878: 8B EC              mov         ebp,esp
  1000A87A: 53                 push        ebx
  1000A87B: 33 DB              xor         ebx,ebx
  1000A87D: 38 5D 18           cmp         byte ptr [ebp+18h],bl
  1000A880: 56                 push        esi
  1000A881: 8B 75 14           mov         esi,dword ptr [ebp+14h]
  1000A884: 57                 push        edi
  1000A885: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000A888: 74 1B              je          1000A8A5
  1000A88A: 33 C0              xor         eax,eax
  1000A88C: 39 5D 0C           cmp         dword ptr [ebp+0Ch],ebx
  1000A88F: 0F 9F C0           setg        al
  1000A892: 50                 push        eax
  1000A893: 33 C0              xor         eax,eax
  1000A895: 83 3E 2D           cmp         dword ptr [esi],2Dh
  1000A898: 0F 94 C0           sete        al
  1000A89B: 03 C7              add         eax,edi
  1000A89D: 50                 push        eax
  1000A89E: E8 76 02 00 00     call        1000AB19
  1000A8A3: 59                 pop         ecx
  1000A8A4: 59                 pop         ecx
  1000A8A5: 83 3E 2D           cmp         dword ptr [esi],2Dh
  1000A8A8: 8B C7              mov         eax,edi
  1000A8AA: 75 06              jne         1000A8B2
  1000A8AC: C6 07 2D           mov         byte ptr [edi],2Dh
  1000A8AF: 8D 47 01           lea         eax,[edi+1]
  1000A8B2: 39 5D 0C           cmp         dword ptr [ebp+0Ch],ebx
  1000A8B5: 7E 12              jle         1000A8C9
  1000A8B7: 8A 50 01           mov         dl,byte ptr [eax+1]
  1000A8BA: 8D 48 01           lea         ecx,[eax+1]
  1000A8BD: 88 10              mov         byte ptr [eax],dl
  1000A8BF: 8B C1              mov         eax,ecx
  1000A8C1: 8A 0D 90 10 02 10  mov         cl,byte ptr ds:[10021090h]
  1000A8C7: 88 08              mov         byte ptr [eax],cl
  1000A8C9: 33 C9              xor         ecx,ecx
  1000A8CB: 38 5D 18           cmp         byte ptr [ebp+18h],bl
  1000A8CE: 68 08 A8 01 10     push        1001A808h    ; "e+000"
  1000A8D3: 0F 94 C1           sete        cl
  1000A8D6: 03 C8              add         ecx,eax
  1000A8D8: 03 4D 0C           add         ecx,dword ptr [ebp+0Ch]
  1000A8DB: 51                 push        ecx
  1000A8DC: E8 BF 34 00 00     call        1000DDA0
  1000A8E1: 39 5D 10           cmp         dword ptr [ebp+10h],ebx
  1000A8E4: 59                 pop         ecx
  1000A8E5: 59                 pop         ecx
  1000A8E6: 8B C8              mov         ecx,eax
  1000A8E8: 74 03              je          1000A8ED
  1000A8EA: C6 01 45           mov         byte ptr [ecx],45h
  1000A8ED: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1000A8F0: 41                 inc         ecx
  1000A8F1: 80 38 30           cmp         byte ptr [eax],30h
  1000A8F4: 74 3C              je          1000A932
  1000A8F6: 8B 5E 04           mov         ebx,dword ptr [esi+4]
  1000A8F9: 4B                 dec         ebx
  1000A8FA: 79 05              jns         1000A901
  1000A8FC: F7 DB              neg         ebx
  1000A8FE: C6 01 2D           mov         byte ptr [ecx],2Dh
  1000A901: 41                 inc         ecx
  1000A902: 83 FB 64           cmp         ebx,64h
  1000A905: 7C 11              jl          1000A918
  1000A907: 8B C3              mov         eax,ebx
  1000A909: 6A 64              push        64h
  1000A90B: 99                 cdq
  1000A90C: 5E                 pop         esi
  1000A90D: F7 FE              idiv        eax,esi
  1000A90F: 00 01              add         byte ptr [ecx],al
  1000A911: 8B C3              mov         eax,ebx
  1000A913: 99                 cdq
  1000A914: F7 FE              idiv        eax,esi
  1000A916: 8B DA              mov         ebx,edx
  1000A918: 41                 inc         ecx
  1000A919: 83 FB 0A           cmp         ebx,0Ah
  1000A91C: 7C 11              jl          1000A92F
  1000A91E: 8B C3              mov         eax,ebx
  1000A920: 6A 0A              push        0Ah
  1000A922: 99                 cdq
  1000A923: 5E                 pop         esi
  1000A924: F7 FE              idiv        eax,esi
  1000A926: 00 01              add         byte ptr [ecx],al
  1000A928: 8B C3              mov         eax,ebx
  1000A92A: 99                 cdq
  1000A92B: F7 FE              idiv        eax,esi
  1000A92D: 8B DA              mov         ebx,edx
  1000A92F: 00 59 01           add         byte ptr [ecx+1],bl
  1000A932: 8B C7              mov         eax,edi
  1000A934: 5F                 pop         edi
  1000A935: 5E                 pop         esi
  1000A936: 5B                 pop         ebx
  1000A937: 5D                 pop         ebp
  1000A938: C3                 ret
  1000A939: 55                 push        ebp
  1000A93A: 8B EC              mov         ebp,esp
  1000A93C: 83 EC 28           sub         esp,28h
  1000A93F: 8D 45 D8           lea         eax,[ebp-28h]
  1000A942: 56                 push        esi
  1000A943: 50                 push        eax
  1000A944: 8D 45 F0           lea         eax,[ebp-10h]
  1000A947: 50                 push        eax
  1000A948: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000A94B: 51                 push        ecx
  1000A94C: 51                 push        ecx
  1000A94D: DD 00              fld         qword ptr [eax]
  1000A94F: DD 1C 24           fstp        qword ptr [esp]
  1000A952: E8 E3 44 00 00     call        1000EE3A
  1000A957: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1000A95A: 8D 45 F0           lea         eax,[ebp-10h]
  1000A95D: 50                 push        eax
  1000A95E: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  1000A961: 03 C6              add         eax,esi
  1000A963: 50                 push        eax
  1000A964: 33 C0              xor         eax,eax
  1000A966: 83 7D F0 2D        cmp         dword ptr [ebp-10h],2Dh
  1000A96A: 0F 94 C0           sete        al
  1000A96D: 03 45 0C           add         eax,dword ptr [ebp+0Ch]
  1000A970: 50                 push        eax
  1000A971: E8 4D 44 00 00     call        1000EDC3
  1000A976: 8D 45 F0           lea         eax,[ebp-10h]
  1000A979: 6A 00              push        0
  1000A97B: 50                 push        eax
  1000A97C: 56                 push        esi
  1000A97D: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000A980: E8 09 00 00 00     call        1000A98E
  1000A985: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000A988: 83 C4 2C           add         esp,2Ch
  1000A98B: 5E                 pop         esi
  1000A98C: C9                 leave
  1000A98D: C3                 ret
  1000A98E: 55                 push        ebp
  1000A98F: 8B EC              mov         ebp,esp
  1000A991: 53                 push        ebx
  1000A992: 56                 push        esi
  1000A993: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1000A996: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000A999: 57                 push        edi
  1000A99A: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000A99D: 48                 dec         eax
  1000A99E: 80 7D 14 00        cmp         byte ptr [ebp+14h],0
  1000A9A2: 74 1A              je          1000A9BE
  1000A9A4: 3B 45 0C           cmp         eax,dword ptr [ebp+0Ch]
  1000A9A7: 75 15              jne         1000A9BE
  1000A9A9: 33 C9              xor         ecx,ecx
  1000A9AB: 83 3E 2D           cmp         dword ptr [esi],2Dh
  1000A9AE: 0F 94 C1           sete        cl
  1000A9B1: 03 C8              add         ecx,eax
  1000A9B3: 03 CB              add         ecx,ebx
  1000A9B5: 8B C1              mov         eax,ecx
  1000A9B7: C6 00 30           mov         byte ptr [eax],30h
  1000A9BA: 80 60 01 00        and         byte ptr [eax+1],0
  1000A9BE: 83 3E 2D           cmp         dword ptr [esi],2Dh
  1000A9C1: 8B FB              mov         edi,ebx
  1000A9C3: 75 06              jne         1000A9CB
  1000A9C5: C6 03 2D           mov         byte ptr [ebx],2Dh
  1000A9C8: 8D 7B 01           lea         edi,[ebx+1]
  1000A9CB: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000A9CE: 85 C0              test        eax,eax
  1000A9D0: 7F 10              jg          1000A9E2
  1000A9D2: 6A 01              push        1
  1000A9D4: 57                 push        edi
  1000A9D5: E8 3F 01 00 00     call        1000AB19
  1000A9DA: 59                 pop         ecx
  1000A9DB: C6 07 30           mov         byte ptr [edi],30h
  1000A9DE: 59                 pop         ecx
  1000A9DF: 47                 inc         edi
  1000A9E0: EB 02              jmp         1000A9E4
  1000A9E2: 03 F8              add         edi,eax
  1000A9E4: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  1000A9E8: 7E 44              jle         1000AA2E
  1000A9EA: 6A 01              push        1
  1000A9EC: 57                 push        edi
  1000A9ED: E8 27 01 00 00     call        1000AB19
  1000A9F2: A0 90 10 02 10     mov         al,byte ptr ds:[10021090h]
  1000A9F7: 59                 pop         ecx
  1000A9F8: 88 07              mov         byte ptr [edi],al
  1000A9FA: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000A9FD: 47                 inc         edi
  1000A9FE: 59                 pop         ecx
  1000A9FF: 85 F6              test        esi,esi
  1000AA01: 7D 2B              jge         1000AA2E
  1000AA03: 80 7D 14 00        cmp         byte ptr [ebp+14h],0
  1000AA07: 74 04              je          1000AA0D
  1000AA09: F7 DE              neg         esi
  1000AA0B: EB 07              jmp         1000AA14
  1000AA0D: F7 DE              neg         esi
  1000AA0F: 39 75 0C           cmp         dword ptr [ebp+0Ch],esi
  1000AA12: 7C 03              jl          1000AA17
  1000AA14: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000AA17: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AA1A: 57                 push        edi
  1000AA1B: E8 F9 00 00 00     call        1000AB19
  1000AA20: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AA23: 6A 30              push        30h
  1000AA25: 57                 push        edi
  1000AA26: E8 75 E1 FF FF     call        10008BA0
  1000AA2B: 83 C4 14           add         esp,14h
  1000AA2E: 5F                 pop         edi
  1000AA2F: 8B C3              mov         eax,ebx
  1000AA31: 5E                 pop         esi
  1000AA32: 5B                 pop         ebx
  1000AA33: 5D                 pop         ebp
  1000AA34: C3                 ret
  1000AA35: 55                 push        ebp
  1000AA36: 8B EC              mov         ebp,esp
  1000AA38: 83 EC 28           sub         esp,28h
  1000AA3B: 53                 push        ebx
  1000AA3C: 56                 push        esi
  1000AA3D: 8D 45 D8           lea         eax,[ebp-28h]
  1000AA40: 57                 push        edi
  1000AA41: 50                 push        eax
  1000AA42: 8D 45 F0           lea         eax,[ebp-10h]
  1000AA45: 50                 push        eax
  1000AA46: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000AA49: 51                 push        ecx
  1000AA4A: 51                 push        ecx
  1000AA4B: DD 00              fld         qword ptr [eax]
  1000AA4D: DD 1C 24           fstp        qword ptr [esp]
  1000AA50: E8 E5 43 00 00     call        1000EE3A
  1000AA55: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  1000AA58: 8B 5D 10           mov         ebx,dword ptr [ebp+10h]
  1000AA5B: 8D 70 FF           lea         esi,[eax-1]
  1000AA5E: 33 C0              xor         eax,eax
  1000AA60: 83 7D F0 2D        cmp         dword ptr [ebp-10h],2Dh
  1000AA64: 0F 94 C0           sete        al
  1000AA67: 03 45 0C           add         eax,dword ptr [ebp+0Ch]
  1000AA6A: 8B F8              mov         edi,eax
  1000AA6C: 8D 45 F0           lea         eax,[ebp-10h]
  1000AA6F: 50                 push        eax
  1000AA70: 53                 push        ebx
  1000AA71: 57                 push        edi
  1000AA72: E8 4C 43 00 00     call        1000EDC3
  1000AA77: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  1000AA7A: 83 C4 1C           add         esp,1Ch
  1000AA7D: 48                 dec         eax
  1000AA7E: 3B F0              cmp         esi,eax
  1000AA80: 0F 9C C1           setl        cl
  1000AA83: 83 F8 FC           cmp         eax,0FFFFFFFCh
  1000AA86: 7C 26              jl          1000AAAE
  1000AA88: 3B C3              cmp         eax,ebx
  1000AA8A: 7D 22              jge         1000AAAE
  1000AA8C: 84 C9              test        cl,cl
  1000AA8E: 74 0A              je          1000AA9A
  1000AA90: 8A 07              mov         al,byte ptr [edi]
  1000AA92: 47                 inc         edi
  1000AA93: 84 C0              test        al,al
  1000AA95: 75 F9              jne         1000AA90
  1000AA97: 20 47 FE           and         byte ptr [edi-2],al
  1000AA9A: 8D 45 F0           lea         eax,[ebp-10h]
  1000AA9D: 6A 01              push        1
  1000AA9F: 50                 push        eax
  1000AAA0: 53                 push        ebx
  1000AAA1: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AAA4: E8 E5 FE FF FF     call        1000A98E
  1000AAA9: 83 C4 10           add         esp,10h
  1000AAAC: EB 15              jmp         1000AAC3
  1000AAAE: 8D 45 F0           lea         eax,[ebp-10h]
  1000AAB1: 6A 01              push        1
  1000AAB3: 50                 push        eax
  1000AAB4: FF 75 14           push        dword ptr [ebp+14h]
  1000AAB7: 53                 push        ebx
  1000AAB8: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AABB: E8 B7 FD FF FF     call        1000A877
  1000AAC0: 83 C4 14           add         esp,14h
  1000AAC3: 5F                 pop         edi
  1000AAC4: 5E                 pop         esi
  1000AAC5: 5B                 pop         ebx
  1000AAC6: C9                 leave
  1000AAC7: C3                 ret
  1000AAC8: 55                 push        ebp
  1000AAC9: 8B EC              mov         ebp,esp
  1000AACB: 83 7D 10 65        cmp         dword ptr [ebp+10h],65h
  1000AACF: 74 32              je          1000AB03
  1000AAD1: 83 7D 10 45        cmp         dword ptr [ebp+10h],45h
  1000AAD5: 74 2C              je          1000AB03
  1000AAD7: 83 7D 10 66        cmp         dword ptr [ebp+10h],66h
  1000AADB: 75 13              jne         1000AAF0
  1000AADD: FF 75 14           push        dword ptr [ebp+14h]
  1000AAE0: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AAE3: FF 75 08           push        dword ptr [ebp+8]
  1000AAE6: E8 4E FE FF FF     call        1000A939
  1000AAEB: 83 C4 0C           add         esp,0Ch
  1000AAEE: 5D                 pop         ebp
  1000AAEF: C3                 ret
  1000AAF0: FF 75 18           push        dword ptr [ebp+18h]
  1000AAF3: FF 75 14           push        dword ptr [ebp+14h]
  1000AAF6: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AAF9: FF 75 08           push        dword ptr [ebp+8]
  1000AAFC: E8 34 FF FF FF     call        1000AA35
  1000AB01: EB 11              jmp         1000AB14
  1000AB03: FF 75 18           push        dword ptr [ebp+18h]
  1000AB06: FF 75 14           push        dword ptr [ebp+14h]
  1000AB09: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000AB0C: FF 75 08           push        dword ptr [ebp+8]
  1000AB0F: E8 02 FD FF FF     call        1000A816
  1000AB14: 83 C4 10           add         esp,10h
  1000AB17: 5D                 pop         ebp
  1000AB18: C3                 ret
  1000AB19: 57                 push        edi
  1000AB1A: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1000AB1E: 85 FF              test        edi,edi
  1000AB20: 74 1A              je          1000AB3C
  1000AB22: 56                 push        esi
  1000AB23: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1000AB27: 56                 push        esi
  1000AB28: E8 F3 E4 FF FF     call        10009020
  1000AB2D: 40                 inc         eax
  1000AB2E: 50                 push        eax
  1000AB2F: 56                 push        esi
  1000AB30: 03 F7              add         esi,edi
  1000AB32: 56                 push        esi
  1000AB33: E8 D8 E0 FF FF     call        10008C10
  1000AB38: 83 C4 10           add         esp,10h
  1000AB3B: 5E                 pop         esi
  1000AB3C: 5F                 pop         edi
  1000AB3D: C3                 ret
  1000AB3E: 56                 push        esi
  1000AB3F: 8B 35 F4 91 01 10  mov         esi,dword ptr ds:[100191F4h]    ; KERNEL32.dll!InitializeCriticalSection
  1000AB45: FF 35 14 ED 01 10  push        dword ptr ds:[1001ED14h]
  1000AB4B: FF D6              call        esi
  1000AB4D: FF 35 04 ED 01 10  push        dword ptr ds:[1001ED04h]
  1000AB53: FF D6              call        esi
  1000AB55: FF 35 F4 EC 01 10  push        dword ptr ds:[1001ECF4h]
  1000AB5B: FF D6              call        esi
  1000AB5D: FF 35 D4 EC 01 10  push        dword ptr ds:[1001ECD4h]
  1000AB63: FF D6              call        esi
  1000AB65: 5E                 pop         esi
  1000AB66: C3                 ret
  1000AB67: 56                 push        esi
  1000AB68: 57                 push        edi
  1000AB69: 8B 3D F0 91 01 10  mov         edi,dword ptr ds:[100191F0h]    ; KERNEL32.dll!DeleteCriticalSection
  1000AB6F: BE D0 EC 01 10     mov         esi,1001ECD0h
  1000AB74: 8B 06              mov         eax,dword ptr [esi]
  1000AB76: 85 C0              test        eax,eax
  1000AB78: 74 2B              je          1000ABA5
  1000AB7A: 81 FE 14 ED 01 10  cmp         esi,1001ED14h
  1000AB80: 74 23              je          1000ABA5
  1000AB82: 81 FE 04 ED 01 10  cmp         esi,1001ED04h
  1000AB88: 74 1B              je          1000ABA5
  1000AB8A: 81 FE F4 EC 01 10  cmp         esi,1001ECF4h
  1000AB90: 74 13              je          1000ABA5
  1000AB92: 81 FE D4 EC 01 10  cmp         esi,1001ECD4h
  1000AB98: 74 0B              je          1000ABA5
  1000AB9A: 50                 push        eax
  1000AB9B: FF D7              call        edi
  1000AB9D: FF 36              push        dword ptr [esi]
  1000AB9F: E8 F9 DA FF FF     call        1000869D
  1000ABA4: 59                 pop         ecx
  1000ABA5: 83 C6 04           add         esi,4
  1000ABA8: 81 FE 90 ED 01 10  cmp         esi,1001ED90h
  1000ABAE: 7C C4              jl          1000AB74
  1000ABB0: FF 35 F4 EC 01 10  push        dword ptr ds:[1001ECF4h]
  1000ABB6: FF D7              call        edi
  1000ABB8: FF 35 04 ED 01 10  push        dword ptr ds:[1001ED04h]
  1000ABBE: FF D7              call        edi
  1000ABC0: FF 35 14 ED 01 10  push        dword ptr ds:[1001ED14h]
  1000ABC6: FF D7              call        edi
  1000ABC8: FF 35 D4 EC 01 10  push        dword ptr ds:[1001ECD4h]
  1000ABCE: FF D7              call        edi
  1000ABD0: 5F                 pop         edi
  1000ABD1: 5E                 pop         esi
  1000ABD2: C3                 ret
  1000ABD3: 55                 push        ebp
  1000ABD4: 8B EC              mov         ebp,esp
  1000ABD6: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000ABD9: 56                 push        esi
  1000ABDA: 83 3C 85 D0 EC 01  cmp         dword ptr [eax*4+1001ECD0h],0
            10 00
  1000ABE2: 8D 34 85 D0 EC 01  lea         esi,[eax*4+1001ECD0h]
            10
  1000ABE9: 75 3E              jne         1000AC29
  1000ABEB: 57                 push        edi
  1000ABEC: 6A 18              push        18h
  1000ABEE: E8 70 D9 FF FF     call        10008563
  1000ABF3: 8B F8              mov         edi,eax
  1000ABF5: 59                 pop         ecx
  1000ABF6: 85 FF              test        edi,edi
  1000ABF8: 75 08              jne         1000AC02
  1000ABFA: 6A 11              push        11h
  1000ABFC: E8 2F D9 FF FF     call        10008530
  1000AC01: 59                 pop         ecx
  1000AC02: 6A 11              push        11h
  1000AC04: E8 CA FF FF FF     call        1000ABD3
  1000AC09: 83 3E 00           cmp         dword ptr [esi],0
  1000AC0C: 59                 pop         ecx
  1000AC0D: 57                 push        edi
  1000AC0E: 75 0A              jne         1000AC1A
  1000AC10: FF 15 F4 91 01 10  call        dword ptr ds:[100191F4h]    ; KERNEL32.dll!InitializeCriticalSection
  1000AC16: 89 3E              mov         dword ptr [esi],edi
  1000AC18: EB 06              jmp         1000AC20
  1000AC1A: E8 7E DA FF FF     call        1000869D
  1000AC1F: 59                 pop         ecx
  1000AC20: 6A 11              push        11h
  1000AC22: E8 0D 00 00 00     call        1000AC34
  1000AC27: 59                 pop         ecx
  1000AC28: 5F                 pop         edi
  1000AC29: FF 36              push        dword ptr [esi]
  1000AC2B: FF 15 E8 91 01 10  call        dword ptr ds:[100191E8h]    ; KERNEL32.dll!EnterCriticalSection
  1000AC31: 5E                 pop         esi
  1000AC32: 5D                 pop         ebp
  1000AC33: C3                 ret
  1000AC34: 55                 push        ebp
  1000AC35: 8B EC              mov         ebp,esp
  1000AC37: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000AC3A: FF 34 85 D0 EC 01  push        dword ptr [eax*4+1001ECD0h]
            10
  1000AC41: FF 15 EC 91 01 10  call        dword ptr ds:[100191ECh]    ; KERNEL32.dll!LeaveCriticalSection
  1000AC47: 5D                 pop         ebp
  1000AC48: C3                 ret
  1000AC49: CC                 int         3
  1000AC4A: CC                 int         3
  1000AC4B: CC                 int         3
  1000AC4C: CC                 int         3
  1000AC4D: CC                 int         3
  1000AC4E: CC                 int         3
  1000AC4F: CC                 int         3
  1000AC50: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1000AC54: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000AC58: F7 C2 03 00 00 00  test        edx,3
  1000AC5E: 75 3C              jne         1000AC9C
  1000AC60: 8B 02              mov         eax,dword ptr [edx]
  1000AC62: 3A 01              cmp         al,byte ptr [ecx]
  1000AC64: 75 2E              jne         1000AC94
  1000AC66: 0A C0              or          al,al
  1000AC68: 74 26              je          1000AC90
  1000AC6A: 3A 61 01           cmp         ah,byte ptr [ecx+1]
  1000AC6D: 75 25              jne         1000AC94
  1000AC6F: 0A E4              or          ah,ah
  1000AC71: 74 1D              je          1000AC90
  1000AC73: C1 E8 10           shr         eax,10h
  1000AC76: 3A 41 02           cmp         al,byte ptr [ecx+2]
  1000AC79: 75 19              jne         1000AC94
  1000AC7B: 0A C0              or          al,al
  1000AC7D: 74 11              je          1000AC90
  1000AC7F: 3A 61 03           cmp         ah,byte ptr [ecx+3]
  1000AC82: 75 10              jne         1000AC94
  1000AC84: 83 C1 04           add         ecx,4
  1000AC87: 83 C2 04           add         edx,4
  1000AC8A: 0A E4              or          ah,ah
  1000AC8C: 75 D2              jne         1000AC60
  1000AC8E: 8B FF              mov         edi,edi
  1000AC90: 33 C0              xor         eax,eax
  1000AC92: C3                 ret
  1000AC93: 90                 nop
  1000AC94: 1B C0              sbb         eax,eax
  1000AC96: D1 E0              shl         eax,1
  1000AC98: 40                 inc         eax
  1000AC99: C3                 ret
  1000AC9A: 8B FF              mov         edi,edi
  1000AC9C: F7 C2 01 00 00 00  test        edx,1
  1000ACA2: 74 14              je          1000ACB8
  1000ACA4: 8A 02              mov         al,byte ptr [edx]
  1000ACA6: 42                 inc         edx
  1000ACA7: 3A 01              cmp         al,byte ptr [ecx]
  1000ACA9: 75 E9              jne         1000AC94
  1000ACAB: 41                 inc         ecx
  1000ACAC: 0A C0              or          al,al
  1000ACAE: 74 E0              je          1000AC90
  1000ACB0: F7 C2 02 00 00 00  test        edx,2
  1000ACB6: 74 A8              je          1000AC60
  1000ACB8: 66 8B 02           mov         ax,word ptr [edx]
  1000ACBB: 83 C2 02           add         edx,2
  1000ACBE: 3A 01              cmp         al,byte ptr [ecx]
  1000ACC0: 75 D2              jne         1000AC94
  1000ACC2: 0A C0              or          al,al
  1000ACC4: 74 CA              je          1000AC90
  1000ACC6: 3A 61 01           cmp         ah,byte ptr [ecx+1]
  1000ACC9: 75 C9              jne         1000AC94
  1000ACCB: 0A E4              or          ah,ah
  1000ACCD: 74 C1              je          1000AC90
  1000ACCF: 83 C1 02           add         ecx,2
  1000ACD2: EB 8C              jmp         1000AC60
  1000ACD4: 55                 push        ebp
  1000ACD5: 8B EC              mov         ebp,esp
  1000ACD7: 53                 push        ebx
  1000ACD8: 56                 push        esi
  1000ACD9: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000ACDC: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1000ACDF: 8B 5E 10           mov         ebx,dword ptr [esi+10h]
  1000ACE2: A8 82              test        al,82h
  1000ACE4: 0F 84 F6 00 00 00  je          1000ADE0
  1000ACEA: A8 40              test        al,40h
  1000ACEC: 0F 85 EE 00 00 00  jne         1000ADE0
  1000ACF2: A8 01              test        al,1
  1000ACF4: 74 16              je          1000AD0C
  1000ACF6: 83 66 04 00        and         dword ptr [esi+4],0
  1000ACFA: A8 10              test        al,10h
  1000ACFC: 0F 84 DE 00 00 00  je          1000ADE0
  1000AD02: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000AD05: 24 FE              and         al,0FEh
  1000AD07: 89 0E              mov         dword ptr [esi],ecx
  1000AD09: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000AD0C: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1000AD0F: 83 66 04 00        and         dword ptr [esi+4],0
  1000AD13: 83 65 0C 00        and         dword ptr [ebp+0Ch],0
  1000AD17: 24 EF              and         al,0EFh
  1000AD19: 0C 02              or          al,2
  1000AD1B: 66 A9 0C 01        test        ax,10Ch
  1000AD1F: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000AD22: 75 22              jne         1000AD46
  1000AD24: 81 FE A0 13 02 10  cmp         esi,100213A0h
  1000AD2A: 74 08              je          1000AD34
  1000AD2C: 81 FE C0 13 02 10  cmp         esi,100213C0h
  1000AD32: 75 0B              jne         1000AD3F
  1000AD34: 53                 push        ebx
  1000AD35: E8 27 45 00 00     call        1000F261
  1000AD3A: 85 C0              test        eax,eax
  1000AD3C: 59                 pop         ecx
  1000AD3D: 75 07              jne         1000AD46
  1000AD3F: 56                 push        esi
  1000AD40: E8 D8 44 00 00     call        1000F21D
  1000AD45: 59                 pop         ecx
  1000AD46: 66 F7 46 0C 08 01  test        word ptr [esi+0Ch],108h
  1000AD4C: 57                 push        edi
  1000AD4D: 74 67              je          1000ADB6
  1000AD4F: 8B 46 08           mov         eax,dword ptr [esi+8]
  1000AD52: 8B 3E              mov         edi,dword ptr [esi]
  1000AD54: 2B F8              sub         edi,eax
  1000AD56: 8D 48 01           lea         ecx,[eax+1]
  1000AD59: 89 0E              mov         dword ptr [esi],ecx
  1000AD5B: 8B 4E 18           mov         ecx,dword ptr [esi+18h]
  1000AD5E: 49                 dec         ecx
  1000AD5F: 85 FF              test        edi,edi
  1000AD61: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000AD64: 7E 10              jle         1000AD76
  1000AD66: 57                 push        edi
  1000AD67: 50                 push        eax
  1000AD68: 53                 push        ebx
  1000AD69: E8 BF 42 00 00     call        1000F02D
  1000AD6E: 83 C4 0C           add         esp,0Ch
  1000AD71: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1000AD74: EB 36              jmp         1000ADAC
  1000AD76: 83 FB FF           cmp         ebx,0FFFFFFFFh
  1000AD79: 74 19              je          1000AD94
  1000AD7B: 8B CB              mov         ecx,ebx
  1000AD7D: 8B C3              mov         eax,ebx
  1000AD7F: C1 F9 05           sar         ecx,5
  1000AD82: 83 E0 1F           and         eax,1Fh
  1000AD85: 8B 0C 8D 40 4E 02  mov         ecx,dword ptr [ecx*4+10024E40h]
            10
  1000AD8C: 8D 04 C0           lea         eax,[eax+eax*8]
  1000AD8F: 8D 04 81           lea         eax,[ecx+eax*4]
  1000AD92: EB 05              jmp         1000AD99
  1000AD94: B8 98 ED 01 10     mov         eax,1001ED98h
  1000AD99: F6 40 04 20        test        byte ptr [eax+4],20h
  1000AD9D: 74 0D              je          1000ADAC
  1000AD9F: 6A 02              push        2
  1000ADA1: 6A 00              push        0
  1000ADA3: 53                 push        ebx
  1000ADA4: E8 AC 41 00 00     call        1000EF55
  1000ADA9: 83 C4 0C           add         esp,0Ch
  1000ADAC: 8B 46 08           mov         eax,dword ptr [esi+8]
  1000ADAF: 8A 4D 08           mov         cl,byte ptr [ebp+8]
  1000ADB2: 88 08              mov         byte ptr [eax],cl
  1000ADB4: EB 14              jmp         1000ADCA
  1000ADB6: 6A 01              push        1
  1000ADB8: 8D 45 08           lea         eax,[ebp+8]
  1000ADBB: 5F                 pop         edi
  1000ADBC: 57                 push        edi
  1000ADBD: 50                 push        eax
  1000ADBE: 53                 push        ebx
  1000ADBF: E8 69 42 00 00     call        1000F02D
  1000ADC4: 83 C4 0C           add         esp,0Ch
  1000ADC7: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1000ADCA: 39 7D 0C           cmp         dword ptr [ebp+0Ch],edi
  1000ADCD: 5F                 pop         edi
  1000ADCE: 74 06              je          1000ADD6
  1000ADD0: 83 4E 0C 20        or          dword ptr [esi+0Ch],20h
  1000ADD4: EB 0F              jmp         1000ADE5
  1000ADD6: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000ADD9: 25 FF 00 00 00     and         eax,0FFh
  1000ADDE: EB 08              jmp         1000ADE8
  1000ADE0: 0C 20              or          al,20h
  1000ADE2: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000ADE5: 83 C8 FF           or          eax,0FFFFFFFFh
  1000ADE8: 5E                 pop         esi
  1000ADE9: 5B                 pop         ebx
  1000ADEA: 5D                 pop         ebp
  1000ADEB: C3                 ret
  1000ADEC: 55                 push        ebp
  1000ADED: 8B EC              mov         ebp,esp
  1000ADEF: 81 EC 48 02 00 00  sub         esp,248h
  1000ADF5: 53                 push        ebx
  1000ADF6: 56                 push        esi
  1000ADF7: 57                 push        edi
  1000ADF8: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1000ADFB: 33 F6              xor         esi,esi
  1000ADFD: 8A 1F              mov         bl,byte ptr [edi]
  1000ADFF: 47                 inc         edi
  1000AE00: 84 DB              test        bl,bl
  1000AE02: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  1000AE05: 89 75 EC           mov         dword ptr [ebp-14h],esi
  1000AE08: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000AE0B: 0F 84 F4 06 00 00  je          1000B505
  1000AE11: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000AE14: 33 D2              xor         edx,edx
  1000AE16: EB 08              jmp         1000AE20
  1000AE18: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000AE1B: 8B 75 D0           mov         esi,dword ptr [ebp-30h]
  1000AE1E: 33 D2              xor         edx,edx
  1000AE20: 39 55 EC           cmp         dword ptr [ebp-14h],edx
  1000AE23: 0F 8C DC 06 00 00  jl          1000B505
  1000AE29: 80 FB 20           cmp         bl,20h
  1000AE2C: 7C 13              jl          1000AE41
  1000AE2E: 80 FB 78           cmp         bl,78h
  1000AE31: 7F 0E              jg          1000AE41
  1000AE33: 0F BE C3           movsx       eax,bl
  1000AE36: 8A 80 F0 A7 01 10  mov         al,byte ptr [eax+1001A7F0h]
  1000AE3C: 83 E0 0F           and         eax,0Fh
  1000AE3F: EB 02              jmp         1000AE43
  1000AE41: 33 C0              xor         eax,eax
  1000AE43: 0F BE 84 C6 10 A8  movsx       eax,byte ptr [esi+eax*8+1001A810h]
            01 10
  1000AE4B: C1 F8 04           sar         eax,4
  1000AE4E: 83 F8 07           cmp         eax,7
  1000AE51: 89 45 D0           mov         dword ptr [ebp-30h],eax
  1000AE54: 0F 87 9A 06 00 00  ja          1000B4F4
  1000AE5A: FF 24 85 0D B5 00  jmp         dword ptr [eax*4+1000B50Dh]
            10
  1000AE61: 83 4D F0 FF        or          dword ptr [ebp-10h],0FFFFFFFFh
  1000AE65: 89 55 CC           mov         dword ptr [ebp-34h],edx
  1000AE68: 89 55 D8           mov         dword ptr [ebp-28h],edx
  1000AE6B: 89 55 E0           mov         dword ptr [ebp-20h],edx
  1000AE6E: 89 55 E4           mov         dword ptr [ebp-1Ch],edx
  1000AE71: 89 55 FC           mov         dword ptr [ebp-4],edx
  1000AE74: 89 55 DC           mov         dword ptr [ebp-24h],edx
  1000AE77: E9 78 06 00 00     jmp         1000B4F4
  1000AE7C: 0F BE C3           movsx       eax,bl
  1000AE7F: 83 E8 20           sub         eax,20h
  1000AE82: 74 3B              je          1000AEBF
  1000AE84: 83 E8 03           sub         eax,3
  1000AE87: 74 2D              je          1000AEB6
  1000AE89: 83 E8 08           sub         eax,8
  1000AE8C: 74 1F              je          1000AEAD
  1000AE8E: 48                 dec         eax
  1000AE8F: 48                 dec         eax
  1000AE90: 74 12              je          1000AEA4
  1000AE92: 83 E8 03           sub         eax,3
  1000AE95: 0F 85 59 06 00 00  jne         1000B4F4
  1000AE9B: 83 4D FC 08        or          dword ptr [ebp-4],8
  1000AE9F: E9 50 06 00 00     jmp         1000B4F4
  1000AEA4: 83 4D FC 04        or          dword ptr [ebp-4],4
  1000AEA8: E9 47 06 00 00     jmp         1000B4F4
  1000AEAD: 83 4D FC 01        or          dword ptr [ebp-4],1
  1000AEB1: E9 3E 06 00 00     jmp         1000B4F4
  1000AEB6: 80 4D FC 80        or          byte ptr [ebp-4],80h
  1000AEBA: E9 35 06 00 00     jmp         1000B4F4
  1000AEBF: 83 4D FC 02        or          dword ptr [ebp-4],2
  1000AEC3: E9 2C 06 00 00     jmp         1000B4F4
  1000AEC8: 80 FB 2A           cmp         bl,2Ah
  1000AECB: 75 23              jne         1000AEF0
  1000AECD: 8D 45 10           lea         eax,[ebp+10h]
  1000AED0: 50                 push        eax
  1000AED1: E8 F5 06 00 00     call        1000B5CB
  1000AED6: 85 C0              test        eax,eax
  1000AED8: 59                 pop         ecx
  1000AED9: 89 45 E0           mov         dword ptr [ebp-20h],eax
  1000AEDC: 0F 8D 12 06 00 00  jge         1000B4F4
  1000AEE2: 83 4D FC 04        or          dword ptr [ebp-4],4
  1000AEE6: F7 D8              neg         eax
  1000AEE8: 89 45 E0           mov         dword ptr [ebp-20h],eax
  1000AEEB: E9 04 06 00 00     jmp         1000B4F4
  1000AEF0: 8B 45 E0           mov         eax,dword ptr [ebp-20h]
  1000AEF3: 0F BE CB           movsx       ecx,bl
  1000AEF6: 8D 04 80           lea         eax,[eax+eax*4]
  1000AEF9: 8D 44 41 D0        lea         eax,[ecx+eax*2-30h]
  1000AEFD: EB E9              jmp         1000AEE8
  1000AEFF: 89 55 F0           mov         dword ptr [ebp-10h],edx
  1000AF02: E9 ED 05 00 00     jmp         1000B4F4
  1000AF07: 80 FB 2A           cmp         bl,2Ah
  1000AF0A: 75 1E              jne         1000AF2A
  1000AF0C: 8D 45 10           lea         eax,[ebp+10h]
  1000AF0F: 50                 push        eax
  1000AF10: E8 B6 06 00 00     call        1000B5CB
  1000AF15: 85 C0              test        eax,eax
  1000AF17: 59                 pop         ecx
  1000AF18: 89 45 F0           mov         dword ptr [ebp-10h],eax
  1000AF1B: 0F 8D D3 05 00 00  jge         1000B4F4
  1000AF21: 83 4D F0 FF        or          dword ptr [ebp-10h],0FFFFFFFFh
  1000AF25: E9 CA 05 00 00     jmp         1000B4F4
  1000AF2A: 8D 04 89           lea         eax,[ecx+ecx*4]
  1000AF2D: 0F BE CB           movsx       ecx,bl
  1000AF30: 8D 44 41 D0        lea         eax,[ecx+eax*2-30h]
  1000AF34: 89 45 F0           mov         dword ptr [ebp-10h],eax
  1000AF37: E9 B8 05 00 00     jmp         1000B4F4
  1000AF3C: 80 FB 49           cmp         bl,49h
  1000AF3F: 74 2E              je          1000AF6F
  1000AF41: 80 FB 68           cmp         bl,68h
  1000AF44: 74 20              je          1000AF66
  1000AF46: 80 FB 6C           cmp         bl,6Ch
  1000AF49: 74 12              je          1000AF5D
  1000AF4B: 80 FB 77           cmp         bl,77h
  1000AF4E: 0F 85 A0 05 00 00  jne         1000B4F4
  1000AF54: 80 4D FD 08        or          byte ptr [ebp-3],8
  1000AF58: E9 97 05 00 00     jmp         1000B4F4
  1000AF5D: 83 4D FC 10        or          dword ptr [ebp-4],10h
  1000AF61: E9 8E 05 00 00     jmp         1000B4F4
  1000AF66: 83 4D FC 20        or          dword ptr [ebp-4],20h
  1000AF6A: E9 85 05 00 00     jmp         1000B4F4
  1000AF6F: 80 3F 36           cmp         byte ptr [edi],36h
  1000AF72: 75 14              jne         1000AF88
  1000AF74: 80 7F 01 34        cmp         byte ptr [edi+1],34h
  1000AF78: 75 0E              jne         1000AF88
  1000AF7A: 47                 inc         edi
  1000AF7B: 47                 inc         edi
  1000AF7C: 80 4D FD 80        or          byte ptr [ebp-3],80h
  1000AF80: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000AF83: E9 6C 05 00 00     jmp         1000B4F4
  1000AF88: 89 55 D0           mov         dword ptr [ebp-30h],edx
  1000AF8B: 8B 0D 80 0E 02 10  mov         ecx,dword ptr ds:[10020E80h]
  1000AF91: 89 55 DC           mov         dword ptr [ebp-24h],edx
  1000AF94: 0F B6 C3           movzx       eax,bl
  1000AF97: F6 44 41 01 80     test        byte ptr [ecx+eax*2+1],80h
  1000AF9C: 74 19              je          1000AFB7
  1000AF9E: 8D 45 EC           lea         eax,[ebp-14h]
  1000AFA1: 50                 push        eax
  1000AFA2: FF 75 08           push        dword ptr [ebp+8]
  1000AFA5: 0F BE C3           movsx       eax,bl
  1000AFA8: 50                 push        eax
  1000AFA9: E8 7F 05 00 00     call        1000B52D
  1000AFAE: 8A 1F              mov         bl,byte ptr [edi]
  1000AFB0: 83 C4 0C           add         esp,0Ch
  1000AFB3: 47                 inc         edi
  1000AFB4: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000AFB7: 8D 45 EC           lea         eax,[ebp-14h]
  1000AFBA: 50                 push        eax
  1000AFBB: FF 75 08           push        dword ptr [ebp+8]
  1000AFBE: 0F BE C3           movsx       eax,bl
  1000AFC1: 50                 push        eax
  1000AFC2: E8 66 05 00 00     call        1000B52D
  1000AFC7: 83 C4 0C           add         esp,0Ch
  1000AFCA: E9 25 05 00 00     jmp         1000B4F4
  1000AFCF: 0F BE C3           movsx       eax,bl
  1000AFD2: 83 F8 67           cmp         eax,67h
  1000AFD5: 0F 8F 1C 02 00 00  jg          1000B1F7
  1000AFDB: 83 F8 65           cmp         eax,65h
  1000AFDE: 0F 8D 96 00 00 00  jge         1000B07A
  1000AFE4: 83 F8 58           cmp         eax,58h
  1000AFE7: 0F 8F EB 00 00 00  jg          1000B0D8
  1000AFED: 0F 84 78 02 00 00  je          1000B26B
  1000AFF3: 83 E8 43           sub         eax,43h
  1000AFF6: 0F 84 9F 00 00 00  je          1000B09B
  1000AFFC: 48                 dec         eax
  1000AFFD: 48                 dec         eax
  1000AFFE: 74 70              je          1000B070
  1000B000: 48                 dec         eax
  1000B001: 48                 dec         eax
  1000B002: 74 6C              je          1000B070
  1000B004: 83 E8 0C           sub         eax,0Ch
  1000B007: 0F 85 E9 03 00 00  jne         1000B3F6
  1000B00D: 66 F7 45 FC 30 08  test        word ptr [ebp-4],830h
  1000B013: 75 04              jne         1000B019
  1000B015: 80 4D FD 08        or          byte ptr [ebp-3],8
  1000B019: 8B 75 F0           mov         esi,dword ptr [ebp-10h]
  1000B01C: 83 FE FF           cmp         esi,0FFFFFFFFh
  1000B01F: 75 05              jne         1000B026
  1000B021: BE FF FF FF 7F     mov         esi,7FFFFFFFh
  1000B026: 8D 45 10           lea         eax,[ebp+10h]
  1000B029: 50                 push        eax
  1000B02A: E8 9C 05 00 00     call        1000B5CB
  1000B02F: 66 F7 45 FC 10 08  test        word ptr [ebp-4],810h
  1000B035: 59                 pop         ecx
  1000B036: 8B C8              mov         ecx,eax
  1000B038: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1000B03B: 0F 84 FE 01 00 00  je          1000B23F
  1000B041: 85 C9              test        ecx,ecx
  1000B043: 75 09              jne         1000B04E
  1000B045: 8B 0D 94 ED 01 10  mov         ecx,dword ptr ds:[1001ED94h]
  1000B04B: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1000B04E: C7 45 DC 01 00 00  mov         dword ptr [ebp-24h],1
            00
  1000B055: 8B C1              mov         eax,ecx
  1000B057: 8B D6              mov         edx,esi
  1000B059: 4E                 dec         esi
  1000B05A: 85 D2              test        edx,edx
  1000B05C: 0F 84 D4 01 00 00  je          1000B236
  1000B062: 66 83 38 00        cmp         word ptr [eax],0
  1000B066: 0F 84 CA 01 00 00  je          1000B236
  1000B06C: 40                 inc         eax
  1000B06D: 40                 inc         eax
  1000B06E: EB E7              jmp         1000B057
  1000B070: C7 45 CC 01 00 00  mov         dword ptr [ebp-34h],1
            00
  1000B077: 80 C3 20           add         bl,20h
  1000B07A: 83 4D FC 40        or          dword ptr [ebp-4],40h
  1000B07E: 8D BD B8 FD FF FF  lea         edi,[ebp+FFFFFDB8h]
  1000B084: 3B CA              cmp         ecx,edx
  1000B086: 89 7D F8           mov         dword ptr [ebp-8],edi
  1000B089: 0F 8D CF 00 00 00  jge         1000B15E
  1000B08F: C7 45 F0 06 00 00  mov         dword ptr [ebp-10h],6
            00
  1000B096: E9 D1 00 00 00     jmp         1000B16C
  1000B09B: 66 F7 45 FC 30 08  test        word ptr [ebp-4],830h
  1000B0A1: 75 04              jne         1000B0A7
  1000B0A3: 80 4D FD 08        or          byte ptr [ebp-3],8
  1000B0A7: 66 F7 45 FC 10 08  test        word ptr [ebp-4],810h
  1000B0AD: 8D 45 10           lea         eax,[ebp+10h]
  1000B0B0: 50                 push        eax
  1000B0B1: 74 3B              je          1000B0EE
  1000B0B3: E8 30 05 00 00     call        1000B5E8
  1000B0B8: 50                 push        eax
  1000B0B9: 8D 85 B8 FD FF FF  lea         eax,[ebp+FFFFFDB8h]
  1000B0BF: 50                 push        eax
  1000B0C0: E8 25 43 00 00     call        1000F3EA
  1000B0C5: 83 C4 0C           add         esp,0Ch
  1000B0C8: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  1000B0CB: 85 C0              test        eax,eax
  1000B0CD: 7D 32              jge         1000B101
  1000B0CF: C7 45 D8 01 00 00  mov         dword ptr [ebp-28h],1
            00
  1000B0D6: EB 29              jmp         1000B101
  1000B0D8: 83 E8 5A           sub         eax,5Ah
  1000B0DB: 74 32              je          1000B10F
  1000B0DD: 83 E8 09           sub         eax,9
  1000B0E0: 74 C5              je          1000B0A7
  1000B0E2: 48                 dec         eax
  1000B0E3: 0F 84 E8 01 00 00  je          1000B2D1
  1000B0E9: E9 08 03 00 00     jmp         1000B3F6
  1000B0EE: E8 D8 04 00 00     call        1000B5CB
  1000B0F3: 59                 pop         ecx
  1000B0F4: 88 85 B8 FD FF FF  mov         byte ptr [ebp+FFFFFDB8h],al
  1000B0FA: C7 45 F4 01 00 00  mov         dword ptr [ebp-0Ch],1
            00
  1000B101: 8D 85 B8 FD FF FF  lea         eax,[ebp+FFFFFDB8h]
  1000B107: 89 45 F8           mov         dword ptr [ebp-8],eax
  1000B10A: E9 E7 02 00 00     jmp         1000B3F6
  1000B10F: 8D 45 10           lea         eax,[ebp+10h]
  1000B112: 50                 push        eax
  1000B113: E8 B3 04 00 00     call        1000B5CB
  1000B118: 85 C0              test        eax,eax
  1000B11A: 59                 pop         ecx
  1000B11B: 74 33              je          1000B150
  1000B11D: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1000B120: 85 C9              test        ecx,ecx
  1000B122: 74 2C              je          1000B150
  1000B124: F6 45 FD 08        test        byte ptr [ebp-3],8
  1000B128: 74 17              je          1000B141
  1000B12A: 0F BF 00           movsx       eax,word ptr [eax]
  1000B12D: D1 E8              shr         eax,1
  1000B12F: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1000B132: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  1000B135: C7 45 DC 01 00 00  mov         dword ptr [ebp-24h],1
            00
  1000B13C: E9 B5 02 00 00     jmp         1000B3F6
  1000B141: 83 65 DC 00        and         dword ptr [ebp-24h],0
  1000B145: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1000B148: 0F BF 00           movsx       eax,word ptr [eax]
  1000B14B: E9 A3 02 00 00     jmp         1000B3F3
  1000B150: A1 90 ED 01 10     mov         eax,dword ptr ds:[1001ED90h]
  1000B155: 89 45 F8           mov         dword ptr [ebp-8],eax
  1000B158: 50                 push        eax
  1000B159: E9 8E 00 00 00     jmp         1000B1EC
  1000B15E: 75 0C              jne         1000B16C
  1000B160: 80 FB 67           cmp         bl,67h
  1000B163: 75 07              jne         1000B16C
  1000B165: C7 45 F0 01 00 00  mov         dword ptr [ebp-10h],1
            00
  1000B16C: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  1000B16F: FF 75 CC           push        dword ptr [ebp-34h]
  1000B172: 83 C0 08           add         eax,8
  1000B175: 89 45 10           mov         dword ptr [ebp+10h],eax
  1000B178: FF 75 F0           push        dword ptr [ebp-10h]
  1000B17B: 8B 48 F8           mov         ecx,dword ptr [eax-8]
  1000B17E: 89 4D B8           mov         dword ptr [ebp-48h],ecx
  1000B181: 8B 40 FC           mov         eax,dword ptr [eax-4]
  1000B184: 89 45 BC           mov         dword ptr [ebp-44h],eax
  1000B187: 0F BE C3           movsx       eax,bl
  1000B18A: 50                 push        eax
  1000B18B: 8D 85 B8 FD FF FF  lea         eax,[ebp+FFFFFDB8h]
  1000B191: 50                 push        eax
  1000B192: 8D 45 B8           lea         eax,[ebp-48h]
  1000B195: 50                 push        eax
  1000B196: FF 15 B8 EC 01 10  call        dword ptr ds:[1001ECB8h]
  1000B19C: 8B 75 FC           mov         esi,dword ptr [ebp-4]
  1000B19F: 83 C4 14           add         esp,14h
  1000B1A2: 81 E6 80 00 00 00  and         esi,80h
  1000B1A8: 74 14              je          1000B1BE
  1000B1AA: 83 7D F0 00        cmp         dword ptr [ebp-10h],0
  1000B1AE: 75 0E              jne         1000B1BE
  1000B1B0: 8D 85 B8 FD FF FF  lea         eax,[ebp+FFFFFDB8h]
  1000B1B6: 50                 push        eax
  1000B1B7: FF 15 C4 EC 01 10  call        dword ptr ds:[1001ECC4h]
  1000B1BD: 59                 pop         ecx
  1000B1BE: 80 FB 67           cmp         bl,67h
  1000B1C1: 75 12              jne         1000B1D5
  1000B1C3: 85 F6              test        esi,esi
  1000B1C5: 75 0E              jne         1000B1D5
  1000B1C7: 8D 85 B8 FD FF FF  lea         eax,[ebp+FFFFFDB8h]
  1000B1CD: 50                 push        eax
  1000B1CE: FF 15 BC EC 01 10  call        dword ptr ds:[1001ECBCh]
  1000B1D4: 59                 pop         ecx
  1000B1D5: 80 BD B8 FD FF FF  cmp         byte ptr [ebp+FFFFFDB8h],2Dh
            2D
  1000B1DC: 75 0D              jne         1000B1EB
  1000B1DE: 80 4D FD 01        or          byte ptr [ebp-3],1
  1000B1E2: 8D BD B9 FD FF FF  lea         edi,[ebp+FFFFFDB9h]
  1000B1E8: 89 7D F8           mov         dword ptr [ebp-8],edi
  1000B1EB: 57                 push        edi
  1000B1EC: E8 2F DE FF FF     call        10009020
  1000B1F1: 59                 pop         ecx
  1000B1F2: E9 FC 01 00 00     jmp         1000B3F3
  1000B1F7: 83 E8 69           sub         eax,69h
  1000B1FA: 0F 84 D1 00 00 00  je          1000B2D1
  1000B200: 83 E8 05           sub         eax,5
  1000B203: 0F 84 9E 00 00 00  je          1000B2A7
  1000B209: 48                 dec         eax
  1000B20A: 0F 84 84 00 00 00  je          1000B294
  1000B210: 48                 dec         eax
  1000B211: 74 51              je          1000B264
  1000B213: 83 E8 03           sub         eax,3
  1000B216: 0F 84 FD FD FF FF  je          1000B019
  1000B21C: 48                 dec         eax
  1000B21D: 48                 dec         eax
  1000B21E: 0F 84 B1 00 00 00  je          1000B2D5
  1000B224: 83 E8 03           sub         eax,3
  1000B227: 0F 85 C9 01 00 00  jne         1000B3F6
  1000B22D: C7 45 D4 27 00 00  mov         dword ptr [ebp-2Ch],27h
            00
  1000B234: EB 3C              jmp         1000B272
  1000B236: 2B C1              sub         eax,ecx
  1000B238: D1 F8              sar         eax,1
  1000B23A: E9 B4 01 00 00     jmp         1000B3F3
  1000B23F: 85 C9              test        ecx,ecx
  1000B241: 75 09              jne         1000B24C
  1000B243: 8B 0D 90 ED 01 10  mov         ecx,dword ptr ds:[1001ED90h]
  1000B249: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1000B24C: 8B C1              mov         eax,ecx
  1000B24E: 8B D6              mov         edx,esi
  1000B250: 4E                 dec         esi
  1000B251: 85 D2              test        edx,edx
  1000B253: 74 08              je          1000B25D
  1000B255: 80 38 00           cmp         byte ptr [eax],0
  1000B258: 74 03              je          1000B25D
  1000B25A: 40                 inc         eax
  1000B25B: EB F1              jmp         1000B24E
  1000B25D: 2B C1              sub         eax,ecx
  1000B25F: E9 8F 01 00 00     jmp         1000B3F3
  1000B264: C7 45 F0 08 00 00  mov         dword ptr [ebp-10h],8
            00
  1000B26B: C7 45 D4 07 00 00  mov         dword ptr [ebp-2Ch],7
            00
  1000B272: F6 45 FC 80        test        byte ptr [ebp-4],80h
  1000B276: C7 45 F4 10 00 00  mov         dword ptr [ebp-0Ch],10h
            00
  1000B27D: 74 5D              je          1000B2DC
  1000B27F: 8A 45 D4           mov         al,byte ptr [ebp-2Ch]
  1000B282: C6 45 EA 30        mov         byte ptr [ebp-16h],30h
  1000B286: 04 51              add         al,51h
  1000B288: C7 45 E4 02 00 00  mov         dword ptr [ebp-1Ch],2
            00
  1000B28F: 88 45 EB           mov         byte ptr [ebp-15h],al
  1000B292: EB 48              jmp         1000B2DC
  1000B294: F6 45 FC 80        test        byte ptr [ebp-4],80h
  1000B298: C7 45 F4 08 00 00  mov         dword ptr [ebp-0Ch],8
            00
  1000B29F: 74 3B              je          1000B2DC
  1000B2A1: 80 4D FD 02        or          byte ptr [ebp-3],2
  1000B2A5: EB 35              jmp         1000B2DC
  1000B2A7: 8D 45 10           lea         eax,[ebp+10h]
  1000B2AA: 50                 push        eax
  1000B2AB: E8 1B 03 00 00     call        1000B5CB
  1000B2B0: F6 45 FC 20        test        byte ptr [ebp-4],20h
  1000B2B4: 59                 pop         ecx
  1000B2B5: 74 09              je          1000B2C0
  1000B2B7: 66 8B 4D EC        mov         cx,word ptr [ebp-14h]
  1000B2BB: 66 89 08           mov         word ptr [eax],cx
  1000B2BE: EB 05              jmp         1000B2C5
  1000B2C0: 8B 4D EC           mov         ecx,dword ptr [ebp-14h]
  1000B2C3: 89 08              mov         dword ptr [eax],ecx
  1000B2C5: C7 45 D8 01 00 00  mov         dword ptr [ebp-28h],1
            00
  1000B2CC: E9 23 02 00 00     jmp         1000B4F4
  1000B2D1: 83 4D FC 40        or          dword ptr [ebp-4],40h
  1000B2D5: C7 45 F4 0A 00 00  mov         dword ptr [ebp-0Ch],0Ah
            00
  1000B2DC: F6 45 FD 80        test        byte ptr [ebp-3],80h
  1000B2E0: 74 0C              je          1000B2EE
  1000B2E2: 8D 45 10           lea         eax,[ebp+10h]
  1000B2E5: 50                 push        eax
  1000B2E6: E8 ED 02 00 00     call        1000B5D8
  1000B2EB: 59                 pop         ecx
  1000B2EC: EB 41              jmp         1000B32F
  1000B2EE: F6 45 FC 20        test        byte ptr [ebp-4],20h
  1000B2F2: 74 21              je          1000B315
  1000B2F4: F6 45 FC 40        test        byte ptr [ebp-4],40h
  1000B2F8: 8D 45 10           lea         eax,[ebp+10h]
  1000B2FB: 50                 push        eax
  1000B2FC: 74 0C              je          1000B30A
  1000B2FE: E8 C8 02 00 00     call        1000B5CB
  1000B303: 59                 pop         ecx
  1000B304: 0F BF C0           movsx       eax,ax
  1000B307: 99                 cdq
  1000B308: EB 25              jmp         1000B32F
  1000B30A: E8 BC 02 00 00     call        1000B5CB
  1000B30F: 59                 pop         ecx
  1000B310: 0F B7 C0           movzx       eax,ax
  1000B313: EB F2              jmp         1000B307
  1000B315: F6 45 FC 40        test        byte ptr [ebp-4],40h
  1000B319: 8D 45 10           lea         eax,[ebp+10h]
  1000B31C: 50                 push        eax
  1000B31D: 74 08              je          1000B327
  1000B31F: E8 A7 02 00 00     call        1000B5CB
  1000B324: 59                 pop         ecx
  1000B325: EB E0              jmp         1000B307
  1000B327: E8 9F 02 00 00     call        1000B5CB
  1000B32C: 59                 pop         ecx
  1000B32D: 33 D2              xor         edx,edx
  1000B32F: F6 45 FC 40        test        byte ptr [ebp-4],40h
  1000B333: 74 1B              je          1000B350
  1000B335: 85 D2              test        edx,edx
  1000B337: 7F 17              jg          1000B350
  1000B339: 7C 04              jl          1000B33F
  1000B33B: 85 C0              test        eax,eax
  1000B33D: 73 11              jae         1000B350
  1000B33F: F7 D8              neg         eax
  1000B341: 83 D2 00           adc         edx,0
  1000B344: 8B F0              mov         esi,eax
  1000B346: F7 DA              neg         edx
  1000B348: 80 4D FD 01        or          byte ptr [ebp-3],1
  1000B34C: 8B FA              mov         edi,edx
  1000B34E: EB 04              jmp         1000B354
  1000B350: 8B F0              mov         esi,eax
  1000B352: 8B FA              mov         edi,edx
  1000B354: F6 45 FD 80        test        byte ptr [ebp-3],80h
  1000B358: 75 03              jne         1000B35D
  1000B35A: 83 E7 00           and         edi,0
  1000B35D: 83 7D F0 00        cmp         dword ptr [ebp-10h],0
  1000B361: 7D 09              jge         1000B36C
  1000B363: C7 45 F0 01 00 00  mov         dword ptr [ebp-10h],1
            00
  1000B36A: EB 04              jmp         1000B370
  1000B36C: 83 65 FC F7        and         dword ptr [ebp-4],0FFFFFFF7h
  1000B370: 8B C6              mov         eax,esi
  1000B372: 0B C7              or          eax,edi
  1000B374: 75 04              jne         1000B37A
  1000B376: 83 65 E4 00        and         dword ptr [ebp-1Ch],0
  1000B37A: 8D 45 B7           lea         eax,[ebp-49h]
  1000B37D: 89 45 F8           mov         dword ptr [ebp-8],eax
  1000B380: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1000B383: FF 4D F0           dec         dword ptr [ebp-10h]
  1000B386: 85 C0              test        eax,eax
  1000B388: 7F 06              jg          1000B390
  1000B38A: 8B C6              mov         eax,esi
  1000B38C: 0B C7              or          eax,edi
  1000B38E: 74 3B              je          1000B3CB
  1000B390: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  1000B393: 99                 cdq
  1000B394: 52                 push        edx
  1000B395: 50                 push        eax
  1000B396: 57                 push        edi
  1000B397: 56                 push        esi
  1000B398: 89 45 C0           mov         dword ptr [ebp-40h],eax
  1000B39B: 89 55 C4           mov         dword ptr [ebp-3Ch],edx
  1000B39E: E8 7D 41 00 00     call        1000F520
  1000B3A3: FF 75 C4           push        dword ptr [ebp-3Ch]
  1000B3A6: 8B D8              mov         ebx,eax
  1000B3A8: 83 C3 30           add         ebx,30h
  1000B3AB: FF 75 C0           push        dword ptr [ebp-40h]
  1000B3AE: 57                 push        edi
  1000B3AF: 56                 push        esi
  1000B3B0: E8 FB 40 00 00     call        1000F4B0
  1000B3B5: 83 FB 39           cmp         ebx,39h
  1000B3B8: 8B F0              mov         esi,eax
  1000B3BA: 8B FA              mov         edi,edx
  1000B3BC: 7E 03              jle         1000B3C1
  1000B3BE: 03 5D D4           add         ebx,dword ptr [ebp-2Ch]
  1000B3C1: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  1000B3C4: FF 4D F8           dec         dword ptr [ebp-8]
  1000B3C7: 88 18              mov         byte ptr [eax],bl
  1000B3C9: EB B5              jmp         1000B380
  1000B3CB: 8D 45 B7           lea         eax,[ebp-49h]
  1000B3CE: 2B 45 F8           sub         eax,dword ptr [ebp-8]
  1000B3D1: FF 45 F8           inc         dword ptr [ebp-8]
  1000B3D4: F6 45 FD 02        test        byte ptr [ebp-3],2
  1000B3D8: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  1000B3DB: 74 19              je          1000B3F6
  1000B3DD: 8B 4D F8           mov         ecx,dword ptr [ebp-8]
  1000B3E0: 80 39 30           cmp         byte ptr [ecx],30h
  1000B3E3: 75 04              jne         1000B3E9
  1000B3E5: 85 C0              test        eax,eax
  1000B3E7: 75 0D              jne         1000B3F6
  1000B3E9: FF 4D F8           dec         dword ptr [ebp-8]
  1000B3EC: 40                 inc         eax
  1000B3ED: 8B 4D F8           mov         ecx,dword ptr [ebp-8]
  1000B3F0: C6 01 30           mov         byte ptr [ecx],30h
  1000B3F3: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  1000B3F6: 83 7D D8 00        cmp         dword ptr [ebp-28h],0
  1000B3FA: 0F 85 F4 00 00 00  jne         1000B4F4
  1000B400: 8B 5D FC           mov         ebx,dword ptr [ebp-4]
  1000B403: F6 C3 40           test        bl,40h
  1000B406: 74 26              je          1000B42E
  1000B408: F6 C7 01           test        bh,1
  1000B40B: 74 06              je          1000B413
  1000B40D: C6 45 EA 2D        mov         byte ptr [ebp-16h],2Dh
  1000B411: EB 14              jmp         1000B427
  1000B413: F6 C3 01           test        bl,1
  1000B416: 74 06              je          1000B41E
  1000B418: C6 45 EA 2B        mov         byte ptr [ebp-16h],2Bh
  1000B41C: EB 09              jmp         1000B427
  1000B41E: F6 C3 02           test        bl,2
  1000B421: 74 0B              je          1000B42E
  1000B423: C6 45 EA 20        mov         byte ptr [ebp-16h],20h
  1000B427: C7 45 E4 01 00 00  mov         dword ptr [ebp-1Ch],1
            00
  1000B42E: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  1000B431: 2B 75 E4           sub         esi,dword ptr [ebp-1Ch]
  1000B434: 2B 75 F4           sub         esi,dword ptr [ebp-0Ch]
  1000B437: F6 C3 0C           test        bl,0Ch
  1000B43A: 75 12              jne         1000B44E
  1000B43C: 8D 45 EC           lea         eax,[ebp-14h]
  1000B43F: 50                 push        eax
  1000B440: FF 75 08           push        dword ptr [ebp+8]
  1000B443: 56                 push        esi
  1000B444: 6A 20              push        20h
  1000B446: E8 17 01 00 00     call        1000B562
  1000B44B: 83 C4 10           add         esp,10h
  1000B44E: 8D 45 EC           lea         eax,[ebp-14h]
  1000B451: 50                 push        eax
  1000B452: 8D 45 EA           lea         eax,[ebp-16h]
  1000B455: FF 75 08           push        dword ptr [ebp+8]
  1000B458: FF 75 E4           push        dword ptr [ebp-1Ch]
  1000B45B: 50                 push        eax
  1000B45C: E8 32 01 00 00     call        1000B593
  1000B461: 83 C4 10           add         esp,10h
  1000B464: F6 C3 08           test        bl,8
  1000B467: 74 17              je          1000B480
  1000B469: F6 C3 04           test        bl,4
  1000B46C: 75 12              jne         1000B480
  1000B46E: 8D 45 EC           lea         eax,[ebp-14h]
  1000B471: 50                 push        eax
  1000B472: FF 75 08           push        dword ptr [ebp+8]
  1000B475: 56                 push        esi
  1000B476: 6A 30              push        30h
  1000B478: E8 E5 00 00 00     call        1000B562
  1000B47D: 83 C4 10           add         esp,10h
  1000B480: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  1000B484: 74 41              je          1000B4C7
  1000B486: 83 7D F4 00        cmp         dword ptr [ebp-0Ch],0
  1000B48A: 7E 3B              jle         1000B4C7
  1000B48C: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  1000B48F: 8B 5D F8           mov         ebx,dword ptr [ebp-8]
  1000B492: 8D 78 FF           lea         edi,[eax-1]
  1000B495: 66 8B 03           mov         ax,word ptr [ebx]
  1000B498: 43                 inc         ebx
  1000B499: 50                 push        eax
  1000B49A: 8D 45 C8           lea         eax,[ebp-38h]
  1000B49D: 50                 push        eax
  1000B49E: 43                 inc         ebx
  1000B49F: E8 46 3F 00 00     call        1000F3EA
  1000B4A4: 59                 pop         ecx
  1000B4A5: 85 C0              test        eax,eax
  1000B4A7: 59                 pop         ecx
  1000B4A8: 7E 32              jle         1000B4DC
  1000B4AA: 8D 4D EC           lea         ecx,[ebp-14h]
  1000B4AD: 51                 push        ecx
  1000B4AE: FF 75 08           push        dword ptr [ebp+8]
  1000B4B1: 50                 push        eax
  1000B4B2: 8D 45 C8           lea         eax,[ebp-38h]
  1000B4B5: 50                 push        eax
  1000B4B6: E8 D8 00 00 00     call        1000B593
  1000B4BB: 83 C4 10           add         esp,10h
  1000B4BE: 8B C7              mov         eax,edi
  1000B4C0: 4F                 dec         edi
  1000B4C1: 85 C0              test        eax,eax
  1000B4C3: 75 D0              jne         1000B495
  1000B4C5: EB 15              jmp         1000B4DC
  1000B4C7: 8D 45 EC           lea         eax,[ebp-14h]
  1000B4CA: 50                 push        eax
  1000B4CB: FF 75 08           push        dword ptr [ebp+8]
  1000B4CE: FF 75 F4           push        dword ptr [ebp-0Ch]
  1000B4D1: FF 75 F8           push        dword ptr [ebp-8]
  1000B4D4: E8 BA 00 00 00     call        1000B593
  1000B4D9: 83 C4 10           add         esp,10h
  1000B4DC: F6 45 FC 04        test        byte ptr [ebp-4],4
  1000B4E0: 74 12              je          1000B4F4
  1000B4E2: 8D 45 EC           lea         eax,[ebp-14h]
  1000B4E5: 50                 push        eax
  1000B4E6: FF 75 08           push        dword ptr [ebp+8]
  1000B4E9: 56                 push        esi
  1000B4EA: 6A 20              push        20h
  1000B4EC: E8 71 00 00 00     call        1000B562
  1000B4F1: 83 C4 10           add         esp,10h
  1000B4F4: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1000B4F7: 8A 1F              mov         bl,byte ptr [edi]
  1000B4F9: 47                 inc         edi
  1000B4FA: 84 DB              test        bl,bl
  1000B4FC: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000B4FF: 0F 85 13 F9 FF FF  jne         1000AE18
  1000B505: 8B 45 EC           mov         eax,dword ptr [ebp-14h]
  1000B508: 5F                 pop         edi
  1000B509: 5E                 pop         esi
  1000B50A: 5B                 pop         ebx
  1000B50B: C9                 leave
  1000B50C: C3                 ret
  1000B50D: 8B AF 00 10 61 AE  mov         ebp,dword ptr [edi+AE611000h]
  1000B513: 00 10              add         byte ptr [eax],dl
  1000B515: 7C AE              jl          1000B4C5
  1000B517: 00 10              add         byte ptr [eax],dl
  1000B519: C8 AE 00 10        enter       0AEh,10h
  1000B51D: FF AE 00 10 07 AF  jmp         fword ptr [esi+AF071000h]
  1000B523: 00 10              add         byte ptr [eax],dl
  1000B525: 3C AF              cmp         al,0AFh
  1000B527: 00 10              add         byte ptr [eax],dl
  1000B529: CF                 iretd
  1000B52A: AF                 scas        dword ptr es:[edi]
  1000B52B: 00 10              add         byte ptr [eax],dl
  1000B52D: 55                 push        ebp
  1000B52E: 8B EC              mov         ebp,esp
  1000B530: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1000B533: FF 49 04           dec         dword ptr [ecx+4]
  1000B536: 78 0E              js          1000B546
  1000B538: 8B 11              mov         edx,dword ptr [ecx]
  1000B53A: 8A 45 08           mov         al,byte ptr [ebp+8]
  1000B53D: 88 02              mov         byte ptr [edx],al
  1000B53F: FF 01              inc         dword ptr [ecx]
  1000B541: 0F B6 C0           movzx       eax,al
  1000B544: EB 0B              jmp         1000B551
  1000B546: 51                 push        ecx
  1000B547: FF 75 08           push        dword ptr [ebp+8]
  1000B54A: E8 85 F7 FF FF     call        1000ACD4
  1000B54F: 59                 pop         ecx
  1000B550: 59                 pop         ecx
  1000B551: 83 F8 FF           cmp         eax,0FFFFFFFFh
  1000B554: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  1000B557: 75 05              jne         1000B55E
  1000B559: 83 08 FF           or          dword ptr [eax],0FFFFFFFFh
  1000B55C: 5D                 pop         ebp
  1000B55D: C3                 ret
  1000B55E: FF 00              inc         dword ptr [eax]
  1000B560: 5D                 pop         ebp
  1000B561: C3                 ret
  1000B562: 56                 push        esi
  1000B563: 57                 push        edi
  1000B564: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1000B568: 8B C7              mov         eax,edi
  1000B56A: 4F                 dec         edi
  1000B56B: 85 C0              test        eax,eax
  1000B56D: 7E 21              jle         1000B590
  1000B56F: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1000B573: 56                 push        esi
  1000B574: FF 74 24 18        push        dword ptr [esp+18h]
  1000B578: FF 74 24 14        push        dword ptr [esp+14h]
  1000B57C: E8 AC FF FF FF     call        1000B52D
  1000B581: 83 C4 0C           add         esp,0Ch
  1000B584: 83 3E FF           cmp         dword ptr [esi],0FFFFFFFFh
  1000B587: 74 07              je          1000B590
  1000B589: 8B C7              mov         eax,edi
  1000B58B: 4F                 dec         edi
  1000B58C: 85 C0              test        eax,eax
  1000B58E: 7F E3              jg          1000B573
  1000B590: 5F                 pop         edi
  1000B591: 5E                 pop         esi
  1000B592: C3                 ret
  1000B593: 53                 push        ebx
  1000B594: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  1000B598: 8B C3              mov         eax,ebx
  1000B59A: 4B                 dec         ebx
  1000B59B: 56                 push        esi
  1000B59C: 57                 push        edi
  1000B59D: 85 C0              test        eax,eax
  1000B59F: 7E 26              jle         1000B5C7
  1000B5A1: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1000B5A5: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1000B5A9: 0F BE 06           movsx       eax,byte ptr [esi]
  1000B5AC: 57                 push        edi
  1000B5AD: 46                 inc         esi
  1000B5AE: FF 74 24 1C        push        dword ptr [esp+1Ch]
  1000B5B2: 50                 push        eax
  1000B5B3: E8 75 FF FF FF     call        1000B52D
  1000B5B8: 83 C4 0C           add         esp,0Ch
  1000B5BB: 83 3F FF           cmp         dword ptr [edi],0FFFFFFFFh
  1000B5BE: 74 07              je          1000B5C7
  1000B5C0: 8B C3              mov         eax,ebx
  1000B5C2: 4B                 dec         ebx
  1000B5C3: 85 C0              test        eax,eax
  1000B5C5: 7F E2              jg          1000B5A9
  1000B5C7: 5F                 pop         edi
  1000B5C8: 5E                 pop         esi
  1000B5C9: 5B                 pop         ebx
  1000B5CA: C3                 ret
  1000B5CB: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B5CF: 83 00 04           add         dword ptr [eax],4
  1000B5D2: 8B 00              mov         eax,dword ptr [eax]
  1000B5D4: 8B 40 FC           mov         eax,dword ptr [eax-4]
  1000B5D7: C3                 ret
  1000B5D8: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B5DC: 83 00 08           add         dword ptr [eax],8
  1000B5DF: 8B 08              mov         ecx,dword ptr [eax]
  1000B5E1: 8B 41 F8           mov         eax,dword ptr [ecx-8]
  1000B5E4: 8B 51 FC           mov         edx,dword ptr [ecx-4]
  1000B5E7: C3                 ret
  1000B5E8: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B5EC: 83 00 04           add         dword ptr [eax],4
  1000B5EF: 8B 00              mov         eax,dword ptr [eax]
  1000B5F1: 66 8B 40 FC        mov         ax,word ptr [eax-4]
  1000B5F5: C3                 ret
  1000B5F6: 55                 push        ebp
  1000B5F7: 8B EC              mov         ebp,esp
  1000B5F9: 6A FF              push        0FFFFFFFFh
  1000B5FB: 68 88 A8 01 10     push        1001A888h
  1000B600: 68 30 B9 00 10     push        1000B930h
  1000B605: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000B60B: 50                 push        eax
  1000B60C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000B613: 83 EC 28           sub         esp,28h
  1000B616: 53                 push        ebx
  1000B617: 56                 push        esi
  1000B618: 57                 push        edi
  1000B619: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000B61C: 33 FF              xor         edi,edi
  1000B61E: 3B DF              cmp         ebx,edi
  1000B620: 75 0E              jne         1000B630
  1000B622: FF 75 0C           push        dword ptr [ebp+0Ch]
  1000B625: E8 39 CF FF FF     call        10008563
  1000B62A: 59                 pop         ecx
  1000B62B: E9 E6 02 00 00     jmp         1000B916
  1000B630: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000B633: 3B F7              cmp         esi,edi
  1000B635: 75 0C              jne         1000B643
  1000B637: 53                 push        ebx
  1000B638: E8 60 D0 FF FF     call        1000869D
  1000B63D: 59                 pop         ecx
  1000B63E: E9 D1 02 00 00     jmp         1000B914
  1000B643: A1 2C 4E 02 10     mov         eax,dword ptr ds:[10024E2Ch]
  1000B648: 83 F8 03           cmp         eax,3
  1000B64B: 0F 85 39 01 00 00  jne         1000B78A
  1000B651: 89 7D DC           mov         dword ptr [ebp-24h],edi
  1000B654: 83 FE E0           cmp         esi,0FFFFFFE0h
  1000B657: 0F 87 F1 00 00 00  ja          1000B74E
  1000B65D: 6A 09              push        9
  1000B65F: E8 6F F5 FF FF     call        1000ABD3
  1000B664: 59                 pop         ecx
  1000B665: 89 7D FC           mov         dword ptr [ebp-4],edi
  1000B668: 53                 push        ebx
  1000B669: E8 0D 0F 00 00     call        1000C57B
  1000B66E: 59                 pop         ecx
  1000B66F: 89 45 D8           mov         dword ptr [ebp-28h],eax
  1000B672: 3B C7              cmp         eax,edi
  1000B674: 0F 84 A4 00 00 00  je          1000B71E
  1000B67A: 3B 35 24 4E 02 10  cmp         esi,dword ptr ds:[10024E24h]
  1000B680: 77 4C              ja          1000B6CE
  1000B682: 56                 push        esi
  1000B683: 53                 push        ebx
  1000B684: 50                 push        eax
  1000B685: E8 FA 16 00 00     call        1000CD84
  1000B68A: 83 C4 0C           add         esp,0Ch
  1000B68D: 85 C0              test        eax,eax
  1000B68F: 74 05              je          1000B696
  1000B691: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  1000B694: EB 38              jmp         1000B6CE
  1000B696: 56                 push        esi
  1000B697: E8 33 12 00 00     call        1000C8CF
  1000B69C: 59                 pop         ecx
  1000B69D: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B6A0: 3B C7              cmp         eax,edi
  1000B6A2: 74 2A              je          1000B6CE
  1000B6A4: 8B 43 FC           mov         eax,dword ptr [ebx-4]
  1000B6A7: 48                 dec         eax
  1000B6A8: 89 45 E0           mov         dword ptr [ebp-20h],eax
  1000B6AB: 3B C6              cmp         eax,esi
  1000B6AD: 72 02              jb          1000B6B1
  1000B6AF: 8B C6              mov         eax,esi
  1000B6B1: 50                 push        eax
  1000B6B2: 53                 push        ebx
  1000B6B3: FF 75 DC           push        dword ptr [ebp-24h]
  1000B6B6: E8 D5 D0 FF FF     call        10008790
  1000B6BB: 53                 push        ebx
  1000B6BC: E8 BA 0E 00 00     call        1000C57B
  1000B6C1: 89 45 D8           mov         dword ptr [ebp-28h],eax
  1000B6C4: 53                 push        ebx
  1000B6C5: 50                 push        eax
  1000B6C6: E8 DB 0E 00 00     call        1000C5A6
  1000B6CB: 83 C4 18           add         esp,18h
  1000B6CE: 39 7D DC           cmp         dword ptr [ebp-24h],edi
  1000B6D1: 75 4B              jne         1000B71E
  1000B6D3: 3B F7              cmp         esi,edi
  1000B6D5: 75 06              jne         1000B6DD
  1000B6D7: 6A 01              push        1
  1000B6D9: 5E                 pop         esi
  1000B6DA: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000B6DD: 83 C6 0F           add         esi,0Fh
  1000B6E0: 83 E6 F0           and         esi,0FFFFFFF0h
  1000B6E3: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000B6E6: 56                 push        esi
  1000B6E7: 57                 push        edi
  1000B6E8: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000B6EE: FF 15 A0 90 01 10  call        dword ptr ds:[100190A0h]    ; KERNEL32.dll!HeapAlloc
  1000B6F4: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B6F7: 3B C7              cmp         eax,edi
  1000B6F9: 74 23              je          1000B71E
  1000B6FB: 8B 43 FC           mov         eax,dword ptr [ebx-4]
  1000B6FE: 48                 dec         eax
  1000B6FF: 89 45 E0           mov         dword ptr [ebp-20h],eax
  1000B702: 3B C6              cmp         eax,esi
  1000B704: 72 02              jb          1000B708
  1000B706: 8B C6              mov         eax,esi
  1000B708: 50                 push        eax
  1000B709: 53                 push        ebx
  1000B70A: FF 75 DC           push        dword ptr [ebp-24h]
  1000B70D: E8 7E D0 FF FF     call        10008790
  1000B712: 53                 push        ebx
  1000B713: FF 75 D8           push        dword ptr [ebp-28h]
  1000B716: E8 8B 0E 00 00     call        1000C5A6
  1000B71B: 83 C4 14           add         esp,14h
  1000B71E: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000B722: E8 5A 00 00 00     call        1000B781
  1000B727: 39 7D D8           cmp         dword ptr [ebp-28h],edi
  1000B72A: 75 22              jne         1000B74E
  1000B72C: 3B F7              cmp         esi,edi
  1000B72E: 75 03              jne         1000B733
  1000B730: 6A 01              push        1
  1000B732: 5E                 pop         esi
  1000B733: 83 C6 0F           add         esi,0Fh
  1000B736: 83 E6 F0           and         esi,0FFFFFFF0h
  1000B739: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000B73C: 56                 push        esi
  1000B73D: 53                 push        ebx
  1000B73E: 57                 push        edi
  1000B73F: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000B745: FF 15 B8 90 01 10  call        dword ptr ds:[100190B8h]    ; KERNEL32.dll!HeapReAlloc
  1000B74B: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B74E: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  1000B751: 3B C7              cmp         eax,edi
  1000B753: 0F 85 BD 01 00 00  jne         1000B916
  1000B759: 39 3D 54 3C 02 10  cmp         dword ptr ds:[10023C54h],edi
  1000B75F: 0F 84 B1 01 00 00  je          1000B916
  1000B765: 56                 push        esi
  1000B766: E8 AD 0D 00 00     call        1000C518
  1000B76B: 59                 pop         ecx
  1000B76C: 85 C0              test        eax,eax
  1000B76E: 0F 85 DD FE FF FF  jne         1000B651
  1000B774: E9 9B 01 00 00     jmp         1000B914
  1000B779: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000B77C: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000B77F: 33 FF              xor         edi,edi
  1000B781: 6A 09              push        9
  1000B783: E8 AC F4 FF FF     call        1000AC34
  1000B788: 59                 pop         ecx
  1000B789: C3                 ret
  1000B78A: 83 F8 02           cmp         eax,2
  1000B78D: 0F 85 47 01 00 00  jne         1000B8DA
  1000B793: 83 FE E0           cmp         esi,0FFFFFFE0h
  1000B796: 77 12              ja          1000B7AA
  1000B798: 3B F7              cmp         esi,edi
  1000B79A: 76 08              jbe         1000B7A4
  1000B79C: 83 C6 0F           add         esi,0Fh
  1000B79F: 83 E6 F0           and         esi,0FFFFFFF0h
  1000B7A2: EB 03              jmp         1000B7A7
  1000B7A4: 6A 10              push        10h
  1000B7A6: 5E                 pop         esi
  1000B7A7: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000B7AA: 89 7D DC           mov         dword ptr [ebp-24h],edi
  1000B7AD: 83 FE E0           cmp         esi,0FFFFFFE0h
  1000B7B0: 0F 87 F3 00 00 00  ja          1000B8A9
  1000B7B6: 6A 09              push        9
  1000B7B8: E8 16 F4 FF FF     call        1000ABD3
  1000B7BD: 59                 pop         ecx
  1000B7BE: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  1000B7C5: 8D 45 D4           lea         eax,[ebp-2Ch]
  1000B7C8: 50                 push        eax
  1000B7C9: 8D 45 C8           lea         eax,[ebp-38h]
  1000B7CC: 50                 push        eax
  1000B7CD: 53                 push        ebx
  1000B7CE: E8 03 1B 00 00     call        1000D2D6
  1000B7D3: 83 C4 0C           add         esp,0Ch
  1000B7D6: 8B F8              mov         edi,eax
  1000B7D8: 89 7D D0           mov         dword ptr [ebp-30h],edi
  1000B7DB: 85 FF              test        edi,edi
  1000B7DD: 0F 84 AA 00 00 00  je          1000B88D
  1000B7E3: 3B 35 74 0E 02 10  cmp         esi,dword ptr ds:[10020E74h]
  1000B7E9: 73 5C              jae         1000B847
  1000B7EB: 8B DE              mov         ebx,esi
  1000B7ED: C1 EB 04           shr         ebx,4
  1000B7F0: 53                 push        ebx
  1000B7F1: 57                 push        edi
  1000B7F2: FF 75 D4           push        dword ptr [ebp-2Ch]
  1000B7F5: FF 75 C8           push        dword ptr [ebp-38h]
  1000B7F8: E8 A1 1E 00 00     call        1000D69E
  1000B7FD: 83 C4 10           add         esp,10h
  1000B800: 85 C0              test        eax,eax
  1000B802: 74 08              je          1000B80C
  1000B804: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000B807: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B80A: EB 38              jmp         1000B844
  1000B80C: 53                 push        ebx
  1000B80D: E8 60 1B 00 00     call        1000D372
  1000B812: 59                 pop         ecx
  1000B813: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B816: 85 C0              test        eax,eax
  1000B818: 74 2A              je          1000B844
  1000B81A: 0F B6 07           movzx       eax,byte ptr [edi]
  1000B81D: C1 E0 04           shl         eax,4
  1000B820: 89 45 CC           mov         dword ptr [ebp-34h],eax
  1000B823: 3B C6              cmp         eax,esi
  1000B825: 72 02              jb          1000B829
  1000B827: 8B C6              mov         eax,esi
  1000B829: 50                 push        eax
  1000B82A: FF 75 08           push        dword ptr [ebp+8]
  1000B82D: FF 75 DC           push        dword ptr [ebp-24h]
  1000B830: E8 5B CF FF FF     call        10008790
  1000B835: 57                 push        edi
  1000B836: FF 75 D4           push        dword ptr [ebp-2Ch]
  1000B839: FF 75 C8           push        dword ptr [ebp-38h]
  1000B83C: E8 EC 1A 00 00     call        1000D32D
  1000B841: 83 C4 18           add         esp,18h
  1000B844: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000B847: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  1000B84B: 75 53              jne         1000B8A0
  1000B84D: 56                 push        esi
  1000B84E: 6A 00              push        0
  1000B850: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000B856: FF 15 A0 90 01 10  call        dword ptr ds:[100190A0h]    ; KERNEL32.dll!HeapAlloc
  1000B85C: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B85F: 85 C0              test        eax,eax
  1000B861: 74 3D              je          1000B8A0
  1000B863: 0F B6 07           movzx       eax,byte ptr [edi]
  1000B866: C1 E0 04           shl         eax,4
  1000B869: 89 45 CC           mov         dword ptr [ebp-34h],eax
  1000B86C: 3B C6              cmp         eax,esi
  1000B86E: 72 02              jb          1000B872
  1000B870: 8B C6              mov         eax,esi
  1000B872: 50                 push        eax
  1000B873: 53                 push        ebx
  1000B874: FF 75 DC           push        dword ptr [ebp-24h]
  1000B877: E8 14 CF FF FF     call        10008790
  1000B87C: 57                 push        edi
  1000B87D: FF 75 D4           push        dword ptr [ebp-2Ch]
  1000B880: FF 75 C8           push        dword ptr [ebp-38h]
  1000B883: E8 A5 1A 00 00     call        1000D32D
  1000B888: 83 C4 18           add         esp,18h
  1000B88B: EB 13              jmp         1000B8A0
  1000B88D: 56                 push        esi
  1000B88E: 53                 push        ebx
  1000B88F: 6A 00              push        0
  1000B891: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000B897: FF 15 B8 90 01 10  call        dword ptr ds:[100190B8h]    ; KERNEL32.dll!HeapReAlloc
  1000B89D: 89 45 DC           mov         dword ptr [ebp-24h],eax
  1000B8A0: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  1000B8A4: E8 26 00 00 00     call        1000B8CF
  1000B8A9: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  1000B8AC: 3B C7              cmp         eax,edi
  1000B8AE: 75 66              jne         1000B916
  1000B8B0: 39 3D 54 3C 02 10  cmp         dword ptr ds:[10023C54h],edi
  1000B8B6: 74 5E              je          1000B916
  1000B8B8: 56                 push        esi
  1000B8B9: E8 5A 0C 00 00     call        1000C518
  1000B8BE: 59                 pop         ecx
  1000B8BF: 85 C0              test        eax,eax
  1000B8C1: 0F 85 E3 FE FF FF  jne         1000B7AA
  1000B8C7: EB 4B              jmp         1000B914
  1000B8C9: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000B8CC: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000B8CF: 6A 09              push        9
  1000B8D1: E8 5E F3 FF FF     call        1000AC34
  1000B8D6: 59                 pop         ecx
  1000B8D7: 33 FF              xor         edi,edi
  1000B8D9: C3                 ret
  1000B8DA: 33 C0              xor         eax,eax
  1000B8DC: 83 FE E0           cmp         esi,0FFFFFFE0h
  1000B8DF: 77 1C              ja          1000B8FD
  1000B8E1: 3B F7              cmp         esi,edi
  1000B8E3: 75 03              jne         1000B8E8
  1000B8E5: 6A 01              push        1
  1000B8E7: 5E                 pop         esi
  1000B8E8: 83 C6 0F           add         esi,0Fh
  1000B8EB: 83 E6 F0           and         esi,0FFFFFFF0h
  1000B8EE: 56                 push        esi
  1000B8EF: 53                 push        ebx
  1000B8F0: 57                 push        edi
  1000B8F1: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000B8F7: FF 15 B8 90 01 10  call        dword ptr ds:[100190B8h]    ; KERNEL32.dll!HeapReAlloc
  1000B8FD: 3B C7              cmp         eax,edi
  1000B8FF: 75 15              jne         1000B916
  1000B901: 39 3D 54 3C 02 10  cmp         dword ptr ds:[10023C54h],edi
  1000B907: 74 0D              je          1000B916
  1000B909: 56                 push        esi
  1000B90A: E8 09 0C 00 00     call        1000C518
  1000B90F: 59                 pop         ecx
  1000B910: 85 C0              test        eax,eax
  1000B912: 75 C6              jne         1000B8DA
  1000B914: 33 C0              xor         eax,eax
  1000B916: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B919: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000B920: 5F                 pop         edi
  1000B921: 5E                 pop         esi
  1000B922: 5B                 pop         ebx
  1000B923: C9                 leave
  1000B924: C3                 ret
  1000B925: CC                 int         3
  1000B926: CC                 int         3
  1000B927: CC                 int         3
  1000B928: 56                 push        esi
  1000B929: 43                 inc         ebx
  1000B92A: 32 30              xor         dh,byte ptr [eax]
  1000B92C: 58                 pop         eax
  1000B92D: 43                 inc         ebx
  1000B92E: 30 30              xor         byte ptr [eax],dh
  1000B930: 55                 push        ebp
  1000B931: 8B EC              mov         ebp,esp
  1000B933: 83 EC 08           sub         esp,8
  1000B936: 53                 push        ebx
  1000B937: 56                 push        esi
  1000B938: 57                 push        edi
  1000B939: 55                 push        ebp
  1000B93A: FC                 cld
  1000B93B: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  1000B93E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000B941: F7 40 04 06 00 00  test        dword ptr [eax+4],6
            00
  1000B948: 0F 85 82 00 00 00  jne         1000B9D0
  1000B94E: 89 45 F8           mov         dword ptr [ebp-8],eax
  1000B951: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  1000B954: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000B957: 8D 45 F8           lea         eax,[ebp-8]
  1000B95A: 89 43 FC           mov         dword ptr [ebx-4],eax
  1000B95D: 8B 73 0C           mov         esi,dword ptr [ebx+0Ch]
  1000B960: 8B 7B 08           mov         edi,dword ptr [ebx+8]
  1000B963: 83 FE FF           cmp         esi,0FFFFFFFFh
  1000B966: 74 61              je          1000B9C9
  1000B968: 8D 0C 76           lea         ecx,[esi+esi*2]
  1000B96B: 83 7C 8F 04 00     cmp         dword ptr [edi+ecx*4+4],0
  1000B970: 74 45              je          1000B9B7
  1000B972: 56                 push        esi
  1000B973: 55                 push        ebp
  1000B974: 8D 6B 10           lea         ebp,[ebx+10h]
  1000B977: FF 54 8F 04        call        dword ptr [edi+ecx*4+4]
  1000B97B: 5D                 pop         ebp
  1000B97C: 5E                 pop         esi
  1000B97D: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  1000B980: 0B C0              or          eax,eax
  1000B982: 74 33              je          1000B9B7
  1000B984: 78 3C              js          1000B9C2
  1000B986: 8B 7B 08           mov         edi,dword ptr [ebx+8]
  1000B989: 53                 push        ebx
  1000B98A: E8 E1 C2 FF FF     call        10007C70
  1000B98F: 83 C4 04           add         esp,4
  1000B992: 8D 6B 10           lea         ebp,[ebx+10h]
  1000B995: 56                 push        esi
  1000B996: 53                 push        ebx
  1000B997: E8 16 C3 FF FF     call        10007CB2
  1000B99C: 83 C4 08           add         esp,8
  1000B99F: 8D 0C 76           lea         ecx,[esi+esi*2]
  1000B9A2: 6A 01              push        1
  1000B9A4: 8B 44 8F 08        mov         eax,dword ptr [edi+ecx*4+8]
  1000B9A8: E8 99 C3 FF FF     call        10007D46
  1000B9AD: 8B 04 8F           mov         eax,dword ptr [edi+ecx*4]
  1000B9B0: 89 43 0C           mov         dword ptr [ebx+0Ch],eax
  1000B9B3: FF 54 8F 08        call        dword ptr [edi+ecx*4+8]
  1000B9B7: 8B 7B 08           mov         edi,dword ptr [ebx+8]
  1000B9BA: 8D 0C 76           lea         ecx,[esi+esi*2]
  1000B9BD: 8B 34 8F           mov         esi,dword ptr [edi+ecx*4]
  1000B9C0: EB A1              jmp         1000B963
  1000B9C2: B8 00 00 00 00     mov         eax,0
  1000B9C7: EB 1C              jmp         1000B9E5
  1000B9C9: B8 01 00 00 00     mov         eax,1
  1000B9CE: EB 15              jmp         1000B9E5
  1000B9D0: 55                 push        ebp
  1000B9D1: 8D 6B 10           lea         ebp,[ebx+10h]
  1000B9D4: 6A FF              push        0FFFFFFFFh
  1000B9D6: 53                 push        ebx
  1000B9D7: E8 D6 C2 FF FF     call        10007CB2
  1000B9DC: 83 C4 08           add         esp,8
  1000B9DF: 5D                 pop         ebp
  1000B9E0: B8 01 00 00 00     mov         eax,1
  1000B9E5: 5D                 pop         ebp
  1000B9E6: 5F                 pop         edi
  1000B9E7: 5E                 pop         esi
  1000B9E8: 5B                 pop         ebx
  1000B9E9: 8B E5              mov         esp,ebp
  1000B9EB: 5D                 pop         ebp
  1000B9EC: C3                 ret
  1000B9ED: 55                 push        ebp
  1000B9EE: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000B9F2: 8B 29              mov         ebp,dword ptr [ecx]
  1000B9F4: 8B 41 1C           mov         eax,dword ptr [ecx+1Ch]
  1000B9F7: 50                 push        eax
  1000B9F8: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1000B9FB: 50                 push        eax
  1000B9FC: E8 B1 C2 FF FF     call        10007CB2
  1000BA01: 83 C4 08           add         esp,8
  1000BA04: 5D                 pop         ebp
  1000BA05: C2 04 00           ret         4
  1000BA08: 55                 push        ebp
  1000BA09: 8B EC              mov         ebp,esp
  1000BA0B: 83 EC 24           sub         esp,24h
  1000BA0E: 53                 push        ebx
  1000BA0F: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000BA12: 81 EB 6C 07 00 00  sub         ebx,76Ch
  1000BA18: 83 FB 46           cmp         ebx,46h
  1000BA1B: 0F 8C A3 00 00 00  jl          1000BAC4
  1000BA21: 81 FB 8A 00 00 00  cmp         ebx,8Ah
  1000BA27: 0F 8F 97 00 00 00  jg          1000BAC4
  1000BA2D: 56                 push        esi
  1000BA2E: 57                 push        edi
  1000BA2F: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1000BA32: 8B 34 BD 0C 12 02  mov         esi,dword ptr [edi*4+1002120Ch]
            10
  1000BA39: 03 75 10           add         esi,dword ptr [ebp+10h]
  1000BA3C: F6 C3 03           test        bl,3
  1000BA3F: 75 06              jne         1000BA47
  1000BA41: 83 FF 02           cmp         edi,2
  1000BA44: 7E 01              jle         1000BA47
  1000BA46: 46                 inc         esi
  1000BA47: E8 E5 25 00 00     call        1000E031
  1000BA4C: 8B C3              mov         eax,ebx
  1000BA4E: 8D 4B FF           lea         ecx,[ebx-1]
  1000BA51: 69 C0 6D 01 00 00  imul        eax,eax,16Dh
  1000BA57: C1 F9 02           sar         ecx,2
  1000BA5A: 8B D6              mov         edx,esi
  1000BA5C: 89 75 F8           mov         dword ptr [ebp-8],esi
  1000BA5F: 03 D1              add         edx,ecx
  1000BA61: 89 5D F0           mov         dword ptr [ebp-10h],ebx
  1000BA64: 03 C2              add         eax,edx
  1000BA66: 8B 55 1C           mov         edx,dword ptr [ebp+1Ch]
  1000BA69: 8D 0C 40           lea         ecx,[eax+eax*2]
  1000BA6C: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1000BA6F: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  1000BA72: 8D 0C C8           lea         ecx,[eax+ecx*8]
  1000BA75: 6B C9 3C           imul        ecx,ecx,3Ch
  1000BA78: 03 4D 18           add         ecx,dword ptr [ebp+18h]
  1000BA7B: 6B C9 3C           imul        ecx,ecx,3Ch
  1000BA7E: 03 0D 28 11 02 10  add         ecx,dword ptr ds:[10021128h]
  1000BA84: 4F                 dec         edi
  1000BA85: 83 7D 20 01        cmp         dword ptr [ebp+20h],1
  1000BA89: 89 7D EC           mov         dword ptr [ebp-14h],edi
  1000BA8C: 5F                 pop         edi
  1000BA8D: 5E                 pop         esi
  1000BA8E: 8D 8C 11 80 81 55  lea         ecx,[ecx+edx+7C558180h]
            7C
  1000BA95: 89 4D 08           mov         dword ptr [ebp+8],ecx
  1000BA98: 74 20              je          1000BABA
  1000BA9A: 83 7D 20 FF        cmp         dword ptr [ebp+20h],0FFFFFFFFh
  1000BA9E: 75 20              jne         1000BAC0
  1000BAA0: 83 3D 2C 11 02 10  cmp         dword ptr ds:[1002112Ch],0
            00
  1000BAA7: 74 17              je          1000BAC0
  1000BAA9: 8D 45 DC           lea         eax,[ebp-24h]
  1000BAAC: 50                 push        eax
  1000BAAD: E8 34 28 00 00     call        1000E2E6
  1000BAB2: 59                 pop         ecx
  1000BAB3: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000BAB6: 85 C0              test        eax,eax
  1000BAB8: 74 06              je          1000BAC0
  1000BABA: 03 0D 30 11 02 10  add         ecx,dword ptr ds:[10021130h]
  1000BAC0: 8B C1              mov         eax,ecx
  1000BAC2: EB 03              jmp         1000BAC7
  1000BAC4: 83 C8 FF           or          eax,0FFFFFFFFh
  1000BAC7: 5B                 pop         ebx
  1000BAC8: C9                 leave
  1000BAC9: C3                 ret
  1000BACA: 55                 push        ebp
  1000BACB: 8B EC              mov         ebp,esp
  1000BACD: 83 EC 48           sub         esp,48h
  1000BAD0: 53                 push        ebx
  1000BAD1: 56                 push        esi
  1000BAD2: 57                 push        edi
  1000BAD3: 68 80 04 00 00     push        480h
  1000BAD8: E8 86 CA FF FF     call        10008563
  1000BADD: 8B F0              mov         esi,eax
  1000BADF: 59                 pop         ecx
  1000BAE0: 85 F6              test        esi,esi
  1000BAE2: 75 08              jne         1000BAEC
  1000BAE4: 6A 1B              push        1Bh
  1000BAE6: E8 45 CA FF FF     call        10008530
  1000BAEB: 59                 pop         ecx
  1000BAEC: 89 35 40 4E 02 10  mov         dword ptr ds:[10024E40h],esi
  1000BAF2: C7 05 40 4F 02 10  mov         dword ptr ds:[10024F40h],20h
            20 00 00 00
  1000BAFC: 8D 86 80 04 00 00  lea         eax,[esi+00000480h]
  1000BB02: 3B F0              cmp         esi,eax
  1000BB04: 73 1E              jae         1000BB24
  1000BB06: 80 66 04 00        and         byte ptr [esi+4],0
  1000BB0A: 83 0E FF           or          dword ptr [esi],0FFFFFFFFh
  1000BB0D: 83 66 08 00        and         dword ptr [esi+8],0
  1000BB11: C6 46 05 0A        mov         byte ptr [esi+5],0Ah
  1000BB15: A1 40 4E 02 10     mov         eax,dword ptr ds:[10024E40h]
  1000BB1A: 83 C6 24           add         esi,24h
  1000BB1D: 05 80 04 00 00     add         eax,480h
  1000BB22: EB DE              jmp         1000BB02
  1000BB24: 8D 45 B8           lea         eax,[ebp-48h]
  1000BB27: 50                 push        eax
  1000BB28: FF 15 00 92 01 10  call        dword ptr ds:[10019200h]    ; KERNEL32.dll!GetStartupInfoA
  1000BB2E: 66 83 7D EA 00     cmp         word ptr [ebp-16h],0
  1000BB33: 0F 84 D1 00 00 00  je          1000BC0A
  1000BB39: 8B 45 EC           mov         eax,dword ptr [ebp-14h]
  1000BB3C: 85 C0              test        eax,eax
  1000BB3E: 0F 84 C6 00 00 00  je          1000BC0A
  1000BB44: 8B 38              mov         edi,dword ptr [eax]
  1000BB46: 8D 58 04           lea         ebx,[eax+4]
  1000BB49: 8D 04 3B           lea         eax,[ebx+edi]
  1000BB4C: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000BB4F: B8 00 08 00 00     mov         eax,800h
  1000BB54: 3B F8              cmp         edi,eax
  1000BB56: 7C 02              jl          1000BB5A
  1000BB58: 8B F8              mov         edi,eax
  1000BB5A: 39 3D 40 4F 02 10  cmp         dword ptr ds:[10024F40h],edi
  1000BB60: 7D 56              jge         1000BBB8
  1000BB62: BE 44 4E 02 10     mov         esi,10024E44h
  1000BB67: 68 80 04 00 00     push        480h
  1000BB6C: E8 F2 C9 FF FF     call        10008563
  1000BB71: 85 C0              test        eax,eax
  1000BB73: 59                 pop         ecx
  1000BB74: 74 3C              je          1000BBB2
  1000BB76: 83 05 40 4F 02 10  add         dword ptr ds:[10024F40h],20h
            20
  1000BB7D: 89 06              mov         dword ptr [esi],eax
  1000BB7F: 8D 88 80 04 00 00  lea         ecx,[eax+00000480h]
  1000BB85: 3B C1              cmp         eax,ecx
  1000BB87: 73 1C              jae         1000BBA5
  1000BB89: 80 60 04 00        and         byte ptr [eax+4],0
  1000BB8D: 83 08 FF           or          dword ptr [eax],0FFFFFFFFh
  1000BB90: 83 60 08 00        and         dword ptr [eax+8],0
  1000BB94: C6 40 05 0A        mov         byte ptr [eax+5],0Ah
  1000BB98: 8B 0E              mov         ecx,dword ptr [esi]
  1000BB9A: 83 C0 24           add         eax,24h
  1000BB9D: 81 C1 80 04 00 00  add         ecx,480h
  1000BBA3: EB E0              jmp         1000BB85
  1000BBA5: 83 C6 04           add         esi,4
  1000BBA8: 39 3D 40 4F 02 10  cmp         dword ptr ds:[10024F40h],edi
  1000BBAE: 7C B7              jl          1000BB67
  1000BBB0: EB 06              jmp         1000BBB8
  1000BBB2: 8B 3D 40 4F 02 10  mov         edi,dword ptr ds:[10024F40h]
  1000BBB8: 33 F6              xor         esi,esi
  1000BBBA: 85 FF              test        edi,edi
  1000BBBC: 7E 4C              jle         1000BC0A
  1000BBBE: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1000BBC1: 8B 08              mov         ecx,dword ptr [eax]
  1000BBC3: 83 F9 FF           cmp         ecx,0FFFFFFFFh
  1000BBC6: 74 38              je          1000BC00
  1000BBC8: 8A 03              mov         al,byte ptr [ebx]
  1000BBCA: A8 01              test        al,1
  1000BBCC: 74 32              je          1000BC00
  1000BBCE: A8 08              test        al,8
  1000BBD0: 75 0B              jne         1000BBDD
  1000BBD2: 51                 push        ecx
  1000BBD3: FF 15 FC 91 01 10  call        dword ptr ds:[100191FCh]    ; KERNEL32.dll!GetFileType
  1000BBD9: 85 C0              test        eax,eax
  1000BBDB: 74 23              je          1000BC00
  1000BBDD: 8B CE              mov         ecx,esi
  1000BBDF: 8B C6              mov         eax,esi
  1000BBE1: C1 F9 05           sar         ecx,5
  1000BBE4: 83 E0 1F           and         eax,1Fh
  1000BBE7: 8B 0C 8D 40 4E 02  mov         ecx,dword ptr [ecx*4+10024E40h]
            10
  1000BBEE: 8D 04 C0           lea         eax,[eax+eax*8]
  1000BBF1: 8D 04 81           lea         eax,[ecx+eax*4]
  1000BBF4: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000BBF7: 8B 09              mov         ecx,dword ptr [ecx]
  1000BBF9: 89 08              mov         dword ptr [eax],ecx
  1000BBFB: 8A 0B              mov         cl,byte ptr [ebx]
  1000BBFD: 88 48 04           mov         byte ptr [eax+4],cl
  1000BC00: 83 45 FC 04        add         dword ptr [ebp-4],4
  1000BC04: 46                 inc         esi
  1000BC05: 43                 inc         ebx
  1000BC06: 3B F7              cmp         esi,edi
  1000BC08: 7C B4              jl          1000BBBE
  1000BC0A: 33 DB              xor         ebx,ebx
  1000BC0C: 8B 0D 40 4E 02 10  mov         ecx,dword ptr ds:[10024E40h]
  1000BC12: 8D 04 DB           lea         eax,[ebx+ebx*8]
  1000BC15: 83 3C 81 FF        cmp         dword ptr [ecx+eax*4],0FFFFFFFFh
  1000BC19: 8D 34 81           lea         esi,[ecx+eax*4]
  1000BC1C: 75 4D              jne         1000BC6B
  1000BC1E: 85 DB              test        ebx,ebx
  1000BC20: C6 46 04 81        mov         byte ptr [esi+4],81h
  1000BC24: 75 05              jne         1000BC2B
  1000BC26: 6A F6              push        0FFFFFFF6h
  1000BC28: 58                 pop         eax
  1000BC29: EB 0A              jmp         1000BC35
  1000BC2B: 8B C3              mov         eax,ebx
  1000BC2D: 48                 dec         eax
  1000BC2E: F7 D8              neg         eax
  1000BC30: 1B C0              sbb         eax,eax
  1000BC32: 83 C0 F5           add         eax,0FFFFFFF5h
  1000BC35: 50                 push        eax
  1000BC36: FF 15 84 91 01 10  call        dword ptr ds:[10019184h]    ; KERNEL32.dll!GetStdHandle
  1000BC3C: 8B F8              mov         edi,eax
  1000BC3E: 83 FF FF           cmp         edi,0FFFFFFFFh
  1000BC41: 74 17              je          1000BC5A
  1000BC43: 57                 push        edi
  1000BC44: FF 15 FC 91 01 10  call        dword ptr ds:[100191FCh]    ; KERNEL32.dll!GetFileType
  1000BC4A: 85 C0              test        eax,eax
  1000BC4C: 74 0C              je          1000BC5A
  1000BC4E: 25 FF 00 00 00     and         eax,0FFh
  1000BC53: 89 3E              mov         dword ptr [esi],edi
  1000BC55: 83 F8 02           cmp         eax,2
  1000BC58: 75 06              jne         1000BC60
  1000BC5A: 80 4E 04 40        or          byte ptr [esi+4],40h
  1000BC5E: EB 0F              jmp         1000BC6F
  1000BC60: 83 F8 03           cmp         eax,3
  1000BC63: 75 0A              jne         1000BC6F
  1000BC65: 80 4E 04 08        or          byte ptr [esi+4],8
  1000BC69: EB 04              jmp         1000BC6F
  1000BC6B: 80 4E 04 80        or          byte ptr [esi+4],80h
  1000BC6F: 43                 inc         ebx
  1000BC70: 83 FB 03           cmp         ebx,3
  1000BC73: 7C 97              jl          1000BC0C
  1000BC75: FF 35 40 4F 02 10  push        dword ptr ds:[10024F40h]
  1000BC7B: FF 15 70 91 01 10  call        dword ptr ds:[10019170h]    ; KERNEL32.dll!SetHandleCount
  1000BC81: 5F                 pop         edi
  1000BC82: 5E                 pop         esi
  1000BC83: 5B                 pop         ebx
  1000BC84: C9                 leave
  1000BC85: C3                 ret
  1000BC86: 53                 push        ebx
  1000BC87: 56                 push        esi
  1000BC88: 57                 push        edi
  1000BC89: BE 40 4E 02 10     mov         esi,10024E40h
  1000BC8E: 8B 06              mov         eax,dword ptr [esi]
  1000BC90: 85 C0              test        eax,eax
  1000BC92: 74 37              je          1000BCCB
  1000BC94: 8B F8              mov         edi,eax
  1000BC96: 05 80 04 00 00     add         eax,480h
  1000BC9B: 3B F8              cmp         edi,eax
  1000BC9D: 73 21              jae         1000BCC0
  1000BC9F: 8D 5F 0C           lea         ebx,[edi+0Ch]
  1000BCA2: 83 7B FC 00        cmp         dword ptr [ebx-4],0
  1000BCA6: 74 07              je          1000BCAF
  1000BCA8: 53                 push        ebx
  1000BCA9: FF 15 F0 91 01 10  call        dword ptr ds:[100191F0h]    ; KERNEL32.dll!DeleteCriticalSection
  1000BCAF: 8B 06              mov         eax,dword ptr [esi]
  1000BCB1: 83 C7 24           add         edi,24h
  1000BCB4: 05 80 04 00 00     add         eax,480h
  1000BCB9: 83 C3 24           add         ebx,24h
  1000BCBC: 3B F8              cmp         edi,eax
  1000BCBE: 72 E2              jb          1000BCA2
  1000BCC0: FF 36              push        dword ptr [esi]
  1000BCC2: E8 D6 C9 FF FF     call        1000869D
  1000BCC7: 83 26 00           and         dword ptr [esi],0
  1000BCCA: 59                 pop         ecx
  1000BCCB: 83 C6 04           add         esi,4
  1000BCCE: 81 FE 40 4F 02 10  cmp         esi,10024F40h
  1000BCD4: 7C B8              jl          1000BC8E
  1000BCD6: 5F                 pop         edi
  1000BCD7: 5E                 pop         esi
  1000BCD8: 5B                 pop         ebx
  1000BCD9: C3                 ret
  1000BCDA: 53                 push        ebx
  1000BCDB: 33 DB              xor         ebx,ebx
  1000BCDD: 39 1D 6C 51 02 10  cmp         dword ptr ds:[1002516Ch],ebx
  1000BCE3: 56                 push        esi
  1000BCE4: 57                 push        edi
  1000BCE5: 75 05              jne         1000BCEC
  1000BCE7: E8 64 DE FF FF     call        10009B50
  1000BCEC: 8B 35 64 3A 02 10  mov         esi,dword ptr ds:[10023A64h]
  1000BCF2: 33 FF              xor         edi,edi
  1000BCF4: 8A 06              mov         al,byte ptr [esi]
  1000BCF6: 3A C3              cmp         al,bl
  1000BCF8: 74 12              je          1000BD0C
  1000BCFA: 3C 3D              cmp         al,3Dh
  1000BCFC: 74 01              je          1000BCFF
  1000BCFE: 47                 inc         edi
  1000BCFF: 56                 push        esi
  1000BD00: E8 1B D3 FF FF     call        10009020
  1000BD05: 59                 pop         ecx
  1000BD06: 8D 74 06 01        lea         esi,[esi+eax+1]
  1000BD0A: EB E8              jmp         1000BCF4
  1000BD0C: 8D 04 BD 04 00 00  lea         eax,[edi*4+00000004h]
            00
  1000BD13: 50                 push        eax
  1000BD14: E8 4A C8 FF FF     call        10008563
  1000BD19: 8B F0              mov         esi,eax
  1000BD1B: 59                 pop         ecx
  1000BD1C: 3B F3              cmp         esi,ebx
  1000BD1E: 89 35 94 3A 02 10  mov         dword ptr ds:[10023A94h],esi
  1000BD24: 75 08              jne         1000BD2E
  1000BD26: 6A 09              push        9
  1000BD28: E8 03 C8 FF FF     call        10008530
  1000BD2D: 59                 pop         ecx
  1000BD2E: 8B 3D 64 3A 02 10  mov         edi,dword ptr ds:[10023A64h]
  1000BD34: 38 1F              cmp         byte ptr [edi],bl
  1000BD36: 74 39              je          1000BD71
  1000BD38: 55                 push        ebp
  1000BD39: 57                 push        edi
  1000BD3A: E8 E1 D2 FF FF     call        10009020
  1000BD3F: 8B E8              mov         ebp,eax
  1000BD41: 59                 pop         ecx
  1000BD42: 45                 inc         ebp
  1000BD43: 80 3F 3D           cmp         byte ptr [edi],3Dh
  1000BD46: 74 22              je          1000BD6A
  1000BD48: 55                 push        ebp
  1000BD49: E8 15 C8 FF FF     call        10008563
  1000BD4E: 3B C3              cmp         eax,ebx
  1000BD50: 59                 pop         ecx
  1000BD51: 89 06              mov         dword ptr [esi],eax
  1000BD53: 75 08              jne         1000BD5D
  1000BD55: 6A 09              push        9
  1000BD57: E8 D4 C7 FF FF     call        10008530
  1000BD5C: 59                 pop         ecx
  1000BD5D: 57                 push        edi
  1000BD5E: FF 36              push        dword ptr [esi]
  1000BD60: E8 3B 20 00 00     call        1000DDA0
  1000BD65: 59                 pop         ecx
  1000BD66: 83 C6 04           add         esi,4
  1000BD69: 59                 pop         ecx
  1000BD6A: 03 FD              add         edi,ebp
  1000BD6C: 38 1F              cmp         byte ptr [edi],bl
  1000BD6E: 75 C9              jne         1000BD39
  1000BD70: 5D                 pop         ebp
  1000BD71: FF 35 64 3A 02 10  push        dword ptr ds:[10023A64h]
  1000BD77: E8 21 C9 FF FF     call        1000869D
  1000BD7C: 59                 pop         ecx
  1000BD7D: 89 1D 64 3A 02 10  mov         dword ptr ds:[10023A64h],ebx
  1000BD83: 89 1E              mov         dword ptr [esi],ebx
  1000BD85: 5F                 pop         edi
  1000BD86: 5E                 pop         esi
  1000BD87: C7 05 68 51 02 10  mov         dword ptr ds:[10025168h],1
            01 00 00 00
  1000BD91: 5B                 pop         ebx
  1000BD92: C3                 ret
  1000BD93: 55                 push        ebp
  1000BD94: 8B EC              mov         ebp,esp
  1000BD96: 51                 push        ecx
  1000BD97: 51                 push        ecx
  1000BD98: 53                 push        ebx
  1000BD99: 33 DB              xor         ebx,ebx
  1000BD9B: 39 1D 6C 51 02 10  cmp         dword ptr ds:[1002516Ch],ebx
  1000BDA1: 56                 push        esi
  1000BDA2: 57                 push        edi
  1000BDA3: 75 05              jne         1000BDAA
  1000BDA5: E8 A6 DD FF FF     call        10009B50
  1000BDAA: BE 48 3B 02 10     mov         esi,10023B48h
  1000BDAF: 68 04 01 00 00     push        104h
  1000BDB4: 56                 push        esi
  1000BDB5: 53                 push        ebx
  1000BDB6: FF 15 98 91 01 10  call        dword ptr ds:[10019198h]    ; KERNEL32.dll!GetModuleFileNameA
  1000BDBC: A1 78 51 02 10     mov         eax,dword ptr ds:[10025178h]
  1000BDC1: 89 35 A4 3A 02 10  mov         dword ptr ds:[10023AA4h],esi
  1000BDC7: 8B FE              mov         edi,esi
  1000BDC9: 38 18              cmp         byte ptr [eax],bl
  1000BDCB: 74 02              je          1000BDCF
  1000BDCD: 8B F8              mov         edi,eax
  1000BDCF: 8D 45 F8           lea         eax,[ebp-8]
  1000BDD2: 50                 push        eax
  1000BDD3: 8D 45 FC           lea         eax,[ebp-4]
  1000BDD6: 50                 push        eax
  1000BDD7: 53                 push        ebx
  1000BDD8: 53                 push        ebx
  1000BDD9: 57                 push        edi
  1000BDDA: E8 4D 00 00 00     call        1000BE2C
  1000BDDF: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  1000BDE2: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000BDE5: 8D 04 88           lea         eax,[eax+ecx*4]
  1000BDE8: 50                 push        eax
  1000BDE9: E8 75 C7 FF FF     call        10008563
  1000BDEE: 8B F0              mov         esi,eax
  1000BDF0: 83 C4 18           add         esp,18h
  1000BDF3: 3B F3              cmp         esi,ebx
  1000BDF5: 75 08              jne         1000BDFF
  1000BDF7: 6A 08              push        8
  1000BDF9: E8 32 C7 FF FF     call        10008530
  1000BDFE: 59                 pop         ecx
  1000BDFF: 8D 45 F8           lea         eax,[ebp-8]
  1000BE02: 50                 push        eax
  1000BE03: 8D 45 FC           lea         eax,[ebp-4]
  1000BE06: 50                 push        eax
  1000BE07: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1000BE0A: 8D 04 86           lea         eax,[esi+eax*4]
  1000BE0D: 50                 push        eax
  1000BE0E: 56                 push        esi
  1000BE0F: 57                 push        edi
  1000BE10: E8 17 00 00 00     call        1000BE2C
  1000BE15: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1000BE18: 83 C4 14           add         esp,14h
  1000BE1B: 48                 dec         eax
  1000BE1C: 89 35 8C 3A 02 10  mov         dword ptr ds:[10023A8Ch],esi
  1000BE22: 5F                 pop         edi
  1000BE23: 5E                 pop         esi
  1000BE24: A3 88 3A 02 10     mov         dword ptr ds:[10023A88h],eax
  1000BE29: 5B                 pop         ebx
  1000BE2A: C9                 leave
  1000BE2B: C3                 ret
  1000BE2C: 55                 push        ebp
  1000BE2D: 8B EC              mov         ebp,esp
  1000BE2F: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  1000BE32: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1000BE35: 53                 push        ebx
  1000BE36: 56                 push        esi
  1000BE37: 83 21 00           and         dword ptr [ecx],0
  1000BE3A: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1000BE3D: 57                 push        edi
  1000BE3E: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1000BE41: C7 00 01 00 00 00  mov         dword ptr [eax],1
  1000BE47: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000BE4A: 85 FF              test        edi,edi
  1000BE4C: 74 08              je          1000BE56
  1000BE4E: 89 37              mov         dword ptr [edi],esi
  1000BE50: 83 C7 04           add         edi,4
  1000BE53: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000BE56: 80 38 22           cmp         byte ptr [eax],22h
  1000BE59: 75 44              jne         1000BE9F
  1000BE5B: 8A 50 01           mov         dl,byte ptr [eax+1]
  1000BE5E: 40                 inc         eax
  1000BE5F: 80 FA 22           cmp         dl,22h
  1000BE62: 74 29              je          1000BE8D
  1000BE64: 84 D2              test        dl,dl
  1000BE66: 74 25              je          1000BE8D
  1000BE68: 0F B6 D2           movzx       edx,dl
  1000BE6B: F6 82 61 50 02 10  test        byte ptr [edx+10025061h],4
            04
  1000BE72: 74 0C              je          1000BE80
  1000BE74: FF 01              inc         dword ptr [ecx]
  1000BE76: 85 F6              test        esi,esi
  1000BE78: 74 06              je          1000BE80
  1000BE7A: 8A 10              mov         dl,byte ptr [eax]
  1000BE7C: 88 16              mov         byte ptr [esi],dl
  1000BE7E: 46                 inc         esi
  1000BE7F: 40                 inc         eax
  1000BE80: FF 01              inc         dword ptr [ecx]
  1000BE82: 85 F6              test        esi,esi
  1000BE84: 74 D5              je          1000BE5B
  1000BE86: 8A 10              mov         dl,byte ptr [eax]
  1000BE88: 88 16              mov         byte ptr [esi],dl
  1000BE8A: 46                 inc         esi
  1000BE8B: EB CE              jmp         1000BE5B
  1000BE8D: FF 01              inc         dword ptr [ecx]
  1000BE8F: 85 F6              test        esi,esi
  1000BE91: 74 04              je          1000BE97
  1000BE93: 80 26 00           and         byte ptr [esi],0
  1000BE96: 46                 inc         esi
  1000BE97: 80 38 22           cmp         byte ptr [eax],22h
  1000BE9A: 75 46              jne         1000BEE2
  1000BE9C: 40                 inc         eax
  1000BE9D: EB 43              jmp         1000BEE2
  1000BE9F: FF 01              inc         dword ptr [ecx]
  1000BEA1: 85 F6              test        esi,esi
  1000BEA3: 74 05              je          1000BEAA
  1000BEA5: 8A 10              mov         dl,byte ptr [eax]
  1000BEA7: 88 16              mov         byte ptr [esi],dl
  1000BEA9: 46                 inc         esi
  1000BEAA: 8A 10              mov         dl,byte ptr [eax]
  1000BEAC: 40                 inc         eax
  1000BEAD: 0F B6 DA           movzx       ebx,dl
  1000BEB0: F6 83 61 50 02 10  test        byte ptr [ebx+10025061h],4
            04
  1000BEB7: 74 0C              je          1000BEC5
  1000BEB9: FF 01              inc         dword ptr [ecx]
  1000BEBB: 85 F6              test        esi,esi
  1000BEBD: 74 05              je          1000BEC4
  1000BEBF: 8A 18              mov         bl,byte ptr [eax]
  1000BEC1: 88 1E              mov         byte ptr [esi],bl
  1000BEC3: 46                 inc         esi
  1000BEC4: 40                 inc         eax
  1000BEC5: 80 FA 20           cmp         dl,20h
  1000BEC8: 74 09              je          1000BED3
  1000BECA: 84 D2              test        dl,dl
  1000BECC: 74 09              je          1000BED7
  1000BECE: 80 FA 09           cmp         dl,9
  1000BED1: 75 CC              jne         1000BE9F
  1000BED3: 84 D2              test        dl,dl
  1000BED5: 75 03              jne         1000BEDA
  1000BED7: 48                 dec         eax
  1000BED8: EB 08              jmp         1000BEE2
  1000BEDA: 85 F6              test        esi,esi
  1000BEDC: 74 04              je          1000BEE2
  1000BEDE: 80 66 FF 00        and         byte ptr [esi-1],0
  1000BEE2: 83 65 18 00        and         dword ptr [ebp+18h],0
  1000BEE6: 80 38 00           cmp         byte ptr [eax],0
  1000BEE9: 0F 84 E0 00 00 00  je          1000BFCF
  1000BEEF: 8A 10              mov         dl,byte ptr [eax]
  1000BEF1: 80 FA 20           cmp         dl,20h
  1000BEF4: 74 05              je          1000BEFB
  1000BEF6: 80 FA 09           cmp         dl,9
  1000BEF9: 75 03              jne         1000BEFE
  1000BEFB: 40                 inc         eax
  1000BEFC: EB F1              jmp         1000BEEF
  1000BEFE: 80 38 00           cmp         byte ptr [eax],0
  1000BF01: 0F 84 C8 00 00 00  je          1000BFCF
  1000BF07: 85 FF              test        edi,edi
  1000BF09: 74 08              je          1000BF13
  1000BF0B: 89 37              mov         dword ptr [edi],esi
  1000BF0D: 83 C7 04           add         edi,4
  1000BF10: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  1000BF13: 8B 55 14           mov         edx,dword ptr [ebp+14h]
  1000BF16: FF 02              inc         dword ptr [edx]
  1000BF18: C7 45 08 01 00 00  mov         dword ptr [ebp+8],1
            00
  1000BF1F: 33 DB              xor         ebx,ebx
  1000BF21: 80 38 5C           cmp         byte ptr [eax],5Ch
  1000BF24: 75 04              jne         1000BF2A
  1000BF26: 40                 inc         eax
  1000BF27: 43                 inc         ebx
  1000BF28: EB F7              jmp         1000BF21
  1000BF2A: 80 38 22           cmp         byte ptr [eax],22h
  1000BF2D: 75 2C              jne         1000BF5B
  1000BF2F: F6 C3 01           test        bl,1
  1000BF32: 75 25              jne         1000BF59
  1000BF34: 33 FF              xor         edi,edi
  1000BF36: 39 7D 18           cmp         dword ptr [ebp+18h],edi
  1000BF39: 74 0D              je          1000BF48
  1000BF3B: 80 78 01 22        cmp         byte ptr [eax+1],22h
  1000BF3F: 8D 50 01           lea         edx,[eax+1]
  1000BF42: 75 04              jne         1000BF48
  1000BF44: 8B C2              mov         eax,edx
  1000BF46: EB 03              jmp         1000BF4B
  1000BF48: 89 7D 08           mov         dword ptr [ebp+8],edi
  1000BF4B: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1000BF4E: 33 D2              xor         edx,edx
  1000BF50: 39 55 18           cmp         dword ptr [ebp+18h],edx
  1000BF53: 0F 94 C2           sete        dl
  1000BF56: 89 55 18           mov         dword ptr [ebp+18h],edx
  1000BF59: D1 EB              shr         ebx,1
  1000BF5B: 8B D3              mov         edx,ebx
  1000BF5D: 4B                 dec         ebx
  1000BF5E: 85 D2              test        edx,edx
  1000BF60: 74 0E              je          1000BF70
  1000BF62: 43                 inc         ebx
  1000BF63: 85 F6              test        esi,esi
  1000BF65: 74 04              je          1000BF6B
  1000BF67: C6 06 5C           mov         byte ptr [esi],5Ch
  1000BF6A: 46                 inc         esi
  1000BF6B: FF 01              inc         dword ptr [ecx]
  1000BF6D: 4B                 dec         ebx
  1000BF6E: 75 F3              jne         1000BF63
  1000BF70: 8A 10              mov         dl,byte ptr [eax]
  1000BF72: 84 D2              test        dl,dl
  1000BF74: 74 4A              je          1000BFC0
  1000BF76: 83 7D 18 00        cmp         dword ptr [ebp+18h],0
  1000BF7A: 75 0A              jne         1000BF86
  1000BF7C: 80 FA 20           cmp         dl,20h
  1000BF7F: 74 3F              je          1000BFC0
  1000BF81: 80 FA 09           cmp         dl,9
  1000BF84: 74 3A              je          1000BFC0
  1000BF86: 83 7D 08 00        cmp         dword ptr [ebp+8],0
  1000BF8A: 74 2E              je          1000BFBA
  1000BF8C: 85 F6              test        esi,esi
  1000BF8E: 74 19              je          1000BFA9
  1000BF90: 0F B6 DA           movzx       ebx,dl
  1000BF93: F6 83 61 50 02 10  test        byte ptr [ebx+10025061h],4
            04
  1000BF9A: 74 06              je          1000BFA2
  1000BF9C: 88 16              mov         byte ptr [esi],dl
  1000BF9E: 46                 inc         esi
  1000BF9F: 40                 inc         eax
  1000BFA0: FF 01              inc         dword ptr [ecx]
  1000BFA2: 8A 10              mov         dl,byte ptr [eax]
  1000BFA4: 88 16              mov         byte ptr [esi],dl
  1000BFA6: 46                 inc         esi
  1000BFA7: EB 0F              jmp         1000BFB8
  1000BFA9: 0F B6 D2           movzx       edx,dl
  1000BFAC: F6 82 61 50 02 10  test        byte ptr [edx+10025061h],4
            04
  1000BFB3: 74 03              je          1000BFB8
  1000BFB5: 40                 inc         eax
  1000BFB6: FF 01              inc         dword ptr [ecx]
  1000BFB8: FF 01              inc         dword ptr [ecx]
  1000BFBA: 40                 inc         eax
  1000BFBB: E9 58 FF FF FF     jmp         1000BF18
  1000BFC0: 85 F6              test        esi,esi
  1000BFC2: 74 04              je          1000BFC8
  1000BFC4: 80 26 00           and         byte ptr [esi],0
  1000BFC7: 46                 inc         esi
  1000BFC8: FF 01              inc         dword ptr [ecx]
  1000BFCA: E9 17 FF FF FF     jmp         1000BEE6
  1000BFCF: 85 FF              test        edi,edi
  1000BFD1: 74 03              je          1000BFD6
  1000BFD3: 83 27 00           and         dword ptr [edi],0
  1000BFD6: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1000BFD9: 5F                 pop         edi
  1000BFDA: 5E                 pop         esi
  1000BFDB: 5B                 pop         ebx
  1000BFDC: FF 00              inc         dword ptr [eax]
  1000BFDE: 5D                 pop         ebp
  1000BFDF: C3                 ret
  1000BFE0: 51                 push        ecx
  1000BFE1: 51                 push        ecx
  1000BFE2: A1 4C 3C 02 10     mov         eax,dword ptr ds:[10023C4Ch]
  1000BFE7: 53                 push        ebx
  1000BFE8: 55                 push        ebp
  1000BFE9: 8B 2D D8 90 01 10  mov         ebp,dword ptr ds:[100190D8h]    ; KERNEL32.dll!GetEnvironmentStringsW
  1000BFEF: 56                 push        esi
  1000BFF0: 57                 push        edi
  1000BFF1: 33 DB              xor         ebx,ebx
  1000BFF3: 33 F6              xor         esi,esi
  1000BFF5: 33 FF              xor         edi,edi
  1000BFF7: 3B C3              cmp         eax,ebx
  1000BFF9: 75 33              jne         1000C02E
  1000BFFB: FF D5              call        ebp
  1000BFFD: 8B F0              mov         esi,eax
  1000BFFF: 3B F3              cmp         esi,ebx
  1000C001: 74 0C              je          1000C00F
  1000C003: C7 05 4C 3C 02 10  mov         dword ptr ds:[10023C4Ch],1
            01 00 00 00
  1000C00D: EB 28              jmp         1000C037
  1000C00F: FF 15 D4 90 01 10  call        dword ptr ds:[100190D4h]    ; KERNEL32.dll!GetEnvironmentStrings
  1000C015: 8B F8              mov         edi,eax
  1000C017: 3B FB              cmp         edi,ebx
  1000C019: 0F 84 EA 00 00 00  je          1000C109
  1000C01F: C7 05 4C 3C 02 10  mov         dword ptr ds:[10023C4Ch],2
            02 00 00 00
  1000C029: E9 8F 00 00 00     jmp         1000C0BD
  1000C02E: 83 F8 01           cmp         eax,1
  1000C031: 0F 85 81 00 00 00  jne         1000C0B8
  1000C037: 3B F3              cmp         esi,ebx
  1000C039: 75 0C              jne         1000C047
  1000C03B: FF D5              call        ebp
  1000C03D: 8B F0              mov         esi,eax
  1000C03F: 3B F3              cmp         esi,ebx
  1000C041: 0F 84 C2 00 00 00  je          1000C109
  1000C047: 66 39 1E           cmp         word ptr [esi],bx
  1000C04A: 8B C6              mov         eax,esi
  1000C04C: 74 0E              je          1000C05C
  1000C04E: 40                 inc         eax
  1000C04F: 40                 inc         eax
  1000C050: 66 39 18           cmp         word ptr [eax],bx
  1000C053: 75 F9              jne         1000C04E
  1000C055: 40                 inc         eax
  1000C056: 40                 inc         eax
  1000C057: 66 39 18           cmp         word ptr [eax],bx
  1000C05A: 75 F2              jne         1000C04E
  1000C05C: 2B C6              sub         eax,esi
  1000C05E: 8B 3D BC 91 01 10  mov         edi,dword ptr ds:[100191BCh]    ; KERNEL32.dll!WideCharToMultiByte
  1000C064: D1 F8              sar         eax,1
  1000C066: 53                 push        ebx
  1000C067: 53                 push        ebx
  1000C068: 40                 inc         eax
  1000C069: 53                 push        ebx
  1000C06A: 53                 push        ebx
  1000C06B: 50                 push        eax
  1000C06C: 56                 push        esi
  1000C06D: 53                 push        ebx
  1000C06E: 53                 push        ebx
  1000C06F: 89 44 24 34        mov         dword ptr [esp+34h],eax
  1000C073: FF D7              call        edi
  1000C075: 8B E8              mov         ebp,eax
  1000C077: 3B EB              cmp         ebp,ebx
  1000C079: 74 32              je          1000C0AD
  1000C07B: 55                 push        ebp
  1000C07C: E8 E2 C4 FF FF     call        10008563
  1000C081: 3B C3              cmp         eax,ebx
  1000C083: 59                 pop         ecx
  1000C084: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1000C088: 74 23              je          1000C0AD
  1000C08A: 53                 push        ebx
  1000C08B: 53                 push        ebx
  1000C08C: 55                 push        ebp
  1000C08D: 50                 push        eax
  1000C08E: FF 74 24 24        push        dword ptr [esp+24h]
  1000C092: 56                 push        esi
  1000C093: 53                 push        ebx
  1000C094: 53                 push        ebx
  1000C095: FF D7              call        edi
  1000C097: 85 C0              test        eax,eax
  1000C099: 75 0E              jne         1000C0A9
  1000C09B: FF 74 24 10        push        dword ptr [esp+10h]
  1000C09F: E8 F9 C5 FF FF     call        1000869D
  1000C0A4: 59                 pop         ecx
  1000C0A5: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  1000C0A9: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1000C0AD: 56                 push        esi
  1000C0AE: FF 15 D0 90 01 10  call        dword ptr ds:[100190D0h]    ; KERNEL32.dll!FreeEnvironmentStringsW
  1000C0B4: 8B C3              mov         eax,ebx
  1000C0B6: EB 53              jmp         1000C10B
  1000C0B8: 83 F8 02           cmp         eax,2
  1000C0BB: 75 4C              jne         1000C109
  1000C0BD: 3B FB              cmp         edi,ebx
  1000C0BF: 75 0C              jne         1000C0CD
  1000C0C1: FF 15 D4 90 01 10  call        dword ptr ds:[100190D4h]    ; KERNEL32.dll!GetEnvironmentStrings
  1000C0C7: 8B F8              mov         edi,eax
  1000C0C9: 3B FB              cmp         edi,ebx
  1000C0CB: 74 3C              je          1000C109
  1000C0CD: 38 1F              cmp         byte ptr [edi],bl
  1000C0CF: 8B C7              mov         eax,edi
  1000C0D1: 74 0A              je          1000C0DD
  1000C0D3: 40                 inc         eax
  1000C0D4: 38 18              cmp         byte ptr [eax],bl
  1000C0D6: 75 FB              jne         1000C0D3
  1000C0D8: 40                 inc         eax
  1000C0D9: 38 18              cmp         byte ptr [eax],bl
  1000C0DB: 75 F6              jne         1000C0D3
  1000C0DD: 2B C7              sub         eax,edi
  1000C0DF: 40                 inc         eax
  1000C0E0: 8B E8              mov         ebp,eax
  1000C0E2: 55                 push        ebp
  1000C0E3: E8 7B C4 FF FF     call        10008563
  1000C0E8: 8B F0              mov         esi,eax
  1000C0EA: 59                 pop         ecx
  1000C0EB: 3B F3              cmp         esi,ebx
  1000C0ED: 75 04              jne         1000C0F3
  1000C0EF: 33 F6              xor         esi,esi
  1000C0F1: EB 0B              jmp         1000C0FE
  1000C0F3: 55                 push        ebp
  1000C0F4: 57                 push        edi
  1000C0F5: 56                 push        esi
  1000C0F6: E8 95 C6 FF FF     call        10008790
  1000C0FB: 83 C4 0C           add         esp,0Ch
  1000C0FE: 57                 push        edi
  1000C0FF: FF 15 CC 90 01 10  call        dword ptr ds:[100190CCh]    ; KERNEL32.dll!FreeEnvironmentStringsA
  1000C105: 8B C6              mov         eax,esi
  1000C107: EB 02              jmp         1000C10B
  1000C109: 33 C0              xor         eax,eax
  1000C10B: 5F                 pop         edi
  1000C10C: 5E                 pop         esi
  1000C10D: 5D                 pop         ebp
  1000C10E: 5B                 pop         ebx
  1000C10F: 59                 pop         ecx
  1000C110: 59                 pop         ecx
  1000C111: C3                 ret
  1000C112: 56                 push        esi
  1000C113: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000C117: 6A 00              push        0
  1000C119: 83 26 00           and         dword ptr [esi],0
  1000C11C: FF 15 48 91 01 10  call        dword ptr ds:[10019148h]    ; KERNEL32.dll!GetModuleHandleA
  1000C122: 66 81 38 4D 5A     cmp         word ptr [eax],5A4Dh
  1000C127: 75 14              jne         1000C13D
  1000C129: 8B 48 3C           mov         ecx,dword ptr [eax+3Ch]
  1000C12C: 85 C9              test        ecx,ecx
  1000C12E: 74 0D              je          1000C13D
  1000C130: 03 C1              add         eax,ecx
  1000C132: 8A 48 1A           mov         cl,byte ptr [eax+1Ah]
  1000C135: 88 0E              mov         byte ptr [esi],cl
  1000C137: 8A 40 1B           mov         al,byte ptr [eax+1Bh]
  1000C13A: 88 46 01           mov         byte ptr [esi+1],al
  1000C13D: 5E                 pop         esi
  1000C13E: C3                 ret
  1000C13F: 55                 push        ebp
  1000C140: 8B EC              mov         ebp,esp
  1000C142: B8 2C 12 00 00     mov         eax,122Ch
  1000C147: E8 14 BC FF FF     call        10007D60
  1000C14C: 8D 85 68 FF FF FF  lea         eax,[ebp+FFFFFF68h]
  1000C152: 53                 push        ebx
  1000C153: 50                 push        eax
  1000C154: C7 85 68 FF FF FF  mov         dword ptr [ebp+FFFFFF68h],94h
            94 00 00 00
  1000C15E: FF 15 80 91 01 10  call        dword ptr ds:[10019180h]    ; KERNEL32.dll!GetVersionExA
  1000C164: 85 C0              test        eax,eax
  1000C166: 74 1A              je          1000C182
  1000C168: 83 BD 78 FF FF FF  cmp         dword ptr [ebp+FFFFFF78h],2
            02
  1000C16F: 75 11              jne         1000C182
  1000C171: 83 BD 6C FF FF FF  cmp         dword ptr [ebp+FFFFFF6Ch],5
            05
  1000C178: 72 08              jb          1000C182
  1000C17A: 6A 01              push        1
  1000C17C: 58                 pop         eax
  1000C17D: E9 02 01 00 00     jmp         1000C284
  1000C182: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  1000C188: 68 90 10 00 00     push        1090h
  1000C18D: 50                 push        eax
  1000C18E: 68 B8 A8 01 10     push        1001A8B8h    ; "__MSVCRT_HEAP_SELECT"
  1000C193: FF 15 DC 90 01 10  call        dword ptr ds:[100190DCh]    ; KERNEL32.dll!GetEnvironmentVariableA
  1000C199: 85 C0              test        eax,eax
  1000C19B: 0F 84 D0 00 00 00  je          1000C271
  1000C1A1: 33 DB              xor         ebx,ebx
  1000C1A3: 8D 8D D4 ED FF FF  lea         ecx,[ebp+FFFFEDD4h]
  1000C1A9: 38 9D D4 ED FF FF  cmp         byte ptr [ebp+FFFFEDD4h],bl
  1000C1AF: 74 13              je          1000C1C4
  1000C1B1: 8A 01              mov         al,byte ptr [ecx]
  1000C1B3: 3C 61              cmp         al,61h
  1000C1B5: 7C 08              jl          1000C1BF
  1000C1B7: 3C 7A              cmp         al,7Ah
  1000C1B9: 7F 04              jg          1000C1BF
  1000C1BB: 2C 20              sub         al,20h
  1000C1BD: 88 01              mov         byte ptr [ecx],al
  1000C1BF: 41                 inc         ecx
  1000C1C0: 38 19              cmp         byte ptr [ecx],bl
  1000C1C2: 75 ED              jne         1000C1B1
  1000C1C4: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  1000C1CA: 6A 16              push        16h
  1000C1CC: 50                 push        eax
  1000C1CD: 68 A0 A8 01 10     push        1001A8A0h    ; "__GLOBAL_HEAP_SELECTED"
  1000C1D2: E8 E9 BE FF FF     call        100080C0
  1000C1D7: 83 C4 0C           add         esp,0Ch
  1000C1DA: 85 C0              test        eax,eax
  1000C1DC: 75 08              jne         1000C1E6
  1000C1DE: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  1000C1E4: EB 49              jmp         1000C22F
  1000C1E6: 8D 85 64 FE FF FF  lea         eax,[ebp+FFFFFE64h]
  1000C1EC: 68 04 01 00 00     push        104h
  1000C1F1: 50                 push        eax
  1000C1F2: 53                 push        ebx
  1000C1F3: FF 15 98 91 01 10  call        dword ptr ds:[10019198h]    ; KERNEL32.dll!GetModuleFileNameA
  1000C1F9: 38 9D 64 FE FF FF  cmp         byte ptr [ebp+FFFFFE64h],bl
  1000C1FF: 8D 8D 64 FE FF FF  lea         ecx,[ebp+FFFFFE64h]
  1000C205: 74 13              je          1000C21A
  1000C207: 8A 01              mov         al,byte ptr [ecx]
  1000C209: 3C 61              cmp         al,61h
  1000C20B: 7C 08              jl          1000C215
  1000C20D: 3C 7A              cmp         al,7Ah
  1000C20F: 7F 04              jg          1000C215
  1000C211: 2C 20              sub         al,20h
  1000C213: 88 01              mov         byte ptr [ecx],al
  1000C215: 41                 inc         ecx
  1000C216: 38 19              cmp         byte ptr [ecx],bl
  1000C218: 75 ED              jne         1000C207
  1000C21A: 8D 85 64 FE FF FF  lea         eax,[ebp+FFFFFE64h]
  1000C220: 50                 push        eax
  1000C221: 8D 85 D4 ED FF FF  lea         eax,[ebp+FFFFEDD4h]
  1000C227: 50                 push        eax
  1000C228: E8 83 18 00 00     call        1000DAB0
  1000C22D: 59                 pop         ecx
  1000C22E: 59                 pop         ecx
  1000C22F: 3B C3              cmp         eax,ebx
  1000C231: 74 3E              je          1000C271
  1000C233: 6A 2C              push        2Ch
  1000C235: 50                 push        eax
  1000C236: E8 25 15 00 00     call        1000D760
  1000C23B: 59                 pop         ecx
  1000C23C: 3B C3              cmp         eax,ebx
  1000C23E: 59                 pop         ecx
  1000C23F: 74 30              je          1000C271
  1000C241: 40                 inc         eax
  1000C242: 8B C8              mov         ecx,eax
  1000C244: 38 18              cmp         byte ptr [eax],bl
  1000C246: 74 0E              je          1000C256
  1000C248: 80 39 3B           cmp         byte ptr [ecx],3Bh
  1000C24B: 75 04              jne         1000C251
  1000C24D: 88 19              mov         byte ptr [ecx],bl
  1000C24F: EB 01              jmp         1000C252
  1000C251: 41                 inc         ecx
  1000C252: 38 19              cmp         byte ptr [ecx],bl
  1000C254: 75 F2              jne         1000C248
  1000C256: 6A 0A              push        0Ah
  1000C258: 53                 push        ebx
  1000C259: 50                 push        eax
  1000C25A: E8 36 33 00 00     call        1000F595
  1000C25F: 83 C4 0C           add         esp,0Ch
  1000C262: 83 F8 02           cmp         eax,2
  1000C265: 74 1D              je          1000C284
  1000C267: 83 F8 03           cmp         eax,3
  1000C26A: 74 18              je          1000C284
  1000C26C: 83 F8 01           cmp         eax,1
  1000C26F: 74 13              je          1000C284
  1000C271: 8D 45 FC           lea         eax,[ebp-4]
  1000C274: 50                 push        eax
  1000C275: E8 98 FE FF FF     call        1000C112
  1000C27A: 80 7D FC 06        cmp         byte ptr [ebp-4],6
  1000C27E: 59                 pop         ecx
  1000C27F: 1B C0              sbb         eax,eax
  1000C281: 83 C0 03           add         eax,3
  1000C284: 5B                 pop         ebx
  1000C285: C9                 leave
  1000C286: C3                 ret
  1000C287: 33 C0              xor         eax,eax
  1000C289: 6A 00              push        0
  1000C28B: 39 44 24 08        cmp         dword ptr [esp+8],eax
  1000C28F: 68 00 10 00 00     push        1000h
  1000C294: 0F 94 C0           sete        al
  1000C297: 50                 push        eax
  1000C298: FF 15 E4 90 01 10  call        dword ptr ds:[100190E4h]    ; KERNEL32.dll!HeapCreate
  1000C29E: 85 C0              test        eax,eax
  1000C2A0: A3 28 4E 02 10     mov         dword ptr ds:[10024E28h],eax
  1000C2A5: 74 36              je          1000C2DD
  1000C2A7: E8 93 FE FF FF     call        1000C13F
  1000C2AC: 83 F8 03           cmp         eax,3
  1000C2AF: A3 2C 4E 02 10     mov         dword ptr ds:[10024E2Ch],eax
  1000C2B4: 75 0D              jne         1000C2C3
  1000C2B6: 68 F8 03 00 00     push        3F8h
  1000C2BB: E8 73 02 00 00     call        1000C533
  1000C2C0: 59                 pop         ecx
  1000C2C1: EB 0A              jmp         1000C2CD
  1000C2C3: 83 F8 02           cmp         eax,2
  1000C2C6: 75 18              jne         1000C2E0
  1000C2C8: E8 AD 0D 00 00     call        1000D07A
  1000C2CD: 85 C0              test        eax,eax
  1000C2CF: 75 0F              jne         1000C2E0
  1000C2D1: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000C2D7: FF 15 E0 90 01 10  call        dword ptr ds:[100190E0h]    ; KERNEL32.dll!HeapDestroy
  1000C2DD: 33 C0              xor         eax,eax
  1000C2DF: C3                 ret
  1000C2E0: 6A 01              push        1
  1000C2E2: 58                 pop         eax
  1000C2E3: C3                 ret
  1000C2E4: A1 2C 4E 02 10     mov         eax,dword ptr ds:[10024E2Ch]
  1000C2E9: 56                 push        esi
  1000C2EA: 83 F8 03           cmp         eax,3
  1000C2ED: 57                 push        edi
  1000C2EE: 75 66              jne         1000C356
  1000C2F0: 53                 push        ebx
  1000C2F1: 33 DB              xor         ebx,ebx
  1000C2F3: 39 1D 1C 4E 02 10  cmp         dword ptr ds:[10024E1Ch],ebx
  1000C2F9: 55                 push        ebp
  1000C2FA: 8B 2D A4 90 01 10  mov         ebp,dword ptr ds:[100190A4h]    ; KERNEL32.dll!HeapFree
  1000C300: 7E 40              jle         1000C342
  1000C302: A1 20 4E 02 10     mov         eax,dword ptr ds:[10024E20h]
  1000C307: 8B 3D 30 91 01 10  mov         edi,dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  1000C30D: 8D 70 0C           lea         esi,[eax+0Ch]
  1000C310: 68 00 40 00 00     push        4000h
  1000C315: 68 00 00 10 00     push        100000h
  1000C31A: FF 36              push        dword ptr [esi]
  1000C31C: FF D7              call        edi
  1000C31E: 68 00 80 00 00     push        8000h
  1000C323: 6A 00              push        0
  1000C325: FF 36              push        dword ptr [esi]
  1000C327: FF D7              call        edi
  1000C329: FF 76 04           push        dword ptr [esi+4]
  1000C32C: 6A 00              push        0
  1000C32E: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000C334: FF D5              call        ebp
  1000C336: 83 C6 14           add         esi,14h
  1000C339: 43                 inc         ebx
  1000C33A: 3B 1D 1C 4E 02 10  cmp         ebx,dword ptr ds:[10024E1Ch]
  1000C340: 7C CE              jl          1000C310
  1000C342: FF 35 20 4E 02 10  push        dword ptr ds:[10024E20h]
  1000C348: 6A 00              push        0
  1000C34A: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000C350: FF D5              call        ebp
  1000C352: 5D                 pop         ebp
  1000C353: 5B                 pop         ebx
  1000C354: EB 27              jmp         1000C37D
  1000C356: 83 F8 02           cmp         eax,2
  1000C359: 75 22              jne         1000C37D
  1000C35B: BF 50 EE 01 10     mov         edi,1001EE50h
  1000C360: 8B F7              mov         esi,edi
  1000C362: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1000C365: 85 C0              test        eax,eax
  1000C367: 74 0E              je          1000C377
  1000C369: 68 00 80 00 00     push        8000h
  1000C36E: 6A 00              push        0
  1000C370: 50                 push        eax
  1000C371: FF 15 30 91 01 10  call        dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  1000C377: 8B 36              mov         esi,dword ptr [esi]
  1000C379: 3B F7              cmp         esi,edi
  1000C37B: 75 E5              jne         1000C362
  1000C37D: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000C383: FF 15 E0 90 01 10  call        dword ptr ds:[100190E0h]    ; KERNEL32.dll!HeapDestroy
  1000C389: 5F                 pop         edi
  1000C38A: 5E                 pop         esi
  1000C38B: C3                 ret
  1000C38C: A1 6C 3A 02 10     mov         eax,dword ptr ds:[10023A6Ch]
  1000C391: 83 F8 01           cmp         eax,1
  1000C394: 74 0D              je          1000C3A3
  1000C396: 85 C0              test        eax,eax
  1000C398: 75 2A              jne         1000C3C4
  1000C39A: 83 3D 70 3A 02 10  cmp         dword ptr ds:[10023A70h],1
            01
  1000C3A1: 75 21              jne         1000C3C4
  1000C3A3: 68 FC 00 00 00     push        0FCh
  1000C3A8: E8 18 00 00 00     call        1000C3C5
  1000C3AD: A1 50 3C 02 10     mov         eax,dword ptr ds:[10023C50h]
  1000C3B2: 59                 pop         ecx
  1000C3B3: 85 C0              test        eax,eax
  1000C3B5: 74 02              je          1000C3B9
  1000C3B7: FF D0              call        eax
  1000C3B9: 68 FF 00 00 00     push        0FFh
  1000C3BE: E8 02 00 00 00     call        1000C3C5
  1000C3C3: 59                 pop         ecx
  1000C3C4: C3                 ret
  1000C3C5: 55                 push        ebp
  1000C3C6: 8B EC              mov         ebp,esp
  1000C3C8: 81 EC A4 01 00 00  sub         esp,1A4h
  1000C3CE: 8B 55 08           mov         edx,dword ptr [ebp+8]
  1000C3D1: 33 C9              xor         ecx,ecx
  1000C3D3: B8 C0 ED 01 10     mov         eax,1001EDC0h
  1000C3D8: 3B 10              cmp         edx,dword ptr [eax]
  1000C3DA: 74 0B              je          1000C3E7
  1000C3DC: 83 C0 08           add         eax,8
  1000C3DF: 41                 inc         ecx
  1000C3E0: 3D 50 EE 01 10     cmp         eax,1001EE50h
  1000C3E5: 7C F1              jl          1000C3D8
  1000C3E7: 56                 push        esi
  1000C3E8: 8B F1              mov         esi,ecx
  1000C3EA: C1 E6 03           shl         esi,3
  1000C3ED: 3B 96 C0 ED 01 10  cmp         edx,dword ptr [esi+1001EDC0h]
  1000C3F3: 0F 85 1C 01 00 00  jne         1000C515
  1000C3F9: A1 6C 3A 02 10     mov         eax,dword ptr ds:[10023A6Ch]
  1000C3FE: 83 F8 01           cmp         eax,1
  1000C401: 0F 84 E8 00 00 00  je          1000C4EF
  1000C407: 85 C0              test        eax,eax
  1000C409: 75 0D              jne         1000C418
  1000C40B: 83 3D 70 3A 02 10  cmp         dword ptr ds:[10023A70h],1
            01
  1000C412: 0F 84 D7 00 00 00  je          1000C4EF
  1000C418: 81 FA FC 00 00 00  cmp         edx,0FCh
  1000C41E: 0F 84 F1 00 00 00  je          1000C515
  1000C424: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  1000C42A: 68 04 01 00 00     push        104h
  1000C42F: 50                 push        eax
  1000C430: 6A 00              push        0
  1000C432: FF 15 98 91 01 10  call        dword ptr ds:[10019198h]    ; KERNEL32.dll!GetModuleFileNameA
  1000C438: 85 C0              test        eax,eax
  1000C43A: 75 13              jne         1000C44F
  1000C43C: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  1000C442: 68 A8 AB 01 10     push        1001ABA8h    ; "<program name unknown>"
  1000C447: 50                 push        eax
  1000C448: E8 53 19 00 00     call        1000DDA0
  1000C44D: 59                 pop         ecx
  1000C44E: 59                 pop         ecx
  1000C44F: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  1000C455: 57                 push        edi
  1000C456: 50                 push        eax
  1000C457: 8D BD 5C FE FF FF  lea         edi,[ebp+FFFFFE5Ch]
  1000C45D: E8 BE CB FF FF     call        10009020
  1000C462: 40                 inc         eax
  1000C463: 59                 pop         ecx
  1000C464: 83 F8 3C           cmp         eax,3Ch
  1000C467: 76 29              jbe         1000C492
  1000C469: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  1000C46F: 50                 push        eax
  1000C470: E8 AB CB FF FF     call        10009020
  1000C475: 8B F8              mov         edi,eax
  1000C477: 8D 85 5C FE FF FF  lea         eax,[ebp+FFFFFE5Ch]
  1000C47D: 83 E8 3B           sub         eax,3Bh
  1000C480: 6A 03              push        3
  1000C482: 03 F8              add         edi,eax
  1000C484: 68 A4 AB 01 10     push        1001ABA4h    ; "..."
  1000C489: 57                 push        edi
  1000C48A: E8 B1 33 00 00     call        1000F840
  1000C48F: 83 C4 10           add         esp,10h
  1000C492: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  1000C498: 68 88 AB 01 10     push        1001AB88h
  1000C49D: 50                 push        eax
  1000C49E: E8 FD 18 00 00     call        1000DDA0
  1000C4A3: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  1000C4A9: 57                 push        edi
  1000C4AA: 50                 push        eax
  1000C4AB: E8 00 19 00 00     call        1000DDB0
  1000C4B0: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  1000C4B6: 68 84 AB 01 10     push        1001AB84h
  1000C4BB: 50                 push        eax
  1000C4BC: E8 EF 18 00 00     call        1000DDB0
  1000C4C1: FF B6 C4 ED 01 10  push        dword ptr [esi+1001EDC4h]
  1000C4C7: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  1000C4CD: 50                 push        eax
  1000C4CE: E8 DD 18 00 00     call        1000DDB0
  1000C4D3: 68 10 20 01 00     push        12010h
  1000C4D8: 8D 85 60 FF FF FF  lea         eax,[ebp+FFFFFF60h]
  1000C4DE: 68 5C AB 01 10     push        1001AB5Ch    ; "Microsoft Visual C++ Runtime Library"
  1000C4E3: 50                 push        eax
  1000C4E4: E8 C8 32 00 00     call        1000F7B1
  1000C4E9: 83 C4 2C           add         esp,2Ch
  1000C4EC: 5F                 pop         edi
  1000C4ED: EB 26              jmp         1000C515
  1000C4EF: 8D 45 08           lea         eax,[ebp+8]
  1000C4F2: 8D B6 C4 ED 01 10  lea         esi,[esi+1001EDC4h]
  1000C4F8: 6A 00              push        0
  1000C4FA: 50                 push        eax
  1000C4FB: FF 36              push        dword ptr [esi]
  1000C4FD: E8 1E CB FF FF     call        10009020
  1000C502: 59                 pop         ecx
  1000C503: 50                 push        eax
  1000C504: FF 36              push        dword ptr [esi]
  1000C506: 6A F4              push        0FFFFFFF4h
  1000C508: FF 15 84 91 01 10  call        dword ptr ds:[10019184h]    ; KERNEL32.dll!GetStdHandle
  1000C50E: 50                 push        eax
  1000C50F: FF 15 20 91 01 10  call        dword ptr ds:[10019120h]    ; KERNEL32.dll!WriteFile
  1000C515: 5E                 pop         esi
  1000C516: C9                 leave
  1000C517: C3                 ret
  1000C518: A1 58 3C 02 10     mov         eax,dword ptr ds:[10023C58h]
  1000C51D: 85 C0              test        eax,eax
  1000C51F: 74 0F              je          1000C530
  1000C521: FF 74 24 04        push        dword ptr [esp+4]
  1000C525: FF D0              call        eax
  1000C527: 85 C0              test        eax,eax
  1000C529: 59                 pop         ecx
  1000C52A: 74 04              je          1000C530
  1000C52C: 6A 01              push        1
  1000C52E: 58                 pop         eax
  1000C52F: C3                 ret
  1000C530: 33 C0              xor         eax,eax
  1000C532: C3                 ret
  1000C533: 68 40 01 00 00     push        140h
  1000C538: 6A 00              push        0
  1000C53A: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000C540: FF 15 A0 90 01 10  call        dword ptr ds:[100190A0h]    ; KERNEL32.dll!HeapAlloc
  1000C546: 85 C0              test        eax,eax
  1000C548: A3 20 4E 02 10     mov         dword ptr ds:[10024E20h],eax
  1000C54D: 75 01              jne         1000C550
  1000C54F: C3                 ret
  1000C550: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000C554: 83 25 18 4E 02 10  and         dword ptr ds:[10024E18h],0
            00
  1000C55B: 83 25 1C 4E 02 10  and         dword ptr ds:[10024E1Ch],0
            00
  1000C562: 6A 01              push        1
  1000C564: A3 14 4E 02 10     mov         dword ptr ds:[10024E14h],eax
  1000C569: 89 0D 24 4E 02 10  mov         dword ptr ds:[10024E24h],ecx
  1000C56F: C7 05 0C 4E 02 10  mov         dword ptr ds:[10024E0Ch],10h
            10 00 00 00
  1000C579: 58                 pop         eax
  1000C57A: C3                 ret
  1000C57B: A1 1C 4E 02 10     mov         eax,dword ptr ds:[10024E1Ch]
  1000C580: 8D 0C 80           lea         ecx,[eax+eax*4]
  1000C583: A1 20 4E 02 10     mov         eax,dword ptr ds:[10024E20h]
  1000C588: 8D 0C 88           lea         ecx,[eax+ecx*4]
  1000C58B: 3B C1              cmp         eax,ecx
  1000C58D: 73 14              jae         1000C5A3
  1000C58F: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1000C593: 2B 50 0C           sub         edx,dword ptr [eax+0Ch]
  1000C596: 81 FA 00 00 10 00  cmp         edx,100000h
  1000C59C: 72 07              jb          1000C5A5
  1000C59E: 83 C0 14           add         eax,14h
  1000C5A1: EB E8              jmp         1000C58B
  1000C5A3: 33 C0              xor         eax,eax
  1000C5A5: C3                 ret
  1000C5A6: 55                 push        ebp
  1000C5A7: 8B EC              mov         ebp,esp
  1000C5A9: 83 EC 10           sub         esp,10h
  1000C5AC: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C5AF: 53                 push        ebx
  1000C5B0: 56                 push        esi
  1000C5B1: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000C5B4: 8B 41 10           mov         eax,dword ptr [ecx+10h]
  1000C5B7: 57                 push        edi
  1000C5B8: 8B FE              mov         edi,esi
  1000C5BA: 83 C6 FC           add         esi,0FFFFFFFCh
  1000C5BD: 2B 79 0C           sub         edi,dword ptr [ecx+0Ch]
  1000C5C0: C1 EF 0F           shr         edi,0Fh
  1000C5C3: 8B CF              mov         ecx,edi
  1000C5C5: 69 C9 04 02 00 00  imul        ecx,ecx,204h
  1000C5CB: 8D 8C 01 44 01 00  lea         ecx,[ecx+eax+00000144h]
            00
  1000C5D2: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  1000C5D5: 8B 0E              mov         ecx,dword ptr [esi]
  1000C5D7: 49                 dec         ecx
  1000C5D8: F6 C1 01           test        cl,1
  1000C5DB: 89 4D FC           mov         dword ptr [ebp-4],ecx
  1000C5DE: 0F 85 E6 02 00 00  jne         1000C8CA
  1000C5E4: 8B 14 31           mov         edx,dword ptr [ecx+esi]
  1000C5E7: 8D 1C 31           lea         ebx,[ecx+esi]
  1000C5EA: 89 55 F4           mov         dword ptr [ebp-0Ch],edx
  1000C5ED: 8B 56 FC           mov         edx,dword ptr [esi-4]
  1000C5F0: 89 55 F8           mov         dword ptr [ebp-8],edx
  1000C5F3: 8B 55 F4           mov         edx,dword ptr [ebp-0Ch]
  1000C5F6: F6 C2 01           test        dl,1
  1000C5F9: 89 5D 0C           mov         dword ptr [ebp+0Ch],ebx
  1000C5FC: 75 7E              jne         1000C67C
  1000C5FE: C1 FA 04           sar         edx,4
  1000C601: 4A                 dec         edx
  1000C602: 83 FA 3F           cmp         edx,3Fh
  1000C605: 76 03              jbe         1000C60A
  1000C607: 6A 3F              push        3Fh
  1000C609: 5A                 pop         edx
  1000C60A: 8B 4B 04           mov         ecx,dword ptr [ebx+4]
  1000C60D: 3B 4B 08           cmp         ecx,dword ptr [ebx+8]
  1000C610: 75 4C              jne         1000C65E
  1000C612: 83 FA 20           cmp         edx,20h
  1000C615: 73 1E              jae         1000C635
  1000C617: BB 00 00 00 80     mov         ebx,80000000h
  1000C61C: 8B CA              mov         ecx,edx
  1000C61E: D3 EB              shr         ebx,cl
  1000C620: 8D 4C 02 04        lea         ecx,[edx+eax+4]
  1000C624: F7 D3              not         ebx
  1000C626: 21 5C B8 44        and         dword ptr [eax+edi*4+44h],ebx
  1000C62A: FE 09              dec         byte ptr [ecx]
  1000C62C: 75 28              jne         1000C656
  1000C62E: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C631: 21 19              and         dword ptr [ecx],ebx
  1000C633: EB 21              jmp         1000C656
  1000C635: 8D 4A E0           lea         ecx,[edx-20h]
  1000C638: BB 00 00 00 80     mov         ebx,80000000h
  1000C63D: D3 EB              shr         ebx,cl
  1000C63F: 8D 4C 02 04        lea         ecx,[edx+eax+4]
  1000C643: F7 D3              not         ebx
  1000C645: 21 9C B8 C4 00 00  and         dword ptr [eax+edi*4+000000C4h],ebx
            00
  1000C64C: FE 09              dec         byte ptr [ecx]
  1000C64E: 75 06              jne         1000C656
  1000C650: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C653: 21 59 04           and         dword ptr [ecx+4],ebx
  1000C656: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000C659: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  1000C65C: EB 03              jmp         1000C661
  1000C65E: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000C661: 8B 53 08           mov         edx,dword ptr [ebx+8]
  1000C664: 8B 5B 04           mov         ebx,dword ptr [ebx+4]
  1000C667: 03 4D F4           add         ecx,dword ptr [ebp-0Ch]
  1000C66A: 89 5A 04           mov         dword ptr [edx+4],ebx
  1000C66D: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  1000C670: 89 4D FC           mov         dword ptr [ebp-4],ecx
  1000C673: 8B 5A 04           mov         ebx,dword ptr [edx+4]
  1000C676: 8B 52 08           mov         edx,dword ptr [edx+8]
  1000C679: 89 53 08           mov         dword ptr [ebx+8],edx
  1000C67C: 8B D1              mov         edx,ecx
  1000C67E: C1 FA 04           sar         edx,4
  1000C681: 4A                 dec         edx
  1000C682: 83 FA 3F           cmp         edx,3Fh
  1000C685: 76 03              jbe         1000C68A
  1000C687: 6A 3F              push        3Fh
  1000C689: 5A                 pop         edx
  1000C68A: 8B 5D F8           mov         ebx,dword ptr [ebp-8]
  1000C68D: 83 E3 01           and         ebx,1
  1000C690: 89 5D F4           mov         dword ptr [ebp-0Ch],ebx
  1000C693: 0F 85 94 00 00 00  jne         1000C72D
  1000C699: 2B 75 F8           sub         esi,dword ptr [ebp-8]
  1000C69C: 8B 5D F8           mov         ebx,dword ptr [ebp-8]
  1000C69F: C1 FB 04           sar         ebx,4
  1000C6A2: 6A 3F              push        3Fh
  1000C6A4: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  1000C6A7: 4B                 dec         ebx
  1000C6A8: 5E                 pop         esi
  1000C6A9: 3B DE              cmp         ebx,esi
  1000C6AB: 76 02              jbe         1000C6AF
  1000C6AD: 8B DE              mov         ebx,esi
  1000C6AF: 03 4D F8           add         ecx,dword ptr [ebp-8]
  1000C6B2: 8B D1              mov         edx,ecx
  1000C6B4: 89 4D FC           mov         dword ptr [ebp-4],ecx
  1000C6B7: C1 FA 04           sar         edx,4
  1000C6BA: 4A                 dec         edx
  1000C6BB: 3B D6              cmp         edx,esi
  1000C6BD: 76 02              jbe         1000C6C1
  1000C6BF: 8B D6              mov         edx,esi
  1000C6C1: 3B DA              cmp         ebx,edx
  1000C6C3: 74 63              je          1000C728
  1000C6C5: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1000C6C8: 8B 71 04           mov         esi,dword ptr [ecx+4]
  1000C6CB: 3B 71 08           cmp         esi,dword ptr [ecx+8]
  1000C6CE: 75 40              jne         1000C710
  1000C6D0: 83 FB 20           cmp         ebx,20h
  1000C6D3: 73 1C              jae         1000C6F1
  1000C6D5: BE 00 00 00 80     mov         esi,80000000h
  1000C6DA: 8B CB              mov         ecx,ebx
  1000C6DC: D3 EE              shr         esi,cl
  1000C6DE: F7 D6              not         esi
  1000C6E0: 21 74 B8 44        and         dword ptr [eax+edi*4+44h],esi
  1000C6E4: FE 4C 03 04        dec         byte ptr [ebx+eax+4]
  1000C6E8: 75 26              jne         1000C710
  1000C6EA: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C6ED: 21 31              and         dword ptr [ecx],esi
  1000C6EF: EB 1F              jmp         1000C710
  1000C6F1: 8D 4B E0           lea         ecx,[ebx-20h]
  1000C6F4: BE 00 00 00 80     mov         esi,80000000h
  1000C6F9: D3 EE              shr         esi,cl
  1000C6FB: F7 D6              not         esi
  1000C6FD: 21 B4 B8 C4 00 00  and         dword ptr [eax+edi*4+000000C4h],esi
            00
  1000C704: FE 4C 03 04        dec         byte ptr [ebx+eax+4]
  1000C708: 75 06              jne         1000C710
  1000C70A: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C70D: 21 71 04           and         dword ptr [ecx+4],esi
  1000C710: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1000C713: 8B 71 08           mov         esi,dword ptr [ecx+8]
  1000C716: 8B 49 04           mov         ecx,dword ptr [ecx+4]
  1000C719: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000C71C: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1000C71F: 8B 71 04           mov         esi,dword ptr [ecx+4]
  1000C722: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  1000C725: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000C728: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000C72B: EB 03              jmp         1000C730
  1000C72D: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000C730: 83 7D F4 00        cmp         dword ptr [ebp-0Ch],0
  1000C734: 75 08              jne         1000C73E
  1000C736: 3B DA              cmp         ebx,edx
  1000C738: 0F 84 81 00 00 00  je          1000C7BF
  1000C73E: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000C741: 8B 5C D1 04        mov         ebx,dword ptr [ecx+edx*8+4]
  1000C745: 8D 0C D1           lea         ecx,[ecx+edx*8]
  1000C748: 89 5E 04           mov         dword ptr [esi+4],ebx
  1000C74B: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000C74E: 89 71 04           mov         dword ptr [ecx+4],esi
  1000C751: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000C754: 89 71 08           mov         dword ptr [ecx+8],esi
  1000C757: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000C75A: 3B 4E 08           cmp         ecx,dword ptr [esi+8]
  1000C75D: 75 60              jne         1000C7BF
  1000C75F: 8A 4C 02 04        mov         cl,byte ptr [edx+eax+4]
  1000C763: 83 FA 20           cmp         edx,20h
  1000C766: 88 4D 0F           mov         byte ptr [ebp+0Fh],cl
  1000C769: FE C1              inc         cl
  1000C76B: 88 4C 02 04        mov         byte ptr [edx+eax+4],cl
  1000C76F: 73 25              jae         1000C796
  1000C771: 80 7D 0F 00        cmp         byte ptr [ebp+0Fh],0
  1000C775: 75 0E              jne         1000C785
  1000C777: BB 00 00 00 80     mov         ebx,80000000h
  1000C77C: 8B CA              mov         ecx,edx
  1000C77E: D3 EB              shr         ebx,cl
  1000C780: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C783: 09 19              or          dword ptr [ecx],ebx
  1000C785: BB 00 00 00 80     mov         ebx,80000000h
  1000C78A: 8B CA              mov         ecx,edx
  1000C78C: D3 EB              shr         ebx,cl
  1000C78E: 8D 44 B8 44        lea         eax,[eax+edi*4+44h]
  1000C792: 09 18              or          dword ptr [eax],ebx
  1000C794: EB 29              jmp         1000C7BF
  1000C796: 80 7D 0F 00        cmp         byte ptr [ebp+0Fh],0
  1000C79A: 75 10              jne         1000C7AC
  1000C79C: 8D 4A E0           lea         ecx,[edx-20h]
  1000C79F: BB 00 00 00 80     mov         ebx,80000000h
  1000C7A4: D3 EB              shr         ebx,cl
  1000C7A6: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1000C7A9: 09 59 04           or          dword ptr [ecx+4],ebx
  1000C7AC: 8D 4A E0           lea         ecx,[edx-20h]
  1000C7AF: BA 00 00 00 80     mov         edx,80000000h
  1000C7B4: D3 EA              shr         edx,cl
  1000C7B6: 8D 84 B8 C4 00 00  lea         eax,[eax+edi*4+000000C4h]
            00
  1000C7BD: 09 10              or          dword ptr [eax],edx
  1000C7BF: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1000C7C2: 89 06              mov         dword ptr [esi],eax
  1000C7C4: 89 44 30 FC        mov         dword ptr [eax+esi-4],eax
  1000C7C8: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1000C7CB: FF 08              dec         dword ptr [eax]
  1000C7CD: 0F 85 F7 00 00 00  jne         1000C8CA
  1000C7D3: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C7D8: 85 C0              test        eax,eax
  1000C7DA: 0F 84 DC 00 00 00  je          1000C8BC
  1000C7E0: 8B 0D 10 4E 02 10  mov         ecx,dword ptr ds:[10024E10h]
  1000C7E6: 8B 35 30 91 01 10  mov         esi,dword ptr ds:[10019130h]    ; KERNEL32.dll!VirtualFree
  1000C7EC: C1 E1 0F           shl         ecx,0Fh
  1000C7EF: 03 48 0C           add         ecx,dword ptr [eax+0Ch]
  1000C7F2: BB 00 80 00 00     mov         ebx,8000h
  1000C7F7: 68 00 40 00 00     push        4000h
  1000C7FC: 53                 push        ebx
  1000C7FD: 51                 push        ecx
  1000C7FE: FF D6              call        esi
  1000C800: 8B 0D 10 4E 02 10  mov         ecx,dword ptr ds:[10024E10h]
  1000C806: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C80B: BA 00 00 00 80     mov         edx,80000000h
  1000C810: D3 EA              shr         edx,cl
  1000C812: 09 50 08           or          dword ptr [eax+8],edx
  1000C815: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C81A: 8B 0D 10 4E 02 10  mov         ecx,dword ptr ds:[10024E10h]
  1000C820: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000C823: 83 A4 88 C4 00 00  and         dword ptr [eax+ecx*4+000000C4h],0
            00 00
  1000C82B: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C830: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000C833: FE 48 43           dec         byte ptr [eax+43h]
  1000C836: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C83B: 8B 48 10           mov         ecx,dword ptr [eax+10h]
  1000C83E: 80 79 43 00        cmp         byte ptr [ecx+43h],0
  1000C842: 75 09              jne         1000C84D
  1000C844: 83 60 04 FE        and         dword ptr [eax+4],0FFFFFFFEh
  1000C848: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C84D: 83 78 08 FF        cmp         dword ptr [eax+8],0FFFFFFFFh
  1000C851: 75 69              jne         1000C8BC
  1000C853: 53                 push        ebx
  1000C854: 6A 00              push        0
  1000C856: FF 70 0C           push        dword ptr [eax+0Ch]
  1000C859: FF D6              call        esi
  1000C85B: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C860: FF 70 10           push        dword ptr [eax+10h]
  1000C863: 6A 00              push        0
  1000C865: FF 35 28 4E 02 10  push        dword ptr ds:[10024E28h]
  1000C86B: FF 15 A4 90 01 10  call        dword ptr ds:[100190A4h]    ; KERNEL32.dll!HeapFree
  1000C871: A1 1C 4E 02 10     mov         eax,dword ptr ds:[10024E1Ch]
  1000C876: 8B 15 20 4E 02 10  mov         edx,dword ptr ds:[10024E20h]
  1000C87C: 8D 04 80           lea         eax,[eax+eax*4]
  1000C87F: C1 E0 02           shl         eax,2
  1000C882: 8B C8              mov         ecx,eax
  1000C884: A1 18 4E 02 10     mov         eax,dword ptr ds:[10024E18h]
  1000C889: 2B C8              sub         ecx,eax
  1000C88B: 8D 4C 11 EC        lea         ecx,[ecx+edx-14h]
  1000C88F: 51                 push        ecx
  1000C890: 8D 48 14           lea         ecx,[eax+14h]
  1000C893: 51                 push        ecx
  1000C894: 50                 push        eax
  1000C895: E8 76 C3 FF FF     call        10008C10
  1000C89A: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000C89D: 83 C4 0C           add         esp,0Ch
  1000C8A0: FF 0D 1C 4E 02 10  dec         dword ptr ds:[10024E1Ch]
  1000C8A6: 3B 05 18 4E 02 10  cmp         eax,dword ptr ds:[10024E18h]
  1000C8AC: 76 04              jbe         1000C8B2
  1000C8AE: 83 6D 08 14        sub         dword ptr [ebp+8],14h
  1000C8B2: A1 20 4E 02 10     mov         eax,dword ptr ds:[10024E20h]
  1000C8B7: A3 14 4E 02 10     mov         dword ptr ds:[10024E14h],eax
  1000C8BC: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000C8BF: 89 3D 10 4E 02 10  mov         dword ptr ds:[10024E10h],edi
  1000C8C5: A3 18 4E 02 10     mov         dword ptr ds:[10024E18h],eax
  1000C8CA: 5F                 pop         edi
  1000C8CB: 5E                 pop         esi
  1000C8CC: 5B                 pop         ebx
  1000C8CD: C9                 leave
  1000C8CE: C3                 ret
  1000C8CF: 55                 push        ebp
  1000C8D0: 8B EC              mov         ebp,esp
  1000C8D2: 83 EC 14           sub         esp,14h
  1000C8D5: A1 1C 4E 02 10     mov         eax,dword ptr ds:[10024E1Ch]
  1000C8DA: 8B 15 20 4E 02 10  mov         edx,dword ptr ds:[10024E20h]
  1000C8E0: 53                 push        ebx
  1000C8E1: 56                 push        esi
  1000C8E2: 8D 04 80           lea         eax,[eax+eax*4]
  1000C8E5: 57                 push        edi
  1000C8E6: 8D 3C 82           lea         edi,[edx+eax*4]
  1000C8E9: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000C8EC: 89 7D FC           mov         dword ptr [ebp-4],edi
  1000C8EF: 8D 48 17           lea         ecx,[eax+17h]
  1000C8F2: 83 E1 F0           and         ecx,0FFFFFFF0h
  1000C8F5: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  1000C8F8: C1 F9 04           sar         ecx,4
  1000C8FB: 49                 dec         ecx
  1000C8FC: 83 F9 20           cmp         ecx,20h
  1000C8FF: 7D 0E              jge         1000C90F
  1000C901: 83 CE FF           or          esi,0FFFFFFFFh
  1000C904: D3 EE              shr         esi,cl
  1000C906: 83 4D F8 FF        or          dword ptr [ebp-8],0FFFFFFFFh
  1000C90A: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  1000C90D: EB 10              jmp         1000C91F
  1000C90F: 83 C1 E0           add         ecx,0FFFFFFE0h
  1000C912: 83 C8 FF           or          eax,0FFFFFFFFh
  1000C915: 33 F6              xor         esi,esi
  1000C917: D3 E8              shr         eax,cl
  1000C919: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  1000C91C: 89 45 F8           mov         dword ptr [ebp-8],eax
  1000C91F: A1 14 4E 02 10     mov         eax,dword ptr ds:[10024E14h]
  1000C924: 8B D8              mov         ebx,eax
  1000C926: 3B DF              cmp         ebx,edi
  1000C928: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000C92B: 73 19              jae         1000C946
  1000C92D: 8B 4B 04           mov         ecx,dword ptr [ebx+4]
  1000C930: 8B 3B              mov         edi,dword ptr [ebx]
  1000C932: 23 4D F8           and         ecx,dword ptr [ebp-8]
  1000C935: 23 FE              and         edi,esi
  1000C937: 0B CF              or          ecx,edi
  1000C939: 75 0B              jne         1000C946
  1000C93B: 83 C3 14           add         ebx,14h
  1000C93E: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  1000C941: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000C944: 72 E7              jb          1000C92D
  1000C946: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  1000C949: 75 79              jne         1000C9C4
  1000C94B: 8B DA              mov         ebx,edx
  1000C94D: 3B D8              cmp         ebx,eax
  1000C94F: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000C952: 73 15              jae         1000C969
  1000C954: 8B 4B 04           mov         ecx,dword ptr [ebx+4]
  1000C957: 8B 3B              mov         edi,dword ptr [ebx]
  1000C959: 23 4D F8           and         ecx,dword ptr [ebp-8]
  1000C95C: 23 FE              and         edi,esi
  1000C95E: 0B CF              or          ecx,edi
  1000C960: 75 05              jne         1000C967
  1000C962: 83 C3 14           add         ebx,14h
  1000C965: EB E6              jmp         1000C94D
  1000C967: 3B D8              cmp         ebx,eax
  1000C969: 75 59              jne         1000C9C4
  1000C96B: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  1000C96E: 73 11              jae         1000C981
  1000C970: 83 7B 08 00        cmp         dword ptr [ebx+8],0
  1000C974: 75 08              jne         1000C97E
  1000C976: 83 C3 14           add         ebx,14h
  1000C979: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000C97C: EB ED              jmp         1000C96B
  1000C97E: 3B 5D FC           cmp         ebx,dword ptr [ebp-4]
  1000C981: 75 26              jne         1000C9A9
  1000C983: 8B DA              mov         ebx,edx
  1000C985: 3B D8              cmp         ebx,eax
  1000C987: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000C98A: 73 0D              jae         1000C999
  1000C98C: 83 7B 08 00        cmp         dword ptr [ebx+8],0
  1000C990: 75 05              jne         1000C997
  1000C992: 83 C3 14           add         ebx,14h
  1000C995: EB EE              jmp         1000C985
  1000C997: 3B D8              cmp         ebx,eax
  1000C999: 75 0E              jne         1000C9A9
  1000C99B: E8 38 02 00 00     call        1000CBD8
  1000C9A0: 8B D8              mov         ebx,eax
  1000C9A2: 85 DB              test        ebx,ebx
  1000C9A4: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1000C9A7: 74 14              je          1000C9BD
  1000C9A9: 53                 push        ebx
  1000C9AA: E8 DA 02 00 00     call        1000CC89
  1000C9AF: 59                 pop         ecx
  1000C9B0: 8B 4B 10           mov         ecx,dword ptr [ebx+10h]
  1000C9B3: 89 01              mov         dword ptr [ecx],eax
  1000C9B5: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  1000C9B8: 83 38 FF           cmp         dword ptr [eax],0FFFFFFFFh
  1000C9BB: 75 07              jne         1000C9C4
  1000C9BD: 33 C0              xor         eax,eax
  1000C9BF: E9 0F 02 00 00     jmp         1000CBD3
  1000C9C4: 89 1D 14 4E 02 10  mov         dword ptr ds:[10024E14h],ebx
  1000C9CA: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  1000C9CD: 8B 10              mov         edx,dword ptr [eax]
  1000C9CF: 83 FA FF           cmp         edx,0FFFFFFFFh
  1000C9D2: 89 55 FC           mov         dword ptr [ebp-4],edx
  1000C9D5: 74 14              je          1000C9EB
  1000C9D7: 8B 8C 90 C4 00 00  mov         ecx,dword ptr [eax+edx*4+000000C4h]
            00
  1000C9DE: 8B 7C 90 44        mov         edi,dword ptr [eax+edx*4+44h]
  1000C9E2: 23 4D F8           and         ecx,dword ptr [ebp-8]
  1000C9E5: 23 FE              and         edi,esi
  1000C9E7: 0B CF              or          ecx,edi
  1000C9E9: 75 37              jne         1000CA22
  1000C9EB: 8B 90 C4 00 00 00  mov         edx,dword ptr [eax+000000C4h]
  1000C9F1: 8B 70 44           mov         esi,dword ptr [eax+44h]
  1000C9F4: 23 55 F8           and         edx,dword ptr [ebp-8]
  1000C9F7: 23 75 F4           and         esi,dword ptr [ebp-0Ch]
  1000C9FA: 83 65 FC 00        and         dword ptr [ebp-4],0
  1000C9FE: 8D 48 44           lea         ecx,[eax+44h]
  1000CA01: 0B D6              or          edx,esi
  1000CA03: 8B 75 F4           mov         esi,dword ptr [ebp-0Ch]
  1000CA06: 75 17              jne         1000CA1F
  1000CA08: 8B 91 84 00 00 00  mov         edx,dword ptr [ecx+00000084h]
  1000CA0E: FF 45 FC           inc         dword ptr [ebp-4]
  1000CA11: 23 55 F8           and         edx,dword ptr [ebp-8]
  1000CA14: 83 C1 04           add         ecx,4
  1000CA17: 8B FE              mov         edi,esi
  1000CA19: 23 39              and         edi,dword ptr [ecx]
  1000CA1B: 0B D7              or          edx,edi
  1000CA1D: 74 E9              je          1000CA08
  1000CA1F: 8B 55 FC           mov         edx,dword ptr [ebp-4]
  1000CA22: 8B CA              mov         ecx,edx
  1000CA24: 33 FF              xor         edi,edi
  1000CA26: 69 C9 04 02 00 00  imul        ecx,ecx,204h
  1000CA2C: 8D 8C 01 44 01 00  lea         ecx,[ecx+eax+00000144h]
            00
  1000CA33: 89 4D F4           mov         dword ptr [ebp-0Ch],ecx
  1000CA36: 8B 4C 90 44        mov         ecx,dword ptr [eax+edx*4+44h]
  1000CA3A: 23 CE              and         ecx,esi
  1000CA3C: 75 0D              jne         1000CA4B
  1000CA3E: 8B 8C 90 C4 00 00  mov         ecx,dword ptr [eax+edx*4+000000C4h]
            00
  1000CA45: 6A 20              push        20h
  1000CA47: 23 4D F8           and         ecx,dword ptr [ebp-8]
  1000CA4A: 5F                 pop         edi
  1000CA4B: 85 C9              test        ecx,ecx
  1000CA4D: 7C 05              jl          1000CA54
  1000CA4F: D1 E1              shl         ecx,1
  1000CA51: 47                 inc         edi
  1000CA52: EB F7              jmp         1000CA4B
  1000CA54: 8B 4D F4           mov         ecx,dword ptr [ebp-0Ch]
  1000CA57: 8B 54 F9 04        mov         edx,dword ptr [ecx+edi*8+4]
  1000CA5B: 8B 0A              mov         ecx,dword ptr [edx]
  1000CA5D: 2B 4D F0           sub         ecx,dword ptr [ebp-10h]
  1000CA60: 8B F1              mov         esi,ecx
  1000CA62: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1000CA65: C1 FE 04           sar         esi,4
  1000CA68: 4E                 dec         esi
  1000CA69: 83 FE 3F           cmp         esi,3Fh
  1000CA6C: 7E 03              jle         1000CA71
  1000CA6E: 6A 3F              push        3Fh
  1000CA70: 5E                 pop         esi
  1000CA71: 3B F7              cmp         esi,edi
  1000CA73: 0F 84 0D 01 00 00  je          1000CB86
  1000CA79: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  1000CA7C: 3B 4A 08           cmp         ecx,dword ptr [edx+8]
  1000CA7F: 75 61              jne         1000CAE2
  1000CA81: 83 FF 20           cmp         edi,20h
  1000CA84: 7D 2B              jge         1000CAB1
  1000CA86: BB 00 00 00 80     mov         ebx,80000000h
  1000CA8B: 8B CF              mov         ecx,edi
  1000CA8D: D3 EB              shr         ebx,cl
  1000CA8F: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000CA92: 8D 7C 38 04        lea         edi,[eax+edi+4]
  1000CA96: F7 D3              not         ebx
  1000CA98: 89 5D EC           mov         dword ptr [ebp-14h],ebx
  1000CA9B: 23 5C 88 44        and         ebx,dword ptr [eax+ecx*4+44h]
  1000CA9F: 89 5C 88 44        mov         dword ptr [eax+ecx*4+44h],ebx
  1000CAA3: FE 0F              dec         byte ptr [edi]
  1000CAA5: 75 38              jne         1000CADF
  1000CAA7: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1000CAAA: 8B 4D EC           mov         ecx,dword ptr [ebp-14h]
  1000CAAD: 21 0B              and         dword ptr [ebx],ecx
  1000CAAF: EB 31              jmp         1000CAE2
  1000CAB1: 8D 4F E0           lea         ecx,[edi-20h]
  1000CAB4: BB 00 00 00 80     mov         ebx,80000000h
  1000CAB9: D3 EB              shr         ebx,cl
  1000CABB: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000CABE: 8D 7C 38 04        lea         edi,[eax+edi+4]
  1000CAC2: 8D 8C 88 C4 00 00  lea         ecx,[eax+ecx*4+000000C4h]
            00
  1000CAC9: F7 D3              not         ebx
  1000CACB: 21 19              and         dword ptr [ecx],ebx
  1000CACD: FE 0F              dec         byte ptr [edi]
