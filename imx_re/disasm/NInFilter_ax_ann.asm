Microsoft (R) COFF/PE Dumper Version 14.42.34435.0
Copyright (C) Microsoft Corporation.  All rights reserved.


Dump of file C:\Users\speak\.gemini\antigravity\scratch\xp_extract\Program Files\PIXELA\ImageMixer\NInFilter.ax

PE signature found

File Type: DLL

FILE HEADER VALUES
             14C machine (x86)
               5 number of sections
        3965566F time date stamp Thu Jul  6 22:02:55 2000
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
            3400 size of code
            1A00 size of initialized data
               0 size of uninitialized data
            167D entry point (1D1C167D)
            1000 base of code
            5000 base of data
        1D1C0000 image base (1D1C0000 to 1D1C8FFF)
            1000 section alignment
             200 file alignment
            4.00 operating system version
            0.00 image version
            4.00 subsystem version
               0 Win32 version
            9000 size of image
             400 size of headers
           13DBE checksum
               2 subsystem (Windows GUI)
               0 DLL characteristics
          100000 size of stack reserve
            1000 size of stack commit
          100000 size of heap reserve
            1000 size of heap commit
               0 loader flags
              10 number of directories
            5B00 [      A5] RVA [size] of Export Directory
            56C8 [      78] RVA [size] of Import Directory
            7000 [     490] RVA [size] of Resource Directory
               0 [       0] RVA [size] of Exception Directory
               0 [       0] RVA [size] of Certificates Directory
            8000 [     3E0] RVA [size] of Base Relocation Directory
               0 [       0] RVA [size] of Debug Directory
               0 [       0] RVA [size] of Architecture Directory
               0 [       0] RVA [size] of Global Pointer Directory
               0 [       0] RVA [size] of Thread Storage Directory
               0 [       0] RVA [size] of Load Configuration Directory
               0 [       0] RVA [size] of Bound Import Directory
            5000 [      B0] RVA [size] of Import Address Table Directory
               0 [       0] RVA [size] of Delay Import Directory
               0 [       0] RVA [size] of COM Descriptor Directory
               0 [       0] RVA [size] of Reserved Directory


SECTION HEADER #1
   .text name
    32E4 virtual size
    1000 virtual address (1D1C1000 to 1D1C42E3)
    3400 size of raw data
     400 file pointer to raw data (00000400 to 000037FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
60000020 flags
         Code
         Execute Read


; === EXPORT: DllRegisterServer ===
  1D1C1000: 6A 01              push        1
  1D1C1002: E8 33 0A 00 00     call        1D1C1A3A
  1D1C1007: C3                 ret

; === EXPORT: DllUnregisterServer ===
  1D1C1008: 6A 00              push        0
  1D1C100A: E8 2B 0A 00 00     call        1D1C1A3A
  1D1C100F: C3                 ret
  1D1C1010: 56                 push        esi
  1D1C1011: 6A 70              push        70h
  1D1C1013: E8 72 31 00 00     call        1D1C418A
  1D1C1018: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C101C: 59                 pop         ecx
  1D1C101D: 85 C0              test        eax,eax
  1D1C101F: 74 0E              je          1D1C102F
  1D1C1021: 56                 push        esi
  1D1C1022: 8B C8              mov         ecx,eax
  1D1C1024: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C1028: E8 12 00 00 00     call        1D1C103F
  1D1C102D: EB 02              jmp         1D1C1031
  1D1C102F: 33 C0              xor         eax,eax
  1D1C1031: 85 C0              test        eax,eax
  1D1C1033: 75 06              jne         1D1C103B
  1D1C1035: C7 06 0E 00 07 80  mov         dword ptr [esi],8007000Eh
  1D1C103B: 5E                 pop         esi
  1D1C103C: C2 08 00           ret         8
  1D1C103F: 53                 push        ebx
  1D1C1040: 56                 push        esi
  1D1C1041: 57                 push        edi
  1D1C1042: BE D0 50 1C 1D     mov         esi,1D1C50D0h
  1D1C1047: 83 EC 10           sub         esp,10h
  1D1C104A: 8B D9              mov         ebx,ecx
  1D1C104C: 8B FC              mov         edi,esp
  1D1C104E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C104F: FF 74 24 20        push        dword ptr [esp+20h]
  1D1C1053: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1054: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1055: 6A 00              push        0
  1D1C1057: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1058: E8 19 22 00 00     call        1D1C3276
  1D1C105D: 8D 73 58           lea         esi,[ebx+58h]
  1D1C1060: C7 03 D0 51 1C 1D  mov         dword ptr [ebx],1D1C51D0h
  1D1C1066: 56                 push        esi
  1D1C1067: C7 43 0C 94 51 1C  mov         dword ptr [ebx+0Ch],1D1C5194h
            1D
  1D1C106E: C7 43 10 80 51 1C  mov         dword ptr [ebx+10h],1D1C5180h
            1D
  1D1C1075: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C107B: 6A 04              push        4
  1D1C107D: E8 08 31 00 00     call        1D1C418A
  1D1C1082: 85 C0              test        eax,eax
  1D1C1084: 59                 pop         ecx
  1D1C1085: 89 43 54           mov         dword ptr [ebx+54h],eax
  1D1C1088: 75 0C              jne         1D1C1096
  1D1C108A: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C108E: C7 00 0E 00 07 80  mov         dword ptr [eax],8007000Eh
  1D1C1094: EB 38              jmp         1D1C10CE
  1D1C1096: 68 18 01 00 00     push        118h
  1D1C109B: E8 EA 30 00 00     call        1D1C418A
  1D1C10A0: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1D1C10A4: 59                 pop         ecx
  1D1C10A5: 85 C0              test        eax,eax
  1D1C10A7: 74 10              je          1D1C10B9
  1D1C10A9: 68 4C 51 1C 1D     push        1D1C514Ch    ; L"NiwaiDumyInFilter"
  1D1C10AE: 53                 push        ebx
  1D1C10AF: 57                 push        edi
  1D1C10B0: 8B C8              mov         ecx,eax
  1D1C10B2: E8 52 00 00 00     call        1D1C1109
  1D1C10B7: EB 02              jmp         1D1C10BB
  1D1C10B9: 33 C0              xor         eax,eax
  1D1C10BB: 8B 4B 54           mov         ecx,dword ptr [ebx+54h]
  1D1C10BE: 89 01              mov         dword ptr [ecx],eax
  1D1C10C0: 8B 43 54           mov         eax,dword ptr [ebx+54h]
  1D1C10C3: 83 38 00           cmp         dword ptr [eax],0
  1D1C10C6: 75 06              jne         1D1C10CE
  1D1C10C8: C7 07 0E 00 07 80  mov         dword ptr [edi],8007000Eh
  1D1C10CE: 56                 push        esi
  1D1C10CF: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C10D5: 5F                 pop         edi
  1D1C10D6: 8B C3              mov         eax,ebx
  1D1C10D8: 5E                 pop         esi
  1D1C10D9: 5B                 pop         ebx
  1D1C10DA: C2 08 00           ret         8
  1D1C10DD: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C10E1: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C10E4: 50                 push        eax
  1D1C10E5: 8B 08              mov         ecx,dword ptr [eax]
  1D1C10E7: FF 51 08           call        dword ptr [ecx+8]
  1D1C10EA: C2 04 00           ret         4
  1D1C10ED: 56                 push        esi
  1D1C10EE: 8B F1              mov         esi,ecx
  1D1C10F0: E8 E1 21 00 00     call        1D1C32D6
  1D1C10F5: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C10FA: 74 07              je          1D1C1103
  1D1C10FC: 56                 push        esi
  1D1C10FD: E8 8E 30 00 00     call        1D1C4190
  1D1C1102: 59                 pop         ecx
  1D1C1103: 8B C6              mov         eax,esi
  1D1C1105: 5E                 pop         esi
  1D1C1106: C2 04 00           ret         4
  1D1C1109: 56                 push        esi
  1D1C110A: 57                 push        edi
  1D1C110B: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C110F: 8B F1              mov         esi,ecx
  1D1C1111: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C1115: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C1119: 6A 00              push        0
  1D1C111B: E8 1F 24 00 00     call        1D1C353F
  1D1C1120: 8D BE F8 00 00 00  lea         edi,[esi+000000F8h]
  1D1C1126: C7 86 F0 00 00 00  mov         dword ptr [esi+000000F0h],1D1C52D8h
            D8 52 1C 1D
  1D1C1130: 57                 push        edi
  1D1C1131: FF 15 20 50 1C 1D  call        dword ptr ds:[1D1C5020h]    ; KERNEL32.dll!InitializeCriticalSection
  1D1C1137: 83 A6 10 01 00 00  and         dword ptr [esi+00000110h],0
            00
  1D1C113E: 83 A6 14 01 00 00  and         dword ptr [esi+00000114h],0
            00
  1D1C1145: 57                 push        edi
  1D1C1146: C7 06 BC 52 1C 1D  mov         dword ptr [esi],1D1C52BCh
  1D1C114C: C7 46 48 60 52 1C  mov         dword ptr [esi+48h],1D1C5260h
            1D
  1D1C1153: C7 46 54 18 52 1C  mov         dword ptr [esi+54h],1D1C5218h
            1D
  1D1C115A: C7 46 58 04 52 1C  mov         dword ptr [esi+58h],1D1C5204h
            1D
  1D1C1161: C7 86 F0 00 00 00  mov         dword ptr [esi+000000F0h],1D1C51F4h
            F4 51 1C 1D
  1D1C116B: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1171: 57                 push        edi
  1D1C1172: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1178: 8B C6              mov         eax,esi
  1D1C117A: 5F                 pop         edi
  1D1C117B: 5E                 pop         esi
  1D1C117C: C2 0C 00           ret         0Ch
  1D1C117F: B8 01 40 00 80     mov         eax,80004001h
  1D1C1184: C2 0C 00           ret         0Ch
  1D1C1187: 33 C0              xor         eax,eax
  1D1C1189: C3                 ret
  1D1C118A: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C118F: C2 04 00           ret         4
  1D1C1192: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C1196: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C119A: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C119D: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C11A1: 8B 08              mov         ecx,dword ptr [eax]
  1D1C11A3: 50                 push        eax
  1D1C11A4: FF 11              call        dword ptr [ecx]
  1D1C11A6: C2 0C 00           ret         0Ch
  1D1C11A9: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C11AD: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C11B0: 50                 push        eax
  1D1C11B1: 8B 08              mov         ecx,dword ptr [eax]
  1D1C11B3: FF 51 04           call        dword ptr [ecx+4]
  1D1C11B6: C2 04 00           ret         4
  1D1C11B9: 56                 push        esi
  1D1C11BA: 8B F1              mov         esi,ecx
  1D1C11BC: E8 18 00 00 00     call        1D1C11D9
  1D1C11C1: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C11C6: 74 0A              je          1D1C11D2
  1D1C11C8: 8D 46 B8           lea         eax,[esi-48h]
  1D1C11CB: 50                 push        eax
  1D1C11CC: E8 BF 2F 00 00     call        1D1C4190
  1D1C11D1: 59                 pop         ecx
  1D1C11D2: 8D 46 B8           lea         eax,[esi-48h]
  1D1C11D5: 5E                 pop         esi
  1D1C11D6: C2 04 00           ret         4
  1D1C11D9: 56                 push        esi
  1D1C11DA: 8B F1              mov         esi,ecx
  1D1C11DC: 57                 push        edi
  1D1C11DD: C7 46 B8 BC 52 1C  mov         dword ptr [esi-48h],1D1C52BCh
            1D
  1D1C11E4: C7 06 60 52 1C 1D  mov         dword ptr [esi],1D1C5260h
  1D1C11EA: 8D BE B0 00 00 00  lea         edi,[esi+000000B0h]
  1D1C11F0: C7 46 0C 18 52 1C  mov         dword ptr [esi+0Ch],1D1C5218h
            1D
  1D1C11F7: C7 46 10 04 52 1C  mov         dword ptr [esi+10h],1D1C5204h
            1D
  1D1C11FE: 57                 push        edi
  1D1C11FF: C7 86 A8 00 00 00  mov         dword ptr [esi+000000A8h],1D1C51F4h
            F4 51 1C 1D
  1D1C1209: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C120F: 57                 push        edi
  1D1C1210: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1216: 57                 push        edi
  1D1C1217: FF 15 24 50 1C 1D  call        dword ptr ds:[1D1C5024h]    ; KERNEL32.dll!DeleteCriticalSection
  1D1C121D: 8B CE              mov         ecx,esi
  1D1C121F: E8 99 23 00 00     call        1D1C35BD
  1D1C1224: 5F                 pop         edi
  1D1C1225: 5E                 pop         esi
  1D1C1226: C3                 ret
  1D1C1227: 55                 push        ebp
  1D1C1228: 8B EC              mov         ebp,esp
  1D1C122A: 53                 push        ebx
  1D1C122B: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1D1C122E: 56                 push        esi
  1D1C122F: 57                 push        edi
  1D1C1230: 8B 83 A0 00 00 00  mov         eax,dword ptr [ebx+000000A0h]
  1D1C1236: 83 C0 58           add         eax,58h
  1D1C1239: 50                 push        eax
  1D1C123A: 89 45 08           mov         dword ptr [ebp+8],eax
  1D1C123D: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1243: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C1246: 6A 04              push        4
  1D1C1248: 59                 pop         ecx
  1D1C1249: BF F0 50 1C 1D     mov         edi,1D1C50F0h
  1D1C124E: 33 C0              xor         eax,eax
  1D1C1250: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1252: 75 22              jne         1D1C1276
  1D1C1254: 8D 43 B8           lea         eax,[ebx-48h]
  1D1C1257: 8D 8B A8 00 00 00  lea         ecx,[ebx+000000A8h]
  1D1C125D: F7 D8              neg         eax
  1D1C125F: 1B C0              sbb         eax,eax
  1D1C1261: 23 C1              and         eax,ecx
  1D1C1263: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1D1C1266: 89 01              mov         dword ptr [ecx],eax
  1D1C1268: 8B 4B 0C           mov         ecx,dword ptr [ebx+0Ch]
  1D1C126B: 8D 43 0C           lea         eax,[ebx+0Ch]
  1D1C126E: 50                 push        eax
  1D1C126F: FF 51 04           call        dword ptr [ecx+4]
  1D1C1272: 33 F6              xor         esi,esi
  1D1C1274: EB 0E              jmp         1D1C1284
  1D1C1276: FF 75 10           push        dword ptr [ebp+10h]
  1D1C1279: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C127C: 53                 push        ebx
  1D1C127D: E8 6A 15 00 00     call        1D1C27EC
  1D1C1282: 8B F0              mov         esi,eax
  1D1C1284: FF 75 08           push        dword ptr [ebp+8]
  1D1C1287: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C128D: 8B C6              mov         eax,esi
  1D1C128F: 5F                 pop         edi
  1D1C1290: 5E                 pop         esi
  1D1C1291: 5B                 pop         ebx
  1D1C1292: 5D                 pop         ebp
  1D1C1293: C2 0C 00           ret         0Ch
  1D1C1296: 56                 push        esi
  1D1C1297: 57                 push        edi
  1D1C1298: 8B F9              mov         edi,ecx
  1D1C129A: 8B B7 E8 00 00 00  mov         esi,dword ptr [edi+000000E8h]
  1D1C12A0: 83 C6 58           add         esi,58h
  1D1C12A3: 56                 push        esi
  1D1C12A4: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C12AA: 8B BF F4 00 00 00  mov         edi,dword ptr [edi+000000F4h]
  1D1C12B0: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C12B4: 8B 07              mov         eax,dword ptr [edi]
  1D1C12B6: 57                 push        edi
  1D1C12B7: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C12BA: 6A 01              push        1
  1D1C12BC: 5F                 pop         edi
  1D1C12BD: 3B C7              cmp         eax,edi
  1D1C12BF: 74 02              je          1D1C12C3
  1D1C12C1: 8B F8              mov         edi,eax
  1D1C12C3: 56                 push        esi
  1D1C12C4: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C12CA: 8B C7              mov         eax,edi
  1D1C12CC: 5F                 pop         edi
  1D1C12CD: 5E                 pop         esi
  1D1C12CE: C2 04 00           ret         4
  1D1C12D1: E8 87 24 00 00     call        1D1C375D
  1D1C12D6: 85 C0              test        eax,eax
  1D1C12D8: 7C 02              jl          1D1C12DC
  1D1C12DA: 33 C0              xor         eax,eax
  1D1C12DC: C3                 ret
  1D1C12DD: 56                 push        esi
  1D1C12DE: 57                 push        edi
  1D1C12DF: 8B F9              mov         edi,ecx
  1D1C12E1: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C12E7: 83 C6 58           add         esi,58h
  1D1C12EA: 56                 push        esi
  1D1C12EB: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C12F1: 8B CF              mov         ecx,edi
  1D1C12F3: E8 A0 1D 00 00     call        1D1C3098
  1D1C12F8: 56                 push        esi
  1D1C12F9: 8B F8              mov         edi,eax
  1D1C12FB: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1301: 8B C7              mov         eax,edi
  1D1C1303: 5F                 pop         edi
  1D1C1304: 5E                 pop         esi
  1D1C1305: C3                 ret
  1D1C1306: 56                 push        esi
  1D1C1307: 57                 push        edi
  1D1C1308: 8B F9              mov         edi,ecx
  1D1C130A: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C1310: 83 C6 58           add         esi,58h
  1D1C1313: 56                 push        esi
  1D1C1314: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C131A: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C131E: 8B BF AC 00 00 00  mov         edi,dword ptr [edi+000000ACh]
  1D1C1324: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C1328: 8B 07              mov         eax,dword ptr [edi]
  1D1C132A: 57                 push        edi
  1D1C132B: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C132E: 56                 push        esi
  1D1C132F: 8B F8              mov         edi,eax
  1D1C1331: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1337: 8B C7              mov         eax,edi
  1D1C1339: 5F                 pop         edi
  1D1C133A: 5E                 pop         esi
  1D1C133B: C2 08 00           ret         8
  1D1C133E: 56                 push        esi
  1D1C133F: 57                 push        edi
  1D1C1340: 8B F9              mov         edi,ecx
  1D1C1342: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C1348: 83 C6 58           add         esi,58h
  1D1C134B: 56                 push        esi
  1D1C134C: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1352: 8B BF AC 00 00 00  mov         edi,dword ptr [edi+000000ACh]
  1D1C1358: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C135C: 8B 07              mov         eax,dword ptr [edi]
  1D1C135E: 57                 push        edi
  1D1C135F: FF 50 18           call        dword ptr [eax+18h]
  1D1C1362: 56                 push        esi
  1D1C1363: 8B F8              mov         edi,eax
  1D1C1365: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C136B: 8B C7              mov         eax,edi
  1D1C136D: 5F                 pop         edi
  1D1C136E: 5E                 pop         esi
  1D1C136F: C2 04 00           ret         4
  1D1C1372: 56                 push        esi
  1D1C1373: 57                 push        edi
  1D1C1374: 8B F9              mov         edi,ecx
  1D1C1376: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C137C: 83 C6 58           add         esi,58h
  1D1C137F: 56                 push        esi
  1D1C1380: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1386: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C138A: 8B BF AC 00 00 00  mov         edi,dword ptr [edi+000000ACh]
  1D1C1390: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C1394: 8B 07              mov         eax,dword ptr [edi]
  1D1C1396: 57                 push        edi
  1D1C1397: FF 50 14           call        dword ptr [eax+14h]
  1D1C139A: 56                 push        esi
  1D1C139B: 8B F8              mov         edi,eax
  1D1C139D: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C13A3: 8B C7              mov         eax,edi
  1D1C13A5: 5F                 pop         edi
  1D1C13A6: 5E                 pop         esi
  1D1C13A7: C2 08 00           ret         8
  1D1C13AA: 56                 push        esi
  1D1C13AB: 57                 push        edi
  1D1C13AC: 8B F9              mov         edi,ecx
  1D1C13AE: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C13B4: 83 C6 58           add         esi,58h
  1D1C13B7: 56                 push        esi
  1D1C13B8: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C13BE: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C13C2: 8B CF              mov         ecx,edi
  1D1C13C4: E8 96 17 00 00     call        1D1C2B5F
  1D1C13C9: 8B BF AC 00 00 00  mov         edi,dword ptr [edi+000000ACh]
  1D1C13CF: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C13D3: 8B 07              mov         eax,dword ptr [edi]
  1D1C13D5: 57                 push        edi
  1D1C13D6: FF 50 10           call        dword ptr [eax+10h]
  1D1C13D9: 56                 push        esi
  1D1C13DA: 8B F8              mov         edi,eax
  1D1C13DC: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C13E2: 8B C7              mov         eax,edi
  1D1C13E4: 5F                 pop         edi
  1D1C13E5: 5E                 pop         esi
  1D1C13E6: C2 04 00           ret         4
  1D1C13E9: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C13ED: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C13F1: 89 48 04           mov         dword ptr [eax+4],ecx
  1D1C13F4: 33 C0              xor         eax,eax
  1D1C13F6: C2 08 00           ret         8
  1D1C13F9: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C13FE: E9 8F FD FF FF     jmp         1D1C1192
  1D1C1403: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C1408: E9 9C FD FF FF     jmp         1D1C11A9
  1D1C140D: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C1412: E9 C6 FC FF FF     jmp         1D1C10DD
  1D1C1417: 81 6C 24 04 9C 00  sub         dword ptr [esp+4],9Ch
            00 00
  1D1C141F: E9 6E FD FF FF     jmp         1D1C1192
  1D1C1424: 81 6C 24 04 9C 00  sub         dword ptr [esp+4],9Ch
            00 00
  1D1C142C: E9 78 FD FF FF     jmp         1D1C11A9
  1D1C1431: 81 6C 24 04 9C 00  sub         dword ptr [esp+4],9Ch
            00 00
  1D1C1439: E9 9F FC FF FF     jmp         1D1C10DD
  1D1C143E: 56                 push        esi
  1D1C143F: 8B F1              mov         esi,ecx
  1D1C1441: 57                 push        edi
  1D1C1442: 6A 00              push        0
  1D1C1444: 8D 7E 04           lea         edi,[esi+4]
  1D1C1447: 8B CF              mov         ecx,edi
  1D1C1449: E8 D1 25 00 00     call        1D1C3A1F
  1D1C144E: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C1452: 83 66 08 00        and         dword ptr [esi+8],0
  1D1C1456: 89 07              mov         dword ptr [edi],eax
  1D1C1458: C7 06 E8 52 1C 1D  mov         dword ptr [esi],1D1C52E8h
  1D1C145E: 8B C6              mov         eax,esi
  1D1C1460: 5F                 pop         edi
  1D1C1461: 5E                 pop         esi
  1D1C1462: C2 04 00           ret         4
  1D1C1465: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C1469: 56                 push        esi
  1D1C146A: 85 C0              test        eax,eax
  1D1C146C: 57                 push        edi
  1D1C146D: 75 07              jne         1D1C1476
  1D1C146F: B8 03 40 00 80     mov         eax,80004003h
  1D1C1474: EB 3C              jmp         1D1C14B2
  1D1C1476: 83 20 00           and         dword ptr [eax],0
  1D1C1479: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C147D: 6A 10              push        10h
  1D1C147F: BF A8 56 1C 1D     mov         edi,1D1C56A8h
  1D1C1484: 59                 pop         ecx
  1D1C1485: 33 D2              xor         edx,edx
  1D1C1487: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C1489: 74 19              je          1D1C14A4
  1D1C148B: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C148F: 6A 10              push        10h
  1D1C1491: 59                 pop         ecx
  1D1C1492: BF 98 56 1C 1D     mov         edi,1D1C5698h
  1D1C1497: 33 D2              xor         edx,edx
  1D1C1499: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C149B: 74 07              je          1D1C14A4
  1D1C149D: B8 02 40 00 80     mov         eax,80004002h
  1D1C14A2: EB 0E              jmp         1D1C14B2
  1D1C14A4: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C14A8: 89 08              mov         dword ptr [eax],ecx
  1D1C14AA: 51                 push        ecx
  1D1C14AB: 8B 01              mov         eax,dword ptr [ecx]
  1D1C14AD: FF 50 04           call        dword ptr [eax+4]
  1D1C14B0: 33 C0              xor         eax,eax
  1D1C14B2: 5F                 pop         edi
  1D1C14B3: 5E                 pop         esi
  1D1C14B4: C2 0C 00           ret         0Ch
  1D1C14B7: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C14BB: FF 40 08           inc         dword ptr [eax+8]
  1D1C14BE: 8B 40 08           mov         eax,dword ptr [eax+8]
  1D1C14C1: C2 04 00           ret         4
  1D1C14C4: 56                 push        esi
  1D1C14C5: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C14C9: FF 4E 08           dec         dword ptr [esi+8]
  1D1C14CC: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C14CF: 75 15              jne         1D1C14E6
  1D1C14D1: 85 F6              test        esi,esi
  1D1C14D3: 74 0F              je          1D1C14E4
  1D1C14D5: 8D 4E 04           lea         ecx,[esi+4]
  1D1C14D8: E8 56 25 00 00     call        1D1C3A33
  1D1C14DD: 56                 push        esi
  1D1C14DE: E8 AD 2C 00 00     call        1D1C4190
  1D1C14E3: 59                 pop         ecx
  1D1C14E4: 33 C0              xor         eax,eax
  1D1C14E6: 5E                 pop         esi
  1D1C14E7: C2 04 00           ret         4
  1D1C14EA: 55                 push        ebp
  1D1C14EB: 8B EC              mov         ebp,esp
  1D1C14ED: 51                 push        ecx
  1D1C14EE: 83 7D 14 00        cmp         dword ptr [ebp+14h],0
  1D1C14F2: 56                 push        esi
  1D1C14F3: 57                 push        edi
  1D1C14F4: 75 07              jne         1D1C14FD
  1D1C14F6: B8 03 40 00 80     mov         eax,80004003h
  1D1C14FB: EB 7D              jmp         1D1C157A
  1D1C14FD: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  1D1C1501: 74 18              je          1D1C151B
  1D1C1503: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1D1C1506: 6A 10              push        10h
  1D1C1508: 59                 pop         ecx
  1D1C1509: BF A8 56 1C 1D     mov         edi,1D1C56A8h
  1D1C150E: 33 C0              xor         eax,eax
  1D1C1510: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C1512: 74 07              je          1D1C151B
  1D1C1514: B8 02 40 00 80     mov         eax,80004002h
  1D1C1519: EB 5F              jmp         1D1C157A
  1D1C151B: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C151E: 83 65 FC 00        and         dword ptr [ebp-4],0
  1D1C1522: 8D 4D FC           lea         ecx,[ebp-4]
  1D1C1525: 8B 40 04           mov         eax,dword ptr [eax+4]
  1D1C1528: 85 C9              test        ecx,ecx
  1D1C152A: 75 04              jne         1D1C1530
  1D1C152C: 33 F6              xor         esi,esi
  1D1C152E: EB 0C              jmp         1D1C153C
  1D1C1530: 8D 4D FC           lea         ecx,[ebp-4]
  1D1C1533: 51                 push        ecx
  1D1C1534: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C1537: FF 50 08           call        dword ptr [eax+8]
  1D1C153A: 8B F0              mov         esi,eax
  1D1C153C: 85 F6              test        esi,esi
  1D1C153E: 75 0E              jne         1D1C154E
  1D1C1540: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C1543: 85 C0              test        eax,eax
  1D1C1545: 7C 33              jl          1D1C157A
  1D1C1547: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C154C: EB 2C              jmp         1D1C157A
  1D1C154E: 83 7D FC 00        cmp         dword ptr [ebp-4],0
  1D1C1552: 8B 06              mov         eax,dword ptr [esi]
  1D1C1554: 7D 09              jge         1D1C155F
  1D1C1556: 6A 01              push        1
  1D1C1558: 8B CE              mov         ecx,esi
  1D1C155A: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C155D: EB 18              jmp         1D1C1577
  1D1C155F: 56                 push        esi
  1D1C1560: FF 50 04           call        dword ptr [eax+4]
  1D1C1563: FF 75 14           push        dword ptr [ebp+14h]
  1D1C1566: 8B 06              mov         eax,dword ptr [esi]
  1D1C1568: FF 75 10           push        dword ptr [ebp+10h]
  1D1C156B: 56                 push        esi
  1D1C156C: FF 10              call        dword ptr [eax]
  1D1C156E: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C1571: 8B 06              mov         eax,dword ptr [esi]
  1D1C1573: 56                 push        esi
  1D1C1574: FF 50 08           call        dword ptr [eax+8]
  1D1C1577: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C157A: 5F                 pop         edi
  1D1C157B: 5E                 pop         esi
  1D1C157C: C9                 leave
  1D1C157D: C2 10 00           ret         10h
  1D1C1580: 83 7C 24 08 00     cmp         dword ptr [esp+8],0
  1D1C1585: 74 08              je          1D1C158F
  1D1C1587: FF 05 BC 60 1C 1D  inc         dword ptr ds:[1D1C60BCh]
  1D1C158D: EB 06              jmp         1D1C1595
  1D1C158F: FF 0D BC 60 1C 1D  dec         dword ptr ds:[1D1C60BCh]
  1D1C1595: 33 C0              xor         eax,eax
  1D1C1597: C2 08 00           ret         8

; === EXPORT: DllGetClassObject ===
  1D1C159A: 55                 push        ebp
  1D1C159B: 8B EC              mov         ebp,esp
  1D1C159D: 53                 push        ebx
  1D1C159E: 56                 push        esi
  1D1C159F: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C15A2: 57                 push        edi
  1D1C15A3: 6A 10              push        10h
  1D1C15A5: BF A8 56 1C 1D     mov         edi,1D1C56A8h
  1D1C15AA: 59                 pop         ecx
  1D1C15AB: 33 C0              xor         eax,eax
  1D1C15AD: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C15AF: 74 18              je          1D1C15C9
  1D1C15B1: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C15B4: 6A 10              push        10h
  1D1C15B6: 59                 pop         ecx
  1D1C15B7: BF 98 56 1C 1D     mov         edi,1D1C5698h
  1D1C15BC: 33 C0              xor         eax,eax
  1D1C15BE: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C15C0: 74 07              je          1D1C15C9
  1D1C15C2: B8 02 40 00 80     mov         eax,80004002h
  1D1C15C7: EB 31              jmp         1D1C15FA
  1D1C15C9: A1 14 60 1C 1D     mov         eax,dword ptr ds:[1D1C6014h]
  1D1C15CE: 83 65 0C 00        and         dword ptr [ebp+0Ch],0
  1D1C15D2: 85 C0              test        eax,eax
  1D1C15D4: 7E 1F              jle         1D1C15F5
  1D1C15D6: BB 00 60 1C 1D     mov         ebx,1D1C6000h
  1D1C15DB: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1D1C15DE: 8B 73 04           mov         esi,dword ptr [ebx+4]
  1D1C15E1: 6A 10              push        10h
  1D1C15E3: 33 D2              xor         edx,edx
  1D1C15E5: 59                 pop         ecx
  1D1C15E6: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C15E8: 74 17              je          1D1C1601
  1D1C15EA: FF 45 0C           inc         dword ptr [ebp+0Ch]
  1D1C15ED: 83 C3 14           add         ebx,14h
  1D1C15F0: 39 45 0C           cmp         dword ptr [ebp+0Ch],eax
  1D1C15F3: 7C E6              jl          1D1C15DB
  1D1C15F5: B8 11 01 04 80     mov         eax,80040111h
  1D1C15FA: 5F                 pop         edi
  1D1C15FB: 5E                 pop         esi
  1D1C15FC: 5B                 pop         ebx
  1D1C15FD: 5D                 pop         ebp
  1D1C15FE: C2 0C 00           ret         0Ch
  1D1C1601: 6A 0C              push        0Ch
  1D1C1603: E8 82 2B 00 00     call        1D1C418A
  1D1C1608: 85 C0              test        eax,eax
  1D1C160A: 59                 pop         ecx
  1D1C160B: 74 0A              je          1D1C1617
  1D1C160D: 53                 push        ebx
  1D1C160E: 8B C8              mov         ecx,eax
  1D1C1610: E8 29 FE FF FF     call        1D1C143E
  1D1C1615: EB 02              jmp         1D1C1619
  1D1C1617: 33 C0              xor         eax,eax
  1D1C1619: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1D1C161C: 85 C0              test        eax,eax
  1D1C161E: 89 01              mov         dword ptr [ecx],eax
  1D1C1620: 75 07              jne         1D1C1629
  1D1C1622: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C1627: EB D1              jmp         1D1C15FA
  1D1C1629: 8B 08              mov         ecx,dword ptr [eax]
  1D1C162B: 50                 push        eax
  1D1C162C: FF 51 04           call        dword ptr [ecx+4]
  1D1C162F: 33 C0              xor         eax,eax
  1D1C1631: EB C7              jmp         1D1C15FA
  1D1C1633: 57                 push        edi
  1D1C1634: 33 FF              xor         edi,edi
  1D1C1636: 39 3D 14 60 1C 1D  cmp         dword ptr ds:[1D1C6014h],edi
  1D1C163C: 7E 22              jle         1D1C1660
  1D1C163E: 56                 push        esi
  1D1C163F: BE 0C 60 1C 1D     mov         esi,1D1C600Ch
  1D1C1644: 8B 06              mov         eax,dword ptr [esi]
  1D1C1646: 85 C0              test        eax,eax
  1D1C1648: 74 09              je          1D1C1653
  1D1C164A: FF 76 F8           push        dword ptr [esi-8]
  1D1C164D: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C1651: FF D0              call        eax
  1D1C1653: 47                 inc         edi
  1D1C1654: 83 C6 14           add         esi,14h
  1D1C1657: 3B 3D 14 60 1C 1D  cmp         edi,dword ptr ds:[1D1C6014h]
  1D1C165D: 7C E5              jl          1D1C1644
  1D1C165F: 5E                 pop         esi
  1D1C1660: 5F                 pop         edi
  1D1C1661: C2 04 00           ret         4

; === EXPORT: DllCanUnloadNow ===
  1D1C1664: 83 3D BC 60 1C 1D  cmp         dword ptr ds:[1D1C60BCh],0
            00
  1D1C166B: 7F 0C              jg          1D1C1679
  1D1C166D: 83 3D C4 60 1C 1D  cmp         dword ptr ds:[1D1C60C4h],0
            00
  1D1C1674: 75 03              jne         1D1C1679
  1D1C1676: 33 C0              xor         eax,eax
  1D1C1678: C3                 ret
  1D1C1679: 6A 01              push        1
  1D1C167B: 58                 pop         eax
  1D1C167C: C3                 ret
  1D1C167D: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C1681: 56                 push        esi
  1D1C1682: 83 E8 00           sub         eax,0
  1D1C1685: 74 45              je          1D1C16CC
  1D1C1687: 48                 dec         eax
  1D1C1688: 75 49              jne         1D1C16D3
  1D1C168A: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C168E: 56                 push        esi
  1D1C168F: FF 15 30 50 1C 1D  call        dword ptr ds:[1D1C5030h]    ; KERNEL32.dll!DisableThreadLibraryCalls
  1D1C1695: 68 28 60 1C 1D     push        1D1C6028h
  1D1C169A: C7 05 24 60 1C 1D  mov         dword ptr ds:[1D1C6024h],1
            01 00 00 00
  1D1C16A4: C7 05 28 60 1C 1D  mov         dword ptr ds:[1D1C6028h],94h
            94 00 00 00
  1D1C16AE: FF 15 44 50 1C 1D  call        dword ptr ds:[1D1C5044h]    ; KERNEL32.dll!GetVersionExA
  1D1C16B4: 85 C0              test        eax,eax
  1D1C16B6: 74 0A              je          1D1C16C2
  1D1C16B8: A1 38 60 1C 1D     mov         eax,dword ptr ds:[1D1C6038h]
  1D1C16BD: A3 24 60 1C 1D     mov         dword ptr ds:[1D1C6024h],eax
  1D1C16C2: 89 35 20 60 1C 1D  mov         dword ptr ds:[1D1C6020h],esi
  1D1C16C8: 6A 01              push        1
  1D1C16CA: EB 02              jmp         1D1C16CE
  1D1C16CC: 6A 00              push        0
  1D1C16CE: E8 60 FF FF FF     call        1D1C1633
  1D1C16D3: 6A 01              push        1
  1D1C16D5: 58                 pop         eax
  1D1C16D6: 5E                 pop         esi
  1D1C16D7: C2 0C 00           ret         0Ch
  1D1C16DA: 55                 push        ebp
  1D1C16DB: 8B EC              mov         ebp,esp
  1D1C16DD: 81 EC 14 01 00 00  sub         esp,114h
  1D1C16E3: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C16E6: FF 15 34 50 1C 1D  call        dword ptr ds:[1D1C5034h]    ; KERNEL32.dll!lstrlenA
  1D1C16EC: 85 C0              test        eax,eax
  1D1C16EE: 75 0A              jne         1D1C16FA
  1D1C16F0: B8 05 40 00 80     mov         eax,80004005h
  1D1C16F5: E9 8E 00 00 00     jmp         1D1C1788
  1D1C16FA: 8D 45 FC           lea         eax,[ebp-4]
  1D1C16FD: 56                 push        esi
  1D1C16FE: 50                 push        eax
  1D1C16FF: 33 F6              xor         esi,esi
  1D1C1701: 68 00 00 00 02     push        2000000h
  1D1C1706: 56                 push        esi
  1D1C1707: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C170A: FF 75 08           push        dword ptr [ebp+8]
  1D1C170D: FF 15 00 50 1C 1D  call        dword ptr ds:[1D1C5000h]    ; ADVAPI32.dll!RegOpenKeyExA
  1D1C1713: 3B C6              cmp         eax,esi
  1D1C1715: 75 6E              jne         1D1C1785
  1D1C1717: 8D 45 F0           lea         eax,[ebp-10h]
  1D1C171A: 57                 push        edi
  1D1C171B: 50                 push        eax
  1D1C171C: 56                 push        esi
  1D1C171D: 56                 push        esi
  1D1C171E: 8D 45 F8           lea         eax,[ebp-8]
  1D1C1721: 8B 3D 14 50 1C 1D  mov         edi,dword ptr ds:[1D1C5014h]    ; ADVAPI32.dll!RegEnumKeyExA
  1D1C1727: 56                 push        esi
  1D1C1728: 50                 push        eax
  1D1C1729: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  1D1C172F: 50                 push        eax
  1D1C1730: 56                 push        esi
  1D1C1731: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1734: C7 45 F8 04 01 00  mov         dword ptr [ebp-8],104h
            00
  1D1C173B: FF D7              call        edi
  1D1C173D: 3B C6              cmp         eax,esi
  1D1C173F: 75 2E              jne         1D1C176F
  1D1C1741: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  1D1C1747: 50                 push        eax
  1D1C1748: FF 75 FC           push        dword ptr [ebp-4]
  1D1C174B: E8 8A FF FF FF     call        1D1C16DA
  1D1C1750: 8D 45 F0           lea         eax,[ebp-10h]
  1D1C1753: C7 45 F8 04 01 00  mov         dword ptr [ebp-8],104h
            00
  1D1C175A: 50                 push        eax
  1D1C175B: 56                 push        esi
  1D1C175C: 56                 push        esi
  1D1C175D: 8D 45 F8           lea         eax,[ebp-8]
  1D1C1760: 56                 push        esi
  1D1C1761: 50                 push        eax
  1D1C1762: 8D 85 EC FE FF FF  lea         eax,[ebp+FFFFFEECh]
  1D1C1768: 50                 push        eax
  1D1C1769: 56                 push        esi
  1D1C176A: FF 75 FC           push        dword ptr [ebp-4]
  1D1C176D: EB CC              jmp         1D1C173B
  1D1C176F: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1772: FF 15 18 50 1C 1D  call        dword ptr ds:[1D1C5018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C1778: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C177B: FF 75 08           push        dword ptr [ebp+8]
  1D1C177E: FF 15 10 50 1C 1D  call        dword ptr ds:[1D1C5010h]    ; ADVAPI32.dll!RegDeleteKeyA
  1D1C1784: 5F                 pop         edi
  1D1C1785: 33 C0              xor         eax,eax
  1D1C1787: 5E                 pop         esi
  1D1C1788: C9                 leave
  1D1C1789: C2 08 00           ret         8
  1D1C178C: 55                 push        ebp
  1D1C178D: 8B EC              mov         ebp,esp
  1D1C178F: 81 EC 5C 01 00 00  sub         esp,15Ch
  1D1C1795: 53                 push        ebx
  1D1C1796: 56                 push        esi
  1D1C1797: 57                 push        edi
  1D1C1798: 8D 85 A4 FE FF FF  lea         eax,[ebp+FFFFFEA4h]
  1D1C179E: 6A 27              push        27h
  1D1C17A0: 50                 push        eax
  1D1C17A1: 8D 45 08           lea         eax,[ebp+8]
  1D1C17A4: 50                 push        eax
  1D1C17A5: FF 15 94 50 1C 1D  call        dword ptr ds:[1D1C5094h]    ; ole32.dll!StringFromGUID2
  1D1C17AB: 8B 35 88 50 1C 1D  mov         esi,dword ptr ds:[1D1C5088h]    ; USER32.dll!wsprintfA
  1D1C17B1: 8D 85 A4 FE FF FF  lea         eax,[ebp+FFFFFEA4h]
  1D1C17B7: 50                 push        eax
  1D1C17B8: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C17BE: 68 24 53 1C 1D     push        1D1C5324h    ; "CLSID\%ls"
  1D1C17C3: 50                 push        eax
  1D1C17C4: FF D6              call        esi
  1D1C17C6: 8B 1D 04 50 1C 1D  mov         ebx,dword ptr ds:[1D1C5004h]    ; ADVAPI32.dll!RegCreateKeyA
  1D1C17CC: 83 C4 0C           add         esp,0Ch
  1D1C17CF: 8D 45 FC           lea         eax,[ebp-4]
  1D1C17D2: 50                 push        eax
  1D1C17D3: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C17D9: 50                 push        eax
  1D1C17DA: 68 00 00 00 80     push        80000000h
  1D1C17DF: FF D3              call        ebx
  1D1C17E1: 85 C0              test        eax,eax
  1D1C17E3: 0F 85 C2 00 00 00  jne         1D1C18AB
  1D1C17E9: FF 75 18           push        dword ptr [ebp+18h]
  1D1C17EC: BF 20 53 1C 1D     mov         edi,1D1C5320h    ; "%ls"
  1D1C17F1: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C17F7: 57                 push        edi
  1D1C17F8: 50                 push        eax
  1D1C17F9: FF D6              call        esi
  1D1C17FB: 83 C4 0C           add         esp,0Ch
  1D1C17FE: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C1804: 68 04 01 00 00     push        104h
  1D1C1809: 50                 push        eax
  1D1C180A: 6A 01              push        1
  1D1C180C: 6A 00              push        0
  1D1C180E: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1811: FF 15 08 50 1C 1D  call        dword ptr ds:[1D1C5008h]    ; ADVAPI32.dll!RegSetValueA
  1D1C1817: 85 C0              test        eax,eax
  1D1C1819: 89 45 18           mov         dword ptr [ebp+18h],eax
  1D1C181C: 74 0B              je          1D1C1829
  1D1C181E: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1821: FF 15 18 50 1C 1D  call        dword ptr ds:[1D1C5018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C1827: EB 7F              jmp         1D1C18A8
  1D1C1829: FF 75 24           push        dword ptr [ebp+24h]
  1D1C182C: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C1832: 57                 push        edi
  1D1C1833: 50                 push        eax
  1D1C1834: FF D6              call        esi
  1D1C1836: 83 C4 0C           add         esp,0Ch
  1D1C1839: 8D 45 F8           lea         eax,[ebp-8]
  1D1C183C: 50                 push        eax
  1D1C183D: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C1843: 50                 push        eax
  1D1C1844: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1847: FF D3              call        ebx
  1D1C1849: 8B D8              mov         ebx,eax
  1D1C184B: 85 DB              test        ebx,ebx
  1D1C184D: 74 0D              je          1D1C185C
  1D1C184F: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1852: FF 15 18 50 1C 1D  call        dword ptr ds:[1D1C5018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C1858: 8B C3              mov         eax,ebx
  1D1C185A: EB 4F              jmp         1D1C18AB
  1D1C185C: FF 75 1C           push        dword ptr [ebp+1Ch]
  1D1C185F: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C1865: 57                 push        edi
  1D1C1866: 50                 push        eax
  1D1C1867: FF D6              call        esi
  1D1C1869: 8B 1D 34 50 1C 1D  mov         ebx,dword ptr ds:[1D1C5034h]    ; KERNEL32.dll!lstrlenA
  1D1C186F: 83 C4 0C           add         esp,0Ch
  1D1C1872: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C1878: 50                 push        eax
  1D1C1879: FF D3              call        ebx
  1D1C187B: 40                 inc         eax
  1D1C187C: 50                 push        eax
  1D1C187D: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C1883: 50                 push        eax
  1D1C1884: 6A 01              push        1
  1D1C1886: 6A 00              push        0
  1D1C1888: FF 75 F8           push        dword ptr [ebp-8]
  1D1C188B: FF 15 08 50 1C 1D  call        dword ptr ds:[1D1C5008h]    ; ADVAPI32.dll!RegSetValueA
  1D1C1891: 85 C0              test        eax,eax
  1D1C1893: 89 45 18           mov         dword ptr [ebp+18h],eax
  1D1C1896: 74 1F              je          1D1C18B7
  1D1C1898: FF 75 FC           push        dword ptr [ebp-4]
  1D1C189B: 8B 35 18 50 1C 1D  mov         esi,dword ptr ds:[1D1C5018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C18A1: FF D6              call        esi
  1D1C18A3: FF 75 F8           push        dword ptr [ebp-8]
  1D1C18A6: FF D6              call        esi
  1D1C18A8: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  1D1C18AB: 25 FF FF 00 00     and         eax,0FFFFh
  1D1C18B0: 0D 00 00 07 80     or          eax,80070000h
  1D1C18B5: EB 5A              jmp         1D1C1911
  1D1C18B7: FF 75 20           push        dword ptr [ebp+20h]
  1D1C18BA: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C18C0: 57                 push        edi
  1D1C18C1: 50                 push        eax
  1D1C18C2: FF D6              call        esi
  1D1C18C4: 83 C4 0C           add         esp,0Ch
  1D1C18C7: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C18CD: 50                 push        eax
  1D1C18CE: FF D3              call        ebx
  1D1C18D0: 40                 inc         eax
  1D1C18D1: 50                 push        eax
  1D1C18D2: 8D 85 F4 FE FF FF  lea         eax,[ebp+FFFFFEF4h]
  1D1C18D8: 50                 push        eax
  1D1C18D9: 6A 01              push        1
  1D1C18DB: 6A 00              push        0
  1D1C18DD: 68 10 53 1C 1D     push        1D1C5310h    ; "ThreadingModel"
  1D1C18E2: FF 75 F8           push        dword ptr [ebp-8]
  1D1C18E5: FF 15 0C 50 1C 1D  call        dword ptr ds:[1D1C500Ch]    ; ADVAPI32.dll!RegSetValueExA
  1D1C18EB: FF 75 FC           push        dword ptr [ebp-4]
  1D1C18EE: 8B 3D 18 50 1C 1D  mov         edi,dword ptr ds:[1D1C5018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C18F4: 8B F0              mov         esi,eax
  1D1C18F6: FF D7              call        edi
  1D1C18F8: FF 75 F8           push        dword ptr [ebp-8]
  1D1C18FB: FF D7              call        edi
  1D1C18FD: 8B C6              mov         eax,esi
  1D1C18FF: 81 E6 FF FF 00 00  and         esi,0FFFFh
  1D1C1905: 81 CE 00 00 07 80  or          esi,80070000h
  1D1C190B: F7 D8              neg         eax
  1D1C190D: 1B C0              sbb         eax,eax
  1D1C190F: 23 C6              and         eax,esi
  1D1C1911: 5F                 pop         edi
  1D1C1912: 5E                 pop         esi
  1D1C1913: 5B                 pop         ebx
  1D1C1914: C9                 leave
  1D1C1915: C2 20 00           ret         20h
  1D1C1918: 55                 push        ebp
  1D1C1919: 8B EC              mov         ebp,esp
  1D1C191B: 81 EC 54 01 00 00  sub         esp,154h
  1D1C1921: 8D 45 B0           lea         eax,[ebp-50h]
  1D1C1924: 6A 27              push        27h
  1D1C1926: 50                 push        eax
  1D1C1927: 8D 45 08           lea         eax,[ebp+8]
  1D1C192A: 50                 push        eax
  1D1C192B: FF 15 94 50 1C 1D  call        dword ptr ds:[1D1C5094h]    ; ole32.dll!StringFromGUID2
  1D1C1931: 8D 45 B0           lea         eax,[ebp-50h]
  1D1C1934: 50                 push        eax
  1D1C1935: 8D 85 AC FE FF FF  lea         eax,[ebp+FFFFFEACh]
  1D1C193B: 68 24 53 1C 1D     push        1D1C5324h    ; "CLSID\%ls"
  1D1C1940: 50                 push        eax
  1D1C1941: FF 15 88 50 1C 1D  call        dword ptr ds:[1D1C5088h]    ; USER32.dll!wsprintfA
  1D1C1947: 83 C4 0C           add         esp,0Ch
  1D1C194A: 8D 85 AC FE FF FF  lea         eax,[ebp+FFFFFEACh]
  1D1C1950: 50                 push        eax
  1D1C1951: 68 00 00 00 80     push        80000000h
  1D1C1956: E8 7F FD FF FF     call        1D1C16DA
  1D1C195B: 33 C0              xor         eax,eax
  1D1C195D: C9                 leave
  1D1C195E: C2 10 00           ret         10h
  1D1C1961: 55                 push        ebp
  1D1C1962: 8B EC              mov         ebp,esp
  1D1C1964: 83 EC 10           sub         esp,10h
  1D1C1967: 53                 push        ebx
  1D1C1968: 56                 push        esi
  1D1C1969: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C196C: 33 DB              xor         ebx,ebx
  1D1C196E: 3B F3              cmp         esi,ebx
  1D1C1970: 75 05              jne         1D1C1977
  1D1C1972: 6A 01              push        1
  1D1C1974: 58                 pop         eax
  1D1C1975: EB 50              jmp         1D1C19C7
  1D1C1977: 57                 push        edi
  1D1C1978: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1D1C197B: FF 36              push        dword ptr [esi]
  1D1C197D: 8B 07              mov         eax,dword ptr [edi]
  1D1C197F: 53                 push        ebx
  1D1C1980: 53                 push        ebx
  1D1C1981: 57                 push        edi
  1D1C1982: FF 50 10           call        dword ptr [eax+10h]
  1D1C1985: 39 5D 10           cmp         dword ptr [ebp+10h],ebx
  1D1C1988: 8B C8              mov         ecx,eax
  1D1C198A: 74 2D              je          1D1C19B9
  1D1C198C: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C198F: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C1992: 51                 push        ecx
  1D1C1993: 53                 push        ebx
  1D1C1994: 53                 push        ebx
  1D1C1995: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  1D1C1998: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C199B: 53                 push        ebx
  1D1C199C: FF 76 04           push        dword ptr [esi+4]
  1D1C199F: 89 45 F8           mov         dword ptr [ebp-8],eax
  1D1C19A2: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1D1C19A5: C7 45 F0 01 00 00  mov         dword ptr [ebp-10h],1
            00
  1D1C19AC: FF 36              push        dword ptr [esi]
  1D1C19AE: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C19B1: 8B 07              mov         eax,dword ptr [edi]
  1D1C19B3: 57                 push        edi
  1D1C19B4: FF 50 14           call        dword ptr [eax+14h]
  1D1C19B7: 8B C8              mov         ecx,eax
  1D1C19B9: 8B C1              mov         eax,ecx
  1D1C19BB: 5F                 pop         edi
  1D1C19BC: 2D 02 00 07 80     sub         eax,80070002h
  1D1C19C1: F7 D8              neg         eax
  1D1C19C3: 1B C0              sbb         eax,eax
  1D1C19C5: 23 C1              and         eax,ecx
  1D1C19C7: 5E                 pop         esi
  1D1C19C8: 5B                 pop         ebx
  1D1C19C9: C9                 leave
  1D1C19CA: C2 0C 00           ret         0Ch
  1D1C19CD: 55                 push        ebp
  1D1C19CE: 8B EC              mov         ebp,esp
  1D1C19D0: 51                 push        ecx
  1D1C19D1: 33 C0              xor         eax,eax
  1D1C19D3: 53                 push        ebx
  1D1C19D4: 39 05 14 60 1C 1D  cmp         dword ptr ds:[1D1C6014h],eax
  1D1C19DA: 56                 push        esi
  1D1C19DB: 57                 push        edi
  1D1C19DC: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C19DF: 7E 52              jle         1D1C1A33
  1D1C19E1: BB 04 60 1C 1D     mov         ebx,1D1C6004h
  1D1C19E6: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  1D1C19EA: 74 22              je          1D1C1A0E
  1D1C19EC: 68 3C 53 1C 1D     push        1D1C533Ch    ; L"InprocServer32"
  1D1C19F1: 68 30 53 1C 1D     push        1D1C5330h    ; L"Both"
  1D1C19F6: FF 75 08           push        dword ptr [ebp+8]
  1D1C19F9: 8B 33              mov         esi,dword ptr [ebx]
  1D1C19FB: FF 73 FC           push        dword ptr [ebx-4]
  1D1C19FE: 83 EC 10           sub         esp,10h
  1D1C1A01: 8B FC              mov         edi,esp
  1D1C1A03: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A04: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A05: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A06: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A07: E8 80 FD FF FF     call        1D1C178C
  1D1C1A0C: EB 10              jmp         1D1C1A1E
  1D1C1A0E: 8B 33              mov         esi,dword ptr [ebx]
  1D1C1A10: 83 EC 10           sub         esp,10h
  1D1C1A13: 8B FC              mov         edi,esp
  1D1C1A15: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A16: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A17: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A18: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1A19: E8 FA FE FF FF     call        1D1C1918
  1D1C1A1E: 85 C0              test        eax,eax
  1D1C1A20: 7C 11              jl          1D1C1A33
  1D1C1A22: FF 45 FC           inc         dword ptr [ebp-4]
  1D1C1A25: 83 C3 14           add         ebx,14h
  1D1C1A28: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1D1C1A2B: 3B 0D 14 60 1C 1D  cmp         ecx,dword ptr ds:[1D1C6014h]
  1D1C1A31: 7C B3              jl          1D1C19E6
  1D1C1A33: 5F                 pop         edi
  1D1C1A34: 5E                 pop         esi
  1D1C1A35: 5B                 pop         ebx
  1D1C1A36: C9                 leave
  1D1C1A37: C2 08 00           ret         8
  1D1C1A3A: 55                 push        ebp
  1D1C1A3B: 8B EC              mov         ebp,esp
  1D1C1A3D: 81 EC 18 03 00 00  sub         esp,318h
  1D1C1A43: 53                 push        ebx
  1D1C1A44: 57                 push        edi
  1D1C1A45: 8D 85 F0 FE FF FF  lea         eax,[ebp+FFFFFEF0h]
  1D1C1A4B: 68 04 01 00 00     push        104h
  1D1C1A50: 50                 push        eax
  1D1C1A51: 33 DB              xor         ebx,ebx
  1D1C1A53: FF 35 20 60 1C 1D  push        dword ptr ds:[1D1C6020h]
  1D1C1A59: 33 FF              xor         edi,edi
  1D1C1A5B: FF 15 40 50 1C 1D  call        dword ptr ds:[1D1C5040h]    ; KERNEL32.dll!GetModuleFileNameA
  1D1C1A61: 85 C0              test        eax,eax
  1D1C1A63: 75 1F              jne         1D1C1A84
  1D1C1A65: FF 15 3C 50 1C 1D  call        dword ptr ds:[1D1C503Ch]    ; KERNEL32.dll!GetLastError
  1D1C1A6B: 8B C8              mov         ecx,eax
  1D1C1A6D: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  1D1C1A73: 81 C9 00 00 07 80  or          ecx,80070000h
  1D1C1A79: F7 D8              neg         eax
  1D1C1A7B: 1B C0              sbb         eax,eax
  1D1C1A7D: 23 C1              and         eax,ecx
  1D1C1A7F: E9 0D 01 00 00     jmp         1D1C1B91
  1D1C1A84: 56                 push        esi
  1D1C1A85: 8D 85 E8 FC FF FF  lea         eax,[ebp+FFFFFCE8h]
  1D1C1A8B: 68 08 02 00 00     push        208h
  1D1C1A90: 50                 push        eax
  1D1C1A91: 8D 85 F0 FE FF FF  lea         eax,[ebp+FFFFFEF0h]
  1D1C1A97: 50                 push        eax
  1D1C1A98: FF 15 34 50 1C 1D  call        dword ptr ds:[1D1C5034h]    ; KERNEL32.dll!lstrlenA
  1D1C1A9E: 40                 inc         eax
  1D1C1A9F: 50                 push        eax
  1D1C1AA0: 8D 85 F0 FE FF FF  lea         eax,[ebp+FFFFFEF0h]
  1D1C1AA6: 50                 push        eax
  1D1C1AA7: 53                 push        ebx
  1D1C1AA8: 53                 push        ebx
  1D1C1AA9: FF 15 38 50 1C 1D  call        dword ptr ds:[1D1C5038h]    ; KERNEL32.dll!MultiByteToWideChar
  1D1C1AAF: 39 5D 08           cmp         dword ptr [ebp+8],ebx
  1D1C1AB2: 74 10              je          1D1C1AC4
  1D1C1AB4: 8D 85 E8 FC FF FF  lea         eax,[ebp+FFFFFCE8h]
  1D1C1ABA: 6A 01              push        1
  1D1C1ABC: 50                 push        eax
  1D1C1ABD: E8 0B FF FF FF     call        1D1C19CD
  1D1C1AC2: 8B F8              mov         edi,eax
  1D1C1AC4: 3B FB              cmp         edi,ebx
  1D1C1AC6: 0F 8C C2 00 00 00  jl          1D1C1B8E
  1D1C1ACC: 53                 push        ebx
  1D1C1ACD: FF 15 A0 50 1C 1D  call        dword ptr ds:[1D1C50A0h]    ; ole32.dll!CoInitialize
  1D1C1AD3: 8B 35 9C 50 1C 1D  mov         esi,dword ptr ds:[1D1C509Ch]    ; ole32.dll!CoCreateInstance
  1D1C1AD9: 8D 45 FC           lea         eax,[ebp-4]
  1D1C1ADC: 50                 push        eax
  1D1C1ADD: 68 40 55 1C 1D     push        1D1C5540h
  1D1C1AE2: 6A 01              push        1
  1D1C1AE4: 53                 push        ebx
  1D1C1AE5: 68 30 55 1C 1D     push        1D1C5530h
  1D1C1AEA: 89 5D FC           mov         dword ptr [ebp-4],ebx
  1D1C1AED: 89 5D F8           mov         dword ptr [ebp-8],ebx
  1D1C1AF0: FF D6              call        esi
  1D1C1AF2: 8B F8              mov         edi,eax
  1D1C1AF4: 3B FB              cmp         edi,ebx
  1D1C1AF6: 7D 19              jge         1D1C1B11
  1D1C1AF8: 8D 45 F8           lea         eax,[ebp-8]
  1D1C1AFB: 50                 push        eax
  1D1C1AFC: 68 20 55 1C 1D     push        1D1C5520h
  1D1C1B01: 6A 01              push        1
  1D1C1B03: 53                 push        ebx
  1D1C1B04: 68 10 55 1C 1D     push        1D1C5510h
  1D1C1B09: FF D6              call        esi
  1D1C1B0B: 8B F8              mov         edi,eax
  1D1C1B0D: 3B FB              cmp         edi,ebx
  1D1C1B0F: 7C 59              jl          1D1C1B6A
  1D1C1B11: 39 1D 14 60 1C 1D  cmp         dword ptr ds:[1D1C6014h],ebx
  1D1C1B17: 89 5D F4           mov         dword ptr [ebp-0Ch],ebx
  1D1C1B1A: 7E 3E              jle         1D1C1B5A
  1D1C1B1C: BE 10 60 1C 1D     mov         esi,1D1C6010h
  1D1C1B21: 8B 06              mov         eax,dword ptr [esi]
  1D1C1B23: 3B C3              cmp         eax,ebx
  1D1C1B25: 74 1E              je          1D1C1B45
  1D1C1B27: 39 5D FC           cmp         dword ptr [ebp-4],ebx
  1D1C1B2A: FF 75 08           push        dword ptr [ebp+8]
  1D1C1B2D: 74 0B              je          1D1C1B3A
  1D1C1B2F: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1B32: 50                 push        eax
  1D1C1B33: E8 29 FE FF FF     call        1D1C1961
  1D1C1B38: EB 09              jmp         1D1C1B43
  1D1C1B3A: FF 75 F8           push        dword ptr [ebp-8]
  1D1C1B3D: 50                 push        eax
  1D1C1B3E: E8 FA 15 00 00     call        1D1C313D
  1D1C1B43: 8B F8              mov         edi,eax
  1D1C1B45: 3B FB              cmp         edi,ebx
  1D1C1B47: 7C 11              jl          1D1C1B5A
  1D1C1B49: FF 45 F4           inc         dword ptr [ebp-0Ch]
  1D1C1B4C: 83 C6 14           add         esi,14h
  1D1C1B4F: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  1D1C1B52: 3B 05 14 60 1C 1D  cmp         eax,dword ptr ds:[1D1C6014h]
  1D1C1B58: 7C C7              jl          1D1C1B21
  1D1C1B5A: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C1B5D: 3B C3              cmp         eax,ebx
  1D1C1B5F: 75 03              jne         1D1C1B64
  1D1C1B61: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  1D1C1B64: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1B66: 50                 push        eax
  1D1C1B67: FF 51 08           call        dword ptr [ecx+8]
  1D1C1B6A: FF 15 98 50 1C 1D  call        dword ptr ds:[1D1C5098h]    ; ole32.dll!CoFreeUnusedLibraries
  1D1C1B70: FF 15 90 50 1C 1D  call        dword ptr ds:[1D1C5090h]    ; ole32.dll!CoUninitialize
  1D1C1B76: 3B FB              cmp         edi,ebx
  1D1C1B78: 7C 14              jl          1D1C1B8E
  1D1C1B7A: 39 5D 08           cmp         dword ptr [ebp+8],ebx
  1D1C1B7D: 75 0F              jne         1D1C1B8E
  1D1C1B7F: 8D 85 E8 FC FF FF  lea         eax,[ebp+FFFFFCE8h]
  1D1C1B85: 53                 push        ebx
  1D1C1B86: 50                 push        eax
  1D1C1B87: E8 41 FE FF FF     call        1D1C19CD
  1D1C1B8C: 8B F8              mov         edi,eax
  1D1C1B8E: 8B C7              mov         eax,edi
  1D1C1B90: 5E                 pop         esi
  1D1C1B91: 5F                 pop         edi
  1D1C1B92: 5B                 pop         ebx
  1D1C1B93: C9                 leave
  1D1C1B94: C2 04 00           ret         4
  1D1C1B97: FF 74 24 04        push        dword ptr [esp+4]
  1D1C1B9B: 68 70 55 1C 1D     push        1D1C5570h
  1D1C1BA0: 6A 01              push        1
  1D1C1BA2: 6A 00              push        0
  1D1C1BA4: 68 60 55 1C 1D     push        1D1C5560h
  1D1C1BA9: FF 15 9C 50 1C 1D  call        dword ptr ds:[1D1C509Ch]    ; ole32.dll!CoCreateInstance
  1D1C1BAF: C2 04 00           ret         4
  1D1C1BB2: 55                 push        ebp
  1D1C1BB3: 8B EC              mov         ebp,esp
  1D1C1BB5: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C1BB8: 53                 push        ebx
  1D1C1BB9: 56                 push        esi
  1D1C1BBA: 57                 push        edi
  1D1C1BBB: 6A 10              push        10h
  1D1C1BBD: BF B0 55 1C 1D     mov         edi,1D1C55B0h
  1D1C1BC2: 5A                 pop         edx
  1D1C1BC3: 8B F0              mov         esi,eax
  1D1C1BC5: 8B CA              mov         ecx,edx
  1D1C1BC7: 33 DB              xor         ebx,ebx
  1D1C1BC9: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C1BCB: 74 1E              je          1D1C1BEB
  1D1C1BCD: 8B CA              mov         ecx,edx
  1D1C1BCF: BF A0 55 1C 1D     mov         edi,1D1C55A0h
  1D1C1BD4: 8B F0              mov         esi,eax
  1D1C1BD6: 33 DB              xor         ebx,ebx
  1D1C1BD8: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C1BDA: 74 0F              je          1D1C1BEB
  1D1C1BDC: 8B CA              mov         ecx,edx
  1D1C1BDE: BF B8 56 1C 1D     mov         edi,1D1C56B8h
  1D1C1BE3: 8B F0              mov         esi,eax
  1D1C1BE5: 33 DB              xor         ebx,ebx
  1D1C1BE7: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C1BE9: 75 0D              jne         1D1C1BF8
  1D1C1BEB: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C1BEE: FF 75 10           push        dword ptr [ebp+10h]
  1D1C1BF1: 8B C8              mov         ecx,eax
  1D1C1BF3: 83 C0 0C           add         eax,0Ch
  1D1C1BF6: EB 1A              jmp         1D1C1C12
  1D1C1BF8: FF 75 10           push        dword ptr [ebp+10h]
  1D1C1BFB: 8B CA              mov         ecx,edx
  1D1C1BFD: BF 50 55 1C 1D     mov         edi,1D1C5550h
  1D1C1C02: 8B F0              mov         esi,eax
  1D1C1C04: 33 D2              xor         edx,edx
  1D1C1C06: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C1C08: 75 16              jne         1D1C1C20
  1D1C1C0A: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C1C0D: 8B C8              mov         ecx,eax
  1D1C1C0F: 83 C0 10           add         eax,10h
  1D1C1C12: F7 D9              neg         ecx
  1D1C1C14: 1B C9              sbb         ecx,ecx
  1D1C1C16: 23 C8              and         ecx,eax
  1D1C1C18: 51                 push        ecx
  1D1C1C19: E8 FE 1E 00 00     call        1D1C3B1C
  1D1C1C1E: EB 09              jmp         1D1C1C29
  1D1C1C20: 50                 push        eax
  1D1C1C21: FF 75 08           push        dword ptr [ebp+8]
  1D1C1C24: E8 5D 1E 00 00     call        1D1C3A86
  1D1C1C29: 5F                 pop         edi
  1D1C1C2A: 5E                 pop         esi
  1D1C1C2B: 5B                 pop         ebx
  1D1C1C2C: 5D                 pop         ebp
  1D1C1C2D: C2 0C 00           ret         0Ch
  1D1C1C30: 53                 push        ebx
  1D1C1C31: 56                 push        esi
  1D1C1C32: 57                 push        edi
  1D1C1C33: 8B D9              mov         ebx,ecx
  1D1C1C35: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C1C39: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C1C3D: E8 18 1E 00 00     call        1D1C3A5A
  1D1C1C42: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1D1C1C46: 33 C0              xor         eax,eax
  1D1C1C48: 89 43 14           mov         dword ptr [ebx+14h],eax
  1D1C1C4B: 89 43 18           mov         dword ptr [ebx+18h],eax
  1D1C1C4E: 89 43 20           mov         dword ptr [ebx+20h],eax
  1D1C1C51: 8D 7B 28           lea         edi,[ebx+28h]
  1D1C1C54: 89 43 24           mov         dword ptr [ebx+24h],eax
  1D1C1C57: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C1C5B: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1C5C: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1C5D: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1C5E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1C5F: 89 43 3C           mov         dword ptr [ebx+3Ch],eax
  1D1C1C62: 89 43 40           mov         dword ptr [ebx+40h],eax
  1D1C1C65: 89 43 44           mov         dword ptr [ebx+44h],eax
  1D1C1C68: 5F                 pop         edi
  1D1C1C69: 89 4B 38           mov         dword ptr [ebx+38h],ecx
  1D1C1C6C: C7 43 48 01 00 00  mov         dword ptr [ebx+48h],1
            00
  1D1C1C73: 8B C3              mov         eax,ebx
  1D1C1C75: 5E                 pop         esi
  1D1C1C76: 5B                 pop         ebx
  1D1C1C77: C2 10 00           ret         10h
  1D1C1C7A: 56                 push        esi
  1D1C1C7B: 8B F1              mov         esi,ecx
  1D1C1C7D: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  1D1C1C80: 85 C0              test        eax,eax
  1D1C1C82: 74 07              je          1D1C1C8B
  1D1C1C84: 50                 push        eax
  1D1C1C85: E8 06 25 00 00     call        1D1C4190
  1D1C1C8A: 59                 pop         ecx
  1D1C1C8B: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C1C8E: 85 C0              test        eax,eax
  1D1C1C90: 74 0A              je          1D1C1C9C
  1D1C1C92: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1C94: 50                 push        eax
  1D1C1C95: FF 51 08           call        dword ptr [ecx+8]
  1D1C1C98: 83 66 18 00        and         dword ptr [esi+18h],0
  1D1C1C9C: 8B CE              mov         ecx,esi
  1D1C1C9E: 83 C6 04           add         esi,4
  1D1C1CA1: F7 D9              neg         ecx
  1D1C1CA3: 1B C9              sbb         ecx,ecx
  1D1C1CA5: 23 CE              and         ecx,esi
  1D1C1CA7: E8 87 1D 00 00     call        1D1C3A33
  1D1C1CAC: 5E                 pop         esi
  1D1C1CAD: C3                 ret
  1D1C1CAE: 57                 push        edi
  1D1C1CAF: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C1CB3: 85 FF              test        edi,edi
  1D1C1CB5: 75 07              jne         1D1C1CBE
  1D1C1CB7: B8 03 40 00 80     mov         eax,80004003h
  1D1C1CBC: EB 0F              jmp         1D1C1CCD
  1D1C1CBE: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C1CC2: 56                 push        esi
  1D1C1CC3: 8D 70 1C           lea         esi,[eax+1Ch]
  1D1C1CC6: 33 C0              xor         eax,eax
  1D1C1CC8: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1CC9: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1CCA: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1CCB: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C1CCC: 5E                 pop         esi
  1D1C1CCD: 5F                 pop         edi
  1D1C1CCE: C2 08 00           ret         8
  1D1C1CD1: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C1CD5: 85 C0              test        eax,eax
  1D1C1CD7: 75 07              jne         1D1C1CE0
  1D1C1CD9: B8 03 40 00 80     mov         eax,80004003h
  1D1C1CDE: EB 0B              jmp         1D1C1CEB
  1D1C1CE0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1CE4: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  1D1C1CE7: 89 08              mov         dword ptr [eax],ecx
  1D1C1CE9: 33 C0              xor         eax,eax
  1D1C1CEB: C2 0C 00           ret         0Ch
  1D1C1CEE: 53                 push        ebx
  1D1C1CEF: 56                 push        esi
  1D1C1CF0: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C1CF4: 57                 push        edi
  1D1C1CF5: 8B 7E 2C           mov         edi,dword ptr [esi+2Ch]
  1D1C1CF8: 57                 push        edi
  1D1C1CF9: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1CFF: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C1D03: 85 DB              test        ebx,ebx
  1D1C1D05: 74 06              je          1D1C1D0D
  1D1C1D07: 8B 03              mov         eax,dword ptr [ebx]
  1D1C1D09: 53                 push        ebx
  1D1C1D0A: FF 50 04           call        dword ptr [eax+4]
  1D1C1D0D: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C1D10: 85 C0              test        eax,eax
  1D1C1D12: 74 06              je          1D1C1D1A
  1D1C1D14: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1D16: 50                 push        eax
  1D1C1D17: FF 51 08           call        dword ptr [ecx+8]
  1D1C1D1A: 57                 push        edi
  1D1C1D1B: 89 5E 0C           mov         dword ptr [esi+0Ch],ebx
  1D1C1D1E: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1D24: 5F                 pop         edi
  1D1C1D25: 5E                 pop         esi
  1D1C1D26: 33 C0              xor         eax,eax
  1D1C1D28: 5B                 pop         ebx
  1D1C1D29: C2 08 00           ret         8
  1D1C1D2C: 53                 push        ebx
  1D1C1D2D: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  1D1C1D31: 85 DB              test        ebx,ebx
  1D1C1D33: 75 07              jne         1D1C1D3C
  1D1C1D35: B8 03 40 00 80     mov         eax,80004003h
  1D1C1D3A: EB 2D              jmp         1D1C1D69
  1D1C1D3C: 57                 push        edi
  1D1C1D3D: 56                 push        esi
  1D1C1D3E: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C1D42: 8B 7E 2C           mov         edi,dword ptr [esi+2Ch]
  1D1C1D45: 57                 push        edi
  1D1C1D46: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1D4C: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C1D4F: 85 C0              test        eax,eax
  1D1C1D51: 74 06              je          1D1C1D59
  1D1C1D53: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1D55: 50                 push        eax
  1D1C1D56: FF 51 04           call        dword ptr [ecx+4]
  1D1C1D59: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C1D5C: 57                 push        edi
  1D1C1D5D: 89 03              mov         dword ptr [ebx],eax
  1D1C1D5F: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1D65: 5E                 pop         esi
  1D1C1D66: 33 C0              xor         eax,eax
  1D1C1D68: 5F                 pop         edi
  1D1C1D69: 5B                 pop         ebx
  1D1C1D6A: C2 08 00           ret         8
  1D1C1D6D: 55                 push        ebp
  1D1C1D6E: 8B EC              mov         ebp,esp
  1D1C1D70: 83 EC 0C           sub         esp,0Ch
  1D1C1D73: 53                 push        ebx
  1D1C1D74: 57                 push        edi
  1D1C1D75: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1D1C1D78: 8B 47 2C           mov         eax,dword ptr [edi+2Ch]
  1D1C1D7B: 50                 push        eax
  1D1C1D7C: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  1D1C1D7F: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1D85: 33 DB              xor         ebx,ebx
  1D1C1D87: 39 5F 08           cmp         dword ptr [edi+8],ebx
  1D1C1D8A: 89 5D FC           mov         dword ptr [ebp-4],ebx
  1D1C1D8D: 74 44              je          1D1C1DD3
  1D1C1D8F: 8B 47 F4           mov         eax,dword ptr [edi-0Ch]
  1D1C1D92: 56                 push        esi
  1D1C1D93: 8D 77 F4           lea         esi,[edi-0Ch]
  1D1C1D96: 8B CE              mov         ecx,esi
  1D1C1D98: FF 50 18           call        dword ptr [eax+18h]
  1D1C1D9B: 3B C3              cmp         eax,ebx
  1D1C1D9D: 89 45 F8           mov         dword ptr [ebp-8],eax
  1D1C1DA0: 89 5D 08           mov         dword ptr [ebp+8],ebx
  1D1C1DA3: 7E 2D              jle         1D1C1DD2
  1D1C1DA5: 8B 06              mov         eax,dword ptr [esi]
  1D1C1DA7: FF 75 08           push        dword ptr [ebp+8]
  1D1C1DAA: 8B CE              mov         ecx,esi
  1D1C1DAC: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C1DAF: 39 58 18           cmp         dword ptr [eax+18h],ebx
  1D1C1DB2: 74 13              je          1D1C1DC7
  1D1C1DB4: 8B 10              mov         edx,dword ptr [eax]
  1D1C1DB6: 8B C8              mov         ecx,eax
  1D1C1DB8: FF 52 18           call        dword ptr [edx+18h]
  1D1C1DBB: 3B C3              cmp         eax,ebx
  1D1C1DBD: 7D 08              jge         1D1C1DC7
  1D1C1DBF: 39 5D FC           cmp         dword ptr [ebp-4],ebx
  1D1C1DC2: 7C 03              jl          1D1C1DC7
  1D1C1DC4: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C1DC7: FF 45 08           inc         dword ptr [ebp+8]
  1D1C1DCA: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C1DCD: 3B 45 F8           cmp         eax,dword ptr [ebp-8]
  1D1C1DD0: 7C D3              jl          1D1C1DA5
  1D1C1DD2: 5E                 pop         esi
  1D1C1DD3: FF 75 F4           push        dword ptr [ebp-0Ch]
  1D1C1DD6: 89 5F 08           mov         dword ptr [edi+8],ebx
  1D1C1DD9: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1DDF: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C1DE2: 5F                 pop         edi
  1D1C1DE3: 5B                 pop         ebx
  1D1C1DE4: C9                 leave
  1D1C1DE5: C2 04 00           ret         4
  1D1C1DE8: 51                 push        ecx
  1D1C1DE9: 53                 push        ebx
  1D1C1DEA: 55                 push        ebp
  1D1C1DEB: 56                 push        esi
  1D1C1DEC: 57                 push        edi
  1D1C1DED: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1D1C1DF1: 8B 47 2C           mov         eax,dword ptr [edi+2Ch]
  1D1C1DF4: 50                 push        eax
  1D1C1DF5: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  1D1C1DF9: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1DFF: 33 DB              xor         ebx,ebx
  1D1C1E01: 39 5F 08           cmp         dword ptr [edi+8],ebx
  1D1C1E04: 75 33              jne         1D1C1E39
  1D1C1E06: 8B 47 F4           mov         eax,dword ptr [edi-0Ch]
  1D1C1E09: 8D 77 F4           lea         esi,[edi-0Ch]
  1D1C1E0C: 8B CE              mov         ecx,esi
  1D1C1E0E: FF 50 18           call        dword ptr [eax+18h]
  1D1C1E11: 8B E8              mov         ebp,eax
  1D1C1E13: 85 ED              test        ebp,ebp
  1D1C1E15: 7E 22              jle         1D1C1E39
  1D1C1E17: 8B 06              mov         eax,dword ptr [esi]
  1D1C1E19: 53                 push        ebx
  1D1C1E1A: 8B CE              mov         ecx,esi
  1D1C1E1C: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C1E1F: 83 78 18 00        cmp         dword ptr [eax+18h],0
  1D1C1E23: 74 0F              je          1D1C1E34
  1D1C1E25: 8B 10              mov         edx,dword ptr [eax]
  1D1C1E27: 8B C8              mov         ecx,eax
  1D1C1E29: FF 52 14           call        dword ptr [edx+14h]
  1D1C1E2C: 85 C0              test        eax,eax
  1D1C1E2E: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1D1C1E32: 7C 20              jl          1D1C1E54
  1D1C1E34: 43                 inc         ebx
  1D1C1E35: 3B DD              cmp         ebx,ebp
  1D1C1E37: 7C DE              jl          1D1C1E17
  1D1C1E39: FF 74 24 18        push        dword ptr [esp+18h]
  1D1C1E3D: C7 47 08 01 00 00  mov         dword ptr [edi+8],1
            00
  1D1C1E44: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1E4A: 33 C0              xor         eax,eax
  1D1C1E4C: 5F                 pop         edi
  1D1C1E4D: 5E                 pop         esi
  1D1C1E4E: 5D                 pop         ebp
  1D1C1E4F: 5B                 pop         ebx
  1D1C1E50: 59                 pop         ecx
  1D1C1E51: C2 04 00           ret         4
  1D1C1E54: FF 74 24 18        push        dword ptr [esp+18h]
  1D1C1E58: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1E5E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C1E62: EB E8              jmp         1D1C1E4C
  1D1C1E64: 55                 push        ebp
  1D1C1E65: 8B EC              mov         ebp,esp
  1D1C1E67: 51                 push        ecx
  1D1C1E68: 51                 push        ecx
  1D1C1E69: 53                 push        ebx
  1D1C1E6A: 56                 push        esi
  1D1C1E6B: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C1E6E: 57                 push        edi
  1D1C1E6F: 8B 5E 2C           mov         ebx,dword ptr [esi+2Ch]
  1D1C1E72: 53                 push        ebx
  1D1C1E73: 89 5D FC           mov         dword ptr [ebp-4],ebx
  1D1C1E76: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1E7C: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C1E7F: 89 46 14           mov         dword ptr [esi+14h],eax
  1D1C1E82: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  1D1C1E85: 89 46 18           mov         dword ptr [esi+18h],eax
  1D1C1E88: 83 7E 08 00        cmp         dword ptr [esi+8],0
  1D1C1E8C: 75 17              jne         1D1C1EA5
  1D1C1E8E: 8B 06              mov         eax,dword ptr [esi]
  1D1C1E90: 56                 push        esi
  1D1C1E91: FF 50 14           call        dword ptr [eax+14h]
  1D1C1E94: 8B F8              mov         edi,eax
  1D1C1E96: 85 FF              test        edi,edi
  1D1C1E98: 7D 0B              jge         1D1C1EA5
  1D1C1E9A: 53                 push        ebx
  1D1C1E9B: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1EA1: 8B C7              mov         eax,edi
  1D1C1EA3: EB 5C              jmp         1D1C1F01
  1D1C1EA5: 83 7E 08 02        cmp         dword ptr [esi+8],2
  1D1C1EA9: 74 44              je          1D1C1EEF
  1D1C1EAB: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  1D1C1EAE: 8D 7E F4           lea         edi,[esi-0Ch]
  1D1C1EB1: 8B CF              mov         ecx,edi
  1D1C1EB3: FF 50 18           call        dword ptr [eax+18h]
  1D1C1EB6: 83 65 08 00        and         dword ptr [ebp+8],0
  1D1C1EBA: 89 45 F8           mov         dword ptr [ebp-8],eax
  1D1C1EBD: 85 C0              test        eax,eax
  1D1C1EBF: 7E 2E              jle         1D1C1EEF
  1D1C1EC1: 8B 07              mov         eax,dword ptr [edi]
  1D1C1EC3: FF 75 08           push        dword ptr [ebp+8]
  1D1C1EC6: 8B CF              mov         ecx,edi
  1D1C1EC8: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C1ECB: 83 78 18 00        cmp         dword ptr [eax+18h],0
  1D1C1ECF: 74 13              je          1D1C1EE4
  1D1C1ED1: FF 75 10           push        dword ptr [ebp+10h]
  1D1C1ED4: 8B 10              mov         edx,dword ptr [eax]
  1D1C1ED6: 8B C8              mov         ecx,eax
  1D1C1ED8: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C1EDB: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C1EDE: 8B D8              mov         ebx,eax
  1D1C1EE0: 85 DB              test        ebx,ebx
  1D1C1EE2: 7C 24              jl          1D1C1F08
  1D1C1EE4: FF 45 08           inc         dword ptr [ebp+8]
  1D1C1EE7: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C1EEA: 3B 45 F8           cmp         eax,dword ptr [ebp-8]
  1D1C1EED: 7C D2              jl          1D1C1EC1
  1D1C1EEF: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1EF2: C7 46 08 02 00 00  mov         dword ptr [esi+8],2
            00
  1D1C1EF9: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1EFF: 33 C0              xor         eax,eax
  1D1C1F01: 5F                 pop         edi
  1D1C1F02: 5E                 pop         esi
  1D1C1F03: 5B                 pop         ebx
  1D1C1F04: C9                 leave
  1D1C1F05: C2 0C 00           ret         0Ch
  1D1C1F08: FF 75 FC           push        dword ptr [ebp-4]
  1D1C1F0B: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1F11: 8B C3              mov         eax,ebx
  1D1C1F13: EB EC              jmp         1D1C1F01
  1D1C1F15: 56                 push        esi
  1D1C1F16: 57                 push        edi
  1D1C1F17: 8B F9              mov         edi,ecx
  1D1C1F19: 8B 47 18           mov         eax,dword ptr [edi+18h]
  1D1C1F1C: 85 C0              test        eax,eax
  1D1C1F1E: 75 07              jne         1D1C1F27
  1D1C1F20: B8 13 02 04 80     mov         eax,80040213h
  1D1C1F25: EB 1C              jmp         1D1C1F43
  1D1C1F27: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C1F2B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1F2D: 56                 push        esi
  1D1C1F2E: 50                 push        eax
  1D1C1F2F: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C1F32: 85 C0              test        eax,eax
  1D1C1F34: 7C 0D              jl          1D1C1F43
  1D1C1F36: 8B 47 20           mov         eax,dword ptr [edi+20h]
  1D1C1F39: 29 06              sub         dword ptr [esi],eax
  1D1C1F3B: 8B 47 24           mov         eax,dword ptr [edi+24h]
  1D1C1F3E: 19 46 04           sbb         dword ptr [esi+4],eax
  1D1C1F41: 33 C0              xor         eax,eax
  1D1C1F43: 5F                 pop         edi
  1D1C1F44: 5E                 pop         esi
  1D1C1F45: C2 04 00           ret         4
  1D1C1F48: 56                 push        esi
  1D1C1F49: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C1F4D: 85 F6              test        esi,esi
  1D1C1F4F: 75 07              jne         1D1C1F58
  1D1C1F51: B8 03 40 00 80     mov         eax,80004003h
  1D1C1F56: EB 31              jmp         1D1C1F89
  1D1C1F58: 6A 30              push        30h
  1D1C1F5A: E8 2B 22 00 00     call        1D1C418A
  1D1C1F5F: 85 C0              test        eax,eax
  1D1C1F61: 59                 pop         ecx
  1D1C1F62: 74 13              je          1D1C1F77
  1D1C1F64: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C1F68: 6A 00              push        0
  1D1C1F6A: 83 C1 F4           add         ecx,0FFFFFFF4h
  1D1C1F6D: 51                 push        ecx
  1D1C1F6E: 8B C8              mov         ecx,eax
  1D1C1F70: E8 03 02 00 00     call        1D1C2178
  1D1C1F75: EB 02              jmp         1D1C1F79
  1D1C1F77: 33 C0              xor         eax,eax
  1D1C1F79: 89 06              mov         dword ptr [esi],eax
  1D1C1F7B: F7 D8              neg         eax
  1D1C1F7D: 1B C0              sbb         eax,eax
  1D1C1F7F: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  1D1C1F84: 05 0E 00 07 80     add         eax,8007000Eh
  1D1C1F89: 5E                 pop         esi
  1D1C1F8A: C2 08 00           ret         8
  1D1C1F8D: 57                 push        edi
  1D1C1F8E: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C1F92: 85 FF              test        edi,edi
  1D1C1F94: 75 07              jne         1D1C1F9D
  1D1C1F96: B8 03 40 00 80     mov         eax,80004003h
  1D1C1F9B: EB 37              jmp         1D1C1FD4
  1D1C1F9D: 56                 push        esi
  1D1C1F9E: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C1FA2: 8B 46 30           mov         eax,dword ptr [esi+30h]
  1D1C1FA5: 85 C0              test        eax,eax
  1D1C1FA7: 74 0E              je          1D1C1FB7
  1D1C1FA9: 68 80 00 00 00     push        80h
  1D1C1FAE: 50                 push        eax
  1D1C1FAF: 57                 push        edi
  1D1C1FB0: E8 3C 1D 00 00     call        1D1C3CF1
  1D1C1FB5: EB 04              jmp         1D1C1FBB
  1D1C1FB7: 66 83 27 00        and         word ptr [edi],0
  1D1C1FBB: 8B 46 34           mov         eax,dword ptr [esi+34h]
  1D1C1FBE: 89 87 00 01 00 00  mov         dword ptr [edi+00000100h],eax
  1D1C1FC4: 8B 76 34           mov         esi,dword ptr [esi+34h]
  1D1C1FC7: 85 F6              test        esi,esi
  1D1C1FC9: 74 06              je          1D1C1FD1
  1D1C1FCB: 8B 06              mov         eax,dword ptr [esi]
  1D1C1FCD: 56                 push        esi
  1D1C1FCE: FF 50 04           call        dword ptr [eax+4]
  1D1C1FD1: 33 C0              xor         eax,eax
  1D1C1FD3: 5E                 pop         esi
  1D1C1FD4: 5F                 pop         edi
  1D1C1FD5: C2 08 00           ret         8
  1D1C1FD8: 55                 push        ebp
  1D1C1FD9: 8B EC              mov         ebp,esp
  1D1C1FDB: 53                 push        ebx
  1D1C1FDC: 56                 push        esi
  1D1C1FDD: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C1FE0: 57                 push        edi
  1D1C1FE1: 8B 5E 2C           mov         ebx,dword ptr [esi+2Ch]
  1D1C1FE4: 53                 push        ebx
  1D1C1FE5: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1FEB: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C1FEE: 85 C0              test        eax,eax
  1D1C1FF0: 89 46 34           mov         dword ptr [esi+34h],eax
  1D1C1FF3: 74 1C              je          1D1C2011
  1D1C1FF5: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1FF7: 8D 7E 38           lea         edi,[esi+38h]
  1D1C1FFA: 57                 push        edi
  1D1C1FFB: 68 D8 55 1C 1D     push        1D1C55D8h
  1D1C2000: 50                 push        eax
  1D1C2001: FF 11              call        dword ptr [ecx]
  1D1C2003: 85 C0              test        eax,eax
  1D1C2005: 7C 0E              jl          1D1C2015
  1D1C2007: 8B 3F              mov         edi,dword ptr [edi]
  1D1C2009: 57                 push        edi
  1D1C200A: 8B 07              mov         eax,dword ptr [edi]
  1D1C200C: FF 50 08           call        dword ptr [eax+8]
  1D1C200F: EB 04              jmp         1D1C2015
  1D1C2011: 83 66 38 00        and         dword ptr [esi+38h],0
  1D1C2015: 8B 46 30           mov         eax,dword ptr [esi+30h]
  1D1C2018: 85 C0              test        eax,eax
  1D1C201A: 74 0B              je          1D1C2027
  1D1C201C: 50                 push        eax
  1D1C201D: E8 6E 21 00 00     call        1D1C4190
  1D1C2022: 83 66 30 00        and         dword ptr [esi+30h],0
  1D1C2026: 59                 pop         ecx
  1D1C2027: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  1D1C202B: 74 2F              je          1D1C205C
  1D1C202D: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2030: E8 F1 1C 00 00     call        1D1C3D26
  1D1C2035: 40                 inc         eax
  1D1C2036: 8D 3C 00           lea         edi,[eax+eax]
  1D1C2039: 57                 push        edi
  1D1C203A: E8 4B 21 00 00     call        1D1C418A
  1D1C203F: 85 C0              test        eax,eax
  1D1C2041: 59                 pop         ecx
  1D1C2042: 89 46 30           mov         dword ptr [esi+30h],eax
  1D1C2045: 74 15              je          1D1C205C
  1D1C2047: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1D1C204A: 8B CF              mov         ecx,edi
  1D1C204C: 8B F8              mov         edi,eax
  1D1C204E: 8B C1              mov         eax,ecx
  1D1C2050: C1 E9 02           shr         ecx,2
  1D1C2053: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C2055: 8B C8              mov         ecx,eax
  1D1C2057: 83 E1 03           and         ecx,3
  1D1C205A: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C205C: 53                 push        ebx
  1D1C205D: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2063: 5F                 pop         edi
  1D1C2064: 5E                 pop         esi
  1D1C2065: 33 C0              xor         eax,eax
  1D1C2067: 5B                 pop         ebx
  1D1C2068: 5D                 pop         ebp
  1D1C2069: C2 0C 00           ret         0Ch
  1D1C206C: B8 01 40 00 80     mov         eax,80004001h
  1D1C2071: C2 08 00           ret         8
  1D1C2074: 8B 41 44           mov         eax,dword ptr [ecx+44h]
  1D1C2077: 85 C0              test        eax,eax
  1D1C2079: 74 14              je          1D1C208F
  1D1C207B: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C207F: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2081: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C2085: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C2089: 50                 push        eax
  1D1C208A: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C208D: EB 05              jmp         1D1C2094
  1D1C208F: B8 01 40 00 80     mov         eax,80004001h
  1D1C2094: C2 0C 00           ret         0Ch
  1D1C2097: 8B 41 48           mov         eax,dword ptr [ecx+48h]
  1D1C209A: C3                 ret
  1D1C209B: 55                 push        ebp
  1D1C209C: 8B EC              mov         ebp,esp
  1D1C209E: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C20A1: 56                 push        esi
  1D1C20A2: 8D 48 F0           lea         ecx,[eax-10h]
  1D1C20A5: 8B 40 F0           mov         eax,dword ptr [eax-10h]
  1D1C20A8: FF 50 20           call        dword ptr [eax+20h]
  1D1C20AB: 8B F0              mov         esi,eax
  1D1C20AD: 85 F6              test        esi,esi
  1D1C20AF: 75 05              jne         1D1C20B6
  1D1C20B1: 6A 01              push        1
  1D1C20B3: 58                 pop         eax
  1D1C20B4: EB 46              jmp         1D1C20FC
  1D1C20B6: 6A 00              push        0
  1D1C20B8: FF 15 A0 50 1C 1D  call        dword ptr ds:[1D1C50A0h]    ; ole32.dll!CoInitialize
  1D1C20BE: 8D 45 08           lea         eax,[ebp+8]
  1D1C20C1: 50                 push        eax
  1D1C20C2: 68 20 55 1C 1D     push        1D1C5520h
  1D1C20C7: 6A 01              push        1
  1D1C20C9: 6A 00              push        0
  1D1C20CB: 68 10 55 1C 1D     push        1D1C5510h
  1D1C20D0: FF 15 9C 50 1C 1D  call        dword ptr ds:[1D1C509Ch]    ; ole32.dll!CoCreateInstance
  1D1C20D6: 85 C0              test        eax,eax
  1D1C20D8: 7C 14              jl          1D1C20EE
  1D1C20DA: 6A 01              push        1
  1D1C20DC: FF 75 08           push        dword ptr [ebp+8]
  1D1C20DF: 56                 push        esi
  1D1C20E0: E8 58 10 00 00     call        1D1C313D
  1D1C20E5: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C20E8: 50                 push        eax
  1D1C20E9: 8B 08              mov         ecx,dword ptr [eax]
  1D1C20EB: FF 51 08           call        dword ptr [ecx+8]
  1D1C20EE: FF 15 98 50 1C 1D  call        dword ptr ds:[1D1C5098h]    ; ole32.dll!CoFreeUnusedLibraries
  1D1C20F4: FF 15 90 50 1C 1D  call        dword ptr ds:[1D1C5090h]    ; ole32.dll!CoUninitialize
  1D1C20FA: 33 C0              xor         eax,eax
  1D1C20FC: 5E                 pop         esi
  1D1C20FD: 5D                 pop         ebp
  1D1C20FE: C2 04 00           ret         4
  1D1C2101: 55                 push        ebp
  1D1C2102: 8B EC              mov         ebp,esp
  1D1C2104: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2107: 57                 push        edi
  1D1C2108: 8D 48 F0           lea         ecx,[eax-10h]
  1D1C210B: 8B 40 F0           mov         eax,dword ptr [eax-10h]
  1D1C210E: FF 50 20           call        dword ptr [eax+20h]
  1D1C2111: 8B F8              mov         edi,eax
  1D1C2113: 85 FF              test        edi,edi
  1D1C2115: 75 05              jne         1D1C211C
  1D1C2117: 6A 01              push        1
  1D1C2119: 58                 pop         eax
  1D1C211A: EB 57              jmp         1D1C2173
  1D1C211C: 56                 push        esi
  1D1C211D: 6A 00              push        0
  1D1C211F: FF 15 A0 50 1C 1D  call        dword ptr ds:[1D1C50A0h]    ; ole32.dll!CoInitialize
  1D1C2125: 8D 45 08           lea         eax,[ebp+8]
  1D1C2128: 50                 push        eax
  1D1C2129: 68 20 55 1C 1D     push        1D1C5520h
  1D1C212E: 6A 01              push        1
  1D1C2130: 6A 00              push        0
  1D1C2132: 68 10 55 1C 1D     push        1D1C5510h
  1D1C2137: FF 15 9C 50 1C 1D  call        dword ptr ds:[1D1C509Ch]    ; ole32.dll!CoCreateInstance
  1D1C213D: 8B F0              mov         esi,eax
  1D1C213F: 85 F6              test        esi,esi
  1D1C2141: 7C 16              jl          1D1C2159
  1D1C2143: 6A 00              push        0
  1D1C2145: FF 75 08           push        dword ptr [ebp+8]
  1D1C2148: 57                 push        edi
  1D1C2149: E8 EF 0F 00 00     call        1D1C313D
  1D1C214E: 8B F0              mov         esi,eax
  1D1C2150: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2153: 50                 push        eax
  1D1C2154: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2156: FF 51 08           call        dword ptr [ecx+8]
  1D1C2159: FF 15 98 50 1C 1D  call        dword ptr ds:[1D1C5098h]    ; ole32.dll!CoFreeUnusedLibraries
  1D1C215F: FF 15 90 50 1C 1D  call        dword ptr ds:[1D1C5090h]    ; ole32.dll!CoUninitialize
  1D1C2165: 8B C6              mov         eax,esi
  1D1C2167: 2D 02 00 07 80     sub         eax,80070002h
  1D1C216C: F7 D8              neg         eax
  1D1C216E: 1B C0              sbb         eax,eax
  1D1C2170: 23 C6              and         eax,esi
  1D1C2172: 5E                 pop         esi
  1D1C2173: 5F                 pop         edi
  1D1C2174: 5D                 pop         ebp
  1D1C2175: C2 04 00           ret         4
  1D1C2178: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C217C: 56                 push        esi
  1D1C217D: 8B F1              mov         esi,ecx
  1D1C217F: 57                 push        edi
  1D1C2180: 6A 00              push        0
  1D1C2182: 83 66 04 00        and         dword ptr [esi+4],0
  1D1C2186: 83 66 08 00        and         dword ptr [esi+8],0
  1D1C218A: 8D 7E 18           lea         edi,[esi+18h]
  1D1C218D: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C2190: 8B CF              mov         ecx,edi
  1D1C2192: C7 46 14 01 00 00  mov         dword ptr [esi+14h],1
            00
  1D1C2199: E8 D0 1B 00 00     call        1D1C3D6E
  1D1C219E: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C21A1: C7 06 60 53 1C 1D  mov         dword ptr [esi],1D1C5360h
  1D1C21A7: 83 C0 0C           add         eax,0Ch
  1D1C21AA: 50                 push        eax
  1D1C21AB: 8B 08              mov         ecx,dword ptr [eax]
  1D1C21AD: FF 51 04           call        dword ptr [ecx+4]
  1D1C21B0: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C21B4: 85 C0              test        eax,eax
  1D1C21B6: 75 18              jne         1D1C21D0
  1D1C21B8: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C21BB: 8B 01              mov         eax,dword ptr [ecx]
  1D1C21BD: FF 50 14           call        dword ptr [eax+14h]
  1D1C21C0: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C21C3: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C21C6: 8B 01              mov         eax,dword ptr [ecx]
  1D1C21C8: FF 50 18           call        dword ptr [eax+18h]
  1D1C21CB: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C21CE: EB 1D              jmp         1D1C21ED
  1D1C21D0: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1D1C21D3: 83 C0 18           add         eax,18h
  1D1C21D6: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C21D9: 8B 48 F0           mov         ecx,dword ptr [eax-10h]
  1D1C21DC: 89 4E 08           mov         dword ptr [esi+8],ecx
  1D1C21DF: 8B 48 F8           mov         ecx,dword ptr [eax-8]
  1D1C21E2: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1D1C21E5: 50                 push        eax
  1D1C21E6: 8B CF              mov         ecx,edi
  1D1C21E8: E8 73 1C 00 00     call        1D1C3E60
  1D1C21ED: 8B C6              mov         eax,esi
  1D1C21EF: 5F                 pop         edi
  1D1C21F0: 5E                 pop         esi
  1D1C21F1: C2 08 00           ret         8
  1D1C21F4: 56                 push        esi
  1D1C21F5: 8B F1              mov         esi,ecx
  1D1C21F7: E8 14 00 00 00     call        1D1C2210
  1D1C21FC: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C2201: 74 07              je          1D1C220A
  1D1C2203: 56                 push        esi
  1D1C2204: E8 87 1F 00 00     call        1D1C4190
  1D1C2209: 59                 pop         ecx
  1D1C220A: 8B C6              mov         eax,esi
  1D1C220C: 5E                 pop         esi
  1D1C220D: C2 04 00           ret         4
  1D1C2210: 56                 push        esi
  1D1C2211: 8B F1              mov         esi,ecx
  1D1C2213: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C2216: C7 06 60 53 1C 1D  mov         dword ptr [esi],1D1C5360h
  1D1C221C: 83 C0 0C           add         eax,0Ch
  1D1C221F: 50                 push        eax
  1D1C2220: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2222: FF 51 08           call        dword ptr [ecx+8]
  1D1C2225: 8D 4E 18           lea         ecx,[esi+18h]
  1D1C2228: E8 5D 1B 00 00     call        1D1C3D8A
  1D1C222D: 5E                 pop         esi
  1D1C222E: C3                 ret
  1D1C222F: 55                 push        ebp
  1D1C2230: 8B EC              mov         ebp,esp
  1D1C2232: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  1D1C2236: 56                 push        esi
  1D1C2237: 57                 push        edi
  1D1C2238: 75 07              jne         1D1C2241
  1D1C223A: B8 03 40 00 80     mov         eax,80004003h
  1D1C223F: EB 34              jmp         1D1C2275
  1D1C2241: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C2244: 6A 10              push        10h
  1D1C2246: 59                 pop         ecx
  1D1C2247: BF F8 55 1C 1D     mov         edi,1D1C55F8h
  1D1C224C: 33 C0              xor         eax,eax
  1D1C224E: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C2250: 74 18              je          1D1C226A
  1D1C2252: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C2255: 6A 10              push        10h
  1D1C2257: 59                 pop         ecx
  1D1C2258: BF A8 56 1C 1D     mov         edi,1D1C56A8h
  1D1C225D: 33 C0              xor         eax,eax
  1D1C225F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C2261: 74 07              je          1D1C226A
  1D1C2263: B8 02 40 00 80     mov         eax,80004002h
  1D1C2268: EB 0B              jmp         1D1C2275
  1D1C226A: FF 75 10           push        dword ptr [ebp+10h]
  1D1C226D: FF 75 08           push        dword ptr [ebp+8]
  1D1C2270: E8 A7 18 00 00     call        1D1C3B1C
  1D1C2275: 5F                 pop         edi
  1D1C2276: 5E                 pop         esi
  1D1C2277: 5D                 pop         ebp
  1D1C2278: C2 0C 00           ret         0Ch
  1D1C227B: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C227F: 83 C0 14           add         eax,14h
  1D1C2282: 50                 push        eax
  1D1C2283: FF 15 54 50 1C 1D  call        dword ptr ds:[1D1C5054h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C2289: C2 04 00           ret         4
  1D1C228C: 56                 push        esi
  1D1C228D: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2291: 57                 push        edi
  1D1C2292: 8D 46 14           lea         eax,[esi+14h]
  1D1C2295: 50                 push        eax
  1D1C2296: FF 15 48 50 1C 1D  call        dword ptr ds:[1D1C5048h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C229C: 8B F8              mov         edi,eax
  1D1C229E: 85 FF              test        edi,edi
  1D1C22A0: 75 0D              jne         1D1C22AF
  1D1C22A2: 85 F6              test        esi,esi
  1D1C22A4: 74 09              je          1D1C22AF
  1D1C22A6: 8B 06              mov         eax,dword ptr [esi]
  1D1C22A8: 6A 01              push        1
  1D1C22AA: 8B CE              mov         ecx,esi
  1D1C22AC: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C22AF: 8B C7              mov         eax,edi
  1D1C22B1: 5F                 pop         edi
  1D1C22B2: 5E                 pop         esi
  1D1C22B3: C2 04 00           ret         4
  1D1C22B6: 57                 push        edi
  1D1C22B7: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C22BB: 85 FF              test        edi,edi
  1D1C22BD: 75 07              jne         1D1C22C6
  1D1C22BF: B8 03 40 00 80     mov         eax,80004003h
  1D1C22C4: EB 47              jmp         1D1C230D
  1D1C22C6: 56                 push        esi
  1D1C22C7: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C22CB: 53                 push        ebx
  1D1C22CC: 8B CE              mov         ecx,esi
  1D1C22CE: 33 DB              xor         ebx,ebx
  1D1C22D0: E8 86 07 00 00     call        1D1C2A5B
  1D1C22D5: 83 F8 01           cmp         eax,1
  1D1C22D8: 75 09              jne         1D1C22E3
  1D1C22DA: 21 1F              and         dword ptr [edi],ebx
  1D1C22DC: BB 03 02 04 80     mov         ebx,80040203h
  1D1C22E1: EB 26              jmp         1D1C2309
  1D1C22E3: 6A 30              push        30h
  1D1C22E5: E8 A0 1E 00 00     call        1D1C418A
  1D1C22EA: 85 C0              test        eax,eax
  1D1C22EC: 59                 pop         ecx
  1D1C22ED: 74 0D              je          1D1C22FC
  1D1C22EF: 56                 push        esi
  1D1C22F0: 8B C8              mov         ecx,eax
  1D1C22F2: FF 76 0C           push        dword ptr [esi+0Ch]
  1D1C22F5: E8 7E FE FF FF     call        1D1C2178
  1D1C22FA: EB 02              jmp         1D1C22FE
  1D1C22FC: 33 C0              xor         eax,eax
  1D1C22FE: 85 C0              test        eax,eax
  1D1C2300: 89 07              mov         dword ptr [edi],eax
  1D1C2302: 75 05              jne         1D1C2309
  1D1C2304: BB 0E 00 07 80     mov         ebx,8007000Eh
  1D1C2309: 8B C3              mov         eax,ebx
  1D1C230B: 5B                 pop         ebx
  1D1C230C: 5E                 pop         esi
  1D1C230D: 5F                 pop         edi
  1D1C230E: C2 08 00           ret         8
  1D1C2311: 55                 push        ebp
  1D1C2312: 8B EC              mov         ebp,esp
  1D1C2314: 51                 push        ecx
  1D1C2315: 53                 push        ebx
  1D1C2316: 56                 push        esi
  1D1C2317: 57                 push        edi
  1D1C2318: 33 FF              xor         edi,edi
  1D1C231A: 39 7D 10           cmp         dword ptr [ebp+10h],edi
  1D1C231D: 75 0A              jne         1D1C2329
  1D1C231F: B8 03 40 00 80     mov         eax,80004003h
  1D1C2324: E9 B6 00 00 00     jmp         1D1C23DF
  1D1C2329: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1D1C232C: 3B C7              cmp         eax,edi
  1D1C232E: 0F 84 B2 00 00 00  je          1D1C23E6
  1D1C2334: 89 38              mov         dword ptr [eax],edi
  1D1C2336: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C2339: 89 7D FC           mov         dword ptr [ebp-4],edi
  1D1C233C: 8B CE              mov         ecx,esi
  1D1C233E: E8 18 07 00 00     call        1D1C2A5B
  1D1C2343: 83 F8 01           cmp         eax,1
  1D1C2346: 75 06              jne         1D1C234E
  1D1C2348: 56                 push        esi
  1D1C2349: E8 0E 01 00 00     call        1D1C245C
  1D1C234E: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C2351: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1D1C2354: 2B 46 04           sub         eax,dword ptr [esi+4]
  1D1C2357: 3B C1              cmp         eax,ecx
  1D1C2359: 89 45 08           mov         dword ptr [ebp+8],eax
  1D1C235C: 7C 03              jl          1D1C2361
  1D1C235E: 89 4D 08           mov         dword ptr [ebp+8],ecx
  1D1C2361: 39 7D 08           cmp         dword ptr [ebp+8],edi
  1D1C2364: 75 05              jne         1D1C236B
  1D1C2366: 6A 01              push        1
  1D1C2368: 58                 pop         eax
  1D1C2369: EB 74              jmp         1D1C23DF
  1D1C236B: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C236E: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C2371: 2B C8              sub         ecx,eax
  1D1C2373: 74 53              je          1D1C23C8
  1D1C2375: 8D 48 01           lea         ecx,[eax+1]
  1D1C2378: 50                 push        eax
  1D1C2379: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C237C: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C237F: 8B 11              mov         edx,dword ptr [ecx]
  1D1C2381: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C2384: 8B F8              mov         edi,eax
  1D1C2386: 85 FF              test        edi,edi
  1D1C2388: 74 37              je          1D1C23C1
  1D1C238A: 8D 5E 18           lea         ebx,[esi+18h]
  1D1C238D: 57                 push        edi
  1D1C238E: 8B CB              mov         ecx,ebx
  1D1C2390: E8 53 1A 00 00     call        1D1C3DE8
  1D1C2395: 85 C0              test        eax,eax
  1D1C2397: 75 20              jne         1D1C23B9
  1D1C2399: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1D1C239C: 8D 47 0C           lea         eax,[edi+0Ch]
  1D1C239F: 50                 push        eax
  1D1C23A0: 89 01              mov         dword ptr [ecx],eax
  1D1C23A2: 8B 08              mov         ecx,dword ptr [eax]
  1D1C23A4: FF 51 04           call        dword ptr [ecx+4]
  1D1C23A7: FF 45 FC           inc         dword ptr [ebp-4]
  1D1C23AA: 83 45 10 04        add         dword ptr [ebp+10h],4
  1D1C23AE: 57                 push        edi
  1D1C23AF: 8B CB              mov         ecx,ebx
  1D1C23B1: E8 67 1A 00 00     call        1D1C3E1D
  1D1C23B6: FF 4D 08           dec         dword ptr [ebp+8]
  1D1C23B9: 83 7D 08 00        cmp         dword ptr [ebp+8],0
  1D1C23BD: 75 AC              jne         1D1C236B
  1D1C23BF: EB 07              jmp         1D1C23C8
  1D1C23C1: B8 03 02 04 80     mov         eax,80040203h
  1D1C23C6: EB 17              jmp         1D1C23DF
  1D1C23C8: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1D1C23CB: 85 C0              test        eax,eax
  1D1C23CD: 74 05              je          1D1C23D4
  1D1C23CF: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1D1C23D2: 89 08              mov         dword ptr [eax],ecx
  1D1C23D4: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1D1C23D7: 33 C0              xor         eax,eax
  1D1C23D9: 39 4D 0C           cmp         dword ptr [ebp+0Ch],ecx
  1D1C23DC: 0F 95 C0           setne       al
  1D1C23DF: 5F                 pop         edi
  1D1C23E0: 5E                 pop         esi
  1D1C23E1: 5B                 pop         ebx
  1D1C23E2: C9                 leave
  1D1C23E3: C2 10 00           ret         10h
  1D1C23E6: 83 7D 0C 01        cmp         dword ptr [ebp+0Ch],1
  1D1C23EA: 0F 86 46 FF FF FF  jbe         1D1C2336
  1D1C23F0: B8 57 00 07 80     mov         eax,80070057h
  1D1C23F5: EB E8              jmp         1D1C23DF
  1D1C23F7: 56                 push        esi
  1D1C23F8: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C23FC: 8B CE              mov         ecx,esi
  1D1C23FE: E8 58 06 00 00     call        1D1C2A5B
  1D1C2403: 83 F8 01           cmp         eax,1
  1D1C2406: 75 07              jne         1D1C240F
  1D1C2408: B8 03 02 04 80     mov         eax,80040203h
  1D1C240D: EB 1C              jmp         1D1C242B
  1D1C240F: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C2412: 8B 56 08           mov         edx,dword ptr [esi+8]
  1D1C2415: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2419: 2B D0              sub         edx,eax
  1D1C241B: 3B CA              cmp         ecx,edx
  1D1C241D: 76 05              jbe         1D1C2424
  1D1C241F: 6A 01              push        1
  1D1C2421: 58                 pop         eax
  1D1C2422: EB 07              jmp         1D1C242B
  1D1C2424: 03 C8              add         ecx,eax
  1D1C2426: 33 C0              xor         eax,eax
  1D1C2428: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C242B: 5E                 pop         esi
  1D1C242C: C2 08 00           ret         8
  1D1C242F: 56                 push        esi
  1D1C2430: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2434: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2437: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2439: FF 50 14           call        dword ptr [eax+14h]
  1D1C243C: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C243F: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C2442: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2444: FF 50 18           call        dword ptr [eax+18h]
  1D1C2447: 83 66 04 00        and         dword ptr [esi+4],0
  1D1C244B: 8D 4E 18           lea         ecx,[esi+18h]
  1D1C244E: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C2451: E8 46 19 00 00     call        1D1C3D9C
  1D1C2456: 33 C0              xor         eax,eax
  1D1C2458: 5E                 pop         esi
  1D1C2459: C2 04 00           ret         4
  1D1C245C: 56                 push        esi
  1D1C245D: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2461: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2464: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2466: FF 50 14           call        dword ptr [eax+14h]
  1D1C2469: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C246C: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C246F: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2471: FF 50 18           call        dword ptr [eax+18h]
  1D1C2474: 83 66 04 00        and         dword ptr [esi+4],0
  1D1C2478: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C247B: 33 C0              xor         eax,eax
  1D1C247D: 5E                 pop         esi
  1D1C247E: C2 04 00           ret         4
  1D1C2481: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2485: 56                 push        esi
  1D1C2486: 8B F1              mov         esi,ecx
  1D1C2488: 83 66 04 00        and         dword ptr [esi+4],0
  1D1C248C: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C248F: 83 C0 0C           add         eax,0Ch
  1D1C2492: C7 46 10 01 00 00  mov         dword ptr [esi+10h],1
            00
  1D1C2499: C7 06 80 53 1C 1D  mov         dword ptr [esi],1D1C5380h
  1D1C249F: 50                 push        eax
  1D1C24A0: 8B 08              mov         ecx,dword ptr [eax]
  1D1C24A2: FF 51 04           call        dword ptr [ecx+4]
  1D1C24A5: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C24A9: 85 C0              test        eax,eax
  1D1C24AB: 75 0A              jne         1D1C24B7
  1D1C24AD: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C24B0: 8B 01              mov         eax,dword ptr [ecx]
  1D1C24B2: FF 50 10           call        dword ptr [eax+10h]
  1D1C24B5: EB 09              jmp         1D1C24C0
  1D1C24B7: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1D1C24BA: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C24BD: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  1D1C24C0: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C24C3: 8B C6              mov         eax,esi
  1D1C24C5: 5E                 pop         esi
  1D1C24C6: C2 08 00           ret         8
  1D1C24C9: 56                 push        esi
  1D1C24CA: 8B F1              mov         esi,ecx
  1D1C24CC: E8 14 00 00 00     call        1D1C24E5
  1D1C24D1: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C24D6: 74 07              je          1D1C24DF
  1D1C24D8: 56                 push        esi
  1D1C24D9: E8 B2 1C 00 00     call        1D1C4190
  1D1C24DE: 59                 pop         ecx
  1D1C24DF: 8B C6              mov         eax,esi
  1D1C24E1: 5E                 pop         esi
  1D1C24E2: C2 04 00           ret         4
  1D1C24E5: C7 01 80 53 1C 1D  mov         dword ptr [ecx],1D1C5380h
  1D1C24EB: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  1D1C24EE: 8D 41 0C           lea         eax,[ecx+0Ch]
  1D1C24F1: 50                 push        eax
  1D1C24F2: 8B 08              mov         ecx,dword ptr [eax]
  1D1C24F4: FF 51 08           call        dword ptr [ecx+8]
  1D1C24F7: C3                 ret
  1D1C24F8: 55                 push        ebp
  1D1C24F9: 8B EC              mov         ebp,esp
  1D1C24FB: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  1D1C24FF: 56                 push        esi
  1D1C2500: 57                 push        edi
  1D1C2501: 75 07              jne         1D1C250A
  1D1C2503: B8 03 40 00 80     mov         eax,80004003h
  1D1C2508: EB 34              jmp         1D1C253E
  1D1C250A: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C250D: 6A 10              push        10h
  1D1C250F: 59                 pop         ecx
  1D1C2510: BF 08 56 1C 1D     mov         edi,1D1C5608h
  1D1C2515: 33 C0              xor         eax,eax
  1D1C2517: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C2519: 74 18              je          1D1C2533
  1D1C251B: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C251E: 6A 10              push        10h
  1D1C2520: 59                 pop         ecx
  1D1C2521: BF A8 56 1C 1D     mov         edi,1D1C56A8h
  1D1C2526: 33 C0              xor         eax,eax
  1D1C2528: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C252A: 74 07              je          1D1C2533
  1D1C252C: B8 02 40 00 80     mov         eax,80004002h
  1D1C2531: EB 0B              jmp         1D1C253E
  1D1C2533: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2536: FF 75 08           push        dword ptr [ebp+8]
  1D1C2539: E8 DE 15 00 00     call        1D1C3B1C
  1D1C253E: 5F                 pop         edi
  1D1C253F: 5E                 pop         esi
  1D1C2540: 5D                 pop         ebp
  1D1C2541: C2 0C 00           ret         0Ch
  1D1C2544: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2548: 83 C0 10           add         eax,10h
  1D1C254B: 50                 push        eax
  1D1C254C: FF 15 54 50 1C 1D  call        dword ptr ds:[1D1C5054h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C2552: C2 04 00           ret         4
  1D1C2555: 56                 push        esi
  1D1C2556: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C255A: 57                 push        edi
  1D1C255B: 8D 46 10           lea         eax,[esi+10h]
  1D1C255E: 50                 push        eax
  1D1C255F: FF 15 48 50 1C 1D  call        dword ptr ds:[1D1C5048h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C2565: 8B F8              mov         edi,eax
  1D1C2567: 85 FF              test        edi,edi
  1D1C2569: 75 0D              jne         1D1C2578
  1D1C256B: 85 F6              test        esi,esi
  1D1C256D: 74 09              je          1D1C2578
  1D1C256F: 8B 06              mov         eax,dword ptr [esi]
  1D1C2571: 6A 01              push        1
  1D1C2573: 8B CE              mov         ecx,esi
  1D1C2575: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C2578: 8B C7              mov         eax,edi
  1D1C257A: 5F                 pop         edi
  1D1C257B: 5E                 pop         esi
  1D1C257C: C2 04 00           ret         4
  1D1C257F: 57                 push        edi
  1D1C2580: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C2584: 85 FF              test        edi,edi
  1D1C2586: 75 07              jne         1D1C258F
  1D1C2588: B8 03 40 00 80     mov         eax,80004003h
  1D1C258D: EB 47              jmp         1D1C25D6
  1D1C258F: 56                 push        esi
  1D1C2590: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C2594: 53                 push        ebx
  1D1C2595: 8B CE              mov         ecx,esi
  1D1C2597: 33 DB              xor         ebx,ebx
  1D1C2599: E8 AA 05 00 00     call        1D1C2B48
  1D1C259E: 83 F8 01           cmp         eax,1
  1D1C25A1: 75 09              jne         1D1C25AC
  1D1C25A3: 21 1F              and         dword ptr [edi],ebx
  1D1C25A5: BB 03 02 04 80     mov         ebx,80040203h
  1D1C25AA: EB 26              jmp         1D1C25D2
  1D1C25AC: 6A 14              push        14h
  1D1C25AE: E8 D7 1B 00 00     call        1D1C418A
  1D1C25B3: 85 C0              test        eax,eax
  1D1C25B5: 59                 pop         ecx
  1D1C25B6: 74 0D              je          1D1C25C5
  1D1C25B8: 56                 push        esi
  1D1C25B9: 8B C8              mov         ecx,eax
  1D1C25BB: FF 76 08           push        dword ptr [esi+8]
  1D1C25BE: E8 BE FE FF FF     call        1D1C2481
  1D1C25C3: EB 02              jmp         1D1C25C7
  1D1C25C5: 33 C0              xor         eax,eax
  1D1C25C7: 85 C0              test        eax,eax
  1D1C25C9: 89 07              mov         dword ptr [edi],eax
  1D1C25CB: 75 05              jne         1D1C25D2
  1D1C25CD: BB 0E 00 07 80     mov         ebx,8007000Eh
  1D1C25D2: 8B C3              mov         eax,ebx
  1D1C25D4: 5B                 pop         ebx
  1D1C25D5: 5E                 pop         esi
  1D1C25D6: 5F                 pop         edi
  1D1C25D7: C2 08 00           ret         8
  1D1C25DA: 55                 push        ebp
  1D1C25DB: 8B EC              mov         ebp,esp
  1D1C25DD: 83 EC 48           sub         esp,48h
  1D1C25E0: 53                 push        ebx
  1D1C25E1: 56                 push        esi
  1D1C25E2: 33 F6              xor         esi,esi
  1D1C25E4: 57                 push        edi
  1D1C25E5: 39 75 10           cmp         dword ptr [ebp+10h],esi
  1D1C25E8: 75 0A              jne         1D1C25F4
  1D1C25EA: B8 03 40 00 80     mov         eax,80004003h
  1D1C25EF: E9 A6 00 00 00     jmp         1D1C269A
  1D1C25F4: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1D1C25F7: 8B CB              mov         ecx,ebx
  1D1C25F9: E8 4A 05 00 00     call        1D1C2B48
  1D1C25FE: 83 F8 01           cmp         eax,1
  1D1C2601: 75 0A              jne         1D1C260D
  1D1C2603: B8 03 02 04 80     mov         eax,80040203h
  1D1C2608: E9 8D 00 00 00     jmp         1D1C269A
  1D1C260D: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1D1C2610: 3B C6              cmp         eax,esi
  1D1C2612: 0F 84 89 00 00 00  je          1D1C26A1
  1D1C2618: 89 30              mov         dword ptr [eax],esi
  1D1C261A: 89 75 08           mov         dword ptr [ebp+8],esi
  1D1C261D: 39 75 0C           cmp         dword ptr [ebp+0Ch],esi
  1D1C2620: 74 64              je          1D1C2686
  1D1C2622: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C2625: E8 A6 18 00 00     call        1D1C3ED0
  1D1C262A: 8B 43 04           mov         eax,dword ptr [ebx+4]
  1D1C262D: 8D 75 B8           lea         esi,[ebp-48h]
  1D1C2630: 56                 push        esi
  1D1C2631: 50                 push        eax
  1D1C2632: 8D 48 01           lea         ecx,[eax+1]
  1D1C2635: 89 4B 04           mov         dword ptr [ebx+4],ecx
  1D1C2638: 8B 4B 08           mov         ecx,dword ptr [ebx+8]
  1D1C263B: 8B 11              mov         edx,dword ptr [ecx]
  1D1C263D: FF 52 34           call        dword ptr [edx+34h]
  1D1C2640: 85 C0              test        eax,eax
  1D1C2642: 75 3A              jne         1D1C267E
  1D1C2644: 6A 48              push        48h
  1D1C2646: FF 15 A4 50 1C 1D  call        dword ptr ds:[1D1C50A4h]    ; ole32.dll!CoTaskMemAlloc
  1D1C264C: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1D1C264F: 85 C0              test        eax,eax
  1D1C2651: 89 01              mov         dword ptr [ecx],eax
  1D1C2653: 74 29              je          1D1C267E
  1D1C2655: 83 45 10 04        add         dword ptr [ebp+10h],4
  1D1C2659: 6A 12              push        12h
  1D1C265B: 59                 pop         ecx
  1D1C265C: 8D 75 B8           lea         esi,[ebp-48h]
  1D1C265F: 8B F8              mov         edi,eax
  1D1C2661: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C2663: 33 F6              xor         esi,esi
  1D1C2665: FF 45 08           inc         dword ptr [ebp+8]
  1D1C2668: FF 4D 0C           dec         dword ptr [ebp+0Ch]
  1D1C266B: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C266E: 89 75 FC           mov         dword ptr [ebp-4],esi
  1D1C2671: 89 75 F8           mov         dword ptr [ebp-8],esi
  1D1C2674: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  1D1C2677: E8 4D 18 00 00     call        1D1C3EC9
  1D1C267C: EB 9F              jmp         1D1C261D
  1D1C267E: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C2681: E8 43 18 00 00     call        1D1C3EC9
  1D1C2686: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  1D1C2689: 85 C0              test        eax,eax
  1D1C268B: 74 05              je          1D1C2692
  1D1C268D: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1D1C2690: 89 08              mov         dword ptr [eax],ecx
  1D1C2692: 33 C0              xor         eax,eax
  1D1C2694: 39 45 0C           cmp         dword ptr [ebp+0Ch],eax
  1D1C2697: 0F 95 C0           setne       al
  1D1C269A: 5F                 pop         edi
  1D1C269B: 5E                 pop         esi
  1D1C269C: 5B                 pop         ebx
  1D1C269D: C9                 leave
  1D1C269E: C2 10 00           ret         10h
  1D1C26A1: 83 7D 0C 01        cmp         dword ptr [ebp+0Ch],1
  1D1C26A5: 0F 86 6F FF FF FF  jbe         1D1C261A
  1D1C26AB: B8 57 00 07 80     mov         eax,80070057h
  1D1C26B0: EB E8              jmp         1D1C269A
  1D1C26B2: 55                 push        ebp
  1D1C26B3: 8B EC              mov         ebp,esp
  1D1C26B5: 83 EC 48           sub         esp,48h
  1D1C26B8: 56                 push        esi
  1D1C26B9: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C26BC: 8B CE              mov         ecx,esi
  1D1C26BE: E8 85 04 00 00     call        1D1C2B48
  1D1C26C3: 83 F8 01           cmp         eax,1
  1D1C26C6: 75 07              jne         1D1C26CF
  1D1C26C8: B8 03 02 04 80     mov         eax,80040203h
  1D1C26CD: EB 31              jmp         1D1C2700
  1D1C26CF: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C26D2: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C26D5: 01 46 04           add         dword ptr [esi+4],eax
  1D1C26D8: E8 F3 17 00 00     call        1D1C3ED0
  1D1C26DD: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C26E0: 8D 55 B8           lea         edx,[ebp-48h]
  1D1C26E3: 52                 push        edx
  1D1C26E4: 8B 56 04           mov         edx,dword ptr [esi+4]
  1D1C26E7: 8B 01              mov         eax,dword ptr [ecx]
  1D1C26E9: 4A                 dec         edx
  1D1C26EA: 52                 push        edx
  1D1C26EB: FF 50 34           call        dword ptr [eax+34h]
  1D1C26EE: 8B F0              mov         esi,eax
  1D1C26F0: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C26F3: F7 DE              neg         esi
  1D1C26F5: 1B F6              sbb         esi,esi
  1D1C26F7: F7 DE              neg         esi
  1D1C26F9: E8 CB 17 00 00     call        1D1C3EC9
  1D1C26FE: 8B C6              mov         eax,esi
  1D1C2700: 5E                 pop         esi
  1D1C2701: C9                 leave
  1D1C2702: C2 08 00           ret         8
  1D1C2705: 56                 push        esi
  1D1C2706: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C270A: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C270D: 83 66 04 00        and         dword ptr [esi+4],0
  1D1C2711: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2713: FF 50 10           call        dword ptr [eax+10h]
  1D1C2716: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C2719: 33 C0              xor         eax,eax
  1D1C271B: 5E                 pop         esi
  1D1C271C: C2 04 00           ret         4
  1D1C271F: 55                 push        ebp
  1D1C2720: 8B EC              mov         ebp,esp
  1D1C2722: 53                 push        ebx
  1D1C2723: 56                 push        esi
  1D1C2724: 57                 push        edi
  1D1C2725: 33 FF              xor         edi,edi
  1D1C2727: 57                 push        edi
  1D1C2728: 8B D9              mov         ebx,ecx
  1D1C272A: FF 75 08           push        dword ptr [ebp+8]
  1D1C272D: E8 28 13 00 00     call        1D1C3A5A
  1D1C2732: 8D 4B 1C           lea         ecx,[ebx+1Ch]
  1D1C2735: 89 7B 14           mov         dword ptr [ebx+14h],edi
  1D1C2738: 89 7B 18           mov         dword ptr [ebx+18h],edi
  1D1C273B: E8 90 17 00 00     call        1D1C3ED0
  1D1C2740: 8B 45 1C           mov         eax,dword ptr [ebp+1Ch]
  1D1C2743: 89 7B 6C           mov         dword ptr [ebx+6Ch],edi
  1D1C2746: 89 43 64           mov         dword ptr [ebx+64h],eax
  1D1C2749: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  1D1C274C: 89 43 68           mov         dword ptr [ebx+68h],eax
  1D1C274F: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C2752: 89 43 70           mov         dword ptr [ebx+70h],eax
  1D1C2755: 89 7B 74           mov         dword ptr [ebx+74h],edi
  1D1C2758: C7 43 78 01 00 00  mov         dword ptr [ebx+78h],1
            00
  1D1C275F: 89 BB 80 00 00 00  mov         dword ptr [ebx+00000080h],edi
  1D1C2765: 89 BB 84 00 00 00  mov         dword ptr [ebx+00000084h],edi
  1D1C276B: 83 8B 88 00 00 00  or          dword ptr [ebx+00000088h],0FFFFFFFFh
            FF
  1D1C2772: 39 7D 18           cmp         dword ptr [ebp+18h],edi
  1D1C2775: C7 83 8C 00 00 00  mov         dword ptr [ebx+0000008Ch],7FFFFFFFh
            FF FF FF 7F
  1D1C277F: D9 E8              fld1
  1D1C2781: DD 9B 90 00 00 00  fstp        qword ptr [ebx+00000090h]
  1D1C2787: 74 2F              je          1D1C27B8
  1D1C2789: FF 75 18           push        dword ptr [ebp+18h]
  1D1C278C: E8 95 15 00 00     call        1D1C3D26
  1D1C2791: 40                 inc         eax
  1D1C2792: 8D 34 00           lea         esi,[eax+eax]
  1D1C2795: 56                 push        esi
  1D1C2796: E8 EF 19 00 00     call        1D1C418A
  1D1C279B: 3B C7              cmp         eax,edi
  1D1C279D: 59                 pop         ecx
  1D1C279E: 89 43 14           mov         dword ptr [ebx+14h],eax
  1D1C27A1: 74 15              je          1D1C27B8
  1D1C27A3: 8B CE              mov         ecx,esi
  1D1C27A5: 8B 75 18           mov         esi,dword ptr [ebp+18h]
  1D1C27A8: 8B F8              mov         edi,eax
  1D1C27AA: 8B C1              mov         eax,ecx
  1D1C27AC: C1 E9 02           shr         ecx,2
  1D1C27AF: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C27B1: 8B C8              mov         ecx,eax
  1D1C27B3: 83 E1 03           and         ecx,3
  1D1C27B6: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C27B8: 5F                 pop         edi
  1D1C27B9: 8B C3              mov         eax,ebx
  1D1C27BB: 5E                 pop         esi
  1D1C27BC: 5B                 pop         ebx
  1D1C27BD: 5D                 pop         ebp
  1D1C27BE: C2 18 00           ret         18h
  1D1C27C1: 56                 push        esi
  1D1C27C2: 8B F1              mov         esi,ecx
  1D1C27C4: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1D1C27C7: 85 C0              test        eax,eax
  1D1C27C9: 74 07              je          1D1C27D2
  1D1C27CB: 50                 push        eax
  1D1C27CC: E8 BF 19 00 00     call        1D1C4190
  1D1C27D1: 59                 pop         ecx
  1D1C27D2: 8D 4E 1C           lea         ecx,[esi+1Ch]
  1D1C27D5: E8 EF 16 00 00     call        1D1C3EC9
  1D1C27DA: 8B CE              mov         ecx,esi
  1D1C27DC: 83 C6 04           add         esi,4
  1D1C27DF: F7 D9              neg         ecx
  1D1C27E1: 1B C9              sbb         ecx,ecx
  1D1C27E3: 23 CE              and         ecx,esi
  1D1C27E5: E8 49 12 00 00     call        1D1C3A33
  1D1C27EA: 5E                 pop         esi
  1D1C27EB: C3                 ret
  1D1C27EC: 55                 push        ebp
  1D1C27ED: 8B EC              mov         ebp,esp
  1D1C27EF: 56                 push        esi
  1D1C27F0: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C27F3: 57                 push        edi
  1D1C27F4: 6A 10              push        10h
  1D1C27F6: 59                 pop         ecx
  1D1C27F7: BF 28 56 1C 1D     mov         edi,1D1C5628h
  1D1C27FC: 33 C0              xor         eax,eax
  1D1C27FE: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C2800: 75 0D              jne         1D1C280F
  1D1C2802: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2805: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2808: 8B C8              mov         ecx,eax
  1D1C280A: 83 C0 0C           add         eax,0Ch
  1D1C280D: EB 1C              jmp         1D1C282B
  1D1C280F: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C2812: 6A 10              push        10h
  1D1C2814: 59                 pop         ecx
  1D1C2815: BF 18 56 1C 1D     mov         edi,1D1C5618h
  1D1C281A: FF 75 10           push        dword ptr [ebp+10h]
  1D1C281D: 33 C0              xor         eax,eax
  1D1C281F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C2821: 75 16              jne         1D1C2839
  1D1C2823: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2826: 8B C8              mov         ecx,eax
  1D1C2828: 83 C0 10           add         eax,10h
  1D1C282B: F7 D9              neg         ecx
  1D1C282D: 1B C9              sbb         ecx,ecx
  1D1C282F: 23 C8              and         ecx,eax
  1D1C2831: 51                 push        ecx
  1D1C2832: E8 E5 12 00 00     call        1D1C3B1C
  1D1C2837: EB 0B              jmp         1D1C2844
  1D1C2839: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C283C: FF 75 08           push        dword ptr [ebp+8]
  1D1C283F: E8 42 12 00 00     call        1D1C3A86
  1D1C2844: 5F                 pop         edi
  1D1C2845: 5E                 pop         esi
  1D1C2846: 5D                 pop         ebp
  1D1C2847: C2 0C 00           ret         0Ch
  1D1C284A: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C284E: 8B 40 70           mov         eax,dword ptr [eax+70h]
  1D1C2851: 83 C0 0C           add         eax,0Ch
  1D1C2854: 50                 push        eax
  1D1C2855: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2857: FF 51 04           call        dword ptr [ecx+4]
  1D1C285A: C2 04 00           ret         4
  1D1C285D: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2861: 8B 40 70           mov         eax,dword ptr [eax+70h]
  1D1C2864: 83 C0 0C           add         eax,0Ch
  1D1C2867: 50                 push        eax
  1D1C2868: 8B 08              mov         ecx,dword ptr [eax]
  1D1C286A: FF 51 08           call        dword ptr [ecx+8]
  1D1C286D: C2 04 00           ret         4
  1D1C2870: 53                 push        ebx
  1D1C2871: 56                 push        esi
  1D1C2872: 57                 push        edi
  1D1C2873: 33 FF              xor         edi,edi
  1D1C2875: 39 7C 24 14        cmp         dword ptr [esp+14h],edi
  1D1C2879: 75 07              jne         1D1C2882
  1D1C287B: B8 03 40 00 80     mov         eax,80004003h
  1D1C2880: EB 6A              jmp         1D1C28EC
  1D1C2882: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C2886: 8B 5E 5C           mov         ebx,dword ptr [esi+5Ch]
  1D1C2889: 53                 push        ebx
  1D1C288A: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C2890: 39 7E 0C           cmp         dword ptr [esi+0Ch],edi
  1D1C2893: 74 0E              je          1D1C28A3
  1D1C2895: 53                 push        ebx
  1D1C2896: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C289C: B8 04 02 04 80     mov         eax,80040204h
  1D1C28A1: EB 49              jmp         1D1C28EC
  1D1C28A3: 8B 46 64           mov         eax,dword ptr [esi+64h]
  1D1C28A6: 39 78 14           cmp         dword ptr [eax+14h],edi
  1D1C28A9: 74 0E              je          1D1C28B9
  1D1C28AB: 53                 push        ebx
  1D1C28AC: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C28B2: B8 24 02 04 80     mov         eax,80040224h
  1D1C28B7: EB 33              jmp         1D1C28EC
  1D1C28B9: FF 74 24 18        push        dword ptr [esp+18h]
  1D1C28BD: 83 C6 F4           add         esi,0FFFFFFF4h
  1D1C28C0: 8B CE              mov         ecx,esi
  1D1C28C2: FF 74 24 18        push        dword ptr [esp+18h]
  1D1C28C6: E8 A7 01 00 00     call        1D1C2A72
  1D1C28CB: 8B F8              mov         edi,eax
  1D1C28CD: 85 FF              test        edi,edi
  1D1C28CF: 7D 12              jge         1D1C28E3
  1D1C28D1: 8B 06              mov         eax,dword ptr [esi]
  1D1C28D3: 8B CE              mov         ecx,esi
  1D1C28D5: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C28D8: 53                 push        ebx
  1D1C28D9: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C28DF: 8B C7              mov         eax,edi
  1D1C28E1: EB 09              jmp         1D1C28EC
  1D1C28E3: 53                 push        ebx
  1D1C28E4: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C28EA: 33 C0              xor         eax,eax
  1D1C28EC: 5F                 pop         edi
  1D1C28ED: 5E                 pop         esi
  1D1C28EE: 5B                 pop         ebx
  1D1C28EF: C2 0C 00           ret         0Ch
  1D1C28F2: 53                 push        ebx
  1D1C28F3: 56                 push        esi
  1D1C28F4: 8B F1              mov         esi,ecx
  1D1C28F6: 57                 push        edi
  1D1C28F7: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1D1C28FB: 8B 06              mov         eax,dword ptr [esi]
  1D1C28FD: 57                 push        edi
  1D1C28FE: FF 50 28           call        dword ptr [eax+28h]
  1D1C2901: 8B D8              mov         ebx,eax
  1D1C2903: 8B 06              mov         eax,dword ptr [esi]
  1D1C2905: 85 DB              test        ebx,ebx
  1D1C2907: 7D 0A              jge         1D1C2913
  1D1C2909: 8B CE              mov         ecx,esi
  1D1C290B: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C290E: E9 84 00 00 00     jmp         1D1C2997
  1D1C2913: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C2917: 8B CE              mov         ecx,esi
  1D1C2919: FF 50 20           call        dword ptr [eax+20h]
  1D1C291C: 8B D8              mov         ebx,eax
  1D1C291E: 85 DB              test        ebx,ebx
  1D1C2920: 75 46              jne         1D1C2968
  1D1C2922: 89 7E 18           mov         dword ptr [esi+18h],edi
  1D1C2925: 8B 07              mov         eax,dword ptr [edi]
  1D1C2927: 57                 push        edi
  1D1C2928: FF 50 04           call        dword ptr [eax+4]
  1D1C292B: 8B 06              mov         eax,dword ptr [esi]
  1D1C292D: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C2931: 8B CE              mov         ecx,esi
  1D1C2933: FF 50 24           call        dword ptr [eax+24h]
  1D1C2936: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C293A: 8B 07              mov         eax,dword ptr [edi]
  1D1C293C: 8B CE              mov         ecx,esi
  1D1C293E: 8D 56 0C           lea         edx,[esi+0Ch]
  1D1C2941: F7 D9              neg         ecx
  1D1C2943: 1B C9              sbb         ecx,ecx
  1D1C2945: 23 CA              and         ecx,edx
  1D1C2947: 51                 push        ecx
  1D1C2948: 57                 push        edi
  1D1C2949: FF 50 10           call        dword ptr [eax+10h]
  1D1C294C: 8B D8              mov         ebx,eax
  1D1C294E: 85 DB              test        ebx,ebx
  1D1C2950: 7C 2D              jl          1D1C297F
  1D1C2952: 8B 06              mov         eax,dword ptr [esi]
  1D1C2954: 57                 push        edi
  1D1C2955: 8B CE              mov         ecx,esi
  1D1C2957: FF 50 30           call        dword ptr [eax+30h]
  1D1C295A: 8B D8              mov         ebx,eax
  1D1C295C: 85 DB              test        ebx,ebx
  1D1C295E: 7D 37              jge         1D1C2997
  1D1C2960: 8B 07              mov         eax,dword ptr [edi]
  1D1C2962: 57                 push        edi
  1D1C2963: FF 50 14           call        dword ptr [eax+14h]
  1D1C2966: EB 17              jmp         1D1C297F
  1D1C2968: 7D 10              jge         1D1C297A
  1D1C296A: 81 FB 05 40 00 80  cmp         ebx,80004005h
  1D1C2970: 74 08              je          1D1C297A
  1D1C2972: 81 FB 57 00 07 80  cmp         ebx,80070057h
  1D1C2978: 75 05              jne         1D1C297F
  1D1C297A: BB 2A 02 04 80     mov         ebx,8004022Ah
  1D1C297F: 8B 06              mov         eax,dword ptr [esi]
  1D1C2981: 8B CE              mov         ecx,esi
  1D1C2983: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C2986: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C2989: 85 C0              test        eax,eax
  1D1C298B: 74 0A              je          1D1C2997
  1D1C298D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C298F: 50                 push        eax
  1D1C2990: FF 51 08           call        dword ptr [ecx+8]
  1D1C2993: 83 66 18 00        and         dword ptr [esi+18h],0
  1D1C2997: 5F                 pop         edi
  1D1C2998: 8B C3              mov         eax,ebx
  1D1C299A: 5E                 pop         esi
  1D1C299B: 5B                 pop         ebx
  1D1C299C: C2 08 00           ret         8
  1D1C299F: 55                 push        ebp
  1D1C29A0: 8B EC              mov         ebp,esp
  1D1C29A2: 51                 push        ecx
  1D1C29A3: 51                 push        ecx
  1D1C29A4: 53                 push        ebx
  1D1C29A5: 56                 push        esi
  1D1C29A6: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  1D1C29A9: 57                 push        edi
  1D1C29AA: 89 4D F8           mov         dword ptr [ebp-8],ecx
  1D1C29AD: 56                 push        esi
  1D1C29AE: 8B 06              mov         eax,dword ptr [esi]
  1D1C29B0: FF 50 14           call        dword ptr [eax+14h]
  1D1C29B3: 33 DB              xor         ebx,ebx
  1D1C29B5: 3B C3              cmp         eax,ebx
  1D1C29B7: 0F 8C 97 00 00 00  jl          1D1C2A54
  1D1C29BD: 8B 06              mov         eax,dword ptr [esi]
  1D1C29BF: 8D 4D FC           lea         ecx,[ebp-4]
  1D1C29C2: 51                 push        ecx
  1D1C29C3: 8D 4D 10           lea         ecx,[ebp+10h]
  1D1C29C6: 51                 push        ecx
  1D1C29C7: 6A 01              push        1
  1D1C29C9: 56                 push        esi
  1D1C29CA: 89 5D 10           mov         dword ptr [ebp+10h],ebx
  1D1C29CD: 89 5D FC           mov         dword ptr [ebp-4],ebx
  1D1C29D0: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C29D3: 3B C3              cmp         eax,ebx
  1D1C29D5: 75 6E              jne         1D1C2A45
  1D1C29D7: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  1D1C29DB: 74 16              je          1D1C29F3
  1D1C29DD: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C29E0: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1D1C29E3: E8 C1 15 00 00     call        1D1C3FA9
  1D1C29E8: 85 C0              test        eax,eax
  1D1C29EA: 75 07              jne         1D1C29F3
  1D1C29EC: BF 07 02 04 80     mov         edi,80040207h
  1D1C29F1: EB 32              jmp         1D1C2A25
  1D1C29F3: FF 75 10           push        dword ptr [ebp+10h]
  1D1C29F6: 8B 4D F8           mov         ecx,dword ptr [ebp-8]
  1D1C29F9: FF 75 08           push        dword ptr [ebp+8]
  1D1C29FC: E8 F1 FE FF FF     call        1D1C28F2
  1D1C2A01: 8B F8              mov         edi,eax
  1D1C2A03: 85 FF              test        edi,edi
  1D1C2A05: 7D 1E              jge         1D1C2A25
  1D1C2A07: 85 DB              test        ebx,ebx
  1D1C2A09: 7C 1A              jl          1D1C2A25
  1D1C2A0B: 81 FF 05 40 00 80  cmp         edi,80004005h
  1D1C2A11: 74 12              je          1D1C2A25
  1D1C2A13: 81 FF 57 00 07 80  cmp         edi,80070057h
  1D1C2A19: 74 0A              je          1D1C2A25
  1D1C2A1B: 81 FF 2A 02 04 80  cmp         edi,8004022Ah
  1D1C2A21: 74 02              je          1D1C2A25
  1D1C2A23: 8B DF              mov         ebx,edi
  1D1C2A25: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2A28: E8 06 16 00 00     call        1D1C4033
  1D1C2A2D: 85 FF              test        edi,edi
  1D1C2A2F: 74 21              je          1D1C2A52
  1D1C2A31: 8B 06              mov         eax,dword ptr [esi]
  1D1C2A33: 8D 4D FC           lea         ecx,[ebp-4]
  1D1C2A36: 51                 push        ecx
  1D1C2A37: 8D 4D 10           lea         ecx,[ebp+10h]
  1D1C2A3A: 51                 push        ecx
  1D1C2A3B: 6A 01              push        1
  1D1C2A3D: 56                 push        esi
  1D1C2A3E: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C2A41: 85 C0              test        eax,eax
  1D1C2A43: 74 92              je          1D1C29D7
  1D1C2A45: 85 DB              test        ebx,ebx
  1D1C2A47: 75 05              jne         1D1C2A4E
  1D1C2A49: BB 07 02 04 80     mov         ebx,80040207h
  1D1C2A4E: 8B C3              mov         eax,ebx
  1D1C2A50: EB 02              jmp         1D1C2A54
  1D1C2A52: 33 C0              xor         eax,eax
  1D1C2A54: 5F                 pop         edi
  1D1C2A55: 5E                 pop         esi
  1D1C2A56: 5B                 pop         ebx
  1D1C2A57: C9                 leave
  1D1C2A58: C2 0C 00           ret         0Ch
  1D1C2A5B: 56                 push        esi
  1D1C2A5C: 8B F1              mov         esi,ecx
  1D1C2A5E: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2A61: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2A63: FF 50 14           call        dword ptr [eax+14h]
  1D1C2A66: 33 C9              xor         ecx,ecx
  1D1C2A68: 3B 46 10           cmp         eax,dword ptr [esi+10h]
  1D1C2A6B: 5E                 pop         esi
  1D1C2A6C: 0F 95 C1           setne       cl
  1D1C2A6F: 8B C1              mov         eax,ecx
  1D1C2A71: C3                 ret
  1D1C2A72: 55                 push        ebp
  1D1C2A73: 8B EC              mov         ebp,esp
  1D1C2A75: 51                 push        ecx
  1D1C2A76: 51                 push        ecx
  1D1C2A77: 83 65 FC 00        and         dword ptr [ebp-4],0
  1D1C2A7B: 53                 push        ebx
  1D1C2A7C: 56                 push        esi
  1D1C2A7D: 57                 push        edi
  1D1C2A7E: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1D1C2A81: 8B D9              mov         ebx,ecx
  1D1C2A83: 85 FF              test        edi,edi
  1D1C2A85: 74 1B              je          1D1C2AA2
  1D1C2A87: 8B CF              mov         ecx,edi
  1D1C2A89: E8 EF 14 00 00     call        1D1C3F7D
  1D1C2A8E: 85 C0              test        eax,eax
  1D1C2A90: 75 10              jne         1D1C2AA2
  1D1C2A92: 57                 push        edi
  1D1C2A93: 8B CB              mov         ecx,ebx
  1D1C2A95: FF 75 08           push        dword ptr [ebp+8]
  1D1C2A98: E8 55 FE FF FF     call        1D1C28F2
  1D1C2A9D: E9 9F 00 00 00     jmp         1D1C2B41
  1D1C2AA2: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C2AA5: 8D 4D FC           lea         ecx,[ebp-4]
  1D1C2AA8: 51                 push        ecx
  1D1C2AA9: 56                 push        esi
  1D1C2AAA: 8B 06              mov         eax,dword ptr [esi]
  1D1C2AAC: C7 45 F8 07 02 04  mov         dword ptr [ebp-8],80040207h
            80
  1D1C2AB3: FF 50 30           call        dword ptr [eax+30h]
  1D1C2AB6: 85 C0              test        eax,eax
  1D1C2AB8: 7C 36              jl          1D1C2AF0
  1D1C2ABA: FF 75 FC           push        dword ptr [ebp-4]
  1D1C2ABD: 8B CB              mov         ecx,ebx
  1D1C2ABF: 57                 push        edi
  1D1C2AC0: 56                 push        esi
  1D1C2AC1: E8 D9 FE FF FF     call        1D1C299F
  1D1C2AC6: 8B F8              mov         edi,eax
  1D1C2AC8: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C2ACB: 50                 push        eax
  1D1C2ACC: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2ACE: FF 51 08           call        dword ptr [ecx+8]
  1D1C2AD1: 85 FF              test        edi,edi
  1D1C2AD3: 7D 4A              jge         1D1C2B1F
  1D1C2AD5: 81 FF 05 40 00 80  cmp         edi,80004005h
  1D1C2ADB: 74 13              je          1D1C2AF0
  1D1C2ADD: 81 FF 57 00 07 80  cmp         edi,80070057h
  1D1C2AE3: 74 0B              je          1D1C2AF0
  1D1C2AE5: 81 FF 2A 02 04 80  cmp         edi,8004022Ah
  1D1C2AEB: 74 03              je          1D1C2AF0
  1D1C2AED: 89 7D F8           mov         dword ptr [ebp-8],edi
  1D1C2AF0: 8B 4B 0C           mov         ecx,dword ptr [ebx+0Ch]
  1D1C2AF3: 8D 43 0C           lea         eax,[ebx+0Ch]
  1D1C2AF6: 8D 55 FC           lea         edx,[ebp-4]
  1D1C2AF9: 52                 push        edx
  1D1C2AFA: 50                 push        eax
  1D1C2AFB: FF 51 30           call        dword ptr [ecx+30h]
  1D1C2AFE: 85 C0              test        eax,eax
  1D1C2B00: 7C 3C              jl          1D1C2B3E
  1D1C2B02: FF 75 FC           push        dword ptr [ebp-4]
  1D1C2B05: 8B CB              mov         ecx,ebx
  1D1C2B07: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C2B0A: 56                 push        esi
  1D1C2B0B: E8 8F FE FF FF     call        1D1C299F
  1D1C2B10: 8B F0              mov         esi,eax
  1D1C2B12: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C2B15: 50                 push        eax
  1D1C2B16: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2B18: FF 51 08           call        dword ptr [ecx+8]
  1D1C2B1B: 85 F6              test        esi,esi
  1D1C2B1D: 7C 04              jl          1D1C2B23
  1D1C2B1F: 33 C0              xor         eax,eax
  1D1C2B21: EB 1E              jmp         1D1C2B41
  1D1C2B23: 81 FE 05 40 00 80  cmp         esi,80004005h
  1D1C2B29: 74 13              je          1D1C2B3E
  1D1C2B2B: 81 FE 57 00 07 80  cmp         esi,80070057h
  1D1C2B31: 74 0B              je          1D1C2B3E
  1D1C2B33: 81 FE 2A 02 04 80  cmp         esi,8004022Ah
  1D1C2B39: 74 03              je          1D1C2B3E
  1D1C2B3B: 89 75 F8           mov         dword ptr [ebp-8],esi
  1D1C2B3E: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  1D1C2B41: 5F                 pop         edi
  1D1C2B42: 5E                 pop         esi
  1D1C2B43: 5B                 pop         ebx
  1D1C2B44: C9                 leave
  1D1C2B45: C2 08 00           ret         8
  1D1C2B48: 56                 push        esi
  1D1C2B49: 8B F1              mov         esi,ecx
  1D1C2B4B: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C2B4E: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2B50: FF 50 10           call        dword ptr [eax+10h]
  1D1C2B53: 33 C9              xor         ecx,ecx
  1D1C2B55: 3B 46 0C           cmp         eax,dword ptr [esi+0Ch]
  1D1C2B58: 5E                 pop         esi
  1D1C2B59: 0F 95 C1           setne       cl
  1D1C2B5C: 8B C1              mov         eax,ecx
  1D1C2B5E: C3                 ret
  1D1C2B5F: FF 74 24 04        push        dword ptr [esp+4]
  1D1C2B63: 83 C1 1C           add         ecx,1Ch
  1D1C2B66: E8 90 13 00 00     call        1D1C3EFB
  1D1C2B6B: 33 C0              xor         eax,eax
  1D1C2B6D: C2 04 00           ret         4
  1D1C2B70: 55                 push        ebp
  1D1C2B71: 8B EC              mov         ebp,esp
  1D1C2B73: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2B76: 56                 push        esi
  1D1C2B77: 8B F1              mov         esi,ecx
  1D1C2B79: 8D 55 08           lea         edx,[ebp+8]
  1D1C2B7C: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2B7E: 52                 push        edx
  1D1C2B7F: 50                 push        eax
  1D1C2B80: FF 51 24           call        dword ptr [ecx+24h]
  1D1C2B83: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2B86: 3B 46 64           cmp         eax,dword ptr [esi+64h]
  1D1C2B89: 75 07              jne         1D1C2B92
  1D1C2B8B: B8 08 02 04 80     mov         eax,80040208h
  1D1C2B90: EB 02              jmp         1D1C2B94
  1D1C2B92: 33 C0              xor         eax,eax
  1D1C2B94: 5E                 pop         esi
  1D1C2B95: 5D                 pop         ebp
  1D1C2B96: C2 04 00           ret         4
  1D1C2B99: 55                 push        ebp
  1D1C2B9A: 8B EC              mov         ebp,esp
  1D1C2B9C: 53                 push        ebx
  1D1C2B9D: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  1D1C2BA0: 56                 push        esi
  1D1C2BA1: 57                 push        edi
  1D1C2BA2: 85 DB              test        ebx,ebx
  1D1C2BA4: 74 06              je          1D1C2BAC
  1D1C2BA6: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  1D1C2BAA: 75 0A              jne         1D1C2BB6
  1D1C2BAC: B8 03 40 00 80     mov         eax,80004003h
  1D1C2BB1: E9 ED 00 00 00     jmp         1D1C2CA3
  1D1C2BB6: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1D1C2BB9: 8B 77 5C           mov         esi,dword ptr [edi+5Ch]
  1D1C2BBC: 56                 push        esi
  1D1C2BBD: 89 75 08           mov         dword ptr [ebp+8],esi
  1D1C2BC0: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C2BC6: 83 7F 0C 00        cmp         dword ptr [edi+0Ch],0
  1D1C2BCA: 74 11              je          1D1C2BDD
  1D1C2BCC: 56                 push        esi
  1D1C2BCD: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2BD3: B8 04 02 04 80     mov         eax,80040204h
  1D1C2BD8: E9 C6 00 00 00     jmp         1D1C2CA3
  1D1C2BDD: 8B 47 64           mov         eax,dword ptr [edi+64h]
  1D1C2BE0: 83 78 14 00        cmp         dword ptr [eax+14h],0
  1D1C2BE4: 74 11              je          1D1C2BF7
  1D1C2BE6: 56                 push        esi
  1D1C2BE7: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2BED: B8 24 02 04 80     mov         eax,80040224h
  1D1C2BF2: E9 AC 00 00 00     jmp         1D1C2CA3
  1D1C2BF7: 8B 47 F4           mov         eax,dword ptr [edi-0Ch]
  1D1C2BFA: 8D 77 F4           lea         esi,[edi-0Ch]
  1D1C2BFD: 53                 push        ebx
  1D1C2BFE: 8B CE              mov         ecx,esi
  1D1C2C00: FF 50 28           call        dword ptr [eax+28h]
  1D1C2C03: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1D1C2C06: 85 C0              test        eax,eax
  1D1C2C08: 8B 06              mov         eax,dword ptr [esi]
  1D1C2C0A: 7D 07              jge         1D1C2C13
  1D1C2C0C: 8B CE              mov         ecx,esi
  1D1C2C0E: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C2C11: EB 35              jmp         1D1C2C48
  1D1C2C13: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2C16: 8B CE              mov         ecx,esi
  1D1C2C18: FF 50 20           call        dword ptr [eax+20h]
  1D1C2C1B: 85 C0              test        eax,eax
  1D1C2C1D: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1D1C2C20: 74 34              je          1D1C2C56
  1D1C2C22: 8B 06              mov         eax,dword ptr [esi]
  1D1C2C24: 8B CE              mov         ecx,esi
  1D1C2C26: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C2C29: 83 7D 0C 00        cmp         dword ptr [ebp+0Ch],0
  1D1C2C2D: 7D 12              jge         1D1C2C41
  1D1C2C2F: 81 7D 0C 05 40 00  cmp         dword ptr [ebp+0Ch],80004005h
            80
  1D1C2C36: 74 09              je          1D1C2C41
  1D1C2C38: 81 7D 0C 57 00 07  cmp         dword ptr [ebp+0Ch],80070057h
            80
  1D1C2C3F: 75 07              jne         1D1C2C48
  1D1C2C41: C7 45 0C 2A 02 04  mov         dword ptr [ebp+0Ch],8004022Ah
            80
  1D1C2C48: FF 75 08           push        dword ptr [ebp+8]
  1D1C2C4B: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2C51: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C2C54: EB 4D              jmp         1D1C2CA3
  1D1C2C56: 89 5F 0C           mov         dword ptr [edi+0Ch],ebx
  1D1C2C59: 8B 03              mov         eax,dword ptr [ebx]
  1D1C2C5B: 53                 push        ebx
  1D1C2C5C: FF 50 04           call        dword ptr [eax+4]
  1D1C2C5F: 8B 06              mov         eax,dword ptr [esi]
  1D1C2C61: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2C64: 8B CE              mov         ecx,esi
  1D1C2C66: FF 50 24           call        dword ptr [eax+24h]
  1D1C2C69: 8B 06              mov         eax,dword ptr [esi]
  1D1C2C6B: 53                 push        ebx
  1D1C2C6C: 8B CE              mov         ecx,esi
  1D1C2C6E: FF 50 30           call        dword ptr [eax+30h]
  1D1C2C71: 8B D8              mov         ebx,eax
  1D1C2C73: 85 DB              test        ebx,ebx
  1D1C2C75: 7D 21              jge         1D1C2C98
  1D1C2C77: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C2C7A: 50                 push        eax
  1D1C2C7B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2C7D: FF 51 08           call        dword ptr [ecx+8]
  1D1C2C80: 83 67 0C 00        and         dword ptr [edi+0Ch],0
  1D1C2C84: 8B 06              mov         eax,dword ptr [esi]
  1D1C2C86: 8B CE              mov         ecx,esi
  1D1C2C88: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C2C8B: FF 75 08           push        dword ptr [ebp+8]
  1D1C2C8E: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2C94: 8B C3              mov         eax,ebx
  1D1C2C96: EB 0B              jmp         1D1C2CA3
  1D1C2C98: FF 75 08           push        dword ptr [ebp+8]
  1D1C2C9B: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2CA1: 33 C0              xor         eax,eax
  1D1C2CA3: 5F                 pop         edi
  1D1C2CA4: 5E                 pop         esi
  1D1C2CA5: 5B                 pop         ebx
  1D1C2CA6: 5D                 pop         ebp
  1D1C2CA7: C2 0C 00           ret         0Ch
  1D1C2CAA: 56                 push        esi
  1D1C2CAB: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2CAF: 57                 push        edi
  1D1C2CB0: 8B 7E 5C           mov         edi,dword ptr [esi+5Ch]
  1D1C2CB3: 57                 push        edi
  1D1C2CB4: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C2CBA: 8B 46 64           mov         eax,dword ptr [esi+64h]
  1D1C2CBD: 83 78 14 00        cmp         dword ptr [eax+14h],0
  1D1C2CC1: 74 0E              je          1D1C2CD1
  1D1C2CC3: 57                 push        edi
  1D1C2CC4: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2CCA: B8 24 02 04 80     mov         eax,80040224h
  1D1C2CCF: EB 31              jmp         1D1C2D02
  1D1C2CD1: 83 7E 0C 00        cmp         dword ptr [esi+0Ch],0
  1D1C2CD5: 74 21              je          1D1C2CF8
  1D1C2CD7: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  1D1C2CDA: 8D 4E F4           lea         ecx,[esi-0Ch]
  1D1C2CDD: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C2CE0: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C2CE3: 50                 push        eax
  1D1C2CE4: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2CE6: FF 51 08           call        dword ptr [ecx+8]
  1D1C2CE9: 83 66 0C 00        and         dword ptr [esi+0Ch],0
  1D1C2CED: 57                 push        edi
  1D1C2CEE: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2CF4: 33 C0              xor         eax,eax
  1D1C2CF6: EB 0A              jmp         1D1C2D02
  1D1C2CF8: 57                 push        edi
  1D1C2CF9: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2CFF: 6A 01              push        1
  1D1C2D01: 58                 pop         eax
  1D1C2D02: 5F                 pop         edi
  1D1C2D03: 5E                 pop         esi
  1D1C2D04: C2 04 00           ret         4
  1D1C2D07: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C2D0B: 85 C9              test        ecx,ecx
  1D1C2D0D: 75 07              jne         1D1C2D16
  1D1C2D0F: B8 03 40 00 80     mov         eax,80004003h
  1D1C2D14: EB 1C              jmp         1D1C2D32
  1D1C2D16: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2D1A: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  1D1C2D1D: 85 C0              test        eax,eax
  1D1C2D1F: 89 01              mov         dword ptr [ecx],eax
  1D1C2D21: 74 0A              je          1D1C2D2D
  1D1C2D23: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2D25: 50                 push        eax
  1D1C2D26: FF 51 04           call        dword ptr [ecx+4]
  1D1C2D29: 33 C0              xor         eax,eax
  1D1C2D2B: EB 05              jmp         1D1C2D32
  1D1C2D2D: B8 09 02 04 80     mov         eax,80040209h
  1D1C2D32: C2 08 00           ret         8
  1D1C2D35: 83 7C 24 08 00     cmp         dword ptr [esp+8],0
  1D1C2D3A: 56                 push        esi
  1D1C2D3B: 57                 push        edi
  1D1C2D3C: 75 07              jne         1D1C2D45
  1D1C2D3E: B8 03 40 00 80     mov         eax,80004003h
  1D1C2D43: EB 41              jmp         1D1C2D86
  1D1C2D45: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C2D49: 8B 7E 5C           mov         edi,dword ptr [esi+5Ch]
  1D1C2D4C: 57                 push        edi
  1D1C2D4D: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C2D53: 83 7E 0C 00        cmp         dword ptr [esi+0Ch],0
  1D1C2D57: 74 18              je          1D1C2D71
  1D1C2D59: 83 C6 10           add         esi,10h
  1D1C2D5C: 56                 push        esi
  1D1C2D5D: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C2D61: E8 E7 12 00 00     call        1D1C404D
  1D1C2D66: 57                 push        edi
  1D1C2D67: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2D6D: 33 C0              xor         eax,eax
  1D1C2D6F: EB 15              jmp         1D1C2D86
  1D1C2D71: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C2D75: E8 EC 11 00 00     call        1D1C3F66
  1D1C2D7A: 57                 push        edi
  1D1C2D7B: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2D81: B8 09 02 04 80     mov         eax,80040209h
  1D1C2D86: 5F                 pop         edi
  1D1C2D87: 5E                 pop         esi
  1D1C2D88: C2 08 00           ret         8
  1D1C2D8B: 57                 push        edi
  1D1C2D8C: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C2D90: 85 FF              test        edi,edi
  1D1C2D92: 75 07              jne         1D1C2D9B
  1D1C2D94: B8 03 40 00 80     mov         eax,80004003h
  1D1C2D99: EB 47              jmp         1D1C2DE2
  1D1C2D9B: 56                 push        esi
  1D1C2D9C: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C2DA0: 8B 46 64           mov         eax,dword ptr [esi+64h]
  1D1C2DA3: 85 C0              test        eax,eax
  1D1C2DA5: 74 05              je          1D1C2DAC
  1D1C2DA7: 83 C0 0C           add         eax,0Ch
  1D1C2DAA: EB 02              jmp         1D1C2DAE
  1D1C2DAC: 33 C0              xor         eax,eax
  1D1C2DAE: 89 07              mov         dword ptr [edi],eax
  1D1C2DB0: 8B 46 64           mov         eax,dword ptr [esi+64h]
  1D1C2DB3: 85 C0              test        eax,eax
  1D1C2DB5: 74 0A              je          1D1C2DC1
  1D1C2DB7: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  1D1C2DBA: 83 C0 0C           add         eax,0Ch
  1D1C2DBD: 50                 push        eax
  1D1C2DBE: FF 51 04           call        dword ptr [ecx+4]
  1D1C2DC1: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C2DC4: 85 C0              test        eax,eax
  1D1C2DC6: 74 0C              je          1D1C2DD4
  1D1C2DC8: 50                 push        eax
  1D1C2DC9: 8D 47 08           lea         eax,[edi+8]
  1D1C2DCC: 50                 push        eax
  1D1C2DCD: E8 01 0F 00 00     call        1D1C3CD3
  1D1C2DD2: EB 05              jmp         1D1C2DD9
  1D1C2DD4: 66 83 67 08 00     and         word ptr [edi+8],0
  1D1C2DD9: 8B 46 58           mov         eax,dword ptr [esi+58h]
  1D1C2DDC: 5E                 pop         esi
  1D1C2DDD: 89 47 04           mov         dword ptr [edi+4],eax
  1D1C2DE0: 33 C0              xor         eax,eax
  1D1C2DE2: 5F                 pop         edi
  1D1C2DE3: C2 08 00           ret         8
  1D1C2DE6: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C2DEA: 85 C0              test        eax,eax
  1D1C2DEC: 75 07              jne         1D1C2DF5
  1D1C2DEE: B8 03 40 00 80     mov         eax,80004003h
  1D1C2DF3: EB 0B              jmp         1D1C2E00
  1D1C2DF5: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C2DF9: 8B 49 58           mov         ecx,dword ptr [ecx+58h]
  1D1C2DFC: 89 08              mov         dword ptr [eax],ecx
  1D1C2DFE: 33 C0              xor         eax,eax
  1D1C2E00: C2 08 00           ret         8
  1D1C2E03: 83 7C 24 08 00     cmp         dword ptr [esp+8],0
  1D1C2E08: 75 07              jne         1D1C2E11
  1D1C2E0A: B8 03 40 00 80     mov         eax,80004003h
  1D1C2E0F: EB 18              jmp         1D1C2E29
  1D1C2E11: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2E15: FF 74 24 08        push        dword ptr [esp+8]
  1D1C2E19: 8D 48 F4           lea         ecx,[eax-0Ch]
  1D1C2E1C: 8B 40 F4           mov         eax,dword ptr [eax-0Ch]
  1D1C2E1F: FF 50 20           call        dword ptr [eax+20h]
  1D1C2E22: 85 C0              test        eax,eax
  1D1C2E24: 7D 03              jge         1D1C2E29
  1D1C2E26: 6A 01              push        1
  1D1C2E28: 58                 pop         eax
  1D1C2E29: C2 08 00           ret         8
  1D1C2E2C: 56                 push        esi
  1D1C2E2D: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C2E31: 85 F6              test        esi,esi
  1D1C2E33: 75 07              jne         1D1C2E3C
  1D1C2E35: B8 03 40 00 80     mov         eax,80004003h
  1D1C2E3A: EB 31              jmp         1D1C2E6D
  1D1C2E3C: 6A 14              push        14h
  1D1C2E3E: E8 47 13 00 00     call        1D1C418A
  1D1C2E43: 85 C0              test        eax,eax
  1D1C2E45: 59                 pop         ecx
  1D1C2E46: 74 13              je          1D1C2E5B
  1D1C2E48: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C2E4C: 6A 00              push        0
  1D1C2E4E: 83 C1 F4           add         ecx,0FFFFFFF4h
  1D1C2E51: 51                 push        ecx
  1D1C2E52: 8B C8              mov         ecx,eax
  1D1C2E54: E8 28 F6 FF FF     call        1D1C2481
  1D1C2E59: EB 02              jmp         1D1C2E5D
  1D1C2E5B: 33 C0              xor         eax,eax
  1D1C2E5D: 89 06              mov         dword ptr [esi],eax
  1D1C2E5F: F7 D8              neg         eax
  1D1C2E61: 1B C0              sbb         eax,eax
  1D1C2E63: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  1D1C2E68: 05 0E 00 07 80     add         eax,8007000Eh
  1D1C2E6D: 5E                 pop         esi
  1D1C2E6E: C2 08 00           ret         8
  1D1C2E71: 8B 41 78           mov         eax,dword ptr [ecx+78h]
  1D1C2E74: C3                 ret
  1D1C2E75: 33 C0              xor         eax,eax
  1D1C2E77: C2 08 00           ret         8
  1D1C2E7A: 56                 push        esi
  1D1C2E7B: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2E7F: 57                 push        edi
  1D1C2E80: 8B 7E 58           mov         edi,dword ptr [esi+58h]
  1D1C2E83: 57                 push        edi
  1D1C2E84: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C2E8A: 57                 push        edi
  1D1C2E8B: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C2E8F: 89 46 64           mov         dword ptr [esi+64h],eax
  1D1C2E92: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2E98: 5F                 pop         edi
  1D1C2E99: 33 C0              xor         eax,eax
  1D1C2E9B: 5E                 pop         esi
  1D1C2E9C: C2 08 00           ret         8
  1D1C2E9F: B8 01 40 00 80     mov         eax,80004001h
  1D1C2EA4: C2 20 00           ret         20h
  1D1C2EA7: 55                 push        ebp
  1D1C2EA8: 8B EC              mov         ebp,esp
  1D1C2EAA: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C2EAD: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1D1C2EB0: DD 45 1C           fld         qword ptr [ebp+1Ch]
  1D1C2EB3: 89 48 74           mov         dword ptr [eax+74h],ecx
  1D1C2EB6: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1D1C2EB9: 89 48 78           mov         dword ptr [eax+78h],ecx
  1D1C2EBC: 8B 4D 14           mov         ecx,dword ptr [ebp+14h]
  1D1C2EBF: 89 48 7C           mov         dword ptr [eax+7Ch],ecx
  1D1C2EC2: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  1D1C2EC5: 89 88 80 00 00 00  mov         dword ptr [eax+00000080h],ecx
  1D1C2ECB: DD 98 84 00 00 00  fstp        qword ptr [eax+00000084h]
  1D1C2ED1: 33 C0              xor         eax,eax
  1D1C2ED3: 5D                 pop         ebp
  1D1C2ED4: C2 1C 00           ret         1Ch
  1D1C2ED7: 55                 push        ebp
  1D1C2ED8: 8B EC              mov         ebp,esp
  1D1C2EDA: 56                 push        esi
  1D1C2EDB: 6A 01              push        1
  1D1C2EDD: FF 75 18           push        dword ptr [ebp+18h]
  1D1C2EE0: 8B F1              mov         esi,ecx
  1D1C2EE2: FF 75 14           push        dword ptr [ebp+14h]
  1D1C2EE5: FF 75 10           push        dword ptr [ebp+10h]
  1D1C2EE8: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C2EEB: FF 75 08           push        dword ptr [ebp+8]
  1D1C2EEE: E8 2C F8 FF FF     call        1D1C271F
  1D1C2EF3: 83 A6 98 00 00 00  and         dword ptr [esi+00000098h],0
            00
  1D1C2EFA: 83 A6 9C 00 00 00  and         dword ptr [esi+0000009Ch],0
            00
  1D1C2F01: 8B C6              mov         eax,esi
  1D1C2F03: 5E                 pop         esi
  1D1C2F04: 5D                 pop         ebp
  1D1C2F05: C2 14 00           ret         14h
  1D1C2F08: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2F0A: 8D 91 98 00 00 00  lea         edx,[ecx+00000098h]
  1D1C2F10: 52                 push        edx
  1D1C2F11: FF B1 9C 00 00 00  push        dword ptr [ecx+0000009Ch]
  1D1C2F17: FF 50 38           call        dword ptr [eax+38h]
  1D1C2F1A: C2 04 00           ret         4
  1D1C2F1D: 56                 push        esi
  1D1C2F1E: 57                 push        edi
  1D1C2F1F: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C2F23: 8B F1              mov         esi,ecx
  1D1C2F25: 57                 push        edi
  1D1C2F26: E8 45 FC FF FF     call        1D1C2B70
  1D1C2F2B: 85 C0              test        eax,eax
  1D1C2F2D: 7C 17              jl          1D1C2F46
  1D1C2F2F: 8B 07              mov         eax,dword ptr [edi]
  1D1C2F31: 81 C6 9C 00 00 00  add         esi,9Ch
  1D1C2F37: 56                 push        esi
  1D1C2F38: 68 38 56 1C 1D     push        1D1C5638h
  1D1C2F3D: 57                 push        edi
  1D1C2F3E: FF 10              call        dword ptr [eax]
  1D1C2F40: 85 C0              test        eax,eax
  1D1C2F42: 7C 02              jl          1D1C2F46
  1D1C2F44: 33 C0              xor         eax,eax
  1D1C2F46: 5F                 pop         edi
  1D1C2F47: 5E                 pop         esi
  1D1C2F48: C2 04 00           ret         4
  1D1C2F4B: 56                 push        esi
  1D1C2F4C: 57                 push        edi
  1D1C2F4D: 8B F9              mov         edi,ecx
  1D1C2F4F: 8B 87 98 00 00 00  mov         eax,dword ptr [edi+00000098h]
  1D1C2F55: 8D B7 98 00 00 00  lea         esi,[edi+00000098h]
  1D1C2F5B: 85 C0              test        eax,eax
  1D1C2F5D: 74 09              je          1D1C2F68
  1D1C2F5F: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2F61: 50                 push        eax
  1D1C2F62: FF 51 08           call        dword ptr [ecx+8]
  1D1C2F65: 83 26 00           and         dword ptr [esi],0
  1D1C2F68: 8B 87 9C 00 00 00  mov         eax,dword ptr [edi+0000009Ch]
  1D1C2F6E: 8D B7 9C 00 00 00  lea         esi,[edi+0000009Ch]
  1D1C2F74: 85 C0              test        eax,eax
  1D1C2F76: 74 09              je          1D1C2F81
  1D1C2F78: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2F7A: 50                 push        eax
  1D1C2F7B: FF 51 08           call        dword ptr [ecx+8]
  1D1C2F7E: 83 26 00           and         dword ptr [esi],0
  1D1C2F81: 5F                 pop         edi
  1D1C2F82: 33 C0              xor         eax,eax
  1D1C2F84: 5E                 pop         esi
  1D1C2F85: C3                 ret
  1D1C2F86: FF 74 24 04        push        dword ptr [esp+4]
  1D1C2F8A: E8 08 EC FF FF     call        1D1C1B97
  1D1C2F8F: C2 04 00           ret         4
  1D1C2F92: 55                 push        ebp
  1D1C2F93: 8B EC              mov         ebp,esp
  1D1C2F95: 83 EC 10           sub         esp,10h
  1D1C2F98: 53                 push        ebx
  1D1C2F99: 56                 push        esi
  1D1C2F9A: 57                 push        edi
  1D1C2F9B: 33 C0              xor         eax,eax
  1D1C2F9D: 8D 7D F0           lea         edi,[ebp-10h]
  1D1C2FA0: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C2FA3: AB                 stos        dword ptr es:[edi]
  1D1C2FA4: AB                 stos        dword ptr es:[edi]
  1D1C2FA5: 83 26 00           and         dword ptr [esi],0
  1D1C2FA8: 8B D9              mov         ebx,ecx
  1D1C2FAA: AB                 stos        dword ptr es:[edi]
  1D1C2FAB: AB                 stos        dword ptr es:[edi]
  1D1C2FAC: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1D1C2FAF: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C2FB2: 51                 push        ecx
  1D1C2FB3: 57                 push        edi
  1D1C2FB4: 8B 07              mov         eax,dword ptr [edi]
  1D1C2FB6: FF 50 14           call        dword ptr [eax+14h]
  1D1C2FB9: 83 7D F8 00        cmp         dword ptr [ebp-8],0
  1D1C2FBD: 75 07              jne         1D1C2FC6
  1D1C2FBF: C7 45 F8 01 00 00  mov         dword ptr [ebp-8],1
            00
  1D1C2FC6: 8B 07              mov         eax,dword ptr [edi]
  1D1C2FC8: 56                 push        esi
  1D1C2FC9: 57                 push        edi
  1D1C2FCA: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C2FCD: 85 C0              test        eax,eax
  1D1C2FCF: 7C 1F              jl          1D1C2FF0
  1D1C2FD1: 8B 03              mov         eax,dword ptr [ebx]
  1D1C2FD3: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C2FD6: 51                 push        ecx
  1D1C2FD7: 8B CB              mov         ecx,ebx
  1D1C2FD9: FF 36              push        dword ptr [esi]
  1D1C2FDB: FF 50 3C           call        dword ptr [eax+3Ch]
  1D1C2FDE: 85 C0              test        eax,eax
  1D1C2FE0: 7C 0E              jl          1D1C2FF0
  1D1C2FE2: 8B 07              mov         eax,dword ptr [edi]
  1D1C2FE4: 6A 00              push        0
  1D1C2FE6: FF 36              push        dword ptr [esi]
  1D1C2FE8: 57                 push        edi
  1D1C2FE9: FF 50 10           call        dword ptr [eax+10h]
  1D1C2FEC: 85 C0              test        eax,eax
  1D1C2FEE: 7D 43              jge         1D1C3033
  1D1C2FF0: 8B 06              mov         eax,dword ptr [esi]
  1D1C2FF2: 85 C0              test        eax,eax
  1D1C2FF4: 74 09              je          1D1C2FFF
  1D1C2FF6: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2FF8: 50                 push        eax
  1D1C2FF9: FF 51 08           call        dword ptr [ecx+8]
  1D1C2FFC: 83 26 00           and         dword ptr [esi],0
  1D1C2FFF: 8B 03              mov         eax,dword ptr [ebx]
  1D1C3001: 56                 push        esi
  1D1C3002: 8B CB              mov         ecx,ebx
  1D1C3004: FF 50 48           call        dword ptr [eax+48h]
  1D1C3007: 85 C0              test        eax,eax
  1D1C3009: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1D1C300C: 7C 29              jl          1D1C3037
  1D1C300E: 8B 03              mov         eax,dword ptr [ebx]
  1D1C3010: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C3013: 51                 push        ecx
  1D1C3014: 8B CB              mov         ecx,ebx
  1D1C3016: FF 36              push        dword ptr [esi]
  1D1C3018: FF 50 3C           call        dword ptr [eax+3Ch]
  1D1C301B: 85 C0              test        eax,eax
  1D1C301D: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1D1C3020: 7C 15              jl          1D1C3037
  1D1C3022: 8B 07              mov         eax,dword ptr [edi]
  1D1C3024: 6A 00              push        0
  1D1C3026: FF 36              push        dword ptr [esi]
  1D1C3028: 57                 push        edi
  1D1C3029: FF 50 10           call        dword ptr [eax+10h]
  1D1C302C: 85 C0              test        eax,eax
  1D1C302E: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1D1C3031: 7C 04              jl          1D1C3037
  1D1C3033: 33 C0              xor         eax,eax
  1D1C3035: EB 12              jmp         1D1C3049
  1D1C3037: 8B 06              mov         eax,dword ptr [esi]
  1D1C3039: 85 C0              test        eax,eax
  1D1C303B: 74 09              je          1D1C3046
  1D1C303D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C303F: 50                 push        eax
  1D1C3040: FF 51 08           call        dword ptr [ecx+8]
  1D1C3043: 83 26 00           and         dword ptr [esi],0
  1D1C3046: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C3049: 5F                 pop         edi
  1D1C304A: 5E                 pop         esi
  1D1C304B: 5B                 pop         ebx
  1D1C304C: C9                 leave
  1D1C304D: C2 08 00           ret         8
  1D1C3050: 8B 81 98 00 00 00  mov         eax,dword ptr [ecx+00000098h]
  1D1C3056: 85 C0              test        eax,eax
  1D1C3058: 74 18              je          1D1C3072
  1D1C305A: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C305E: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3060: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C3064: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C3068: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C306C: 50                 push        eax
  1D1C306D: FF 51 1C           call        dword ptr [ecx+1Ch]
  1D1C3070: EB 05              jmp         1D1C3077
  1D1C3072: B8 02 40 00 80     mov         eax,80004002h
  1D1C3077: C2 10 00           ret         10h
  1D1C307A: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  1D1C3080: 85 C0              test        eax,eax
  1D1C3082: 75 07              jne         1D1C308B
  1D1C3084: B8 09 02 04 80     mov         eax,80040209h
  1D1C3089: EB 0A              jmp         1D1C3095
  1D1C308B: FF 74 24 04        push        dword ptr [esp+4]
  1D1C308F: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3091: 50                 push        eax
  1D1C3092: FF 51 18           call        dword ptr [ecx+18h]
  1D1C3095: C2 04 00           ret         4
  1D1C3098: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C309B: 85 C0              test        eax,eax
  1D1C309D: 75 06              jne         1D1C30A5
  1D1C309F: B8 09 02 04 80     mov         eax,80040209h
  1D1C30A4: C3                 ret
  1D1C30A5: 8B 08              mov         ecx,dword ptr [eax]
  1D1C30A7: 50                 push        eax
  1D1C30A8: FF 51 38           call        dword ptr [ecx+38h]
  1D1C30AB: C3                 ret
  1D1C30AC: 8B 81 98 00 00 00  mov         eax,dword ptr [ecx+00000098h]
  1D1C30B2: 85 C0              test        eax,eax
  1D1C30B4: 75 06              jne         1D1C30BC
  1D1C30B6: B8 0A 02 04 80     mov         eax,8004020Ah
  1D1C30BB: C3                 ret
  1D1C30BC: 8B 08              mov         ecx,dword ptr [eax]
  1D1C30BE: 50                 push        eax
  1D1C30BF: FF 51 14           call        dword ptr [ecx+14h]
  1D1C30C2: C3                 ret
  1D1C30C3: 83 61 6C 00        and         dword ptr [ecx+6Ch],0
  1D1C30C7: 8B 89 98 00 00 00  mov         ecx,dword ptr [ecx+00000098h]
  1D1C30CD: 85 C9              test        ecx,ecx
  1D1C30CF: 75 06              jne         1D1C30D7
  1D1C30D1: B8 0A 02 04 80     mov         eax,8004020Ah
  1D1C30D6: C3                 ret
  1D1C30D7: 8B 01              mov         eax,dword ptr [ecx]
  1D1C30D9: 51                 push        ecx
  1D1C30DA: FF 50 18           call        dword ptr [eax+18h]
  1D1C30DD: C3                 ret
  1D1C30DE: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C30E3: C2 04 00           ret         4
  1D1C30E6: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C30E9: 85 C0              test        eax,eax
  1D1C30EB: 75 06              jne         1D1C30F3
  1D1C30ED: B8 09 02 04 80     mov         eax,80040209h
  1D1C30F2: C3                 ret
  1D1C30F3: 8B 08              mov         ecx,dword ptr [eax]
  1D1C30F5: 50                 push        eax
  1D1C30F6: FF 51 3C           call        dword ptr [ecx+3Ch]
  1D1C30F9: C3                 ret
  1D1C30FA: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C30FD: 85 C0              test        eax,eax
  1D1C30FF: 75 06              jne         1D1C3107
  1D1C3101: B8 09 02 04 80     mov         eax,80040209h
  1D1C3106: C3                 ret
  1D1C3107: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3109: 50                 push        eax
  1D1C310A: FF 51 40           call        dword ptr [ecx+40h]
  1D1C310D: C3                 ret
  1D1C310E: 55                 push        ebp
  1D1C310F: 8B EC              mov         ebp,esp
  1D1C3111: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C3114: 85 C0              test        eax,eax
  1D1C3116: 75 07              jne         1D1C311F
  1D1C3118: B8 09 02 04 80     mov         eax,80040209h
  1D1C311D: EB 1A              jmp         1D1C3139
  1D1C311F: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3121: DD 45 18           fld         qword ptr [ebp+18h]
  1D1C3124: 51                 push        ecx
  1D1C3125: 51                 push        ecx
  1D1C3126: DD 1C 24           fstp        qword ptr [esp]
  1D1C3129: FF 75 14           push        dword ptr [ebp+14h]
  1D1C312C: FF 75 10           push        dword ptr [ebp+10h]
  1D1C312F: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C3132: FF 75 08           push        dword ptr [ebp+8]
  1D1C3135: 50                 push        eax
  1D1C3136: FF 51 44           call        dword ptr [ecx+44h]
  1D1C3139: 5D                 pop         ebp
  1D1C313A: C2 18 00           ret         18h
  1D1C313D: 55                 push        ebp
  1D1C313E: 8B EC              mov         ebp,esp
  1D1C3140: 51                 push        ecx
  1D1C3141: 53                 push        ebx
  1D1C3142: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1D1C3145: 85 DB              test        ebx,ebx
  1D1C3147: 75 08              jne         1D1C3151
  1D1C3149: 6A 01              push        1
  1D1C314B: 58                 pop         eax
  1D1C314C: E9 20 01 00 00     jmp         1D1C3271
  1D1C3151: 57                 push        edi
  1D1C3152: 56                 push        esi
  1D1C3153: 8B 33              mov         esi,dword ptr [ebx]
  1D1C3155: 83 EC 10           sub         esp,10h
  1D1C3158: 8B FC              mov         edi,esp
  1D1C315A: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C315D: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C315E: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3160: 50                 push        eax
  1D1C3161: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3162: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3163: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3164: FF 51 1C           call        dword ptr [ecx+1Ch]
  1D1C3167: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  1D1C316B: 8B C8              mov         ecx,eax
  1D1C316D: 0F 84 EF 00 00 00  je          1D1C3262
  1D1C3173: FF 73 08           push        dword ptr [ebx+8]
  1D1C3176: 8B 33              mov         esi,dword ptr [ebx]
  1D1C3178: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C317B: FF 73 04           push        dword ptr [ebx+4]
  1D1C317E: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3180: 83 EC 10           sub         esp,10h
  1D1C3183: 8B FC              mov         edi,esp
  1D1C3185: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3186: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3187: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3188: 50                 push        eax
  1D1C3189: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C318A: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C318D: 8B C8              mov         ecx,eax
  1D1C318F: 33 C0              xor         eax,eax
  1D1C3191: 3B C8              cmp         ecx,eax
  1D1C3193: 0F 8C C9 00 00 00  jl          1D1C3262
  1D1C3199: 39 43 0C           cmp         dword ptr [ebx+0Ch],eax
  1D1C319C: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C319F: 0F 86 BD 00 00 00  jbe         1D1C3262
  1D1C31A5: 89 45 08           mov         dword ptr [ebp+8],eax
  1D1C31A8: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  1D1C31AB: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1D1C31AE: 03 C1              add         eax,ecx
  1D1C31B0: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1D1C31B3: FF 70 18           push        dword ptr [eax+18h]
  1D1C31B6: 8B 70 14           mov         esi,dword ptr [eax+14h]
  1D1C31B9: 8B 11              mov         edx,dword ptr [ecx]
  1D1C31BB: 83 EC 10           sub         esp,10h
  1D1C31BE: 8B FC              mov         edi,esp
  1D1C31C0: FF 70 10           push        dword ptr [eax+10h]
  1D1C31C3: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31C4: FF 70 0C           push        dword ptr [eax+0Ch]
  1D1C31C7: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31C8: FF 70 08           push        dword ptr [eax+8]
  1D1C31CB: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31CC: FF 70 04           push        dword ptr [eax+4]
  1D1C31CF: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31D0: FF 30              push        dword ptr [eax]
  1D1C31D2: 8B 33              mov         esi,dword ptr [ebx]
  1D1C31D4: 83 EC 10           sub         esp,10h
  1D1C31D7: 8B FC              mov         edi,esp
  1D1C31D9: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31DA: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31DB: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31DC: 51                 push        ecx
  1D1C31DD: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C31DE: FF 52 14           call        dword ptr [edx+14h]
  1D1C31E1: 8B C8              mov         ecx,eax
  1D1C31E3: 85 C9              test        ecx,ecx
  1D1C31E5: 7C 7B              jl          1D1C3262
  1D1C31E7: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  1D1C31EA: 8B 55 08           mov         edx,dword ptr [ebp+8]
  1D1C31ED: 83 65 10 00        and         dword ptr [ebp+10h],0
  1D1C31F1: 03 C2              add         eax,edx
  1D1C31F3: 83 78 1C 00        cmp         dword ptr [eax+1Ch],0
  1D1C31F7: 76 52              jbe         1D1C324B
  1D1C31F9: 8B 48 20           mov         ecx,dword ptr [eax+20h]
  1D1C31FC: 8B 55 10           mov         edx,dword ptr [ebp+10h]
  1D1C31FF: 83 EC 10           sub         esp,10h
  1D1C3202: 8B 74 D1 04        mov         esi,dword ptr [ecx+edx*8+4]
  1D1C3206: 8D 0C D1           lea         ecx,[ecx+edx*8]
  1D1C3209: 8B FC              mov         edi,esp
  1D1C320B: 83 EC 10           sub         esp,10h
  1D1C320E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C320F: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3210: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3211: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3212: 8B 31              mov         esi,dword ptr [ecx]
  1D1C3214: 8B FC              mov         edi,esp
  1D1C3216: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3217: FF 30              push        dword ptr [eax]
  1D1C3219: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  1D1C321C: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C321D: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C321E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C321F: 8B 33              mov         esi,dword ptr [ebx]
  1D1C3221: 83 EC 10           sub         esp,10h
  1D1C3224: 8B FC              mov         edi,esp
  1D1C3226: 8B 12              mov         edx,dword ptr [edx]
  1D1C3228: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C3229: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C322A: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C322D: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C322E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1D1C322F: FF 52 18           call        dword ptr [edx+18h]
  1D1C3232: 8B C8              mov         ecx,eax
  1D1C3234: 85 C9              test        ecx,ecx
  1D1C3236: 7C 2A              jl          1D1C3262
  1D1C3238: 8B 43 10           mov         eax,dword ptr [ebx+10h]
  1D1C323B: 8B 55 08           mov         edx,dword ptr [ebp+8]
  1D1C323E: FF 45 10           inc         dword ptr [ebp+10h]
  1D1C3241: 03 C2              add         eax,edx
  1D1C3243: 8B 55 10           mov         edx,dword ptr [ebp+10h]
  1D1C3246: 3B 50 1C           cmp         edx,dword ptr [eax+1Ch]
  1D1C3249: 72 AE              jb          1D1C31F9
  1D1C324B: 85 C9              test        ecx,ecx
  1D1C324D: 7C 13              jl          1D1C3262
  1D1C324F: FF 45 FC           inc         dword ptr [ebp-4]
  1D1C3252: 83 45 08 24        add         dword ptr [ebp+8],24h
  1D1C3256: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  1D1C3259: 3B 43 0C           cmp         eax,dword ptr [ebx+0Ch]
  1D1C325C: 0F 82 46 FF FF FF  jb          1D1C31A8
  1D1C3262: 8B C1              mov         eax,ecx
  1D1C3264: 5E                 pop         esi
  1D1C3265: 2D 02 00 07 80     sub         eax,80070002h
  1D1C326A: 5F                 pop         edi
  1D1C326B: F7 D8              neg         eax
  1D1C326D: 1B C0              sbb         eax,eax
  1D1C326F: 23 C1              and         eax,ecx
  1D1C3271: 5B                 pop         ebx
  1D1C3272: C9                 leave
  1D1C3273: C2 0C 00           ret         0Ch
  1D1C3276: 56                 push        esi
  1D1C3277: 8B F1              mov         esi,ecx
  1D1C3279: 57                 push        edi
  1D1C327A: 8D 44 24 14        lea         eax,[esp+14h]
  1D1C327E: 8D 7E 58           lea         edi,[esi+58h]
  1D1C3281: 50                 push        eax
  1D1C3282: 57                 push        edi
  1D1C3283: FF 74 24 18        push        dword ptr [esp+18h]
  1D1C3287: FF 74 24 18        push        dword ptr [esp+18h]
  1D1C328B: E8 A0 E9 FF FF     call        1D1C1C30
  1D1C3290: 83 66 50 00        and         dword ptr [esi+50h],0
  1D1C3294: 83 66 54 00        and         dword ptr [esi+54h],0
  1D1C3298: 57                 push        edi
  1D1C3299: FF 15 20 50 1C 1D  call        dword ptr ds:[1D1C5020h]    ; KERNEL32.dll!InitializeCriticalSection
  1D1C329F: C7 06 F8 53 1C 1D  mov         dword ptr [esi],1D1C53F8h
  1D1C32A5: C7 46 0C B8 53 1C  mov         dword ptr [esi+0Ch],1D1C53B8h
            1D
  1D1C32AC: C7 46 10 A0 53 1C  mov         dword ptr [esi+10h],1D1C53A0h
            1D
  1D1C32B3: 8B C6              mov         eax,esi
  1D1C32B5: 5F                 pop         edi
  1D1C32B6: 5E                 pop         esi
  1D1C32B7: C2 18 00           ret         18h
  1D1C32BA: 56                 push        esi
  1D1C32BB: 8B F1              mov         esi,ecx
  1D1C32BD: E8 14 00 00 00     call        1D1C32D6
  1D1C32C2: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C32C7: 74 07              je          1D1C32D0
  1D1C32C9: 56                 push        esi
  1D1C32CA: E8 C1 0E 00 00     call        1D1C4190
  1D1C32CF: 59                 pop         ecx
  1D1C32D0: 8B C6              mov         eax,esi
  1D1C32D2: 5E                 pop         esi
  1D1C32D3: C2 04 00           ret         4
  1D1C32D6: 56                 push        esi
  1D1C32D7: 8B F1              mov         esi,ecx
  1D1C32D9: C7 06 F8 53 1C 1D  mov         dword ptr [esi],1D1C53F8h
  1D1C32DF: C7 46 0C B8 53 1C  mov         dword ptr [esi+0Ch],1D1C53B8h
            1D
  1D1C32E6: C7 46 10 A0 53 1C  mov         dword ptr [esi+10h],1D1C53A0h
            1D
  1D1C32ED: 8B 46 50           mov         eax,dword ptr [esi+50h]
  1D1C32F0: 85 C0              test        eax,eax
  1D1C32F2: 74 17              je          1D1C330B
  1D1C32F4: 8B 4E 54           mov         ecx,dword ptr [esi+54h]
  1D1C32F7: 8B 44 81 FC        mov         eax,dword ptr [ecx+eax*4-4]
  1D1C32FB: 85 C0              test        eax,eax
  1D1C32FD: 74 EE              je          1D1C32ED
  1D1C32FF: 8D 48 48           lea         ecx,[eax+48h]
  1D1C3302: 6A 01              push        1
  1D1C3304: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3306: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C3309: EB E2              jmp         1D1C32ED
  1D1C330B: 8D 46 58           lea         eax,[esi+58h]
  1D1C330E: 50                 push        eax
  1D1C330F: FF 15 24 50 1C 1D  call        dword ptr ds:[1D1C5024h]    ; KERNEL32.dll!DeleteCriticalSection
  1D1C3315: 8B CE              mov         ecx,esi
  1D1C3317: E8 5E E9 FF FF     call        1D1C1C7A
  1D1C331C: 5E                 pop         esi
  1D1C331D: C3                 ret
  1D1C331E: 51                 push        ecx
  1D1C331F: 53                 push        ebx
  1D1C3320: 8B D9              mov         ebx,ecx
  1D1C3322: 55                 push        ebp
  1D1C3323: 57                 push        edi
  1D1C3324: 8D 7B 58           lea         edi,[ebx+58h]
  1D1C3327: 57                 push        edi
  1D1C3328: 89 7C 24 10        mov         dword ptr [esp+10h],edi
  1D1C332C: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3332: 8B 43 50           mov         eax,dword ptr [ebx+50h]
  1D1C3335: 8D 04 85 04 00 00  lea         eax,[eax*4+00000004h]
            00
  1D1C333C: 50                 push        eax
  1D1C333D: E8 48 0E 00 00     call        1D1C418A
  1D1C3342: 8B E8              mov         ebp,eax
  1D1C3344: 59                 pop         ecx
  1D1C3345: 85 ED              test        ebp,ebp
  1D1C3347: 75 0E              jne         1D1C3357
  1D1C3349: 57                 push        edi
  1D1C334A: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3350: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C3355: EB 51              jmp         1D1C33A8
  1D1C3357: 56                 push        esi
  1D1C3358: 8B 73 54           mov         esi,dword ptr [ebx+54h]
  1D1C335B: 85 F6              test        esi,esi
  1D1C335D: 74 2E              je          1D1C338D
  1D1C335F: 8B 4B 50           mov         ecx,dword ptr [ebx+50h]
  1D1C3362: 8B FD              mov         edi,ebp
  1D1C3364: C1 E1 02           shl         ecx,2
  1D1C3367: 8B C1              mov         eax,ecx
  1D1C3369: C1 E9 02           shr         ecx,2
  1D1C336C: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C336E: 8B C8              mov         ecx,eax
  1D1C3370: 83 E1 03           and         ecx,3
  1D1C3373: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C3375: 8B 43 50           mov         eax,dword ptr [ebx+50h]
  1D1C3378: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C337C: 89 4C 85 00        mov         dword ptr [ebp+eax*4],ecx
  1D1C3380: FF 73 54           push        dword ptr [ebx+54h]
  1D1C3383: E8 08 0E 00 00     call        1D1C4190
  1D1C3388: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C338C: 59                 pop         ecx
  1D1C338D: 8B 43 50           mov         eax,dword ptr [ebx+50h]
  1D1C3390: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C3394: 89 6B 54           mov         dword ptr [ebx+54h],ebp
  1D1C3397: 57                 push        edi
  1D1C3398: 89 4C 85 00        mov         dword ptr [ebp+eax*4],ecx
  1D1C339C: FF 43 50           inc         dword ptr [ebx+50h]
  1D1C339F: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C33A5: 33 C0              xor         eax,eax
  1D1C33A7: 5E                 pop         esi
  1D1C33A8: 5F                 pop         edi
  1D1C33A9: 5D                 pop         ebp
  1D1C33AA: 5B                 pop         ebx
  1D1C33AB: 59                 pop         ecx
  1D1C33AC: C2 04 00           ret         4
  1D1C33AF: 53                 push        ebx
  1D1C33B0: 56                 push        esi
  1D1C33B1: 8B F1              mov         esi,ecx
  1D1C33B3: 33 C0              xor         eax,eax
  1D1C33B5: 57                 push        edi
  1D1C33B6: 8B 4E 50           mov         ecx,dword ptr [esi+50h]
  1D1C33B9: 85 C9              test        ecx,ecx
  1D1C33BB: 7E 15              jle         1D1C33D2
  1D1C33BD: 8B 7E 54           mov         edi,dword ptr [esi+54h]
  1D1C33C0: 8B D7              mov         edx,edi
  1D1C33C2: 8B 1A              mov         ebx,dword ptr [edx]
  1D1C33C4: 3B 5C 24 10        cmp         ebx,dword ptr [esp+10h]
  1D1C33C8: 74 11              je          1D1C33DB
  1D1C33CA: 40                 inc         eax
  1D1C33CB: 83 C2 04           add         edx,4
  1D1C33CE: 3B C1              cmp         eax,ecx
  1D1C33D0: 7C F0              jl          1D1C33C2
  1D1C33D2: 6A 01              push        1
  1D1C33D4: 58                 pop         eax
  1D1C33D5: 5F                 pop         edi
  1D1C33D6: 5E                 pop         esi
  1D1C33D7: 5B                 pop         ebx
  1D1C33D8: C2 04 00           ret         4
  1D1C33DB: 83 F9 01           cmp         ecx,1
  1D1C33DE: 75 0D              jne         1D1C33ED
  1D1C33E0: 57                 push        edi
  1D1C33E1: E8 AA 0D 00 00     call        1D1C4190
  1D1C33E6: 59                 pop         ecx
  1D1C33E7: 83 66 54 00        and         dword ptr [esi+54h],0
  1D1C33EB: EB 17              jmp         1D1C3404
  1D1C33ED: 40                 inc         eax
  1D1C33EE: 3B C1              cmp         eax,ecx
  1D1C33F0: 7D 12              jge         1D1C3404
  1D1C33F2: 8B 4E 54           mov         ecx,dword ptr [esi+54h]
  1D1C33F5: 8B 14 81           mov         edx,dword ptr [ecx+eax*4]
  1D1C33F8: 8D 0C 81           lea         ecx,[ecx+eax*4]
  1D1C33FB: 40                 inc         eax
  1D1C33FC: 89 51 FC           mov         dword ptr [ecx-4],edx
  1D1C33FF: 3B 46 50           cmp         eax,dword ptr [esi+50h]
  1D1C3402: 7C EE              jl          1D1C33F2
  1D1C3404: FF 4E 50           dec         dword ptr [esi+50h]
  1D1C3407: 33 C0              xor         eax,eax
  1D1C3409: EB CA              jmp         1D1C33D5
  1D1C340B: 56                 push        esi
  1D1C340C: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C3410: 85 F6              test        esi,esi
  1D1C3412: 75 07              jne         1D1C341B
  1D1C3414: B8 03 40 00 80     mov         eax,80004003h
  1D1C3419: EB 33              jmp         1D1C344E
  1D1C341B: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C341F: E8 66 04 00 00     call        1D1C388A
  1D1C3424: 48                 dec         eax
  1D1C3425: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C3429: 50                 push        eax
  1D1C342A: 83 C1 F4           add         ecx,0FFFFFFF4h
  1D1C342D: 8B 11              mov         edx,dword ptr [ecx]
  1D1C342F: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C3432: 8D 48 0C           lea         ecx,[eax+0Ch]
  1D1C3435: F7 D8              neg         eax
  1D1C3437: 1B C0              sbb         eax,eax
  1D1C3439: 23 C1              and         eax,ecx
  1D1C343B: 89 06              mov         dword ptr [esi],eax
  1D1C343D: 74 0A              je          1D1C3449
  1D1C343F: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3441: 50                 push        eax
  1D1C3442: FF 51 04           call        dword ptr [ecx+4]
  1D1C3445: 33 C0              xor         eax,eax
  1D1C3447: EB 05              jmp         1D1C344E
  1D1C3449: B8 16 02 04 80     mov         eax,80040216h
  1D1C344E: 5E                 pop         esi
  1D1C344F: C2 0C 00           ret         0Ch
  1D1C3452: 56                 push        esi
  1D1C3453: 8B 71 50           mov         esi,dword ptr [ecx+50h]
  1D1C3456: 33 C0              xor         eax,eax
  1D1C3458: 85 F6              test        esi,esi
  1D1C345A: 7E 1E              jle         1D1C347A
  1D1C345C: 8B 49 54           mov         ecx,dword ptr [ecx+54h]
  1D1C345F: 8B 11              mov         edx,dword ptr [ecx]
  1D1C3461: 85 D2              test        edx,edx
  1D1C3463: 74 05              je          1D1C346A
  1D1C3465: 83 C2 54           add         edx,54h
  1D1C3468: EB 02              jmp         1D1C346C
  1D1C346A: 33 D2              xor         edx,edx
  1D1C346C: 3B 54 24 08        cmp         edx,dword ptr [esp+8]
  1D1C3470: 74 0B              je          1D1C347D
  1D1C3472: 40                 inc         eax
  1D1C3473: 83 C1 04           add         ecx,4
  1D1C3476: 3B C6              cmp         eax,esi
  1D1C3478: 7C E5              jl          1D1C345F
  1D1C347A: 83 C8 FF           or          eax,0FFFFFFFFh
  1D1C347D: 5E                 pop         esi
  1D1C347E: C2 04 00           ret         4
  1D1C3481: 56                 push        esi
  1D1C3482: 8B F1              mov         esi,ecx
  1D1C3484: 57                 push        edi
  1D1C3485: 8D 7E 58           lea         edi,[esi+58h]
  1D1C3488: 57                 push        edi
  1D1C3489: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C348F: 8B 76 50           mov         esi,dword ptr [esi+50h]
  1D1C3492: 57                 push        edi
  1D1C3493: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3499: 8B C6              mov         eax,esi
  1D1C349B: 5F                 pop         edi
  1D1C349C: 5E                 pop         esi
  1D1C349D: C3                 ret
  1D1C349E: 56                 push        esi
  1D1C349F: 8B F1              mov         esi,ecx
  1D1C34A1: 57                 push        edi
  1D1C34A2: 8D 7E 58           lea         edi,[esi+58h]
  1D1C34A5: 57                 push        edi
  1D1C34A6: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C34AC: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C34B0: 85 C0              test        eax,eax
  1D1C34B2: 7C 21              jl          1D1C34D5
  1D1C34B4: 3B 46 50           cmp         eax,dword ptr [esi+50h]
  1D1C34B7: 7D 1C              jge         1D1C34D5
  1D1C34B9: 8B 4E 54           mov         ecx,dword ptr [esi+54h]
  1D1C34BC: 8B 04 81           mov         eax,dword ptr [ecx+eax*4]
  1D1C34BF: 85 C0              test        eax,eax
  1D1C34C1: 74 05              je          1D1C34C8
  1D1C34C3: 8D 70 48           lea         esi,[eax+48h]
  1D1C34C6: EB 02              jmp         1D1C34CA
  1D1C34C8: 33 F6              xor         esi,esi
  1D1C34CA: 57                 push        edi
  1D1C34CB: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C34D1: 8B C6              mov         eax,esi
  1D1C34D3: EB 09              jmp         1D1C34DE
  1D1C34D5: 57                 push        edi
  1D1C34D6: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C34DC: 33 C0              xor         eax,eax
  1D1C34DE: 5F                 pop         edi
  1D1C34DF: 5E                 pop         esi
  1D1C34E0: C2 04 00           ret         4
  1D1C34E3: 56                 push        esi
  1D1C34E4: 57                 push        edi
  1D1C34E5: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1D1C34E9: 85 FF              test        edi,edi
  1D1C34EB: 75 07              jne         1D1C34F4
  1D1C34ED: B8 03 40 00 80     mov         eax,80004003h
  1D1C34F2: EB 46              jmp         1D1C353A
  1D1C34F4: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C34F8: 8D 48 AC           lea         ecx,[eax-54h]
  1D1C34FB: F7 D9              neg         ecx
  1D1C34FD: 1B C9              sbb         ecx,ecx
  1D1C34FF: 23 C8              and         ecx,eax
  1D1C3501: 51                 push        ecx
  1D1C3502: 8B 88 94 00 00 00  mov         ecx,dword ptr [eax+00000094h]
  1D1C3508: E8 45 FF FF FF     call        1D1C3452
  1D1C350D: 8B F0              mov         esi,eax
  1D1C350F: 46                 inc         esi
  1D1C3510: 83 FE 01           cmp         esi,1
  1D1C3513: 7D 07              jge         1D1C351C
  1D1C3515: B8 16 02 04 80     mov         eax,80040216h
  1D1C351A: EB 1E              jmp         1D1C353A
  1D1C351C: 6A 08              push        8
  1D1C351E: FF 15 A4 50 1C 1D  call        dword ptr ds:[1D1C50A4h]    ; ole32.dll!CoTaskMemAlloc
  1D1C3524: 85 C0              test        eax,eax
  1D1C3526: 89 07              mov         dword ptr [edi],eax
  1D1C3528: 75 07              jne         1D1C3531
  1D1C352A: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C352F: EB 09              jmp         1D1C353A
  1D1C3531: 50                 push        eax
  1D1C3532: 56                 push        esi
  1D1C3533: E8 02 08 00 00     call        1D1C3D3A
  1D1C3538: 33 C0              xor         eax,eax
  1D1C353A: 5F                 pop         edi
  1D1C353B: 5E                 pop         esi
  1D1C353C: C2 08 00           ret         8
  1D1C353F: 55                 push        ebp
  1D1C3540: 8B EC              mov         ebp,esp
  1D1C3542: 53                 push        ebx
  1D1C3543: 56                 push        esi
  1D1C3544: 57                 push        edi
  1D1C3545: 8B F1              mov         esi,ecx
  1D1C3547: E8 18 06 00 00     call        1D1C3B64
  1D1C354C: FF 75 14           push        dword ptr [ebp+14h]
  1D1C354F: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  1D1C3552: 8D 5E 48           lea         ebx,[esi+48h]
  1D1C3555: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C3558: 8D 47 58           lea         eax,[edi+58h]
  1D1C355B: 8B CB              mov         ecx,ebx
  1D1C355D: 50                 push        eax
  1D1C355E: 57                 push        edi
  1D1C355F: FF 75 08           push        dword ptr [ebp+8]
  1D1C3562: E8 70 F9 FF FF     call        1D1C2ED7
  1D1C3567: 56                 push        esi
  1D1C3568: 8B CF              mov         ecx,edi
  1D1C356A: 89 BE E8 00 00 00  mov         dword ptr [esi+000000E8h],edi
  1D1C3570: C7 06 E0 54 1C 1D  mov         dword ptr [esi],1D1C54E0h
  1D1C3576: C7 03 80 54 1C 1D  mov         dword ptr [ebx],1D1C5480h
  1D1C357C: C7 46 54 38 54 1C  mov         dword ptr [esi+54h],1D1C5438h
            1D
  1D1C3583: C7 46 58 20 54 1C  mov         dword ptr [esi+58h],1D1C5420h
            1D
  1D1C358A: E8 8F FD FF FF     call        1D1C331E
  1D1C358F: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  1D1C3592: 5F                 pop         edi
  1D1C3593: 89 01              mov         dword ptr [ecx],eax
  1D1C3595: 8B C6              mov         eax,esi
  1D1C3597: 5E                 pop         esi
  1D1C3598: 5B                 pop         ebx
  1D1C3599: 5D                 pop         ebp
  1D1C359A: C2 10 00           ret         10h
  1D1C359D: 56                 push        esi
  1D1C359E: 8B F1              mov         esi,ecx
  1D1C35A0: E8 18 00 00 00     call        1D1C35BD
  1D1C35A5: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C35AA: 74 0A              je          1D1C35B6
  1D1C35AC: 8D 46 B8           lea         eax,[esi-48h]
  1D1C35AF: 50                 push        eax
  1D1C35B0: E8 DB 0B 00 00     call        1D1C4190
  1D1C35B5: 59                 pop         ecx
  1D1C35B6: 8D 46 B8           lea         eax,[esi-48h]
  1D1C35B9: 5E                 pop         esi
  1D1C35BA: C2 04 00           ret         4
  1D1C35BD: 56                 push        esi
  1D1C35BE: 8B F1              mov         esi,ecx
  1D1C35C0: 57                 push        edi
  1D1C35C1: 8D 7E B8           lea         edi,[esi-48h]
  1D1C35C4: 57                 push        edi
  1D1C35C5: C7 07 E0 54 1C 1D  mov         dword ptr [edi],1D1C54E0h
  1D1C35CB: C7 06 80 54 1C 1D  mov         dword ptr [esi],1D1C5480h
  1D1C35D1: C7 46 0C 38 54 1C  mov         dword ptr [esi+0Ch],1D1C5438h
            1D
  1D1C35D8: C7 46 10 20 54 1C  mov         dword ptr [esi+10h],1D1C5420h
            1D
  1D1C35DF: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  1D1C35E5: E8 C5 FD FF FF     call        1D1C33AF
  1D1C35EA: 8B CF              mov         ecx,edi
  1D1C35EC: F7 D9              neg         ecx
  1D1C35EE: 1B C9              sbb         ecx,ecx
  1D1C35F0: 23 CE              and         ecx,esi
  1D1C35F2: E8 CA F1 FF FF     call        1D1C27C1
  1D1C35F7: 8B CF              mov         ecx,edi
  1D1C35F9: E8 99 05 00 00     call        1D1C3B97
  1D1C35FE: 5F                 pop         edi
  1D1C35FF: 5E                 pop         esi
  1D1C3600: C3                 ret
  1D1C3601: 55                 push        ebp
  1D1C3602: 8B EC              mov         ebp,esp
  1D1C3604: 83 EC 48           sub         esp,48h
  1D1C3607: 56                 push        esi
  1D1C3608: 57                 push        edi
  1D1C3609: 8B F9              mov         edi,ecx
  1D1C360B: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C3611: 83 C6 58           add         esi,58h
  1D1C3614: 56                 push        esi
  1D1C3615: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C361B: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C361E: E8 AD 08 00 00     call        1D1C3ED0
  1D1C3623: 8B 47 B8           mov         eax,dword ptr [edi-48h]
  1D1C3626: 8D 4F B8           lea         ecx,[edi-48h]
  1D1C3629: 8D 55 B8           lea         edx,[ebp-48h]
  1D1C362C: 52                 push        edx
  1D1C362D: FF 50 18           call        dword ptr [eax+18h]
  1D1C3630: FF 75 08           push        dword ptr [ebp+8]
  1D1C3633: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C3636: E8 D2 08 00 00     call        1D1C3F0D
  1D1C363B: 85 C0              test        eax,eax
  1D1C363D: 8D 4D B8           lea         ecx,[ebp-48h]
  1D1C3640: 74 10              je          1D1C3652
  1D1C3642: E8 82 08 00 00     call        1D1C3EC9
  1D1C3647: 56                 push        esi
  1D1C3648: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C364E: 33 C0              xor         eax,eax
  1D1C3650: EB 11              jmp         1D1C3663
  1D1C3652: E8 72 08 00 00     call        1D1C3EC9
  1D1C3657: 56                 push        esi
  1D1C3658: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C365E: B8 05 40 00 80     mov         eax,80004005h
  1D1C3663: 5F                 pop         edi
  1D1C3664: 5E                 pop         esi
  1D1C3665: C9                 leave
  1D1C3666: C2 04 00           ret         4
  1D1C3669: 56                 push        esi
  1D1C366A: 57                 push        edi
  1D1C366B: 8B F9              mov         edi,ecx
  1D1C366D: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C3673: 83 C6 58           add         esi,58h
  1D1C3676: 56                 push        esi
  1D1C3677: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C367D: 83 7C 24 0C 00     cmp         dword ptr [esp+0Ch],0
  1D1C3682: 7D 0E              jge         1D1C3692
  1D1C3684: 56                 push        esi
  1D1C3685: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C368B: B8 57 00 07 80     mov         eax,80070057h
  1D1C3690: EB 28              jmp         1D1C36BA
  1D1C3692: 7E 0E              jle         1D1C36A2
  1D1C3694: 56                 push        esi
  1D1C3695: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C369B: B8 03 01 04 00     mov         eax,40103h
  1D1C36A0: EB 18              jmp         1D1C36BA
  1D1C36A2: 8B 47 B8           mov         eax,dword ptr [edi-48h]
  1D1C36A5: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C36A9: 8D 4F B8           lea         ecx,[edi-48h]
  1D1C36AC: FF 50 18           call        dword ptr [eax+18h]
  1D1C36AF: 56                 push        esi
  1D1C36B0: 8B F8              mov         edi,eax
  1D1C36B2: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C36B8: 8B C7              mov         eax,edi
  1D1C36BA: 5F                 pop         edi
  1D1C36BB: 5E                 pop         esi
  1D1C36BC: C2 08 00           ret         8
  1D1C36BF: 53                 push        ebx
  1D1C36C0: 56                 push        esi
  1D1C36C1: 57                 push        edi
  1D1C36C2: 8B F9              mov         edi,ecx
  1D1C36C4: 8B B7 A0 00 00 00  mov         esi,dword ptr [edi+000000A0h]
  1D1C36CA: 8D 9F A0 00 00 00  lea         ebx,[edi+000000A0h]
  1D1C36D0: 83 C6 58           add         esi,58h
  1D1C36D3: 56                 push        esi
  1D1C36D4: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C36DA: 8B 0B              mov         ecx,dword ptr [ebx]
  1D1C36DC: E8 D9 02 00 00     call        1D1C39BA
  1D1C36E1: 85 C0              test        eax,eax
  1D1C36E3: 74 0C              je          1D1C36F1
  1D1C36E5: 56                 push        esi
  1D1C36E6: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C36EC: 6A 01              push        1
  1D1C36EE: 58                 pop         eax
  1D1C36EF: EB 68              jmp         1D1C3759
  1D1C36F1: 83 7F 18 00        cmp         dword ptr [edi+18h],0
  1D1C36F5: 75 0B              jne         1D1C3702
  1D1C36F7: 56                 push        esi
  1D1C36F8: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C36FE: 33 C0              xor         eax,eax
  1D1C3700: EB 57              jmp         1D1C3759
  1D1C3702: 8B CF              mov         ecx,edi
  1D1C3704: E8 A3 F9 FF FF     call        1D1C30AC
  1D1C3709: 8B D8              mov         ebx,eax
  1D1C370B: 85 DB              test        ebx,ebx
  1D1C370D: 7C 2B              jl          1D1C373A
  1D1C370F: 83 C7 B8           add         edi,0FFFFFFB8h
  1D1C3712: 8B CF              mov         ecx,edi
  1D1C3714: E8 B7 04 00 00     call        1D1C3BD0
  1D1C3719: 85 C0              test        eax,eax
  1D1C371B: 75 0E              jne         1D1C372B
  1D1C371D: 56                 push        esi
  1D1C371E: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3724: B8 05 40 00 80     mov         eax,80004005h
  1D1C3729: EB 2E              jmp         1D1C3759
  1D1C372B: 6A 00              push        0
  1D1C372D: 8B CF              mov         ecx,edi
  1D1C372F: E8 EA 04 00 00     call        1D1C3C1E
  1D1C3734: 8B D8              mov         ebx,eax
  1D1C3736: 85 DB              test        ebx,ebx
  1D1C3738: 7D 0B              jge         1D1C3745
  1D1C373A: 56                 push        esi
  1D1C373B: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3741: 8B C3              mov         eax,ebx
  1D1C3743: EB 14              jmp         1D1C3759
  1D1C3745: 6A 01              push        1
  1D1C3747: 8B CF              mov         ecx,edi
  1D1C3749: E8 D0 04 00 00     call        1D1C3C1E
  1D1C374E: 56                 push        esi
  1D1C374F: 8B F8              mov         edi,eax
  1D1C3751: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3757: 8B C7              mov         eax,edi
  1D1C3759: 5F                 pop         edi
  1D1C375A: 5E                 pop         esi
  1D1C375B: 5B                 pop         ebx
  1D1C375C: C3                 ret
  1D1C375D: 53                 push        ebx
  1D1C375E: 56                 push        esi
  1D1C375F: 8B F1              mov         esi,ecx
  1D1C3761: 57                 push        edi
  1D1C3762: 8B BE A0 00 00 00  mov         edi,dword ptr [esi+000000A0h]
  1D1C3768: 83 C7 58           add         edi,58h
  1D1C376B: 57                 push        edi
  1D1C376C: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3772: 83 7E 18 00        cmp         dword ptr [esi+18h],0
  1D1C3776: 74 46              je          1D1C37BE
  1D1C3778: 8B CE              mov         ecx,esi
  1D1C377A: E8 44 F9 FF FF     call        1D1C30C3
  1D1C377F: 8B D8              mov         ebx,eax
  1D1C3781: 85 DB              test        ebx,ebx
  1D1C3783: 7C 27              jl          1D1C37AC
  1D1C3785: 83 7E CC 00        cmp         dword ptr [esi-34h],0
  1D1C3789: 74 33              je          1D1C37BE
  1D1C378B: 83 C6 B8           add         esi,0FFFFFFB8h
  1D1C378E: 6A 03              push        3
  1D1C3790: 8B CE              mov         ecx,esi
  1D1C3792: E8 87 04 00 00     call        1D1C3C1E
  1D1C3797: 8B D8              mov         ebx,eax
  1D1C3799: 85 DB              test        ebx,ebx
  1D1C379B: 7C 0F              jl          1D1C37AC
  1D1C379D: 6A 04              push        4
  1D1C379F: 8B CE              mov         ecx,esi
  1D1C37A1: E8 78 04 00 00     call        1D1C3C1E
  1D1C37A6: 8B D8              mov         ebx,eax
  1D1C37A8: 85 DB              test        ebx,ebx
  1D1C37AA: 7D 0B              jge         1D1C37B7
  1D1C37AC: 57                 push        edi
  1D1C37AD: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C37B3: 8B C3              mov         eax,ebx
  1D1C37B5: EB 10              jmp         1D1C37C7
  1D1C37B7: 8B CE              mov         ecx,esi
  1D1C37B9: E8 A7 00 00 00     call        1D1C3865
  1D1C37BE: 57                 push        edi
  1D1C37BF: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C37C5: 33 C0              xor         eax,eax
  1D1C37C7: 5F                 pop         edi
  1D1C37C8: 5E                 pop         esi
  1D1C37C9: 5B                 pop         ebx
  1D1C37CA: C3                 ret
  1D1C37CB: 56                 push        esi
  1D1C37CC: 57                 push        edi
  1D1C37CD: 8B F1              mov         esi,ecx
  1D1C37CF: 8B CE              mov         ecx,esi
  1D1C37D1: E8 96 04 00 00     call        1D1C3C6C
  1D1C37D6: 8B F8              mov         edi,eax
  1D1C37D8: 85 FF              test        edi,edi
  1D1C37DA: 74 10              je          1D1C37EC
  1D1C37DC: 68 FF FF 00 80     push        8000FFFFh
  1D1C37E1: 8B CE              mov         ecx,esi
  1D1C37E3: E8 CB 04 00 00     call        1D1C3CB3
  1D1C37E8: 85 FF              test        edi,edi
  1D1C37EA: 75 E3              jne         1D1C37CF
  1D1C37EC: 8B 06              mov         eax,dword ptr [esi]
  1D1C37EE: 8B CE              mov         ecx,esi
  1D1C37F0: FF 50 08           call        dword ptr [eax+8]
  1D1C37F3: 8B F8              mov         edi,eax
  1D1C37F5: 85 FF              test        edi,edi
  1D1C37F7: 7D 14              jge         1D1C380D
  1D1C37F9: 8B 06              mov         eax,dword ptr [esi]
  1D1C37FB: 8B CE              mov         ecx,esi
  1D1C37FD: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C3800: 57                 push        edi
  1D1C3801: 8B CE              mov         ecx,esi
  1D1C3803: E8 AB 04 00 00     call        1D1C3CB3
  1D1C3808: 6A 01              push        1
  1D1C380A: 58                 pop         eax
  1D1C380B: EB 55              jmp         1D1C3862
  1D1C380D: 6A 00              push        0
  1D1C380F: 8B CE              mov         ecx,esi
  1D1C3811: E8 9D 04 00 00     call        1D1C3CB3
  1D1C3816: 8B CE              mov         ecx,esi
  1D1C3818: E8 4F 04 00 00     call        1D1C3C6C
  1D1C381D: 8B F8              mov         edi,eax
  1D1C381F: 48                 dec         eax
  1D1C3820: 74 1B              je          1D1C383D
  1D1C3822: 48                 dec         eax
  1D1C3823: 74 18              je          1D1C383D
  1D1C3825: 48                 dec         eax
  1D1C3826: 74 0A              je          1D1C3832
  1D1C3828: 48                 dec         eax
  1D1C3829: 74 07              je          1D1C3832
  1D1C382B: 68 01 40 00 80     push        80004001h
  1D1C3830: EB 02              jmp         1D1C3834
  1D1C3832: 6A 00              push        0
  1D1C3834: 8B CE              mov         ecx,esi
  1D1C3836: E8 78 04 00 00     call        1D1C3CB3
  1D1C383B: EB 10              jmp         1D1C384D
  1D1C383D: 6A 00              push        0
  1D1C383F: 8B CE              mov         ecx,esi
  1D1C3841: E8 6D 04 00 00     call        1D1C3CB3
  1D1C3846: 8B 06              mov         eax,dword ptr [esi]
  1D1C3848: 8B CE              mov         ecx,esi
  1D1C384A: FF 50 14           call        dword ptr [eax+14h]
  1D1C384D: 83 FF 04           cmp         edi,4
  1D1C3850: 75 C4              jne         1D1C3816
  1D1C3852: 8B 06              mov         eax,dword ptr [esi]
  1D1C3854: 8B CE              mov         ecx,esi
  1D1C3856: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C3859: 33 C9              xor         ecx,ecx
  1D1C385B: 85 C0              test        eax,eax
  1D1C385D: 0F 9C C1           setl        cl
  1D1C3860: 8B C1              mov         eax,ecx
  1D1C3862: 5F                 pop         edi
  1D1C3863: 5E                 pop         esi
  1D1C3864: C3                 ret
  1D1C3865: 56                 push        esi
  1D1C3866: 83 C1 14           add         ecx,14h
  1D1C3869: 6A 00              push        0
  1D1C386B: 51                 push        ecx
  1D1C386C: FF 15 58 50 1C 1D  call        dword ptr ds:[1D1C5058h]    ; KERNEL32.dll!InterlockedExchange
  1D1C3872: 8B F0              mov         esi,eax
  1D1C3874: 85 F6              test        esi,esi
  1D1C3876: 74 10              je          1D1C3888
  1D1C3878: 6A FF              push        0FFFFFFFFh
  1D1C387A: 56                 push        esi
  1D1C387B: FF 15 50 50 1C 1D  call        dword ptr ds:[1D1C5050h]    ; KERNEL32.dll!WaitForSingleObject
  1D1C3881: 56                 push        esi
  1D1C3882: FF 15 4C 50 1C 1D  call        dword ptr ds:[1D1C504Ch]    ; KERNEL32.dll!CloseHandle
  1D1C3888: 5E                 pop         esi
  1D1C3889: C3                 ret
  1D1C388A: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C388E: 33 C0              xor         eax,eax
  1D1C3890: 66 8B 0A           mov         cx,word ptr [edx]
  1D1C3893: 66 85 C9           test        cx,cx
  1D1C3896: 74 1A              je          1D1C38B2
  1D1C3898: 66 83 F9 30        cmp         cx,30h
  1D1C389C: 72 14              jb          1D1C38B2
  1D1C389E: 66 83 F9 39        cmp         cx,39h
  1D1C38A2: 77 0E              ja          1D1C38B2
  1D1C38A4: 0F B7 C9           movzx       ecx,cx
  1D1C38A7: 8D 04 80           lea         eax,[eax+eax*4]
  1D1C38AA: 42                 inc         edx
  1D1C38AB: 42                 inc         edx
  1D1C38AC: 8D 44 41 D0        lea         eax,[ecx+eax*2-30h]
  1D1C38B0: EB DE              jmp         1D1C3890
  1D1C38B2: C2 04 00           ret         4
  1D1C38B5: 55                 push        ebp
  1D1C38B6: 8B EC              mov         ebp,esp
  1D1C38B8: 51                 push        ecx
  1D1C38B9: 51                 push        ecx
  1D1C38BA: 53                 push        ebx
  1D1C38BB: 56                 push        esi
  1D1C38BC: 8B F1              mov         esi,ecx
  1D1C38BE: 57                 push        edi
  1D1C38BF: 8B 06              mov         eax,dword ptr [esi]
  1D1C38C1: FF 50 10           call        dword ptr [eax+10h]
  1D1C38C4: 8D 45 FC           lea         eax,[ebp-4]
  1D1C38C7: 8B CE              mov         ecx,esi
  1D1C38C9: 50                 push        eax
  1D1C38CA: E8 B0 03 00 00     call        1D1C3C7F
  1D1C38CF: 85 C0              test        eax,eax
  1D1C38D1: 75 59              jne         1D1C392C
  1D1C38D3: 8D 7E 48           lea         edi,[esi+48h]
  1D1C38D6: 8B 07              mov         eax,dword ptr [edi]
  1D1C38D8: 33 DB              xor         ebx,ebx
  1D1C38DA: 53                 push        ebx
  1D1C38DB: 53                 push        ebx
  1D1C38DC: 8D 4D F8           lea         ecx,[ebp-8]
  1D1C38DF: 53                 push        ebx
  1D1C38E0: 51                 push        ecx
  1D1C38E1: 8B CF              mov         ecx,edi
  1D1C38E3: FF 50 40           call        dword ptr [eax+40h]
  1D1C38E6: 3B C3              cmp         eax,ebx
  1D1C38E8: 7D 0A              jge         1D1C38F4
  1D1C38EA: 6A 01              push        1
  1D1C38EC: FF 15 5C 50 1C 1D  call        dword ptr ds:[1D1C505Ch]    ; KERNEL32.dll!Sleep
  1D1C38F2: EB 29              jmp         1D1C391D
  1D1C38F4: 8B 06              mov         eax,dword ptr [esi]
  1D1C38F6: FF 75 F8           push        dword ptr [ebp-8]
  1D1C38F9: 8B CE              mov         ecx,esi
  1D1C38FB: FF 50 04           call        dword ptr [eax+4]
  1D1C38FE: 8B D8              mov         ebx,eax
  1D1C3900: 85 DB              test        ebx,ebx
  1D1C3902: 75 55              jne         1D1C3959
  1D1C3904: 8B 07              mov         eax,dword ptr [edi]
  1D1C3906: FF 75 F8           push        dword ptr [ebp-8]
  1D1C3909: 8B CF              mov         ecx,edi
  1D1C390B: FF 50 44           call        dword ptr [eax+44h]
  1D1C390E: 8B D8              mov         ebx,eax
  1D1C3910: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  1D1C3913: 50                 push        eax
  1D1C3914: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3916: FF 51 08           call        dword ptr [ecx+8]
  1D1C3919: 85 DB              test        ebx,ebx
  1D1C391B: 75 53              jne         1D1C3970
  1D1C391D: 8D 45 FC           lea         eax,[ebp-4]
  1D1C3920: 8B CE              mov         ecx,esi
  1D1C3922: 50                 push        eax
  1D1C3923: E8 57 03 00 00     call        1D1C3C7F
  1D1C3928: 85 C0              test        eax,eax
  1D1C392A: 74 AA              je          1D1C38D6
  1D1C392C: 83 7D FC 02        cmp         dword ptr [ebp-4],2
  1D1C3930: 74 13              je          1D1C3945
  1D1C3932: 83 7D FC 01        cmp         dword ptr [ebp-4],1
  1D1C3936: 74 0D              je          1D1C3945
  1D1C3938: 83 7D FC 03        cmp         dword ptr [ebp-4],3
  1D1C393C: 74 56              je          1D1C3994
  1D1C393E: 68 FF FF 00 80     push        8000FFFFh
  1D1C3943: EB 02              jmp         1D1C3947
  1D1C3945: 6A 00              push        0
  1D1C3947: 8B CE              mov         ecx,esi
  1D1C3949: E8 65 03 00 00     call        1D1C3CB3
  1D1C394E: 83 7D FC 03        cmp         dword ptr [ebp-4],3
  1D1C3952: 74 40              je          1D1C3994
  1D1C3954: E9 6B FF FF FF     jmp         1D1C38C4
  1D1C3959: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  1D1C395C: 83 FB 01           cmp         ebx,1
  1D1C395F: 50                 push        eax
  1D1C3960: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3962: 75 10              jne         1D1C3974
  1D1C3964: FF 51 08           call        dword ptr [ecx+8]
  1D1C3967: 8B 46 48           mov         eax,dword ptr [esi+48h]
  1D1C396A: 8D 4E 48           lea         ecx,[esi+48h]
  1D1C396D: FF 50 4C           call        dword ptr [eax+4Ch]
  1D1C3970: 33 C0              xor         eax,eax
  1D1C3972: EB 23              jmp         1D1C3997
  1D1C3974: FF 51 08           call        dword ptr [ecx+8]
  1D1C3977: 8B 46 48           mov         eax,dword ptr [esi+48h]
  1D1C397A: 8D 4E 48           lea         ecx,[esi+48h]
  1D1C397D: FF 50 4C           call        dword ptr [eax+4Ch]
  1D1C3980: 8B 8E E8 00 00 00  mov         ecx,dword ptr [esi+000000E8h]
  1D1C3986: 6A 00              push        0
  1D1C3988: 53                 push        ebx
  1D1C3989: 6A 03              push        3
  1D1C398B: E8 E4 E6 FF FF     call        1D1C2074
  1D1C3990: 8B C3              mov         eax,ebx
  1D1C3992: EB 03              jmp         1D1C3997
  1D1C3994: 6A 01              push        1
  1D1C3996: 58                 pop         eax
  1D1C3997: 5F                 pop         edi
  1D1C3998: 5E                 pop         esi
  1D1C3999: 5B                 pop         ebx
  1D1C399A: C9                 leave
  1D1C399B: C3                 ret
  1D1C399C: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C39A1: E9 42 00 00 00     jmp         1D1C39E8
  1D1C39A6: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C39AB: E9 4F 00 00 00     jmp         1D1C39FF
  1D1C39B0: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C39B5: E9 55 00 00 00     jmp         1D1C3A0F
  1D1C39BA: 56                 push        esi
  1D1C39BB: 8B F1              mov         esi,ecx
  1D1C39BD: 57                 push        edi
  1D1C39BE: 8B 7E 38           mov         edi,dword ptr [esi+38h]
  1D1C39C1: 57                 push        edi
  1D1C39C2: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C39C8: 8B 76 14           mov         esi,dword ptr [esi+14h]
  1D1C39CB: 83 FE 01           cmp         esi,1
  1D1C39CE: 74 09              je          1D1C39D9
  1D1C39D0: 83 FE 02           cmp         esi,2
  1D1C39D3: 74 04              je          1D1C39D9
  1D1C39D5: 33 F6              xor         esi,esi
  1D1C39D7: EB 03              jmp         1D1C39DC
  1D1C39D9: 6A 01              push        1
  1D1C39DB: 5E                 pop         esi
  1D1C39DC: 57                 push        edi
  1D1C39DD: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C39E3: 8B C6              mov         eax,esi
  1D1C39E5: 5F                 pop         edi
  1D1C39E6: 5E                 pop         esi
  1D1C39E7: C3                 ret
  1D1C39E8: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C39EC: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C39F0: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C39F3: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C39F7: 8B 08              mov         ecx,dword ptr [eax]
  1D1C39F9: 50                 push        eax
  1D1C39FA: FF 11              call        dword ptr [ecx]
  1D1C39FC: C2 0C 00           ret         0Ch
  1D1C39FF: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3A03: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C3A06: 50                 push        eax
  1D1C3A07: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3A09: FF 51 04           call        dword ptr [ecx+4]
  1D1C3A0C: C2 04 00           ret         4
  1D1C3A0F: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3A13: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C3A16: 50                 push        eax
  1D1C3A17: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3A19: FF 51 08           call        dword ptr [ecx+8]
  1D1C3A1C: C2 04 00           ret         4
  1D1C3A1F: 56                 push        esi
  1D1C3A20: 8B F1              mov         esi,ecx
  1D1C3A22: 68 C4 60 1C 1D     push        1D1C60C4h
  1D1C3A27: FF 15 54 50 1C 1D  call        dword ptr ds:[1D1C5054h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C3A2D: 8B C6              mov         eax,esi
  1D1C3A2F: 5E                 pop         esi
  1D1C3A30: C2 04 00           ret         4
  1D1C3A33: 68 C4 60 1C 1D     push        1D1C60C4h
  1D1C3A38: FF 15 48 50 1C 1D  call        dword ptr ds:[1D1C5048h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C3A3E: 85 C0              test        eax,eax
  1D1C3A40: 75 17              jne         1D1C3A59
  1D1C3A42: A1 C0 60 1C 1D     mov         eax,dword ptr ds:[1D1C60C0h]
  1D1C3A47: 85 C0              test        eax,eax
  1D1C3A49: 74 0E              je          1D1C3A59
  1D1C3A4B: 50                 push        eax
  1D1C3A4C: FF 15 60 50 1C 1D  call        dword ptr ds:[1D1C5060h]    ; KERNEL32.dll!FreeLibrary
  1D1C3A52: 83 25 C0 60 1C 1D  and         dword ptr ds:[1D1C60C0h],0
            00
  1D1C3A59: C3                 ret
  1D1C3A5A: 56                 push        esi
  1D1C3A5B: 8B F1              mov         esi,ecx
  1D1C3A5D: 57                 push        edi
  1D1C3A5E: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C3A62: 8D 7E 04           lea         edi,[esi+4]
  1D1C3A65: 8B CF              mov         ecx,edi
  1D1C3A67: E8 B3 FF FF FF     call        1D1C3A1F
  1D1C3A6C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C3A70: 85 C0              test        eax,eax
  1D1C3A72: 75 02              jne         1D1C3A76
  1D1C3A74: 8B C6              mov         eax,esi
  1D1C3A76: 89 07              mov         dword ptr [edi],eax
  1D1C3A78: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  1D1C3A7F: 8B C6              mov         eax,esi
  1D1C3A81: 5F                 pop         edi
  1D1C3A82: 5E                 pop         esi
  1D1C3A83: C2 08 00           ret         8
  1D1C3A86: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C3A8A: 56                 push        esi
  1D1C3A8B: 85 C0              test        eax,eax
  1D1C3A8D: 57                 push        edi
  1D1C3A8E: 75 07              jne         1D1C3A97
  1D1C3A90: B8 03 40 00 80     mov         eax,80004003h
  1D1C3A95: EB 28              jmp         1D1C3ABF
  1D1C3A97: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C3A9B: 6A 10              push        10h
  1D1C3A9D: 59                 pop         ecx
  1D1C3A9E: BF A8 56 1C 1D     mov         edi,1D1C56A8h
  1D1C3AA3: 33 D2              xor         edx,edx
  1D1C3AA5: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3AA7: 75 0E              jne         1D1C3AB7
  1D1C3AA9: 50                 push        eax
  1D1C3AAA: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C3AAE: E8 69 00 00 00     call        1D1C3B1C
  1D1C3AB3: 33 C0              xor         eax,eax
  1D1C3AB5: EB 08              jmp         1D1C3ABF
  1D1C3AB7: 83 20 00           and         dword ptr [eax],0
  1D1C3ABA: B8 02 40 00 80     mov         eax,80004002h
  1D1C3ABF: 5F                 pop         edi
  1D1C3AC0: 5E                 pop         esi
  1D1C3AC1: C2 0C 00           ret         0Ch
  1D1C3AC4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3AC8: 56                 push        esi
  1D1C3AC9: 8D 70 08           lea         esi,[eax+8]
  1D1C3ACC: 56                 push        esi
  1D1C3ACD: FF 15 54 50 1C 1D  call        dword ptr ds:[1D1C5054h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C3AD3: 8B 36              mov         esi,dword ptr [esi]
  1D1C3AD5: 6A 01              push        1
  1D1C3AD7: 58                 pop         eax
  1D1C3AD8: 3B F0              cmp         esi,eax
  1D1C3ADA: 76 02              jbe         1D1C3ADE
  1D1C3ADC: 8B C6              mov         eax,esi
  1D1C3ADE: 5E                 pop         esi
  1D1C3ADF: C2 04 00           ret         4
  1D1C3AE2: 56                 push        esi
  1D1C3AE3: 57                 push        edi
  1D1C3AE4: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C3AE8: 8D 77 08           lea         esi,[edi+8]
  1D1C3AEB: 56                 push        esi
  1D1C3AEC: FF 15 48 50 1C 1D  call        dword ptr ds:[1D1C5048h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C3AF2: 85 C0              test        eax,eax
  1D1C3AF4: 75 16              jne         1D1C3B0C
  1D1C3AF6: 8B 06              mov         eax,dword ptr [esi]
  1D1C3AF8: 40                 inc         eax
  1D1C3AF9: 85 FF              test        edi,edi
  1D1C3AFB: 89 06              mov         dword ptr [esi],eax
  1D1C3AFD: 74 09              je          1D1C3B08
  1D1C3AFF: 8B 07              mov         eax,dword ptr [edi]
  1D1C3B01: 6A 01              push        1
  1D1C3B03: 8B CF              mov         ecx,edi
  1D1C3B05: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C3B08: 33 C0              xor         eax,eax
  1D1C3B0A: EB 0B              jmp         1D1C3B17
  1D1C3B0C: 8B 36              mov         esi,dword ptr [esi]
  1D1C3B0E: 6A 01              push        1
  1D1C3B10: 58                 pop         eax
  1D1C3B11: 3B F0              cmp         esi,eax
  1D1C3B13: 76 02              jbe         1D1C3B17
  1D1C3B15: 8B C6              mov         eax,esi
  1D1C3B17: 5F                 pop         edi
  1D1C3B18: 5E                 pop         esi
  1D1C3B19: C2 04 00           ret         4
  1D1C3B1C: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C3B20: 85 C9              test        ecx,ecx
  1D1C3B22: 75 07              jne         1D1C3B2B
  1D1C3B24: B8 03 40 00 80     mov         eax,80004003h
  1D1C3B29: EB 0E              jmp         1D1C3B39
  1D1C3B2B: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3B2F: 89 01              mov         dword ptr [ecx],eax
  1D1C3B31: 50                 push        eax
  1D1C3B32: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3B34: FF 51 04           call        dword ptr [ecx+4]
  1D1C3B37: 33 C0              xor         eax,eax
  1D1C3B39: C2 08 00           ret         8
  1D1C3B3C: 33 C0              xor         eax,eax
  1D1C3B3E: 56                 push        esi
  1D1C3B3F: 50                 push        eax
  1D1C3B40: 50                 push        eax
  1D1C3B41: FF 74 24 10        push        dword ptr [esp+10h]
  1D1C3B45: 8B F1              mov         esi,ecx
  1D1C3B47: 50                 push        eax
  1D1C3B48: FF 15 64 50 1C 1D  call        dword ptr ds:[1D1C5064h]    ; KERNEL32.dll!CreateEventA
  1D1C3B4E: 89 06              mov         dword ptr [esi],eax
  1D1C3B50: 8B C6              mov         eax,esi
  1D1C3B52: 5E                 pop         esi
  1D1C3B53: C2 04 00           ret         4
  1D1C3B56: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3B58: 85 C0              test        eax,eax
  1D1C3B5A: 74 07              je          1D1C3B63
  1D1C3B5C: 50                 push        eax
  1D1C3B5D: FF 15 4C 50 1C 1D  call        dword ptr ds:[1D1C504Ch]    ; KERNEL32.dll!CloseHandle
  1D1C3B63: C3                 ret
  1D1C3B64: 56                 push        esi
  1D1C3B65: 8B F1              mov         esi,ecx
  1D1C3B67: 57                 push        edi
  1D1C3B68: 6A 01              push        1
  1D1C3B6A: 8D 4E 04           lea         ecx,[esi+4]
  1D1C3B6D: E8 CA FF FF FF     call        1D1C3B3C
  1D1C3B72: 6A 00              push        0
  1D1C3B74: 8D 4E 08           lea         ecx,[esi+8]
  1D1C3B77: E8 C0 FF FF FF     call        1D1C3B3C
  1D1C3B7C: 8B 3D 20 50 1C 1D  mov         edi,dword ptr ds:[1D1C5020h]    ; KERNEL32.dll!InitializeCriticalSection
  1D1C3B82: 8D 46 18           lea         eax,[esi+18h]
  1D1C3B85: 50                 push        eax
  1D1C3B86: FF D7              call        edi
  1D1C3B88: 8D 46 30           lea         eax,[esi+30h]
  1D1C3B8B: 50                 push        eax
  1D1C3B8C: FF D7              call        edi
  1D1C3B8E: 83 66 14 00        and         dword ptr [esi+14h],0
  1D1C3B92: 8B C6              mov         eax,esi
  1D1C3B94: 5F                 pop         edi
  1D1C3B95: 5E                 pop         esi
  1D1C3B96: C3                 ret
  1D1C3B97: 56                 push        esi
  1D1C3B98: 57                 push        edi
  1D1C3B99: 8B F1              mov         esi,ecx
  1D1C3B9B: E8 C5 FC FF FF     call        1D1C3865
  1D1C3BA0: 8B 3D 24 50 1C 1D  mov         edi,dword ptr ds:[1D1C5024h]    ; KERNEL32.dll!DeleteCriticalSection
  1D1C3BA6: 8D 46 30           lea         eax,[esi+30h]
  1D1C3BA9: 50                 push        eax
  1D1C3BAA: FF D7              call        edi
  1D1C3BAC: 8D 46 18           lea         eax,[esi+18h]
  1D1C3BAF: 50                 push        eax
  1D1C3BB0: FF D7              call        edi
  1D1C3BB2: 8D 4E 08           lea         ecx,[esi+8]
  1D1C3BB5: E8 9C FF FF FF     call        1D1C3B56
  1D1C3BBA: 8D 4E 04           lea         ecx,[esi+4]
  1D1C3BBD: E8 94 FF FF FF     call        1D1C3B56
  1D1C3BC2: 5F                 pop         edi
  1D1C3BC3: 5E                 pop         esi
  1D1C3BC4: C3                 ret
  1D1C3BC5: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3BC9: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3BCB: FF 10              call        dword ptr [eax]
  1D1C3BCD: C2 04 00           ret         4
  1D1C3BD0: 51                 push        ecx
  1D1C3BD1: 56                 push        esi
  1D1C3BD2: 8B F1              mov         esi,ecx
  1D1C3BD4: 57                 push        edi
  1D1C3BD5: 8D 7E 18           lea         edi,[esi+18h]
  1D1C3BD8: 57                 push        edi
  1D1C3BD9: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3BDF: 83 7E 14 00        cmp         dword ptr [esi+14h],0
  1D1C3BE3: 74 03              je          1D1C3BE8
  1D1C3BE5: 57                 push        edi
  1D1C3BE6: EB 1F              jmp         1D1C3C07
  1D1C3BE8: 8D 44 24 08        lea         eax,[esp+8]
  1D1C3BEC: 50                 push        eax
  1D1C3BED: 6A 00              push        0
  1D1C3BEF: 56                 push        esi
  1D1C3BF0: 68 C5 3B 1C 1D     push        1D1C3BC5h
  1D1C3BF5: 6A 00              push        0
  1D1C3BF7: 6A 00              push        0
  1D1C3BF9: FF 15 68 50 1C 1D  call        dword ptr ds:[1D1C5068h]    ; KERNEL32.dll!CreateThread
  1D1C3BFF: 85 C0              test        eax,eax
  1D1C3C01: 89 46 14           mov         dword ptr [esi+14h],eax
  1D1C3C04: 57                 push        edi
  1D1C3C05: 75 0A              jne         1D1C3C11
  1D1C3C07: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3C0D: 33 C0              xor         eax,eax
  1D1C3C0F: EB 09              jmp         1D1C3C1A
  1D1C3C11: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3C17: 6A 01              push        1
  1D1C3C19: 58                 pop         eax
  1D1C3C1A: 5F                 pop         edi
  1D1C3C1B: 5E                 pop         esi
  1D1C3C1C: 59                 pop         ecx
  1D1C3C1D: C3                 ret
  1D1C3C1E: 56                 push        esi
  1D1C3C1F: 8B F1              mov         esi,ecx
  1D1C3C21: 57                 push        edi
  1D1C3C22: 8D 7E 18           lea         edi,[esi+18h]
  1D1C3C25: 57                 push        edi
  1D1C3C26: FF 15 2C 50 1C 1D  call        dword ptr ds:[1D1C502Ch]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3C2C: 83 7E 14 00        cmp         dword ptr [esi+14h],0
  1D1C3C30: 75 0E              jne         1D1C3C40
  1D1C3C32: 57                 push        edi
  1D1C3C33: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3C39: B8 05 40 00 80     mov         eax,80004005h
  1D1C3C3E: EB 27              jmp         1D1C3C67
  1D1C3C40: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C3C44: FF 76 04           push        dword ptr [esi+4]
  1D1C3C47: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C3C4A: FF 15 6C 50 1C 1D  call        dword ptr ds:[1D1C506Ch]    ; KERNEL32.dll!SetEvent
  1D1C3C50: 6A FF              push        0FFFFFFFFh
  1D1C3C52: FF 76 08           push        dword ptr [esi+8]
  1D1C3C55: FF 15 50 50 1C 1D  call        dword ptr ds:[1D1C5050h]    ; KERNEL32.dll!WaitForSingleObject
  1D1C3C5B: 8B 76 10           mov         esi,dword ptr [esi+10h]
  1D1C3C5E: 57                 push        edi
  1D1C3C5F: FF 15 28 50 1C 1D  call        dword ptr ds:[1D1C5028h]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3C65: 8B C6              mov         eax,esi
  1D1C3C67: 5F                 pop         edi
  1D1C3C68: 5E                 pop         esi
  1D1C3C69: C2 04 00           ret         4
  1D1C3C6C: 56                 push        esi
  1D1C3C6D: 8B F1              mov         esi,ecx
  1D1C3C6F: 6A FF              push        0FFFFFFFFh
  1D1C3C71: FF 76 04           push        dword ptr [esi+4]
  1D1C3C74: FF 15 50 50 1C 1D  call        dword ptr ds:[1D1C5050h]    ; KERNEL32.dll!WaitForSingleObject
  1D1C3C7A: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C3C7D: 5E                 pop         esi
  1D1C3C7E: C3                 ret
  1D1C3C7F: 55                 push        ebp
  1D1C3C80: 8B EC              mov         ebp,esp
  1D1C3C82: 51                 push        ecx
  1D1C3C83: 56                 push        esi
  1D1C3C84: 8B F1              mov         esi,ecx
  1D1C3C86: 6A 00              push        0
  1D1C3C88: FF 76 04           push        dword ptr [esi+4]
  1D1C3C8B: FF 15 50 50 1C 1D  call        dword ptr ds:[1D1C5050h]    ; KERNEL32.dll!WaitForSingleObject
  1D1C3C91: F7 D8              neg         eax
  1D1C3C93: 1B C0              sbb         eax,eax
  1D1C3C95: 40                 inc         eax
  1D1C3C96: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C3C99: 75 04              jne         1D1C3C9F
  1D1C3C9B: 33 C0              xor         eax,eax
  1D1C3C9D: EB 0F              jmp         1D1C3CAE
  1D1C3C9F: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C3CA2: 85 C0              test        eax,eax
  1D1C3CA4: 74 05              je          1D1C3CAB
  1D1C3CA6: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C3CA9: 89 08              mov         dword ptr [eax],ecx
  1D1C3CAB: 6A 01              push        1
  1D1C3CAD: 58                 pop         eax
  1D1C3CAE: 5E                 pop         esi
  1D1C3CAF: C9                 leave
  1D1C3CB0: C2 04 00           ret         4
  1D1C3CB3: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3CB7: 56                 push        esi
  1D1C3CB8: 8B F1              mov         esi,ecx
  1D1C3CBA: FF 76 04           push        dword ptr [esi+4]
  1D1C3CBD: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C3CC0: FF 15 70 50 1C 1D  call        dword ptr ds:[1D1C5070h]    ; KERNEL32.dll!ResetEvent
  1D1C3CC6: FF 76 08           push        dword ptr [esi+8]
  1D1C3CC9: FF 15 6C 50 1C 1D  call        dword ptr ds:[1D1C506Ch]    ; KERNEL32.dll!SetEvent
  1D1C3CCF: 5E                 pop         esi
  1D1C3CD0: C2 04 00           ret         4
  1D1C3CD3: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3CD7: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1D1C3CDB: 56                 push        esi
  1D1C3CDC: 8B C1              mov         eax,ecx
  1D1C3CDE: 66 8B 32           mov         si,word ptr [edx]
  1D1C3CE1: 66 89 31           mov         word ptr [ecx],si
  1D1C3CE4: 41                 inc         ecx
  1D1C3CE5: 41                 inc         ecx
  1D1C3CE6: 42                 inc         edx
  1D1C3CE7: 42                 inc         edx
  1D1C3CE8: 66 85 F6           test        si,si
  1D1C3CEB: 75 F1              jne         1D1C3CDE
  1D1C3CED: 5E                 pop         esi
  1D1C3CEE: C2 08 00           ret         8
  1D1C3CF1: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C3CF5: 56                 push        esi
  1D1C3CF6: 57                 push        edi
  1D1C3CF7: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C3CFB: 85 FF              test        edi,edi
  1D1C3CFD: 8B C2              mov         eax,edx
  1D1C3CFF: 74 20              je          1D1C3D21
  1D1C3D01: 4F                 dec         edi
  1D1C3D02: 74 16              je          1D1C3D1A
  1D1C3D04: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C3D08: 66 8B 0E           mov         cx,word ptr [esi]
  1D1C3D0B: 66 89 0A           mov         word ptr [edx],cx
  1D1C3D0E: 42                 inc         edx
  1D1C3D0F: 42                 inc         edx
  1D1C3D10: 46                 inc         esi
  1D1C3D11: 46                 inc         esi
  1D1C3D12: 66 85 C9           test        cx,cx
  1D1C3D15: 74 03              je          1D1C3D1A
  1D1C3D17: 4F                 dec         edi
  1D1C3D18: 75 EE              jne         1D1C3D08
  1D1C3D1A: 85 FF              test        edi,edi
  1D1C3D1C: 75 03              jne         1D1C3D21
  1D1C3D1E: 66 21 3A           and         word ptr [edx],di
  1D1C3D21: 5F                 pop         edi
  1D1C3D22: 5E                 pop         esi
  1D1C3D23: C2 0C 00           ret         0Ch
  1D1C3D26: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3D2A: 33 C0              xor         eax,eax
  1D1C3D2C: 66 83 39 00        cmp         word ptr [ecx],0
  1D1C3D30: 74 05              je          1D1C3D37
  1D1C3D32: 40                 inc         eax
  1D1C3D33: 41                 inc         ecx
  1D1C3D34: 41                 inc         ecx
  1D1C3D35: EB F5              jmp         1D1C3D2C
  1D1C3D37: C2 04 00           ret         4
  1D1C3D3A: 55                 push        ebp
  1D1C3D3B: 8B EC              mov         ebp,esp
  1D1C3D3D: 83 EC 20           sub         esp,20h
  1D1C3D40: FF 75 08           push        dword ptr [ebp+8]
  1D1C3D43: 8D 45 E0           lea         eax,[ebp-20h]
  1D1C3D46: 68 D0 55 1C 1D     push        1D1C55D0h    ; "%d"
  1D1C3D4B: 50                 push        eax
  1D1C3D4C: FF 15 88 50 1C 1D  call        dword ptr ds:[1D1C5088h]    ; USER32.dll!wsprintfA
  1D1C3D52: 83 C4 0C           add         esp,0Ch
  1D1C3D55: 8D 45 E0           lea         eax,[ebp-20h]
  1D1C3D58: 6A 20              push        20h
  1D1C3D5A: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C3D5D: 6A FF              push        0FFFFFFFFh
  1D1C3D5F: 50                 push        eax
  1D1C3D60: 6A 00              push        0
  1D1C3D62: 6A 00              push        0
  1D1C3D64: FF 15 38 50 1C 1D  call        dword ptr ds:[1D1C5038h]    ; KERNEL32.dll!MultiByteToWideChar
  1D1C3D6A: C9                 leave
  1D1C3D6B: C2 08 00           ret         8
  1D1C3D6E: 8B C1              mov         eax,ecx
  1D1C3D70: 33 C9              xor         ecx,ecx
  1D1C3D72: 89 08              mov         dword ptr [eax],ecx
  1D1C3D74: 89 48 04           mov         dword ptr [eax+4],ecx
  1D1C3D77: 89 48 08           mov         dword ptr [eax+8],ecx
  1D1C3D7A: C7 40 0C 0A 00 00  mov         dword ptr [eax+0Ch],0Ah
            00
  1D1C3D81: 89 48 10           mov         dword ptr [eax+10h],ecx
  1D1C3D84: 89 48 14           mov         dword ptr [eax+14h],ecx
  1D1C3D87: C2 04 00           ret         4
  1D1C3D8A: 56                 push        esi
  1D1C3D8B: 8B F1              mov         esi,ecx
  1D1C3D8D: E8 0A 00 00 00     call        1D1C3D9C
  1D1C3D92: 8D 4E 0C           lea         ecx,[esi+0Ch]
  1D1C3D95: E8 06 01 00 00     call        1D1C3EA0
  1D1C3D9A: 5E                 pop         esi
  1D1C3D9B: C3                 ret
  1D1C3D9C: 56                 push        esi
  1D1C3D9D: 57                 push        edi
  1D1C3D9E: 8B F9              mov         edi,ecx
  1D1C3DA0: 8B 37              mov         esi,dword ptr [edi]
  1D1C3DA2: 85 F6              test        esi,esi
  1D1C3DA4: 74 0E              je          1D1C3DB4
  1D1C3DA6: 8B C6              mov         eax,esi
  1D1C3DA8: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C3DAB: 50                 push        eax
  1D1C3DAC: E8 DF 03 00 00     call        1D1C4190
  1D1C3DB1: 59                 pop         ecx
  1D1C3DB2: EB EE              jmp         1D1C3DA2
  1D1C3DB4: 83 67 08 00        and         dword ptr [edi+8],0
  1D1C3DB8: 83 67 04 00        and         dword ptr [edi+4],0
  1D1C3DBC: 83 27 00           and         dword ptr [edi],0
  1D1C3DBF: 5F                 pop         edi
  1D1C3DC0: 5E                 pop         esi
  1D1C3DC1: C3                 ret
  1D1C3DC2: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3DC4: C3                 ret
  1D1C3DC5: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3DC9: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3DCB: 85 C0              test        eax,eax
  1D1C3DCD: 74 08              je          1D1C3DD7
  1D1C3DCF: 8B 50 04           mov         edx,dword ptr [eax+4]
  1D1C3DD2: 89 11              mov         dword ptr [ecx],edx
  1D1C3DD4: 8B 40 08           mov         eax,dword ptr [eax+8]
  1D1C3DD7: C2 04 00           ret         4
  1D1C3DDA: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3DDE: 85 C0              test        eax,eax
  1D1C3DE0: 74 03              je          1D1C3DE5
  1D1C3DE2: 8B 40 08           mov         eax,dword ptr [eax+8]
  1D1C3DE5: C2 04 00           ret         4
  1D1C3DE8: 56                 push        esi
  1D1C3DE9: 57                 push        edi
  1D1C3DEA: 8B F9              mov         edi,ecx
  1D1C3DEC: E8 D1 FF FF FF     call        1D1C3DC2
  1D1C3DF1: 8B F0              mov         esi,eax
  1D1C3DF3: 85 F6              test        esi,esi
  1D1C3DF5: 74 1F              je          1D1C3E16
  1D1C3DF7: 56                 push        esi
  1D1C3DF8: 8B CF              mov         ecx,edi
  1D1C3DFA: E8 DB FF FF FF     call        1D1C3DDA
  1D1C3DFF: 3B 44 24 0C        cmp         eax,dword ptr [esp+0Ch]
  1D1C3E03: 74 0D              je          1D1C3E12
  1D1C3E05: 85 F6              test        esi,esi
  1D1C3E07: 75 04              jne         1D1C3E0D
  1D1C3E09: 8B 37              mov         esi,dword ptr [edi]
  1D1C3E0B: EB E6              jmp         1D1C3DF3
  1D1C3E0D: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C3E10: EB E1              jmp         1D1C3DF3
  1D1C3E12: 8B C6              mov         eax,esi
  1D1C3E14: EB 02              jmp         1D1C3E18
  1D1C3E16: 33 C0              xor         eax,eax
  1D1C3E18: 5F                 pop         edi
  1D1C3E19: 5E                 pop         esi
  1D1C3E1A: C2 04 00           ret         4
  1D1C3E1D: 56                 push        esi
  1D1C3E1E: 8B F1              mov         esi,ecx
  1D1C3E20: 8D 4E 0C           lea         ecx,[esi+0Ch]
  1D1C3E23: E8 90 00 00 00     call        1D1C3EB8
  1D1C3E28: 85 C0              test        eax,eax
  1D1C3E2A: 75 0C              jne         1D1C3E38
  1D1C3E2C: 6A 0C              push        0Ch
  1D1C3E2E: E8 57 03 00 00     call        1D1C418A
  1D1C3E33: 85 C0              test        eax,eax
  1D1C3E35: 59                 pop         ecx
  1D1C3E36: 74 24              je          1D1C3E5C
  1D1C3E38: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C3E3C: 89 48 08           mov         dword ptr [eax+8],ecx
  1D1C3E3F: 83 60 04 00        and         dword ptr [eax+4],0
  1D1C3E43: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C3E46: 89 08              mov         dword ptr [eax],ecx
  1D1C3E48: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C3E4B: 85 C9              test        ecx,ecx
  1D1C3E4D: 75 04              jne         1D1C3E53
  1D1C3E4F: 89 06              mov         dword ptr [esi],eax
  1D1C3E51: EB 03              jmp         1D1C3E56
  1D1C3E53: 89 41 04           mov         dword ptr [ecx+4],eax
  1D1C3E56: FF 46 08           inc         dword ptr [esi+8]
  1D1C3E59: 89 46 04           mov         dword ptr [esi+4],eax
  1D1C3E5C: 5E                 pop         esi
  1D1C3E5D: C2 04 00           ret         4
  1D1C3E60: 55                 push        ebp
  1D1C3E61: 8B EC              mov         ebp,esp
  1D1C3E63: 51                 push        ecx
  1D1C3E64: 56                 push        esi
  1D1C3E65: 8B F1              mov         esi,ecx
  1D1C3E67: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1D1C3E6A: E8 53 FF FF FF     call        1D1C3DC2
  1D1C3E6F: 85 C0              test        eax,eax
  1D1C3E71: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C3E74: 74 1E              je          1D1C3E94
  1D1C3E76: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  1D1C3E79: 8D 45 FC           lea         eax,[ebp-4]
  1D1C3E7C: 50                 push        eax
  1D1C3E7D: E8 43 FF FF FF     call        1D1C3DC5
  1D1C3E82: 50                 push        eax
  1D1C3E83: 8B CE              mov         ecx,esi
  1D1C3E85: E8 93 FF FF FF     call        1D1C3E1D
  1D1C3E8A: 85 C0              test        eax,eax
  1D1C3E8C: 74 0E              je          1D1C3E9C
  1D1C3E8E: 83 7D FC 00        cmp         dword ptr [ebp-4],0
  1D1C3E92: 75 E2              jne         1D1C3E76
  1D1C3E94: 6A 01              push        1
  1D1C3E96: 58                 pop         eax
  1D1C3E97: 5E                 pop         esi
  1D1C3E98: C9                 leave
  1D1C3E99: C2 04 00           ret         4
  1D1C3E9C: 33 C0              xor         eax,eax
  1D1C3E9E: EB F7              jmp         1D1C3E97
  1D1C3EA0: 56                 push        esi
  1D1C3EA1: 8B 71 08           mov         esi,dword ptr [ecx+8]
  1D1C3EA4: 85 F6              test        esi,esi
  1D1C3EA6: 74 0E              je          1D1C3EB6
  1D1C3EA8: 8B C6              mov         eax,esi
  1D1C3EAA: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C3EAD: 50                 push        eax
  1D1C3EAE: E8 DD 02 00 00     call        1D1C4190
  1D1C3EB3: 59                 pop         ecx
  1D1C3EB4: EB EE              jmp         1D1C3EA4
  1D1C3EB6: 5E                 pop         esi
  1D1C3EB7: C3                 ret
  1D1C3EB8: 8B 41 08           mov         eax,dword ptr [ecx+8]
  1D1C3EBB: 85 C0              test        eax,eax
  1D1C3EBD: 74 09              je          1D1C3EC8
  1D1C3EBF: 8B 50 04           mov         edx,dword ptr [eax+4]
  1D1C3EC2: FF 49 04           dec         dword ptr [ecx+4]
  1D1C3EC5: 89 51 08           mov         dword ptr [ecx+8],edx
  1D1C3EC8: C3                 ret
  1D1C3EC9: 51                 push        ecx
  1D1C3ECA: E8 D9 01 00 00     call        1D1C40A8
  1D1C3ECF: C3                 ret
  1D1C3ED0: 56                 push        esi
  1D1C3ED1: 8B F1              mov         esi,ecx
  1D1C3ED3: E8 8E 00 00 00     call        1D1C3F66
  1D1C3ED8: 8B C6              mov         eax,esi
  1D1C3EDA: 5E                 pop         esi
  1D1C3EDB: C3                 ret
  1D1C3EDC: 56                 push        esi
  1D1C3EDD: 8B F1              mov         esi,ecx
  1D1C3EDF: 39 74 24 08        cmp         dword ptr [esp+8],esi
  1D1C3EE3: 74 10              je          1D1C3EF5
  1D1C3EE5: 56                 push        esi
  1D1C3EE6: E8 BD 01 00 00     call        1D1C40A8
  1D1C3EEB: FF 74 24 08        push        dword ptr [esp+8]
  1D1C3EEF: 56                 push        esi
  1D1C3EF0: E8 58 01 00 00     call        1D1C404D
  1D1C3EF5: 8B C6              mov         eax,esi
  1D1C3EF7: 5E                 pop         esi
  1D1C3EF8: C2 04 00           ret         4
  1D1C3EFB: 56                 push        esi
  1D1C3EFC: 8B F1              mov         esi,ecx
  1D1C3EFE: FF 74 24 08        push        dword ptr [esp+8]
  1D1C3F02: E8 D5 FF FF FF     call        1D1C3EDC
  1D1C3F07: 8B C6              mov         eax,esi
  1D1C3F09: 5E                 pop         esi
  1D1C3F0A: C2 04 00           ret         4
  1D1C3F0D: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C3F11: 53                 push        ebx
  1D1C3F12: 56                 push        esi
  1D1C3F13: 57                 push        edi
  1D1C3F14: 8B C1              mov         eax,ecx
  1D1C3F16: 6A 10              push        10h
  1D1C3F18: 59                 pop         ecx
  1D1C3F19: 8B FA              mov         edi,edx
  1D1C3F1B: 8B F0              mov         esi,eax
  1D1C3F1D: 33 DB              xor         ebx,ebx
  1D1C3F1F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3F21: 75 3B              jne         1D1C3F5E
  1D1C3F23: 6A 10              push        10h
  1D1C3F25: 8D 7A 10           lea         edi,[edx+10h]
  1D1C3F28: 59                 pop         ecx
  1D1C3F29: 8D 70 10           lea         esi,[eax+10h]
  1D1C3F2C: 33 DB              xor         ebx,ebx
  1D1C3F2E: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3F30: 75 2C              jne         1D1C3F5E
  1D1C3F32: 6A 10              push        10h
  1D1C3F34: 8D 7A 2C           lea         edi,[edx+2Ch]
  1D1C3F37: 59                 pop         ecx
  1D1C3F38: 8D 70 2C           lea         esi,[eax+2Ch]
  1D1C3F3B: 33 DB              xor         ebx,ebx
  1D1C3F3D: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3F3F: 75 1D              jne         1D1C3F5E
  1D1C3F41: 8B 48 40           mov         ecx,dword ptr [eax+40h]
  1D1C3F44: 3B 4A 40           cmp         ecx,dword ptr [edx+40h]
  1D1C3F47: 75 15              jne         1D1C3F5E
  1D1C3F49: 85 C9              test        ecx,ecx
  1D1C3F4B: 74 0C              je          1D1C3F59
  1D1C3F4D: 8B 70 44           mov         esi,dword ptr [eax+44h]
  1D1C3F50: 8B 7A 44           mov         edi,dword ptr [edx+44h]
  1D1C3F53: 33 C0              xor         eax,eax
  1D1C3F55: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3F57: 75 05              jne         1D1C3F5E
  1D1C3F59: 6A 01              push        1
  1D1C3F5B: 58                 pop         eax
  1D1C3F5C: EB 02              jmp         1D1C3F60
  1D1C3F5E: 33 C0              xor         eax,eax
  1D1C3F60: 5F                 pop         edi
  1D1C3F61: 5E                 pop         esi
  1D1C3F62: 5B                 pop         ebx
  1D1C3F63: C2 04 00           ret         4
  1D1C3F66: 57                 push        edi
  1D1C3F67: 8B D1              mov         edx,ecx
  1D1C3F69: 6A 12              push        12h
  1D1C3F6B: 33 C0              xor         eax,eax
  1D1C3F6D: 59                 pop         ecx
  1D1C3F6E: 8B FA              mov         edi,edx
  1D1C3F70: 6A 01              push        1
  1D1C3F72: F3 AB              rep stos    dword ptr es:[edi]
  1D1C3F74: 58                 pop         eax
  1D1C3F75: 5F                 pop         edi
  1D1C3F76: 89 42 28           mov         dword ptr [edx+28h],eax
  1D1C3F79: 89 42 20           mov         dword ptr [edx+20h],eax
  1D1C3F7C: C3                 ret
  1D1C3F7D: 53                 push        ebx
  1D1C3F7E: 56                 push        esi
  1D1C3F7F: 57                 push        edi
  1D1C3F80: 8B C1              mov         eax,ecx
  1D1C3F82: 6A 10              push        10h
  1D1C3F84: BA 88 56 1C 1D     mov         edx,1D1C5688h
  1D1C3F89: 59                 pop         ecx
  1D1C3F8A: 8B FA              mov         edi,edx
  1D1C3F8C: 8B F0              mov         esi,eax
  1D1C3F8E: 33 DB              xor         ebx,ebx
  1D1C3F90: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3F92: 74 0E              je          1D1C3FA2
  1D1C3F94: 6A 10              push        10h
  1D1C3F96: 8D 70 2C           lea         esi,[eax+2Ch]
  1D1C3F99: 59                 pop         ecx
  1D1C3F9A: 8B FA              mov         edi,edx
  1D1C3F9C: 33 C0              xor         eax,eax
  1D1C3F9E: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3FA0: 75 03              jne         1D1C3FA5
  1D1C3FA2: 6A 01              push        1
  1D1C3FA4: 58                 pop         eax
  1D1C3FA5: 5F                 pop         edi
  1D1C3FA6: 5E                 pop         esi
  1D1C3FA7: 5B                 pop         ebx
  1D1C3FA8: C3                 ret
  1D1C3FA9: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3FAD: 53                 push        ebx
  1D1C3FAE: 55                 push        ebp
  1D1C3FAF: 56                 push        esi
  1D1C3FB0: 57                 push        edi
  1D1C3FB1: 8B D1              mov         edx,ecx
  1D1C3FB3: 6A 10              push        10h
  1D1C3FB5: BB 88 56 1C 1D     mov         ebx,1D1C5688h
  1D1C3FBA: 59                 pop         ecx
  1D1C3FBB: 8B FB              mov         edi,ebx
  1D1C3FBD: 8B F0              mov         esi,eax
  1D1C3FBF: 33 ED              xor         ebp,ebp
  1D1C3FC1: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3FC3: 74 0D              je          1D1C3FD2
  1D1C3FC5: 6A 10              push        10h
  1D1C3FC7: 8B F8              mov         edi,eax
  1D1C3FC9: 59                 pop         ecx
  1D1C3FCA: 8B F2              mov         esi,edx
  1D1C3FCC: 33 ED              xor         ebp,ebp
  1D1C3FCE: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3FD0: 75 53              jne         1D1C4025
  1D1C3FD2: 6A 10              push        10h
  1D1C3FD4: 8D 70 10           lea         esi,[eax+10h]
  1D1C3FD7: 59                 pop         ecx
  1D1C3FD8: 8B FB              mov         edi,ebx
  1D1C3FDA: 33 ED              xor         ebp,ebp
  1D1C3FDC: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3FDE: 74 0F              je          1D1C3FEF
  1D1C3FE0: 6A 10              push        10h
  1D1C3FE2: 8D 78 10           lea         edi,[eax+10h]
  1D1C3FE5: 59                 pop         ecx
  1D1C3FE6: 8D 72 10           lea         esi,[edx+10h]
  1D1C3FE9: 33 ED              xor         ebp,ebp
  1D1C3FEB: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3FED: 75 36              jne         1D1C4025
  1D1C3FEF: 8D 68 2C           lea         ebp,[eax+2Ch]
  1D1C3FF2: 6A 10              push        10h
  1D1C3FF4: 8B FB              mov         edi,ebx
  1D1C3FF6: 59                 pop         ecx
  1D1C3FF7: 8B F5              mov         esi,ebp
  1D1C3FF9: 33 DB              xor         ebx,ebx
  1D1C3FFB: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C3FFD: 74 2A              je          1D1C4029
  1D1C3FFF: 6A 10              push        10h
  1D1C4001: 8B FD              mov         edi,ebp
  1D1C4003: 59                 pop         ecx
  1D1C4004: 8D 72 2C           lea         esi,[edx+2Ch]
  1D1C4007: 33 DB              xor         ebx,ebx
  1D1C4009: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C400B: 75 18              jne         1D1C4025
  1D1C400D: 8B 4A 40           mov         ecx,dword ptr [edx+40h]
  1D1C4010: 3B 48 40           cmp         ecx,dword ptr [eax+40h]
  1D1C4013: 75 10              jne         1D1C4025
  1D1C4015: 85 C9              test        ecx,ecx
  1D1C4017: 74 10              je          1D1C4029
  1D1C4019: 8B 78 44           mov         edi,dword ptr [eax+44h]
  1D1C401C: 8B 72 44           mov         esi,dword ptr [edx+44h]
  1D1C401F: 33 C0              xor         eax,eax
  1D1C4021: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C4023: 74 04              je          1D1C4029
  1D1C4025: 33 C0              xor         eax,eax
  1D1C4027: EB 03              jmp         1D1C402C
  1D1C4029: 6A 01              push        1
  1D1C402B: 58                 pop         eax
  1D1C402C: 5F                 pop         edi
  1D1C402D: 5E                 pop         esi
  1D1C402E: 5D                 pop         ebp
  1D1C402F: 5B                 pop         ebx
  1D1C4030: C2 04 00           ret         4
  1D1C4033: 56                 push        esi
  1D1C4034: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C4038: 85 F6              test        esi,esi
  1D1C403A: 74 0D              je          1D1C4049
  1D1C403C: 56                 push        esi
  1D1C403D: E8 66 00 00 00     call        1D1C40A8
  1D1C4042: 56                 push        esi
  1D1C4043: FF 15 A8 50 1C 1D  call        dword ptr ds:[1D1C50A8h]    ; ole32.dll!CoTaskMemFree
  1D1C4049: 5E                 pop         esi
  1D1C404A: C2 04 00           ret         4
  1D1C404D: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C4051: 53                 push        ebx
  1D1C4052: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  1D1C4056: 56                 push        esi
  1D1C4057: 57                 push        edi
  1D1C4058: 6A 12              push        12h
  1D1C405A: 59                 pop         ecx
  1D1C405B: 8B F0              mov         esi,eax
  1D1C405D: 8B FB              mov         edi,ebx
  1D1C405F: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C4061: 8B 40 40           mov         eax,dword ptr [eax+40h]
  1D1C4064: 85 C0              test        eax,eax
  1D1C4066: 74 2D              je          1D1C4095
  1D1C4068: 50                 push        eax
  1D1C4069: FF 15 A4 50 1C 1D  call        dword ptr ds:[1D1C50A4h]    ; ole32.dll!CoTaskMemAlloc
  1D1C406F: 85 C0              test        eax,eax
  1D1C4071: 89 43 44           mov         dword ptr [ebx+44h],eax
  1D1C4074: 75 05              jne         1D1C407B
  1D1C4076: 21 43 40           and         dword ptr [ebx+40h],eax
  1D1C4079: EB 1A              jmp         1D1C4095
  1D1C407B: 8B 4B 40           mov         ecx,dword ptr [ebx+40h]
  1D1C407E: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C4082: 8B F8              mov         edi,eax
  1D1C4084: 8B C1              mov         eax,ecx
  1D1C4086: 8B 72 44           mov         esi,dword ptr [edx+44h]
  1D1C4089: C1 E9 02           shr         ecx,2
  1D1C408C: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C408E: 8B C8              mov         ecx,eax
  1D1C4090: 83 E1 03           and         ecx,3
  1D1C4093: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C4095: 8B 5B 3C           mov         ebx,dword ptr [ebx+3Ch]
  1D1C4098: 85 DB              test        ebx,ebx
  1D1C409A: 74 06              je          1D1C40A2
  1D1C409C: 8B 03              mov         eax,dword ptr [ebx]
  1D1C409E: 53                 push        ebx
  1D1C409F: FF 50 04           call        dword ptr [eax+4]
  1D1C40A2: 5F                 pop         edi
  1D1C40A3: 5E                 pop         esi
  1D1C40A4: 5B                 pop         ebx
  1D1C40A5: C2 08 00           ret         8
  1D1C40A8: 56                 push        esi
  1D1C40A9: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C40AD: 83 7E 40 00        cmp         dword ptr [esi+40h],0
  1D1C40B1: 74 11              je          1D1C40C4
  1D1C40B3: FF 76 44           push        dword ptr [esi+44h]
  1D1C40B6: FF 15 A8 50 1C 1D  call        dword ptr ds:[1D1C50A8h]    ; ole32.dll!CoTaskMemFree
  1D1C40BC: 83 66 40 00        and         dword ptr [esi+40h],0
  1D1C40C0: 83 66 44 00        and         dword ptr [esi+44h],0
  1D1C40C4: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  1D1C40C7: 85 C0              test        eax,eax
  1D1C40C9: 74 0A              je          1D1C40D5
  1D1C40CB: 8B 08              mov         ecx,dword ptr [eax]
  1D1C40CD: 50                 push        eax
  1D1C40CE: FF 51 08           call        dword ptr [ecx+8]
  1D1C40D1: 83 66 3C 00        and         dword ptr [esi+3Ch],0
  1D1C40D5: 5E                 pop         esi
  1D1C40D6: C2 04 00           ret         4
  1D1C40D9: CC                 int         3
  1D1C40DA: CC                 int         3
  1D1C40DB: CC                 int         3
  1D1C40DC: CC                 int         3
  1D1C40DD: CC                 int         3
  1D1C40DE: CC                 int         3
  1D1C40DF: CC                 int         3
  1D1C40E0: 57                 push        edi
  1D1C40E1: 56                 push        esi
  1D1C40E2: 53                 push        ebx
  1D1C40E3: 33 FF              xor         edi,edi
  1D1C40E5: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C40E9: 0B C0              or          eax,eax
  1D1C40EB: 7D 14              jge         1D1C4101
  1D1C40ED: 47                 inc         edi
  1D1C40EE: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C40F2: F7 D8              neg         eax
  1D1C40F4: F7 DA              neg         edx
  1D1C40F6: 83 D8 00           sbb         eax,0
  1D1C40F9: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1D1C40FD: 89 54 24 10        mov         dword ptr [esp+10h],edx
  1D1C4101: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C4105: 0B C0              or          eax,eax
  1D1C4107: 7D 14              jge         1D1C411D
  1D1C4109: 47                 inc         edi
  1D1C410A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C410E: F7 D8              neg         eax
  1D1C4110: F7 DA              neg         edx
  1D1C4112: 83 D8 00           sbb         eax,0
  1D1C4115: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  1D1C4119: 89 54 24 18        mov         dword ptr [esp+18h],edx
  1D1C411D: 0B C0              or          eax,eax
  1D1C411F: 75 18              jne         1D1C4139
  1D1C4121: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C4125: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C4129: 33 D2              xor         edx,edx
  1D1C412B: F7 F1              div         eax,ecx
  1D1C412D: 8B D8              mov         ebx,eax
  1D1C412F: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4133: F7 F1              div         eax,ecx
  1D1C4135: 8B D3              mov         edx,ebx
  1D1C4137: EB 41              jmp         1D1C417A
  1D1C4139: 8B D8              mov         ebx,eax
  1D1C413B: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C413F: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C4143: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4147: D1 EB              shr         ebx,1
  1D1C4149: D1 D9              rcr         ecx,1
  1D1C414B: D1 EA              shr         edx,1
  1D1C414D: D1 D8              rcr         eax,1
  1D1C414F: 0B DB              or          ebx,ebx
  1D1C4151: 75 F4              jne         1D1C4147
  1D1C4153: F7 F1              div         eax,ecx
  1D1C4155: 8B F0              mov         esi,eax
  1D1C4157: F7 64 24 1C        mul         eax,dword ptr [esp+1Ch]
  1D1C415B: 8B C8              mov         ecx,eax
  1D1C415D: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C4161: F7 E6              mul         eax,esi
  1D1C4163: 03 D1              add         edx,ecx
  1D1C4165: 72 0E              jb          1D1C4175
  1D1C4167: 3B 54 24 14        cmp         edx,dword ptr [esp+14h]
  1D1C416B: 77 08              ja          1D1C4175
  1D1C416D: 72 07              jb          1D1C4176
  1D1C416F: 3B 44 24 10        cmp         eax,dword ptr [esp+10h]
  1D1C4173: 76 01              jbe         1D1C4176
  1D1C4175: 4E                 dec         esi
  1D1C4176: 33 D2              xor         edx,edx
  1D1C4178: 8B C6              mov         eax,esi
  1D1C417A: 4F                 dec         edi
  1D1C417B: 75 07              jne         1D1C4184
  1D1C417D: F7 DA              neg         edx
  1D1C417F: F7 D8              neg         eax
  1D1C4181: 83 DA 00           sbb         edx,0
  1D1C4184: 5B                 pop         ebx
  1D1C4185: 5E                 pop         esi
  1D1C4186: 5F                 pop         edi
  1D1C4187: C2 10 00           ret         10h
  1D1C418A: FF 25 78 50 1C 1D  jmp         dword ptr ds:[1D1C5078h]    ; MSVCRT.dll!??2@YAPAXI@Z
  1D1C4190: FF 25 80 50 1C 1D  jmp         dword ptr ds:[1D1C5080h]    ; MSVCRT.dll!??3@YAXPAX@Z
  1D1C4196: FF 25 7C 50 1C 1D  jmp         dword ptr ds:[1D1C507Ch]    ; MSVCRT.dll!_purecall
  1D1C419C: CC                 int         3
  1D1C419D: CC                 int         3
  1D1C419E: CC                 int         3
  1D1C419F: CC                 int         3
  1D1C41A0: 80 F9 40           cmp         cl,40h
  1D1C41A3: 73 15              jae         1D1C41BA
  1D1C41A5: 80 F9 20           cmp         cl,20h
  1D1C41A8: 73 06              jae         1D1C41B0
  1D1C41AA: 0F A5 C2           shld        edx,eax,cl
  1D1C41AD: D3 E0              shl         eax,cl
  1D1C41AF: C3                 ret
  1D1C41B0: 8B D0              mov         edx,eax
  1D1C41B2: 33 C0              xor         eax,eax
  1D1C41B4: 80 E1 1F           and         cl,1Fh
  1D1C41B7: D3 E2              shl         edx,cl
  1D1C41B9: C3                 ret
  1D1C41BA: 33 C0              xor         eax,eax
  1D1C41BC: 33 D2              xor         edx,edx
  1D1C41BE: C3                 ret
  1D1C41BF: CC                 int         3
  1D1C41C0: 53                 push        ebx
  1D1C41C1: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C41C5: 0B C0              or          eax,eax
  1D1C41C7: 75 18              jne         1D1C41E1
  1D1C41C9: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C41CD: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C41D1: 33 D2              xor         edx,edx
  1D1C41D3: F7 F1              div         eax,ecx
  1D1C41D5: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C41D9: F7 F1              div         eax,ecx
  1D1C41DB: 8B C2              mov         eax,edx
  1D1C41DD: 33 D2              xor         edx,edx
  1D1C41DF: EB 50              jmp         1D1C4231
  1D1C41E1: 8B C8              mov         ecx,eax
  1D1C41E3: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1D1C41E7: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C41EB: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C41EF: D1 E9              shr         ecx,1
  1D1C41F1: D1 DB              rcr         ebx,1
  1D1C41F3: D1 EA              shr         edx,1
  1D1C41F5: D1 D8              rcr         eax,1
  1D1C41F7: 0B C9              or          ecx,ecx
  1D1C41F9: 75 F4              jne         1D1C41EF
  1D1C41FB: F7 F3              div         eax,ebx
  1D1C41FD: 8B C8              mov         ecx,eax
  1D1C41FF: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  1D1C4203: 91                 xchg        eax,ecx
  1D1C4204: F7 64 24 10        mul         eax,dword ptr [esp+10h]
  1D1C4208: 03 D1              add         edx,ecx
  1D1C420A: 72 0E              jb          1D1C421A
  1D1C420C: 3B 54 24 0C        cmp         edx,dword ptr [esp+0Ch]
  1D1C4210: 77 08              ja          1D1C421A
  1D1C4212: 72 0E              jb          1D1C4222
  1D1C4214: 3B 44 24 08        cmp         eax,dword ptr [esp+8]
  1D1C4218: 76 08              jbe         1D1C4222
  1D1C421A: 2B 44 24 10        sub         eax,dword ptr [esp+10h]
  1D1C421E: 1B 54 24 14        sbb         edx,dword ptr [esp+14h]
  1D1C4222: 2B 44 24 08        sub         eax,dword ptr [esp+8]
  1D1C4226: 1B 54 24 0C        sbb         edx,dword ptr [esp+0Ch]
  1D1C422A: F7 DA              neg         edx
  1D1C422C: F7 D8              neg         eax
  1D1C422E: 83 DA 00           sbb         edx,0
  1D1C4231: 5B                 pop         ebx
  1D1C4232: C2 10 00           ret         10h
  1D1C4235: CC                 int         3
  1D1C4236: CC                 int         3
  1D1C4237: CC                 int         3
  1D1C4238: CC                 int         3
  1D1C4239: CC                 int         3
  1D1C423A: CC                 int         3
  1D1C423B: CC                 int         3
  1D1C423C: CC                 int         3
  1D1C423D: CC                 int         3
  1D1C423E: CC                 int         3
  1D1C423F: CC                 int         3
  1D1C4240: 53                 push        ebx
  1D1C4241: 56                 push        esi
  1D1C4242: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C4246: 0B C0              or          eax,eax
  1D1C4248: 75 18              jne         1D1C4262
  1D1C424A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C424E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4252: 33 D2              xor         edx,edx
  1D1C4254: F7 F1              div         eax,ecx
  1D1C4256: 8B D8              mov         ebx,eax
  1D1C4258: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C425C: F7 F1              div         eax,ecx
  1D1C425E: 8B D3              mov         edx,ebx
  1D1C4260: EB 41              jmp         1D1C42A3
  1D1C4262: 8B C8              mov         ecx,eax
  1D1C4264: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C4268: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C426C: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C4270: D1 E9              shr         ecx,1
  1D1C4272: D1 DB              rcr         ebx,1
  1D1C4274: D1 EA              shr         edx,1
  1D1C4276: D1 D8              rcr         eax,1
  1D1C4278: 0B C9              or          ecx,ecx
  1D1C427A: 75 F4              jne         1D1C4270
  1D1C427C: F7 F3              div         eax,ebx
  1D1C427E: 8B F0              mov         esi,eax
  1D1C4280: F7 64 24 18        mul         eax,dword ptr [esp+18h]
  1D1C4284: 8B C8              mov         ecx,eax
  1D1C4286: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C428A: F7 E6              mul         eax,esi
  1D1C428C: 03 D1              add         edx,ecx
  1D1C428E: 72 0E              jb          1D1C429E
  1D1C4290: 3B 54 24 10        cmp         edx,dword ptr [esp+10h]
  1D1C4294: 77 08              ja          1D1C429E
  1D1C4296: 72 07              jb          1D1C429F
  1D1C4298: 3B 44 24 0C        cmp         eax,dword ptr [esp+0Ch]
  1D1C429C: 76 01              jbe         1D1C429F
  1D1C429E: 4E                 dec         esi
  1D1C429F: 33 D2              xor         edx,edx
  1D1C42A1: 8B C6              mov         eax,esi
  1D1C42A3: 5E                 pop         esi
  1D1C42A4: 5B                 pop         ebx
  1D1C42A5: C2 10 00           ret         10h
  1D1C42A8: CC                 int         3
  1D1C42A9: CC                 int         3
  1D1C42AA: CC                 int         3
  1D1C42AB: CC                 int         3
  1D1C42AC: CC                 int         3
  1D1C42AD: CC                 int         3
  1D1C42AE: CC                 int         3
  1D1C42AF: CC                 int         3
  1D1C42B0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C42B4: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C42B8: 0B C8              or          ecx,eax
  1D1C42BA: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C42BE: 75 09              jne         1D1C42C9
  1D1C42C0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C42C4: F7 E1              mul         eax,ecx
  1D1C42C6: C2 10 00           ret         10h
  1D1C42C9: 53                 push        ebx
  1D1C42CA: F7 E1              mul         eax,ecx
  1D1C42CC: 8B D8              mov         ebx,eax
  1D1C42CE: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C42D2: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  1D1C42D6: 03 D8              add         ebx,eax
  1D1C42D8: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C42DC: F7 E1              mul         eax,ecx
  1D1C42DE: 03 D3              add         edx,ebx
  1D1C42E0: 5B                 pop         ebx
  1D1C42E1: C2 10 00           ret         10h

SECTION HEADER #2
  .rdata name
     BA5 virtual size
    5000 virtual address (1D1C5000 to 1D1C5BA4)
     C00 size of raw data
    3800 file pointer to raw data (00003800 to 000043FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

  Section contains the following exports for NInFilter.ax

    00000000 characteristics
    3965566F time date stamp Thu Jul  6 22:02:55 2000
        0.00 version
           1 ordinal base
           4 number of functions
           4 number of names

    ordinal hint RVA      name

          1    0 00001664 DllCanUnloadNow
          2    1 0000159A DllGetClassObject
          3    2 00001000 DllRegisterServer
          4    3 00001008 DllUnregisterServer

  Section contains the following imports:

    MSVCRT.dll
              1D1C5078 Import Address Table
              1D1C57B8 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                    F ??2@YAPAXI@Z
                  192 _purecall
                   10 ??3@YAXPAX@Z

    KERNEL32.dll
              1D1C5020 Import Address Table
              1D1C5760 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  1AA InitializeCriticalSection
                   55 DeleteCriticalSection
                  1C1 LeaveCriticalSection
                   66 EnterCriticalSection
                   5D DisableThreadLibraryCalls
                  308 lstrlenA
                  1E4 MultiByteToWideChar
                  11A GetLastError
                  124 GetModuleFileNameA
                  175 GetVersionExA
                  1AD InterlockedDecrement
                   1B CloseHandle
                  2CE WaitForSingleObject
                  1B0 InterlockedIncrement
                  1AE InterlockedExchange
                  296 Sleep
                   B4 FreeLibrary
                   31 CreateEventA
                   4A CreateThread
                  265 SetEvent
                  22B ResetEvent

    ADVAPI32.dll
              1D1C5000 Import Address Table
              1D1C5740 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  172 RegOpenKeyExA
                  15E RegCreateKeyA
                  185 RegSetValueA
                  186 RegSetValueExA
                  162 RegDeleteKeyA
                  167 RegEnumKeyExA
                  15B RegCloseKey

    USER32.dll
              1D1C5088 Import Address Table
              1D1C57C8 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  2AC wsprintfA

    ole32.dll
              1D1C5090 Import Address Table
              1D1C57D0 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   53 CoUninitialize
                  10D StringFromGUID2
                   16 CoFreeUnusedLibraries
                    D CoCreateInstance
                   2D CoInitialize
                   4E CoTaskMemAlloc
                   4F CoTaskMemFree

SECTION HEADER #3
   .data name
      C8 virtual size
    6000 virtual address (1D1C6000 to 1D1C60C7)
     200 size of raw data
    4400 file pointer to raw data (00004400 to 000045FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
C0000040 flags
         Initialized Data
         Read Write

SECTION HEADER #4
   .rsrc name
     490 virtual size
    7000 virtual address (1D1C7000 to 1D1C748F)
     600 size of raw data
    4600 file pointer to raw data (00004600 to 00004BFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

SECTION HEADER #5
  .reloc name
     5F4 virtual size
    8000 virtual address (1D1C8000 to 1D1C85F3)
     600 size of raw data
    4C00 file pointer to raw data (00004C00 to 000051FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
42000040 flags
         Initialized Data
         Discardable
         Read Only

  Summary

        1000 .data
        1000 .rdata
        1000 .reloc
        1000 .rsrc
        4000 .text
