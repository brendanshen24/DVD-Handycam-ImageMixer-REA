Microsoft (R) COFF/PE Dumper Version 14.42.34435.0
Copyright (C) Microsoft Corporation.  All rights reserved.


Dump of file C:\Users\speak\.gemini\antigravity\scratch\xp_extract\Program Files\PIXELA\ImageMixer\BMPCapture.ax

PE signature found

File Type: DLL

FILE HEADER VALUES
             14C machine (x86)
               4 number of sections
        3B8C582A time date stamp Tue Aug 28 20:49:14 2001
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
            5400 size of code
            1E00 size of initialized data
               0 size of uninitialized data
            18B0 entry point (1D1C18B0)
            1000 base of code
            7000 base of data
        1D1C0000 image base (1D1C0000 to 1D1C9FFF)
            1000 section alignment
             200 file alignment
            4.00 operating system version
            0.00 image version
            4.00 subsystem version
               0 Win32 version
            A000 size of image
             400 size of headers
            DDAE checksum
               2 subsystem (Windows GUI)
               0 DLL characteristics
          100000 size of stack reserve
            1000 size of stack commit
          100000 size of heap reserve
            1000 size of heap commit
               0 loader flags
              10 number of directories
            7ED0 [      A6] RVA [size] of Export Directory
            7B18 [      78] RVA [size] of Import Directory
               0 [       0] RVA [size] of Resource Directory
               0 [       0] RVA [size] of Exception Directory
               0 [       0] RVA [size] of Certificates Directory
            9000 [     4BC] RVA [size] of Base Relocation Directory
               0 [       0] RVA [size] of Debug Directory
               0 [       0] RVA [size] of Architecture Directory
               0 [       0] RVA [size] of Global Pointer Directory
               0 [       0] RVA [size] of Thread Storage Directory
               0 [       0] RVA [size] of Load Configuration Directory
               0 [       0] RVA [size] of Bound Import Directory
            7000 [      94] RVA [size] of Import Address Table Directory
               0 [       0] RVA [size] of Delay Import Directory
               0 [       0] RVA [size] of COM Descriptor Directory
               0 [       0] RVA [size] of Reserved Directory


SECTION HEADER #1
   .text name
    5365 virtual size
    1000 virtual address (1D1C1000 to 1D1C6364)
    5400 size of raw data
     400 file pointer to raw data (00000400 to 000057FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
60000020 flags
         Code
         Execute Read

  1D1C1000: 56                 push        esi
  1D1C1001: 57                 push        edi
  1D1C1002: 68 98 70 1C 1D     push        1D1C7098h
  1D1C1007: 8B F1              mov         esi,ecx
  1D1C1009: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C100D: FF 74 24 14        push        dword ptr [esp+14h]
  1D1C1011: E8 2A 31 00 00     call        1D1C4140
  1D1C1016: 8D BE 98 00 00 00  lea         edi,[esi+00000098h]
  1D1C101C: 8D 86 9C 00 00 00  lea         eax,[esi+0000009Ch]
  1D1C1022: 50                 push        eax
  1D1C1023: C7 07 1C 72 1C 1D  mov         dword ptr [edi],1D1C721Ch
  1D1C1029: FF 15 28 70 1C 1D  call        dword ptr ds:[1D1C7028h]    ; KERNEL32.dll!InitializeCriticalSection
  1D1C102F: 6A 0A              push        0Ah
  1D1C1031: C7 07 08 72 1C 1D  mov         dword ptr [edi],1D1C7208h
  1D1C1037: 59                 pop         ecx
  1D1C1038: 33 C0              xor         eax,eax
  1D1C103A: 8D BE BC 00 00 00  lea         edi,[esi+000000BCh]
  1D1C1040: C7 06 A0 71 1C 1D  mov         dword ptr [esi],1D1C71A0h
  1D1C1046: C7 46 0C 64 71 1C  mov         dword ptr [esi+0Ch],1D1C7164h
            1D
  1D1C104D: C7 46 10 50 71 1C  mov         dword ptr [esi+10h],1D1C7150h
            1D
  1D1C1054: F3 AB              rep stos    dword ptr es:[edi]
  1D1C1056: 21 86 B4 00 00 00  and         dword ptr [esi+000000B4h],eax
  1D1C105C: 21 86 B8 00 00 00  and         dword ptr [esi+000000B8h],eax
  1D1C1062: 8B C6              mov         eax,esi
  1D1C1064: 5F                 pop         edi
  1D1C1065: 5E                 pop         esi
  1D1C1066: C2 0C 00           ret         0Ch
  1D1C1069: 33 C0              xor         eax,eax
  1D1C106B: C3                 ret
  1D1C106C: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C1070: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C1074: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C1077: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C107B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C107D: 50                 push        eax
  1D1C107E: FF 11              call        dword ptr [ecx]
  1D1C1080: C2 0C 00           ret         0Ch
  1D1C1083: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C1087: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C108A: 50                 push        eax
  1D1C108B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C108D: FF 51 04           call        dword ptr [ecx+4]
  1D1C1090: C2 04 00           ret         4
  1D1C1093: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C1097: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C109A: 50                 push        eax
  1D1C109B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C109D: FF 51 08           call        dword ptr [ecx+8]
  1D1C10A0: C2 04 00           ret         4
  1D1C10A3: 56                 push        esi
  1D1C10A4: 8B F1              mov         esi,ecx
  1D1C10A6: E8 14 00 00 00     call        1D1C10BF
  1D1C10AB: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C10B0: 74 07              je          1D1C10B9
  1D1C10B2: 56                 push        esi
  1D1C10B3: E8 1E 4D 00 00     call        1D1C5DD6
  1D1C10B8: 59                 pop         ecx
  1D1C10B9: 8B C6              mov         eax,esi
  1D1C10BB: 5E                 pop         esi
  1D1C10BC: C2 04 00           ret         4
  1D1C10BF: 56                 push        esi
  1D1C10C0: 8B F1              mov         esi,ecx
  1D1C10C2: 8B 86 B4 00 00 00  mov         eax,dword ptr [esi+000000B4h]
  1D1C10C8: C7 06 A0 71 1C 1D  mov         dword ptr [esi],1D1C71A0h
  1D1C10CE: 85 C0              test        eax,eax
  1D1C10D0: C7 46 0C 64 71 1C  mov         dword ptr [esi+0Ch],1D1C7164h
            1D
  1D1C10D7: C7 46 10 50 71 1C  mov         dword ptr [esi+10h],1D1C7150h
            1D
  1D1C10DE: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],1D1C7208h
            08 72 1C 1D
  1D1C10E8: 74 07              je          1D1C10F1
  1D1C10EA: 50                 push        eax
  1D1C10EB: E8 E6 4C 00 00     call        1D1C5DD6
  1D1C10F0: 59                 pop         ecx
  1D1C10F1: 8D 86 9C 00 00 00  lea         eax,[esi+0000009Ch]
  1D1C10F7: 50                 push        eax
  1D1C10F8: FF 15 20 70 1C 1D  call        dword ptr ds:[1D1C7020h]    ; KERNEL32.dll!DeleteCriticalSection
  1D1C10FE: 8B CE              mov         ecx,esi
  1D1C1100: E8 8B 30 00 00     call        1D1C4190
  1D1C1105: 5E                 pop         esi
  1D1C1106: C3                 ret
  1D1C1107: 56                 push        esi
  1D1C1108: 68 E8 00 00 00     push        0E8h
  1D1C110D: E8 CA 4C 00 00     call        1D1C5DDC
  1D1C1112: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C1116: 59                 pop         ecx
  1D1C1117: 85 C0              test        eax,eax
  1D1C1119: 74 10              je          1D1C112B
  1D1C111B: 56                 push        esi
  1D1C111C: 8B C8              mov         ecx,eax
  1D1C111E: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1D1C1122: 6A 00              push        0
  1D1C1124: E8 D7 FE FF FF     call        1D1C1000
  1D1C1129: EB 02              jmp         1D1C112D
  1D1C112B: 33 C0              xor         eax,eax
  1D1C112D: 85 C0              test        eax,eax
  1D1C112F: 75 06              jne         1D1C1137
  1D1C1131: C7 06 0E 00 07 80  mov         dword ptr [esi],8007000Eh
  1D1C1137: 5E                 pop         esi
  1D1C1138: C2 08 00           ret         8
  1D1C113B: 55                 push        ebp
  1D1C113C: 8B EC              mov         ebp,esp
  1D1C113E: 83 7D 10 00        cmp         dword ptr [ebp+10h],0
  1D1C1142: 75 07              jne         1D1C114B
  1D1C1144: B8 03 40 00 80     mov         eax,80004003h
  1D1C1149: EB 3B              jmp         1D1C1186
  1D1C114B: 56                 push        esi
  1D1C114C: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C114F: 57                 push        edi
  1D1C1150: 6A 04              push        4
  1D1C1152: 59                 pop         ecx
  1D1C1153: BF A8 70 1C 1D     mov         edi,1D1C70A8h
  1D1C1158: 33 C0              xor         eax,eax
  1D1C115A: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C115C: 5F                 pop         edi
  1D1C115D: 5E                 pop         esi
  1D1C115E: FF 75 10           push        dword ptr [ebp+10h]
  1D1C1161: 75 18              jne         1D1C117B
  1D1C1163: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C1166: 8B C8              mov         ecx,eax
  1D1C1168: 05 98 00 00 00     add         eax,98h
  1D1C116D: F7 D9              neg         ecx
  1D1C116F: 1B C9              sbb         ecx,ecx
  1D1C1171: 23 C8              and         ecx,eax
  1D1C1173: 51                 push        ecx
  1D1C1174: E8 07 41 00 00     call        1D1C5280
  1D1C1179: EB 0B              jmp         1D1C1186
  1D1C117B: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C117E: FF 75 08           push        dword ptr [ebp+8]
  1D1C1181: E8 5A 08 00 00     call        1D1C19E0
  1D1C1186: 5D                 pop         ebp
  1D1C1187: C2 0C 00           ret         0Ch
  1D1C118A: FF 74 24 08        push        dword ptr [esp+8]
  1D1C118E: FF 74 24 08        push        dword ptr [esp+8]
  1D1C1192: E8 03 00 00 00     call        1D1C119A
  1D1C1197: C2 08 00           ret         8
  1D1C119A: 55                 push        ebp
  1D1C119B: 8B EC              mov         ebp,esp
  1D1C119D: 83 EC 34           sub         esp,34h
  1D1C11A0: 53                 push        ebx
  1D1C11A1: 56                 push        esi
  1D1C11A2: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C11A5: 57                 push        edi
  1D1C11A6: 89 4D EC           mov         dword ptr [ebp-14h],ecx
  1D1C11A9: 56                 push        esi
  1D1C11AA: 8B 06              mov         eax,dword ptr [esi]
  1D1C11AC: FF 50 10           call        dword ptr [eax+10h]
  1D1C11AF: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  1D1C11B2: 89 45 FC           mov         dword ptr [ebp-4],eax
  1D1C11B5: 53                 push        ebx
  1D1C11B6: 8B 03              mov         eax,dword ptr [ebx]
  1D1C11B8: FF 50 10           call        dword ptr [eax+10h]
  1D1C11BB: 8B 06              mov         eax,dword ptr [esi]
  1D1C11BD: 8D 4D F8           lea         ecx,[ebp-8]
  1D1C11C0: 51                 push        ecx
  1D1C11C1: 56                 push        esi
  1D1C11C2: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C11C5: 8B 03              mov         eax,dword ptr [ebx]
  1D1C11C7: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C11CA: 51                 push        ecx
  1D1C11CB: 53                 push        ebx
  1D1C11CC: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C11CF: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1D1C11D2: 8B 75 F8           mov         esi,dword ptr [ebp-8]
  1D1C11D5: 8B 7D F0           mov         edi,dword ptr [ebp-10h]
  1D1C11D8: 8B C1              mov         eax,ecx
  1D1C11DA: C1 E9 02           shr         ecx,2
  1D1C11DD: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C11DF: 8B C8              mov         ecx,eax
  1D1C11E1: 83 E1 03           and         ecx,3
  1D1C11E4: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C11E6: 8B 75 EC           mov         esi,dword ptr [ebp-14h]
  1D1C11E9: 8B F8              mov         edi,eax
  1D1C11EB: 3B BE D0 00 00 00  cmp         edi,dword ptr [esi+000000D0h]
  1D1C11F1: 75 42              jne         1D1C1235
  1D1C11F3: 8D 86 9C 00 00 00  lea         eax,[esi+0000009Ch]
  1D1C11F9: 50                 push        eax
  1D1C11FA: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  1D1C11FD: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1203: 8B 86 B4 00 00 00  mov         eax,dword ptr [esi+000000B4h]
  1D1C1209: C7 86 B8 00 00 00  mov         dword ptr [esi+000000B8h],1
            01 00 00 00
  1D1C1213: 85 C0              test        eax,eax
  1D1C1215: 74 15              je          1D1C122C
  1D1C1217: 8B 75 F8           mov         esi,dword ptr [ebp-8]
  1D1C121A: 8B CF              mov         ecx,edi
  1D1C121C: 8B F8              mov         edi,eax
  1D1C121E: 8B C1              mov         eax,ecx
  1D1C1220: C1 E9 02           shr         ecx,2
  1D1C1223: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C1225: 8B C8              mov         ecx,eax
  1D1C1227: 83 E1 03           and         ecx,3
  1D1C122A: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C122C: FF 75 0C           push        dword ptr [ebp+0Ch]
  1D1C122F: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1235: 8B 75 08           mov         esi,dword ptr [ebp+8]
  1D1C1238: 8D 4D E4           lea         ecx,[ebp-1Ch]
  1D1C123B: 51                 push        ecx
  1D1C123C: 8D 4D DC           lea         ecx,[ebp-24h]
  1D1C123F: 8B 06              mov         eax,dword ptr [esi]
  1D1C1241: 51                 push        ecx
  1D1C1242: 56                 push        esi
  1D1C1243: FF 50 14           call        dword ptr [eax+14h]
  1D1C1246: 85 C0              test        eax,eax
  1D1C1248: 75 0E              jne         1D1C1258
  1D1C124A: 8B 03              mov         eax,dword ptr [ebx]
  1D1C124C: 8D 4D E4           lea         ecx,[ebp-1Ch]
  1D1C124F: 51                 push        ecx
  1D1C1250: 8D 4D DC           lea         ecx,[ebp-24h]
  1D1C1253: 51                 push        ecx
  1D1C1254: 53                 push        ebx
  1D1C1255: FF 50 18           call        dword ptr [eax+18h]
  1D1C1258: 8B 06              mov         eax,dword ptr [esi]
  1D1C125A: 8D 4D D4           lea         ecx,[ebp-2Ch]
  1D1C125D: 51                 push        ecx
  1D1C125E: 8D 4D CC           lea         ecx,[ebp-34h]
  1D1C1261: 51                 push        ecx
  1D1C1262: 56                 push        esi
  1D1C1263: FF 50 44           call        dword ptr [eax+44h]
  1D1C1266: 85 C0              test        eax,eax
  1D1C1268: 75 0E              jne         1D1C1278
  1D1C126A: 8B 03              mov         eax,dword ptr [ebx]
  1D1C126C: 8D 4D D4           lea         ecx,[ebp-2Ch]
  1D1C126F: 51                 push        ecx
  1D1C1270: 8D 4D CC           lea         ecx,[ebp-34h]
  1D1C1273: 51                 push        ecx
  1D1C1274: 53                 push        ebx
  1D1C1275: FF 50 48           call        dword ptr [eax+48h]
  1D1C1278: 8B 06              mov         eax,dword ptr [esi]
  1D1C127A: 56                 push        esi
  1D1C127B: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C127E: 33 FF              xor         edi,edi
  1D1C1280: 3B C7              cmp         eax,edi
  1D1C1282: 75 06              jne         1D1C128A
  1D1C1284: 8B 03              mov         eax,dword ptr [ebx]
  1D1C1286: 6A 01              push        1
  1D1C1288: EB 08              jmp         1D1C1292
  1D1C128A: 83 F8 01           cmp         eax,1
  1D1C128D: 75 6B              jne         1D1C12FA
  1D1C128F: 8B 03              mov         eax,dword ptr [ebx]
  1D1C1291: 57                 push        edi
  1D1C1292: 53                 push        ebx
  1D1C1293: FF 50 20           call        dword ptr [eax+20h]
  1D1C1296: 8B 06              mov         eax,dword ptr [esi]
  1D1C1298: 8D 4D F4           lea         ecx,[ebp-0Ch]
  1D1C129B: 51                 push        ecx
  1D1C129C: 56                 push        esi
  1D1C129D: FF 50 34           call        dword ptr [eax+34h]
  1D1C12A0: FF 75 F4           push        dword ptr [ebp-0Ch]
  1D1C12A3: 8B 03              mov         eax,dword ptr [ebx]
  1D1C12A5: 53                 push        ebx
  1D1C12A6: FF 50 38           call        dword ptr [eax+38h]
  1D1C12A9: FF 75 F4           push        dword ptr [ebp-0Ch]
  1D1C12AC: E8 9F 41 00 00     call        1D1C5450
  1D1C12B1: 8B 06              mov         eax,dword ptr [esi]
  1D1C12B3: 56                 push        esi
  1D1C12B4: FF 50 24           call        dword ptr [eax+24h]
  1D1C12B7: 3B C7              cmp         eax,edi
  1D1C12B9: 75 06              jne         1D1C12C1
  1D1C12BB: 8B 03              mov         eax,dword ptr [ebx]
  1D1C12BD: 6A 01              push        1
  1D1C12BF: EB 08              jmp         1D1C12C9
  1D1C12C1: 83 F8 01           cmp         eax,1
  1D1C12C4: 75 34              jne         1D1C12FA
  1D1C12C6: 8B 03              mov         eax,dword ptr [ebx]
  1D1C12C8: 57                 push        edi
  1D1C12C9: 53                 push        ebx
  1D1C12CA: FF 50 28           call        dword ptr [eax+28h]
  1D1C12CD: 8B 06              mov         eax,dword ptr [esi]
  1D1C12CF: 56                 push        esi
  1D1C12D0: FF 50 3C           call        dword ptr [eax+3Ch]
  1D1C12D3: 3B C7              cmp         eax,edi
  1D1C12D5: 75 06              jne         1D1C12DD
  1D1C12D7: 8B 03              mov         eax,dword ptr [ebx]
  1D1C12D9: 6A 01              push        1
  1D1C12DB: EB 08              jmp         1D1C12E5
  1D1C12DD: 83 F8 01           cmp         eax,1
  1D1C12E0: 75 18              jne         1D1C12FA
  1D1C12E2: 8B 03              mov         eax,dword ptr [ebx]
  1D1C12E4: 57                 push        edi
  1D1C12E5: 53                 push        ebx
  1D1C12E6: FF 50 40           call        dword ptr [eax+40h]
  1D1C12E9: 8B 06              mov         eax,dword ptr [esi]
  1D1C12EB: 56                 push        esi
  1D1C12EC: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C12EF: 8B 0B              mov         ecx,dword ptr [ebx]
  1D1C12F1: 50                 push        eax
  1D1C12F2: 53                 push        ebx
  1D1C12F3: FF 51 30           call        dword ptr [ecx+30h]
  1D1C12F6: 33 C0              xor         eax,eax
  1D1C12F8: EB 05              jmp         1D1C12FF
  1D1C12FA: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C12FF: 5F                 pop         edi
  1D1C1300: 5E                 pop         esi
  1D1C1301: 5B                 pop         ebx
  1D1C1302: C9                 leave
  1D1C1303: C2 08 00           ret         8
  1D1C1306: 55                 push        ebp
  1D1C1307: 8B EC              mov         ebp,esp
  1D1C1309: 83 EC 28           sub         esp,28h
  1D1C130C: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C130F: 53                 push        ebx
  1D1C1310: 56                 push        esi
  1D1C1311: 57                 push        edi
  1D1C1312: 8B D9              mov         ebx,ecx
  1D1C1314: 6A 04              push        4
  1D1C1316: 59                 pop         ecx
  1D1C1317: BF 44 73 1C 1D     mov         edi,1D1C7344h
  1D1C131C: 8D 70 2C           lea         esi,[eax+2Ch]
  1D1C131F: 33 D2              xor         edx,edx
  1D1C1321: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1323: 75 54              jne         1D1C1379
  1D1C1325: 6A 04              push        4
  1D1C1327: BF 94 73 1C 1D     mov         edi,1D1C7394h    ; "vids"
  1D1C132C: 59                 pop         ecx
  1D1C132D: 8B F0              mov         esi,eax
  1D1C132F: 33 D2              xor         edx,edx
  1D1C1331: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1333: 75 44              jne         1D1C1379
  1D1C1335: 8B 70 44           mov         esi,dword ptr [eax+44h]
  1D1C1338: 6A 0A              push        0Ah
  1D1C133A: 83 C6 30           add         esi,30h
  1D1C133D: 59                 pop         ecx
  1D1C133E: 8D 7D D8           lea         edi,[ebp-28h]
  1D1C1341: 6A 0A              push        0Ah
  1D1C1343: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C1345: 8B 83 B4 00 00 00  mov         eax,dword ptr [ebx+000000B4h]
  1D1C134B: 8D BB BC 00 00 00  lea         edi,[ebx+000000BCh]
  1D1C1351: 59                 pop         ecx
  1D1C1352: 8D 75 D8           lea         esi,[ebp-28h]
  1D1C1355: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C1357: 8D B3 B4 00 00 00  lea         esi,[ebx+000000B4h]
  1D1C135D: 85 C0              test        eax,eax
  1D1C135F: 74 07              je          1D1C1368
  1D1C1361: 50                 push        eax
  1D1C1362: E8 6F 4A 00 00     call        1D1C5DD6
  1D1C1367: 59                 pop         ecx
  1D1C1368: FF B3 D0 00 00 00  push        dword ptr [ebx+000000D0h]
  1D1C136E: E8 69 4A 00 00     call        1D1C5DDC
  1D1C1373: 89 06              mov         dword ptr [esi],eax
  1D1C1375: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1D1C1378: 59                 pop         ecx
  1D1C1379: 50                 push        eax
  1D1C137A: 8B CB              mov         ecx,ebx
  1D1C137C: FF 75 08           push        dword ptr [ebp+8]
  1D1C137F: E8 7C 30 00 00     call        1D1C4400
  1D1C1384: 5F                 pop         edi
  1D1C1385: 5E                 pop         esi
  1D1C1386: 5B                 pop         ebx
  1D1C1387: C9                 leave
  1D1C1388: C2 08 00           ret         8
  1D1C138B: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C138F: 56                 push        esi
  1D1C1390: 57                 push        edi
  1D1C1391: 6A 04              push        4
  1D1C1393: 59                 pop         ecx
  1D1C1394: BF 44 73 1C 1D     mov         edi,1D1C7344h
  1D1C1399: 8D 70 2C           lea         esi,[eax+2Ch]
  1D1C139C: 33 D2              xor         edx,edx
  1D1C139E: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C13A0: 75 10              jne         1D1C13B2
  1D1C13A2: 6A 04              push        4
  1D1C13A4: 8B F0              mov         esi,eax
  1D1C13A6: 59                 pop         ecx
  1D1C13A7: BF 94 73 1C 1D     mov         edi,1D1C7394h    ; "vids"
  1D1C13AC: 33 C0              xor         eax,eax
  1D1C13AE: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C13B0: 74 05              je          1D1C13B7
  1D1C13B2: B8 57 00 07 80     mov         eax,80070057h
  1D1C13B7: 5F                 pop         edi
  1D1C13B8: 5E                 pop         esi
  1D1C13B9: C2 04 00           ret         4
  1D1C13BC: 8B 01              mov         eax,dword ptr [ecx]
  1D1C13BE: 56                 push        esi
  1D1C13BF: 57                 push        edi
  1D1C13C0: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C13C4: 57                 push        edi
  1D1C13C5: FF 50 28           call        dword ptr [eax+28h]
  1D1C13C8: 85 C0              test        eax,eax
  1D1C13CA: 7C 49              jl          1D1C1415
  1D1C13CC: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C13D0: 8B 57 44           mov         edx,dword ptr [edi+44h]
  1D1C13D3: 53                 push        ebx
  1D1C13D4: 6A 04              push        4
  1D1C13D6: 8B 46 44           mov         eax,dword ptr [esi+44h]
  1D1C13D9: 83 C6 2C           add         esi,2Ch
  1D1C13DC: 59                 pop         ecx
  1D1C13DD: BF 44 73 1C 1D     mov         edi,1D1C7344h
  1D1C13E2: 33 DB              xor         ebx,ebx
  1D1C13E4: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C13E6: 5B                 pop         ebx
  1D1C13E7: 75 27              jne         1D1C1410
  1D1C13E9: 8B 48 44           mov         ecx,dword ptr [eax+44h]
  1D1C13EC: 3B 4A 44           cmp         ecx,dword ptr [edx+44h]
  1D1C13EF: 75 1F              jne         1D1C1410
  1D1C13F1: 6A 28              push        28h
  1D1C13F3: 8D 70 30           lea         esi,[eax+30h]
  1D1C13F6: 59                 pop         ecx
  1D1C13F7: 8D 7A 30           lea         edi,[edx+30h]
  1D1C13FA: 33 C0              xor         eax,eax
  1D1C13FC: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C13FE: 74 05              je          1D1C1405
  1D1C1400: 1B C0              sbb         eax,eax
  1D1C1402: 83 D8 FF           sbb         eax,0FFFFFFFFh
  1D1C1405: F7 D8              neg         eax
  1D1C1407: 1B C0              sbb         eax,eax
  1D1C1409: 25 57 00 07 80     and         eax,80070057h
  1D1C140E: EB 05              jmp         1D1C1415
  1D1C1410: B8 57 00 07 80     mov         eax,80070057h
  1D1C1415: 5F                 pop         edi
  1D1C1416: 5E                 pop         esi
  1D1C1417: C2 08 00           ret         8
  1D1C141A: 55                 push        ebp
  1D1C141B: 8B EC              mov         ebp,esp
  1D1C141D: 83 EC 10           sub         esp,10h
  1D1C1420: 56                 push        esi
  1D1C1421: 57                 push        edi
  1D1C1422: 8B F9              mov         edi,ecx
  1D1C1424: 8B 87 8C 00 00 00  mov         eax,dword ptr [edi+0000008Ch]
  1D1C142A: 83 78 18 00        cmp         dword ptr [eax+18h],0
  1D1C142E: 75 07              jne         1D1C1437
  1D1C1430: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C1435: EB 5C              jmp         1D1C1493
  1D1C1437: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1D1C143A: C7 06 01 00 00 00  mov         dword ptr [esi],1
  1D1C1440: 8B 8F 8C 00 00 00  mov         ecx,dword ptr [edi+0000008Ch]
  1D1C1446: 83 C1 34           add         ecx,34h
  1D1C1449: E8 C2 3E 00 00     call        1D1C5310
  1D1C144E: 89 46 04           mov         dword ptr [esi+4],eax
  1D1C1451: 8B 8F 8C 00 00 00  mov         ecx,dword ptr [edi+0000008Ch]
  1D1C1457: 83 79 54 00        cmp         dword ptr [ecx+54h],0
  1D1C145B: 75 0C              jne         1D1C1469
  1D1C145D: B9 A0 86 01 00     mov         ecx,186A0h
  1D1C1462: 3B C1              cmp         eax,ecx
  1D1C1464: 7D 03              jge         1D1C1469
  1D1C1466: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C1469: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C146C: 8D 55 F0           lea         edx,[ebp-10h]
  1D1C146F: 52                 push        edx
  1D1C1470: 56                 push        esi
  1D1C1471: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1473: 50                 push        eax
  1D1C1474: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C1477: 85 C0              test        eax,eax
  1D1C1479: 7C 18              jl          1D1C1493
  1D1C147B: 8B 06              mov         eax,dword ptr [esi]
  1D1C147D: 3B 45 F0           cmp         eax,dword ptr [ebp-10h]
  1D1C1480: 7F 0C              jg          1D1C148E
  1D1C1482: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C1485: 3B 45 F4           cmp         eax,dword ptr [ebp-0Ch]
  1D1C1488: 7F 04              jg          1D1C148E
  1D1C148A: 33 C0              xor         eax,eax
  1D1C148C: EB 05              jmp         1D1C1493
  1D1C148E: B8 05 40 00 80     mov         eax,80004005h
  1D1C1493: 5F                 pop         edi
  1D1C1494: 5E                 pop         esi
  1D1C1495: C9                 leave
  1D1C1496: C2 08 00           ret         8
  1D1C1499: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  1D1C149F: 33 C9              xor         ecx,ecx
  1D1C14A1: 39 48 18           cmp         dword ptr [eax+18h],ecx
  1D1C14A4: 75 07              jne         1D1C14AD
  1D1C14A6: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C14AB: EB 25              jmp         1D1C14D2
  1D1C14AD: 39 4C 24 04        cmp         dword ptr [esp+4],ecx
  1D1C14B1: 7D 07              jge         1D1C14BA
  1D1C14B3: B8 57 00 07 80     mov         eax,80070057h
  1D1C14B8: EB 18              jmp         1D1C14D2
  1D1C14BA: 7E 07              jle         1D1C14C3
  1D1C14BC: B8 03 01 04 00     mov         eax,40103h
  1D1C14C1: EB 0F              jmp         1D1C14D2
  1D1C14C3: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C14C7: 83 C0 34           add         eax,34h
  1D1C14CA: 50                 push        eax
  1D1C14CB: E8 20 3E 00 00     call        1D1C52F0
  1D1C14D0: 33 C0              xor         eax,eax
  1D1C14D2: C2 08 00           ret         8
  1D1C14D5: 55                 push        ebp
  1D1C14D6: 8B EC              mov         ebp,esp
  1D1C14D8: 53                 push        ebx
  1D1C14D9: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  1D1C14DC: 56                 push        esi
  1D1C14DD: 8D 43 04           lea         eax,[ebx+4]
  1D1C14E0: 50                 push        eax
  1D1C14E1: 89 45 08           mov         dword ptr [ebp+8],eax
  1D1C14E4: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C14EA: 83 7B 20 00        cmp         dword ptr [ebx+20h],0
  1D1C14EE: 74 21              je          1D1C1511
  1D1C14F0: 8B 4B 38           mov         ecx,dword ptr [ebx+38h]
  1D1C14F3: 8B 73 1C           mov         esi,dword ptr [ebx+1Ch]
  1D1C14F6: 8B C1              mov         eax,ecx
  1D1C14F8: 57                 push        edi
  1D1C14F9: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  1D1C14FC: C1 E9 02           shr         ecx,2
  1D1C14FF: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C1501: 8B C8              mov         ecx,eax
  1D1C1503: 83 E1 03           and         ecx,3
  1D1C1506: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C1508: 83 63 20 00        and         dword ptr [ebx+20h],0
  1D1C150C: 33 F6              xor         esi,esi
  1D1C150E: 5F                 pop         edi
  1D1C150F: EB 03              jmp         1D1C1514
  1D1C1511: 6A 01              push        1
  1D1C1513: 5E                 pop         esi
  1D1C1514: FF 75 08           push        dword ptr [ebp+8]
  1D1C1517: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C151D: 8B C6              mov         eax,esi
  1D1C151F: 5E                 pop         esi
  1D1C1520: 5B                 pop         ebx
  1D1C1521: 5D                 pop         ebp
  1D1C1522: C2 08 00           ret         8
  1D1C1525: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1D1C1529: 56                 push        esi
  1D1C152A: 57                 push        edi
  1D1C152B: 6A 0D              push        0Dh
  1D1C152D: 59                 pop         ecx
  1D1C152E: 33 C0              xor         eax,eax
  1D1C1530: 8B FA              mov         edi,edx
  1D1C1532: 6A 0A              push        0Ah
  1D1C1534: F3 AB              rep stos    dword ptr es:[edi]
  1D1C1536: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C153A: 66 AB              stos        word ptr es:[edi]
  1D1C153C: 8D 42 0E           lea         eax,[edx+0Eh]
  1D1C153F: 8D 71 24           lea         esi,[ecx+24h]
  1D1C1542: 59                 pop         ecx
  1D1C1543: 8B F8              mov         edi,eax
  1D1C1545: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C1547: 66 C7 02 42 4D     mov         word ptr [edx],4D42h
  1D1C154C: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  1D1C154F: 6A 36              push        36h
  1D1C1551: 58                 pop         eax
  1D1C1552: 5F                 pop         edi
  1D1C1553: 03 C8              add         ecx,eax
  1D1C1555: 89 42 0A           mov         dword ptr [edx+0Ah],eax
  1D1C1558: 89 4A 02           mov         dword ptr [edx+2],ecx
  1D1C155B: 33 C0              xor         eax,eax
  1D1C155D: 5E                 pop         esi
  1D1C155E: C2 08 00           ret         8

; === EXPORT: DllRegisterServer ===
  1D1C1561: 6A 01              push        1
  1D1C1563: E8 A8 43 00 00     call        1D1C5910
  1D1C1568: C3                 ret

; === EXPORT: DllUnregisterServer ===
  1D1C1569: 6A 00              push        0
  1D1C156B: E8 A0 43 00 00     call        1D1C5910
  1D1C1570: C3                 ret
  1D1C1571: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C1576: E9 F1 FA FF FF     jmp         1D1C106C
  1D1C157B: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C1580: E9 FE FA FF FF     jmp         1D1C1083
  1D1C1585: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C158A: E9 04 FB FF FF     jmp         1D1C1093
  1D1C158F: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1D1C1597: E9 D0 FA FF FF     jmp         1D1C106C
  1D1C159C: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1D1C15A4: E9 DA FA FF FF     jmp         1D1C1083
  1D1C15A9: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1D1C15B1: E9 DD FA FF FF     jmp         1D1C1093
  1D1C15B6: CC                 int         3
  1D1C15B7: CC                 int         3
  1D1C15B8: CC                 int         3
  1D1C15B9: CC                 int         3
  1D1C15BA: CC                 int         3
  1D1C15BB: CC                 int         3
  1D1C15BC: CC                 int         3
  1D1C15BD: CC                 int         3
  1D1C15BE: CC                 int         3
  1D1C15BF: CC                 int         3
  1D1C15C0: 56                 push        esi
  1D1C15C1: 8B F1              mov         esi,ecx
  1D1C15C3: 57                 push        edi
  1D1C15C4: 6A 00              push        0
  1D1C15C6: 8D 7E 04           lea         edi,[esi+4]
  1D1C15C9: 8B CF              mov         ecx,edi
  1D1C15CB: E8 70 3B 00 00     call        1D1C5140
  1D1C15D0: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C15D4: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  1D1C15DB: 89 07              mov         dword ptr [edi],eax
  1D1C15DD: C7 06 30 72 1C 1D  mov         dword ptr [esi],1D1C7230h
  1D1C15E3: 8B C6              mov         eax,esi
  1D1C15E5: 5F                 pop         edi
  1D1C15E6: 5E                 pop         esi
  1D1C15E7: C2 04 00           ret         4
  1D1C15EA: 90                 nop
  1D1C15EB: 90                 nop
  1D1C15EC: 90                 nop
  1D1C15ED: 90                 nop
  1D1C15EE: 90                 nop
  1D1C15EF: 90                 nop
  1D1C15F0: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C15F4: 56                 push        esi
  1D1C15F5: 85 C0              test        eax,eax
  1D1C15F7: 57                 push        edi
  1D1C15F8: 75 0A              jne         1D1C1604
  1D1C15FA: 5F                 pop         edi
  1D1C15FB: B8 03 40 00 80     mov         eax,80004003h
  1D1C1600: 5E                 pop         esi
  1D1C1601: C2 0C 00           ret         0Ch
  1D1C1604: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C1608: 53                 push        ebx
  1D1C1609: B9 04 00 00 00     mov         ecx,4
  1D1C160E: BF 98 75 1C 1D     mov         edi,1D1C7598h
  1D1C1613: 8B F2              mov         esi,edx
  1D1C1615: 33 DB              xor         ebx,ebx
  1D1C1617: C7 00 00 00 00 00  mov         dword ptr [eax],0
  1D1C161D: 5B                 pop         ebx
  1D1C161E: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1620: 74 1C              je          1D1C163E
  1D1C1622: 8B F2              mov         esi,edx
  1D1C1624: B9 04 00 00 00     mov         ecx,4
  1D1C1629: BF 88 75 1C 1D     mov         edi,1D1C7588h
  1D1C162E: 33 D2              xor         edx,edx
  1D1C1630: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1632: 74 0A              je          1D1C163E
  1D1C1634: 5F                 pop         edi
  1D1C1635: B8 02 40 00 80     mov         eax,80004002h
  1D1C163A: 5E                 pop         esi
  1D1C163B: C2 0C 00           ret         0Ch
  1D1C163E: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C1642: 89 08              mov         dword ptr [eax],ecx
  1D1C1644: 51                 push        ecx
  1D1C1645: 8B 01              mov         eax,dword ptr [ecx]
  1D1C1647: FF 50 04           call        dword ptr [eax+4]
  1D1C164A: 5F                 pop         edi
  1D1C164B: 33 C0              xor         eax,eax
  1D1C164D: 5E                 pop         esi
  1D1C164E: C2 0C 00           ret         0Ch
  1D1C1651: 90                 nop
  1D1C1652: 90                 nop
  1D1C1653: 90                 nop
  1D1C1654: 90                 nop
  1D1C1655: 90                 nop
  1D1C1656: 90                 nop
  1D1C1657: 90                 nop
  1D1C1658: 90                 nop
  1D1C1659: 90                 nop
  1D1C165A: 90                 nop
  1D1C165B: 90                 nop
  1D1C165C: 90                 nop
  1D1C165D: 90                 nop
  1D1C165E: 90                 nop
  1D1C165F: 90                 nop
  1D1C1660: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C1664: 8B 48 08           mov         ecx,dword ptr [eax+8]
  1D1C1667: 41                 inc         ecx
  1D1C1668: 89 48 08           mov         dword ptr [eax+8],ecx
  1D1C166B: 8B C1              mov         eax,ecx
  1D1C166D: C2 04 00           ret         4
  1D1C1670: 56                 push        esi
  1D1C1671: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C1675: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C1678: 48                 dec         eax
  1D1C1679: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C167C: 75 16              jne         1D1C1694
  1D1C167E: 85 F6              test        esi,esi
  1D1C1680: 74 10              je          1D1C1692
  1D1C1682: 8B CE              mov         ecx,esi
  1D1C1684: E8 17 00 00 00     call        1D1C16A0
  1D1C1689: 56                 push        esi
  1D1C168A: E8 47 47 00 00     call        1D1C5DD6
  1D1C168F: 83 C4 04           add         esp,4
  1D1C1692: 33 C0              xor         eax,eax
  1D1C1694: 5E                 pop         esi
  1D1C1695: C2 04 00           ret         4
  1D1C1698: 90                 nop
  1D1C1699: 90                 nop
  1D1C169A: 90                 nop
  1D1C169B: 90                 nop
  1D1C169C: 90                 nop
  1D1C169D: 90                 nop
  1D1C169E: 90                 nop
  1D1C169F: 90                 nop
  1D1C16A0: 85 C9              test        ecx,ecx
  1D1C16A2: 74 05              je          1D1C16A9
  1D1C16A4: 83 C1 04           add         ecx,4
  1D1C16A7: EB 02              jmp         1D1C16AB
  1D1C16A9: 33 C9              xor         ecx,ecx
  1D1C16AB: E9 B0 3A 00 00     jmp         1D1C5160
  1D1C16B0: 53                 push        ebx
  1D1C16B1: 55                 push        ebp
  1D1C16B2: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  1D1C16B6: 56                 push        esi
  1D1C16B7: 85 ED              test        ebp,ebp
  1D1C16B9: 75 0B              jne         1D1C16C6
  1D1C16BB: 5E                 pop         esi
  1D1C16BC: 5D                 pop         ebp
  1D1C16BD: B8 03 40 00 80     mov         eax,80004003h
  1D1C16C2: 5B                 pop         ebx
  1D1C16C3: C2 10 00           ret         10h
  1D1C16C6: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C16CA: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C16CE: 85 D2              test        edx,edx
  1D1C16D0: 74 1F              je          1D1C16F1
  1D1C16D2: 57                 push        edi
  1D1C16D3: B9 04 00 00 00     mov         ecx,4
  1D1C16D8: BF 98 75 1C 1D     mov         edi,1D1C7598h
  1D1C16DD: 8B F3              mov         esi,ebx
  1D1C16DF: 33 C0              xor         eax,eax
  1D1C16E1: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C16E3: 5F                 pop         edi
  1D1C16E4: 74 0B              je          1D1C16F1
  1D1C16E6: 5E                 pop         esi
  1D1C16E7: 5D                 pop         ebp
  1D1C16E8: B8 02 40 00 80     mov         eax,80004002h
  1D1C16ED: 5B                 pop         ebx
  1D1C16EE: C2 10 00           ret         10h
  1D1C16F1: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C16F5: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  1D1C16FD: 8B 41 04           mov         eax,dword ptr [ecx+4]
  1D1C1700: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  1D1C1704: 85 C9              test        ecx,ecx
  1D1C1706: 74 17              je          1D1C171F
  1D1C1708: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  1D1C170C: 51                 push        ecx
  1D1C170D: 52                 push        edx
  1D1C170E: FF 50 08           call        dword ptr [eax+8]
  1D1C1711: 8B F0              mov         esi,eax
  1D1C1713: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C1717: 85 F6              test        esi,esi
  1D1C1719: 75 0F              jne         1D1C172A
  1D1C171B: 85 C0              test        eax,eax
  1D1C171D: 7C 3D              jl          1D1C175C
  1D1C171F: 5E                 pop         esi
  1D1C1720: 5D                 pop         ebp
  1D1C1721: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C1726: 5B                 pop         ebx
  1D1C1727: C2 10 00           ret         10h
  1D1C172A: 85 C0              test        eax,eax
  1D1C172C: 7D 13              jge         1D1C1741
  1D1C172E: 8B 16              mov         edx,dword ptr [esi]
  1D1C1730: 6A 01              push        1
  1D1C1732: 8B CE              mov         ecx,esi
  1D1C1734: FF 52 0C           call        dword ptr [edx+0Ch]
  1D1C1737: 5E                 pop         esi
  1D1C1738: 5D                 pop         ebp
  1D1C1739: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C173D: 5B                 pop         ebx
  1D1C173E: C2 10 00           ret         10h
  1D1C1741: 8B 06              mov         eax,dword ptr [esi]
  1D1C1743: 56                 push        esi
  1D1C1744: FF 50 04           call        dword ptr [eax+4]
  1D1C1747: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C1749: 55                 push        ebp
  1D1C174A: 53                 push        ebx
  1D1C174B: 56                 push        esi
  1D1C174C: FF 11              call        dword ptr [ecx]
  1D1C174E: 56                 push        esi
  1D1C174F: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1D1C1753: 8B 16              mov         edx,dword ptr [esi]
  1D1C1755: FF 52 08           call        dword ptr [edx+8]
  1D1C1758: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C175C: 5E                 pop         esi
  1D1C175D: 5D                 pop         ebp
  1D1C175E: 5B                 pop         ebx
  1D1C175F: C2 10 00           ret         10h
  1D1C1762: 90                 nop
  1D1C1763: 90                 nop
  1D1C1764: 90                 nop
  1D1C1765: 90                 nop
  1D1C1766: 90                 nop
  1D1C1767: 90                 nop
  1D1C1768: 90                 nop
  1D1C1769: 90                 nop
  1D1C176A: 90                 nop
  1D1C176B: 90                 nop
  1D1C176C: 90                 nop
  1D1C176D: 90                 nop
  1D1C176E: 90                 nop
  1D1C176F: 90                 nop
  1D1C1770: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C1774: 85 C0              test        eax,eax
  1D1C1776: A1 3C 81 1C 1D     mov         eax,dword ptr ds:[1D1C813Ch]
  1D1C177B: 74 0B              je          1D1C1788
  1D1C177D: 40                 inc         eax
  1D1C177E: A3 3C 81 1C 1D     mov         dword ptr ds:[1D1C813Ch],eax
  1D1C1783: 33 C0              xor         eax,eax
  1D1C1785: C2 08 00           ret         8
  1D1C1788: 48                 dec         eax
  1D1C1789: A3 3C 81 1C 1D     mov         dword ptr ds:[1D1C813Ch],eax
  1D1C178E: 33 C0              xor         eax,eax
  1D1C1790: C2 08 00           ret         8
  1D1C1793: 90                 nop
  1D1C1794: 90                 nop
  1D1C1795: 90                 nop
  1D1C1796: 90                 nop
  1D1C1797: 90                 nop
  1D1C1798: 90                 nop
  1D1C1799: 90                 nop
  1D1C179A: 90                 nop
  1D1C179B: 90                 nop
  1D1C179C: 90                 nop
  1D1C179D: 90                 nop
  1D1C179E: 90                 nop
  1D1C179F: 90                 nop

; === EXPORT: DllGetClassObject ===
  1D1C17A0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C17A4: 53                 push        ebx
  1D1C17A5: 55                 push        ebp
  1D1C17A6: 56                 push        esi
  1D1C17A7: 57                 push        edi
  1D1C17A8: B9 04 00 00 00     mov         ecx,4
  1D1C17AD: BF 98 75 1C 1D     mov         edi,1D1C7598h
  1D1C17B2: 8B F0              mov         esi,eax
  1D1C17B4: 33 D2              xor         edx,edx
  1D1C17B6: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C17B8: 74 1E              je          1D1C17D8
  1D1C17BA: 8B F0              mov         esi,eax
  1D1C17BC: B9 04 00 00 00     mov         ecx,4
  1D1C17C1: BF 88 75 1C 1D     mov         edi,1D1C7588h
  1D1C17C6: 33 C0              xor         eax,eax
  1D1C17C8: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C17CA: 74 0C              je          1D1C17D8
  1D1C17CC: 5F                 pop         edi
  1D1C17CD: 5E                 pop         esi
  1D1C17CE: 5D                 pop         ebp
  1D1C17CF: B8 02 40 00 80     mov         eax,80004002h
  1D1C17D4: 5B                 pop         ebx
  1D1C17D5: C2 0C 00           ret         0Ch
  1D1C17D8: 8B 15 14 80 1C 1D  mov         edx,dword ptr ds:[1D1C8014h]
  1D1C17DE: 33 C0              xor         eax,eax
  1D1C17E0: 85 D2              test        edx,edx
  1D1C17E2: 7E 1F              jle         1D1C1803
  1D1C17E4: BB 00 80 1C 1D     mov         ebx,1D1C8000h
  1D1C17E9: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C17ED: 8B 73 04           mov         esi,dword ptr [ebx+4]
  1D1C17F0: B9 04 00 00 00     mov         ecx,4
  1D1C17F5: 33 ED              xor         ebp,ebp
  1D1C17F7: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C17F9: 74 14              je          1D1C180F
  1D1C17FB: 40                 inc         eax
  1D1C17FC: 83 C3 14           add         ebx,14h
  1D1C17FF: 3B C2              cmp         eax,edx
  1D1C1801: 7C E6              jl          1D1C17E9
  1D1C1803: 5F                 pop         edi
  1D1C1804: 5E                 pop         esi
  1D1C1805: 5D                 pop         ebp
  1D1C1806: B8 11 01 04 80     mov         eax,80040111h
  1D1C180B: 5B                 pop         ebx
  1D1C180C: C2 0C 00           ret         0Ch
  1D1C180F: 6A 0C              push        0Ch
  1D1C1811: E8 C6 45 00 00     call        1D1C5DDC
  1D1C1816: 83 C4 04           add         esp,4
  1D1C1819: 85 C0              test        eax,eax
  1D1C181B: 74 0A              je          1D1C1827
  1D1C181D: 53                 push        ebx
  1D1C181E: 8B C8              mov         ecx,eax
  1D1C1820: E8 9B FD FF FF     call        1D1C15C0
  1D1C1825: EB 02              jmp         1D1C1829
  1D1C1827: 33 C0              xor         eax,eax
  1D1C1829: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  1D1C182D: 85 C0              test        eax,eax
  1D1C182F: 89 01              mov         dword ptr [ecx],eax
  1D1C1831: 75 0C              jne         1D1C183F
  1D1C1833: 5F                 pop         edi
  1D1C1834: 5E                 pop         esi
  1D1C1835: 5D                 pop         ebp
  1D1C1836: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C183B: 5B                 pop         ebx
  1D1C183C: C2 0C 00           ret         0Ch
  1D1C183F: 8B 10              mov         edx,dword ptr [eax]
  1D1C1841: 50                 push        eax
  1D1C1842: FF 52 04           call        dword ptr [edx+4]
  1D1C1845: 5F                 pop         edi
  1D1C1846: 5E                 pop         esi
  1D1C1847: 5D                 pop         ebp
  1D1C1848: 33 C0              xor         eax,eax
  1D1C184A: 5B                 pop         ebx
  1D1C184B: C2 0C 00           ret         0Ch
  1D1C184E: 90                 nop
  1D1C184F: 90                 nop
  1D1C1850: A1 14 80 1C 1D     mov         eax,dword ptr ds:[1D1C8014h]
  1D1C1855: 57                 push        edi
  1D1C1856: 33 FF              xor         edi,edi
  1D1C1858: 85 C0              test        eax,eax
  1D1C185A: 7E 27              jle         1D1C1883
  1D1C185C: 53                 push        ebx
  1D1C185D: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  1D1C1861: 56                 push        esi
  1D1C1862: BE 0C 80 1C 1D     mov         esi,1D1C800Ch
  1D1C1867: 8B 06              mov         eax,dword ptr [esi]
  1D1C1869: 85 C0              test        eax,eax
  1D1C186B: 74 07              je          1D1C1874
  1D1C186D: 8B 4E F8           mov         ecx,dword ptr [esi-8]
  1D1C1870: 51                 push        ecx
  1D1C1871: 53                 push        ebx
  1D1C1872: FF D0              call        eax
  1D1C1874: A1 14 80 1C 1D     mov         eax,dword ptr ds:[1D1C8014h]
  1D1C1879: 47                 inc         edi
  1D1C187A: 83 C6 14           add         esi,14h
  1D1C187D: 3B F8              cmp         edi,eax
  1D1C187F: 7C E6              jl          1D1C1867
  1D1C1881: 5E                 pop         esi
  1D1C1882: 5B                 pop         ebx
  1D1C1883: 5F                 pop         edi
  1D1C1884: C3                 ret
  1D1C1885: 90                 nop
  1D1C1886: 90                 nop
  1D1C1887: 90                 nop
  1D1C1888: 90                 nop
  1D1C1889: 90                 nop
  1D1C188A: 90                 nop
  1D1C188B: 90                 nop
  1D1C188C: 90                 nop
  1D1C188D: 90                 nop
  1D1C188E: 90                 nop
  1D1C188F: 90                 nop

; === EXPORT: DllCanUnloadNow ===
  1D1C1890: A1 3C 81 1C 1D     mov         eax,dword ptr ds:[1D1C813Ch]
  1D1C1895: 85 C0              test        eax,eax
  1D1C1897: 7F 0C              jg          1D1C18A5
  1D1C1899: A1 44 81 1C 1D     mov         eax,dword ptr ds:[1D1C8144h]
  1D1C189E: 85 C0              test        eax,eax
  1D1C18A0: 75 03              jne         1D1C18A5
  1D1C18A2: 33 C0              xor         eax,eax
  1D1C18A4: C3                 ret
  1D1C18A5: B8 01 00 00 00     mov         eax,1
  1D1C18AA: C3                 ret
  1D1C18AB: 90                 nop
  1D1C18AC: 90                 nop
  1D1C18AD: 90                 nop
  1D1C18AE: 90                 nop
  1D1C18AF: 90                 nop
  1D1C18B0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C18B4: 83 E8 00           sub         eax,0
  1D1C18B7: 74 55              je          1D1C190E
  1D1C18B9: 48                 dec         eax
  1D1C18BA: 75 5C              jne         1D1C1918
  1D1C18BC: 56                 push        esi
  1D1C18BD: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C18C1: 56                 push        esi
  1D1C18C2: FF 15 30 70 1C 1D  call        dword ptr ds:[1D1C7030h]    ; KERNEL32.dll!DisableThreadLibraryCalls
  1D1C18C8: 68 A8 80 1C 1D     push        1D1C80A8h
  1D1C18CD: C7 05 A4 80 1C 1D  mov         dword ptr ds:[1D1C80A4h],1
            01 00 00 00
  1D1C18D7: C7 05 A8 80 1C 1D  mov         dword ptr ds:[1D1C80A8h],94h
            94 00 00 00
  1D1C18E1: FF 15 3C 70 1C 1D  call        dword ptr ds:[1D1C703Ch]    ; KERNEL32.dll!GetVersionExA
  1D1C18E7: 85 C0              test        eax,eax
  1D1C18E9: 74 0A              je          1D1C18F5
  1D1C18EB: A1 B8 80 1C 1D     mov         eax,dword ptr ds:[1D1C80B8h]
  1D1C18F0: A3 A4 80 1C 1D     mov         dword ptr ds:[1D1C80A4h],eax
  1D1C18F5: 6A 01              push        1
  1D1C18F7: 89 35 A0 80 1C 1D  mov         dword ptr ds:[1D1C80A0h],esi
  1D1C18FD: E8 4E FF FF FF     call        1D1C1850
  1D1C1902: 83 C4 04           add         esp,4
  1D1C1905: B8 01 00 00 00     mov         eax,1
  1D1C190A: 5E                 pop         esi
  1D1C190B: C2 0C 00           ret         0Ch
  1D1C190E: 6A 00              push        0
  1D1C1910: E8 3B FF FF FF     call        1D1C1850
  1D1C1915: 83 C4 04           add         esp,4
  1D1C1918: B8 01 00 00 00     mov         eax,1
  1D1C191D: C2 0C 00           ret         0Ch
  1D1C1920: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C1924: 50                 push        eax
  1D1C1925: 68 C4 72 1C 1D     push        1D1C72C4h
  1D1C192A: 6A 01              push        1
  1D1C192C: 6A 00              push        0
  1D1C192E: 68 54 73 1C 1D     push        1D1C7354h
  1D1C1933: FF 15 80 70 1C 1D  call        dword ptr ds:[1D1C7080h]    ; ole32.dll!CoCreateInstance
  1D1C1939: C2 04 00           ret         4
  1D1C193C: 90                 nop
  1D1C193D: 90                 nop
  1D1C193E: 90                 nop
  1D1C193F: 90                 nop
  1D1C1940: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1944: 56                 push        esi
  1D1C1945: 8D 44 24 14        lea         eax,[esp+14h]
  1D1C1949: 57                 push        edi
  1D1C194A: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1D1C194E: 50                 push        eax
  1D1C194F: 68 98 75 1C 1D     push        1D1C7598h
  1D1C1954: 6A 01              push        1
  1D1C1956: 51                 push        ecx
  1D1C1957: 68 74 73 1C 1D     push        1D1C7374h
  1D1C195C: C7 07 00 00 00 00  mov         dword ptr [edi],0
  1D1C1962: FF 15 80 70 1C 1D  call        dword ptr ds:[1D1C7080h]    ; ole32.dll!CoCreateInstance
  1D1C1968: 85 C0              test        eax,eax
  1D1C196A: 7C 63              jl          1D1C19CF
  1D1C196C: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C1970: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  1D1C1974: 51                 push        ecx
  1D1C1975: 68 44 72 1C 1D     push        1D1C7244h
  1D1C197A: 8B 10              mov         edx,dword ptr [eax]
  1D1C197C: 50                 push        eax
  1D1C197D: FF 12              call        dword ptr [edx]
  1D1C197F: 8B F0              mov         esi,eax
  1D1C1981: 85 F6              test        esi,esi
  1D1C1983: 7D 11              jge         1D1C1996
  1D1C1985: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C1989: 50                 push        eax
  1D1C198A: 8B 10              mov         edx,dword ptr [eax]
  1D1C198C: FF 52 08           call        dword ptr [edx+8]
  1D1C198F: 8B C6              mov         eax,esi
  1D1C1991: 5F                 pop         edi
  1D1C1992: 5E                 pop         esi
  1D1C1993: C2 10 00           ret         10h
  1D1C1996: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C199A: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C199E: 52                 push        edx
  1D1C199F: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C19A3: 8B 08              mov         ecx,dword ptr [eax]
  1D1C19A5: 52                 push        edx
  1D1C19A6: 50                 push        eax
  1D1C19A7: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C19AA: 8B F0              mov         esi,eax
  1D1C19AC: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C19B0: 50                 push        eax
  1D1C19B1: 8B 08              mov         ecx,dword ptr [eax]
  1D1C19B3: FF 51 08           call        dword ptr [ecx+8]
  1D1C19B6: 85 F6              test        esi,esi
  1D1C19B8: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C19BC: 7D 0D              jge         1D1C19CB
  1D1C19BE: 8B 10              mov         edx,dword ptr [eax]
  1D1C19C0: 50                 push        eax
  1D1C19C1: FF 52 08           call        dword ptr [edx+8]
  1D1C19C4: 8B C6              mov         eax,esi
  1D1C19C6: 5F                 pop         edi
  1D1C19C7: 5E                 pop         esi
  1D1C19C8: C2 10 00           ret         10h
  1D1C19CB: 89 07              mov         dword ptr [edi],eax
  1D1C19CD: 33 C0              xor         eax,eax
  1D1C19CF: 5F                 pop         edi
  1D1C19D0: 5E                 pop         esi
  1D1C19D1: C2 10 00           ret         10h
  1D1C19D4: 90                 nop
  1D1C19D5: 90                 nop
  1D1C19D6: 90                 nop
  1D1C19D7: 90                 nop
  1D1C19D8: 90                 nop
  1D1C19D9: 90                 nop
  1D1C19DA: 90                 nop
  1D1C19DB: 90                 nop
  1D1C19DC: 90                 nop
  1D1C19DD: 90                 nop
  1D1C19DE: 90                 nop
  1D1C19DF: 90                 nop
  1D1C19E0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C19E4: 56                 push        esi
  1D1C19E5: 57                 push        edi
  1D1C19E6: B9 04 00 00 00     mov         ecx,4
  1D1C19EB: BF E4 72 1C 1D     mov         edi,1D1C72E4h
  1D1C19F0: 8B F0              mov         esi,eax
  1D1C19F2: 33 D2              xor         edx,edx
  1D1C19F4: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C19F6: 75 2D              jne         1D1C1A25
  1D1C19F8: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C19FC: 85 C0              test        eax,eax
  1D1C19FE: 74 13              je          1D1C1A13
  1D1C1A00: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C1A04: 83 C0 0C           add         eax,0Ch
  1D1C1A07: 51                 push        ecx
  1D1C1A08: 50                 push        eax
  1D1C1A09: E8 72 38 00 00     call        1D1C5280
  1D1C1A0E: 5F                 pop         edi
  1D1C1A0F: 5E                 pop         esi
  1D1C1A10: C2 0C 00           ret         0Ch
  1D1C1A13: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C1A17: 33 C0              xor         eax,eax
  1D1C1A19: 51                 push        ecx
  1D1C1A1A: 50                 push        eax
  1D1C1A1B: E8 60 38 00 00     call        1D1C5280
  1D1C1A20: 5F                 pop         edi
  1D1C1A21: 5E                 pop         esi
  1D1C1A22: C2 0C 00           ret         0Ch
  1D1C1A25: B9 04 00 00 00     mov         ecx,4
  1D1C1A2A: BF F4 72 1C 1D     mov         edi,1D1C72F4h
  1D1C1A2F: 8B F0              mov         esi,eax
  1D1C1A31: 33 D2              xor         edx,edx
  1D1C1A33: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1A35: 74 C1              je          1D1C19F8
  1D1C1A37: B9 04 00 00 00     mov         ecx,4
  1D1C1A3C: BF A8 75 1C 1D     mov         edi,1D1C75A8h
  1D1C1A41: 8B F0              mov         esi,eax
  1D1C1A43: 33 D2              xor         edx,edx
  1D1C1A45: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1A47: 74 AF              je          1D1C19F8
  1D1C1A49: B9 04 00 00 00     mov         ecx,4
  1D1C1A4E: BF A4 72 1C 1D     mov         edi,1D1C72A4h
  1D1C1A53: 8B F0              mov         esi,eax
  1D1C1A55: 33 D2              xor         edx,edx
  1D1C1A57: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C1A59: 75 1B              jne         1D1C1A76
  1D1C1A5B: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C1A5F: 85 C0              test        eax,eax
  1D1C1A61: 74 B0              je          1D1C1A13
  1D1C1A63: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C1A67: 83 C0 10           add         eax,10h
  1D1C1A6A: 51                 push        ecx
  1D1C1A6B: 50                 push        eax
  1D1C1A6C: E8 0F 38 00 00     call        1D1C5280
  1D1C1A71: 5F                 pop         edi
  1D1C1A72: 5E                 pop         esi
  1D1C1A73: C2 0C 00           ret         0Ch
  1D1C1A76: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C1A7A: 52                 push        edx
  1D1C1A7B: 50                 push        eax
  1D1C1A7C: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C1A80: 50                 push        eax
  1D1C1A81: E8 4A 37 00 00     call        1D1C51D0
  1D1C1A86: 5F                 pop         edi
  1D1C1A87: 5E                 pop         esi
  1D1C1A88: C2 0C 00           ret         0Ch
  1D1C1A8B: 90                 nop
  1D1C1A8C: 90                 nop
  1D1C1A8D: 90                 nop
  1D1C1A8E: 90                 nop
  1D1C1A8F: 90                 nop
  1D1C1A90: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C1A94: 56                 push        esi
  1D1C1A95: 8B F1              mov         esi,ecx
  1D1C1A97: 57                 push        edi
  1D1C1A98: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C1A9C: 50                 push        eax
  1D1C1A9D: 51                 push        ecx
  1D1C1A9E: 8B CE              mov         ecx,esi
  1D1C1AA0: E8 EB 36 00 00     call        1D1C5190
  1D1C1AA5: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C1AA9: 33 C0              xor         eax,eax
  1D1C1AAB: 89 46 14           mov         dword ptr [esi+14h],eax
  1D1C1AAE: 89 46 18           mov         dword ptr [esi+18h],eax
  1D1C1AB1: 89 46 20           mov         dword ptr [esi+20h],eax
  1D1C1AB4: 89 46 24           mov         dword ptr [esi+24h],eax
  1D1C1AB7: 8B 39              mov         edi,dword ptr [ecx]
  1D1C1AB9: 8D 56 28           lea         edx,[esi+28h]
  1D1C1ABC: 89 7E 28           mov         dword ptr [esi+28h],edi
  1D1C1ABF: 8B 79 04           mov         edi,dword ptr [ecx+4]
  1D1C1AC2: 89 7A 04           mov         dword ptr [edx+4],edi
  1D1C1AC5: 8B 79 08           mov         edi,dword ptr [ecx+8]
  1D1C1AC8: 89 7A 08           mov         dword ptr [edx+8],edi
  1D1C1ACB: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C1ACE: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  1D1C1AD1: 89 46 40           mov         dword ptr [esi+40h],eax
  1D1C1AD4: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1D1C1AD7: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C1ADB: 89 46 44           mov         dword ptr [esi+44h],eax
  1D1C1ADE: 89 56 38           mov         dword ptr [esi+38h],edx
  1D1C1AE1: C7 46 48 01 00 00  mov         dword ptr [esi+48h],1
            00
  1D1C1AE8: 8B C6              mov         eax,esi
  1D1C1AEA: 5F                 pop         edi
  1D1C1AEB: 5E                 pop         esi
  1D1C1AEC: C2 10 00           ret         10h
  1D1C1AEF: 90                 nop
  1D1C1AF0: 8B 01              mov         eax,dword ptr [ecx]
  1D1C1AF2: 50                 push        eax
  1D1C1AF3: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1AF9: C3                 ret
  1D1C1AFA: 90                 nop
  1D1C1AFB: 90                 nop
  1D1C1AFC: 90                 nop
  1D1C1AFD: 90                 nop
  1D1C1AFE: 90                 nop
  1D1C1AFF: 90                 nop
  1D1C1B00: 6A FF              push        0FFFFFFFFh
  1D1C1B02: 68 48 5F 1C 1D     push        1D1C5F48h
  1D1C1B07: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1B0D: 50                 push        eax
  1D1C1B0E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1B15: 51                 push        ecx
  1D1C1B16: 56                 push        esi
  1D1C1B17: 8B F1              mov         esi,ecx
  1D1C1B19: 89 74 24 04        mov         dword ptr [esp+4],esi
  1D1C1B1D: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  1D1C1B20: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C1B28: 50                 push        eax
  1D1C1B29: E8 A8 42 00 00     call        1D1C5DD6
  1D1C1B2E: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C1B31: 83 C4 04           add         esp,4
  1D1C1B34: 85 C0              test        eax,eax
  1D1C1B36: 74 0D              je          1D1C1B45
  1D1C1B38: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1B3A: 50                 push        eax
  1D1C1B3B: FF 51 08           call        dword ptr [ecx+8]
  1D1C1B3E: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  1D1C1B45: 85 F6              test        esi,esi
  1D1C1B47: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1D1C1B4F: 74 05              je          1D1C1B56
  1D1C1B51: 8D 4E 04           lea         ecx,[esi+4]
  1D1C1B54: EB 02              jmp         1D1C1B58
  1D1C1B56: 33 C9              xor         ecx,ecx
  1D1C1B58: E8 03 36 00 00     call        1D1C5160
  1D1C1B5D: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C1B61: 5E                 pop         esi
  1D1C1B62: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1B69: 83 C4 10           add         esp,10h
  1D1C1B6C: C3                 ret
  1D1C1B6D: 90                 nop
  1D1C1B6E: 90                 nop
  1D1C1B6F: 90                 nop
  1D1C1B70: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C1B74: 85 C0              test        eax,eax
  1D1C1B76: 75 08              jne         1D1C1B80
  1D1C1B78: B8 03 40 00 80     mov         eax,80004003h
  1D1C1B7D: C2 08 00           ret         8
  1D1C1B80: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1B84: 83 C1 1C           add         ecx,1Ch
  1D1C1B87: 8B 11              mov         edx,dword ptr [ecx]
  1D1C1B89: 89 10              mov         dword ptr [eax],edx
  1D1C1B8B: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1D1C1B8E: 89 50 04           mov         dword ptr [eax+4],edx
  1D1C1B91: 8B 51 08           mov         edx,dword ptr [ecx+8]
  1D1C1B94: 89 50 08           mov         dword ptr [eax+8],edx
  1D1C1B97: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C1B9A: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  1D1C1B9D: 33 C0              xor         eax,eax
  1D1C1B9F: C2 08 00           ret         8
  1D1C1BA2: 90                 nop
  1D1C1BA3: 90                 nop
  1D1C1BA4: 90                 nop
  1D1C1BA5: 90                 nop
  1D1C1BA6: 90                 nop
  1D1C1BA7: 90                 nop
  1D1C1BA8: 90                 nop
  1D1C1BA9: 90                 nop
  1D1C1BAA: 90                 nop
  1D1C1BAB: 90                 nop
  1D1C1BAC: 90                 nop
  1D1C1BAD: 90                 nop
  1D1C1BAE: 90                 nop
  1D1C1BAF: 90                 nop
  1D1C1BB0: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C1BB4: 85 C0              test        eax,eax
  1D1C1BB6: 75 08              jne         1D1C1BC0
  1D1C1BB8: B8 03 40 00 80     mov         eax,80004003h
  1D1C1BBD: C2 0C 00           ret         0Ch
  1D1C1BC0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1BC4: 8B 51 08           mov         edx,dword ptr [ecx+8]
  1D1C1BC7: 89 10              mov         dword ptr [eax],edx
  1D1C1BC9: 33 C0              xor         eax,eax
  1D1C1BCB: C2 0C 00           ret         0Ch
  1D1C1BCE: 90                 nop
  1D1C1BCF: 90                 nop
  1D1C1BD0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1BD6: 6A FF              push        0FFFFFFFFh
  1D1C1BD8: 68 68 5F 1C 1D     push        1D1C5F68h
  1D1C1BDD: 50                 push        eax
  1D1C1BDE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1BE5: 53                 push        ebx
  1D1C1BE6: 56                 push        esi
  1D1C1BE7: 57                 push        edi
  1D1C1BE8: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1D1C1BEC: 8B 77 2C           mov         esi,dword ptr [edi+2Ch]
  1D1C1BEF: 56                 push        esi
  1D1C1BF0: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1D1C1BF4: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1BFA: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  1D1C1BFE: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C1C06: 85 DB              test        ebx,ebx
  1D1C1C08: 74 06              je          1D1C1C10
  1D1C1C0A: 8B 03              mov         eax,dword ptr [ebx]
  1D1C1C0C: 53                 push        ebx
  1D1C1C0D: FF 50 04           call        dword ptr [eax+4]
  1D1C1C10: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C1C13: 85 C0              test        eax,eax
  1D1C1C15: 74 06              je          1D1C1C1D
  1D1C1C17: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1C19: 50                 push        eax
  1D1C1C1A: FF 51 08           call        dword ptr [ecx+8]
  1D1C1C1D: 56                 push        esi
  1D1C1C1E: 89 5F 0C           mov         dword ptr [edi+0Ch],ebx
  1D1C1C21: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1C27: 5F                 pop         edi
  1D1C1C28: 5E                 pop         esi
  1D1C1C29: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1C2D: 33 C0              xor         eax,eax
  1D1C1C2F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1C36: 5B                 pop         ebx
  1D1C1C37: 83 C4 0C           add         esp,0Ch
  1D1C1C3A: C2 08 00           ret         8
  1D1C1C3D: 90                 nop
  1D1C1C3E: 90                 nop
  1D1C1C3F: 90                 nop
  1D1C1C40: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1C46: 6A FF              push        0FFFFFFFFh
  1D1C1C48: 68 88 5F 1C 1D     push        1D1C5F88h
  1D1C1C4D: 50                 push        eax
  1D1C1C4E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1C55: 53                 push        ebx
  1D1C1C56: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C1C5A: 56                 push        esi
  1D1C1C5B: 85 DB              test        ebx,ebx
  1D1C1C5D: 57                 push        edi
  1D1C1C5E: 75 19              jne         1D1C1C79
  1D1C1C60: B8 03 40 00 80     mov         eax,80004003h
  1D1C1C65: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C1C69: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1C70: 5F                 pop         edi
  1D1C1C71: 5E                 pop         esi
  1D1C1C72: 5B                 pop         ebx
  1D1C1C73: 83 C4 0C           add         esp,0Ch
  1D1C1C76: C2 08 00           ret         8
  1D1C1C79: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1D1C1C7D: 8B 77 2C           mov         esi,dword ptr [edi+2Ch]
  1D1C1C80: 56                 push        esi
  1D1C1C81: 89 74 24 24        mov         dword ptr [esp+24h],esi
  1D1C1C85: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1C8B: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C1C8E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C1C96: 85 C0              test        eax,eax
  1D1C1C98: 74 06              je          1D1C1CA0
  1D1C1C9A: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1C9C: 50                 push        eax
  1D1C1C9D: FF 51 04           call        dword ptr [ecx+4]
  1D1C1CA0: 8B 57 0C           mov         edx,dword ptr [edi+0Ch]
  1D1C1CA3: 56                 push        esi
  1D1C1CA4: 89 13              mov         dword ptr [ebx],edx
  1D1C1CA6: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1CAC: 5F                 pop         edi
  1D1C1CAD: 5E                 pop         esi
  1D1C1CAE: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1CB2: 33 C0              xor         eax,eax
  1D1C1CB4: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1CBB: 5B                 pop         ebx
  1D1C1CBC: 83 C4 0C           add         esp,0Ch
  1D1C1CBF: C2 08 00           ret         8
  1D1C1CC2: 90                 nop
  1D1C1CC3: 90                 nop
  1D1C1CC4: 90                 nop
  1D1C1CC5: 90                 nop
  1D1C1CC6: 90                 nop
  1D1C1CC7: 90                 nop
  1D1C1CC8: 90                 nop
  1D1C1CC9: 90                 nop
  1D1C1CCA: 90                 nop
  1D1C1CCB: 90                 nop
  1D1C1CCC: 90                 nop
  1D1C1CCD: 90                 nop
  1D1C1CCE: 90                 nop
  1D1C1CCF: 90                 nop
  1D1C1CD0: 6A FF              push        0FFFFFFFFh
  1D1C1CD2: 68 A8 5F 1C 1D     push        1D1C5FA8h
  1D1C1CD7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1CDD: 50                 push        eax
  1D1C1CDE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1CE5: 83 EC 08           sub         esp,8
  1D1C1CE8: 53                 push        ebx
  1D1C1CE9: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  1D1C1CED: 55                 push        ebp
  1D1C1CEE: 56                 push        esi
  1D1C1CEF: 8B 73 2C           mov         esi,dword ptr [ebx+2Ch]
  1D1C1CF2: 57                 push        edi
  1D1C1CF3: 56                 push        esi
  1D1C1CF4: 89 74 24 14        mov         dword ptr [esp+14h],esi
  1D1C1CF8: 89 74 24 18        mov         dword ptr [esp+18h],esi
  1D1C1CFC: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1D02: 8B 43 08           mov         eax,dword ptr [ebx+8]
  1D1C1D05: 33 FF              xor         edi,edi
  1D1C1D07: 3B C7              cmp         eax,edi
  1D1C1D09: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  1D1C1D0D: 75 3A              jne         1D1C1D49
  1D1C1D0F: 8B 43 F4           mov         eax,dword ptr [ebx-0Ch]
  1D1C1D12: 8D 73 F4           lea         esi,[ebx-0Ch]
  1D1C1D15: 8B CE              mov         ecx,esi
  1D1C1D17: FF 50 18           call        dword ptr [eax+18h]
  1D1C1D1A: 8B E8              mov         ebp,eax
  1D1C1D1C: 85 ED              test        ebp,ebp
  1D1C1D1E: 7E 25              jle         1D1C1D45
  1D1C1D20: 8B 16              mov         edx,dword ptr [esi]
  1D1C1D22: 57                 push        edi
  1D1C1D23: 8B CE              mov         ecx,esi
  1D1C1D25: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C1D28: 8B 48 18           mov         ecx,dword ptr [eax+18h]
  1D1C1D2B: 85 C9              test        ecx,ecx
  1D1C1D2D: 74 11              je          1D1C1D40
  1D1C1D2F: 8B 10              mov         edx,dword ptr [eax]
  1D1C1D31: 8B C8              mov         ecx,eax
  1D1C1D33: FF 52 14           call        dword ptr [edx+14h]
  1D1C1D36: 8B D8              mov         ebx,eax
  1D1C1D38: 85 DB              test        ebx,ebx
  1D1C1D3A: 7C 32              jl          1D1C1D6E
  1D1C1D3C: 8B 5C 24 28        mov         ebx,dword ptr [esp+28h]
  1D1C1D40: 47                 inc         edi
  1D1C1D41: 3B FD              cmp         edi,ebp
  1D1C1D43: 7C DB              jl          1D1C1D20
  1D1C1D45: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C1D49: 56                 push        esi
  1D1C1D4A: C7 43 08 01 00 00  mov         dword ptr [ebx+8],1
            00
  1D1C1D51: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1D57: 33 C0              xor         eax,eax
  1D1C1D59: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C1D5D: 5F                 pop         edi
  1D1C1D5E: 5E                 pop         esi
  1D1C1D5F: 5D                 pop         ebp
  1D1C1D60: 5B                 pop         ebx
  1D1C1D61: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1D68: 83 C4 14           add         esp,14h
  1D1C1D6B: C2 04 00           ret         4
  1D1C1D6E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C1D72: 50                 push        eax
  1D1C1D73: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1D79: 8B C3              mov         eax,ebx
  1D1C1D7B: EB DC              jmp         1D1C1D59
  1D1C1D7D: 90                 nop
  1D1C1D7E: 90                 nop
  1D1C1D7F: 90                 nop
  1D1C1D80: 6A FF              push        0FFFFFFFFh
  1D1C1D82: 68 C8 5F 1C 1D     push        1D1C5FC8h
  1D1C1D87: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1D8D: 50                 push        eax
  1D1C1D8E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1D95: 83 EC 08           sub         esp,8
  1D1C1D98: 53                 push        ebx
  1D1C1D99: 55                 push        ebp
  1D1C1D9A: 56                 push        esi
  1D1C1D9B: 8B 74 24 24        mov         esi,dword ptr [esp+24h]
  1D1C1D9F: 57                 push        edi
  1D1C1DA0: 8B 7E 2C           mov         edi,dword ptr [esi+2Ch]
  1D1C1DA3: 57                 push        edi
  1D1C1DA4: 89 7C 24 2C        mov         dword ptr [esp+2Ch],edi
  1D1C1DA8: 89 7C 24 18        mov         dword ptr [esp+18h],edi
  1D1C1DAC: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1DB2: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1D1C1DB6: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  1D1C1DBA: 89 46 14           mov         dword ptr [esi+14h],eax
  1D1C1DBD: 89 4E 18           mov         dword ptr [esi+18h],ecx
  1D1C1DC0: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C1DC3: 33 ED              xor         ebp,ebp
  1D1C1DC5: 3B C5              cmp         eax,ebp
  1D1C1DC7: 89 6C 24 20        mov         dword ptr [esp+20h],ebp
  1D1C1DCB: 75 17              jne         1D1C1DE4
  1D1C1DCD: 8B 16              mov         edx,dword ptr [esi]
  1D1C1DCF: 56                 push        esi
  1D1C1DD0: FF 52 14           call        dword ptr [edx+14h]
  1D1C1DD3: 8B D8              mov         ebx,eax
  1D1C1DD5: 3B DD              cmp         ebx,ebp
  1D1C1DD7: 7D 0B              jge         1D1C1DE4
  1D1C1DD9: 57                 push        edi
  1D1C1DDA: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1DE0: 8B C3              mov         eax,ebx
  1D1C1DE2: EB 5E              jmp         1D1C1E42
  1D1C1DE4: 83 7E 08 02        cmp         dword ptr [esi+8],2
  1D1C1DE8: 74 48              je          1D1C1E32
  1D1C1DEA: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  1D1C1DED: 8D 7E F4           lea         edi,[esi-0Ch]
  1D1C1DF0: 8B CF              mov         ecx,edi
  1D1C1DF2: FF 50 18           call        dword ptr [eax+18h]
  1D1C1DF5: 8B D8              mov         ebx,eax
  1D1C1DF7: 85 DB              test        ebx,ebx
  1D1C1DF9: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  1D1C1DFD: 7E 2F              jle         1D1C1E2E
  1D1C1DFF: 8B 17              mov         edx,dword ptr [edi]
  1D1C1E01: 55                 push        ebp
  1D1C1E02: 8B CF              mov         ecx,edi
  1D1C1E04: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C1E07: 8B 48 18           mov         ecx,dword ptr [eax+18h]
  1D1C1E0A: 85 C9              test        ecx,ecx
  1D1C1E0C: 74 1B              je          1D1C1E29
  1D1C1E0E: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  1D1C1E12: 8B 10              mov         edx,dword ptr [eax]
  1D1C1E14: 51                 push        ecx
  1D1C1E15: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  1D1C1E19: 51                 push        ecx
  1D1C1E1A: 8B C8              mov         ecx,eax
  1D1C1E1C: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C1E1F: 8B D8              mov         ebx,eax
  1D1C1E21: 85 DB              test        ebx,ebx
  1D1C1E23: 7C 32              jl          1D1C1E57
  1D1C1E25: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1D1C1E29: 45                 inc         ebp
  1D1C1E2A: 3B EB              cmp         ebp,ebx
  1D1C1E2C: 7C D1              jl          1D1C1DFF
  1D1C1E2E: 8B 7C 24 28        mov         edi,dword ptr [esp+28h]
  1D1C1E32: 57                 push        edi
  1D1C1E33: C7 46 08 02 00 00  mov         dword ptr [esi+8],2
            00
  1D1C1E3A: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1E40: 33 C0              xor         eax,eax
  1D1C1E42: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C1E46: 5F                 pop         edi
  1D1C1E47: 5E                 pop         esi
  1D1C1E48: 5D                 pop         ebp
  1D1C1E49: 5B                 pop         ebx
  1D1C1E4A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1E51: 83 C4 14           add         esp,14h
  1D1C1E54: C2 0C 00           ret         0Ch
  1D1C1E57: 8B 54 24 28        mov         edx,dword ptr [esp+28h]
  1D1C1E5B: 52                 push        edx
  1D1C1E5C: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C1E62: 8B C3              mov         eax,ebx
  1D1C1E64: EB DC              jmp         1D1C1E42
  1D1C1E66: 90                 nop
  1D1C1E67: 90                 nop
  1D1C1E68: 90                 nop
  1D1C1E69: 90                 nop
  1D1C1E6A: 90                 nop
  1D1C1E6B: 90                 nop
  1D1C1E6C: 90                 nop
  1D1C1E6D: 90                 nop
  1D1C1E6E: 90                 nop
  1D1C1E6F: 90                 nop
  1D1C1E70: 56                 push        esi
  1D1C1E71: 57                 push        edi
  1D1C1E72: 8B F9              mov         edi,ecx
  1D1C1E74: 8B 47 18           mov         eax,dword ptr [edi+18h]
  1D1C1E77: 85 C0              test        eax,eax
  1D1C1E79: 75 0A              jne         1D1C1E85
  1D1C1E7B: 5F                 pop         edi
  1D1C1E7C: B8 13 02 04 80     mov         eax,80040213h
  1D1C1E81: 5E                 pop         esi
  1D1C1E82: C2 04 00           ret         4
  1D1C1E85: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C1E89: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1E8B: 56                 push        esi
  1D1C1E8C: 50                 push        eax
  1D1C1E8D: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C1E90: 85 C0              test        eax,eax
  1D1C1E92: 7C 16              jl          1D1C1EAA
  1D1C1E94: 8B 57 20           mov         edx,dword ptr [edi+20h]
  1D1C1E97: 8B 06              mov         eax,dword ptr [esi]
  1D1C1E99: 2B C2              sub         eax,edx
  1D1C1E9B: 89 06              mov         dword ptr [esi],eax
  1D1C1E9D: 8B 47 24           mov         eax,dword ptr [edi+24h]
  1D1C1EA0: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C1EA3: 1B C8              sbb         ecx,eax
  1D1C1EA5: 33 C0              xor         eax,eax
  1D1C1EA7: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C1EAA: 5F                 pop         edi
  1D1C1EAB: 5E                 pop         esi
  1D1C1EAC: C2 04 00           ret         4
  1D1C1EAF: 90                 nop
  1D1C1EB0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1EB6: 6A FF              push        0FFFFFFFFh
  1D1C1EB8: 68 EB 5F 1C 1D     push        1D1C5FEBh
  1D1C1EBD: 50                 push        eax
  1D1C1EBE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1EC5: 56                 push        esi
  1D1C1EC6: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1D1C1ECA: 85 F6              test        esi,esi
  1D1C1ECC: 75 17              jne         1D1C1EE5
  1D1C1ECE: B8 03 40 00 80     mov         eax,80004003h
  1D1C1ED3: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1ED7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1EDE: 5E                 pop         esi
  1D1C1EDF: 83 C4 0C           add         esp,0Ch
  1D1C1EE2: C2 08 00           ret         8
  1D1C1EE5: 6A 30              push        30h
  1D1C1EE7: E8 F0 3E 00 00     call        1D1C5DDC
  1D1C1EEC: 83 C4 04           add         esp,4
  1D1C1EEF: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1D1C1EF3: 85 C0              test        eax,eax
  1D1C1EF5: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  1D1C1EFD: 74 13              je          1D1C1F12
  1D1C1EFF: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C1F03: 6A 00              push        0
  1D1C1F05: 83 C1 F4           add         ecx,0FFFFFFF4h
  1D1C1F08: 51                 push        ecx
  1D1C1F09: 8B C8              mov         ecx,eax
  1D1C1F0B: E8 C0 02 00 00     call        1D1C21D0
  1D1C1F10: EB 02              jmp         1D1C1F14
  1D1C1F12: 33 C0              xor         eax,eax
  1D1C1F14: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C1F18: 89 06              mov         dword ptr [esi],eax
  1D1C1F1A: F7 D8              neg         eax
  1D1C1F1C: 1B C0              sbb         eax,eax
  1D1C1F1E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C1F25: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  1D1C1F2A: 5E                 pop         esi
  1D1C1F2B: 05 0E 00 07 80     add         eax,8007000Eh
  1D1C1F30: 83 C4 0C           add         esp,0Ch
  1D1C1F33: C2 08 00           ret         8
  1D1C1F36: 90                 nop
  1D1C1F37: 90                 nop
  1D1C1F38: 90                 nop
  1D1C1F39: 90                 nop
  1D1C1F3A: 90                 nop
  1D1C1F3B: 90                 nop
  1D1C1F3C: 90                 nop
  1D1C1F3D: 90                 nop
  1D1C1F3E: 90                 nop
  1D1C1F3F: 90                 nop
  1D1C1F40: 57                 push        edi
  1D1C1F41: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C1F45: 85 FF              test        edi,edi
  1D1C1F47: 75 09              jne         1D1C1F52
  1D1C1F49: B8 03 40 00 80     mov         eax,80004003h
  1D1C1F4E: 5F                 pop         edi
  1D1C1F4F: C2 08 00           ret         8
  1D1C1F52: 56                 push        esi
  1D1C1F53: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C1F57: 8B 46 30           mov         eax,dword ptr [esi+30h]
  1D1C1F5A: 85 C0              test        eax,eax
  1D1C1F5C: 74 0E              je          1D1C1F6C
  1D1C1F5E: 68 80 00 00 00     push        80h
  1D1C1F63: 50                 push        eax
  1D1C1F64: 57                 push        edi
  1D1C1F65: E8 16 3B 00 00     call        1D1C5A80
  1D1C1F6A: EB 05              jmp         1D1C1F71
  1D1C1F6C: 66 C7 07 00 00     mov         word ptr [edi],0
  1D1C1F71: 8B 46 34           mov         eax,dword ptr [esi+34h]
  1D1C1F74: 89 87 00 01 00 00  mov         dword ptr [edi+00000100h],eax
  1D1C1F7A: 8B 46 34           mov         eax,dword ptr [esi+34h]
  1D1C1F7D: 85 C0              test        eax,eax
  1D1C1F7F: 5E                 pop         esi
  1D1C1F80: 74 06              je          1D1C1F88
  1D1C1F82: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1F84: 50                 push        eax
  1D1C1F85: FF 51 04           call        dword ptr [ecx+4]
  1D1C1F88: 33 C0              xor         eax,eax
  1D1C1F8A: 5F                 pop         edi
  1D1C1F8B: C2 08 00           ret         8
  1D1C1F8E: 90                 nop
  1D1C1F8F: 90                 nop
  1D1C1F90: 6A FF              push        0FFFFFFFFh
  1D1C1F92: 68 08 60 1C 1D     push        1D1C6008h
  1D1C1F97: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C1F9D: 50                 push        eax
  1D1C1F9E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C1FA5: 51                 push        ecx
  1D1C1FA6: 53                 push        ebx
  1D1C1FA7: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C1FAB: 56                 push        esi
  1D1C1FAC: 57                 push        edi
  1D1C1FAD: 8B 7B 2C           mov         edi,dword ptr [ebx+2Ch]
  1D1C1FB0: 57                 push        edi
  1D1C1FB1: 89 7C 24 24        mov         dword ptr [esp+24h],edi
  1D1C1FB5: 89 7C 24 10        mov         dword ptr [esp+10h],edi
  1D1C1FB9: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C1FBF: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1D1C1FC3: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  1D1C1FCB: 85 C0              test        eax,eax
  1D1C1FCD: 89 43 34           mov         dword ptr [ebx+34h],eax
  1D1C1FD0: 74 1C              je          1D1C1FEE
  1D1C1FD2: 8B 08              mov         ecx,dword ptr [eax]
  1D1C1FD4: 8D 73 38           lea         esi,[ebx+38h]
  1D1C1FD7: 56                 push        esi
  1D1C1FD8: 68 54 72 1C 1D     push        1D1C7254h
  1D1C1FDD: 50                 push        eax
  1D1C1FDE: FF 11              call        dword ptr [ecx]
  1D1C1FE0: 85 C0              test        eax,eax
  1D1C1FE2: 7C 11              jl          1D1C1FF5
  1D1C1FE4: 8B 36              mov         esi,dword ptr [esi]
  1D1C1FE6: 56                 push        esi
  1D1C1FE7: 8B 16              mov         edx,dword ptr [esi]
  1D1C1FE9: FF 52 08           call        dword ptr [edx+8]
  1D1C1FEC: EB 07              jmp         1D1C1FF5
  1D1C1FEE: C7 43 38 00 00 00  mov         dword ptr [ebx+38h],0
            00
  1D1C1FF5: 8B 43 30           mov         eax,dword ptr [ebx+30h]
  1D1C1FF8: 85 C0              test        eax,eax
  1D1C1FFA: 74 10              je          1D1C200C
  1D1C1FFC: 50                 push        eax
  1D1C1FFD: E8 D4 3D 00 00     call        1D1C5DD6
  1D1C2002: 83 C4 04           add         esp,4
  1D1C2005: C7 43 30 00 00 00  mov         dword ptr [ebx+30h],0
            00
  1D1C200C: 8B 74 24 28        mov         esi,dword ptr [esp+28h]
  1D1C2010: 85 F6              test        esi,esi
  1D1C2012: 74 30              je          1D1C2044
  1D1C2014: 56                 push        esi
  1D1C2015: E8 06 3B 00 00     call        1D1C5B20
  1D1C201A: 40                 inc         eax
  1D1C201B: 8D 3C 00           lea         edi,[eax+eax]
  1D1C201E: 57                 push        edi
  1D1C201F: E8 B8 3D 00 00     call        1D1C5DDC
  1D1C2024: 83 C4 04           add         esp,4
  1D1C2027: 89 43 30           mov         dword ptr [ebx+30h],eax
  1D1C202A: 85 C0              test        eax,eax
  1D1C202C: 74 12              je          1D1C2040
  1D1C202E: 8B CF              mov         ecx,edi
  1D1C2030: 8B F8              mov         edi,eax
  1D1C2032: 8B C1              mov         eax,ecx
  1D1C2034: C1 E9 02           shr         ecx,2
  1D1C2037: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C2039: 8B C8              mov         ecx,eax
  1D1C203B: 83 E1 03           and         ecx,3
  1D1C203E: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C2040: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1D1C2044: 57                 push        edi
  1D1C2045: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C204B: 5F                 pop         edi
  1D1C204C: 5E                 pop         esi
  1D1C204D: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C2051: 33 C0              xor         eax,eax
  1D1C2053: 5B                 pop         ebx
  1D1C2054: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C205B: 83 C4 10           add         esp,10h
  1D1C205E: C2 0C 00           ret         0Ch
  1D1C2061: 90                 nop
  1D1C2062: 90                 nop
  1D1C2063: 90                 nop
  1D1C2064: 90                 nop
  1D1C2065: 90                 nop
  1D1C2066: 90                 nop
  1D1C2067: 90                 nop
  1D1C2068: 90                 nop
  1D1C2069: 90                 nop
  1D1C206A: 90                 nop
  1D1C206B: 90                 nop
  1D1C206C: 90                 nop
  1D1C206D: 90                 nop
  1D1C206E: 90                 nop
  1D1C206F: 90                 nop
  1D1C2070: 8B 41 44           mov         eax,dword ptr [ecx+44h]
  1D1C2073: 85 C0              test        eax,eax
  1D1C2075: 74 4C              je          1D1C20C3
  1D1C2077: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C207B: 83 FA 01           cmp         edx,1
  1D1C207E: 75 2D              jne         1D1C20AD
  1D1C2080: 85 C9              test        ecx,ecx
  1D1C2082: 74 15              je          1D1C2099
  1D1C2084: 83 C1 0C           add         ecx,0Ch
  1D1C2087: 56                 push        esi
  1D1C2088: 8B 30              mov         esi,dword ptr [eax]
  1D1C208A: 51                 push        ecx
  1D1C208B: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C208F: 51                 push        ecx
  1D1C2090: 52                 push        edx
  1D1C2091: 50                 push        eax
  1D1C2092: FF 56 0C           call        dword ptr [esi+0Ch]
  1D1C2095: 5E                 pop         esi
  1D1C2096: C2 0C 00           ret         0Ch
  1D1C2099: 33 C9              xor         ecx,ecx
  1D1C209B: 56                 push        esi
  1D1C209C: 8B 30              mov         esi,dword ptr [eax]
  1D1C209E: 51                 push        ecx
  1D1C209F: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C20A3: 51                 push        ecx
  1D1C20A4: 52                 push        edx
  1D1C20A5: 50                 push        eax
  1D1C20A6: FF 56 0C           call        dword ptr [esi+0Ch]
  1D1C20A9: 5E                 pop         esi
  1D1C20AA: C2 0C 00           ret         0Ch
  1D1C20AD: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C20B1: 56                 push        esi
  1D1C20B2: 8B 30              mov         esi,dword ptr [eax]
  1D1C20B4: 51                 push        ecx
  1D1C20B5: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C20B9: 51                 push        ecx
  1D1C20BA: 52                 push        edx
  1D1C20BB: 50                 push        eax
  1D1C20BC: FF 56 0C           call        dword ptr [esi+0Ch]
  1D1C20BF: 5E                 pop         esi
  1D1C20C0: C2 0C 00           ret         0Ch
  1D1C20C3: B8 01 40 00 80     mov         eax,80004001h
  1D1C20C8: C2 0C 00           ret         0Ch
  1D1C20CB: 90                 nop
  1D1C20CC: 90                 nop
  1D1C20CD: 90                 nop
  1D1C20CE: 90                 nop
  1D1C20CF: 90                 nop
  1D1C20D0: 8B 41 48           mov         eax,dword ptr [ecx+48h]
  1D1C20D3: C3                 ret
  1D1C20D4: 90                 nop
  1D1C20D5: 90                 nop
  1D1C20D6: 90                 nop
  1D1C20D7: 90                 nop
  1D1C20D8: 90                 nop
  1D1C20D9: 90                 nop
  1D1C20DA: 90                 nop
  1D1C20DB: 90                 nop
  1D1C20DC: 90                 nop
  1D1C20DD: 90                 nop
  1D1C20DE: 90                 nop
  1D1C20DF: 90                 nop
  1D1C20E0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C20E4: 56                 push        esi
  1D1C20E5: 8B 50 F0           mov         edx,dword ptr [eax-10h]
  1D1C20E8: 8D 48 F0           lea         ecx,[eax-10h]
  1D1C20EB: FF 52 20           call        dword ptr [edx+20h]
  1D1C20EE: 8B F0              mov         esi,eax
  1D1C20F0: 85 F6              test        esi,esi
  1D1C20F2: 75 09              jne         1D1C20FD
  1D1C20F4: B8 01 00 00 00     mov         eax,1
  1D1C20F9: 5E                 pop         esi
  1D1C20FA: C2 04 00           ret         4
  1D1C20FD: 6A 00              push        0
  1D1C20FF: FF 15 78 70 1C 1D  call        dword ptr ds:[1D1C7078h]    ; ole32.dll!CoInitialize
  1D1C2105: 8D 44 24 08        lea         eax,[esp+8]
  1D1C2109: 50                 push        eax
  1D1C210A: 68 84 72 1C 1D     push        1D1C7284h
  1D1C210F: 6A 01              push        1
  1D1C2111: 6A 00              push        0
  1D1C2113: 68 84 73 1C 1D     push        1D1C7384h
  1D1C2118: FF 15 80 70 1C 1D  call        dword ptr ds:[1D1C7080h]    ; ole32.dll!CoCreateInstance
  1D1C211E: 85 C0              test        eax,eax
  1D1C2120: 7C 17              jl          1D1C2139
  1D1C2122: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C2126: 6A 01              push        1
  1D1C2128: 51                 push        ecx
  1D1C2129: 56                 push        esi
  1D1C212A: E8 31 1E 00 00     call        1D1C3F60
  1D1C212F: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C2133: 50                 push        eax
  1D1C2134: 8B 10              mov         edx,dword ptr [eax]
  1D1C2136: FF 52 08           call        dword ptr [edx+8]
  1D1C2139: FF 15 84 70 1C 1D  call        dword ptr ds:[1D1C7084h]    ; ole32.dll!CoFreeUnusedLibraries
  1D1C213F: FF 15 7C 70 1C 1D  call        dword ptr ds:[1D1C707Ch]    ; ole32.dll!CoUninitialize
  1D1C2145: 33 C0              xor         eax,eax
  1D1C2147: 5E                 pop         esi
  1D1C2148: C2 04 00           ret         4
  1D1C214B: 90                 nop
  1D1C214C: 90                 nop
  1D1C214D: 90                 nop
  1D1C214E: 90                 nop
  1D1C214F: 90                 nop
  1D1C2150: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2154: 56                 push        esi
  1D1C2155: 8B 50 F0           mov         edx,dword ptr [eax-10h]
  1D1C2158: 8D 48 F0           lea         ecx,[eax-10h]
  1D1C215B: FF 52 20           call        dword ptr [edx+20h]
  1D1C215E: 8B F0              mov         esi,eax
  1D1C2160: 85 F6              test        esi,esi
  1D1C2162: 75 09              jne         1D1C216D
  1D1C2164: B8 01 00 00 00     mov         eax,1
  1D1C2169: 5E                 pop         esi
  1D1C216A: C2 04 00           ret         4
  1D1C216D: 57                 push        edi
  1D1C216E: 6A 00              push        0
  1D1C2170: FF 15 78 70 1C 1D  call        dword ptr ds:[1D1C7078h]    ; ole32.dll!CoInitialize
  1D1C2176: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1D1C217A: 50                 push        eax
  1D1C217B: 68 84 72 1C 1D     push        1D1C7284h
  1D1C2180: 6A 01              push        1
  1D1C2182: 6A 00              push        0
  1D1C2184: 68 84 73 1C 1D     push        1D1C7384h
  1D1C2189: FF 15 80 70 1C 1D  call        dword ptr ds:[1D1C7080h]    ; ole32.dll!CoCreateInstance
  1D1C218F: 8B F8              mov         edi,eax
  1D1C2191: 85 FF              test        edi,edi
  1D1C2193: 7C 19              jl          1D1C21AE
  1D1C2195: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2199: 6A 00              push        0
  1D1C219B: 51                 push        ecx
  1D1C219C: 56                 push        esi
  1D1C219D: E8 BE 1D 00 00     call        1D1C3F60
  1D1C21A2: 8B F8              mov         edi,eax
  1D1C21A4: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C21A8: 50                 push        eax
  1D1C21A9: 8B 10              mov         edx,dword ptr [eax]
  1D1C21AB: FF 52 08           call        dword ptr [edx+8]
  1D1C21AE: FF 15 84 70 1C 1D  call        dword ptr ds:[1D1C7084h]    ; ole32.dll!CoFreeUnusedLibraries
  1D1C21B4: FF 15 7C 70 1C 1D  call        dword ptr ds:[1D1C707Ch]    ; ole32.dll!CoUninitialize
  1D1C21BA: 8B C7              mov         eax,edi
  1D1C21BC: 2D 02 00 07 80     sub         eax,80070002h
  1D1C21C1: F7 D8              neg         eax
  1D1C21C3: 1B C0              sbb         eax,eax
  1D1C21C5: 23 C7              and         eax,edi
  1D1C21C7: 5F                 pop         edi
  1D1C21C8: 5E                 pop         esi
  1D1C21C9: C2 04 00           ret         4
  1D1C21CC: 90                 nop
  1D1C21CD: 90                 nop
  1D1C21CE: 90                 nop
  1D1C21CF: 90                 nop
  1D1C21D0: 6A FF              push        0FFFFFFFFh
  1D1C21D2: 68 2B 60 1C 1D     push        1D1C602Bh
  1D1C21D7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C21DD: 50                 push        eax
  1D1C21DE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C21E5: 51                 push        ecx
  1D1C21E6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C21EA: 56                 push        esi
  1D1C21EB: 8B F1              mov         esi,ecx
  1D1C21ED: 57                 push        edi
  1D1C21EE: 6A 00              push        0
  1D1C21F0: 89 74 24 0C        mov         dword ptr [esp+0Ch],esi
  1D1C21F4: 8D 7E 18           lea         edi,[esi+18h]
  1D1C21F7: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1D1C21FE: 8B CF              mov         ecx,edi
  1D1C2200: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  1D1C2207: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C220A: C7 46 14 01 00 00  mov         dword ptr [esi+14h],1
            00
  1D1C2211: E8 8A 39 00 00     call        1D1C5BA0
  1D1C2216: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C2219: C7 06 A4 73 1C 1D  mov         dword ptr [esi],1D1C73A4h
  1D1C221F: 83 C0 0C           add         eax,0Ch
  1D1C2222: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C222A: 50                 push        eax
  1D1C222B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C222D: FF 51 04           call        dword ptr [ecx+4]
  1D1C2230: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1D1C2234: 85 C0              test        eax,eax
  1D1C2236: 75 18              jne         1D1C2250
  1D1C2238: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C223B: 8B 11              mov         edx,dword ptr [ecx]
  1D1C223D: FF 52 14           call        dword ptr [edx+14h]
  1D1C2240: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2243: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C2246: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2248: FF 50 18           call        dword ptr [eax+18h]
  1D1C224B: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C224E: EB 1D              jmp         1D1C226D
  1D1C2250: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1D1C2253: 83 C0 18           add         eax,18h
  1D1C2256: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C2259: 8B 50 F0           mov         edx,dword ptr [eax-10h]
  1D1C225C: 89 56 08           mov         dword ptr [esi+8],edx
  1D1C225F: 8B 48 F8           mov         ecx,dword ptr [eax-8]
  1D1C2262: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1D1C2265: 50                 push        eax
  1D1C2266: 8B CF              mov         ecx,edi
  1D1C2268: E8 F3 3A 00 00     call        1D1C5D60
  1D1C226D: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2271: 8B C6              mov         eax,esi
  1D1C2273: 5F                 pop         edi
  1D1C2274: 5E                 pop         esi
  1D1C2275: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C227C: 83 C4 10           add         esp,10h
  1D1C227F: C2 08 00           ret         8
  1D1C2282: 90                 nop
  1D1C2283: 90                 nop
  1D1C2284: 90                 nop
  1D1C2285: 90                 nop
  1D1C2286: 90                 nop
  1D1C2287: 90                 nop
  1D1C2288: 90                 nop
  1D1C2289: 90                 nop
  1D1C228A: 90                 nop
  1D1C228B: 90                 nop
  1D1C228C: 90                 nop
  1D1C228D: 90                 nop
  1D1C228E: 90                 nop
  1D1C228F: 90                 nop
  1D1C2290: 56                 push        esi
  1D1C2291: 8B F1              mov         esi,ecx
  1D1C2293: E8 28 00 00 00     call        1D1C22C0
  1D1C2298: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C229D: 74 09              je          1D1C22A8
  1D1C229F: 56                 push        esi
  1D1C22A0: E8 31 3B 00 00     call        1D1C5DD6
  1D1C22A5: 83 C4 04           add         esp,4
  1D1C22A8: 8B C6              mov         eax,esi
  1D1C22AA: 5E                 pop         esi
  1D1C22AB: C2 04 00           ret         4
  1D1C22AE: 90                 nop
  1D1C22AF: 90                 nop
  1D1C22B0: E9 0B 39 00 00     jmp         1D1C5BC0
  1D1C22B5: 90                 nop
  1D1C22B6: 90                 nop
  1D1C22B7: 90                 nop
  1D1C22B8: 90                 nop
  1D1C22B9: 90                 nop
  1D1C22BA: 90                 nop
  1D1C22BB: 90                 nop
  1D1C22BC: 90                 nop
  1D1C22BD: 90                 nop
  1D1C22BE: 90                 nop
  1D1C22BF: 90                 nop
  1D1C22C0: 6A FF              push        0FFFFFFFFh
  1D1C22C2: 68 4B 60 1C 1D     push        1D1C604Bh
  1D1C22C7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C22CD: 50                 push        eax
  1D1C22CE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C22D5: 51                 push        ecx
  1D1C22D6: 56                 push        esi
  1D1C22D7: 8B F1              mov         esi,ecx
  1D1C22D9: 89 74 24 04        mov         dword ptr [esp+4],esi
  1D1C22DD: C7 06 A4 73 1C 1D  mov         dword ptr [esi],1D1C73A4h
  1D1C22E3: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C22E6: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C22EE: 83 C0 0C           add         eax,0Ch
  1D1C22F1: 50                 push        eax
  1D1C22F2: 8B 08              mov         ecx,dword ptr [eax]
  1D1C22F4: FF 51 08           call        dword ptr [ecx+8]
  1D1C22F7: 8D 4E 18           lea         ecx,[esi+18h]
  1D1C22FA: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1D1C2302: E8 B9 38 00 00     call        1D1C5BC0
  1D1C2307: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C230B: 5E                 pop         esi
  1D1C230C: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2313: 83 C4 10           add         esp,10h
  1D1C2316: C3                 ret
  1D1C2317: 90                 nop
  1D1C2318: 90                 nop
  1D1C2319: 90                 nop
  1D1C231A: 90                 nop
  1D1C231B: 90                 nop
  1D1C231C: 90                 nop
  1D1C231D: 90                 nop
  1D1C231E: 90                 nop
  1D1C231F: 90                 nop
  1D1C2320: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C2324: 56                 push        esi
  1D1C2325: 85 D2              test        edx,edx
  1D1C2327: 57                 push        edi
  1D1C2328: 75 0A              jne         1D1C2334
  1D1C232A: 5F                 pop         edi
  1D1C232B: B8 03 40 00 80     mov         eax,80004003h
  1D1C2330: 5E                 pop         esi
  1D1C2331: C2 0C 00           ret         0Ch
  1D1C2334: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C2338: 53                 push        ebx
  1D1C2339: B9 04 00 00 00     mov         ecx,4
  1D1C233E: BF 14 73 1C 1D     mov         edi,1D1C7314h
  1D1C2343: 8B F0              mov         esi,eax
  1D1C2345: 33 DB              xor         ebx,ebx
  1D1C2347: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C2349: 5B                 pop         ebx
  1D1C234A: 74 1E              je          1D1C236A
  1D1C234C: 8B F0              mov         esi,eax
  1D1C234E: B9 04 00 00 00     mov         ecx,4
  1D1C2353: BF 98 75 1C 1D     mov         edi,1D1C7598h
  1D1C2358: 33 C0              xor         eax,eax
  1D1C235A: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C235C: 74 0C              je          1D1C236A
  1D1C235E: 89 02              mov         dword ptr [edx],eax
  1D1C2360: 5F                 pop         edi
  1D1C2361: B8 02 40 00 80     mov         eax,80004002h
  1D1C2366: 5E                 pop         esi
  1D1C2367: C2 0C 00           ret         0Ch
  1D1C236A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C236E: 52                 push        edx
  1D1C236F: 51                 push        ecx
  1D1C2370: E8 0B 2F 00 00     call        1D1C5280
  1D1C2375: 5F                 pop         edi
  1D1C2376: 5E                 pop         esi
  1D1C2377: C2 0C 00           ret         0Ch
  1D1C237A: 90                 nop
  1D1C237B: 90                 nop
  1D1C237C: 90                 nop
  1D1C237D: 90                 nop
  1D1C237E: 90                 nop
  1D1C237F: 90                 nop
  1D1C2380: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2384: 83 C0 14           add         eax,14h
  1D1C2387: 50                 push        eax
  1D1C2388: FF 15 34 70 1C 1D  call        dword ptr ds:[1D1C7034h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C238E: C2 04 00           ret         4
  1D1C2391: 90                 nop
  1D1C2392: 90                 nop
  1D1C2393: 90                 nop
  1D1C2394: 90                 nop
  1D1C2395: 90                 nop
  1D1C2396: 90                 nop
  1D1C2397: 90                 nop
  1D1C2398: 90                 nop
  1D1C2399: 90                 nop
  1D1C239A: 90                 nop
  1D1C239B: 90                 nop
  1D1C239C: 90                 nop
  1D1C239D: 90                 nop
  1D1C239E: 90                 nop
  1D1C239F: 90                 nop
  1D1C23A0: 56                 push        esi
  1D1C23A1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C23A5: 57                 push        edi
  1D1C23A6: 8D 46 14           lea         eax,[esi+14h]
  1D1C23A9: 50                 push        eax
  1D1C23AA: FF 15 38 70 1C 1D  call        dword ptr ds:[1D1C7038h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C23B0: 8B F8              mov         edi,eax
  1D1C23B2: 85 FF              test        edi,edi
  1D1C23B4: 75 0D              jne         1D1C23C3
  1D1C23B6: 85 F6              test        esi,esi
  1D1C23B8: 74 09              je          1D1C23C3
  1D1C23BA: 8B 16              mov         edx,dword ptr [esi]
  1D1C23BC: 6A 01              push        1
  1D1C23BE: 8B CE              mov         ecx,esi
  1D1C23C0: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C23C3: 8B C7              mov         eax,edi
  1D1C23C5: 5F                 pop         edi
  1D1C23C6: 5E                 pop         esi
  1D1C23C7: C2 04 00           ret         4
  1D1C23CA: 90                 nop
  1D1C23CB: 90                 nop
  1D1C23CC: 90                 nop
  1D1C23CD: 90                 nop
  1D1C23CE: 90                 nop
  1D1C23CF: 90                 nop
  1D1C23D0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C23D6: 6A FF              push        0FFFFFFFFh
  1D1C23D8: 68 6B 60 1C 1D     push        1D1C606Bh
  1D1C23DD: 50                 push        eax
  1D1C23DE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C23E5: 53                 push        ebx
  1D1C23E6: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C23EA: 56                 push        esi
  1D1C23EB: 57                 push        edi
  1D1C23EC: 33 FF              xor         edi,edi
  1D1C23EE: 3B DF              cmp         ebx,edi
  1D1C23F0: 75 19              jne         1D1C240B
  1D1C23F2: B8 03 40 00 80     mov         eax,80004003h
  1D1C23F7: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C23FB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2402: 5F                 pop         edi
  1D1C2403: 5E                 pop         esi
  1D1C2404: 5B                 pop         ebx
  1D1C2405: 83 C4 0C           add         esp,0Ch
  1D1C2408: C2 08 00           ret         8
  1D1C240B: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1D1C240F: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2412: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2414: FF 50 14           call        dword ptr [eax+14h]
  1D1C2417: 8B 56 10           mov         edx,dword ptr [esi+10h]
  1D1C241A: 33 C9              xor         ecx,ecx
  1D1C241C: 3B C2              cmp         eax,edx
  1D1C241E: 0F 95 C1           setne       cl
  1D1C2421: 8B C1              mov         eax,ecx
  1D1C2423: 83 F8 01           cmp         eax,1
  1D1C2426: 75 09              jne         1D1C2431
  1D1C2428: 89 3B              mov         dword ptr [ebx],edi
  1D1C242A: BF 03 02 04 80     mov         edi,80040203h
  1D1C242F: EB 31              jmp         1D1C2462
  1D1C2431: 6A 30              push        30h
  1D1C2433: E8 A4 39 00 00     call        1D1C5DDC
  1D1C2438: 83 C4 04           add         esp,4
  1D1C243B: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1D1C243F: 3B C7              cmp         eax,edi
  1D1C2441: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  1D1C2445: 74 0E              je          1D1C2455
  1D1C2447: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1D1C244A: 56                 push        esi
  1D1C244B: 52                 push        edx
  1D1C244C: 8B C8              mov         ecx,eax
  1D1C244E: E8 7D FD FF FF     call        1D1C21D0
  1D1C2453: EB 02              jmp         1D1C2457
  1D1C2455: 33 C0              xor         eax,eax
  1D1C2457: 3B C7              cmp         eax,edi
  1D1C2459: 89 03              mov         dword ptr [ebx],eax
  1D1C245B: 75 05              jne         1D1C2462
  1D1C245D: BF 0E 00 07 80     mov         edi,8007000Eh
  1D1C2462: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2466: 8B C7              mov         eax,edi
  1D1C2468: 5F                 pop         edi
  1D1C2469: 5E                 pop         esi
  1D1C246A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2471: 5B                 pop         ebx
  1D1C2472: 83 C4 0C           add         esp,0Ch
  1D1C2475: C2 08 00           ret         8
  1D1C2478: 90                 nop
  1D1C2479: 90                 nop
  1D1C247A: 90                 nop
  1D1C247B: 90                 nop
  1D1C247C: 90                 nop
  1D1C247D: 90                 nop
  1D1C247E: 90                 nop
  1D1C247F: 90                 nop
  1D1C2480: 51                 push        ecx
  1D1C2481: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C2485: 53                 push        ebx
  1D1C2486: 55                 push        ebp
  1D1C2487: 56                 push        esi
  1D1C2488: 85 C0              test        eax,eax
  1D1C248A: 57                 push        edi
  1D1C248B: 75 0D              jne         1D1C249A
  1D1C248D: 5F                 pop         edi
  1D1C248E: 5E                 pop         esi
  1D1C248F: 5D                 pop         ebp
  1D1C2490: B8 03 40 00 80     mov         eax,80004003h
  1D1C2495: 5B                 pop         ebx
  1D1C2496: 59                 pop         ecx
  1D1C2497: C2 10 00           ret         10h
  1D1C249A: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1D1C249E: 85 C0              test        eax,eax
  1D1C24A0: 74 48              je          1D1C24EA
  1D1C24A2: C7 00 00 00 00 00  mov         dword ptr [eax],0
  1D1C24A8: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1D1C24AC: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C24B4: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  1D1C24B7: 8B 01              mov         eax,dword ptr [ecx]
  1D1C24B9: FF 50 14           call        dword ptr [eax+14h]
  1D1C24BC: 3B 47 10           cmp         eax,dword ptr [edi+10h]
  1D1C24BF: 74 06              je          1D1C24C7
  1D1C24C1: 57                 push        edi
  1D1C24C2: E8 39 01 00 00     call        1D1C2600
  1D1C24C7: 8B 47 08           mov         eax,dword ptr [edi+8]
  1D1C24CA: 8B 57 04           mov         edx,dword ptr [edi+4]
  1D1C24CD: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  1D1C24D1: 2B C2              sub         eax,edx
  1D1C24D3: 3B C5              cmp         eax,ebp
  1D1C24D5: 7D 02              jge         1D1C24D9
  1D1C24D7: 8B E8              mov         ebp,eax
  1D1C24D9: 85 ED              test        ebp,ebp
  1D1C24DB: 75 21              jne         1D1C24FE
  1D1C24DD: 5F                 pop         edi
  1D1C24DE: 5E                 pop         esi
  1D1C24DF: 5D                 pop         ebp
  1D1C24E0: B8 01 00 00 00     mov         eax,1
  1D1C24E5: 5B                 pop         ebx
  1D1C24E6: 59                 pop         ecx
  1D1C24E7: C2 10 00           ret         10h
  1D1C24EA: 83 7C 24 1C 01     cmp         dword ptr [esp+1Ch],1
  1D1C24EF: 76 B7              jbe         1D1C24A8
  1D1C24F1: 5F                 pop         edi
  1D1C24F2: 5E                 pop         esi
  1D1C24F3: 5D                 pop         ebp
  1D1C24F4: B8 57 00 07 80     mov         eax,80070057h
  1D1C24F9: 5B                 pop         ebx
  1D1C24FA: 59                 pop         ecx
  1D1C24FB: C2 10 00           ret         10h
  1D1C24FE: 8B 47 04           mov         eax,dword ptr [edi+4]
  1D1C2501: 8B 4F 08           mov         ecx,dword ptr [edi+8]
  1D1C2504: 2B C8              sub         ecx,eax
  1D1C2506: 74 54              je          1D1C255C
  1D1C2508: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  1D1C250B: 8D 50 01           lea         edx,[eax+1]
  1D1C250E: 89 57 04           mov         dword ptr [edi+4],edx
  1D1C2511: 50                 push        eax
  1D1C2512: 8B 11              mov         edx,dword ptr [ecx]
  1D1C2514: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C2517: 8B F0              mov         esi,eax
  1D1C2519: 85 F6              test        esi,esi
  1D1C251B: 74 64              je          1D1C2581
  1D1C251D: 8D 5F 18           lea         ebx,[edi+18h]
  1D1C2520: 56                 push        esi
  1D1C2521: 8B CB              mov         ecx,ebx
  1D1C2523: E8 88 37 00 00     call        1D1C5CB0
  1D1C2528: 85 C0              test        eax,eax
  1D1C252A: 75 2C              jne         1D1C2558
  1D1C252C: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  1D1C2530: 8D 46 0C           lea         eax,[esi+0Ch]
  1D1C2533: 50                 push        eax
  1D1C2534: 89 01              mov         dword ptr [ecx],eax
  1D1C2536: 8B 10              mov         edx,dword ptr [eax]
  1D1C2538: FF 52 04           call        dword ptr [edx+4]
  1D1C253B: 56                 push        esi
  1D1C253C: 8B CB              mov         ecx,ebx
  1D1C253E: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C2542: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  1D1C2546: 40                 inc         eax
  1D1C2547: 83 C2 04           add         edx,4
  1D1C254A: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1D1C254E: 89 54 24 24        mov         dword ptr [esp+24h],edx
  1D1C2552: E8 99 37 00 00     call        1D1C5CF0
  1D1C2557: 4D                 dec         ebp
  1D1C2558: 85 ED              test        ebp,ebp
  1D1C255A: 75 A2              jne         1D1C24FE
  1D1C255C: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1D1C2560: 85 C0              test        eax,eax
  1D1C2562: 74 06              je          1D1C256A
  1D1C2564: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C2568: 89 08              mov         dword ptr [eax],ecx
  1D1C256A: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C256E: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  1D1C2572: 33 C0              xor         eax,eax
  1D1C2574: 5F                 pop         edi
  1D1C2575: 3B CA              cmp         ecx,edx
  1D1C2577: 5E                 pop         esi
  1D1C2578: 5D                 pop         ebp
  1D1C2579: 5B                 pop         ebx
  1D1C257A: 0F 95 C0           setne       al
  1D1C257D: 59                 pop         ecx
  1D1C257E: C2 10 00           ret         10h
  1D1C2581: 5F                 pop         edi
  1D1C2582: 5E                 pop         esi
  1D1C2583: 5D                 pop         ebp
  1D1C2584: B8 03 02 04 80     mov         eax,80040203h
  1D1C2589: 5B                 pop         ebx
  1D1C258A: 59                 pop         ecx
  1D1C258B: C2 10 00           ret         10h
  1D1C258E: 90                 nop
  1D1C258F: 90                 nop
  1D1C2590: 56                 push        esi
  1D1C2591: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2595: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2598: 8B 01              mov         eax,dword ptr [ecx]
  1D1C259A: FF 50 14           call        dword ptr [eax+14h]
  1D1C259D: 3B 46 10           cmp         eax,dword ptr [esi+10h]
  1D1C25A0: 74 09              je          1D1C25AB
  1D1C25A2: B8 03 02 04 80     mov         eax,80040203h
  1D1C25A7: 5E                 pop         esi
  1D1C25A8: C2 08 00           ret         8
  1D1C25AB: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C25AE: 8B 56 08           mov         edx,dword ptr [esi+8]
  1D1C25B1: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C25B5: 2B D0              sub         edx,eax
  1D1C25B7: 3B CA              cmp         ecx,edx
  1D1C25B9: 76 09              jbe         1D1C25C4
  1D1C25BB: B8 01 00 00 00     mov         eax,1
  1D1C25C0: 5E                 pop         esi
  1D1C25C1: C2 08 00           ret         8
  1D1C25C4: 03 C1              add         eax,ecx
  1D1C25C6: 89 46 04           mov         dword ptr [esi+4],eax
  1D1C25C9: 33 C0              xor         eax,eax
  1D1C25CB: 5E                 pop         esi
  1D1C25CC: C2 08 00           ret         8
  1D1C25CF: 90                 nop
  1D1C25D0: 56                 push        esi
  1D1C25D1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C25D5: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C25D8: 8B 01              mov         eax,dword ptr [ecx]
  1D1C25DA: FF 50 14           call        dword ptr [eax+14h]
  1D1C25DD: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C25E0: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C25E3: 8B 11              mov         edx,dword ptr [ecx]
  1D1C25E5: FF 52 18           call        dword ptr [edx+18h]
  1D1C25E8: 8D 4E 18           lea         ecx,[esi+18h]
  1D1C25EB: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C25EE: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1D1C25F5: E8 26 36 00 00     call        1D1C5C20
  1D1C25FA: 33 C0              xor         eax,eax
  1D1C25FC: 5E                 pop         esi
  1D1C25FD: C2 04 00           ret         4
  1D1C2600: 56                 push        esi
  1D1C2601: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2605: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2608: 8B 01              mov         eax,dword ptr [ecx]
  1D1C260A: FF 50 14           call        dword ptr [eax+14h]
  1D1C260D: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1D1C2610: 89 46 10           mov         dword ptr [esi+10h],eax
  1D1C2613: 8B 11              mov         edx,dword ptr [ecx]
  1D1C2615: FF 52 18           call        dword ptr [edx+18h]
  1D1C2618: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C261B: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1D1C2622: 33 C0              xor         eax,eax
  1D1C2624: 5E                 pop         esi
  1D1C2625: C2 04 00           ret         4
  1D1C2628: 90                 nop
  1D1C2629: 90                 nop
  1D1C262A: 90                 nop
  1D1C262B: 90                 nop
  1D1C262C: 90                 nop
  1D1C262D: 90                 nop
  1D1C262E: 90                 nop
  1D1C262F: 90                 nop
  1D1C2630: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2634: 56                 push        esi
  1D1C2635: 8B F1              mov         esi,ecx
  1D1C2637: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C263A: 83 C0 0C           add         eax,0Ch
  1D1C263D: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1D1C2644: C7 46 10 01 00 00  mov         dword ptr [esi+10h],1
            00
  1D1C264B: C7 06 C4 73 1C 1D  mov         dword ptr [esi],1D1C73C4h
  1D1C2651: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2653: 50                 push        eax
  1D1C2654: FF 51 04           call        dword ptr [ecx+4]
  1D1C2657: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C265B: 85 C0              test        eax,eax
  1D1C265D: 75 11              jne         1D1C2670
  1D1C265F: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C2662: 8B 11              mov         edx,dword ptr [ecx]
  1D1C2664: FF 52 10           call        dword ptr [edx+10h]
  1D1C2667: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C266A: 8B C6              mov         eax,esi
  1D1C266C: 5E                 pop         esi
  1D1C266D: C2 08 00           ret         8
  1D1C2670: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1D1C2673: 89 4E 04           mov         dword ptr [esi+4],ecx
  1D1C2676: 8B 50 0C           mov         edx,dword ptr [eax+0Ch]
  1D1C2679: 89 56 0C           mov         dword ptr [esi+0Ch],edx
  1D1C267C: 8B C6              mov         eax,esi
  1D1C267E: 5E                 pop         esi
  1D1C267F: C2 08 00           ret         8
  1D1C2682: 90                 nop
  1D1C2683: 90                 nop
  1D1C2684: 90                 nop
  1D1C2685: 90                 nop
  1D1C2686: 90                 nop
  1D1C2687: 90                 nop
  1D1C2688: 90                 nop
  1D1C2689: 90                 nop
  1D1C268A: 90                 nop
  1D1C268B: 90                 nop
  1D1C268C: 90                 nop
  1D1C268D: 90                 nop
  1D1C268E: 90                 nop
  1D1C268F: 90                 nop
  1D1C2690: 56                 push        esi
  1D1C2691: 8B F1              mov         esi,ecx
  1D1C2693: E8 18 00 00 00     call        1D1C26B0
  1D1C2698: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C269D: 74 09              je          1D1C26A8
  1D1C269F: 56                 push        esi
  1D1C26A0: E8 31 37 00 00     call        1D1C5DD6
  1D1C26A5: 83 C4 04           add         esp,4
  1D1C26A8: 8B C6              mov         eax,esi
  1D1C26AA: 5E                 pop         esi
  1D1C26AB: C2 04 00           ret         4
  1D1C26AE: 90                 nop
  1D1C26AF: 90                 nop
  1D1C26B0: C7 01 C4 73 1C 1D  mov         dword ptr [ecx],1D1C73C4h
  1D1C26B6: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  1D1C26B9: 8D 41 0C           lea         eax,[ecx+0Ch]
  1D1C26BC: 50                 push        eax
  1D1C26BD: 8B 08              mov         ecx,dword ptr [eax]
  1D1C26BF: FF 51 08           call        dword ptr [ecx+8]
  1D1C26C2: C3                 ret
  1D1C26C3: 90                 nop
  1D1C26C4: 90                 nop
  1D1C26C5: 90                 nop
  1D1C26C6: 90                 nop
  1D1C26C7: 90                 nop
  1D1C26C8: 90                 nop
  1D1C26C9: 90                 nop
  1D1C26CA: 90                 nop
  1D1C26CB: 90                 nop
  1D1C26CC: 90                 nop
  1D1C26CD: 90                 nop
  1D1C26CE: 90                 nop
  1D1C26CF: 90                 nop
  1D1C26D0: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C26D4: 56                 push        esi
  1D1C26D5: 85 D2              test        edx,edx
  1D1C26D7: 57                 push        edi
  1D1C26D8: 75 0A              jne         1D1C26E4
  1D1C26DA: 5F                 pop         edi
  1D1C26DB: B8 03 40 00 80     mov         eax,80004003h
  1D1C26E0: 5E                 pop         esi
  1D1C26E1: C2 0C 00           ret         0Ch
  1D1C26E4: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C26E8: 53                 push        ebx
  1D1C26E9: B9 04 00 00 00     mov         ecx,4
  1D1C26EE: BF 04 73 1C 1D     mov         edi,1D1C7304h
  1D1C26F3: 8B F0              mov         esi,eax
  1D1C26F5: 33 DB              xor         ebx,ebx
  1D1C26F7: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C26F9: 5B                 pop         ebx
  1D1C26FA: 74 1E              je          1D1C271A
  1D1C26FC: 8B F0              mov         esi,eax
  1D1C26FE: B9 04 00 00 00     mov         ecx,4
  1D1C2703: BF 98 75 1C 1D     mov         edi,1D1C7598h
  1D1C2708: 33 C0              xor         eax,eax
  1D1C270A: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C270C: 74 0C              je          1D1C271A
  1D1C270E: 89 02              mov         dword ptr [edx],eax
  1D1C2710: 5F                 pop         edi
  1D1C2711: B8 02 40 00 80     mov         eax,80004002h
  1D1C2716: 5E                 pop         esi
  1D1C2717: C2 0C 00           ret         0Ch
  1D1C271A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C271E: 52                 push        edx
  1D1C271F: 51                 push        ecx
  1D1C2720: E8 5B 2B 00 00     call        1D1C5280
  1D1C2725: 5F                 pop         edi
  1D1C2726: 5E                 pop         esi
  1D1C2727: C2 0C 00           ret         0Ch
  1D1C272A: 90                 nop
  1D1C272B: 90                 nop
  1D1C272C: 90                 nop
  1D1C272D: 90                 nop
  1D1C272E: 90                 nop
  1D1C272F: 90                 nop
  1D1C2730: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2734: 83 C0 10           add         eax,10h
  1D1C2737: 50                 push        eax
  1D1C2738: FF 15 34 70 1C 1D  call        dword ptr ds:[1D1C7034h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C273E: C2 04 00           ret         4
  1D1C2741: 90                 nop
  1D1C2742: 90                 nop
  1D1C2743: 90                 nop
  1D1C2744: 90                 nop
  1D1C2745: 90                 nop
  1D1C2746: 90                 nop
  1D1C2747: 90                 nop
  1D1C2748: 90                 nop
  1D1C2749: 90                 nop
  1D1C274A: 90                 nop
  1D1C274B: 90                 nop
  1D1C274C: 90                 nop
  1D1C274D: 90                 nop
  1D1C274E: 90                 nop
  1D1C274F: 90                 nop
  1D1C2750: 56                 push        esi
  1D1C2751: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2755: 57                 push        edi
  1D1C2756: 8D 46 10           lea         eax,[esi+10h]
  1D1C2759: 50                 push        eax
  1D1C275A: FF 15 38 70 1C 1D  call        dword ptr ds:[1D1C7038h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C2760: 8B F8              mov         edi,eax
  1D1C2762: 85 FF              test        edi,edi
  1D1C2764: 75 0D              jne         1D1C2773
  1D1C2766: 85 F6              test        esi,esi
  1D1C2768: 74 09              je          1D1C2773
  1D1C276A: 8B 16              mov         edx,dword ptr [esi]
  1D1C276C: 6A 01              push        1
  1D1C276E: 8B CE              mov         ecx,esi
  1D1C2770: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C2773: 8B C7              mov         eax,edi
  1D1C2775: 5F                 pop         edi
  1D1C2776: 5E                 pop         esi
  1D1C2777: C2 04 00           ret         4
  1D1C277A: 90                 nop
  1D1C277B: 90                 nop
  1D1C277C: 90                 nop
  1D1C277D: 90                 nop
  1D1C277E: 90                 nop
  1D1C277F: 90                 nop
  1D1C2780: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C2786: 6A FF              push        0FFFFFFFFh
  1D1C2788: 68 8B 60 1C 1D     push        1D1C608Bh
  1D1C278D: 50                 push        eax
  1D1C278E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C2795: 53                 push        ebx
  1D1C2796: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C279A: 56                 push        esi
  1D1C279B: 57                 push        edi
  1D1C279C: 33 FF              xor         edi,edi
  1D1C279E: 3B DF              cmp         ebx,edi
  1D1C27A0: 75 19              jne         1D1C27BB
  1D1C27A2: B8 03 40 00 80     mov         eax,80004003h
  1D1C27A7: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C27AB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C27B2: 5F                 pop         edi
  1D1C27B3: 5E                 pop         esi
  1D1C27B4: 5B                 pop         ebx
  1D1C27B5: 83 C4 0C           add         esp,0Ch
  1D1C27B8: C2 08 00           ret         8
  1D1C27BB: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1D1C27BF: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C27C2: 8B 01              mov         eax,dword ptr [ecx]
  1D1C27C4: FF 50 10           call        dword ptr [eax+10h]
  1D1C27C7: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1D1C27CA: 33 C9              xor         ecx,ecx
  1D1C27CC: 3B C2              cmp         eax,edx
  1D1C27CE: 0F 95 C1           setne       cl
  1D1C27D1: 8B C1              mov         eax,ecx
  1D1C27D3: 83 F8 01           cmp         eax,1
  1D1C27D6: 75 09              jne         1D1C27E1
  1D1C27D8: 89 3B              mov         dword ptr [ebx],edi
  1D1C27DA: BF 03 02 04 80     mov         edi,80040203h
  1D1C27DF: EB 31              jmp         1D1C2812
  1D1C27E1: 6A 14              push        14h
  1D1C27E3: E8 F4 35 00 00     call        1D1C5DDC
  1D1C27E8: 83 C4 04           add         esp,4
  1D1C27EB: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1D1C27EF: 3B C7              cmp         eax,edi
  1D1C27F1: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  1D1C27F5: 74 0E              je          1D1C2805
  1D1C27F7: 8B 56 08           mov         edx,dword ptr [esi+8]
  1D1C27FA: 56                 push        esi
  1D1C27FB: 52                 push        edx
  1D1C27FC: 8B C8              mov         ecx,eax
  1D1C27FE: E8 2D FE FF FF     call        1D1C2630
  1D1C2803: EB 02              jmp         1D1C2807
  1D1C2805: 33 C0              xor         eax,eax
  1D1C2807: 3B C7              cmp         eax,edi
  1D1C2809: 89 03              mov         dword ptr [ebx],eax
  1D1C280B: 75 05              jne         1D1C2812
  1D1C280D: BF 0E 00 07 80     mov         edi,8007000Eh
  1D1C2812: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2816: 8B C7              mov         eax,edi
  1D1C2818: 5F                 pop         edi
  1D1C2819: 5E                 pop         esi
  1D1C281A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2821: 5B                 pop         ebx
  1D1C2822: 83 C4 0C           add         esp,0Ch
  1D1C2825: C2 08 00           ret         8
  1D1C2828: 90                 nop
  1D1C2829: 90                 nop
  1D1C282A: 90                 nop
  1D1C282B: 90                 nop
  1D1C282C: 90                 nop
  1D1C282D: 90                 nop
  1D1C282E: 90                 nop
  1D1C282F: 90                 nop
  1D1C2830: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C2836: 6A FF              push        0FFFFFFFFh
  1D1C2838: 68 AB 60 1C 1D     push        1D1C60ABh
  1D1C283D: 50                 push        eax
  1D1C283E: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C2842: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C2849: 81 EC 94 00 00 00  sub         esp,94h
  1D1C284F: 53                 push        ebx
  1D1C2850: 55                 push        ebp
  1D1C2851: 33 ED              xor         ebp,ebp
  1D1C2853: 56                 push        esi
  1D1C2854: 3B C5              cmp         eax,ebp
  1D1C2856: 75 0A              jne         1D1C2862
  1D1C2858: B8 03 40 00 80     mov         eax,80004003h
  1D1C285D: E9 31 01 00 00     jmp         1D1C2993
  1D1C2862: 8B B4 24 B0 00 00  mov         esi,dword ptr [esp+000000B0h]
            00
  1D1C2869: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C286C: 8B 01              mov         eax,dword ptr [ecx]
  1D1C286E: FF 50 10           call        dword ptr [eax+10h]
  1D1C2871: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1D1C2874: 33 C9              xor         ecx,ecx
  1D1C2876: 3B C2              cmp         eax,edx
  1D1C2878: 0F 95 C1           setne       cl
  1D1C287B: 8B C1              mov         eax,ecx
  1D1C287D: 83 F8 01           cmp         eax,1
  1D1C2880: 75 0A              jne         1D1C288C
  1D1C2882: B8 03 02 04 80     mov         eax,80040203h
  1D1C2887: E9 07 01 00 00     jmp         1D1C2993
  1D1C288C: 8B 84 24 BC 00 00  mov         eax,dword ptr [esp+000000BCh]
            00
  1D1C2893: 8B 9C 24 B4 00 00  mov         ebx,dword ptr [esp+000000B4h]
            00
  1D1C289A: 3B C5              cmp         eax,ebp
  1D1C289C: 74 11              je          1D1C28AF
  1D1C289E: 89 28              mov         dword ptr [eax],ebp
  1D1C28A0: 3B DD              cmp         ebx,ebp
  1D1C28A2: 57                 push        edi
  1D1C28A3: 89 6C 24 10        mov         dword ptr [esp+10h],ebp
  1D1C28A7: 0F 84 CD 00 00 00  je          1D1C297A
  1D1C28AD: EB 16              jmp         1D1C28C5
  1D1C28AF: 83 FB 01           cmp         ebx,1
  1D1C28B2: 76 EC              jbe         1D1C28A0
  1D1C28B4: B8 57 00 07 80     mov         eax,80070057h
  1D1C28B9: E9 D5 00 00 00     jmp         1D1C2993
  1D1C28BE: 8B B4 24 B4 00 00  mov         esi,dword ptr [esp+000000B4h]
            00
  1D1C28C5: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C28C9: E8 F2 29 00 00     call        1D1C52C0
  1D1C28CE: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C28D1: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C28D4: 89 AC 24 AC 00 00  mov         dword ptr [esp+000000ACh],ebp
            00
  1D1C28DB: 8D 50 01           lea         edx,[eax+1]
  1D1C28DE: 89 56 04           mov         dword ptr [esi+4],edx
  1D1C28E1: 8B 11              mov         edx,dword ptr [ecx]
  1D1C28E3: 8D 74 24 14        lea         esi,[esp+14h]
  1D1C28E7: 56                 push        esi
  1D1C28E8: 50                 push        eax
  1D1C28E9: FF 52 34           call        dword ptr [edx+34h]
  1D1C28EC: 3B C5              cmp         eax,ebp
  1D1C28EE: 75 76              jne         1D1C2966
  1D1C28F0: 6A 48              push        48h
  1D1C28F2: FF 15 74 70 1C 1D  call        dword ptr ds:[1D1C7074h]    ; ole32.dll!CoTaskMemAlloc
  1D1C28F8: 3B C5              cmp         eax,ebp
  1D1C28FA: 8B 8C 24 BC 00 00  mov         ecx,dword ptr [esp+000000BCh]
            00
  1D1C2901: 89 01              mov         dword ptr [ecx],eax
  1D1C2903: 74 61              je          1D1C2966
  1D1C2905: B9 12 00 00 00     mov         ecx,12h
  1D1C290A: 8D 74 24 14        lea         esi,[esp+14h]
  1D1C290E: 8D 7C 24 5C        lea         edi,[esp+5Ch]
  1D1C2912: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C2916: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C2918: B9 12 00 00 00     mov         ecx,12h
  1D1C291D: 8D 74 24 5C        lea         esi,[esp+5Ch]
  1D1C2921: 8B F8              mov         edi,eax
  1D1C2923: C7 84 24 AC 00 00  mov         dword ptr [esp+000000ACh],0FFFFFFFFh
            00 FF FF FF FF
  1D1C292E: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C2930: 8B B4 24 BC 00 00  mov         esi,dword ptr [esp+000000BCh]
            00
  1D1C2937: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C293B: 83 C6 04           add         esi,4
  1D1C293E: 42                 inc         edx
  1D1C293F: 89 6C 24 58        mov         dword ptr [esp+58h],ebp
  1D1C2943: 89 6C 24 54        mov         dword ptr [esp+54h],ebp
  1D1C2947: 89 6C 24 50        mov         dword ptr [esp+50h],ebp
  1D1C294B: 89 B4 24 BC 00 00  mov         dword ptr [esp+000000BCh],esi
            00
  1D1C2952: 89 54 24 10        mov         dword ptr [esp+10h],edx
  1D1C2956: 4B                 dec         ebx
  1D1C2957: E8 54 29 00 00     call        1D1C52B0
  1D1C295C: 3B DD              cmp         ebx,ebp
  1D1C295E: 0F 85 5A FF FF FF  jne         1D1C28BE
  1D1C2964: EB 14              jmp         1D1C297A
  1D1C2966: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C296A: C7 84 24 AC 00 00  mov         dword ptr [esp+000000ACh],0FFFFFFFFh
            00 FF FF FF FF
  1D1C2975: E8 36 29 00 00     call        1D1C52B0
  1D1C297A: 8B 84 24 C0 00 00  mov         eax,dword ptr [esp+000000C0h]
            00
  1D1C2981: 5F                 pop         edi
  1D1C2982: 3B C5              cmp         eax,ebp
  1D1C2984: 74 06              je          1D1C298C
  1D1C2986: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C298A: 89 10              mov         dword ptr [eax],edx
  1D1C298C: 33 C0              xor         eax,eax
  1D1C298E: 3B DD              cmp         ebx,ebp
  1D1C2990: 0F 95 C0           setne       al
  1D1C2993: 8B 8C 24 A0 00 00  mov         ecx,dword ptr [esp+000000A0h]
            00
  1D1C299A: 5E                 pop         esi
  1D1C299B: 5D                 pop         ebp
  1D1C299C: 5B                 pop         ebx
  1D1C299D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C29A4: 81 C4 A0 00 00 00  add         esp,0A0h
  1D1C29AA: C2 10 00           ret         10h
  1D1C29AD: 90                 nop
  1D1C29AE: 90                 nop
  1D1C29AF: 90                 nop
  1D1C29B0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C29B6: 6A FF              push        0FFFFFFFFh
  1D1C29B8: 68 C8 60 1C 1D     push        1D1C60C8h
  1D1C29BD: 50                 push        eax
  1D1C29BE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C29C5: 83 EC 48           sub         esp,48h
  1D1C29C8: 56                 push        esi
  1D1C29C9: 57                 push        edi
  1D1C29CA: 8B 7C 24 64        mov         edi,dword ptr [esp+64h]
  1D1C29CE: 85 FF              test        edi,edi
  1D1C29D0: 75 15              jne         1D1C29E7
  1D1C29D2: 5F                 pop         edi
  1D1C29D3: 33 C0              xor         eax,eax
  1D1C29D5: 5E                 pop         esi
  1D1C29D6: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  1D1C29DA: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C29E1: 83 C4 54           add         esp,54h
  1D1C29E4: C2 08 00           ret         8
  1D1C29E7: 8B 74 24 60        mov         esi,dword ptr [esp+60h]
  1D1C29EB: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C29EE: 8B 01              mov         eax,dword ptr [ecx]
  1D1C29F0: FF 50 10           call        dword ptr [eax+10h]
  1D1C29F3: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1D1C29F6: 33 C9              xor         ecx,ecx
  1D1C29F8: 3B C2              cmp         eax,edx
  1D1C29FA: 0F 95 C1           setne       cl
  1D1C29FD: 8B C1              mov         eax,ecx
  1D1C29FF: 83 F8 01           cmp         eax,1
  1D1C2A02: 75 18              jne         1D1C2A1C
  1D1C2A04: 5F                 pop         edi
  1D1C2A05: B8 03 02 04 80     mov         eax,80040203h
  1D1C2A0A: 5E                 pop         esi
  1D1C2A0B: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  1D1C2A0F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2A16: 83 C4 54           add         esp,54h
  1D1C2A19: C2 08 00           ret         8
  1D1C2A1C: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C2A1F: 8D 4C 24 08        lea         ecx,[esp+8]
  1D1C2A23: 03 C7              add         eax,edi
  1D1C2A25: 89 46 04           mov         dword ptr [esi+4],eax
  1D1C2A28: E8 93 28 00 00     call        1D1C52C0
  1D1C2A2D: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C2A30: 8D 44 24 08        lea         eax,[esp+8]
  1D1C2A34: 50                 push        eax
  1D1C2A35: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C2A38: 8B 11              mov         edx,dword ptr [ecx]
  1D1C2A3A: 48                 dec         eax
  1D1C2A3B: 50                 push        eax
  1D1C2A3C: C7 44 24 60 00 00  mov         dword ptr [esp+60h],0
            00 00
  1D1C2A44: FF 52 34           call        dword ptr [edx+34h]
  1D1C2A47: 8B F0              mov         esi,eax
  1D1C2A49: 8D 4C 24 08        lea         ecx,[esp+8]
  1D1C2A4D: F7 DE              neg         esi
  1D1C2A4F: 1B F6              sbb         esi,esi
  1D1C2A51: C7 44 24 58 FF FF  mov         dword ptr [esp+58h],0FFFFFFFFh
            FF FF
  1D1C2A59: F7 DE              neg         esi
  1D1C2A5B: E8 50 28 00 00     call        1D1C52B0
  1D1C2A60: 8B 4C 24 50        mov         ecx,dword ptr [esp+50h]
  1D1C2A64: 8B C6              mov         eax,esi
  1D1C2A66: 5F                 pop         edi
  1D1C2A67: 5E                 pop         esi
  1D1C2A68: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2A6F: 83 C4 54           add         esp,54h
  1D1C2A72: C2 08 00           ret         8
  1D1C2A75: 90                 nop
  1D1C2A76: 90                 nop
  1D1C2A77: 90                 nop
  1D1C2A78: 90                 nop
  1D1C2A79: 90                 nop
  1D1C2A7A: 90                 nop
  1D1C2A7B: 90                 nop
  1D1C2A7C: 90                 nop
  1D1C2A7D: 90                 nop
  1D1C2A7E: 90                 nop
  1D1C2A7F: 90                 nop
  1D1C2A80: 56                 push        esi
  1D1C2A81: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C2A85: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C2A88: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1D1C2A8F: 8B 01              mov         eax,dword ptr [ecx]
  1D1C2A91: FF 50 10           call        dword ptr [eax+10h]
  1D1C2A94: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1D1C2A97: 33 C0              xor         eax,eax
  1D1C2A99: 5E                 pop         esi
  1D1C2A9A: C2 04 00           ret         4
  1D1C2A9D: 90                 nop
  1D1C2A9E: 90                 nop
  1D1C2A9F: 90                 nop
  1D1C2AA0: 6A FF              push        0FFFFFFFFh
  1D1C2AA2: 68 F3 60 1C 1D     push        1D1C60F3h
  1D1C2AA7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C2AAD: 50                 push        eax
  1D1C2AAE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C2AB5: 51                 push        ecx
  1D1C2AB6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C2ABA: 53                 push        ebx
  1D1C2ABB: 55                 push        ebp
  1D1C2ABC: 56                 push        esi
  1D1C2ABD: 33 DB              xor         ebx,ebx
  1D1C2ABF: 57                 push        edi
  1D1C2AC0: 8B E9              mov         ebp,ecx
  1D1C2AC2: 53                 push        ebx
  1D1C2AC3: 50                 push        eax
  1D1C2AC4: 89 6C 24 18        mov         dword ptr [esp+18h],ebp
  1D1C2AC8: E8 C3 26 00 00     call        1D1C5190
  1D1C2ACD: 8B 4C 24 38        mov         ecx,dword ptr [esp+38h]
  1D1C2AD1: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  1D1C2AD5: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  1D1C2AD9: 89 4D 1C           mov         dword ptr [ebp+1Ch],ecx
  1D1C2ADC: 8D 4D 34           lea         ecx,[ebp+34h]
  1D1C2ADF: 89 5C 24 1C        mov         dword ptr [esp+1Ch],ebx
  1D1C2AE3: 89 5D 14           mov         dword ptr [ebp+14h],ebx
  1D1C2AE6: 89 5D 18           mov         dword ptr [ebp+18h],ebx
  1D1C2AE9: 89 55 20           mov         dword ptr [ebp+20h],edx
  1D1C2AEC: 88 5D 24           mov         byte ptr [ebp+24h],bl
  1D1C2AEF: 88 5D 25           mov         byte ptr [ebp+25h],bl
  1D1C2AF2: 88 5D 26           mov         byte ptr [ebp+26h],bl
  1D1C2AF5: 89 45 28           mov         dword ptr [ebp+28h],eax
  1D1C2AF8: 89 5D 2C           mov         dword ptr [ebp+2Ch],ebx
  1D1C2AFB: C7 45 30 01 00 00  mov         dword ptr [ebp+30h],1
            00
  1D1C2B02: E8 B9 27 00 00     call        1D1C52C0
  1D1C2B07: 8B 74 24 34        mov         esi,dword ptr [esp+34h]
  1D1C2B0B: 89 9D 80 00 00 00  mov         dword ptr [ebp+00000080h],ebx
  1D1C2B11: 89 9D 84 00 00 00  mov         dword ptr [ebp+00000084h],ebx
  1D1C2B17: C7 85 88 00 00 00  mov         dword ptr [ebp+00000088h],0FFFFFFFFh
            FF FF FF FF
  1D1C2B21: C7 85 8C 00 00 00  mov         dword ptr [ebp+0000008Ch],7FFFFFFFh
            FF FF FF 7F
  1D1C2B2B: 89 9D 90 00 00 00  mov         dword ptr [ebp+00000090h],ebx
  1D1C2B31: 3B F3              cmp         esi,ebx
  1D1C2B33: C6 44 24 1C 01     mov         byte ptr [esp+1Ch],1
  1D1C2B38: C7 85 94 00 00 00  mov         dword ptr [ebp+00000094h],3FF00000h
            00 00 F0 3F
  1D1C2B42: 74 2C              je          1D1C2B70
  1D1C2B44: 56                 push        esi
  1D1C2B45: E8 D6 2F 00 00     call        1D1C5B20
  1D1C2B4A: 40                 inc         eax
  1D1C2B4B: 8D 3C 00           lea         edi,[eax+eax]
  1D1C2B4E: 57                 push        edi
  1D1C2B4F: E8 88 32 00 00     call        1D1C5DDC
  1D1C2B54: 83 C4 04           add         esp,4
  1D1C2B57: 3B C3              cmp         eax,ebx
  1D1C2B59: 89 45 14           mov         dword ptr [ebp+14h],eax
  1D1C2B5C: 74 12              je          1D1C2B70
  1D1C2B5E: 8B CF              mov         ecx,edi
  1D1C2B60: 8B F8              mov         edi,eax
  1D1C2B62: 8B D1              mov         edx,ecx
  1D1C2B64: C1 E9 02           shr         ecx,2
  1D1C2B67: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C2B69: 8B CA              mov         ecx,edx
  1D1C2B6B: 83 E1 03           and         ecx,3
  1D1C2B6E: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C2B70: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C2B74: 5F                 pop         edi
  1D1C2B75: 8B C5              mov         eax,ebp
  1D1C2B77: 5E                 pop         esi
  1D1C2B78: 5D                 pop         ebp
  1D1C2B79: 5B                 pop         ebx
  1D1C2B7A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2B81: 83 C4 10           add         esp,10h
  1D1C2B84: C2 18 00           ret         18h
  1D1C2B87: 90                 nop
  1D1C2B88: 90                 nop
  1D1C2B89: 90                 nop
  1D1C2B8A: 90                 nop
  1D1C2B8B: 90                 nop
  1D1C2B8C: 90                 nop
  1D1C2B8D: 90                 nop
  1D1C2B8E: 90                 nop
  1D1C2B8F: 90                 nop
  1D1C2B90: 6A FF              push        0FFFFFFFFh
  1D1C2B92: 68 13 61 1C 1D     push        1D1C6113h
  1D1C2B97: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C2B9D: 50                 push        eax
  1D1C2B9E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C2BA5: 51                 push        ecx
  1D1C2BA6: 56                 push        esi
  1D1C2BA7: 8B F1              mov         esi,ecx
  1D1C2BA9: 89 74 24 04        mov         dword ptr [esp+4],esi
  1D1C2BAD: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1D1C2BB0: C7 44 24 10 01 00  mov         dword ptr [esp+10h],1
            00 00
  1D1C2BB8: 50                 push        eax
  1D1C2BB9: E8 18 32 00 00     call        1D1C5DD6
  1D1C2BBE: 83 C4 04           add         esp,4
  1D1C2BC1: 8D 4E 34           lea         ecx,[esi+34h]
  1D1C2BC4: C6 44 24 10 00     mov         byte ptr [esp+10h],0
  1D1C2BC9: E8 E2 26 00 00     call        1D1C52B0
  1D1C2BCE: 85 F6              test        esi,esi
  1D1C2BD0: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1D1C2BD8: 74 05              je          1D1C2BDF
  1D1C2BDA: 8D 4E 04           lea         ecx,[esi+4]
  1D1C2BDD: EB 02              jmp         1D1C2BE1
  1D1C2BDF: 33 C9              xor         ecx,ecx
  1D1C2BE1: E8 7A 25 00 00     call        1D1C5160
  1D1C2BE6: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C2BEA: 5E                 pop         esi
  1D1C2BEB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2BF2: 83 C4 10           add         esp,10h
  1D1C2BF5: C3                 ret
  1D1C2BF6: 90                 nop
  1D1C2BF7: 90                 nop
  1D1C2BF8: 90                 nop
  1D1C2BF9: 90                 nop
  1D1C2BFA: 90                 nop
  1D1C2BFB: 90                 nop
  1D1C2BFC: 90                 nop
  1D1C2BFD: 90                 nop
  1D1C2BFE: 90                 nop
  1D1C2BFF: 90                 nop
  1D1C2C00: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C2C04: 56                 push        esi
  1D1C2C05: 57                 push        edi
  1D1C2C06: B9 04 00 00 00     mov         ecx,4
  1D1C2C0B: BF 24 73 1C 1D     mov         edi,1D1C7324h
  1D1C2C10: 8B F0              mov         esi,eax
  1D1C2C12: 33 D2              xor         edx,edx
  1D1C2C14: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C2C16: 75 2D              jne         1D1C2C45
  1D1C2C18: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C2C1C: 85 C0              test        eax,eax
  1D1C2C1E: 74 13              je          1D1C2C33
  1D1C2C20: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C2C24: 83 C0 0C           add         eax,0Ch
  1D1C2C27: 51                 push        ecx
  1D1C2C28: 50                 push        eax
  1D1C2C29: E8 52 26 00 00     call        1D1C5280
  1D1C2C2E: 5F                 pop         edi
  1D1C2C2F: 5E                 pop         esi
  1D1C2C30: C2 0C 00           ret         0Ch
  1D1C2C33: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C2C37: 33 C0              xor         eax,eax
  1D1C2C39: 51                 push        ecx
  1D1C2C3A: 50                 push        eax
  1D1C2C3B: E8 40 26 00 00     call        1D1C5280
  1D1C2C40: 5F                 pop         edi
  1D1C2C41: 5E                 pop         esi
  1D1C2C42: C2 0C 00           ret         0Ch
  1D1C2C45: B9 04 00 00 00     mov         ecx,4
  1D1C2C4A: BF 64 72 1C 1D     mov         edi,1D1C7264h
  1D1C2C4F: 8B F0              mov         esi,eax
  1D1C2C51: 33 D2              xor         edx,edx
  1D1C2C53: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C2C55: 75 1B              jne         1D1C2C72
  1D1C2C57: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C2C5B: 85 C0              test        eax,eax
  1D1C2C5D: 74 D4              je          1D1C2C33
  1D1C2C5F: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C2C63: 83 C0 10           add         eax,10h
  1D1C2C66: 51                 push        ecx
  1D1C2C67: 50                 push        eax
  1D1C2C68: E8 13 26 00 00     call        1D1C5280
  1D1C2C6D: 5F                 pop         edi
  1D1C2C6E: 5E                 pop         esi
  1D1C2C6F: C2 0C 00           ret         0Ch
  1D1C2C72: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C2C76: 52                 push        edx
  1D1C2C77: 50                 push        eax
  1D1C2C78: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C2C7C: 50                 push        eax
  1D1C2C7D: E8 4E 25 00 00     call        1D1C51D0
  1D1C2C82: 5F                 pop         edi
  1D1C2C83: 5E                 pop         esi
  1D1C2C84: C2 0C 00           ret         0Ch
  1D1C2C87: 90                 nop
  1D1C2C88: 90                 nop
  1D1C2C89: 90                 nop
  1D1C2C8A: 90                 nop
  1D1C2C8B: 90                 nop
  1D1C2C8C: 90                 nop
  1D1C2C8D: 90                 nop
  1D1C2C8E: 90                 nop
  1D1C2C8F: 90                 nop
  1D1C2C90: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2C94: 8B 40 28           mov         eax,dword ptr [eax+28h]
  1D1C2C97: 83 C0 0C           add         eax,0Ch
  1D1C2C9A: 50                 push        eax
  1D1C2C9B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2C9D: FF 51 04           call        dword ptr [ecx+4]
  1D1C2CA0: C2 04 00           ret         4
  1D1C2CA3: 90                 nop
  1D1C2CA4: 90                 nop
  1D1C2CA5: 90                 nop
  1D1C2CA6: 90                 nop
  1D1C2CA7: 90                 nop
  1D1C2CA8: 90                 nop
  1D1C2CA9: 90                 nop
  1D1C2CAA: 90                 nop
  1D1C2CAB: 90                 nop
  1D1C2CAC: 90                 nop
  1D1C2CAD: 90                 nop
  1D1C2CAE: 90                 nop
  1D1C2CAF: 90                 nop
  1D1C2CB0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C2CB4: 8B 40 28           mov         eax,dword ptr [eax+28h]
  1D1C2CB7: 83 C0 0C           add         eax,0Ch
  1D1C2CBA: 50                 push        eax
  1D1C2CBB: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2CBD: FF 51 08           call        dword ptr [ecx+8]
  1D1C2CC0: C2 04 00           ret         4
  1D1C2CC3: 90                 nop
  1D1C2CC4: 90                 nop
  1D1C2CC5: 90                 nop
  1D1C2CC6: 90                 nop
  1D1C2CC7: 90                 nop
  1D1C2CC8: 90                 nop
  1D1C2CC9: 90                 nop
  1D1C2CCA: 90                 nop
  1D1C2CCB: 90                 nop
  1D1C2CCC: 90                 nop
  1D1C2CCD: 90                 nop
  1D1C2CCE: 90                 nop
  1D1C2CCF: 90                 nop
  1D1C2CD0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C2CD6: 6A FF              push        0FFFFFFFFh
  1D1C2CD8: 68 28 61 1C 1D     push        1D1C6128h
  1D1C2CDD: 50                 push        eax
  1D1C2CDE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C2CE5: 53                 push        ebx
  1D1C2CE6: 56                 push        esi
  1D1C2CE7: 57                 push        edi
  1D1C2CE8: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1D1C2CEC: 85 FF              test        edi,edi
  1D1C2CEE: 75 19              jne         1D1C2D09
  1D1C2CF0: B8 03 40 00 80     mov         eax,80004003h
  1D1C2CF5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2CF9: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2D00: 5F                 pop         edi
  1D1C2D01: 5E                 pop         esi
  1D1C2D02: 5B                 pop         ebx
  1D1C2D03: 83 C4 0C           add         esp,0Ch
  1D1C2D06: C2 0C 00           ret         0Ch
  1D1C2D09: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1D1C2D0D: 8B 5E 14           mov         ebx,dword ptr [esi+14h]
  1D1C2D10: 53                 push        ebx
  1D1C2D11: 89 5C 24 24        mov         dword ptr [esp+24h],ebx
  1D1C2D15: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C2D1B: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C2D1E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C2D26: 85 C0              test        eax,eax
  1D1C2D28: 74 20              je          1D1C2D4A
  1D1C2D2A: 53                 push        ebx
  1D1C2D2B: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2D31: B8 04 02 04 80     mov         eax,80040204h
  1D1C2D36: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2D3A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2D41: 5F                 pop         edi
  1D1C2D42: 5E                 pop         esi
  1D1C2D43: 5B                 pop         ebx
  1D1C2D44: 83 C4 0C           add         esp,0Ch
  1D1C2D47: C2 0C 00           ret         0Ch
  1D1C2D4A: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  1D1C2D4D: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  1D1C2D50: 85 C9              test        ecx,ecx
  1D1C2D52: 74 27              je          1D1C2D7B
  1D1C2D54: 8A 46 19           mov         al,byte ptr [esi+19h]
  1D1C2D57: 84 C0              test        al,al
  1D1C2D59: 75 20              jne         1D1C2D7B
  1D1C2D5B: 53                 push        ebx
  1D1C2D5C: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2D62: B8 24 02 04 80     mov         eax,80040224h
  1D1C2D67: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2D6B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2D72: 5F                 pop         edi
  1D1C2D73: 5E                 pop         esi
  1D1C2D74: 5B                 pop         ebx
  1D1C2D75: 83 C4 0C           add         esp,0Ch
  1D1C2D78: C2 0C 00           ret         0Ch
  1D1C2D7B: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1D1C2D7F: 83 C6 F4           add         esi,0FFFFFFF4h
  1D1C2D82: 51                 push        ecx
  1D1C2D83: 57                 push        edi
  1D1C2D84: 8B CE              mov         ecx,esi
  1D1C2D86: E8 F5 01 00 00     call        1D1C2F80
  1D1C2D8B: 8B F8              mov         edi,eax
  1D1C2D8D: 85 FF              test        edi,edi
  1D1C2D8F: 7D 24              jge         1D1C2DB5
  1D1C2D91: 8B 16              mov         edx,dword ptr [esi]
  1D1C2D93: 8B CE              mov         ecx,esi
  1D1C2D95: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C2D98: 53                 push        ebx
  1D1C2D99: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2D9F: 8B C7              mov         eax,edi
  1D1C2DA1: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C2DA5: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2DAC: 5F                 pop         edi
  1D1C2DAD: 5E                 pop         esi
  1D1C2DAE: 5B                 pop         ebx
  1D1C2DAF: 83 C4 0C           add         esp,0Ch
  1D1C2DB2: C2 0C 00           ret         0Ch
  1D1C2DB5: 53                 push        ebx
  1D1C2DB6: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C2DBC: 5F                 pop         edi
  1D1C2DBD: 5E                 pop         esi
  1D1C2DBE: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C2DC2: 33 C0              xor         eax,eax
  1D1C2DC4: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C2DCB: 5B                 pop         ebx
  1D1C2DCC: 83 C4 0C           add         esp,0Ch
  1D1C2DCF: C2 0C 00           ret         0Ch
  1D1C2DD2: 90                 nop
  1D1C2DD3: 90                 nop
  1D1C2DD4: 90                 nop
  1D1C2DD5: 90                 nop
  1D1C2DD6: 90                 nop
  1D1C2DD7: 90                 nop
  1D1C2DD8: 90                 nop
  1D1C2DD9: 90                 nop
  1D1C2DDA: 90                 nop
  1D1C2DDB: 90                 nop
  1D1C2DDC: 90                 nop
  1D1C2DDD: 90                 nop
  1D1C2DDE: 90                 nop
  1D1C2DDF: 90                 nop
  1D1C2DE0: 53                 push        ebx
  1D1C2DE1: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  1D1C2DE5: 55                 push        ebp
  1D1C2DE6: 56                 push        esi
  1D1C2DE7: 8B F1              mov         esi,ecx
  1D1C2DE9: 57                 push        edi
  1D1C2DEA: 53                 push        ebx
  1D1C2DEB: 8B 06              mov         eax,dword ptr [esi]
  1D1C2DED: FF 50 28           call        dword ptr [eax+28h]
  1D1C2DF0: 8B F8              mov         edi,eax
  1D1C2DF2: 85 FF              test        edi,edi
  1D1C2DF4: 7D 10              jge         1D1C2E06
  1D1C2DF6: 8B 16              mov         edx,dword ptr [esi]
  1D1C2DF8: 8B CE              mov         ecx,esi
  1D1C2DFA: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C2DFD: 8B C7              mov         eax,edi
  1D1C2DFF: 5F                 pop         edi
  1D1C2E00: 5E                 pop         esi
  1D1C2E01: 5D                 pop         ebp
  1D1C2E02: 5B                 pop         ebx
  1D1C2E03: C2 08 00           ret         8
  1D1C2E06: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  1D1C2E0A: 8B 06              mov         eax,dword ptr [esi]
  1D1C2E0C: 55                 push        ebp
  1D1C2E0D: 8B CE              mov         ecx,esi
  1D1C2E0F: FF 50 20           call        dword ptr [eax+20h]
  1D1C2E12: 8B F8              mov         edi,eax
  1D1C2E14: 85 FF              test        edi,edi
  1D1C2E16: 75 40              jne         1D1C2E58
  1D1C2E18: 89 5E 18           mov         dword ptr [esi+18h],ebx
  1D1C2E1B: 8B 0B              mov         ecx,dword ptr [ebx]
  1D1C2E1D: 53                 push        ebx
  1D1C2E1E: FF 51 04           call        dword ptr [ecx+4]
  1D1C2E21: 8B 16              mov         edx,dword ptr [esi]
  1D1C2E23: 55                 push        ebp
  1D1C2E24: 8B CE              mov         ecx,esi
  1D1C2E26: FF 52 24           call        dword ptr [edx+24h]
  1D1C2E29: 85 F6              test        esi,esi
  1D1C2E2B: 74 05              je          1D1C2E32
  1D1C2E2D: 8D 46 0C           lea         eax,[esi+0Ch]
  1D1C2E30: EB 02              jmp         1D1C2E34
  1D1C2E32: 33 C0              xor         eax,eax
  1D1C2E34: 8B 0B              mov         ecx,dword ptr [ebx]
  1D1C2E36: 55                 push        ebp
  1D1C2E37: 50                 push        eax
  1D1C2E38: 53                 push        ebx
  1D1C2E39: FF 51 10           call        dword ptr [ecx+10h]
  1D1C2E3C: 8B F8              mov         edi,eax
  1D1C2E3E: 85 FF              test        edi,edi
  1D1C2E40: 7C 2D              jl          1D1C2E6F
  1D1C2E42: 8B 16              mov         edx,dword ptr [esi]
  1D1C2E44: 53                 push        ebx
  1D1C2E45: 8B CE              mov         ecx,esi
  1D1C2E47: FF 52 30           call        dword ptr [edx+30h]
  1D1C2E4A: 8B F8              mov         edi,eax
  1D1C2E4C: 85 FF              test        edi,edi
  1D1C2E4E: 7D 3A              jge         1D1C2E8A
  1D1C2E50: 8B 03              mov         eax,dword ptr [ebx]
  1D1C2E52: 53                 push        ebx
  1D1C2E53: FF 50 14           call        dword ptr [eax+14h]
  1D1C2E56: EB 17              jmp         1D1C2E6F
  1D1C2E58: 7D 10              jge         1D1C2E6A
  1D1C2E5A: 81 FF 05 40 00 80  cmp         edi,80004005h
  1D1C2E60: 74 08              je          1D1C2E6A
  1D1C2E62: 81 FF 57 00 07 80  cmp         edi,80070057h
  1D1C2E68: 75 05              jne         1D1C2E6F
  1D1C2E6A: BF 2A 02 04 80     mov         edi,8004022Ah
  1D1C2E6F: 8B 16              mov         edx,dword ptr [esi]
  1D1C2E71: 8B CE              mov         ecx,esi
  1D1C2E73: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C2E76: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C2E79: 85 C0              test        eax,eax
  1D1C2E7B: 74 0D              je          1D1C2E8A
  1D1C2E7D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C2E7F: 50                 push        eax
  1D1C2E80: FF 51 08           call        dword ptr [ecx+8]
  1D1C2E83: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  1D1C2E8A: 8B C7              mov         eax,edi
  1D1C2E8C: 5F                 pop         edi
  1D1C2E8D: 5E                 pop         esi
  1D1C2E8E: 5D                 pop         ebp
  1D1C2E8F: 5B                 pop         ebx
  1D1C2E90: C2 08 00           ret         8
  1D1C2E93: 90                 nop
  1D1C2E94: 90                 nop
  1D1C2E95: 90                 nop
  1D1C2E96: 90                 nop
  1D1C2E97: 90                 nop
  1D1C2E98: 90                 nop
  1D1C2E99: 90                 nop
  1D1C2E9A: 90                 nop
  1D1C2E9B: 90                 nop
  1D1C2E9C: 90                 nop
  1D1C2E9D: 90                 nop
  1D1C2E9E: 90                 nop
  1D1C2E9F: 90                 nop
  1D1C2EA0: 83 EC 08           sub         esp,8
  1D1C2EA3: 53                 push        ebx
  1D1C2EA4: 56                 push        esi
  1D1C2EA5: 57                 push        edi
  1D1C2EA6: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1D1C2EAA: 89 4C 24 10        mov         dword ptr [esp+10h],ecx
  1D1C2EAE: 57                 push        edi
  1D1C2EAF: 8B 07              mov         eax,dword ptr [edi]
  1D1C2EB1: FF 50 14           call        dword ptr [eax+14h]
  1D1C2EB4: 85 C0              test        eax,eax
  1D1C2EB6: 0F 8C B6 00 00 00  jl          1D1C2F72
  1D1C2EBC: 8B 0F              mov         ecx,dword ptr [edi]
  1D1C2EBE: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1D1C2EC2: 8D 44 24 20        lea         eax,[esp+20h]
  1D1C2EC6: 52                 push        edx
  1D1C2EC7: 50                 push        eax
  1D1C2EC8: 6A 01              push        1
  1D1C2ECA: 57                 push        edi
  1D1C2ECB: C7 44 24 30 00 00  mov         dword ptr [esp+30h],0
            00 00
  1D1C2ED3: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  1D1C2EDB: 33 DB              xor         ebx,ebx
  1D1C2EDD: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C2EE0: 85 C0              test        eax,eax
  1D1C2EE2: 75 7C              jne         1D1C2F60
  1D1C2EE4: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C2EE8: 85 C0              test        eax,eax
  1D1C2EEA: 74 15              je          1D1C2F01
  1D1C2EEC: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  1D1C2EF0: 50                 push        eax
  1D1C2EF1: E8 8A 24 00 00     call        1D1C5380
  1D1C2EF6: 85 C0              test        eax,eax
  1D1C2EF8: 75 07              jne         1D1C2F01
  1D1C2EFA: BE 07 02 04 80     mov         esi,80040207h
  1D1C2EFF: EB 37              jmp         1D1C2F38
  1D1C2F01: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  1D1C2F05: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C2F09: 51                 push        ecx
  1D1C2F0A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C2F0E: 52                 push        edx
  1D1C2F0F: E8 CC FE FF FF     call        1D1C2DE0
  1D1C2F14: 8B F0              mov         esi,eax
  1D1C2F16: 85 F6              test        esi,esi
  1D1C2F18: 7D 1E              jge         1D1C2F38
  1D1C2F1A: 85 DB              test        ebx,ebx
  1D1C2F1C: 7C 1A              jl          1D1C2F38
  1D1C2F1E: 81 FE 05 40 00 80  cmp         esi,80004005h
  1D1C2F24: 74 12              je          1D1C2F38
  1D1C2F26: 81 FE 57 00 07 80  cmp         esi,80070057h
  1D1C2F2C: 74 0A              je          1D1C2F38
  1D1C2F2E: 81 FE 2A 02 04 80  cmp         esi,8004022Ah
  1D1C2F34: 74 02              je          1D1C2F38
  1D1C2F36: 8B DE              mov         ebx,esi
  1D1C2F38: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1D1C2F3C: 50                 push        eax
  1D1C2F3D: E8 0E 25 00 00     call        1D1C5450
  1D1C2F42: 85 F6              test        esi,esi
  1D1C2F44: 74 2A              je          1D1C2F70
  1D1C2F46: 8B 0F              mov         ecx,dword ptr [edi]
  1D1C2F48: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1D1C2F4C: 8D 44 24 20        lea         eax,[esp+20h]
  1D1C2F50: 52                 push        edx
  1D1C2F51: 50                 push        eax
  1D1C2F52: 6A 01              push        1
  1D1C2F54: 57                 push        edi
  1D1C2F55: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C2F58: 85 C0              test        eax,eax
  1D1C2F5A: 74 88              je          1D1C2EE4
  1D1C2F5C: 85 DB              test        ebx,ebx
  1D1C2F5E: 75 05              jne         1D1C2F65
  1D1C2F60: BB 07 02 04 80     mov         ebx,80040207h
  1D1C2F65: 5F                 pop         edi
  1D1C2F66: 8B C3              mov         eax,ebx
  1D1C2F68: 5E                 pop         esi
  1D1C2F69: 5B                 pop         ebx
  1D1C2F6A: 83 C4 08           add         esp,8
  1D1C2F6D: C2 0C 00           ret         0Ch
  1D1C2F70: 33 C0              xor         eax,eax
  1D1C2F72: 5F                 pop         edi
  1D1C2F73: 5E                 pop         esi
  1D1C2F74: 5B                 pop         ebx
  1D1C2F75: 83 C4 08           add         esp,8
  1D1C2F78: C2 0C 00           ret         0Ch
  1D1C2F7B: 90                 nop
  1D1C2F7C: 90                 nop
  1D1C2F7D: 90                 nop
  1D1C2F7E: 90                 nop
  1D1C2F7F: 90                 nop
  1D1C2F80: 83 EC 08           sub         esp,8
  1D1C2F83: 53                 push        ebx
  1D1C2F84: 55                 push        ebp
  1D1C2F85: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  1D1C2F89: 56                 push        esi
  1D1C2F8A: 57                 push        edi
  1D1C2F8B: 8B F9              mov         edi,ecx
  1D1C2F8D: 85 ED              test        ebp,ebp
  1D1C2F8F: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C2F97: 74 22              je          1D1C2FBB
  1D1C2F99: 8B CD              mov         ecx,ebp
  1D1C2F9B: E8 A0 23 00 00     call        1D1C5340
  1D1C2FA0: 85 C0              test        eax,eax
  1D1C2FA2: 75 17              jne         1D1C2FBB
  1D1C2FA4: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C2FA8: 55                 push        ebp
  1D1C2FA9: 50                 push        eax
  1D1C2FAA: 8B CF              mov         ecx,edi
  1D1C2FAC: E8 2F FE FF FF     call        1D1C2DE0
  1D1C2FB1: 5F                 pop         edi
  1D1C2FB2: 5E                 pop         esi
  1D1C2FB3: 5D                 pop         ebp
  1D1C2FB4: 5B                 pop         ebx
  1D1C2FB5: 83 C4 08           add         esp,8
  1D1C2FB8: C2 08 00           ret         8
  1D1C2FBB: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  1D1C2FBF: 33 C0              xor         eax,eax
  1D1C2FC1: C7 44 24 14 07 02  mov         dword ptr [esp+14h],80040207h
            04 80
  1D1C2FC9: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1D1C2FCD: 33 C9              xor         ecx,ecx
  1D1C2FCF: 8A 4F 26           mov         cl,byte ptr [edi+26h]
  1D1C2FD2: 3B C1              cmp         eax,ecx
  1D1C2FD4: 75 0D              jne         1D1C2FE3
  1D1C2FD6: 8B 13              mov         edx,dword ptr [ebx]
  1D1C2FD8: 8D 44 24 10        lea         eax,[esp+10h]
  1D1C2FDC: 50                 push        eax
  1D1C2FDD: 53                 push        ebx
  1D1C2FDE: FF 52 30           call        dword ptr [edx+30h]
  1D1C2FE1: EB 0F              jmp         1D1C2FF2
  1D1C2FE3: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  1D1C2FE6: 8D 47 0C           lea         eax,[edi+0Ch]
  1D1C2FE9: 8D 54 24 10        lea         edx,[esp+10h]
  1D1C2FED: 52                 push        edx
  1D1C2FEE: 50                 push        eax
  1D1C2FEF: FF 51 30           call        dword ptr [ecx+30h]
  1D1C2FF2: 85 C0              test        eax,eax
  1D1C2FF4: 7C 3A              jl          1D1C3030
  1D1C2FF6: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C2FFA: 8B CF              mov         ecx,edi
  1D1C2FFC: 50                 push        eax
  1D1C2FFD: 55                 push        ebp
  1D1C2FFE: 53                 push        ebx
  1D1C2FFF: E8 9C FE FF FF     call        1D1C2EA0
  1D1C3004: 8B F0              mov         esi,eax
  1D1C3006: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C300A: 50                 push        eax
  1D1C300B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C300D: FF 51 08           call        dword ptr [ecx+8]
  1D1C3010: 85 F6              test        esi,esi
  1D1C3012: 7D 38              jge         1D1C304C
  1D1C3014: 81 FE 05 40 00 80  cmp         esi,80004005h
  1D1C301A: 74 14              je          1D1C3030
  1D1C301C: 81 FE 57 00 07 80  cmp         esi,80070057h
  1D1C3022: 74 0C              je          1D1C3030
  1D1C3024: 81 FE 2A 02 04 80  cmp         esi,8004022Ah
  1D1C302A: 74 04              je          1D1C3030
  1D1C302C: 89 74 24 14        mov         dword ptr [esp+14h],esi
  1D1C3030: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1D1C3034: 40                 inc         eax
  1D1C3035: 83 F8 02           cmp         eax,2
  1D1C3038: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1D1C303C: 7C 8F              jl          1D1C2FCD
  1D1C303E: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C3042: 5F                 pop         edi
  1D1C3043: 5E                 pop         esi
  1D1C3044: 5D                 pop         ebp
  1D1C3045: 5B                 pop         ebx
  1D1C3046: 83 C4 08           add         esp,8
  1D1C3049: C2 08 00           ret         8
  1D1C304C: 5F                 pop         edi
  1D1C304D: 5E                 pop         esi
  1D1C304E: 5D                 pop         ebp
  1D1C304F: 33 C0              xor         eax,eax
  1D1C3051: 5B                 pop         ebx
  1D1C3052: 83 C4 08           add         esp,8
  1D1C3055: C2 08 00           ret         8
  1D1C3058: 90                 nop
  1D1C3059: 90                 nop
  1D1C305A: 90                 nop
  1D1C305B: 90                 nop
  1D1C305C: 90                 nop
  1D1C305D: 90                 nop
  1D1C305E: 90                 nop
  1D1C305F: 90                 nop
  1D1C3060: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3064: 83 C1 34           add         ecx,34h
  1D1C3067: 50                 push        eax
  1D1C3068: E8 83 22 00 00     call        1D1C52F0
  1D1C306D: 33 C0              xor         eax,eax
  1D1C306F: C2 04 00           ret         4
  1D1C3072: 90                 nop
  1D1C3073: 90                 nop
  1D1C3074: 90                 nop
  1D1C3075: 90                 nop
  1D1C3076: 90                 nop
  1D1C3077: 90                 nop
  1D1C3078: 90                 nop
  1D1C3079: 90                 nop
  1D1C307A: 90                 nop
  1D1C307B: 90                 nop
  1D1C307C: 90                 nop
  1D1C307D: 90                 nop
  1D1C307E: 90                 nop
  1D1C307F: 90                 nop
  1D1C3080: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3084: 56                 push        esi
  1D1C3085: 8B F1              mov         esi,ecx
  1D1C3087: 8D 54 24 08        lea         edx,[esp+8]
  1D1C308B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C308D: 52                 push        edx
  1D1C308E: 50                 push        eax
  1D1C308F: FF 51 24           call        dword ptr [ecx+24h]
  1D1C3092: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C3096: 8B 56 1C           mov         edx,dword ptr [esi+1Ch]
  1D1C3099: 33 C0              xor         eax,eax
  1D1C309B: 3B CA              cmp         ecx,edx
  1D1C309D: 0F 95 C0           setne       al
  1D1C30A0: 48                 dec         eax
  1D1C30A1: 5E                 pop         esi
  1D1C30A2: 25 08 02 04 80     and         eax,80040208h
  1D1C30A7: C2 04 00           ret         4
  1D1C30AA: 90                 nop
  1D1C30AB: 90                 nop
  1D1C30AC: 90                 nop
  1D1C30AD: 90                 nop
  1D1C30AE: 90                 nop
  1D1C30AF: 90                 nop
  1D1C30B0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C30B6: 6A FF              push        0FFFFFFFFh
  1D1C30B8: 68 48 61 1C 1D     push        1D1C6148h
  1D1C30BD: 50                 push        eax
  1D1C30BE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C30C5: 53                 push        ebx
  1D1C30C6: 55                 push        ebp
  1D1C30C7: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  1D1C30CB: 56                 push        esi
  1D1C30CC: 57                 push        edi
  1D1C30CD: 85 ED              test        ebp,ebp
  1D1C30CF: 75 0A              jne         1D1C30DB
  1D1C30D1: B8 03 40 00 80     mov         eax,80004003h
  1D1C30D6: E9 2D 01 00 00     jmp         1D1C3208
  1D1C30DB: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  1D1C30DF: 85 C0              test        eax,eax
  1D1C30E1: 75 0A              jne         1D1C30ED
  1D1C30E3: B8 03 40 00 80     mov         eax,80004003h
  1D1C30E8: E9 1B 01 00 00     jmp         1D1C3208
  1D1C30ED: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1D1C30F1: 8B 77 14           mov         esi,dword ptr [edi+14h]
  1D1C30F4: 56                 push        esi
  1D1C30F5: 89 74 24 28        mov         dword ptr [esp+28h],esi
  1D1C30F9: 89 74 24 24        mov         dword ptr [esp+24h],esi
  1D1C30FD: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3103: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C3106: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  1D1C310E: 85 C0              test        eax,eax
  1D1C3110: 74 11              je          1D1C3123
  1D1C3112: 56                 push        esi
  1D1C3113: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3119: B8 04 02 04 80     mov         eax,80040204h
  1D1C311E: E9 E5 00 00 00     jmp         1D1C3208
  1D1C3123: 8B 47 1C           mov         eax,dword ptr [edi+1Ch]
  1D1C3126: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  1D1C3129: 85 C9              test        ecx,ecx
  1D1C312B: 74 18              je          1D1C3145
  1D1C312D: 8A 47 19           mov         al,byte ptr [edi+19h]
  1D1C3130: 84 C0              test        al,al
  1D1C3132: 75 11              jne         1D1C3145
  1D1C3134: 56                 push        esi
  1D1C3135: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C313B: B8 24 02 04 80     mov         eax,80040224h
  1D1C3140: E9 C3 00 00 00     jmp         1D1C3208
  1D1C3145: 8B 57 F4           mov         edx,dword ptr [edi-0Ch]
  1D1C3148: 8D 77 F4           lea         esi,[edi-0Ch]
  1D1C314B: 55                 push        ebp
  1D1C314C: 8B CE              mov         ecx,esi
  1D1C314E: FF 52 28           call        dword ptr [edx+28h]
  1D1C3151: 8B D8              mov         ebx,eax
  1D1C3153: 85 DB              test        ebx,ebx
  1D1C3155: 7D 19              jge         1D1C3170
  1D1C3157: 8B 06              mov         eax,dword ptr [esi]
  1D1C3159: 8B CE              mov         ecx,esi
  1D1C315B: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C315E: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1D1C3162: 51                 push        ecx
  1D1C3163: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3169: 8B C3              mov         eax,ebx
  1D1C316B: E9 98 00 00 00     jmp         1D1C3208
  1D1C3170: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  1D1C3174: 8B 16              mov         edx,dword ptr [esi]
  1D1C3176: 50                 push        eax
  1D1C3177: 8B CE              mov         ecx,esi
  1D1C3179: FF 52 20           call        dword ptr [edx+20h]
  1D1C317C: 8B D8              mov         ebx,eax
  1D1C317E: 85 DB              test        ebx,ebx
  1D1C3180: 74 2F              je          1D1C31B1
  1D1C3182: 8B 16              mov         edx,dword ptr [esi]
  1D1C3184: 8B CE              mov         ecx,esi
  1D1C3186: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C3189: 85 DB              test        ebx,ebx
  1D1C318B: 7D 10              jge         1D1C319D
  1D1C318D: 81 FB 05 40 00 80  cmp         ebx,80004005h
  1D1C3193: 74 08              je          1D1C319D
  1D1C3195: 81 FB 57 00 07 80  cmp         ebx,80070057h
  1D1C319B: 75 05              jne         1D1C31A2
  1D1C319D: BB 2A 02 04 80     mov         ebx,8004022Ah
  1D1C31A2: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1D1C31A6: 50                 push        eax
  1D1C31A7: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C31AD: 8B C3              mov         eax,ebx
  1D1C31AF: EB 57              jmp         1D1C3208
  1D1C31B1: 89 6F 0C           mov         dword ptr [edi+0Ch],ebp
  1D1C31B4: 8B 4D 00           mov         ecx,dword ptr [ebp]
  1D1C31B7: 55                 push        ebp
  1D1C31B8: FF 51 04           call        dword ptr [ecx+4]
  1D1C31BB: 8B 16              mov         edx,dword ptr [esi]
  1D1C31BD: 8B CE              mov         ecx,esi
  1D1C31BF: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  1D1C31C3: 50                 push        eax
  1D1C31C4: FF 52 24           call        dword ptr [edx+24h]
  1D1C31C7: 8B 16              mov         edx,dword ptr [esi]
  1D1C31C9: 55                 push        ebp
  1D1C31CA: 8B CE              mov         ecx,esi
  1D1C31CC: FF 52 30           call        dword ptr [edx+30h]
  1D1C31CF: 8B E8              mov         ebp,eax
  1D1C31D1: 85 ED              test        ebp,ebp
  1D1C31D3: 7D 26              jge         1D1C31FB
  1D1C31D5: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C31D8: 50                 push        eax
  1D1C31D9: 8B 08              mov         ecx,dword ptr [eax]
  1D1C31DB: FF 51 08           call        dword ptr [ecx+8]
  1D1C31DE: C7 47 0C 00 00 00  mov         dword ptr [edi+0Ch],0
            00
  1D1C31E5: 8B 16              mov         edx,dword ptr [esi]
  1D1C31E7: 8B CE              mov         ecx,esi
  1D1C31E9: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C31EC: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1D1C31F0: 50                 push        eax
  1D1C31F1: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C31F7: 8B C5              mov         eax,ebp
  1D1C31F9: EB 0D              jmp         1D1C3208
  1D1C31FB: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1D1C31FF: 51                 push        ecx
  1D1C3200: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3206: 33 C0              xor         eax,eax
  1D1C3208: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C320C: 5F                 pop         edi
  1D1C320D: 5E                 pop         esi
  1D1C320E: 5D                 pop         ebp
  1D1C320F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3216: 5B                 pop         ebx
  1D1C3217: 83 C4 0C           add         esp,0Ch
  1D1C321A: C2 0C 00           ret         0Ch
  1D1C321D: 90                 nop
  1D1C321E: 90                 nop
  1D1C321F: 90                 nop
  1D1C3220: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C3226: 6A FF              push        0FFFFFFFFh
  1D1C3228: 68 68 61 1C 1D     push        1D1C6168h
  1D1C322D: 50                 push        eax
  1D1C322E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C3235: 56                 push        esi
  1D1C3236: 57                 push        edi
  1D1C3237: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1D1C323B: 8B 77 14           mov         esi,dword ptr [edi+14h]
  1D1C323E: 56                 push        esi
  1D1C323F: 89 74 24 1C        mov         dword ptr [esp+1Ch],esi
  1D1C3243: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3249: 8B 47 1C           mov         eax,dword ptr [edi+1Ch]
  1D1C324C: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C3254: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  1D1C3257: 85 C9              test        ecx,ecx
  1D1C3259: 74 1F              je          1D1C327A
  1D1C325B: 56                 push        esi
  1D1C325C: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3262: B8 24 02 04 80     mov         eax,80040224h
  1D1C3267: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C326B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3272: 5F                 pop         edi
  1D1C3273: 5E                 pop         esi
  1D1C3274: 83 C4 0C           add         esp,0Ch
  1D1C3277: C2 04 00           ret         4
  1D1C327A: 83 C7 F4           add         edi,0FFFFFFF4h
  1D1C327D: 57                 push        edi
  1D1C327E: E8 2D 00 00 00     call        1D1C32B0
  1D1C3283: 56                 push        esi
  1D1C3284: 8B F8              mov         edi,eax
  1D1C3286: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C328C: 8B C7              mov         eax,edi
  1D1C328E: 5F                 pop         edi
  1D1C328F: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3293: 5E                 pop         esi
  1D1C3294: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C329B: 83 C4 0C           add         esp,0Ch
  1D1C329E: C2 04 00           ret         4
  1D1C32A1: 90                 nop
  1D1C32A2: 90                 nop
  1D1C32A3: 90                 nop
  1D1C32A4: 90                 nop
  1D1C32A5: 90                 nop
  1D1C32A6: 90                 nop
  1D1C32A7: 90                 nop
  1D1C32A8: 90                 nop
  1D1C32A9: 90                 nop
  1D1C32AA: 90                 nop
  1D1C32AB: 90                 nop
  1D1C32AC: 90                 nop
  1D1C32AD: 90                 nop
  1D1C32AE: 90                 nop
  1D1C32AF: 90                 nop
  1D1C32B0: 56                 push        esi
  1D1C32B1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C32B5: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C32B8: 85 C0              test        eax,eax
  1D1C32BA: 74 21              je          1D1C32DD
  1D1C32BC: 8B 06              mov         eax,dword ptr [esi]
  1D1C32BE: 8B CE              mov         ecx,esi
  1D1C32C0: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C32C3: 85 C0              test        eax,eax
  1D1C32C5: 7C 1B              jl          1D1C32E2
  1D1C32C7: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C32CA: 50                 push        eax
  1D1C32CB: 8B 08              mov         ecx,dword ptr [eax]
  1D1C32CD: FF 51 08           call        dword ptr [ecx+8]
  1D1C32D0: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  1D1C32D7: 33 C0              xor         eax,eax
  1D1C32D9: 5E                 pop         esi
  1D1C32DA: C2 04 00           ret         4
  1D1C32DD: B8 01 00 00 00     mov         eax,1
  1D1C32E2: 5E                 pop         esi
  1D1C32E3: C2 04 00           ret         4
  1D1C32E6: 90                 nop
  1D1C32E7: 90                 nop
  1D1C32E8: 90                 nop
  1D1C32E9: 90                 nop
  1D1C32EA: 90                 nop
  1D1C32EB: 90                 nop
  1D1C32EC: 90                 nop
  1D1C32ED: 90                 nop
  1D1C32EE: 90                 nop
  1D1C32EF: 90                 nop
  1D1C32F0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C32F4: 85 C9              test        ecx,ecx
  1D1C32F6: 75 08              jne         1D1C3300
  1D1C32F8: B8 03 40 00 80     mov         eax,80004003h
  1D1C32FD: C2 08 00           ret         8
  1D1C3300: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3304: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  1D1C3307: 85 C0              test        eax,eax
  1D1C3309: 89 01              mov         dword ptr [ecx],eax
  1D1C330B: 74 0B              je          1D1C3318
  1D1C330D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C330F: 50                 push        eax
  1D1C3310: FF 51 04           call        dword ptr [ecx+4]
  1D1C3313: 33 C0              xor         eax,eax
  1D1C3315: C2 08 00           ret         8
  1D1C3318: B8 09 02 04 80     mov         eax,80040209h
  1D1C331D: C2 08 00           ret         8
  1D1C3320: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C3326: 6A FF              push        0FFFFFFFFh
  1D1C3328: 68 88 61 1C 1D     push        1D1C6188h
  1D1C332D: 50                 push        eax
  1D1C332E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C3335: 53                 push        ebx
  1D1C3336: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C333A: 56                 push        esi
  1D1C333B: 85 DB              test        ebx,ebx
  1D1C333D: 57                 push        edi
  1D1C333E: 75 19              jne         1D1C3359
  1D1C3340: B8 03 40 00 80     mov         eax,80004003h
  1D1C3345: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C3349: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3350: 5F                 pop         edi
  1D1C3351: 5E                 pop         esi
  1D1C3352: 5B                 pop         ebx
  1D1C3353: 83 C4 0C           add         esp,0Ch
  1D1C3356: C2 08 00           ret         8
  1D1C3359: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1D1C335D: 8B 77 14           mov         esi,dword ptr [edi+14h]
  1D1C3360: 56                 push        esi
  1D1C3361: 89 74 24 24        mov         dword ptr [esp+24h],esi
  1D1C3365: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C336B: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C336E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C3376: 85 C0              test        eax,eax
  1D1C3378: 74 27              je          1D1C33A1
  1D1C337A: 83 C7 28           add         edi,28h
  1D1C337D: 57                 push        edi
  1D1C337E: 53                 push        ebx
  1D1C337F: E8 EC 20 00 00     call        1D1C5470
  1D1C3384: 56                 push        esi
  1D1C3385: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C338B: 33 C0              xor         eax,eax
  1D1C338D: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C3391: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3398: 5F                 pop         edi
  1D1C3399: 5E                 pop         esi
  1D1C339A: 5B                 pop         ebx
  1D1C339B: 83 C4 0C           add         esp,0Ch
  1D1C339E: C2 08 00           ret         8
  1D1C33A1: 8B CB              mov         ecx,ebx
  1D1C33A3: E8 78 1F 00 00     call        1D1C5320
  1D1C33A8: 56                 push        esi
  1D1C33A9: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C33AF: 5F                 pop         edi
  1D1C33B0: 5E                 pop         esi
  1D1C33B1: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C33B5: B8 09 02 04 80     mov         eax,80040209h
  1D1C33BA: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C33C1: 5B                 pop         ebx
  1D1C33C2: 83 C4 0C           add         esp,0Ch
  1D1C33C5: C2 08 00           ret         8
  1D1C33C8: 90                 nop
  1D1C33C9: 90                 nop
  1D1C33CA: 90                 nop
  1D1C33CB: 90                 nop
  1D1C33CC: 90                 nop
  1D1C33CD: 90                 nop
  1D1C33CE: 90                 nop
  1D1C33CF: 90                 nop
  1D1C33D0: 57                 push        edi
  1D1C33D1: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C33D5: 85 FF              test        edi,edi
  1D1C33D7: 75 09              jne         1D1C33E2
  1D1C33D9: B8 03 40 00 80     mov         eax,80004003h
  1D1C33DE: 5F                 pop         edi
  1D1C33DF: C2 08 00           ret         8
  1D1C33E2: 56                 push        esi
  1D1C33E3: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C33E7: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  1D1C33EA: 85 C0              test        eax,eax
  1D1C33EC: 74 05              je          1D1C33F3
  1D1C33EE: 83 C0 0C           add         eax,0Ch
  1D1C33F1: EB 02              jmp         1D1C33F5
  1D1C33F3: 33 C0              xor         eax,eax
  1D1C33F5: 89 07              mov         dword ptr [edi],eax
  1D1C33F7: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  1D1C33FA: 85 C0              test        eax,eax
  1D1C33FC: 74 0A              je          1D1C3408
  1D1C33FE: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  1D1C3401: 83 C0 0C           add         eax,0Ch
  1D1C3404: 50                 push        eax
  1D1C3405: FF 51 04           call        dword ptr [ecx+4]
  1D1C3408: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C340B: 85 C0              test        eax,eax
  1D1C340D: 74 1C              je          1D1C342B
  1D1C340F: 68 80 00 00 00     push        80h
  1D1C3414: 8D 57 08           lea         edx,[edi+8]
  1D1C3417: 50                 push        eax
  1D1C3418: 52                 push        edx
  1D1C3419: E8 62 26 00 00     call        1D1C5A80
  1D1C341E: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1D1C3421: 5E                 pop         esi
  1D1C3422: 89 47 04           mov         dword ptr [edi+4],eax
  1D1C3425: 33 C0              xor         eax,eax
  1D1C3427: 5F                 pop         edi
  1D1C3428: C2 08 00           ret         8
  1D1C342B: 66 C7 47 08 00 00  mov         word ptr [edi+8],0
  1D1C3431: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1D1C3434: 89 47 04           mov         dword ptr [edi+4],eax
  1D1C3437: 5E                 pop         esi
  1D1C3438: 33 C0              xor         eax,eax
  1D1C343A: 5F                 pop         edi
  1D1C343B: C2 08 00           ret         8
  1D1C343E: 90                 nop
  1D1C343F: 90                 nop
  1D1C3440: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C3444: 85 C0              test        eax,eax
  1D1C3446: 75 08              jne         1D1C3450
  1D1C3448: B8 03 40 00 80     mov         eax,80004003h
  1D1C344D: C2 08 00           ret         8
  1D1C3450: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3454: 8B 51 10           mov         edx,dword ptr [ecx+10h]
  1D1C3457: 89 10              mov         dword ptr [eax],edx
  1D1C3459: 33 C0              xor         eax,eax
  1D1C345B: C2 08 00           ret         8
  1D1C345E: 90                 nop
  1D1C345F: 90                 nop
  1D1C3460: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C3464: 85 C0              test        eax,eax
  1D1C3466: 75 08              jne         1D1C3470
  1D1C3468: B8 03 40 00 80     mov         eax,80004003h
  1D1C346D: C2 08 00           ret         8
  1D1C3470: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C3474: 50                 push        eax
  1D1C3475: 83 C1 F4           add         ecx,0FFFFFFF4h
  1D1C3478: 8B 11              mov         edx,dword ptr [ecx]
  1D1C347A: FF 52 20           call        dword ptr [edx+20h]
  1D1C347D: 85 C0              test        eax,eax
  1D1C347F: 7D 05              jge         1D1C3486
  1D1C3481: B8 01 00 00 00     mov         eax,1
  1D1C3486: C2 08 00           ret         8
  1D1C3489: 90                 nop
  1D1C348A: 90                 nop
  1D1C348B: 90                 nop
  1D1C348C: 90                 nop
  1D1C348D: 90                 nop
  1D1C348E: 90                 nop
  1D1C348F: 90                 nop
  1D1C3490: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C3496: 6A FF              push        0FFFFFFFFh
  1D1C3498: 68 AB 61 1C 1D     push        1D1C61ABh
  1D1C349D: 50                 push        eax
  1D1C349E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C34A5: 56                 push        esi
  1D1C34A6: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1D1C34AA: 85 F6              test        esi,esi
  1D1C34AC: 75 17              jne         1D1C34C5
  1D1C34AE: B8 03 40 00 80     mov         eax,80004003h
  1D1C34B3: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C34B7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C34BE: 5E                 pop         esi
  1D1C34BF: 83 C4 0C           add         esp,0Ch
  1D1C34C2: C2 08 00           ret         8
  1D1C34C5: 6A 14              push        14h
  1D1C34C7: E8 10 29 00 00     call        1D1C5DDC
  1D1C34CC: 83 C4 04           add         esp,4
  1D1C34CF: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1D1C34D3: 85 C0              test        eax,eax
  1D1C34D5: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  1D1C34DD: 74 13              je          1D1C34F2
  1D1C34DF: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C34E3: 6A 00              push        0
  1D1C34E5: 83 C1 F4           add         ecx,0FFFFFFF4h
  1D1C34E8: 51                 push        ecx
  1D1C34E9: 8B C8              mov         ecx,eax
  1D1C34EB: E8 40 F1 FF FF     call        1D1C2630
  1D1C34F0: EB 02              jmp         1D1C34F4
  1D1C34F2: 33 C0              xor         eax,eax
  1D1C34F4: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C34F8: 89 06              mov         dword ptr [esi],eax
  1D1C34FA: F7 D8              neg         eax
  1D1C34FC: 1B C0              sbb         eax,eax
  1D1C34FE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3505: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  1D1C350A: 5E                 pop         esi
  1D1C350B: 05 0E 00 07 80     add         eax,8007000Eh
  1D1C3510: 83 C4 0C           add         esp,0Ch
  1D1C3513: C2 08 00           ret         8
  1D1C3516: 90                 nop
  1D1C3517: 90                 nop
  1D1C3518: 90                 nop
  1D1C3519: 90                 nop
  1D1C351A: 90                 nop
  1D1C351B: 90                 nop
  1D1C351C: 90                 nop
  1D1C351D: 90                 nop
  1D1C351E: 90                 nop
  1D1C351F: 90                 nop
  1D1C3520: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C3525: C2 08 00           ret         8
  1D1C3528: 90                 nop
  1D1C3529: 90                 nop
  1D1C352A: 90                 nop
  1D1C352B: 90                 nop
  1D1C352C: 90                 nop
  1D1C352D: 90                 nop
  1D1C352E: 90                 nop
  1D1C352F: 90                 nop
  1D1C3530: 8B 41 30           mov         eax,dword ptr [ecx+30h]
  1D1C3533: C3                 ret
  1D1C3534: 90                 nop
  1D1C3535: 90                 nop
  1D1C3536: 90                 nop
  1D1C3537: 90                 nop
  1D1C3538: 90                 nop
  1D1C3539: 90                 nop
  1D1C353A: 90                 nop
  1D1C353B: 90                 nop
  1D1C353C: 90                 nop
  1D1C353D: 90                 nop
  1D1C353E: 90                 nop
  1D1C353F: 90                 nop
  1D1C3540: 56                 push        esi
  1D1C3541: 57                 push        edi
  1D1C3542: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C3546: 8B 77 10           mov         esi,dword ptr [edi+10h]
  1D1C3549: 56                 push        esi
  1D1C354A: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3550: 56                 push        esi
  1D1C3551: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C3555: 89 47 1C           mov         dword ptr [edi+1Ch],eax
  1D1C3558: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C355E: 5F                 pop         edi
  1D1C355F: 33 C0              xor         eax,eax
  1D1C3561: 5E                 pop         esi
  1D1C3562: C2 08 00           ret         8
  1D1C3565: 90                 nop
  1D1C3566: 90                 nop
  1D1C3567: 90                 nop
  1D1C3568: 90                 nop
  1D1C3569: 90                 nop
  1D1C356A: 90                 nop
  1D1C356B: 90                 nop
  1D1C356C: 90                 nop
  1D1C356D: 90                 nop
  1D1C356E: 90                 nop
  1D1C356F: 90                 nop
  1D1C3570: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C3574: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C3578: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C357C: 89 48 74           mov         dword ptr [eax+74h],ecx
  1D1C357F: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C3583: 89 50 78           mov         dword ptr [eax+78h],edx
  1D1C3586: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C358A: 89 48 7C           mov         dword ptr [eax+7Ch],ecx
  1D1C358D: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C3591: 89 90 80 00 00 00  mov         dword ptr [eax+00000080h],edx
  1D1C3597: 8B 54 24 1C        mov         edx,dword ptr [esp+1Ch]
  1D1C359B: 89 88 84 00 00 00  mov         dword ptr [eax+00000084h],ecx
  1D1C35A1: 89 90 88 00 00 00  mov         dword ptr [eax+00000088h],edx
  1D1C35A7: 33 C0              xor         eax,eax
  1D1C35A9: C2 1C 00           ret         1Ch
  1D1C35AC: 90                 nop
  1D1C35AD: 90                 nop
  1D1C35AE: 90                 nop
  1D1C35AF: 90                 nop
  1D1C35B0: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C35B4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C35B8: 56                 push        esi
  1D1C35B9: 8B F1              mov         esi,ecx
  1D1C35BB: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C35BF: 6A 01              push        1
  1D1C35C1: 50                 push        eax
  1D1C35C2: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C35C6: 51                 push        ecx
  1D1C35C7: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C35CB: 52                 push        edx
  1D1C35CC: 50                 push        eax
  1D1C35CD: 51                 push        ecx
  1D1C35CE: 8B CE              mov         ecx,esi
  1D1C35D0: E8 CB F4 FF FF     call        1D1C2AA0
  1D1C35D5: 33 C0              xor         eax,eax
  1D1C35D7: 89 86 98 00 00 00  mov         dword ptr [esi+00000098h],eax
  1D1C35DD: 89 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],eax
  1D1C35E3: 8B C6              mov         eax,esi
  1D1C35E5: 5E                 pop         esi
  1D1C35E6: C2 14 00           ret         14h
  1D1C35E9: 90                 nop
  1D1C35EA: 90                 nop
  1D1C35EB: 90                 nop
  1D1C35EC: 90                 nop
  1D1C35ED: 90                 nop
  1D1C35EE: 90                 nop
  1D1C35EF: 90                 nop
  1D1C35F0: 8B 01              mov         eax,dword ptr [ecx]
  1D1C35F2: 8D 91 98 00 00 00  lea         edx,[ecx+00000098h]
  1D1C35F8: 52                 push        edx
  1D1C35F9: 8B 91 9C 00 00 00  mov         edx,dword ptr [ecx+0000009Ch]
  1D1C35FF: 52                 push        edx
  1D1C3600: FF 50 38           call        dword ptr [eax+38h]
  1D1C3603: C2 04 00           ret         4
  1D1C3606: 90                 nop
  1D1C3607: 90                 nop
  1D1C3608: 90                 nop
  1D1C3609: 90                 nop
  1D1C360A: 90                 nop
  1D1C360B: 90                 nop
  1D1C360C: 90                 nop
  1D1C360D: 90                 nop
  1D1C360E: 90                 nop
  1D1C360F: 90                 nop
  1D1C3610: 56                 push        esi
  1D1C3611: 57                 push        edi
  1D1C3612: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C3616: 8B F1              mov         esi,ecx
  1D1C3618: 57                 push        edi
  1D1C3619: E8 62 FA FF FF     call        1D1C3080
  1D1C361E: 85 C0              test        eax,eax
  1D1C3620: 7C 1B              jl          1D1C363D
  1D1C3622: 8B 07              mov         eax,dword ptr [edi]
  1D1C3624: 81 C6 9C 00 00 00  add         esi,9Ch
  1D1C362A: 56                 push        esi
  1D1C362B: 68 B4 72 1C 1D     push        1D1C72B4h
  1D1C3630: 57                 push        edi
  1D1C3631: FF 10              call        dword ptr [eax]
  1D1C3633: 33 C9              xor         ecx,ecx
  1D1C3635: 85 C0              test        eax,eax
  1D1C3637: 0F 9D C1           setge       cl
  1D1C363A: 49                 dec         ecx
  1D1C363B: 23 C1              and         eax,ecx
  1D1C363D: 5F                 pop         edi
  1D1C363E: 5E                 pop         esi
  1D1C363F: C2 04 00           ret         4
  1D1C3642: 90                 nop
  1D1C3643: 90                 nop
  1D1C3644: 90                 nop
  1D1C3645: 90                 nop
  1D1C3646: 90                 nop
  1D1C3647: 90                 nop
  1D1C3648: 90                 nop
  1D1C3649: 90                 nop
  1D1C364A: 90                 nop
  1D1C364B: 90                 nop
  1D1C364C: 90                 nop
  1D1C364D: 90                 nop
  1D1C364E: 90                 nop
  1D1C364F: 90                 nop
  1D1C3650: 56                 push        esi
  1D1C3651: 8B F1              mov         esi,ecx
  1D1C3653: 8B 86 98 00 00 00  mov         eax,dword ptr [esi+00000098h]
  1D1C3659: 85 C0              test        eax,eax
  1D1C365B: 74 20              je          1D1C367D
  1D1C365D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C365F: 50                 push        eax
  1D1C3660: FF 51 18           call        dword ptr [ecx+18h]
  1D1C3663: 85 C0              test        eax,eax
  1D1C3665: 7C 32              jl          1D1C3699
  1D1C3667: 8B 86 98 00 00 00  mov         eax,dword ptr [esi+00000098h]
  1D1C366D: 50                 push        eax
  1D1C366E: 8B 10              mov         edx,dword ptr [eax]
  1D1C3670: FF 52 08           call        dword ptr [edx+8]
  1D1C3673: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],0
            00 00 00 00
  1D1C367D: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  1D1C3683: 85 C0              test        eax,eax
  1D1C3685: 74 10              je          1D1C3697
  1D1C3687: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3689: 50                 push        eax
  1D1C368A: FF 51 08           call        dword ptr [ecx+8]
  1D1C368D: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  1D1C3697: 33 C0              xor         eax,eax
  1D1C3699: 5E                 pop         esi
  1D1C369A: C3                 ret
  1D1C369B: 90                 nop
  1D1C369C: 90                 nop
  1D1C369D: 90                 nop
  1D1C369E: 90                 nop
  1D1C369F: 90                 nop
  1D1C36A0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C36A4: 50                 push        eax
  1D1C36A5: E8 76 E2 FF FF     call        1D1C1920
  1D1C36AA: C2 04 00           ret         4
  1D1C36AD: 90                 nop
  1D1C36AE: 90                 nop
  1D1C36AF: 90                 nop
  1D1C36B0: 83 EC 10           sub         esp,10h
  1D1C36B3: 53                 push        ebx
  1D1C36B4: 55                 push        ebp
  1D1C36B5: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  1D1C36B9: 33 C0              xor         eax,eax
  1D1C36BB: 56                 push        esi
  1D1C36BC: 8B 74 24 24        mov         esi,dword ptr [esp+24h]
  1D1C36C0: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  1D1C36C4: 8B D9              mov         ebx,ecx
  1D1C36C6: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1D1C36CA: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1D1C36CE: 57                 push        edi
  1D1C36CF: C7 06 00 00 00 00  mov         dword ptr [esi],0
  1D1C36D5: 8B 4D 00           mov         ecx,dword ptr [ebp]
  1D1C36D8: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1D1C36DC: 52                 push        edx
  1D1C36DD: 55                 push        ebp
  1D1C36DE: 89 44 24 24        mov         dword ptr [esp+24h],eax
  1D1C36E2: FF 51 14           call        dword ptr [ecx+14h]
  1D1C36E5: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C36E9: 85 C0              test        eax,eax
  1D1C36EB: 75 08              jne         1D1C36F5
  1D1C36ED: C7 44 24 18 01 00  mov         dword ptr [esp+18h],1
            00 00
  1D1C36F5: 8B 45 00           mov         eax,dword ptr [ebp]
  1D1C36F8: 56                 push        esi
  1D1C36F9: 55                 push        ebp
  1D1C36FA: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C36FD: 85 C0              test        eax,eax
  1D1C36FF: 7C 2F              jl          1D1C3730
  1D1C3701: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C3703: 8B 13              mov         edx,dword ptr [ebx]
  1D1C3705: 8D 44 24 10        lea         eax,[esp+10h]
  1D1C3709: 50                 push        eax
  1D1C370A: 51                 push        ecx
  1D1C370B: 8B CB              mov         ecx,ebx
  1D1C370D: FF 52 3C           call        dword ptr [edx+3Ch]
  1D1C3710: 85 C0              test        eax,eax
  1D1C3712: 7C 1C              jl          1D1C3730
  1D1C3714: 8B 06              mov         eax,dword ptr [esi]
  1D1C3716: 8B 55 00           mov         edx,dword ptr [ebp]
  1D1C3719: 6A 00              push        0
  1D1C371B: 50                 push        eax
  1D1C371C: 55                 push        ebp
  1D1C371D: FF 52 10           call        dword ptr [edx+10h]
  1D1C3720: 85 C0              test        eax,eax
  1D1C3722: 7C 0C              jl          1D1C3730
  1D1C3724: 5F                 pop         edi
  1D1C3725: 5E                 pop         esi
  1D1C3726: 5D                 pop         ebp
  1D1C3727: 33 C0              xor         eax,eax
  1D1C3729: 5B                 pop         ebx
  1D1C372A: 83 C4 10           add         esp,10h
  1D1C372D: C2 08 00           ret         8
  1D1C3730: 8B 06              mov         eax,dword ptr [esi]
  1D1C3732: 85 C0              test        eax,eax
  1D1C3734: 74 0C              je          1D1C3742
  1D1C3736: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3738: 50                 push        eax
  1D1C3739: FF 51 08           call        dword ptr [ecx+8]
  1D1C373C: C7 06 00 00 00 00  mov         dword ptr [esi],0
  1D1C3742: 8B 13              mov         edx,dword ptr [ebx]
  1D1C3744: 56                 push        esi
  1D1C3745: 8B CB              mov         ecx,ebx
  1D1C3747: FF 52 48           call        dword ptr [edx+48h]
  1D1C374A: 8B F8              mov         edi,eax
  1D1C374C: 85 FF              test        edi,edi
  1D1C374E: 7C 33              jl          1D1C3783
  1D1C3750: 8B 16              mov         edx,dword ptr [esi]
  1D1C3752: 8B 03              mov         eax,dword ptr [ebx]
  1D1C3754: 8D 4C 24 10        lea         ecx,[esp+10h]
  1D1C3758: 51                 push        ecx
  1D1C3759: 52                 push        edx
  1D1C375A: 8B CB              mov         ecx,ebx
  1D1C375C: FF 50 3C           call        dword ptr [eax+3Ch]
  1D1C375F: 8B F8              mov         edi,eax
  1D1C3761: 85 FF              test        edi,edi
  1D1C3763: 7C 1E              jl          1D1C3783
  1D1C3765: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C3767: 8B 45 00           mov         eax,dword ptr [ebp]
  1D1C376A: 6A 00              push        0
  1D1C376C: 51                 push        ecx
  1D1C376D: 55                 push        ebp
  1D1C376E: FF 50 10           call        dword ptr [eax+10h]
  1D1C3771: 8B F8              mov         edi,eax
  1D1C3773: 85 FF              test        edi,edi
  1D1C3775: 7C 0C              jl          1D1C3783
  1D1C3777: 5F                 pop         edi
  1D1C3778: 5E                 pop         esi
  1D1C3779: 5D                 pop         ebp
  1D1C377A: 33 C0              xor         eax,eax
  1D1C377C: 5B                 pop         ebx
  1D1C377D: 83 C4 10           add         esp,10h
  1D1C3780: C2 08 00           ret         8
  1D1C3783: 8B 06              mov         eax,dword ptr [esi]
  1D1C3785: 85 C0              test        eax,eax
  1D1C3787: 74 0C              je          1D1C3795
  1D1C3789: 8B 10              mov         edx,dword ptr [eax]
  1D1C378B: 50                 push        eax
  1D1C378C: FF 52 08           call        dword ptr [edx+8]
  1D1C378F: C7 06 00 00 00 00  mov         dword ptr [esi],0
  1D1C3795: 8B C7              mov         eax,edi
  1D1C3797: 5F                 pop         edi
  1D1C3798: 5E                 pop         esi
  1D1C3799: 5D                 pop         ebp
  1D1C379A: 5B                 pop         ebx
  1D1C379B: 83 C4 10           add         esp,10h
  1D1C379E: C2 08 00           ret         8
  1D1C37A1: 90                 nop
  1D1C37A2: 90                 nop
  1D1C37A3: 90                 nop
  1D1C37A4: 90                 nop
  1D1C37A5: 90                 nop
  1D1C37A6: 90                 nop
  1D1C37A7: 90                 nop
  1D1C37A8: 90                 nop
  1D1C37A9: 90                 nop
  1D1C37AA: 90                 nop
  1D1C37AB: 90                 nop
  1D1C37AC: 90                 nop
  1D1C37AD: 90                 nop
  1D1C37AE: 90                 nop
  1D1C37AF: 90                 nop
  1D1C37B0: 8B 81 98 00 00 00  mov         eax,dword ptr [ecx+00000098h]
  1D1C37B6: 85 C0              test        eax,eax
  1D1C37B8: 74 1D              je          1D1C37D7
  1D1C37BA: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C37BE: 8B 08              mov         ecx,dword ptr [eax]
  1D1C37C0: 52                 push        edx
  1D1C37C1: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C37C5: 52                 push        edx
  1D1C37C6: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C37CA: 52                 push        edx
  1D1C37CB: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C37CF: 52                 push        edx
  1D1C37D0: 50                 push        eax
  1D1C37D1: FF 51 1C           call        dword ptr [ecx+1Ch]
  1D1C37D4: C2 10 00           ret         10h
  1D1C37D7: B8 02 40 00 80     mov         eax,80004002h
  1D1C37DC: C2 10 00           ret         10h
  1D1C37DF: 90                 nop
  1D1C37E0: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  1D1C37E6: 85 C0              test        eax,eax
  1D1C37E8: 75 08              jne         1D1C37F2
  1D1C37EA: B8 09 02 04 80     mov         eax,80040209h
  1D1C37EF: C2 04 00           ret         4
  1D1C37F2: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C37F6: 8B 08              mov         ecx,dword ptr [eax]
  1D1C37F8: 52                 push        edx
  1D1C37F9: 50                 push        eax
  1D1C37FA: FF 51 18           call        dword ptr [ecx+18h]
  1D1C37FD: C2 04 00           ret         4
  1D1C3800: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C3803: 85 C0              test        eax,eax
  1D1C3805: 75 06              jne         1D1C380D
  1D1C3807: B8 09 02 04 80     mov         eax,80040209h
  1D1C380C: C3                 ret
  1D1C380D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C380F: 50                 push        eax
  1D1C3810: FF 51 38           call        dword ptr [ecx+38h]
  1D1C3813: C3                 ret
  1D1C3814: 90                 nop
  1D1C3815: 90                 nop
  1D1C3816: 90                 nop
  1D1C3817: 90                 nop
  1D1C3818: 90                 nop
  1D1C3819: 90                 nop
  1D1C381A: 90                 nop
  1D1C381B: 90                 nop
  1D1C381C: 90                 nop
  1D1C381D: 90                 nop
  1D1C381E: 90                 nop
  1D1C381F: 90                 nop
  1D1C3820: 8B 81 98 00 00 00  mov         eax,dword ptr [ecx+00000098h]
  1D1C3826: 85 C0              test        eax,eax
  1D1C3828: 75 06              jne         1D1C3830
  1D1C382A: B8 0A 02 04 80     mov         eax,8004020Ah
  1D1C382F: C3                 ret
  1D1C3830: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3832: 50                 push        eax
  1D1C3833: FF 51 14           call        dword ptr [ecx+14h]
  1D1C3836: C3                 ret
  1D1C3837: 90                 nop
  1D1C3838: 90                 nop
  1D1C3839: 90                 nop
  1D1C383A: 90                 nop
  1D1C383B: 90                 nop
  1D1C383C: 90                 nop
  1D1C383D: 90                 nop
  1D1C383E: 90                 nop
  1D1C383F: 90                 nop
  1D1C3840: C6 41 24 00        mov         byte ptr [ecx+24h],0
  1D1C3844: 8B 89 98 00 00 00  mov         ecx,dword ptr [ecx+00000098h]
  1D1C384A: 85 C9              test        ecx,ecx
  1D1C384C: 75 06              jne         1D1C3854
  1D1C384E: B8 0A 02 04 80     mov         eax,8004020Ah
  1D1C3853: C3                 ret
  1D1C3854: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3856: 51                 push        ecx
  1D1C3857: FF 50 18           call        dword ptr [eax+18h]
  1D1C385A: C3                 ret
  1D1C385B: 90                 nop
  1D1C385C: 90                 nop
  1D1C385D: 90                 nop
  1D1C385E: 90                 nop
  1D1C385F: 90                 nop
  1D1C3860: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C3865: C2 04 00           ret         4
  1D1C3868: 90                 nop
  1D1C3869: 90                 nop
  1D1C386A: 90                 nop
  1D1C386B: 90                 nop
  1D1C386C: 90                 nop
  1D1C386D: 90                 nop
  1D1C386E: 90                 nop
  1D1C386F: 90                 nop
  1D1C3870: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C3873: 85 C0              test        eax,eax
  1D1C3875: 75 06              jne         1D1C387D
  1D1C3877: B8 09 02 04 80     mov         eax,80040209h
  1D1C387C: C3                 ret
  1D1C387D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C387F: 50                 push        eax
  1D1C3880: FF 51 3C           call        dword ptr [ecx+3Ch]
  1D1C3883: C3                 ret
  1D1C3884: 90                 nop
  1D1C3885: 90                 nop
  1D1C3886: 90                 nop
  1D1C3887: 90                 nop
  1D1C3888: 90                 nop
  1D1C3889: 90                 nop
  1D1C388A: 90                 nop
  1D1C388B: 90                 nop
  1D1C388C: 90                 nop
  1D1C388D: 90                 nop
  1D1C388E: 90                 nop
  1D1C388F: 90                 nop
  1D1C3890: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C3893: 85 C0              test        eax,eax
  1D1C3895: 75 06              jne         1D1C389D
  1D1C3897: B8 09 02 04 80     mov         eax,80040209h
  1D1C389C: C3                 ret
  1D1C389D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C389F: 50                 push        eax
  1D1C38A0: FF 51 40           call        dword ptr [ecx+40h]
  1D1C38A3: C3                 ret
  1D1C38A4: 90                 nop
  1D1C38A5: 90                 nop
  1D1C38A6: 90                 nop
  1D1C38A7: 90                 nop
  1D1C38A8: 90                 nop
  1D1C38A9: 90                 nop
  1D1C38AA: 90                 nop
  1D1C38AB: 90                 nop
  1D1C38AC: 90                 nop
  1D1C38AD: 90                 nop
  1D1C38AE: 90                 nop
  1D1C38AF: 90                 nop
  1D1C38B0: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C38B3: 85 C0              test        eax,eax
  1D1C38B5: 75 08              jne         1D1C38BF
  1D1C38B7: B8 09 02 04 80     mov         eax,80040209h
  1D1C38BC: C2 18 00           ret         18h
  1D1C38BF: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C38C3: 8B 08              mov         ecx,dword ptr [eax]
  1D1C38C5: 52                 push        edx
  1D1C38C6: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C38CA: 52                 push        edx
  1D1C38CB: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C38CF: 52                 push        edx
  1D1C38D0: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C38D4: 52                 push        edx
  1D1C38D5: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C38D9: 52                 push        edx
  1D1C38DA: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C38DE: 52                 push        edx
  1D1C38DF: 50                 push        eax
  1D1C38E0: FF 51 44           call        dword ptr [ecx+44h]
  1D1C38E3: C2 18 00           ret         18h
  1D1C38E6: 90                 nop
  1D1C38E7: 90                 nop
  1D1C38E8: 90                 nop
  1D1C38E9: 90                 nop
  1D1C38EA: 90                 nop
  1D1C38EB: 90                 nop
  1D1C38EC: 90                 nop
  1D1C38ED: 90                 nop
  1D1C38EE: 90                 nop
  1D1C38EF: 90                 nop
  1D1C38F0: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C38F4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C38F8: 56                 push        esi
  1D1C38F9: 8B F1              mov         esi,ecx
  1D1C38FB: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C38FF: 57                 push        edi
  1D1C3900: 6A 00              push        0
  1D1C3902: 50                 push        eax
  1D1C3903: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C3907: 51                 push        ecx
  1D1C3908: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C390C: 52                 push        edx
  1D1C390D: 50                 push        eax
  1D1C390E: 51                 push        ecx
  1D1C390F: 8B CE              mov         ecx,esi
  1D1C3911: E8 8A F1 FF FF     call        1D1C2AA0
  1D1C3916: B9 0C 00 00 00     mov         ecx,0Ch
  1D1C391B: 33 C0              xor         eax,eax
  1D1C391D: 8D BE A8 00 00 00  lea         edi,[esi+000000A8h]
  1D1C3923: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  1D1C392D: C6 86 A0 00 00 00  mov         byte ptr [esi+000000A0h],0
            00
  1D1C3934: C6 86 A1 00 00 00  mov         byte ptr [esi+000000A1h],0
            00
  1D1C393B: F3 AB              rep stos    dword ptr es:[edi]
  1D1C393D: 8B C6              mov         eax,esi
  1D1C393F: 5F                 pop         edi
  1D1C3940: 5E                 pop         esi
  1D1C3941: C2 14 00           ret         14h
  1D1C3944: 90                 nop
  1D1C3945: 90                 nop
  1D1C3946: 90                 nop
  1D1C3947: 90                 nop
  1D1C3948: 90                 nop
  1D1C3949: 90                 nop
  1D1C394A: 90                 nop
  1D1C394B: 90                 nop
  1D1C394C: 90                 nop
  1D1C394D: 90                 nop
  1D1C394E: 90                 nop
  1D1C394F: 90                 nop
  1D1C3950: 6A FF              push        0FFFFFFFFh
  1D1C3952: 68 C8 61 1C 1D     push        1D1C61C8h
  1D1C3957: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C395D: 50                 push        eax
  1D1C395E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C3965: 51                 push        ecx
  1D1C3966: 56                 push        esi
  1D1C3967: 8B F1              mov         esi,ecx
  1D1C3969: 89 74 24 04        mov         dword ptr [esp+4],esi
  1D1C396D: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  1D1C3973: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C397B: 85 C0              test        eax,eax
  1D1C397D: 74 10              je          1D1C398F
  1D1C397F: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3981: 50                 push        eax
  1D1C3982: FF 51 08           call        dword ptr [ecx+8]
  1D1C3985: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  1D1C398F: 8B CE              mov         ecx,esi
  1D1C3991: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1D1C3999: E8 F2 F1 FF FF     call        1D1C2B90
  1D1C399E: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C39A2: 5E                 pop         esi
  1D1C39A3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C39AA: 83 C4 10           add         esp,10h
  1D1C39AD: C3                 ret
  1D1C39AE: 90                 nop
  1D1C39AF: 90                 nop
  1D1C39B0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C39B4: 56                 push        esi
  1D1C39B5: 57                 push        edi
  1D1C39B6: B9 04 00 00 00     mov         ecx,4
  1D1C39BB: BF B4 72 1C 1D     mov         edi,1D1C72B4h
  1D1C39C0: 8B F0              mov         esi,eax
  1D1C39C2: 33 D2              xor         edx,edx
  1D1C39C4: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C39C6: 5F                 pop         edi
  1D1C39C7: 5E                 pop         esi
  1D1C39C8: 75 2B              jne         1D1C39F5
  1D1C39CA: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C39CE: 85 C0              test        eax,eax
  1D1C39D0: 74 13              je          1D1C39E5
  1D1C39D2: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C39D6: 05 98 00 00 00     add         eax,98h
  1D1C39DB: 51                 push        ecx
  1D1C39DC: 50                 push        eax
  1D1C39DD: E8 9E 18 00 00     call        1D1C5280
  1D1C39E2: C2 0C 00           ret         0Ch
  1D1C39E5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C39E9: 33 C0              xor         eax,eax
  1D1C39EB: 51                 push        ecx
  1D1C39EC: 50                 push        eax
  1D1C39ED: E8 8E 18 00 00     call        1D1C5280
  1D1C39F2: C2 0C 00           ret         0Ch
  1D1C39F5: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C39F9: 52                 push        edx
  1D1C39FA: 50                 push        eax
  1D1C39FB: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C39FF: 50                 push        eax
  1D1C3A00: E8 FB F1 FF FF     call        1D1C2C00
  1D1C3A05: C2 0C 00           ret         0Ch
  1D1C3A08: 90                 nop
  1D1C3A09: 90                 nop
  1D1C3A0A: 90                 nop
  1D1C3A0B: 90                 nop
  1D1C3A0C: 90                 nop
  1D1C3A0D: 90                 nop
  1D1C3A0E: 90                 nop
  1D1C3A0F: 90                 nop
  1D1C3A10: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C3A16: 6A FF              push        0FFFFFFFFh
  1D1C3A18: 68 E8 61 1C 1D     push        1D1C61E8h
  1D1C3A1D: 50                 push        eax
  1D1C3A1E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C3A25: 53                 push        ebx
  1D1C3A26: 55                 push        ebp
  1D1C3A27: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  1D1C3A2B: 56                 push        esi
  1D1C3A2C: 57                 push        edi
  1D1C3A2D: 85 ED              test        ebp,ebp
  1D1C3A2F: 75 07              jne         1D1C3A38
  1D1C3A31: B8 03 40 00 80     mov         eax,80004003h
  1D1C3A36: EB 51              jmp         1D1C3A89
  1D1C3A38: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  1D1C3A3C: 8B 7E 88           mov         edi,dword ptr [esi-78h]
  1D1C3A3F: 57                 push        edi
  1D1C3A40: 89 7C 24 28        mov         dword ptr [esp+28h],edi
  1D1C3A44: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3A4A: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C3A4D: 83 C6 04           add         esi,4
  1D1C3A50: 85 C0              test        eax,eax
  1D1C3A52: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  1D1C3A5A: 75 17              jne         1D1C3A73
  1D1C3A5C: 56                 push        esi
  1D1C3A5D: E8 BE DE FF FF     call        1D1C1920
  1D1C3A62: 8B D8              mov         ebx,eax
  1D1C3A64: 85 DB              test        ebx,ebx
  1D1C3A66: 7D 0B              jge         1D1C3A73
  1D1C3A68: 57                 push        edi
  1D1C3A69: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3A6F: 8B C3              mov         eax,ebx
  1D1C3A71: EB 16              jmp         1D1C3A89
  1D1C3A73: 8B 06              mov         eax,dword ptr [esi]
  1D1C3A75: 89 45 00           mov         dword ptr [ebp],eax
  1D1C3A78: 8B 36              mov         esi,dword ptr [esi]
  1D1C3A7A: 56                 push        esi
  1D1C3A7B: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C3A7D: FF 51 04           call        dword ptr [ecx+4]
  1D1C3A80: 57                 push        edi
  1D1C3A81: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3A87: 33 C0              xor         eax,eax
  1D1C3A89: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C3A8D: 5F                 pop         edi
  1D1C3A8E: 5E                 pop         esi
  1D1C3A8F: 5D                 pop         ebp
  1D1C3A90: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3A97: 5B                 pop         ebx
  1D1C3A98: 83 C4 0C           add         esp,0Ch
  1D1C3A9B: C2 08 00           ret         8
  1D1C3A9E: 90                 nop
  1D1C3A9F: 90                 nop
  1D1C3AA0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C3AA6: 6A FF              push        0FFFFFFFFh
  1D1C3AA8: 68 08 62 1C 1D     push        1D1C6208h
  1D1C3AAD: 50                 push        eax
  1D1C3AAE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C3AB5: 53                 push        ebx
  1D1C3AB6: 55                 push        ebp
  1D1C3AB7: 56                 push        esi
  1D1C3AB8: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  1D1C3ABC: 57                 push        edi
  1D1C3ABD: 85 F6              test        esi,esi
  1D1C3ABF: 75 07              jne         1D1C3AC8
  1D1C3AC1: B8 03 40 00 80     mov         eax,80004003h
  1D1C3AC6: EB 41              jmp         1D1C3B09
  1D1C3AC8: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1D1C3ACC: 8B 5F 88           mov         ebx,dword ptr [edi-78h]
  1D1C3ACF: 53                 push        ebx
  1D1C3AD0: 89 5C 24 28        mov         dword ptr [esp+28h],ebx
  1D1C3AD4: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3ADA: 8B 06              mov         eax,dword ptr [esi]
  1D1C3ADC: 8B 6F 04           mov         ebp,dword ptr [edi+4]
  1D1C3ADF: 56                 push        esi
  1D1C3AE0: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  1D1C3AE8: FF 50 04           call        dword ptr [eax+4]
  1D1C3AEB: 85 ED              test        ebp,ebp
  1D1C3AED: 89 77 04           mov         dword ptr [edi+4],esi
  1D1C3AF0: 74 07              je          1D1C3AF9
  1D1C3AF2: 8B 4D 00           mov         ecx,dword ptr [ebp]
  1D1C3AF5: 55                 push        ebp
  1D1C3AF6: FF 51 08           call        dword ptr [ecx+8]
  1D1C3AF9: 8A 54 24 28        mov         dl,byte ptr [esp+28h]
  1D1C3AFD: 53                 push        ebx
  1D1C3AFE: 88 57 08           mov         byte ptr [edi+8],dl
  1D1C3B01: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3B07: 33 C0              xor         eax,eax
  1D1C3B09: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C3B0D: 5F                 pop         edi
  1D1C3B0E: 5E                 pop         esi
  1D1C3B0F: 5D                 pop         ebp
  1D1C3B10: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C3B17: 5B                 pop         ebx
  1D1C3B18: 83 C4 0C           add         esp,0Ch
  1D1C3B1B: C2 0C 00           ret         0Ch
  1D1C3B1E: 90                 nop
  1D1C3B1F: 90                 nop
  1D1C3B20: 56                 push        esi
  1D1C3B21: 8B F1              mov         esi,ecx
  1D1C3B23: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  1D1C3B29: 85 C0              test        eax,eax
  1D1C3B2B: 74 20              je          1D1C3B4D
  1D1C3B2D: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3B2F: 50                 push        eax
  1D1C3B30: FF 51 18           call        dword ptr [ecx+18h]
  1D1C3B33: 85 C0              test        eax,eax
  1D1C3B35: 7C 18              jl          1D1C3B4F
  1D1C3B37: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  1D1C3B3D: 50                 push        eax
  1D1C3B3E: 8B 10              mov         edx,dword ptr [eax]
  1D1C3B40: FF 52 08           call        dword ptr [edx+8]
  1D1C3B43: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  1D1C3B4D: 33 C0              xor         eax,eax
  1D1C3B4F: 5E                 pop         esi
  1D1C3B50: C3                 ret
  1D1C3B51: 90                 nop
  1D1C3B52: 90                 nop
  1D1C3B53: 90                 nop
  1D1C3B54: 90                 nop
  1D1C3B55: 90                 nop
  1D1C3B56: 90                 nop
  1D1C3B57: 90                 nop
  1D1C3B58: 90                 nop
  1D1C3B59: 90                 nop
  1D1C3B5A: 90                 nop
  1D1C3B5B: 90                 nop
  1D1C3B5C: 90                 nop
  1D1C3B5D: 90                 nop
  1D1C3B5E: 90                 nop
  1D1C3B5F: 90                 nop
  1D1C3B60: 55                 push        ebp
  1D1C3B61: 56                 push        esi
  1D1C3B62: 57                 push        edi
  1D1C3B63: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C3B67: 85 FF              test        edi,edi
  1D1C3B69: 75 0B              jne         1D1C3B76
  1D1C3B6B: 5F                 pop         edi
  1D1C3B6C: 5E                 pop         esi
  1D1C3B6D: B8 03 40 00 80     mov         eax,80004003h
  1D1C3B72: 5D                 pop         ebp
  1D1C3B73: C2 08 00           ret         8
  1D1C3B76: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C3B7A: 8B 86 68 FF FF FF  mov         eax,dword ptr [esi+FFFFFF68h]
  1D1C3B80: 8D AE 68 FF FF FF  lea         ebp,[esi+FFFFFF68h]
  1D1C3B86: 8B CD              mov         ecx,ebp
  1D1C3B88: FF 50 38           call        dword ptr [eax+38h]
  1D1C3B8B: 85 C0              test        eax,eax
  1D1C3B8D: 0F 85 26 01 00 00  jne         1D1C3CB9
  1D1C3B93: 8B 0F              mov         ecx,dword ptr [edi]
  1D1C3B95: 8D 54 24 14        lea         edx,[esp+14h]
  1D1C3B99: 52                 push        edx
  1D1C3B9A: 68 D4 72 1C 1D     push        1D1C72D4h
  1D1C3B9F: 57                 push        edi
  1D1C3BA0: FF 11              call        dword ptr [ecx]
  1D1C3BA2: 85 C0              test        eax,eax
  1D1C3BA4: 7C 2C              jl          1D1C3BD2
  1D1C3BA6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C3BAA: 8D 56 10           lea         edx,[esi+10h]
  1D1C3BAD: 52                 push        edx
  1D1C3BAE: 6A 30              push        30h
  1D1C3BB0: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3BB2: 50                 push        eax
  1D1C3BB3: FF 51 4C           call        dword ptr [ecx+4Ch]
  1D1C3BB6: 8B F8              mov         edi,eax
  1D1C3BB8: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C3BBC: 50                 push        eax
  1D1C3BBD: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3BBF: FF 51 08           call        dword ptr [ecx+8]
  1D1C3BC2: 85 FF              test        edi,edi
  1D1C3BC4: 0F 8D A5 00 00 00  jge         1D1C3C6F
  1D1C3BCA: 8B C7              mov         eax,edi
  1D1C3BCC: 5F                 pop         edi
  1D1C3BCD: 5E                 pop         esi
  1D1C3BCE: 5D                 pop         ebp
  1D1C3BCF: C2 08 00           ret         8
  1D1C3BD2: C7 46 10 30 00 00  mov         dword ptr [esi+10h],30h
            00
  1D1C3BD9: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  1D1C3BE0: C7 46 30 00 00 00  mov         dword ptr [esi+30h],0
            00
  1D1C3BE7: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  1D1C3BEE: 8B 17              mov         edx,dword ptr [edi]
  1D1C3BF0: 57                 push        edi
  1D1C3BF1: FF 52 3C           call        dword ptr [edx+3Ch]
  1D1C3BF4: 85 C0              test        eax,eax
  1D1C3BF6: 75 08              jne         1D1C3C00
  1D1C3BF8: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C3BFB: 0C 04              or          al,4
  1D1C3BFD: 89 46 18           mov         dword ptr [esi+18h],eax
  1D1C3C00: 8B 07              mov         eax,dword ptr [edi]
  1D1C3C02: 57                 push        edi
  1D1C3C03: FF 50 24           call        dword ptr [eax+24h]
  1D1C3C06: 85 C0              test        eax,eax
  1D1C3C08: 75 08              jne         1D1C3C12
  1D1C3C0A: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C3C0D: 0C 02              or          al,2
  1D1C3C0F: 89 46 18           mov         dword ptr [esi+18h],eax
  1D1C3C12: 8B 0F              mov         ecx,dword ptr [edi]
  1D1C3C14: 57                 push        edi
  1D1C3C15: FF 51 1C           call        dword ptr [ecx+1Ch]
  1D1C3C18: 85 C0              test        eax,eax
  1D1C3C1A: 75 08              jne         1D1C3C24
  1D1C3C1C: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C3C1F: 0C 01              or          al,1
  1D1C3C21: 89 46 18           mov         dword ptr [esi+18h],eax
  1D1C3C24: 8B 17              mov         edx,dword ptr [edi]
  1D1C3C26: 8D 46 28           lea         eax,[esi+28h]
  1D1C3C29: 8D 4E 20           lea         ecx,[esi+20h]
  1D1C3C2C: 50                 push        eax
  1D1C3C2D: 51                 push        ecx
  1D1C3C2E: 57                 push        edi
  1D1C3C2F: FF 52 14           call        dword ptr [edx+14h]
  1D1C3C32: 85 C0              test        eax,eax
  1D1C3C34: 7C 07              jl          1D1C3C3D
  1D1C3C36: 81 4E 18 10 01 00  or          dword ptr [esi+18h],110h
            00
  1D1C3C3D: 8B 17              mov         edx,dword ptr [edi]
  1D1C3C3F: 8D 46 34           lea         eax,[esi+34h]
  1D1C3C42: 50                 push        eax
  1D1C3C43: 57                 push        edi
  1D1C3C44: FF 52 34           call        dword ptr [edx+34h]
  1D1C3C47: 85 C0              test        eax,eax
  1D1C3C49: 75 08              jne         1D1C3C53
  1D1C3C4B: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C3C4E: 0C 08              or          al,8
  1D1C3C50: 89 46 18           mov         dword ptr [esi+18h],eax
  1D1C3C53: 8B 0F              mov         ecx,dword ptr [edi]
  1D1C3C55: 8D 56 38           lea         edx,[esi+38h]
  1D1C3C58: 52                 push        edx
  1D1C3C59: 57                 push        edi
  1D1C3C5A: FF 51 0C           call        dword ptr [ecx+0Ch]
  1D1C3C5D: 8B 07              mov         eax,dword ptr [edi]
  1D1C3C5F: 57                 push        edi
  1D1C3C60: FF 50 2C           call        dword ptr [eax+2Ch]
  1D1C3C63: 89 46 1C           mov         dword ptr [esi+1Ch],eax
  1D1C3C66: 8B 0F              mov         ecx,dword ptr [edi]
  1D1C3C68: 57                 push        edi
  1D1C3C69: FF 51 10           call        dword ptr [ecx+10h]
  1D1C3C6C: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  1D1C3C6F: F6 46 18 08        test        byte ptr [esi+18h],8
  1D1C3C73: 75 08              jne         1D1C3C7D
  1D1C3C75: 5F                 pop         edi
  1D1C3C76: 5E                 pop         esi
  1D1C3C77: 33 C0              xor         eax,eax
  1D1C3C79: 5D                 pop         ebp
  1D1C3C7A: C2 08 00           ret         8
  1D1C3C7D: 8B 46 34           mov         eax,dword ptr [esi+34h]
  1D1C3C80: 8B 55 00           mov         edx,dword ptr [ebp]
  1D1C3C83: 50                 push        eax
  1D1C3C84: 8B CD              mov         ecx,ebp
  1D1C3C86: FF 52 20           call        dword ptr [edx+20h]
  1D1C3C89: 85 C0              test        eax,eax
  1D1C3C8B: 75 06              jne         1D1C3C93
  1D1C3C8D: 5F                 pop         edi
  1D1C3C8E: 5E                 pop         esi
  1D1C3C8F: 5D                 pop         ebp
  1D1C3C90: C2 08 00           ret         8
  1D1C3C93: 8D 86 74 FF FF FF  lea         eax,[esi+FFFFFF74h]
  1D1C3C99: C6 46 8C 01        mov         byte ptr [esi-74h],1
  1D1C3C9D: 50                 push        eax
  1D1C3C9E: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3CA0: FF 51 38           call        dword ptr [ecx+38h]
  1D1C3CA3: 8B 4E 90           mov         ecx,dword ptr [esi-70h]
  1D1C3CA6: 6A 00              push        0
  1D1C3CA8: 68 2A 02 04 80     push        8004022Ah
  1D1C3CAD: 6A 03              push        3
  1D1C3CAF: E8 BC E3 FF FF     call        1D1C2070
  1D1C3CB4: B8 00 02 04 80     mov         eax,80040200h
  1D1C3CB9: 5F                 pop         edi
  1D1C3CBA: 5E                 pop         esi
  1D1C3CBB: 5D                 pop         ebp
  1D1C3CBC: C2 08 00           ret         8
  1D1C3CBF: 90                 nop
  1D1C3CC0: 55                 push        ebp
  1D1C3CC1: 8B 6C 24 0C        mov         ebp,dword ptr [esp+0Ch]
  1D1C3CC5: 85 ED              test        ebp,ebp
  1D1C3CC7: 75 09              jne         1D1C3CD2
  1D1C3CC9: B8 03 40 00 80     mov         eax,80004003h
  1D1C3CCE: 5D                 pop         ebp
  1D1C3CCF: C2 10 00           ret         10h
  1D1C3CD2: 53                 push        ebx
  1D1C3CD3: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C3CD7: 56                 push        esi
  1D1C3CD8: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1D1C3CDC: 33 C0              xor         eax,eax
  1D1C3CDE: 8B CB              mov         ecx,ebx
  1D1C3CE0: 4B                 dec         ebx
  1D1C3CE1: 57                 push        edi
  1D1C3CE2: 85 C9              test        ecx,ecx
  1D1C3CE4: 89 06              mov         dword ptr [esi],eax
  1D1C3CE6: 7E 21              jle         1D1C3D09
  1D1C3CE8: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C3CEC: 8B 06              mov         eax,dword ptr [esi]
  1D1C3CEE: 8B 17              mov         edx,dword ptr [edi]
  1D1C3CF0: 8B 4C 85 00        mov         ecx,dword ptr [ebp+eax*4]
  1D1C3CF4: 51                 push        ecx
  1D1C3CF5: 57                 push        edi
  1D1C3CF6: FF 52 18           call        dword ptr [edx+18h]
  1D1C3CF9: 85 C0              test        eax,eax
  1D1C3CFB: 75 0C              jne         1D1C3D09
  1D1C3CFD: 8B 16              mov         edx,dword ptr [esi]
  1D1C3CFF: 42                 inc         edx
  1D1C3D00: 89 16              mov         dword ptr [esi],edx
  1D1C3D02: 8B D3              mov         edx,ebx
  1D1C3D04: 4B                 dec         ebx
  1D1C3D05: 85 D2              test        edx,edx
  1D1C3D07: 7F E3              jg          1D1C3CEC
  1D1C3D09: 5F                 pop         edi
  1D1C3D0A: 5E                 pop         esi
  1D1C3D0B: 5B                 pop         ebx
  1D1C3D0C: 5D                 pop         ebp
  1D1C3D0D: C2 10 00           ret         10h
  1D1C3D10: 83 EC 0C           sub         esp,0Ch
  1D1C3D13: 53                 push        ebx
  1D1C3D14: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C3D18: 55                 push        ebp
  1D1C3D19: 56                 push        esi
  1D1C3D1A: 8B 4B 90           mov         ecx,dword ptr [ebx-70h]
  1D1C3D1D: 57                 push        edi
  1D1C3D1E: 8B 01              mov         eax,dword ptr [ecx]
  1D1C3D20: FF 50 18           call        dword ptr [eax+18h]
  1D1C3D23: 33 ED              xor         ebp,ebp
  1D1C3D25: 33 FF              xor         edi,edi
  1D1C3D27: 85 C0              test        eax,eax
  1D1C3D29: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1D1C3D2D: 7E 79              jle         1D1C3DA8
  1D1C3D2F: 8B 4B 90           mov         ecx,dword ptr [ebx-70h]
  1D1C3D32: 57                 push        edi
  1D1C3D33: 8B 11              mov         edx,dword ptr [ecx]
  1D1C3D35: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C3D38: 8D 70 0C           lea         esi,[eax+0Ch]
  1D1C3D3B: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C3D3F: 51                 push        ecx
  1D1C3D40: 56                 push        esi
  1D1C3D41: 8B 06              mov         eax,dword ptr [esi]
  1D1C3D43: FF 50 24           call        dword ptr [eax+24h]
  1D1C3D46: 85 C0              test        eax,eax
  1D1C3D48: 7C 65              jl          1D1C3DAF
  1D1C3D4A: 83 7C 24 14 01     cmp         dword ptr [esp+14h],1
  1D1C3D4F: 75 4E              jne         1D1C3D9F
  1D1C3D51: 8B 16              mov         edx,dword ptr [esi]
  1D1C3D53: 8D 44 24 20        lea         eax,[esp+20h]
  1D1C3D57: 50                 push        eax
  1D1C3D58: 56                 push        esi
  1D1C3D59: FF 52 18           call        dword ptr [edx+18h]
  1D1C3D5C: 85 C0              test        eax,eax
  1D1C3D5E: 7C 3F              jl          1D1C3D9F
  1D1C3D60: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1D1C3D64: 8D 54 24 10        lea         edx,[esp+10h]
  1D1C3D68: 52                 push        edx
  1D1C3D69: 68 B4 72 1C 1D     push        1D1C72B4h
  1D1C3D6E: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3D70: 50                 push        eax
  1D1C3D71: 45                 inc         ebp
  1D1C3D72: FF 11              call        dword ptr [ecx]
  1D1C3D74: 8B F0              mov         esi,eax
  1D1C3D76: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1D1C3D7A: 50                 push        eax
  1D1C3D7B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3D7D: FF 51 08           call        dword ptr [ecx+8]
  1D1C3D80: 85 F6              test        esi,esi
  1D1C3D82: 7C 35              jl          1D1C3DB9
  1D1C3D84: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C3D88: 50                 push        eax
  1D1C3D89: 8B 10              mov         edx,dword ptr [eax]
  1D1C3D8B: FF 52 20           call        dword ptr [edx+20h]
  1D1C3D8E: 8B F0              mov         esi,eax
  1D1C3D90: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C3D94: 50                 push        eax
  1D1C3D95: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3D97: FF 51 08           call        dword ptr [ecx+8]
  1D1C3D9A: 83 FE 01           cmp         esi,1
  1D1C3D9D: 75 1A              jne         1D1C3DB9
  1D1C3D9F: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C3DA3: 47                 inc         edi
  1D1C3DA4: 3B F8              cmp         edi,eax
  1D1C3DA6: 7C 87              jl          1D1C3D2F
  1D1C3DA8: 33 C0              xor         eax,eax
  1D1C3DAA: 85 ED              test        ebp,ebp
  1D1C3DAC: 0F 95 C0           setne       al
  1D1C3DAF: 5F                 pop         edi
  1D1C3DB0: 5E                 pop         esi
  1D1C3DB1: 5D                 pop         ebp
  1D1C3DB2: 5B                 pop         ebx
  1D1C3DB3: 83 C4 0C           add         esp,0Ch
  1D1C3DB6: C2 04 00           ret         4
  1D1C3DB9: 5F                 pop         edi
  1D1C3DBA: 5E                 pop         esi
  1D1C3DBB: 5D                 pop         ebp
  1D1C3DBC: 33 C0              xor         eax,eax
  1D1C3DBE: 5B                 pop         ebx
  1D1C3DBF: 83 C4 0C           add         esp,0Ch
  1D1C3DC2: C2 04 00           ret         4
  1D1C3DC5: 90                 nop
  1D1C3DC6: 90                 nop
  1D1C3DC7: 90                 nop
  1D1C3DC8: 90                 nop
  1D1C3DC9: 90                 nop
  1D1C3DCA: 90                 nop
  1D1C3DCB: 90                 nop
  1D1C3DCC: 90                 nop
  1D1C3DCD: 90                 nop
  1D1C3DCE: 90                 nop
  1D1C3DCF: 90                 nop
  1D1C3DD0: 56                 push        esi
  1D1C3DD1: 57                 push        edi
  1D1C3DD2: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C3DD6: 8B 77 14           mov         esi,dword ptr [edi+14h]
  1D1C3DD9: 56                 push        esi
  1D1C3DDA: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3DE0: 56                 push        esi
  1D1C3DE1: C6 87 95 00 00 00  mov         byte ptr [edi+00000095h],1
            01
  1D1C3DE8: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3DEE: 5F                 pop         edi
  1D1C3DEF: 33 C0              xor         eax,eax
  1D1C3DF1: 5E                 pop         esi
  1D1C3DF2: C2 04 00           ret         4
  1D1C3DF5: 90                 nop
  1D1C3DF6: 90                 nop
  1D1C3DF7: 90                 nop
  1D1C3DF8: 90                 nop
  1D1C3DF9: 90                 nop
  1D1C3DFA: 90                 nop
  1D1C3DFB: 90                 nop
  1D1C3DFC: 90                 nop
  1D1C3DFD: 90                 nop
  1D1C3DFE: 90                 nop
  1D1C3DFF: 90                 nop
  1D1C3E00: 56                 push        esi
  1D1C3E01: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C3E05: 57                 push        edi
  1D1C3E06: 8B 7E 14           mov         edi,dword ptr [esi+14h]
  1D1C3E09: 57                 push        edi
  1D1C3E0A: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C3E10: 32 C0              xor         al,al
  1D1C3E12: 57                 push        edi
  1D1C3E13: 88 86 95 00 00 00  mov         byte ptr [esi+00000095h],al
  1D1C3E19: 88 46 18           mov         byte ptr [esi+18h],al
  1D1C3E1C: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C3E22: 5F                 pop         edi
  1D1C3E23: 33 C0              xor         eax,eax
  1D1C3E25: 5E                 pop         esi
  1D1C3E26: C2 04 00           ret         4
  1D1C3E29: 90                 nop
  1D1C3E2A: 90                 nop
  1D1C3E2B: 90                 nop
  1D1C3E2C: 90                 nop
  1D1C3E2D: 90                 nop
  1D1C3E2E: 90                 nop
  1D1C3E2F: 90                 nop
  1D1C3E30: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C3E34: F7 D8              neg         eax
  1D1C3E36: 1B C0              sbb         eax,eax
  1D1C3E38: 25 FD BF FF 7F     and         eax,7FFFBFFDh
  1D1C3E3D: 05 03 40 00 80     add         eax,80004003h
  1D1C3E42: C2 20 00           ret         20h
  1D1C3E45: 90                 nop
  1D1C3E46: 90                 nop
  1D1C3E47: 90                 nop
  1D1C3E48: 90                 nop
  1D1C3E49: 90                 nop
  1D1C3E4A: 90                 nop
  1D1C3E4B: 90                 nop
  1D1C3E4C: 90                 nop
  1D1C3E4D: 90                 nop
  1D1C3E4E: 90                 nop
  1D1C3E4F: 90                 nop
  1D1C3E50: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  1D1C3E56: 33 D2              xor         edx,edx
  1D1C3E58: 3B C2              cmp         eax,edx
  1D1C3E5A: 88 51 24           mov         byte ptr [ecx+24h],dl
  1D1C3E5D: 75 06              jne         1D1C3E65
  1D1C3E5F: B8 0A 02 04 80     mov         eax,8004020Ah
  1D1C3E64: C3                 ret
  1D1C3E65: 88 91 A1 00 00 00  mov         byte ptr [ecx+000000A1h],dl
  1D1C3E6B: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3E6D: 50                 push        eax
  1D1C3E6E: FF 51 18           call        dword ptr [ecx+18h]
  1D1C3E71: C3                 ret
  1D1C3E72: 90                 nop
  1D1C3E73: 90                 nop
  1D1C3E74: 90                 nop
  1D1C3E75: 90                 nop
  1D1C3E76: 90                 nop
  1D1C3E77: 90                 nop
  1D1C3E78: 90                 nop
  1D1C3E79: 90                 nop
  1D1C3E7A: 90                 nop
  1D1C3E7B: 90                 nop
  1D1C3E7C: 90                 nop
  1D1C3E7D: 90                 nop
  1D1C3E7E: 90                 nop
  1D1C3E7F: 90                 nop
  1D1C3E80: B8 01 40 00 80     mov         eax,80004001h
  1D1C3E85: C2 08 00           ret         8
  1D1C3E88: 90                 nop
  1D1C3E89: 90                 nop
  1D1C3E8A: 90                 nop
  1D1C3E8B: 90                 nop
  1D1C3E8C: 90                 nop
  1D1C3E8D: 90                 nop
  1D1C3E8E: 90                 nop
  1D1C3E8F: 90                 nop
  1D1C3E90: 51                 push        ecx
  1D1C3E91: 53                 push        ebx
  1D1C3E92: 56                 push        esi
  1D1C3E93: 8B F1              mov         esi,ecx
  1D1C3E95: 57                 push        edi
  1D1C3E96: 8B 46 2C           mov         eax,dword ptr [esi+2Ch]
  1D1C3E99: 85 C0              test        eax,eax
  1D1C3E9B: 74 2C              je          1D1C3EC9
  1D1C3E9D: 8B 76 28           mov         esi,dword ptr [esi+28h]
  1D1C3EA0: 85 F6              test        esi,esi
  1D1C3EA2: 74 05              je          1D1C3EA9
  1D1C3EA4: 8D 56 0C           lea         edx,[esi+0Ch]
  1D1C3EA7: EB 02              jmp         1D1C3EAB
  1D1C3EA9: 33 D2              xor         edx,edx
  1D1C3EAB: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  1D1C3EAF: 8B 18              mov         ebx,dword ptr [eax]
  1D1C3EB1: 83 EC 18           sub         esp,18h
  1D1C3EB4: B9 06 00 00 00     mov         ecx,6
  1D1C3EB9: 8B FC              mov         edi,esp
  1D1C3EBB: 52                 push        edx
  1D1C3EBC: 50                 push        eax
  1D1C3EBD: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C3EBF: FF 53 0C           call        dword ptr [ebx+0Ch]
  1D1C3EC2: 5F                 pop         edi
  1D1C3EC3: 5E                 pop         esi
  1D1C3EC4: 5B                 pop         ebx
  1D1C3EC5: 59                 pop         ecx
  1D1C3EC6: C2 04 00           ret         4
  1D1C3EC9: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1D1C3ECC: BF 16 02 04 80     mov         edi,80040216h
  1D1C3ED1: 85 C0              test        eax,eax
  1D1C3ED3: 74 48              je          1D1C3F1D
  1D1C3ED5: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3ED7: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1D1C3EDB: 52                 push        edx
  1D1C3EDC: 68 64 72 1C 1D     push        1D1C7264h
  1D1C3EE1: 50                 push        eax
  1D1C3EE2: FF 11              call        dword ptr [ecx]
  1D1C3EE4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C3EE8: 85 D2              test        edx,edx
  1D1C3EEA: 74 31              je          1D1C3F1D
  1D1C3EEC: 8B 76 28           mov         esi,dword ptr [esi+28h]
  1D1C3EEF: 85 F6              test        esi,esi
  1D1C3EF1: 74 05              je          1D1C3EF8
  1D1C3EF3: 8D 46 0C           lea         eax,[esi+0Ch]
  1D1C3EF6: EB 02              jmp         1D1C3EFA
  1D1C3EF8: 33 C0              xor         eax,eax
  1D1C3EFA: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  1D1C3EFE: 8B 1A              mov         ebx,dword ptr [edx]
  1D1C3F00: 83 EC 18           sub         esp,18h
  1D1C3F03: B9 06 00 00 00     mov         ecx,6
  1D1C3F08: 8B FC              mov         edi,esp
  1D1C3F0A: 50                 push        eax
  1D1C3F0B: 52                 push        edx
  1D1C3F0C: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C3F0E: FF 53 0C           call        dword ptr [ebx+0Ch]
  1D1C3F11: 8B F8              mov         edi,eax
  1D1C3F13: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C3F17: 50                 push        eax
  1D1C3F18: 8B 08              mov         ecx,dword ptr [eax]
  1D1C3F1A: FF 51 08           call        dword ptr [ecx+8]
  1D1C3F1D: 8B C7              mov         eax,edi
  1D1C3F1F: 5F                 pop         edi
  1D1C3F20: 5E                 pop         esi
  1D1C3F21: 5B                 pop         ebx
  1D1C3F22: 59                 pop         ecx
  1D1C3F23: C2 04 00           ret         4
  1D1C3F26: 90                 nop
  1D1C3F27: 90                 nop
  1D1C3F28: 90                 nop
  1D1C3F29: 90                 nop
  1D1C3F2A: 90                 nop
  1D1C3F2B: 90                 nop
  1D1C3F2C: 90                 nop
  1D1C3F2D: 90                 nop
  1D1C3F2E: 90                 nop
  1D1C3F2F: 90                 nop
  1D1C3F30: 51                 push        ecx
  1D1C3F31: FF 15 20 70 1C 1D  call        dword ptr ds:[1D1C7020h]    ; KERNEL32.dll!DeleteCriticalSection
  1D1C3F37: C3                 ret
  1D1C3F38: 90                 nop
  1D1C3F39: 90                 nop
  1D1C3F3A: 90                 nop
  1D1C3F3B: 90                 nop
  1D1C3F3C: 90                 nop
  1D1C3F3D: 90                 nop
  1D1C3F3E: 90                 nop
  1D1C3F3F: 90                 nop
  1D1C3F40: B8 01 40 00 80     mov         eax,80004001h
  1D1C3F45: C2 0C 00           ret         0Ch
  1D1C3F48: 90                 nop
  1D1C3F49: 90                 nop
  1D1C3F4A: 90                 nop
  1D1C3F4B: 90                 nop
  1D1C3F4C: 90                 nop
  1D1C3F4D: 90                 nop
  1D1C3F4E: 90                 nop
  1D1C3F4F: 90                 nop
  1D1C3F50: E9 3B EC FF FF     jmp         1D1C2B90
  1D1C3F55: 90                 nop
  1D1C3F56: 90                 nop
  1D1C3F57: 90                 nop
  1D1C3F58: 90                 nop
  1D1C3F59: 90                 nop
  1D1C3F5A: 90                 nop
  1D1C3F5B: 90                 nop
  1D1C3F5C: 90                 nop
  1D1C3F5D: 90                 nop
  1D1C3F5E: 90                 nop
  1D1C3F5F: 90                 nop
  1D1C3F60: 51                 push        ecx
  1D1C3F61: 53                 push        ebx
  1D1C3F62: 55                 push        ebp
  1D1C3F63: 56                 push        esi
  1D1C3F64: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  1D1C3F68: 33 DB              xor         ebx,ebx
  1D1C3F6A: 57                 push        edi
  1D1C3F6B: 3B F3              cmp         esi,ebx
  1D1C3F6D: 75 0D              jne         1D1C3F7C
  1D1C3F6F: B8 01 00 00 00     mov         eax,1
  1D1C3F74: 5F                 pop         edi
  1D1C3F75: 5E                 pop         esi
  1D1C3F76: 5D                 pop         ebp
  1D1C3F77: 5B                 pop         ebx
  1D1C3F78: 59                 pop         ecx
  1D1C3F79: C2 0C 00           ret         0Ch
  1D1C3F7C: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C3F7E: 83 EC 10           sub         esp,10h
  1D1C3F81: 8B 7C 24 2C        mov         edi,dword ptr [esp+2Ch]
  1D1C3F85: 8B D4              mov         edx,esp
  1D1C3F87: 8B 29              mov         ebp,dword ptr [ecx]
  1D1C3F89: 57                 push        edi
  1D1C3F8A: 8B 07              mov         eax,dword ptr [edi]
  1D1C3F8C: 89 2A              mov         dword ptr [edx],ebp
  1D1C3F8E: 8B 69 04           mov         ebp,dword ptr [ecx+4]
  1D1C3F91: 89 6A 04           mov         dword ptr [edx+4],ebp
  1D1C3F94: 8B 69 08           mov         ebp,dword ptr [ecx+8]
  1D1C3F97: 89 6A 08           mov         dword ptr [edx+8],ebp
  1D1C3F9A: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C3F9D: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1D1C3FA0: FF 50 1C           call        dword ptr [eax+1Ch]
  1D1C3FA3: 8B C8              mov         ecx,eax
  1D1C3FA5: 39 5C 24 20        cmp         dword ptr [esp+20h],ebx
  1D1C3FA9: 0F 84 78 01 00 00  je          1D1C4127
  1D1C3FAF: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C3FB2: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C3FB5: 50                 push        eax
  1D1C3FB6: 8B 06              mov         eax,dword ptr [esi]
  1D1C3FB8: 51                 push        ecx
  1D1C3FB9: 8B 17              mov         edx,dword ptr [edi]
  1D1C3FBB: 8B 28              mov         ebp,dword ptr [eax]
  1D1C3FBD: 83 EC 10           sub         esp,10h
  1D1C3FC0: 8B CC              mov         ecx,esp
  1D1C3FC2: 57                 push        edi
  1D1C3FC3: 89 29              mov         dword ptr [ecx],ebp
  1D1C3FC5: 8B 68 04           mov         ebp,dword ptr [eax+4]
  1D1C3FC8: 89 69 04           mov         dword ptr [ecx+4],ebp
  1D1C3FCB: 8B 68 08           mov         ebp,dword ptr [eax+8]
  1D1C3FCE: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  1D1C3FD1: 89 69 08           mov         dword ptr [ecx+8],ebp
  1D1C3FD4: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  1D1C3FD7: FF 52 0C           call        dword ptr [edx+0Ch]
  1D1C3FDA: 8B C8              mov         ecx,eax
  1D1C3FDC: 3B CB              cmp         ecx,ebx
  1D1C3FDE: 0F 8C 43 01 00 00  jl          1D1C4127
  1D1C3FE4: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C3FE7: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  1D1C3FEB: 3B C3              cmp         eax,ebx
  1D1C3FED: 0F 86 34 01 00 00  jbe         1D1C4127
  1D1C3FF3: 89 5C 24 18        mov         dword ptr [esp+18h],ebx
  1D1C3FF7: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1D1C3FFA: 8B 17              mov         edx,dword ptr [edi]
  1D1C3FFC: 8D 04 19           lea         eax,[ecx+ebx]
  1D1C3FFF: 8B 4C 19 18        mov         ecx,dword ptr [ecx+ebx+18h]
  1D1C4003: 51                 push        ecx
  1D1C4004: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  1D1C4007: 83 EC 10           sub         esp,10h
  1D1C400A: 8B 29              mov         ebp,dword ptr [ecx]
  1D1C400C: 8B DC              mov         ebx,esp
  1D1C400E: 89 2B              mov         dword ptr [ebx],ebp
  1D1C4010: 8B 69 04           mov         ebp,dword ptr [ecx+4]
  1D1C4013: 89 6B 04           mov         dword ptr [ebx+4],ebp
  1D1C4016: 8B 69 08           mov         ebp,dword ptr [ecx+8]
  1D1C4019: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C401C: 89 6B 08           mov         dword ptr [ebx+8],ebp
  1D1C401F: 89 4B 0C           mov         dword ptr [ebx+0Ch],ecx
  1D1C4022: 8B 48 10           mov         ecx,dword ptr [eax+10h]
  1D1C4025: 51                 push        ecx
  1D1C4026: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  1D1C4029: 51                 push        ecx
  1D1C402A: 8B 48 08           mov         ecx,dword ptr [eax+8]
  1D1C402D: 51                 push        ecx
  1D1C402E: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1D1C4031: 8B 00              mov         eax,dword ptr [eax]
  1D1C4033: 51                 push        ecx
  1D1C4034: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C4036: 50                 push        eax
  1D1C4037: 83 EC 10           sub         esp,10h
  1D1C403A: 8B 19              mov         ebx,dword ptr [ecx]
  1D1C403C: 8B C4              mov         eax,esp
  1D1C403E: 57                 push        edi
  1D1C403F: 89 18              mov         dword ptr [eax],ebx
  1D1C4041: 8B 59 04           mov         ebx,dword ptr [ecx+4]
  1D1C4044: 89 58 04           mov         dword ptr [eax+4],ebx
  1D1C4047: 8B 59 08           mov         ebx,dword ptr [ecx+8]
  1D1C404A: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C404D: 89 58 08           mov         dword ptr [eax+8],ebx
  1D1C4050: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  1D1C4053: FF 52 14           call        dword ptr [edx+14h]
  1D1C4056: 8B C8              mov         ecx,eax
  1D1C4058: 85 C9              test        ecx,ecx
  1D1C405A: 0F 8C C7 00 00 00  jl          1D1C4127
  1D1C4060: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1D1C4063: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C4067: 03 C3              add         eax,ebx
  1D1C4069: 33 D2              xor         edx,edx
  1D1C406B: 89 54 24 20        mov         dword ptr [esp+20h],edx
  1D1C406F: 8B 68 1C           mov         ebp,dword ptr [eax+1Ch]
  1D1C4072: 85 ED              test        ebp,ebp
  1D1C4074: 0F 86 8E 00 00 00  jbe         1D1C4108
  1D1C407A: 8B 48 20           mov         ecx,dword ptr [eax+20h]
  1D1C407D: 83 EC 10           sub         esp,10h
  1D1C4080: 8B DC              mov         ebx,esp
  1D1C4082: 83 EC 10           sub         esp,10h
  1D1C4085: 8D 0C D1           lea         ecx,[ecx+edx*8]
  1D1C4088: 8B 17              mov         edx,dword ptr [edi]
  1D1C408A: 8B 00              mov         eax,dword ptr [eax]
  1D1C408C: 8B 79 04           mov         edi,dword ptr [ecx+4]
  1D1C408F: 8B 09              mov         ecx,dword ptr [ecx]
  1D1C4091: 8B 2F              mov         ebp,dword ptr [edi]
  1D1C4093: 89 2B              mov         dword ptr [ebx],ebp
  1D1C4095: 8B 6F 04           mov         ebp,dword ptr [edi+4]
  1D1C4098: 89 6B 04           mov         dword ptr [ebx+4],ebp
  1D1C409B: 8B 6F 08           mov         ebp,dword ptr [edi+8]
  1D1C409E: 89 6B 08           mov         dword ptr [ebx+8],ebp
  1D1C40A1: 8B 7F 0C           mov         edi,dword ptr [edi+0Ch]
  1D1C40A4: 89 7B 0C           mov         dword ptr [ebx+0Ch],edi
  1D1C40A7: 8B 19              mov         ebx,dword ptr [ecx]
  1D1C40A9: 8B FC              mov         edi,esp
  1D1C40AB: 50                 push        eax
  1D1C40AC: 83 EC 10           sub         esp,10h
  1D1C40AF: 89 1F              mov         dword ptr [edi],ebx
  1D1C40B1: 8B 59 04           mov         ebx,dword ptr [ecx+4]
  1D1C40B4: 8B C4              mov         eax,esp
  1D1C40B6: 89 5F 04           mov         dword ptr [edi+4],ebx
  1D1C40B9: 8B 59 08           mov         ebx,dword ptr [ecx+8]
  1D1C40BC: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C40BF: 89 5F 08           mov         dword ptr [edi+8],ebx
  1D1C40C2: 89 4F 0C           mov         dword ptr [edi+0Ch],ecx
  1D1C40C5: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C40C7: 8B 39              mov         edi,dword ptr [ecx]
  1D1C40C9: 89 38              mov         dword ptr [eax],edi
  1D1C40CB: 8B 79 04           mov         edi,dword ptr [ecx+4]
  1D1C40CE: 89 78 04           mov         dword ptr [eax+4],edi
  1D1C40D1: 8B 79 08           mov         edi,dword ptr [ecx+8]
  1D1C40D4: 89 78 08           mov         dword ptr [eax+8],edi
  1D1C40D7: 8B 7C 24 50        mov         edi,dword ptr [esp+50h]
  1D1C40DB: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C40DE: 57                 push        edi
  1D1C40DF: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  1D1C40E2: FF 52 18           call        dword ptr [edx+18h]
  1D1C40E5: 8B C8              mov         ecx,eax
  1D1C40E7: 85 C9              test        ecx,ecx
  1D1C40E9: 7C 3C              jl          1D1C4127
  1D1C40EB: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1D1C40EE: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C40F2: 8B 54 24 20        mov         edx,dword ptr [esp+20h]
  1D1C40F6: 03 C3              add         eax,ebx
  1D1C40F8: 42                 inc         edx
  1D1C40F9: 8B 68 1C           mov         ebp,dword ptr [eax+1Ch]
  1D1C40FC: 89 54 24 20        mov         dword ptr [esp+20h],edx
  1D1C4100: 3B D5              cmp         edx,ebp
  1D1C4102: 0F 82 72 FF FF FF  jb          1D1C407A
  1D1C4108: 85 C9              test        ecx,ecx
  1D1C410A: 7C 1B              jl          1D1C4127
  1D1C410C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4110: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1D1C4113: 40                 inc         eax
  1D1C4114: 83 C3 24           add         ebx,24h
  1D1C4117: 3B C2              cmp         eax,edx
  1D1C4119: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1D1C411D: 89 5C 24 18        mov         dword ptr [esp+18h],ebx
  1D1C4121: 0F 82 D0 FE FF FF  jb          1D1C3FF7
  1D1C4127: 8B C1              mov         eax,ecx
  1D1C4129: 5F                 pop         edi
  1D1C412A: 2D 02 00 07 80     sub         eax,80070002h
  1D1C412F: 5E                 pop         esi
  1D1C4130: F7 D8              neg         eax
  1D1C4132: 1B C0              sbb         eax,eax
  1D1C4134: 5D                 pop         ebp
  1D1C4135: 23 C1              and         eax,ecx
  1D1C4137: 5B                 pop         ebx
  1D1C4138: 59                 pop         ecx
  1D1C4139: C2 0C 00           ret         0Ch
  1D1C413C: 90                 nop
  1D1C413D: 90                 nop
  1D1C413E: 90                 nop
  1D1C413F: 90                 nop
  1D1C4140: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C4144: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C4148: 53                 push        ebx
  1D1C4149: 56                 push        esi
  1D1C414A: 8B F1              mov         esi,ecx
  1D1C414C: 57                 push        edi
  1D1C414D: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C4151: 50                 push        eax
  1D1C4152: 8D 7E 5C           lea         edi,[esi+5Ch]
  1D1C4155: 57                 push        edi
  1D1C4156: 51                 push        ecx
  1D1C4157: 52                 push        edx
  1D1C4158: 8B CE              mov         ecx,esi
  1D1C415A: E8 31 D9 FF FF     call        1D1C1A90
  1D1C415F: 33 DB              xor         ebx,ebx
  1D1C4161: 57                 push        edi
  1D1C4162: 8B 3D 28 70 1C 1D  mov         edi,dword ptr ds:[1D1C7028h]    ; KERNEL32.dll!InitializeCriticalSection
  1D1C4168: 89 5E 50           mov         dword ptr [esi+50h],ebx
  1D1C416B: 89 5E 54           mov         dword ptr [esi+54h],ebx
  1D1C416E: 89 5E 58           mov         dword ptr [esi+58h],ebx
  1D1C4171: FF D7              call        edi
  1D1C4173: 8D 46 74           lea         eax,[esi+74h]
  1D1C4176: 50                 push        eax
  1D1C4177: FF D7              call        edi
  1D1C4179: 89 9E 8C 00 00 00  mov         dword ptr [esi+0000008Ch],ebx
  1D1C417F: 89 9E 90 00 00 00  mov         dword ptr [esi+00000090h],ebx
  1D1C4185: 8B C6              mov         eax,esi
  1D1C4187: 5F                 pop         edi
  1D1C4188: 5E                 pop         esi
  1D1C4189: 5B                 pop         ebx
  1D1C418A: C2 0C 00           ret         0Ch
  1D1C418D: 90                 nop
  1D1C418E: 90                 nop
  1D1C418F: 90                 nop
  1D1C4190: 6A FF              push        0FFFFFFFFh
  1D1C4192: 68 3E 62 1C 1D     push        1D1C623Eh
  1D1C4197: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C419D: 50                 push        eax
  1D1C419E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C41A5: 51                 push        ecx
  1D1C41A6: 56                 push        esi
  1D1C41A7: 8B F1              mov         esi,ecx
  1D1C41A9: 57                 push        edi
  1D1C41AA: 89 74 24 08        mov         dword ptr [esp+8],esi
  1D1C41AE: 8B 8E 8C 00 00 00  mov         ecx,dword ptr [esi+0000008Ch]
  1D1C41B4: C7 44 24 14 02 00  mov         dword ptr [esp+14h],2
            00 00
  1D1C41BC: 85 C9              test        ecx,ecx
  1D1C41BE: 74 07              je          1D1C41C7
  1D1C41C0: 8B 01              mov         eax,dword ptr [ecx]
  1D1C41C2: 6A 01              push        1
  1D1C41C4: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C41C7: 8B 8E 90 00 00 00  mov         ecx,dword ptr [esi+00000090h]
  1D1C41CD: 85 C9              test        ecx,ecx
  1D1C41CF: 74 07              je          1D1C41D8
  1D1C41D1: 8B 11              mov         edx,dword ptr [ecx]
  1D1C41D3: 6A 01              push        1
  1D1C41D5: FF 52 0C           call        dword ptr [edx+0Ch]
  1D1C41D8: 8B 3D 20 70 1C 1D  mov         edi,dword ptr ds:[1D1C7020h]    ; KERNEL32.dll!DeleteCriticalSection
  1D1C41DE: 8D 46 74           lea         eax,[esi+74h]
  1D1C41E1: 50                 push        eax
  1D1C41E2: FF D7              call        edi
  1D1C41E4: 8D 4E 5C           lea         ecx,[esi+5Ch]
  1D1C41E7: 51                 push        ecx
  1D1C41E8: FF D7              call        edi
  1D1C41EA: 8B CE              mov         ecx,esi
  1D1C41EC: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  1D1C41F4: E8 07 D9 FF FF     call        1D1C1B00
  1D1C41F9: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C41FD: 5F                 pop         edi
  1D1C41FE: 5E                 pop         esi
  1D1C41FF: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4206: 83 C4 10           add         esp,10h
  1D1C4209: C3                 ret
  1D1C420A: 90                 nop
  1D1C420B: 90                 nop
  1D1C420C: 90                 nop
  1D1C420D: 90                 nop
  1D1C420E: 90                 nop
  1D1C420F: 90                 nop
  1D1C4210: B8 02 00 00 00     mov         eax,2
  1D1C4215: C3                 ret
  1D1C4216: 90                 nop
  1D1C4217: 90                 nop
  1D1C4218: 90                 nop
  1D1C4219: 90                 nop
  1D1C421A: 90                 nop
  1D1C421B: 90                 nop
  1D1C421C: 90                 nop
  1D1C421D: 90                 nop
  1D1C421E: 90                 nop
  1D1C421F: 90                 nop
  1D1C4220: 6A FF              push        0FFFFFFFFh
  1D1C4222: 68 66 62 1C 1D     push        1D1C6266h
  1D1C4227: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C422D: 50                 push        eax
  1D1C422E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4235: 83 EC 08           sub         esp,8
  1D1C4238: 56                 push        esi
  1D1C4239: 8B F1              mov         esi,ecx
  1D1C423B: C7 44 24 04 00 00  mov         dword ptr [esp+4],0
            00 00
  1D1C4243: 8B 86 8C 00 00 00  mov         eax,dword ptr [esi+0000008Ch]
  1D1C4249: 85 C0              test        eax,eax
  1D1C424B: 0F 85 AD 00 00 00  jne         1D1C42FE
  1D1C4251: 68 E0 00 00 00     push        0E0h
  1D1C4256: E8 81 1B 00 00     call        1D1C5DDC
  1D1C425B: 83 C4 04           add         esp,4
  1D1C425E: 89 44 24 08        mov         dword ptr [esp+8],eax
  1D1C4262: 85 C0              test        eax,eax
  1D1C4264: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C426C: 74 16              je          1D1C4284
  1D1C426E: 8D 4C 24 04        lea         ecx,[esp+4]
  1D1C4272: 68 2C 80 1C 1D     push        1D1C802Ch    ; L"XForm In"
  1D1C4277: 51                 push        ecx
  1D1C4278: 56                 push        esi
  1D1C4279: 6A 00              push        0
  1D1C427B: 8B C8              mov         ecx,eax
  1D1C427D: E8 6E 06 00 00     call        1D1C48F0
  1D1C4282: EB 02              jmp         1D1C4286
  1D1C4284: 33 C0              xor         eax,eax
  1D1C4286: 85 C0              test        eax,eax
  1D1C4288: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  1D1C4290: 89 86 8C 00 00 00  mov         dword ptr [esi+0000008Ch],eax
  1D1C4296: 0F 84 9F 00 00 00  je          1D1C433B
  1D1C429C: 68 A8 00 00 00     push        0A8h
  1D1C42A1: E8 36 1B 00 00     call        1D1C5DDC
  1D1C42A6: 83 C4 04           add         esp,4
  1D1C42A9: 89 44 24 08        mov         dword ptr [esp+8],eax
  1D1C42AD: 85 C0              test        eax,eax
  1D1C42AF: C7 44 24 14 01 00  mov         dword ptr [esp+14h],1
            00 00
  1D1C42B7: 74 16              je          1D1C42CF
  1D1C42B9: 8D 54 24 04        lea         edx,[esp+4]
  1D1C42BD: 68 18 80 1C 1D     push        1D1C8018h    ; L"XForm Out"
  1D1C42C2: 52                 push        edx
  1D1C42C3: 56                 push        esi
  1D1C42C4: 6A 00              push        0
  1D1C42C6: 8B C8              mov         ecx,eax
  1D1C42C8: E8 73 0A 00 00     call        1D1C4D40
  1D1C42CD: EB 02              jmp         1D1C42D1
  1D1C42CF: 33 C0              xor         eax,eax
  1D1C42D1: 85 C0              test        eax,eax
  1D1C42D3: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  1D1C42DB: 89 86 90 00 00 00  mov         dword ptr [esi+00000090h],eax
  1D1C42E1: 75 1B              jne         1D1C42FE
  1D1C42E3: 8B 8E 8C 00 00 00  mov         ecx,dword ptr [esi+0000008Ch]
  1D1C42E9: 85 C9              test        ecx,ecx
  1D1C42EB: 74 07              je          1D1C42F4
  1D1C42ED: 8B 01              mov         eax,dword ptr [ecx]
  1D1C42EF: 6A 01              push        1
  1D1C42F1: FF 50 0C           call        dword ptr [eax+0Ch]
  1D1C42F4: C7 86 8C 00 00 00  mov         dword ptr [esi+0000008Ch],0
            00 00 00 00
  1D1C42FE: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C4302: 85 C0              test        eax,eax
  1D1C4304: 75 18              jne         1D1C431E
  1D1C4306: 8B 86 8C 00 00 00  mov         eax,dword ptr [esi+0000008Ch]
  1D1C430C: 5E                 pop         esi
  1D1C430D: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C4311: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4318: 83 C4 14           add         esp,14h
  1D1C431B: C2 04 00           ret         4
  1D1C431E: 83 F8 01           cmp         eax,1
  1D1C4321: 75 18              jne         1D1C433B
  1D1C4323: 8B 86 90 00 00 00  mov         eax,dword ptr [esi+00000090h]
  1D1C4329: 5E                 pop         esi
  1D1C432A: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C432E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4335: 83 C4 14           add         esp,14h
  1D1C4338: C2 04 00           ret         4
  1D1C433B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C433F: 33 C0              xor         eax,eax
  1D1C4341: 5E                 pop         esi
  1D1C4342: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4349: 83 C4 14           add         esp,14h
  1D1C434C: C2 04 00           ret         4
  1D1C434F: 90                 nop
  1D1C4350: 56                 push        esi
  1D1C4351: 57                 push        edi
  1D1C4352: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C4356: 85 FF              test        edi,edi
  1D1C4358: 75 0A              jne         1D1C4364
  1D1C435A: 5F                 pop         edi
  1D1C435B: B8 03 40 00 80     mov         eax,80004003h
  1D1C4360: 5E                 pop         esi
  1D1C4361: C2 0C 00           ret         0Ch
  1D1C4364: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C4368: 68 48 80 1C 1D     push        1D1C8048h
  1D1C436D: 56                 push        esi
  1D1C436E: E8 5D 17 00 00     call        1D1C5AD0
  1D1C4373: 85 C0              test        eax,eax
  1D1C4375: 75 18              jne         1D1C438F
  1D1C4377: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C437B: 6A 00              push        0
  1D1C437D: 8B 50 F4           mov         edx,dword ptr [eax-0Ch]
  1D1C4380: 8D 48 F4           lea         ecx,[eax-0Ch]
  1D1C4383: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C4386: 85 C0              test        eax,eax
  1D1C4388: 74 2C              je          1D1C43B6
  1D1C438A: 83 C0 0C           add         eax,0Ch
  1D1C438D: EB 29              jmp         1D1C43B8
  1D1C438F: 68 40 80 1C 1D     push        1D1C8040h    ; L"Out"
  1D1C4394: 56                 push        esi
  1D1C4395: E8 36 17 00 00     call        1D1C5AD0
  1D1C439A: 85 C0              test        eax,eax
  1D1C439C: 75 3B              jne         1D1C43D9
  1D1C439E: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C43A2: 6A 01              push        1
  1D1C43A4: 8B 50 F4           mov         edx,dword ptr [eax-0Ch]
  1D1C43A7: 8D 48 F4           lea         ecx,[eax-0Ch]
  1D1C43AA: FF 52 1C           call        dword ptr [edx+1Ch]
  1D1C43AD: 85 C0              test        eax,eax
  1D1C43AF: 74 05              je          1D1C43B6
  1D1C43B1: 83 C0 0C           add         eax,0Ch
  1D1C43B4: EB 02              jmp         1D1C43B8
  1D1C43B6: 33 C0              xor         eax,eax
  1D1C43B8: 33 F6              xor         esi,esi
  1D1C43BA: 89 07              mov         dword ptr [edi],eax
  1D1C43BC: 85 C0              test        eax,eax
  1D1C43BE: 74 0D              je          1D1C43CD
  1D1C43C0: 8B 08              mov         ecx,dword ptr [eax]
  1D1C43C2: 50                 push        eax
  1D1C43C3: FF 51 04           call        dword ptr [ecx+4]
  1D1C43C6: 8B C6              mov         eax,esi
  1D1C43C8: 5F                 pop         edi
  1D1C43C9: 5E                 pop         esi
  1D1C43CA: C2 0C 00           ret         0Ch
  1D1C43CD: BE 0E 00 07 80     mov         esi,8007000Eh
  1D1C43D2: 5F                 pop         edi
  1D1C43D3: 8B C6              mov         eax,esi
  1D1C43D5: 5E                 pop         esi
  1D1C43D6: C2 0C 00           ret         0Ch
  1D1C43D9: C7 07 00 00 00 00  mov         dword ptr [edi],0
  1D1C43DF: 5F                 pop         edi
  1D1C43E0: B8 16 02 04 80     mov         eax,80040216h
  1D1C43E5: 5E                 pop         esi
  1D1C43E6: C2 0C 00           ret         0Ch
  1D1C43E9: 90                 nop
  1D1C43EA: 90                 nop
  1D1C43EB: 90                 nop
  1D1C43EC: 90                 nop
  1D1C43ED: 90                 nop
  1D1C43EE: 90                 nop
  1D1C43EF: 90                 nop
  1D1C43F0: 33 C0              xor         eax,eax
  1D1C43F2: C3                 ret
  1D1C43F3: 90                 nop
  1D1C43F4: 90                 nop
  1D1C43F5: 90                 nop
  1D1C43F6: 90                 nop
  1D1C43F7: 90                 nop
  1D1C43F8: 90                 nop
  1D1C43F9: 90                 nop
  1D1C43FA: 90                 nop
  1D1C43FB: 90                 nop
  1D1C43FC: 90                 nop
  1D1C43FD: 90                 nop
  1D1C43FE: 90                 nop
  1D1C43FF: 90                 nop
  1D1C4400: 33 C0              xor         eax,eax
  1D1C4402: C2 08 00           ret         8
  1D1C4405: 90                 nop
  1D1C4406: 90                 nop
  1D1C4407: 90                 nop
  1D1C4408: 90                 nop
  1D1C4409: 90                 nop
  1D1C440A: 90                 nop
  1D1C440B: 90                 nop
  1D1C440C: 90                 nop
  1D1C440D: 90                 nop
  1D1C440E: 90                 nop
  1D1C440F: 90                 nop
  1D1C4410: 33 C0              xor         eax,eax
  1D1C4412: C2 04 00           ret         4
  1D1C4415: 90                 nop
  1D1C4416: 90                 nop
  1D1C4417: 90                 nop
  1D1C4418: 90                 nop
  1D1C4419: 90                 nop
  1D1C441A: 90                 nop
  1D1C441B: 90                 nop
  1D1C441C: 90                 nop
  1D1C441D: 90                 nop
  1D1C441E: 90                 nop
  1D1C441F: 90                 nop
  1D1C4420: 83 EC 48           sub         esp,48h
  1D1C4423: 33 D2              xor         edx,edx
  1D1C4425: 53                 push        ebx
  1D1C4426: 56                 push        esi
  1D1C4427: 57                 push        edi
  1D1C4428: 8B F9              mov         edi,ecx
  1D1C442A: 8B B7 8C 00 00 00  mov         esi,dword ptr [edi+0000008Ch]
  1D1C4430: 8B 5F 54           mov         ebx,dword ptr [edi+54h]
  1D1C4433: 81 C6 A8 00 00 00  add         esi,0A8h
  1D1C4439: 85 DB              test        ebx,ebx
  1D1C443B: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C443E: 0F 95 C2           setne       dl
  1D1C4441: A8 01              test        al,1
  1D1C4443: 75 03              jne         1D1C4448
  1D1C4445: 83 CA 02           or          edx,2
  1D1C4448: F6 C4 01           test        ah,1
  1D1C444B: 74 05              je          1D1C4452
  1D1C444D: 8D 5E 18           lea         ebx,[esi+18h]
  1D1C4450: EB 02              jmp         1D1C4454
  1D1C4452: 33 DB              xor         ebx,ebx
  1D1C4454: A8 10              test        al,10h
  1D1C4456: 74 05              je          1D1C445D
  1D1C4458: 8D 4E 10           lea         ecx,[esi+10h]
  1D1C445B: EB 02              jmp         1D1C445F
  1D1C445D: 33 C9              xor         ecx,ecx
  1D1C445F: 8B 87 90 00 00 00  mov         eax,dword ptr [edi+00000090h]
  1D1C4465: 55                 push        ebp
  1D1C4466: 52                 push        edx
  1D1C4467: 53                 push        ebx
  1D1C4468: 8B 80 98 00 00 00  mov         eax,dword ptr [eax+00000098h]
  1D1C446E: 51                 push        ecx
  1D1C446F: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  1D1C4473: 8B 28              mov         ebp,dword ptr [eax]
  1D1C4475: 51                 push        ecx
  1D1C4476: 50                 push        eax
  1D1C4477: FF 55 1C           call        dword ptr [ebp+1Ch]
  1D1C447A: 8B 54 24 60        mov         edx,dword ptr [esp+60h]
  1D1C447E: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C4482: 33 DB              xor         ebx,ebx
  1D1C4484: 5D                 pop         ebp
  1D1C4485: 3B C3              cmp         eax,ebx
  1D1C4487: 89 0A              mov         dword ptr [edx],ecx
  1D1C4489: 0F 8C FF 00 00 00  jl          1D1C458E
  1D1C448F: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4491: 8D 54 24 10        lea         edx,[esp+10h]
  1D1C4495: 52                 push        edx
  1D1C4496: 68 D4 72 1C 1D     push        1D1C72D4h
  1D1C449B: 51                 push        ecx
  1D1C449C: FF 10              call        dword ptr [eax]
  1D1C449E: 85 C0              test        eax,eax
  1D1C44A0: 7C 7F              jl          1D1C4521
  1D1C44A2: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C44A6: 8D 54 24 24        lea         edx,[esp+24h]
  1D1C44AA: 52                 push        edx
  1D1C44AB: 6A 10              push        10h
  1D1C44AD: 8B 08              mov         ecx,dword ptr [eax]
  1D1C44AF: 50                 push        eax
  1D1C44B0: FF 51 4C           call        dword ptr [ecx+4Ch]
  1D1C44B3: 8B 46 04           mov         eax,dword ptr [esi+4]
  1D1C44B6: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  1D1C44BA: 89 44 24 28        mov         dword ptr [esp+28h],eax
  1D1C44BE: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C44C1: 8B C8              mov         ecx,eax
  1D1C44C3: C7 44 24 24 20 00  mov         dword ptr [esp+24h],20h
            00 00
  1D1C44CB: 33 CA              xor         ecx,edx
  1D1C44CD: 8B 56 10           mov         edx,dword ptr [esi+10h]
  1D1C44D0: 83 E1 08           and         ecx,8
  1D1C44D3: 89 54 24 34        mov         dword ptr [esp+34h],edx
  1D1C44D7: 8B 56 1C           mov         edx,dword ptr [esi+1Ch]
  1D1C44DA: 33 C8              xor         ecx,eax
  1D1C44DC: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1D1C44DF: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  1D1C44E3: 8B 4E 18           mov         ecx,dword ptr [esi+18h]
  1D1C44E6: 89 44 24 38        mov         dword ptr [esp+38h],eax
  1D1C44EA: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C44EE: 89 54 24 40        mov         dword ptr [esp+40h],edx
  1D1C44F2: 8D 54 24 24        lea         edx,[esp+24h]
  1D1C44F6: 89 4C 24 3C        mov         dword ptr [esp+3Ch],ecx
  1D1C44FA: 8B 08              mov         ecx,dword ptr [eax]
  1D1C44FC: 52                 push        edx
  1D1C44FD: 6A 20              push        20h
  1D1C44FF: 50                 push        eax
  1D1C4500: FF 51 50           call        dword ptr [ecx+50h]
  1D1C4503: F6 46 08 04        test        byte ptr [esi+8],4
  1D1C4507: 74 03              je          1D1C450C
  1D1C4509: 89 5F 54           mov         dword ptr [edi+54h],ebx
  1D1C450C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4510: 50                 push        eax
  1D1C4511: 8B 08              mov         ecx,dword ptr [eax]
  1D1C4513: FF 51 08           call        dword ptr [ecx+8]
  1D1C4516: 5F                 pop         edi
  1D1C4517: 5E                 pop         esi
  1D1C4518: 33 C0              xor         eax,eax
  1D1C451A: 5B                 pop         ebx
  1D1C451B: 83 C4 48           add         esp,48h
  1D1C451E: C2 08 00           ret         8
  1D1C4521: F6 46 08 10        test        byte ptr [esi+8],10h
  1D1C4525: 74 12              je          1D1C4539
  1D1C4527: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C452B: 8D 4E 18           lea         ecx,[esi+18h]
  1D1C452E: 51                 push        ecx
  1D1C452F: 8D 4E 10           lea         ecx,[esi+10h]
  1D1C4532: 8B 10              mov         edx,dword ptr [eax]
  1D1C4534: 51                 push        ecx
  1D1C4535: 50                 push        eax
  1D1C4536: FF 52 18           call        dword ptr [edx+18h]
  1D1C4539: F6 46 08 01        test        byte ptr [esi+8],1
  1D1C453D: 74 0C              je          1D1C454B
  1D1C453F: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C4543: 6A 01              push        1
  1D1C4545: 50                 push        eax
  1D1C4546: 8B 10              mov         edx,dword ptr [eax]
  1D1C4548: FF 52 20           call        dword ptr [edx+20h]
  1D1C454B: F6 46 08 04        test        byte ptr [esi+8],4
  1D1C454F: 74 0F              je          1D1C4560
  1D1C4551: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C4555: 6A 01              push        1
  1D1C4557: 50                 push        eax
  1D1C4558: 8B 08              mov         ecx,dword ptr [eax]
  1D1C455A: FF 51 40           call        dword ptr [ecx+40h]
  1D1C455D: 89 5F 54           mov         dword ptr [edi+54h],ebx
  1D1C4560: 8B 44 24 58        mov         eax,dword ptr [esp+58h]
  1D1C4564: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C4568: 51                 push        ecx
  1D1C4569: 8D 4C 24 20        lea         ecx,[esp+20h]
  1D1C456D: 8B 10              mov         edx,dword ptr [eax]
  1D1C456F: 51                 push        ecx
  1D1C4570: 50                 push        eax
  1D1C4571: FF 52 44           call        dword ptr [edx+44h]
  1D1C4574: 85 C0              test        eax,eax
  1D1C4576: 75 14              jne         1D1C458C
  1D1C4578: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C457C: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C4580: 51                 push        ecx
  1D1C4581: 8D 4C 24 20        lea         ecx,[esp+20h]
  1D1C4585: 8B 10              mov         edx,dword ptr [eax]
  1D1C4587: 51                 push        ecx
  1D1C4588: 50                 push        eax
  1D1C4589: FF 52 48           call        dword ptr [edx+48h]
  1D1C458C: 33 C0              xor         eax,eax
  1D1C458E: 5F                 pop         edi
  1D1C458F: 5E                 pop         esi
  1D1C4590: 5B                 pop         ebx
  1D1C4591: 83 C4 48           add         esp,48h
  1D1C4594: C2 08 00           ret         8
  1D1C4597: 90                 nop
  1D1C4598: 90                 nop
  1D1C4599: 90                 nop
  1D1C459A: 90                 nop
  1D1C459B: 90                 nop
  1D1C459C: 90                 nop
  1D1C459D: 90                 nop
  1D1C459E: 90                 nop
  1D1C459F: 90                 nop
  1D1C45A0: 56                 push        esi
  1D1C45A1: 8B F1              mov         esi,ecx
  1D1C45A3: 57                 push        edi
  1D1C45A4: 8B 86 8C 00 00 00  mov         eax,dword ptr [esi+0000008Ch]
  1D1C45AA: 8B 88 C8 00 00 00  mov         ecx,dword ptr [eax+000000C8h]
  1D1C45B0: 85 C9              test        ecx,ecx
  1D1C45B2: 74 1C              je          1D1C45D0
  1D1C45B4: 8B 8E 90 00 00 00  mov         ecx,dword ptr [esi+00000090h]
  1D1C45BA: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  1D1C45C0: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C45C4: 51                 push        ecx
  1D1C45C5: 50                 push        eax
  1D1C45C6: 8B 10              mov         edx,dword ptr [eax]
  1D1C45C8: FF 52 18           call        dword ptr [edx+18h]
  1D1C45CB: 5F                 pop         edi
  1D1C45CC: 5E                 pop         esi
  1D1C45CD: C2 04 00           ret         4
  1D1C45D0: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C45D4: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1D1C45D8: 52                 push        edx
  1D1C45D9: 57                 push        edi
  1D1C45DA: 8B CE              mov         ecx,esi
  1D1C45DC: E8 3F FE FF FF     call        1D1C4420
  1D1C45E1: 85 C0              test        eax,eax
  1D1C45E3: 7C 41              jl          1D1C4626
  1D1C45E5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C45E9: 8B 06              mov         eax,dword ptr [esi]
  1D1C45EB: 51                 push        ecx
  1D1C45EC: 57                 push        edi
  1D1C45ED: 8B CE              mov         ecx,esi
  1D1C45EF: FF 50 24           call        dword ptr [eax+24h]
  1D1C45F2: 8B F8              mov         edi,eax
  1D1C45F4: 85 FF              test        edi,edi
  1D1C45F6: 7C 22              jl          1D1C461A
  1D1C45F8: 75 31              jne         1D1C462B
  1D1C45FA: 8B 96 90 00 00 00  mov         edx,dword ptr [esi+00000090h]
  1D1C4600: 8B 82 9C 00 00 00  mov         eax,dword ptr [edx+0000009Ch]
  1D1C4606: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C460A: 52                 push        edx
  1D1C460B: 50                 push        eax
  1D1C460C: 8B 08              mov         ecx,dword ptr [eax]
  1D1C460E: FF 51 18           call        dword ptr [ecx+18h]
  1D1C4611: 8B F8              mov         edi,eax
  1D1C4613: C7 46 54 00 00 00  mov         dword ptr [esi+54h],0
            00
  1D1C461A: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C461E: 50                 push        eax
  1D1C461F: 8B 10              mov         edx,dword ptr [eax]
  1D1C4621: FF 52 08           call        dword ptr [edx+8]
  1D1C4624: 8B C7              mov         eax,edi
  1D1C4626: 5F                 pop         edi
  1D1C4627: 5E                 pop         esi
  1D1C4628: C2 04 00           ret         4
  1D1C462B: 83 FF 01           cmp         edi,1
  1D1C462E: 75 EA              jne         1D1C461A
  1D1C4630: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C4634: 50                 push        eax
  1D1C4635: 8B 08              mov         ecx,dword ptr [eax]
  1D1C4637: FF 51 08           call        dword ptr [ecx+8]
  1D1C463A: 8B 46 58           mov         eax,dword ptr [esi+58h]
  1D1C463D: 89 7E 54           mov         dword ptr [esi+54h],edi
  1D1C4640: 85 C0              test        eax,eax
  1D1C4642: 75 10              jne         1D1C4654
  1D1C4644: 6A 00              push        0
  1D1C4646: 6A 00              push        0
  1D1C4648: 6A 0B              push        0Bh
  1D1C464A: 8B CE              mov         ecx,esi
  1D1C464C: E8 1F DA FF FF     call        1D1C2070
  1D1C4651: 89 7E 58           mov         dword ptr [esi+58h],edi
  1D1C4654: 5F                 pop         edi
  1D1C4655: 33 C0              xor         eax,eax
  1D1C4657: 5E                 pop         esi
  1D1C4658: C2 04 00           ret         4
  1D1C465B: 90                 nop
  1D1C465C: 90                 nop
  1D1C465D: 90                 nop
  1D1C465E: 90                 nop
  1D1C465F: 90                 nop
  1D1C4660: B8 01 00 00 00     mov         eax,1
  1D1C4665: C2 18 00           ret         18h
  1D1C4668: 90                 nop
  1D1C4669: 90                 nop
  1D1C466A: 90                 nop
  1D1C466B: 90                 nop
  1D1C466C: 90                 nop
  1D1C466D: 90                 nop
  1D1C466E: 90                 nop
  1D1C466F: 90                 nop
  1D1C4670: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  1D1C4676: 33 C0              xor         eax,eax
  1D1C4678: 85 C9              test        ecx,ecx
  1D1C467A: 74 05              je          1D1C4681
  1D1C467C: 8B 01              mov         eax,dword ptr [ecx]
  1D1C467E: FF 60 4C           jmp         dword ptr [eax+4Ch]
  1D1C4681: C3                 ret
  1D1C4682: 90                 nop
  1D1C4683: 90                 nop
  1D1C4684: 90                 nop
  1D1C4685: 90                 nop
  1D1C4686: 90                 nop
  1D1C4687: 90                 nop
  1D1C4688: 90                 nop
  1D1C4689: 90                 nop
  1D1C468A: 90                 nop
  1D1C468B: 90                 nop
  1D1C468C: 90                 nop
  1D1C468D: 90                 nop
  1D1C468E: 90                 nop
  1D1C468F: 90                 nop
  1D1C4690: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  1D1C4696: 33 C0              xor         eax,eax
  1D1C4698: 85 C9              test        ecx,ecx
  1D1C469A: 74 05              je          1D1C46A1
  1D1C469C: 8B 01              mov         eax,dword ptr [ecx]
  1D1C469E: FF 60 50           jmp         dword ptr [eax+50h]
  1D1C46A1: C3                 ret
  1D1C46A2: 90                 nop
  1D1C46A3: 90                 nop
  1D1C46A4: 90                 nop
  1D1C46A5: 90                 nop
  1D1C46A6: 90                 nop
  1D1C46A7: 90                 nop
  1D1C46A8: 90                 nop
  1D1C46A9: 90                 nop
  1D1C46AA: 90                 nop
  1D1C46AB: 90                 nop
  1D1C46AC: 90                 nop
  1D1C46AD: 90                 nop
  1D1C46AE: 90                 nop
  1D1C46AF: 90                 nop
  1D1C46B0: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  1D1C46B6: 8B 01              mov         eax,dword ptr [ecx]
  1D1C46B8: FF 60 54           jmp         dword ptr [eax+54h]
  1D1C46BB: 90                 nop
  1D1C46BC: 90                 nop
  1D1C46BD: 90                 nop
  1D1C46BE: 90                 nop
  1D1C46BF: 90                 nop
  1D1C46C0: 6A FF              push        0FFFFFFFFh
  1D1C46C2: 68 80 62 1C 1D     push        1D1C6280h
  1D1C46C7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C46CD: 50                 push        eax
  1D1C46CE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C46D5: 51                 push        ecx
  1D1C46D6: 53                 push        ebx
  1D1C46D7: 8B 1D 24 70 1C 1D  mov         ebx,dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C46DD: 55                 push        ebp
  1D1C46DE: 56                 push        esi
  1D1C46DF: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  1D1C46E3: 57                 push        edi
  1D1C46E4: 8D 6E 50           lea         ebp,[esi+50h]
  1D1C46E7: 55                 push        ebp
  1D1C46E8: 89 6C 24 28        mov         dword ptr [esp+28h],ebp
  1D1C46EC: FF D3              call        ebx
  1D1C46EE: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C46F1: 33 C0              xor         eax,eax
  1D1C46F3: 3B C8              cmp         ecx,eax
  1D1C46F5: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  1D1C46F9: 74 66              je          1D1C4761
  1D1C46FB: 8B 8E 80 00 00 00  mov         ecx,dword ptr [esi+00000080h]
  1D1C4701: 3B C8              cmp         ecx,eax
  1D1C4703: 74 56              je          1D1C475B
  1D1C4705: 39 41 18           cmp         dword ptr [ecx+18h],eax
  1D1C4708: 74 51              je          1D1C475B
  1D1C470A: 8B 96 84 00 00 00  mov         edx,dword ptr [esi+00000084h]
  1D1C4710: 39 42 18           cmp         dword ptr [edx+18h],eax
  1D1C4713: 74 46              je          1D1C475B
  1D1C4715: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4717: FF 50 18           call        dword ptr [eax+18h]
  1D1C471A: 8D 7E 68           lea         edi,[esi+68h]
  1D1C471D: 57                 push        edi
  1D1C471E: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  1D1C4722: FF D3              call        ebx
  1D1C4724: 8B 8E 84 00 00 00  mov         ecx,dword ptr [esi+00000084h]
  1D1C472A: C6 44 24 1C 01     mov         byte ptr [esp+1Ch],1
  1D1C472F: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4731: FF 52 18           call        dword ptr [edx+18h]
  1D1C4734: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  1D1C4737: 8D 4E F4           lea         ecx,[esi-0Ch]
  1D1C473A: FF 50 3C           call        dword ptr [eax+3Ch]
  1D1C473D: 8B D8              mov         ebx,eax
  1D1C473F: 33 C0              xor         eax,eax
  1D1C4741: 3B D8              cmp         ebx,eax
  1D1C4743: 7C 06              jl          1D1C474B
  1D1C4745: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C4748: 89 46 44           mov         dword ptr [esi+44h],eax
  1D1C474B: 8B 35 2C 70 1C 1D  mov         esi,dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4751: 57                 push        edi
  1D1C4752: FF D6              call        esi
  1D1C4754: 55                 push        ebp
  1D1C4755: FF D6              call        esi
  1D1C4757: 8B C3              mov         eax,ebx
  1D1C4759: EB 0F              jmp         1D1C476A
  1D1C475B: 89 46 08           mov         dword ptr [esi+8],eax
  1D1C475E: 89 46 44           mov         dword ptr [esi+44h],eax
  1D1C4761: 55                 push        ebp
  1D1C4762: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4768: 33 C0              xor         eax,eax
  1D1C476A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C476E: 5F                 pop         edi
  1D1C476F: 5E                 pop         esi
  1D1C4770: 5D                 pop         ebp
  1D1C4771: 5B                 pop         ebx
  1D1C4772: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4779: 83 C4 10           add         esp,10h
  1D1C477C: C2 04 00           ret         4
  1D1C477F: 90                 nop
  1D1C4780: 6A FF              push        0FFFFFFFFh
  1D1C4782: 68 A0 62 1C 1D     push        1D1C62A0h
  1D1C4787: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C478D: 50                 push        eax
  1D1C478E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4795: 51                 push        ecx
  1D1C4796: 53                 push        ebx
  1D1C4797: 8B 1D 24 70 1C 1D  mov         ebx,dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C479D: 55                 push        ebp
  1D1C479E: 56                 push        esi
  1D1C479F: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  1D1C47A3: 57                 push        edi
  1D1C47A4: 8D 46 50           lea         eax,[esi+50h]
  1D1C47A7: 50                 push        eax
  1D1C47A8: 89 44 24 28        mov         dword ptr [esp+28h],eax
  1D1C47AC: FF D3              call        ebx
  1D1C47AE: 8B 46 08           mov         eax,dword ptr [esi+8]
  1D1C47B1: BF 01 00 00 00     mov         edi,1
  1D1C47B6: 33 ED              xor         ebp,ebp
  1D1C47B8: 3B C7              cmp         eax,edi
  1D1C47BA: 89 6C 24 1C        mov         dword ptr [esp+1Ch],ebp
  1D1C47BE: 74 6C              je          1D1C482C
  1D1C47C0: 8B 8E 80 00 00 00  mov         ecx,dword ptr [esi+00000080h]
  1D1C47C6: 3B CD              cmp         ecx,ebp
  1D1C47C8: 74 48              je          1D1C4812
  1D1C47CA: 39 69 18           cmp         dword ptr [ecx+18h],ebp
  1D1C47CD: 74 43              je          1D1C4812
  1D1C47CF: 8B 8E 84 00 00 00  mov         ecx,dword ptr [esi+00000084h]
  1D1C47D5: 39 69 18           cmp         dword ptr [ecx+18h],ebp
  1D1C47D8: 74 4F              je          1D1C4829
  1D1C47DA: 3B C5              cmp         eax,ebp
  1D1C47DC: 75 2A              jne         1D1C4808
  1D1C47DE: 8D 7E 68           lea         edi,[esi+68h]
  1D1C47E1: 57                 push        edi
  1D1C47E2: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  1D1C47E6: FF D3              call        ebx
  1D1C47E8: 8B 56 F4           mov         edx,dword ptr [esi-0Ch]
  1D1C47EB: 8D 4E F4           lea         ecx,[esi-0Ch]
  1D1C47EE: C6 44 24 1C 01     mov         byte ptr [esp+1Ch],1
  1D1C47F3: FF 52 38           call        dword ptr [edx+38h]
  1D1C47F6: 57                 push        edi
  1D1C47F7: 8B E8              mov         ebp,eax
  1D1C47F9: C6 44 24 20 00     mov         byte ptr [esp+20h],0
  1D1C47FE: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4804: 85 ED              test        ebp,ebp
  1D1C4806: 7C 24              jl          1D1C482C
  1D1C4808: 56                 push        esi
  1D1C4809: E8 C2 D4 FF FF     call        1D1C1CD0
  1D1C480E: 8B E8              mov         ebp,eax
  1D1C4810: EB 1A              jmp         1D1C482C
  1D1C4812: 8B 8E 84 00 00 00  mov         ecx,dword ptr [esi+00000084h]
  1D1C4818: 3B CD              cmp         ecx,ebp
  1D1C481A: 74 0D              je          1D1C4829
  1D1C481C: 39 6E 44           cmp         dword ptr [esi+44h],ebp
  1D1C481F: 75 08              jne         1D1C4829
  1D1C4821: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4823: FF 50 4C           call        dword ptr [eax+4Ch]
  1D1C4826: 89 7E 44           mov         dword ptr [esi+44h],edi
  1D1C4829: 89 7E 08           mov         dword ptr [esi+8],edi
  1D1C482C: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1D1C4830: 33 C0              xor         eax,eax
  1D1C4832: 89 46 48           mov         dword ptr [esi+48h],eax
  1D1C4835: 51                 push        ecx
  1D1C4836: 89 46 4C           mov         dword ptr [esi+4Ch],eax
  1D1C4839: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C483F: 5F                 pop         edi
  1D1C4840: 8B C5              mov         eax,ebp
  1D1C4842: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C4846: 5E                 pop         esi
  1D1C4847: 5D                 pop         ebp
  1D1C4848: 5B                 pop         ebx
  1D1C4849: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4850: 83 C4 10           add         esp,10h
  1D1C4853: C2 04 00           ret         4
  1D1C4856: 90                 nop
  1D1C4857: 90                 nop
  1D1C4858: 90                 nop
  1D1C4859: 90                 nop
  1D1C485A: 90                 nop
  1D1C485B: 90                 nop
  1D1C485C: 90                 nop
  1D1C485D: 90                 nop
  1D1C485E: 90                 nop
  1D1C485F: 90                 nop
  1D1C4860: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  1D1C4866: 85 C9              test        ecx,ecx
  1D1C4868: 74 26              je          1D1C4890
  1D1C486A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C486E: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4870: 52                 push        edx
  1D1C4871: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C4875: 52                 push        edx
  1D1C4876: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C487A: 52                 push        edx
  1D1C487B: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C487F: 52                 push        edx
  1D1C4880: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C4884: 52                 push        edx
  1D1C4885: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1D1C4889: 52                 push        edx
  1D1C488A: FF 50 58           call        dword ptr [eax+58h]
  1D1C488D: C2 18 00           ret         18h
  1D1C4890: 33 C0              xor         eax,eax
  1D1C4892: C2 18 00           ret         18h
  1D1C4895: 90                 nop
  1D1C4896: 90                 nop
  1D1C4897: 90                 nop
  1D1C4898: 90                 nop
  1D1C4899: 90                 nop
  1D1C489A: 90                 nop
  1D1C489B: 90                 nop
  1D1C489C: 90                 nop
  1D1C489D: 90                 nop
  1D1C489E: 90                 nop
  1D1C489F: 90                 nop
  1D1C48A0: 8B 81 D8 00 00 00  mov         eax,dword ptr [ecx+000000D8h]
  1D1C48A6: 8B 90 90 00 00 00  mov         edx,dword ptr [eax+00000090h]
  1D1C48AC: 8B 42 18           mov         eax,dword ptr [edx+18h]
  1D1C48AF: 85 C0              test        eax,eax
  1D1C48B1: 75 06              jne         1D1C48B9
  1D1C48B3: B8 09 02 04 80     mov         eax,80040209h
  1D1C48B8: C3                 ret
  1D1C48B9: 8A 81 A1 00 00 00  mov         al,byte ptr [ecx+000000A1h]
  1D1C48BF: 84 C0              test        al,al
  1D1C48C1: 74 06              je          1D1C48C9
  1D1C48C3: B8 01 00 00 00     mov         eax,1
  1D1C48C8: C3                 ret
  1D1C48C9: 8B 41 28           mov         eax,dword ptr [ecx+28h]
  1D1C48CC: 8B 50 14           mov         edx,dword ptr [eax+14h]
  1D1C48CF: 85 D2              test        edx,edx
  1D1C48D1: 75 06              jne         1D1C48D9
  1D1C48D3: B8 27 02 04 80     mov         eax,80040227h
  1D1C48D8: C3                 ret
  1D1C48D9: 8A 41 24           mov         al,byte ptr [ecx+24h]
  1D1C48DC: F6 D8              neg         al
  1D1C48DE: 1B C0              sbb         eax,eax
  1D1C48E0: 25 0B 02 04 80     and         eax,8004020Bh
  1D1C48E5: C3                 ret
  1D1C48E6: 90                 nop
  1D1C48E7: 90                 nop
  1D1C48E8: 90                 nop
  1D1C48E9: 90                 nop
  1D1C48EA: 90                 nop
  1D1C48EB: 90                 nop
  1D1C48EC: 90                 nop
  1D1C48ED: 90                 nop
  1D1C48EE: 90                 nop
  1D1C48EF: 90                 nop
  1D1C48F0: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C48F4: 56                 push        esi
  1D1C48F5: 57                 push        edi
  1D1C48F6: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1D1C48FA: 8B F1              mov         esi,ecx
  1D1C48FC: 50                 push        eax
  1D1C48FD: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C4901: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4905: 8D 57 5C           lea         edx,[edi+5Ch]
  1D1C4908: 51                 push        ecx
  1D1C4909: 52                 push        edx
  1D1C490A: 57                 push        edi
  1D1C490B: 50                 push        eax
  1D1C490C: 8B CE              mov         ecx,esi
  1D1C490E: E8 DD EF FF FF     call        1D1C38F0
  1D1C4913: 89 BE D8 00 00 00  mov         dword ptr [esi+000000D8h],edi
  1D1C4919: C7 06 64 74 1C 1D  mov         dword ptr [esi],1D1C7464h
  1D1C491F: C7 46 0C 1C 74 1C  mov         dword ptr [esi+0Ch],1D1C741Ch
            1D
  1D1C4926: C7 46 10 08 74 1C  mov         dword ptr [esi+10h],1D1C7408h
            1D
  1D1C492D: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],1D1C73E4h
            E4 73 1C 1D
  1D1C4937: 8B C6              mov         eax,esi
  1D1C4939: 5F                 pop         edi
  1D1C493A: 5E                 pop         esi
  1D1C493B: C2 10 00           ret         10h
  1D1C493E: 90                 nop
  1D1C493F: 90                 nop
  1D1C4940: 56                 push        esi
  1D1C4941: 8B F1              mov         esi,ecx
  1D1C4943: E8 18 00 00 00     call        1D1C4960
  1D1C4948: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C494D: 74 09              je          1D1C4958
  1D1C494F: 56                 push        esi
  1D1C4950: E8 81 14 00 00     call        1D1C5DD6
  1D1C4955: 83 C4 04           add         esp,4
  1D1C4958: 8B C6              mov         eax,esi
  1D1C495A: 5E                 pop         esi
  1D1C495B: C2 04 00           ret         4
  1D1C495E: 90                 nop
  1D1C495F: 90                 nop
  1D1C4960: E9 EB EF FF FF     jmp         1D1C3950
  1D1C4965: 90                 nop
  1D1C4966: 90                 nop
  1D1C4967: 90                 nop
  1D1C4968: 90                 nop
  1D1C4969: 90                 nop
  1D1C496A: 90                 nop
  1D1C496B: 90                 nop
  1D1C496C: 90                 nop
  1D1C496D: 90                 nop
  1D1C496E: 90                 nop
  1D1C496F: 90                 nop
  1D1C4970: 56                 push        esi
  1D1C4971: 8B F1              mov         esi,ecx
  1D1C4973: 57                 push        edi
  1D1C4974: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C4978: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1D1C497E: 57                 push        edi
  1D1C497F: 6A 00              push        0
  1D1C4981: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4983: FF 50 48           call        dword ptr [eax+48h]
  1D1C4986: 85 C0              test        eax,eax
  1D1C4988: 7C 08              jl          1D1C4992
  1D1C498A: 57                 push        edi
  1D1C498B: 8B CE              mov         ecx,esi
  1D1C498D: E8 EE E6 FF FF     call        1D1C3080
  1D1C4992: 5F                 pop         edi
  1D1C4993: 5E                 pop         esi
  1D1C4994: C2 04 00           ret         4
  1D1C4997: 90                 nop
  1D1C4998: 90                 nop
  1D1C4999: 90                 nop
  1D1C499A: 90                 nop
  1D1C499B: 90                 nop
  1D1C499C: 90                 nop
  1D1C499D: 90                 nop
  1D1C499E: 90                 nop
  1D1C499F: 90                 nop
  1D1C49A0: 56                 push        esi
  1D1C49A1: 8B F1              mov         esi,ecx
  1D1C49A3: 6A 00              push        0
  1D1C49A5: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1D1C49AB: 8B 01              mov         eax,dword ptr [ecx]
  1D1C49AD: FF 50 4C           call        dword ptr [eax+4Ch]
  1D1C49B0: 8B CE              mov         ecx,esi
  1D1C49B2: E8 69 F1 FF FF     call        1D1C3B20
  1D1C49B7: 5E                 pop         esi
  1D1C49B8: C3                 ret
  1D1C49B9: 90                 nop
  1D1C49BA: 90                 nop
  1D1C49BB: 90                 nop
  1D1C49BC: 90                 nop
  1D1C49BD: 90                 nop
  1D1C49BE: 90                 nop
  1D1C49BF: 90                 nop
  1D1C49C0: 56                 push        esi
  1D1C49C1: 8B F1              mov         esi,ecx
  1D1C49C3: 57                 push        edi
  1D1C49C4: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C49C8: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1D1C49CE: 57                 push        edi
  1D1C49CF: 6A 00              push        0
  1D1C49D1: 8B 01              mov         eax,dword ptr [ecx]
  1D1C49D3: FF 50 50           call        dword ptr [eax+50h]
  1D1C49D6: 85 C0              test        eax,eax
  1D1C49D8: 7C 08              jl          1D1C49E2
  1D1C49DA: 57                 push        edi
  1D1C49DB: 8B CE              mov         ecx,esi
  1D1C49DD: E8 2E FA FF FF     call        1D1C4410
  1D1C49E2: 5F                 pop         edi
  1D1C49E3: 5E                 pop         esi
  1D1C49E4: C2 04 00           ret         4
  1D1C49E7: 90                 nop
  1D1C49E8: 90                 nop
  1D1C49E9: 90                 nop
  1D1C49EA: 90                 nop
  1D1C49EB: 90                 nop
  1D1C49EC: 90                 nop
  1D1C49ED: 90                 nop
  1D1C49EE: 90                 nop
  1D1C49EF: 90                 nop
  1D1C49F0: 56                 push        esi
  1D1C49F1: 8B F1              mov         esi,ecx
  1D1C49F3: 57                 push        edi
  1D1C49F4: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C49F8: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1D1C49FE: 57                 push        edi
  1D1C49FF: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4A01: FF 50 28           call        dword ptr [eax+28h]
  1D1C4A04: 85 C0              test        eax,eax
  1D1C4A06: 75 28              jne         1D1C4A30
  1D1C4A08: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1D1C4A0E: 8B 81 90 00 00 00  mov         eax,dword ptr [ecx+00000090h]
  1D1C4A14: 85 C0              test        eax,eax
  1D1C4A16: 74 16              je          1D1C4A2E
  1D1C4A18: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1D1C4A1B: 85 D2              test        edx,edx
  1D1C4A1D: 74 0F              je          1D1C4A2E
  1D1C4A1F: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4A21: 83 C0 34           add         eax,34h
  1D1C4A24: 50                 push        eax
  1D1C4A25: 57                 push        edi
  1D1C4A26: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C4A29: 5F                 pop         edi
  1D1C4A2A: 5E                 pop         esi
  1D1C4A2B: C2 04 00           ret         4
  1D1C4A2E: 33 C0              xor         eax,eax
  1D1C4A30: 5F                 pop         edi
  1D1C4A31: 5E                 pop         esi
  1D1C4A32: C2 04 00           ret         4
  1D1C4A35: 90                 nop
  1D1C4A36: 90                 nop
  1D1C4A37: 90                 nop
  1D1C4A38: 90                 nop
  1D1C4A39: 90                 nop
  1D1C4A3A: 90                 nop
  1D1C4A3B: 90                 nop
  1D1C4A3C: 90                 nop
  1D1C4A3D: 90                 nop
  1D1C4A3E: 90                 nop
  1D1C4A3F: 90                 nop
  1D1C4A40: 56                 push        esi
  1D1C4A41: 57                 push        edi
  1D1C4A42: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C4A46: 8B F1              mov         esi,ecx
  1D1C4A48: 57                 push        edi
  1D1C4A49: E8 12 E6 FF FF     call        1D1C3060
  1D1C4A4E: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1D1C4A54: 57                 push        edi
  1D1C4A55: 6A 00              push        0
  1D1C4A57: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4A59: FF 50 44           call        dword ptr [eax+44h]
  1D1C4A5C: 5F                 pop         edi
  1D1C4A5D: 33 C0              xor         eax,eax
  1D1C4A5F: 5E                 pop         esi
  1D1C4A60: C2 04 00           ret         4
  1D1C4A63: 90                 nop
  1D1C4A64: 90                 nop
  1D1C4A65: 90                 nop
  1D1C4A66: 90                 nop
  1D1C4A67: 90                 nop
  1D1C4A68: 90                 nop
  1D1C4A69: 90                 nop
  1D1C4A6A: 90                 nop
  1D1C4A6B: 90                 nop
  1D1C4A6C: 90                 nop
  1D1C4A6D: 90                 nop
  1D1C4A6E: 90                 nop
  1D1C4A6F: 90                 nop
  1D1C4A70: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C4A76: 6A FF              push        0FFFFFFFFh
  1D1C4A78: 68 B8 62 1C 1D     push        1D1C62B8h
  1D1C4A7D: 50                 push        eax
  1D1C4A7E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4A85: 53                 push        ebx
  1D1C4A86: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C4A8A: 56                 push        esi
  1D1C4A8B: 57                 push        edi
  1D1C4A8C: 8B B3 CC 00 00 00  mov         esi,dword ptr [ebx+000000CCh]
  1D1C4A92: 83 C6 74           add         esi,74h
  1D1C4A95: 56                 push        esi
  1D1C4A96: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1D1C4A9A: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C4AA0: 8B 43 F4           mov         eax,dword ptr [ebx-0Ch]
  1D1C4AA3: 8D 4B F4           lea         ecx,[ebx-0Ch]
  1D1C4AA6: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C4AAE: FF 50 38           call        dword ptr [eax+38h]
  1D1C4AB1: 8B F8              mov         edi,eax
  1D1C4AB3: 85 FF              test        edi,edi
  1D1C4AB5: 75 0D              jne         1D1C4AC4
  1D1C4AB7: 8B 8B CC 00 00 00  mov         ecx,dword ptr [ebx+000000CCh]
  1D1C4ABD: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4ABF: FF 52 58           call        dword ptr [edx+58h]
  1D1C4AC2: 8B F8              mov         edi,eax
  1D1C4AC4: 56                 push        esi
  1D1C4AC5: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4ACB: 8B C7              mov         eax,edi
  1D1C4ACD: 5F                 pop         edi
  1D1C4ACE: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C4AD2: 5E                 pop         esi
  1D1C4AD3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4ADA: 5B                 pop         ebx
  1D1C4ADB: 83 C4 0C           add         esp,0Ch
  1D1C4ADE: C2 04 00           ret         4
  1D1C4AE1: 90                 nop
  1D1C4AE2: 90                 nop
  1D1C4AE3: 90                 nop
  1D1C4AE4: 90                 nop
  1D1C4AE5: 90                 nop
  1D1C4AE6: 90                 nop
  1D1C4AE7: 90                 nop
  1D1C4AE8: 90                 nop
  1D1C4AE9: 90                 nop
  1D1C4AEA: 90                 nop
  1D1C4AEB: 90                 nop
  1D1C4AEC: 90                 nop
  1D1C4AED: 90                 nop
  1D1C4AEE: 90                 nop
  1D1C4AEF: 90                 nop
  1D1C4AF0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C4AF6: 6A FF              push        0FFFFFFFFh
  1D1C4AF8: 68 D8 62 1C 1D     push        1D1C62D8h
  1D1C4AFD: 50                 push        eax
  1D1C4AFE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4B05: 53                 push        ebx
  1D1C4B06: 56                 push        esi
  1D1C4B07: 57                 push        edi
  1D1C4B08: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1D1C4B0C: 8B B7 CC 00 00 00  mov         esi,dword ptr [edi+000000CCh]
  1D1C4B12: 83 C6 5C           add         esi,5Ch
  1D1C4B15: 56                 push        esi
  1D1C4B16: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1D1C4B1A: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C4B20: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C4B23: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C4B2B: 85 C0              test        eax,eax
  1D1C4B2D: 74 66              je          1D1C4B95
  1D1C4B2F: 8B 87 CC 00 00 00  mov         eax,dword ptr [edi+000000CCh]
  1D1C4B35: 8B 88 90 00 00 00  mov         ecx,dword ptr [eax+00000090h]
  1D1C4B3B: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1D1C4B3E: 85 C0              test        eax,eax
  1D1C4B40: 74 53              je          1D1C4B95
  1D1C4B42: 57                 push        edi
  1D1C4B43: E8 88 F2 FF FF     call        1D1C3DD0
  1D1C4B48: 8B D8              mov         ebx,eax
  1D1C4B4A: 85 DB              test        ebx,ebx
  1D1C4B4C: 7D 1D              jge         1D1C4B6B
  1D1C4B4E: 56                 push        esi
  1D1C4B4F: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4B55: 8B C3              mov         eax,ebx
  1D1C4B57: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C4B5B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4B62: 5F                 pop         edi
  1D1C4B63: 5E                 pop         esi
  1D1C4B64: 5B                 pop         ebx
  1D1C4B65: 83 C4 0C           add         esp,0Ch
  1D1C4B68: C2 04 00           ret         4
  1D1C4B6B: 8B 8F CC 00 00 00  mov         ecx,dword ptr [edi+000000CCh]
  1D1C4B71: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4B73: FF 52 5C           call        dword ptr [edx+5Ch]
  1D1C4B76: 56                 push        esi
  1D1C4B77: 8B F8              mov         edi,eax
  1D1C4B79: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4B7F: 8B C7              mov         eax,edi
  1D1C4B81: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C4B85: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4B8C: 5F                 pop         edi
  1D1C4B8D: 5E                 pop         esi
  1D1C4B8E: 5B                 pop         ebx
  1D1C4B8F: 83 C4 0C           add         esp,0Ch
  1D1C4B92: C2 04 00           ret         4
  1D1C4B95: 56                 push        esi
  1D1C4B96: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4B9C: 5F                 pop         edi
  1D1C4B9D: 5E                 pop         esi
  1D1C4B9E: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C4BA2: B8 09 02 04 80     mov         eax,80040209h
  1D1C4BA7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4BAE: 5B                 pop         ebx
  1D1C4BAF: 83 C4 0C           add         esp,0Ch
  1D1C4BB2: C2 04 00           ret         4
  1D1C4BB5: 90                 nop
  1D1C4BB6: 90                 nop
  1D1C4BB7: 90                 nop
  1D1C4BB8: 90                 nop
  1D1C4BB9: 90                 nop
  1D1C4BBA: 90                 nop
  1D1C4BBB: 90                 nop
  1D1C4BBC: 90                 nop
  1D1C4BBD: 90                 nop
  1D1C4BBE: 90                 nop
  1D1C4BBF: 90                 nop
  1D1C4BC0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C4BC6: 6A FF              push        0FFFFFFFFh
  1D1C4BC8: 68 F8 62 1C 1D     push        1D1C62F8h
  1D1C4BCD: 50                 push        eax
  1D1C4BCE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4BD5: 53                 push        ebx
  1D1C4BD6: 56                 push        esi
  1D1C4BD7: 57                 push        edi
  1D1C4BD8: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1D1C4BDC: 8B B7 CC 00 00 00  mov         esi,dword ptr [edi+000000CCh]
  1D1C4BE2: 83 C6 5C           add         esi,5Ch
  1D1C4BE5: 56                 push        esi
  1D1C4BE6: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1D1C4BEA: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C4BF0: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1D1C4BF3: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1D1C4BFB: 85 C0              test        eax,eax
  1D1C4BFD: 74 60              je          1D1C4C5F
  1D1C4BFF: 8B 8F CC 00 00 00  mov         ecx,dword ptr [edi+000000CCh]
  1D1C4C05: 8B 81 90 00 00 00  mov         eax,dword ptr [ecx+00000090h]
  1D1C4C0B: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1D1C4C0E: 85 D2              test        edx,edx
  1D1C4C10: 74 4D              je          1D1C4C5F
  1D1C4C12: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4C14: FF 52 60           call        dword ptr [edx+60h]
  1D1C4C17: 8B D8              mov         ebx,eax
  1D1C4C19: 85 DB              test        ebx,ebx
  1D1C4C1B: 7D 1D              jge         1D1C4C3A
  1D1C4C1D: 56                 push        esi
  1D1C4C1E: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4C24: 8B C3              mov         eax,ebx
  1D1C4C26: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C4C2A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4C31: 5F                 pop         edi
  1D1C4C32: 5E                 pop         esi
  1D1C4C33: 5B                 pop         ebx
  1D1C4C34: 83 C4 0C           add         esp,0Ch
  1D1C4C37: C2 04 00           ret         4
  1D1C4C3A: 57                 push        edi
  1D1C4C3B: E8 C0 F1 FF FF     call        1D1C3E00
  1D1C4C40: 56                 push        esi
  1D1C4C41: 8B F8              mov         edi,eax
  1D1C4C43: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4C49: 8B C7              mov         eax,edi
  1D1C4C4B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C4C4F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4C56: 5F                 pop         edi
  1D1C4C57: 5E                 pop         esi
  1D1C4C58: 5B                 pop         ebx
  1D1C4C59: 83 C4 0C           add         esp,0Ch
  1D1C4C5C: C2 04 00           ret         4
  1D1C4C5F: 56                 push        esi
  1D1C4C60: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4C66: 5F                 pop         edi
  1D1C4C67: 5E                 pop         esi
  1D1C4C68: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C4C6C: B8 09 02 04 80     mov         eax,80040209h
  1D1C4C71: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4C78: 5B                 pop         ebx
  1D1C4C79: 83 C4 0C           add         esp,0Ch
  1D1C4C7C: C2 04 00           ret         4
  1D1C4C7F: 90                 nop
  1D1C4C80: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C4C86: 6A FF              push        0FFFFFFFFh
  1D1C4C88: 68 18 63 1C 1D     push        1D1C6318h
  1D1C4C8D: 50                 push        eax
  1D1C4C8E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4C95: 53                 push        ebx
  1D1C4C96: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C4C9A: 55                 push        ebp
  1D1C4C9B: 56                 push        esi
  1D1C4C9C: 57                 push        edi
  1D1C4C9D: 8B 73 40           mov         esi,dword ptr [ebx+40h]
  1D1C4CA0: 83 C6 74           add         esi,74h
  1D1C4CA3: 56                 push        esi
  1D1C4CA4: 89 74 24 24        mov         dword ptr [esp+24h],esi
  1D1C4CA8: FF 15 24 70 1C 1D  call        dword ptr ds:[1D1C7024h]    ; KERNEL32.dll!EnterCriticalSection
  1D1C4CAE: 8B 6C 24 24        mov         ebp,dword ptr [esp+24h]
  1D1C4CB2: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  1D1C4CBA: 55                 push        ebp
  1D1C4CBB: 53                 push        ebx
  1D1C4CBC: E8 9F EE FF FF     call        1D1C3B60
  1D1C4CC1: 8B F8              mov         edi,eax
  1D1C4CC3: 85 FF              test        edi,edi
  1D1C4CC5: 75 0B              jne         1D1C4CD2
  1D1C4CC7: 8B 4B 40           mov         ecx,dword ptr [ebx+40h]
  1D1C4CCA: 55                 push        ebp
  1D1C4CCB: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4CCD: FF 50 54           call        dword ptr [eax+54h]
  1D1C4CD0: 8B F8              mov         edi,eax
  1D1C4CD2: 56                 push        esi
  1D1C4CD3: FF 15 2C 70 1C 1D  call        dword ptr ds:[1D1C702Ch]    ; KERNEL32.dll!LeaveCriticalSection
  1D1C4CD9: 8B C7              mov         eax,edi
  1D1C4CDB: 5F                 pop         edi
  1D1C4CDC: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C4CE0: 5E                 pop         esi
  1D1C4CE1: 5D                 pop         ebp
  1D1C4CE2: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4CE9: 5B                 pop         ebx
  1D1C4CEA: 83 C4 0C           add         esp,0Ch
  1D1C4CED: C2 08 00           ret         8
  1D1C4CF0: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C4CF4: 53                 push        ebx
  1D1C4CF5: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C4CF9: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C4CFD: 55                 push        ebp
  1D1C4CFE: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  1D1C4D02: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C4D06: 56                 push        esi
  1D1C4D07: 8B 74 24 28        mov         esi,dword ptr [esp+28h]
  1D1C4D0B: 57                 push        edi
  1D1C4D0C: 8B 7C 24 28        mov         edi,dword ptr [esp+28h]
  1D1C4D10: 56                 push        esi
  1D1C4D11: 57                 push        edi
  1D1C4D12: 53                 push        ebx
  1D1C4D13: 55                 push        ebp
  1D1C4D14: 50                 push        eax
  1D1C4D15: 51                 push        ecx
  1D1C4D16: 52                 push        edx
  1D1C4D17: E8 54 E8 FF FF     call        1D1C3570
  1D1C4D1C: 56                 push        esi
  1D1C4D1D: 57                 push        edi
  1D1C4D1E: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C4D22: 53                 push        ebx
  1D1C4D23: 55                 push        ebp
  1D1C4D24: 8B 88 CC 00 00 00  mov         ecx,dword ptr [eax+000000CCh]
  1D1C4D2A: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1D1C4D2E: 50                 push        eax
  1D1C4D2F: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1D1C4D33: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4D35: 50                 push        eax
  1D1C4D36: FF 52 64           call        dword ptr [edx+64h]
  1D1C4D39: 5F                 pop         edi
  1D1C4D3A: 5E                 pop         esi
  1D1C4D3B: 5D                 pop         ebp
  1D1C4D3C: 5B                 pop         ebx
  1D1C4D3D: C2 1C 00           ret         1Ch
  1D1C4D40: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4D44: 56                 push        esi
  1D1C4D45: 57                 push        edi
  1D1C4D46: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1D1C4D4A: 8B F1              mov         esi,ecx
  1D1C4D4C: 50                 push        eax
  1D1C4D4D: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1D1C4D51: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C4D55: 8D 57 5C           lea         edx,[edi+5Ch]
  1D1C4D58: 51                 push        ecx
  1D1C4D59: 52                 push        edx
  1D1C4D5A: 57                 push        edi
  1D1C4D5B: 50                 push        eax
  1D1C4D5C: 8B CE              mov         ecx,esi
  1D1C4D5E: E8 4D E8 FF FF     call        1D1C35B0
  1D1C4D63: 89 BE A0 00 00 00  mov         dword ptr [esi+000000A0h],edi
  1D1C4D69: C7 86 A4 00 00 00  mov         dword ptr [esi+000000A4h],0
            00 00 00 00
  1D1C4D73: C7 06 FC 74 1C 1D  mov         dword ptr [esi],1D1C74FCh
  1D1C4D79: C7 46 0C B4 74 1C  mov         dword ptr [esi+0Ch],1D1C74B4h
            1D
  1D1C4D80: C7 46 10 A0 74 1C  mov         dword ptr [esi+10h],1D1C74A0h
            1D
  1D1C4D87: 8B C6              mov         eax,esi
  1D1C4D89: 5F                 pop         edi
  1D1C4D8A: 5E                 pop         esi
  1D1C4D8B: C2 10 00           ret         10h
  1D1C4D8E: 90                 nop
  1D1C4D8F: 90                 nop
  1D1C4D90: 56                 push        esi
  1D1C4D91: 8B F1              mov         esi,ecx
  1D1C4D93: E8 18 00 00 00     call        1D1C4DB0
  1D1C4D98: F6 44 24 08 01     test        byte ptr [esp+8],1
  1D1C4D9D: 74 09              je          1D1C4DA8
  1D1C4D9F: 56                 push        esi
  1D1C4DA0: E8 31 10 00 00     call        1D1C5DD6
  1D1C4DA5: 83 C4 04           add         esp,4
  1D1C4DA8: 8B C6              mov         eax,esi
  1D1C4DAA: 5E                 pop         esi
  1D1C4DAB: C2 04 00           ret         4
  1D1C4DAE: 90                 nop
  1D1C4DAF: 90                 nop
  1D1C4DB0: 6A FF              push        0FFFFFFFFh
  1D1C4DB2: 68 38 63 1C 1D     push        1D1C6338h
  1D1C4DB7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C4DBD: 50                 push        eax
  1D1C4DBE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C4DC5: 51                 push        ecx
  1D1C4DC6: 56                 push        esi
  1D1C4DC7: 8B F1              mov         esi,ecx
  1D1C4DC9: 89 74 24 04        mov         dword ptr [esp+4],esi
  1D1C4DCD: C7 06 FC 74 1C 1D  mov         dword ptr [esi],1D1C74FCh
  1D1C4DD3: C7 46 0C B4 74 1C  mov         dword ptr [esi+0Ch],1D1C74B4h
            1D
  1D1C4DDA: C7 46 10 A0 74 1C  mov         dword ptr [esi+10h],1D1C74A0h
            1D
  1D1C4DE1: 8B 86 A4 00 00 00  mov         eax,dword ptr [esi+000000A4h]
  1D1C4DE7: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C4DEF: 85 C0              test        eax,eax
  1D1C4DF1: 74 06              je          1D1C4DF9
  1D1C4DF3: 8B 08              mov         ecx,dword ptr [eax]
  1D1C4DF5: 50                 push        eax
  1D1C4DF6: FF 51 08           call        dword ptr [ecx+8]
  1D1C4DF9: 8B CE              mov         ecx,esi
  1D1C4DFB: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1D1C4E03: E8 88 DD FF FF     call        1D1C2B90
  1D1C4E08: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C4E0C: 5E                 pop         esi
  1D1C4E0D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C4E14: 83 C4 10           add         esp,10h
  1D1C4E17: C3                 ret
  1D1C4E18: 90                 nop
  1D1C4E19: 90                 nop
  1D1C4E1A: 90                 nop
  1D1C4E1B: 90                 nop
  1D1C4E1C: 90                 nop
  1D1C4E1D: 90                 nop
  1D1C4E1E: 90                 nop
  1D1C4E1F: 90                 nop
  1D1C4E20: 53                 push        ebx
  1D1C4E21: 55                 push        ebp
  1D1C4E22: 8B 6C 24 14        mov         ebp,dword ptr [esp+14h]
  1D1C4E26: 56                 push        esi
  1D1C4E27: 85 ED              test        ebp,ebp
  1D1C4E29: 57                 push        edi
  1D1C4E2A: 75 0C              jne         1D1C4E38
  1D1C4E2C: 5F                 pop         edi
  1D1C4E2D: 5E                 pop         esi
  1D1C4E2E: 5D                 pop         ebp
  1D1C4E2F: B8 03 40 00 80     mov         eax,80004003h
  1D1C4E34: 5B                 pop         ebx
  1D1C4E35: C2 0C 00           ret         0Ch
  1D1C4E38: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1D1C4E3C: B9 04 00 00 00     mov         ecx,4
  1D1C4E41: BF 34 73 1C 1D     mov         edi,1D1C7334h
  1D1C4E46: 8B F3              mov         esi,ebx
  1D1C4E48: 33 C0              xor         eax,eax
  1D1C4E4A: C7 45 00 00 00 00  mov         dword ptr [ebp],0
            00
  1D1C4E51: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C4E53: 74 25              je          1D1C4E7A
  1D1C4E55: B9 04 00 00 00     mov         ecx,4
  1D1C4E5A: BF 94 72 1C 1D     mov         edi,1D1C7294h
  1D1C4E5F: 8B F3              mov         esi,ebx
  1D1C4E61: 33 D2              xor         edx,edx
  1D1C4E63: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C4E65: 74 13              je          1D1C4E7A
  1D1C4E67: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C4E6B: 55                 push        ebp
  1D1C4E6C: 53                 push        ebx
  1D1C4E6D: 50                 push        eax
  1D1C4E6E: E8 8D DD FF FF     call        1D1C2C00
  1D1C4E73: 5F                 pop         edi
  1D1C4E74: 5E                 pop         esi
  1D1C4E75: 5D                 pop         ebp
  1D1C4E76: 5B                 pop         ebx
  1D1C4E77: C2 0C 00           ret         0Ch
  1D1C4E7A: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C4E7E: 8B 88 A4 00 00 00  mov         ecx,dword ptr [eax+000000A4h]
  1D1C4E84: 8D B0 A4 00 00 00  lea         esi,[eax+000000A4h]
  1D1C4E8A: 85 C9              test        ecx,ecx
  1D1C4E8C: 75 28              jne         1D1C4EB6
  1D1C4E8E: 8B 88 A0 00 00 00  mov         ecx,dword ptr [eax+000000A0h]
  1D1C4E94: 8B 89 8C 00 00 00  mov         ecx,dword ptr [ecx+0000008Ch]
  1D1C4E9A: 85 C9              test        ecx,ecx
  1D1C4E9C: 74 05              je          1D1C4EA3
  1D1C4E9E: 83 C1 0C           add         ecx,0Ch
  1D1C4EA1: EB 02              jmp         1D1C4EA5
  1D1C4EA3: 33 C9              xor         ecx,ecx
  1D1C4EA5: 8B 40 04           mov         eax,dword ptr [eax+4]
  1D1C4EA8: 56                 push        esi
  1D1C4EA9: 51                 push        ecx
  1D1C4EAA: 6A 00              push        0
  1D1C4EAC: 50                 push        eax
  1D1C4EAD: E8 8E CA FF FF     call        1D1C1940
  1D1C4EB2: 85 C0              test        eax,eax
  1D1C4EB4: 7C 09              jl          1D1C4EBF
  1D1C4EB6: 8B 36              mov         esi,dword ptr [esi]
  1D1C4EB8: 55                 push        ebp
  1D1C4EB9: 53                 push        ebx
  1D1C4EBA: 56                 push        esi
  1D1C4EBB: 8B 16              mov         edx,dword ptr [esi]
  1D1C4EBD: FF 12              call        dword ptr [edx]
  1D1C4EBF: 5F                 pop         edi
  1D1C4EC0: 5E                 pop         esi
  1D1C4EC1: 5D                 pop         ebp
  1D1C4EC2: 5B                 pop         ebx
  1D1C4EC3: C2 0C 00           ret         0Ch
  1D1C4EC6: 90                 nop
  1D1C4EC7: 90                 nop
  1D1C4EC8: 90                 nop
  1D1C4EC9: 90                 nop
  1D1C4ECA: 90                 nop
  1D1C4ECB: 90                 nop
  1D1C4ECC: 90                 nop
  1D1C4ECD: 90                 nop
  1D1C4ECE: 90                 nop
  1D1C4ECF: 90                 nop
  1D1C4ED0: 56                 push        esi
  1D1C4ED1: 57                 push        edi
  1D1C4ED2: 8B F9              mov         edi,ecx
  1D1C4ED4: 8B 8F A0 00 00 00  mov         ecx,dword ptr [edi+000000A0h]
  1D1C4EDA: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  1D1C4EE0: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1D1C4EE3: 85 D2              test        edx,edx
  1D1C4EE5: 75 0A              jne         1D1C4EF1
  1D1C4EE7: 5F                 pop         edi
  1D1C4EE8: B8 FF FF 00 80     mov         eax,8000FFFFh
  1D1C4EED: 5E                 pop         esi
  1D1C4EEE: C2 04 00           ret         4
  1D1C4EF1: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C4EF5: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4EF7: 56                 push        esi
  1D1C4EF8: 6A 01              push        1
  1D1C4EFA: FF 52 48           call        dword ptr [edx+48h]
  1D1C4EFD: 85 C0              test        eax,eax
  1D1C4EFF: 7C 08              jl          1D1C4F09
  1D1C4F01: 56                 push        esi
  1D1C4F02: 8B CF              mov         ecx,edi
  1D1C4F04: E8 07 E7 FF FF     call        1D1C3610
  1D1C4F09: 5F                 pop         edi
  1D1C4F0A: 5E                 pop         esi
  1D1C4F0B: C2 04 00           ret         4
  1D1C4F0E: 90                 nop
  1D1C4F0F: 90                 nop
  1D1C4F10: 56                 push        esi
  1D1C4F11: 8B F1              mov         esi,ecx
  1D1C4F13: 6A 01              push        1
  1D1C4F15: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  1D1C4F1B: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4F1D: FF 50 4C           call        dword ptr [eax+4Ch]
  1D1C4F20: 8B CE              mov         ecx,esi
  1D1C4F22: E8 29 E7 FF FF     call        1D1C3650
  1D1C4F27: 5E                 pop         esi
  1D1C4F28: C3                 ret
  1D1C4F29: 90                 nop
  1D1C4F2A: 90                 nop
  1D1C4F2B: 90                 nop
  1D1C4F2C: 90                 nop
  1D1C4F2D: 90                 nop
  1D1C4F2E: 90                 nop
  1D1C4F2F: 90                 nop
  1D1C4F30: 56                 push        esi
  1D1C4F31: 8B F1              mov         esi,ecx
  1D1C4F33: 57                 push        edi
  1D1C4F34: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C4F38: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  1D1C4F3E: 57                 push        edi
  1D1C4F3F: 6A 01              push        1
  1D1C4F41: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4F43: FF 50 50           call        dword ptr [eax+50h]
  1D1C4F46: 85 C0              test        eax,eax
  1D1C4F48: 7C 08              jl          1D1C4F52
  1D1C4F4A: 57                 push        edi
  1D1C4F4B: 8B CE              mov         ecx,esi
  1D1C4F4D: E8 9E E6 FF FF     call        1D1C35F0
  1D1C4F52: 5F                 pop         edi
  1D1C4F53: 5E                 pop         esi
  1D1C4F54: C2 04 00           ret         4
  1D1C4F57: 90                 nop
  1D1C4F58: 90                 nop
  1D1C4F59: 90                 nop
  1D1C4F5A: 90                 nop
  1D1C4F5B: 90                 nop
  1D1C4F5C: 90                 nop
  1D1C4F5D: 90                 nop
  1D1C4F5E: 90                 nop
  1D1C4F5F: 90                 nop
  1D1C4F60: 8B 89 A0 00 00 00  mov         ecx,dword ptr [ecx+000000A0h]
  1D1C4F66: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  1D1C4F6C: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1D1C4F6F: 85 D2              test        edx,edx
  1D1C4F71: 75 08              jne         1D1C4F7B
  1D1C4F73: B8 57 00 07 80     mov         eax,80070057h
  1D1C4F78: C2 04 00           ret         4
  1D1C4F7B: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4F7D: 56                 push        esi
  1D1C4F7E: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C4F82: 83 C0 34           add         eax,34h
  1D1C4F85: 56                 push        esi
  1D1C4F86: 50                 push        eax
  1D1C4F87: FF 52 2C           call        dword ptr [edx+2Ch]
  1D1C4F8A: 5E                 pop         esi
  1D1C4F8B: C2 04 00           ret         4
  1D1C4F8E: 90                 nop
  1D1C4F8F: 90                 nop
  1D1C4F90: 56                 push        esi
  1D1C4F91: 57                 push        edi
  1D1C4F92: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C4F96: 8B F1              mov         esi,ecx
  1D1C4F98: 57                 push        edi
  1D1C4F99: E8 C2 E0 FF FF     call        1D1C3060
  1D1C4F9E: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  1D1C4FA4: 57                 push        edi
  1D1C4FA5: 6A 01              push        1
  1D1C4FA7: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4FA9: FF 50 44           call        dword ptr [eax+44h]
  1D1C4FAC: 5F                 pop         edi
  1D1C4FAD: 33 C0              xor         eax,eax
  1D1C4FAF: 5E                 pop         esi
  1D1C4FB0: C2 04 00           ret         4
  1D1C4FB3: 90                 nop
  1D1C4FB4: 90                 nop
  1D1C4FB5: 90                 nop
  1D1C4FB6: 90                 nop
  1D1C4FB7: 90                 nop
  1D1C4FB8: 90                 nop
  1D1C4FB9: 90                 nop
  1D1C4FBA: 90                 nop
  1D1C4FBB: 90                 nop
  1D1C4FBC: 90                 nop
  1D1C4FBD: 90                 nop
  1D1C4FBE: 90                 nop
  1D1C4FBF: 90                 nop
  1D1C4FC0: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1D1C4FC4: 8B 89 A0 00 00 00  mov         ecx,dword ptr [ecx+000000A0h]
  1D1C4FCA: 52                 push        edx
  1D1C4FCB: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1D1C4FCF: 8B 01              mov         eax,dword ptr [ecx]
  1D1C4FD1: 52                 push        edx
  1D1C4FD2: FF 50 30           call        dword ptr [eax+30h]
  1D1C4FD5: C2 08 00           ret         8
  1D1C4FD8: 90                 nop
  1D1C4FD9: 90                 nop
  1D1C4FDA: 90                 nop
  1D1C4FDB: 90                 nop
  1D1C4FDC: 90                 nop
  1D1C4FDD: 90                 nop
  1D1C4FDE: 90                 nop
  1D1C4FDF: 90                 nop
  1D1C4FE0: 8B 89 A0 00 00 00  mov         ecx,dword ptr [ecx+000000A0h]
  1D1C4FE6: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  1D1C4FEC: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1D1C4FEF: 85 D2              test        edx,edx
  1D1C4FF1: 74 12              je          1D1C5005
  1D1C4FF3: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C4FF7: 8B 11              mov         edx,dword ptr [ecx]
  1D1C4FF9: 50                 push        eax
  1D1C4FFA: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C4FFE: 50                 push        eax
  1D1C4FFF: FF 52 34           call        dword ptr [edx+34h]
  1D1C5002: C2 08 00           ret         8
  1D1C5005: B8 03 01 04 00     mov         eax,40103h
  1D1C500A: C2 08 00           ret         8
  1D1C500D: 90                 nop
  1D1C500E: 90                 nop
  1D1C500F: 90                 nop
  1D1C5010: 53                 push        ebx
  1D1C5011: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  1D1C5015: 56                 push        esi
  1D1C5016: 57                 push        edi
  1D1C5017: 8B 83 90 00 00 00  mov         eax,dword ptr [ebx+00000090h]
  1D1C501D: 83 EC 18           sub         esp,18h
  1D1C5020: B9 06 00 00 00     mov         ecx,6
  1D1C5025: 8D 74 24 30        lea         esi,[esp+30h]
  1D1C5029: 8B 10              mov         edx,dword ptr [eax]
  1D1C502B: 8B FC              mov         edi,esp
  1D1C502D: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C502F: 8B C8              mov         ecx,eax
  1D1C5031: FF 52 40           call        dword ptr [edx+40h]
  1D1C5034: 83 F8 01           cmp         eax,1
  1D1C5037: 75 16              jne         1D1C504F
  1D1C5039: 8B 8B 90 00 00 00  mov         ecx,dword ptr [ebx+00000090h]
  1D1C503F: 8D 44 24 18        lea         eax,[esp+18h]
  1D1C5043: 50                 push        eax
  1D1C5044: 8B 89 8C 00 00 00  mov         ecx,dword ptr [ecx+0000008Ch]
  1D1C504A: E8 41 EE FF FF     call        1D1C3E90
  1D1C504F: 5F                 pop         edi
  1D1C5050: 5E                 pop         esi
  1D1C5051: 5B                 pop         ebx
  1D1C5052: C2 20 00           ret         20h
  1D1C5055: 90                 nop
  1D1C5056: 90                 nop
  1D1C5057: 90                 nop
  1D1C5058: 90                 nop
  1D1C5059: 90                 nop
  1D1C505A: 90                 nop
  1D1C505B: 90                 nop
  1D1C505C: 90                 nop
  1D1C505D: 90                 nop
  1D1C505E: 90                 nop
  1D1C505F: 90                 nop
  1D1C5060: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C5065: E9 66 00 00 00     jmp         1D1C50D0
  1D1C506A: CC                 int         3
  1D1C506B: CC                 int         3
  1D1C506C: CC                 int         3
  1D1C506D: CC                 int         3
  1D1C506E: CC                 int         3
  1D1C506F: CC                 int         3
  1D1C5070: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C5075: E9 46 00 00 00     jmp         1D1C50C0
  1D1C507A: CC                 int         3
  1D1C507B: CC                 int         3
  1D1C507C: CC                 int         3
  1D1C507D: CC                 int         3
  1D1C507E: CC                 int         3
  1D1C507F: CC                 int         3
  1D1C5080: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1D1C5085: E9 66 00 00 00     jmp         1D1C50F0
  1D1C508A: CC                 int         3
  1D1C508B: CC                 int         3
  1D1C508C: CC                 int         3
  1D1C508D: CC                 int         3
  1D1C508E: CC                 int         3
  1D1C508F: CC                 int         3
  1D1C5090: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1D1C5098: E9 33 00 00 00     jmp         1D1C50D0
  1D1C509D: CC                 int         3
  1D1C509E: CC                 int         3
  1D1C509F: CC                 int         3
  1D1C50A0: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1D1C50A8: E9 13 00 00 00     jmp         1D1C50C0
  1D1C50AD: CC                 int         3
  1D1C50AE: CC                 int         3
  1D1C50AF: CC                 int         3
  1D1C50B0: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1D1C50B8: E9 33 00 00 00     jmp         1D1C50F0
  1D1C50BD: CC                 int         3
  1D1C50BE: CC                 int         3
  1D1C50BF: CC                 int         3
  1D1C50C0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C50C4: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C50C7: 50                 push        eax
  1D1C50C8: 8B 08              mov         ecx,dword ptr [eax]
  1D1C50CA: FF 51 04           call        dword ptr [ecx+4]
  1D1C50CD: C2 04 00           ret         4
  1D1C50D0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C50D4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C50D8: 52                 push        edx
  1D1C50D9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C50DD: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C50E0: 52                 push        edx
  1D1C50E1: 50                 push        eax
  1D1C50E2: 8B 08              mov         ecx,dword ptr [eax]
  1D1C50E4: FF 11              call        dword ptr [ecx]
  1D1C50E6: C2 0C 00           ret         0Ch
  1D1C50E9: 90                 nop
  1D1C50EA: 90                 nop
  1D1C50EB: 90                 nop
  1D1C50EC: 90                 nop
  1D1C50ED: 90                 nop
  1D1C50EE: 90                 nop
  1D1C50EF: 90                 nop
  1D1C50F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C50F4: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1D1C50F7: 50                 push        eax
  1D1C50F8: 8B 08              mov         ecx,dword ptr [eax]
  1D1C50FA: FF 51 08           call        dword ptr [ecx+8]
  1D1C50FD: C2 04 00           ret         4
  1D1C5100: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5104: 50                 push        eax
  1D1C5105: 68 48 80 1C 1D     push        1D1C8048h
  1D1C510A: E8 31 0A 00 00     call        1D1C5B40
  1D1C510F: C2 08 00           ret         8
  1D1C5112: 90                 nop
  1D1C5113: 90                 nop
  1D1C5114: 90                 nop
  1D1C5115: 90                 nop
  1D1C5116: 90                 nop
  1D1C5117: 90                 nop
  1D1C5118: 90                 nop
  1D1C5119: 90                 nop
  1D1C511A: 90                 nop
  1D1C511B: 90                 nop
  1D1C511C: 90                 nop
  1D1C511D: 90                 nop
  1D1C511E: 90                 nop
  1D1C511F: 90                 nop
  1D1C5120: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5124: 50                 push        eax
  1D1C5125: 68 40 80 1C 1D     push        1D1C8040h    ; L"Out"
  1D1C512A: E8 11 0A 00 00     call        1D1C5B40
  1D1C512F: C2 08 00           ret         8
  1D1C5132: 90                 nop
  1D1C5133: 90                 nop
  1D1C5134: 90                 nop
  1D1C5135: 90                 nop
  1D1C5136: 90                 nop
  1D1C5137: 90                 nop
  1D1C5138: 90                 nop
  1D1C5139: 90                 nop
  1D1C513A: 90                 nop
  1D1C513B: 90                 nop
  1D1C513C: 90                 nop
  1D1C513D: 90                 nop
  1D1C513E: 90                 nop
  1D1C513F: 90                 nop
  1D1C5140: 56                 push        esi
  1D1C5141: 8B F1              mov         esi,ecx
  1D1C5143: 68 44 81 1C 1D     push        1D1C8144h
  1D1C5148: FF 15 34 70 1C 1D  call        dword ptr ds:[1D1C7034h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C514E: 8B C6              mov         eax,esi
  1D1C5150: 5E                 pop         esi
  1D1C5151: C2 04 00           ret         4
  1D1C5154: 90                 nop
  1D1C5155: 90                 nop
  1D1C5156: 90                 nop
  1D1C5157: 90                 nop
  1D1C5158: 90                 nop
  1D1C5159: 90                 nop
  1D1C515A: 90                 nop
  1D1C515B: 90                 nop
  1D1C515C: 90                 nop
  1D1C515D: 90                 nop
  1D1C515E: 90                 nop
  1D1C515F: 90                 nop
  1D1C5160: 68 44 81 1C 1D     push        1D1C8144h
  1D1C5165: FF 15 38 70 1C 1D  call        dword ptr ds:[1D1C7038h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C516B: 85 C0              test        eax,eax
  1D1C516D: 75 1A              jne         1D1C5189
  1D1C516F: A1 40 81 1C 1D     mov         eax,dword ptr ds:[1D1C8140h]
  1D1C5174: 85 C0              test        eax,eax
  1D1C5176: 74 11              je          1D1C5189
  1D1C5178: 50                 push        eax
  1D1C5179: FF 15 40 70 1C 1D  call        dword ptr ds:[1D1C7040h]    ; KERNEL32.dll!FreeLibrary
  1D1C517F: C7 05 40 81 1C 1D  mov         dword ptr ds:[1D1C8140h],0
            00 00 00 00
  1D1C5189: C3                 ret
  1D1C518A: 90                 nop
  1D1C518B: 90                 nop
  1D1C518C: 90                 nop
  1D1C518D: 90                 nop
  1D1C518E: 90                 nop
  1D1C518F: 90                 nop
  1D1C5190: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C5194: 56                 push        esi
  1D1C5195: 8B F1              mov         esi,ecx
  1D1C5197: 57                 push        edi
  1D1C5198: 50                 push        eax
  1D1C5199: 8D 7E 04           lea         edi,[esi+4]
  1D1C519C: C7 06 68 75 1C 1D  mov         dword ptr [esi],1D1C7568h
  1D1C51A2: 8B CF              mov         ecx,edi
  1D1C51A4: E8 97 FF FF FF     call        1D1C5140
  1D1C51A9: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C51AD: 85 C0              test        eax,eax
  1D1C51AF: 75 02              jne         1D1C51B3
  1D1C51B1: 8B C6              mov         eax,esi
  1D1C51B3: 89 07              mov         dword ptr [edi],eax
  1D1C51B5: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  1D1C51BC: 8B C6              mov         eax,esi
  1D1C51BE: 5F                 pop         edi
  1D1C51BF: 5E                 pop         esi
  1D1C51C0: C2 08 00           ret         8
  1D1C51C3: 90                 nop
  1D1C51C4: 90                 nop
  1D1C51C5: 90                 nop
  1D1C51C6: 90                 nop
  1D1C51C7: 90                 nop
  1D1C51C8: 90                 nop
  1D1C51C9: 90                 nop
  1D1C51CA: 90                 nop
  1D1C51CB: 90                 nop
  1D1C51CC: 90                 nop
  1D1C51CD: 90                 nop
  1D1C51CE: 90                 nop
  1D1C51CF: 90                 nop
  1D1C51D0: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C51D4: 85 C0              test        eax,eax
  1D1C51D6: 75 08              jne         1D1C51E0
  1D1C51D8: B8 03 40 00 80     mov         eax,80004003h
  1D1C51DD: C2 0C 00           ret         0Ch
  1D1C51E0: 56                 push        esi
  1D1C51E1: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1D1C51E5: 57                 push        edi
  1D1C51E6: B9 04 00 00 00     mov         ecx,4
  1D1C51EB: BF 98 75 1C 1D     mov         edi,1D1C7598h
  1D1C51F0: 33 D2              xor         edx,edx
  1D1C51F2: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C51F4: 5F                 pop         edi
  1D1C51F5: 5E                 pop         esi
  1D1C51F6: 75 10              jne         1D1C5208
  1D1C51F8: 50                 push        eax
  1D1C51F9: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C51FD: 50                 push        eax
  1D1C51FE: E8 7D 00 00 00     call        1D1C5280
  1D1C5203: 33 C0              xor         eax,eax
  1D1C5205: C2 0C 00           ret         0Ch
  1D1C5208: C7 00 00 00 00 00  mov         dword ptr [eax],0
  1D1C520E: B8 02 40 00 80     mov         eax,80004002h
  1D1C5213: C2 0C 00           ret         0Ch
  1D1C5216: 90                 nop
  1D1C5217: 90                 nop
  1D1C5218: 90                 nop
  1D1C5219: 90                 nop
  1D1C521A: 90                 nop
  1D1C521B: 90                 nop
  1D1C521C: 90                 nop
  1D1C521D: 90                 nop
  1D1C521E: 90                 nop
  1D1C521F: 90                 nop
  1D1C5220: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C5224: 56                 push        esi
  1D1C5225: 8D 70 08           lea         esi,[eax+8]
  1D1C5228: 56                 push        esi
  1D1C5229: FF 15 34 70 1C 1D  call        dword ptr ds:[1D1C7034h]    ; KERNEL32.dll!InterlockedIncrement
  1D1C522F: 8B 06              mov         eax,dword ptr [esi]
  1D1C5231: 83 F8 01           cmp         eax,1
  1D1C5234: 5E                 pop         esi
  1D1C5235: 77 05              ja          1D1C523C
  1D1C5237: B8 01 00 00 00     mov         eax,1
  1D1C523C: C2 04 00           ret         4
  1D1C523F: 90                 nop
  1D1C5240: 56                 push        esi
  1D1C5241: 57                 push        edi
  1D1C5242: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C5246: 8D 77 08           lea         esi,[edi+8]
  1D1C5249: 56                 push        esi
  1D1C524A: FF 15 38 70 1C 1D  call        dword ptr ds:[1D1C7038h]    ; KERNEL32.dll!InterlockedDecrement
  1D1C5250: 85 C0              test        eax,eax
  1D1C5252: 75 19              jne         1D1C526D
  1D1C5254: 8B 06              mov         eax,dword ptr [esi]
  1D1C5256: 40                 inc         eax
  1D1C5257: 89 06              mov         dword ptr [esi],eax
  1D1C5259: 85 FF              test        edi,edi
  1D1C525B: 74 09              je          1D1C5266
  1D1C525D: 8B 17              mov         edx,dword ptr [edi]
  1D1C525F: 6A 01              push        1
  1D1C5261: 8B CF              mov         ecx,edi
  1D1C5263: FF 52 0C           call        dword ptr [edx+0Ch]
  1D1C5266: 5F                 pop         edi
  1D1C5267: 33 C0              xor         eax,eax
  1D1C5269: 5E                 pop         esi
  1D1C526A: C2 04 00           ret         4
  1D1C526D: 8B 36              mov         esi,dword ptr [esi]
  1D1C526F: 83 FE 01           cmp         esi,1
  1D1C5272: 8B C6              mov         eax,esi
  1D1C5274: 77 05              ja          1D1C527B
  1D1C5276: B8 01 00 00 00     mov         eax,1
  1D1C527B: 5F                 pop         edi
  1D1C527C: 5E                 pop         esi
  1D1C527D: C2 04 00           ret         4
  1D1C5280: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C5284: 85 C9              test        ecx,ecx
  1D1C5286: 75 08              jne         1D1C5290
  1D1C5288: B8 03 40 00 80     mov         eax,80004003h
  1D1C528D: C2 08 00           ret         8
  1D1C5290: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C5294: 89 01              mov         dword ptr [ecx],eax
  1D1C5296: 50                 push        eax
  1D1C5297: 8B 08              mov         ecx,dword ptr [eax]
  1D1C5299: FF 51 04           call        dword ptr [ecx+4]
  1D1C529C: 33 C0              xor         eax,eax
  1D1C529E: C2 08 00           ret         8
  1D1C52A1: 90                 nop
  1D1C52A2: 90                 nop
  1D1C52A3: 90                 nop
  1D1C52A4: 90                 nop
  1D1C52A5: 90                 nop
  1D1C52A6: 90                 nop
  1D1C52A7: 90                 nop
  1D1C52A8: 90                 nop
  1D1C52A9: 90                 nop
  1D1C52AA: 90                 nop
  1D1C52AB: 90                 nop
  1D1C52AC: 90                 nop
  1D1C52AD: 90                 nop
  1D1C52AE: 90                 nop
  1D1C52AF: 90                 nop
  1D1C52B0: 51                 push        ecx
  1D1C52B1: E8 1A 02 00 00     call        1D1C54D0
  1D1C52B6: C3                 ret
  1D1C52B7: 90                 nop
  1D1C52B8: 90                 nop
  1D1C52B9: 90                 nop
  1D1C52BA: 90                 nop
  1D1C52BB: 90                 nop
  1D1C52BC: 90                 nop
  1D1C52BD: 90                 nop
  1D1C52BE: 90                 nop
  1D1C52BF: 90                 nop
  1D1C52C0: 56                 push        esi
  1D1C52C1: 8B F1              mov         esi,ecx
  1D1C52C3: E8 58 00 00 00     call        1D1C5320
  1D1C52C8: 8B C6              mov         eax,esi
  1D1C52CA: 5E                 pop         esi
  1D1C52CB: C3                 ret
  1D1C52CC: 90                 nop
  1D1C52CD: 90                 nop
  1D1C52CE: 90                 nop
  1D1C52CF: 90                 nop
  1D1C52D0: 56                 push        esi
  1D1C52D1: 57                 push        edi
  1D1C52D2: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C52D6: 8B F1              mov         esi,ecx
  1D1C52D8: 3B FE              cmp         edi,esi
  1D1C52DA: 74 0D              je          1D1C52E9
  1D1C52DC: 56                 push        esi
  1D1C52DD: E8 EE 01 00 00     call        1D1C54D0
  1D1C52E2: 57                 push        edi
  1D1C52E3: 56                 push        esi
  1D1C52E4: E8 87 01 00 00     call        1D1C5470
  1D1C52E9: 8B C6              mov         eax,esi
  1D1C52EB: 5F                 pop         edi
  1D1C52EC: 5E                 pop         esi
  1D1C52ED: C2 04 00           ret         4
  1D1C52F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C52F4: 56                 push        esi
  1D1C52F5: 8B F1              mov         esi,ecx
  1D1C52F7: 50                 push        eax
  1D1C52F8: E8 D3 FF FF FF     call        1D1C52D0
  1D1C52FD: 8B C6              mov         eax,esi
  1D1C52FF: 5E                 pop         esi
  1D1C5300: C2 04 00           ret         4
  1D1C5303: 90                 nop
  1D1C5304: 90                 nop
  1D1C5305: 90                 nop
  1D1C5306: 90                 nop
  1D1C5307: 90                 nop
  1D1C5308: 90                 nop
  1D1C5309: 90                 nop
  1D1C530A: 90                 nop
  1D1C530B: 90                 nop
  1D1C530C: 90                 nop
  1D1C530D: 90                 nop
  1D1C530E: 90                 nop
  1D1C530F: 90                 nop
  1D1C5310: 8B 41 20           mov         eax,dword ptr [ecx+20h]
  1D1C5313: 85 C0              test        eax,eax
  1D1C5315: 74 04              je          1D1C531B
  1D1C5317: 8B 41 28           mov         eax,dword ptr [ecx+28h]
  1D1C531A: C3                 ret
  1D1C531B: 33 C0              xor         eax,eax
  1D1C531D: C3                 ret
  1D1C531E: 90                 nop
  1D1C531F: 90                 nop
  1D1C5320: 8B D1              mov         edx,ecx
  1D1C5322: 57                 push        edi
  1D1C5323: B9 12 00 00 00     mov         ecx,12h
  1D1C5328: 33 C0              xor         eax,eax
  1D1C532A: 8B FA              mov         edi,edx
  1D1C532C: F3 AB              rep stos    dword ptr es:[edi]
  1D1C532E: B8 01 00 00 00     mov         eax,1
  1D1C5333: 5F                 pop         edi
  1D1C5334: 89 42 28           mov         dword ptr [edx+28h],eax
  1D1C5337: 89 42 20           mov         dword ptr [edx+20h],eax
  1D1C533A: C3                 ret
  1D1C533B: 90                 nop
  1D1C533C: 90                 nop
  1D1C533D: 90                 nop
  1D1C533E: 90                 nop
  1D1C533F: 90                 nop
  1D1C5340: 56                 push        esi
  1D1C5341: 8B C1              mov         eax,ecx
  1D1C5343: 57                 push        edi
  1D1C5344: B9 04 00 00 00     mov         ecx,4
  1D1C5349: BF 78 75 1C 1D     mov         edi,1D1C7578h
  1D1C534E: 8B F0              mov         esi,eax
  1D1C5350: 33 D2              xor         edx,edx
  1D1C5352: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C5354: 74 16              je          1D1C536C
  1D1C5356: 8D 70 2C           lea         esi,[eax+2Ch]
  1D1C5359: B9 04 00 00 00     mov         ecx,4
  1D1C535E: BF 78 75 1C 1D     mov         edi,1D1C7578h
  1D1C5363: 33 C0              xor         eax,eax
  1D1C5365: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C5367: 74 03              je          1D1C536C
  1D1C5369: 5F                 pop         edi
  1D1C536A: 5E                 pop         esi
  1D1C536B: C3                 ret
  1D1C536C: 5F                 pop         edi
  1D1C536D: B8 01 00 00 00     mov         eax,1
  1D1C5372: 5E                 pop         esi
  1D1C5373: C3                 ret
  1D1C5374: 90                 nop
  1D1C5375: 90                 nop
  1D1C5376: 90                 nop
  1D1C5377: 90                 nop
  1D1C5378: 90                 nop
  1D1C5379: 90                 nop
  1D1C537A: 90                 nop
  1D1C537B: 90                 nop
  1D1C537C: 90                 nop
  1D1C537D: 90                 nop
  1D1C537E: 90                 nop
  1D1C537F: 90                 nop
  1D1C5380: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C5384: 53                 push        ebx
  1D1C5385: 55                 push        ebp
  1D1C5386: 56                 push        esi
  1D1C5387: 8B D1              mov         edx,ecx
  1D1C5389: 57                 push        edi
  1D1C538A: B9 04 00 00 00     mov         ecx,4
  1D1C538F: BF 78 75 1C 1D     mov         edi,1D1C7578h
  1D1C5394: 8B F0              mov         esi,eax
  1D1C5396: 33 DB              xor         ebx,ebx
  1D1C5398: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C539A: 74 18              je          1D1C53B4
  1D1C539C: B9 04 00 00 00     mov         ecx,4
  1D1C53A1: 8B F8              mov         edi,eax
  1D1C53A3: 8B F2              mov         esi,edx
  1D1C53A5: 33 DB              xor         ebx,ebx
  1D1C53A7: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C53A9: 74 09              je          1D1C53B4
  1D1C53AB: 5F                 pop         edi
  1D1C53AC: 5E                 pop         esi
  1D1C53AD: 5D                 pop         ebp
  1D1C53AE: 33 C0              xor         eax,eax
  1D1C53B0: 5B                 pop         ebx
  1D1C53B1: C2 04 00           ret         4
  1D1C53B4: 8D 58 10           lea         ebx,[eax+10h]
  1D1C53B7: B9 04 00 00 00     mov         ecx,4
  1D1C53BC: BF 78 75 1C 1D     mov         edi,1D1C7578h
  1D1C53C1: 8B F3              mov         esi,ebx
  1D1C53C3: 33 ED              xor         ebp,ebp
  1D1C53C5: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C53C7: 74 19              je          1D1C53E2
  1D1C53C9: 8B FB              mov         edi,ebx
  1D1C53CB: B9 04 00 00 00     mov         ecx,4
  1D1C53D0: 8D 72 10           lea         esi,[edx+10h]
  1D1C53D3: 33 DB              xor         ebx,ebx
  1D1C53D5: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C53D7: 74 09              je          1D1C53E2
  1D1C53D9: 5F                 pop         edi
  1D1C53DA: 5E                 pop         esi
  1D1C53DB: 5D                 pop         ebp
  1D1C53DC: 33 C0              xor         eax,eax
  1D1C53DE: 5B                 pop         ebx
  1D1C53DF: C2 04 00           ret         4
  1D1C53E2: 8D 58 2C           lea         ebx,[eax+2Ch]
  1D1C53E5: B9 04 00 00 00     mov         ecx,4
  1D1C53EA: BF 78 75 1C 1D     mov         edi,1D1C7578h
  1D1C53EF: 8B F3              mov         esi,ebx
  1D1C53F1: 33 ED              xor         ebp,ebp
  1D1C53F3: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C53F5: 74 43              je          1D1C543A
  1D1C53F7: 8B FB              mov         edi,ebx
  1D1C53F9: B9 04 00 00 00     mov         ecx,4
  1D1C53FE: 8D 72 2C           lea         esi,[edx+2Ch]
  1D1C5401: 33 DB              xor         ebx,ebx
  1D1C5403: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1D1C5405: 74 09              je          1D1C5410
  1D1C5407: 5F                 pop         edi
  1D1C5408: 5E                 pop         esi
  1D1C5409: 5D                 pop         ebp
  1D1C540A: 33 C0              xor         eax,eax
  1D1C540C: 5B                 pop         ebx
  1D1C540D: C2 04 00           ret         4
  1D1C5410: 8B 4A 40           mov         ecx,dword ptr [edx+40h]
  1D1C5413: 8B 70 40           mov         esi,dword ptr [eax+40h]
  1D1C5416: 3B CE              cmp         ecx,esi
  1D1C5418: 74 09              je          1D1C5423
  1D1C541A: 5F                 pop         edi
  1D1C541B: 5E                 pop         esi
  1D1C541C: 5D                 pop         ebp
  1D1C541D: 33 C0              xor         eax,eax
  1D1C541F: 5B                 pop         ebx
  1D1C5420: C2 04 00           ret         4
  1D1C5423: 85 C9              test        ecx,ecx
  1D1C5425: 74 13              je          1D1C543A
  1D1C5427: 8B 78 44           mov         edi,dword ptr [eax+44h]
  1D1C542A: 8B 72 44           mov         esi,dword ptr [edx+44h]
  1D1C542D: 33 C0              xor         eax,eax
  1D1C542F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  1D1C5431: 74 07              je          1D1C543A
  1D1C5433: 5F                 pop         edi
  1D1C5434: 5E                 pop         esi
  1D1C5435: 5D                 pop         ebp
  1D1C5436: 5B                 pop         ebx
  1D1C5437: C2 04 00           ret         4
  1D1C543A: 5F                 pop         edi
  1D1C543B: 5E                 pop         esi
  1D1C543C: 5D                 pop         ebp
  1D1C543D: B8 01 00 00 00     mov         eax,1
  1D1C5442: 5B                 pop         ebx
  1D1C5443: C2 04 00           ret         4
  1D1C5446: 90                 nop
  1D1C5447: 90                 nop
  1D1C5448: 90                 nop
  1D1C5449: 90                 nop
  1D1C544A: 90                 nop
  1D1C544B: 90                 nop
  1D1C544C: 90                 nop
  1D1C544D: 90                 nop
  1D1C544E: 90                 nop
  1D1C544F: 90                 nop
  1D1C5450: 56                 push        esi
  1D1C5451: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C5455: 85 F6              test        esi,esi
  1D1C5457: 74 0D              je          1D1C5466
  1D1C5459: 56                 push        esi
  1D1C545A: E8 71 00 00 00     call        1D1C54D0
  1D1C545F: 56                 push        esi
  1D1C5460: FF 15 88 70 1C 1D  call        dword ptr ds:[1D1C7088h]    ; ole32.dll!CoTaskMemFree
  1D1C5466: 5E                 pop         esi
  1D1C5467: C2 04 00           ret         4
  1D1C546A: 90                 nop
  1D1C546B: 90                 nop
  1D1C546C: 90                 nop
  1D1C546D: 90                 nop
  1D1C546E: 90                 nop
  1D1C546F: 90                 nop
  1D1C5470: 53                 push        ebx
  1D1C5471: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  1D1C5475: 55                 push        ebp
  1D1C5476: 8B 6C 24 10        mov         ebp,dword ptr [esp+10h]
  1D1C547A: 56                 push        esi
  1D1C547B: 57                 push        edi
  1D1C547C: B9 12 00 00 00     mov         ecx,12h
  1D1C5481: 8B F5              mov         esi,ebp
  1D1C5483: 8B FB              mov         edi,ebx
  1D1C5485: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C5487: 8B 45 40           mov         eax,dword ptr [ebp+40h]
  1D1C548A: 85 C0              test        eax,eax
  1D1C548C: 74 29              je          1D1C54B7
  1D1C548E: 50                 push        eax
  1D1C548F: FF 15 74 70 1C 1D  call        dword ptr ds:[1D1C7074h]    ; ole32.dll!CoTaskMemAlloc
  1D1C5495: 85 C0              test        eax,eax
  1D1C5497: 89 43 44           mov         dword ptr [ebx+44h],eax
  1D1C549A: 75 05              jne         1D1C54A1
  1D1C549C: 89 43 40           mov         dword ptr [ebx+40h],eax
  1D1C549F: EB 16              jmp         1D1C54B7
  1D1C54A1: 8B 4B 40           mov         ecx,dword ptr [ebx+40h]
  1D1C54A4: 8B 75 44           mov         esi,dword ptr [ebp+44h]
  1D1C54A7: 8B F8              mov         edi,eax
  1D1C54A9: 8B C1              mov         eax,ecx
  1D1C54AB: C1 E9 02           shr         ecx,2
  1D1C54AE: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C54B0: 8B C8              mov         ecx,eax
  1D1C54B2: 83 E1 03           and         ecx,3
  1D1C54B5: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C54B7: 8B 5B 3C           mov         ebx,dword ptr [ebx+3Ch]
  1D1C54BA: 85 DB              test        ebx,ebx
  1D1C54BC: 74 06              je          1D1C54C4
  1D1C54BE: 8B 0B              mov         ecx,dword ptr [ebx]
  1D1C54C0: 53                 push        ebx
  1D1C54C1: FF 51 04           call        dword ptr [ecx+4]
  1D1C54C4: 5F                 pop         edi
  1D1C54C5: 5E                 pop         esi
  1D1C54C6: 5D                 pop         ebp
  1D1C54C7: 5B                 pop         ebx
  1D1C54C8: C2 08 00           ret         8
  1D1C54CB: 90                 nop
  1D1C54CC: 90                 nop
  1D1C54CD: 90                 nop
  1D1C54CE: 90                 nop
  1D1C54CF: 90                 nop
  1D1C54D0: 56                 push        esi
  1D1C54D1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C54D5: 8B 46 40           mov         eax,dword ptr [esi+40h]
  1D1C54D8: 85 C0              test        eax,eax
  1D1C54DA: 74 18              je          1D1C54F4
  1D1C54DC: 8B 46 44           mov         eax,dword ptr [esi+44h]
  1D1C54DF: 50                 push        eax
  1D1C54E0: FF 15 88 70 1C 1D  call        dword ptr ds:[1D1C7088h]    ; ole32.dll!CoTaskMemFree
  1D1C54E6: C7 46 40 00 00 00  mov         dword ptr [esi+40h],0
            00
  1D1C54ED: C7 46 44 00 00 00  mov         dword ptr [esi+44h],0
            00
  1D1C54F4: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  1D1C54F7: 85 C0              test        eax,eax
  1D1C54F9: 74 0D              je          1D1C5508
  1D1C54FB: 8B 08              mov         ecx,dword ptr [eax]
  1D1C54FD: 50                 push        eax
  1D1C54FE: FF 51 08           call        dword ptr [ecx+8]
  1D1C5501: C7 46 3C 00 00 00  mov         dword ptr [esi+3Ch],0
            00
  1D1C5508: 5E                 pop         esi
  1D1C5509: C2 04 00           ret         4
  1D1C550C: 90                 nop
  1D1C550D: 90                 nop
  1D1C550E: 90                 nop
  1D1C550F: 90                 nop
  1D1C5510: 81 EC 14 01 00 00  sub         esp,114h
  1D1C5516: 53                 push        ebx
  1D1C5517: 8B 9C 24 20 01 00  mov         ebx,dword ptr [esp+00000120h]
            00
  1D1C551E: 53                 push        ebx
  1D1C551F: FF 15 44 70 1C 1D  call        dword ptr ds:[1D1C7044h]    ; KERNEL32.dll!lstrlenA
  1D1C5525: 85 C0              test        eax,eax
  1D1C5527: 75 0F              jne         1D1C5538
  1D1C5529: B8 05 40 00 80     mov         eax,80004005h
  1D1C552E: 5B                 pop         ebx
  1D1C552F: 81 C4 14 01 00 00  add         esp,114h
  1D1C5535: C2 08 00           ret         8
  1D1C5538: 8D 44 24 04        lea         eax,[esp+4]
  1D1C553C: 55                 push        ebp
  1D1C553D: 8B AC 24 20 01 00  mov         ebp,dword ptr [esp+00000120h]
            00
  1D1C5544: 50                 push        eax
  1D1C5545: 68 00 00 00 02     push        2000000h
  1D1C554A: 6A 00              push        0
  1D1C554C: 53                 push        ebx
  1D1C554D: 55                 push        ebp
  1D1C554E: FF 15 00 70 1C 1D  call        dword ptr ds:[1D1C7000h]    ; ADVAPI32.dll!RegOpenKeyExA
  1D1C5554: 85 C0              test        eax,eax
  1D1C5556: 75 7B              jne         1D1C55D3
  1D1C5558: 8D 4C 24 10        lea         ecx,[esp+10h]
  1D1C555C: 56                 push        esi
  1D1C555D: 51                 push        ecx
  1D1C555E: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C5562: 8B 35 14 70 1C 1D  mov         esi,dword ptr ds:[1D1C7014h]    ; ADVAPI32.dll!RegEnumKeyExA
  1D1C5568: 50                 push        eax
  1D1C5569: 50                 push        eax
  1D1C556A: 50                 push        eax
  1D1C556B: 8D 54 24 20        lea         edx,[esp+20h]
  1D1C556F: 8D 44 24 2C        lea         eax,[esp+2Ch]
  1D1C5573: 52                 push        edx
  1D1C5574: 50                 push        eax
  1D1C5575: 6A 00              push        0
  1D1C5577: 51                 push        ecx
  1D1C5578: C7 44 24 30 04 01  mov         dword ptr [esp+30h],104h
            00 00
  1D1C5580: FF D6              call        esi
  1D1C5582: 85 C0              test        eax,eax
  1D1C5584: 75 39              jne         1D1C55BF
  1D1C5586: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C558A: 8D 54 24 1C        lea         edx,[esp+1Ch]
  1D1C558E: 52                 push        edx
  1D1C558F: 50                 push        eax
  1D1C5590: E8 7B FF FF FF     call        1D1C5510
  1D1C5595: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C5599: 8D 54 24 10        lea         edx,[esp+10h]
  1D1C559D: 51                 push        ecx
  1D1C559E: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C55A2: 6A 00              push        0
  1D1C55A4: 6A 00              push        0
  1D1C55A6: 6A 00              push        0
  1D1C55A8: 8D 44 24 2C        lea         eax,[esp+2Ch]
  1D1C55AC: 52                 push        edx
  1D1C55AD: 50                 push        eax
  1D1C55AE: 6A 00              push        0
  1D1C55B0: 51                 push        ecx
  1D1C55B1: C7 44 24 30 04 01  mov         dword ptr [esp+30h],104h
            00 00
  1D1C55B9: FF D6              call        esi
  1D1C55BB: 85 C0              test        eax,eax
  1D1C55BD: 74 C7              je          1D1C5586
  1D1C55BF: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C55C3: 52                 push        edx
  1D1C55C4: FF 15 18 70 1C 1D  call        dword ptr ds:[1D1C7018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C55CA: 53                 push        ebx
  1D1C55CB: 55                 push        ebp
  1D1C55CC: FF 15 10 70 1C 1D  call        dword ptr ds:[1D1C7010h]    ; ADVAPI32.dll!RegDeleteKeyA
  1D1C55D2: 5E                 pop         esi
  1D1C55D3: 5D                 pop         ebp
  1D1C55D4: 33 C0              xor         eax,eax
  1D1C55D6: 5B                 pop         ebx
  1D1C55D7: 81 C4 14 01 00 00  add         esp,114h
  1D1C55DD: C2 08 00           ret         8
  1D1C55E0: 81 EC 5C 01 00 00  sub         esp,15Ch
  1D1C55E6: 8D 84 24 0C 01 00  lea         eax,[esp+0000010Ch]
            00
  1D1C55ED: 8D 8C 24 60 01 00  lea         ecx,[esp+00000160h]
            00
  1D1C55F4: 53                 push        ebx
  1D1C55F5: 55                 push        ebp
  1D1C55F6: 56                 push        esi
  1D1C55F7: 57                 push        edi
  1D1C55F8: 6A 27              push        27h
  1D1C55FA: 50                 push        eax
  1D1C55FB: 51                 push        ecx
  1D1C55FC: FF 15 8C 70 1C 1D  call        dword ptr ds:[1D1C708Ch]    ; ole32.dll!StringFromGUID2
  1D1C5602: 8B 35 6C 70 1C 1D  mov         esi,dword ptr ds:[1D1C706Ch]    ; USER32.dll!wsprintfA
  1D1C5608: 8D 94 24 1C 01 00  lea         edx,[esp+0000011Ch]
            00
  1D1C560F: 52                 push        edx
  1D1C5610: 8D 44 24 1C        lea         eax,[esp+1Ch]
  1D1C5614: 68 64 80 1C 1D     push        1D1C8064h    ; "CLSID\%ls"
  1D1C5619: 50                 push        eax
  1D1C561A: FF D6              call        esi
  1D1C561C: 8B 1D 04 70 1C 1D  mov         ebx,dword ptr ds:[1D1C7004h]    ; ADVAPI32.dll!RegCreateKeyA
  1D1C5622: 83 C4 0C           add         esp,0Ch
  1D1C5625: 8D 4C 24 10        lea         ecx,[esp+10h]
  1D1C5629: 8D 54 24 18        lea         edx,[esp+18h]
  1D1C562D: 51                 push        ecx
  1D1C562E: 52                 push        edx
  1D1C562F: 68 00 00 00 80     push        80000000h
  1D1C5634: FF D3              call        ebx
  1D1C5636: 85 C0              test        eax,eax
  1D1C5638: 75 73              jne         1D1C56AD
  1D1C563A: 8B 84 24 80 01 00  mov         eax,dword ptr [esp+00000180h]
            00
  1D1C5641: 8D 4C 24 18        lea         ecx,[esp+18h]
  1D1C5645: 50                 push        eax
  1D1C5646: 68 60 80 1C 1D     push        1D1C8060h    ; "%ls"
  1D1C564B: 51                 push        ecx
  1D1C564C: FF D6              call        esi
  1D1C564E: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C5652: 8B 2D 08 70 1C 1D  mov         ebp,dword ptr ds:[1D1C7008h]    ; ADVAPI32.dll!RegSetValueA
  1D1C5658: 83 C4 0C           add         esp,0Ch
  1D1C565B: 8D 54 24 18        lea         edx,[esp+18h]
  1D1C565F: 68 04 01 00 00     push        104h
  1D1C5664: 52                 push        edx
  1D1C5665: 6A 01              push        1
  1D1C5667: 6A 00              push        0
  1D1C5669: 50                 push        eax
  1D1C566A: FF D5              call        ebp
  1D1C566C: 8B F8              mov         edi,eax
  1D1C566E: 85 FF              test        edi,edi
  1D1C5670: 75 2E              jne         1D1C56A0
  1D1C5672: 8B 94 24 8C 01 00  mov         edx,dword ptr [esp+0000018Ch]
            00
  1D1C5679: 8D 44 24 18        lea         eax,[esp+18h]
  1D1C567D: 52                 push        edx
  1D1C567E: 68 60 80 1C 1D     push        1D1C8060h    ; "%ls"
  1D1C5683: 50                 push        eax
  1D1C5684: FF D6              call        esi
  1D1C5686: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1D1C568A: 83 C4 0C           add         esp,0Ch
  1D1C568D: 8D 4C 24 14        lea         ecx,[esp+14h]
  1D1C5691: 8D 54 24 18        lea         edx,[esp+18h]
  1D1C5695: 51                 push        ecx
  1D1C5696: 52                 push        edx
  1D1C5697: 50                 push        eax
  1D1C5698: FF D3              call        ebx
  1D1C569A: 8B F8              mov         edi,eax
  1D1C569C: 85 FF              test        edi,edi
  1D1C569E: 74 1F              je          1D1C56BF
  1D1C56A0: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C56A4: 51                 push        ecx
  1D1C56A5: FF 15 18 70 1C 1D  call        dword ptr ds:[1D1C7018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C56AB: 8B C7              mov         eax,edi
  1D1C56AD: 5F                 pop         edi
  1D1C56AE: 5E                 pop         esi
  1D1C56AF: 5D                 pop         ebp
  1D1C56B0: 0D 00 00 07 80     or          eax,80070000h
  1D1C56B5: 5B                 pop         ebx
  1D1C56B6: 81 C4 5C 01 00 00  add         esp,15Ch
  1D1C56BC: C2 20 00           ret         20h
  1D1C56BF: 8B 94 24 84 01 00  mov         edx,dword ptr [esp+00000184h]
            00
  1D1C56C6: 8D 44 24 18        lea         eax,[esp+18h]
  1D1C56CA: 52                 push        edx
  1D1C56CB: 68 60 80 1C 1D     push        1D1C8060h    ; "%ls"
  1D1C56D0: 50                 push        eax
  1D1C56D1: FF D6              call        esi
  1D1C56D3: 8B 1D 44 70 1C 1D  mov         ebx,dword ptr ds:[1D1C7044h]    ; KERNEL32.dll!lstrlenA
  1D1C56D9: 83 C4 0C           add         esp,0Ch
  1D1C56DC: 8D 4C 24 18        lea         ecx,[esp+18h]
  1D1C56E0: 51                 push        ecx
  1D1C56E1: FF D3              call        ebx
  1D1C56E3: 40                 inc         eax
  1D1C56E4: 8D 54 24 18        lea         edx,[esp+18h]
  1D1C56E8: 50                 push        eax
  1D1C56E9: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C56ED: 52                 push        edx
  1D1C56EE: 6A 01              push        1
  1D1C56F0: 6A 00              push        0
  1D1C56F2: 50                 push        eax
  1D1C56F3: FF D5              call        ebp
  1D1C56F5: 8B F8              mov         edi,eax
  1D1C56F7: 85 FF              test        edi,edi
  1D1C56F9: 74 28              je          1D1C5723
  1D1C56FB: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C56FF: 8B 35 18 70 1C 1D  mov         esi,dword ptr ds:[1D1C7018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C5705: 51                 push        ecx
  1D1C5706: FF D6              call        esi
  1D1C5708: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C570C: 52                 push        edx
  1D1C570D: FF D6              call        esi
  1D1C570F: 8B C7              mov         eax,edi
  1D1C5711: 5F                 pop         edi
  1D1C5712: 5E                 pop         esi
  1D1C5713: 5D                 pop         ebp
  1D1C5714: 0D 00 00 07 80     or          eax,80070000h
  1D1C5719: 5B                 pop         ebx
  1D1C571A: 81 C4 5C 01 00 00  add         esp,15Ch
  1D1C5720: C2 20 00           ret         20h
  1D1C5723: 8B 84 24 88 01 00  mov         eax,dword ptr [esp+00000188h]
            00
  1D1C572A: 8D 4C 24 18        lea         ecx,[esp+18h]
  1D1C572E: 50                 push        eax
  1D1C572F: 68 60 80 1C 1D     push        1D1C8060h    ; "%ls"
  1D1C5734: 51                 push        ecx
  1D1C5735: FF D6              call        esi
  1D1C5737: 83 C4 0C           add         esp,0Ch
  1D1C573A: 8D 54 24 18        lea         edx,[esp+18h]
  1D1C573E: 52                 push        edx
  1D1C573F: FF D3              call        ebx
  1D1C5741: 40                 inc         eax
  1D1C5742: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C5746: 50                 push        eax
  1D1C5747: 8D 44 24 1C        lea         eax,[esp+1Ch]
  1D1C574B: 50                 push        eax
  1D1C574C: 6A 01              push        1
  1D1C574E: 6A 00              push        0
  1D1C5750: 68 50 80 1C 1D     push        1D1C8050h    ; "ThreadingModel"
  1D1C5755: 51                 push        ecx
  1D1C5756: FF 15 0C 70 1C 1D  call        dword ptr ds:[1D1C700Ch]    ; ADVAPI32.dll!RegSetValueExA
  1D1C575C: 8B 3D 18 70 1C 1D  mov         edi,dword ptr ds:[1D1C7018h]    ; ADVAPI32.dll!RegCloseKey
  1D1C5762: 8B F0              mov         esi,eax
  1D1C5764: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C5768: 52                 push        edx
  1D1C5769: FF D7              call        edi
  1D1C576B: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C576F: 50                 push        eax
  1D1C5770: FF D7              call        edi
  1D1C5772: 85 F6              test        esi,esi
  1D1C5774: 74 1B              je          1D1C5791
  1D1C5776: 81 E6 FF FF 00 00  and         esi,0FFFFh
  1D1C577C: 5F                 pop         edi
  1D1C577D: 81 CE 00 00 07 80  or          esi,80070000h
  1D1C5783: 8B C6              mov         eax,esi
  1D1C5785: 5E                 pop         esi
  1D1C5786: 5D                 pop         ebp
  1D1C5787: 5B                 pop         ebx
  1D1C5788: 81 C4 5C 01 00 00  add         esp,15Ch
  1D1C578E: C2 20 00           ret         20h
  1D1C5791: 5F                 pop         edi
  1D1C5792: 5E                 pop         esi
  1D1C5793: 5D                 pop         ebp
  1D1C5794: 33 C0              xor         eax,eax
  1D1C5796: 5B                 pop         ebx
  1D1C5797: 81 C4 5C 01 00 00  add         esp,15Ch
  1D1C579D: C2 20 00           ret         20h
  1D1C57A0: 81 EC 54 01 00 00  sub         esp,154h
  1D1C57A6: 8D 44 24 00        lea         eax,[esp]
  1D1C57AA: 8D 8C 24 58 01 00  lea         ecx,[esp+00000158h]
            00
  1D1C57B1: 6A 27              push        27h
  1D1C57B3: 50                 push        eax
  1D1C57B4: 51                 push        ecx
  1D1C57B5: FF 15 8C 70 1C 1D  call        dword ptr ds:[1D1C708Ch]    ; ole32.dll!StringFromGUID2
  1D1C57BB: 8D 54 24 00        lea         edx,[esp]
  1D1C57BF: 8D 44 24 50        lea         eax,[esp+50h]
  1D1C57C3: 52                 push        edx
  1D1C57C4: 68 64 80 1C 1D     push        1D1C8064h    ; "CLSID\%ls"
  1D1C57C9: 50                 push        eax
  1D1C57CA: FF 15 6C 70 1C 1D  call        dword ptr ds:[1D1C706Ch]    ; USER32.dll!wsprintfA
  1D1C57D0: 83 C4 0C           add         esp,0Ch
  1D1C57D3: 8D 4C 24 50        lea         ecx,[esp+50h]
  1D1C57D7: 51                 push        ecx
  1D1C57D8: 68 00 00 00 80     push        80000000h
  1D1C57DD: E8 2E FD FF FF     call        1D1C5510
  1D1C57E2: 33 C0              xor         eax,eax
  1D1C57E4: 81 C4 54 01 00 00  add         esp,154h
  1D1C57EA: C2 10 00           ret         10h
  1D1C57ED: 90                 nop
  1D1C57EE: 90                 nop
  1D1C57EF: 90                 nop
  1D1C57F0: 83 EC 10           sub         esp,10h
  1D1C57F3: 56                 push        esi
  1D1C57F4: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1D1C57F8: 85 F6              test        esi,esi
  1D1C57FA: 75 0C              jne         1D1C5808
  1D1C57FC: B8 01 00 00 00     mov         eax,1
  1D1C5801: 5E                 pop         esi
  1D1C5802: 83 C4 10           add         esp,10h
  1D1C5805: C2 0C 00           ret         0Ch
  1D1C5808: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C580A: 57                 push        edi
  1D1C580B: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1D1C580F: 51                 push        ecx
  1D1C5810: 6A 00              push        0
  1D1C5812: 6A 00              push        0
  1D1C5814: 8B 07              mov         eax,dword ptr [edi]
  1D1C5816: 57                 push        edi
  1D1C5817: FF 50 10           call        dword ptr [eax+10h]
  1D1C581A: 8B C8              mov         ecx,eax
  1D1C581C: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1D1C5820: 85 C0              test        eax,eax
  1D1C5822: 74 37              je          1D1C585B
  1D1C5824: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1D1C5827: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1D1C582A: 8B 56 08           mov         edx,dword ptr [esi+8]
  1D1C582D: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1D1C5831: 8D 44 24 08        lea         eax,[esp+8]
  1D1C5835: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  1D1C5839: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C583C: 50                 push        eax
  1D1C583D: 8B 06              mov         eax,dword ptr [esi]
  1D1C583F: 6A 00              push        0
  1D1C5841: 6A 00              push        0
  1D1C5843: 6A 00              push        0
  1D1C5845: 89 54 24 1C        mov         dword ptr [esp+1Ch],edx
  1D1C5849: 8B 17              mov         edx,dword ptr [edi]
  1D1C584B: 51                 push        ecx
  1D1C584C: 50                 push        eax
  1D1C584D: 57                 push        edi
  1D1C584E: C7 44 24 24 01 00  mov         dword ptr [esp+24h],1
            00 00
  1D1C5856: FF 52 14           call        dword ptr [edx+14h]
  1D1C5859: 8B C8              mov         ecx,eax
  1D1C585B: 8B C1              mov         eax,ecx
  1D1C585D: 5F                 pop         edi
  1D1C585E: 2D 02 00 07 80     sub         eax,80070002h
  1D1C5863: 5E                 pop         esi
  1D1C5864: F7 D8              neg         eax
  1D1C5866: 1B C0              sbb         eax,eax
  1D1C5868: 23 C1              and         eax,ecx
  1D1C586A: 83 C4 10           add         esp,10h
  1D1C586D: C2 0C 00           ret         0Ch
  1D1C5870: 8B 0D 14 80 1C 1D  mov         ecx,dword ptr ds:[1D1C8014h]
  1D1C5876: 53                 push        ebx
  1D1C5877: 55                 push        ebp
  1D1C5878: 56                 push        esi
  1D1C5879: 57                 push        edi
  1D1C587A: 33 C0              xor         eax,eax
  1D1C587C: 33 FF              xor         edi,edi
  1D1C587E: 85 C9              test        ecx,ecx
  1D1C5880: 7E 78              jle         1D1C58FA
  1D1C5882: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  1D1C5886: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C588A: BE 04 80 1C 1D     mov         esi,1D1C8004h
  1D1C588F: 85 ED              test        ebp,ebp
  1D1C5891: 74 33              je          1D1C58C6
  1D1C5893: 8B 46 FC           mov         eax,dword ptr [esi-4]
  1D1C5896: 8B 0E              mov         ecx,dword ptr [esi]
  1D1C5898: 68 7C 80 1C 1D     push        1D1C807Ch    ; L"InprocServer32"
  1D1C589D: 68 70 80 1C 1D     push        1D1C8070h    ; L"Both"
  1D1C58A2: 53                 push        ebx
  1D1C58A3: 50                 push        eax
  1D1C58A4: 8B 01              mov         eax,dword ptr [ecx]
  1D1C58A6: 83 EC 10           sub         esp,10h
  1D1C58A9: 8B D4              mov         edx,esp
  1D1C58AB: 89 02              mov         dword ptr [edx],eax
  1D1C58AD: 8B 41 04           mov         eax,dword ptr [ecx+4]
  1D1C58B0: 89 42 04           mov         dword ptr [edx+4],eax
  1D1C58B3: 8B 41 08           mov         eax,dword ptr [ecx+8]
  1D1C58B6: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1D1C58B9: 89 42 08           mov         dword ptr [edx+8],eax
  1D1C58BC: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1D1C58BF: E8 1C FD FF FF     call        1D1C55E0
  1D1C58C4: EB 22              jmp         1D1C58E8
  1D1C58C6: 8B 16              mov         edx,dword ptr [esi]
  1D1C58C8: 83 EC 10           sub         esp,10h
  1D1C58CB: 8B C4              mov         eax,esp
  1D1C58CD: 8B 0A              mov         ecx,dword ptr [edx]
  1D1C58CF: 89 08              mov         dword ptr [eax],ecx
  1D1C58D1: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  1D1C58D4: 89 48 04           mov         dword ptr [eax+4],ecx
  1D1C58D7: 8B 4A 08           mov         ecx,dword ptr [edx+8]
  1D1C58DA: 89 48 08           mov         dword ptr [eax+8],ecx
  1D1C58DD: 8B 52 0C           mov         edx,dword ptr [edx+0Ch]
  1D1C58E0: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  1D1C58E3: E8 B8 FE FF FF     call        1D1C57A0
  1D1C58E8: 85 C0              test        eax,eax
  1D1C58EA: 7C 0E              jl          1D1C58FA
  1D1C58EC: 8B 0D 14 80 1C 1D  mov         ecx,dword ptr ds:[1D1C8014h]
  1D1C58F2: 47                 inc         edi
  1D1C58F3: 83 C6 14           add         esi,14h
  1D1C58F6: 3B F9              cmp         edi,ecx
  1D1C58F8: 7C 95              jl          1D1C588F
  1D1C58FA: 5F                 pop         edi
  1D1C58FB: 5E                 pop         esi
  1D1C58FC: 5D                 pop         ebp
  1D1C58FD: 5B                 pop         ebx
  1D1C58FE: C2 08 00           ret         8
  1D1C5901: 90                 nop
  1D1C5902: 90                 nop
  1D1C5903: 90                 nop
  1D1C5904: 90                 nop
  1D1C5905: 90                 nop
  1D1C5906: 90                 nop
  1D1C5907: 90                 nop
  1D1C5908: 90                 nop
  1D1C5909: 90                 nop
  1D1C590A: 90                 nop
  1D1C590B: 90                 nop
  1D1C590C: 90                 nop
  1D1C590D: 90                 nop
  1D1C590E: 90                 nop
  1D1C590F: 90                 nop
  1D1C5910: 8B 0D A0 80 1C 1D  mov         ecx,dword ptr ds:[1D1C80A0h]
  1D1C5916: 81 EC 14 03 00 00  sub         esp,314h
  1D1C591C: 8D 44 24 08        lea         eax,[esp+8]
  1D1C5920: 68 04 01 00 00     push        104h
  1D1C5925: 50                 push        eax
  1D1C5926: 51                 push        ecx
  1D1C5927: FF 15 50 70 1C 1D  call        dword ptr ds:[1D1C7050h]    ; KERNEL32.dll!GetModuleFileNameA
  1D1C592D: 85 C0              test        eax,eax
  1D1C592F: 75 14              jne         1D1C5945
  1D1C5931: FF 15 4C 70 1C 1D  call        dword ptr ds:[1D1C704Ch]    ; KERNEL32.dll!GetLastError
  1D1C5937: 0D 00 00 07 80     or          eax,80070000h
  1D1C593C: 81 C4 14 03 00 00  add         esp,314h
  1D1C5942: C2 04 00           ret         4
  1D1C5945: 55                 push        ebp
  1D1C5946: 56                 push        esi
  1D1C5947: 8D 94 24 14 01 00  lea         edx,[esp+00000114h]
            00
  1D1C594E: 68 08 02 00 00     push        208h
  1D1C5953: 8D 44 24 14        lea         eax,[esp+14h]
  1D1C5957: 52                 push        edx
  1D1C5958: 50                 push        eax
  1D1C5959: FF 15 44 70 1C 1D  call        dword ptr ds:[1D1C7044h]    ; KERNEL32.dll!lstrlenA
  1D1C595F: 40                 inc         eax
  1D1C5960: 8D 4C 24 18        lea         ecx,[esp+18h]
  1D1C5964: 50                 push        eax
  1D1C5965: 51                 push        ecx
  1D1C5966: 6A 00              push        0
  1D1C5968: 6A 00              push        0
  1D1C596A: FF 15 48 70 1C 1D  call        dword ptr ds:[1D1C7048h]    ; KERNEL32.dll!MultiByteToWideChar
  1D1C5970: 8B AC 24 20 03 00  mov         ebp,dword ptr [esp+00000320h]
            00
  1D1C5977: 85 ED              test        ebp,ebp
  1D1C5979: 74 19              je          1D1C5994
  1D1C597B: 8D 94 24 14 01 00  lea         edx,[esp+00000114h]
            00
  1D1C5982: 6A 01              push        1
  1D1C5984: 52                 push        edx
  1D1C5985: E8 E6 FE FF FF     call        1D1C5870
  1D1C598A: 8B F0              mov         esi,eax
  1D1C598C: 85 F6              test        esi,esi
  1D1C598E: 0F 8C DC 00 00 00  jl          1D1C5A70
  1D1C5994: 57                 push        edi
  1D1C5995: 6A 00              push        0
  1D1C5997: FF 15 78 70 1C 1D  call        dword ptr ds:[1D1C7078h]    ; ole32.dll!CoInitialize
  1D1C599D: 8B 3D 80 70 1C 1D  mov         edi,dword ptr ds:[1D1C7080h]    ; ole32.dll!CoCreateInstance
  1D1C59A3: 8D 44 24 10        lea         eax,[esp+10h]
  1D1C59A7: 50                 push        eax
  1D1C59A8: 68 74 72 1C 1D     push        1D1C7274h
  1D1C59AD: 6A 01              push        1
  1D1C59AF: 6A 00              push        0
  1D1C59B1: 68 64 73 1C 1D     push        1D1C7364h
  1D1C59B6: C7 44 24 24 00 00  mov         dword ptr [esp+24h],0
            00 00
  1D1C59BE: C7 44 24 20 00 00  mov         dword ptr [esp+20h],0
            00 00
  1D1C59C6: FF D7              call        edi
  1D1C59C8: 8B F0              mov         esi,eax
  1D1C59CA: 85 F6              test        esi,esi
  1D1C59CC: 7D 1B              jge         1D1C59E9
  1D1C59CE: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  1D1C59D2: 51                 push        ecx
  1D1C59D3: 68 84 72 1C 1D     push        1D1C7284h
  1D1C59D8: 6A 01              push        1
  1D1C59DA: 6A 00              push        0
  1D1C59DC: 68 84 73 1C 1D     push        1D1C7384h
  1D1C59E1: FF D7              call        edi
  1D1C59E3: 8B F0              mov         esi,eax
  1D1C59E5: 85 F6              test        esi,esi
  1D1C59E7: 7C 62              jl          1D1C5A4B
  1D1C59E9: A1 14 80 1C 1D     mov         eax,dword ptr ds:[1D1C8014h]
  1D1C59EE: 33 FF              xor         edi,edi
  1D1C59F0: 85 C0              test        eax,eax
  1D1C59F2: 7E 3D              jle         1D1C5A31
  1D1C59F4: 53                 push        ebx
  1D1C59F5: BB 10 80 1C 1D     mov         ebx,1D1C8010h
  1D1C59FA: 8B 03              mov         eax,dword ptr [ebx]
  1D1C59FC: 85 C0              test        eax,eax
  1D1C59FE: 74 1F              je          1D1C5A1F
  1D1C5A00: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C5A04: 55                 push        ebp
  1D1C5A05: 85 C9              test        ecx,ecx
  1D1C5A07: 74 09              je          1D1C5A12
  1D1C5A09: 51                 push        ecx
  1D1C5A0A: 50                 push        eax
  1D1C5A0B: E8 E0 FD FF FF     call        1D1C57F0
  1D1C5A10: EB 0B              jmp         1D1C5A1D
  1D1C5A12: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1D1C5A16: 52                 push        edx
  1D1C5A17: 50                 push        eax
  1D1C5A18: E8 43 E5 FF FF     call        1D1C3F60
  1D1C5A1D: 8B F0              mov         esi,eax
  1D1C5A1F: 85 F6              test        esi,esi
  1D1C5A21: 7C 0D              jl          1D1C5A30
  1D1C5A23: A1 14 80 1C 1D     mov         eax,dword ptr ds:[1D1C8014h]
  1D1C5A28: 47                 inc         edi
  1D1C5A29: 83 C3 14           add         ebx,14h
  1D1C5A2C: 3B F8              cmp         edi,eax
  1D1C5A2E: 7C CA              jl          1D1C59FA
  1D1C5A30: 5B                 pop         ebx
  1D1C5A31: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C5A35: 85 C0              test        eax,eax
  1D1C5A37: 74 08              je          1D1C5A41
  1D1C5A39: 8B 08              mov         ecx,dword ptr [eax]
  1D1C5A3B: 50                 push        eax
  1D1C5A3C: FF 51 08           call        dword ptr [ecx+8]
  1D1C5A3F: EB 0A              jmp         1D1C5A4B
  1D1C5A41: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C5A45: 50                 push        eax
  1D1C5A46: 8B 10              mov         edx,dword ptr [eax]
  1D1C5A48: FF 52 08           call        dword ptr [edx+8]
  1D1C5A4B: FF 15 84 70 1C 1D  call        dword ptr ds:[1D1C7084h]    ; ole32.dll!CoFreeUnusedLibraries
  1D1C5A51: FF 15 7C 70 1C 1D  call        dword ptr ds:[1D1C707Ch]    ; ole32.dll!CoUninitialize
  1D1C5A57: 85 F6              test        esi,esi
  1D1C5A59: 5F                 pop         edi
  1D1C5A5A: 7C 14              jl          1D1C5A70
  1D1C5A5C: 85 ED              test        ebp,ebp
  1D1C5A5E: 75 10              jne         1D1C5A70
  1D1C5A60: 8D 84 24 14 01 00  lea         eax,[esp+00000114h]
            00
  1D1C5A67: 55                 push        ebp
  1D1C5A68: 50                 push        eax
  1D1C5A69: E8 02 FE FF FF     call        1D1C5870
  1D1C5A6E: 8B F0              mov         esi,eax
  1D1C5A70: 8B C6              mov         eax,esi
  1D1C5A72: 5E                 pop         esi
  1D1C5A73: 5D                 pop         ebp
  1D1C5A74: 81 C4 14 03 00 00  add         esp,314h
  1D1C5A7A: C2 04 00           ret         4
  1D1C5A7D: 90                 nop
  1D1C5A7E: 90                 nop
  1D1C5A7F: 90                 nop
  1D1C5A80: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  1D1C5A84: 56                 push        esi
  1D1C5A85: 57                 push        edi
  1D1C5A86: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1D1C5A8A: 85 FF              test        edi,edi
  1D1C5A8C: 8B C2              mov         eax,edx
  1D1C5A8E: 74 2E              je          1D1C5ABE
  1D1C5A90: 4F                 dec         edi
  1D1C5A91: 74 26              je          1D1C5AB9
  1D1C5A93: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C5A97: 66 8B 0E           mov         cx,word ptr [esi]
  1D1C5A9A: 83 C6 02           add         esi,2
  1D1C5A9D: 66 89 0A           mov         word ptr [edx],cx
  1D1C5AA0: 83 C2 02           add         edx,2
  1D1C5AA3: 66 85 C9           test        cx,cx
  1D1C5AA6: 74 0D              je          1D1C5AB5
  1D1C5AA8: 4F                 dec         edi
  1D1C5AA9: 75 EC              jne         1D1C5A97
  1D1C5AAB: 5F                 pop         edi
  1D1C5AAC: 66 C7 02 00 00     mov         word ptr [edx],0
  1D1C5AB1: 5E                 pop         esi
  1D1C5AB2: C2 0C 00           ret         0Ch
  1D1C5AB5: 85 FF              test        edi,edi
  1D1C5AB7: 75 05              jne         1D1C5ABE
  1D1C5AB9: 66 C7 02 00 00     mov         word ptr [edx],0
  1D1C5ABE: 5F                 pop         edi
  1D1C5ABF: 5E                 pop         esi
  1D1C5AC0: C2 0C 00           ret         0Ch
  1D1C5AC3: 90                 nop
  1D1C5AC4: 90                 nop
  1D1C5AC5: 90                 nop
  1D1C5AC6: 90                 nop
  1D1C5AC7: 90                 nop
  1D1C5AC8: 90                 nop
  1D1C5AC9: 90                 nop
  1D1C5ACA: 90                 nop
  1D1C5ACB: 90                 nop
  1D1C5ACC: 90                 nop
  1D1C5ACD: 90                 nop
  1D1C5ACE: 90                 nop
  1D1C5ACF: 90                 nop
  1D1C5AD0: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1D1C5AD4: 56                 push        esi
  1D1C5AD5: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1D1C5AD9: 66 8B 0A           mov         cx,word ptr [edx]
  1D1C5ADC: 66 8B 06           mov         ax,word ptr [esi]
  1D1C5ADF: 66 3B C1           cmp         ax,cx
  1D1C5AE2: 75 1B              jne         1D1C5AFF
  1D1C5AE4: 83 C6 02           add         esi,2
  1D1C5AE7: 66 85 C0           test        ax,ax
  1D1C5AEA: 74 24              je          1D1C5B10
  1D1C5AEC: 83 C2 02           add         edx,2
  1D1C5AEF: 66 85 C9           test        cx,cx
  1D1C5AF2: 74 1C              je          1D1C5B10
  1D1C5AF4: 66 8B 06           mov         ax,word ptr [esi]
  1D1C5AF7: 66 8B 0A           mov         cx,word ptr [edx]
  1D1C5AFA: 66 3B C1           cmp         ax,cx
  1D1C5AFD: 74 E5              je          1D1C5AE4
  1D1C5AFF: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  1D1C5B05: 25 FF FF 00 00     and         eax,0FFFFh
  1D1C5B0A: 2B C1              sub         eax,ecx
  1D1C5B0C: 5E                 pop         esi
  1D1C5B0D: C2 08 00           ret         8
  1D1C5B10: 33 C0              xor         eax,eax
  1D1C5B12: 5E                 pop         esi
  1D1C5B13: C2 08 00           ret         8
  1D1C5B16: 90                 nop
  1D1C5B17: 90                 nop
  1D1C5B18: 90                 nop
  1D1C5B19: 90                 nop
  1D1C5B1A: 90                 nop
  1D1C5B1B: 90                 nop
  1D1C5B1C: 90                 nop
  1D1C5B1D: 90                 nop
  1D1C5B1E: 90                 nop
  1D1C5B1F: 90                 nop
  1D1C5B20: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C5B24: 33 C0              xor         eax,eax
  1D1C5B26: 66 39 01           cmp         word ptr [ecx],ax
  1D1C5B29: 74 0A              je          1D1C5B35
  1D1C5B2B: 83 C1 02           add         ecx,2
  1D1C5B2E: 40                 inc         eax
  1D1C5B2F: 66 83 39 00        cmp         word ptr [ecx],0
  1D1C5B33: 75 F6              jne         1D1C5B2B
  1D1C5B35: C2 04 00           ret         4
  1D1C5B38: 90                 nop
  1D1C5B39: 90                 nop
  1D1C5B3A: 90                 nop
  1D1C5B3B: 90                 nop
  1D1C5B3C: 90                 nop
  1D1C5B3D: 90                 nop
  1D1C5B3E: 90                 nop
  1D1C5B3F: 90                 nop
  1D1C5B40: 53                 push        ebx
  1D1C5B41: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  1D1C5B45: 56                 push        esi
  1D1C5B46: 57                 push        edi
  1D1C5B47: 85 DB              test        ebx,ebx
  1D1C5B49: 75 0B              jne         1D1C5B56
  1D1C5B4B: 5F                 pop         edi
  1D1C5B4C: 5E                 pop         esi
  1D1C5B4D: B8 03 40 00 80     mov         eax,80004003h
  1D1C5B52: 5B                 pop         ebx
  1D1C5B53: C2 08 00           ret         8
  1D1C5B56: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  1D1C5B5A: 56                 push        esi
  1D1C5B5B: E8 C0 FF FF FF     call        1D1C5B20
  1D1C5B60: 8D 7C 00 02        lea         edi,[eax+eax+2]
  1D1C5B64: 57                 push        edi
  1D1C5B65: FF 15 74 70 1C 1D  call        dword ptr ds:[1D1C7074h]    ; ole32.dll!CoTaskMemAlloc
  1D1C5B6B: 85 C0              test        eax,eax
  1D1C5B6D: 89 03              mov         dword ptr [ebx],eax
  1D1C5B6F: 75 0B              jne         1D1C5B7C
  1D1C5B71: 5F                 pop         edi
  1D1C5B72: 5E                 pop         esi
  1D1C5B73: B8 0E 00 07 80     mov         eax,8007000Eh
  1D1C5B78: 5B                 pop         ebx
  1D1C5B79: C2 08 00           ret         8
  1D1C5B7C: 8B CF              mov         ecx,edi
  1D1C5B7E: 8B F8              mov         edi,eax
  1D1C5B80: 8B C1              mov         eax,ecx
  1D1C5B82: C1 E9 02           shr         ecx,2
  1D1C5B85: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  1D1C5B87: 8B C8              mov         ecx,eax
  1D1C5B89: 33 C0              xor         eax,eax
  1D1C5B8B: 83 E1 03           and         ecx,3
  1D1C5B8E: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1D1C5B90: 5F                 pop         edi
  1D1C5B91: 5E                 pop         esi
  1D1C5B92: 5B                 pop         ebx
  1D1C5B93: C2 08 00           ret         8
  1D1C5B96: 90                 nop
  1D1C5B97: 90                 nop
  1D1C5B98: 90                 nop
  1D1C5B99: 90                 nop
  1D1C5B9A: 90                 nop
  1D1C5B9B: 90                 nop
  1D1C5B9C: 90                 nop
  1D1C5B9D: 90                 nop
  1D1C5B9E: 90                 nop
  1D1C5B9F: 90                 nop
  1D1C5BA0: 8B C1              mov         eax,ecx
  1D1C5BA2: 33 C9              xor         ecx,ecx
  1D1C5BA4: 89 08              mov         dword ptr [eax],ecx
  1D1C5BA6: 89 48 04           mov         dword ptr [eax+4],ecx
  1D1C5BA9: 89 48 08           mov         dword ptr [eax+8],ecx
  1D1C5BAC: C7 40 0C 0A 00 00  mov         dword ptr [eax+0Ch],0Ah
            00
  1D1C5BB3: 89 48 10           mov         dword ptr [eax+10h],ecx
  1D1C5BB6: 89 48 14           mov         dword ptr [eax+14h],ecx
  1D1C5BB9: C2 04 00           ret         4
  1D1C5BBC: 90                 nop
  1D1C5BBD: 90                 nop
  1D1C5BBE: 90                 nop
  1D1C5BBF: 90                 nop
  1D1C5BC0: 6A FF              push        0FFFFFFFFh
  1D1C5BC2: 68 5B 63 1C 1D     push        1D1C635Bh
  1D1C5BC7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1D1C5BCD: 50                 push        eax
  1D1C5BCE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1D1C5BD5: 51                 push        ecx
  1D1C5BD6: 56                 push        esi
  1D1C5BD7: 8B F1              mov         esi,ecx
  1D1C5BD9: 89 74 24 04        mov         dword ptr [esp+4],esi
  1D1C5BDD: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1D1C5BE5: E8 36 00 00 00     call        1D1C5C20
  1D1C5BEA: 8B 76 14           mov         esi,dword ptr [esi+14h]
  1D1C5BED: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1D1C5BF5: 85 F6              test        esi,esi
  1D1C5BF7: 74 12              je          1D1C5C0B
  1D1C5BF9: 8B C6              mov         eax,esi
  1D1C5BFB: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C5BFE: 50                 push        eax
  1D1C5BFF: E8 D2 01 00 00     call        1D1C5DD6
  1D1C5C04: 83 C4 04           add         esp,4
  1D1C5C07: 85 F6              test        esi,esi
  1D1C5C09: 75 EE              jne         1D1C5BF9
  1D1C5C0B: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1D1C5C0F: 5E                 pop         esi
  1D1C5C10: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1D1C5C17: 83 C4 10           add         esp,10h
  1D1C5C1A: C3                 ret
  1D1C5C1B: 90                 nop
  1D1C5C1C: 90                 nop
  1D1C5C1D: 90                 nop
  1D1C5C1E: 90                 nop
  1D1C5C1F: 90                 nop
  1D1C5C20: 56                 push        esi
  1D1C5C21: 57                 push        edi
  1D1C5C22: 8B F9              mov         edi,ecx
  1D1C5C24: 8B 37              mov         esi,dword ptr [edi]
  1D1C5C26: 85 F6              test        esi,esi
  1D1C5C28: 74 12              je          1D1C5C3C
  1D1C5C2A: 8B C6              mov         eax,esi
  1D1C5C2C: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C5C2F: 50                 push        eax
  1D1C5C30: E8 A1 01 00 00     call        1D1C5DD6
  1D1C5C35: 83 C4 04           add         esp,4
  1D1C5C38: 85 F6              test        esi,esi
  1D1C5C3A: 75 EE              jne         1D1C5C2A
  1D1C5C3C: C7 47 08 00 00 00  mov         dword ptr [edi+8],0
            00
  1D1C5C43: C7 47 04 00 00 00  mov         dword ptr [edi+4],0
            00
  1D1C5C4A: C7 07 00 00 00 00  mov         dword ptr [edi],0
  1D1C5C50: 5F                 pop         edi
  1D1C5C51: 5E                 pop         esi
  1D1C5C52: C3                 ret
  1D1C5C53: 90                 nop
  1D1C5C54: 90                 nop
  1D1C5C55: 90                 nop
  1D1C5C56: 90                 nop
  1D1C5C57: 90                 nop
  1D1C5C58: 90                 nop
  1D1C5C59: 90                 nop
  1D1C5C5A: 90                 nop
  1D1C5C5B: 90                 nop
  1D1C5C5C: 90                 nop
  1D1C5C5D: 90                 nop
  1D1C5C5E: 90                 nop
  1D1C5C5F: 90                 nop
  1D1C5C60: 8B 01              mov         eax,dword ptr [ecx]
  1D1C5C62: C3                 ret
  1D1C5C63: 90                 nop
  1D1C5C64: 90                 nop
  1D1C5C65: 90                 nop
  1D1C5C66: 90                 nop
  1D1C5C67: 90                 nop
  1D1C5C68: 90                 nop
  1D1C5C69: 90                 nop
  1D1C5C6A: 90                 nop
  1D1C5C6B: 90                 nop
  1D1C5C6C: 90                 nop
  1D1C5C6D: 90                 nop
  1D1C5C6E: 90                 nop
  1D1C5C6F: 90                 nop
  1D1C5C70: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1D1C5C74: 8B 01              mov         eax,dword ptr [ecx]
  1D1C5C76: 85 C0              test        eax,eax
  1D1C5C78: 75 03              jne         1D1C5C7D
  1D1C5C7A: C2 04 00           ret         4
  1D1C5C7D: 8B 50 04           mov         edx,dword ptr [eax+4]
  1D1C5C80: 89 11              mov         dword ptr [ecx],edx
  1D1C5C82: 8B 40 08           mov         eax,dword ptr [eax+8]
  1D1C5C85: C2 04 00           ret         4
  1D1C5C88: 90                 nop
  1D1C5C89: 90                 nop
  1D1C5C8A: 90                 nop
  1D1C5C8B: 90                 nop
  1D1C5C8C: 90                 nop
  1D1C5C8D: 90                 nop
  1D1C5C8E: 90                 nop
  1D1C5C8F: 90                 nop
  1D1C5C90: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C5C94: 85 C0              test        eax,eax
  1D1C5C96: 75 03              jne         1D1C5C9B
  1D1C5C98: C2 04 00           ret         4
  1D1C5C9B: 8B 40 08           mov         eax,dword ptr [eax+8]
  1D1C5C9E: C2 04 00           ret         4
  1D1C5CA1: 90                 nop
  1D1C5CA2: 90                 nop
  1D1C5CA3: 90                 nop
  1D1C5CA4: 90                 nop
  1D1C5CA5: 90                 nop
  1D1C5CA6: 90                 nop
  1D1C5CA7: 90                 nop
  1D1C5CA8: 90                 nop
  1D1C5CA9: 90                 nop
  1D1C5CAA: 90                 nop
  1D1C5CAB: 90                 nop
  1D1C5CAC: 90                 nop
  1D1C5CAD: 90                 nop
  1D1C5CAE: 90                 nop
  1D1C5CAF: 90                 nop
  1D1C5CB0: 53                 push        ebx
  1D1C5CB1: 56                 push        esi
  1D1C5CB2: 57                 push        edi
  1D1C5CB3: 8B F9              mov         edi,ecx
  1D1C5CB5: E8 A6 FF FF FF     call        1D1C5C60
  1D1C5CBA: 8B F0              mov         esi,eax
  1D1C5CBC: 85 F6              test        esi,esi
  1D1C5CBE: 74 1F              je          1D1C5CDF
  1D1C5CC0: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1D1C5CC4: 56                 push        esi
  1D1C5CC5: 8B CF              mov         ecx,edi
  1D1C5CC7: E8 C4 FF FF FF     call        1D1C5C90
  1D1C5CCC: 3B C3              cmp         eax,ebx
  1D1C5CCE: 74 17              je          1D1C5CE7
  1D1C5CD0: 85 F6              test        esi,esi
  1D1C5CD2: 75 04              jne         1D1C5CD8
  1D1C5CD4: 8B 37              mov         esi,dword ptr [edi]
  1D1C5CD6: EB 03              jmp         1D1C5CDB
  1D1C5CD8: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C5CDB: 85 F6              test        esi,esi
  1D1C5CDD: 75 E5              jne         1D1C5CC4
  1D1C5CDF: 5F                 pop         edi
  1D1C5CE0: 5E                 pop         esi
  1D1C5CE1: 33 C0              xor         eax,eax
  1D1C5CE3: 5B                 pop         ebx
  1D1C5CE4: C2 04 00           ret         4
  1D1C5CE7: 8B C6              mov         eax,esi
  1D1C5CE9: 5F                 pop         edi
  1D1C5CEA: 5E                 pop         esi
  1D1C5CEB: 5B                 pop         ebx
  1D1C5CEC: C2 04 00           ret         4
  1D1C5CEF: 90                 nop
  1D1C5CF0: 56                 push        esi
  1D1C5CF1: 8B F1              mov         esi,ecx
  1D1C5CF3: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1D1C5CF6: 85 C0              test        eax,eax
  1D1C5CF8: 74 11              je          1D1C5D0B
  1D1C5CFA: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1D1C5CFD: 89 4E 14           mov         dword ptr [esi+14h],ecx
  1D1C5D00: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1D1C5D03: 49                 dec         ecx
  1D1C5D04: 85 C0              test        eax,eax
  1D1C5D06: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1D1C5D09: 75 12              jne         1D1C5D1D
  1D1C5D0B: 6A 0C              push        0Ch
  1D1C5D0D: E8 CA 00 00 00     call        1D1C5DDC
  1D1C5D12: 83 C4 04           add         esp,4
  1D1C5D15: 85 C0              test        eax,eax
  1D1C5D17: 75 04              jne         1D1C5D1D
  1D1C5D19: 5E                 pop         esi
  1D1C5D1A: C2 04 00           ret         4
  1D1C5D1D: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1D1C5D21: 89 50 08           mov         dword ptr [eax+8],edx
  1D1C5D24: C7 40 04 00 00 00  mov         dword ptr [eax+4],0
            00
  1D1C5D2B: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C5D2E: 89 08              mov         dword ptr [eax],ecx
  1D1C5D30: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1D1C5D33: 85 C9              test        ecx,ecx
  1D1C5D35: 75 10              jne         1D1C5D47
  1D1C5D37: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C5D3A: 89 06              mov         dword ptr [esi],eax
  1D1C5D3C: 41                 inc         ecx
  1D1C5D3D: 89 46 04           mov         dword ptr [esi+4],eax
  1D1C5D40: 89 4E 08           mov         dword ptr [esi+8],ecx
  1D1C5D43: 5E                 pop         esi
  1D1C5D44: C2 04 00           ret         4
  1D1C5D47: 89 41 04           mov         dword ptr [ecx+4],eax
  1D1C5D4A: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1D1C5D4D: 41                 inc         ecx
  1D1C5D4E: 89 46 04           mov         dword ptr [esi+4],eax
  1D1C5D51: 89 4E 08           mov         dword ptr [esi+8],ecx
  1D1C5D54: 5E                 pop         esi
  1D1C5D55: C2 04 00           ret         4
  1D1C5D58: 90                 nop
  1D1C5D59: 90                 nop
  1D1C5D5A: 90                 nop
  1D1C5D5B: 90                 nop
  1D1C5D5C: 90                 nop
  1D1C5D5D: 90                 nop
  1D1C5D5E: 90                 nop
  1D1C5D5F: 90                 nop
  1D1C5D60: 56                 push        esi
  1D1C5D61: 57                 push        edi
  1D1C5D62: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1D1C5D66: 8B F1              mov         esi,ecx
  1D1C5D68: 8B CF              mov         ecx,edi
  1D1C5D6A: E8 F1 FE FF FF     call        1D1C5C60
  1D1C5D6F: 85 C0              test        eax,eax
  1D1C5D71: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  1D1C5D75: 74 20              je          1D1C5D97
  1D1C5D77: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1D1C5D7B: 8B CF              mov         ecx,edi
  1D1C5D7D: 50                 push        eax
  1D1C5D7E: E8 ED FE FF FF     call        1D1C5C70
  1D1C5D83: 50                 push        eax
  1D1C5D84: 8B CE              mov         ecx,esi
  1D1C5D86: E8 65 FF FF FF     call        1D1C5CF0
  1D1C5D8B: 85 C0              test        eax,eax
  1D1C5D8D: 74 12              je          1D1C5DA1
  1D1C5D8F: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C5D93: 85 C0              test        eax,eax
  1D1C5D95: 75 E0              jne         1D1C5D77
  1D1C5D97: 5F                 pop         edi
  1D1C5D98: B8 01 00 00 00     mov         eax,1
  1D1C5D9D: 5E                 pop         esi
  1D1C5D9E: C2 04 00           ret         4
  1D1C5DA1: 5F                 pop         edi
  1D1C5DA2: 33 C0              xor         eax,eax
  1D1C5DA4: 5E                 pop         esi
  1D1C5DA5: C2 04 00           ret         4
  1D1C5DA8: 90                 nop
  1D1C5DA9: 90                 nop
  1D1C5DAA: 90                 nop
  1D1C5DAB: 90                 nop
  1D1C5DAC: 90                 nop
  1D1C5DAD: 90                 nop
  1D1C5DAE: 90                 nop
  1D1C5DAF: 90                 nop
  1D1C5DB0: 56                 push        esi
  1D1C5DB1: 8B 71 08           mov         esi,dword ptr [ecx+8]
  1D1C5DB4: 85 F6              test        esi,esi
  1D1C5DB6: 74 12              je          1D1C5DCA
  1D1C5DB8: 8B C6              mov         eax,esi
  1D1C5DBA: 8B 76 04           mov         esi,dword ptr [esi+4]
  1D1C5DBD: 50                 push        eax
  1D1C5DBE: E8 13 00 00 00     call        1D1C5DD6
  1D1C5DC3: 83 C4 04           add         esp,4
  1D1C5DC6: 85 F6              test        esi,esi
  1D1C5DC8: 75 EE              jne         1D1C5DB8
  1D1C5DCA: 5E                 pop         esi
  1D1C5DCB: C3                 ret
  1D1C5DCC: 90                 nop
  1D1C5DCD: 90                 nop
  1D1C5DCE: 90                 nop
  1D1C5DCF: 90                 nop
  1D1C5DD0: FF 25 64 70 1C 1D  jmp         dword ptr ds:[1D1C7064h]    ; MSVCRT.dll!_purecall
  1D1C5DD6: FF 25 58 70 1C 1D  jmp         dword ptr ds:[1D1C7058h]    ; MSVCRT.dll!??3@YAXPAX@Z
  1D1C5DDC: FF 25 5C 70 1C 1D  jmp         dword ptr ds:[1D1C705Ch]    ; MSVCRT.dll!??2@YAPAXI@Z
  1D1C5DE2: FF 25 60 70 1C 1D  jmp         dword ptr ds:[1D1C7060h]    ; MSVCRT.dll!__CxxFrameHandler
  1D1C5DE8: CC                 int         3
  1D1C5DE9: CC                 int         3
  1D1C5DEA: CC                 int         3
  1D1C5DEB: CC                 int         3
  1D1C5DEC: CC                 int         3
  1D1C5DED: CC                 int         3
  1D1C5DEE: CC                 int         3
  1D1C5DEF: CC                 int         3
  1D1C5DF0: 80 F9 40           cmp         cl,40h
  1D1C5DF3: 73 15              jae         1D1C5E0A
  1D1C5DF5: 80 F9 20           cmp         cl,20h
  1D1C5DF8: 73 06              jae         1D1C5E00
  1D1C5DFA: 0F A5 C2           shld        edx,eax,cl
  1D1C5DFD: D3 E0              shl         eax,cl
  1D1C5DFF: C3                 ret
  1D1C5E00: 8B D0              mov         edx,eax
  1D1C5E02: 33 C0              xor         eax,eax
  1D1C5E04: 80 E1 1F           and         cl,1Fh
  1D1C5E07: D3 E2              shl         edx,cl
  1D1C5E09: C3                 ret
  1D1C5E0A: 33 C0              xor         eax,eax
  1D1C5E0C: 33 D2              xor         edx,edx
  1D1C5E0E: C3                 ret
  1D1C5E0F: CC                 int         3
  1D1C5E10: 53                 push        ebx
  1D1C5E11: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C5E15: 0B C0              or          eax,eax
  1D1C5E17: 75 18              jne         1D1C5E31
  1D1C5E19: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C5E1D: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C5E21: 33 D2              xor         edx,edx
  1D1C5E23: F7 F1              div         eax,ecx
  1D1C5E25: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5E29: F7 F1              div         eax,ecx
  1D1C5E2B: 8B C2              mov         eax,edx
  1D1C5E2D: 33 D2              xor         edx,edx
  1D1C5E2F: EB 50              jmp         1D1C5E81
  1D1C5E31: 8B C8              mov         ecx,eax
  1D1C5E33: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1D1C5E37: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1D1C5E3B: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5E3F: D1 E9              shr         ecx,1
  1D1C5E41: D1 DB              rcr         ebx,1
  1D1C5E43: D1 EA              shr         edx,1
  1D1C5E45: D1 D8              rcr         eax,1
  1D1C5E47: 0B C9              or          ecx,ecx
  1D1C5E49: 75 F4              jne         1D1C5E3F
  1D1C5E4B: F7 F3              div         eax,ebx
  1D1C5E4D: 8B C8              mov         ecx,eax
  1D1C5E4F: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  1D1C5E53: 91                 xchg        eax,ecx
  1D1C5E54: F7 64 24 10        mul         eax,dword ptr [esp+10h]
  1D1C5E58: 03 D1              add         edx,ecx
  1D1C5E5A: 72 0E              jb          1D1C5E6A
  1D1C5E5C: 3B 54 24 0C        cmp         edx,dword ptr [esp+0Ch]
  1D1C5E60: 77 08              ja          1D1C5E6A
  1D1C5E62: 72 0E              jb          1D1C5E72
  1D1C5E64: 3B 44 24 08        cmp         eax,dword ptr [esp+8]
  1D1C5E68: 76 08              jbe         1D1C5E72
  1D1C5E6A: 2B 44 24 10        sub         eax,dword ptr [esp+10h]
  1D1C5E6E: 1B 54 24 14        sbb         edx,dword ptr [esp+14h]
  1D1C5E72: 2B 44 24 08        sub         eax,dword ptr [esp+8]
  1D1C5E76: 1B 54 24 0C        sbb         edx,dword ptr [esp+0Ch]
  1D1C5E7A: F7 DA              neg         edx
  1D1C5E7C: F7 D8              neg         eax
  1D1C5E7E: 83 DA 00           sbb         edx,0
  1D1C5E81: 5B                 pop         ebx
  1D1C5E82: C2 10 00           ret         10h
  1D1C5E85: CC                 int         3
  1D1C5E86: CC                 int         3
  1D1C5E87: CC                 int         3
  1D1C5E88: CC                 int         3
  1D1C5E89: CC                 int         3
  1D1C5E8A: CC                 int         3
  1D1C5E8B: CC                 int         3
  1D1C5E8C: CC                 int         3
  1D1C5E8D: CC                 int         3
  1D1C5E8E: CC                 int         3
  1D1C5E8F: CC                 int         3
  1D1C5E90: 53                 push        ebx
  1D1C5E91: 56                 push        esi
  1D1C5E92: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1D1C5E96: 0B C0              or          eax,eax
  1D1C5E98: 75 18              jne         1D1C5EB2
  1D1C5E9A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1D1C5E9E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1D1C5EA2: 33 D2              xor         edx,edx
  1D1C5EA4: F7 F1              div         eax,ecx
  1D1C5EA6: 8B D8              mov         ebx,eax
  1D1C5EA8: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C5EAC: F7 F1              div         eax,ecx
  1D1C5EAE: 8B D3              mov         edx,ebx
  1D1C5EB0: EB 41              jmp         1D1C5EF3
  1D1C5EB2: 8B C8              mov         ecx,eax
  1D1C5EB4: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1D1C5EB8: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1D1C5EBC: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1D1C5EC0: D1 E9              shr         ecx,1
  1D1C5EC2: D1 DB              rcr         ebx,1
  1D1C5EC4: D1 EA              shr         edx,1
  1D1C5EC6: D1 D8              rcr         eax,1
  1D1C5EC8: 0B C9              or          ecx,ecx
  1D1C5ECA: 75 F4              jne         1D1C5EC0
  1D1C5ECC: F7 F3              div         eax,ebx
  1D1C5ECE: 8B F0              mov         esi,eax
  1D1C5ED0: F7 64 24 18        mul         eax,dword ptr [esp+18h]
  1D1C5ED4: 8B C8              mov         ecx,eax
  1D1C5ED6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1D1C5EDA: F7 E6              mul         eax,esi
  1D1C5EDC: 03 D1              add         edx,ecx
  1D1C5EDE: 72 0E              jb          1D1C5EEE
  1D1C5EE0: 3B 54 24 10        cmp         edx,dword ptr [esp+10h]
  1D1C5EE4: 77 08              ja          1D1C5EEE
  1D1C5EE6: 72 07              jb          1D1C5EEF
  1D1C5EE8: 3B 44 24 0C        cmp         eax,dword ptr [esp+0Ch]
  1D1C5EEC: 76 01              jbe         1D1C5EEF
  1D1C5EEE: 4E                 dec         esi
  1D1C5EEF: 33 D2              xor         edx,edx
  1D1C5EF1: 8B C6              mov         eax,esi
  1D1C5EF3: 5E                 pop         esi
  1D1C5EF4: 5B                 pop         ebx
  1D1C5EF5: C2 10 00           ret         10h
  1D1C5EF8: CC                 int         3
  1D1C5EF9: CC                 int         3
  1D1C5EFA: CC                 int         3
  1D1C5EFB: CC                 int         3
  1D1C5EFC: CC                 int         3
  1D1C5EFD: CC                 int         3
  1D1C5EFE: CC                 int         3
  1D1C5EFF: CC                 int         3
  1D1C5F00: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5F04: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1D1C5F08: 0B C8              or          ecx,eax
  1D1C5F0A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1D1C5F0E: 75 09              jne         1D1C5F19
  1D1C5F10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1D1C5F14: F7 E1              mul         eax,ecx
  1D1C5F16: C2 10 00           ret         10h
  1D1C5F19: 53                 push        ebx
  1D1C5F1A: F7 E1              mul         eax,ecx
  1D1C5F1C: 8B D8              mov         ebx,eax
  1D1C5F1E: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5F22: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  1D1C5F26: 03 D8              add         ebx,eax
  1D1C5F28: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1D1C5F2C: F7 E1              mul         eax,ecx
  1D1C5F2E: 03 D3              add         edx,ebx
  1D1C5F30: 5B                 pop         ebx
  1D1C5F31: C2 10 00           ret         10h
  1D1C5F34: CC                 int         3
  1D1C5F35: CC                 int         3
  1D1C5F36: CC                 int         3
  1D1C5F37: CC                 int         3
  1D1C5F38: CC                 int         3
  1D1C5F39: CC                 int         3
  1D1C5F3A: CC                 int         3
  1D1C5F3B: CC                 int         3
  1D1C5F3C: CC                 int         3
  1D1C5F3D: CC                 int         3
  1D1C5F3E: CC                 int         3
  1D1C5F3F: CC                 int         3
  1D1C5F40: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C5F43: E9 58 B7 FF FF     jmp         1D1C16A0
  1D1C5F48: B8 B8 75 1C 1D     mov         eax,1D1C75B8h
  1D1C5F4D: E9 90 FE FF FF     jmp         1D1C5DE2
  1D1C5F52: CC                 int         3
  1D1C5F53: CC                 int         3
  1D1C5F54: CC                 int         3
  1D1C5F55: CC                 int         3
  1D1C5F56: CC                 int         3
  1D1C5F57: CC                 int         3
  1D1C5F58: CC                 int         3
  1D1C5F59: CC                 int         3
  1D1C5F5A: CC                 int         3
  1D1C5F5B: CC                 int         3
  1D1C5F5C: CC                 int         3
  1D1C5F5D: CC                 int         3
  1D1C5F5E: CC                 int         3
  1D1C5F5F: CC                 int         3
  1D1C5F60: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C5F63: E9 88 BB FF FF     jmp         1D1C1AF0
  1D1C5F68: B8 E0 75 1C 1D     mov         eax,1D1C75E0h
  1D1C5F6D: E9 70 FE FF FF     jmp         1D1C5DE2
  1D1C5F72: CC                 int         3
  1D1C5F73: CC                 int         3
  1D1C5F74: CC                 int         3
  1D1C5F75: CC                 int         3
  1D1C5F76: CC                 int         3
  1D1C5F77: CC                 int         3
  1D1C5F78: CC                 int         3
  1D1C5F79: CC                 int         3
  1D1C5F7A: CC                 int         3
  1D1C5F7B: CC                 int         3
  1D1C5F7C: CC                 int         3
  1D1C5F7D: CC                 int         3
  1D1C5F7E: CC                 int         3
  1D1C5F7F: CC                 int         3
  1D1C5F80: 8D 4D 08           lea         ecx,[ebp+8]
  1D1C5F83: E9 68 BB FF FF     jmp         1D1C1AF0
  1D1C5F88: B8 08 76 1C 1D     mov         eax,1D1C7608h
  1D1C5F8D: E9 50 FE FF FF     jmp         1D1C5DE2
  1D1C5F92: CC                 int         3
  1D1C5F93: CC                 int         3
  1D1C5F94: CC                 int         3
  1D1C5F95: CC                 int         3
  1D1C5F96: CC                 int         3
  1D1C5F97: CC                 int         3
  1D1C5F98: CC                 int         3
  1D1C5F99: CC                 int         3
  1D1C5F9A: CC                 int         3
  1D1C5F9B: CC                 int         3
  1D1C5F9C: CC                 int         3
  1D1C5F9D: CC                 int         3
  1D1C5F9E: CC                 int         3
  1D1C5F9F: CC                 int         3
  1D1C5FA0: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C5FA3: E9 48 BB FF FF     jmp         1D1C1AF0
  1D1C5FA8: B8 30 76 1C 1D     mov         eax,1D1C7630h
  1D1C5FAD: E9 30 FE FF FF     jmp         1D1C5DE2
  1D1C5FB2: CC                 int         3
  1D1C5FB3: CC                 int         3
  1D1C5FB4: CC                 int         3
  1D1C5FB5: CC                 int         3
  1D1C5FB6: CC                 int         3
  1D1C5FB7: CC                 int         3
  1D1C5FB8: CC                 int         3
  1D1C5FB9: CC                 int         3
  1D1C5FBA: CC                 int         3
  1D1C5FBB: CC                 int         3
  1D1C5FBC: CC                 int         3
  1D1C5FBD: CC                 int         3
  1D1C5FBE: CC                 int         3
  1D1C5FBF: CC                 int         3
  1D1C5FC0: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C5FC3: E9 28 BB FF FF     jmp         1D1C1AF0
  1D1C5FC8: B8 58 76 1C 1D     mov         eax,1D1C7658h
  1D1C5FCD: E9 10 FE FF FF     jmp         1D1C5DE2
  1D1C5FD2: CC                 int         3
  1D1C5FD3: CC                 int         3
  1D1C5FD4: CC                 int         3
  1D1C5FD5: CC                 int         3
  1D1C5FD6: CC                 int         3
  1D1C5FD7: CC                 int         3
  1D1C5FD8: CC                 int         3
  1D1C5FD9: CC                 int         3
  1D1C5FDA: CC                 int         3
  1D1C5FDB: CC                 int         3
  1D1C5FDC: CC                 int         3
  1D1C5FDD: CC                 int         3
  1D1C5FDE: CC                 int         3
  1D1C5FDF: CC                 int         3
  1D1C5FE0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C5FE3: 50                 push        eax
  1D1C5FE4: E8 ED FD FF FF     call        1D1C5DD6
  1D1C5FE9: 59                 pop         ecx
  1D1C5FEA: C3                 ret
  1D1C5FEB: B8 80 76 1C 1D     mov         eax,1D1C7680h
  1D1C5FF0: E9 ED FD FF FF     jmp         1D1C5DE2
  1D1C5FF5: CC                 int         3
  1D1C5FF6: CC                 int         3
  1D1C5FF7: CC                 int         3
  1D1C5FF8: CC                 int         3
  1D1C5FF9: CC                 int         3
  1D1C5FFA: CC                 int         3
  1D1C5FFB: CC                 int         3
  1D1C5FFC: CC                 int         3
  1D1C5FFD: CC                 int         3
  1D1C5FFE: CC                 int         3
  1D1C5FFF: CC                 int         3
  1D1C6000: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C6003: E9 E8 BA FF FF     jmp         1D1C1AF0
  1D1C6008: B8 A8 76 1C 1D     mov         eax,1D1C76A8h
  1D1C600D: E9 D0 FD FF FF     jmp         1D1C5DE2
  1D1C6012: CC                 int         3
  1D1C6013: CC                 int         3
  1D1C6014: CC                 int         3
  1D1C6015: CC                 int         3
  1D1C6016: CC                 int         3
  1D1C6017: CC                 int         3
  1D1C6018: CC                 int         3
  1D1C6019: CC                 int         3
  1D1C601A: CC                 int         3
  1D1C601B: CC                 int         3
  1D1C601C: CC                 int         3
  1D1C601D: CC                 int         3
  1D1C601E: CC                 int         3
  1D1C601F: CC                 int         3
  1D1C6020: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6023: 83 C1 18           add         ecx,18h
  1D1C6026: E9 85 C2 FF FF     jmp         1D1C22B0
  1D1C602B: B8 D0 76 1C 1D     mov         eax,1D1C76D0h
  1D1C6030: E9 AD FD FF FF     jmp         1D1C5DE2
  1D1C6035: CC                 int         3
  1D1C6036: CC                 int         3
  1D1C6037: CC                 int         3
  1D1C6038: CC                 int         3
  1D1C6039: CC                 int         3
  1D1C603A: CC                 int         3
  1D1C603B: CC                 int         3
  1D1C603C: CC                 int         3
  1D1C603D: CC                 int         3
  1D1C603E: CC                 int         3
  1D1C603F: CC                 int         3
  1D1C6040: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6043: 83 C1 18           add         ecx,18h
  1D1C6046: E9 65 C2 FF FF     jmp         1D1C22B0
  1D1C604B: B8 F8 76 1C 1D     mov         eax,1D1C76F8h
  1D1C6050: E9 8D FD FF FF     jmp         1D1C5DE2
  1D1C6055: CC                 int         3
  1D1C6056: CC                 int         3
  1D1C6057: CC                 int         3
  1D1C6058: CC                 int         3
  1D1C6059: CC                 int         3
  1D1C605A: CC                 int         3
  1D1C605B: CC                 int         3
  1D1C605C: CC                 int         3
  1D1C605D: CC                 int         3
  1D1C605E: CC                 int         3
  1D1C605F: CC                 int         3
  1D1C6060: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C6063: 50                 push        eax
  1D1C6064: E8 6D FD FF FF     call        1D1C5DD6
  1D1C6069: 59                 pop         ecx
  1D1C606A: C3                 ret
  1D1C606B: B8 20 77 1C 1D     mov         eax,1D1C7720h
  1D1C6070: E9 6D FD FF FF     jmp         1D1C5DE2
  1D1C6075: CC                 int         3
  1D1C6076: CC                 int         3
  1D1C6077: CC                 int         3
  1D1C6078: CC                 int         3
  1D1C6079: CC                 int         3
  1D1C607A: CC                 int         3
  1D1C607B: CC                 int         3
  1D1C607C: CC                 int         3
  1D1C607D: CC                 int         3
  1D1C607E: CC                 int         3
  1D1C607F: CC                 int         3
  1D1C6080: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C6083: 50                 push        eax
  1D1C6084: E8 4D FD FF FF     call        1D1C5DD6
  1D1C6089: 59                 pop         ecx
  1D1C608A: C3                 ret
  1D1C608B: B8 48 77 1C 1D     mov         eax,1D1C7748h
  1D1C6090: E9 4D FD FF FF     jmp         1D1C5DE2
  1D1C6095: CC                 int         3
  1D1C6096: CC                 int         3
  1D1C6097: CC                 int         3
  1D1C6098: CC                 int         3
  1D1C6099: CC                 int         3
  1D1C609A: CC                 int         3
  1D1C609B: CC                 int         3
  1D1C609C: CC                 int         3
  1D1C609D: CC                 int         3
  1D1C609E: CC                 int         3
  1D1C609F: CC                 int         3
  1D1C60A0: 8D 8D 64 FF FF FF  lea         ecx,[ebp+FFFFFF64h]
  1D1C60A6: E9 05 F2 FF FF     jmp         1D1C52B0
  1D1C60AB: B8 70 77 1C 1D     mov         eax,1D1C7770h
  1D1C60B0: E9 2D FD FF FF     jmp         1D1C5DE2
  1D1C60B5: CC                 int         3
  1D1C60B6: CC                 int         3
  1D1C60B7: CC                 int         3
  1D1C60B8: CC                 int         3
  1D1C60B9: CC                 int         3
  1D1C60BA: CC                 int         3
  1D1C60BB: CC                 int         3
  1D1C60BC: CC                 int         3
  1D1C60BD: CC                 int         3
  1D1C60BE: CC                 int         3
  1D1C60BF: CC                 int         3
  1D1C60C0: 8D 4D AC           lea         ecx,[ebp-54h]
  1D1C60C3: E9 E8 F1 FF FF     jmp         1D1C52B0
  1D1C60C8: B8 98 77 1C 1D     mov         eax,1D1C7798h
  1D1C60CD: E9 10 FD FF FF     jmp         1D1C5DE2
  1D1C60D2: CC                 int         3
  1D1C60D3: CC                 int         3
  1D1C60D4: CC                 int         3
  1D1C60D5: CC                 int         3
  1D1C60D6: CC                 int         3
  1D1C60D7: CC                 int         3
  1D1C60D8: CC                 int         3
  1D1C60D9: CC                 int         3
  1D1C60DA: CC                 int         3
  1D1C60DB: CC                 int         3
  1D1C60DC: CC                 int         3
  1D1C60DD: CC                 int         3
  1D1C60DE: CC                 int         3
  1D1C60DF: CC                 int         3
  1D1C60E0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C60E3: E9 B8 B5 FF FF     jmp         1D1C16A0
  1D1C60E8: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C60EB: 83 C1 34           add         ecx,34h
  1D1C60EE: E9 BD F1 FF FF     jmp         1D1C52B0
  1D1C60F3: B8 C0 77 1C 1D     mov         eax,1D1C77C0h
  1D1C60F8: E9 E5 FC FF FF     jmp         1D1C5DE2
  1D1C60FD: CC                 int         3
  1D1C60FE: CC                 int         3
  1D1C60FF: CC                 int         3
  1D1C6100: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6103: E9 98 B5 FF FF     jmp         1D1C16A0
  1D1C6108: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C610B: 83 C1 34           add         ecx,34h
  1D1C610E: E9 9D F1 FF FF     jmp         1D1C52B0
  1D1C6113: B8 F0 77 1C 1D     mov         eax,1D1C77F0h
  1D1C6118: E9 C5 FC FF FF     jmp         1D1C5DE2
  1D1C611D: CC                 int         3
  1D1C611E: CC                 int         3
  1D1C611F: CC                 int         3
  1D1C6120: 8D 4D 08           lea         ecx,[ebp+8]
  1D1C6123: E9 C8 B9 FF FF     jmp         1D1C1AF0
  1D1C6128: B8 20 78 1C 1D     mov         eax,1D1C7820h
  1D1C612D: E9 B0 FC FF FF     jmp         1D1C5DE2
  1D1C6132: CC                 int         3
  1D1C6133: CC                 int         3
  1D1C6134: CC                 int         3
  1D1C6135: CC                 int         3
  1D1C6136: CC                 int         3
  1D1C6137: CC                 int         3
  1D1C6138: CC                 int         3
  1D1C6139: CC                 int         3
  1D1C613A: CC                 int         3
  1D1C613B: CC                 int         3
  1D1C613C: CC                 int         3
  1D1C613D: CC                 int         3
  1D1C613E: CC                 int         3
  1D1C613F: CC                 int         3
  1D1C6140: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C6143: E9 A8 B9 FF FF     jmp         1D1C1AF0
  1D1C6148: B8 48 78 1C 1D     mov         eax,1D1C7848h
  1D1C614D: E9 90 FC FF FF     jmp         1D1C5DE2
  1D1C6152: CC                 int         3
  1D1C6153: CC                 int         3
  1D1C6154: CC                 int         3
  1D1C6155: CC                 int         3
  1D1C6156: CC                 int         3
  1D1C6157: CC                 int         3
  1D1C6158: CC                 int         3
  1D1C6159: CC                 int         3
  1D1C615A: CC                 int         3
  1D1C615B: CC                 int         3
  1D1C615C: CC                 int         3
  1D1C615D: CC                 int         3
  1D1C615E: CC                 int         3
  1D1C615F: CC                 int         3
  1D1C6160: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C6163: E9 88 B9 FF FF     jmp         1D1C1AF0
  1D1C6168: B8 70 78 1C 1D     mov         eax,1D1C7870h
  1D1C616D: E9 70 FC FF FF     jmp         1D1C5DE2
  1D1C6172: CC                 int         3
  1D1C6173: CC                 int         3
  1D1C6174: CC                 int         3
  1D1C6175: CC                 int         3
  1D1C6176: CC                 int         3
  1D1C6177: CC                 int         3
  1D1C6178: CC                 int         3
  1D1C6179: CC                 int         3
  1D1C617A: CC                 int         3
  1D1C617B: CC                 int         3
  1D1C617C: CC                 int         3
  1D1C617D: CC                 int         3
  1D1C617E: CC                 int         3
  1D1C617F: CC                 int         3
  1D1C6180: 8D 4D 08           lea         ecx,[ebp+8]
  1D1C6183: E9 68 B9 FF FF     jmp         1D1C1AF0
  1D1C6188: B8 98 78 1C 1D     mov         eax,1D1C7898h
  1D1C618D: E9 50 FC FF FF     jmp         1D1C5DE2
  1D1C6192: CC                 int         3
  1D1C6193: CC                 int         3
  1D1C6194: CC                 int         3
  1D1C6195: CC                 int         3
  1D1C6196: CC                 int         3
  1D1C6197: CC                 int         3
  1D1C6198: CC                 int         3
  1D1C6199: CC                 int         3
  1D1C619A: CC                 int         3
  1D1C619B: CC                 int         3
  1D1C619C: CC                 int         3
  1D1C619D: CC                 int         3
  1D1C619E: CC                 int         3
  1D1C619F: CC                 int         3
  1D1C61A0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1D1C61A3: 50                 push        eax
  1D1C61A4: E8 2D FC FF FF     call        1D1C5DD6
  1D1C61A9: 59                 pop         ecx
  1D1C61AA: C3                 ret
  1D1C61AB: B8 C0 78 1C 1D     mov         eax,1D1C78C0h
  1D1C61B0: E9 2D FC FF FF     jmp         1D1C5DE2
  1D1C61B5: CC                 int         3
  1D1C61B6: CC                 int         3
  1D1C61B7: CC                 int         3
  1D1C61B8: CC                 int         3
  1D1C61B9: CC                 int         3
  1D1C61BA: CC                 int         3
  1D1C61BB: CC                 int         3
  1D1C61BC: CC                 int         3
  1D1C61BD: CC                 int         3
  1D1C61BE: CC                 int         3
  1D1C61BF: CC                 int         3
  1D1C61C0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C61C3: E9 C8 C9 FF FF     jmp         1D1C2B90
  1D1C61C8: B8 E8 78 1C 1D     mov         eax,1D1C78E8h
  1D1C61CD: E9 10 FC FF FF     jmp         1D1C5DE2
  1D1C61D2: CC                 int         3
  1D1C61D3: CC                 int         3
  1D1C61D4: CC                 int         3
  1D1C61D5: CC                 int         3
  1D1C61D6: CC                 int         3
  1D1C61D7: CC                 int         3
  1D1C61D8: CC                 int         3
  1D1C61D9: CC                 int         3
  1D1C61DA: CC                 int         3
  1D1C61DB: CC                 int         3
  1D1C61DC: CC                 int         3
  1D1C61DD: CC                 int         3
  1D1C61DE: CC                 int         3
  1D1C61DF: CC                 int         3
  1D1C61E0: 8D 4D 08           lea         ecx,[ebp+8]
  1D1C61E3: E9 08 B9 FF FF     jmp         1D1C1AF0
  1D1C61E8: B8 10 79 1C 1D     mov         eax,1D1C7910h
  1D1C61ED: E9 F0 FB FF FF     jmp         1D1C5DE2
  1D1C61F2: CC                 int         3
  1D1C61F3: CC                 int         3
  1D1C61F4: CC                 int         3
  1D1C61F5: CC                 int         3
  1D1C61F6: CC                 int         3
  1D1C61F7: CC                 int         3
  1D1C61F8: CC                 int         3
  1D1C61F9: CC                 int         3
  1D1C61FA: CC                 int         3
  1D1C61FB: CC                 int         3
  1D1C61FC: CC                 int         3
  1D1C61FD: CC                 int         3
  1D1C61FE: CC                 int         3
  1D1C61FF: CC                 int         3
  1D1C6200: 8D 4D 08           lea         ecx,[ebp+8]
  1D1C6203: E9 E8 B8 FF FF     jmp         1D1C1AF0
  1D1C6208: B8 38 79 1C 1D     mov         eax,1D1C7938h
  1D1C620D: E9 D0 FB FF FF     jmp         1D1C5DE2
  1D1C6212: CC                 int         3
  1D1C6213: CC                 int         3
  1D1C6214: CC                 int         3
  1D1C6215: CC                 int         3
  1D1C6216: CC                 int         3
  1D1C6217: CC                 int         3
  1D1C6218: CC                 int         3
  1D1C6219: CC                 int         3
  1D1C621A: CC                 int         3
  1D1C621B: CC                 int         3
  1D1C621C: CC                 int         3
  1D1C621D: CC                 int         3
  1D1C621E: CC                 int         3
  1D1C621F: CC                 int         3
  1D1C6220: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6223: E9 D8 B8 FF FF     jmp         1D1C1B00
  1D1C6228: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C622B: 83 C1 5C           add         ecx,5Ch
  1D1C622E: E9 FD DC FF FF     jmp         1D1C3F30
  1D1C6233: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6236: 83 C1 74           add         ecx,74h
  1D1C6239: E9 F2 DC FF FF     jmp         1D1C3F30
  1D1C623E: B8 60 79 1C 1D     mov         eax,1D1C7960h
  1D1C6243: E9 9A FB FF FF     jmp         1D1C5DE2
  1D1C6248: CC                 int         3
  1D1C6249: CC                 int         3
  1D1C624A: CC                 int         3
  1D1C624B: CC                 int         3
  1D1C624C: CC                 int         3
  1D1C624D: CC                 int         3
  1D1C624E: CC                 int         3
  1D1C624F: CC                 int         3
  1D1C6250: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1D1C6253: 50                 push        eax
  1D1C6254: E8 7D FB FF FF     call        1D1C5DD6
  1D1C6259: 59                 pop         ecx
  1D1C625A: C3                 ret
  1D1C625B: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1D1C625E: 50                 push        eax
  1D1C625F: E8 72 FB FF FF     call        1D1C5DD6
  1D1C6264: 59                 pop         ecx
  1D1C6265: C3                 ret
  1D1C6266: B8 98 79 1C 1D     mov         eax,1D1C7998h
  1D1C626B: E9 72 FB FF FF     jmp         1D1C5DE2
  1D1C6270: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C6273: E9 78 B8 FF FF     jmp         1D1C1AF0
  1D1C6278: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C627B: E9 70 B8 FF FF     jmp         1D1C1AF0
  1D1C6280: B8 C8 79 1C 1D     mov         eax,1D1C79C8h
  1D1C6285: E9 58 FB FF FF     jmp         1D1C5DE2
  1D1C628A: CC                 int         3
  1D1C628B: CC                 int         3
  1D1C628C: CC                 int         3
  1D1C628D: CC                 int         3
  1D1C628E: CC                 int         3
  1D1C628F: CC                 int         3
  1D1C6290: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C6293: E9 58 B8 FF FF     jmp         1D1C1AF0
  1D1C6298: 8D 4D F0           lea         ecx,[ebp-10h]
  1D1C629B: E9 50 B8 FF FF     jmp         1D1C1AF0
  1D1C62A0: B8 F8 79 1C 1D     mov         eax,1D1C79F8h
  1D1C62A5: E9 38 FB FF FF     jmp         1D1C5DE2
  1D1C62AA: CC                 int         3
  1D1C62AB: CC                 int         3
  1D1C62AC: CC                 int         3
  1D1C62AD: CC                 int         3
  1D1C62AE: CC                 int         3
  1D1C62AF: CC                 int         3
  1D1C62B0: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C62B3: E9 38 B8 FF FF     jmp         1D1C1AF0
  1D1C62B8: B8 28 7A 1C 1D     mov         eax,1D1C7A28h
  1D1C62BD: E9 20 FB FF FF     jmp         1D1C5DE2
  1D1C62C2: CC                 int         3
  1D1C62C3: CC                 int         3
  1D1C62C4: CC                 int         3
  1D1C62C5: CC                 int         3
  1D1C62C6: CC                 int         3
  1D1C62C7: CC                 int         3
  1D1C62C8: CC                 int         3
  1D1C62C9: CC                 int         3
  1D1C62CA: CC                 int         3
  1D1C62CB: CC                 int         3
  1D1C62CC: CC                 int         3
  1D1C62CD: CC                 int         3
  1D1C62CE: CC                 int         3
  1D1C62CF: CC                 int         3
  1D1C62D0: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C62D3: E9 18 B8 FF FF     jmp         1D1C1AF0
  1D1C62D8: B8 50 7A 1C 1D     mov         eax,1D1C7A50h
  1D1C62DD: E9 00 FB FF FF     jmp         1D1C5DE2
  1D1C62E2: CC                 int         3
  1D1C62E3: CC                 int         3
  1D1C62E4: CC                 int         3
  1D1C62E5: CC                 int         3
  1D1C62E6: CC                 int         3
  1D1C62E7: CC                 int         3
  1D1C62E8: CC                 int         3
  1D1C62E9: CC                 int         3
  1D1C62EA: CC                 int         3
  1D1C62EB: CC                 int         3
  1D1C62EC: CC                 int         3
  1D1C62ED: CC                 int         3
  1D1C62EE: CC                 int         3
  1D1C62EF: CC                 int         3
  1D1C62F0: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C62F3: E9 F8 B7 FF FF     jmp         1D1C1AF0
  1D1C62F8: B8 78 7A 1C 1D     mov         eax,1D1C7A78h
  1D1C62FD: E9 E0 FA FF FF     jmp         1D1C5DE2
  1D1C6302: CC                 int         3
  1D1C6303: CC                 int         3
  1D1C6304: CC                 int         3
  1D1C6305: CC                 int         3
  1D1C6306: CC                 int         3
  1D1C6307: CC                 int         3
  1D1C6308: CC                 int         3
  1D1C6309: CC                 int         3
  1D1C630A: CC                 int         3
  1D1C630B: CC                 int         3
  1D1C630C: CC                 int         3
  1D1C630D: CC                 int         3
  1D1C630E: CC                 int         3
  1D1C630F: CC                 int         3
  1D1C6310: 8D 4D 04           lea         ecx,[ebp+4]
  1D1C6313: E9 D8 B7 FF FF     jmp         1D1C1AF0
  1D1C6318: B8 A0 7A 1C 1D     mov         eax,1D1C7AA0h
  1D1C631D: E9 C0 FA FF FF     jmp         1D1C5DE2
  1D1C6322: CC                 int         3
  1D1C6323: CC                 int         3
  1D1C6324: CC                 int         3
  1D1C6325: CC                 int         3
  1D1C6326: CC                 int         3
  1D1C6327: CC                 int         3
  1D1C6328: CC                 int         3
  1D1C6329: CC                 int         3
  1D1C632A: CC                 int         3
  1D1C632B: CC                 int         3
  1D1C632C: CC                 int         3
  1D1C632D: CC                 int         3
  1D1C632E: CC                 int         3
  1D1C632F: CC                 int         3
  1D1C6330: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6333: E9 18 DC FF FF     jmp         1D1C3F50
  1D1C6338: B8 C8 7A 1C 1D     mov         eax,1D1C7AC8h
  1D1C633D: E9 A0 FA FF FF     jmp         1D1C5DE2
  1D1C6342: CC                 int         3
  1D1C6343: CC                 int         3
  1D1C6344: CC                 int         3
  1D1C6345: CC                 int         3
  1D1C6346: CC                 int         3
  1D1C6347: CC                 int         3
  1D1C6348: CC                 int         3
  1D1C6349: CC                 int         3
  1D1C634A: CC                 int         3
  1D1C634B: CC                 int         3
  1D1C634C: CC                 int         3
  1D1C634D: CC                 int         3
  1D1C634E: CC                 int         3
  1D1C634F: CC                 int         3
  1D1C6350: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1D1C6353: 83 C1 0C           add         ecx,0Ch
  1D1C6356: E9 55 FA FF FF     jmp         1D1C5DB0
  1D1C635B: B8 F0 7A 1C 1D     mov         eax,1D1C7AF0h
  1D1C6360: E9 7D FA FF FF     jmp         1D1C5DE2

SECTION HEADER #2
  .rdata name
     F76 virtual size
    7000 virtual address (1D1C7000 to 1D1C7F75)
    1000 size of raw data
    5800 file pointer to raw data (00005800 to 000067FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

  Section contains the following exports for BMPCapture.ax

    00000000 characteristics
    3B8C582A time date stamp Tue Aug 28 20:49:14 2001
        0.00 version
           1 ordinal base
           4 number of functions
           4 number of names

    ordinal hint RVA      name

          1    0 00001890 DllCanUnloadNow
          2    1 000017A0 DllGetClassObject
          3    2 00001561 DllRegisterServer
          4    3 00001569 DllUnregisterServer

  Section contains the following imports:

    MSVCRT.dll
              1D1C7058 Import Address Table
              1D1C7BE8 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   10 ??3@YAXPAX@Z
                    F ??2@YAPAXI@Z
                   49 __CxxFrameHandler
                  192 _purecall

    KERNEL32.dll
              1D1C7020 Import Address Table
              1D1C7BB0 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   55 DeleteCriticalSection
                   66 EnterCriticalSection
                  1AA InitializeCriticalSection
                  1C1 LeaveCriticalSection
                   5D DisableThreadLibraryCalls
                  1B0 InterlockedIncrement
                  1AD InterlockedDecrement
                  175 GetVersionExA
                   B4 FreeLibrary
                  308 lstrlenA
                  1E4 MultiByteToWideChar
                  11A GetLastError
                  124 GetModuleFileNameA

    ADVAPI32.dll
              1D1C7000 Import Address Table
              1D1C7B90 Import Name Table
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
              1D1C706C Import Address Table
              1D1C7BFC Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  2AC wsprintfA

    ole32.dll
              1D1C7074 Import Address Table
              1D1C7C04 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   4E CoTaskMemAlloc
                   2D CoInitialize
                   53 CoUninitialize
                    D CoCreateInstance
                   16 CoFreeUnusedLibraries
                   4F CoTaskMemFree
                  10D StringFromGUID2

SECTION HEADER #3
   .data name
     14C virtual size
    8000 virtual address (1D1C8000 to 1D1C814B)
     200 size of raw data
    6800 file pointer to raw data (00006800 to 000069FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
C0000040 flags
         Initialized Data
         Read Write

SECTION HEADER #4
  .reloc name
     A1E virtual size
    9000 virtual address (1D1C9000 to 1D1C9A1D)
     C00 size of raw data
    6A00 file pointer to raw data (00006A00 to 000075FF)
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
        6000 .text
