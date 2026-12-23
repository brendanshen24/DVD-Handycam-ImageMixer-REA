Microsoft (R) COFF/PE Dumper Version 14.42.34435.0
Copyright (C) Microsoft Corporation.  All rights reserved.


Dump of file C:\Users\speak\.gemini\antigravity\scratch\xp_extract\Program Files\PIXELA\ImageMixer\px_ac3dec.ax

PE signature found

File Type: DLL

FILE HEADER VALUES
             14C machine (x86)
               5 number of sections
        3E9D0ADA time date stamp Wed Apr 16 01:48:42 2003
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
            B000 size of code
            A000 size of initialized data
               0 size of uninitialized data
            1E40 entry point (10001E40)
            1000 base of code
            C000 base of data
        10000000 image base (10000000 to 10015FFF)
            1000 section alignment
            1000 file alignment
            4.00 operating system version
            0.00 image version
            4.00 subsystem version
               0 Win32 version
           16000 size of image
            1000 size of headers
           1C587 checksum
               2 subsystem (Windows GUI)
               0 DLL characteristics
          200000 size of stack reserve
          200000 size of stack commit
          100000 size of heap reserve
            1000 size of heap commit
               0 loader flags
              10 number of directories
           12060 [      A5] RVA [size] of Export Directory
           11738 [      C8] RVA [size] of Import Directory
           14000 [     618] RVA [size] of Resource Directory
               0 [       0] RVA [size] of Exception Directory
               0 [       0] RVA [size] of Certificates Directory
           15000 [     9A4] RVA [size] of Base Relocation Directory
               0 [       0] RVA [size] of Debug Directory
               0 [       0] RVA [size] of Architecture Directory
               0 [       0] RVA [size] of Global Pointer Directory
               0 [       0] RVA [size] of Thread Storage Directory
               0 [       0] RVA [size] of Load Configuration Directory
               0 [       0] RVA [size] of Bound Import Directory
            C000 [     194] RVA [size] of Import Address Table Directory
               0 [       0] RVA [size] of Delay Import Directory
               0 [       0] RVA [size] of COM Descriptor Directory
               0 [       0] RVA [size] of Reserved Directory


SECTION HEADER #1
   .text name
    AE85 virtual size
    1000 virtual address (10001000 to 1000BE84)
    B000 size of raw data
    1000 file pointer to raw data (00001000 to 0000BFFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
60000020 flags
         Code
         Execute Read

  10001000: 56                 push        esi
  10001001: 68 C0 C2 00 10     push        1000C2C0h
  10001006: FF 74 24 10        push        dword ptr [esp+10h]
  1000100A: 8B F1              mov         esi,ecx
  1000100C: FF 74 24 10        push        dword ptr [esp+10h]
  10001010: E8 5B 5B 00 00     call        10006B70
  10001015: 33 C0              xor         eax,eax
  10001017: C7 86 A0 00 00 00  mov         dword ptr [esi+000000A0h],3
            03 00 00 00
  10001021: 89 86 A8 00 00 00  mov         dword ptr [esi+000000A8h],eax
  10001027: 89 86 AC 00 00 00  mov         dword ptr [esi+000000ACh],eax
  1000102D: 89 86 B0 00 00 00  mov         dword ptr [esi+000000B0h],eax
  10001033: C7 86 A4 00 00 00  mov         dword ptr [esi+000000A4h],1
            01 00 00 00
  1000103D: C7 06 4C C3 00 10  mov         dword ptr [esi],1000C34Ch
  10001043: C7 46 0C 10 C3 00  mov         dword ptr [esi+0Ch],1000C310h
            10
  1000104A: C7 46 10 FC C2 00  mov         dword ptr [esi+10h],1000C2FCh
            10
  10001051: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],1000C2E0h
            E0 C2 00 10
  1000105B: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],1000C2D0h
            D0 C2 00 10
  10001065: 8B C6              mov         eax,esi
  10001067: 5E                 pop         esi
  10001068: C2 0C 00           ret         0Ch
  1000106B: 33 C0              xor         eax,eax
  1000106D: C3                 ret
  1000106E: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001072: FF 74 24 0C        push        dword ptr [esp+0Ch]
  10001076: 8B 40 F8           mov         eax,dword ptr [eax-8]
  10001079: FF 74 24 0C        push        dword ptr [esp+0Ch]
  1000107D: 8B 08              mov         ecx,dword ptr [eax]
  1000107F: 50                 push        eax
  10001080: FF 11              call        dword ptr [ecx]
  10001082: C2 0C 00           ret         0Ch
  10001085: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001089: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1000108C: 50                 push        eax
  1000108D: 8B 08              mov         ecx,dword ptr [eax]
  1000108F: FF 51 04           call        dword ptr [ecx+4]
  10001092: C2 04 00           ret         4
  10001095: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001099: 8B 40 F8           mov         eax,dword ptr [eax-8]
  1000109C: 50                 push        eax
  1000109D: 8B 08              mov         ecx,dword ptr [eax]
  1000109F: FF 51 08           call        dword ptr [ecx+8]
  100010A2: C2 04 00           ret         4
  100010A5: 56                 push        esi
  100010A6: 8B F1              mov         esi,ecx
  100010A8: E8 14 00 00 00     call        100010C1
  100010AD: F6 44 24 08 01     test        byte ptr [esp+8],1
  100010B2: 74 07              je          100010BB
  100010B4: 56                 push        esi
  100010B5: E8 36 A3 00 00     call        1000B3F0
  100010BA: 59                 pop         ecx
  100010BB: 8B C6              mov         eax,esi
  100010BD: 5E                 pop         esi
  100010BE: C2 04 00           ret         4
  100010C1: 56                 push        esi
  100010C2: 8B F1              mov         esi,ecx
  100010C4: 8B 86 A8 00 00 00  mov         eax,dword ptr [esi+000000A8h]
  100010CA: C7 06 4C C3 00 10  mov         dword ptr [esi],1000C34Ch
  100010D0: 85 C0              test        eax,eax
  100010D2: C7 46 0C 10 C3 00  mov         dword ptr [esi+0Ch],1000C310h
            10
  100010D9: C7 46 10 FC C2 00  mov         dword ptr [esi+10h],1000C2FCh
            10
  100010E0: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],1000C2E0h
            E0 C2 00 10
  100010EA: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],1000C2D0h
            D0 C2 00 10
  100010F4: 74 1A              je          10001110
  100010F6: 50                 push        eax
  100010F7: E8 54 A6 00 00     call        1000B750
  100010FC: FF B6 A8 00 00 00  push        dword ptr [esi+000000A8h]
  10001102: E8 43 A6 00 00     call        1000B74A
  10001107: 83 A6 A8 00 00 00  and         dword ptr [esi+000000A8h],0
            00
  1000110E: 59                 pop         ecx
  1000110F: 59                 pop         ecx
  10001110: 8B CE              mov         ecx,esi
  10001112: E8 A9 5A 00 00     call        10006BC0
  10001117: 5E                 pop         esi
  10001118: C3                 ret
  10001119: 56                 push        esi
  1000111A: 68 B8 00 00 00     push        0B8h
  1000111F: E8 D2 A2 00 00     call        1000B3F6
  10001124: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10001128: 59                 pop         ecx
  10001129: 85 C0              test        eax,eax
  1000112B: 74 10              je          1000113D
  1000112D: 56                 push        esi
  1000112E: 8B C8              mov         ecx,eax
  10001130: FF 74 24 0C        push        dword ptr [esp+0Ch]
  10001134: 6A 00              push        0
  10001136: E8 C5 FE FF FF     call        10001000
  1000113B: EB 02              jmp         1000113F
  1000113D: 33 C0              xor         eax,eax
  1000113F: 85 C0              test        eax,eax
  10001141: 75 06              jne         10001149
  10001143: C7 06 0E 00 07 80  mov         dword ptr [esi],8007000Eh
  10001149: 5E                 pop         esi
  1000114A: C2 08 00           ret         8
  1000114D: 55                 push        ebp
  1000114E: 8B EC              mov         ebp,esp
  10001150: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10001153: 56                 push        esi
  10001154: 85 C0              test        eax,eax
  10001156: 57                 push        edi
  10001157: 75 07              jne         10001160
  10001159: B8 03 40 00 80     mov         eax,80004003h
  1000115E: EB 53              jmp         100011B3
  10001160: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10001163: 6A 04              push        4
  10001165: 59                 pop         ecx
  10001166: BF A0 C2 00 10     mov         edi,1000C2A0h
  1000116B: 33 D2              xor         edx,edx
  1000116D: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000116F: 75 19              jne         1000118A
  10001171: 50                 push        eax
  10001172: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10001175: 8B C8              mov         ecx,eax
  10001177: 05 98 00 00 00     add         eax,98h
  1000117C: F7 D9              neg         ecx
  1000117E: 1B C9              sbb         ecx,ecx
  10001180: 23 C8              and         ecx,eax
  10001182: 51                 push        ecx
  10001183: E8 28 6B 00 00     call        10007CB0
  10001188: EB 29              jmp         100011B3
  1000118A: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000118D: 6A 04              push        4
  1000118F: 59                 pop         ecx
  10001190: BF EC 07 01 10     mov         edi,100107ECh
  10001195: 33 D2              xor         edx,edx
  10001197: 50                 push        eax
  10001198: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000119A: 75 0C              jne         100011A8
  1000119C: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000119F: 8B C8              mov         ecx,eax
  100011A1: 05 9C 00 00 00     add         eax,9Ch
  100011A6: EB D4              jmp         1000117C
  100011A8: FF 75 0C           push        dword ptr [ebp+0Ch]
  100011AB: FF 75 08           push        dword ptr [ebp+8]
  100011AE: E8 AD 11 00 00     call        10002360
  100011B3: 5F                 pop         edi
  100011B4: 5E                 pop         esi
  100011B5: 5D                 pop         ebp
  100011B6: C2 0C 00           ret         0Ch
  100011B9: FF 74 24 08        push        dword ptr [esp+8]
  100011BD: FF 74 24 08        push        dword ptr [esp+8]
  100011C1: E8 1B 01 00 00     call        100012E1
  100011C6: 85 C0              test        eax,eax
  100011C8: 7C 02              jl          100011CC
  100011CA: 33 C0              xor         eax,eax
  100011CC: C2 08 00           ret         8
  100011CF: 55                 push        ebp
  100011D0: 8B EC              mov         ebp,esp
  100011D2: 83 EC 28           sub         esp,28h
  100011D5: 53                 push        ebx
  100011D6: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  100011D9: 56                 push        esi
  100011DA: 57                 push        edi
  100011DB: 8B 03              mov         eax,dword ptr [ebx]
  100011DD: 53                 push        ebx
  100011DE: FF 50 2C           call        dword ptr [eax+2Ch]
  100011E1: 8D 4D FC           lea         ecx,[ebp-4]
  100011E4: 8B F0              mov         esi,eax
  100011E6: 8B 03              mov         eax,dword ptr [ebx]
  100011E8: 51                 push        ecx
  100011E9: 53                 push        ebx
  100011EA: FF 50 0C           call        dword ptr [eax+0Ch]
  100011ED: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  100011F0: 8D 55 F8           lea         edx,[ebp-8]
  100011F3: 52                 push        edx
  100011F4: 50                 push        eax
  100011F5: 8B 08              mov         ecx,dword ptr [eax]
  100011F7: FF 51 0C           call        dword ptr [ecx+0Ch]
  100011FA: 8B 7D F8           mov         edi,dword ptr [ebp-8]
  100011FD: 8B CE              mov         ecx,esi
  100011FF: 8B 75 FC           mov         esi,dword ptr [ebp-4]
  10001202: 8B C1              mov         eax,ecx
  10001204: C1 E9 02           shr         ecx,2
  10001207: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10001209: 8B C8              mov         ecx,eax
  1000120B: 83 E1 03           and         ecx,3
  1000120E: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10001210: 8B 03              mov         eax,dword ptr [ebx]
  10001212: 8D 4D F0           lea         ecx,[ebp-10h]
  10001215: 51                 push        ecx
  10001216: 8D 4D E8           lea         ecx,[ebp-18h]
  10001219: 51                 push        ecx
  1000121A: 53                 push        ebx
  1000121B: FF 50 14           call        dword ptr [eax+14h]
  1000121E: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10001221: 85 C0              test        eax,eax
  10001223: 75 0E              jne         10001233
  10001225: 8B 06              mov         eax,dword ptr [esi]
  10001227: 8D 4D F0           lea         ecx,[ebp-10h]
  1000122A: 51                 push        ecx
  1000122B: 8D 4D E8           lea         ecx,[ebp-18h]
  1000122E: 51                 push        ecx
  1000122F: 56                 push        esi
  10001230: FF 50 18           call        dword ptr [eax+18h]
  10001233: 8B 03              mov         eax,dword ptr [ebx]
  10001235: 8D 4D E0           lea         ecx,[ebp-20h]
  10001238: 51                 push        ecx
  10001239: 8D 4D D8           lea         ecx,[ebp-28h]
  1000123C: 51                 push        ecx
  1000123D: 53                 push        ebx
  1000123E: FF 50 44           call        dword ptr [eax+44h]
  10001241: 85 C0              test        eax,eax
  10001243: 75 0E              jne         10001253
  10001245: 8B 06              mov         eax,dword ptr [esi]
  10001247: 8D 4D E0           lea         ecx,[ebp-20h]
  1000124A: 51                 push        ecx
  1000124B: 8D 4D D8           lea         ecx,[ebp-28h]
  1000124E: 51                 push        ecx
  1000124F: 56                 push        esi
  10001250: FF 50 48           call        dword ptr [eax+48h]
  10001253: 8B 03              mov         eax,dword ptr [ebx]
  10001255: 53                 push        ebx
  10001256: FF 50 1C           call        dword ptr [eax+1Ch]
  10001259: 33 FF              xor         edi,edi
  1000125B: 3B C7              cmp         eax,edi
  1000125D: 75 06              jne         10001265
  1000125F: 8B 06              mov         eax,dword ptr [esi]
  10001261: 6A 01              push        1
  10001263: EB 08              jmp         1000126D
  10001265: 83 F8 01           cmp         eax,1
  10001268: 75 6B              jne         100012D5
  1000126A: 8B 06              mov         eax,dword ptr [esi]
  1000126C: 57                 push        edi
  1000126D: 56                 push        esi
  1000126E: FF 50 20           call        dword ptr [eax+20h]
  10001271: 8B 03              mov         eax,dword ptr [ebx]
  10001273: 8D 4D 08           lea         ecx,[ebp+8]
  10001276: 51                 push        ecx
  10001277: 53                 push        ebx
  10001278: FF 50 34           call        dword ptr [eax+34h]
  1000127B: FF 75 08           push        dword ptr [ebp+8]
  1000127E: 8B 06              mov         eax,dword ptr [esi]
  10001280: 56                 push        esi
  10001281: FF 50 38           call        dword ptr [eax+38h]
  10001284: FF 75 08           push        dword ptr [ebp+8]
  10001287: E8 84 6F 00 00     call        10008210
  1000128C: 8B 03              mov         eax,dword ptr [ebx]
  1000128E: 53                 push        ebx
  1000128F: FF 50 24           call        dword ptr [eax+24h]
  10001292: 3B C7              cmp         eax,edi
  10001294: 75 06              jne         1000129C
  10001296: 8B 06              mov         eax,dword ptr [esi]
  10001298: 6A 01              push        1
  1000129A: EB 08              jmp         100012A4
  1000129C: 83 F8 01           cmp         eax,1
  1000129F: 75 34              jne         100012D5
  100012A1: 8B 06              mov         eax,dword ptr [esi]
  100012A3: 57                 push        edi
  100012A4: 56                 push        esi
  100012A5: FF 50 28           call        dword ptr [eax+28h]
  100012A8: 8B 03              mov         eax,dword ptr [ebx]
  100012AA: 53                 push        ebx
  100012AB: FF 50 3C           call        dword ptr [eax+3Ch]
  100012AE: 3B C7              cmp         eax,edi
  100012B0: 75 06              jne         100012B8
  100012B2: 8B 06              mov         eax,dword ptr [esi]
  100012B4: 6A 01              push        1
  100012B6: EB 08              jmp         100012C0
  100012B8: 83 F8 01           cmp         eax,1
  100012BB: 75 18              jne         100012D5
  100012BD: 8B 06              mov         eax,dword ptr [esi]
  100012BF: 57                 push        edi
  100012C0: 56                 push        esi
  100012C1: FF 50 40           call        dword ptr [eax+40h]
  100012C4: 8B 03              mov         eax,dword ptr [ebx]
  100012C6: 53                 push        ebx
  100012C7: FF 50 2C           call        dword ptr [eax+2Ch]
  100012CA: 8B 0E              mov         ecx,dword ptr [esi]
  100012CC: 50                 push        eax
  100012CD: 56                 push        esi
  100012CE: FF 51 30           call        dword ptr [ecx+30h]
  100012D1: 33 C0              xor         eax,eax
  100012D3: EB 05              jmp         100012DA
  100012D5: B8 FF FF 00 80     mov         eax,8000FFFFh
  100012DA: 5F                 pop         edi
  100012DB: 5E                 pop         esi
  100012DC: 5B                 pop         ebx
  100012DD: C9                 leave
  100012DE: C2 08 00           ret         8
  100012E1: 55                 push        ebp
  100012E2: 8B EC              mov         ebp,esp
  100012E4: 83 EC 38           sub         esp,38h
  100012E7: 53                 push        ebx
  100012E8: 56                 push        esi
  100012E9: 8B 75 08           mov         esi,dword ptr [ebp+8]
  100012EC: 57                 push        edi
  100012ED: 8B D9              mov         ebx,ecx
  100012EF: 56                 push        esi
  100012F0: 8B 06              mov         eax,dword ptr [esi]
  100012F2: FF 50 2C           call        dword ptr [eax+2Ch]
  100012F5: 8D 4D F4           lea         ecx,[ebp-0Ch]
  100012F8: 89 45 F8           mov         dword ptr [ebp-8],eax
  100012FB: 8B 06              mov         eax,dword ptr [esi]
  100012FD: 51                 push        ecx
  100012FE: 56                 push        esi
  100012FF: FF 50 0C           call        dword ptr [eax+0Ch]
  10001302: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  10001305: 8D 4D FC           lea         ecx,[ebp-4]
  10001308: 51                 push        ecx
  10001309: 57                 push        edi
  1000130A: 8B 07              mov         eax,dword ptr [edi]
  1000130C: FF 50 0C           call        dword ptr [eax+0Ch]
  1000130F: 8D 45 F0           lea         eax,[ebp-10h]
  10001312: 50                 push        eax
  10001313: FF 75 FC           push        dword ptr [ebp-4]
  10001316: FF 75 F8           push        dword ptr [ebp-8]
  10001319: FF 75 F4           push        dword ptr [ebp-0Ch]
  1000131C: FF B3 A8 00 00 00  push        dword ptr [ebx+000000A8h]
  10001322: E8 35 A4 00 00     call        1000B75C
  10001327: 8B 07              mov         eax,dword ptr [edi]
  10001329: 83 C4 14           add         esp,14h
  1000132C: FF 75 F0           push        dword ptr [ebp-10h]
  1000132F: 57                 push        edi
  10001330: FF 50 30           call        dword ptr [eax+30h]
  10001333: 8D 45 EC           lea         eax,[ebp-14h]
  10001336: 50                 push        eax
  10001337: 6A 07              push        7
  10001339: FF B3 A8 00 00 00  push        dword ptr [ebx+000000A8h]
  1000133F: E8 12 A4 00 00     call        1000B756
  10001344: 8D 45 E8           lea         eax,[ebp-18h]
  10001347: 50                 push        eax
  10001348: 6A 0A              push        0Ah
  1000134A: FF B3 A8 00 00 00  push        dword ptr [ebx+000000A8h]
  10001350: E8 01 A4 00 00     call        1000B756
  10001355: 8B 06              mov         eax,dword ptr [esi]
  10001357: 83 C4 18           add         esp,18h
  1000135A: 8D 4D E0           lea         ecx,[ebp-20h]
  1000135D: 51                 push        ecx
  1000135E: 8D 4D D8           lea         ecx,[ebp-28h]
  10001361: 51                 push        ecx
  10001362: 56                 push        esi
  10001363: FF 50 14           call        dword ptr [eax+14h]
  10001366: 85 C0              test        eax,eax
  10001368: 75 0E              jne         10001378
  1000136A: 8B 07              mov         eax,dword ptr [edi]
  1000136C: 8D 4D E0           lea         ecx,[ebp-20h]
  1000136F: 51                 push        ecx
  10001370: 8D 4D D8           lea         ecx,[ebp-28h]
  10001373: 51                 push        ecx
  10001374: 57                 push        edi
  10001375: FF 50 18           call        dword ptr [eax+18h]
  10001378: 8B 06              mov         eax,dword ptr [esi]
  1000137A: 8D 4D D0           lea         ecx,[ebp-30h]
  1000137D: 51                 push        ecx
  1000137E: 8D 4D C8           lea         ecx,[ebp-38h]
  10001381: 51                 push        ecx
  10001382: 56                 push        esi
  10001383: FF 50 44           call        dword ptr [eax+44h]
  10001386: 85 C0              test        eax,eax
  10001388: 75 0E              jne         10001398
  1000138A: 8B 07              mov         eax,dword ptr [edi]
  1000138C: 8D 4D D0           lea         ecx,[ebp-30h]
  1000138F: 51                 push        ecx
  10001390: 8D 4D C8           lea         ecx,[ebp-38h]
  10001393: 51                 push        ecx
  10001394: 57                 push        edi
  10001395: FF 50 48           call        dword ptr [eax+48h]
  10001398: 8B 06              mov         eax,dword ptr [esi]
  1000139A: 56                 push        esi
  1000139B: FF 50 1C           call        dword ptr [eax+1Ch]
  1000139E: 33 DB              xor         ebx,ebx
  100013A0: 3B C3              cmp         eax,ebx
  100013A2: 75 06              jne         100013AA
  100013A4: 8B 07              mov         eax,dword ptr [edi]
  100013A6: 6A 01              push        1
  100013A8: EB 08              jmp         100013B2
  100013AA: 83 F8 01           cmp         eax,1
  100013AD: 75 5E              jne         1000140D
  100013AF: 8B 07              mov         eax,dword ptr [edi]
  100013B1: 53                 push        ebx
  100013B2: 57                 push        edi
  100013B3: FF 50 20           call        dword ptr [eax+20h]
  100013B6: 8B 06              mov         eax,dword ptr [esi]
  100013B8: 8D 4D 08           lea         ecx,[ebp+8]
  100013BB: 51                 push        ecx
  100013BC: 56                 push        esi
  100013BD: FF 50 34           call        dword ptr [eax+34h]
  100013C0: FF 75 08           push        dword ptr [ebp+8]
  100013C3: 8B 07              mov         eax,dword ptr [edi]
  100013C5: 57                 push        edi
  100013C6: FF 50 38           call        dword ptr [eax+38h]
  100013C9: FF 75 08           push        dword ptr [ebp+8]
  100013CC: E8 3F 6E 00 00     call        10008210
  100013D1: 8B 06              mov         eax,dword ptr [esi]
  100013D3: 56                 push        esi
  100013D4: FF 50 24           call        dword ptr [eax+24h]
  100013D7: 3B C3              cmp         eax,ebx
  100013D9: 75 06              jne         100013E1
  100013DB: 8B 07              mov         eax,dword ptr [edi]
  100013DD: 6A 01              push        1
  100013DF: EB 08              jmp         100013E9
  100013E1: 83 F8 01           cmp         eax,1
  100013E4: 75 27              jne         1000140D
  100013E6: 8B 07              mov         eax,dword ptr [edi]
  100013E8: 53                 push        ebx
  100013E9: 57                 push        edi
  100013EA: FF 50 28           call        dword ptr [eax+28h]
  100013ED: 8B 06              mov         eax,dword ptr [esi]
  100013EF: 56                 push        esi
  100013F0: FF 50 3C           call        dword ptr [eax+3Ch]
  100013F3: 3B C3              cmp         eax,ebx
  100013F5: 75 06              jne         100013FD
  100013F7: 8B 07              mov         eax,dword ptr [edi]
  100013F9: 6A 01              push        1
  100013FB: EB 08              jmp         10001405
  100013FD: 83 F8 01           cmp         eax,1
  10001400: 75 0B              jne         1000140D
  10001402: 8B 07              mov         eax,dword ptr [edi]
  10001404: 53                 push        ebx
  10001405: 57                 push        edi
  10001406: FF 50 40           call        dword ptr [eax+40h]
  10001409: 33 C0              xor         eax,eax
  1000140B: EB 05              jmp         10001412
  1000140D: B8 FF FF 00 80     mov         eax,8000FFFFh
  10001412: 5F                 pop         edi
  10001413: 5E                 pop         esi
  10001414: 5B                 pop         ebx
  10001415: C9                 leave
  10001416: C2 08 00           ret         8
  10001419: 55                 push        ebp
  1000141A: 8B EC              mov         ebp,esp
  1000141C: 83 EC 10           sub         esp,10h
  1000141F: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10001422: 56                 push        esi
  10001423: 57                 push        edi
  10001424: 8D 7D F0           lea         edi,[ebp-10h]
  10001427: 8D 70 10           lea         esi,[eax+10h]
  1000142A: 6A 04              push        4
  1000142C: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000142D: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000142E: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000142F: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001430: 8D 70 2C           lea         esi,[eax+2Ch]
  10001433: 59                 pop         ecx
  10001434: BF 28 EC 00 10     mov         edi,1000EC28h
  10001439: 33 C0              xor         eax,eax
  1000143B: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000143D: 75 11              jne         10001450
  1000143F: 6A 04              push        4
  10001441: BF 68 E7 00 10     mov         edi,1000E768h
  10001446: 59                 pop         ecx
  10001447: 8D 75 F0           lea         esi,[ebp-10h]
  1000144A: 33 C0              xor         eax,eax
  1000144C: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000144E: 74 05              je          10001455
  10001450: B8 57 00 07 80     mov         eax,80070057h
  10001455: 5F                 pop         edi
  10001456: 5E                 pop         esi
  10001457: C9                 leave
  10001458: C2 04 00           ret         4
  1000145B: 55                 push        ebp
  1000145C: 8B EC              mov         ebp,esp
  1000145E: 83 EC 20           sub         esp,20h
  10001461: 8B 01              mov         eax,dword ptr [ecx]
  10001463: 53                 push        ebx
  10001464: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  10001467: 56                 push        esi
  10001468: 57                 push        edi
  10001469: 53                 push        ebx
  1000146A: FF 50 28           call        dword ptr [eax+28h]
  1000146D: 85 C0              test        eax,eax
  1000146F: 7C 72              jl          100014E3
  10001471: 8D 73 2C           lea         esi,[ebx+2Ch]
  10001474: 8D 7D F0           lea         edi,[ebp-10h]
  10001477: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001478: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001479: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000147A: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000147B: 8D 73 10           lea         esi,[ebx+10h]
  1000147E: 8D 7D E0           lea         edi,[ebp-20h]
  10001481: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001482: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001483: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001484: 6A 04              push        4
  10001486: B8 28 EC 00 10     mov         eax,1000EC28h
  1000148B: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  1000148C: 5A                 pop         edx
  1000148D: 8B F8              mov         edi,eax
  1000148F: 8B CA              mov         ecx,edx
  10001491: 8D 75 F0           lea         esi,[ebp-10h]
  10001494: 33 DB              xor         ebx,ebx
  10001496: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001498: 75 44              jne         100014DE
  1000149A: 8B CA              mov         ecx,edx
  1000149C: BF 68 E7 00 10     mov         edi,1000E768h
  100014A1: 8D 75 E0           lea         esi,[ebp-20h]
  100014A4: 33 DB              xor         ebx,ebx
  100014A6: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100014A8: 75 34              jne         100014DE
  100014AA: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  100014AD: 8D 7D F0           lea         edi,[ebp-10h]
  100014B0: 8D 71 2C           lea         esi,[ecx+2Ch]
  100014B3: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014B4: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014B5: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014B6: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014B7: 8D 71 10           lea         esi,[ecx+10h]
  100014BA: 8D 7D E0           lea         edi,[ebp-20h]
  100014BD: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014BE: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014BF: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014C0: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  100014C1: 8B F8              mov         edi,eax
  100014C3: 8B CA              mov         ecx,edx
  100014C5: 8D 75 F0           lea         esi,[ebp-10h]
  100014C8: 33 C0              xor         eax,eax
  100014CA: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100014CC: 75 10              jne         100014DE
  100014CE: 8B CA              mov         ecx,edx
  100014D0: BF 18 F3 00 10     mov         edi,1000F318h
  100014D5: 8D 75 E0           lea         esi,[ebp-20h]
  100014D8: 33 C0              xor         eax,eax
  100014DA: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100014DC: 74 05              je          100014E3
  100014DE: B8 57 00 07 80     mov         eax,80070057h
  100014E3: 5F                 pop         edi
  100014E4: 5E                 pop         esi
  100014E5: 5B                 pop         ebx
  100014E6: C9                 leave
  100014E7: C2 08 00           ret         8
  100014EA: 55                 push        ebp
  100014EB: 8B EC              mov         ebp,esp
  100014ED: 83 EC 10           sub         esp,10h
  100014F0: 57                 push        edi
  100014F1: 8B F9              mov         edi,ecx
  100014F3: 8B 87 8C 00 00 00  mov         eax,dword ptr [edi+0000008Ch]
  100014F9: 83 78 18 00        cmp         dword ptr [eax+18h],0
  100014FD: 75 0A              jne         10001509
  100014FF: B8 FF FF 00 80     mov         eax,8000FFFFh
  10001504: E9 2B 01 00 00     jmp         10001634
  10001509: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000150C: 53                 push        ebx
  1000150D: 56                 push        esi
  1000150E: C7 00 01 00 00 00  mov         dword ptr [eax],1
  10001514: 8B 8F 8C 00 00 00  mov         ecx,dword ptr [edi+0000008Ch]
  1000151A: 8B 59 78           mov         ebx,dword ptr [ecx+78h]
  1000151D: 0F B7 0B           movzx       ecx,word ptr [ebx]
  10001520: 83 E9 00           sub         ecx,0
  10001523: 74 2A              je          1000154F
  10001525: 49                 dec         ecx
  10001526: 74 0D              je          10001535
  10001528: 81 E9 FF 1F 00 00  sub         ecx,1FFFh
  1000152E: 74 1F              je          1000154F
  10001530: E9 B7 00 00 00     jmp         100015EC
  10001535: 0F B7 4B 0E        movzx       ecx,word ptr [ebx+0Eh]
  10001539: 0F B7 53 02        movzx       edx,word ptr [ebx+2]
  1000153D: 0F AF CA           imul        ecx,edx
  10001540: 0F AF 4B 04        imul        ecx,dword ptr [ebx+4]
  10001544: C1 E9 03           shr         ecx,3
  10001547: 89 48 04           mov         dword ptr [eax+4],ecx
  1000154A: E9 9D 00 00 00     jmp         100015EC
  1000154F: 8B 4B 08           mov         ecx,dword ptr [ebx+8]
  10001552: 8D B7 A8 00 00 00  lea         esi,[edi+000000A8h]
  10001558: 89 48 04           mov         dword ptr [eax+4],ecx
  1000155B: 8B 06              mov         eax,dword ptr [esi]
  1000155D: 85 C0              test        eax,eax
  1000155F: 74 12              je          10001573
  10001561: 50                 push        eax
  10001562: E8 E9 A1 00 00     call        1000B750
  10001567: FF 36              push        dword ptr [esi]
  10001569: E8 DC A1 00 00     call        1000B74A
  1000156E: 83 26 00           and         dword ptr [esi],0
  10001571: 59                 pop         ecx
  10001572: 59                 pop         ecx
  10001573: 56                 push        esi
  10001574: E8 F5 A1 00 00     call        1000B76E
  10001579: 85 C0              test        eax,eax
  1000157B: 59                 pop         ecx
  1000157C: 75 6B              jne         100015E9
  1000157E: 8B 5B 08           mov         ebx,dword ptr [ebx+8]
  10001581: 53                 push        ebx
  10001582: 6A 08              push        8
  10001584: FF 36              push        dword ptr [esi]
  10001586: 89 9F AC 00 00 00  mov         dword ptr [edi+000000ACh],ebx
  1000158C: E8 D7 A1 00 00     call        1000B768
  10001591: FF B7 A0 00 00 00  push        dword ptr [edi+000000A0h]
  10001597: 6A 03              push        3
  10001599: FF 36              push        dword ptr [esi]
  1000159B: E8 C8 A1 00 00     call        1000B768
  100015A0: 83 C4 18           add         esp,18h
  100015A3: 83 BF A4 00 00 00  cmp         dword ptr [edi+000000A4h],0
            00
  100015AA: 74 04              je          100015B0
  100015AC: 6A 01              push        1
  100015AE: EB 02              jmp         100015B2
  100015B0: 6A 00              push        0
  100015B2: 6A 04              push        4
  100015B4: FF 36              push        dword ptr [esi]
  100015B6: E8 AD A1 00 00     call        1000B768
  100015BB: 83 C4 0C           add         esp,0Ch
  100015BE: FF 36              push        dword ptr [esi]
  100015C0: E8 9D A1 00 00     call        1000B762
  100015C5: 8D 9F B0 00 00 00  lea         ebx,[edi+000000B0h]
  100015CB: 53                 push        ebx
  100015CC: 6A 09              push        9
  100015CE: FF 36              push        dword ptr [esi]
  100015D0: E8 81 A1 00 00     call        1000B756
  100015D5: 8B 03              mov         eax,dword ptr [ebx]
  100015D7: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  100015DA: 83 C0 0F           add         eax,0Fh
  100015DD: 83 C4 10           add         esp,10h
  100015E0: C1 E8 04           shr         eax,4
  100015E3: C1 E0 04           shl         eax,4
  100015E6: 89 41 04           mov         dword ptr [ecx+4],eax
  100015E9: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  100015EC: 8B 8F 8C 00 00 00  mov         ecx,dword ptr [edi+0000008Ch]
  100015F2: 83 79 54 00        cmp         dword ptr [ecx+54h],0
  100015F6: 75 0D              jne         10001605
  100015F8: B9 A0 86 01 00     mov         ecx,186A0h
  100015FD: 39 48 04           cmp         dword ptr [eax+4],ecx
  10001600: 7D 03              jge         10001605
  10001602: 89 48 04           mov         dword ptr [eax+4],ecx
  10001605: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  10001608: 8D 75 F0           lea         esi,[ebp-10h]
  1000160B: 56                 push        esi
  1000160C: 50                 push        eax
  1000160D: 8B 11              mov         edx,dword ptr [ecx]
  1000160F: 51                 push        ecx
  10001610: FF 52 0C           call        dword ptr [edx+0Ch]
  10001613: 5E                 pop         esi
  10001614: 5B                 pop         ebx
  10001615: 85 C0              test        eax,eax
  10001617: 7C 1B              jl          10001634
  10001619: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  1000161C: 8B 08              mov         ecx,dword ptr [eax]
  1000161E: 3B 4D F0           cmp         ecx,dword ptr [ebp-10h]
  10001621: 7F 0C              jg          1000162F
  10001623: 8B 40 04           mov         eax,dword ptr [eax+4]
  10001626: 3B 45 F4           cmp         eax,dword ptr [ebp-0Ch]
  10001629: 7F 04              jg          1000162F
  1000162B: 33 C0              xor         eax,eax
  1000162D: EB 05              jmp         10001634
  1000162F: B8 05 40 00 80     mov         eax,80004005h
  10001634: 5F                 pop         edi
  10001635: C9                 leave
  10001636: C2 08 00           ret         8
  10001639: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  1000163F: 83 78 18 00        cmp         dword ptr [eax+18h],0
  10001643: 75 07              jne         1000164C
  10001645: B8 FF FF 00 80     mov         eax,8000FFFFh
  1000164A: EB 61              jmp         100016AD
  1000164C: 83 7C 24 04 00     cmp         dword ptr [esp+4],0
  10001651: 7D 07              jge         1000165A
  10001653: B8 57 00 07 80     mov         eax,80070057h
  10001658: EB 53              jmp         100016AD
  1000165A: 7E 07              jle         10001663
  1000165C: B8 03 01 04 00     mov         eax,40103h
  10001661: EB 4A              jmp         100016AD
  10001663: 56                 push        esi
  10001664: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10001668: 83 C0 34           add         eax,34h
  1000166B: 8B CE              mov         ecx,esi
  1000166D: 50                 push        eax
  1000166E: E8 6D 67 00 00     call        10007DE0
  10001673: 68 18 F3 00 10     push        1000F318h
  10001678: 8B CE              mov         ecx,esi
  1000167A: E8 91 68 00 00     call        10007F10
  1000167F: 8B 46 44           mov         eax,dword ptr [esi+44h]
  10001682: 5E                 pop         esi
  10001683: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10001686: 66 83 60 10 00     and         word ptr [eax+10h],0
  1000168B: C1 E1 05           shl         ecx,5
  1000168E: C1 E9 03           shr         ecx,3
  10001691: 66 C7 00 01 00     mov         word ptr [eax],1
  10001696: 66 C7 40 02 02 00  mov         word ptr [eax+2],2
  1000169C: 66 C7 40 0C 04 00  mov         word ptr [eax+0Ch],4
  100016A2: 66 C7 40 0E 10 00  mov         word ptr [eax+0Eh],10h
  100016A8: 89 48 08           mov         dword ptr [eax+8],ecx
  100016AB: 33 C0              xor         eax,eax
  100016AD: C2 08 00           ret         8
  100016B0: 55                 push        ebp
  100016B1: 8B EC              mov         ebp,esp
  100016B3: 83 7D 08 00        cmp         dword ptr [ebp+8],0
  100016B7: 56                 push        esi
  100016B8: 8B F1              mov         esi,ecx
  100016BA: 75 36              jne         100016F2
  100016BC: 8B 86 90 00 00 00  mov         eax,dword ptr [esi+00000090h]
  100016C2: 83 78 18 00        cmp         dword ptr [eax+18h],0
  100016C6: 74 2A              je          100016F2
  100016C8: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  100016CB: 83 C0 0C           add         eax,0Ch
  100016CE: 8D 55 08           lea         edx,[ebp+8]
  100016D1: 52                 push        edx
  100016D2: 50                 push        eax
  100016D3: FF 51 18           call        dword ptr [ecx+18h]
  100016D6: 85 C0              test        eax,eax
  100016D8: 75 09              jne         100016E3
  100016DA: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100016DD: 50                 push        eax
  100016DE: 8B 08              mov         ecx,dword ptr [eax]
  100016E0: FF 51 14           call        dword ptr [ecx+14h]
  100016E3: 8B 86 90 00 00 00  mov         eax,dword ptr [esi+00000090h]
  100016E9: 83 C0 0C           add         eax,0Ch
  100016EC: 50                 push        eax
  100016ED: 8B 08              mov         ecx,dword ptr [eax]
  100016EF: FF 51 14           call        dword ptr [ecx+14h]
  100016F2: 33 C0              xor         eax,eax
  100016F4: 5E                 pop         esi
  100016F5: 5D                 pop         ebp
  100016F6: C2 04 00           ret         4
  100016F9: 56                 push        esi
  100016FA: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  100016FE: 6A 10              push        10h
  10001700: C7 06 01 00 00 00  mov         dword ptr [esi],1
  10001706: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  1000170C: 85 C0              test        eax,eax
  1000170E: 89 46 04           mov         dword ptr [esi+4],eax
  10001711: 75 07              jne         1000171A
  10001713: B8 0E 00 07 80     mov         eax,8007000Eh
  10001718: EB 0F              jmp         10001729
  1000171A: 57                 push        edi
  1000171B: BE B0 C2 00 10     mov         esi,1000C2B0h
  10001720: 8B F8              mov         edi,eax
  10001722: 33 C0              xor         eax,eax
  10001724: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001725: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001726: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001727: A5                 movs        dword ptr es:[edi],dword ptr [esi]
  10001728: 5F                 pop         edi
  10001729: 5E                 pop         esi
  1000172A: C2 08 00           ret         8
  1000172D: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001731: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10001735: 8B 40 08           mov         eax,dword ptr [eax+8]
  10001738: 89 01              mov         dword ptr [ecx],eax
  1000173A: 33 C0              xor         eax,eax
  1000173C: C2 08 00           ret         8
  1000173F: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001743: 56                 push        esi
  10001744: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10001748: 89 46 08           mov         dword ptr [esi+8],eax
  1000174B: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1000174E: 85 C0              test        eax,eax
  10001750: 74 55              je          100017A7
  10001752: 50                 push        eax
  10001753: E8 F8 9F 00 00     call        1000B750
  10001758: FF 76 14           push        dword ptr [esi+14h]
  1000175B: 6A 08              push        8
  1000175D: FF 76 10           push        dword ptr [esi+10h]
  10001760: E8 03 A0 00 00     call        1000B768
  10001765: FF 76 08           push        dword ptr [esi+8]
  10001768: 6A 03              push        3
  1000176A: FF 76 10           push        dword ptr [esi+10h]
  1000176D: E8 F6 9F 00 00     call        1000B768
  10001772: 83 C4 1C           add         esp,1Ch
  10001775: 83 7E 0C 00        cmp         dword ptr [esi+0Ch],0
  10001779: 74 04              je          1000177F
  1000177B: 6A 01              push        1
  1000177D: EB 02              jmp         10001781
  1000177F: 6A 00              push        0
  10001781: 6A 04              push        4
  10001783: FF 76 10           push        dword ptr [esi+10h]
  10001786: E8 DD 9F 00 00     call        1000B768
  1000178B: 83 C4 0C           add         esp,0Ch
  1000178E: FF 76 10           push        dword ptr [esi+10h]
  10001791: E8 CC 9F 00 00     call        1000B762
  10001796: 8D 46 18           lea         eax,[esi+18h]
  10001799: 50                 push        eax
  1000179A: 6A 09              push        9
  1000179C: FF 76 10           push        dword ptr [esi+10h]
  1000179F: E8 B2 9F 00 00     call        1000B756
  100017A4: 83 C4 10           add         esp,10h
  100017A7: 33 C0              xor         eax,eax
  100017A9: 5E                 pop         esi
  100017AA: C2 08 00           ret         8
  100017AD: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100017B1: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100017B5: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  100017B8: 89 01              mov         dword ptr [ecx],eax
  100017BA: 33 C0              xor         eax,eax
  100017BC: C2 08 00           ret         8
  100017BF: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100017C3: 56                 push        esi
  100017C4: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100017C8: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  100017CB: 8B 46 10           mov         eax,dword ptr [esi+10h]
  100017CE: 85 C0              test        eax,eax
  100017D0: 74 55              je          10001827
  100017D2: 50                 push        eax
  100017D3: E8 78 9F 00 00     call        1000B750
  100017D8: FF 76 14           push        dword ptr [esi+14h]
  100017DB: 6A 08              push        8
  100017DD: FF 76 10           push        dword ptr [esi+10h]
  100017E0: E8 83 9F 00 00     call        1000B768
  100017E5: FF 76 08           push        dword ptr [esi+8]
  100017E8: 6A 03              push        3
  100017EA: FF 76 10           push        dword ptr [esi+10h]
  100017ED: E8 76 9F 00 00     call        1000B768
  100017F2: 83 C4 1C           add         esp,1Ch
  100017F5: 83 7E 0C 00        cmp         dword ptr [esi+0Ch],0
  100017F9: 74 04              je          100017FF
  100017FB: 6A 01              push        1
  100017FD: EB 02              jmp         10001801
  100017FF: 6A 00              push        0
  10001801: 6A 04              push        4
  10001803: FF 76 10           push        dword ptr [esi+10h]
  10001806: E8 5D 9F 00 00     call        1000B768
  1000180B: 83 C4 0C           add         esp,0Ch
  1000180E: FF 76 10           push        dword ptr [esi+10h]
  10001811: E8 4C 9F 00 00     call        1000B762
  10001816: 8D 46 18           lea         eax,[esi+18h]
  10001819: 50                 push        eax
  1000181A: 6A 09              push        9
  1000181C: FF 76 10           push        dword ptr [esi+10h]
  1000181F: E8 32 9F 00 00     call        1000B756
  10001824: 83 C4 10           add         esp,10h
  10001827: 33 C0              xor         eax,eax
  10001829: 5E                 pop         esi
  1000182A: C2 08 00           ret         8

; === EXPORT: DllRegisterServer ===
  1000182D: 6A 01              push        1
  1000182F: E8 4C 70 00 00     call        10008880
  10001834: C3                 ret

; === EXPORT: DllUnregisterServer ===
  10001835: 6A 00              push        0
  10001837: E8 44 70 00 00     call        10008880
  1000183C: C3                 ret
  1000183D: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  10001842: E9 27 F8 FF FF     jmp         1000106E
  10001847: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  1000184C: E9 34 F8 FF FF     jmp         10001085
  10001851: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  10001856: E9 3A F8 FF FF     jmp         10001095
  1000185B: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  10001863: E9 06 F8 FF FF     jmp         1000106E
  10001868: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  10001870: E9 10 F8 FF FF     jmp         10001085
  10001875: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  1000187D: E9 13 F8 FF FF     jmp         10001095
  10001882: 81 6C 24 04 90 00  sub         dword ptr [esp+4],90h
            00 00
  1000188A: E9 DF F7 FF FF     jmp         1000106E
  1000188F: 81 6C 24 04 90 00  sub         dword ptr [esp+4],90h
            00 00
  10001897: E9 E9 F7 FF FF     jmp         10001085
  1000189C: 81 6C 24 04 90 00  sub         dword ptr [esp+4],90h
            00 00
  100018A4: E9 EC F7 FF FF     jmp         10001095
  100018A9: 56                 push        esi
  100018AA: 6A 44              push        44h
  100018AC: E8 45 9B 00 00     call        1000B3F6
  100018B1: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  100018B5: 59                 pop         ecx
  100018B6: 85 C0              test        eax,eax
  100018B8: 74 0E              je          100018C8
  100018BA: 56                 push        esi
  100018BB: 8B C8              mov         ecx,eax
  100018BD: FF 74 24 0C        push        dword ptr [esp+0Ch]
  100018C1: E8 19 00 00 00     call        100018DF
  100018C6: EB 02              jmp         100018CA
  100018C8: 33 C0              xor         eax,eax
  100018CA: 8D 48 04           lea         ecx,[eax+4]
  100018CD: F7 D8              neg         eax
  100018CF: 1B C0              sbb         eax,eax
  100018D1: 23 C1              and         eax,ecx
  100018D3: 75 06              jne         100018DB
  100018D5: C7 06 0E 00 07 80  mov         dword ptr [esi],8007000Eh
  100018DB: 5E                 pop         esi
  100018DC: C2 08 00           ret         8
  100018DF: 56                 push        esi
  100018E0: 68 EB 03 00 00     push        3EBh
  100018E5: 6A 65              push        65h
  100018E7: 8B F1              mov         esi,ecx
  100018E9: FF 74 24 10        push        dword ptr [esp+10h]
  100018ED: 6A 00              push        0
  100018EF: E8 EC 72 00 00     call        10008BE0
  100018F4: 83 66 40 00        and         dword ptr [esi+40h],0
  100018F8: C7 06 C4 C3 00 10  mov         dword ptr [esi],1000C3C4h
  100018FE: C7 46 04 B4 C3 00  mov         dword ptr [esi+4],1000C3B4h
            10
  10001905: FF 15 20 C0 00 10  call        dword ptr ds:[1000C020h]    ; COMCTL32.dll!ord#17
  1000190B: 8B C6              mov         eax,esi
  1000190D: 5E                 pop         esi
  1000190E: C2 08 00           ret         8
  10001911: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001915: FF 74 24 0C        push        dword ptr [esp+0Ch]
  10001919: 8B 40 08           mov         eax,dword ptr [eax+8]
  1000191C: FF 74 24 0C        push        dword ptr [esp+0Ch]
  10001920: 8B 08              mov         ecx,dword ptr [eax]
  10001922: 50                 push        eax
  10001923: FF 11              call        dword ptr [ecx]
  10001925: C2 0C 00           ret         0Ch
  10001928: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000192C: 8B 40 08           mov         eax,dword ptr [eax+8]
  1000192F: 50                 push        eax
  10001930: 8B 08              mov         ecx,dword ptr [eax]
  10001932: FF 51 04           call        dword ptr [ecx+4]
  10001935: C2 04 00           ret         4
  10001938: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000193C: 8B 40 08           mov         eax,dword ptr [eax+8]
  1000193F: 50                 push        eax
  10001940: 8B 08              mov         ecx,dword ptr [eax]
  10001942: FF 51 08           call        dword ptr [ecx+8]
  10001945: C2 04 00           ret         4
  10001948: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000194C: 33 C0              xor         eax,eax
  1000194E: 39 41 1C           cmp         dword ptr [ecx+1Ch],eax
  10001951: 0F 94 C0           sete        al
  10001954: C2 04 00           ret         4
  10001957: B8 01 40 00 80     mov         eax,80004001h
  1000195C: C2 08 00           ret         8
  1000195F: 56                 push        esi
  10001960: 8B F1              mov         esi,ecx
  10001962: E8 18 00 00 00     call        1000197F
  10001967: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000196C: 74 0A              je          10001978
  1000196E: 8D 46 FC           lea         eax,[esi-4]
  10001971: 50                 push        eax
  10001972: E8 79 9A 00 00     call        1000B3F0
  10001977: 59                 pop         ecx
  10001978: 8D 46 FC           lea         eax,[esi-4]
  1000197B: 5E                 pop         esi
  1000197C: C2 04 00           ret         4
  1000197F: 8D 41 FC           lea         eax,[ecx-4]
  10001982: F7 D8              neg         eax
  10001984: 1B C0              sbb         eax,eax
  10001986: 23 C1              and         eax,ecx
  10001988: 8B C8              mov         ecx,eax
  1000198A: 83 C0 04           add         eax,4
  1000198D: F7 D9              neg         ecx
  1000198F: 1B C9              sbb         ecx,ecx
  10001991: 23 C8              and         ecx,eax
  10001993: E9 B8 61 00 00     jmp         10007B50
  10001998: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000199C: 55                 push        ebp
  1000199D: 56                 push        esi
  1000199E: 6A 02              push        2
  100019A0: 5D                 pop         ebp
  100019A1: 8B F1              mov         esi,ecx
  100019A3: 2B C5              sub         eax,ebp
  100019A5: 74 46              je          100019ED
  100019A7: 2D 0E 01 00 00     sub         eax,10Eh
  100019AC: 74 74              je          10001A22
  100019AE: 48                 dec         eax
  100019AF: 74 17              je          100019C8
  100019B1: FF 74 24 18        push        dword ptr [esp+18h]
  100019B5: FF 74 24 18        push        dword ptr [esp+18h]
  100019B9: FF 74 24 18        push        dword ptr [esp+18h]
  100019BD: FF 74 24 18        push        dword ptr [esp+18h]
  100019C1: E8 CA 76 00 00     call        10009090
  100019C6: EB 28              jmp         100019F0
  100019C8: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100019CC: C1 E8 10           shr         eax,10h
  100019CF: 66 85 C0           test        ax,ax
  100019D2: 75 19              jne         100019ED
  100019D4: 0F B7 44 24 14     movzx       eax,word ptr [esp+14h]
  100019D9: 2D EA 03 00 00     sub         eax,3EAh
  100019DE: 74 1A              je          100019FA
  100019E0: 48                 dec         eax
  100019E1: 74 12              je          100019F5
  100019E3: 48                 dec         eax
  100019E4: 75 07              jne         100019ED
  100019E6: C7 46 38 03 00 00  mov         dword ptr [esi+38h],3
            00
  100019ED: 6A 01              push        1
  100019EF: 58                 pop         eax
  100019F0: 5E                 pop         esi
  100019F1: 5D                 pop         ebp
  100019F2: C2 10 00           ret         10h
  100019F5: 89 6E 38           mov         dword ptr [esi+38h],ebp
  100019F8: EB F3              jmp         100019ED
  100019FA: 33 ED              xor         ebp,ebp
  100019FC: 55                 push        ebp
  100019FD: 55                 push        ebp
  100019FE: 68 F0 00 00 00     push        0F0h
  10001A03: FF 74 24 24        push        dword ptr [esp+24h]
  10001A07: FF 15 10 C1 00 10  call        dword ptr ds:[1000C110h]    ; USER32.dll!SendMessageA
  10001A0D: 2B C5              sub         eax,ebp
  10001A0F: 74 0C              je          10001A1D
  10001A11: 48                 dec         eax
  10001A12: 75 D9              jne         100019ED
  10001A14: C7 46 3C 01 00 00  mov         dword ptr [esi+3Ch],1
            00
  10001A1B: EB D0              jmp         100019ED
  10001A1D: 89 6E 3C           mov         dword ptr [esi+3Ch],ebp
  10001A20: EB CB              jmp         100019ED
  10001A22: 53                 push        ebx
  10001A23: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  10001A27: 57                 push        edi
  10001A28: 8B 3D 38 C1 00 10  mov         edi,dword ptr ds:[1000C138h]    ; USER32.dll!GetDlgItem
  10001A2E: 68 EB 03 00 00     push        3EBh
  10001A33: 53                 push        ebx
  10001A34: FF D7              call        edi
  10001A36: 68 EC 03 00 00     push        3ECh
  10001A3B: 53                 push        ebx
  10001A3C: 89 46 2C           mov         dword ptr [esi+2Ch],eax
  10001A3F: FF D7              call        edi
  10001A41: 68 EA 03 00 00     push        3EAh
  10001A46: 53                 push        ebx
  10001A47: 89 46 30           mov         dword ptr [esi+30h],eax
  10001A4A: FF D7              call        edi
  10001A4C: 8B 3D 10 C1 00 10  mov         edi,dword ptr ds:[1000C110h]    ; USER32.dll!SendMessageA
  10001A52: 89 46 34           mov         dword ptr [esi+34h],eax
  10001A55: 8B 46 38           mov         eax,dword ptr [esi+38h]
  10001A58: 6A 00              push        0
  10001A5A: 2B C5              sub         eax,ebp
  10001A5C: 5D                 pop         ebp
  10001A5D: BB F1 00 00 00     mov         ebx,0F1h
  10001A62: 74 0C              je          10001A70
  10001A64: 48                 dec         eax
  10001A65: 75 12              jne         10001A79
  10001A67: 55                 push        ebp
  10001A68: 6A 01              push        1
  10001A6A: 53                 push        ebx
  10001A6B: FF 76 30           push        dword ptr [esi+30h]
  10001A6E: EB 07              jmp         10001A77
  10001A70: 55                 push        ebp
  10001A71: 6A 01              push        1
  10001A73: 53                 push        ebx
  10001A74: FF 76 2C           push        dword ptr [esi+2Ch]
  10001A77: FF D7              call        edi
  10001A79: 39 6E 3C           cmp         dword ptr [esi+3Ch],ebp
  10001A7C: 55                 push        ebp
  10001A7D: 74 04              je          10001A83
  10001A7F: 6A 01              push        1
  10001A81: EB 01              jmp         10001A84
  10001A83: 55                 push        ebp
  10001A84: 53                 push        ebx
  10001A85: FF 76 34           push        dword ptr [esi+34h]
  10001A88: FF D7              call        edi
  10001A8A: 6A 01              push        1
  10001A8C: 58                 pop         eax
  10001A8D: 5F                 pop         edi
  10001A8E: 5B                 pop         ebx
  10001A8F: E9 5C FF FF FF     jmp         100019F0
  10001A94: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001A98: 53                 push        ebx
  10001A99: 56                 push        esi
  10001A9A: 57                 push        edi
  10001A9B: 8D 79 38           lea         edi,[ecx+38h]
  10001A9E: 8D 59 3C           lea         ebx,[ecx+3Ch]
  10001AA1: 8D 71 40           lea         esi,[ecx+40h]
  10001AA4: C7 07 02 00 00 00  mov         dword ptr [edi],2
  10001AAA: C7 03 01 00 00 00  mov         dword ptr [ebx],1
  10001AB0: 8B 08              mov         ecx,dword ptr [eax]
  10001AB2: 56                 push        esi
  10001AB3: 68 A0 C2 00 10     push        1000C2A0h
  10001AB8: 50                 push        eax
  10001AB9: FF 11              call        dword ptr [ecx]
  10001ABB: 85 C0              test        eax,eax
  10001ABD: 7D 07              jge         10001AC6
  10001ABF: B8 02 40 00 80     mov         eax,80004002h
  10001AC4: EB 14              jmp         10001ADA
  10001AC6: 8B 06              mov         eax,dword ptr [esi]
  10001AC8: 57                 push        edi
  10001AC9: 50                 push        eax
  10001ACA: 8B 08              mov         ecx,dword ptr [eax]
  10001ACC: FF 51 0C           call        dword ptr [ecx+0Ch]
  10001ACF: 8B 36              mov         esi,dword ptr [esi]
  10001AD1: 53                 push        ebx
  10001AD2: 56                 push        esi
  10001AD3: 8B 06              mov         eax,dword ptr [esi]
  10001AD5: FF 50 14           call        dword ptr [eax+14h]
  10001AD8: 33 C0              xor         eax,eax
  10001ADA: 5F                 pop         edi
  10001ADB: 5E                 pop         esi
  10001ADC: 5B                 pop         ebx
  10001ADD: C2 04 00           ret         4
  10001AE0: 56                 push        esi
  10001AE1: 8B F1              mov         esi,ecx
  10001AE3: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001AE6: 85 C0              test        eax,eax
  10001AE8: 75 07              jne         10001AF1
  10001AEA: B8 FF FF 00 80     mov         eax,8000FFFFh
  10001AEF: 5E                 pop         esi
  10001AF0: C3                 ret
  10001AF1: FF 76 38           push        dword ptr [esi+38h]
  10001AF4: 8B 08              mov         ecx,dword ptr [eax]
  10001AF6: 50                 push        eax
  10001AF7: FF 51 10           call        dword ptr [ecx+10h]
  10001AFA: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001AFD: FF 76 3C           push        dword ptr [esi+3Ch]
  10001B00: 8B 08              mov         ecx,dword ptr [eax]
  10001B02: 50                 push        eax
  10001B03: FF 51 18           call        dword ptr [ecx+18h]
  10001B06: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001B09: 50                 push        eax
  10001B0A: 8B 08              mov         ecx,dword ptr [eax]
  10001B0C: FF 51 08           call        dword ptr [ecx+8]
  10001B0F: 83 66 40 00        and         dword ptr [esi+40h],0
  10001B13: 33 C0              xor         eax,eax
  10001B15: 5E                 pop         esi
  10001B16: C3                 ret
  10001B17: 56                 push        esi
  10001B18: 8B F1              mov         esi,ecx
  10001B1A: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001B1D: 8D 56 38           lea         edx,[esi+38h]
  10001B20: 52                 push        edx
  10001B21: 50                 push        eax
  10001B22: 8B 08              mov         ecx,dword ptr [eax]
  10001B24: FF 51 0C           call        dword ptr [ecx+0Ch]
  10001B27: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001B2A: 83 C6 3C           add         esi,3Ch
  10001B2D: 56                 push        esi
  10001B2E: 50                 push        eax
  10001B2F: 8B 08              mov         ecx,dword ptr [eax]
  10001B31: FF 51 14           call        dword ptr [ecx+14h]
  10001B34: 33 C0              xor         eax,eax
  10001B36: 5E                 pop         esi
  10001B37: C3                 ret
  10001B38: 56                 push        esi
  10001B39: 8B F1              mov         esi,ecx
  10001B3B: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001B3E: FF 76 38           push        dword ptr [esi+38h]
  10001B41: 8B 08              mov         ecx,dword ptr [eax]
  10001B43: 50                 push        eax
  10001B44: FF 51 10           call        dword ptr [ecx+10h]
  10001B47: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10001B4A: FF 76 3C           push        dword ptr [esi+3Ch]
  10001B4D: 8B 08              mov         ecx,dword ptr [eax]
  10001B4F: 50                 push        eax
  10001B50: FF 51 18           call        dword ptr [ecx+18h]
  10001B53: 83 66 1C 00        and         dword ptr [esi+1Ch],0
  10001B57: 33 C0              xor         eax,eax
  10001B59: 5E                 pop         esi
  10001B5A: C3                 ret
  10001B5B: CC                 int         3
  10001B5C: CC                 int         3
  10001B5D: CC                 int         3
  10001B5E: CC                 int         3
  10001B5F: CC                 int         3
  10001B60: 56                 push        esi
  10001B61: 8B F1              mov         esi,ecx
  10001B63: 57                 push        edi
  10001B64: 6A 00              push        0
  10001B66: 8D 7E 04           lea         edi,[esi+4]
  10001B69: 8B CF              mov         ecx,edi
  10001B6B: E8 C0 5F 00 00     call        10007B30
  10001B70: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10001B74: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  10001B7B: 89 07              mov         dword ptr [edi],eax
  10001B7D: C7 06 14 C4 00 10  mov         dword ptr [esi],1000C414h
  10001B83: 8B C6              mov         eax,esi
  10001B85: 5F                 pop         edi
  10001B86: 5E                 pop         esi
  10001B87: C2 04 00           ret         4
  10001B8A: 90                 nop
  10001B8B: 90                 nop
  10001B8C: 90                 nop
  10001B8D: 90                 nop
  10001B8E: 90                 nop
  10001B8F: 90                 nop
  10001B90: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10001B94: 56                 push        esi
  10001B95: 85 C0              test        eax,eax
  10001B97: 57                 push        edi
  10001B98: 75 0A              jne         10001BA4
  10001B9A: 5F                 pop         edi
  10001B9B: B8 03 40 00 80     mov         eax,80004003h
  10001BA0: 5E                 pop         esi
  10001BA1: C2 0C 00           ret         0Ch
  10001BA4: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10001BA8: 53                 push        ebx
  10001BA9: B9 04 00 00 00     mov         ecx,4
  10001BAE: BF FC 08 01 10     mov         edi,100108FCh
  10001BB3: 8B F2              mov         esi,edx
  10001BB5: 33 DB              xor         ebx,ebx
  10001BB7: C7 00 00 00 00 00  mov         dword ptr [eax],0
  10001BBD: 5B                 pop         ebx
  10001BBE: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001BC0: 74 1C              je          10001BDE
  10001BC2: 8B F2              mov         esi,edx
  10001BC4: B9 04 00 00 00     mov         ecx,4
  10001BC9: BF DC 08 01 10     mov         edi,100108DCh
  10001BCE: 33 D2              xor         edx,edx
  10001BD0: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001BD2: 74 0A              je          10001BDE
  10001BD4: 5F                 pop         edi
  10001BD5: B8 02 40 00 80     mov         eax,80004002h
  10001BDA: 5E                 pop         esi
  10001BDB: C2 0C 00           ret         0Ch
  10001BDE: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10001BE2: 89 08              mov         dword ptr [eax],ecx
  10001BE4: 51                 push        ecx
  10001BE5: 8B 01              mov         eax,dword ptr [ecx]
  10001BE7: FF 50 04           call        dword ptr [eax+4]
  10001BEA: 5F                 pop         edi
  10001BEB: 33 C0              xor         eax,eax
  10001BED: 5E                 pop         esi
  10001BEE: C2 0C 00           ret         0Ch
  10001BF1: 90                 nop
  10001BF2: 90                 nop
  10001BF3: 90                 nop
  10001BF4: 90                 nop
  10001BF5: 90                 nop
  10001BF6: 90                 nop
  10001BF7: 90                 nop
  10001BF8: 90                 nop
  10001BF9: 90                 nop
  10001BFA: 90                 nop
  10001BFB: 90                 nop
  10001BFC: 90                 nop
  10001BFD: 90                 nop
  10001BFE: 90                 nop
  10001BFF: 90                 nop
  10001C00: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001C04: 8B 48 08           mov         ecx,dword ptr [eax+8]
  10001C07: 41                 inc         ecx
  10001C08: 89 48 08           mov         dword ptr [eax+8],ecx
  10001C0B: 8B C1              mov         eax,ecx
  10001C0D: C2 04 00           ret         4
  10001C10: 56                 push        esi
  10001C11: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10001C15: 8B 46 08           mov         eax,dword ptr [esi+8]
  10001C18: 48                 dec         eax
  10001C19: 89 46 08           mov         dword ptr [esi+8],eax
  10001C1C: 75 16              jne         10001C34
  10001C1E: 85 F6              test        esi,esi
  10001C20: 74 10              je          10001C32
  10001C22: 8B CE              mov         ecx,esi
  10001C24: E8 E7 0B 00 00     call        10002810
  10001C29: 56                 push        esi
  10001C2A: E8 C1 97 00 00     call        1000B3F0
  10001C2F: 83 C4 04           add         esp,4
  10001C32: 33 C0              xor         eax,eax
  10001C34: 5E                 pop         esi
  10001C35: C2 04 00           ret         4
  10001C38: 90                 nop
  10001C39: 90                 nop
  10001C3A: 90                 nop
  10001C3B: 90                 nop
  10001C3C: 90                 nop
  10001C3D: 90                 nop
  10001C3E: 90                 nop
  10001C3F: 90                 nop
  10001C40: 53                 push        ebx
  10001C41: 55                 push        ebp
  10001C42: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  10001C46: 56                 push        esi
  10001C47: 85 ED              test        ebp,ebp
  10001C49: 75 0B              jne         10001C56
  10001C4B: 5E                 pop         esi
  10001C4C: 5D                 pop         ebp
  10001C4D: B8 03 40 00 80     mov         eax,80004003h
  10001C52: 5B                 pop         ebx
  10001C53: C2 10 00           ret         10h
  10001C56: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10001C5A: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10001C5E: 85 D2              test        edx,edx
  10001C60: 74 1F              je          10001C81
  10001C62: 57                 push        edi
  10001C63: B9 04 00 00 00     mov         ecx,4
  10001C68: BF FC 08 01 10     mov         edi,100108FCh
  10001C6D: 8B F3              mov         esi,ebx
  10001C6F: 33 C0              xor         eax,eax
  10001C71: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001C73: 5F                 pop         edi
  10001C74: 74 0B              je          10001C81
  10001C76: 5E                 pop         esi
  10001C77: 5D                 pop         ebp
  10001C78: B8 02 40 00 80     mov         eax,80004002h
  10001C7D: 5B                 pop         ebx
  10001C7E: C2 10 00           ret         10h
  10001C81: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10001C85: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  10001C8D: 8B 41 04           mov         eax,dword ptr [ecx+4]
  10001C90: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10001C94: 85 C9              test        ecx,ecx
  10001C96: 74 17              je          10001CAF
  10001C98: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10001C9C: 51                 push        ecx
  10001C9D: 52                 push        edx
  10001C9E: FF 50 08           call        dword ptr [eax+8]
  10001CA1: 8B F0              mov         esi,eax
  10001CA3: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10001CA7: 85 F6              test        esi,esi
  10001CA9: 75 0F              jne         10001CBA
  10001CAB: 85 C0              test        eax,eax
  10001CAD: 7C 3D              jl          10001CEC
  10001CAF: 5E                 pop         esi
  10001CB0: 5D                 pop         ebp
  10001CB1: B8 0E 00 07 80     mov         eax,8007000Eh
  10001CB6: 5B                 pop         ebx
  10001CB7: C2 10 00           ret         10h
  10001CBA: 85 C0              test        eax,eax
  10001CBC: 7D 13              jge         10001CD1
  10001CBE: 8B 16              mov         edx,dword ptr [esi]
  10001CC0: 6A 01              push        1
  10001CC2: 8B CE              mov         ecx,esi
  10001CC4: FF 52 0C           call        dword ptr [edx+0Ch]
  10001CC7: 5E                 pop         esi
  10001CC8: 5D                 pop         ebp
  10001CC9: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10001CCD: 5B                 pop         ebx
  10001CCE: C2 10 00           ret         10h
  10001CD1: 8B 06              mov         eax,dword ptr [esi]
  10001CD3: 56                 push        esi
  10001CD4: FF 50 04           call        dword ptr [eax+4]
  10001CD7: 8B 0E              mov         ecx,dword ptr [esi]
  10001CD9: 55                 push        ebp
  10001CDA: 53                 push        ebx
  10001CDB: 56                 push        esi
  10001CDC: FF 11              call        dword ptr [ecx]
  10001CDE: 56                 push        esi
  10001CDF: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10001CE3: 8B 16              mov         edx,dword ptr [esi]
  10001CE5: FF 52 08           call        dword ptr [edx+8]
  10001CE8: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10001CEC: 5E                 pop         esi
  10001CED: 5D                 pop         ebp
  10001CEE: 5B                 pop         ebx
  10001CEF: C2 10 00           ret         10h
  10001CF2: 90                 nop
  10001CF3: 90                 nop
  10001CF4: 90                 nop
  10001CF5: 90                 nop
  10001CF6: 90                 nop
  10001CF7: 90                 nop
  10001CF8: 90                 nop
  10001CF9: 90                 nop
  10001CFA: 90                 nop
  10001CFB: 90                 nop
  10001CFC: 90                 nop
  10001CFD: 90                 nop
  10001CFE: 90                 nop
  10001CFF: 90                 nop
  10001D00: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001D04: 85 C0              test        eax,eax
  10001D06: A1 CC 31 01 10     mov         eax,dword ptr ds:[100131CCh]
  10001D0B: 74 0B              je          10001D18
  10001D0D: 40                 inc         eax
  10001D0E: A3 CC 31 01 10     mov         dword ptr ds:[100131CCh],eax
  10001D13: 33 C0              xor         eax,eax
  10001D15: C2 08 00           ret         8
  10001D18: 48                 dec         eax
  10001D19: A3 CC 31 01 10     mov         dword ptr ds:[100131CCh],eax
  10001D1E: 33 C0              xor         eax,eax
  10001D20: C2 08 00           ret         8
  10001D23: 90                 nop
  10001D24: 90                 nop
  10001D25: 90                 nop
  10001D26: 90                 nop
  10001D27: 90                 nop
  10001D28: 90                 nop
  10001D29: 90                 nop
  10001D2A: 90                 nop
  10001D2B: 90                 nop
  10001D2C: 90                 nop
  10001D2D: 90                 nop
  10001D2E: 90                 nop
  10001D2F: 90                 nop

; === EXPORT: DllGetClassObject ===
  10001D30: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001D34: 53                 push        ebx
  10001D35: 55                 push        ebp
  10001D36: 56                 push        esi
  10001D37: 57                 push        edi
  10001D38: B9 04 00 00 00     mov         ecx,4
  10001D3D: BF FC 08 01 10     mov         edi,100108FCh
  10001D42: 8B F0              mov         esi,eax
  10001D44: 33 D2              xor         edx,edx
  10001D46: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001D48: 74 1E              je          10001D68
  10001D4A: 8B F0              mov         esi,eax
  10001D4C: B9 04 00 00 00     mov         ecx,4
  10001D51: BF DC 08 01 10     mov         edi,100108DCh
  10001D56: 33 C0              xor         eax,eax
  10001D58: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001D5A: 74 0C              je          10001D68
  10001D5C: 5F                 pop         edi
  10001D5D: 5E                 pop         esi
  10001D5E: 5D                 pop         ebp
  10001D5F: B8 02 40 00 80     mov         eax,80004002h
  10001D64: 5B                 pop         ebx
  10001D65: C2 0C 00           ret         0Ch
  10001D68: 8B 15 28 30 01 10  mov         edx,dword ptr ds:[10013028h]
  10001D6E: 33 C0              xor         eax,eax
  10001D70: 85 D2              test        edx,edx
  10001D72: 7E 1F              jle         10001D93
  10001D74: BB 00 30 01 10     mov         ebx,10013000h
  10001D79: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10001D7D: 8B 73 04           mov         esi,dword ptr [ebx+4]
  10001D80: B9 04 00 00 00     mov         ecx,4
  10001D85: 33 ED              xor         ebp,ebp
  10001D87: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10001D89: 74 14              je          10001D9F
  10001D8B: 40                 inc         eax
  10001D8C: 83 C3 14           add         ebx,14h
  10001D8F: 3B C2              cmp         eax,edx
  10001D91: 7C E6              jl          10001D79
  10001D93: 5F                 pop         edi
  10001D94: 5E                 pop         esi
  10001D95: 5D                 pop         ebp
  10001D96: B8 11 01 04 80     mov         eax,80040111h
  10001D9B: 5B                 pop         ebx
  10001D9C: C2 0C 00           ret         0Ch
  10001D9F: 6A 0C              push        0Ch
  10001DA1: E8 50 96 00 00     call        1000B3F6
  10001DA6: 83 C4 04           add         esp,4
  10001DA9: 85 C0              test        eax,eax
  10001DAB: 74 0A              je          10001DB7
  10001DAD: 53                 push        ebx
  10001DAE: 8B C8              mov         ecx,eax
  10001DB0: E8 AB FD FF FF     call        10001B60
  10001DB5: EB 02              jmp         10001DB9
  10001DB7: 33 C0              xor         eax,eax
  10001DB9: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10001DBD: 85 C0              test        eax,eax
  10001DBF: 89 01              mov         dword ptr [ecx],eax
  10001DC1: 75 0C              jne         10001DCF
  10001DC3: 5F                 pop         edi
  10001DC4: 5E                 pop         esi
  10001DC5: 5D                 pop         ebp
  10001DC6: B8 0E 00 07 80     mov         eax,8007000Eh
  10001DCB: 5B                 pop         ebx
  10001DCC: C2 0C 00           ret         0Ch
  10001DCF: 8B 10              mov         edx,dword ptr [eax]
  10001DD1: 50                 push        eax
  10001DD2: FF 52 04           call        dword ptr [edx+4]
  10001DD5: 5F                 pop         edi
  10001DD6: 5E                 pop         esi
  10001DD7: 5D                 pop         ebp
  10001DD8: 33 C0              xor         eax,eax
  10001DDA: 5B                 pop         ebx
  10001DDB: C2 0C 00           ret         0Ch
  10001DDE: 90                 nop
  10001DDF: 90                 nop
  10001DE0: A1 28 30 01 10     mov         eax,dword ptr ds:[10013028h]
  10001DE5: 57                 push        edi
  10001DE6: 33 FF              xor         edi,edi
  10001DE8: 85 C0              test        eax,eax
  10001DEA: 7E 27              jle         10001E13
  10001DEC: 53                 push        ebx
  10001DED: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10001DF1: 56                 push        esi
  10001DF2: BE 0C 30 01 10     mov         esi,1001300Ch
  10001DF7: 8B 06              mov         eax,dword ptr [esi]
  10001DF9: 85 C0              test        eax,eax
  10001DFB: 74 07              je          10001E04
  10001DFD: 8B 4E F8           mov         ecx,dword ptr [esi-8]
  10001E00: 51                 push        ecx
  10001E01: 53                 push        ebx
  10001E02: FF D0              call        eax
  10001E04: A1 28 30 01 10     mov         eax,dword ptr ds:[10013028h]
  10001E09: 47                 inc         edi
  10001E0A: 83 C6 14           add         esi,14h
  10001E0D: 3B F8              cmp         edi,eax
  10001E0F: 7C E6              jl          10001DF7
  10001E11: 5E                 pop         esi
  10001E12: 5B                 pop         ebx
  10001E13: 5F                 pop         edi
  10001E14: C3                 ret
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

; === EXPORT: DllCanUnloadNow ===
  10001E20: A1 CC 31 01 10     mov         eax,dword ptr ds:[100131CCh]
  10001E25: 85 C0              test        eax,eax
  10001E27: 7F 0C              jg          10001E35
  10001E29: A1 D4 31 01 10     mov         eax,dword ptr ds:[100131D4h]
  10001E2E: 85 C0              test        eax,eax
  10001E30: 75 03              jne         10001E35
  10001E32: 33 C0              xor         eax,eax
  10001E34: C3                 ret
  10001E35: B8 01 00 00 00     mov         eax,1
  10001E3A: C3                 ret
  10001E3B: 90                 nop
  10001E3C: 90                 nop
  10001E3D: 90                 nop
  10001E3E: 90                 nop
  10001E3F: 90                 nop
  10001E40: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001E44: 83 E8 00           sub         eax,0
  10001E47: 74 55              je          10001E9E
  10001E49: 48                 dec         eax
  10001E4A: 75 5C              jne         10001EA8
  10001E4C: 56                 push        esi
  10001E4D: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10001E51: 56                 push        esi
  10001E52: FF 15 48 C0 00 10  call        dword ptr ds:[1000C048h]    ; KERNEL32.dll!DisableThreadLibraryCalls
  10001E58: 68 38 31 01 10     push        10013138h
  10001E5D: C7 05 34 31 01 10  mov         dword ptr ds:[10013134h],1
            01 00 00 00
  10001E67: C7 05 38 31 01 10  mov         dword ptr ds:[10013138h],94h
            94 00 00 00
  10001E71: FF 15 C0 C0 00 10  call        dword ptr ds:[1000C0C0h]    ; KERNEL32.dll!GetVersionExA
  10001E77: 85 C0              test        eax,eax
  10001E79: 74 0A              je          10001E85
  10001E7B: A1 48 31 01 10     mov         eax,dword ptr ds:[10013148h]
  10001E80: A3 34 31 01 10     mov         dword ptr ds:[10013134h],eax
  10001E85: 6A 01              push        1
  10001E87: 89 35 30 31 01 10  mov         dword ptr ds:[10013130h],esi
  10001E8D: E8 4E FF FF FF     call        10001DE0
  10001E92: 83 C4 04           add         esp,4
  10001E95: B8 01 00 00 00     mov         eax,1
  10001E9A: 5E                 pop         esi
  10001E9B: C2 0C 00           ret         0Ch
  10001E9E: 6A 00              push        0
  10001EA0: E8 3B FF FF FF     call        10001DE0
  10001EA5: 83 C4 04           add         esp,4
  10001EA8: B8 01 00 00 00     mov         eax,1
  10001EAD: C2 0C 00           ret         0Ch
  10001EB0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10001EB4: 50                 push        eax
  10001EB5: 68 48 DC 00 10     push        1000DC48h
  10001EBA: 6A 01              push        1
  10001EBC: 6A 00              push        0
  10001EBE: 68 B8 EC 00 10     push        1000ECB8h
  10001EC3: FF 15 64 C1 00 10  call        dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10001EC9: C2 04 00           ret         4
  10001ECC: 90                 nop
  10001ECD: 90                 nop
  10001ECE: 90                 nop
  10001ECF: 90                 nop
  10001ED0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10001ED4: 56                 push        esi
  10001ED5: 8D 44 24 14        lea         eax,[esp+14h]
  10001ED9: 57                 push        edi
  10001EDA: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  10001EDE: 50                 push        eax
  10001EDF: 68 FC 08 01 10     push        100108FCh
  10001EE4: 6A 01              push        1
  10001EE6: 51                 push        ecx
  10001EE7: 68 88 EE 00 10     push        1000EE88h
  10001EEC: C7 07 00 00 00 00  mov         dword ptr [edi],0
  10001EF2: FF 15 64 C1 00 10  call        dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10001EF8: 85 C0              test        eax,eax
  10001EFA: 7C 63              jl          10001F5F
  10001EFC: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10001F00: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10001F04: 51                 push        ecx
  10001F05: 68 68 DA 00 10     push        1000DA68h
  10001F0A: 8B 10              mov         edx,dword ptr [eax]
  10001F0C: 50                 push        eax
  10001F0D: FF 12              call        dword ptr [edx]
  10001F0F: 8B F0              mov         esi,eax
  10001F11: 85 F6              test        esi,esi
  10001F13: 7D 11              jge         10001F26
  10001F15: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10001F19: 50                 push        eax
  10001F1A: 8B 10              mov         edx,dword ptr [eax]
  10001F1C: FF 52 08           call        dword ptr [edx+8]
  10001F1F: 8B C6              mov         eax,esi
  10001F21: 5F                 pop         edi
  10001F22: 5E                 pop         esi
  10001F23: C2 10 00           ret         10h
  10001F26: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10001F2A: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10001F2E: 52                 push        edx
  10001F2F: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10001F33: 8B 08              mov         ecx,dword ptr [eax]
  10001F35: 52                 push        edx
  10001F36: 50                 push        eax
  10001F37: FF 51 0C           call        dword ptr [ecx+0Ch]
  10001F3A: 8B F0              mov         esi,eax
  10001F3C: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10001F40: 50                 push        eax
  10001F41: 8B 08              mov         ecx,dword ptr [eax]
  10001F43: FF 51 08           call        dword ptr [ecx+8]
  10001F46: 85 F6              test        esi,esi
  10001F48: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10001F4C: 7D 0D              jge         10001F5B
  10001F4E: 8B 10              mov         edx,dword ptr [eax]
  10001F50: 50                 push        eax
  10001F51: FF 52 08           call        dword ptr [edx+8]
  10001F54: 8B C6              mov         eax,esi
  10001F56: 5F                 pop         edi
  10001F57: 5E                 pop         esi
  10001F58: C2 10 00           ret         10h
  10001F5B: 89 07              mov         dword ptr [edi],eax
  10001F5D: 33 C0              xor         eax,eax
  10001F5F: 5F                 pop         edi
  10001F60: 5E                 pop         esi
  10001F61: C2 10 00           ret         10h
  10001F64: 90                 nop
  10001F65: 90                 nop
  10001F66: 90                 nop
  10001F67: 90                 nop
  10001F68: 90                 nop
  10001F69: 90                 nop
  10001F6A: 90                 nop
  10001F6B: 90                 nop
  10001F6C: 90                 nop
  10001F6D: 90                 nop
  10001F6E: 90                 nop
  10001F6F: 90                 nop
  10001F70: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10001F74: 56                 push        esi
  10001F75: 8B F1              mov         esi,ecx
  10001F77: 50                 push        eax
  10001F78: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10001F7C: 51                 push        ecx
  10001F7D: 8B CE              mov         ecx,esi
  10001F7F: E8 1C 5C 00 00     call        10007BA0
  10001F84: 33 C0              xor         eax,eax
  10001F86: 8D 56 20           lea         edx,[esi+20h]
  10001F89: 89 46 10           mov         dword ptr [esi+10h],eax
  10001F8C: 89 46 14           mov         dword ptr [esi+14h],eax
  10001F8F: 89 46 18           mov         dword ptr [esi+18h],eax
  10001F92: 89 46 1C           mov         dword ptr [esi+1Ch],eax
  10001F95: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10001F99: 8B 08              mov         ecx,dword ptr [eax]
  10001F9B: 89 0A              mov         dword ptr [edx],ecx
  10001F9D: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10001FA0: 89 4A 04           mov         dword ptr [edx+4],ecx
  10001FA3: 8B 48 08           mov         ecx,dword ptr [eax+8]
  10001FA6: 89 4A 08           mov         dword ptr [edx+8],ecx
  10001FA9: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10001FAD: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10001FB0: 89 4E 30           mov         dword ptr [esi+30h],ecx
  10001FB3: 89 42 0C           mov         dword ptr [edx+0Ch],eax
  10001FB6: 8B C6              mov         eax,esi
  10001FB8: 5E                 pop         esi
  10001FB9: C2 10 00           ret         10h
  10001FBC: 90                 nop
  10001FBD: 90                 nop
  10001FBE: 90                 nop
  10001FBF: 90                 nop
  10001FC0: 6A FF              push        0FFFFFFFFh
  10001FC2: 68 88 B7 00 10     push        1000B788h
  10001FC7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10001FCD: 50                 push        eax
  10001FCE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10001FD5: 51                 push        ecx
  10001FD6: 56                 push        esi
  10001FD7: 8B F1              mov         esi,ecx
  10001FD9: 89 74 24 04        mov         dword ptr [esp+4],esi
  10001FDD: 8B 46 14           mov         eax,dword ptr [esi+14h]
  10001FE0: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10001FE8: 85 C0              test        eax,eax
  10001FEA: 74 0D              je          10001FF9
  10001FEC: 8B 08              mov         ecx,dword ptr [eax]
  10001FEE: 50                 push        eax
  10001FEF: FF 51 08           call        dword ptr [ecx+8]
  10001FF2: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  10001FF9: 85 F6              test        esi,esi
  10001FFB: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  10002003: 74 05              je          1000200A
  10002005: 8D 4E 04           lea         ecx,[esi+4]
  10002008: EB 02              jmp         1000200C
  1000200A: 33 C9              xor         ecx,ecx
  1000200C: E8 3F 5B 00 00     call        10007B50
  10002011: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10002015: 5E                 pop         esi
  10002016: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000201D: 83 C4 10           add         esp,10h
  10002020: C3                 ret
  10002021: 90                 nop
  10002022: 90                 nop
  10002023: 90                 nop
  10002024: 90                 nop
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
  10002030: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002034: 56                 push        esi
  10002035: 57                 push        edi
  10002036: B9 04 00 00 00     mov         ecx,4
  1000203B: BF A8 DC 00 10     mov         edi,1000DCA8h
  10002040: 8B F0              mov         esi,eax
  10002042: 33 D2              xor         edx,edx
  10002044: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10002046: 75 2D              jne         10002075
  10002048: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000204C: 85 C0              test        eax,eax
  1000204E: 74 13              je          10002063
  10002050: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002054: 83 C0 0C           add         eax,0Ch
  10002057: 51                 push        ecx
  10002058: 50                 push        eax
  10002059: E8 52 5C 00 00     call        10007CB0
  1000205E: 5F                 pop         edi
  1000205F: 5E                 pop         esi
  10002060: C2 0C 00           ret         0Ch
  10002063: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002067: 33 C0              xor         eax,eax
  10002069: 51                 push        ecx
  1000206A: 50                 push        eax
  1000206B: E8 40 5C 00 00     call        10007CB0
  10002070: 5F                 pop         edi
  10002071: 5E                 pop         esi
  10002072: C2 0C 00           ret         0Ch
  10002075: B9 04 00 00 00     mov         ecx,4
  1000207A: BF 5C 0D 01 10     mov         edi,10010D5Ch
  1000207F: 8B F0              mov         esi,eax
  10002081: 33 D2              xor         edx,edx
  10002083: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10002085: 75 1B              jne         100020A2
  10002087: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000208B: 85 C0              test        eax,eax
  1000208D: 74 D4              je          10002063
  1000208F: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002093: 83 C0 0C           add         eax,0Ch
  10002096: 51                 push        ecx
  10002097: 50                 push        eax
  10002098: E8 13 5C 00 00     call        10007CB0
  1000209D: 5F                 pop         edi
  1000209E: 5E                 pop         esi
  1000209F: C2 0C 00           ret         0Ch
  100020A2: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  100020A6: 52                 push        edx
  100020A7: 50                 push        eax
  100020A8: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100020AC: 50                 push        eax
  100020AD: E8 4E 5B 00 00     call        10007C00
  100020B2: 5F                 pop         edi
  100020B3: 5E                 pop         esi
  100020B4: C2 0C 00           ret         0Ch
  100020B7: 90                 nop
  100020B8: 90                 nop
  100020B9: 90                 nop
  100020BA: 90                 nop
  100020BB: 90                 nop
  100020BC: 90                 nop
  100020BD: 90                 nop
  100020BE: 90                 nop
  100020BF: 90                 nop
  100020C0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100020C4: 85 C0              test        eax,eax
  100020C6: 75 08              jne         100020D0
  100020C8: B8 03 40 00 80     mov         eax,80004003h
  100020CD: C2 08 00           ret         8
  100020D0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100020D4: 83 C1 14           add         ecx,14h
  100020D7: 8B 11              mov         edx,dword ptr [ecx]
  100020D9: 89 10              mov         dword ptr [eax],edx
  100020DB: 8B 51 04           mov         edx,dword ptr [ecx+4]
  100020DE: 89 50 04           mov         dword ptr [eax+4],edx
  100020E1: 8B 51 08           mov         edx,dword ptr [ecx+8]
  100020E4: 89 50 08           mov         dword ptr [eax+8],edx
  100020E7: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  100020EA: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  100020ED: 33 C0              xor         eax,eax
  100020EF: C2 08 00           ret         8
  100020F2: 90                 nop
  100020F3: 90                 nop
  100020F4: 90                 nop
  100020F5: 90                 nop
  100020F6: 90                 nop
  100020F7: 90                 nop
  100020F8: 90                 nop
  100020F9: 90                 nop
  100020FA: 90                 nop
  100020FB: 90                 nop
  100020FC: 90                 nop
  100020FD: 90                 nop
  100020FE: 90                 nop
  100020FF: 90                 nop
  10002100: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10002104: 85 C0              test        eax,eax
  10002106: 75 08              jne         10002110
  10002108: B8 03 40 00 80     mov         eax,80004003h
  1000210D: C2 0C 00           ret         0Ch
  10002110: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002114: 8B 51 04           mov         edx,dword ptr [ecx+4]
  10002117: 89 10              mov         dword ptr [eax],edx
  10002119: 33 C0              xor         eax,eax
  1000211B: C2 0C 00           ret         0Ch
  1000211E: 90                 nop
  1000211F: 90                 nop
  10002120: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002126: 6A FF              push        0FFFFFFFFh
  10002128: 68 A8 B7 00 10     push        1000B7A8h
  1000212D: 50                 push        eax
  1000212E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002135: 53                 push        ebx
  10002136: 56                 push        esi
  10002137: 57                 push        edi
  10002138: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1000213C: 8B 77 24           mov         esi,dword ptr [edi+24h]
  1000213F: 56                 push        esi
  10002140: 89 74 24 20        mov         dword ptr [esp+20h],esi
  10002144: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000214A: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  1000214E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10002156: 85 DB              test        ebx,ebx
  10002158: 74 06              je          10002160
  1000215A: 8B 03              mov         eax,dword ptr [ebx]
  1000215C: 53                 push        ebx
  1000215D: FF 50 04           call        dword ptr [eax+4]
  10002160: 8B 47 08           mov         eax,dword ptr [edi+8]
  10002163: 85 C0              test        eax,eax
  10002165: 74 06              je          1000216D
  10002167: 8B 08              mov         ecx,dword ptr [eax]
  10002169: 50                 push        eax
  1000216A: FF 51 08           call        dword ptr [ecx+8]
  1000216D: 56                 push        esi
  1000216E: 89 5F 08           mov         dword ptr [edi+8],ebx
  10002171: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002177: 5F                 pop         edi
  10002178: 5E                 pop         esi
  10002179: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000217D: 33 C0              xor         eax,eax
  1000217F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002186: 5B                 pop         ebx
  10002187: 83 C4 0C           add         esp,0Ch
  1000218A: C2 08 00           ret         8
  1000218D: 90                 nop
  1000218E: 90                 nop
  1000218F: 90                 nop
  10002190: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002196: 6A FF              push        0FFFFFFFFh
  10002198: 68 C8 B7 00 10     push        1000B7C8h
  1000219D: 50                 push        eax
  1000219E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100021A5: 53                 push        ebx
  100021A6: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  100021AA: 56                 push        esi
  100021AB: 85 DB              test        ebx,ebx
  100021AD: 57                 push        edi
  100021AE: 75 19              jne         100021C9
  100021B0: B8 03 40 00 80     mov         eax,80004003h
  100021B5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100021B9: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100021C0: 5F                 pop         edi
  100021C1: 5E                 pop         esi
  100021C2: 5B                 pop         ebx
  100021C3: 83 C4 0C           add         esp,0Ch
  100021C6: C2 08 00           ret         8
  100021C9: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  100021CD: 8B 77 24           mov         esi,dword ptr [edi+24h]
  100021D0: 56                 push        esi
  100021D1: 89 74 24 24        mov         dword ptr [esp+24h],esi
  100021D5: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100021DB: 8B 47 08           mov         eax,dword ptr [edi+8]
  100021DE: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  100021E6: 85 C0              test        eax,eax
  100021E8: 74 06              je          100021F0
  100021EA: 8B 08              mov         ecx,dword ptr [eax]
  100021EC: 50                 push        eax
  100021ED: FF 51 04           call        dword ptr [ecx+4]
  100021F0: 8B 57 08           mov         edx,dword ptr [edi+8]
  100021F3: 56                 push        esi
  100021F4: 89 13              mov         dword ptr [ebx],edx
  100021F6: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100021FC: 5F                 pop         edi
  100021FD: 5E                 pop         esi
  100021FE: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002202: 33 C0              xor         eax,eax
  10002204: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000220B: 5B                 pop         ebx
  1000220C: 83 C4 0C           add         esp,0Ch
  1000220F: C2 08 00           ret         8
  10002212: 90                 nop
  10002213: 90                 nop
  10002214: 90                 nop
  10002215: 90                 nop
  10002216: 90                 nop
  10002217: 90                 nop
  10002218: 90                 nop
  10002219: 90                 nop
  1000221A: 90                 nop
  1000221B: 90                 nop
  1000221C: 90                 nop
  1000221D: 90                 nop
  1000221E: 90                 nop
  1000221F: 90                 nop
  10002220: 56                 push        esi
  10002221: 57                 push        edi
  10002222: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10002226: 8B 77 24           mov         esi,dword ptr [edi+24h]
  10002229: 56                 push        esi
  1000222A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10002230: 56                 push        esi
  10002231: C7 47 04 00 00 00  mov         dword ptr [edi+4],0
            00
  10002238: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000223E: 5F                 pop         edi
  1000223F: 33 C0              xor         eax,eax
  10002241: 5E                 pop         esi
  10002242: C2 04 00           ret         4
  10002245: 90                 nop
  10002246: 90                 nop
  10002247: 90                 nop
  10002248: 90                 nop
  10002249: 90                 nop
  1000224A: 90                 nop
  1000224B: 90                 nop
  1000224C: 90                 nop
  1000224D: 90                 nop
  1000224E: 90                 nop
  1000224F: 90                 nop
  10002250: 56                 push        esi
  10002251: 57                 push        edi
  10002252: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10002256: 8B 77 24           mov         esi,dword ptr [edi+24h]
  10002259: 56                 push        esi
  1000225A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10002260: 56                 push        esi
  10002261: C7 47 04 01 00 00  mov         dword ptr [edi+4],1
            00
  10002268: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000226E: 5F                 pop         edi
  1000226F: 33 C0              xor         eax,eax
  10002271: 5E                 pop         esi
  10002272: C2 04 00           ret         4
  10002275: 90                 nop
  10002276: 90                 nop
  10002277: 90                 nop
  10002278: 90                 nop
  10002279: 90                 nop
  1000227A: 90                 nop
  1000227B: 90                 nop
  1000227C: 90                 nop
  1000227D: 90                 nop
  1000227E: 90                 nop
  1000227F: 90                 nop
  10002280: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002286: 6A FF              push        0FFFFFFFFh
  10002288: 68 E8 B7 00 10     push        1000B7E8h
  1000228D: 50                 push        eax
  1000228E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002295: 53                 push        ebx
  10002296: 56                 push        esi
  10002297: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1000229B: 57                 push        edi
  1000229C: 8B 7E 24           mov         edi,dword ptr [esi+24h]
  1000229F: 57                 push        edi
  100022A0: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  100022A4: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100022AA: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  100022AE: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  100022B2: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  100022B5: 89 4E 10           mov         dword ptr [esi+10h],ecx
  100022B8: 8B 46 04           mov         eax,dword ptr [esi+4]
  100022BB: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  100022C3: 85 C0              test        eax,eax
  100022C5: 75 29              jne         100022F0
  100022C7: 8B 16              mov         edx,dword ptr [esi]
  100022C9: 56                 push        esi
  100022CA: FF 52 14           call        dword ptr [edx+14h]
  100022CD: 8B D8              mov         ebx,eax
  100022CF: 85 DB              test        ebx,ebx
  100022D1: 7D 1D              jge         100022F0
  100022D3: 57                 push        edi
  100022D4: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100022DA: 8B C3              mov         eax,ebx
  100022DC: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100022E0: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100022E7: 5F                 pop         edi
  100022E8: 5E                 pop         esi
  100022E9: 5B                 pop         ebx
  100022EA: 83 C4 0C           add         esp,0Ch
  100022ED: C2 0C 00           ret         0Ch
  100022F0: 57                 push        edi
  100022F1: C7 46 04 02 00 00  mov         dword ptr [esi+4],2
            00
  100022F8: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100022FE: 5F                 pop         edi
  100022FF: 5E                 pop         esi
  10002300: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002304: 33 C0              xor         eax,eax
  10002306: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000230D: 5B                 pop         ebx
  1000230E: 83 C4 0C           add         esp,0Ch
  10002311: C2 0C 00           ret         0Ch
  10002314: 90                 nop
  10002315: 90                 nop
  10002316: 90                 nop
  10002317: 90                 nop
  10002318: 90                 nop
  10002319: 90                 nop
  1000231A: 90                 nop
  1000231B: 90                 nop
  1000231C: 90                 nop
  1000231D: 90                 nop
  1000231E: 90                 nop
  1000231F: 90                 nop
  10002320: 56                 push        esi
  10002321: 57                 push        edi
  10002322: 8B F9              mov         edi,ecx
  10002324: 8B 47 14           mov         eax,dword ptr [edi+14h]
  10002327: 85 C0              test        eax,eax
  10002329: 75 0A              jne         10002335
  1000232B: 5F                 pop         edi
  1000232C: B8 13 02 04 80     mov         eax,80040213h
  10002331: 5E                 pop         esi
  10002332: C2 04 00           ret         4
  10002335: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10002339: 8B 08              mov         ecx,dword ptr [eax]
  1000233B: 56                 push        esi
  1000233C: 50                 push        eax
  1000233D: FF 51 0C           call        dword ptr [ecx+0Ch]
  10002340: 85 C0              test        eax,eax
  10002342: 7C 16              jl          1000235A
  10002344: 8B 57 18           mov         edx,dword ptr [edi+18h]
  10002347: 8B 06              mov         eax,dword ptr [esi]
  10002349: 2B C2              sub         eax,edx
  1000234B: 89 06              mov         dword ptr [esi],eax
  1000234D: 8B 47 1C           mov         eax,dword ptr [edi+1Ch]
  10002350: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10002353: 1B C8              sbb         ecx,eax
  10002355: 33 C0              xor         eax,eax
  10002357: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000235A: 5F                 pop         edi
  1000235B: 5E                 pop         esi
  1000235C: C2 04 00           ret         4
  1000235F: 90                 nop
  10002360: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002364: 56                 push        esi
  10002365: 57                 push        edi
  10002366: B9 04 00 00 00     mov         ecx,4
  1000236B: BF 98 DC 00 10     mov         edi,1000DC98h
  10002370: 8B F0              mov         esi,eax
  10002372: 33 D2              xor         edx,edx
  10002374: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10002376: 75 2D              jne         100023A5
  10002378: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000237C: 85 C0              test        eax,eax
  1000237E: 74 13              je          10002393
  10002380: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002384: 83 C0 0C           add         eax,0Ch
  10002387: 51                 push        ecx
  10002388: 50                 push        eax
  10002389: E8 22 59 00 00     call        10007CB0
  1000238E: 5F                 pop         edi
  1000238F: 5E                 pop         esi
  10002390: C2 0C 00           ret         0Ch
  10002393: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002397: 33 C0              xor         eax,eax
  10002399: 51                 push        ecx
  1000239A: 50                 push        eax
  1000239B: E8 10 59 00 00     call        10007CB0
  100023A0: 5F                 pop         edi
  100023A1: 5E                 pop         esi
  100023A2: C2 0C 00           ret         0Ch
  100023A5: B9 04 00 00 00     mov         ecx,4
  100023AA: BF A8 DC 00 10     mov         edi,1000DCA8h
  100023AF: 8B F0              mov         esi,eax
  100023B1: 33 D2              xor         edx,edx
  100023B3: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100023B5: 74 C1              je          10002378
  100023B7: B9 04 00 00 00     mov         ecx,4
  100023BC: BF 5C 0D 01 10     mov         edi,10010D5Ch
  100023C1: 8B F0              mov         esi,eax
  100023C3: 33 D2              xor         edx,edx
  100023C5: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100023C7: 74 AF              je          10002378
  100023C9: B9 04 00 00 00     mov         ecx,4
  100023CE: BF 08 DC 00 10     mov         edi,1000DC08h
  100023D3: 8B F0              mov         esi,eax
  100023D5: 33 D2              xor         edx,edx
  100023D7: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100023D9: 75 1B              jne         100023F6
  100023DB: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100023DF: 85 C0              test        eax,eax
  100023E1: 74 B0              je          10002393
  100023E3: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100023E7: 83 C0 10           add         eax,10h
  100023EA: 51                 push        ecx
  100023EB: 50                 push        eax
  100023EC: E8 BF 58 00 00     call        10007CB0
  100023F1: 5F                 pop         edi
  100023F2: 5E                 pop         esi
  100023F3: C2 0C 00           ret         0Ch
  100023F6: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  100023FA: 52                 push        edx
  100023FB: 50                 push        eax
  100023FC: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10002400: 50                 push        eax
  10002401: E8 FA 57 00 00     call        10007C00
  10002406: 5F                 pop         edi
  10002407: 5E                 pop         esi
  10002408: C2 0C 00           ret         0Ch
  1000240B: 90                 nop
  1000240C: 90                 nop
  1000240D: 90                 nop
  1000240E: 90                 nop
  1000240F: 90                 nop
  10002410: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002414: 56                 push        esi
  10002415: 8B F1              mov         esi,ecx
  10002417: 57                 push        edi
  10002418: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000241C: 50                 push        eax
  1000241D: 51                 push        ecx
  1000241E: 8B CE              mov         ecx,esi
  10002420: E8 7B 57 00 00     call        10007BA0
  10002425: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10002429: 33 C0              xor         eax,eax
  1000242B: 89 46 14           mov         dword ptr [esi+14h],eax
  1000242E: 89 46 18           mov         dword ptr [esi+18h],eax
  10002431: 89 46 20           mov         dword ptr [esi+20h],eax
  10002434: 89 46 24           mov         dword ptr [esi+24h],eax
  10002437: 8B 39              mov         edi,dword ptr [ecx]
  10002439: 8D 56 28           lea         edx,[esi+28h]
  1000243C: 89 7E 28           mov         dword ptr [esi+28h],edi
  1000243F: 8B 79 04           mov         edi,dword ptr [ecx+4]
  10002442: 89 7A 04           mov         dword ptr [edx+4],edi
  10002445: 8B 79 08           mov         edi,dword ptr [ecx+8]
  10002448: 89 7A 08           mov         dword ptr [edx+8],edi
  1000244B: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1000244E: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  10002451: 89 46 40           mov         dword ptr [esi+40h],eax
  10002454: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  10002457: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000245B: 89 46 44           mov         dword ptr [esi+44h],eax
  1000245E: 89 56 38           mov         dword ptr [esi+38h],edx
  10002461: C7 46 48 01 00 00  mov         dword ptr [esi+48h],1
            00
  10002468: 8B C6              mov         eax,esi
  1000246A: 5F                 pop         edi
  1000246B: 5E                 pop         esi
  1000246C: C2 10 00           ret         10h
  1000246F: 90                 nop
  10002470: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002474: 56                 push        esi
  10002475: 8B F1              mov         esi,ecx
  10002477: 57                 push        edi
  10002478: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000247C: 50                 push        eax
  1000247D: 51                 push        ecx
  1000247E: 8B CE              mov         ecx,esi
  10002480: E8 1B 57 00 00     call        10007BA0
  10002485: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10002489: 33 C0              xor         eax,eax
  1000248B: 89 46 14           mov         dword ptr [esi+14h],eax
  1000248E: 89 46 18           mov         dword ptr [esi+18h],eax
  10002491: 89 46 20           mov         dword ptr [esi+20h],eax
  10002494: 89 46 24           mov         dword ptr [esi+24h],eax
  10002497: 8B 39              mov         edi,dword ptr [ecx]
  10002499: 8D 56 28           lea         edx,[esi+28h]
  1000249C: 89 7E 28           mov         dword ptr [esi+28h],edi
  1000249F: 8B 79 04           mov         edi,dword ptr [ecx+4]
  100024A2: 89 7A 04           mov         dword ptr [edx+4],edi
  100024A5: 8B 79 08           mov         edi,dword ptr [ecx+8]
  100024A8: 89 7A 08           mov         dword ptr [edx+8],edi
  100024AB: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  100024AE: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  100024B1: 89 46 40           mov         dword ptr [esi+40h],eax
  100024B4: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  100024B7: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  100024BB: 89 46 44           mov         dword ptr [esi+44h],eax
  100024BE: 89 56 38           mov         dword ptr [esi+38h],edx
  100024C1: C7 46 48 01 00 00  mov         dword ptr [esi+48h],1
            00
  100024C8: 8B C6              mov         eax,esi
  100024CA: 5F                 pop         edi
  100024CB: 5E                 pop         esi
  100024CC: C2 14 00           ret         14h
  100024CF: 90                 nop
  100024D0: 6A FF              push        0FFFFFFFFh
  100024D2: 68 08 B8 00 10     push        1000B808h
  100024D7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100024DD: 50                 push        eax
  100024DE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100024E5: 51                 push        ecx
  100024E6: 56                 push        esi
  100024E7: 8B F1              mov         esi,ecx
  100024E9: 89 74 24 04        mov         dword ptr [esp+4],esi
  100024ED: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  100024F0: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  100024F8: 50                 push        eax
  100024F9: E8 F2 8E 00 00     call        1000B3F0
  100024FE: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10002501: 83 C4 04           add         esp,4
  10002504: 85 C0              test        eax,eax
  10002506: 74 0D              je          10002515
  10002508: 8B 08              mov         ecx,dword ptr [eax]
  1000250A: 50                 push        eax
  1000250B: FF 51 08           call        dword ptr [ecx+8]
  1000250E: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  10002515: 85 F6              test        esi,esi
  10002517: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1000251F: 74 05              je          10002526
  10002521: 8D 4E 04           lea         ecx,[esi+4]
  10002524: EB 02              jmp         10002528
  10002526: 33 C9              xor         ecx,ecx
  10002528: E8 23 56 00 00     call        10007B50
  1000252D: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10002531: 5E                 pop         esi
  10002532: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002539: 83 C4 10           add         esp,10h
  1000253C: C3                 ret
  1000253D: 90                 nop
  1000253E: 90                 nop
  1000253F: 90                 nop
  10002540: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002544: 85 C0              test        eax,eax
  10002546: 75 08              jne         10002550
  10002548: B8 03 40 00 80     mov         eax,80004003h
  1000254D: C2 08 00           ret         8
  10002550: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002554: 83 C1 1C           add         ecx,1Ch
  10002557: 8B 11              mov         edx,dword ptr [ecx]
  10002559: 89 10              mov         dword ptr [eax],edx
  1000255B: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1000255E: 89 50 04           mov         dword ptr [eax+4],edx
  10002561: 8B 51 08           mov         edx,dword ptr [ecx+8]
  10002564: 89 50 08           mov         dword ptr [eax+8],edx
  10002567: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1000256A: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  1000256D: 33 C0              xor         eax,eax
  1000256F: C2 08 00           ret         8
  10002572: 90                 nop
  10002573: 90                 nop
  10002574: 90                 nop
  10002575: 90                 nop
  10002576: 90                 nop
  10002577: 90                 nop
  10002578: 90                 nop
  10002579: 90                 nop
  1000257A: 90                 nop
  1000257B: 90                 nop
  1000257C: 90                 nop
  1000257D: 90                 nop
  1000257E: 90                 nop
  1000257F: 90                 nop
  10002580: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10002584: 85 C0              test        eax,eax
  10002586: 75 08              jne         10002590
  10002588: B8 03 40 00 80     mov         eax,80004003h
  1000258D: C2 0C 00           ret         0Ch
  10002590: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002594: 8B 51 08           mov         edx,dword ptr [ecx+8]
  10002597: 89 10              mov         dword ptr [eax],edx
  10002599: 33 C0              xor         eax,eax
  1000259B: C2 0C 00           ret         0Ch
  1000259E: 90                 nop
  1000259F: 90                 nop
  100025A0: 8B 01              mov         eax,dword ptr [ecx]
  100025A2: 50                 push        eax
  100025A3: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100025A9: C3                 ret
  100025AA: 90                 nop
  100025AB: 90                 nop
  100025AC: 90                 nop
  100025AD: 90                 nop
  100025AE: 90                 nop
  100025AF: 90                 nop
  100025B0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100025B6: 6A FF              push        0FFFFFFFFh
  100025B8: 68 28 B8 00 10     push        1000B828h
  100025BD: 50                 push        eax
  100025BE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100025C5: 53                 push        ebx
  100025C6: 56                 push        esi
  100025C7: 57                 push        edi
  100025C8: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  100025CC: 8B 77 2C           mov         esi,dword ptr [edi+2Ch]
  100025CF: 56                 push        esi
  100025D0: 89 74 24 20        mov         dword ptr [esp+20h],esi
  100025D4: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100025DA: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  100025DE: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  100025E6: 85 DB              test        ebx,ebx
  100025E8: 74 06              je          100025F0
  100025EA: 8B 03              mov         eax,dword ptr [ebx]
  100025EC: 53                 push        ebx
  100025ED: FF 50 04           call        dword ptr [eax+4]
  100025F0: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  100025F3: 85 C0              test        eax,eax
  100025F5: 74 06              je          100025FD
  100025F7: 8B 08              mov         ecx,dword ptr [eax]
  100025F9: 50                 push        eax
  100025FA: FF 51 08           call        dword ptr [ecx+8]
  100025FD: 56                 push        esi
  100025FE: 89 5F 0C           mov         dword ptr [edi+0Ch],ebx
  10002601: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002607: 5F                 pop         edi
  10002608: 5E                 pop         esi
  10002609: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000260D: 33 C0              xor         eax,eax
  1000260F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002616: 5B                 pop         ebx
  10002617: 83 C4 0C           add         esp,0Ch
  1000261A: C2 08 00           ret         8
  1000261D: 90                 nop
  1000261E: 90                 nop
  1000261F: 90                 nop
  10002620: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002626: 6A FF              push        0FFFFFFFFh
  10002628: 68 48 B8 00 10     push        1000B848h
  1000262D: 50                 push        eax
  1000262E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002635: 53                 push        ebx
  10002636: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1000263A: 56                 push        esi
  1000263B: 85 DB              test        ebx,ebx
  1000263D: 57                 push        edi
  1000263E: 75 19              jne         10002659
  10002640: B8 03 40 00 80     mov         eax,80004003h
  10002645: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002649: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002650: 5F                 pop         edi
  10002651: 5E                 pop         esi
  10002652: 5B                 pop         ebx
  10002653: 83 C4 0C           add         esp,0Ch
  10002656: C2 08 00           ret         8
  10002659: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1000265D: 8B 77 2C           mov         esi,dword ptr [edi+2Ch]
  10002660: 56                 push        esi
  10002661: 89 74 24 24        mov         dword ptr [esp+24h],esi
  10002665: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000266B: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  1000266E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10002676: 85 C0              test        eax,eax
  10002678: 74 06              je          10002680
  1000267A: 8B 08              mov         ecx,dword ptr [eax]
  1000267C: 50                 push        eax
  1000267D: FF 51 04           call        dword ptr [ecx+4]
  10002680: 8B 57 0C           mov         edx,dword ptr [edi+0Ch]
  10002683: 56                 push        esi
  10002684: 89 13              mov         dword ptr [ebx],edx
  10002686: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000268C: 5F                 pop         edi
  1000268D: 5E                 pop         esi
  1000268E: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002692: 33 C0              xor         eax,eax
  10002694: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000269B: 5B                 pop         ebx
  1000269C: 83 C4 0C           add         esp,0Ch
  1000269F: C2 08 00           ret         8
  100026A2: 90                 nop
  100026A3: 90                 nop
  100026A4: 90                 nop
  100026A5: 90                 nop
  100026A6: 90                 nop
  100026A7: 90                 nop
  100026A8: 90                 nop
  100026A9: 90                 nop
  100026AA: 90                 nop
  100026AB: 90                 nop
  100026AC: 90                 nop
  100026AD: 90                 nop
  100026AE: 90                 nop
  100026AF: 90                 nop
  100026B0: 6A FF              push        0FFFFFFFFh
  100026B2: 68 68 B8 00 10     push        1000B868h
  100026B7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100026BD: 50                 push        eax
  100026BE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100026C5: 83 EC 08           sub         esp,8
  100026C8: 53                 push        ebx
  100026C9: 55                 push        ebp
  100026CA: 8B 6C 24 20        mov         ebp,dword ptr [esp+20h]
  100026CE: 56                 push        esi
  100026CF: 57                 push        edi
  100026D0: 8B 75 2C           mov         esi,dword ptr [ebp+2Ch]
  100026D3: 56                 push        esi
  100026D4: 89 74 24 14        mov         dword ptr [esp+14h],esi
  100026D8: 89 74 24 18        mov         dword ptr [esp+18h],esi
  100026DC: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100026E2: 8B 45 08           mov         eax,dword ptr [ebp+8]
  100026E5: 33 FF              xor         edi,edi
  100026E7: 33 DB              xor         ebx,ebx
  100026E9: 3B C7              cmp         eax,edi
  100026EB: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  100026EF: 74 40              je          10002731
  100026F1: 8B 45 F4           mov         eax,dword ptr [ebp-0Ch]
  100026F4: 8D 75 F4           lea         esi,[ebp-0Ch]
  100026F7: 8B CE              mov         ecx,esi
  100026F9: FF 50 18           call        dword ptr [eax+18h]
  100026FC: 85 C0              test        eax,eax
  100026FE: 89 44 24 28        mov         dword ptr [esp+28h],eax
  10002702: 7E 29              jle         1000272D
  10002704: 8B 16              mov         edx,dword ptr [esi]
  10002706: 57                 push        edi
  10002707: 8B CE              mov         ecx,esi
  10002709: FF 52 1C           call        dword ptr [edx+1Ch]
  1000270C: 8B 48 18           mov         ecx,dword ptr [eax+18h]
  1000270F: 85 C9              test        ecx,ecx
  10002711: 74 11              je          10002724
  10002713: 8B 10              mov         edx,dword ptr [eax]
  10002715: 8B C8              mov         ecx,eax
  10002717: FF 52 18           call        dword ptr [edx+18h]
  1000271A: 85 C0              test        eax,eax
  1000271C: 7D 06              jge         10002724
  1000271E: 85 DB              test        ebx,ebx
  10002720: 7C 02              jl          10002724
  10002722: 8B D8              mov         ebx,eax
  10002724: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  10002728: 47                 inc         edi
  10002729: 3B F8              cmp         edi,eax
  1000272B: 7C D7              jl          10002704
  1000272D: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10002731: 56                 push        esi
  10002732: C7 45 08 00 00 00  mov         dword ptr [ebp+8],0
            00
  10002739: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000273F: 5F                 pop         edi
  10002740: 5E                 pop         esi
  10002741: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10002745: 8B C3              mov         eax,ebx
  10002747: 5D                 pop         ebp
  10002748: 5B                 pop         ebx
  10002749: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002750: 83 C4 14           add         esp,14h
  10002753: C2 04 00           ret         4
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
  10002760: 6A FF              push        0FFFFFFFFh
  10002762: 68 88 B8 00 10     push        1000B888h
  10002767: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000276D: 50                 push        eax
  1000276E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002775: 83 EC 08           sub         esp,8
  10002778: 53                 push        ebx
  10002779: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  1000277D: 55                 push        ebp
  1000277E: 56                 push        esi
  1000277F: 8B 73 2C           mov         esi,dword ptr [ebx+2Ch]
  10002782: 57                 push        edi
  10002783: 56                 push        esi
  10002784: 89 74 24 14        mov         dword ptr [esp+14h],esi
  10002788: 89 74 24 18        mov         dword ptr [esp+18h],esi
  1000278C: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10002792: 8B 43 08           mov         eax,dword ptr [ebx+8]
  10002795: 33 FF              xor         edi,edi
  10002797: 3B C7              cmp         eax,edi
  10002799: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  1000279D: 75 3A              jne         100027D9
  1000279F: 8B 43 F4           mov         eax,dword ptr [ebx-0Ch]
  100027A2: 8D 73 F4           lea         esi,[ebx-0Ch]
  100027A5: 8B CE              mov         ecx,esi
  100027A7: FF 50 18           call        dword ptr [eax+18h]
  100027AA: 8B E8              mov         ebp,eax
  100027AC: 85 ED              test        ebp,ebp
  100027AE: 7E 25              jle         100027D5
  100027B0: 8B 16              mov         edx,dword ptr [esi]
  100027B2: 57                 push        edi
  100027B3: 8B CE              mov         ecx,esi
  100027B5: FF 52 1C           call        dword ptr [edx+1Ch]
  100027B8: 8B 48 18           mov         ecx,dword ptr [eax+18h]
  100027BB: 85 C9              test        ecx,ecx
  100027BD: 74 11              je          100027D0
  100027BF: 8B 10              mov         edx,dword ptr [eax]
  100027C1: 8B C8              mov         ecx,eax
  100027C3: FF 52 14           call        dword ptr [edx+14h]
  100027C6: 8B D8              mov         ebx,eax
  100027C8: 85 DB              test        ebx,ebx
  100027CA: 7C 32              jl          100027FE
  100027CC: 8B 5C 24 28        mov         ebx,dword ptr [esp+28h]
  100027D0: 47                 inc         edi
  100027D1: 3B FD              cmp         edi,ebp
  100027D3: 7C DB              jl          100027B0
  100027D5: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  100027D9: 56                 push        esi
  100027DA: C7 43 08 01 00 00  mov         dword ptr [ebx+8],1
            00
  100027E1: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100027E7: 33 C0              xor         eax,eax
  100027E9: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  100027ED: 5F                 pop         edi
  100027EE: 5E                 pop         esi
  100027EF: 5D                 pop         ebp
  100027F0: 5B                 pop         ebx
  100027F1: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100027F8: 83 C4 14           add         esp,14h
  100027FB: C2 04 00           ret         4
  100027FE: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10002802: 50                 push        eax
  10002803: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002809: 8B C3              mov         eax,ebx
  1000280B: EB DC              jmp         100027E9
  1000280D: 90                 nop
  1000280E: 90                 nop
  1000280F: 90                 nop
  10002810: 85 C9              test        ecx,ecx
  10002812: 74 05              je          10002819
  10002814: 83 C1 04           add         ecx,4
  10002817: EB 02              jmp         1000281B
  10002819: 33 C9              xor         ecx,ecx
  1000281B: E9 30 53 00 00     jmp         10007B50
  10002820: 6A FF              push        0FFFFFFFFh
  10002822: 68 A8 B8 00 10     push        1000B8A8h
  10002827: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000282D: 50                 push        eax
  1000282E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002835: 83 EC 08           sub         esp,8
  10002838: 53                 push        ebx
  10002839: 55                 push        ebp
  1000283A: 56                 push        esi
  1000283B: 8B 74 24 24        mov         esi,dword ptr [esp+24h]
  1000283F: 57                 push        edi
  10002840: 8B 7E 2C           mov         edi,dword ptr [esi+2Ch]
  10002843: 57                 push        edi
  10002844: 89 7C 24 2C        mov         dword ptr [esp+2Ch],edi
  10002848: 89 7C 24 18        mov         dword ptr [esp+18h],edi
  1000284C: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10002852: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10002856: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  1000285A: 89 46 14           mov         dword ptr [esi+14h],eax
  1000285D: 89 4E 18           mov         dword ptr [esi+18h],ecx
  10002860: 8B 46 08           mov         eax,dword ptr [esi+8]
  10002863: 33 ED              xor         ebp,ebp
  10002865: 3B C5              cmp         eax,ebp
  10002867: 89 6C 24 20        mov         dword ptr [esp+20h],ebp
  1000286B: 75 17              jne         10002884
  1000286D: 8B 16              mov         edx,dword ptr [esi]
  1000286F: 56                 push        esi
  10002870: FF 52 14           call        dword ptr [edx+14h]
  10002873: 8B D8              mov         ebx,eax
  10002875: 3B DD              cmp         ebx,ebp
  10002877: 7D 0B              jge         10002884
  10002879: 57                 push        edi
  1000287A: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002880: 8B C3              mov         eax,ebx
  10002882: EB 5E              jmp         100028E2
  10002884: 83 7E 08 02        cmp         dword ptr [esi+8],2
  10002888: 74 48              je          100028D2
  1000288A: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  1000288D: 8D 7E F4           lea         edi,[esi-0Ch]
  10002890: 8B CF              mov         ecx,edi
  10002892: FF 50 18           call        dword ptr [eax+18h]
  10002895: 8B D8              mov         ebx,eax
  10002897: 85 DB              test        ebx,ebx
  10002899: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  1000289D: 7E 2F              jle         100028CE
  1000289F: 8B 17              mov         edx,dword ptr [edi]
  100028A1: 55                 push        ebp
  100028A2: 8B CF              mov         ecx,edi
  100028A4: FF 52 1C           call        dword ptr [edx+1Ch]
  100028A7: 8B 48 18           mov         ecx,dword ptr [eax+18h]
  100028AA: 85 C9              test        ecx,ecx
  100028AC: 74 1B              je          100028C9
  100028AE: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  100028B2: 8B 10              mov         edx,dword ptr [eax]
  100028B4: 51                 push        ecx
  100028B5: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  100028B9: 51                 push        ecx
  100028BA: 8B C8              mov         ecx,eax
  100028BC: FF 52 1C           call        dword ptr [edx+1Ch]
  100028BF: 8B D8              mov         ebx,eax
  100028C1: 85 DB              test        ebx,ebx
  100028C3: 7C 32              jl          100028F7
  100028C5: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  100028C9: 45                 inc         ebp
  100028CA: 3B EB              cmp         ebp,ebx
  100028CC: 7C D1              jl          1000289F
  100028CE: 8B 7C 24 28        mov         edi,dword ptr [esp+28h]
  100028D2: 57                 push        edi
  100028D3: C7 46 08 02 00 00  mov         dword ptr [esi+8],2
            00
  100028DA: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100028E0: 33 C0              xor         eax,eax
  100028E2: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  100028E6: 5F                 pop         edi
  100028E7: 5E                 pop         esi
  100028E8: 5D                 pop         ebp
  100028E9: 5B                 pop         ebx
  100028EA: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100028F1: 83 C4 14           add         esp,14h
  100028F4: C2 0C 00           ret         0Ch
  100028F7: 8B 54 24 28        mov         edx,dword ptr [esp+28h]
  100028FB: 52                 push        edx
  100028FC: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002902: 8B C3              mov         eax,ebx
  10002904: EB DC              jmp         100028E2
  10002906: 90                 nop
  10002907: 90                 nop
  10002908: 90                 nop
  10002909: 90                 nop
  1000290A: 90                 nop
  1000290B: 90                 nop
  1000290C: 90                 nop
  1000290D: 90                 nop
  1000290E: 90                 nop
  1000290F: 90                 nop
  10002910: 56                 push        esi
  10002911: 57                 push        edi
  10002912: 8B F9              mov         edi,ecx
  10002914: 8B 47 18           mov         eax,dword ptr [edi+18h]
  10002917: 85 C0              test        eax,eax
  10002919: 75 0A              jne         10002925
  1000291B: 5F                 pop         edi
  1000291C: B8 13 02 04 80     mov         eax,80040213h
  10002921: 5E                 pop         esi
  10002922: C2 04 00           ret         4
  10002925: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10002929: 8B 08              mov         ecx,dword ptr [eax]
  1000292B: 56                 push        esi
  1000292C: 50                 push        eax
  1000292D: FF 51 0C           call        dword ptr [ecx+0Ch]
  10002930: 85 C0              test        eax,eax
  10002932: 7C 16              jl          1000294A
  10002934: 8B 57 20           mov         edx,dword ptr [edi+20h]
  10002937: 8B 06              mov         eax,dword ptr [esi]
  10002939: 2B C2              sub         eax,edx
  1000293B: 89 06              mov         dword ptr [esi],eax
  1000293D: 8B 47 24           mov         eax,dword ptr [edi+24h]
  10002940: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10002943: 1B C8              sbb         ecx,eax
  10002945: 33 C0              xor         eax,eax
  10002947: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000294A: 5F                 pop         edi
  1000294B: 5E                 pop         esi
  1000294C: C2 04 00           ret         4
  1000294F: 90                 nop
  10002950: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002956: 6A FF              push        0FFFFFFFFh
  10002958: 68 CB B8 00 10     push        1000B8CBh
  1000295D: 50                 push        eax
  1000295E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002965: 56                 push        esi
  10002966: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1000296A: 85 F6              test        esi,esi
  1000296C: 75 17              jne         10002985
  1000296E: B8 03 40 00 80     mov         eax,80004003h
  10002973: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10002977: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000297E: 5E                 pop         esi
  1000297F: 83 C4 0C           add         esp,0Ch
  10002982: C2 08 00           ret         8
  10002985: 6A 30              push        30h
  10002987: E8 6A 8A 00 00     call        1000B3F6
  1000298C: 83 C4 04           add         esp,4
  1000298F: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10002993: 85 C0              test        eax,eax
  10002995: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  1000299D: 74 13              je          100029B2
  1000299F: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100029A3: 6A 00              push        0
  100029A5: 83 C1 F4           add         ecx,0FFFFFFF4h
  100029A8: 51                 push        ecx
  100029A9: 8B C8              mov         ecx,eax
  100029AB: E8 20 04 00 00     call        10002DD0
  100029B0: EB 02              jmp         100029B4
  100029B2: 33 C0              xor         eax,eax
  100029B4: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100029B8: 89 06              mov         dword ptr [esi],eax
  100029BA: F7 D8              neg         eax
  100029BC: 1B C0              sbb         eax,eax
  100029BE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100029C5: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  100029CA: 5E                 pop         esi
  100029CB: 05 0E 00 07 80     add         eax,8007000Eh
  100029D0: 83 C4 0C           add         esp,0Ch
  100029D3: C2 08 00           ret         8
  100029D6: 90                 nop
  100029D7: 90                 nop
  100029D8: 90                 nop
  100029D9: 90                 nop
  100029DA: 90                 nop
  100029DB: 90                 nop
  100029DC: 90                 nop
  100029DD: 90                 nop
  100029DE: 90                 nop
  100029DF: 90                 nop
  100029E0: 6A FF              push        0FFFFFFFFh
  100029E2: 68 E8 B8 00 10     push        1000B8E8h
  100029E7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100029ED: 50                 push        eax
  100029EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100029F5: 51                 push        ecx
  100029F6: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  100029FA: 53                 push        ebx
  100029FB: 33 DB              xor         ebx,ebx
  100029FD: 55                 push        ebp
  100029FE: 56                 push        esi
  100029FF: 3B C3              cmp         eax,ebx
  10002A01: 57                 push        edi
  10002A02: 75 07              jne         10002A0B
  10002A04: B8 03 40 00 80     mov         eax,80004003h
  10002A09: EB 64              jmp         10002A6F
  10002A0B: 8B 74 24 24        mov         esi,dword ptr [esp+24h]
  10002A0F: 8B 6E 2C           mov         ebp,dword ptr [esi+2Ch]
  10002A12: 55                 push        ebp
  10002A13: 89 6C 24 14        mov         dword ptr [esp+14h],ebp
  10002A17: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10002A1D: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  10002A20: 83 C6 F4           add         esi,0FFFFFFF4h
  10002A23: 8B CE              mov         ecx,esi
  10002A25: 89 5C 24 1C        mov         dword ptr [esp+1Ch],ebx
  10002A29: FF 50 18           call        dword ptr [eax+18h]
  10002A2C: 3B C3              cmp         eax,ebx
  10002A2E: 89 44 24 24        mov         dword ptr [esp+24h],eax
  10002A32: 7E 25              jle         10002A59
  10002A34: 8B 16              mov         edx,dword ptr [esi]
  10002A36: 53                 push        ebx
  10002A37: 8B CE              mov         ecx,esi
  10002A39: FF 52 1C           call        dword ptr [edx+1Ch]
  10002A3C: 8B F8              mov         edi,eax
  10002A3E: 8B 4C 24 28        mov         ecx,dword ptr [esp+28h]
  10002A42: 8B 47 14           mov         eax,dword ptr [edi+14h]
  10002A45: 51                 push        ecx
  10002A46: 50                 push        eax
  10002A47: E8 44 6C 00 00     call        10009690
  10002A4C: 85 C0              test        eax,eax
  10002A4E: 74 34              je          10002A84
  10002A50: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10002A54: 43                 inc         ebx
  10002A55: 3B D8              cmp         ebx,eax
  10002A57: 7C DB              jl          10002A34
  10002A59: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  10002A5D: 55                 push        ebp
  10002A5E: C7 02 00 00 00 00  mov         dword ptr [edx],0
  10002A64: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002A6A: B8 16 02 04 80     mov         eax,80040216h
  10002A6F: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10002A73: 5F                 pop         edi
  10002A74: 5E                 pop         esi
  10002A75: 5D                 pop         ebp
  10002A76: 5B                 pop         ebx
  10002A77: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002A7E: 83 C4 10           add         esp,10h
  10002A81: C2 0C 00           ret         0Ch
  10002A84: 85 FF              test        edi,edi
  10002A86: 74 05              je          10002A8D
  10002A88: 8D 47 0C           lea         eax,[edi+0Ch]
  10002A8B: EB 02              jmp         10002A8F
  10002A8D: 33 C0              xor         eax,eax
  10002A8F: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  10002A93: 89 02              mov         dword ptr [edx],eax
  10002A95: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  10002A98: 8D 47 0C           lea         eax,[edi+0Ch]
  10002A9B: 50                 push        eax
  10002A9C: FF 51 04           call        dword ptr [ecx+4]
  10002A9F: 55                 push        ebp
  10002AA0: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002AA6: 33 C0              xor         eax,eax
  10002AA8: EB C5              jmp         10002A6F
  10002AAA: 90                 nop
  10002AAB: 90                 nop
  10002AAC: 90                 nop
  10002AAD: 90                 nop
  10002AAE: 90                 nop
  10002AAF: 90                 nop
  10002AB0: 57                 push        edi
  10002AB1: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10002AB5: 85 FF              test        edi,edi
  10002AB7: 75 09              jne         10002AC2
  10002AB9: B8 03 40 00 80     mov         eax,80004003h
  10002ABE: 5F                 pop         edi
  10002ABF: C2 08 00           ret         8
  10002AC2: 56                 push        esi
  10002AC3: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10002AC7: 8B 46 30           mov         eax,dword ptr [esi+30h]
  10002ACA: 85 C0              test        eax,eax
  10002ACC: 74 0E              je          10002ADC
  10002ACE: 68 80 00 00 00     push        80h
  10002AD3: 50                 push        eax
  10002AD4: 57                 push        edi
  10002AD5: E8 66 6B 00 00     call        10009640
  10002ADA: EB 05              jmp         10002AE1
  10002ADC: 66 C7 07 00 00     mov         word ptr [edi],0
  10002AE1: 8B 46 34           mov         eax,dword ptr [esi+34h]
  10002AE4: 89 87 00 01 00 00  mov         dword ptr [edi+00000100h],eax
  10002AEA: 8B 46 34           mov         eax,dword ptr [esi+34h]
  10002AED: 85 C0              test        eax,eax
  10002AEF: 5E                 pop         esi
  10002AF0: 74 06              je          10002AF8
  10002AF2: 8B 08              mov         ecx,dword ptr [eax]
  10002AF4: 50                 push        eax
  10002AF5: FF 51 04           call        dword ptr [ecx+4]
  10002AF8: 33 C0              xor         eax,eax
  10002AFA: 5F                 pop         edi
  10002AFB: C2 08 00           ret         8
  10002AFE: 90                 nop
  10002AFF: 90                 nop
  10002B00: 6A FF              push        0FFFFFFFFh
  10002B02: 68 08 B9 00 10     push        1000B908h
  10002B07: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002B0D: 50                 push        eax
  10002B0E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002B15: 51                 push        ecx
  10002B16: 53                 push        ebx
  10002B17: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10002B1B: 56                 push        esi
  10002B1C: 57                 push        edi
  10002B1D: 8B 7B 2C           mov         edi,dword ptr [ebx+2Ch]
  10002B20: 57                 push        edi
  10002B21: 89 7C 24 24        mov         dword ptr [esp+24h],edi
  10002B25: 89 7C 24 10        mov         dword ptr [esp+10h],edi
  10002B29: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10002B2F: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10002B33: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  10002B3B: 85 C0              test        eax,eax
  10002B3D: 89 43 34           mov         dword ptr [ebx+34h],eax
  10002B40: 74 1C              je          10002B5E
  10002B42: 8B 08              mov         ecx,dword ptr [eax]
  10002B44: 8D 73 38           lea         esi,[ebx+38h]
  10002B47: 56                 push        esi
  10002B48: 68 68 DB 00 10     push        1000DB68h
  10002B4D: 50                 push        eax
  10002B4E: FF 11              call        dword ptr [ecx]
  10002B50: 85 C0              test        eax,eax
  10002B52: 7C 11              jl          10002B65
  10002B54: 8B 36              mov         esi,dword ptr [esi]
  10002B56: 56                 push        esi
  10002B57: 8B 16              mov         edx,dword ptr [esi]
  10002B59: FF 52 08           call        dword ptr [edx+8]
  10002B5C: EB 07              jmp         10002B65
  10002B5E: C7 43 38 00 00 00  mov         dword ptr [ebx+38h],0
            00
  10002B65: 8B 43 30           mov         eax,dword ptr [ebx+30h]
  10002B68: 85 C0              test        eax,eax
  10002B6A: 74 10              je          10002B7C
  10002B6C: 50                 push        eax
  10002B6D: E8 7E 88 00 00     call        1000B3F0
  10002B72: 83 C4 04           add         esp,4
  10002B75: C7 43 30 00 00 00  mov         dword ptr [ebx+30h],0
            00
  10002B7C: 8B 74 24 28        mov         esi,dword ptr [esp+28h]
  10002B80: 85 F6              test        esi,esi
  10002B82: 74 30              je          10002BB4
  10002B84: 56                 push        esi
  10002B85: E8 C6 6B 00 00     call        10009750
  10002B8A: 40                 inc         eax
  10002B8B: 8D 3C 00           lea         edi,[eax+eax]
  10002B8E: 57                 push        edi
  10002B8F: E8 62 88 00 00     call        1000B3F6
  10002B94: 83 C4 04           add         esp,4
  10002B97: 89 43 30           mov         dword ptr [ebx+30h],eax
  10002B9A: 85 C0              test        eax,eax
  10002B9C: 74 12              je          10002BB0
  10002B9E: 8B CF              mov         ecx,edi
  10002BA0: 8B F8              mov         edi,eax
  10002BA2: 8B C1              mov         eax,ecx
  10002BA4: C1 E9 02           shr         ecx,2
  10002BA7: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10002BA9: 8B C8              mov         ecx,eax
  10002BAB: 83 E1 03           and         ecx,3
  10002BAE: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10002BB0: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10002BB4: 57                 push        edi
  10002BB5: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10002BBB: 5F                 pop         edi
  10002BBC: 5E                 pop         esi
  10002BBD: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10002BC1: 33 C0              xor         eax,eax
  10002BC3: 5B                 pop         ebx
  10002BC4: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002BCB: 83 C4 10           add         esp,10h
  10002BCE: C2 0C 00           ret         0Ch
  10002BD1: 90                 nop
  10002BD2: 90                 nop
  10002BD3: 90                 nop
  10002BD4: 90                 nop
  10002BD5: 90                 nop
  10002BD6: 90                 nop
  10002BD7: 90                 nop
  10002BD8: 90                 nop
  10002BD9: 90                 nop
  10002BDA: 90                 nop
  10002BDB: 90                 nop
  10002BDC: 90                 nop
  10002BDD: 90                 nop
  10002BDE: 90                 nop
  10002BDF: 90                 nop
  10002BE0: B8 01 40 00 80     mov         eax,80004001h
  10002BE5: C2 08 00           ret         8
  10002BE8: 90                 nop
  10002BE9: 90                 nop
  10002BEA: 90                 nop
  10002BEB: 90                 nop
  10002BEC: 90                 nop
  10002BED: 90                 nop
  10002BEE: 90                 nop
  10002BEF: 90                 nop
  10002BF0: 8B 41 44           mov         eax,dword ptr [ecx+44h]
  10002BF3: 85 C0              test        eax,eax
  10002BF5: 74 4C              je          10002C43
  10002BF7: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10002BFB: 83 FA 01           cmp         edx,1
  10002BFE: 75 2D              jne         10002C2D
  10002C00: 85 C9              test        ecx,ecx
  10002C02: 74 15              je          10002C19
  10002C04: 83 C1 0C           add         ecx,0Ch
  10002C07: 56                 push        esi
  10002C08: 8B 30              mov         esi,dword ptr [eax]
  10002C0A: 51                 push        ecx
  10002C0B: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10002C0F: 51                 push        ecx
  10002C10: 52                 push        edx
  10002C11: 50                 push        eax
  10002C12: FF 56 0C           call        dword ptr [esi+0Ch]
  10002C15: 5E                 pop         esi
  10002C16: C2 0C 00           ret         0Ch
  10002C19: 33 C9              xor         ecx,ecx
  10002C1B: 56                 push        esi
  10002C1C: 8B 30              mov         esi,dword ptr [eax]
  10002C1E: 51                 push        ecx
  10002C1F: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10002C23: 51                 push        ecx
  10002C24: 52                 push        edx
  10002C25: 50                 push        eax
  10002C26: FF 56 0C           call        dword ptr [esi+0Ch]
  10002C29: 5E                 pop         esi
  10002C2A: C2 0C 00           ret         0Ch
  10002C2D: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002C31: 56                 push        esi
  10002C32: 8B 30              mov         esi,dword ptr [eax]
  10002C34: 51                 push        ecx
  10002C35: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10002C39: 51                 push        ecx
  10002C3A: 52                 push        edx
  10002C3B: 50                 push        eax
  10002C3C: FF 56 0C           call        dword ptr [esi+0Ch]
  10002C3F: 5E                 pop         esi
  10002C40: C2 0C 00           ret         0Ch
  10002C43: B8 01 40 00 80     mov         eax,80004001h
  10002C48: C2 0C 00           ret         0Ch
  10002C4B: 90                 nop
  10002C4C: 90                 nop
  10002C4D: 90                 nop
  10002C4E: 90                 nop
  10002C4F: 90                 nop
  10002C50: 51                 push        ecx
  10002C51: 56                 push        esi
  10002C52: 8B F1              mov         esi,ecx
  10002C54: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10002C57: 85 C0              test        eax,eax
  10002C59: 74 4D              je          10002CA8
  10002C5B: 8B 08              mov         ecx,dword ptr [eax]
  10002C5D: 8D 54 24 04        lea         edx,[esp+4]
  10002C61: 52                 push        edx
  10002C62: 68 E8 DA 00 10     push        1000DAE8h
  10002C67: 50                 push        eax
  10002C68: FF 11              call        dword ptr [ecx]
  10002C6A: 85 C0              test        eax,eax
  10002C6C: 7C 27              jl          10002C95
  10002C6E: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10002C72: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002C76: 52                 push        edx
  10002C77: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10002C7B: 8B 08              mov         ecx,dword ptr [eax]
  10002C7D: 52                 push        edx
  10002C7E: 50                 push        eax
  10002C7F: FF 51 4C           call        dword ptr [ecx+4Ch]
  10002C82: 8B F0              mov         esi,eax
  10002C84: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002C88: 50                 push        eax
  10002C89: 8B 08              mov         ecx,dword ptr [eax]
  10002C8B: FF 51 08           call        dword ptr [ecx+8]
  10002C8E: 8B C6              mov         eax,esi
  10002C90: 5E                 pop         esi
  10002C91: 59                 pop         ecx
  10002C92: C2 08 00           ret         8
  10002C95: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10002C98: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002C9C: 51                 push        ecx
  10002C9D: 50                 push        eax
  10002C9E: 8B 10              mov         edx,dword ptr [eax]
  10002CA0: FF 52 20           call        dword ptr [edx+20h]
  10002CA3: 5E                 pop         esi
  10002CA4: 59                 pop         ecx
  10002CA5: C2 08 00           ret         8
  10002CA8: B8 02 40 00 80     mov         eax,80004002h
  10002CAD: 5E                 pop         esi
  10002CAE: 59                 pop         ecx
  10002CAF: C2 08 00           ret         8
  10002CB2: 90                 nop
  10002CB3: 90                 nop
  10002CB4: 90                 nop
  10002CB5: 90                 nop
  10002CB6: 90                 nop
  10002CB7: 90                 nop
  10002CB8: 90                 nop
  10002CB9: 90                 nop
  10002CBA: 90                 nop
  10002CBB: 90                 nop
  10002CBC: 90                 nop
  10002CBD: 90                 nop
  10002CBE: 90                 nop
  10002CBF: 90                 nop
  10002CC0: 8B 41 48           mov         eax,dword ptr [ecx+48h]
  10002CC3: C3                 ret
  10002CC4: 90                 nop
  10002CC5: 90                 nop
  10002CC6: 90                 nop
  10002CC7: 90                 nop
  10002CC8: 90                 nop
  10002CC9: 90                 nop
  10002CCA: 90                 nop
  10002CCB: 90                 nop
  10002CCC: 90                 nop
  10002CCD: 90                 nop
  10002CCE: 90                 nop
  10002CCF: 90                 nop
  10002CD0: 83 C1 48           add         ecx,48h
  10002CD3: 51                 push        ecx
  10002CD4: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  10002CDA: C3                 ret
  10002CDB: 90                 nop
  10002CDC: 90                 nop
  10002CDD: 90                 nop
  10002CDE: 90                 nop
  10002CDF: 90                 nop
  10002CE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002CE4: 56                 push        esi
  10002CE5: 8B 50 F0           mov         edx,dword ptr [eax-10h]
  10002CE8: 8D 48 F0           lea         ecx,[eax-10h]
  10002CEB: FF 52 20           call        dword ptr [edx+20h]
  10002CEE: 8B F0              mov         esi,eax
  10002CF0: 85 F6              test        esi,esi
  10002CF2: 75 09              jne         10002CFD
  10002CF4: B8 01 00 00 00     mov         eax,1
  10002CF9: 5E                 pop         esi
  10002CFA: C2 04 00           ret         4
  10002CFD: 6A 00              push        0
  10002CFF: FF 15 54 C1 00 10  call        dword ptr ds:[1000C154h]    ; ole32.dll!CoInitialize
  10002D05: 8D 44 24 08        lea         eax,[esp+8]
  10002D09: 50                 push        eax
  10002D0A: 68 D8 DB 00 10     push        1000DBD8h
  10002D0F: 6A 01              push        1
  10002D11: 6A 00              push        0
  10002D13: 68 98 F1 00 10     push        1000F198h
  10002D18: FF 15 64 C1 00 10  call        dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10002D1E: 85 C0              test        eax,eax
  10002D20: 7C 17              jl          10002D39
  10002D22: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10002D26: 6A 01              push        1
  10002D28: 51                 push        ecx
  10002D29: 56                 push        esi
  10002D2A: E8 11 3C 00 00     call        10006940
  10002D2F: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10002D33: 50                 push        eax
  10002D34: 8B 10              mov         edx,dword ptr [eax]
  10002D36: FF 52 08           call        dword ptr [edx+8]
  10002D39: FF 15 6C C1 00 10  call        dword ptr ds:[1000C16Ch]    ; ole32.dll!CoFreeUnusedLibraries
  10002D3F: FF 15 60 C1 00 10  call        dword ptr ds:[1000C160h]    ; ole32.dll!CoUninitialize
  10002D45: 33 C0              xor         eax,eax
  10002D47: 5E                 pop         esi
  10002D48: C2 04 00           ret         4
  10002D4B: 90                 nop
  10002D4C: 90                 nop
  10002D4D: 90                 nop
  10002D4E: 90                 nop
  10002D4F: 90                 nop
  10002D50: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002D54: 56                 push        esi
  10002D55: 8B 50 F0           mov         edx,dword ptr [eax-10h]
  10002D58: 8D 48 F0           lea         ecx,[eax-10h]
  10002D5B: FF 52 20           call        dword ptr [edx+20h]
  10002D5E: 8B F0              mov         esi,eax
  10002D60: 85 F6              test        esi,esi
  10002D62: 75 09              jne         10002D6D
  10002D64: B8 01 00 00 00     mov         eax,1
  10002D69: 5E                 pop         esi
  10002D6A: C2 04 00           ret         4
  10002D6D: 57                 push        edi
  10002D6E: 6A 00              push        0
  10002D70: FF 15 54 C1 00 10  call        dword ptr ds:[1000C154h]    ; ole32.dll!CoInitialize
  10002D76: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10002D7A: 50                 push        eax
  10002D7B: 68 D8 DB 00 10     push        1000DBD8h
  10002D80: 6A 01              push        1
  10002D82: 6A 00              push        0
  10002D84: 68 98 F1 00 10     push        1000F198h
  10002D89: FF 15 64 C1 00 10  call        dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10002D8F: 8B F8              mov         edi,eax
  10002D91: 85 FF              test        edi,edi
  10002D93: 7C 19              jl          10002DAE
  10002D95: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002D99: 6A 00              push        0
  10002D9B: 51                 push        ecx
  10002D9C: 56                 push        esi
  10002D9D: E8 9E 3B 00 00     call        10006940
  10002DA2: 8B F8              mov         edi,eax
  10002DA4: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10002DA8: 50                 push        eax
  10002DA9: 8B 10              mov         edx,dword ptr [eax]
  10002DAB: FF 52 08           call        dword ptr [edx+8]
  10002DAE: FF 15 6C C1 00 10  call        dword ptr ds:[1000C16Ch]    ; ole32.dll!CoFreeUnusedLibraries
  10002DB4: FF 15 60 C1 00 10  call        dword ptr ds:[1000C160h]    ; ole32.dll!CoUninitialize
  10002DBA: 8B C7              mov         eax,edi
  10002DBC: 2D 02 00 07 80     sub         eax,80070002h
  10002DC1: F7 D8              neg         eax
  10002DC3: 1B C0              sbb         eax,eax
  10002DC5: 23 C7              and         eax,edi
  10002DC7: 5F                 pop         edi
  10002DC8: 5E                 pop         esi
  10002DC9: C2 04 00           ret         4
  10002DCC: 90                 nop
  10002DCD: 90                 nop
  10002DCE: 90                 nop
  10002DCF: 90                 nop
  10002DD0: 6A FF              push        0FFFFFFFFh
  10002DD2: 68 2B B9 00 10     push        1000B92Bh
  10002DD7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002DDD: 50                 push        eax
  10002DDE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002DE5: 51                 push        ecx
  10002DE6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10002DEA: 56                 push        esi
  10002DEB: 8B F1              mov         esi,ecx
  10002DED: 57                 push        edi
  10002DEE: 6A 00              push        0
  10002DF0: 89 74 24 0C        mov         dword ptr [esp+0Ch],esi
  10002DF4: 8D 7E 18           lea         edi,[esi+18h]
  10002DF7: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  10002DFE: 8B CF              mov         ecx,edi
  10002E00: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  10002E07: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  10002E0A: C7 46 14 01 00 00  mov         dword ptr [esi+14h],1
            00
  10002E11: E8 CA 73 00 00     call        1000A1E0
  10002E16: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  10002E19: C7 06 A8 F7 00 10  mov         dword ptr [esi],1000F7A8h
  10002E1F: 83 C0 0C           add         eax,0Ch
  10002E22: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10002E2A: 50                 push        eax
  10002E2B: 8B 08              mov         ecx,dword ptr [eax]
  10002E2D: FF 51 04           call        dword ptr [ecx+4]
  10002E30: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10002E34: 85 C0              test        eax,eax
  10002E36: 75 18              jne         10002E50
  10002E38: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10002E3B: 8B 11              mov         edx,dword ptr [ecx]
  10002E3D: FF 52 14           call        dword ptr [edx+14h]
  10002E40: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10002E43: 89 46 10           mov         dword ptr [esi+10h],eax
  10002E46: 8B 01              mov         eax,dword ptr [ecx]
  10002E48: FF 50 18           call        dword ptr [eax+18h]
  10002E4B: 89 46 08           mov         dword ptr [esi+8],eax
  10002E4E: EB 1D              jmp         10002E6D
  10002E50: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10002E53: 83 C0 18           add         eax,18h
  10002E56: 89 4E 04           mov         dword ptr [esi+4],ecx
  10002E59: 8B 50 F0           mov         edx,dword ptr [eax-10h]
  10002E5C: 89 56 08           mov         dword ptr [esi+8],edx
  10002E5F: 8B 48 F8           mov         ecx,dword ptr [eax-8]
  10002E62: 89 4E 10           mov         dword ptr [esi+10h],ecx
  10002E65: 50                 push        eax
  10002E66: 8B CF              mov         ecx,edi
  10002E68: E8 63 76 00 00     call        1000A4D0
  10002E6D: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002E71: 8B C6              mov         eax,esi
  10002E73: 5F                 pop         edi
  10002E74: 5E                 pop         esi
  10002E75: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002E7C: 83 C4 10           add         esp,10h
  10002E7F: C2 08 00           ret         8
  10002E82: 90                 nop
  10002E83: 90                 nop
  10002E84: 90                 nop
  10002E85: 90                 nop
  10002E86: 90                 nop
  10002E87: 90                 nop
  10002E88: 90                 nop
  10002E89: 90                 nop
  10002E8A: 90                 nop
  10002E8B: 90                 nop
  10002E8C: 90                 nop
  10002E8D: 90                 nop
  10002E8E: 90                 nop
  10002E8F: 90                 nop
  10002E90: 56                 push        esi
  10002E91: 8B F1              mov         esi,ecx
  10002E93: E8 18 00 00 00     call        10002EB0
  10002E98: F6 44 24 08 01     test        byte ptr [esp+8],1
  10002E9D: 74 09              je          10002EA8
  10002E9F: 56                 push        esi
  10002EA0: E8 4B 85 00 00     call        1000B3F0
  10002EA5: 83 C4 04           add         esp,4
  10002EA8: 8B C6              mov         eax,esi
  10002EAA: 5E                 pop         esi
  10002EAB: C2 04 00           ret         4
  10002EAE: 90                 nop
  10002EAF: 90                 nop
  10002EB0: 6A FF              push        0FFFFFFFFh
  10002EB2: 68 4B B9 00 10     push        1000B94Bh
  10002EB7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002EBD: 50                 push        eax
  10002EBE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002EC5: 51                 push        ecx
  10002EC6: 56                 push        esi
  10002EC7: 8B F1              mov         esi,ecx
  10002EC9: 89 74 24 04        mov         dword ptr [esp+4],esi
  10002ECD: C7 06 A8 F7 00 10  mov         dword ptr [esi],1000F7A8h
  10002ED3: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  10002ED6: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10002EDE: 83 C0 0C           add         eax,0Ch
  10002EE1: 50                 push        eax
  10002EE2: 8B 08              mov         ecx,dword ptr [eax]
  10002EE4: FF 51 08           call        dword ptr [ecx+8]
  10002EE7: 8D 4E 18           lea         ecx,[esi+18h]
  10002EEA: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  10002EF2: E8 09 73 00 00     call        1000A200
  10002EF7: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10002EFB: 5E                 pop         esi
  10002EFC: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002F03: 83 C4 10           add         esp,10h
  10002F06: C3                 ret
  10002F07: 90                 nop
  10002F08: 90                 nop
  10002F09: 90                 nop
  10002F0A: 90                 nop
  10002F0B: 90                 nop
  10002F0C: 90                 nop
  10002F0D: 90                 nop
  10002F0E: 90                 nop
  10002F0F: 90                 nop
  10002F10: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10002F14: 56                 push        esi
  10002F15: 85 D2              test        edx,edx
  10002F17: 57                 push        edi
  10002F18: 75 0A              jne         10002F24
  10002F1A: 5F                 pop         edi
  10002F1B: B8 03 40 00 80     mov         eax,80004003h
  10002F20: 5E                 pop         esi
  10002F21: C2 0C 00           ret         0Ch
  10002F24: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10002F28: 53                 push        ebx
  10002F29: B9 04 00 00 00     mov         ecx,4
  10002F2E: BF E8 DC 00 10     mov         edi,1000DCE8h
  10002F33: 8B F0              mov         esi,eax
  10002F35: 33 DB              xor         ebx,ebx
  10002F37: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10002F39: 5B                 pop         ebx
  10002F3A: 74 1E              je          10002F5A
  10002F3C: 8B F0              mov         esi,eax
  10002F3E: B9 04 00 00 00     mov         ecx,4
  10002F43: BF FC 08 01 10     mov         edi,100108FCh
  10002F48: 33 C0              xor         eax,eax
  10002F4A: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10002F4C: 74 0C              je          10002F5A
  10002F4E: 89 02              mov         dword ptr [edx],eax
  10002F50: 5F                 pop         edi
  10002F51: B8 02 40 00 80     mov         eax,80004002h
  10002F56: 5E                 pop         esi
  10002F57: C2 0C 00           ret         0Ch
  10002F5A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002F5E: 52                 push        edx
  10002F5F: 51                 push        ecx
  10002F60: E8 4B 4D 00 00     call        10007CB0
  10002F65: 5F                 pop         edi
  10002F66: 5E                 pop         esi
  10002F67: C2 0C 00           ret         0Ch
  10002F6A: 90                 nop
  10002F6B: 90                 nop
  10002F6C: 90                 nop
  10002F6D: 90                 nop
  10002F6E: 90                 nop
  10002F6F: 90                 nop
  10002F70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10002F74: 83 C0 14           add         eax,14h
  10002F77: 50                 push        eax
  10002F78: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  10002F7E: C2 04 00           ret         4
  10002F81: 90                 nop
  10002F82: 90                 nop
  10002F83: 90                 nop
  10002F84: 90                 nop
  10002F85: 90                 nop
  10002F86: 90                 nop
  10002F87: 90                 nop
  10002F88: 90                 nop
  10002F89: 90                 nop
  10002F8A: 90                 nop
  10002F8B: 90                 nop
  10002F8C: 90                 nop
  10002F8D: 90                 nop
  10002F8E: 90                 nop
  10002F8F: 90                 nop
  10002F90: 56                 push        esi
  10002F91: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10002F95: 57                 push        edi
  10002F96: 8D 46 14           lea         eax,[esi+14h]
  10002F99: 50                 push        eax
  10002F9A: FF 15 34 C0 00 10  call        dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  10002FA0: 8B F8              mov         edi,eax
  10002FA2: 85 FF              test        edi,edi
  10002FA4: 75 0D              jne         10002FB3
  10002FA6: 85 F6              test        esi,esi
  10002FA8: 74 09              je          10002FB3
  10002FAA: 8B 16              mov         edx,dword ptr [esi]
  10002FAC: 6A 01              push        1
  10002FAE: 8B CE              mov         ecx,esi
  10002FB0: FF 52 1C           call        dword ptr [edx+1Ch]
  10002FB3: 8B C7              mov         eax,edi
  10002FB5: 5F                 pop         edi
  10002FB6: 5E                 pop         esi
  10002FB7: C2 04 00           ret         4
  10002FBA: 90                 nop
  10002FBB: 90                 nop
  10002FBC: 90                 nop
  10002FBD: 90                 nop
  10002FBE: 90                 nop
  10002FBF: 90                 nop
  10002FC0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10002FC6: 6A FF              push        0FFFFFFFFh
  10002FC8: 68 6B B9 00 10     push        1000B96Bh
  10002FCD: 50                 push        eax
  10002FCE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10002FD5: 53                 push        ebx
  10002FD6: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10002FDA: 56                 push        esi
  10002FDB: 57                 push        edi
  10002FDC: 33 FF              xor         edi,edi
  10002FDE: 3B DF              cmp         ebx,edi
  10002FE0: 75 19              jne         10002FFB
  10002FE2: B8 03 40 00 80     mov         eax,80004003h
  10002FE7: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10002FEB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10002FF2: 5F                 pop         edi
  10002FF3: 5E                 pop         esi
  10002FF4: 5B                 pop         ebx
  10002FF5: 83 C4 0C           add         esp,0Ch
  10002FF8: C2 08 00           ret         8
  10002FFB: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  10002FFF: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10003002: 8B 01              mov         eax,dword ptr [ecx]
  10003004: FF 50 14           call        dword ptr [eax+14h]
  10003007: 8B 56 10           mov         edx,dword ptr [esi+10h]
  1000300A: 33 C9              xor         ecx,ecx
  1000300C: 3B C2              cmp         eax,edx
  1000300E: 0F 95 C1           setne       cl
  10003011: 8B C1              mov         eax,ecx
  10003013: 83 F8 01           cmp         eax,1
  10003016: 75 09              jne         10003021
  10003018: 89 3B              mov         dword ptr [ebx],edi
  1000301A: BF 03 02 04 80     mov         edi,80040203h
  1000301F: EB 31              jmp         10003052
  10003021: 6A 30              push        30h
  10003023: E8 CE 83 00 00     call        1000B3F6
  10003028: 83 C4 04           add         esp,4
  1000302B: 89 44 24 20        mov         dword ptr [esp+20h],eax
  1000302F: 3B C7              cmp         eax,edi
  10003031: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  10003035: 74 0E              je          10003045
  10003037: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1000303A: 56                 push        esi
  1000303B: 52                 push        edx
  1000303C: 8B C8              mov         ecx,eax
  1000303E: E8 8D FD FF FF     call        10002DD0
  10003043: EB 02              jmp         10003047
  10003045: 33 C0              xor         eax,eax
  10003047: 3B C7              cmp         eax,edi
  10003049: 89 03              mov         dword ptr [ebx],eax
  1000304B: 75 05              jne         10003052
  1000304D: BF 0E 00 07 80     mov         edi,8007000Eh
  10003052: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003056: 8B C7              mov         eax,edi
  10003058: 5F                 pop         edi
  10003059: 5E                 pop         esi
  1000305A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003061: 5B                 pop         ebx
  10003062: 83 C4 0C           add         esp,0Ch
  10003065: C2 08 00           ret         8
  10003068: 90                 nop
  10003069: 90                 nop
  1000306A: 90                 nop
  1000306B: 90                 nop
  1000306C: 90                 nop
  1000306D: 90                 nop
  1000306E: 90                 nop
  1000306F: 90                 nop
  10003070: 51                 push        ecx
  10003071: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10003075: 53                 push        ebx
  10003076: 55                 push        ebp
  10003077: 56                 push        esi
  10003078: 85 C0              test        eax,eax
  1000307A: 57                 push        edi
  1000307B: 75 0D              jne         1000308A
  1000307D: 5F                 pop         edi
  1000307E: 5E                 pop         esi
  1000307F: 5D                 pop         ebp
  10003080: B8 03 40 00 80     mov         eax,80004003h
  10003085: 5B                 pop         ebx
  10003086: 59                 pop         ecx
  10003087: C2 10 00           ret         10h
  1000308A: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1000308E: 85 C0              test        eax,eax
  10003090: 74 48              je          100030DA
  10003092: C7 00 00 00 00 00  mov         dword ptr [eax],0
  10003098: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1000309C: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  100030A4: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  100030A7: 8B 01              mov         eax,dword ptr [ecx]
  100030A9: FF 50 14           call        dword ptr [eax+14h]
  100030AC: 3B 47 10           cmp         eax,dword ptr [edi+10h]
  100030AF: 74 06              je          100030B7
  100030B1: 57                 push        edi
  100030B2: E8 39 01 00 00     call        100031F0
  100030B7: 8B 47 08           mov         eax,dword ptr [edi+8]
  100030BA: 8B 57 04           mov         edx,dword ptr [edi+4]
  100030BD: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  100030C1: 2B C2              sub         eax,edx
  100030C3: 3B C5              cmp         eax,ebp
  100030C5: 7D 02              jge         100030C9
  100030C7: 8B E8              mov         ebp,eax
  100030C9: 85 ED              test        ebp,ebp
  100030CB: 75 21              jne         100030EE
  100030CD: 5F                 pop         edi
  100030CE: 5E                 pop         esi
  100030CF: 5D                 pop         ebp
  100030D0: B8 01 00 00 00     mov         eax,1
  100030D5: 5B                 pop         ebx
  100030D6: 59                 pop         ecx
  100030D7: C2 10 00           ret         10h
  100030DA: 83 7C 24 1C 01     cmp         dword ptr [esp+1Ch],1
  100030DF: 76 B7              jbe         10003098
  100030E1: 5F                 pop         edi
  100030E2: 5E                 pop         esi
  100030E3: 5D                 pop         ebp
  100030E4: B8 57 00 07 80     mov         eax,80070057h
  100030E9: 5B                 pop         ebx
  100030EA: 59                 pop         ecx
  100030EB: C2 10 00           ret         10h
  100030EE: 8B 47 04           mov         eax,dword ptr [edi+4]
  100030F1: 8B 4F 08           mov         ecx,dword ptr [edi+8]
  100030F4: 2B C8              sub         ecx,eax
  100030F6: 74 54              je          1000314C
  100030F8: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  100030FB: 8D 50 01           lea         edx,[eax+1]
  100030FE: 89 57 04           mov         dword ptr [edi+4],edx
  10003101: 50                 push        eax
  10003102: 8B 11              mov         edx,dword ptr [ecx]
  10003104: FF 52 1C           call        dword ptr [edx+1Ch]
  10003107: 8B F0              mov         esi,eax
  10003109: 85 F6              test        esi,esi
  1000310B: 74 64              je          10003171
  1000310D: 8D 5F 18           lea         ebx,[edi+18h]
  10003110: 56                 push        esi
  10003111: 8B CB              mov         ecx,ebx
  10003113: E8 F8 71 00 00     call        1000A310
  10003118: 85 C0              test        eax,eax
  1000311A: 75 2C              jne         10003148
  1000311C: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  10003120: 8D 46 0C           lea         eax,[esi+0Ch]
  10003123: 50                 push        eax
  10003124: 89 01              mov         dword ptr [ecx],eax
  10003126: 8B 10              mov         edx,dword ptr [eax]
  10003128: FF 52 04           call        dword ptr [edx+4]
  1000312B: 56                 push        esi
  1000312C: 8B CB              mov         ecx,ebx
  1000312E: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10003132: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  10003136: 40                 inc         eax
  10003137: 83 C2 04           add         edx,4
  1000313A: 89 44 24 14        mov         dword ptr [esp+14h],eax
  1000313E: 89 54 24 24        mov         dword ptr [esp+24h],edx
  10003142: E8 A9 72 00 00     call        1000A3F0
  10003147: 4D                 dec         ebp
  10003148: 85 ED              test        ebp,ebp
  1000314A: 75 A2              jne         100030EE
  1000314C: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10003150: 85 C0              test        eax,eax
  10003152: 74 06              je          1000315A
  10003154: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10003158: 89 08              mov         dword ptr [eax],ecx
  1000315A: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000315E: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10003162: 33 C0              xor         eax,eax
  10003164: 5F                 pop         edi
  10003165: 3B CA              cmp         ecx,edx
  10003167: 5E                 pop         esi
  10003168: 5D                 pop         ebp
  10003169: 5B                 pop         ebx
  1000316A: 0F 95 C0           setne       al
  1000316D: 59                 pop         ecx
  1000316E: C2 10 00           ret         10h
  10003171: 5F                 pop         edi
  10003172: 5E                 pop         esi
  10003173: 5D                 pop         ebp
  10003174: B8 03 02 04 80     mov         eax,80040203h
  10003179: 5B                 pop         ebx
  1000317A: 59                 pop         ecx
  1000317B: C2 10 00           ret         10h
  1000317E: 90                 nop
  1000317F: 90                 nop
  10003180: 56                 push        esi
  10003181: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003185: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10003188: 8B 01              mov         eax,dword ptr [ecx]
  1000318A: FF 50 14           call        dword ptr [eax+14h]
  1000318D: 3B 46 10           cmp         eax,dword ptr [esi+10h]
  10003190: 74 09              je          1000319B
  10003192: B8 03 02 04 80     mov         eax,80040203h
  10003197: 5E                 pop         esi
  10003198: C2 08 00           ret         8
  1000319B: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000319E: 8B 56 08           mov         edx,dword ptr [esi+8]
  100031A1: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100031A5: 2B D0              sub         edx,eax
  100031A7: 3B CA              cmp         ecx,edx
  100031A9: 76 09              jbe         100031B4
  100031AB: B8 01 00 00 00     mov         eax,1
  100031B0: 5E                 pop         esi
  100031B1: C2 08 00           ret         8
  100031B4: 03 C1              add         eax,ecx
  100031B6: 89 46 04           mov         dword ptr [esi+4],eax
  100031B9: 33 C0              xor         eax,eax
  100031BB: 5E                 pop         esi
  100031BC: C2 08 00           ret         8
  100031BF: 90                 nop
  100031C0: 56                 push        esi
  100031C1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100031C5: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  100031C8: 8B 01              mov         eax,dword ptr [ecx]
  100031CA: FF 50 14           call        dword ptr [eax+14h]
  100031CD: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  100031D0: 89 46 10           mov         dword ptr [esi+10h],eax
  100031D3: 8B 11              mov         edx,dword ptr [ecx]
  100031D5: FF 52 18           call        dword ptr [edx+18h]
  100031D8: 8D 4E 18           lea         ecx,[esi+18h]
  100031DB: 89 46 08           mov         dword ptr [esi+8],eax
  100031DE: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  100031E5: E8 76 70 00 00     call        1000A260
  100031EA: 33 C0              xor         eax,eax
  100031EC: 5E                 pop         esi
  100031ED: C2 04 00           ret         4
  100031F0: 56                 push        esi
  100031F1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100031F5: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  100031F8: 8B 01              mov         eax,dword ptr [ecx]
  100031FA: FF 50 14           call        dword ptr [eax+14h]
  100031FD: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10003200: 89 46 10           mov         dword ptr [esi+10h],eax
  10003203: 8B 11              mov         edx,dword ptr [ecx]
  10003205: FF 52 18           call        dword ptr [edx+18h]
  10003208: 89 46 08           mov         dword ptr [esi+8],eax
  1000320B: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  10003212: 33 C0              xor         eax,eax
  10003214: 5E                 pop         esi
  10003215: C2 04 00           ret         4
  10003218: 90                 nop
  10003219: 90                 nop
  1000321A: 90                 nop
  1000321B: 90                 nop
  1000321C: 90                 nop
  1000321D: 90                 nop
  1000321E: 90                 nop
  1000321F: 90                 nop
  10003220: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003224: 56                 push        esi
  10003225: 8B F1              mov         esi,ecx
  10003227: 89 46 08           mov         dword ptr [esi+8],eax
  1000322A: 83 C0 0C           add         eax,0Ch
  1000322D: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  10003234: C7 46 10 01 00 00  mov         dword ptr [esi+10h],1
            00
  1000323B: C7 06 C8 F7 00 10  mov         dword ptr [esi],1000F7C8h
  10003241: 8B 08              mov         ecx,dword ptr [eax]
  10003243: 50                 push        eax
  10003244: FF 51 04           call        dword ptr [ecx+4]
  10003247: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000324B: 85 C0              test        eax,eax
  1000324D: 75 11              jne         10003260
  1000324F: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10003252: 8B 11              mov         edx,dword ptr [ecx]
  10003254: FF 52 10           call        dword ptr [edx+10h]
  10003257: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  1000325A: 8B C6              mov         eax,esi
  1000325C: 5E                 pop         esi
  1000325D: C2 08 00           ret         8
  10003260: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10003263: 89 4E 04           mov         dword ptr [esi+4],ecx
  10003266: 8B 50 0C           mov         edx,dword ptr [eax+0Ch]
  10003269: 89 56 0C           mov         dword ptr [esi+0Ch],edx
  1000326C: 8B C6              mov         eax,esi
  1000326E: 5E                 pop         esi
  1000326F: C2 08 00           ret         8
  10003272: 90                 nop
  10003273: 90                 nop
  10003274: 90                 nop
  10003275: 90                 nop
  10003276: 90                 nop
  10003277: 90                 nop
  10003278: 90                 nop
  10003279: 90                 nop
  1000327A: 90                 nop
  1000327B: 90                 nop
  1000327C: 90                 nop
  1000327D: 90                 nop
  1000327E: 90                 nop
  1000327F: 90                 nop
  10003280: 56                 push        esi
  10003281: 8B F1              mov         esi,ecx
  10003283: E8 18 00 00 00     call        100032A0
  10003288: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000328D: 74 09              je          10003298
  1000328F: 56                 push        esi
  10003290: E8 5B 81 00 00     call        1000B3F0
  10003295: 83 C4 04           add         esp,4
  10003298: 8B C6              mov         eax,esi
  1000329A: 5E                 pop         esi
  1000329B: C2 04 00           ret         4
  1000329E: 90                 nop
  1000329F: 90                 nop
  100032A0: C7 01 C8 F7 00 10  mov         dword ptr [ecx],1000F7C8h
  100032A6: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  100032A9: 8D 41 0C           lea         eax,[ecx+0Ch]
  100032AC: 50                 push        eax
  100032AD: 8B 08              mov         ecx,dword ptr [eax]
  100032AF: FF 51 08           call        dword ptr [ecx+8]
  100032B2: C3                 ret
  100032B3: 90                 nop
  100032B4: 90                 nop
  100032B5: 90                 nop
  100032B6: 90                 nop
  100032B7: 90                 nop
  100032B8: 90                 nop
  100032B9: 90                 nop
  100032BA: 90                 nop
  100032BB: 90                 nop
  100032BC: 90                 nop
  100032BD: 90                 nop
  100032BE: 90                 nop
  100032BF: 90                 nop
  100032C0: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  100032C4: 56                 push        esi
  100032C5: 85 D2              test        edx,edx
  100032C7: 57                 push        edi
  100032C8: 75 0A              jne         100032D4
  100032CA: 5F                 pop         edi
  100032CB: B8 03 40 00 80     mov         eax,80004003h
  100032D0: 5E                 pop         esi
  100032D1: C2 0C 00           ret         0Ch
  100032D4: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100032D8: 53                 push        ebx
  100032D9: B9 04 00 00 00     mov         ecx,4
  100032DE: BF D8 DC 00 10     mov         edi,1000DCD8h
  100032E3: 8B F0              mov         esi,eax
  100032E5: 33 DB              xor         ebx,ebx
  100032E7: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100032E9: 5B                 pop         ebx
  100032EA: 74 1E              je          1000330A
  100032EC: 8B F0              mov         esi,eax
  100032EE: B9 04 00 00 00     mov         ecx,4
  100032F3: BF FC 08 01 10     mov         edi,100108FCh
  100032F8: 33 C0              xor         eax,eax
  100032FA: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100032FC: 74 0C              je          1000330A
  100032FE: 89 02              mov         dword ptr [edx],eax
  10003300: 5F                 pop         edi
  10003301: B8 02 40 00 80     mov         eax,80004002h
  10003306: 5E                 pop         esi
  10003307: C2 0C 00           ret         0Ch
  1000330A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000330E: 52                 push        edx
  1000330F: 51                 push        ecx
  10003310: E8 9B 49 00 00     call        10007CB0
  10003315: 5F                 pop         edi
  10003316: 5E                 pop         esi
  10003317: C2 0C 00           ret         0Ch
  1000331A: 90                 nop
  1000331B: 90                 nop
  1000331C: 90                 nop
  1000331D: 90                 nop
  1000331E: 90                 nop
  1000331F: 90                 nop
  10003320: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003324: 83 C0 10           add         eax,10h
  10003327: 50                 push        eax
  10003328: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  1000332E: C2 04 00           ret         4
  10003331: 90                 nop
  10003332: 90                 nop
  10003333: 90                 nop
  10003334: 90                 nop
  10003335: 90                 nop
  10003336: 90                 nop
  10003337: 90                 nop
  10003338: 90                 nop
  10003339: 90                 nop
  1000333A: 90                 nop
  1000333B: 90                 nop
  1000333C: 90                 nop
  1000333D: 90                 nop
  1000333E: 90                 nop
  1000333F: 90                 nop
  10003340: 56                 push        esi
  10003341: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003345: 57                 push        edi
  10003346: 8D 46 10           lea         eax,[esi+10h]
  10003349: 50                 push        eax
  1000334A: FF 15 34 C0 00 10  call        dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  10003350: 8B F8              mov         edi,eax
  10003352: 85 FF              test        edi,edi
  10003354: 75 0D              jne         10003363
  10003356: 85 F6              test        esi,esi
  10003358: 74 09              je          10003363
  1000335A: 8B 16              mov         edx,dword ptr [esi]
  1000335C: 6A 01              push        1
  1000335E: 8B CE              mov         ecx,esi
  10003360: FF 52 1C           call        dword ptr [edx+1Ch]
  10003363: 8B C7              mov         eax,edi
  10003365: 5F                 pop         edi
  10003366: 5E                 pop         esi
  10003367: C2 04 00           ret         4
  1000336A: 90                 nop
  1000336B: 90                 nop
  1000336C: 90                 nop
  1000336D: 90                 nop
  1000336E: 90                 nop
  1000336F: 90                 nop
  10003370: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003376: 6A FF              push        0FFFFFFFFh
  10003378: 68 8B B9 00 10     push        1000B98Bh
  1000337D: 50                 push        eax
  1000337E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003385: 53                 push        ebx
  10003386: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1000338A: 56                 push        esi
  1000338B: 57                 push        edi
  1000338C: 33 FF              xor         edi,edi
  1000338E: 3B DF              cmp         ebx,edi
  10003390: 75 19              jne         100033AB
  10003392: B8 03 40 00 80     mov         eax,80004003h
  10003397: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000339B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100033A2: 5F                 pop         edi
  100033A3: 5E                 pop         esi
  100033A4: 5B                 pop         ebx
  100033A5: 83 C4 0C           add         esp,0Ch
  100033A8: C2 08 00           ret         8
  100033AB: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  100033AF: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  100033B2: 8B 01              mov         eax,dword ptr [ecx]
  100033B4: FF 50 10           call        dword ptr [eax+10h]
  100033B7: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  100033BA: 33 C9              xor         ecx,ecx
  100033BC: 3B C2              cmp         eax,edx
  100033BE: 0F 95 C1           setne       cl
  100033C1: 8B C1              mov         eax,ecx
  100033C3: 83 F8 01           cmp         eax,1
  100033C6: 75 09              jne         100033D1
  100033C8: 89 3B              mov         dword ptr [ebx],edi
  100033CA: BF 03 02 04 80     mov         edi,80040203h
  100033CF: EB 31              jmp         10003402
  100033D1: 6A 14              push        14h
  100033D3: E8 1E 80 00 00     call        1000B3F6
  100033D8: 83 C4 04           add         esp,4
  100033DB: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100033DF: 3B C7              cmp         eax,edi
  100033E1: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  100033E5: 74 0E              je          100033F5
  100033E7: 8B 56 08           mov         edx,dword ptr [esi+8]
  100033EA: 56                 push        esi
  100033EB: 52                 push        edx
  100033EC: 8B C8              mov         ecx,eax
  100033EE: E8 2D FE FF FF     call        10003220
  100033F3: EB 02              jmp         100033F7
  100033F5: 33 C0              xor         eax,eax
  100033F7: 3B C7              cmp         eax,edi
  100033F9: 89 03              mov         dword ptr [ebx],eax
  100033FB: 75 05              jne         10003402
  100033FD: BF 0E 00 07 80     mov         edi,8007000Eh
  10003402: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003406: 8B C7              mov         eax,edi
  10003408: 5F                 pop         edi
  10003409: 5E                 pop         esi
  1000340A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003411: 5B                 pop         ebx
  10003412: 83 C4 0C           add         esp,0Ch
  10003415: C2 08 00           ret         8
  10003418: 90                 nop
  10003419: 90                 nop
  1000341A: 90                 nop
  1000341B: 90                 nop
  1000341C: 90                 nop
  1000341D: 90                 nop
  1000341E: 90                 nop
  1000341F: 90                 nop
  10003420: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003426: 6A FF              push        0FFFFFFFFh
  10003428: 68 AB B9 00 10     push        1000B9ABh
  1000342D: 50                 push        eax
  1000342E: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10003432: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003439: 81 EC 94 00 00 00  sub         esp,94h
  1000343F: 53                 push        ebx
  10003440: 55                 push        ebp
  10003441: 33 ED              xor         ebp,ebp
  10003443: 56                 push        esi
  10003444: 3B C5              cmp         eax,ebp
  10003446: 75 0A              jne         10003452
  10003448: B8 03 40 00 80     mov         eax,80004003h
  1000344D: E9 31 01 00 00     jmp         10003583
  10003452: 8B B4 24 B0 00 00  mov         esi,dword ptr [esp+000000B0h]
            00
  10003459: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000345C: 8B 01              mov         eax,dword ptr [ecx]
  1000345E: FF 50 10           call        dword ptr [eax+10h]
  10003461: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  10003464: 33 C9              xor         ecx,ecx
  10003466: 3B C2              cmp         eax,edx
  10003468: 0F 95 C1           setne       cl
  1000346B: 8B C1              mov         eax,ecx
  1000346D: 83 F8 01           cmp         eax,1
  10003470: 75 0A              jne         1000347C
  10003472: B8 03 02 04 80     mov         eax,80040203h
  10003477: E9 07 01 00 00     jmp         10003583
  1000347C: 8B 84 24 BC 00 00  mov         eax,dword ptr [esp+000000BCh]
            00
  10003483: 8B 9C 24 B4 00 00  mov         ebx,dword ptr [esp+000000B4h]
            00
  1000348A: 3B C5              cmp         eax,ebp
  1000348C: 74 11              je          1000349F
  1000348E: 89 28              mov         dword ptr [eax],ebp
  10003490: 3B DD              cmp         ebx,ebp
  10003492: 57                 push        edi
  10003493: 89 6C 24 10        mov         dword ptr [esp+10h],ebp
  10003497: 0F 84 CD 00 00 00  je          1000356A
  1000349D: EB 16              jmp         100034B5
  1000349F: 83 FB 01           cmp         ebx,1
  100034A2: 76 EC              jbe         10003490
  100034A4: B8 57 00 07 80     mov         eax,80070057h
  100034A9: E9 D5 00 00 00     jmp         10003583
  100034AE: 8B B4 24 B4 00 00  mov         esi,dword ptr [esp+000000B4h]
            00
  100034B5: 8D 4C 24 14        lea         ecx,[esp+14h]
  100034B9: E8 92 48 00 00     call        10007D50
  100034BE: 8B 46 04           mov         eax,dword ptr [esi+4]
  100034C1: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  100034C4: 89 AC 24 AC 00 00  mov         dword ptr [esp+000000ACh],ebp
            00
  100034CB: 8D 50 01           lea         edx,[eax+1]
  100034CE: 89 56 04           mov         dword ptr [esi+4],edx
  100034D1: 8B 11              mov         edx,dword ptr [ecx]
  100034D3: 8D 74 24 14        lea         esi,[esp+14h]
  100034D7: 56                 push        esi
  100034D8: 50                 push        eax
  100034D9: FF 52 34           call        dword ptr [edx+34h]
  100034DC: 3B C5              cmp         eax,ebp
  100034DE: 75 76              jne         10003556
  100034E0: 6A 48              push        48h
  100034E2: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  100034E8: 3B C5              cmp         eax,ebp
  100034EA: 8B 8C 24 BC 00 00  mov         ecx,dword ptr [esp+000000BCh]
            00
  100034F1: 89 01              mov         dword ptr [ecx],eax
  100034F3: 74 61              je          10003556
  100034F5: B9 12 00 00 00     mov         ecx,12h
  100034FA: 8D 74 24 14        lea         esi,[esp+14h]
  100034FE: 8D 7C 24 5C        lea         edi,[esp+5Ch]
  10003502: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10003506: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003508: B9 12 00 00 00     mov         ecx,12h
  1000350D: 8D 74 24 5C        lea         esi,[esp+5Ch]
  10003511: 8B F8              mov         edi,eax
  10003513: C7 84 24 AC 00 00  mov         dword ptr [esp+000000ACh],0FFFFFFFFh
            00 FF FF FF FF
  1000351E: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003520: 8B B4 24 BC 00 00  mov         esi,dword ptr [esp+000000BCh]
            00
  10003527: 8D 4C 24 14        lea         ecx,[esp+14h]
  1000352B: 83 C6 04           add         esi,4
  1000352E: 42                 inc         edx
  1000352F: 89 6C 24 58        mov         dword ptr [esp+58h],ebp
  10003533: 89 6C 24 54        mov         dword ptr [esp+54h],ebp
  10003537: 89 6C 24 50        mov         dword ptr [esp+50h],ebp
  1000353B: 89 B4 24 BC 00 00  mov         dword ptr [esp+000000BCh],esi
            00
  10003542: 89 54 24 10        mov         dword ptr [esp+10h],edx
  10003546: 4B                 dec         ebx
  10003547: E8 F4 47 00 00     call        10007D40
  1000354C: 3B DD              cmp         ebx,ebp
  1000354E: 0F 85 5A FF FF FF  jne         100034AE
  10003554: EB 14              jmp         1000356A
  10003556: 8D 4C 24 14        lea         ecx,[esp+14h]
  1000355A: C7 84 24 AC 00 00  mov         dword ptr [esp+000000ACh],0FFFFFFFFh
            00 FF FF FF FF
  10003565: E8 D6 47 00 00     call        10007D40
  1000356A: 8B 84 24 C0 00 00  mov         eax,dword ptr [esp+000000C0h]
            00
  10003571: 5F                 pop         edi
  10003572: 3B C5              cmp         eax,ebp
  10003574: 74 06              je          1000357C
  10003576: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000357A: 89 10              mov         dword ptr [eax],edx
  1000357C: 33 C0              xor         eax,eax
  1000357E: 3B DD              cmp         ebx,ebp
  10003580: 0F 95 C0           setne       al
  10003583: 8B 8C 24 A0 00 00  mov         ecx,dword ptr [esp+000000A0h]
            00
  1000358A: 5E                 pop         esi
  1000358B: 5D                 pop         ebp
  1000358C: 5B                 pop         ebx
  1000358D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003594: 81 C4 A0 00 00 00  add         esp,0A0h
  1000359A: C2 10 00           ret         10h
  1000359D: 90                 nop
  1000359E: 90                 nop
  1000359F: 90                 nop
  100035A0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100035A6: 6A FF              push        0FFFFFFFFh
  100035A8: 68 C8 B9 00 10     push        1000B9C8h
  100035AD: 50                 push        eax
  100035AE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100035B5: 83 EC 48           sub         esp,48h
  100035B8: 56                 push        esi
  100035B9: 57                 push        edi
  100035BA: 8B 7C 24 64        mov         edi,dword ptr [esp+64h]
  100035BE: 85 FF              test        edi,edi
  100035C0: 75 15              jne         100035D7
  100035C2: 5F                 pop         edi
  100035C3: 33 C0              xor         eax,eax
  100035C5: 5E                 pop         esi
  100035C6: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  100035CA: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100035D1: 83 C4 54           add         esp,54h
  100035D4: C2 08 00           ret         8
  100035D7: 8B 74 24 60        mov         esi,dword ptr [esp+60h]
  100035DB: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  100035DE: 8B 01              mov         eax,dword ptr [ecx]
  100035E0: FF 50 10           call        dword ptr [eax+10h]
  100035E3: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  100035E6: 33 C9              xor         ecx,ecx
  100035E8: 3B C2              cmp         eax,edx
  100035EA: 0F 95 C1           setne       cl
  100035ED: 8B C1              mov         eax,ecx
  100035EF: 83 F8 01           cmp         eax,1
  100035F2: 75 18              jne         1000360C
  100035F4: 5F                 pop         edi
  100035F5: B8 03 02 04 80     mov         eax,80040203h
  100035FA: 5E                 pop         esi
  100035FB: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  100035FF: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003606: 83 C4 54           add         esp,54h
  10003609: C2 08 00           ret         8
  1000360C: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000360F: 8D 4C 24 08        lea         ecx,[esp+8]
  10003613: 03 C7              add         eax,edi
  10003615: 89 46 04           mov         dword ptr [esi+4],eax
  10003618: E8 33 47 00 00     call        10007D50
  1000361D: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10003620: 8D 44 24 08        lea         eax,[esp+8]
  10003624: 50                 push        eax
  10003625: 8B 46 04           mov         eax,dword ptr [esi+4]
  10003628: 8B 11              mov         edx,dword ptr [ecx]
  1000362A: 48                 dec         eax
  1000362B: 50                 push        eax
  1000362C: C7 44 24 60 00 00  mov         dword ptr [esp+60h],0
            00 00
  10003634: FF 52 34           call        dword ptr [edx+34h]
  10003637: 8B F0              mov         esi,eax
  10003639: 8D 4C 24 08        lea         ecx,[esp+8]
  1000363D: F7 DE              neg         esi
  1000363F: 1B F6              sbb         esi,esi
  10003641: C7 44 24 58 FF FF  mov         dword ptr [esp+58h],0FFFFFFFFh
            FF FF
  10003649: F7 DE              neg         esi
  1000364B: E8 F0 46 00 00     call        10007D40
  10003650: 8B 4C 24 50        mov         ecx,dword ptr [esp+50h]
  10003654: 8B C6              mov         eax,esi
  10003656: 5F                 pop         edi
  10003657: 5E                 pop         esi
  10003658: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000365F: 83 C4 54           add         esp,54h
  10003662: C2 08 00           ret         8
  10003665: 90                 nop
  10003666: 90                 nop
  10003667: 90                 nop
  10003668: 90                 nop
  10003669: 90                 nop
  1000366A: 90                 nop
  1000366B: 90                 nop
  1000366C: 90                 nop
  1000366D: 90                 nop
  1000366E: 90                 nop
  1000366F: 90                 nop
  10003670: 56                 push        esi
  10003671: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003675: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10003678: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1000367F: 8B 01              mov         eax,dword ptr [ecx]
  10003681: FF 50 10           call        dword ptr [eax+10h]
  10003684: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  10003687: 33 C0              xor         eax,eax
  10003689: 5E                 pop         esi
  1000368A: C2 04 00           ret         4
  1000368D: 90                 nop
  1000368E: 90                 nop
  1000368F: 90                 nop
  10003690: 6A FF              push        0FFFFFFFFh
  10003692: 68 F3 B9 00 10     push        1000B9F3h
  10003697: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000369D: 50                 push        eax
  1000369E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100036A5: 51                 push        ecx
  100036A6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100036AA: 53                 push        ebx
  100036AB: 55                 push        ebp
  100036AC: 56                 push        esi
  100036AD: 33 DB              xor         ebx,ebx
  100036AF: 57                 push        edi
  100036B0: 8B E9              mov         ebp,ecx
  100036B2: 53                 push        ebx
  100036B3: 50                 push        eax
  100036B4: 89 6C 24 18        mov         dword ptr [esp+18h],ebp
  100036B8: E8 E3 44 00 00     call        10007BA0
  100036BD: 8B 4C 24 38        mov         ecx,dword ptr [esp+38h]
  100036C1: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  100036C5: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  100036C9: 89 4D 1C           mov         dword ptr [ebp+1Ch],ecx
  100036CC: 8D 4D 34           lea         ecx,[ebp+34h]
  100036CF: 89 5C 24 1C        mov         dword ptr [esp+1Ch],ebx
  100036D3: 89 5D 14           mov         dword ptr [ebp+14h],ebx
  100036D6: 89 5D 18           mov         dword ptr [ebp+18h],ebx
  100036D9: 89 55 20           mov         dword ptr [ebp+20h],edx
  100036DC: 88 5D 24           mov         byte ptr [ebp+24h],bl
  100036DF: 88 5D 25           mov         byte ptr [ebp+25h],bl
  100036E2: 88 5D 26           mov         byte ptr [ebp+26h],bl
  100036E5: 89 45 28           mov         dword ptr [ebp+28h],eax
  100036E8: 89 5D 2C           mov         dword ptr [ebp+2Ch],ebx
  100036EB: C7 45 30 01 00 00  mov         dword ptr [ebp+30h],1
            00
  100036F2: E8 59 46 00 00     call        10007D50
  100036F7: 8B 74 24 34        mov         esi,dword ptr [esp+34h]
  100036FB: 89 9D 80 00 00 00  mov         dword ptr [ebp+00000080h],ebx
  10003701: 89 9D 84 00 00 00  mov         dword ptr [ebp+00000084h],ebx
  10003707: C7 85 88 00 00 00  mov         dword ptr [ebp+00000088h],0FFFFFFFFh
            FF FF FF FF
  10003711: C7 85 8C 00 00 00  mov         dword ptr [ebp+0000008Ch],7FFFFFFFh
            FF FF FF 7F
  1000371B: 89 9D 90 00 00 00  mov         dword ptr [ebp+00000090h],ebx
  10003721: 3B F3              cmp         esi,ebx
  10003723: C6 44 24 1C 01     mov         byte ptr [esp+1Ch],1
  10003728: C7 85 94 00 00 00  mov         dword ptr [ebp+00000094h],3FF00000h
            00 00 F0 3F
  10003732: 74 2C              je          10003760
  10003734: 56                 push        esi
  10003735: E8 16 60 00 00     call        10009750
  1000373A: 40                 inc         eax
  1000373B: 8D 3C 00           lea         edi,[eax+eax]
  1000373E: 57                 push        edi
  1000373F: E8 B2 7C 00 00     call        1000B3F6
  10003744: 83 C4 04           add         esp,4
  10003747: 3B C3              cmp         eax,ebx
  10003749: 89 45 14           mov         dword ptr [ebp+14h],eax
  1000374C: 74 12              je          10003760
  1000374E: 8B CF              mov         ecx,edi
  10003750: 8B F8              mov         edi,eax
  10003752: 8B D1              mov         edx,ecx
  10003754: C1 E9 02           shr         ecx,2
  10003757: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10003759: 8B CA              mov         ecx,edx
  1000375B: 83 E1 03           and         ecx,3
  1000375E: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10003760: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10003764: 5F                 pop         edi
  10003765: 8B C5              mov         eax,ebp
  10003767: 5E                 pop         esi
  10003768: 5D                 pop         ebp
  10003769: 5B                 pop         ebx
  1000376A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003771: 83 C4 10           add         esp,10h
  10003774: C2 18 00           ret         18h
  10003777: 90                 nop
  10003778: 90                 nop
  10003779: 90                 nop
  1000377A: 90                 nop
  1000377B: 90                 nop
  1000377C: 90                 nop
  1000377D: 90                 nop
  1000377E: 90                 nop
  1000377F: 90                 nop
  10003780: 6A FF              push        0FFFFFFFFh
  10003782: 68 13 BA 00 10     push        1000BA13h
  10003787: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000378D: 50                 push        eax
  1000378E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003795: 51                 push        ecx
  10003796: 56                 push        esi
  10003797: 8B F1              mov         esi,ecx
  10003799: 89 74 24 04        mov         dword ptr [esp+4],esi
  1000379D: 8B 46 14           mov         eax,dword ptr [esi+14h]
  100037A0: C7 44 24 10 01 00  mov         dword ptr [esp+10h],1
            00 00
  100037A8: 50                 push        eax
  100037A9: E8 42 7C 00 00     call        1000B3F0
  100037AE: 83 C4 04           add         esp,4
  100037B1: 8D 4E 34           lea         ecx,[esi+34h]
  100037B4: C6 44 24 10 00     mov         byte ptr [esp+10h],0
  100037B9: E8 82 45 00 00     call        10007D40
  100037BE: 85 F6              test        esi,esi
  100037C0: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  100037C8: 74 05              je          100037CF
  100037CA: 8D 4E 04           lea         ecx,[esi+4]
  100037CD: EB 02              jmp         100037D1
  100037CF: 33 C9              xor         ecx,ecx
  100037D1: E8 7A 43 00 00     call        10007B50
  100037D6: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100037DA: 5E                 pop         esi
  100037DB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100037E2: 83 C4 10           add         esp,10h
  100037E5: C3                 ret
  100037E6: 90                 nop
  100037E7: 90                 nop
  100037E8: 90                 nop
  100037E9: 90                 nop
  100037EA: 90                 nop
  100037EB: 90                 nop
  100037EC: 90                 nop
  100037ED: 90                 nop
  100037EE: 90                 nop
  100037EF: 90                 nop
  100037F0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100037F4: 56                 push        esi
  100037F5: 57                 push        edi
  100037F6: B9 04 00 00 00     mov         ecx,4
  100037FB: BF F8 DC 00 10     mov         edi,1000DCF8h
  10003800: 8B F0              mov         esi,eax
  10003802: 33 D2              xor         edx,edx
  10003804: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10003806: 75 2D              jne         10003835
  10003808: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000380C: 85 C0              test        eax,eax
  1000380E: 74 13              je          10003823
  10003810: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10003814: 83 C0 0C           add         eax,0Ch
  10003817: 51                 push        ecx
  10003818: 50                 push        eax
  10003819: E8 92 44 00 00     call        10007CB0
  1000381E: 5F                 pop         edi
  1000381F: 5E                 pop         esi
  10003820: C2 0C 00           ret         0Ch
  10003823: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10003827: 33 C0              xor         eax,eax
  10003829: 51                 push        ecx
  1000382A: 50                 push        eax
  1000382B: E8 80 44 00 00     call        10007CB0
  10003830: 5F                 pop         edi
  10003831: 5E                 pop         esi
  10003832: C2 0C 00           ret         0Ch
  10003835: B9 04 00 00 00     mov         ecx,4
  1000383A: BF A8 DB 00 10     mov         edi,1000DBA8h
  1000383F: 8B F0              mov         esi,eax
  10003841: 33 D2              xor         edx,edx
  10003843: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10003845: 75 1B              jne         10003862
  10003847: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000384B: 85 C0              test        eax,eax
  1000384D: 74 D4              je          10003823
  1000384F: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10003853: 83 C0 10           add         eax,10h
  10003856: 51                 push        ecx
  10003857: 50                 push        eax
  10003858: E8 53 44 00 00     call        10007CB0
  1000385D: 5F                 pop         edi
  1000385E: 5E                 pop         esi
  1000385F: C2 0C 00           ret         0Ch
  10003862: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10003866: 52                 push        edx
  10003867: 50                 push        eax
  10003868: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000386C: 50                 push        eax
  1000386D: E8 8E 43 00 00     call        10007C00
  10003872: 5F                 pop         edi
  10003873: 5E                 pop         esi
  10003874: C2 0C 00           ret         0Ch
  10003877: 90                 nop
  10003878: 90                 nop
  10003879: 90                 nop
  1000387A: 90                 nop
  1000387B: 90                 nop
  1000387C: 90                 nop
  1000387D: 90                 nop
  1000387E: 90                 nop
  1000387F: 90                 nop
  10003880: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003884: 8B 40 28           mov         eax,dword ptr [eax+28h]
  10003887: 83 C0 0C           add         eax,0Ch
  1000388A: 50                 push        eax
  1000388B: 8B 08              mov         ecx,dword ptr [eax]
  1000388D: FF 51 04           call        dword ptr [ecx+4]
  10003890: C2 04 00           ret         4
  10003893: 90                 nop
  10003894: 90                 nop
  10003895: 90                 nop
  10003896: 90                 nop
  10003897: 90                 nop
  10003898: 90                 nop
  10003899: 90                 nop
  1000389A: 90                 nop
  1000389B: 90                 nop
  1000389C: 90                 nop
  1000389D: 90                 nop
  1000389E: 90                 nop
  1000389F: 90                 nop
  100038A0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100038A4: 8B 40 28           mov         eax,dword ptr [eax+28h]
  100038A7: 83 C0 0C           add         eax,0Ch
  100038AA: 50                 push        eax
  100038AB: 8B 08              mov         ecx,dword ptr [eax]
  100038AD: FF 51 08           call        dword ptr [ecx+8]
  100038B0: C2 04 00           ret         4
  100038B3: 90                 nop
  100038B4: 90                 nop
  100038B5: 90                 nop
  100038B6: 90                 nop
  100038B7: 90                 nop
  100038B8: 90                 nop
  100038B9: 90                 nop
  100038BA: 90                 nop
  100038BB: 90                 nop
  100038BC: 90                 nop
  100038BD: 90                 nop
  100038BE: 90                 nop
  100038BF: 90                 nop
  100038C0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100038C6: 6A FF              push        0FFFFFFFFh
  100038C8: 68 28 BA 00 10     push        1000BA28h
  100038CD: 50                 push        eax
  100038CE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100038D5: 53                 push        ebx
  100038D6: 56                 push        esi
  100038D7: 57                 push        edi
  100038D8: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  100038DC: 85 FF              test        edi,edi
  100038DE: 75 19              jne         100038F9
  100038E0: B8 03 40 00 80     mov         eax,80004003h
  100038E5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100038E9: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100038F0: 5F                 pop         edi
  100038F1: 5E                 pop         esi
  100038F2: 5B                 pop         ebx
  100038F3: 83 C4 0C           add         esp,0Ch
  100038F6: C2 0C 00           ret         0Ch
  100038F9: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  100038FD: 8B 5E 14           mov         ebx,dword ptr [esi+14h]
  10003900: 53                 push        ebx
  10003901: 89 5C 24 24        mov         dword ptr [esp+24h],ebx
  10003905: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000390B: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  1000390E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10003916: 85 C0              test        eax,eax
  10003918: 74 20              je          1000393A
  1000391A: 53                 push        ebx
  1000391B: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003921: B8 04 02 04 80     mov         eax,80040204h
  10003926: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000392A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003931: 5F                 pop         edi
  10003932: 5E                 pop         esi
  10003933: 5B                 pop         ebx
  10003934: 83 C4 0C           add         esp,0Ch
  10003937: C2 0C 00           ret         0Ch
  1000393A: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  1000393D: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  10003940: 85 C9              test        ecx,ecx
  10003942: 74 27              je          1000396B
  10003944: 8A 46 19           mov         al,byte ptr [esi+19h]
  10003947: 84 C0              test        al,al
  10003949: 75 20              jne         1000396B
  1000394B: 53                 push        ebx
  1000394C: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003952: B8 24 02 04 80     mov         eax,80040224h
  10003957: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000395B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003962: 5F                 pop         edi
  10003963: 5E                 pop         esi
  10003964: 5B                 pop         ebx
  10003965: 83 C4 0C           add         esp,0Ch
  10003968: C2 0C 00           ret         0Ch
  1000396B: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1000396F: 83 C6 F4           add         esi,0FFFFFFF4h
  10003972: 51                 push        ecx
  10003973: 57                 push        edi
  10003974: 8B CE              mov         ecx,esi
  10003976: E8 F5 01 00 00     call        10003B70
  1000397B: 8B F8              mov         edi,eax
  1000397D: 85 FF              test        edi,edi
  1000397F: 7D 24              jge         100039A5
  10003981: 8B 16              mov         edx,dword ptr [esi]
  10003983: 8B CE              mov         ecx,esi
  10003985: FF 52 2C           call        dword ptr [edx+2Ch]
  10003988: 53                 push        ebx
  10003989: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000398F: 8B C7              mov         eax,edi
  10003991: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003995: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000399C: 5F                 pop         edi
  1000399D: 5E                 pop         esi
  1000399E: 5B                 pop         ebx
  1000399F: 83 C4 0C           add         esp,0Ch
  100039A2: C2 0C 00           ret         0Ch
  100039A5: 53                 push        ebx
  100039A6: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100039AC: 5F                 pop         edi
  100039AD: 5E                 pop         esi
  100039AE: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100039B2: 33 C0              xor         eax,eax
  100039B4: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100039BB: 5B                 pop         ebx
  100039BC: 83 C4 0C           add         esp,0Ch
  100039BF: C2 0C 00           ret         0Ch
  100039C2: 90                 nop
  100039C3: 90                 nop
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
  100039D0: 53                 push        ebx
  100039D1: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  100039D5: 55                 push        ebp
  100039D6: 56                 push        esi
  100039D7: 8B F1              mov         esi,ecx
  100039D9: 57                 push        edi
  100039DA: 53                 push        ebx
  100039DB: 8B 06              mov         eax,dword ptr [esi]
  100039DD: FF 50 28           call        dword ptr [eax+28h]
  100039E0: 8B F8              mov         edi,eax
  100039E2: 85 FF              test        edi,edi
  100039E4: 7D 10              jge         100039F6
  100039E6: 8B 16              mov         edx,dword ptr [esi]
  100039E8: 8B CE              mov         ecx,esi
  100039EA: FF 52 2C           call        dword ptr [edx+2Ch]
  100039ED: 8B C7              mov         eax,edi
  100039EF: 5F                 pop         edi
  100039F0: 5E                 pop         esi
  100039F1: 5D                 pop         ebp
  100039F2: 5B                 pop         ebx
  100039F3: C2 08 00           ret         8
  100039F6: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  100039FA: 8B 06              mov         eax,dword ptr [esi]
  100039FC: 55                 push        ebp
  100039FD: 8B CE              mov         ecx,esi
  100039FF: FF 50 20           call        dword ptr [eax+20h]
  10003A02: 8B F8              mov         edi,eax
  10003A04: 85 FF              test        edi,edi
  10003A06: 75 46              jne         10003A4E
  10003A08: 89 5E 18           mov         dword ptr [esi+18h],ebx
  10003A0B: 8B 0B              mov         ecx,dword ptr [ebx]
  10003A0D: 53                 push        ebx
  10003A0E: FF 51 04           call        dword ptr [ecx+4]
  10003A11: 8B 16              mov         edx,dword ptr [esi]
  10003A13: 55                 push        ebp
  10003A14: 8B CE              mov         ecx,esi
  10003A16: FF 52 24           call        dword ptr [edx+24h]
  10003A19: 8B F8              mov         edi,eax
  10003A1B: 85 FF              test        edi,edi
  10003A1D: 7C 46              jl          10003A65
  10003A1F: 85 F6              test        esi,esi
  10003A21: 74 05              je          10003A28
  10003A23: 8D 46 0C           lea         eax,[esi+0Ch]
  10003A26: EB 02              jmp         10003A2A
  10003A28: 33 C0              xor         eax,eax
  10003A2A: 8B 0B              mov         ecx,dword ptr [ebx]
  10003A2C: 55                 push        ebp
  10003A2D: 50                 push        eax
  10003A2E: 53                 push        ebx
  10003A2F: FF 51 10           call        dword ptr [ecx+10h]
  10003A32: 8B F8              mov         edi,eax
  10003A34: 85 FF              test        edi,edi
  10003A36: 7C 2D              jl          10003A65
  10003A38: 8B 16              mov         edx,dword ptr [esi]
  10003A3A: 53                 push        ebx
  10003A3B: 8B CE              mov         ecx,esi
  10003A3D: FF 52 30           call        dword ptr [edx+30h]
  10003A40: 8B F8              mov         edi,eax
  10003A42: 85 FF              test        edi,edi
  10003A44: 7D 3A              jge         10003A80
  10003A46: 8B 03              mov         eax,dword ptr [ebx]
  10003A48: 53                 push        ebx
  10003A49: FF 50 14           call        dword ptr [eax+14h]
  10003A4C: EB 17              jmp         10003A65
  10003A4E: 7D 10              jge         10003A60
  10003A50: 81 FF 05 40 00 80  cmp         edi,80004005h
  10003A56: 74 08              je          10003A60
  10003A58: 81 FF 57 00 07 80  cmp         edi,80070057h
  10003A5E: 75 05              jne         10003A65
  10003A60: BF 2A 02 04 80     mov         edi,8004022Ah
  10003A65: 8B 16              mov         edx,dword ptr [esi]
  10003A67: 8B CE              mov         ecx,esi
  10003A69: FF 52 2C           call        dword ptr [edx+2Ch]
  10003A6C: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10003A6F: 85 C0              test        eax,eax
  10003A71: 74 0D              je          10003A80
  10003A73: 8B 08              mov         ecx,dword ptr [eax]
  10003A75: 50                 push        eax
  10003A76: FF 51 08           call        dword ptr [ecx+8]
  10003A79: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  10003A80: 8B C7              mov         eax,edi
  10003A82: 5F                 pop         edi
  10003A83: 5E                 pop         esi
  10003A84: 5D                 pop         ebp
  10003A85: 5B                 pop         ebx
  10003A86: C2 08 00           ret         8
  10003A89: 90                 nop
  10003A8A: 90                 nop
  10003A8B: 90                 nop
  10003A8C: 90                 nop
  10003A8D: 90                 nop
  10003A8E: 90                 nop
  10003A8F: 90                 nop
  10003A90: 83 EC 08           sub         esp,8
  10003A93: 53                 push        ebx
  10003A94: 56                 push        esi
  10003A95: 57                 push        edi
  10003A96: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10003A9A: 89 4C 24 10        mov         dword ptr [esp+10h],ecx
  10003A9E: 57                 push        edi
  10003A9F: 8B 07              mov         eax,dword ptr [edi]
  10003AA1: FF 50 14           call        dword ptr [eax+14h]
  10003AA4: 85 C0              test        eax,eax
  10003AA6: 0F 8C B6 00 00 00  jl          10003B62
  10003AAC: 8B 0F              mov         ecx,dword ptr [edi]
  10003AAE: 8D 54 24 0C        lea         edx,[esp+0Ch]
  10003AB2: 8D 44 24 20        lea         eax,[esp+20h]
  10003AB6: 52                 push        edx
  10003AB7: 50                 push        eax
  10003AB8: 6A 01              push        1
  10003ABA: 57                 push        edi
  10003ABB: C7 44 24 30 00 00  mov         dword ptr [esp+30h],0
            00 00
  10003AC3: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  10003ACB: 33 DB              xor         ebx,ebx
  10003ACD: FF 51 0C           call        dword ptr [ecx+0Ch]
  10003AD0: 85 C0              test        eax,eax
  10003AD2: 75 7C              jne         10003B50
  10003AD4: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10003AD8: 85 C0              test        eax,eax
  10003ADA: 74 15              je          10003AF1
  10003ADC: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  10003AE0: 50                 push        eax
  10003AE1: E8 5A 46 00 00     call        10008140
  10003AE6: 85 C0              test        eax,eax
  10003AE8: 75 07              jne         10003AF1
  10003AEA: BE 07 02 04 80     mov         esi,80040207h
  10003AEF: EB 37              jmp         10003B28
  10003AF1: 8B 4C 24 20        mov         ecx,dword ptr [esp+20h]
  10003AF5: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10003AF9: 51                 push        ecx
  10003AFA: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10003AFE: 52                 push        edx
  10003AFF: E8 CC FE FF FF     call        100039D0
  10003B04: 8B F0              mov         esi,eax
  10003B06: 85 F6              test        esi,esi
  10003B08: 7D 1E              jge         10003B28
  10003B0A: 85 DB              test        ebx,ebx
  10003B0C: 7C 1A              jl          10003B28
  10003B0E: 81 FE 05 40 00 80  cmp         esi,80004005h
  10003B14: 74 12              je          10003B28
  10003B16: 81 FE 57 00 07 80  cmp         esi,80070057h
  10003B1C: 74 0A              je          10003B28
  10003B1E: 81 FE 2A 02 04 80  cmp         esi,8004022Ah
  10003B24: 74 02              je          10003B28
  10003B26: 8B DE              mov         ebx,esi
  10003B28: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10003B2C: 50                 push        eax
  10003B2D: E8 DE 46 00 00     call        10008210
  10003B32: 85 F6              test        esi,esi
  10003B34: 74 2A              je          10003B60
  10003B36: 8B 0F              mov         ecx,dword ptr [edi]
  10003B38: 8D 54 24 0C        lea         edx,[esp+0Ch]
  10003B3C: 8D 44 24 20        lea         eax,[esp+20h]
  10003B40: 52                 push        edx
  10003B41: 50                 push        eax
  10003B42: 6A 01              push        1
  10003B44: 57                 push        edi
  10003B45: FF 51 0C           call        dword ptr [ecx+0Ch]
  10003B48: 85 C0              test        eax,eax
  10003B4A: 74 88              je          10003AD4
  10003B4C: 85 DB              test        ebx,ebx
  10003B4E: 75 05              jne         10003B55
  10003B50: BB 07 02 04 80     mov         ebx,80040207h
  10003B55: 5F                 pop         edi
  10003B56: 8B C3              mov         eax,ebx
  10003B58: 5E                 pop         esi
  10003B59: 5B                 pop         ebx
  10003B5A: 83 C4 08           add         esp,8
  10003B5D: C2 0C 00           ret         0Ch
  10003B60: 33 C0              xor         eax,eax
  10003B62: 5F                 pop         edi
  10003B63: 5E                 pop         esi
  10003B64: 5B                 pop         ebx
  10003B65: 83 C4 08           add         esp,8
  10003B68: C2 0C 00           ret         0Ch
  10003B6B: 90                 nop
  10003B6C: 90                 nop
  10003B6D: 90                 nop
  10003B6E: 90                 nop
  10003B6F: 90                 nop
  10003B70: 83 EC 08           sub         esp,8
  10003B73: 53                 push        ebx
  10003B74: 55                 push        ebp
  10003B75: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  10003B79: 56                 push        esi
  10003B7A: 57                 push        edi
  10003B7B: 8B F9              mov         edi,ecx
  10003B7D: 85 ED              test        ebp,ebp
  10003B7F: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10003B87: 74 22              je          10003BAB
  10003B89: 8B CD              mov         ecx,ebp
  10003B8B: E8 70 45 00 00     call        10008100
  10003B90: 85 C0              test        eax,eax
  10003B92: 75 17              jne         10003BAB
  10003B94: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10003B98: 55                 push        ebp
  10003B99: 50                 push        eax
  10003B9A: 8B CF              mov         ecx,edi
  10003B9C: E8 2F FE FF FF     call        100039D0
  10003BA1: 5F                 pop         edi
  10003BA2: 5E                 pop         esi
  10003BA3: 5D                 pop         ebp
  10003BA4: 5B                 pop         ebx
  10003BA5: 83 C4 08           add         esp,8
  10003BA8: C2 08 00           ret         8
  10003BAB: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  10003BAF: 33 C0              xor         eax,eax
  10003BB1: C7 44 24 14 07 02  mov         dword ptr [esp+14h],80040207h
            04 80
  10003BB9: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10003BBD: 33 C9              xor         ecx,ecx
  10003BBF: 8A 4F 26           mov         cl,byte ptr [edi+26h]
  10003BC2: 3B C1              cmp         eax,ecx
  10003BC4: 75 0D              jne         10003BD3
  10003BC6: 8B 13              mov         edx,dword ptr [ebx]
  10003BC8: 8D 44 24 10        lea         eax,[esp+10h]
  10003BCC: 50                 push        eax
  10003BCD: 53                 push        ebx
  10003BCE: FF 52 30           call        dword ptr [edx+30h]
  10003BD1: EB 0F              jmp         10003BE2
  10003BD3: 8B 4F 0C           mov         ecx,dword ptr [edi+0Ch]
  10003BD6: 8D 47 0C           lea         eax,[edi+0Ch]
  10003BD9: 8D 54 24 10        lea         edx,[esp+10h]
  10003BDD: 52                 push        edx
  10003BDE: 50                 push        eax
  10003BDF: FF 51 30           call        dword ptr [ecx+30h]
  10003BE2: 85 C0              test        eax,eax
  10003BE4: 7C 3A              jl          10003C20
  10003BE6: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10003BEA: 8B CF              mov         ecx,edi
  10003BEC: 50                 push        eax
  10003BED: 55                 push        ebp
  10003BEE: 53                 push        ebx
  10003BEF: E8 9C FE FF FF     call        10003A90
  10003BF4: 8B F0              mov         esi,eax
  10003BF6: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10003BFA: 50                 push        eax
  10003BFB: 8B 08              mov         ecx,dword ptr [eax]
  10003BFD: FF 51 08           call        dword ptr [ecx+8]
  10003C00: 85 F6              test        esi,esi
  10003C02: 7D 38              jge         10003C3C
  10003C04: 81 FE 05 40 00 80  cmp         esi,80004005h
  10003C0A: 74 14              je          10003C20
  10003C0C: 81 FE 57 00 07 80  cmp         esi,80070057h
  10003C12: 74 0C              je          10003C20
  10003C14: 81 FE 2A 02 04 80  cmp         esi,8004022Ah
  10003C1A: 74 04              je          10003C20
  10003C1C: 89 74 24 14        mov         dword ptr [esp+14h],esi
  10003C20: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  10003C24: 40                 inc         eax
  10003C25: 83 F8 02           cmp         eax,2
  10003C28: 89 44 24 20        mov         dword ptr [esp+20h],eax
  10003C2C: 7C 8F              jl          10003BBD
  10003C2E: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10003C32: 5F                 pop         edi
  10003C33: 5E                 pop         esi
  10003C34: 5D                 pop         ebp
  10003C35: 5B                 pop         ebx
  10003C36: 83 C4 08           add         esp,8
  10003C39: C2 08 00           ret         8
  10003C3C: 5F                 pop         edi
  10003C3D: 5E                 pop         esi
  10003C3E: 5D                 pop         ebp
  10003C3F: 33 C0              xor         eax,eax
  10003C41: 5B                 pop         ebx
  10003C42: 83 C4 08           add         esp,8
  10003C45: C2 08 00           ret         8
  10003C48: 90                 nop
  10003C49: 90                 nop
  10003C4A: 90                 nop
  10003C4B: 90                 nop
  10003C4C: 90                 nop
  10003C4D: 90                 nop
  10003C4E: 90                 nop
  10003C4F: 90                 nop
  10003C50: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003C54: 83 C1 34           add         ecx,34h
  10003C57: 50                 push        eax
  10003C58: E8 33 42 00 00     call        10007E90
  10003C5D: 33 C9              xor         ecx,ecx
  10003C5F: 85 C0              test        eax,eax
  10003C61: 0F 9D C1           setge       cl
  10003C64: 49                 dec         ecx
  10003C65: 23 C1              and         eax,ecx
  10003C67: C2 04 00           ret         4
  10003C6A: 90                 nop
  10003C6B: 90                 nop
  10003C6C: 90                 nop
  10003C6D: 90                 nop
  10003C6E: 90                 nop
  10003C6F: 90                 nop
  10003C70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003C74: 56                 push        esi
  10003C75: 8B F1              mov         esi,ecx
  10003C77: 8D 54 24 08        lea         edx,[esp+8]
  10003C7B: 8B 08              mov         ecx,dword ptr [eax]
  10003C7D: 52                 push        edx
  10003C7E: 50                 push        eax
  10003C7F: FF 51 24           call        dword ptr [ecx+24h]
  10003C82: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10003C86: 8B 56 1C           mov         edx,dword ptr [esi+1Ch]
  10003C89: 33 C0              xor         eax,eax
  10003C8B: 3B CA              cmp         ecx,edx
  10003C8D: 0F 95 C0           setne       al
  10003C90: 48                 dec         eax
  10003C91: 5E                 pop         esi
  10003C92: 25 08 02 04 80     and         eax,80040208h
  10003C97: C2 04 00           ret         4
  10003C9A: 90                 nop
  10003C9B: 90                 nop
  10003C9C: 90                 nop
  10003C9D: 90                 nop
  10003C9E: 90                 nop
  10003C9F: 90                 nop
  10003CA0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003CA6: 6A FF              push        0FFFFFFFFh
  10003CA8: 68 48 BA 00 10     push        1000BA48h
  10003CAD: 50                 push        eax
  10003CAE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003CB5: 53                 push        ebx
  10003CB6: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10003CBA: 55                 push        ebp
  10003CBB: 56                 push        esi
  10003CBC: 57                 push        edi
  10003CBD: 85 DB              test        ebx,ebx
  10003CBF: 75 0A              jne         10003CCB
  10003CC1: B8 03 40 00 80     mov         eax,80004003h
  10003CC6: E9 1D 01 00 00     jmp         10003DE8
  10003CCB: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  10003CCF: 85 C0              test        eax,eax
  10003CD1: 75 0A              jne         10003CDD
  10003CD3: B8 03 40 00 80     mov         eax,80004003h
  10003CD8: E9 0B 01 00 00     jmp         10003DE8
  10003CDD: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10003CE1: 8B 77 14           mov         esi,dword ptr [edi+14h]
  10003CE4: 56                 push        esi
  10003CE5: 89 74 24 28        mov         dword ptr [esp+28h],esi
  10003CE9: 89 74 24 24        mov         dword ptr [esp+24h],esi
  10003CED: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10003CF3: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  10003CF6: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  10003CFE: 85 C0              test        eax,eax
  10003D00: 74 11              je          10003D13
  10003D02: 56                 push        esi
  10003D03: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003D09: B8 04 02 04 80     mov         eax,80040204h
  10003D0E: E9 D5 00 00 00     jmp         10003DE8
  10003D13: 8B 47 1C           mov         eax,dword ptr [edi+1Ch]
  10003D16: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  10003D19: 85 C9              test        ecx,ecx
  10003D1B: 74 18              je          10003D35
  10003D1D: 8A 47 19           mov         al,byte ptr [edi+19h]
  10003D20: 84 C0              test        al,al
  10003D22: 75 11              jne         10003D35
  10003D24: 56                 push        esi
  10003D25: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003D2B: B8 24 02 04 80     mov         eax,80040224h
  10003D30: E9 B3 00 00 00     jmp         10003DE8
  10003D35: 8B 57 F4           mov         edx,dword ptr [edi-0Ch]
  10003D38: 8D 77 F4           lea         esi,[edi-0Ch]
  10003D3B: 53                 push        ebx
  10003D3C: 8B CE              mov         ecx,esi
  10003D3E: FF 52 28           call        dword ptr [edx+28h]
  10003D41: 8B E8              mov         ebp,eax
  10003D43: 85 ED              test        ebp,ebp
  10003D45: 7D 11              jge         10003D58
  10003D47: 8B 06              mov         eax,dword ptr [esi]
  10003D49: 8B CE              mov         ecx,esi
  10003D4B: FF 50 2C           call        dword ptr [eax+2Ch]
  10003D4E: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10003D52: 51                 push        ecx
  10003D53: E9 88 00 00 00     jmp         10003DE0
  10003D58: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  10003D5C: 8B 16              mov         edx,dword ptr [esi]
  10003D5E: 50                 push        eax
  10003D5F: 8B CE              mov         ecx,esi
  10003D61: FF 52 20           call        dword ptr [edx+20h]
  10003D64: 8B E8              mov         ebp,eax
  10003D66: 85 ED              test        ebp,ebp
  10003D68: 74 22              je          10003D8C
  10003D6A: 8B 16              mov         edx,dword ptr [esi]
  10003D6C: 8B CE              mov         ecx,esi
  10003D6E: FF 52 2C           call        dword ptr [edx+2Ch]
  10003D71: 85 ED              test        ebp,ebp
  10003D73: 7D 10              jge         10003D85
  10003D75: 81 FD 05 40 00 80  cmp         ebp,80004005h
  10003D7B: 74 08              je          10003D85
  10003D7D: 81 FD 57 00 07 80  cmp         ebp,80070057h
  10003D83: 75 56              jne         10003DDB
  10003D85: BD 2A 02 04 80     mov         ebp,8004022Ah
  10003D8A: EB 4F              jmp         10003DDB
  10003D8C: 89 5F 0C           mov         dword ptr [edi+0Ch],ebx
  10003D8F: 8B 0B              mov         ecx,dword ptr [ebx]
  10003D91: 53                 push        ebx
  10003D92: FF 51 04           call        dword ptr [ecx+4]
  10003D95: 8B 16              mov         edx,dword ptr [esi]
  10003D97: 8B CE              mov         ecx,esi
  10003D99: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  10003D9D: 50                 push        eax
  10003D9E: FF 52 24           call        dword ptr [edx+24h]
  10003DA1: 8B E8              mov         ebp,eax
  10003DA3: 85 ED              test        ebp,ebp
  10003DA5: 7C 1D              jl          10003DC4
  10003DA7: 8B 16              mov         edx,dword ptr [esi]
  10003DA9: 53                 push        ebx
  10003DAA: 8B CE              mov         ecx,esi
  10003DAC: FF 52 30           call        dword ptr [edx+30h]
  10003DAF: 8B E8              mov         ebp,eax
  10003DB1: 85 ED              test        ebp,ebp
  10003DB3: 7C 0F              jl          10003DC4
  10003DB5: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10003DB9: 50                 push        eax
  10003DBA: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003DC0: 33 C0              xor         eax,eax
  10003DC2: EB 24              jmp         10003DE8
  10003DC4: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  10003DC7: 50                 push        eax
  10003DC8: 8B 08              mov         ecx,dword ptr [eax]
  10003DCA: FF 51 08           call        dword ptr [ecx+8]
  10003DCD: C7 47 0C 00 00 00  mov         dword ptr [edi+0Ch],0
            00
  10003DD4: 8B 16              mov         edx,dword ptr [esi]
  10003DD6: 8B CE              mov         ecx,esi
  10003DD8: FF 52 2C           call        dword ptr [edx+2Ch]
  10003DDB: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10003DDF: 50                 push        eax
  10003DE0: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003DE6: 8B C5              mov         eax,ebp
  10003DE8: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10003DEC: 5F                 pop         edi
  10003DED: 5E                 pop         esi
  10003DEE: 5D                 pop         ebp
  10003DEF: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003DF6: 5B                 pop         ebx
  10003DF7: 83 C4 0C           add         esp,0Ch
  10003DFA: C2 0C 00           ret         0Ch
  10003DFD: 90                 nop
  10003DFE: 90                 nop
  10003DFF: 90                 nop
  10003E00: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003E06: 6A FF              push        0FFFFFFFFh
  10003E08: 68 68 BA 00 10     push        1000BA68h
  10003E0D: 50                 push        eax
  10003E0E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003E15: 56                 push        esi
  10003E16: 57                 push        edi
  10003E17: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  10003E1B: 8B 77 14           mov         esi,dword ptr [edi+14h]
  10003E1E: 56                 push        esi
  10003E1F: 89 74 24 1C        mov         dword ptr [esp+1Ch],esi
  10003E23: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10003E29: 8B 47 1C           mov         eax,dword ptr [edi+1Ch]
  10003E2C: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10003E34: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  10003E37: 85 C9              test        ecx,ecx
  10003E39: 74 1F              je          10003E5A
  10003E3B: 56                 push        esi
  10003E3C: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003E42: B8 24 02 04 80     mov         eax,80040224h
  10003E47: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10003E4B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003E52: 5F                 pop         edi
  10003E53: 5E                 pop         esi
  10003E54: 83 C4 0C           add         esp,0Ch
  10003E57: C2 04 00           ret         4
  10003E5A: 83 C7 F4           add         edi,0FFFFFFF4h
  10003E5D: 57                 push        edi
  10003E5E: E8 2D 00 00 00     call        10003E90
  10003E63: 56                 push        esi
  10003E64: 8B F8              mov         edi,eax
  10003E66: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003E6C: 8B C7              mov         eax,edi
  10003E6E: 5F                 pop         edi
  10003E6F: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003E73: 5E                 pop         esi
  10003E74: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003E7B: 83 C4 0C           add         esp,0Ch
  10003E7E: C2 04 00           ret         4
  10003E81: 90                 nop
  10003E82: 90                 nop
  10003E83: 90                 nop
  10003E84: 90                 nop
  10003E85: 90                 nop
  10003E86: 90                 nop
  10003E87: 90                 nop
  10003E88: 90                 nop
  10003E89: 90                 nop
  10003E8A: 90                 nop
  10003E8B: 90                 nop
  10003E8C: 90                 nop
  10003E8D: 90                 nop
  10003E8E: 90                 nop
  10003E8F: 90                 nop
  10003E90: 56                 push        esi
  10003E91: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10003E95: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10003E98: 85 C0              test        eax,eax
  10003E9A: 74 21              je          10003EBD
  10003E9C: 8B 06              mov         eax,dword ptr [esi]
  10003E9E: 8B CE              mov         ecx,esi
  10003EA0: FF 50 2C           call        dword ptr [eax+2Ch]
  10003EA3: 85 C0              test        eax,eax
  10003EA5: 7C 1B              jl          10003EC2
  10003EA7: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10003EAA: 50                 push        eax
  10003EAB: 8B 08              mov         ecx,dword ptr [eax]
  10003EAD: FF 51 08           call        dword ptr [ecx+8]
  10003EB0: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  10003EB7: 33 C0              xor         eax,eax
  10003EB9: 5E                 pop         esi
  10003EBA: C2 04 00           ret         4
  10003EBD: B8 01 00 00 00     mov         eax,1
  10003EC2: 5E                 pop         esi
  10003EC3: C2 04 00           ret         4
  10003EC6: 90                 nop
  10003EC7: 90                 nop
  10003EC8: 90                 nop
  10003EC9: 90                 nop
  10003ECA: 90                 nop
  10003ECB: 90                 nop
  10003ECC: 90                 nop
  10003ECD: 90                 nop
  10003ECE: 90                 nop
  10003ECF: 90                 nop
  10003ED0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10003ED4: 85 C9              test        ecx,ecx
  10003ED6: 75 08              jne         10003EE0
  10003ED8: B8 03 40 00 80     mov         eax,80004003h
  10003EDD: C2 08 00           ret         8
  10003EE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10003EE4: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10003EE7: 85 C0              test        eax,eax
  10003EE9: 89 01              mov         dword ptr [ecx],eax
  10003EEB: 74 0B              je          10003EF8
  10003EED: 8B 08              mov         ecx,dword ptr [eax]
  10003EEF: 50                 push        eax
  10003EF0: FF 51 04           call        dword ptr [ecx+4]
  10003EF3: 33 C0              xor         eax,eax
  10003EF5: C2 08 00           ret         8
  10003EF8: B8 09 02 04 80     mov         eax,80040209h
  10003EFD: C2 08 00           ret         8
  10003F00: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10003F06: 6A FF              push        0FFFFFFFFh
  10003F08: 68 88 BA 00 10     push        1000BA88h
  10003F0D: 50                 push        eax
  10003F0E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10003F15: 53                 push        ebx
  10003F16: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10003F1A: 56                 push        esi
  10003F1B: 85 DB              test        ebx,ebx
  10003F1D: 57                 push        edi
  10003F1E: 75 19              jne         10003F39
  10003F20: B8 03 40 00 80     mov         eax,80004003h
  10003F25: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003F29: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003F30: 5F                 pop         edi
  10003F31: 5E                 pop         esi
  10003F32: 5B                 pop         ebx
  10003F33: 83 C4 0C           add         esp,0Ch
  10003F36: C2 08 00           ret         8
  10003F39: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10003F3D: 8B 77 14           mov         esi,dword ptr [edi+14h]
  10003F40: 56                 push        esi
  10003F41: 89 74 24 24        mov         dword ptr [esp+24h],esi
  10003F45: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10003F4B: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  10003F4E: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10003F56: 85 C0              test        eax,eax
  10003F58: 74 27              je          10003F81
  10003F5A: 83 C7 28           add         edi,28h
  10003F5D: 57                 push        edi
  10003F5E: 53                 push        ebx
  10003F5F: E8 0C 43 00 00     call        10008270
  10003F64: 56                 push        esi
  10003F65: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003F6B: 33 C0              xor         eax,eax
  10003F6D: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10003F71: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003F78: 5F                 pop         edi
  10003F79: 5E                 pop         esi
  10003F7A: 5B                 pop         ebx
  10003F7B: 83 C4 0C           add         esp,0Ch
  10003F7E: C2 08 00           ret         8
  10003F81: 8B CB              mov         ecx,ebx
  10003F83: E8 58 41 00 00     call        100080E0
  10003F88: 56                 push        esi
  10003F89: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10003F8F: 5F                 pop         edi
  10003F90: 5E                 pop         esi
  10003F91: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10003F95: B8 09 02 04 80     mov         eax,80040209h
  10003F9A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10003FA1: 5B                 pop         ebx
  10003FA2: 83 C4 0C           add         esp,0Ch
  10003FA5: C2 08 00           ret         8
  10003FA8: 90                 nop
  10003FA9: 90                 nop
  10003FAA: 90                 nop
  10003FAB: 90                 nop
  10003FAC: 90                 nop
  10003FAD: 90                 nop
  10003FAE: 90                 nop
  10003FAF: 90                 nop
  10003FB0: 57                 push        edi
  10003FB1: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10003FB5: 85 FF              test        edi,edi
  10003FB7: 75 09              jne         10003FC2
  10003FB9: B8 03 40 00 80     mov         eax,80004003h
  10003FBE: 5F                 pop         edi
  10003FBF: C2 08 00           ret         8
  10003FC2: 56                 push        esi
  10003FC3: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10003FC7: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  10003FCA: 85 C0              test        eax,eax
  10003FCC: 74 05              je          10003FD3
  10003FCE: 83 C0 0C           add         eax,0Ch
  10003FD1: EB 02              jmp         10003FD5
  10003FD3: 33 C0              xor         eax,eax
  10003FD5: 89 07              mov         dword ptr [edi],eax
  10003FD7: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  10003FDA: 85 C0              test        eax,eax
  10003FDC: 74 0A              je          10003FE8
  10003FDE: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  10003FE1: 83 C0 0C           add         eax,0Ch
  10003FE4: 50                 push        eax
  10003FE5: FF 51 04           call        dword ptr [ecx+4]
  10003FE8: 8B 46 08           mov         eax,dword ptr [esi+8]
  10003FEB: 85 C0              test        eax,eax
  10003FED: 74 1C              je          1000400B
  10003FEF: 68 80 00 00 00     push        80h
  10003FF4: 8D 57 08           lea         edx,[edi+8]
  10003FF7: 50                 push        eax
  10003FF8: 52                 push        edx
  10003FF9: E8 42 56 00 00     call        10009640
  10003FFE: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10004001: 5E                 pop         esi
  10004002: 89 47 04           mov         dword ptr [edi+4],eax
  10004005: 33 C0              xor         eax,eax
  10004007: 5F                 pop         edi
  10004008: C2 08 00           ret         8
  1000400B: 66 C7 47 08 00 00  mov         word ptr [edi+8],0
  10004011: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10004014: 89 47 04           mov         dword ptr [edi+4],eax
  10004017: 5E                 pop         esi
  10004018: 33 C0              xor         eax,eax
  1000401A: 5F                 pop         edi
  1000401B: C2 08 00           ret         8
  1000401E: 90                 nop
  1000401F: 90                 nop
  10004020: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004024: 85 C0              test        eax,eax
  10004026: 75 08              jne         10004030
  10004028: B8 03 40 00 80     mov         eax,80004003h
  1000402D: C2 08 00           ret         8
  10004030: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10004034: 8B 51 10           mov         edx,dword ptr [ecx+10h]
  10004037: 89 10              mov         dword ptr [eax],edx
  10004039: 33 C0              xor         eax,eax
  1000403B: C2 08 00           ret         8
  1000403E: 90                 nop
  1000403F: 90                 nop
  10004040: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004044: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10004048: 51                 push        ecx
  10004049: 8B 40 08           mov         eax,dword ptr [eax+8]
  1000404C: 50                 push        eax
  1000404D: E8 0E 5E 00 00     call        10009E60
  10004052: C2 08 00           ret         8
  10004055: 90                 nop
  10004056: 90                 nop
  10004057: 90                 nop
  10004058: 90                 nop
  10004059: 90                 nop
  1000405A: 90                 nop
  1000405B: 90                 nop
  1000405C: 90                 nop
  1000405D: 90                 nop
  1000405E: 90                 nop
  1000405F: 90                 nop
  10004060: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004064: 85 C0              test        eax,eax
  10004066: 75 08              jne         10004070
  10004068: B8 03 40 00 80     mov         eax,80004003h
  1000406D: C2 08 00           ret         8
  10004070: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10004074: 50                 push        eax
  10004075: 83 C1 F4           add         ecx,0FFFFFFF4h
  10004078: 8B 11              mov         edx,dword ptr [ecx]
  1000407A: FF 52 20           call        dword ptr [edx+20h]
  1000407D: 85 C0              test        eax,eax
  1000407F: 7D 05              jge         10004086
  10004081: B8 01 00 00 00     mov         eax,1
  10004086: C2 08 00           ret         8
  10004089: 90                 nop
  1000408A: 90                 nop
  1000408B: 90                 nop
  1000408C: 90                 nop
  1000408D: 90                 nop
  1000408E: 90                 nop
  1000408F: 90                 nop
  10004090: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10004096: 6A FF              push        0FFFFFFFFh
  10004098: 68 AB BA 00 10     push        1000BAABh
  1000409D: 50                 push        eax
  1000409E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100040A5: 56                 push        esi
  100040A6: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  100040AA: 85 F6              test        esi,esi
  100040AC: 75 17              jne         100040C5
  100040AE: B8 03 40 00 80     mov         eax,80004003h
  100040B3: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100040B7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100040BE: 5E                 pop         esi
  100040BF: 83 C4 0C           add         esp,0Ch
  100040C2: C2 08 00           ret         8
  100040C5: 6A 14              push        14h
  100040C7: E8 2A 73 00 00     call        1000B3F6
  100040CC: 83 C4 04           add         esp,4
  100040CF: 89 44 24 18        mov         dword ptr [esp+18h],eax
  100040D3: 85 C0              test        eax,eax
  100040D5: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  100040DD: 74 13              je          100040F2
  100040DF: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100040E3: 6A 00              push        0
  100040E5: 83 C1 F4           add         ecx,0FFFFFFF4h
  100040E8: 51                 push        ecx
  100040E9: 8B C8              mov         ecx,eax
  100040EB: E8 30 F1 FF FF     call        10003220
  100040F0: EB 02              jmp         100040F4
  100040F2: 33 C0              xor         eax,eax
  100040F4: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100040F8: 89 06              mov         dword ptr [esi],eax
  100040FA: F7 D8              neg         eax
  100040FC: 1B C0              sbb         eax,eax
  100040FE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10004105: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  1000410A: 5E                 pop         esi
  1000410B: 05 0E 00 07 80     add         eax,8007000Eh
  10004110: 83 C4 0C           add         esp,0Ch
  10004113: C2 08 00           ret         8
  10004116: 90                 nop
  10004117: 90                 nop
  10004118: 90                 nop
  10004119: 90                 nop
  1000411A: 90                 nop
  1000411B: 90                 nop
  1000411C: 90                 nop
  1000411D: 90                 nop
  1000411E: 90                 nop
  1000411F: 90                 nop
  10004120: B8 FF FF 00 80     mov         eax,8000FFFFh
  10004125: C2 08 00           ret         8
  10004128: 90                 nop
  10004129: 90                 nop
  1000412A: 90                 nop
  1000412B: 90                 nop
  1000412C: 90                 nop
  1000412D: 90                 nop
  1000412E: 90                 nop
  1000412F: 90                 nop
  10004130: 8B 41 30           mov         eax,dword ptr [ecx+30h]
  10004133: C3                 ret
  10004134: 90                 nop
  10004135: 90                 nop
  10004136: 90                 nop
  10004137: 90                 nop
  10004138: 90                 nop
  10004139: 90                 nop
  1000413A: 90                 nop
  1000413B: 90                 nop
  1000413C: 90                 nop
  1000413D: 90                 nop
  1000413E: 90                 nop
  1000413F: 90                 nop
  10004140: 83 C1 30           add         ecx,30h
  10004143: 51                 push        ecx
  10004144: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  1000414A: C3                 ret
  1000414B: 90                 nop
  1000414C: 90                 nop
  1000414D: 90                 nop
  1000414E: 90                 nop
  1000414F: 90                 nop
  10004150: C6 41 24 00        mov         byte ptr [ecx+24h],0
  10004154: 33 C0              xor         eax,eax
  10004156: C3                 ret
  10004157: 90                 nop
  10004158: 90                 nop
  10004159: 90                 nop
  1000415A: 90                 nop
  1000415B: 90                 nop
  1000415C: 90                 nop
  1000415D: 90                 nop
  1000415E: 90                 nop
  1000415F: 90                 nop
  10004160: 33 C0              xor         eax,eax
  10004162: C2 04 00           ret         4
  10004165: 90                 nop
  10004166: 90                 nop
  10004167: 90                 nop
  10004168: 90                 nop
  10004169: 90                 nop
  1000416A: 90                 nop
  1000416B: 90                 nop
  1000416C: 90                 nop
  1000416D: 90                 nop
  1000416E: 90                 nop
  1000416F: 90                 nop
  10004170: 56                 push        esi
  10004171: 57                 push        edi
  10004172: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10004176: 8B 77 10           mov         esi,dword ptr [edi+10h]
  10004179: 56                 push        esi
  1000417A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10004180: 56                 push        esi
  10004181: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004185: 89 47 1C           mov         dword ptr [edi+1Ch],eax
  10004188: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000418E: 5F                 pop         edi
  1000418F: 33 C0              xor         eax,eax
  10004191: 5E                 pop         esi
  10004192: C2 08 00           ret         8
  10004195: 90                 nop
  10004196: 90                 nop
  10004197: 90                 nop
  10004198: 90                 nop
  10004199: 90                 nop
  1000419A: 90                 nop
  1000419B: 90                 nop
  1000419C: 90                 nop
  1000419D: 90                 nop
  1000419E: 90                 nop
  1000419F: 90                 nop
  100041A0: B8 01 40 00 80     mov         eax,80004001h
  100041A5: C2 20 00           ret         20h
  100041A8: 90                 nop
  100041A9: 90                 nop
  100041AA: 90                 nop
  100041AB: 90                 nop
  100041AC: 90                 nop
  100041AD: 90                 nop
  100041AE: 90                 nop
  100041AF: 90                 nop
  100041B0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100041B4: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100041B8: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  100041BC: 89 48 74           mov         dword ptr [eax+74h],ecx
  100041BF: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100041C3: 89 50 78           mov         dword ptr [eax+78h],edx
  100041C6: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  100041CA: 89 48 7C           mov         dword ptr [eax+7Ch],ecx
  100041CD: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  100041D1: 89 90 80 00 00 00  mov         dword ptr [eax+00000080h],edx
  100041D7: 8B 54 24 1C        mov         edx,dword ptr [esp+1Ch]
  100041DB: 89 88 84 00 00 00  mov         dword ptr [eax+00000084h],ecx
  100041E1: 89 90 88 00 00 00  mov         dword ptr [eax+00000088h],edx
  100041E7: 33 C0              xor         eax,eax
  100041E9: C2 1C 00           ret         1Ch
  100041EC: 90                 nop
  100041ED: 90                 nop
  100041EE: 90                 nop
  100041EF: 90                 nop
  100041F0: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100041F4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  100041F8: 56                 push        esi
  100041F9: 8B F1              mov         esi,ecx
  100041FB: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100041FF: 6A 01              push        1
  10004201: 50                 push        eax
  10004202: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004206: 51                 push        ecx
  10004207: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000420B: 52                 push        edx
  1000420C: 50                 push        eax
  1000420D: 51                 push        ecx
  1000420E: 8B CE              mov         ecx,esi
  10004210: E8 7B F4 FF FF     call        10003690
  10004215: 33 C0              xor         eax,eax
  10004217: 89 86 98 00 00 00  mov         dword ptr [esi+00000098h],eax
  1000421D: 89 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],eax
  10004223: 8B C6              mov         eax,esi
  10004225: 5E                 pop         esi
  10004226: C2 14 00           ret         14h
  10004229: 90                 nop
  1000422A: 90                 nop
  1000422B: 90                 nop
  1000422C: 90                 nop
  1000422D: 90                 nop
  1000422E: 90                 nop
  1000422F: 90                 nop
  10004230: 8B 01              mov         eax,dword ptr [ecx]
  10004232: 8D 91 98 00 00 00  lea         edx,[ecx+00000098h]
  10004238: 52                 push        edx
  10004239: 8B 91 9C 00 00 00  mov         edx,dword ptr [ecx+0000009Ch]
  1000423F: 52                 push        edx
  10004240: FF 50 38           call        dword ptr [eax+38h]
  10004243: C2 04 00           ret         4
  10004246: 90                 nop
  10004247: 90                 nop
  10004248: 90                 nop
  10004249: 90                 nop
  1000424A: 90                 nop
  1000424B: 90                 nop
  1000424C: 90                 nop
  1000424D: 90                 nop
  1000424E: 90                 nop
  1000424F: 90                 nop
  10004250: 56                 push        esi
  10004251: 57                 push        edi
  10004252: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10004256: 8B F1              mov         esi,ecx
  10004258: 57                 push        edi
  10004259: E8 12 FA FF FF     call        10003C70
  1000425E: 85 C0              test        eax,eax
  10004260: 7C 1B              jl          1000427D
  10004262: 8B 07              mov         eax,dword ptr [edi]
  10004264: 81 C6 9C 00 00 00  add         esi,9Ch
  1000426A: 56                 push        esi
  1000426B: 68 18 DC 00 10     push        1000DC18h
  10004270: 57                 push        edi
  10004271: FF 10              call        dword ptr [eax]
  10004273: 33 C9              xor         ecx,ecx
  10004275: 85 C0              test        eax,eax
  10004277: 0F 9D C1           setge       cl
  1000427A: 49                 dec         ecx
  1000427B: 23 C1              and         eax,ecx
  1000427D: 5F                 pop         edi
  1000427E: 5E                 pop         esi
  1000427F: C2 04 00           ret         4
  10004282: 90                 nop
  10004283: 90                 nop
  10004284: 90                 nop
  10004285: 90                 nop
  10004286: 90                 nop
  10004287: 90                 nop
  10004288: 90                 nop
  10004289: 90                 nop
  1000428A: 90                 nop
  1000428B: 90                 nop
  1000428C: 90                 nop
  1000428D: 90                 nop
  1000428E: 90                 nop
  1000428F: 90                 nop
  10004290: 56                 push        esi
  10004291: 8B F1              mov         esi,ecx
  10004293: 8B 86 98 00 00 00  mov         eax,dword ptr [esi+00000098h]
  10004299: 85 C0              test        eax,eax
  1000429B: 74 20              je          100042BD
  1000429D: 8B 08              mov         ecx,dword ptr [eax]
  1000429F: 50                 push        eax
  100042A0: FF 51 18           call        dword ptr [ecx+18h]
  100042A3: 85 C0              test        eax,eax
  100042A5: 7C 32              jl          100042D9
  100042A7: 8B 86 98 00 00 00  mov         eax,dword ptr [esi+00000098h]
  100042AD: 50                 push        eax
  100042AE: 8B 10              mov         edx,dword ptr [eax]
  100042B0: FF 52 08           call        dword ptr [edx+8]
  100042B3: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],0
            00 00 00 00
  100042BD: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  100042C3: 85 C0              test        eax,eax
  100042C5: 74 10              je          100042D7
  100042C7: 8B 08              mov         ecx,dword ptr [eax]
  100042C9: 50                 push        eax
  100042CA: FF 51 08           call        dword ptr [ecx+8]
  100042CD: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  100042D7: 33 C0              xor         eax,eax
  100042D9: 5E                 pop         esi
  100042DA: C3                 ret
  100042DB: 90                 nop
  100042DC: 90                 nop
  100042DD: 90                 nop
  100042DE: 90                 nop
  100042DF: 90                 nop
  100042E0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100042E4: 50                 push        eax
  100042E5: E8 C6 DB FF FF     call        10001EB0
  100042EA: C2 04 00           ret         4
  100042ED: 90                 nop
  100042EE: 90                 nop
  100042EF: 90                 nop
  100042F0: 83 EC 10           sub         esp,10h
  100042F3: 53                 push        ebx
  100042F4: 55                 push        ebp
  100042F5: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  100042F9: 33 C0              xor         eax,eax
  100042FB: 56                 push        esi
  100042FC: 8B 74 24 24        mov         esi,dword ptr [esp+24h]
  10004300: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  10004304: 8B D9              mov         ebx,ecx
  10004306: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1000430A: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1000430E: 57                 push        edi
  1000430F: C7 06 00 00 00 00  mov         dword ptr [esi],0
  10004315: 8B 4D 00           mov         ecx,dword ptr [ebp]
  10004318: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1000431C: 52                 push        edx
  1000431D: 55                 push        ebp
  1000431E: 89 44 24 24        mov         dword ptr [esp+24h],eax
  10004322: FF 51 14           call        dword ptr [ecx+14h]
  10004325: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10004329: 85 C0              test        eax,eax
  1000432B: 75 08              jne         10004335
  1000432D: C7 44 24 18 01 00  mov         dword ptr [esp+18h],1
            00 00
  10004335: 8B 45 00           mov         eax,dword ptr [ebp]
  10004338: 56                 push        esi
  10004339: 55                 push        ebp
  1000433A: FF 50 0C           call        dword ptr [eax+0Ch]
  1000433D: 85 C0              test        eax,eax
  1000433F: 7C 2F              jl          10004370
  10004341: 8B 0E              mov         ecx,dword ptr [esi]
  10004343: 8B 13              mov         edx,dword ptr [ebx]
  10004345: 8D 44 24 10        lea         eax,[esp+10h]
  10004349: 50                 push        eax
  1000434A: 51                 push        ecx
  1000434B: 8B CB              mov         ecx,ebx
  1000434D: FF 52 3C           call        dword ptr [edx+3Ch]
  10004350: 85 C0              test        eax,eax
  10004352: 7C 1C              jl          10004370
  10004354: 8B 06              mov         eax,dword ptr [esi]
  10004356: 8B 55 00           mov         edx,dword ptr [ebp]
  10004359: 6A 00              push        0
  1000435B: 50                 push        eax
  1000435C: 55                 push        ebp
  1000435D: FF 52 10           call        dword ptr [edx+10h]
  10004360: 85 C0              test        eax,eax
  10004362: 7C 0C              jl          10004370
  10004364: 5F                 pop         edi
  10004365: 5E                 pop         esi
  10004366: 5D                 pop         ebp
  10004367: 33 C0              xor         eax,eax
  10004369: 5B                 pop         ebx
  1000436A: 83 C4 10           add         esp,10h
  1000436D: C2 08 00           ret         8
  10004370: 8B 06              mov         eax,dword ptr [esi]
  10004372: 85 C0              test        eax,eax
  10004374: 74 0C              je          10004382
  10004376: 8B 08              mov         ecx,dword ptr [eax]
  10004378: 50                 push        eax
  10004379: FF 51 08           call        dword ptr [ecx+8]
  1000437C: C7 06 00 00 00 00  mov         dword ptr [esi],0
  10004382: 8B 13              mov         edx,dword ptr [ebx]
  10004384: 56                 push        esi
  10004385: 8B CB              mov         ecx,ebx
  10004387: FF 52 48           call        dword ptr [edx+48h]
  1000438A: 8B F8              mov         edi,eax
  1000438C: 85 FF              test        edi,edi
  1000438E: 7C 33              jl          100043C3
  10004390: 8B 16              mov         edx,dword ptr [esi]
  10004392: 8B 03              mov         eax,dword ptr [ebx]
  10004394: 8D 4C 24 10        lea         ecx,[esp+10h]
  10004398: 51                 push        ecx
  10004399: 52                 push        edx
  1000439A: 8B CB              mov         ecx,ebx
  1000439C: FF 50 3C           call        dword ptr [eax+3Ch]
  1000439F: 8B F8              mov         edi,eax
  100043A1: 85 FF              test        edi,edi
  100043A3: 7C 1E              jl          100043C3
  100043A5: 8B 0E              mov         ecx,dword ptr [esi]
  100043A7: 8B 45 00           mov         eax,dword ptr [ebp]
  100043AA: 6A 00              push        0
  100043AC: 51                 push        ecx
  100043AD: 55                 push        ebp
  100043AE: FF 50 10           call        dword ptr [eax+10h]
  100043B1: 8B F8              mov         edi,eax
  100043B3: 85 FF              test        edi,edi
  100043B5: 7C 0C              jl          100043C3
  100043B7: 5F                 pop         edi
  100043B8: 5E                 pop         esi
  100043B9: 5D                 pop         ebp
  100043BA: 33 C0              xor         eax,eax
  100043BC: 5B                 pop         ebx
  100043BD: 83 C4 10           add         esp,10h
  100043C0: C2 08 00           ret         8
  100043C3: 8B 06              mov         eax,dword ptr [esi]
  100043C5: 85 C0              test        eax,eax
  100043C7: 74 0C              je          100043D5
  100043C9: 8B 10              mov         edx,dword ptr [eax]
  100043CB: 50                 push        eax
  100043CC: FF 52 08           call        dword ptr [edx+8]
  100043CF: C7 06 00 00 00 00  mov         dword ptr [esi],0
  100043D5: 8B C7              mov         eax,edi
  100043D7: 5F                 pop         edi
  100043D8: 5E                 pop         esi
  100043D9: 5D                 pop         ebp
  100043DA: 5B                 pop         ebx
  100043DB: 83 C4 10           add         esp,10h
  100043DE: C2 08 00           ret         8
  100043E1: 90                 nop
  100043E2: 90                 nop
  100043E3: 90                 nop
  100043E4: 90                 nop
  100043E5: 90                 nop
  100043E6: 90                 nop
  100043E7: 90                 nop
  100043E8: 90                 nop
  100043E9: 90                 nop
  100043EA: 90                 nop
  100043EB: 90                 nop
  100043EC: 90                 nop
  100043ED: 90                 nop
  100043EE: 90                 nop
  100043EF: 90                 nop
  100043F0: 8B 81 98 00 00 00  mov         eax,dword ptr [ecx+00000098h]
  100043F6: 85 C0              test        eax,eax
  100043F8: 74 1D              je          10004417
  100043FA: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  100043FE: 8B 08              mov         ecx,dword ptr [eax]
  10004400: 52                 push        edx
  10004401: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10004405: 52                 push        edx
  10004406: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000440A: 52                 push        edx
  1000440B: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000440F: 52                 push        edx
  10004410: 50                 push        eax
  10004411: FF 51 1C           call        dword ptr [ecx+1Ch]
  10004414: C2 10 00           ret         10h
  10004417: B8 02 40 00 80     mov         eax,80004002h
  1000441C: C2 10 00           ret         10h
  1000441F: 90                 nop
  10004420: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  10004426: 85 C0              test        eax,eax
  10004428: 75 08              jne         10004432
  1000442A: B8 09 02 04 80     mov         eax,80040209h
  1000442F: C2 04 00           ret         4
  10004432: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10004436: 8B 08              mov         ecx,dword ptr [eax]
  10004438: 52                 push        edx
  10004439: 50                 push        eax
  1000443A: FF 51 18           call        dword ptr [ecx+18h]
  1000443D: C2 04 00           ret         4
  10004440: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  10004443: 85 C0              test        eax,eax
  10004445: 75 06              jne         1000444D
  10004447: B8 09 02 04 80     mov         eax,80040209h
  1000444C: C3                 ret
  1000444D: 8B 08              mov         ecx,dword ptr [eax]
  1000444F: 50                 push        eax
  10004450: FF 51 38           call        dword ptr [ecx+38h]
  10004453: C3                 ret
  10004454: 90                 nop
  10004455: 90                 nop
  10004456: 90                 nop
  10004457: 90                 nop
  10004458: 90                 nop
  10004459: 90                 nop
  1000445A: 90                 nop
  1000445B: 90                 nop
  1000445C: 90                 nop
  1000445D: 90                 nop
  1000445E: 90                 nop
  1000445F: 90                 nop
  10004460: 8B 81 98 00 00 00  mov         eax,dword ptr [ecx+00000098h]
  10004466: 85 C0              test        eax,eax
  10004468: 75 06              jne         10004470
  1000446A: B8 0A 02 04 80     mov         eax,8004020Ah
  1000446F: C3                 ret
  10004470: 8B 08              mov         ecx,dword ptr [eax]
  10004472: 50                 push        eax
  10004473: FF 51 14           call        dword ptr [ecx+14h]
  10004476: C3                 ret
  10004477: 90                 nop
  10004478: 90                 nop
  10004479: 90                 nop
  1000447A: 90                 nop
  1000447B: 90                 nop
  1000447C: 90                 nop
  1000447D: 90                 nop
  1000447E: 90                 nop
  1000447F: 90                 nop
  10004480: C6 41 24 00        mov         byte ptr [ecx+24h],0
  10004484: 8B 89 98 00 00 00  mov         ecx,dword ptr [ecx+00000098h]
  1000448A: 85 C9              test        ecx,ecx
  1000448C: 75 06              jne         10004494
  1000448E: B8 0A 02 04 80     mov         eax,8004020Ah
  10004493: C3                 ret
  10004494: 8B 01              mov         eax,dword ptr [ecx]
  10004496: 51                 push        ecx
  10004497: FF 50 18           call        dword ptr [eax+18h]
  1000449A: C3                 ret
  1000449B: 90                 nop
  1000449C: 90                 nop
  1000449D: 90                 nop
  1000449E: 90                 nop
  1000449F: 90                 nop
  100044A0: B8 FF FF 00 80     mov         eax,8000FFFFh
  100044A5: C2 04 00           ret         4
  100044A8: 90                 nop
  100044A9: 90                 nop
  100044AA: 90                 nop
  100044AB: 90                 nop
  100044AC: 90                 nop
  100044AD: 90                 nop
  100044AE: 90                 nop
  100044AF: 90                 nop
  100044B0: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  100044B3: 85 C0              test        eax,eax
  100044B5: 75 06              jne         100044BD
  100044B7: B8 09 02 04 80     mov         eax,80040209h
  100044BC: C3                 ret
  100044BD: 8B 08              mov         ecx,dword ptr [eax]
  100044BF: 50                 push        eax
  100044C0: FF 51 3C           call        dword ptr [ecx+3Ch]
  100044C3: C3                 ret
  100044C4: 90                 nop
  100044C5: 90                 nop
  100044C6: 90                 nop
  100044C7: 90                 nop
  100044C8: 90                 nop
  100044C9: 90                 nop
  100044CA: 90                 nop
  100044CB: 90                 nop
  100044CC: 90                 nop
  100044CD: 90                 nop
  100044CE: 90                 nop
  100044CF: 90                 nop
  100044D0: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  100044D3: 85 C0              test        eax,eax
  100044D5: 75 06              jne         100044DD
  100044D7: B8 09 02 04 80     mov         eax,80040209h
  100044DC: C3                 ret
  100044DD: 8B 08              mov         ecx,dword ptr [eax]
  100044DF: 50                 push        eax
  100044E0: FF 51 40           call        dword ptr [ecx+40h]
  100044E3: C3                 ret
  100044E4: 90                 nop
  100044E5: 90                 nop
  100044E6: 90                 nop
  100044E7: 90                 nop
  100044E8: 90                 nop
  100044E9: 90                 nop
  100044EA: 90                 nop
  100044EB: 90                 nop
  100044EC: 90                 nop
  100044ED: 90                 nop
  100044EE: 90                 nop
  100044EF: 90                 nop
  100044F0: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  100044F3: 85 C0              test        eax,eax
  100044F5: 75 08              jne         100044FF
  100044F7: B8 09 02 04 80     mov         eax,80040209h
  100044FC: C2 18 00           ret         18h
  100044FF: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10004503: 8B 08              mov         ecx,dword ptr [eax]
  10004505: 52                 push        edx
  10004506: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000450A: 52                 push        edx
  1000450B: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000450F: 52                 push        edx
  10004510: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10004514: 52                 push        edx
  10004515: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10004519: 52                 push        edx
  1000451A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000451E: 52                 push        edx
  1000451F: 50                 push        eax
  10004520: FF 51 44           call        dword ptr [ecx+44h]
  10004523: C2 18 00           ret         18h
  10004526: 90                 nop
  10004527: 90                 nop
  10004528: 90                 nop
  10004529: 90                 nop
  1000452A: 90                 nop
  1000452B: 90                 nop
  1000452C: 90                 nop
  1000452D: 90                 nop
  1000452E: 90                 nop
  1000452F: 90                 nop
  10004530: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10004534: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10004538: 56                 push        esi
  10004539: 8B F1              mov         esi,ecx
  1000453B: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000453F: 57                 push        edi
  10004540: 6A 00              push        0
  10004542: 50                 push        eax
  10004543: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10004547: 51                 push        ecx
  10004548: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  1000454C: 52                 push        edx
  1000454D: 50                 push        eax
  1000454E: 51                 push        ecx
  1000454F: 8B CE              mov         ecx,esi
  10004551: E8 3A F1 FF FF     call        10003690
  10004556: B9 0C 00 00 00     mov         ecx,0Ch
  1000455B: 33 C0              xor         eax,eax
  1000455D: 8D BE A8 00 00 00  lea         edi,[esi+000000A8h]
  10004563: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  1000456D: C6 86 A0 00 00 00  mov         byte ptr [esi+000000A0h],0
            00
  10004574: C6 86 A1 00 00 00  mov         byte ptr [esi+000000A1h],0
            00
  1000457B: F3 AB              rep stos    dword ptr es:[edi]
  1000457D: 8B C6              mov         eax,esi
  1000457F: 5F                 pop         edi
  10004580: 5E                 pop         esi
  10004581: C2 14 00           ret         14h
  10004584: 90                 nop
  10004585: 90                 nop
  10004586: 90                 nop
  10004587: 90                 nop
  10004588: 90                 nop
  10004589: 90                 nop
  1000458A: 90                 nop
  1000458B: 90                 nop
  1000458C: 90                 nop
  1000458D: 90                 nop
  1000458E: 90                 nop
  1000458F: 90                 nop
  10004590: 6A FF              push        0FFFFFFFFh
  10004592: 68 C8 BA 00 10     push        1000BAC8h
  10004597: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000459D: 50                 push        eax
  1000459E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100045A5: 51                 push        ecx
  100045A6: 56                 push        esi
  100045A7: 8B F1              mov         esi,ecx
  100045A9: 89 74 24 04        mov         dword ptr [esp+4],esi
  100045AD: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  100045B3: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  100045BB: 85 C0              test        eax,eax
  100045BD: 74 10              je          100045CF
  100045BF: 8B 08              mov         ecx,dword ptr [eax]
  100045C1: 50                 push        eax
  100045C2: FF 51 08           call        dword ptr [ecx+8]
  100045C5: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  100045CF: 8B CE              mov         ecx,esi
  100045D1: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  100045D9: E8 A2 F1 FF FF     call        10003780
  100045DE: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100045E2: 5E                 pop         esi
  100045E3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100045EA: 83 C4 10           add         esp,10h
  100045ED: C3                 ret
  100045EE: 90                 nop
  100045EF: 90                 nop
  100045F0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100045F4: 56                 push        esi
  100045F5: 57                 push        edi
  100045F6: B9 04 00 00 00     mov         ecx,4
  100045FB: BF 18 DC 00 10     mov         edi,1000DC18h
  10004600: 8B F0              mov         esi,eax
  10004602: 33 D2              xor         edx,edx
  10004604: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10004606: 5F                 pop         edi
  10004607: 5E                 pop         esi
  10004608: 75 2B              jne         10004635
  1000460A: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000460E: 85 C0              test        eax,eax
  10004610: 74 13              je          10004625
  10004612: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10004616: 05 98 00 00 00     add         eax,98h
  1000461B: 51                 push        ecx
  1000461C: 50                 push        eax
  1000461D: E8 8E 36 00 00     call        10007CB0
  10004622: C2 0C 00           ret         0Ch
  10004625: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10004629: 33 C0              xor         eax,eax
  1000462B: 51                 push        ecx
  1000462C: 50                 push        eax
  1000462D: E8 7E 36 00 00     call        10007CB0
  10004632: C2 0C 00           ret         0Ch
  10004635: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10004639: 52                 push        edx
  1000463A: 50                 push        eax
  1000463B: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000463F: 50                 push        eax
  10004640: E8 AB F1 FF FF     call        100037F0
  10004645: C2 0C 00           ret         0Ch
  10004648: 90                 nop
  10004649: 90                 nop
  1000464A: 90                 nop
  1000464B: 90                 nop
  1000464C: 90                 nop
  1000464D: 90                 nop
  1000464E: 90                 nop
  1000464F: 90                 nop
  10004650: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10004656: 6A FF              push        0FFFFFFFFh
  10004658: 68 E8 BA 00 10     push        1000BAE8h
  1000465D: 50                 push        eax
  1000465E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10004665: 53                 push        ebx
  10004666: 55                 push        ebp
  10004667: 8B 6C 24 1C        mov         ebp,dword ptr [esp+1Ch]
  1000466B: 56                 push        esi
  1000466C: 57                 push        edi
  1000466D: 85 ED              test        ebp,ebp
  1000466F: 75 07              jne         10004678
  10004671: B8 03 40 00 80     mov         eax,80004003h
  10004676: EB 51              jmp         100046C9
  10004678: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  1000467C: 8B 7E 88           mov         edi,dword ptr [esi-78h]
  1000467F: 57                 push        edi
  10004680: 89 7C 24 28        mov         dword ptr [esp+28h],edi
  10004684: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000468A: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000468D: 83 C6 04           add         esi,4
  10004690: 85 C0              test        eax,eax
  10004692: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  1000469A: 75 17              jne         100046B3
  1000469C: 56                 push        esi
  1000469D: E8 0E D8 FF FF     call        10001EB0
  100046A2: 8B D8              mov         ebx,eax
  100046A4: 85 DB              test        ebx,ebx
  100046A6: 7D 0B              jge         100046B3
  100046A8: 57                 push        edi
  100046A9: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100046AF: 8B C3              mov         eax,ebx
  100046B1: EB 16              jmp         100046C9
  100046B3: 8B 06              mov         eax,dword ptr [esi]
  100046B5: 89 45 00           mov         dword ptr [ebp],eax
  100046B8: 8B 36              mov         esi,dword ptr [esi]
  100046BA: 56                 push        esi
  100046BB: 8B 0E              mov         ecx,dword ptr [esi]
  100046BD: FF 51 04           call        dword ptr [ecx+4]
  100046C0: 57                 push        edi
  100046C1: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100046C7: 33 C0              xor         eax,eax
  100046C9: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100046CD: 5F                 pop         edi
  100046CE: 5E                 pop         esi
  100046CF: 5D                 pop         ebp
  100046D0: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100046D7: 5B                 pop         ebx
  100046D8: 83 C4 0C           add         esp,0Ch
  100046DB: C2 08 00           ret         8
  100046DE: 90                 nop
  100046DF: 90                 nop
  100046E0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100046E6: 6A FF              push        0FFFFFFFFh
  100046E8: 68 08 BB 00 10     push        1000BB08h
  100046ED: 50                 push        eax
  100046EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100046F5: 53                 push        ebx
  100046F6: 55                 push        ebp
  100046F7: 56                 push        esi
  100046F8: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  100046FC: 57                 push        edi
  100046FD: 85 F6              test        esi,esi
  100046FF: 75 07              jne         10004708
  10004701: B8 03 40 00 80     mov         eax,80004003h
  10004706: EB 41              jmp         10004749
  10004708: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1000470C: 8B 5F 88           mov         ebx,dword ptr [edi-78h]
  1000470F: 53                 push        ebx
  10004710: 89 5C 24 28        mov         dword ptr [esp+28h],ebx
  10004714: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000471A: 8B 06              mov         eax,dword ptr [esi]
  1000471C: 8B 6F 04           mov         ebp,dword ptr [edi+4]
  1000471F: 56                 push        esi
  10004720: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  10004728: FF 50 04           call        dword ptr [eax+4]
  1000472B: 85 ED              test        ebp,ebp
  1000472D: 89 77 04           mov         dword ptr [edi+4],esi
  10004730: 74 07              je          10004739
  10004732: 8B 4D 00           mov         ecx,dword ptr [ebp]
  10004735: 55                 push        ebp
  10004736: FF 51 08           call        dword ptr [ecx+8]
  10004739: 8A 54 24 28        mov         dl,byte ptr [esp+28h]
  1000473D: 53                 push        ebx
  1000473E: 88 57 08           mov         byte ptr [edi+8],dl
  10004741: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10004747: 33 C0              xor         eax,eax
  10004749: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000474D: 5F                 pop         edi
  1000474E: 5E                 pop         esi
  1000474F: 5D                 pop         ebp
  10004750: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10004757: 5B                 pop         ebx
  10004758: 83 C4 0C           add         esp,0Ch
  1000475B: C2 0C 00           ret         0Ch
  1000475E: 90                 nop
  1000475F: 90                 nop
  10004760: 56                 push        esi
  10004761: 8B F1              mov         esi,ecx
  10004763: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  10004769: 85 C0              test        eax,eax
  1000476B: 74 20              je          1000478D
  1000476D: 8B 08              mov         ecx,dword ptr [eax]
  1000476F: 50                 push        eax
  10004770: FF 51 18           call        dword ptr [ecx+18h]
  10004773: 85 C0              test        eax,eax
  10004775: 7C 18              jl          1000478F
  10004777: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  1000477D: 50                 push        eax
  1000477E: 8B 10              mov         edx,dword ptr [eax]
  10004780: FF 52 08           call        dword ptr [edx+8]
  10004783: C7 86 9C 00 00 00  mov         dword ptr [esi+0000009Ch],0
            00 00 00 00
  1000478D: 33 C0              xor         eax,eax
  1000478F: 5E                 pop         esi
  10004790: C3                 ret
  10004791: 90                 nop
  10004792: 90                 nop
  10004793: 90                 nop
  10004794: 90                 nop
  10004795: 90                 nop
  10004796: 90                 nop
  10004797: 90                 nop
  10004798: 90                 nop
  10004799: 90                 nop
  1000479A: 90                 nop
  1000479B: 90                 nop
  1000479C: 90                 nop
  1000479D: 90                 nop
  1000479E: 90                 nop
  1000479F: 90                 nop
  100047A0: 55                 push        ebp
  100047A1: 56                 push        esi
  100047A2: 57                 push        edi
  100047A3: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  100047A7: 85 FF              test        edi,edi
  100047A9: 75 0B              jne         100047B6
  100047AB: 5F                 pop         edi
  100047AC: 5E                 pop         esi
  100047AD: B8 03 40 00 80     mov         eax,80004003h
  100047B2: 5D                 pop         ebp
  100047B3: C2 08 00           ret         8
  100047B6: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  100047BA: 8B 86 68 FF FF FF  mov         eax,dword ptr [esi+FFFFFF68h]
  100047C0: 8D AE 68 FF FF FF  lea         ebp,[esi+FFFFFF68h]
  100047C6: 8B CD              mov         ecx,ebp
  100047C8: FF 50 38           call        dword ptr [eax+38h]
  100047CB: 85 C0              test        eax,eax
  100047CD: 0F 85 26 01 00 00  jne         100048F9
  100047D3: 8B 0F              mov         ecx,dword ptr [edi]
  100047D5: 8D 54 24 14        lea         edx,[esp+14h]
  100047D9: 52                 push        edx
  100047DA: 68 58 DC 00 10     push        1000DC58h
  100047DF: 57                 push        edi
  100047E0: FF 11              call        dword ptr [ecx]
  100047E2: 85 C0              test        eax,eax
  100047E4: 7C 2C              jl          10004812
  100047E6: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100047EA: 8D 56 10           lea         edx,[esi+10h]
  100047ED: 52                 push        edx
  100047EE: 6A 30              push        30h
  100047F0: 8B 08              mov         ecx,dword ptr [eax]
  100047F2: 50                 push        eax
  100047F3: FF 51 4C           call        dword ptr [ecx+4Ch]
  100047F6: 8B F8              mov         edi,eax
  100047F8: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100047FC: 50                 push        eax
  100047FD: 8B 08              mov         ecx,dword ptr [eax]
  100047FF: FF 51 08           call        dword ptr [ecx+8]
  10004802: 85 FF              test        edi,edi
  10004804: 0F 8D A5 00 00 00  jge         100048AF
  1000480A: 8B C7              mov         eax,edi
  1000480C: 5F                 pop         edi
  1000480D: 5E                 pop         esi
  1000480E: 5D                 pop         ebp
  1000480F: C2 08 00           ret         8
  10004812: C7 46 10 30 00 00  mov         dword ptr [esi+10h],30h
            00
  10004819: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  10004820: C7 46 30 00 00 00  mov         dword ptr [esi+30h],0
            00
  10004827: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  1000482E: 8B 17              mov         edx,dword ptr [edi]
  10004830: 57                 push        edi
  10004831: FF 52 3C           call        dword ptr [edx+3Ch]
  10004834: 85 C0              test        eax,eax
  10004836: 75 08              jne         10004840
  10004838: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1000483B: 0C 04              or          al,4
  1000483D: 89 46 18           mov         dword ptr [esi+18h],eax
  10004840: 8B 07              mov         eax,dword ptr [edi]
  10004842: 57                 push        edi
  10004843: FF 50 24           call        dword ptr [eax+24h]
  10004846: 85 C0              test        eax,eax
  10004848: 75 08              jne         10004852
  1000484A: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1000484D: 0C 02              or          al,2
  1000484F: 89 46 18           mov         dword ptr [esi+18h],eax
  10004852: 8B 0F              mov         ecx,dword ptr [edi]
  10004854: 57                 push        edi
  10004855: FF 51 1C           call        dword ptr [ecx+1Ch]
  10004858: 85 C0              test        eax,eax
  1000485A: 75 08              jne         10004864
  1000485C: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1000485F: 0C 01              or          al,1
  10004861: 89 46 18           mov         dword ptr [esi+18h],eax
  10004864: 8B 17              mov         edx,dword ptr [edi]
  10004866: 8D 46 28           lea         eax,[esi+28h]
  10004869: 8D 4E 20           lea         ecx,[esi+20h]
  1000486C: 50                 push        eax
  1000486D: 51                 push        ecx
  1000486E: 57                 push        edi
  1000486F: FF 52 14           call        dword ptr [edx+14h]
  10004872: 85 C0              test        eax,eax
  10004874: 7C 07              jl          1000487D
  10004876: 81 4E 18 10 01 00  or          dword ptr [esi+18h],110h
            00
  1000487D: 8B 17              mov         edx,dword ptr [edi]
  1000487F: 8D 46 34           lea         eax,[esi+34h]
  10004882: 50                 push        eax
  10004883: 57                 push        edi
  10004884: FF 52 34           call        dword ptr [edx+34h]
  10004887: 85 C0              test        eax,eax
  10004889: 75 08              jne         10004893
  1000488B: 8B 46 18           mov         eax,dword ptr [esi+18h]
  1000488E: 0C 08              or          al,8
  10004890: 89 46 18           mov         dword ptr [esi+18h],eax
  10004893: 8B 0F              mov         ecx,dword ptr [edi]
  10004895: 8D 56 38           lea         edx,[esi+38h]
  10004898: 52                 push        edx
  10004899: 57                 push        edi
  1000489A: FF 51 0C           call        dword ptr [ecx+0Ch]
  1000489D: 8B 07              mov         eax,dword ptr [edi]
  1000489F: 57                 push        edi
  100048A0: FF 50 2C           call        dword ptr [eax+2Ch]
  100048A3: 89 46 1C           mov         dword ptr [esi+1Ch],eax
  100048A6: 8B 0F              mov         ecx,dword ptr [edi]
  100048A8: 57                 push        edi
  100048A9: FF 51 10           call        dword ptr [ecx+10h]
  100048AC: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  100048AF: F6 46 18 08        test        byte ptr [esi+18h],8
  100048B3: 75 08              jne         100048BD
  100048B5: 5F                 pop         edi
  100048B6: 5E                 pop         esi
  100048B7: 33 C0              xor         eax,eax
  100048B9: 5D                 pop         ebp
  100048BA: C2 08 00           ret         8
  100048BD: 8B 46 34           mov         eax,dword ptr [esi+34h]
  100048C0: 8B 55 00           mov         edx,dword ptr [ebp]
  100048C3: 50                 push        eax
  100048C4: 8B CD              mov         ecx,ebp
  100048C6: FF 52 20           call        dword ptr [edx+20h]
  100048C9: 85 C0              test        eax,eax
  100048CB: 75 06              jne         100048D3
  100048CD: 5F                 pop         edi
  100048CE: 5E                 pop         esi
  100048CF: 5D                 pop         ebp
  100048D0: C2 08 00           ret         8
  100048D3: 8D 86 74 FF FF FF  lea         eax,[esi+FFFFFF74h]
  100048D9: C6 46 8C 01        mov         byte ptr [esi-74h],1
  100048DD: 50                 push        eax
  100048DE: 8B 08              mov         ecx,dword ptr [eax]
  100048E0: FF 51 38           call        dword ptr [ecx+38h]
  100048E3: 8B 4E 90           mov         ecx,dword ptr [esi-70h]
  100048E6: 6A 00              push        0
  100048E8: 68 2A 02 04 80     push        8004022Ah
  100048ED: 6A 03              push        3
  100048EF: E8 FC E2 FF FF     call        10002BF0
  100048F4: B8 00 02 04 80     mov         eax,80040200h
  100048F9: 5F                 pop         edi
  100048FA: 5E                 pop         esi
  100048FB: 5D                 pop         ebp
  100048FC: C2 08 00           ret         8
  100048FF: 90                 nop
  10004900: 55                 push        ebp
  10004901: 8B 6C 24 0C        mov         ebp,dword ptr [esp+0Ch]
  10004905: 85 ED              test        ebp,ebp
  10004907: 75 09              jne         10004912
  10004909: B8 03 40 00 80     mov         eax,80004003h
  1000490E: 5D                 pop         ebp
  1000490F: C2 10 00           ret         10h
  10004912: 53                 push        ebx
  10004913: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  10004917: 56                 push        esi
  10004918: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1000491C: 33 C0              xor         eax,eax
  1000491E: 8B CB              mov         ecx,ebx
  10004920: 4B                 dec         ebx
  10004921: 57                 push        edi
  10004922: 85 C9              test        ecx,ecx
  10004924: 89 06              mov         dword ptr [esi],eax
  10004926: 7E 21              jle         10004949
  10004928: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1000492C: 8B 06              mov         eax,dword ptr [esi]
  1000492E: 8B 17              mov         edx,dword ptr [edi]
  10004930: 8B 4C 85 00        mov         ecx,dword ptr [ebp+eax*4]
  10004934: 51                 push        ecx
  10004935: 57                 push        edi
  10004936: FF 52 18           call        dword ptr [edx+18h]
  10004939: 85 C0              test        eax,eax
  1000493B: 75 0C              jne         10004949
  1000493D: 8B 16              mov         edx,dword ptr [esi]
  1000493F: 42                 inc         edx
  10004940: 89 16              mov         dword ptr [esi],edx
  10004942: 8B D3              mov         edx,ebx
  10004944: 4B                 dec         ebx
  10004945: 85 D2              test        edx,edx
  10004947: 7F E3              jg          1000492C
  10004949: 5F                 pop         edi
  1000494A: 5E                 pop         esi
  1000494B: 5B                 pop         ebx
  1000494C: 5D                 pop         ebp
  1000494D: C2 10 00           ret         10h
  10004950: 83 EC 0C           sub         esp,0Ch
  10004953: 53                 push        ebx
  10004954: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  10004958: 55                 push        ebp
  10004959: 56                 push        esi
  1000495A: 8B 4B 90           mov         ecx,dword ptr [ebx-70h]
  1000495D: 57                 push        edi
  1000495E: 8B 01              mov         eax,dword ptr [ecx]
  10004960: FF 50 18           call        dword ptr [eax+18h]
  10004963: 33 ED              xor         ebp,ebp
  10004965: 33 FF              xor         edi,edi
  10004967: 85 C0              test        eax,eax
  10004969: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1000496D: 7E 79              jle         100049E8
  1000496F: 8B 4B 90           mov         ecx,dword ptr [ebx-70h]
  10004972: 57                 push        edi
  10004973: 8B 11              mov         edx,dword ptr [ecx]
  10004975: FF 52 1C           call        dword ptr [edx+1Ch]
  10004978: 8D 70 0C           lea         esi,[eax+0Ch]
  1000497B: 8D 4C 24 14        lea         ecx,[esp+14h]
  1000497F: 51                 push        ecx
  10004980: 56                 push        esi
  10004981: 8B 06              mov         eax,dword ptr [esi]
  10004983: FF 50 24           call        dword ptr [eax+24h]
  10004986: 85 C0              test        eax,eax
  10004988: 7C 65              jl          100049EF
  1000498A: 83 7C 24 14 01     cmp         dword ptr [esp+14h],1
  1000498F: 75 4E              jne         100049DF
  10004991: 8B 16              mov         edx,dword ptr [esi]
  10004993: 8D 44 24 20        lea         eax,[esp+20h]
  10004997: 50                 push        eax
  10004998: 56                 push        esi
  10004999: FF 52 18           call        dword ptr [edx+18h]
  1000499C: 85 C0              test        eax,eax
  1000499E: 7C 3F              jl          100049DF
  100049A0: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  100049A4: 8D 54 24 10        lea         edx,[esp+10h]
  100049A8: 52                 push        edx
  100049A9: 68 18 DC 00 10     push        1000DC18h
  100049AE: 8B 08              mov         ecx,dword ptr [eax]
  100049B0: 50                 push        eax
  100049B1: 45                 inc         ebp
  100049B2: FF 11              call        dword ptr [ecx]
  100049B4: 8B F0              mov         esi,eax
  100049B6: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  100049BA: 50                 push        eax
  100049BB: 8B 08              mov         ecx,dword ptr [eax]
  100049BD: FF 51 08           call        dword ptr [ecx+8]
  100049C0: 85 F6              test        esi,esi
  100049C2: 7C 35              jl          100049F9
  100049C4: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100049C8: 50                 push        eax
  100049C9: 8B 10              mov         edx,dword ptr [eax]
  100049CB: FF 52 20           call        dword ptr [edx+20h]
  100049CE: 8B F0              mov         esi,eax
  100049D0: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100049D4: 50                 push        eax
  100049D5: 8B 08              mov         ecx,dword ptr [eax]
  100049D7: FF 51 08           call        dword ptr [ecx+8]
  100049DA: 83 FE 01           cmp         esi,1
  100049DD: 75 1A              jne         100049F9
  100049DF: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  100049E3: 47                 inc         edi
  100049E4: 3B F8              cmp         edi,eax
  100049E6: 7C 87              jl          1000496F
  100049E8: 33 C0              xor         eax,eax
  100049EA: 85 ED              test        ebp,ebp
  100049EC: 0F 95 C0           setne       al
  100049EF: 5F                 pop         edi
  100049F0: 5E                 pop         esi
  100049F1: 5D                 pop         ebp
  100049F2: 5B                 pop         ebx
  100049F3: 83 C4 0C           add         esp,0Ch
  100049F6: C2 04 00           ret         4
  100049F9: 5F                 pop         edi
  100049FA: 5E                 pop         esi
  100049FB: 5D                 pop         ebp
  100049FC: 33 C0              xor         eax,eax
  100049FE: 5B                 pop         ebx
  100049FF: 83 C4 0C           add         esp,0Ch
  10004A02: C2 04 00           ret         4
  10004A05: 90                 nop
  10004A06: 90                 nop
  10004A07: 90                 nop
  10004A08: 90                 nop
  10004A09: 90                 nop
  10004A0A: 90                 nop
  10004A0B: 90                 nop
  10004A0C: 90                 nop
  10004A0D: 90                 nop
  10004A0E: 90                 nop
  10004A0F: 90                 nop
  10004A10: 56                 push        esi
  10004A11: 57                 push        edi
  10004A12: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10004A16: 8B 77 14           mov         esi,dword ptr [edi+14h]
  10004A19: 56                 push        esi
  10004A1A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10004A20: 56                 push        esi
  10004A21: C6 87 95 00 00 00  mov         byte ptr [edi+00000095h],1
            01
  10004A28: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10004A2E: 5F                 pop         edi
  10004A2F: 33 C0              xor         eax,eax
  10004A31: 5E                 pop         esi
  10004A32: C2 04 00           ret         4
  10004A35: 90                 nop
  10004A36: 90                 nop
  10004A37: 90                 nop
  10004A38: 90                 nop
  10004A39: 90                 nop
  10004A3A: 90                 nop
  10004A3B: 90                 nop
  10004A3C: 90                 nop
  10004A3D: 90                 nop
  10004A3E: 90                 nop
  10004A3F: 90                 nop
  10004A40: 56                 push        esi
  10004A41: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10004A45: 57                 push        edi
  10004A46: 8B 7E 14           mov         edi,dword ptr [esi+14h]
  10004A49: 57                 push        edi
  10004A4A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10004A50: 32 C0              xor         al,al
  10004A52: 57                 push        edi
  10004A53: 88 86 95 00 00 00  mov         byte ptr [esi+00000095h],al
  10004A59: 88 46 18           mov         byte ptr [esi+18h],al
  10004A5C: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10004A62: 5F                 pop         edi
  10004A63: 33 C0              xor         eax,eax
  10004A65: 5E                 pop         esi
  10004A66: C2 04 00           ret         4
  10004A69: 90                 nop
  10004A6A: 90                 nop
  10004A6B: 90                 nop
  10004A6C: 90                 nop
  10004A6D: 90                 nop
  10004A6E: 90                 nop
  10004A6F: 90                 nop
  10004A70: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004A74: F7 D8              neg         eax
  10004A76: 1B C0              sbb         eax,eax
  10004A78: 25 FD BF FF 7F     and         eax,7FFFBFFDh
  10004A7D: 05 03 40 00 80     add         eax,80004003h
  10004A82: C2 20 00           ret         20h
  10004A85: 90                 nop
  10004A86: 90                 nop
  10004A87: 90                 nop
  10004A88: 90                 nop
  10004A89: 90                 nop
  10004A8A: 90                 nop
  10004A8B: 90                 nop
  10004A8C: 90                 nop
  10004A8D: 90                 nop
  10004A8E: 90                 nop
  10004A8F: 90                 nop
  10004A90: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  10004A96: 33 D2              xor         edx,edx
  10004A98: 3B C2              cmp         eax,edx
  10004A9A: 88 51 24           mov         byte ptr [ecx+24h],dl
  10004A9D: 75 06              jne         10004AA5
  10004A9F: B8 0A 02 04 80     mov         eax,8004020Ah
  10004AA4: C3                 ret
  10004AA5: 88 91 A1 00 00 00  mov         byte ptr [ecx+000000A1h],dl
  10004AAB: 8B 08              mov         ecx,dword ptr [eax]
  10004AAD: 50                 push        eax
  10004AAE: FF 51 18           call        dword ptr [ecx+18h]
  10004AB1: C3                 ret
  10004AB2: 90                 nop
  10004AB3: 90                 nop
  10004AB4: 90                 nop
  10004AB5: 90                 nop
  10004AB6: 90                 nop
  10004AB7: 90                 nop
  10004AB8: 90                 nop
  10004AB9: 90                 nop
  10004ABA: 90                 nop
  10004ABB: 90                 nop
  10004ABC: 90                 nop
  10004ABD: 90                 nop
  10004ABE: 90                 nop
  10004ABF: 90                 nop
  10004AC0: 8B 41 28           mov         eax,dword ptr [ecx+28h]
  10004AC3: 8B 50 14           mov         edx,dword ptr [eax+14h]
  10004AC6: 85 D2              test        edx,edx
  10004AC8: 75 06              jne         10004AD0
  10004ACA: B8 27 02 04 80     mov         eax,80040227h
  10004ACF: C3                 ret
  10004AD0: 8A 81 A1 00 00 00  mov         al,byte ptr [ecx+000000A1h]
  10004AD6: 84 C0              test        al,al
  10004AD8: 74 06              je          10004AE0
  10004ADA: B8 01 00 00 00     mov         eax,1
  10004ADF: C3                 ret
  10004AE0: 8A 41 24           mov         al,byte ptr [ecx+24h]
  10004AE3: F6 D8              neg         al
  10004AE5: 1B C0              sbb         eax,eax
  10004AE7: 25 0B 02 04 80     and         eax,8004020Bh
  10004AEC: C3                 ret
  10004AED: 90                 nop
  10004AEE: 90                 nop
  10004AEF: 90                 nop
  10004AF0: 51                 push        ecx
  10004AF1: 53                 push        ebx
  10004AF2: 56                 push        esi
  10004AF3: 8B F1              mov         esi,ecx
  10004AF5: 57                 push        edi
  10004AF6: 8B 46 2C           mov         eax,dword ptr [esi+2Ch]
  10004AF9: 85 C0              test        eax,eax
  10004AFB: 74 2C              je          10004B29
  10004AFD: 8B 76 28           mov         esi,dword ptr [esi+28h]
  10004B00: 85 F6              test        esi,esi
  10004B02: 74 05              je          10004B09
  10004B04: 8D 56 0C           lea         edx,[esi+0Ch]
  10004B07: EB 02              jmp         10004B0B
  10004B09: 33 D2              xor         edx,edx
  10004B0B: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10004B0F: 8B 18              mov         ebx,dword ptr [eax]
  10004B11: 83 EC 18           sub         esp,18h
  10004B14: B9 06 00 00 00     mov         ecx,6
  10004B19: 8B FC              mov         edi,esp
  10004B1B: 52                 push        edx
  10004B1C: 50                 push        eax
  10004B1D: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10004B1F: FF 53 0C           call        dword ptr [ebx+0Ch]
  10004B22: 5F                 pop         edi
  10004B23: 5E                 pop         esi
  10004B24: 5B                 pop         ebx
  10004B25: 59                 pop         ecx
  10004B26: C2 04 00           ret         4
  10004B29: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10004B2C: BF 16 02 04 80     mov         edi,80040216h
  10004B31: 85 C0              test        eax,eax
  10004B33: 74 48              je          10004B7D
  10004B35: 8B 08              mov         ecx,dword ptr [eax]
  10004B37: 8D 54 24 0C        lea         edx,[esp+0Ch]
  10004B3B: 52                 push        edx
  10004B3C: 68 A8 DB 00 10     push        1000DBA8h
  10004B41: 50                 push        eax
  10004B42: FF 11              call        dword ptr [ecx]
  10004B44: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10004B48: 85 D2              test        edx,edx
  10004B4A: 74 31              je          10004B7D
  10004B4C: 8B 76 28           mov         esi,dword ptr [esi+28h]
  10004B4F: 85 F6              test        esi,esi
  10004B51: 74 05              je          10004B58
  10004B53: 8D 46 0C           lea         eax,[esi+0Ch]
  10004B56: EB 02              jmp         10004B5A
  10004B58: 33 C0              xor         eax,eax
  10004B5A: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10004B5E: 8B 1A              mov         ebx,dword ptr [edx]
  10004B60: 83 EC 18           sub         esp,18h
  10004B63: B9 06 00 00 00     mov         ecx,6
  10004B68: 8B FC              mov         edi,esp
  10004B6A: 50                 push        eax
  10004B6B: 52                 push        edx
  10004B6C: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10004B6E: FF 53 0C           call        dword ptr [ebx+0Ch]
  10004B71: 8B F8              mov         edi,eax
  10004B73: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10004B77: 50                 push        eax
  10004B78: 8B 08              mov         ecx,dword ptr [eax]
  10004B7A: FF 51 08           call        dword ptr [ecx+8]
  10004B7D: 8B C7              mov         eax,edi
  10004B7F: 5F                 pop         edi
  10004B80: 5E                 pop         esi
  10004B81: 5B                 pop         ebx
  10004B82: 59                 pop         ecx
  10004B83: C2 04 00           ret         4
  10004B86: 90                 nop
  10004B87: 90                 nop
  10004B88: 90                 nop
  10004B89: 90                 nop
  10004B8A: 90                 nop
  10004B8B: 90                 nop
  10004B8C: 90                 nop
  10004B8D: 90                 nop
  10004B8E: 90                 nop
  10004B8F: 90                 nop
  10004B90: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10004B94: 8B C1              mov         eax,ecx
  10004B96: 33 C9              xor         ecx,ecx
  10004B98: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  10004B9B: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10004B9F: 89 50 10           mov         dword ptr [eax+10h],edx
  10004BA2: 89 50 14           mov         dword ptr [eax+14h],edx
  10004BA5: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10004BA9: 89 48 04           mov         dword ptr [eax+4],ecx
  10004BAC: 89 48 08           mov         dword ptr [eax+8],ecx
  10004BAF: 89 50 18           mov         dword ptr [eax+18h],edx
  10004BB2: 89 48 3C           mov         dword ptr [eax+3Ch],ecx
  10004BB5: 89 48 40           mov         dword ptr [eax+40h],ecx
  10004BB8: 89 48 44           mov         dword ptr [eax+44h],ecx
  10004BBB: C7 00 E8 F7 00 10  mov         dword ptr [eax],1000F7E8h
  10004BC1: C2 14 00           ret         14h
  10004BC4: 90                 nop
  10004BC5: 90                 nop
  10004BC6: 90                 nop
  10004BC7: 90                 nop
  10004BC8: 90                 nop
  10004BC9: 90                 nop
  10004BCA: 90                 nop
  10004BCB: 90                 nop
  10004BCC: 90                 nop
  10004BCD: 90                 nop
  10004BCE: 90                 nop
  10004BCF: 90                 nop
  10004BD0: 56                 push        esi
  10004BD1: 8B F1              mov         esi,ecx
  10004BD3: E8 18 00 00 00     call        10004BF0
  10004BD8: F6 44 24 08 01     test        byte ptr [esp+8],1
  10004BDD: 74 09              je          10004BE8
  10004BDF: 56                 push        esi
  10004BE0: E8 0B 68 00 00     call        1000B3F0
  10004BE5: 83 C4 04           add         esp,4
  10004BE8: 8B C6              mov         eax,esi
  10004BEA: 5E                 pop         esi
  10004BEB: C2 04 00           ret         4
  10004BEE: 90                 nop
  10004BEF: 90                 nop
  10004BF0: C7 01 E8 F7 00 10  mov         dword ptr [ecx],1000F7E8h
  10004BF6: 8B 49 3C           mov         ecx,dword ptr [ecx+3Ch]
  10004BF9: 85 C9              test        ecx,ecx
  10004BFB: 74 06              je          10004C03
  10004BFD: 51                 push        ecx
  10004BFE: E8 0D 36 00 00     call        10008210
  10004C03: C3                 ret
  10004C04: 90                 nop
  10004C05: 90                 nop
  10004C06: 90                 nop
  10004C07: 90                 nop
  10004C08: 90                 nop
  10004C09: 90                 nop
  10004C0A: 90                 nop
  10004C0B: 90                 nop
  10004C0C: 90                 nop
  10004C0D: 90                 nop
  10004C0E: 90                 nop
  10004C0F: 90                 nop
  10004C10: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004C14: 56                 push        esi
  10004C15: 57                 push        edi
  10004C16: B9 04 00 00 00     mov         ecx,4
  10004C1B: BF 68 DC 00 10     mov         edi,1000DC68h
  10004C20: 8B F0              mov         esi,eax
  10004C22: 33 D2              xor         edx,edx
  10004C24: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10004C26: 74 2E              je          10004C56
  10004C28: B9 04 00 00 00     mov         ecx,4
  10004C2D: BF 58 DC 00 10     mov         edi,1000DC58h
  10004C32: 8B F0              mov         esi,eax
  10004C34: 33 D2              xor         edx,edx
  10004C36: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10004C38: 74 1C              je          10004C56
  10004C3A: 8B F0              mov         esi,eax
  10004C3C: B9 04 00 00 00     mov         ecx,4
  10004C41: BF FC 08 01 10     mov         edi,100108FCh
  10004C46: 33 C0              xor         eax,eax
  10004C48: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10004C4A: 74 0A              je          10004C56
  10004C4C: 5F                 pop         edi
  10004C4D: B8 02 40 00 80     mov         eax,80004002h
  10004C52: 5E                 pop         esi
  10004C53: C2 0C 00           ret         0Ch
  10004C56: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10004C5A: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10004C5E: 51                 push        ecx
  10004C5F: 52                 push        edx
  10004C60: E8 4B 30 00 00     call        10007CB0
  10004C65: 5F                 pop         edi
  10004C66: 5E                 pop         esi
  10004C67: C2 0C 00           ret         0Ch
  10004C6A: 90                 nop
  10004C6B: 90                 nop
  10004C6C: 90                 nop
  10004C6D: 90                 nop
  10004C6E: 90                 nop
  10004C6F: 90                 nop
  10004C70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004C74: 83 C0 44           add         eax,44h
  10004C77: 50                 push        eax
  10004C78: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  10004C7E: C2 04 00           ret         4
  10004C81: 90                 nop
  10004C82: 90                 nop
  10004C83: 90                 nop
  10004C84: 90                 nop
  10004C85: 90                 nop
  10004C86: 90                 nop
  10004C87: 90                 nop
  10004C88: 90                 nop
  10004C89: 90                 nop
  10004C8A: 90                 nop
  10004C8B: 90                 nop
  10004C8C: 90                 nop
  10004C8D: 90                 nop
  10004C8E: 90                 nop
  10004C8F: 90                 nop
  10004C90: 56                 push        esi
  10004C91: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10004C95: 57                 push        edi
  10004C96: 8B 4E 44           mov         ecx,dword ptr [esi+44h]
  10004C99: 8D 46 44           lea         eax,[esi+44h]
  10004C9C: 83 F9 01           cmp         ecx,1
  10004C9F: 75 06              jne         10004CA7
  10004CA1: 33 FF              xor         edi,edi
  10004CA3: 89 38              mov         dword ptr [eax],edi
  10004CA5: EB 0D              jmp         10004CB4
  10004CA7: 50                 push        eax
  10004CA8: FF 15 34 C0 00 10  call        dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  10004CAE: 8B F8              mov         edi,eax
  10004CB0: 85 FF              test        edi,edi
  10004CB2: 75 30              jne         10004CE4
  10004CB4: F6 46 04 08        test        byte ptr [esi+4],8
  10004CB8: 74 08              je          10004CC2
  10004CBA: 8B 06              mov         eax,dword ptr [esi]
  10004CBC: 6A 00              push        0
  10004CBE: 56                 push        esi
  10004CBF: FF 50 38           call        dword ptr [eax+38h]
  10004CC2: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10004CC5: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  10004CCC: 83 C0 0C           add         eax,0Ch
  10004CCF: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  10004CD6: C7 46 40 00 00 00  mov         dword ptr [esi+40h],0
            00
  10004CDD: 56                 push        esi
  10004CDE: 8B 08              mov         ecx,dword ptr [eax]
  10004CE0: 50                 push        eax
  10004CE1: FF 51 20           call        dword ptr [ecx+20h]
  10004CE4: 8B C7              mov         eax,edi
  10004CE6: 5F                 pop         edi
  10004CE7: 5E                 pop         esi
  10004CE8: C2 04 00           ret         4
  10004CEB: 90                 nop
  10004CEC: 90                 nop
  10004CED: 90                 nop
  10004CEE: 90                 nop
  10004CEF: 90                 nop
  10004CF0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004CF4: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10004CF7: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004CFB: 89 41 14           mov         dword ptr [ecx+14h],eax
  10004CFE: 89 41 10           mov         dword ptr [ecx+10h],eax
  10004D01: 33 C0              xor         eax,eax
  10004D03: C2 08 00           ret         8
  10004D06: 90                 nop
  10004D07: 90                 nop
  10004D08: 90                 nop
  10004D09: 90                 nop
  10004D0A: 90                 nop
  10004D0B: 90                 nop
  10004D0C: 90                 nop
  10004D0D: 90                 nop
  10004D0E: 90                 nop
  10004D0F: 90                 nop
  10004D10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004D14: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10004D18: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  10004D1B: 33 C0              xor         eax,eax
  10004D1D: 89 0A              mov         dword ptr [edx],ecx
  10004D1F: C2 08 00           ret         8
  10004D22: 90                 nop
  10004D23: 90                 nop
  10004D24: 90                 nop
  10004D25: 90                 nop
  10004D26: 90                 nop
  10004D27: 90                 nop
  10004D28: 90                 nop
  10004D29: 90                 nop
  10004D2A: 90                 nop
  10004D2B: 90                 nop
  10004D2C: 90                 nop
  10004D2D: 90                 nop
  10004D2E: 90                 nop
  10004D2F: 90                 nop
  10004D30: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004D34: 8B 40 14           mov         eax,dword ptr [eax+14h]
  10004D37: C2 04 00           ret         4
  10004D3A: 90                 nop
  10004D3B: 90                 nop
  10004D3C: 90                 nop
  10004D3D: 90                 nop
  10004D3E: 90                 nop
  10004D3F: 90                 nop
  10004D40: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004D44: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004D47: F6 C5 01           test        ch,1
  10004D4A: 75 39              jne         10004D85
  10004D4C: F6 C1 10           test        cl,10h
  10004D4F: 75 08              jne         10004D59
  10004D51: B8 49 02 04 80     mov         eax,80040249h
  10004D56: C2 0C 00           ret         0Ch
  10004D59: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10004D5D: 8B 50 20           mov         edx,dword ptr [eax+20h]
  10004D60: 89 11              mov         dword ptr [ecx],edx
  10004D62: 8B 50 24           mov         edx,dword ptr [eax+24h]
  10004D65: 89 51 04           mov         dword ptr [ecx+4],edx
  10004D68: 8B 48 20           mov         ecx,dword ptr [eax+20h]
  10004D6B: 8B 50 24           mov         edx,dword ptr [eax+24h]
  10004D6E: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10004D72: 83 C1 01           add         ecx,1
  10004D75: 83 D2 00           adc         edx,0
  10004D78: 89 08              mov         dword ptr [eax],ecx
  10004D7A: 89 50 04           mov         dword ptr [eax+4],edx
  10004D7D: B8 70 02 04 00     mov         eax,40270h
  10004D82: C2 0C 00           ret         0Ch
  10004D85: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10004D89: 8B 50 20           mov         edx,dword ptr [eax+20h]
  10004D8C: 89 11              mov         dword ptr [ecx],edx
  10004D8E: 8B 50 24           mov         edx,dword ptr [eax+24h]
  10004D91: 89 51 04           mov         dword ptr [ecx+4],edx
  10004D94: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10004D98: 8B 50 28           mov         edx,dword ptr [eax+28h]
  10004D9B: 89 11              mov         dword ptr [ecx],edx
  10004D9D: 8B 40 2C           mov         eax,dword ptr [eax+2Ch]
  10004DA0: 89 41 04           mov         dword ptr [ecx+4],eax
  10004DA3: 33 C0              xor         eax,eax
  10004DA5: C2 0C 00           ret         0Ch
  10004DA8: 90                 nop
  10004DA9: 90                 nop
  10004DAA: 90                 nop
  10004DAB: 90                 nop
  10004DAC: 90                 nop
  10004DAD: 90                 nop
  10004DAE: 90                 nop
  10004DAF: 90                 nop
  10004DB0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10004DB4: 85 C9              test        ecx,ecx
  10004DB6: 75 15              jne         10004DCD
  10004DB8: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004DBC: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004DBF: 81 E1 EF FE FF FF  and         ecx,0FFFFFEEFh
  10004DC5: 89 48 04           mov         dword ptr [eax+4],ecx
  10004DC8: 33 C0              xor         eax,eax
  10004DCA: C2 0C 00           ret         0Ch
  10004DCD: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10004DD1: 85 D2              test        edx,edx
  10004DD3: 75 20              jne         10004DF5
  10004DD5: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004DD9: 8B 11              mov         edx,dword ptr [ecx]
  10004DDB: 89 50 20           mov         dword ptr [eax+20h],edx
  10004DDE: 8B 50 04           mov         edx,dword ptr [eax+4]
  10004DE1: 8B 49 04           mov         ecx,dword ptr [ecx+4]
  10004DE4: 80 E6 FE           and         dh,0FEh
  10004DE7: 83 CA 10           or          edx,10h
  10004DEA: 89 48 24           mov         dword ptr [eax+24h],ecx
  10004DED: 89 50 04           mov         dword ptr [eax+4],edx
  10004DF0: 33 C0              xor         eax,eax
  10004DF2: C2 0C 00           ret         0Ch
  10004DF5: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004DF9: 56                 push        esi
  10004DFA: 8B 31              mov         esi,dword ptr [ecx]
  10004DFC: 89 70 20           mov         dword ptr [eax+20h],esi
  10004DFF: 8B 49 04           mov         ecx,dword ptr [ecx+4]
  10004E02: 89 48 24           mov         dword ptr [eax+24h],ecx
  10004E05: 8B 0A              mov         ecx,dword ptr [edx]
  10004E07: 89 48 28           mov         dword ptr [eax+28h],ecx
  10004E0A: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004E0D: 8B 52 04           mov         edx,dword ptr [edx+4]
  10004E10: 81 C9 10 01 00 00  or          ecx,110h
  10004E16: 89 50 2C           mov         dword ptr [eax+2Ch],edx
  10004E19: 89 48 04           mov         dword ptr [eax+4],ecx
  10004E1C: 33 C0              xor         eax,eax
  10004E1E: 5E                 pop         esi
  10004E1F: C2 0C 00           ret         0Ch
  10004E22: 90                 nop
  10004E23: 90                 nop
  10004E24: 90                 nop
  10004E25: 90                 nop
  10004E26: 90                 nop
  10004E27: 90                 nop
  10004E28: 90                 nop
  10004E29: 90                 nop
  10004E2A: 90                 nop
  10004E2B: 90                 nop
  10004E2C: 90                 nop
  10004E2D: 90                 nop
  10004E2E: 90                 nop
  10004E2F: 90                 nop
  10004E30: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10004E34: F6 41 04 20        test        byte ptr [ecx+4],20h
  10004E38: 75 08              jne         10004E42
  10004E3A: B8 51 02 04 80     mov         eax,80040251h
  10004E3F: C2 0C 00           ret         0Ch
  10004E42: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004E46: 8B 51 30           mov         edx,dword ptr [ecx+30h]
  10004E49: 56                 push        esi
  10004E4A: 89 10              mov         dword ptr [eax],edx
  10004E4C: 8B 51 34           mov         edx,dword ptr [ecx+34h]
  10004E4F: 89 50 04           mov         dword ptr [eax+4],edx
  10004E52: 8B 41 38           mov         eax,dword ptr [ecx+38h]
  10004E55: 99                 cdq
  10004E56: 8B F0              mov         esi,eax
  10004E58: 8B 41 30           mov         eax,dword ptr [ecx+30h]
  10004E5B: 03 F0              add         esi,eax
  10004E5D: 8B 41 34           mov         eax,dword ptr [ecx+34h]
  10004E60: 13 D0              adc         edx,eax
  10004E62: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10004E66: 89 30              mov         dword ptr [eax],esi
  10004E68: 89 50 04           mov         dword ptr [eax+4],edx
  10004E6B: 33 C0              xor         eax,eax
  10004E6D: 5E                 pop         esi
  10004E6E: C2 0C 00           ret         0Ch
  10004E71: 90                 nop
  10004E72: 90                 nop
  10004E73: 90                 nop
  10004E74: 90                 nop
  10004E75: 90                 nop
  10004E76: 90                 nop
  10004E77: 90                 nop
  10004E78: 90                 nop
  10004E79: 90                 nop
  10004E7A: 90                 nop
  10004E7B: 90                 nop
  10004E7C: 90                 nop
  10004E7D: 90                 nop
  10004E7E: 90                 nop
  10004E7F: 90                 nop
  10004E80: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10004E84: 85 C9              test        ecx,ecx
  10004E86: 75 12              jne         10004E9A
  10004E88: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004E8C: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004E8F: 83 E1 DF           and         ecx,0FFFFFFDFh
  10004E92: 89 48 04           mov         dword ptr [eax+4],ecx
  10004E95: 33 C0              xor         eax,eax
  10004E97: C2 0C 00           ret         0Ch
  10004E9A: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004E9E: 8B 11              mov         edx,dword ptr [ecx]
  10004EA0: 56                 push        esi
  10004EA1: 89 50 30           mov         dword ptr [eax+30h],edx
  10004EA4: 8B 51 04           mov         edx,dword ptr [ecx+4]
  10004EA7: 89 50 34           mov         dword ptr [eax+34h],edx
  10004EAA: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10004EAE: 8B 31              mov         esi,dword ptr [ecx]
  10004EB0: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004EB3: 8B 12              mov         edx,dword ptr [edx]
  10004EB5: 83 C9 20           or          ecx,20h
  10004EB8: 2B D6              sub         edx,esi
  10004EBA: 89 48 04           mov         dword ptr [eax+4],ecx
  10004EBD: 89 50 38           mov         dword ptr [eax+38h],edx
  10004EC0: 33 C0              xor         eax,eax
  10004EC2: 5E                 pop         esi
  10004EC3: C2 0C 00           ret         0Ch
  10004EC6: 90                 nop
  10004EC7: 90                 nop
  10004EC8: 90                 nop
  10004EC9: 90                 nop
  10004ECA: 90                 nop
  10004ECB: 90                 nop
  10004ECC: 90                 nop
  10004ECD: 90                 nop
  10004ECE: 90                 nop
  10004ECF: 90                 nop
  10004ED0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004ED4: 8B 40 04           mov         eax,dword ptr [eax+4]
  10004ED7: F6 D0              not         al
  10004ED9: 25 FF 00 00 00     and         eax,0FFh
  10004EDE: 83 E0 01           and         eax,1
  10004EE1: C2 04 00           ret         4
  10004EE4: 90                 nop
  10004EE5: 90                 nop
  10004EE6: 90                 nop
  10004EE7: 90                 nop
  10004EE8: 90                 nop
  10004EE9: 90                 nop
  10004EEA: 90                 nop
  10004EEB: 90                 nop
  10004EEC: 90                 nop
  10004EED: 90                 nop
  10004EEE: 90                 nop
  10004EEF: 90                 nop
  10004EF0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004EF4: 85 C0              test        eax,eax
  10004EF6: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004EFA: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004EFD: 74 0B              je          10004F0A
  10004EFF: 83 C9 01           or          ecx,1
  10004F02: 89 48 04           mov         dword ptr [eax+4],ecx
  10004F05: 33 C0              xor         eax,eax
  10004F07: C2 08 00           ret         8
  10004F0A: 83 E1 FE           and         ecx,0FFFFFFFEh
  10004F0D: 89 48 04           mov         dword ptr [eax+4],ecx
  10004F10: 33 C0              xor         eax,eax
  10004F12: C2 08 00           ret         8
  10004F15: 90                 nop
  10004F16: 90                 nop
  10004F17: 90                 nop
  10004F18: 90                 nop
  10004F19: 90                 nop
  10004F1A: 90                 nop
  10004F1B: 90                 nop
  10004F1C: 90                 nop
  10004F1D: 90                 nop
  10004F1E: 90                 nop
  10004F1F: 90                 nop
  10004F20: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004F24: 8B 40 04           mov         eax,dword ptr [eax+4]
  10004F27: F6 D0              not         al
  10004F29: 25 FF 00 00 00     and         eax,0FFh
  10004F2E: C1 E8 02           shr         eax,2
  10004F31: 83 E0 01           and         eax,1
  10004F34: C2 04 00           ret         4
  10004F37: 90                 nop
  10004F38: 90                 nop
  10004F39: 90                 nop
  10004F3A: 90                 nop
  10004F3B: 90                 nop
  10004F3C: 90                 nop
  10004F3D: 90                 nop
  10004F3E: 90                 nop
  10004F3F: 90                 nop
  10004F40: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004F44: 85 C0              test        eax,eax
  10004F46: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004F4A: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004F4D: 74 0B              je          10004F5A
  10004F4F: 83 C9 04           or          ecx,4
  10004F52: 89 48 04           mov         dword ptr [eax+4],ecx
  10004F55: 33 C0              xor         eax,eax
  10004F57: C2 08 00           ret         8
  10004F5A: 83 E1 FB           and         ecx,0FFFFFFFBh
  10004F5D: 89 48 04           mov         dword ptr [eax+4],ecx
  10004F60: 33 C0              xor         eax,eax
  10004F62: C2 08 00           ret         8
  10004F65: 90                 nop
  10004F66: 90                 nop
  10004F67: 90                 nop
  10004F68: 90                 nop
  10004F69: 90                 nop
  10004F6A: 90                 nop
  10004F6B: 90                 nop
  10004F6C: 90                 nop
  10004F6D: 90                 nop
  10004F6E: 90                 nop
  10004F6F: 90                 nop
  10004F70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004F74: 8B 40 04           mov         eax,dword ptr [eax+4]
  10004F77: F6 D0              not         al
  10004F79: 25 FF 00 00 00     and         eax,0FFh
  10004F7E: D1 E8              shr         eax,1
  10004F80: 83 E0 01           and         eax,1
  10004F83: C2 04 00           ret         4
  10004F86: 90                 nop
  10004F87: 90                 nop
  10004F88: 90                 nop
  10004F89: 90                 nop
  10004F8A: 90                 nop
  10004F8B: 90                 nop
  10004F8C: 90                 nop
  10004F8D: 90                 nop
  10004F8E: 90                 nop
  10004F8F: 90                 nop
  10004F90: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004F94: 85 C0              test        eax,eax
  10004F96: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004F9A: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10004F9D: 74 0B              je          10004FAA
  10004F9F: 83 C9 02           or          ecx,2
  10004FA2: 89 48 04           mov         dword ptr [eax+4],ecx
  10004FA5: 33 C0              xor         eax,eax
  10004FA7: C2 08 00           ret         8
  10004FAA: 83 E1 FD           and         ecx,0FFFFFFFDh
  10004FAD: 89 48 04           mov         dword ptr [eax+4],ecx
  10004FB0: 33 C0              xor         eax,eax
  10004FB2: C2 08 00           ret         8
  10004FB5: 90                 nop
  10004FB6: 90                 nop
  10004FB7: 90                 nop
  10004FB8: 90                 nop
  10004FB9: 90                 nop
  10004FBA: 90                 nop
  10004FBB: 90                 nop
  10004FBC: 90                 nop
  10004FBD: 90                 nop
  10004FBE: 90                 nop
  10004FBF: 90                 nop
  10004FC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004FC4: 8B 40 10           mov         eax,dword ptr [eax+10h]
  10004FC7: C2 04 00           ret         4
  10004FCA: 90                 nop
  10004FCB: 90                 nop
  10004FCC: 90                 nop
  10004FCD: 90                 nop
  10004FCE: 90                 nop
  10004FCF: 90                 nop
  10004FD0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10004FD4: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004FD8: 3B 41 14           cmp         eax,dword ptr [ecx+14h]
  10004FDB: 7E 08              jle         10004FE5
  10004FDD: B8 0D 02 04 80     mov         eax,8004020Dh
  10004FE2: C2 08 00           ret         8
  10004FE5: 89 41 10           mov         dword ptr [ecx+10h],eax
  10004FE8: 33 C0              xor         eax,eax
  10004FEA: C2 08 00           ret         8
  10004FED: 90                 nop
  10004FEE: 90                 nop
  10004FEF: 90                 nop
  10004FF0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10004FF4: F6 40 04 08        test        byte ptr [eax+4],8
  10004FF8: 75 12              jne         1000500C
  10004FFA: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10004FFE: C7 00 00 00 00 00  mov         dword ptr [eax],0
  10005004: B8 01 00 00 00     mov         eax,1
  10005009: C2 08 00           ret         8
  1000500C: 8B 48 3C           mov         ecx,dword ptr [eax+3Ch]
  1000500F: 51                 push        ecx
  10005010: E8 1B 32 00 00     call        10008230
  10005015: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10005019: 89 02              mov         dword ptr [edx],eax
  1000501B: F7 D8              neg         eax
  1000501D: 1B C0              sbb         eax,eax
  1000501F: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  10005024: 05 0E 00 07 80     add         eax,8007000Eh
  10005029: C2 08 00           ret         8
  1000502C: 90                 nop
  1000502D: 90                 nop
  1000502E: 90                 nop
  1000502F: 90                 nop
  10005030: 56                 push        esi
  10005031: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10005035: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  10005038: 85 C0              test        eax,eax
  1000503A: 74 0D              je          10005049
  1000503C: 50                 push        eax
  1000503D: E8 CE 31 00 00     call        10008210
  10005042: C7 46 3C 00 00 00  mov         dword ptr [esi+3Ch],0
            00
  10005049: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000504D: 85 C0              test        eax,eax
  1000504F: 75 0E              jne         1000505F
  10005051: 8B 46 04           mov         eax,dword ptr [esi+4]
  10005054: 24 F7              and         al,0F7h
  10005056: 89 46 04           mov         dword ptr [esi+4],eax
  10005059: 33 C0              xor         eax,eax
  1000505B: 5E                 pop         esi
  1000505C: C2 08 00           ret         8
  1000505F: 50                 push        eax
  10005060: E8 CB 31 00 00     call        10008230
  10005065: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  10005068: 85 C0              test        eax,eax
  1000506A: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000506D: 75 0E              jne         1000507D
  1000506F: 24 F7              and         al,0F7h
  10005071: 89 46 04           mov         dword ptr [esi+4],eax
  10005074: B8 0E 00 07 80     mov         eax,8007000Eh
  10005079: 5E                 pop         esi
  1000507A: C2 08 00           ret         8
  1000507D: 0C 08              or          al,8
  1000507F: 89 46 04           mov         dword ptr [esi+4],eax
  10005082: 33 C0              xor         eax,eax
  10005084: 5E                 pop         esi
  10005085: C2 08 00           ret         8
  10005088: 90                 nop
  10005089: 90                 nop
  1000508A: 90                 nop
  1000508B: 90                 nop
  1000508C: 90                 nop
  1000508D: 90                 nop
  1000508E: 90                 nop
  1000508F: 90                 nop
  10005090: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10005094: 83 EC 30           sub         esp,30h
  10005097: 85 C0              test        eax,eax
  10005099: 57                 push        edi
  1000509A: 0F 84 9D 00 00 00  je          1000513D
  100050A0: 8B 7C 24 40        mov         edi,dword ptr [esp+40h]
  100050A4: 85 FF              test        edi,edi
  100050A6: 75 0C              jne         100050B4
  100050A8: B8 03 40 00 80     mov         eax,80004003h
  100050AD: 5F                 pop         edi
  100050AE: 83 C4 30           add         esp,30h
  100050B1: C2 0C 00           ret         0Ch
  100050B4: 83 F8 30           cmp         eax,30h
  100050B7: 8B C8              mov         ecx,eax
  100050B9: 72 05              jb          100050C0
  100050BB: B9 30 00 00 00     mov         ecx,30h
  100050C0: 8B 44 24 38        mov         eax,dword ptr [esp+38h]
  100050C4: 56                 push        esi
  100050C5: 89 4C 24 08        mov         dword ptr [esp+8],ecx
  100050C9: 8B 50 04           mov         edx,dword ptr [eax+4]
  100050CC: 8B F2              mov         esi,edx
  100050CE: 83 E6 DF           and         esi,0FFFFFFDFh
  100050D1: 89 74 24 10        mov         dword ptr [esp+10h],esi
  100050D5: 8B 70 08           mov         esi,dword ptr [eax+8]
  100050D8: 89 74 24 0C        mov         dword ptr [esp+0Ch],esi
  100050DC: 8B 70 0C           mov         esi,dword ptr [eax+0Ch]
  100050DF: 89 74 24 30        mov         dword ptr [esp+30h],esi
  100050E3: 8B 70 14           mov         esi,dword ptr [eax+14h]
  100050E6: 89 74 24 34        mov         dword ptr [esp+34h],esi
  100050EA: 8B 70 10           mov         esi,dword ptr [eax+10h]
  100050ED: 89 74 24 14        mov         dword ptr [esp+14h],esi
  100050F1: 8B 70 20           mov         esi,dword ptr [eax+20h]
  100050F4: 89 74 24 18        mov         dword ptr [esp+18h],esi
  100050F8: 8B 70 24           mov         esi,dword ptr [eax+24h]
  100050FB: 89 74 24 1C        mov         dword ptr [esp+1Ch],esi
  100050FF: 8B 70 28           mov         esi,dword ptr [eax+28h]
  10005102: 89 74 24 20        mov         dword ptr [esp+20h],esi
  10005106: 8B 70 2C           mov         esi,dword ptr [eax+2Ch]
  10005109: 89 74 24 24        mov         dword ptr [esp+24h],esi
  1000510D: 8B 70 40           mov         esi,dword ptr [eax+40h]
  10005110: F6 C2 08           test        dl,8
  10005113: 89 74 24 28        mov         dword ptr [esp+28h],esi
  10005117: 74 09              je          10005122
  10005119: 8B 40 3C           mov         eax,dword ptr [eax+3Ch]
  1000511C: 89 44 24 2C        mov         dword ptr [esp+2Ch],eax
  10005120: EB 08              jmp         1000512A
  10005122: C7 44 24 2C 00 00  mov         dword ptr [esp+2Ch],0
            00 00
  1000512A: 8B D1              mov         edx,ecx
  1000512C: 8D 74 24 08        lea         esi,[esp+8]
  10005130: C1 E9 02           shr         ecx,2
  10005133: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10005135: 8B CA              mov         ecx,edx
  10005137: 83 E1 03           and         ecx,3
  1000513A: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1000513C: 5E                 pop         esi
  1000513D: 33 C0              xor         eax,eax
  1000513F: 5F                 pop         edi
  10005140: 83 C4 30           add         esp,30h
  10005143: C2 0C 00           ret         0Ch
  10005146: 90                 nop
  10005147: 90                 nop
  10005148: 90                 nop
  10005149: 90                 nop
  1000514A: 90                 nop
  1000514B: 90                 nop
  1000514C: 90                 nop
  1000514D: 90                 nop
  1000514E: 90                 nop
  1000514F: 90                 nop
  10005150: 51                 push        ecx
  10005151: 55                 push        ebp
  10005152: 8B 6C 24 10        mov         ebp,dword ptr [esp+10h]
  10005156: 56                 push        esi
  10005157: 83 FD 04           cmp         ebp,4
  1000515A: 57                 push        edi
  1000515B: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  10005163: 0F 82 86 01 00 00  jb          100052EF
  10005169: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1000516D: 85 F6              test        esi,esi
  1000516F: 75 0C              jne         1000517D
  10005171: 5F                 pop         edi
  10005172: 5E                 pop         esi
  10005173: B8 03 40 00 80     mov         eax,80004003h
  10005178: 5D                 pop         ebp
  10005179: 59                 pop         ecx
  1000517A: C2 0C 00           ret         0Ch
  1000517D: 8B 06              mov         eax,dword ptr [esi]
  1000517F: 3B C5              cmp         eax,ebp
  10005181: 73 02              jae         10005185
  10005183: 8B E8              mov         ebp,eax
  10005185: 83 FD 30           cmp         ebp,30h
  10005188: 0F 87 83 00 00 00  ja          10005211
  1000518E: 83 F8 30           cmp         eax,30h
  10005191: 77 7E              ja          10005211
  10005193: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10005197: 83 FD 0C           cmp         ebp,0Ch
  1000519A: 72 31              jb          100051CD
  1000519C: 8B 46 08           mov         eax,dword ptr [esi+8]
  1000519F: A9 20 FE FF FF     test        eax,0FFFFFE20h
  100051A4: 74 0C              je          100051B2
  100051A6: 5F                 pop         edi
  100051A7: 5E                 pop         esi
  100051A8: B8 57 00 07 80     mov         eax,80070057h
  100051AD: 5D                 pop         ebp
  100051AE: 59                 pop         ecx
  100051AF: C2 0C 00           ret         0Ch
  100051B2: A8 10              test        al,10h
  100051B4: 74 17              je          100051CD
  100051B6: F6 47 04 10        test        byte ptr [edi+4],10h
  100051BA: 75 11              jne         100051CD
  100051BC: 83 FD 20           cmp         ebp,20h
  100051BF: 73 0C              jae         100051CD
  100051C1: 5F                 pop         edi
  100051C2: 5E                 pop         esi
  100051C3: B8 57 00 07 80     mov         eax,80070057h
  100051C8: 5D                 pop         ebp
  100051C9: 59                 pop         ecx
  100051CA: C2 0C 00           ret         0Ch
  100051CD: 83 FD 2C           cmp         ebp,2Ch
  100051D0: 72 18              jb          100051EA
  100051D2: 8B 46 28           mov         eax,dword ptr [esi+28h]
  100051D5: 85 C0              test        eax,eax
  100051D7: 74 11              je          100051EA
  100051D9: 3B 47 0C           cmp         eax,dword ptr [edi+0Ch]
  100051DC: 74 0C              je          100051EA
  100051DE: 5F                 pop         edi
  100051DF: 5E                 pop         esi
  100051E0: B8 57 00 07 80     mov         eax,80070057h
  100051E5: 5D                 pop         ebp
  100051E6: 59                 pop         ecx
  100051E7: C2 0C 00           ret         0Ch
  100051EA: 83 FD 30           cmp         ebp,30h
  100051ED: 72 2E              jb          1000521D
  100051EF: 8B 46 2C           mov         eax,dword ptr [esi+2Ch]
  100051F2: 85 C0              test        eax,eax
  100051F4: 74 11              je          10005207
  100051F6: 3B 47 14           cmp         eax,dword ptr [edi+14h]
  100051F9: 74 0C              je          10005207
  100051FB: 5F                 pop         edi
  100051FC: 5E                 pop         esi
  100051FD: B8 57 00 07 80     mov         eax,80070057h
  10005202: 5D                 pop         ebp
  10005203: 59                 pop         ecx
  10005204: C2 0C 00           ret         0Ch
  10005207: 83 FD 10           cmp         ebp,10h
  1000520A: 72 11              jb          1000521D
  1000520C: 3B 46 0C           cmp         eax,dword ptr [esi+0Ch]
  1000520F: 7D 0C              jge         1000521D
  10005211: 5F                 pop         edi
  10005212: 5E                 pop         esi
  10005213: B8 57 00 07 80     mov         eax,80070057h
  10005218: 5D                 pop         ebp
  10005219: 59                 pop         ecx
  1000521A: C2 0C 00           ret         0Ch
  1000521D: 83 FD 28           cmp         ebp,28h
  10005220: 72 33              jb          10005255
  10005222: F6 46 08 08        test        byte ptr [esi+8],8
  10005226: 74 2D              je          10005255
  10005228: 8B 46 24           mov         eax,dword ptr [esi+24h]
  1000522B: 85 C0              test        eax,eax
  1000522D: 75 0C              jne         1000523B
  1000522F: 5F                 pop         edi
  10005230: 5E                 pop         esi
  10005231: B8 03 40 00 80     mov         eax,80004003h
  10005236: 5D                 pop         ebp
  10005237: 59                 pop         ecx
  10005238: C2 0C 00           ret         0Ch
  1000523B: 50                 push        eax
  1000523C: E8 EF 2F 00 00     call        10008230
  10005241: 85 C0              test        eax,eax
  10005243: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  10005247: 75 0C              jne         10005255
  10005249: 5F                 pop         edi
  1000524A: 5E                 pop         esi
  1000524B: B8 0E 00 07 80     mov         eax,8007000Eh
  10005250: 5D                 pop         ebp
  10005251: 59                 pop         ecx
  10005252: C2 0C 00           ret         0Ch
  10005255: 83 FD 24           cmp         ebp,24h
  10005258: 72 06              jb          10005260
  1000525A: 8B 46 20           mov         eax,dword ptr [esi+20h]
  1000525D: 89 47 40           mov         dword ptr [edi+40h],eax
  10005260: 83 FD 0C           cmp         ebp,0Ch
  10005263: 72 16              jb          1000527B
  10005265: 8B 4F 04           mov         ecx,dword ptr [edi+4]
  10005268: 8B 46 08           mov         eax,dword ptr [esi+8]
  1000526B: 83 E1 20           and         ecx,20h
  1000526E: 0B C8              or          ecx,eax
  10005270: 89 4F 04           mov         dword ptr [edi+4],ecx
  10005273: 8B 56 04           mov         edx,dword ptr [esi+4]
  10005276: 89 57 08           mov         dword ptr [edi+8],edx
  10005279: EB 0B              jmp         10005286
  1000527B: 83 FD 08           cmp         ebp,8
  1000527E: 72 06              jb          10005286
  10005280: 8B 46 04           mov         eax,dword ptr [esi+4]
  10005283: 89 47 08           mov         dword ptr [edi+8],eax
  10005286: 83 FD 10           cmp         ebp,10h
  10005289: 72 06              jb          10005291
  1000528B: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  1000528E: 89 4F 10           mov         dword ptr [edi+10h],ecx
  10005291: 83 FD 20           cmp         ebp,20h
  10005294: 72 0C              jb          100052A2
  10005296: 8B 56 18           mov         edx,dword ptr [esi+18h]
  10005299: 89 57 28           mov         dword ptr [edi+28h],edx
  1000529C: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  1000529F: 89 47 2C           mov         dword ptr [edi+2Ch],eax
  100052A2: 83 FD 18           cmp         ebp,18h
  100052A5: 72 0C              jb          100052B3
  100052A7: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  100052AA: 89 4F 20           mov         dword ptr [edi+20h],ecx
  100052AD: 8B 56 14           mov         edx,dword ptr [esi+14h]
  100052B0: 89 57 24           mov         dword ptr [edi+24h],edx
  100052B3: 83 FD 28           cmp         ebp,28h
  100052B6: 72 1A              jb          100052D2
  100052B8: F6 46 08 08        test        byte ptr [esi+8],8
  100052BC: 74 14              je          100052D2
  100052BE: 8B 47 3C           mov         eax,dword ptr [edi+3Ch]
  100052C1: 85 C0              test        eax,eax
  100052C3: 74 06              je          100052CB
  100052C5: 50                 push        eax
  100052C6: E8 45 2F 00 00     call        10008210
  100052CB: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100052CF: 89 47 3C           mov         dword ptr [edi+3Ch],eax
  100052D2: 8B 47 3C           mov         eax,dword ptr [edi+3Ch]
  100052D5: 85 C0              test        eax,eax
  100052D7: 8B 47 04           mov         eax,dword ptr [edi+4]
  100052DA: 74 0E              je          100052EA
  100052DC: 0C 08              or          al,8
  100052DE: 89 47 04           mov         dword ptr [edi+4],eax
  100052E1: 5F                 pop         edi
  100052E2: 5E                 pop         esi
  100052E3: 33 C0              xor         eax,eax
  100052E5: 5D                 pop         ebp
  100052E6: 59                 pop         ecx
  100052E7: C2 0C 00           ret         0Ch
  100052EA: 24 F7              and         al,0F7h
  100052EC: 89 47 04           mov         dword ptr [edi+4],eax
  100052EF: 5F                 pop         edi
  100052F0: 5E                 pop         esi
  100052F1: 33 C0              xor         eax,eax
  100052F3: 5D                 pop         ebp
  100052F4: 59                 pop         ecx
  100052F5: C2 0C 00           ret         0Ch
  100052F8: 90                 nop
  100052F9: 90                 nop
  100052FA: 90                 nop
  100052FB: 90                 nop
  100052FC: 90                 nop
  100052FD: 90                 nop
  100052FE: 90                 nop
  100052FF: 90                 nop
  10005300: 6A FF              push        0FFFFFFFFh
  10005302: 68 36 BB 00 10     push        1000BB36h
  10005307: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000530D: 50                 push        eax
  1000530E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10005315: 51                 push        ecx
  10005316: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1000531A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000531E: 53                 push        ebx
  1000531F: 8B 5C 24 24        mov         ebx,dword ptr [esp+24h]
  10005323: 56                 push        esi
  10005324: 8B F1              mov         esi,ecx
  10005326: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  1000532A: 57                 push        edi
  1000532B: 50                 push        eax
  1000532C: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10005330: 53                 push        ebx
  10005331: 51                 push        ecx
  10005332: 52                 push        edx
  10005333: 50                 push        eax
  10005334: 8B CE              mov         ecx,esi
  10005336: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1000533A: E8 B1 EE FF FF     call        100041F0
  1000533F: 8D 86 A4 00 00 00  lea         eax,[esi+000000A4h]
  10005345: 33 FF              xor         edi,edi
  10005347: 50                 push        eax
  10005348: 89 7C 24 1C        mov         dword ptr [esp+1Ch],edi
  1000534C: FF 15 38 C0 00 10  call        dword ptr ds:[1000C038h]    ; KERNEL32.dll!InitializeCriticalSection
  10005352: 8B CE              mov         ecx,esi
  10005354: C6 44 24 18 01     mov         byte ptr [esp+18h],1
  10005359: 89 BE BC 00 00 00  mov         dword ptr [esi+000000BCh],edi
  1000535F: 89 BE C0 00 00 00  mov         dword ptr [esi+000000C0h],edi
  10005365: 89 BE C4 00 00 00  mov         dword ptr [esi+000000C4h],edi
  1000536B: 89 BE C8 00 00 00  mov         dword ptr [esi+000000C8h],edi
  10005371: 89 BE CC 00 00 00  mov         dword ptr [esi+000000CCh],edi
  10005377: 89 BE D0 00 00 00  mov         dword ptr [esi+000000D0h],edi
  1000537D: 89 BE D4 00 00 00  mov         dword ptr [esi+000000D4h],edi
  10005383: 89 BE D8 00 00 00  mov         dword ptr [esi+000000D8h],edi
  10005389: C7 06 AC F8 00 10  mov         dword ptr [esi],1000F8ACh
  1000538F: C7 46 0C 64 F8 00  mov         dword ptr [esi+0Ch],1000F864h
            10
  10005396: C7 46 10 50 F8 00  mov         dword ptr [esi+10h],1000F850h    ; "0k"
            10
  1000539D: C7 86 A0 00 00 00  mov         dword ptr [esi+000000A0h],1000F840h    ; "@k"
            40 F8 00 10
  100053A7: E8 E4 00 00 00     call        10005490
  100053AC: 3B C7              cmp         eax,edi
  100053AE: 7D 02              jge         100053B2
  100053B0: 89 03              mov         dword ptr [ebx],eax
  100053B2: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100053B6: 8B C6              mov         eax,esi
  100053B8: 5F                 pop         edi
  100053B9: 5E                 pop         esi
  100053BA: 5B                 pop         ebx
  100053BB: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100053C2: 83 C4 10           add         esp,10h
  100053C5: C2 14 00           ret         14h
  100053C8: 90                 nop
  100053C9: 90                 nop
  100053CA: 90                 nop
  100053CB: 90                 nop
  100053CC: 90                 nop
  100053CD: 90                 nop
  100053CE: 90                 nop
  100053CF: 90                 nop
  100053D0: 51                 push        ecx
  100053D1: FF 15 3C C0 00 10  call        dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  100053D7: C3                 ret
  100053D8: 90                 nop
  100053D9: 90                 nop
  100053DA: 90                 nop
  100053DB: 90                 nop
  100053DC: 90                 nop
  100053DD: 90                 nop
  100053DE: 90                 nop
  100053DF: 90                 nop
  100053E0: B8 01 40 00 80     mov         eax,80004001h
  100053E5: C2 0C 00           ret         0Ch
  100053E8: 90                 nop
  100053E9: 90                 nop
  100053EA: 90                 nop
  100053EB: 90                 nop
  100053EC: 90                 nop
  100053ED: 90                 nop
  100053EE: 90                 nop
  100053EF: 90                 nop
  100053F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100053F4: 8B 40 F8           mov         eax,dword ptr [eax-8]
  100053F7: 50                 push        eax
  100053F8: 8B 08              mov         ecx,dword ptr [eax]
  100053FA: FF 51 04           call        dword ptr [ecx+4]
  100053FD: C2 04 00           ret         4
  10005400: E9 7B E3 FF FF     jmp         10003780
  10005405: 90                 nop
  10005406: 90                 nop
  10005407: 90                 nop
  10005408: 90                 nop
  10005409: 90                 nop
  1000540A: 90                 nop
  1000540B: 90                 nop
  1000540C: 90                 nop
  1000540D: 90                 nop
  1000540E: 90                 nop
  1000540F: 90                 nop
  10005410: 56                 push        esi
  10005411: 8B F1              mov         esi,ecx
  10005413: E8 18 00 00 00     call        10005430
  10005418: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000541D: 74 09              je          10005428
  1000541F: 56                 push        esi
  10005420: E8 CB 5F 00 00     call        1000B3F0
  10005425: 83 C4 04           add         esp,4
  10005428: 8B C6              mov         eax,esi
  1000542A: 5E                 pop         esi
  1000542B: C2 04 00           ret         4
  1000542E: 90                 nop
  1000542F: 90                 nop
  10005430: 56                 push        esi
  10005431: 8B F1              mov         esi,ecx
  10005433: 57                 push        edi
  10005434: 8B 3D 40 C0 00 10  mov         edi,dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  1000543A: 8B 86 BC 00 00 00  mov         eax,dword ptr [esi+000000BCh]
  10005440: C7 06 AC F8 00 10  mov         dword ptr [esi],1000F8ACh
  10005446: 85 C0              test        eax,eax
  10005448: C7 46 0C 64 F8 00  mov         dword ptr [esi+0Ch],1000F864h
            10
  1000544F: C7 46 10 50 F8 00  mov         dword ptr [esi+10h],1000F850h    ; "0k"
            10
  10005456: C7 86 A0 00 00 00  mov         dword ptr [esi+000000A0h],1000F840h    ; "@k"
            40 F8 00 10
  10005460: 74 03              je          10005465
  10005462: 50                 push        eax
  10005463: FF D7              call        edi
  10005465: 8B 86 C0 00 00 00  mov         eax,dword ptr [esi+000000C0h]
  1000546B: 85 C0              test        eax,eax
  1000546D: 74 03              je          10005472
  1000546F: 50                 push        eax
  10005470: FF D7              call        edi
  10005472: 8D 86 A4 00 00 00  lea         eax,[esi+000000A4h]
  10005478: 50                 push        eax
  10005479: FF 15 3C C0 00 10  call        dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  1000547F: 8B CE              mov         ecx,esi
  10005481: E8 FA E2 FF FF     call        10003780
  10005486: 5F                 pop         edi
  10005487: 5E                 pop         esi
  10005488: C3                 ret
  10005489: 90                 nop
  1000548A: 90                 nop
  1000548B: 90                 nop
  1000548C: 90                 nop
  1000548D: 90                 nop
  1000548E: 90                 nop
  1000548F: 90                 nop
  10005490: 56                 push        esi
  10005491: 6A 00              push        0
  10005493: 6A 01              push        1
  10005495: 6A 01              push        1
  10005497: 8B F1              mov         esi,ecx
  10005499: 6A 00              push        0
  1000549B: FF 15 44 C0 00 10  call        dword ptr ds:[1000C044h]    ; KERNEL32.dll!CreateEventA
  100054A1: 85 C0              test        eax,eax
  100054A3: 89 86 BC 00 00 00  mov         dword ptr [esi+000000BCh],eax
  100054A9: 75 07              jne         100054B2
  100054AB: E8 50 4C 00 00     call        1000A100
  100054B0: 5E                 pop         esi
  100054B1: C3                 ret
  100054B2: C6 46 25 01        mov         byte ptr [esi+25h],1
  100054B6: 33 C0              xor         eax,eax
  100054B8: 5E                 pop         esi
  100054B9: C3                 ret
  100054BA: 90                 nop
  100054BB: 90                 nop
  100054BC: 90                 nop
  100054BD: 90                 nop
  100054BE: 90                 nop
  100054BF: 90                 nop
  100054C0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100054C4: 56                 push        esi
  100054C5: 57                 push        edi
  100054C6: B9 04 00 00 00     mov         ecx,4
  100054CB: BF 28 D6 00 10     mov         edi,1000D628h
  100054D0: 8B F0              mov         esi,eax
  100054D2: 33 D2              xor         edx,edx
  100054D4: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100054D6: 5F                 pop         edi
  100054D7: 5E                 pop         esi
  100054D8: 75 2B              jne         10005505
  100054DA: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100054DE: 85 C0              test        eax,eax
  100054E0: 74 13              je          100054F5
  100054E2: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100054E6: 05 A0 00 00 00     add         eax,0A0h
  100054EB: 51                 push        ecx
  100054EC: 50                 push        eax
  100054ED: E8 BE 27 00 00     call        10007CB0
  100054F2: C2 0C 00           ret         0Ch
  100054F5: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100054F9: 33 C0              xor         eax,eax
  100054FB: 51                 push        ecx
  100054FC: 50                 push        eax
  100054FD: E8 AE 27 00 00     call        10007CB0
  10005502: C2 0C 00           ret         0Ch
  10005505: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10005509: 52                 push        edx
  1000550A: 50                 push        eax
  1000550B: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000550F: 50                 push        eax
  10005510: E8 DB E2 FF FF     call        100037F0
  10005515: C2 0C 00           ret         0Ch
  10005518: 90                 nop
  10005519: 90                 nop
  1000551A: 90                 nop
  1000551B: 90                 nop
  1000551C: 90                 nop
  1000551D: 90                 nop
  1000551E: 90                 nop
  1000551F: 90                 nop
  10005520: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10005526: 6A FF              push        0FFFFFFFFh
  10005528: 68 48 BB 00 10     push        1000BB48h
  1000552D: 50                 push        eax
  1000552E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10005535: 56                 push        esi
  10005536: 57                 push        edi
  10005537: 8B 7C 24 18        mov         edi,dword ptr [esp+18h]
  1000553B: 8B 77 14           mov         esi,dword ptr [edi+14h]
  1000553E: 56                 push        esi
  1000553F: 89 74 24 1C        mov         dword ptr [esp+1Ch],esi
  10005543: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10005549: 83 C7 F4           add         edi,0FFFFFFF4h
  1000554C: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10005554: 57                 push        edi
  10005555: E8 36 E9 FF FF     call        10003E90
  1000555A: 56                 push        esi
  1000555B: 8B F8              mov         edi,eax
  1000555D: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005563: 8B C7              mov         eax,edi
  10005565: 5F                 pop         edi
  10005566: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000556A: 5E                 pop         esi
  1000556B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005572: 83 C4 0C           add         esp,0Ch
  10005575: C2 04 00           ret         4
  10005578: 90                 nop
  10005579: 90                 nop
  1000557A: 90                 nop
  1000557B: 90                 nop
  1000557C: 90                 nop
  1000557D: 90                 nop
  1000557E: 90                 nop
  1000557F: 90                 nop
  10005580: 53                 push        ebx
  10005581: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10005585: 56                 push        esi
  10005586: 57                 push        edi
  10005587: F7 C3 FE FF FF FF  test        ebx,0FFFFFFFEh
  1000558D: 74 0B              je          1000559A
  1000558F: 5F                 pop         edi
  10005590: 5E                 pop         esi
  10005591: B8 57 00 07 80     mov         eax,80070057h
  10005596: 5B                 pop         ebx
  10005597: C2 0C 00           ret         0Ch
  1000559A: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1000559E: 8B FB              mov         edi,ebx
  100055A0: 83 E7 01           and         edi,1
  100055A3: 74 1A              je          100055BF
  100055A5: 85 F6              test        esi,esi
  100055A7: 74 16              je          100055BF
  100055A9: 56                 push        esi
  100055AA: FF 15 70 C0 00 10  call        dword ptr ds:[1000C070h]    ; KERNEL32.dll!ResetEvent
  100055B0: 85 C0              test        eax,eax
  100055B2: 75 0B              jne         100055BF
  100055B4: E8 47 4B 00 00     call        1000A100
  100055B9: 5F                 pop         edi
  100055BA: 5E                 pop         esi
  100055BB: 5B                 pop         ebx
  100055BC: C2 0C 00           ret         0Ch
  100055BF: 85 DB              test        ebx,ebx
  100055C1: 75 0F              jne         100055D2
  100055C3: 85 F6              test        esi,esi
  100055C5: 74 0B              je          100055D2
  100055C7: 5F                 pop         edi
  100055C8: 5E                 pop         esi
  100055C9: B8 57 00 07 80     mov         eax,80070057h
  100055CE: 5B                 pop         ebx
  100055CF: C2 0C 00           ret         0Ch
  100055D2: 85 FF              test        edi,edi
  100055D4: 74 43              je          10005619
  100055D6: 85 F6              test        esi,esi
  100055D8: 75 1F              jne         100055F9
  100055DA: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100055DE: 8D 88 60 FF FF FF  lea         ecx,[eax+FFFFFF60h]
  100055E4: E8 57 00 00 00     call        10005640
  100055E9: 33 C9              xor         ecx,ecx
  100055EB: 5F                 pop         edi
  100055EC: 85 C0              test        eax,eax
  100055EE: 0F 9D C1           setge       cl
  100055F1: 49                 dec         ecx
  100055F2: 5E                 pop         esi
  100055F3: 23 C1              and         eax,ecx
  100055F5: 5B                 pop         ebx
  100055F6: C2 0C 00           ret         0Ch
  100055F9: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100055FD: 56                 push        esi
  100055FE: 81 C1 60 FF FF FF  add         ecx,0FFFFFF60h
  10005604: E8 97 00 00 00     call        100056A0
  10005609: 33 C9              xor         ecx,ecx
  1000560B: 5F                 pop         edi
  1000560C: 85 C0              test        eax,eax
  1000560E: 0F 9D C1           setge       cl
  10005611: 49                 dec         ecx
  10005612: 5E                 pop         esi
  10005613: 23 C1              and         eax,ecx
  10005615: 5B                 pop         ebx
  10005616: C2 0C 00           ret         0Ch
  10005619: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000561D: 8D 8A 60 FF FF FF  lea         ecx,[edx+FFFFFF60h]
  10005623: E8 D8 01 00 00     call        10005800
  10005628: 33 C9              xor         ecx,ecx
  1000562A: 5F                 pop         edi
  1000562B: 85 C0              test        eax,eax
  1000562D: 0F 9D C1           setge       cl
  10005630: 49                 dec         ecx
  10005631: 5E                 pop         esi
  10005632: 23 C1              and         eax,ecx
  10005634: 5B                 pop         ebx
  10005635: C2 0C 00           ret         0Ch
  10005638: 90                 nop
  10005639: 90                 nop
  1000563A: 90                 nop
  1000563B: 90                 nop
  1000563C: 90                 nop
  1000563D: 90                 nop
  1000563E: 90                 nop
  1000563F: 90                 nop
  10005640: 56                 push        esi
  10005641: 57                 push        edi
  10005642: 6A 00              push        0
  10005644: 6A 00              push        0
  10005646: 6A 00              push        0
  10005648: 8B F9              mov         edi,ecx
  1000564A: 6A 00              push        0
  1000564C: FF 15 44 C0 00 10  call        dword ptr ds:[1000C044h]    ; KERNEL32.dll!CreateEventA
  10005652: 8B F0              mov         esi,eax
  10005654: 85 F6              test        esi,esi
  10005656: 75 08              jne         10005660
  10005658: E8 A3 4A 00 00     call        1000A100
  1000565D: 5F                 pop         edi
  1000565E: 5E                 pop         esi
  1000565F: C3                 ret
  10005660: 56                 push        esi
  10005661: 8B CF              mov         ecx,edi
  10005663: E8 38 00 00 00     call        100056A0
  10005668: 8B F8              mov         edi,eax
  1000566A: 56                 push        esi
  1000566B: 85 FF              test        edi,edi
  1000566D: 7D 0B              jge         1000567A
  1000566F: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  10005675: 8B C7              mov         eax,edi
  10005677: 5F                 pop         edi
  10005678: 5E                 pop         esi
  10005679: C3                 ret
  1000567A: E8 51 07 00 00     call        10005DD0
  1000567F: 83 C4 04           add         esp,4
  10005682: 8B F8              mov         edi,eax
  10005684: 56                 push        esi
  10005685: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  1000568B: 33 C0              xor         eax,eax
  1000568D: 85 FF              test        edi,edi
  1000568F: 0F 9D C0           setge       al
  10005692: 48                 dec         eax
  10005693: 23 C7              and         eax,edi
  10005695: 5F                 pop         edi
  10005696: 5E                 pop         esi
  10005697: C3                 ret
  10005698: 90                 nop
  10005699: 90                 nop
  1000569A: 90                 nop
  1000569B: 90                 nop
  1000569C: 90                 nop
  1000569D: 90                 nop
  1000569E: 90                 nop
  1000569F: 90                 nop
  100056A0: 6A FF              push        0FFFFFFFFh
  100056A2: 68 68 BB 00 10     push        1000BB68h
  100056A7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100056AD: 50                 push        eax
  100056AE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100056B5: 51                 push        ecx
  100056B6: 56                 push        esi
  100056B7: 8B F1              mov         esi,ecx
  100056B9: 57                 push        edi
  100056BA: 8D BE A4 00 00 00  lea         edi,[esi+000000A4h]
  100056C0: 57                 push        edi
  100056C1: 89 7C 24 0C        mov         dword ptr [esp+0Ch],edi
  100056C5: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100056CB: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  100056D1: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  100056D9: 85 C0              test        eax,eax
  100056DB: 74 4D              je          1000572A
  100056DD: FF 15 54 C0 00 10  call        dword ptr ds:[1000C054h]    ; KERNEL32.dll!GetCurrentThreadId
  100056E3: 8B 8E C8 00 00 00  mov         ecx,dword ptr [esi+000000C8h]
  100056E9: 57                 push        edi
  100056EA: 3B C8              cmp         ecx,eax
  100056EC: 75 1E              jne         1000570C
  100056EE: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100056F4: 5F                 pop         edi
  100056F5: B8 93 02 04 80     mov         eax,80040293h
  100056FA: 5E                 pop         esi
  100056FB: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100056FF: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005706: 83 C4 10           add         esp,10h
  10005709: C2 04 00           ret         4
  1000570C: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005712: 5F                 pop         edi
  10005713: B8 94 02 04 80     mov         eax,80040294h
  10005718: 5E                 pop         esi
  10005719: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000571D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005724: 83 C4 10           add         esp,10h
  10005727: C2 04 00           ret         4
  1000572A: 53                 push        ebx
  1000572B: 8B 1D 50 C0 00 10  mov         ebx,dword ptr ds:[1000C050h]    ; KERNEL32.dll!GetCurrentProcess
  10005731: 6A 00              push        0
  10005733: 6A 00              push        0
  10005735: 8D 86 C0 00 00 00  lea         eax,[esi+000000C0h]
  1000573B: 6A 02              push        2
  1000573D: 50                 push        eax
  1000573E: FF D3              call        ebx
  10005740: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  10005744: 50                 push        eax
  10005745: 51                 push        ecx
  10005746: FF D3              call        ebx
  10005748: 50                 push        eax
  10005749: FF 15 4C C0 00 10  call        dword ptr ds:[1000C04Ch]    ; KERNEL32.dll!DuplicateHandle
  1000574F: 85 C0              test        eax,eax
  10005751: 5B                 pop         ebx
  10005752: 75 23              jne         10005777
  10005754: E8 A7 49 00 00     call        1000A100
  10005759: 57                 push        edi
  1000575A: 8B F0              mov         esi,eax
  1000575C: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005762: 8B C6              mov         eax,esi
  10005764: 5F                 pop         edi
  10005765: 5E                 pop         esi
  10005766: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000576A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005771: 83 C4 10           add         esp,10h
  10005774: C2 04 00           ret         4
  10005777: C7 86 C4 00 00 00  mov         dword ptr [esi+000000C4h],1
            01 00 00 00
  10005781: FF 15 54 C0 00 10  call        dword ptr ds:[1000C054h]    ; KERNEL32.dll!GetCurrentThreadId
  10005787: 8B 16              mov         edx,dword ptr [esi]
  10005789: 8B CE              mov         ecx,esi
  1000578B: 89 86 C8 00 00 00  mov         dword ptr [esi+000000C8h],eax
  10005791: FF 52 64           call        dword ptr [edx+64h]
  10005794: 84 C0              test        al,al
  10005796: 75 07              jne         1000579F
  10005798: 8B CE              mov         ecx,esi
  1000579A: E8 21 00 00 00     call        100057C0
  1000579F: 57                 push        edi
  100057A0: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100057A6: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100057AA: 5F                 pop         edi
  100057AB: 33 C0              xor         eax,eax
  100057AD: 5E                 pop         esi
  100057AE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100057B5: 83 C4 10           add         esp,10h
  100057B8: C2 04 00           ret         4
  100057BB: 90                 nop
  100057BC: 90                 nop
  100057BD: 90                 nop
  100057BE: 90                 nop
  100057BF: 90                 nop
  100057C0: 56                 push        esi
  100057C1: 8B F1              mov         esi,ecx
  100057C3: 8B 86 BC 00 00 00  mov         eax,dword ptr [esi+000000BCh]
  100057C9: 50                 push        eax
  100057CA: FF 15 70 C0 00 10  call        dword ptr ds:[1000C070h]    ; KERNEL32.dll!ResetEvent
  100057D0: 8B 8E C0 00 00 00  mov         ecx,dword ptr [esi+000000C0h]
  100057D6: 51                 push        ecx
  100057D7: FF 15 58 C0 00 10  call        dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  100057DD: 8B 96 C0 00 00 00  mov         edx,dword ptr [esi+000000C0h]
  100057E3: 52                 push        edx
  100057E4: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  100057EA: C7 86 C4 00 00 00  mov         dword ptr [esi+000000C4h],2
            02 00 00 00
  100057F4: C7 86 C0 00 00 00  mov         dword ptr [esi+000000C0h],0
            00 00 00 00
  100057FE: 5E                 pop         esi
  100057FF: C3                 ret
  10005800: 53                 push        ebx
  10005801: 56                 push        esi
  10005802: 8B F1              mov         esi,ecx
  10005804: 8D 9E A4 00 00 00  lea         ebx,[esi+000000A4h]
  1000580A: 53                 push        ebx
  1000580B: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10005811: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  10005817: 85 C0              test        eax,eax
  10005819: 75 0F              jne         1000582A
  1000581B: 53                 push        ebx
  1000581C: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005822: 5E                 pop         esi
  10005823: B8 01 00 00 00     mov         eax,1
  10005828: 5B                 pop         ebx
  10005829: C3                 ret
  1000582A: 8B 86 BC 00 00 00  mov         eax,dword ptr [esi+000000BCh]
  10005830: 57                 push        edi
  10005831: 8B 3D 58 C0 00 10  mov         edi,dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  10005837: 50                 push        eax
  10005838: FF D7              call        edi
  1000583A: 8B 86 C0 00 00 00  mov         eax,dword ptr [esi+000000C0h]
  10005840: 85 C0              test        eax,eax
  10005842: 74 10              je          10005854
  10005844: 50                 push        eax
  10005845: FF D7              call        edi
  10005847: 8B 8E C0 00 00 00  mov         ecx,dword ptr [esi+000000C0h]
  1000584D: 51                 push        ecx
  1000584E: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  10005854: 53                 push        ebx
  10005855: C7 86 C4 00 00 00  mov         dword ptr [esi+000000C4h],0
            00 00 00 00
  1000585F: C7 86 C8 00 00 00  mov         dword ptr [esi+000000C8h],0
            00 00 00 00
  10005869: C7 86 C0 00 00 00  mov         dword ptr [esi+000000C0h],0
            00 00 00 00
  10005873: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005879: 5F                 pop         edi
  1000587A: 5E                 pop         esi
  1000587B: 33 C0              xor         eax,eax
  1000587D: 5B                 pop         ebx
  1000587E: C3                 ret
  1000587F: 90                 nop
  10005880: 6A FF              push        0FFFFFFFFh
  10005882: 68 88 BB 00 10     push        1000BB88h
  10005887: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000588D: 50                 push        eax
  1000588E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10005895: 83 EC 0C           sub         esp,0Ch
  10005898: 53                 push        ebx
  10005899: 55                 push        ebp
  1000589A: 56                 push        esi
  1000589B: 8B F1              mov         esi,ecx
  1000589D: 57                 push        edi
  1000589E: 8D BE A4 00 00 00  lea         edi,[esi+000000A4h]
  100058A4: 8B DF              mov         ebx,edi
  100058A6: 53                 push        ebx
  100058A7: 89 5C 24 14        mov         dword ptr [esp+14h],ebx
  100058AB: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100058B1: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  100058B7: 8B 2D 28 C0 00 10  mov         ebp,dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100058BD: 83 F8 02           cmp         eax,2
  100058C0: C7 44 24 24 00 00  mov         dword ptr [esp+24h],0
            00 00
  100058C8: 75 42              jne         1000590C
  100058CA: 57                 push        edi
  100058CB: FF D5              call        ebp
  100058CD: 8B 86 BC 00 00 00  mov         eax,dword ptr [esi+000000BCh]
  100058D3: 8B 8E D0 00 00 00  mov         ecx,dword ptr [esi+000000D0h]
  100058D9: 6A FF              push        0FFFFFFFFh
  100058DB: 8D 54 24 18        lea         edx,[esp+18h]
  100058DF: 6A 00              push        0
  100058E1: 52                 push        edx
  100058E2: 6A 02              push        2
  100058E4: 89 44 24 24        mov         dword ptr [esp+24h],eax
  100058E8: 89 4C 24 28        mov         dword ptr [esp+28h],ecx
  100058EC: FF 15 5C C0 00 10  call        dword ptr ds:[1000C05Ch]    ; KERNEL32.dll!WaitForMultipleObjects
  100058F2: 57                 push        edi
  100058F3: 8B D8              mov         ebx,eax
  100058F5: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100058FB: 85 DB              test        ebx,ebx
  100058FD: 75 32              jne         10005931
  100058FF: 83 BE C4 00 00 00  cmp         dword ptr [esi+000000C4h],2
            02
  10005906: 74 C2              je          100058CA
  10005908: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1000590C: 8B 8E CC 00 00 00  mov         ecx,dword ptr [esi+000000CCh]
  10005912: 53                 push        ebx
  10005913: 41                 inc         ecx
  10005914: 89 8E CC 00 00 00  mov         dword ptr [esi+000000CCh],ecx
  1000591A: FF D5              call        ebp
  1000591C: 5F                 pop         edi
  1000591D: 5E                 pop         esi
  1000591E: 5D                 pop         ebp
  1000591F: 33 C0              xor         eax,eax
  10005921: 5B                 pop         ebx
  10005922: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10005926: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000592D: 83 C4 18           add         esp,18h
  10005930: C3                 ret
  10005931: 83 FB 01           cmp         ebx,1
  10005934: 74 47              je          1000597D
  10005936: 83 FB FF           cmp         ebx,0FFFFFFFFh
  10005939: 74 1F              je          1000595A
  1000593B: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000593F: 50                 push        eax
  10005940: FF D5              call        ebp
  10005942: 5F                 pop         edi
  10005943: 5E                 pop         esi
  10005944: 5D                 pop         ebp
  10005945: B8 FF FF 00 80     mov         eax,8000FFFFh
  1000594A: 5B                 pop         ebx
  1000594B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000594F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005956: 83 C4 18           add         esp,18h
  10005959: C3                 ret
  1000595A: E8 A1 47 00 00     call        1000A100
  1000595F: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10005963: 8B F0              mov         esi,eax
  10005965: 51                 push        ecx
  10005966: FF D5              call        ebp
  10005968: 8B C6              mov         eax,esi
  1000596A: 5F                 pop         edi
  1000596B: 5E                 pop         esi
  1000596C: 5D                 pop         ebp
  1000596D: 5B                 pop         ebx
  1000596E: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10005972: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005979: 83 C4 18           add         esp,18h
  1000597C: C3                 ret
  1000597D: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10005981: 52                 push        edx
  10005982: FF D5              call        ebp
  10005984: 8B 4C 24 1C        mov         ecx,dword ptr [esp+1Ch]
  10005988: 5F                 pop         edi
  10005989: 5E                 pop         esi
  1000598A: 5D                 pop         ebp
  1000598B: B8 23 02 04 80     mov         eax,80040223h
  10005990: 5B                 pop         ebx
  10005991: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005998: 83 C4 18           add         esp,18h
  1000599B: C3                 ret
  1000599C: 90                 nop
  1000599D: 90                 nop
  1000599E: 90                 nop
  1000599F: 90                 nop
  100059A0: 56                 push        esi
  100059A1: 8B F1              mov         esi,ecx
  100059A3: 57                 push        edi
  100059A4: 8D BE A4 00 00 00  lea         edi,[esi+000000A4h]
  100059AA: 57                 push        edi
  100059AB: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100059B1: 8B 86 CC 00 00 00  mov         eax,dword ptr [esi+000000CCh]
  100059B7: 48                 dec         eax
  100059B8: 89 86 CC 00 00 00  mov         dword ptr [esi+000000CCh],eax
  100059BE: 75 11              jne         100059D1
  100059C0: 8B 86 C4 00 00 00  mov         eax,dword ptr [esi+000000C4h]
  100059C6: 85 C0              test        eax,eax
  100059C8: 74 07              je          100059D1
  100059CA: 8B CE              mov         ecx,esi
  100059CC: E8 EF FD FF FF     call        100057C0
  100059D1: 57                 push        edi
  100059D2: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100059D8: 5F                 pop         edi
  100059D9: 5E                 pop         esi
  100059DA: C3                 ret
  100059DB: 90                 nop
  100059DC: 90                 nop
  100059DD: 90                 nop
  100059DE: 90                 nop
  100059DF: 90                 nop
  100059E0: 53                 push        ebx
  100059E1: 56                 push        esi
  100059E2: 8B F1              mov         esi,ecx
  100059E4: 57                 push        edi
  100059E5: 8D BE A4 00 00 00  lea         edi,[esi+000000A4h]
  100059EB: 57                 push        edi
  100059EC: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100059F2: 8B 8E CC 00 00 00  mov         ecx,dword ptr [esi+000000CCh]
  100059F8: 57                 push        edi
  100059F9: 85 C9              test        ecx,ecx
  100059FB: 0F 97 C3           seta        bl
  100059FE: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005A04: 5F                 pop         edi
  10005A05: 8A C3              mov         al,bl
  10005A07: 5E                 pop         esi
  10005A08: 5B                 pop         ebx
  10005A09: C3                 ret
  10005A0A: 90                 nop
  10005A0B: 90                 nop
  10005A0C: 90                 nop
  10005A0D: 90                 nop
  10005A0E: 90                 nop
  10005A0F: 90                 nop
  10005A10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10005A14: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10005A18: 89 81 D4 00 00 00  mov         dword ptr [ecx+000000D4h],eax
  10005A1E: 89 91 D0 00 00 00  mov         dword ptr [ecx+000000D0h],edx
  10005A24: C2 08 00           ret         8
  10005A27: 90                 nop
  10005A28: 90                 nop
  10005A29: 90                 nop
  10005A2A: 90                 nop
  10005A2B: 90                 nop
  10005A2C: 90                 nop
  10005A2D: 90                 nop
  10005A2E: 90                 nop
  10005A2F: 90                 nop
  10005A30: 56                 push        esi
  10005A31: 8B F1              mov         esi,ecx
  10005A33: 8B 86 D0 00 00 00  mov         eax,dword ptr [esi+000000D0h]
  10005A39: 85 C0              test        eax,eax
  10005A3B: 74 1A              je          10005A57
  10005A3D: 8B 8E D4 00 00 00  mov         ecx,dword ptr [esi+000000D4h]
  10005A43: 85 C9              test        ecx,ecx
  10005A45: 74 10              je          10005A57
  10005A47: 50                 push        eax
  10005A48: FF 15 70 C0 00 10  call        dword ptr ds:[1000C070h]    ; KERNEL32.dll!ResetEvent
  10005A4E: 8B CE              mov         ecx,esi
  10005A50: E8 0B EA FF FF     call        10004460
  10005A55: 5E                 pop         esi
  10005A56: C3                 ret
  10005A57: B8 05 40 00 80     mov         eax,80004005h
  10005A5C: 5E                 pop         esi
  10005A5D: C3                 ret
  10005A5E: 90                 nop
  10005A5F: 90                 nop
  10005A60: 56                 push        esi
  10005A61: 8B F1              mov         esi,ecx
  10005A63: 8B 86 D0 00 00 00  mov         eax,dword ptr [esi+000000D0h]
  10005A69: 50                 push        eax
  10005A6A: FF 15 58 C0 00 10  call        dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  10005A70: 8B CE              mov         ecx,esi
  10005A72: E8 09 EA FF FF     call        10004480
  10005A77: 5E                 pop         esi
  10005A78: C3                 ret
  10005A79: 90                 nop
  10005A7A: 90                 nop
  10005A7B: 90                 nop
  10005A7C: 90                 nop
  10005A7D: 90                 nop
  10005A7E: 90                 nop
  10005A7F: 90                 nop
  10005A80: 56                 push        esi
  10005A81: 8B F1              mov         esi,ecx
  10005A83: 8B 86 D0 00 00 00  mov         eax,dword ptr [esi+000000D0h]
  10005A89: 50                 push        eax
  10005A8A: FF 15 58 C0 00 10  call        dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  10005A90: 8B CE              mov         ecx,esi
  10005A92: E8 19 EA FF FF     call        100044B0
  10005A97: 5E                 pop         esi
  10005A98: C3                 ret
  10005A99: 90                 nop
  10005A9A: 90                 nop
  10005A9B: 90                 nop
  10005A9C: 90                 nop
  10005A9D: 90                 nop
  10005A9E: 90                 nop
  10005A9F: 90                 nop
  10005AA0: 56                 push        esi
  10005AA1: 8B F1              mov         esi,ecx
  10005AA3: 8B 86 D0 00 00 00  mov         eax,dword ptr [esi+000000D0h]
  10005AA9: 50                 push        eax
  10005AAA: FF 15 70 C0 00 10  call        dword ptr ds:[1000C070h]    ; KERNEL32.dll!ResetEvent
  10005AB0: 8B CE              mov         ecx,esi
  10005AB2: E8 19 EA FF FF     call        100044D0
  10005AB7: 5E                 pop         esi
  10005AB8: C3                 ret
  10005AB9: 90                 nop
  10005ABA: 90                 nop
  10005ABB: 90                 nop
  10005ABC: 90                 nop
  10005ABD: 90                 nop
  10005ABE: 90                 nop
  10005ABF: 90                 nop
  10005AC0: 6A FF              push        0FFFFFFFFh
  10005AC2: 68 A8 BB 00 10     push        1000BBA8h
  10005AC7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10005ACD: 50                 push        eax
  10005ACE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10005AD5: 83 EC 48           sub         esp,48h
  10005AD8: 8B 44 24 58        mov         eax,dword ptr [esp+58h]
  10005ADC: 56                 push        esi
  10005ADD: 57                 push        edi
  10005ADE: 8B F1              mov         esi,ecx
  10005AE0: 6A 00              push        0
  10005AE2: 50                 push        eax
  10005AE3: 8D 4C 24 10        lea         ecx,[esp+10h]
  10005AE7: E8 A4 22 00 00     call        10007D90
  10005AEC: 8D 4C 24 08        lea         ecx,[esp+8]
  10005AF0: C7 44 24 58 00 00  mov         dword ptr [esp+58h],0
            00 00
  10005AF8: 51                 push        ecx
  10005AF9: 8B CE              mov         ecx,esi
  10005AFB: E8 A0 00 00 00     call        10005BA0
  10005B00: 8B F8              mov         edi,eax
  10005B02: 85 FF              test        edi,edi
  10005B04: 7D 26              jge         10005B2C
  10005B06: 8D 4C 24 08        lea         ecx,[esp+8]
  10005B0A: C7 44 24 58 FF FF  mov         dword ptr [esp+58h],0FFFFFFFFh
            FF FF
  10005B12: E8 29 22 00 00     call        10007D40
  10005B17: 8B C7              mov         eax,edi
  10005B19: 5F                 pop         edi
  10005B1A: 5E                 pop         esi
  10005B1B: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  10005B1F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005B26: 83 C4 54           add         esp,54h
  10005B29: C2 1C 00           ret         1Ch
  10005B2C: 8B 44 24 78        mov         eax,dword ptr [esp+78h]
  10005B30: 8B 4C 24 74        mov         ecx,dword ptr [esp+74h]
  10005B34: 8B 16              mov         edx,dword ptr [esi]
  10005B36: 50                 push        eax
  10005B37: 8B 44 24 74        mov         eax,dword ptr [esp+74h]
  10005B3B: 51                 push        ecx
  10005B3C: 8B 4C 24 74        mov         ecx,dword ptr [esp+74h]
  10005B40: 50                 push        eax
  10005B41: 8B 44 24 74        mov         eax,dword ptr [esp+74h]
  10005B45: 51                 push        ecx
  10005B46: 8B 4C 24 74        mov         ecx,dword ptr [esp+74h]
  10005B4A: 50                 push        eax
  10005B4B: 51                 push        ecx
  10005B4C: 8B CE              mov         ecx,esi
  10005B4E: FF 52 58           call        dword ptr [edx+58h]
  10005B51: 8B F0              mov         esi,eax
  10005B53: C7 44 24 58 FF FF  mov         dword ptr [esp+58h],0FFFFFFFFh
            FF FF
  10005B5B: 85 F6              test        esi,esi
  10005B5D: 8D 4C 24 08        lea         ecx,[esp+8]
  10005B61: 7D 1A              jge         10005B7D
  10005B63: E8 D8 21 00 00     call        10007D40
  10005B68: 8B C6              mov         eax,esi
  10005B6A: 5F                 pop         edi
  10005B6B: 5E                 pop         esi
  10005B6C: 8B 4C 24 48        mov         ecx,dword ptr [esp+48h]
  10005B70: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005B77: 83 C4 54           add         esp,54h
  10005B7A: C2 1C 00           ret         1Ch
  10005B7D: E8 BE 21 00 00     call        10007D40
  10005B82: 8B 4C 24 50        mov         ecx,dword ptr [esp+50h]
  10005B86: 5F                 pop         edi
  10005B87: 33 C0              xor         eax,eax
  10005B89: 5E                 pop         esi
  10005B8A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005B91: 83 C4 54           add         esp,54h
  10005B94: C2 1C 00           ret         1Ch
  10005B97: 90                 nop
  10005B98: 90                 nop
  10005B99: 90                 nop
  10005B9A: 90                 nop
  10005B9B: 90                 nop
  10005B9C: 90                 nop
  10005B9D: 90                 nop
  10005B9E: 90                 nop
  10005B9F: 90                 nop
  10005BA0: 6A FF              push        0FFFFFFFFh
  10005BA2: 68 C8 BB 00 10     push        1000BBC8h
  10005BA7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10005BAD: 50                 push        eax
  10005BAE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10005BB5: 51                 push        ecx
  10005BB6: 56                 push        esi
  10005BB7: 8B F1              mov         esi,ecx
  10005BB9: 57                 push        edi
  10005BBA: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10005BBD: 85 C0              test        eax,eax
  10005BBF: 75 18              jne         10005BD9
  10005BC1: 5F                 pop         edi
  10005BC2: B8 09 02 04 80     mov         eax,80040209h
  10005BC7: 5E                 pop         esi
  10005BC8: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10005BCC: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005BD3: 83 C4 10           add         esp,10h
  10005BD6: C2 04 00           ret         4
  10005BD9: C7 44 24 08 00 00  mov         dword ptr [esp+8],0
            00 00
  10005BE1: 8B 08              mov         ecx,dword ptr [eax]
  10005BE3: 8D 54 24 08        lea         edx,[esp+8]
  10005BE7: 52                 push        edx
  10005BE8: 68 38 D6 00 10     push        1000D638h
  10005BED: 50                 push        eax
  10005BEE: C7 44 24 20 00 00  mov         dword ptr [esp+20h],0
            00 00
  10005BF6: FF 11              call        dword ptr [ecx]
  10005BF8: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10005BFC: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10005C00: 85 C0              test        eax,eax
  10005C02: 74 4A              je          10005C4E
  10005C04: 8B 08              mov         ecx,dword ptr [eax]
  10005C06: 57                 push        edi
  10005C07: 50                 push        eax
  10005C08: FF 51 0C           call        dword ptr [ecx+0Ch]
  10005C0B: 85 C0              test        eax,eax
  10005C0D: 75 3F              jne         10005C4E
  10005C0F: 57                 push        edi
  10005C10: 8B CE              mov         ecx,esi
  10005C12: E8 79 00 00 00     call        10005C90
  10005C17: 8B F0              mov         esi,eax
  10005C19: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10005C1D: 85 F6              test        esi,esi
  10005C1F: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  10005C27: 7D 06              jge         10005C2F
  10005C29: 85 C0              test        eax,eax
  10005C2B: 74 41              je          10005C6E
  10005C2D: EB 39              jmp         10005C68
  10005C2F: 85 C0              test        eax,eax
  10005C31: 74 06              je          10005C39
  10005C33: 8B 08              mov         ecx,dword ptr [eax]
  10005C35: 50                 push        eax
  10005C36: FF 51 08           call        dword ptr [ecx+8]
  10005C39: 5F                 pop         edi
  10005C3A: 33 C0              xor         eax,eax
  10005C3C: 5E                 pop         esi
  10005C3D: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10005C41: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005C48: 83 C4 10           add         esp,10h
  10005C4B: C2 04 00           ret         4
  10005C4E: 57                 push        edi
  10005C4F: 8B CE              mov         ecx,esi
  10005C51: E8 0A 01 00 00     call        10005D60
  10005C56: 8B F0              mov         esi,eax
  10005C58: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10005C5C: 85 C0              test        eax,eax
  10005C5E: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  10005C66: 74 06              je          10005C6E
  10005C68: 8B 10              mov         edx,dword ptr [eax]
  10005C6A: 50                 push        eax
  10005C6B: FF 52 08           call        dword ptr [edx+8]
  10005C6E: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10005C72: 8B C6              mov         eax,esi
  10005C74: 5F                 pop         edi
  10005C75: 5E                 pop         esi
  10005C76: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005C7D: 83 C4 10           add         esp,10h
  10005C80: C2 04 00           ret         4
  10005C83: 90                 nop
  10005C84: 90                 nop
  10005C85: 90                 nop
  10005C86: 90                 nop
  10005C87: 90                 nop
  10005C88: 90                 nop
  10005C89: 90                 nop
  10005C8A: 90                 nop
  10005C8B: 90                 nop
  10005C8C: 90                 nop
  10005C8D: 90                 nop
  10005C8E: 90                 nop
  10005C8F: 90                 nop
  10005C90: 83 EC 10           sub         esp,10h
  10005C93: 53                 push        ebx
  10005C94: 56                 push        esi
  10005C95: 8B F1              mov         esi,ecx
  10005C97: 33 DB              xor         ebx,ebx
  10005C99: 3B F3              cmp         esi,ebx
  10005C9B: 57                 push        edi
  10005C9C: 74 05              je          10005CA3
  10005C9E: 8D 4E 0C           lea         ecx,[esi+0Ch]
  10005CA1: EB 02              jmp         10005CA5
  10005CA3: 33 C9              xor         ecx,ecx
  10005CA5: 8B 46 18           mov         eax,dword ptr [esi+18h]
  10005CA8: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  10005CAC: 57                 push        edi
  10005CAD: 51                 push        ecx
  10005CAE: 8B 10              mov         edx,dword ptr [eax]
  10005CB0: 50                 push        eax
  10005CB1: FF 52 10           call        dword ptr [edx+10h]
  10005CB4: 3B C3              cmp         eax,ebx
  10005CB6: 0F 8C 9A 00 00 00  jl          10005D56
  10005CBC: 8B 06              mov         eax,dword ptr [esi]
  10005CBE: 57                 push        edi
  10005CBF: 8B CE              mov         ecx,esi
  10005CC1: FF 50 24           call        dword ptr [eax+24h]
  10005CC4: 3B C3              cmp         eax,ebx
  10005CC6: 0F 8C 8A 00 00 00  jl          10005D56
  10005CCC: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  10005CD2: 3B C3              cmp         eax,ebx
  10005CD4: 74 7E              je          10005D54
  10005CD6: 8D 54 24 0C        lea         edx,[esp+0Ch]
  10005CDA: 89 5C 24 14        mov         dword ptr [esp+14h],ebx
  10005CDE: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  10005CE2: 89 5C 24 18        mov         dword ptr [esp+18h],ebx
  10005CE6: 89 5C 24 0C        mov         dword ptr [esp+0Ch],ebx
  10005CEA: 8B 08              mov         ecx,dword ptr [eax]
  10005CEC: 52                 push        edx
  10005CED: 50                 push        eax
  10005CEE: FF 51 14           call        dword ptr [ecx+14h]
  10005CF1: 39 5C 24 14        cmp         dword ptr [esp+14h],ebx
  10005CF5: 75 08              jne         10005CFF
  10005CF7: C7 44 24 14 01 00  mov         dword ptr [esp+14h],1
            00 00
  10005CFF: 8B 86 98 00 00 00  mov         eax,dword ptr [esi+00000098h]
  10005D05: 50                 push        eax
  10005D06: 8B 08              mov         ecx,dword ptr [eax]
  10005D08: FF 51 18           call        dword ptr [ecx+18h]
  10005D0B: 3B C3              cmp         eax,ebx
  10005D0D: 7C 47              jl          10005D56
  10005D0F: 8B 8E 98 00 00 00  mov         ecx,dword ptr [esi+00000098h]
  10005D15: 8B 16              mov         edx,dword ptr [esi]
  10005D17: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10005D1B: 50                 push        eax
  10005D1C: 51                 push        ecx
  10005D1D: 8B CE              mov         ecx,esi
  10005D1F: FF 52 3C           call        dword ptr [edx+3Ch]
  10005D22: 3B C3              cmp         eax,ebx
  10005D24: 7C 30              jl          10005D56
  10005D26: 8B 86 98 00 00 00  mov         eax,dword ptr [esi+00000098h]
  10005D2C: 50                 push        eax
  10005D2D: 8B 10              mov         edx,dword ptr [eax]
  10005D2F: FF 52 14           call        dword ptr [edx+14h]
  10005D32: 3B C3              cmp         eax,ebx
  10005D34: 7C 20              jl          10005D56
  10005D36: 8B 96 D8 00 00 00  mov         edx,dword ptr [esi+000000D8h]
  10005D3C: 8B 86 9C 00 00 00  mov         eax,dword ptr [esi+0000009Ch]
  10005D42: 52                 push        edx
  10005D43: 8B 96 98 00 00 00  mov         edx,dword ptr [esi+00000098h]
  10005D49: 8B 08              mov         ecx,dword ptr [eax]
  10005D4B: 52                 push        edx
  10005D4C: 50                 push        eax
  10005D4D: FF 51 10           call        dword ptr [ecx+10h]
  10005D50: 3B C3              cmp         eax,ebx
  10005D52: 7C 02              jl          10005D56
  10005D54: 33 C0              xor         eax,eax
  10005D56: 5F                 pop         edi
  10005D57: 5E                 pop         esi
  10005D58: 5B                 pop         ebx
  10005D59: 83 C4 10           add         esp,10h
  10005D5C: C2 04 00           ret         4
  10005D5F: 90                 nop
  10005D60: 8B 81 D4 00 00 00  mov         eax,dword ptr [ecx+000000D4h]
  10005D66: 85 C0              test        eax,eax
  10005D68: 74 2D              je          10005D97
  10005D6A: 8B 91 D0 00 00 00  mov         edx,dword ptr [ecx+000000D0h]
  10005D70: 85 D2              test        edx,edx
  10005D72: 74 23              je          10005D97
  10005D74: 85 C9              test        ecx,ecx
  10005D76: 74 05              je          10005D7D
  10005D78: 83 C1 0C           add         ecx,0Ch
  10005D7B: EB 02              jmp         10005D7F
  10005D7D: 33 C9              xor         ecx,ecx
  10005D7F: 56                 push        esi
  10005D80: 8B 30              mov         esi,dword ptr [eax]
  10005D82: 6A 02              push        2
  10005D84: 52                 push        edx
  10005D85: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10005D89: 6A 00              push        0
  10005D8B: 52                 push        edx
  10005D8C: 6A 00              push        0
  10005D8E: 51                 push        ecx
  10005D8F: 50                 push        eax
  10005D90: FF 56 0C           call        dword ptr [esi+0Ch]
  10005D93: 5E                 pop         esi
  10005D94: C2 04 00           ret         4
  10005D97: B8 05 40 00 80     mov         eax,80004005h
  10005D9C: C2 04 00           ret         4
  10005D9F: 90                 nop
  10005DA0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10005DA4: 56                 push        esi
  10005DA5: 8B F1              mov         esi,ecx
  10005DA7: 50                 push        eax
  10005DA8: E8 83 E4 FF FF     call        10004230
  10005DAD: 85 C0              test        eax,eax
  10005DAF: 7C 1A              jl          10005DCB
  10005DB1: 8B 4E 28           mov         ecx,dword ptr [esi+28h]
  10005DB4: 8B 51 14           mov         edx,dword ptr [ecx+14h]
  10005DB7: 85 D2              test        edx,edx
  10005DB9: 74 10              je          10005DCB
  10005DBB: 8B B6 98 00 00 00  mov         esi,dword ptr [esi+00000098h]
  10005DC1: 85 F6              test        esi,esi
  10005DC3: 74 06              je          10005DCB
  10005DC5: 8B 16              mov         edx,dword ptr [esi]
  10005DC7: 56                 push        esi
  10005DC8: FF 52 14           call        dword ptr [edx+14h]
  10005DCB: 5E                 pop         esi
  10005DCC: C2 04 00           ret         4
  10005DCF: 90                 nop
  10005DD0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10005DD4: 6A FF              push        0FFFFFFFFh
  10005DD6: 50                 push        eax
  10005DD7: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  10005DDD: 85 C0              test        eax,eax
  10005DDF: 74 10              je          10005DF1
  10005DE1: 83 F8 FF           cmp         eax,0FFFFFFFFh
  10005DE4: 74 06              je          10005DEC
  10005DE6: B8 FF FF 00 80     mov         eax,8000FFFFh
  10005DEB: C3                 ret
  10005DEC: E9 0F 43 00 00     jmp         1000A100
  10005DF1: 33 C0              xor         eax,eax
  10005DF3: C3                 ret
  10005DF4: 90                 nop
  10005DF5: 90                 nop
  10005DF6: 90                 nop
  10005DF7: 90                 nop
  10005DF8: 90                 nop
  10005DF9: 90                 nop
  10005DFA: 90                 nop
  10005DFB: 90                 nop
  10005DFC: 90                 nop
  10005DFD: 90                 nop
  10005DFE: 90                 nop
  10005DFF: 90                 nop
  10005E00: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10005E04: 56                 push        esi
  10005E05: 8B F1              mov         esi,ecx
  10005E07: 57                 push        edi
  10005E08: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10005E0C: 50                 push        eax
  10005E0D: 51                 push        ecx
  10005E0E: 8B CE              mov         ecx,esi
  10005E10: E8 8B 1D 00 00     call        10007BA0
  10005E15: 8D 56 10           lea         edx,[esi+10h]
  10005E18: 52                 push        edx
  10005E19: FF 15 38 C0 00 10  call        dword ptr ds:[1000C038h]    ; KERNEL32.dll!InitializeCriticalSection
  10005E1F: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10005E23: 33 FF              xor         edi,edi
  10005E25: 89 7E 28           mov         dword ptr [esi+28h],edi
  10005E28: 89 7E 2C           mov         dword ptr [esi+2Ch],edi
  10005E2B: 89 46 5C           mov         dword ptr [esi+5Ch],eax
  10005E2E: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  10005E32: 3B C7              cmp         eax,edi
  10005E34: 89 7E 30           mov         dword ptr [esi+30h],edi
  10005E37: 89 7E 34           mov         dword ptr [esi+34h],edi
  10005E3A: 89 7E 38           mov         dword ptr [esi+38h],edi
  10005E3D: 89 7E 3C           mov         dword ptr [esi+3Ch],edi
  10005E40: 89 7E 40           mov         dword ptr [esi+40h],edi
  10005E43: 89 7E 44           mov         dword ptr [esi+44h],edi
  10005E46: 89 7E 48           mov         dword ptr [esi+48h],edi
  10005E49: 89 7E 4C           mov         dword ptr [esi+4Ch],edi
  10005E4C: 89 7E 50           mov         dword ptr [esi+50h],edi
  10005E4F: 89 7E 54           mov         dword ptr [esi+54h],edi
  10005E52: 89 7E 58           mov         dword ptr [esi+58h],edi
  10005E55: 74 1F              je          10005E76
  10005E57: 57                 push        edi
  10005E58: 68 FF FF FF 7F     push        7FFFFFFFh
  10005E5D: 57                 push        edi
  10005E5E: 57                 push        edi
  10005E5F: FF 15 64 C0 00 10  call        dword ptr ds:[1000C064h]    ; KERNEL32.dll!CreateSemaphoreA
  10005E65: 3B C7              cmp         eax,edi
  10005E67: 89 46 30           mov         dword ptr [esi+30h],eax
  10005E6A: 75 0A              jne         10005E76
  10005E6C: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10005E70: C7 01 0E 00 07 80  mov         dword ptr [ecx],8007000Eh
  10005E76: 8B C6              mov         eax,esi
  10005E78: 5F                 pop         edi
  10005E79: 5E                 pop         esi
  10005E7A: C2 14 00           ret         14h
  10005E7D: 90                 nop
  10005E7E: 90                 nop
  10005E7F: 90                 nop
  10005E80: 6A FF              push        0FFFFFFFFh
  10005E82: 68 0F BC 00 10     push        1000BC0Fh
  10005E87: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10005E8D: 50                 push        eax
  10005E8E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10005E95: 51                 push        ecx
  10005E96: 56                 push        esi
  10005E97: 8B F1              mov         esi,ecx
  10005E99: 89 74 24 04        mov         dword ptr [esp+4],esi
  10005E9D: 8B 46 30           mov         eax,dword ptr [esi+30h]
  10005EA0: C7 44 24 10 01 00  mov         dword ptr [esp+10h],1
            00 00
  10005EA8: 85 C0              test        eax,eax
  10005EAA: 74 07              je          10005EB3
  10005EAC: 50                 push        eax
  10005EAD: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  10005EB3: 8B 46 58           mov         eax,dword ptr [esi+58h]
  10005EB6: 85 C0              test        eax,eax
  10005EB8: 74 06              je          10005EC0
  10005EBA: 8B 08              mov         ecx,dword ptr [eax]
  10005EBC: 50                 push        eax
  10005EBD: FF 51 08           call        dword ptr [ecx+8]
  10005EC0: 85 F6              test        esi,esi
  10005EC2: 74 05              je          10005EC9
  10005EC4: 8D 46 10           lea         eax,[esi+10h]
  10005EC7: EB 02              jmp         10005ECB
  10005EC9: 33 C0              xor         eax,eax
  10005ECB: 50                 push        eax
  10005ECC: FF 15 3C C0 00 10  call        dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  10005ED2: 85 F6              test        esi,esi
  10005ED4: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  10005EDC: 74 05              je          10005EE3
  10005EDE: 8D 4E 04           lea         ecx,[esi+4]
  10005EE1: EB 02              jmp         10005EE5
  10005EE3: 33 C9              xor         ecx,ecx
  10005EE5: E8 66 1C 00 00     call        10007B50
  10005EEA: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10005EEE: 5E                 pop         esi
  10005EEF: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10005EF6: 83 C4 10           add         esp,10h
  10005EF9: C3                 ret
  10005EFA: 90                 nop
  10005EFB: 90                 nop
  10005EFC: 90                 nop
  10005EFD: 90                 nop
  10005EFE: 90                 nop
  10005EFF: 90                 nop
  10005F00: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10005F04: 56                 push        esi
  10005F05: 57                 push        edi
  10005F06: B9 04 00 00 00     mov         ecx,4
  10005F0B: BF 48 DC 00 10     mov         edi,1000DC48h
  10005F10: 8B F0              mov         esi,eax
  10005F12: 33 D2              xor         edx,edx
  10005F14: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10005F18: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10005F1A: 74 2C              je          10005F48
  10005F1C: 53                 push        ebx
  10005F1D: B9 04 00 00 00     mov         ecx,4
  10005F22: BF 38 DC 00 10     mov         edi,1000DC38h
  10005F27: 8B F0              mov         esi,eax
  10005F29: 33 DB              xor         ebx,ebx
  10005F2B: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10005F2D: 5B                 pop         ebx
  10005F2E: 75 07              jne         10005F37
  10005F30: 8B 4A 5C           mov         ecx,dword ptr [edx+5Ch]
  10005F33: 85 C9              test        ecx,ecx
  10005F35: 75 11              jne         10005F48
  10005F37: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10005F3B: 51                 push        ecx
  10005F3C: 50                 push        eax
  10005F3D: 52                 push        edx
  10005F3E: E8 BD 1C 00 00     call        10007C00
  10005F43: 5F                 pop         edi
  10005F44: 5E                 pop         esi
  10005F45: C2 0C 00           ret         0Ch
  10005F48: 85 D2              test        edx,edx
  10005F4A: 74 13              je          10005F5F
  10005F4C: 8D 42 0C           lea         eax,[edx+0Ch]
  10005F4F: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10005F53: 52                 push        edx
  10005F54: 50                 push        eax
  10005F55: E8 56 1D 00 00     call        10007CB0
  10005F5A: 5F                 pop         edi
  10005F5B: 5E                 pop         esi
  10005F5C: C2 0C 00           ret         0Ch
  10005F5F: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10005F63: 33 C0              xor         eax,eax
  10005F65: 52                 push        edx
  10005F66: 50                 push        eax
  10005F67: E8 44 1D 00 00     call        10007CB0
  10005F6C: 5F                 pop         edi
  10005F6D: 5E                 pop         esi
  10005F6E: C2 0C 00           ret         0Ch
  10005F71: 90                 nop
  10005F72: 90                 nop
  10005F73: 90                 nop
  10005F74: 90                 nop
  10005F75: 90                 nop
  10005F76: 90                 nop
  10005F77: 90                 nop
  10005F78: 90                 nop
  10005F79: 90                 nop
  10005F7A: 90                 nop
  10005F7B: 90                 nop
  10005F7C: 90                 nop
  10005F7D: 90                 nop
  10005F7E: 90                 nop
  10005F7F: 90                 nop
  10005F80: 53                 push        ebx
  10005F81: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10005F85: 55                 push        ebp
  10005F86: 56                 push        esi
  10005F87: 85 DB              test        ebx,ebx
  10005F89: 57                 push        edi
  10005F8A: 75 0C              jne         10005F98
  10005F8C: 5F                 pop         edi
  10005F8D: 5E                 pop         esi
  10005F8E: 5D                 pop         ebp
  10005F8F: B8 03 40 00 80     mov         eax,80004003h
  10005F94: 5B                 pop         ebx
  10005F95: C2 0C 00           ret         0Ch
  10005F98: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10005F9C: 85 FF              test        edi,edi
  10005F9E: 75 0C              jne         10005FAC
  10005FA0: 5F                 pop         edi
  10005FA1: 5E                 pop         esi
  10005FA2: 5D                 pop         ebp
  10005FA3: B8 03 40 00 80     mov         eax,80004003h
  10005FA8: 5B                 pop         ebx
  10005FA9: C2 0C 00           ret         0Ch
  10005FAC: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10005FB0: 8D 46 F4           lea         eax,[esi-0Ch]
  10005FB3: 85 C0              test        eax,eax
  10005FB5: 74 05              je          10005FBC
  10005FB7: 8D 6E 04           lea         ebp,[esi+4]
  10005FBA: EB 02              jmp         10005FBE
  10005FBC: 33 ED              xor         ebp,ebp
  10005FBE: 55                 push        ebp
  10005FBF: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10005FC5: 8B D7              mov         edx,edi
  10005FC7: 33 C9              xor         ecx,ecx
  10005FC9: 89 0A              mov         dword ptr [edx],ecx
  10005FCB: 89 4A 04           mov         dword ptr [edx+4],ecx
  10005FCE: 89 4A 08           mov         dword ptr [edx+8],ecx
  10005FD1: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  10005FD4: 8B 43 08           mov         eax,dword ptr [ebx+8]
  10005FD7: B9 01 00 00 00     mov         ecx,1
  10005FDC: 3B C1              cmp         eax,ecx
  10005FDE: 74 13              je          10005FF3
  10005FE0: 55                 push        ebp
  10005FE1: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10005FE7: 5F                 pop         edi
  10005FE8: 5E                 pop         esi
  10005FE9: 5D                 pop         ebp
  10005FEA: B8 0E 02 04 80     mov         eax,8004020Eh
  10005FEF: 5B                 pop         ebx
  10005FF0: C2 0C 00           ret         0Ch
  10005FF3: 8B 46 44           mov         eax,dword ptr [esi+44h]
  10005FF6: 85 C0              test        eax,eax
  10005FF8: 74 13              je          1000600D
  10005FFA: 55                 push        ebp
  10005FFB: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006001: 5F                 pop         edi
  10006002: 5E                 pop         esi
  10006003: 5D                 pop         ebp
  10006004: B8 0F 02 04 80     mov         eax,8004020Fh
  10006009: 5B                 pop         ebx
  1000600A: C2 0C 00           ret         0Ch
  1000600D: 8B 46 30           mov         eax,dword ptr [esi+30h]
  10006010: 8B 56 20           mov         edx,dword ptr [esi+20h]
  10006013: 3B C2              cmp         eax,edx
  10006015: 74 13              je          1000602A
  10006017: 55                 push        ebp
  10006018: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000601E: 5F                 pop         edi
  1000601F: 5E                 pop         esi
  10006020: 5D                 pop         ebp
  10006021: B8 10 02 04 80     mov         eax,80040210h
  10006026: 5B                 pop         ebx
  10006027: C2 0C 00           ret         0Ch
  1000602A: 8B 43 04           mov         eax,dword ptr [ebx+4]
  1000602D: 55                 push        ebp
  1000602E: 89 46 34           mov         dword ptr [esi+34h],eax
  10006031: 89 47 04           mov         dword ptr [edi+4],eax
  10006034: 8B 03              mov         eax,dword ptr [ebx]
  10006036: 89 46 2C           mov         dword ptr [esi+2Ch],eax
  10006039: 89 07              mov         dword ptr [edi],eax
  1000603B: 8B 43 08           mov         eax,dword ptr [ebx+8]
  1000603E: 89 46 38           mov         dword ptr [esi+38h],eax
  10006041: 89 47 08           mov         dword ptr [edi+8],eax
  10006044: 8B 5B 0C           mov         ebx,dword ptr [ebx+0Ch]
  10006047: 89 5E 3C           mov         dword ptr [esi+3Ch],ebx
  1000604A: 89 5F 0C           mov         dword ptr [edi+0Ch],ebx
  1000604D: 89 4E 40           mov         dword ptr [esi+40h],ecx
  10006050: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006056: 5F                 pop         edi
  10006057: 5E                 pop         esi
  10006058: 5D                 pop         ebp
  10006059: 33 C0              xor         eax,eax
  1000605B: 5B                 pop         ebx
  1000605C: C2 0C 00           ret         0Ch
  1000605F: 90                 nop
  10006060: 57                 push        edi
  10006061: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10006065: 85 FF              test        edi,edi
  10006067: 75 09              jne         10006072
  10006069: B8 03 40 00 80     mov         eax,80004003h
  1000606E: 5F                 pop         edi
  1000606F: C2 08 00           ret         8
  10006072: 53                 push        ebx
  10006073: 56                 push        esi
  10006074: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10006078: 8D 46 F4           lea         eax,[esi-0Ch]
  1000607B: 85 C0              test        eax,eax
  1000607D: 74 05              je          10006084
  1000607F: 8D 5E 04           lea         ebx,[esi+4]
  10006082: EB 02              jmp         10006086
  10006084: 33 DB              xor         ebx,ebx
  10006086: 53                 push        ebx
  10006087: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000608D: 8B 4E 34           mov         ecx,dword ptr [esi+34h]
  10006090: 53                 push        ebx
  10006091: 89 4F 04           mov         dword ptr [edi+4],ecx
  10006094: 8B 56 2C           mov         edx,dword ptr [esi+2Ch]
  10006097: 89 17              mov         dword ptr [edi],edx
  10006099: 8B 46 38           mov         eax,dword ptr [esi+38h]
  1000609C: 89 47 08           mov         dword ptr [edi+8],eax
  1000609F: 8B 4E 3C           mov         ecx,dword ptr [esi+3Ch]
  100060A2: 89 4F 0C           mov         dword ptr [edi+0Ch],ecx
  100060A5: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100060AB: 5E                 pop         esi
  100060AC: 5B                 pop         ebx
  100060AD: 33 C0              xor         eax,eax
  100060AF: 5F                 pop         edi
  100060B0: C2 08 00           ret         8
  100060B3: 90                 nop
  100060B4: 90                 nop
  100060B5: 90                 nop
  100060B6: 90                 nop
  100060B7: 90                 nop
  100060B8: 90                 nop
  100060B9: 90                 nop
  100060BA: 90                 nop
  100060BB: 90                 nop
  100060BC: 90                 nop
  100060BD: 90                 nop
  100060BE: 90                 nop
  100060BF: 90                 nop
  100060C0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  100060C4: 53                 push        ebx
  100060C5: 8B 1D 28 C0 00 10  mov         ebx,dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100060CB: 55                 push        ebp
  100060CC: 56                 push        esi
  100060CD: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  100060D1: 57                 push        edi
  100060D2: C7 00 00 00 00 00  mov         dword ptr [eax],0
  100060D8: 8D 46 F4           lea         eax,[esi-0Ch]
  100060DB: 85 C0              test        eax,eax
  100060DD: 74 05              je          100060E4
  100060DF: 8D 6E 04           lea         ebp,[esi+4]
  100060E2: EB 02              jmp         100060E6
  100060E4: 33 ED              xor         ebp,ebp
  100060E6: 55                 push        ebp
  100060E7: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100060ED: 8B 46 44           mov         eax,dword ptr [esi+44h]
  100060F0: 85 C0              test        eax,eax
  100060F2: 74 35              je          10006129
  100060F4: 8B 7E 1C           mov         edi,dword ptr [esi+1Ch]
  100060F7: 85 FF              test        edi,edi
  100060F9: 74 0F              je          1000610A
  100060FB: 8B 46 20           mov         eax,dword ptr [esi+20h]
  100060FE: 8B 4F 1C           mov         ecx,dword ptr [edi+1Ch]
  10006101: 48                 dec         eax
  10006102: 89 4E 1C           mov         dword ptr [esi+1Ch],ecx
  10006105: 89 46 20           mov         dword ptr [esi+20h],eax
  10006108: EB 03              jmp         1000610D
  1000610A: FF 46 28           inc         dword ptr [esi+28h]
  1000610D: 55                 push        ebp
  1000610E: FF D3              call        ebx
  10006110: 85 FF              test        edi,edi
  10006112: 75 24              jne         10006138
  10006114: F6 44 24 24 04     test        byte ptr [esp+24h],4
  10006119: 75 33              jne         1000614E
  1000611B: 8B 56 24           mov         edx,dword ptr [esi+24h]
  1000611E: 6A FF              push        0FFFFFFFFh
  10006120: 52                 push        edx
  10006121: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  10006127: EB AF              jmp         100060D8
  10006129: 55                 push        ebp
  1000612A: FF D3              call        ebx
  1000612C: 5F                 pop         edi
  1000612D: 5E                 pop         esi
  1000612E: 5D                 pop         ebp
  1000612F: B8 11 02 04 80     mov         eax,80040211h
  10006134: 5B                 pop         ebx
  10006135: C2 14 00           ret         14h
  10006138: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000613C: C7 47 44 01 00 00  mov         dword ptr [edi+44h],1
            00
  10006143: 89 38              mov         dword ptr [eax],edi
  10006145: 5F                 pop         edi
  10006146: 5E                 pop         esi
  10006147: 5D                 pop         ebp
  10006148: 33 C0              xor         eax,eax
  1000614A: 5B                 pop         ebx
  1000614B: C2 14 00           ret         14h
  1000614E: 5F                 pop         edi
  1000614F: 5E                 pop         esi
  10006150: 5D                 pop         ebp
  10006151: B8 2E 02 04 80     mov         eax,8004022Eh
  10006156: 5B                 pop         ebx
  10006157: C2 14 00           ret         14h
  1000615A: 90                 nop
  1000615B: 90                 nop
  1000615C: 90                 nop
  1000615D: 90                 nop
  1000615E: 90                 nop
  1000615F: 90                 nop
  10006160: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006166: 6A FF              push        0FFFFFFFFh
  10006168: 68 28 BC 00 10     push        1000BC28h
  1000616D: 50                 push        eax
  1000616E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006175: 53                 push        ebx
  10006176: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1000617A: 56                 push        esi
  1000617B: 85 DB              test        ebx,ebx
  1000617D: 57                 push        edi
  1000617E: 75 19              jne         10006199
  10006180: B8 03 40 00 80     mov         eax,80004003h
  10006185: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006189: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006190: 5F                 pop         edi
  10006191: 5E                 pop         esi
  10006192: 5B                 pop         ebx
  10006193: 83 C4 0C           add         esp,0Ch
  10006196: C2 08 00           ret         8
  10006199: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  1000619D: C7 44 24 20 00 00  mov         dword ptr [esp+20h],0
            00 00
  100061A5: 8D 46 F4           lea         eax,[esi-0Ch]
  100061A8: 85 C0              test        eax,eax
  100061AA: 74 05              je          100061B1
  100061AC: 8D 7E 04           lea         edi,[esi+4]
  100061AF: EB 02              jmp         100061B3
  100061B1: 33 FF              xor         edi,edi
  100061B3: 57                 push        edi
  100061B4: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  100061B8: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100061BE: 8B 4E 1C           mov         ecx,dword ptr [esi+1Ch]
  100061C1: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  100061C9: 89 4B 1C           mov         dword ptr [ebx+1Ch],ecx
  100061CC: 8B 4E 20           mov         ecx,dword ptr [esi+20h]
  100061CF: 41                 inc         ecx
  100061D0: 89 5E 1C           mov         dword ptr [esi+1Ch],ebx
  100061D3: 89 4E 20           mov         dword ptr [esi+20h],ecx
  100061D6: 8B 46 28           mov         eax,dword ptr [esi+28h]
  100061D9: 85 C0              test        eax,eax
  100061DB: 74 08              je          100061E5
  100061DD: 8D 4E F4           lea         ecx,[esi-0Ch]
  100061E0: E8 2B 01 00 00     call        10006310
  100061E5: 8B 4E 48           mov         ecx,dword ptr [esi+48h]
  100061E8: 8B 46 20           mov         eax,dword ptr [esi+20h]
  100061EB: 85 C9              test        ecx,ecx
  100061ED: 74 1C              je          1000620B
  100061EF: 3B 46 30           cmp         eax,dword ptr [esi+30h]
  100061F2: 75 17              jne         1000620B
  100061F4: 8B 56 F4           mov         edx,dword ptr [esi-0Ch]
  100061F7: 8D 4E F4           lea         ecx,[esi-0Ch]
  100061FA: FF 52 10           call        dword ptr [edx+10h]
  100061FD: C7 46 48 00 00 00  mov         dword ptr [esi+48h],0
            00
  10006204: BB 01 00 00 00     mov         ebx,1
  10006209: EB 04              jmp         1000620F
  1000620B: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  1000620F: 57                 push        edi
  10006210: C7 44 24 18 FF FF  mov         dword ptr [esp+18h],0FFFFFFFFh
            FF FF
  10006218: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000621E: 8B 46 4C           mov         eax,dword ptr [esi+4Ch]
  10006221: 85 C0              test        eax,eax
  10006223: 74 06              je          1000622B
  10006225: 8B 08              mov         ecx,dword ptr [eax]
  10006227: 50                 push        eax
  10006228: FF 51 0C           call        dword ptr [ecx+0Ch]
  1000622B: 85 DB              test        ebx,ebx
  1000622D: 74 06              je          10006235
  1000622F: 8B 16              mov         edx,dword ptr [esi]
  10006231: 56                 push        esi
  10006232: FF 52 08           call        dword ptr [edx+8]
  10006235: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006239: 5F                 pop         edi
  1000623A: 5E                 pop         esi
  1000623B: 33 C0              xor         eax,eax
  1000623D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006244: 5B                 pop         ebx
  10006245: 83 C4 0C           add         esp,0Ch
  10006248: C2 08 00           ret         8
  1000624B: 90                 nop
  1000624C: 90                 nop
  1000624D: 90                 nop
  1000624E: 90                 nop
  1000624F: 90                 nop
  10006250: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006256: 6A FF              push        0FFFFFFFFh
  10006258: 68 48 BC 00 10     push        1000BC48h
  1000625D: 50                 push        eax
  1000625E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006265: 53                 push        ebx
  10006266: 56                 push        esi
  10006267: 57                 push        edi
  10006268: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1000626C: 8D 47 F4           lea         eax,[edi-0Ch]
  1000626F: 85 C0              test        eax,eax
  10006271: 74 05              je          10006278
  10006273: 8D 77 04           lea         esi,[edi+4]
  10006276: EB 02              jmp         1000627A
  10006278: 33 F6              xor         esi,esi
  1000627A: 56                 push        esi
  1000627B: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1000627F: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10006285: 8B 5C 24 20        mov         ebx,dword ptr [esp+20h]
  10006289: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10006291: 85 DB              test        ebx,ebx
  10006293: 74 06              je          1000629B
  10006295: 8B 0B              mov         ecx,dword ptr [ebx]
  10006297: 53                 push        ebx
  10006298: FF 51 04           call        dword ptr [ecx+4]
  1000629B: 8B 47 4C           mov         eax,dword ptr [edi+4Ch]
  1000629E: 85 C0              test        eax,eax
  100062A0: 74 06              je          100062A8
  100062A2: 8B 10              mov         edx,dword ptr [eax]
  100062A4: 50                 push        eax
  100062A5: FF 52 08           call        dword ptr [edx+8]
  100062A8: 56                 push        esi
  100062A9: 89 5F 4C           mov         dword ptr [edi+4Ch],ebx
  100062AC: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100062B2: 5F                 pop         edi
  100062B3: 5E                 pop         esi
  100062B4: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100062B8: 33 C0              xor         eax,eax
  100062BA: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100062C1: 5B                 pop         ebx
  100062C2: 83 C4 0C           add         esp,0Ch
  100062C5: C2 08 00           ret         8
  100062C8: 90                 nop
  100062C9: 90                 nop
  100062CA: 90                 nop
  100062CB: 90                 nop
  100062CC: 90                 nop
  100062CD: 90                 nop
  100062CE: 90                 nop
  100062CF: 90                 nop
  100062D0: 56                 push        esi
  100062D1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100062D5: 57                 push        edi
  100062D6: 8D 46 F4           lea         eax,[esi-0Ch]
  100062D9: 85 C0              test        eax,eax
  100062DB: 74 05              je          100062E2
  100062DD: 8D 7E 04           lea         edi,[esi+4]
  100062E0: EB 02              jmp         100062E4
  100062E2: 33 FF              xor         edi,edi
  100062E4: 57                 push        edi
  100062E5: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100062EB: 8B 4E 2C           mov         ecx,dword ptr [esi+2Ch]
  100062EE: 8B 46 30           mov         eax,dword ptr [esi+30h]
  100062F1: 8B 56 20           mov         edx,dword ptr [esi+20h]
  100062F4: 2B C8              sub         ecx,eax
  100062F6: 03 CA              add         ecx,edx
  100062F8: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  100062FC: 57                 push        edi
  100062FD: 89 0A              mov         dword ptr [edx],ecx
  100062FF: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006305: 5F                 pop         edi
  10006306: 33 C0              xor         eax,eax
  10006308: 5E                 pop         esi
  10006309: C2 08 00           ret         8
  1000630C: 90                 nop
  1000630D: 90                 nop
  1000630E: 90                 nop
  1000630F: 90                 nop
  10006310: 56                 push        esi
  10006311: 8B F1              mov         esi,ecx
  10006313: 8B 46 34           mov         eax,dword ptr [esi+34h]
  10006316: 85 C0              test        eax,eax
  10006318: 74 14              je          1000632E
  1000631A: 6A 00              push        0
  1000631C: 50                 push        eax
  1000631D: 8B 46 30           mov         eax,dword ptr [esi+30h]
  10006320: 50                 push        eax
  10006321: FF 15 68 C0 00 10  call        dword ptr ds:[1000C068h]    ; KERNEL32.dll!ReleaseSemaphore
  10006327: C7 46 34 00 00 00  mov         dword ptr [esi+34h],0
            00
  1000632E: 5E                 pop         esi
  1000632F: C3                 ret
  10006330: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006336: 6A FF              push        0FFFFFFFFh
  10006338: 68 68 BC 00 10     push        1000BC68h
  1000633D: 50                 push        eax
  1000633E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006345: 53                 push        ebx
  10006346: 56                 push        esi
  10006347: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1000634B: 57                 push        edi
  1000634C: 8D 46 F4           lea         eax,[esi-0Ch]
  1000634F: 85 C0              test        eax,eax
  10006351: 74 05              je          10006358
  10006353: 8D 7E 04           lea         edi,[esi+4]
  10006356: EB 02              jmp         1000635A
  10006358: 33 FF              xor         edi,edi
  1000635A: 57                 push        edi
  1000635B: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  1000635F: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10006365: 8B 46 44           mov         eax,dword ptr [esi+44h]
  10006368: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10006370: 85 C0              test        eax,eax
  10006372: 75 50              jne         100063C4
  10006374: C7 46 44 01 00 00  mov         dword ptr [esi+44h],1
            00
  1000637B: 8B 46 48           mov         eax,dword ptr [esi+48h]
  1000637E: 85 C0              test        eax,eax
  10006380: 74 09              je          1000638B
  10006382: C7 46 48 00 00 00  mov         dword ptr [esi+48h],0
            00
  10006389: EB 39              jmp         100063C4
  1000638B: 8B 56 F4           mov         edx,dword ptr [esi-0Ch]
  1000638E: 8D 4E F4           lea         ecx,[esi-0Ch]
  10006391: FF 52 14           call        dword ptr [edx+14h]
  10006394: 8B D8              mov         ebx,eax
  10006396: 85 DB              test        ebx,ebx
  10006398: 7D 24              jge         100063BE
  1000639A: 57                 push        edi
  1000639B: C7 46 44 00 00 00  mov         dword ptr [esi+44h],0
            00
  100063A2: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100063A8: 8B C3              mov         eax,ebx
  100063AA: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100063AE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100063B5: 5F                 pop         edi
  100063B6: 5E                 pop         esi
  100063B7: 5B                 pop         ebx
  100063B8: 83 C4 0C           add         esp,0Ch
  100063BB: C2 04 00           ret         4
  100063BE: 8B 06              mov         eax,dword ptr [esi]
  100063C0: 56                 push        esi
  100063C1: FF 50 04           call        dword ptr [eax+4]
  100063C4: 57                 push        edi
  100063C5: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100063CB: 5F                 pop         edi
  100063CC: 5E                 pop         esi
  100063CD: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100063D1: 33 C0              xor         eax,eax
  100063D3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100063DA: 5B                 pop         ebx
  100063DB: 83 C4 0C           add         esp,0Ch
  100063DE: C2 04 00           ret         4
  100063E1: 90                 nop
  100063E2: 90                 nop
  100063E3: 90                 nop
  100063E4: 90                 nop
  100063E5: 90                 nop
  100063E6: 90                 nop
  100063E7: 90                 nop
  100063E8: 90                 nop
  100063E9: 90                 nop
  100063EA: 90                 nop
  100063EB: 90                 nop
  100063EC: 90                 nop
  100063ED: 90                 nop
  100063EE: 90                 nop
  100063EF: 90                 nop
  100063F0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100063F6: 6A FF              push        0FFFFFFFFh
  100063F8: 68 88 BC 00 10     push        1000BC88h
  100063FD: 50                 push        eax
  100063FE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006405: 53                 push        ebx
  10006406: 56                 push        esi
  10006407: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  1000640B: 33 DB              xor         ebx,ebx
  1000640D: 57                 push        edi
  1000640E: 8D 46 F4           lea         eax,[esi-0Ch]
  10006411: 85 C0              test        eax,eax
  10006413: 74 05              je          1000641A
  10006415: 8D 7E 04           lea         edi,[esi+4]
  10006418: EB 02              jmp         1000641C
  1000641A: 33 FF              xor         edi,edi
  1000641C: 57                 push        edi
  1000641D: 89 7C 24 20        mov         dword ptr [esp+20h],edi
  10006421: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10006427: 8B 46 44           mov         eax,dword ptr [esi+44h]
  1000642A: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10006432: 85 C0              test        eax,eax
  10006434: 75 10              jne         10006446
  10006436: 8B 46 48           mov         eax,dword ptr [esi+48h]
  10006439: 85 C0              test        eax,eax
  1000643B: 75 09              jne         10006446
  1000643D: 57                 push        edi
  1000643E: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006444: EB 4D              jmp         10006493
  10006446: C7 46 44 00 00 00  mov         dword ptr [esi+44h],0
            00
  1000644D: 8B 46 20           mov         eax,dword ptr [esi+20h]
  10006450: 3B 46 30           cmp         eax,dword ptr [esi+30h]
  10006453: 7D 09              jge         1000645E
  10006455: C7 46 48 01 00 00  mov         dword ptr [esi+48h],1
            00
  1000645C: EB 14              jmp         10006472
  1000645E: 8D 4E F4           lea         ecx,[esi-0Ch]
  10006461: C7 46 48 00 00 00  mov         dword ptr [esi+48h],0
            00
  10006468: 8B 11              mov         edx,dword ptr [ecx]
  1000646A: FF 52 10           call        dword ptr [edx+10h]
  1000646D: BB 01 00 00 00     mov         ebx,1
  10006472: 8D 4E F4           lea         ecx,[esi-0Ch]
  10006475: E8 96 FE FF FF     call        10006310
  1000647A: 57                 push        edi
  1000647B: C7 44 24 18 FF FF  mov         dword ptr [esp+18h],0FFFFFFFFh
            FF FF
  10006483: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006489: 85 DB              test        ebx,ebx
  1000648B: 74 06              je          10006493
  1000648D: 8B 06              mov         eax,dword ptr [esi]
  1000648F: 56                 push        esi
  10006490: FF 50 08           call        dword ptr [eax+8]
  10006493: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006497: 5F                 pop         edi
  10006498: 5E                 pop         esi
  10006499: 33 C0              xor         eax,eax
  1000649B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100064A2: 5B                 pop         ebx
  100064A3: 83 C4 0C           add         esp,0Ch
  100064A6: C2 04 00           ret         4
  100064A9: 90                 nop
  100064AA: 90                 nop
  100064AB: 90                 nop
  100064AC: 90                 nop
  100064AD: 90                 nop
  100064AE: 90                 nop
  100064AF: 90                 nop
  100064B0: 8B 41 38           mov         eax,dword ptr [ecx+38h]
  100064B3: 85 C0              test        eax,eax
  100064B5: 7E 19              jle         100064D0
  100064B7: 8B 41 40           mov         eax,dword ptr [ecx+40h]
  100064BA: 85 C0              test        eax,eax
  100064BC: 7E 12              jle         100064D0
  100064BE: 8B 41 44           mov         eax,dword ptr [ecx+44h]
  100064C1: 85 C0              test        eax,eax
  100064C3: 7E 0B              jle         100064D0
  100064C5: 8B 51 4C           mov         edx,dword ptr [ecx+4Ch]
  100064C8: 33 C0              xor         eax,eax
  100064CA: 85 D2              test        edx,edx
  100064CC: 0F 94 C0           sete        al
  100064CF: C3                 ret
  100064D0: B8 12 02 04 80     mov         eax,80040212h
  100064D5: C3                 ret
  100064D6: 90                 nop
  100064D7: 90                 nop
  100064D8: 90                 nop
  100064D9: 90                 nop
  100064DA: 90                 nop
  100064DB: 90                 nop
  100064DC: 90                 nop
  100064DD: 90                 nop
  100064DE: 90                 nop
  100064DF: 90                 nop
  100064E0: 8B 01              mov         eax,dword ptr [ecx]
  100064E2: 56                 push        esi
  100064E3: 85 C0              test        eax,eax
  100064E5: 8B D1              mov         edx,ecx
  100064E7: 74 25              je          1000650E
  100064E9: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100064ED: 3B C6              cmp         eax,esi
  100064EF: 74 0E              je          100064FF
  100064F1: 8D 50 1C           lea         edx,[eax+1Ch]
  100064F4: 8B 40 1C           mov         eax,dword ptr [eax+1Ch]
  100064F7: 85 C0              test        eax,eax
  100064F9: 75 F2              jne         100064ED
  100064FB: 5E                 pop         esi
  100064FC: C2 04 00           ret         4
  100064FF: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  10006502: 89 02              mov         dword ptr [edx],eax
  10006504: C7 46 1C 00 00 00  mov         dword ptr [esi+1Ch],0
            00
  1000650B: FF 49 04           dec         dword ptr [ecx+4]
  1000650E: 5E                 pop         esi
  1000650F: C2 04 00           ret         4
  10006512: 90                 nop
  10006513: 90                 nop
  10006514: 90                 nop
  10006515: 90                 nop
  10006516: 90                 nop
  10006517: 90                 nop
  10006518: 90                 nop
  10006519: 90                 nop
  1000651A: 90                 nop
  1000651B: 90                 nop
  1000651C: 90                 nop
  1000651D: 90                 nop
  1000651E: 90                 nop
  1000651F: 90                 nop
  10006520: 6A FF              push        0FFFFFFFFh
  10006522: 68 AB BC 00 10     push        1000BCABh
  10006527: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000652D: 50                 push        eax
  1000652E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006535: 51                 push        ecx
  10006536: 6A 64              push        64h
  10006538: E8 B9 4E 00 00     call        1000B3F6
  1000653D: 83 C4 04           add         esp,4
  10006540: 89 44 24 00        mov         dword ptr [esp],eax
  10006544: 85 C0              test        eax,eax
  10006546: C7 44 24 0C 00 00  mov         dword ptr [esp+0Ch],0
            00 00
  1000654E: 74 22              je          10006572
  10006550: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10006554: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10006558: 51                 push        ecx
  10006559: 52                 push        edx
  1000655A: 6A 00              push        0
  1000655C: 8B C8              mov         ecx,eax
  1000655E: E8 2D 00 00 00     call        10006590
  10006563: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006567: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000656E: 83 C4 10           add         esp,10h
  10006571: C3                 ret
  10006572: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10006576: 33 C0              xor         eax,eax
  10006578: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000657F: 83 C4 10           add         esp,10h
  10006582: C3                 ret
  10006583: 90                 nop
  10006584: 90                 nop
  10006585: 90                 nop
  10006586: 90                 nop
  10006587: 90                 nop
  10006588: 90                 nop
  10006589: 90                 nop
  1000658A: 90                 nop
  1000658B: 90                 nop
  1000658C: 90                 nop
  1000658D: 90                 nop
  1000658E: 90                 nop
  1000658F: 90                 nop
  10006590: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006594: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10006598: 56                 push        esi
  10006599: 8B F1              mov         esi,ecx
  1000659B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000659F: 6A 01              push        1
  100065A1: 6A 01              push        1
  100065A3: 50                 push        eax
  100065A4: 51                 push        ecx
  100065A5: 52                 push        edx
  100065A6: 8B CE              mov         ecx,esi
  100065A8: E8 53 F8 FF FF     call        10005E00
  100065AD: C7 46 60 00 00 00  mov         dword ptr [esi+60h],0
            00
  100065B4: C7 06 40 F9 00 10  mov         dword ptr [esi],1000F940h
  100065BA: C7 46 0C 14 F9 00  mov         dword ptr [esi+0Ch],1000F914h
            10
  100065C1: 8B C6              mov         eax,esi
  100065C3: 5E                 pop         esi
  100065C4: C2 0C 00           ret         0Ch
  100065C7: 90                 nop
  100065C8: 90                 nop
  100065C9: 90                 nop
  100065CA: 90                 nop
  100065CB: 90                 nop
  100065CC: 90                 nop
  100065CD: 90                 nop
  100065CE: 90                 nop
  100065CF: 90                 nop
  100065D0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100065D4: 8B 40 F8           mov         eax,dword ptr [eax-8]
  100065D7: 50                 push        eax
  100065D8: 8B 08              mov         ecx,dword ptr [eax]
  100065DA: FF 51 08           call        dword ptr [ecx+8]
  100065DD: C2 04 00           ret         4
  100065E0: 56                 push        esi
  100065E1: 8B F1              mov         esi,ecx
  100065E3: E8 F8 02 00 00     call        100068E0
  100065E8: F6 44 24 08 01     test        byte ptr [esp+8],1
  100065ED: 74 09              je          100065F8
  100065EF: 56                 push        esi
  100065F0: E8 FB 4D 00 00     call        1000B3F0
  100065F5: 83 C4 04           add         esp,4
  100065F8: 8B C6              mov         eax,esi
  100065FA: 5E                 pop         esi
  100065FB: C2 04 00           ret         4
  100065FE: 90                 nop
  100065FF: 90                 nop
  10006600: 83 EC 24           sub         esp,24h
  10006603: 53                 push        ebx
  10006604: 55                 push        ebp
  10006605: 56                 push        esi
  10006606: 57                 push        edi
  10006607: 8B 7C 24 40        mov         edi,dword ptr [esp+40h]
  1000660B: 85 FF              test        edi,edi
  1000660D: 75 0F              jne         1000661E
  1000660F: 5F                 pop         edi
  10006610: 5E                 pop         esi
  10006611: 5D                 pop         ebp
  10006612: B8 03 40 00 80     mov         eax,80004003h
  10006617: 5B                 pop         ebx
  10006618: 83 C4 24           add         esp,24h
  1000661B: C2 0C 00           ret         0Ch
  1000661E: 8B 74 24 38        mov         esi,dword ptr [esp+38h]
  10006622: 8D 46 F4           lea         eax,[esi-0Ch]
  10006625: 85 C0              test        eax,eax
  10006627: 74 05              je          1000662E
  10006629: 8D 5E 04           lea         ebx,[esi+4]
  1000662C: EB 02              jmp         10006630
  1000662E: 33 DB              xor         ebx,ebx
  10006630: 53                 push        ebx
  10006631: 89 5C 24 44        mov         dword ptr [esp+44h],ebx
  10006635: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000663B: 8B D7              mov         edx,edi
  1000663D: 33 C9              xor         ecx,ecx
  1000663F: 8D 44 24 10        lea         eax,[esp+10h]
  10006643: 89 0A              mov         dword ptr [edx],ecx
  10006645: 50                 push        eax
  10006646: 89 4A 04           mov         dword ptr [edx+4],ecx
  10006649: 89 4A 08           mov         dword ptr [edx+8],ecx
  1000664C: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1000664F: FF 15 6C C0 00 10  call        dword ptr ds:[1000C06Ch]    ; KERNEL32.dll!GetSystemInfo
  10006655: 8B 4C 24 3C        mov         ecx,dword ptr [esp+3Ch]
  10006659: 8B 69 08           mov         ebp,dword ptr [ecx+8]
  1000665C: 85 ED              test        ebp,ebp
  1000665E: 0F 84 A4 00 00 00  je          10006708
  10006664: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10006668: 8D 55 FF           lea         edx,[ebp-1]
  1000666B: 85 C2              test        edx,eax
  1000666D: 0F 85 95 00 00 00  jne         10006708
  10006673: 83 7E 44 01        cmp         dword ptr [esi+44h],1
  10006677: 75 16              jne         1000668F
  10006679: 53                 push        ebx
  1000667A: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006680: 5F                 pop         edi
  10006681: 5E                 pop         esi
  10006682: 5D                 pop         ebp
  10006683: B8 0F 02 04 80     mov         eax,8004020Fh
  10006688: 5B                 pop         ebx
  10006689: 83 C4 24           add         esp,24h
  1000668C: C2 0C 00           ret         0Ch
  1000668F: 8B 46 20           mov         eax,dword ptr [esi+20h]
  10006692: 8B 56 30           mov         edx,dword ptr [esi+30h]
  10006695: 3B C2              cmp         eax,edx
  10006697: 7D 16              jge         100066AF
  10006699: 53                 push        ebx
  1000669A: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100066A0: 5F                 pop         edi
  100066A1: 5E                 pop         esi
  100066A2: 5D                 pop         ebp
  100066A3: B8 10 02 04 80     mov         eax,80040210h
  100066A8: 5B                 pop         ebx
  100066A9: 83 C4 24           add         esp,24h
  100066AC: C2 0C 00           ret         0Ch
  100066AF: 8B 41 0C           mov         eax,dword ptr [ecx+0Ch]
  100066B2: 8B 59 04           mov         ebx,dword ptr [ecx+4]
  100066B5: 03 D8              add         ebx,eax
  100066B7: 8B C3              mov         eax,ebx
  100066B9: 99                 cdq
  100066BA: F7 FD              idiv        eax,ebp
  100066BC: 85 D2              test        edx,edx
  100066BE: 74 04              je          100066C4
  100066C0: 2B EA              sub         ebp,edx
  100066C2: 03 DD              add         ebx,ebp
  100066C4: 8B 51 0C           mov         edx,dword ptr [ecx+0Ch]
  100066C7: 8B C3              mov         eax,ebx
  100066C9: 2B C2              sub         eax,edx
  100066CB: 89 46 34           mov         dword ptr [esi+34h],eax
  100066CE: 89 47 04           mov         dword ptr [edi+4],eax
  100066D1: 8B 01              mov         eax,dword ptr [ecx]
  100066D3: 89 46 2C           mov         dword ptr [esi+2Ch],eax
  100066D6: 89 07              mov         dword ptr [edi],eax
  100066D8: 8B 41 08           mov         eax,dword ptr [ecx+8]
  100066DB: 89 46 38           mov         dword ptr [esi+38h],eax
  100066DE: 89 47 08           mov         dword ptr [edi+8],eax
  100066E1: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  100066E4: 89 4E 3C           mov         dword ptr [esi+3Ch],ecx
  100066E7: 89 4F 0C           mov         dword ptr [edi+0Ch],ecx
  100066EA: 8B 4C 24 40        mov         ecx,dword ptr [esp+40h]
  100066EE: C7 46 40 01 00 00  mov         dword ptr [esi+40h],1
            00
  100066F5: 51                 push        ecx
  100066F6: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100066FC: 5F                 pop         edi
  100066FD: 5E                 pop         esi
  100066FE: 5D                 pop         ebp
  100066FF: 33 C0              xor         eax,eax
  10006701: 5B                 pop         ebx
  10006702: 83 C4 24           add         esp,24h
  10006705: C2 0C 00           ret         0Ch
  10006708: 53                 push        ebx
  10006709: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000670F: 5F                 pop         edi
  10006710: 5E                 pop         esi
  10006711: 5D                 pop         ebp
  10006712: B8 0E 02 04 80     mov         eax,8004020Eh
  10006717: 5B                 pop         ebx
  10006718: 83 C4 24           add         esp,24h
  1000671B: C2 0C 00           ret         0Ch
  1000671E: 90                 nop
  1000671F: 90                 nop
  10006720: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006726: 6A FF              push        0FFFFFFFFh
  10006728: 68 C8 BC 00 10     push        1000BCC8h
  1000672D: 50                 push        eax
  1000672E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006735: 83 EC 08           sub         esp,8
  10006738: 53                 push        ebx
  10006739: 55                 push        ebp
  1000673A: 56                 push        esi
  1000673B: 8B F1              mov         esi,ecx
  1000673D: 85 F6              test        esi,esi
  1000673F: 57                 push        edi
  10006740: 74 05              je          10006747
  10006742: 8D 6E 10           lea         ebp,[esi+10h]
  10006745: EB 02              jmp         10006749
  10006747: 33 ED              xor         ebp,ebp
  10006749: 55                 push        ebp
  1000674A: 89 6C 24 18        mov         dword ptr [esp+18h],ebp
  1000674E: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10006754: 8B CE              mov         ecx,esi
  10006756: C7 44 24 20 00 00  mov         dword ptr [esp+20h],0
            00 00
  1000675E: E8 4D FD FF FF     call        100064B0
  10006763: 85 C0              test        eax,eax
  10006765: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10006769: 7D 1E              jge         10006789
  1000676B: 55                 push        ebp
  1000676C: 8B F0              mov         esi,eax
  1000676E: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10006774: 8B C6              mov         eax,esi
  10006776: 5F                 pop         edi
  10006777: 5E                 pop         esi
  10006778: 5D                 pop         ebp
  10006779: 5B                 pop         ebx
  1000677A: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000677E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006785: 83 C4 14           add         esp,14h
  10006788: C3                 ret
  10006789: 83 F8 01           cmp         eax,1
  1000678C: 0F 84 C5 00 00 00  je          10006857
  10006792: 8B 46 60           mov         eax,dword ptr [esi+60h]
  10006795: 85 C0              test        eax,eax
  10006797: 74 07              je          100067A0
  10006799: 8B CE              mov         ecx,esi
  1000679B: E8 F0 00 00 00     call        10006890
  100067A0: 8B 7E 40           mov         edi,dword ptr [esi+40h]
  100067A3: 8B 4E 48           mov         ecx,dword ptr [esi+48h]
  100067A6: 03 F9              add         edi,ecx
  100067A8: 8B 4E 44           mov         ecx,dword ptr [esi+44h]
  100067AB: 83 F9 01           cmp         ecx,1
  100067AE: 7E 0D              jle         100067BD
  100067B0: 8B C7              mov         eax,edi
  100067B2: 99                 cdq
  100067B3: F7 F9              idiv        eax,ecx
  100067B5: 85 D2              test        edx,edx
  100067B7: 74 04              je          100067BD
  100067B9: 2B CA              sub         ecx,edx
  100067BB: 03 F9              add         edi,ecx
  100067BD: 8B 46 38           mov         eax,dword ptr [esi+38h]
  100067C0: 6A 04              push        4
  100067C2: 0F AF C7           imul        eax,edi
  100067C5: 68 00 10 00 00     push        1000h
  100067CA: 50                 push        eax
  100067CB: 6A 00              push        0
  100067CD: FF 15 C4 C0 00 10  call        dword ptr ds:[1000C0C4h]    ; KERNEL32.dll!VirtualAlloc
  100067D3: 85 C0              test        eax,eax
  100067D5: 89 46 60           mov         dword ptr [esi+60h],eax
  100067D8: 75 1F              jne         100067F9
  100067DA: 55                 push        ebp
  100067DB: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100067E1: 5F                 pop         edi
  100067E2: 5E                 pop         esi
  100067E3: 5D                 pop         ebp
  100067E4: B8 0E 00 07 80     mov         eax,8007000Eh
  100067E9: 5B                 pop         ebx
  100067EA: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100067EE: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100067F5: 83 C4 14           add         esp,14h
  100067F8: C3                 ret
  100067F9: 8B 4E 3C           mov         ecx,dword ptr [esi+3Ch]
  100067FC: 8B D8              mov         ebx,eax
  100067FE: 3B 4E 38           cmp         ecx,dword ptr [esi+38h]
  10006801: 7D 4D              jge         10006850
  10006803: 6A 48              push        48h
  10006805: E8 EC 4B 00 00     call        1000B3F6
  1000680A: 83 C4 04           add         esp,4
  1000680D: 85 C0              test        eax,eax
  1000680F: 74 C9              je          100067DA
  10006811: 8B 56 40           mov         edx,dword ptr [esi+40h]
  10006814: 8B CB              mov         ecx,ebx
  10006816: 52                 push        edx
  10006817: 8B 56 48           mov         edx,dword ptr [esi+48h]
  1000681A: 03 CA              add         ecx,edx
  1000681C: 8D 54 24 14        lea         edx,[esp+14h]
  10006820: 51                 push        ecx
  10006821: 52                 push        edx
  10006822: 56                 push        esi
  10006823: 6A 00              push        0
  10006825: 8B C8              mov         ecx,eax
  10006827: E8 64 E3 FF FF     call        10004B90
  1000682C: 85 C0              test        eax,eax
  1000682E: 74 AA              je          100067DA
  10006830: 8B 4E 28           mov         ecx,dword ptr [esi+28h]
  10006833: 03 DF              add         ebx,edi
  10006835: 89 48 1C           mov         dword ptr [eax+1Ch],ecx
  10006838: 8B 4E 2C           mov         ecx,dword ptr [esi+2Ch]
  1000683B: 41                 inc         ecx
  1000683C: 89 46 28           mov         dword ptr [esi+28h],eax
  1000683F: 89 4E 2C           mov         dword ptr [esi+2Ch],ecx
  10006842: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  10006845: 8B 4E 38           mov         ecx,dword ptr [esi+38h]
  10006848: 40                 inc         eax
  10006849: 3B C1              cmp         eax,ecx
  1000684B: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  1000684E: 7C B3              jl          10006803
  10006850: C7 46 4C 00 00 00  mov         dword ptr [esi+4Ch],0
            00
  10006857: 55                 push        ebp
  10006858: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000685E: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10006862: 5F                 pop         edi
  10006863: 5E                 pop         esi
  10006864: 5D                 pop         ebp
  10006865: 33 C0              xor         eax,eax
  10006867: 5B                 pop         ebx
  10006868: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000686F: 83 C4 14           add         esp,14h
  10006872: C3                 ret
  10006873: 90                 nop
  10006874: 90                 nop
  10006875: 90                 nop
  10006876: 90                 nop
  10006877: 90                 nop
  10006878: 90                 nop
  10006879: 90                 nop
  1000687A: 90                 nop
  1000687B: 90                 nop
  1000687C: 90                 nop
  1000687D: 90                 nop
  1000687E: 90                 nop
  1000687F: 90                 nop
  10006880: C3                 ret
  10006881: 90                 nop
  10006882: 90                 nop
  10006883: 90                 nop
  10006884: 90                 nop
  10006885: 90                 nop
  10006886: 90                 nop
  10006887: 90                 nop
  10006888: 90                 nop
  10006889: 90                 nop
  1000688A: 90                 nop
  1000688B: 90                 nop
  1000688C: 90                 nop
  1000688D: 90                 nop
  1000688E: 90                 nop
  1000688F: 90                 nop
  10006890: 56                 push        esi
  10006891: 8B F1              mov         esi,ecx
  10006893: 8B 4E 28           mov         ecx,dword ptr [esi+28h]
  10006896: 85 C9              test        ecx,ecx
  10006898: 74 16              je          100068B0
  1000689A: 8B 56 2C           mov         edx,dword ptr [esi+2Ch]
  1000689D: 8B 41 1C           mov         eax,dword ptr [ecx+1Ch]
  100068A0: 4A                 dec         edx
  100068A1: 89 46 28           mov         dword ptr [esi+28h],eax
  100068A4: 89 56 2C           mov         dword ptr [esi+2Ch],edx
  100068A7: 8B 11              mov         edx,dword ptr [ecx]
  100068A9: 6A 01              push        1
  100068AB: FF 52 54           call        dword ptr [edx+54h]
  100068AE: EB E3              jmp         10006893
  100068B0: 8B 46 60           mov         eax,dword ptr [esi+60h]
  100068B3: C7 46 3C 00 00 00  mov         dword ptr [esi+3Ch],0
            00
  100068BA: 85 C0              test        eax,eax
  100068BC: 74 15              je          100068D3
  100068BE: 68 00 80 00 00     push        8000h
  100068C3: 6A 00              push        0
  100068C5: 50                 push        eax
  100068C6: FF 15 74 C0 00 10  call        dword ptr ds:[1000C074h]    ; KERNEL32.dll!VirtualFree
  100068CC: C7 46 60 00 00 00  mov         dword ptr [esi+60h],0
            00
  100068D3: 5E                 pop         esi
  100068D4: C3                 ret
  100068D5: 90                 nop
  100068D6: 90                 nop
  100068D7: 90                 nop
  100068D8: 90                 nop
  100068D9: 90                 nop
  100068DA: 90                 nop
  100068DB: 90                 nop
  100068DC: 90                 nop
  100068DD: 90                 nop
  100068DE: 90                 nop
  100068DF: 90                 nop
  100068E0: 6A FF              push        0FFFFFFFFh
  100068E2: 68 E8 BC 00 10     push        1000BCE8h
  100068E7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100068ED: 50                 push        eax
  100068EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100068F5: 51                 push        ecx
  100068F6: 56                 push        esi
  100068F7: 8B F1              mov         esi,ecx
  100068F9: 89 74 24 04        mov         dword ptr [esp+4],esi
  100068FD: 8D 46 0C           lea         eax,[esi+0Ch]
  10006900: C7 06 40 F9 00 10  mov         dword ptr [esi],1000F940h
  10006906: C7 00 14 F9 00 10  mov         dword ptr [eax],1000F914h
  1000690C: 50                 push        eax
  1000690D: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10006915: E8 D6 FA FF FF     call        100063F0
  1000691A: 8B CE              mov         ecx,esi
  1000691C: E8 6F FF FF FF     call        10006890
  10006921: 8B CE              mov         ecx,esi
  10006923: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1000692B: E8 50 F5 FF FF     call        10005E80
  10006930: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006934: 5E                 pop         esi
  10006935: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000693C: 83 C4 10           add         esp,10h
  1000693F: C3                 ret
  10006940: 51                 push        ecx
  10006941: 53                 push        ebx
  10006942: 55                 push        ebp
  10006943: 56                 push        esi
  10006944: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  10006948: 33 DB              xor         ebx,ebx
  1000694A: 57                 push        edi
  1000694B: 3B F3              cmp         esi,ebx
  1000694D: 75 0D              jne         1000695C
  1000694F: B8 01 00 00 00     mov         eax,1
  10006954: 5F                 pop         edi
  10006955: 5E                 pop         esi
  10006956: 5D                 pop         ebp
  10006957: 5B                 pop         ebx
  10006958: 59                 pop         ecx
  10006959: C2 0C 00           ret         0Ch
  1000695C: 8B 0E              mov         ecx,dword ptr [esi]
  1000695E: 83 EC 10           sub         esp,10h
  10006961: 8B 7C 24 2C        mov         edi,dword ptr [esp+2Ch]
  10006965: 8B D4              mov         edx,esp
  10006967: 8B 29              mov         ebp,dword ptr [ecx]
  10006969: 57                 push        edi
  1000696A: 8B 07              mov         eax,dword ptr [edi]
  1000696C: 89 2A              mov         dword ptr [edx],ebp
  1000696E: 8B 69 04           mov         ebp,dword ptr [ecx+4]
  10006971: 89 6A 04           mov         dword ptr [edx+4],ebp
  10006974: 8B 69 08           mov         ebp,dword ptr [ecx+8]
  10006977: 89 6A 08           mov         dword ptr [edx+8],ebp
  1000697A: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  1000697D: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  10006980: FF 50 1C           call        dword ptr [eax+1Ch]
  10006983: 8B C8              mov         ecx,eax
  10006985: 39 5C 24 20        cmp         dword ptr [esp+20h],ebx
  10006989: 0F 84 78 01 00 00  je          10006B07
  1000698F: 8B 46 08           mov         eax,dword ptr [esi+8]
  10006992: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  10006995: 50                 push        eax
  10006996: 8B 06              mov         eax,dword ptr [esi]
  10006998: 51                 push        ecx
  10006999: 8B 17              mov         edx,dword ptr [edi]
  1000699B: 8B 28              mov         ebp,dword ptr [eax]
  1000699D: 83 EC 10           sub         esp,10h
  100069A0: 8B CC              mov         ecx,esp
  100069A2: 57                 push        edi
  100069A3: 89 29              mov         dword ptr [ecx],ebp
  100069A5: 8B 68 04           mov         ebp,dword ptr [eax+4]
  100069A8: 89 69 04           mov         dword ptr [ecx+4],ebp
  100069AB: 8B 68 08           mov         ebp,dword ptr [eax+8]
  100069AE: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  100069B1: 89 69 08           mov         dword ptr [ecx+8],ebp
  100069B4: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  100069B7: FF 52 0C           call        dword ptr [edx+0Ch]
  100069BA: 8B C8              mov         ecx,eax
  100069BC: 3B CB              cmp         ecx,ebx
  100069BE: 0F 8C 43 01 00 00  jl          10006B07
  100069C4: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  100069C7: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  100069CB: 3B C3              cmp         eax,ebx
  100069CD: 0F 86 34 01 00 00  jbe         10006B07
  100069D3: 89 5C 24 18        mov         dword ptr [esp+18h],ebx
  100069D7: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  100069DA: 8B 17              mov         edx,dword ptr [edi]
  100069DC: 8D 04 19           lea         eax,[ecx+ebx]
  100069DF: 8B 4C 19 18        mov         ecx,dword ptr [ecx+ebx+18h]
  100069E3: 51                 push        ecx
  100069E4: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  100069E7: 83 EC 10           sub         esp,10h
  100069EA: 8B 29              mov         ebp,dword ptr [ecx]
  100069EC: 8B DC              mov         ebx,esp
  100069EE: 89 2B              mov         dword ptr [ebx],ebp
  100069F0: 8B 69 04           mov         ebp,dword ptr [ecx+4]
  100069F3: 89 6B 04           mov         dword ptr [ebx+4],ebp
  100069F6: 8B 69 08           mov         ebp,dword ptr [ecx+8]
  100069F9: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  100069FC: 89 6B 08           mov         dword ptr [ebx+8],ebp
  100069FF: 89 4B 0C           mov         dword ptr [ebx+0Ch],ecx
  10006A02: 8B 48 10           mov         ecx,dword ptr [eax+10h]
  10006A05: 51                 push        ecx
  10006A06: 8B 48 0C           mov         ecx,dword ptr [eax+0Ch]
  10006A09: 51                 push        ecx
  10006A0A: 8B 48 08           mov         ecx,dword ptr [eax+8]
  10006A0D: 51                 push        ecx
  10006A0E: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10006A11: 8B 00              mov         eax,dword ptr [eax]
  10006A13: 51                 push        ecx
  10006A14: 8B 0E              mov         ecx,dword ptr [esi]
  10006A16: 50                 push        eax
  10006A17: 83 EC 10           sub         esp,10h
  10006A1A: 8B 19              mov         ebx,dword ptr [ecx]
  10006A1C: 8B C4              mov         eax,esp
  10006A1E: 57                 push        edi
  10006A1F: 89 18              mov         dword ptr [eax],ebx
  10006A21: 8B 59 04           mov         ebx,dword ptr [ecx+4]
  10006A24: 89 58 04           mov         dword ptr [eax+4],ebx
  10006A27: 8B 59 08           mov         ebx,dword ptr [ecx+8]
  10006A2A: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  10006A2D: 89 58 08           mov         dword ptr [eax+8],ebx
  10006A30: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  10006A33: FF 52 14           call        dword ptr [edx+14h]
  10006A36: 8B C8              mov         ecx,eax
  10006A38: 85 C9              test        ecx,ecx
  10006A3A: 0F 8C C7 00 00 00  jl          10006B07
  10006A40: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10006A43: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10006A47: 03 C3              add         eax,ebx
  10006A49: 33 D2              xor         edx,edx
  10006A4B: 89 54 24 20        mov         dword ptr [esp+20h],edx
  10006A4F: 8B 68 1C           mov         ebp,dword ptr [eax+1Ch]
  10006A52: 85 ED              test        ebp,ebp
  10006A54: 0F 86 8E 00 00 00  jbe         10006AE8
  10006A5A: 8B 48 20           mov         ecx,dword ptr [eax+20h]
  10006A5D: 83 EC 10           sub         esp,10h
  10006A60: 8B DC              mov         ebx,esp
  10006A62: 83 EC 10           sub         esp,10h
  10006A65: 8D 0C D1           lea         ecx,[ecx+edx*8]
  10006A68: 8B 17              mov         edx,dword ptr [edi]
  10006A6A: 8B 00              mov         eax,dword ptr [eax]
  10006A6C: 8B 79 04           mov         edi,dword ptr [ecx+4]
  10006A6F: 8B 09              mov         ecx,dword ptr [ecx]
  10006A71: 8B 2F              mov         ebp,dword ptr [edi]
  10006A73: 89 2B              mov         dword ptr [ebx],ebp
  10006A75: 8B 6F 04           mov         ebp,dword ptr [edi+4]
  10006A78: 89 6B 04           mov         dword ptr [ebx+4],ebp
  10006A7B: 8B 6F 08           mov         ebp,dword ptr [edi+8]
  10006A7E: 89 6B 08           mov         dword ptr [ebx+8],ebp
  10006A81: 8B 7F 0C           mov         edi,dword ptr [edi+0Ch]
  10006A84: 89 7B 0C           mov         dword ptr [ebx+0Ch],edi
  10006A87: 8B 19              mov         ebx,dword ptr [ecx]
  10006A89: 8B FC              mov         edi,esp
  10006A8B: 50                 push        eax
  10006A8C: 83 EC 10           sub         esp,10h
  10006A8F: 89 1F              mov         dword ptr [edi],ebx
  10006A91: 8B 59 04           mov         ebx,dword ptr [ecx+4]
  10006A94: 8B C4              mov         eax,esp
  10006A96: 89 5F 04           mov         dword ptr [edi+4],ebx
  10006A99: 8B 59 08           mov         ebx,dword ptr [ecx+8]
  10006A9C: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  10006A9F: 89 5F 08           mov         dword ptr [edi+8],ebx
  10006AA2: 89 4F 0C           mov         dword ptr [edi+0Ch],ecx
  10006AA5: 8B 0E              mov         ecx,dword ptr [esi]
  10006AA7: 8B 39              mov         edi,dword ptr [ecx]
  10006AA9: 89 38              mov         dword ptr [eax],edi
  10006AAB: 8B 79 04           mov         edi,dword ptr [ecx+4]
  10006AAE: 89 78 04           mov         dword ptr [eax+4],edi
  10006AB1: 8B 79 08           mov         edi,dword ptr [ecx+8]
  10006AB4: 89 78 08           mov         dword ptr [eax+8],edi
  10006AB7: 8B 7C 24 50        mov         edi,dword ptr [esp+50h]
  10006ABB: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  10006ABE: 57                 push        edi
  10006ABF: 89 48 0C           mov         dword ptr [eax+0Ch],ecx
  10006AC2: FF 52 18           call        dword ptr [edx+18h]
  10006AC5: 8B C8              mov         ecx,eax
  10006AC7: 85 C9              test        ecx,ecx
  10006AC9: 7C 3C              jl          10006B07
  10006ACB: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10006ACE: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10006AD2: 8B 54 24 20        mov         edx,dword ptr [esp+20h]
  10006AD6: 03 C3              add         eax,ebx
  10006AD8: 42                 inc         edx
  10006AD9: 8B 68 1C           mov         ebp,dword ptr [eax+1Ch]
  10006ADC: 89 54 24 20        mov         dword ptr [esp+20h],edx
  10006AE0: 3B D5              cmp         edx,ebp
  10006AE2: 0F 82 72 FF FF FF  jb          10006A5A
  10006AE8: 85 C9              test        ecx,ecx
  10006AEA: 7C 1B              jl          10006B07
  10006AEC: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10006AF0: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  10006AF3: 40                 inc         eax
  10006AF4: 83 C3 24           add         ebx,24h
  10006AF7: 3B C2              cmp         eax,edx
  10006AF9: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10006AFD: 89 5C 24 18        mov         dword ptr [esp+18h],ebx
  10006B01: 0F 82 D0 FE FF FF  jb          100069D7
  10006B07: 8B C1              mov         eax,ecx
  10006B09: 5F                 pop         edi
  10006B0A: 2D 02 00 07 80     sub         eax,80070002h
  10006B0F: 5E                 pop         esi
  10006B10: F7 D8              neg         eax
  10006B12: 1B C0              sbb         eax,eax
  10006B14: 5D                 pop         ebp
  10006B15: 23 C1              and         eax,ecx
  10006B17: 5B                 pop         ebx
  10006B18: 59                 pop         ecx
  10006B19: C2 0C 00           ret         0Ch
  10006B1C: 90                 nop
  10006B1D: 90                 nop
  10006B1E: 90                 nop
  10006B1F: 90                 nop
  10006B20: 8B 01              mov         eax,dword ptr [ecx]
  10006B22: 85 C0              test        eax,eax
  10006B24: 74 06              je          10006B2C
  10006B26: 8B 08              mov         ecx,dword ptr [eax]
  10006B28: 50                 push        eax
  10006B29: FF 51 08           call        dword ptr [ecx+8]
  10006B2C: C3                 ret
  10006B2D: 90                 nop
  10006B2E: 90                 nop
  10006B2F: 90                 nop
  10006B30: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  10006B35: E9 96 0F 00 00     jmp         10007AD0
  10006B3A: CC                 int         3
  10006B3B: CC                 int         3
  10006B3C: CC                 int         3
  10006B3D: CC                 int         3
  10006B3E: CC                 int         3
  10006B3F: CC                 int         3
  10006B40: 81 6C 24 04 94 00  sub         dword ptr [esp+4],94h
            00 00
  10006B48: E9 83 0F 00 00     jmp         10007AD0
  10006B4D: CC                 int         3
  10006B4E: CC                 int         3
  10006B4F: CC                 int         3
  10006B50: 81 6C 24 04 94 00  sub         dword ptr [esp+4],94h
            00 00
  10006B58: E9 93 E8 FF FF     jmp         100053F0
  10006B5D: CC                 int         3
  10006B5E: CC                 int         3
  10006B5F: CC                 int         3
  10006B60: 81 6C 24 04 94 00  sub         dword ptr [esp+4],94h
            00 00
  10006B68: E9 63 FA FF FF     jmp         100065D0
  10006B6D: CC                 int         3
  10006B6E: CC                 int         3
  10006B6F: CC                 int         3
  10006B70: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006B74: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10006B78: 53                 push        ebx
  10006B79: 56                 push        esi
  10006B7A: 8B F1              mov         esi,ecx
  10006B7C: 57                 push        edi
  10006B7D: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10006B81: 50                 push        eax
  10006B82: 8D 7E 5C           lea         edi,[esi+5Ch]
  10006B85: 57                 push        edi
  10006B86: 51                 push        ecx
  10006B87: 52                 push        edx
  10006B88: 8B CE              mov         ecx,esi
  10006B8A: E8 81 B8 FF FF     call        10002410
  10006B8F: 33 DB              xor         ebx,ebx
  10006B91: 57                 push        edi
  10006B92: 8B 3D 38 C0 00 10  mov         edi,dword ptr ds:[1000C038h]    ; KERNEL32.dll!InitializeCriticalSection
  10006B98: 89 5E 50           mov         dword ptr [esi+50h],ebx
  10006B9B: 89 5E 54           mov         dword ptr [esi+54h],ebx
  10006B9E: 89 5E 58           mov         dword ptr [esi+58h],ebx
  10006BA1: FF D7              call        edi
  10006BA3: 8D 46 74           lea         eax,[esi+74h]
  10006BA6: 50                 push        eax
  10006BA7: FF D7              call        edi
  10006BA9: 89 9E 8C 00 00 00  mov         dword ptr [esi+0000008Ch],ebx
  10006BAF: 89 9E 90 00 00 00  mov         dword ptr [esi+00000090h],ebx
  10006BB5: 8B C6              mov         eax,esi
  10006BB7: 5F                 pop         edi
  10006BB8: 5E                 pop         esi
  10006BB9: 5B                 pop         ebx
  10006BBA: C2 0C 00           ret         0Ch
  10006BBD: 90                 nop
  10006BBE: 90                 nop
  10006BBF: 90                 nop
  10006BC0: 6A FF              push        0FFFFFFFFh
  10006BC2: 68 1E BD 00 10     push        1000BD1Eh
  10006BC7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006BCD: 50                 push        eax
  10006BCE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006BD5: 51                 push        ecx
  10006BD6: 56                 push        esi
  10006BD7: 8B F1              mov         esi,ecx
  10006BD9: 57                 push        edi
  10006BDA: 89 74 24 08        mov         dword ptr [esp+8],esi
  10006BDE: 8B 8E 8C 00 00 00  mov         ecx,dword ptr [esi+0000008Ch]
  10006BE4: C7 44 24 14 02 00  mov         dword ptr [esp+14h],2
            00 00
  10006BEC: 85 C9              test        ecx,ecx
  10006BEE: 74 07              je          10006BF7
  10006BF0: 8B 01              mov         eax,dword ptr [ecx]
  10006BF2: 6A 01              push        1
  10006BF4: FF 50 0C           call        dword ptr [eax+0Ch]
  10006BF7: 8B 8E 90 00 00 00  mov         ecx,dword ptr [esi+00000090h]
  10006BFD: 85 C9              test        ecx,ecx
  10006BFF: 74 07              je          10006C08
  10006C01: 8B 11              mov         edx,dword ptr [ecx]
  10006C03: 6A 01              push        1
  10006C05: FF 52 0C           call        dword ptr [edx+0Ch]
  10006C08: 8B 3D 3C C0 00 10  mov         edi,dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  10006C0E: 8D 46 74           lea         eax,[esi+74h]
  10006C11: 50                 push        eax
  10006C12: FF D7              call        edi
  10006C14: 8D 4E 5C           lea         ecx,[esi+5Ch]
  10006C17: 51                 push        ecx
  10006C18: FF D7              call        edi
  10006C1A: 8B CE              mov         ecx,esi
  10006C1C: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  10006C24: E8 A7 B8 FF FF     call        100024D0
  10006C29: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006C2D: 5F                 pop         edi
  10006C2E: 5E                 pop         esi
  10006C2F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006C36: 83 C4 10           add         esp,10h
  10006C39: C3                 ret
  10006C3A: 90                 nop
  10006C3B: 90                 nop
  10006C3C: 90                 nop
  10006C3D: 90                 nop
  10006C3E: 90                 nop
  10006C3F: 90                 nop
  10006C40: B8 02 00 00 00     mov         eax,2
  10006C45: C3                 ret
  10006C46: 90                 nop
  10006C47: 90                 nop
  10006C48: 90                 nop
  10006C49: 90                 nop
  10006C4A: 90                 nop
  10006C4B: 90                 nop
  10006C4C: 90                 nop
  10006C4D: 90                 nop
  10006C4E: 90                 nop
  10006C4F: 90                 nop
  10006C50: 6A FF              push        0FFFFFFFFh
  10006C52: 68 46 BD 00 10     push        1000BD46h
  10006C57: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10006C5D: 50                 push        eax
  10006C5E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10006C65: 83 EC 08           sub         esp,8
  10006C68: 56                 push        esi
  10006C69: 8B F1              mov         esi,ecx
  10006C6B: C7 44 24 04 00 00  mov         dword ptr [esp+4],0
            00 00
  10006C73: 8B 86 8C 00 00 00  mov         eax,dword ptr [esi+0000008Ch]
  10006C79: 85 C0              test        eax,eax
  10006C7B: 0F 85 AD 00 00 00  jne         10006D2E
  10006C81: 68 E0 00 00 00     push        0E0h
  10006C86: E8 6B 47 00 00     call        1000B3F6
  10006C8B: 83 C4 04           add         esp,4
  10006C8E: 89 44 24 08        mov         dword ptr [esp+8],eax
  10006C92: 85 C0              test        eax,eax
  10006C94: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  10006C9C: 74 16              je          10006CB4
  10006C9E: 8D 4C 24 04        lea         ecx,[esp+4]
  10006CA2: 68 40 30 01 10     push        10013040h    ; L"XForm In"
  10006CA7: 51                 push        ecx
  10006CA8: 56                 push        esi
  10006CA9: 6A 00              push        0
  10006CAB: 8B C8              mov         ecx,eax
  10006CAD: E8 5E 06 00 00     call        10007310
  10006CB2: EB 02              jmp         10006CB6
  10006CB4: 33 C0              xor         eax,eax
  10006CB6: 85 C0              test        eax,eax
  10006CB8: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  10006CC0: 89 86 8C 00 00 00  mov         dword ptr [esi+0000008Ch],eax
  10006CC6: 0F 84 9F 00 00 00  je          10006D6B
  10006CCC: 68 A8 00 00 00     push        0A8h
  10006CD1: E8 20 47 00 00     call        1000B3F6
  10006CD6: 83 C4 04           add         esp,4
  10006CD9: 89 44 24 08        mov         dword ptr [esp+8],eax
  10006CDD: 85 C0              test        eax,eax
  10006CDF: C7 44 24 14 01 00  mov         dword ptr [esp+14h],1
            00 00
  10006CE7: 74 16              je          10006CFF
  10006CE9: 8D 54 24 04        lea         edx,[esp+4]
  10006CED: 68 2C 30 01 10     push        1001302Ch    ; L"XForm Out"
  10006CF2: 52                 push        edx
  10006CF3: 56                 push        esi
  10006CF4: 6A 00              push        0
  10006CF6: 8B C8              mov         ecx,eax
  10006CF8: E8 63 0A 00 00     call        10007760
  10006CFD: EB 02              jmp         10006D01
  10006CFF: 33 C0              xor         eax,eax
  10006D01: 85 C0              test        eax,eax
  10006D03: C7 44 24 14 FF FF  mov         dword ptr [esp+14h],0FFFFFFFFh
            FF FF
  10006D0B: 89 86 90 00 00 00  mov         dword ptr [esi+00000090h],eax
  10006D11: 75 1B              jne         10006D2E
  10006D13: 8B 8E 8C 00 00 00  mov         ecx,dword ptr [esi+0000008Ch]
  10006D19: 85 C9              test        ecx,ecx
  10006D1B: 74 07              je          10006D24
  10006D1D: 8B 01              mov         eax,dword ptr [ecx]
  10006D1F: 6A 01              push        1
  10006D21: FF 50 0C           call        dword ptr [eax+0Ch]
  10006D24: C7 86 8C 00 00 00  mov         dword ptr [esi+0000008Ch],0
            00 00 00 00
  10006D2E: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10006D32: 85 C0              test        eax,eax
  10006D34: 75 18              jne         10006D4E
  10006D36: 8B 86 8C 00 00 00  mov         eax,dword ptr [esi+0000008Ch]
  10006D3C: 5E                 pop         esi
  10006D3D: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006D41: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006D48: 83 C4 14           add         esp,14h
  10006D4B: C2 04 00           ret         4
  10006D4E: 83 F8 01           cmp         eax,1
  10006D51: 75 18              jne         10006D6B
  10006D53: 8B 86 90 00 00 00  mov         eax,dword ptr [esi+00000090h]
  10006D59: 5E                 pop         esi
  10006D5A: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10006D5E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006D65: 83 C4 14           add         esp,14h
  10006D68: C2 04 00           ret         4
  10006D6B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006D6F: 33 C0              xor         eax,eax
  10006D71: 5E                 pop         esi
  10006D72: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10006D79: 83 C4 14           add         esp,14h
  10006D7C: C2 04 00           ret         4
  10006D7F: 90                 nop
  10006D80: 56                 push        esi
  10006D81: 57                 push        edi
  10006D82: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10006D86: 85 FF              test        edi,edi
  10006D88: 75 0A              jne         10006D94
  10006D8A: 5F                 pop         edi
  10006D8B: B8 03 40 00 80     mov         eax,80004003h
  10006D90: 5E                 pop         esi
  10006D91: C2 0C 00           ret         0Ch
  10006D94: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10006D98: 68 5C 30 01 10     push        1001305Ch
  10006D9D: 56                 push        esi
  10006D9E: E8 ED 28 00 00     call        10009690
  10006DA3: 85 C0              test        eax,eax
  10006DA5: 75 18              jne         10006DBF
  10006DA7: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006DAB: 6A 00              push        0
  10006DAD: 8B 50 F4           mov         edx,dword ptr [eax-0Ch]
  10006DB0: 8D 48 F4           lea         ecx,[eax-0Ch]
  10006DB3: FF 52 1C           call        dword ptr [edx+1Ch]
  10006DB6: 85 C0              test        eax,eax
  10006DB8: 74 2C              je          10006DE6
  10006DBA: 83 C0 0C           add         eax,0Ch
  10006DBD: EB 29              jmp         10006DE8
  10006DBF: 68 54 30 01 10     push        10013054h    ; L"Out"
  10006DC4: 56                 push        esi
  10006DC5: E8 C6 28 00 00     call        10009690
  10006DCA: 85 C0              test        eax,eax
  10006DCC: 75 3B              jne         10006E09
  10006DCE: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006DD2: 6A 01              push        1
  10006DD4: 8B 50 F4           mov         edx,dword ptr [eax-0Ch]
  10006DD7: 8D 48 F4           lea         ecx,[eax-0Ch]
  10006DDA: FF 52 1C           call        dword ptr [edx+1Ch]
  10006DDD: 85 C0              test        eax,eax
  10006DDF: 74 05              je          10006DE6
  10006DE1: 83 C0 0C           add         eax,0Ch
  10006DE4: EB 02              jmp         10006DE8
  10006DE6: 33 C0              xor         eax,eax
  10006DE8: 33 F6              xor         esi,esi
  10006DEA: 89 07              mov         dword ptr [edi],eax
  10006DEC: 85 C0              test        eax,eax
  10006DEE: 74 0D              je          10006DFD
  10006DF0: 8B 08              mov         ecx,dword ptr [eax]
  10006DF2: 50                 push        eax
  10006DF3: FF 51 04           call        dword ptr [ecx+4]
  10006DF6: 8B C6              mov         eax,esi
  10006DF8: 5F                 pop         edi
  10006DF9: 5E                 pop         esi
  10006DFA: C2 0C 00           ret         0Ch
  10006DFD: BE 0E 00 07 80     mov         esi,8007000Eh
  10006E02: 5F                 pop         edi
  10006E03: 8B C6              mov         eax,esi
  10006E05: 5E                 pop         esi
  10006E06: C2 0C 00           ret         0Ch
  10006E09: C7 07 00 00 00 00  mov         dword ptr [edi],0
  10006E0F: 5F                 pop         edi
  10006E10: B8 16 02 04 80     mov         eax,80040216h
  10006E15: 5E                 pop         esi
  10006E16: C2 0C 00           ret         0Ch
  10006E19: 90                 nop
  10006E1A: 90                 nop
  10006E1B: 90                 nop
  10006E1C: 90                 nop
  10006E1D: 90                 nop
  10006E1E: 90                 nop
  10006E1F: 90                 nop
  10006E20: 33 C0              xor         eax,eax
  10006E22: C3                 ret
  10006E23: 90                 nop
  10006E24: 90                 nop
  10006E25: 90                 nop
  10006E26: 90                 nop
  10006E27: 90                 nop
  10006E28: 90                 nop
  10006E29: 90                 nop
  10006E2A: 90                 nop
  10006E2B: 90                 nop
  10006E2C: 90                 nop
  10006E2D: 90                 nop
  10006E2E: 90                 nop
  10006E2F: 90                 nop
  10006E30: 33 C0              xor         eax,eax
  10006E32: C2 08 00           ret         8
  10006E35: 90                 nop
  10006E36: 90                 nop
  10006E37: 90                 nop
  10006E38: 90                 nop
  10006E39: 90                 nop
  10006E3A: 90                 nop
  10006E3B: 90                 nop
  10006E3C: 90                 nop
  10006E3D: 90                 nop
  10006E3E: 90                 nop
  10006E3F: 90                 nop
  10006E40: 83 EC 48           sub         esp,48h
  10006E43: 33 D2              xor         edx,edx
  10006E45: 53                 push        ebx
  10006E46: 56                 push        esi
  10006E47: 57                 push        edi
  10006E48: 8B F9              mov         edi,ecx
  10006E4A: 8B B7 8C 00 00 00  mov         esi,dword ptr [edi+0000008Ch]
  10006E50: 8B 5F 54           mov         ebx,dword ptr [edi+54h]
  10006E53: 81 C6 A8 00 00 00  add         esi,0A8h
  10006E59: 85 DB              test        ebx,ebx
  10006E5B: 8B 46 08           mov         eax,dword ptr [esi+8]
  10006E5E: 0F 95 C2           setne       dl
  10006E61: A8 01              test        al,1
  10006E63: 75 03              jne         10006E68
  10006E65: 83 CA 02           or          edx,2
  10006E68: F6 C4 01           test        ah,1
  10006E6B: 74 05              je          10006E72
  10006E6D: 8D 5E 18           lea         ebx,[esi+18h]
  10006E70: EB 02              jmp         10006E74
  10006E72: 33 DB              xor         ebx,ebx
  10006E74: A8 10              test        al,10h
  10006E76: 74 05              je          10006E7D
  10006E78: 8D 4E 10           lea         ecx,[esi+10h]
  10006E7B: EB 02              jmp         10006E7F
  10006E7D: 33 C9              xor         ecx,ecx
  10006E7F: 8B 87 90 00 00 00  mov         eax,dword ptr [edi+00000090h]
  10006E85: 55                 push        ebp
  10006E86: 52                 push        edx
  10006E87: 53                 push        ebx
  10006E88: 8B 80 98 00 00 00  mov         eax,dword ptr [eax+00000098h]
  10006E8E: 51                 push        ecx
  10006E8F: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10006E93: 8B 28              mov         ebp,dword ptr [eax]
  10006E95: 51                 push        ecx
  10006E96: 50                 push        eax
  10006E97: FF 55 1C           call        dword ptr [ebp+1Ch]
  10006E9A: 8B 54 24 60        mov         edx,dword ptr [esp+60h]
  10006E9E: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10006EA2: 33 DB              xor         ebx,ebx
  10006EA4: 5D                 pop         ebp
  10006EA5: 3B C3              cmp         eax,ebx
  10006EA7: 89 0A              mov         dword ptr [edx],ecx
  10006EA9: 0F 8C FF 00 00 00  jl          10006FAE
  10006EAF: 8B 01              mov         eax,dword ptr [ecx]
  10006EB1: 8D 54 24 10        lea         edx,[esp+10h]
  10006EB5: 52                 push        edx
  10006EB6: 68 58 DC 00 10     push        1000DC58h
  10006EBB: 51                 push        ecx
  10006EBC: FF 10              call        dword ptr [eax]
  10006EBE: 85 C0              test        eax,eax
  10006EC0: 7C 7F              jl          10006F41
  10006EC2: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10006EC6: 8D 54 24 24        lea         edx,[esp+24h]
  10006ECA: 52                 push        edx
  10006ECB: 6A 10              push        10h
  10006ECD: 8B 08              mov         ecx,dword ptr [eax]
  10006ECF: 50                 push        eax
  10006ED0: FF 51 4C           call        dword ptr [ecx+4Ch]
  10006ED3: 8B 46 04           mov         eax,dword ptr [esi+4]
  10006ED6: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  10006EDA: 89 44 24 28        mov         dword ptr [esp+28h],eax
  10006EDE: 8B 46 08           mov         eax,dword ptr [esi+8]
  10006EE1: 8B C8              mov         ecx,eax
  10006EE3: C7 44 24 24 20 00  mov         dword ptr [esp+24h],20h
            00 00
  10006EEB: 33 CA              xor         ecx,edx
  10006EED: 8B 56 10           mov         edx,dword ptr [esi+10h]
  10006EF0: 83 E1 08           and         ecx,8
  10006EF3: 89 54 24 34        mov         dword ptr [esp+34h],edx
  10006EF7: 8B 56 1C           mov         edx,dword ptr [esi+1Ch]
  10006EFA: 33 C8              xor         ecx,eax
  10006EFC: 8B 46 14           mov         eax,dword ptr [esi+14h]
  10006EFF: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  10006F03: 8B 4E 18           mov         ecx,dword ptr [esi+18h]
  10006F06: 89 44 24 38        mov         dword ptr [esp+38h],eax
  10006F0A: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10006F0E: 89 54 24 40        mov         dword ptr [esp+40h],edx
  10006F12: 8D 54 24 24        lea         edx,[esp+24h]
  10006F16: 89 4C 24 3C        mov         dword ptr [esp+3Ch],ecx
  10006F1A: 8B 08              mov         ecx,dword ptr [eax]
  10006F1C: 52                 push        edx
  10006F1D: 6A 20              push        20h
  10006F1F: 50                 push        eax
  10006F20: FF 51 50           call        dword ptr [ecx+50h]
  10006F23: F6 46 08 04        test        byte ptr [esi+8],4
  10006F27: 74 03              je          10006F2C
  10006F29: 89 5F 54           mov         dword ptr [edi+54h],ebx
  10006F2C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10006F30: 50                 push        eax
  10006F31: 8B 08              mov         ecx,dword ptr [eax]
  10006F33: FF 51 08           call        dword ptr [ecx+8]
  10006F36: 5F                 pop         edi
  10006F37: 5E                 pop         esi
  10006F38: 33 C0              xor         eax,eax
  10006F3A: 5B                 pop         ebx
  10006F3B: 83 C4 48           add         esp,48h
  10006F3E: C2 08 00           ret         8
  10006F41: F6 46 08 10        test        byte ptr [esi+8],10h
  10006F45: 74 12              je          10006F59
  10006F47: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006F4B: 8D 4E 18           lea         ecx,[esi+18h]
  10006F4E: 51                 push        ecx
  10006F4F: 8D 4E 10           lea         ecx,[esi+10h]
  10006F52: 8B 10              mov         edx,dword ptr [eax]
  10006F54: 51                 push        ecx
  10006F55: 50                 push        eax
  10006F56: FF 52 18           call        dword ptr [edx+18h]
  10006F59: F6 46 08 01        test        byte ptr [esi+8],1
  10006F5D: 74 0C              je          10006F6B
  10006F5F: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006F63: 6A 01              push        1
  10006F65: 50                 push        eax
  10006F66: 8B 10              mov         edx,dword ptr [eax]
  10006F68: FF 52 20           call        dword ptr [edx+20h]
  10006F6B: F6 46 08 04        test        byte ptr [esi+8],4
  10006F6F: 74 0F              je          10006F80
  10006F71: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006F75: 6A 01              push        1
  10006F77: 50                 push        eax
  10006F78: 8B 08              mov         ecx,dword ptr [eax]
  10006F7A: FF 51 40           call        dword ptr [ecx+40h]
  10006F7D: 89 5F 54           mov         dword ptr [edi+54h],ebx
  10006F80: 8B 44 24 58        mov         eax,dword ptr [esp+58h]
  10006F84: 8D 4C 24 14        lea         ecx,[esp+14h]
  10006F88: 51                 push        ecx
  10006F89: 8D 4C 24 20        lea         ecx,[esp+20h]
  10006F8D: 8B 10              mov         edx,dword ptr [eax]
  10006F8F: 51                 push        ecx
  10006F90: 50                 push        eax
  10006F91: FF 52 44           call        dword ptr [edx+44h]
  10006F94: 85 C0              test        eax,eax
  10006F96: 75 14              jne         10006FAC
  10006F98: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10006F9C: 8D 4C 24 14        lea         ecx,[esp+14h]
  10006FA0: 51                 push        ecx
  10006FA1: 8D 4C 24 20        lea         ecx,[esp+20h]
  10006FA5: 8B 10              mov         edx,dword ptr [eax]
  10006FA7: 51                 push        ecx
  10006FA8: 50                 push        eax
  10006FA9: FF 52 48           call        dword ptr [edx+48h]
  10006FAC: 33 C0              xor         eax,eax
  10006FAE: 5F                 pop         edi
  10006FAF: 5E                 pop         esi
  10006FB0: 5B                 pop         ebx
  10006FB1: 83 C4 48           add         esp,48h
  10006FB4: C2 08 00           ret         8
  10006FB7: 90                 nop
  10006FB8: 90                 nop
  10006FB9: 90                 nop
  10006FBA: 90                 nop
  10006FBB: 90                 nop
  10006FBC: 90                 nop
  10006FBD: 90                 nop
  10006FBE: 90                 nop
  10006FBF: 90                 nop
  10006FC0: 56                 push        esi
  10006FC1: 8B F1              mov         esi,ecx
  10006FC3: 57                 push        edi
  10006FC4: 8B 86 8C 00 00 00  mov         eax,dword ptr [esi+0000008Ch]
  10006FCA: 8B 88 C8 00 00 00  mov         ecx,dword ptr [eax+000000C8h]
  10006FD0: 85 C9              test        ecx,ecx
  10006FD2: 74 1C              je          10006FF0
  10006FD4: 8B 8E 90 00 00 00  mov         ecx,dword ptr [esi+00000090h]
  10006FDA: 8B 81 9C 00 00 00  mov         eax,dword ptr [ecx+0000009Ch]
  10006FE0: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10006FE4: 51                 push        ecx
  10006FE5: 50                 push        eax
  10006FE6: 8B 10              mov         edx,dword ptr [eax]
  10006FE8: FF 52 18           call        dword ptr [edx+18h]
  10006FEB: 5F                 pop         edi
  10006FEC: 5E                 pop         esi
  10006FED: C2 04 00           ret         4
  10006FF0: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10006FF4: 8D 54 24 0C        lea         edx,[esp+0Ch]
  10006FF8: 52                 push        edx
  10006FF9: 57                 push        edi
  10006FFA: 8B CE              mov         ecx,esi
  10006FFC: E8 3F FE FF FF     call        10006E40
  10007001: 85 C0              test        eax,eax
  10007003: 7C 41              jl          10007046
  10007005: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10007009: 8B 06              mov         eax,dword ptr [esi]
  1000700B: 51                 push        ecx
  1000700C: 57                 push        edi
  1000700D: 8B CE              mov         ecx,esi
  1000700F: FF 50 24           call        dword ptr [eax+24h]
  10007012: 8B F8              mov         edi,eax
  10007014: 85 FF              test        edi,edi
  10007016: 7C 22              jl          1000703A
  10007018: 75 31              jne         1000704B
  1000701A: 8B 96 90 00 00 00  mov         edx,dword ptr [esi+00000090h]
  10007020: 8B 82 9C 00 00 00  mov         eax,dword ptr [edx+0000009Ch]
  10007026: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000702A: 52                 push        edx
  1000702B: 50                 push        eax
  1000702C: 8B 08              mov         ecx,dword ptr [eax]
  1000702E: FF 51 18           call        dword ptr [ecx+18h]
  10007031: 8B F8              mov         edi,eax
  10007033: C7 46 54 00 00 00  mov         dword ptr [esi+54h],0
            00
  1000703A: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000703E: 50                 push        eax
  1000703F: 8B 10              mov         edx,dword ptr [eax]
  10007041: FF 52 08           call        dword ptr [edx+8]
  10007044: 8B C7              mov         eax,edi
  10007046: 5F                 pop         edi
  10007047: 5E                 pop         esi
  10007048: C2 04 00           ret         4
  1000704B: 83 FF 01           cmp         edi,1
  1000704E: 75 EA              jne         1000703A
  10007050: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007054: 50                 push        eax
  10007055: 8B 08              mov         ecx,dword ptr [eax]
  10007057: FF 51 08           call        dword ptr [ecx+8]
  1000705A: 8B 46 58           mov         eax,dword ptr [esi+58h]
  1000705D: 89 7E 54           mov         dword ptr [esi+54h],edi
  10007060: 85 C0              test        eax,eax
  10007062: 75 10              jne         10007074
  10007064: 6A 00              push        0
  10007066: 6A 00              push        0
  10007068: 6A 0B              push        0Bh
  1000706A: 8B CE              mov         ecx,esi
  1000706C: E8 7F BB FF FF     call        10002BF0
  10007071: 89 7E 58           mov         dword ptr [esi+58h],edi
  10007074: 5F                 pop         edi
  10007075: 33 C0              xor         eax,eax
  10007077: 5E                 pop         esi
  10007078: C2 04 00           ret         4
  1000707B: 90                 nop
  1000707C: 90                 nop
  1000707D: 90                 nop
  1000707E: 90                 nop
  1000707F: 90                 nop
  10007080: B8 01 00 00 00     mov         eax,1
  10007085: C2 18 00           ret         18h
  10007088: 90                 nop
  10007089: 90                 nop
  1000708A: 90                 nop
  1000708B: 90                 nop
  1000708C: 90                 nop
  1000708D: 90                 nop
  1000708E: 90                 nop
  1000708F: 90                 nop
  10007090: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  10007096: 33 C0              xor         eax,eax
  10007098: 85 C9              test        ecx,ecx
  1000709A: 74 05              je          100070A1
  1000709C: 8B 01              mov         eax,dword ptr [ecx]
  1000709E: FF 60 4C           jmp         dword ptr [eax+4Ch]
  100070A1: C3                 ret
  100070A2: 90                 nop
  100070A3: 90                 nop
  100070A4: 90                 nop
  100070A5: 90                 nop
  100070A6: 90                 nop
  100070A7: 90                 nop
  100070A8: 90                 nop
  100070A9: 90                 nop
  100070AA: 90                 nop
  100070AB: 90                 nop
  100070AC: 90                 nop
  100070AD: 90                 nop
  100070AE: 90                 nop
  100070AF: 90                 nop
  100070B0: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  100070B6: 33 C0              xor         eax,eax
  100070B8: 85 C9              test        ecx,ecx
  100070BA: 74 05              je          100070C1
  100070BC: 8B 01              mov         eax,dword ptr [ecx]
  100070BE: FF 60 50           jmp         dword ptr [eax+50h]
  100070C1: C3                 ret
  100070C2: 90                 nop
  100070C3: 90                 nop
  100070C4: 90                 nop
  100070C5: 90                 nop
  100070C6: 90                 nop
  100070C7: 90                 nop
  100070C8: 90                 nop
  100070C9: 90                 nop
  100070CA: 90                 nop
  100070CB: 90                 nop
  100070CC: 90                 nop
  100070CD: 90                 nop
  100070CE: 90                 nop
  100070CF: 90                 nop
  100070D0: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  100070D6: 8B 01              mov         eax,dword ptr [ecx]
  100070D8: FF 60 54           jmp         dword ptr [eax+54h]
  100070DB: 90                 nop
  100070DC: 90                 nop
  100070DD: 90                 nop
  100070DE: 90                 nop
  100070DF: 90                 nop
  100070E0: 6A FF              push        0FFFFFFFFh
  100070E2: 68 60 BD 00 10     push        1000BD60h
  100070E7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100070ED: 50                 push        eax
  100070EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100070F5: 51                 push        ecx
  100070F6: 53                 push        ebx
  100070F7: 8B 1D 2C C0 00 10  mov         ebx,dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100070FD: 55                 push        ebp
  100070FE: 56                 push        esi
  100070FF: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  10007103: 57                 push        edi
  10007104: 8D 6E 50           lea         ebp,[esi+50h]
  10007107: 55                 push        ebp
  10007108: 89 6C 24 28        mov         dword ptr [esp+28h],ebp
  1000710C: FF D3              call        ebx
  1000710E: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  10007111: 33 C0              xor         eax,eax
  10007113: 3B C8              cmp         ecx,eax
  10007115: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  10007119: 74 66              je          10007181
  1000711B: 8B 8E 80 00 00 00  mov         ecx,dword ptr [esi+00000080h]
  10007121: 3B C8              cmp         ecx,eax
  10007123: 74 56              je          1000717B
  10007125: 39 41 18           cmp         dword ptr [ecx+18h],eax
  10007128: 74 51              je          1000717B
  1000712A: 8B 96 84 00 00 00  mov         edx,dword ptr [esi+00000084h]
  10007130: 39 42 18           cmp         dword ptr [edx+18h],eax
  10007133: 74 46              je          1000717B
  10007135: 8B 01              mov         eax,dword ptr [ecx]
  10007137: FF 50 18           call        dword ptr [eax+18h]
  1000713A: 8D 7E 68           lea         edi,[esi+68h]
  1000713D: 57                 push        edi
  1000713E: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  10007142: FF D3              call        ebx
  10007144: 8B 8E 84 00 00 00  mov         ecx,dword ptr [esi+00000084h]
  1000714A: C6 44 24 1C 01     mov         byte ptr [esp+1Ch],1
  1000714F: 8B 11              mov         edx,dword ptr [ecx]
  10007151: FF 52 18           call        dword ptr [edx+18h]
  10007154: 8B 46 F4           mov         eax,dword ptr [esi-0Ch]
  10007157: 8D 4E F4           lea         ecx,[esi-0Ch]
  1000715A: FF 50 3C           call        dword ptr [eax+3Ch]
  1000715D: 8B D8              mov         ebx,eax
  1000715F: 33 C0              xor         eax,eax
  10007161: 3B D8              cmp         ebx,eax
  10007163: 7C 06              jl          1000716B
  10007165: 89 46 08           mov         dword ptr [esi+8],eax
  10007168: 89 46 44           mov         dword ptr [esi+44h],eax
  1000716B: 8B 35 28 C0 00 10  mov         esi,dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007171: 57                 push        edi
  10007172: FF D6              call        esi
  10007174: 55                 push        ebp
  10007175: FF D6              call        esi
  10007177: 8B C3              mov         eax,ebx
  10007179: EB 0F              jmp         1000718A
  1000717B: 89 46 08           mov         dword ptr [esi+8],eax
  1000717E: 89 46 44           mov         dword ptr [esi+44h],eax
  10007181: 55                 push        ebp
  10007182: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007188: 33 C0              xor         eax,eax
  1000718A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000718E: 5F                 pop         edi
  1000718F: 5E                 pop         esi
  10007190: 5D                 pop         ebp
  10007191: 5B                 pop         ebx
  10007192: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007199: 83 C4 10           add         esp,10h
  1000719C: C2 04 00           ret         4
  1000719F: 90                 nop
  100071A0: 6A FF              push        0FFFFFFFFh
  100071A2: 68 80 BD 00 10     push        1000BD80h
  100071A7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100071AD: 50                 push        eax
  100071AE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100071B5: 51                 push        ecx
  100071B6: 53                 push        ebx
  100071B7: 8B 1D 2C C0 00 10  mov         ebx,dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100071BD: 55                 push        ebp
  100071BE: 56                 push        esi
  100071BF: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  100071C3: 57                 push        edi
  100071C4: 8D 46 50           lea         eax,[esi+50h]
  100071C7: 50                 push        eax
  100071C8: 89 44 24 28        mov         dword ptr [esp+28h],eax
  100071CC: FF D3              call        ebx
  100071CE: 8B 46 08           mov         eax,dword ptr [esi+8]
  100071D1: BF 01 00 00 00     mov         edi,1
  100071D6: 33 ED              xor         ebp,ebp
  100071D8: 3B C7              cmp         eax,edi
  100071DA: 89 6C 24 1C        mov         dword ptr [esp+1Ch],ebp
  100071DE: 74 6C              je          1000724C
  100071E0: 8B 8E 80 00 00 00  mov         ecx,dword ptr [esi+00000080h]
  100071E6: 3B CD              cmp         ecx,ebp
  100071E8: 74 48              je          10007232
  100071EA: 39 69 18           cmp         dword ptr [ecx+18h],ebp
  100071ED: 74 43              je          10007232
  100071EF: 8B 8E 84 00 00 00  mov         ecx,dword ptr [esi+00000084h]
  100071F5: 39 69 18           cmp         dword ptr [ecx+18h],ebp
  100071F8: 74 4F              je          10007249
  100071FA: 3B C5              cmp         eax,ebp
  100071FC: 75 2A              jne         10007228
  100071FE: 8D 7E 68           lea         edi,[esi+68h]
  10007201: 57                 push        edi
  10007202: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  10007206: FF D3              call        ebx
  10007208: 8B 56 F4           mov         edx,dword ptr [esi-0Ch]
  1000720B: 8D 4E F4           lea         ecx,[esi-0Ch]
  1000720E: C6 44 24 1C 01     mov         byte ptr [esp+1Ch],1
  10007213: FF 52 38           call        dword ptr [edx+38h]
  10007216: 57                 push        edi
  10007217: 8B E8              mov         ebp,eax
  10007219: C6 44 24 20 00     mov         byte ptr [esp+20h],0
  1000721E: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007224: 85 ED              test        ebp,ebp
  10007226: 7C 24              jl          1000724C
  10007228: 56                 push        esi
  10007229: E8 32 B5 FF FF     call        10002760
  1000722E: 8B E8              mov         ebp,eax
  10007230: EB 1A              jmp         1000724C
  10007232: 8B 8E 84 00 00 00  mov         ecx,dword ptr [esi+00000084h]
  10007238: 3B CD              cmp         ecx,ebp
  1000723A: 74 0D              je          10007249
  1000723C: 39 6E 44           cmp         dword ptr [esi+44h],ebp
  1000723F: 75 08              jne         10007249
  10007241: 8B 01              mov         eax,dword ptr [ecx]
  10007243: FF 50 4C           call        dword ptr [eax+4Ch]
  10007246: 89 7E 44           mov         dword ptr [esi+44h],edi
  10007249: 89 7E 08           mov         dword ptr [esi+8],edi
  1000724C: 8B 4C 24 24        mov         ecx,dword ptr [esp+24h]
  10007250: 33 C0              xor         eax,eax
  10007252: 89 46 48           mov         dword ptr [esi+48h],eax
  10007255: 51                 push        ecx
  10007256: 89 46 4C           mov         dword ptr [esi+4Ch],eax
  10007259: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000725F: 5F                 pop         edi
  10007260: 8B C5              mov         eax,ebp
  10007262: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10007266: 5E                 pop         esi
  10007267: 5D                 pop         ebp
  10007268: 5B                 pop         ebx
  10007269: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007270: 83 C4 10           add         esp,10h
  10007273: C2 04 00           ret         4
  10007276: 90                 nop
  10007277: 90                 nop
  10007278: 90                 nop
  10007279: 90                 nop
  1000727A: 90                 nop
  1000727B: 90                 nop
  1000727C: 90                 nop
  1000727D: 90                 nop
  1000727E: 90                 nop
  1000727F: 90                 nop
  10007280: 8B 89 90 00 00 00  mov         ecx,dword ptr [ecx+00000090h]
  10007286: 85 C9              test        ecx,ecx
  10007288: 74 26              je          100072B0
  1000728A: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000728E: 8B 01              mov         eax,dword ptr [ecx]
  10007290: 52                 push        edx
  10007291: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  10007295: 52                 push        edx
  10007296: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000729A: 52                 push        edx
  1000729B: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000729F: 52                 push        edx
  100072A0: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  100072A4: 52                 push        edx
  100072A5: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  100072A9: 52                 push        edx
  100072AA: FF 50 58           call        dword ptr [eax+58h]
  100072AD: C2 18 00           ret         18h
  100072B0: 33 C0              xor         eax,eax
  100072B2: C2 18 00           ret         18h
  100072B5: 90                 nop
  100072B6: 90                 nop
  100072B7: 90                 nop
  100072B8: 90                 nop
  100072B9: 90                 nop
  100072BA: 90                 nop
  100072BB: 90                 nop
  100072BC: 90                 nop
  100072BD: 90                 nop
  100072BE: 90                 nop
  100072BF: 90                 nop
  100072C0: 8B 81 D8 00 00 00  mov         eax,dword ptr [ecx+000000D8h]
  100072C6: 8B 90 90 00 00 00  mov         edx,dword ptr [eax+00000090h]
  100072CC: 8B 42 18           mov         eax,dword ptr [edx+18h]
  100072CF: 85 C0              test        eax,eax
  100072D1: 75 06              jne         100072D9
  100072D3: B8 09 02 04 80     mov         eax,80040209h
  100072D8: C3                 ret
  100072D9: 8A 81 A1 00 00 00  mov         al,byte ptr [ecx+000000A1h]
  100072DF: 84 C0              test        al,al
  100072E1: 74 06              je          100072E9
  100072E3: B8 01 00 00 00     mov         eax,1
  100072E8: C3                 ret
  100072E9: 8B 41 28           mov         eax,dword ptr [ecx+28h]
  100072EC: 8B 50 14           mov         edx,dword ptr [eax+14h]
  100072EF: 85 D2              test        edx,edx
  100072F1: 75 06              jne         100072F9
  100072F3: B8 27 02 04 80     mov         eax,80040227h
  100072F8: C3                 ret
  100072F9: 8A 41 24           mov         al,byte ptr [ecx+24h]
  100072FC: F6 D8              neg         al
  100072FE: 1B C0              sbb         eax,eax
  10007300: 25 0B 02 04 80     and         eax,8004020Bh
  10007305: C3                 ret
  10007306: 90                 nop
  10007307: 90                 nop
  10007308: 90                 nop
  10007309: 90                 nop
  1000730A: 90                 nop
  1000730B: 90                 nop
  1000730C: 90                 nop
  1000730D: 90                 nop
  1000730E: 90                 nop
  1000730F: 90                 nop
  10007310: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007314: 56                 push        esi
  10007315: 57                 push        edi
  10007316: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1000731A: 8B F1              mov         esi,ecx
  1000731C: 50                 push        eax
  1000731D: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10007321: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007325: 8D 57 5C           lea         edx,[edi+5Ch]
  10007328: 51                 push        ecx
  10007329: 52                 push        edx
  1000732A: 57                 push        edi
  1000732B: 50                 push        eax
  1000732C: 8B CE              mov         ecx,esi
  1000732E: E8 FD D1 FF FF     call        10004530
  10007333: 89 BE D8 00 00 00  mov         dword ptr [esi+000000D8h],edi
  10007339: C7 06 D8 F9 00 10  mov         dword ptr [esi],1000F9D8h
  1000733F: C7 46 0C 90 F9 00  mov         dword ptr [esi+0Ch],1000F990h
            10
  10007346: C7 46 10 7C F9 00  mov         dword ptr [esi+10h],1000F97Ch    ; "0k"
            10
  1000734D: C7 86 98 00 00 00  mov         dword ptr [esi+00000098h],1000F958h
            58 F9 00 10
  10007357: 8B C6              mov         eax,esi
  10007359: 5F                 pop         edi
  1000735A: 5E                 pop         esi
  1000735B: C2 10 00           ret         10h
  1000735E: 90                 nop
  1000735F: 90                 nop
  10007360: 56                 push        esi
  10007361: 8B F1              mov         esi,ecx
  10007363: E8 18 00 00 00     call        10007380
  10007368: F6 44 24 08 01     test        byte ptr [esp+8],1
  1000736D: 74 09              je          10007378
  1000736F: 56                 push        esi
  10007370: E8 7B 40 00 00     call        1000B3F0
  10007375: 83 C4 04           add         esp,4
  10007378: 8B C6              mov         eax,esi
  1000737A: 5E                 pop         esi
  1000737B: C2 04 00           ret         4
  1000737E: 90                 nop
  1000737F: 90                 nop
  10007380: E9 0B D2 FF FF     jmp         10004590
  10007385: 90                 nop
  10007386: 90                 nop
  10007387: 90                 nop
  10007388: 90                 nop
  10007389: 90                 nop
  1000738A: 90                 nop
  1000738B: 90                 nop
  1000738C: 90                 nop
  1000738D: 90                 nop
  1000738E: 90                 nop
  1000738F: 90                 nop
  10007390: 56                 push        esi
  10007391: 8B F1              mov         esi,ecx
  10007393: 57                 push        edi
  10007394: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10007398: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1000739E: 57                 push        edi
  1000739F: 6A 00              push        0
  100073A1: 8B 01              mov         eax,dword ptr [ecx]
  100073A3: FF 50 48           call        dword ptr [eax+48h]
  100073A6: 85 C0              test        eax,eax
  100073A8: 7C 08              jl          100073B2
  100073AA: 57                 push        edi
  100073AB: 8B CE              mov         ecx,esi
  100073AD: E8 BE C8 FF FF     call        10003C70
  100073B2: 5F                 pop         edi
  100073B3: 5E                 pop         esi
  100073B4: C2 04 00           ret         4
  100073B7: 90                 nop
  100073B8: 90                 nop
  100073B9: 90                 nop
  100073BA: 90                 nop
  100073BB: 90                 nop
  100073BC: 90                 nop
  100073BD: 90                 nop
  100073BE: 90                 nop
  100073BF: 90                 nop
  100073C0: 56                 push        esi
  100073C1: 8B F1              mov         esi,ecx
  100073C3: 6A 00              push        0
  100073C5: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  100073CB: 8B 01              mov         eax,dword ptr [ecx]
  100073CD: FF 50 4C           call        dword ptr [eax+4Ch]
  100073D0: 8B CE              mov         ecx,esi
  100073D2: E8 89 D3 FF FF     call        10004760
  100073D7: 5E                 pop         esi
  100073D8: C3                 ret
  100073D9: 90                 nop
  100073DA: 90                 nop
  100073DB: 90                 nop
  100073DC: 90                 nop
  100073DD: 90                 nop
  100073DE: 90                 nop
  100073DF: 90                 nop
  100073E0: 56                 push        esi
  100073E1: 8B F1              mov         esi,ecx
  100073E3: 57                 push        edi
  100073E4: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  100073E8: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  100073EE: 57                 push        edi
  100073EF: 6A 00              push        0
  100073F1: 8B 01              mov         eax,dword ptr [ecx]
  100073F3: FF 50 50           call        dword ptr [eax+50h]
  100073F6: 85 C0              test        eax,eax
  100073F8: 7C 08              jl          10007402
  100073FA: 57                 push        edi
  100073FB: 8B CE              mov         ecx,esi
  100073FD: E8 5E CD FF FF     call        10004160
  10007402: 5F                 pop         edi
  10007403: 5E                 pop         esi
  10007404: C2 04 00           ret         4
  10007407: 90                 nop
  10007408: 90                 nop
  10007409: 90                 nop
  1000740A: 90                 nop
  1000740B: 90                 nop
  1000740C: 90                 nop
  1000740D: 90                 nop
  1000740E: 90                 nop
  1000740F: 90                 nop
  10007410: 56                 push        esi
  10007411: 8B F1              mov         esi,ecx
  10007413: 57                 push        edi
  10007414: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10007418: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1000741E: 57                 push        edi
  1000741F: 8B 01              mov         eax,dword ptr [ecx]
  10007421: FF 50 28           call        dword ptr [eax+28h]
  10007424: 85 C0              test        eax,eax
  10007426: 75 28              jne         10007450
  10007428: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  1000742E: 8B 81 90 00 00 00  mov         eax,dword ptr [ecx+00000090h]
  10007434: 85 C0              test        eax,eax
  10007436: 74 16              je          1000744E
  10007438: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1000743B: 85 D2              test        edx,edx
  1000743D: 74 0F              je          1000744E
  1000743F: 8B 11              mov         edx,dword ptr [ecx]
  10007441: 83 C0 34           add         eax,34h
  10007444: 50                 push        eax
  10007445: 57                 push        edi
  10007446: FF 52 2C           call        dword ptr [edx+2Ch]
  10007449: 5F                 pop         edi
  1000744A: 5E                 pop         esi
  1000744B: C2 04 00           ret         4
  1000744E: 33 C0              xor         eax,eax
  10007450: 5F                 pop         edi
  10007451: 5E                 pop         esi
  10007452: C2 04 00           ret         4
  10007455: 90                 nop
  10007456: 90                 nop
  10007457: 90                 nop
  10007458: 90                 nop
  10007459: 90                 nop
  1000745A: 90                 nop
  1000745B: 90                 nop
  1000745C: 90                 nop
  1000745D: 90                 nop
  1000745E: 90                 nop
  1000745F: 90                 nop
  10007460: 56                 push        esi
  10007461: 57                 push        edi
  10007462: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10007466: 8B F1              mov         esi,ecx
  10007468: 57                 push        edi
  10007469: E8 E2 C7 FF FF     call        10003C50
  1000746E: 85 C0              test        eax,eax
  10007470: 7C 0E              jl          10007480
  10007472: 8B 8E D8 00 00 00  mov         ecx,dword ptr [esi+000000D8h]
  10007478: 57                 push        edi
  10007479: 6A 00              push        0
  1000747B: 8B 01              mov         eax,dword ptr [ecx]
  1000747D: FF 50 44           call        dword ptr [eax+44h]
  10007480: 5F                 pop         edi
  10007481: 5E                 pop         esi
  10007482: C2 04 00           ret         4
  10007485: 90                 nop
  10007486: 90                 nop
  10007487: 90                 nop
  10007488: 90                 nop
  10007489: 90                 nop
  1000748A: 90                 nop
  1000748B: 90                 nop
  1000748C: 90                 nop
  1000748D: 90                 nop
  1000748E: 90                 nop
  1000748F: 90                 nop
  10007490: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10007496: 6A FF              push        0FFFFFFFFh
  10007498: 68 98 BD 00 10     push        1000BD98h
  1000749D: 50                 push        eax
  1000749E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100074A5: 53                 push        ebx
  100074A6: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  100074AA: 56                 push        esi
  100074AB: 57                 push        edi
  100074AC: 8B B3 CC 00 00 00  mov         esi,dword ptr [ebx+000000CCh]
  100074B2: 83 C6 74           add         esi,74h
  100074B5: 56                 push        esi
  100074B6: 89 74 24 20        mov         dword ptr [esp+20h],esi
  100074BA: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100074C0: 8B 43 F4           mov         eax,dword ptr [ebx-0Ch]
  100074C3: 8D 4B F4           lea         ecx,[ebx-0Ch]
  100074C6: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  100074CE: FF 50 38           call        dword ptr [eax+38h]
  100074D1: 8B F8              mov         edi,eax
  100074D3: 85 FF              test        edi,edi
  100074D5: 75 0D              jne         100074E4
  100074D7: 8B 8B CC 00 00 00  mov         ecx,dword ptr [ebx+000000CCh]
  100074DD: 8B 11              mov         edx,dword ptr [ecx]
  100074DF: FF 52 58           call        dword ptr [edx+58h]
  100074E2: 8B F8              mov         edi,eax
  100074E4: 56                 push        esi
  100074E5: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100074EB: 8B C7              mov         eax,edi
  100074ED: 5F                 pop         edi
  100074EE: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  100074F2: 5E                 pop         esi
  100074F3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100074FA: 5B                 pop         ebx
  100074FB: 83 C4 0C           add         esp,0Ch
  100074FE: C2 04 00           ret         4
  10007501: 90                 nop
  10007502: 90                 nop
  10007503: 90                 nop
  10007504: 90                 nop
  10007505: 90                 nop
  10007506: 90                 nop
  10007507: 90                 nop
  10007508: 90                 nop
  10007509: 90                 nop
  1000750A: 90                 nop
  1000750B: 90                 nop
  1000750C: 90                 nop
  1000750D: 90                 nop
  1000750E: 90                 nop
  1000750F: 90                 nop
  10007510: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  10007516: 6A FF              push        0FFFFFFFFh
  10007518: 68 B8 BD 00 10     push        1000BDB8h
  1000751D: 50                 push        eax
  1000751E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10007525: 53                 push        ebx
  10007526: 56                 push        esi
  10007527: 57                 push        edi
  10007528: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  1000752C: 8B B7 CC 00 00 00  mov         esi,dword ptr [edi+000000CCh]
  10007532: 83 C6 5C           add         esi,5Ch
  10007535: 56                 push        esi
  10007536: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1000753A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10007540: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  10007543: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1000754B: 85 C0              test        eax,eax
  1000754D: 74 66              je          100075B5
  1000754F: 8B 87 CC 00 00 00  mov         eax,dword ptr [edi+000000CCh]
  10007555: 8B 88 90 00 00 00  mov         ecx,dword ptr [eax+00000090h]
  1000755B: 8B 41 18           mov         eax,dword ptr [ecx+18h]
  1000755E: 85 C0              test        eax,eax
  10007560: 74 53              je          100075B5
  10007562: 57                 push        edi
  10007563: E8 A8 D4 FF FF     call        10004A10
  10007568: 8B D8              mov         ebx,eax
  1000756A: 85 DB              test        ebx,ebx
  1000756C: 7D 1D              jge         1000758B
  1000756E: 56                 push        esi
  1000756F: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007575: 8B C3              mov         eax,ebx
  10007577: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000757B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007582: 5F                 pop         edi
  10007583: 5E                 pop         esi
  10007584: 5B                 pop         ebx
  10007585: 83 C4 0C           add         esp,0Ch
  10007588: C2 04 00           ret         4
  1000758B: 8B 8F CC 00 00 00  mov         ecx,dword ptr [edi+000000CCh]
  10007591: 8B 11              mov         edx,dword ptr [ecx]
  10007593: FF 52 5C           call        dword ptr [edx+5Ch]
  10007596: 56                 push        esi
  10007597: 8B F8              mov         edi,eax
  10007599: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000759F: 8B C7              mov         eax,edi
  100075A1: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  100075A5: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100075AC: 5F                 pop         edi
  100075AD: 5E                 pop         esi
  100075AE: 5B                 pop         ebx
  100075AF: 83 C4 0C           add         esp,0Ch
  100075B2: C2 04 00           ret         4
  100075B5: 56                 push        esi
  100075B6: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100075BC: 5F                 pop         edi
  100075BD: 5E                 pop         esi
  100075BE: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  100075C2: B8 09 02 04 80     mov         eax,80040209h
  100075C7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100075CE: 5B                 pop         ebx
  100075CF: 83 C4 0C           add         esp,0Ch
  100075D2: C2 04 00           ret         4
  100075D5: 90                 nop
  100075D6: 90                 nop
  100075D7: 90                 nop
  100075D8: 90                 nop
  100075D9: 90                 nop
  100075DA: 90                 nop
  100075DB: 90                 nop
  100075DC: 90                 nop
  100075DD: 90                 nop
  100075DE: 90                 nop
  100075DF: 90                 nop
  100075E0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100075E6: 6A FF              push        0FFFFFFFFh
  100075E8: 68 D8 BD 00 10     push        1000BDD8h
  100075ED: 50                 push        eax
  100075EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100075F5: 53                 push        ebx
  100075F6: 56                 push        esi
  100075F7: 57                 push        edi
  100075F8: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  100075FC: 8B B7 CC 00 00 00  mov         esi,dword ptr [edi+000000CCh]
  10007602: 83 C6 5C           add         esi,5Ch
  10007605: 56                 push        esi
  10007606: 89 74 24 20        mov         dword ptr [esp+20h],esi
  1000760A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10007610: 8B 47 0C           mov         eax,dword ptr [edi+0Ch]
  10007613: C7 44 24 14 00 00  mov         dword ptr [esp+14h],0
            00 00
  1000761B: 85 C0              test        eax,eax
  1000761D: 74 60              je          1000767F
  1000761F: 8B 8F CC 00 00 00  mov         ecx,dword ptr [edi+000000CCh]
  10007625: 8B 81 90 00 00 00  mov         eax,dword ptr [ecx+00000090h]
  1000762B: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1000762E: 85 D2              test        edx,edx
  10007630: 74 4D              je          1000767F
  10007632: 8B 11              mov         edx,dword ptr [ecx]
  10007634: FF 52 60           call        dword ptr [edx+60h]
  10007637: 8B D8              mov         ebx,eax
  10007639: 85 DB              test        ebx,ebx
  1000763B: 7D 1D              jge         1000765A
  1000763D: 56                 push        esi
  1000763E: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007644: 8B C3              mov         eax,ebx
  10007646: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000764A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007651: 5F                 pop         edi
  10007652: 5E                 pop         esi
  10007653: 5B                 pop         ebx
  10007654: 83 C4 0C           add         esp,0Ch
  10007657: C2 04 00           ret         4
  1000765A: 57                 push        edi
  1000765B: E8 E0 D3 FF FF     call        10004A40
  10007660: 56                 push        esi
  10007661: 8B F8              mov         edi,eax
  10007663: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007669: 8B C7              mov         eax,edi
  1000766B: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000766F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007676: 5F                 pop         edi
  10007677: 5E                 pop         esi
  10007678: 5B                 pop         ebx
  10007679: 83 C4 0C           add         esp,0Ch
  1000767C: C2 04 00           ret         4
  1000767F: 56                 push        esi
  10007680: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  10007686: 5F                 pop         edi
  10007687: 5E                 pop         esi
  10007688: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000768C: B8 09 02 04 80     mov         eax,80040209h
  10007691: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007698: 5B                 pop         ebx
  10007699: 83 C4 0C           add         esp,0Ch
  1000769C: C2 04 00           ret         4
  1000769F: 90                 nop
  100076A0: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100076A6: 6A FF              push        0FFFFFFFFh
  100076A8: 68 F8 BD 00 10     push        1000BDF8h
  100076AD: 50                 push        eax
  100076AE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100076B5: 53                 push        ebx
  100076B6: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  100076BA: 55                 push        ebp
  100076BB: 56                 push        esi
  100076BC: 57                 push        edi
  100076BD: 8B 73 40           mov         esi,dword ptr [ebx+40h]
  100076C0: 83 C6 74           add         esi,74h
  100076C3: 56                 push        esi
  100076C4: 89 74 24 24        mov         dword ptr [esp+24h],esi
  100076C8: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100076CE: 8B 6C 24 24        mov         ebp,dword ptr [esp+24h]
  100076D2: C7 44 24 18 00 00  mov         dword ptr [esp+18h],0
            00 00
  100076DA: 55                 push        ebp
  100076DB: 53                 push        ebx
  100076DC: E8 BF D0 FF FF     call        100047A0
  100076E1: 8B F8              mov         edi,eax
  100076E3: 85 FF              test        edi,edi
  100076E5: 75 0B              jne         100076F2
  100076E7: 8B 4B 40           mov         ecx,dword ptr [ebx+40h]
  100076EA: 55                 push        ebp
  100076EB: 8B 01              mov         eax,dword ptr [ecx]
  100076ED: FF 50 54           call        dword ptr [eax+54h]
  100076F0: 8B F8              mov         edi,eax
  100076F2: 56                 push        esi
  100076F3: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100076F9: 8B C7              mov         eax,edi
  100076FB: 5F                 pop         edi
  100076FC: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10007700: 5E                 pop         esi
  10007701: 5D                 pop         ebp
  10007702: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007709: 5B                 pop         ebx
  1000770A: 83 C4 0C           add         esp,0Ch
  1000770D: C2 08 00           ret         8
  10007710: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007714: 53                 push        ebx
  10007715: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  10007719: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000771D: 55                 push        ebp
  1000771E: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  10007722: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10007726: 56                 push        esi
  10007727: 8B 74 24 28        mov         esi,dword ptr [esp+28h]
  1000772B: 57                 push        edi
  1000772C: 8B 7C 24 28        mov         edi,dword ptr [esp+28h]
  10007730: 56                 push        esi
  10007731: 57                 push        edi
  10007732: 53                 push        ebx
  10007733: 55                 push        ebp
  10007734: 50                 push        eax
  10007735: 51                 push        ecx
  10007736: 52                 push        edx
  10007737: E8 74 CA FF FF     call        100041B0
  1000773C: 56                 push        esi
  1000773D: 57                 push        edi
  1000773E: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  10007742: 53                 push        ebx
  10007743: 55                 push        ebp
  10007744: 8B 88 CC 00 00 00  mov         ecx,dword ptr [eax+000000CCh]
  1000774A: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  1000774E: 50                 push        eax
  1000774F: 8B 44 24 2C        mov         eax,dword ptr [esp+2Ch]
  10007753: 8B 11              mov         edx,dword ptr [ecx]
  10007755: 50                 push        eax
  10007756: FF 52 64           call        dword ptr [edx+64h]
  10007759: 5F                 pop         edi
  1000775A: 5E                 pop         esi
  1000775B: 5D                 pop         ebp
  1000775C: 5B                 pop         ebx
  1000775D: C2 1C 00           ret         1Ch
  10007760: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007764: 56                 push        esi
  10007765: 57                 push        edi
  10007766: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1000776A: 8B F1              mov         esi,ecx
  1000776C: 50                 push        eax
  1000776D: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10007771: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007775: 8D 57 5C           lea         edx,[edi+5Ch]
  10007778: 51                 push        ecx
  10007779: 52                 push        edx
  1000777A: 57                 push        edi
  1000777B: 50                 push        eax
  1000777C: 8B CE              mov         ecx,esi
  1000777E: E8 6D CA FF FF     call        100041F0
  10007783: 89 BE A0 00 00 00  mov         dword ptr [esi+000000A0h],edi
  10007789: C7 86 A4 00 00 00  mov         dword ptr [esi+000000A4h],0
            00 00 00 00
  10007793: C7 06 70 FA 00 10  mov         dword ptr [esi],1000FA70h    ; "@x"
  10007799: C7 46 0C 28 FA 00  mov         dword ptr [esi+0Ch],1000FA28h
            10
  100077A0: C7 46 10 14 FA 00  mov         dword ptr [esi+10h],1000FA14h    ; "0k"
            10
  100077A7: 8B C6              mov         eax,esi
  100077A9: 5F                 pop         edi
  100077AA: 5E                 pop         esi
  100077AB: C2 10 00           ret         10h
  100077AE: 90                 nop
  100077AF: 90                 nop
  100077B0: 56                 push        esi
  100077B1: 8B F1              mov         esi,ecx
  100077B3: E8 18 00 00 00     call        100077D0
  100077B8: F6 44 24 08 01     test        byte ptr [esp+8],1
  100077BD: 74 09              je          100077C8
  100077BF: 56                 push        esi
  100077C0: E8 2B 3C 00 00     call        1000B3F0
  100077C5: 83 C4 04           add         esp,4
  100077C8: 8B C6              mov         eax,esi
  100077CA: 5E                 pop         esi
  100077CB: C2 04 00           ret         4
  100077CE: 90                 nop
  100077CF: 90                 nop
  100077D0: 6A FF              push        0FFFFFFFFh
  100077D2: 68 18 BE 00 10     push        1000BE18h
  100077D7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100077DD: 50                 push        eax
  100077DE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100077E5: 51                 push        ecx
  100077E6: 56                 push        esi
  100077E7: 8B F1              mov         esi,ecx
  100077E9: 89 74 24 04        mov         dword ptr [esp+4],esi
  100077ED: C7 06 70 FA 00 10  mov         dword ptr [esi],1000FA70h    ; "@x"
  100077F3: C7 46 0C 28 FA 00  mov         dword ptr [esi+0Ch],1000FA28h
            10
  100077FA: C7 46 10 14 FA 00  mov         dword ptr [esi+10h],1000FA14h    ; "0k"
            10
  10007801: 8B 86 A4 00 00 00  mov         eax,dword ptr [esi+000000A4h]
  10007807: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1000780F: 85 C0              test        eax,eax
  10007811: 74 06              je          10007819
  10007813: 8B 08              mov         ecx,dword ptr [eax]
  10007815: 50                 push        eax
  10007816: FF 51 08           call        dword ptr [ecx+8]
  10007819: 8B CE              mov         ecx,esi
  1000781B: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  10007823: E8 58 BF FF FF     call        10003780
  10007828: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000782C: 5E                 pop         esi
  1000782D: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10007834: 83 C4 10           add         esp,10h
  10007837: C3                 ret
  10007838: 90                 nop
  10007839: 90                 nop
  1000783A: 90                 nop
  1000783B: 90                 nop
  1000783C: 90                 nop
  1000783D: 90                 nop
  1000783E: 90                 nop
  1000783F: 90                 nop
  10007840: 53                 push        ebx
  10007841: 55                 push        ebp
  10007842: 8B 6C 24 14        mov         ebp,dword ptr [esp+14h]
  10007846: 56                 push        esi
  10007847: 85 ED              test        ebp,ebp
  10007849: 57                 push        edi
  1000784A: 75 0C              jne         10007858
  1000784C: 5F                 pop         edi
  1000784D: 5E                 pop         esi
  1000784E: 5D                 pop         ebp
  1000784F: B8 03 40 00 80     mov         eax,80004003h
  10007854: 5B                 pop         ebx
  10007855: C2 0C 00           ret         0Ch
  10007858: 8B 5C 24 18        mov         ebx,dword ptr [esp+18h]
  1000785C: B9 04 00 00 00     mov         ecx,4
  10007861: BF 38 E2 00 10     mov         edi,1000E238h
  10007866: 8B F3              mov         esi,ebx
  10007868: 33 C0              xor         eax,eax
  1000786A: C7 45 00 00 00 00  mov         dword ptr [ebp],0
            00
  10007871: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007873: 74 25              je          1000789A
  10007875: B9 04 00 00 00     mov         ecx,4
  1000787A: BF F8 DB 00 10     mov         edi,1000DBF8h
  1000787F: 8B F3              mov         esi,ebx
  10007881: 33 D2              xor         edx,edx
  10007883: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007885: 74 13              je          1000789A
  10007887: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000788B: 55                 push        ebp
  1000788C: 53                 push        ebx
  1000788D: 50                 push        eax
  1000788E: E8 5D BF FF FF     call        100037F0
  10007893: 5F                 pop         edi
  10007894: 5E                 pop         esi
  10007895: 5D                 pop         ebp
  10007896: 5B                 pop         ebx
  10007897: C2 0C 00           ret         0Ch
  1000789A: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000789E: 8B 88 A4 00 00 00  mov         ecx,dword ptr [eax+000000A4h]
  100078A4: 8D B0 A4 00 00 00  lea         esi,[eax+000000A4h]
  100078AA: 85 C9              test        ecx,ecx
  100078AC: 75 28              jne         100078D6
  100078AE: 8B 88 A0 00 00 00  mov         ecx,dword ptr [eax+000000A0h]
  100078B4: 8B 89 8C 00 00 00  mov         ecx,dword ptr [ecx+0000008Ch]
  100078BA: 85 C9              test        ecx,ecx
  100078BC: 74 05              je          100078C3
  100078BE: 83 C1 0C           add         ecx,0Ch
  100078C1: EB 02              jmp         100078C5
  100078C3: 33 C9              xor         ecx,ecx
  100078C5: 8B 40 04           mov         eax,dword ptr [eax+4]
  100078C8: 56                 push        esi
  100078C9: 51                 push        ecx
  100078CA: 6A 00              push        0
  100078CC: 50                 push        eax
  100078CD: E8 FE A5 FF FF     call        10001ED0
  100078D2: 85 C0              test        eax,eax
  100078D4: 7C 09              jl          100078DF
  100078D6: 8B 36              mov         esi,dword ptr [esi]
  100078D8: 55                 push        ebp
  100078D9: 53                 push        ebx
  100078DA: 56                 push        esi
  100078DB: 8B 16              mov         edx,dword ptr [esi]
  100078DD: FF 12              call        dword ptr [edx]
  100078DF: 5F                 pop         edi
  100078E0: 5E                 pop         esi
  100078E1: 5D                 pop         ebp
  100078E2: 5B                 pop         ebx
  100078E3: C2 0C 00           ret         0Ch
  100078E6: 90                 nop
  100078E7: 90                 nop
  100078E8: 90                 nop
  100078E9: 90                 nop
  100078EA: 90                 nop
  100078EB: 90                 nop
  100078EC: 90                 nop
  100078ED: 90                 nop
  100078EE: 90                 nop
  100078EF: 90                 nop
  100078F0: 56                 push        esi
  100078F1: 57                 push        edi
  100078F2: 8B F9              mov         edi,ecx
  100078F4: 8B 8F A0 00 00 00  mov         ecx,dword ptr [edi+000000A0h]
  100078FA: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  10007900: 8B 50 18           mov         edx,dword ptr [eax+18h]
  10007903: 85 D2              test        edx,edx
  10007905: 75 0A              jne         10007911
  10007907: 5F                 pop         edi
  10007908: B8 FF FF 00 80     mov         eax,8000FFFFh
  1000790D: 5E                 pop         esi
  1000790E: C2 04 00           ret         4
  10007911: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10007915: 8B 11              mov         edx,dword ptr [ecx]
  10007917: 56                 push        esi
  10007918: 6A 01              push        1
  1000791A: FF 52 48           call        dword ptr [edx+48h]
  1000791D: 85 C0              test        eax,eax
  1000791F: 7C 08              jl          10007929
  10007921: 56                 push        esi
  10007922: 8B CF              mov         ecx,edi
  10007924: E8 27 C9 FF FF     call        10004250
  10007929: 5F                 pop         edi
  1000792A: 5E                 pop         esi
  1000792B: C2 04 00           ret         4
  1000792E: 90                 nop
  1000792F: 90                 nop
  10007930: 56                 push        esi
  10007931: 8B F1              mov         esi,ecx
  10007933: 6A 01              push        1
  10007935: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  1000793B: 8B 01              mov         eax,dword ptr [ecx]
  1000793D: FF 50 4C           call        dword ptr [eax+4Ch]
  10007940: 8B CE              mov         ecx,esi
  10007942: E8 49 C9 FF FF     call        10004290
  10007947: 5E                 pop         esi
  10007948: C3                 ret
  10007949: 90                 nop
  1000794A: 90                 nop
  1000794B: 90                 nop
  1000794C: 90                 nop
  1000794D: 90                 nop
  1000794E: 90                 nop
  1000794F: 90                 nop
  10007950: 56                 push        esi
  10007951: 8B F1              mov         esi,ecx
  10007953: 57                 push        edi
  10007954: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10007958: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  1000795E: 57                 push        edi
  1000795F: 6A 01              push        1
  10007961: 8B 01              mov         eax,dword ptr [ecx]
  10007963: FF 50 50           call        dword ptr [eax+50h]
  10007966: 85 C0              test        eax,eax
  10007968: 7C 08              jl          10007972
  1000796A: 57                 push        edi
  1000796B: 8B CE              mov         ecx,esi
  1000796D: E8 BE C8 FF FF     call        10004230
  10007972: 5F                 pop         edi
  10007973: 5E                 pop         esi
  10007974: C2 04 00           ret         4
  10007977: 90                 nop
  10007978: 90                 nop
  10007979: 90                 nop
  1000797A: 90                 nop
  1000797B: 90                 nop
  1000797C: 90                 nop
  1000797D: 90                 nop
  1000797E: 90                 nop
  1000797F: 90                 nop
  10007980: 8B 89 A0 00 00 00  mov         ecx,dword ptr [ecx+000000A0h]
  10007986: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  1000798C: 8B 50 18           mov         edx,dword ptr [eax+18h]
  1000798F: 85 D2              test        edx,edx
  10007991: 75 08              jne         1000799B
  10007993: B8 57 00 07 80     mov         eax,80070057h
  10007998: C2 04 00           ret         4
  1000799B: 8B 11              mov         edx,dword ptr [ecx]
  1000799D: 56                 push        esi
  1000799E: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100079A2: 83 C0 34           add         eax,34h
  100079A5: 56                 push        esi
  100079A6: 50                 push        eax
  100079A7: FF 52 2C           call        dword ptr [edx+2Ch]
  100079AA: 5E                 pop         esi
  100079AB: C2 04 00           ret         4
  100079AE: 90                 nop
  100079AF: 90                 nop
  100079B0: 56                 push        esi
  100079B1: 57                 push        edi
  100079B2: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  100079B6: 8B F1              mov         esi,ecx
  100079B8: 57                 push        edi
  100079B9: E8 92 C2 FF FF     call        10003C50
  100079BE: 85 C0              test        eax,eax
  100079C0: 7C 0E              jl          100079D0
  100079C2: 8B 8E A0 00 00 00  mov         ecx,dword ptr [esi+000000A0h]
  100079C8: 57                 push        edi
  100079C9: 6A 01              push        1
  100079CB: 8B 01              mov         eax,dword ptr [ecx]
  100079CD: FF 50 44           call        dword ptr [eax+44h]
  100079D0: 5F                 pop         edi
  100079D1: 5E                 pop         esi
  100079D2: C2 04 00           ret         4
  100079D5: 90                 nop
  100079D6: 90                 nop
  100079D7: 90                 nop
  100079D8: 90                 nop
  100079D9: 90                 nop
  100079DA: 90                 nop
  100079DB: 90                 nop
  100079DC: 90                 nop
  100079DD: 90                 nop
  100079DE: 90                 nop
  100079DF: 90                 nop
  100079E0: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  100079E4: 8B 89 A0 00 00 00  mov         ecx,dword ptr [ecx+000000A0h]
  100079EA: 52                 push        edx
  100079EB: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  100079EF: 8B 01              mov         eax,dword ptr [ecx]
  100079F1: 52                 push        edx
  100079F2: FF 50 30           call        dword ptr [eax+30h]
  100079F5: C2 08 00           ret         8
  100079F8: 90                 nop
  100079F9: 90                 nop
  100079FA: 90                 nop
  100079FB: 90                 nop
  100079FC: 90                 nop
  100079FD: 90                 nop
  100079FE: 90                 nop
  100079FF: 90                 nop
  10007A00: 8B 89 A0 00 00 00  mov         ecx,dword ptr [ecx+000000A0h]
  10007A06: 8B 81 8C 00 00 00  mov         eax,dword ptr [ecx+0000008Ch]
  10007A0C: 8B 50 18           mov         edx,dword ptr [eax+18h]
  10007A0F: 85 D2              test        edx,edx
  10007A11: 74 12              je          10007A25
  10007A13: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007A17: 8B 11              mov         edx,dword ptr [ecx]
  10007A19: 50                 push        eax
  10007A1A: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007A1E: 50                 push        eax
  10007A1F: FF 52 34           call        dword ptr [edx+34h]
  10007A22: C2 08 00           ret         8
  10007A25: B8 03 01 04 00     mov         eax,40103h
  10007A2A: C2 08 00           ret         8
  10007A2D: 90                 nop
  10007A2E: 90                 nop
  10007A2F: 90                 nop
  10007A30: 53                 push        ebx
  10007A31: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  10007A35: 56                 push        esi
  10007A36: 57                 push        edi
  10007A37: 8B 83 90 00 00 00  mov         eax,dword ptr [ebx+00000090h]
  10007A3D: 83 EC 18           sub         esp,18h
  10007A40: B9 06 00 00 00     mov         ecx,6
  10007A45: 8D 74 24 30        lea         esi,[esp+30h]
  10007A49: 8B 10              mov         edx,dword ptr [eax]
  10007A4B: 8B FC              mov         edi,esp
  10007A4D: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10007A4F: 8B C8              mov         ecx,eax
  10007A51: FF 52 40           call        dword ptr [edx+40h]
  10007A54: 83 F8 01           cmp         eax,1
  10007A57: 75 16              jne         10007A6F
  10007A59: 8B 8B 90 00 00 00  mov         ecx,dword ptr [ebx+00000090h]
  10007A5F: 8D 44 24 18        lea         eax,[esp+18h]
  10007A63: 50                 push        eax
  10007A64: 8B 89 8C 00 00 00  mov         ecx,dword ptr [ecx+0000008Ch]
  10007A6A: E8 81 D0 FF FF     call        10004AF0
  10007A6F: 5F                 pop         edi
  10007A70: 5E                 pop         esi
  10007A71: 5B                 pop         ebx
  10007A72: C2 20 00           ret         20h
  10007A75: 90                 nop
  10007A76: 90                 nop
  10007A77: 90                 nop
  10007A78: 90                 nop
  10007A79: 90                 nop
  10007A7A: 90                 nop
  10007A7B: 90                 nop
  10007A7C: 90                 nop
  10007A7D: 90                 nop
  10007A7E: 90                 nop
  10007A7F: 90                 nop
  10007A80: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  10007A88: E9 43 00 00 00     jmp         10007AD0
  10007A8D: CC                 int         3
  10007A8E: CC                 int         3
  10007A8F: CC                 int         3
  10007A90: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  10007A98: E9 53 D9 FF FF     jmp         100053F0
  10007A9D: CC                 int         3
  10007A9E: CC                 int         3
  10007A9F: CC                 int         3
  10007AA0: 81 6C 24 04 8C 00  sub         dword ptr [esp+4],8Ch
            00 00
  10007AA8: E9 23 EB FF FF     jmp         100065D0
  10007AAD: CC                 int         3
  10007AAE: CC                 int         3
  10007AAF: CC                 int         3
  10007AB0: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  10007AB5: E9 36 D9 FF FF     jmp         100053F0
  10007ABA: CC                 int         3
  10007ABB: CC                 int         3
  10007ABC: CC                 int         3
  10007ABD: CC                 int         3
  10007ABE: CC                 int         3
  10007ABF: CC                 int         3
  10007AC0: 83 6C 24 04 04     sub         dword ptr [esp+4],4
  10007AC5: E9 06 EB FF FF     jmp         100065D0
  10007ACA: CC                 int         3
  10007ACB: CC                 int         3
  10007ACC: CC                 int         3
  10007ACD: CC                 int         3
  10007ACE: CC                 int         3
  10007ACF: CC                 int         3
  10007AD0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007AD4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10007AD8: 52                 push        edx
  10007AD9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10007ADD: 8B 40 F8           mov         eax,dword ptr [eax-8]
  10007AE0: 52                 push        edx
  10007AE1: 50                 push        eax
  10007AE2: 8B 08              mov         ecx,dword ptr [eax]
  10007AE4: FF 11              call        dword ptr [ecx]
  10007AE6: C2 0C 00           ret         0Ch
  10007AE9: 90                 nop
  10007AEA: 90                 nop
  10007AEB: 90                 nop
  10007AEC: 90                 nop
  10007AED: 90                 nop
  10007AEE: 90                 nop
  10007AEF: 90                 nop
  10007AF0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007AF4: 50                 push        eax
  10007AF5: 68 5C 30 01 10     push        1001305Ch
  10007AFA: E8 61 23 00 00     call        10009E60
  10007AFF: C2 08 00           ret         8
  10007B02: 90                 nop
  10007B03: 90                 nop
  10007B04: 90                 nop
  10007B05: 90                 nop
  10007B06: 90                 nop
  10007B07: 90                 nop
  10007B08: 90                 nop
  10007B09: 90                 nop
  10007B0A: 90                 nop
  10007B0B: 90                 nop
  10007B0C: 90                 nop
  10007B0D: 90                 nop
  10007B0E: 90                 nop
  10007B0F: 90                 nop
  10007B10: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007B14: 50                 push        eax
  10007B15: 68 54 30 01 10     push        10013054h    ; L"Out"
  10007B1A: E8 41 23 00 00     call        10009E60
  10007B1F: C2 08 00           ret         8
  10007B22: 90                 nop
  10007B23: 90                 nop
  10007B24: 90                 nop
  10007B25: 90                 nop
  10007B26: 90                 nop
  10007B27: 90                 nop
  10007B28: 90                 nop
  10007B29: 90                 nop
  10007B2A: 90                 nop
  10007B2B: 90                 nop
  10007B2C: 90                 nop
  10007B2D: 90                 nop
  10007B2E: 90                 nop
  10007B2F: 90                 nop
  10007B30: 56                 push        esi
  10007B31: 8B F1              mov         esi,ecx
  10007B33: 68 D4 31 01 10     push        100131D4h
  10007B38: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  10007B3E: 8B C6              mov         eax,esi
  10007B40: 5E                 pop         esi
  10007B41: C2 04 00           ret         4
  10007B44: 90                 nop
  10007B45: 90                 nop
  10007B46: 90                 nop
  10007B47: 90                 nop
  10007B48: 90                 nop
  10007B49: 90                 nop
  10007B4A: 90                 nop
  10007B4B: 90                 nop
  10007B4C: 90                 nop
  10007B4D: 90                 nop
  10007B4E: 90                 nop
  10007B4F: 90                 nop
  10007B50: 68 D4 31 01 10     push        100131D4h
  10007B55: FF 15 34 C0 00 10  call        dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  10007B5B: 85 C0              test        eax,eax
  10007B5D: 75 1A              jne         10007B79
  10007B5F: A1 D0 31 01 10     mov         eax,dword ptr ds:[100131D0h]
  10007B64: 85 C0              test        eax,eax
  10007B66: 74 11              je          10007B79
  10007B68: 50                 push        eax
  10007B69: FF 15 78 C0 00 10  call        dword ptr ds:[1000C078h]    ; KERNEL32.dll!FreeLibrary
  10007B6F: C7 05 D0 31 01 10  mov         dword ptr ds:[100131D0h],0
            00 00 00 00
  10007B79: C3                 ret
  10007B7A: 90                 nop
  10007B7B: 90                 nop
  10007B7C: 90                 nop
  10007B7D: 90                 nop
  10007B7E: 90                 nop
  10007B7F: 90                 nop
  10007B80: A1 D0 31 01 10     mov         eax,dword ptr ds:[100131D0h]
  10007B85: 85 C0              test        eax,eax
  10007B87: 75 10              jne         10007B99
  10007B89: 68 CC FA 00 10     push        1000FACCh    ; "OleAut32.dll"
  10007B8E: FF 15 7C C0 00 10  call        dword ptr ds:[1000C07Ch]    ; KERNEL32.dll!LoadLibraryA
  10007B94: A3 D0 31 01 10     mov         dword ptr ds:[100131D0h],eax
  10007B99: C3                 ret
  10007B9A: 90                 nop
  10007B9B: 90                 nop
  10007B9C: 90                 nop
  10007B9D: 90                 nop
  10007B9E: 90                 nop
  10007B9F: 90                 nop
  10007BA0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007BA4: 56                 push        esi
  10007BA5: 8B F1              mov         esi,ecx
  10007BA7: 57                 push        edi
  10007BA8: 50                 push        eax
  10007BA9: 8D 7E 04           lea         edi,[esi+4]
  10007BAC: 8B CF              mov         ecx,edi
  10007BAE: E8 7D FF FF FF     call        10007B30
  10007BB3: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007BB7: 85 C0              test        eax,eax
  10007BB9: 75 02              jne         10007BBD
  10007BBB: 8B C6              mov         eax,esi
  10007BBD: 89 07              mov         dword ptr [edi],eax
  10007BBF: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  10007BC6: 8B C6              mov         eax,esi
  10007BC8: 5F                 pop         edi
  10007BC9: 5E                 pop         esi
  10007BCA: C2 08 00           ret         8
  10007BCD: 90                 nop
  10007BCE: 90                 nop
  10007BCF: 90                 nop
  10007BD0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007BD4: 56                 push        esi
  10007BD5: 8B F1              mov         esi,ecx
  10007BD7: 57                 push        edi
  10007BD8: 50                 push        eax
  10007BD9: 8D 7E 04           lea         edi,[esi+4]
  10007BDC: 8B CF              mov         ecx,edi
  10007BDE: E8 4D FF FF FF     call        10007B30
  10007BE3: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10007BE7: 85 C0              test        eax,eax
  10007BE9: 75 02              jne         10007BED
  10007BEB: 8B C6              mov         eax,esi
  10007BED: 89 07              mov         dword ptr [edi],eax
  10007BEF: C7 46 08 00 00 00  mov         dword ptr [esi+8],0
            00
  10007BF6: 8B C6              mov         eax,esi
  10007BF8: 5F                 pop         edi
  10007BF9: 5E                 pop         esi
  10007BFA: C2 0C 00           ret         0Ch
  10007BFD: 90                 nop
  10007BFE: 90                 nop
  10007BFF: 90                 nop
  10007C00: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007C04: 85 C0              test        eax,eax
  10007C06: 75 08              jne         10007C10
  10007C08: B8 03 40 00 80     mov         eax,80004003h
  10007C0D: C2 0C 00           ret         0Ch
  10007C10: 56                 push        esi
  10007C11: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10007C15: 57                 push        edi
  10007C16: B9 04 00 00 00     mov         ecx,4
  10007C1B: BF FC 08 01 10     mov         edi,100108FCh
  10007C20: 33 D2              xor         edx,edx
  10007C22: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007C24: 5F                 pop         edi
  10007C25: 5E                 pop         esi
  10007C26: 75 10              jne         10007C38
  10007C28: 50                 push        eax
  10007C29: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007C2D: 50                 push        eax
  10007C2E: E8 7D 00 00 00     call        10007CB0
  10007C33: 33 C0              xor         eax,eax
  10007C35: C2 0C 00           ret         0Ch
  10007C38: C7 00 00 00 00 00  mov         dword ptr [eax],0
  10007C3E: B8 02 40 00 80     mov         eax,80004002h
  10007C43: C2 0C 00           ret         0Ch
  10007C46: 90                 nop
  10007C47: 90                 nop
  10007C48: 90                 nop
  10007C49: 90                 nop
  10007C4A: 90                 nop
  10007C4B: 90                 nop
  10007C4C: 90                 nop
  10007C4D: 90                 nop
  10007C4E: 90                 nop
  10007C4F: 90                 nop
  10007C50: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007C54: 56                 push        esi
  10007C55: 8D 70 08           lea         esi,[eax+8]
  10007C58: 56                 push        esi
  10007C59: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  10007C5F: 8B 06              mov         eax,dword ptr [esi]
  10007C61: 83 F8 01           cmp         eax,1
  10007C64: 5E                 pop         esi
  10007C65: 77 05              ja          10007C6C
  10007C67: B8 01 00 00 00     mov         eax,1
  10007C6C: C2 04 00           ret         4
  10007C6F: 90                 nop
  10007C70: 56                 push        esi
  10007C71: 57                 push        edi
  10007C72: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10007C76: 8D 77 08           lea         esi,[edi+8]
  10007C79: 56                 push        esi
  10007C7A: FF 15 34 C0 00 10  call        dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  10007C80: 85 C0              test        eax,eax
  10007C82: 75 19              jne         10007C9D
  10007C84: 8B 06              mov         eax,dword ptr [esi]
  10007C86: 40                 inc         eax
  10007C87: 89 06              mov         dword ptr [esi],eax
  10007C89: 85 FF              test        edi,edi
  10007C8B: 74 09              je          10007C96
  10007C8D: 8B 17              mov         edx,dword ptr [edi]
  10007C8F: 6A 01              push        1
  10007C91: 8B CF              mov         ecx,edi
  10007C93: FF 52 0C           call        dword ptr [edx+0Ch]
  10007C96: 5F                 pop         edi
  10007C97: 33 C0              xor         eax,eax
  10007C99: 5E                 pop         esi
  10007C9A: C2 04 00           ret         4
  10007C9D: 8B 36              mov         esi,dword ptr [esi]
  10007C9F: 83 FE 01           cmp         esi,1
  10007CA2: 8B C6              mov         eax,esi
  10007CA4: 77 05              ja          10007CAB
  10007CA6: B8 01 00 00 00     mov         eax,1
  10007CAB: 5F                 pop         edi
  10007CAC: 5E                 pop         esi
  10007CAD: C2 04 00           ret         4
  10007CB0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10007CB4: 85 C9              test        ecx,ecx
  10007CB6: 75 08              jne         10007CC0
  10007CB8: B8 03 40 00 80     mov         eax,80004003h
  10007CBD: C2 08 00           ret         8
  10007CC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007CC4: 89 01              mov         dword ptr [ecx],eax
  10007CC6: 50                 push        eax
  10007CC7: 8B 08              mov         ecx,dword ptr [eax]
  10007CC9: FF 51 04           call        dword ptr [ecx+4]
  10007CCC: 33 C0              xor         eax,eax
  10007CCE: C2 08 00           ret         8
  10007CD1: 90                 nop
  10007CD2: 90                 nop
  10007CD3: 90                 nop
  10007CD4: 90                 nop
  10007CD5: 90                 nop
  10007CD6: 90                 nop
  10007CD7: 90                 nop
  10007CD8: 90                 nop
  10007CD9: 90                 nop
  10007CDA: 90                 nop
  10007CDB: 90                 nop
  10007CDC: 90                 nop
  10007CDD: 90                 nop
  10007CDE: 90                 nop
  10007CDF: 90                 nop
  10007CE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007CE4: 56                 push        esi
  10007CE5: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10007CE9: 3B C6              cmp         eax,esi
  10007CEB: 75 09              jne         10007CF6
  10007CED: B8 01 00 00 00     mov         eax,1
  10007CF2: 5E                 pop         esi
  10007CF3: C2 08 00           ret         8
  10007CF6: 8B 08              mov         ecx,dword ptr [eax]
  10007CF8: 8D 54 24 08        lea         edx,[esp+8]
  10007CFC: 52                 push        edx
  10007CFD: 68 FC 08 01 10     push        100108FCh
  10007D02: 50                 push        eax
  10007D03: FF 11              call        dword ptr [ecx]
  10007D05: 8B 06              mov         eax,dword ptr [esi]
  10007D07: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10007D0B: 51                 push        ecx
  10007D0C: 68 FC 08 01 10     push        100108FCh
  10007D11: 56                 push        esi
  10007D12: FF 10              call        dword ptr [eax]
  10007D14: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007D18: 50                 push        eax
  10007D19: 8B 10              mov         edx,dword ptr [eax]
  10007D1B: FF 52 08           call        dword ptr [edx+8]
  10007D1E: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10007D22: 50                 push        eax
  10007D23: 8B 08              mov         ecx,dword ptr [eax]
  10007D25: FF 51 08           call        dword ptr [ecx+8]
  10007D28: 33 C0              xor         eax,eax
  10007D2A: 5E                 pop         esi
  10007D2B: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10007D2F: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10007D33: 3B D1              cmp         edx,ecx
  10007D35: 0F 94 C0           sete        al
  10007D38: C2 08 00           ret         8
  10007D3B: 90                 nop
  10007D3C: 90                 nop
  10007D3D: 90                 nop
  10007D3E: 90                 nop
  10007D3F: 90                 nop
  10007D40: 51                 push        ecx
  10007D41: E8 9A 05 00 00     call        100082E0
  10007D46: C3                 ret
  10007D47: 90                 nop
  10007D48: 90                 nop
  10007D49: 90                 nop
  10007D4A: 90                 nop
  10007D4B: 90                 nop
  10007D4C: 90                 nop
  10007D4D: 90                 nop
  10007D4E: 90                 nop
  10007D4F: 90                 nop
  10007D50: 56                 push        esi
  10007D51: 8B F1              mov         esi,ecx
  10007D53: E8 88 03 00 00     call        100080E0
  10007D58: 8B C6              mov         eax,esi
  10007D5A: 5E                 pop         esi
  10007D5B: C3                 ret
  10007D5C: 90                 nop
  10007D5D: 90                 nop
  10007D5E: 90                 nop
  10007D5F: 90                 nop
  10007D60: 56                 push        esi
  10007D61: 8B F1              mov         esi,ecx
  10007D63: E8 78 03 00 00     call        100080E0
  10007D68: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10007D6C: 8B CE              mov         ecx,esi
  10007D6E: 8B 10              mov         edx,dword ptr [eax]
  10007D70: 89 11              mov         dword ptr [ecx],edx
  10007D72: 8B 50 04           mov         edx,dword ptr [eax+4]
  10007D75: 89 51 04           mov         dword ptr [ecx+4],edx
  10007D78: 8B 50 08           mov         edx,dword ptr [eax+8]
  10007D7B: 89 51 08           mov         dword ptr [ecx+8],edx
  10007D7E: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10007D81: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10007D84: 8B C6              mov         eax,esi
  10007D86: 5E                 pop         esi
  10007D87: C2 04 00           ret         4
  10007D8A: 90                 nop
  10007D8B: 90                 nop
  10007D8C: 90                 nop
  10007D8D: 90                 nop
  10007D8E: 90                 nop
  10007D8F: 90                 nop
  10007D90: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007D94: 56                 push        esi
  10007D95: 8B F1              mov         esi,ecx
  10007D97: 50                 push        eax
  10007D98: 56                 push        esi
  10007D99: E8 D2 04 00 00     call        10008270
  10007D9E: 85 C0              test        eax,eax
  10007DA0: 7D 0A              jge         10007DAC
  10007DA2: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10007DA6: 85 C9              test        ecx,ecx
  10007DA8: 74 02              je          10007DAC
  10007DAA: 89 01              mov         dword ptr [ecx],eax
  10007DAC: 8B C6              mov         eax,esi
  10007DAE: 5E                 pop         esi
  10007DAF: C2 08 00           ret         8
  10007DB2: 90                 nop
  10007DB3: 90                 nop
  10007DB4: 90                 nop
  10007DB5: 90                 nop
  10007DB6: 90                 nop
  10007DB7: 90                 nop
  10007DB8: 90                 nop
  10007DB9: 90                 nop
  10007DBA: 90                 nop
  10007DBB: 90                 nop
  10007DBC: 90                 nop
  10007DBD: 90                 nop
  10007DBE: 90                 nop
  10007DBF: 90                 nop
  10007DC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007DC4: 56                 push        esi
  10007DC5: 8B F1              mov         esi,ecx
  10007DC7: 50                 push        eax
  10007DC8: E8 D3 00 00 00     call        10007EA0
  10007DCD: 8B C6              mov         eax,esi
  10007DCF: 5E                 pop         esi
  10007DD0: C2 04 00           ret         4
  10007DD3: 90                 nop
  10007DD4: 90                 nop
  10007DD5: 90                 nop
  10007DD6: 90                 nop
  10007DD7: 90                 nop
  10007DD8: 90                 nop
  10007DD9: 90                 nop
  10007DDA: 90                 nop
  10007DDB: 90                 nop
  10007DDC: 90                 nop
  10007DDD: 90                 nop
  10007DDE: 90                 nop
  10007DDF: 90                 nop
  10007DE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007DE4: 56                 push        esi
  10007DE5: 8B F1              mov         esi,ecx
  10007DE7: 50                 push        eax
  10007DE8: E8 D3 FF FF FF     call        10007DC0
  10007DED: 8B C6              mov         eax,esi
  10007DEF: 5E                 pop         esi
  10007DF0: C2 04 00           ret         4
  10007DF3: 90                 nop
  10007DF4: 90                 nop
  10007DF5: 90                 nop
  10007DF6: 90                 nop
  10007DF7: 90                 nop
  10007DF8: 90                 nop
  10007DF9: 90                 nop
  10007DFA: 90                 nop
  10007DFB: 90                 nop
  10007DFC: 90                 nop
  10007DFD: 90                 nop
  10007DFE: 90                 nop
  10007DFF: 90                 nop
  10007E00: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10007E04: 53                 push        ebx
  10007E05: 56                 push        esi
  10007E06: 8B C1              mov         eax,ecx
  10007E08: 57                 push        edi
  10007E09: B9 04 00 00 00     mov         ecx,4
  10007E0E: 8B FA              mov         edi,edx
  10007E10: 8B F0              mov         esi,eax
  10007E12: 33 DB              xor         ebx,ebx
  10007E14: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007E16: 75 47              jne         10007E5F
  10007E18: B9 04 00 00 00     mov         ecx,4
  10007E1D: 8D 7A 10           lea         edi,[edx+10h]
  10007E20: 8D 70 10           lea         esi,[eax+10h]
  10007E23: 33 DB              xor         ebx,ebx
  10007E25: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007E27: 75 36              jne         10007E5F
  10007E29: B9 04 00 00 00     mov         ecx,4
  10007E2E: 8D 7A 2C           lea         edi,[edx+2Ch]
  10007E31: 8D 70 2C           lea         esi,[eax+2Ch]
  10007E34: 33 DB              xor         ebx,ebx
  10007E36: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007E38: 75 25              jne         10007E5F
  10007E3A: 8B 48 40           mov         ecx,dword ptr [eax+40h]
  10007E3D: 8B 72 40           mov         esi,dword ptr [edx+40h]
  10007E40: 3B CE              cmp         ecx,esi
  10007E42: 75 1B              jne         10007E5F
  10007E44: 85 C9              test        ecx,ecx
  10007E46: 74 0C              je          10007E54
  10007E48: 8B 70 44           mov         esi,dword ptr [eax+44h]
  10007E4B: 8B 7A 44           mov         edi,dword ptr [edx+44h]
  10007E4E: 33 C0              xor         eax,eax
  10007E50: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  10007E52: 75 0B              jne         10007E5F
  10007E54: 5F                 pop         edi
  10007E55: 5E                 pop         esi
  10007E56: B8 01 00 00 00     mov         eax,1
  10007E5B: 5B                 pop         ebx
  10007E5C: C2 04 00           ret         4
  10007E5F: 5F                 pop         edi
  10007E60: 5E                 pop         esi
  10007E61: 33 C0              xor         eax,eax
  10007E63: 5B                 pop         ebx
  10007E64: C2 04 00           ret         4
  10007E67: 90                 nop
  10007E68: 90                 nop
  10007E69: 90                 nop
  10007E6A: 90                 nop
  10007E6B: 90                 nop
  10007E6C: 90                 nop
  10007E6D: 90                 nop
  10007E6E: 90                 nop
  10007E6F: 90                 nop
  10007E70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007E74: 50                 push        eax
  10007E75: E8 86 FF FF FF     call        10007E00
  10007E7A: F7 D8              neg         eax
  10007E7C: 1B C0              sbb         eax,eax
  10007E7E: 40                 inc         eax
  10007E7F: C2 04 00           ret         4
  10007E82: 90                 nop
  10007E83: 90                 nop
  10007E84: 90                 nop
  10007E85: 90                 nop
  10007E86: 90                 nop
  10007E87: 90                 nop
  10007E88: 90                 nop
  10007E89: 90                 nop
  10007E8A: 90                 nop
  10007E8B: 90                 nop
  10007E8C: 90                 nop
  10007E8D: 90                 nop
  10007E8E: 90                 nop
  10007E8F: 90                 nop
  10007E90: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007E94: 50                 push        eax
  10007E95: E8 06 00 00 00     call        10007EA0
  10007E9A: C2 04 00           ret         4
  10007E9D: 90                 nop
  10007E9E: 90                 nop
  10007E9F: 90                 nop
  10007EA0: 56                 push        esi
  10007EA1: 57                 push        edi
  10007EA2: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10007EA6: 8B F1              mov         esi,ecx
  10007EA8: 3B FE              cmp         edi,esi
  10007EAA: 74 1B              je          10007EC7
  10007EAC: 56                 push        esi
  10007EAD: E8 2E 04 00 00     call        100082E0
  10007EB2: 57                 push        edi
  10007EB3: 56                 push        esi
  10007EB4: E8 B7 03 00 00     call        10008270
  10007EB9: 85 C0              test        eax,eax
  10007EBB: 7D 0A              jge         10007EC7
  10007EBD: 5F                 pop         edi
  10007EBE: B8 0E 00 07 80     mov         eax,8007000Eh
  10007EC3: 5E                 pop         esi
  10007EC4: C2 04 00           ret         4
  10007EC7: 5F                 pop         edi
  10007EC8: 33 C0              xor         eax,eax
  10007ECA: 5E                 pop         esi
  10007ECB: C2 04 00           ret         4
  10007ECE: 90                 nop
  10007ECF: 90                 nop
  10007ED0: 56                 push        esi
  10007ED1: 8B F1              mov         esi,ecx
  10007ED3: 57                 push        edi
  10007ED4: B9 04 00 00 00     mov         ecx,4
  10007ED9: BF 5C 06 01 10     mov         edi,1001065Ch
  10007EDE: 33 C0              xor         eax,eax
  10007EE0: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10007EE2: 5F                 pop         edi
  10007EE3: 5E                 pop         esi
  10007EE4: 0F 95 C0           setne       al
  10007EE7: C3                 ret
  10007EE8: 90                 nop
  10007EE9: 90                 nop
  10007EEA: 90                 nop
  10007EEB: 90                 nop
  10007EEC: 90                 nop
  10007EED: 90                 nop
  10007EEE: 90                 nop
  10007EEF: 90                 nop
  10007EF0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007EF4: 8B 10              mov         edx,dword ptr [eax]
  10007EF6: 89 11              mov         dword ptr [ecx],edx
  10007EF8: 8B 50 04           mov         edx,dword ptr [eax+4]
  10007EFB: 89 51 04           mov         dword ptr [ecx+4],edx
  10007EFE: 8B 50 08           mov         edx,dword ptr [eax+8]
  10007F01: 89 51 08           mov         dword ptr [ecx+8],edx
  10007F04: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10007F07: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10007F0A: C2 04 00           ret         4
  10007F0D: 90                 nop
  10007F0E: 90                 nop
  10007F0F: 90                 nop
  10007F10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007F14: 83 C1 10           add         ecx,10h
  10007F17: 8B 10              mov         edx,dword ptr [eax]
  10007F19: 89 11              mov         dword ptr [ecx],edx
  10007F1B: 8B 50 04           mov         edx,dword ptr [eax+4]
  10007F1E: 89 51 04           mov         dword ptr [ecx+4],edx
  10007F21: 8B 50 08           mov         edx,dword ptr [eax+8]
  10007F24: 89 51 08           mov         dword ptr [ecx+8],edx
  10007F27: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10007F2A: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10007F2D: C2 04 00           ret         4
  10007F30: 8B 41 20           mov         eax,dword ptr [ecx+20h]
  10007F33: 85 C0              test        eax,eax
  10007F35: 74 04              je          10007F3B
  10007F37: 8B 41 28           mov         eax,dword ptr [ecx+28h]
  10007F3A: C3                 ret
  10007F3B: 33 C0              xor         eax,eax
  10007F3D: C3                 ret
  10007F3E: 90                 nop
  10007F3F: 90                 nop
  10007F40: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007F44: 85 C0              test        eax,eax
  10007F46: 75 08              jne         10007F50
  10007F48: E8 13 00 00 00     call        10007F60
  10007F4D: C2 04 00           ret         4
  10007F50: C7 41 20 01 00 00  mov         dword ptr [ecx+20h],1
            00
  10007F57: 89 41 28           mov         dword ptr [ecx+28h],eax
  10007F5A: C2 04 00           ret         4
  10007F5D: 90                 nop
  10007F5E: 90                 nop
  10007F5F: 90                 nop
  10007F60: C7 41 20 00 00 00  mov         dword ptr [ecx+20h],0
            00
  10007F67: C3                 ret
  10007F68: 90                 nop
  10007F69: 90                 nop
  10007F6A: 90                 nop
  10007F6B: 90                 nop
  10007F6C: 90                 nop
  10007F6D: 90                 nop
  10007F6E: 90                 nop
  10007F6F: 90                 nop
  10007F70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007F74: 89 41 24           mov         dword ptr [ecx+24h],eax
  10007F77: C2 04 00           ret         4
  10007F7A: 90                 nop
  10007F7B: 90                 nop
  10007F7C: 90                 nop
  10007F7D: 90                 nop
  10007F7E: 90                 nop
  10007F7F: 90                 nop
  10007F80: 56                 push        esi
  10007F81: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10007F85: 57                 push        edi
  10007F86: 8B F9              mov         edi,ecx
  10007F88: 56                 push        esi
  10007F89: E8 72 00 00 00     call        10008000
  10007F8E: 85 C0              test        eax,eax
  10007F90: 75 05              jne         10007F97
  10007F92: 5F                 pop         edi
  10007F93: 5E                 pop         esi
  10007F94: C2 08 00           ret         8
  10007F97: 8B 7F 44           mov         edi,dword ptr [edi+44h]
  10007F9A: 8B CE              mov         ecx,esi
  10007F9C: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10007FA0: 8B C1              mov         eax,ecx
  10007FA2: C1 E9 02           shr         ecx,2
  10007FA5: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10007FA7: 8B C8              mov         ecx,eax
  10007FA9: B8 01 00 00 00     mov         eax,1
  10007FAE: 83 E1 03           and         ecx,3
  10007FB1: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10007FB3: 5F                 pop         edi
  10007FB4: 5E                 pop         esi
  10007FB5: C2 08 00           ret         8
  10007FB8: 90                 nop
  10007FB9: 90                 nop
  10007FBA: 90                 nop
  10007FBB: 90                 nop
  10007FBC: 90                 nop
  10007FBD: 90                 nop
  10007FBE: 90                 nop
  10007FBF: 90                 nop
  10007FC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10007FC4: 83 C1 2C           add         ecx,2Ch
  10007FC7: 8B 10              mov         edx,dword ptr [eax]
  10007FC9: 89 11              mov         dword ptr [ecx],edx
  10007FCB: 8B 50 04           mov         edx,dword ptr [eax+4]
  10007FCE: 89 51 04           mov         dword ptr [ecx+4],edx
  10007FD1: 8B 50 08           mov         edx,dword ptr [eax+8]
  10007FD4: 89 51 08           mov         dword ptr [ecx+8],edx
  10007FD7: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10007FDA: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10007FDD: C2 04 00           ret         4
  10007FE0: 56                 push        esi
  10007FE1: 8B F1              mov         esi,ecx
  10007FE3: 57                 push        edi
  10007FE4: 33 FF              xor         edi,edi
  10007FE6: 39 7E 40           cmp         dword ptr [esi+40h],edi
  10007FE9: 74 0A              je          10007FF5
  10007FEB: 8B 46 44           mov         eax,dword ptr [esi+44h]
  10007FEE: 50                 push        eax
  10007FEF: FF 15 58 C1 00 10  call        dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  10007FF5: 89 7E 40           mov         dword ptr [esi+40h],edi
  10007FF8: 89 7E 44           mov         dword ptr [esi+44h],edi
  10007FFB: 5F                 pop         edi
  10007FFC: 5E                 pop         esi
  10007FFD: C3                 ret
  10007FFE: 90                 nop
  10007FFF: 90                 nop
  10008000: 53                 push        ebx
  10008001: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  10008005: 56                 push        esi
  10008006: 8B F1              mov         esi,ecx
  10008008: 57                 push        edi
  10008009: 39 5E 40           cmp         dword ptr [esi+40h],ebx
  1000800C: 75 09              jne         10008017
  1000800E: 8B 46 44           mov         eax,dword ptr [esi+44h]
  10008011: 5F                 pop         edi
  10008012: 5E                 pop         esi
  10008013: 5B                 pop         ebx
  10008014: C2 04 00           ret         4
  10008017: 53                 push        ebx
  10008018: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  1000801E: 8B F8              mov         edi,eax
  10008020: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10008023: 85 FF              test        edi,edi
  10008025: 75 15              jne         1000803C
  10008027: 3B D8              cmp         ebx,eax
  10008029: 77 09              ja          10008034
  1000802B: 8B 46 44           mov         eax,dword ptr [esi+44h]
  1000802E: 5F                 pop         edi
  1000802F: 5E                 pop         esi
  10008030: 5B                 pop         ebx
  10008031: C2 04 00           ret         4
  10008034: 5F                 pop         edi
  10008035: 5E                 pop         esi
  10008036: 33 C0              xor         eax,eax
  10008038: 5B                 pop         ebx
  10008039: C2 04 00           ret         4
  1000803C: 85 C0              test        eax,eax
  1000803E: 74 0A              je          1000804A
  10008040: 8B 46 44           mov         eax,dword ptr [esi+44h]
  10008043: 50                 push        eax
  10008044: FF 15 58 C1 00 10  call        dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  1000804A: 89 7E 44           mov         dword ptr [esi+44h],edi
  1000804D: 8B C7              mov         eax,edi
  1000804F: 89 5E 40           mov         dword ptr [esi+40h],ebx
  10008052: 5F                 pop         edi
  10008053: 5E                 pop         esi
  10008054: 5B                 pop         ebx
  10008055: C2 04 00           ret         4
  10008058: 90                 nop
  10008059: 90                 nop
  1000805A: 90                 nop
  1000805B: 90                 nop
  1000805C: 90                 nop
  1000805D: 90                 nop
  1000805E: 90                 nop
  1000805F: 90                 nop
  10008060: 53                 push        ebx
  10008061: 8B D9              mov         ebx,ecx
  10008063: 55                 push        ebp
  10008064: 56                 push        esi
  10008065: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10008069: 8B 43 40           mov         eax,dword ptr [ebx+40h]
  1000806C: 3B C6              cmp         eax,esi
  1000806E: 75 09              jne         10008079
  10008070: 8B 43 44           mov         eax,dword ptr [ebx+44h]
  10008073: 5E                 pop         esi
  10008074: 5D                 pop         ebp
  10008075: 5B                 pop         ebx
  10008076: C2 04 00           ret         4
  10008079: 56                 push        esi
  1000807A: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  10008080: 8B E8              mov         ebp,eax
  10008082: 8B 43 40           mov         eax,dword ptr [ebx+40h]
  10008085: 85 ED              test        ebp,ebp
  10008087: 75 15              jne         1000809E
  10008089: 3B F0              cmp         esi,eax
  1000808B: 77 09              ja          10008096
  1000808D: 8B 43 44           mov         eax,dword ptr [ebx+44h]
  10008090: 5E                 pop         esi
  10008091: 5D                 pop         ebp
  10008092: 5B                 pop         ebx
  10008093: C2 04 00           ret         4
  10008096: 5E                 pop         esi
  10008097: 5D                 pop         ebp
  10008098: 33 C0              xor         eax,eax
  1000809A: 5B                 pop         ebx
  1000809B: C2 04 00           ret         4
  1000809E: 85 C0              test        eax,eax
  100080A0: 74 29              je          100080CB
  100080A2: 3B F0              cmp         esi,eax
  100080A4: 73 02              jae         100080A8
  100080A6: 8B C6              mov         eax,esi
  100080A8: 8B 73 44           mov         esi,dword ptr [ebx+44h]
  100080AB: 8B C8              mov         ecx,eax
  100080AD: 57                 push        edi
  100080AE: 8B FD              mov         edi,ebp
  100080B0: C1 E9 02           shr         ecx,2
  100080B3: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100080B5: 8B C8              mov         ecx,eax
  100080B7: 83 E1 03           and         ecx,3
  100080BA: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  100080BC: 8B 4B 44           mov         ecx,dword ptr [ebx+44h]
  100080BF: 51                 push        ecx
  100080C0: FF 15 58 C1 00 10  call        dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  100080C6: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  100080CA: 5F                 pop         edi
  100080CB: 89 73 40           mov         dword ptr [ebx+40h],esi
  100080CE: 89 6B 44           mov         dword ptr [ebx+44h],ebp
  100080D1: 8B C5              mov         eax,ebp
  100080D3: 5E                 pop         esi
  100080D4: 5D                 pop         ebp
  100080D5: 5B                 pop         ebx
  100080D6: C2 04 00           ret         4
  100080D9: 90                 nop
  100080DA: 90                 nop
  100080DB: 90                 nop
  100080DC: 90                 nop
  100080DD: 90                 nop
  100080DE: 90                 nop
  100080DF: 90                 nop
  100080E0: 8B D1              mov         edx,ecx
  100080E2: 57                 push        edi
  100080E3: B9 12 00 00 00     mov         ecx,12h
  100080E8: 33 C0              xor         eax,eax
  100080EA: 8B FA              mov         edi,edx
  100080EC: F3 AB              rep stos    dword ptr es:[edi]
  100080EE: B8 01 00 00 00     mov         eax,1
  100080F3: 5F                 pop         edi
  100080F4: 89 42 28           mov         dword ptr [edx+28h],eax
  100080F7: 89 42 20           mov         dword ptr [edx+20h],eax
  100080FA: C3                 ret
  100080FB: 90                 nop
  100080FC: 90                 nop
  100080FD: 90                 nop
  100080FE: 90                 nop
  100080FF: 90                 nop
  10008100: 56                 push        esi
  10008101: 8B C1              mov         eax,ecx
  10008103: 57                 push        edi
  10008104: B9 04 00 00 00     mov         ecx,4
  10008109: BF 5C 06 01 10     mov         edi,1001065Ch
  1000810E: 8B F0              mov         esi,eax
  10008110: 33 D2              xor         edx,edx
  10008112: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10008114: 74 16              je          1000812C
  10008116: 8D 70 2C           lea         esi,[eax+2Ch]
  10008119: B9 04 00 00 00     mov         ecx,4
  1000811E: BF 5C 06 01 10     mov         edi,1001065Ch
  10008123: 33 C0              xor         eax,eax
  10008125: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10008127: 74 03              je          1000812C
  10008129: 5F                 pop         edi
  1000812A: 5E                 pop         esi
  1000812B: C3                 ret
  1000812C: 5F                 pop         edi
  1000812D: B8 01 00 00 00     mov         eax,1
  10008132: 5E                 pop         esi
  10008133: C3                 ret
  10008134: 90                 nop
  10008135: 90                 nop
  10008136: 90                 nop
  10008137: 90                 nop
  10008138: 90                 nop
  10008139: 90                 nop
  1000813A: 90                 nop
  1000813B: 90                 nop
  1000813C: 90                 nop
  1000813D: 90                 nop
  1000813E: 90                 nop
  1000813F: 90                 nop
  10008140: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10008144: 53                 push        ebx
  10008145: 55                 push        ebp
  10008146: 56                 push        esi
  10008147: 8B D1              mov         edx,ecx
  10008149: 57                 push        edi
  1000814A: B9 04 00 00 00     mov         ecx,4
  1000814F: BF 5C 06 01 10     mov         edi,1001065Ch
  10008154: 8B F0              mov         esi,eax
  10008156: 33 DB              xor         ebx,ebx
  10008158: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000815A: 74 18              je          10008174
  1000815C: B9 04 00 00 00     mov         ecx,4
  10008161: 8B F8              mov         edi,eax
  10008163: 8B F2              mov         esi,edx
  10008165: 33 DB              xor         ebx,ebx
  10008167: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10008169: 74 09              je          10008174
  1000816B: 5F                 pop         edi
  1000816C: 5E                 pop         esi
  1000816D: 5D                 pop         ebp
  1000816E: 33 C0              xor         eax,eax
  10008170: 5B                 pop         ebx
  10008171: C2 04 00           ret         4
  10008174: 8D 58 10           lea         ebx,[eax+10h]
  10008177: B9 04 00 00 00     mov         ecx,4
  1000817C: BF 5C 06 01 10     mov         edi,1001065Ch
  10008181: 8B F3              mov         esi,ebx
  10008183: 33 ED              xor         ebp,ebp
  10008185: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10008187: 74 19              je          100081A2
  10008189: 8B FB              mov         edi,ebx
  1000818B: B9 04 00 00 00     mov         ecx,4
  10008190: 8D 72 10           lea         esi,[edx+10h]
  10008193: 33 DB              xor         ebx,ebx
  10008195: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10008197: 74 09              je          100081A2
  10008199: 5F                 pop         edi
  1000819A: 5E                 pop         esi
  1000819B: 5D                 pop         ebp
  1000819C: 33 C0              xor         eax,eax
  1000819E: 5B                 pop         ebx
  1000819F: C2 04 00           ret         4
  100081A2: 8D 58 2C           lea         ebx,[eax+2Ch]
  100081A5: B9 04 00 00 00     mov         ecx,4
  100081AA: BF 5C 06 01 10     mov         edi,1001065Ch
  100081AF: 8B F3              mov         esi,ebx
  100081B1: 33 ED              xor         ebp,ebp
  100081B3: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100081B5: 74 43              je          100081FA
  100081B7: 8B FB              mov         edi,ebx
  100081B9: B9 04 00 00 00     mov         ecx,4
  100081BE: 8D 72 2C           lea         esi,[edx+2Ch]
  100081C1: 33 DB              xor         ebx,ebx
  100081C3: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  100081C5: 74 09              je          100081D0
  100081C7: 5F                 pop         edi
  100081C8: 5E                 pop         esi
  100081C9: 5D                 pop         ebp
  100081CA: 33 C0              xor         eax,eax
  100081CC: 5B                 pop         ebx
  100081CD: C2 04 00           ret         4
  100081D0: 8B 4A 40           mov         ecx,dword ptr [edx+40h]
  100081D3: 8B 70 40           mov         esi,dword ptr [eax+40h]
  100081D6: 3B CE              cmp         ecx,esi
  100081D8: 74 09              je          100081E3
  100081DA: 5F                 pop         edi
  100081DB: 5E                 pop         esi
  100081DC: 5D                 pop         ebp
  100081DD: 33 C0              xor         eax,eax
  100081DF: 5B                 pop         ebx
  100081E0: C2 04 00           ret         4
  100081E3: 85 C9              test        ecx,ecx
  100081E5: 74 13              je          100081FA
  100081E7: 8B 78 44           mov         edi,dword ptr [eax+44h]
  100081EA: 8B 72 44           mov         esi,dword ptr [edx+44h]
  100081ED: 33 C0              xor         eax,eax
  100081EF: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  100081F1: 74 07              je          100081FA
  100081F3: 5F                 pop         edi
  100081F4: 5E                 pop         esi
  100081F5: 5D                 pop         ebp
  100081F6: 5B                 pop         ebx
  100081F7: C2 04 00           ret         4
  100081FA: 5F                 pop         edi
  100081FB: 5E                 pop         esi
  100081FC: 5D                 pop         ebp
  100081FD: B8 01 00 00 00     mov         eax,1
  10008202: 5B                 pop         ebx
  10008203: C2 04 00           ret         4
  10008206: 90                 nop
  10008207: 90                 nop
  10008208: 90                 nop
  10008209: 90                 nop
  1000820A: 90                 nop
  1000820B: 90                 nop
  1000820C: 90                 nop
  1000820D: 90                 nop
  1000820E: 90                 nop
  1000820F: 90                 nop
  10008210: 56                 push        esi
  10008211: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10008215: 85 F6              test        esi,esi
  10008217: 74 0D              je          10008226
  10008219: 56                 push        esi
  1000821A: E8 C1 00 00 00     call        100082E0
  1000821F: 56                 push        esi
  10008220: FF 15 58 C1 00 10  call        dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  10008226: 5E                 pop         esi
  10008227: C2 04 00           ret         4
  1000822A: 90                 nop
  1000822B: 90                 nop
  1000822C: 90                 nop
  1000822D: 90                 nop
  1000822E: 90                 nop
  1000822F: 90                 nop
  10008230: 56                 push        esi
  10008231: 6A 48              push        48h
  10008233: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  10008239: 8B F0              mov         esi,eax
  1000823B: 85 F6              test        esi,esi
  1000823D: 75 04              jne         10008243
  1000823F: 5E                 pop         esi
  10008240: C2 04 00           ret         4
  10008243: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008247: 50                 push        eax
  10008248: 56                 push        esi
  10008249: E8 22 00 00 00     call        10008270
  1000824E: 85 C0              test        eax,eax
  10008250: 7D 0D              jge         1000825F
  10008252: 56                 push        esi
  10008253: FF 15 58 C1 00 10  call        dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  10008259: 33 C0              xor         eax,eax
  1000825B: 5E                 pop         esi
  1000825C: C2 04 00           ret         4
  1000825F: 8B C6              mov         eax,esi
  10008261: 5E                 pop         esi
  10008262: C2 04 00           ret         4
  10008265: 90                 nop
  10008266: 90                 nop
  10008267: 90                 nop
  10008268: 90                 nop
  10008269: 90                 nop
  1000826A: 90                 nop
  1000826B: 90                 nop
  1000826C: 90                 nop
  1000826D: 90                 nop
  1000826E: 90                 nop
  1000826F: 90                 nop
  10008270: 53                 push        ebx
  10008271: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  10008275: 55                 push        ebp
  10008276: 8B 6C 24 10        mov         ebp,dword ptr [esp+10h]
  1000827A: 56                 push        esi
  1000827B: 57                 push        edi
  1000827C: B9 12 00 00 00     mov         ecx,12h
  10008281: 8B F5              mov         esi,ebp
  10008283: 8B FB              mov         edi,ebx
  10008285: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008287: 8B 45 40           mov         eax,dword ptr [ebp+40h]
  1000828A: 85 C0              test        eax,eax
  1000828C: 74 33              je          100082C1
  1000828E: 50                 push        eax
  1000828F: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  10008295: 85 C0              test        eax,eax
  10008297: 89 43 44           mov         dword ptr [ebx+44h],eax
  1000829A: 75 0F              jne         100082AB
  1000829C: 5F                 pop         edi
  1000829D: 5E                 pop         esi
  1000829E: 89 43 40           mov         dword ptr [ebx+40h],eax
  100082A1: 5D                 pop         ebp
  100082A2: B8 0E 00 07 80     mov         eax,8007000Eh
  100082A7: 5B                 pop         ebx
  100082A8: C2 08 00           ret         8
  100082AB: 8B 4B 40           mov         ecx,dword ptr [ebx+40h]
  100082AE: 8B 75 44           mov         esi,dword ptr [ebp+44h]
  100082B1: 8B F8              mov         edi,eax
  100082B3: 8B C1              mov         eax,ecx
  100082B5: C1 E9 02           shr         ecx,2
  100082B8: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  100082BA: 8B C8              mov         ecx,eax
  100082BC: 83 E1 03           and         ecx,3
  100082BF: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  100082C1: 8B 5B 3C           mov         ebx,dword ptr [ebx+3Ch]
  100082C4: 85 DB              test        ebx,ebx
  100082C6: 74 06              je          100082CE
  100082C8: 8B 0B              mov         ecx,dword ptr [ebx]
  100082CA: 53                 push        ebx
  100082CB: FF 51 04           call        dword ptr [ecx+4]
  100082CE: 5F                 pop         edi
  100082CF: 5E                 pop         esi
  100082D0: 5D                 pop         ebp
  100082D1: 33 C0              xor         eax,eax
  100082D3: 5B                 pop         ebx
  100082D4: C2 08 00           ret         8
  100082D7: 90                 nop
  100082D8: 90                 nop
  100082D9: 90                 nop
  100082DA: 90                 nop
  100082DB: 90                 nop
  100082DC: 90                 nop
  100082DD: 90                 nop
  100082DE: 90                 nop
  100082DF: 90                 nop
  100082E0: 56                 push        esi
  100082E1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  100082E5: 8B 46 40           mov         eax,dword ptr [esi+40h]
  100082E8: 85 C0              test        eax,eax
  100082EA: 74 18              je          10008304
  100082EC: 8B 46 44           mov         eax,dword ptr [esi+44h]
  100082EF: 50                 push        eax
  100082F0: FF 15 58 C1 00 10  call        dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  100082F6: C7 46 40 00 00 00  mov         dword ptr [esi+40h],0
            00
  100082FD: C7 46 44 00 00 00  mov         dword ptr [esi+44h],0
            00
  10008304: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  10008307: 85 C0              test        eax,eax
  10008309: 74 0D              je          10008318
  1000830B: 8B 08              mov         ecx,dword ptr [eax]
  1000830D: 50                 push        eax
  1000830E: FF 51 08           call        dword ptr [ecx+8]
  10008311: C7 46 3C 00 00 00  mov         dword ptr [esi+3Ch],0
            00
  10008318: 5E                 pop         esi
  10008319: C2 04 00           ret         4
  1000831C: 90                 nop
  1000831D: 90                 nop
  1000831E: 90                 nop
  1000831F: 90                 nop
  10008320: 8B 0D 78 F7 00 10  mov         ecx,dword ptr ds:[1000F778h]    ; "auds"
  10008326: 83 EC 10           sub         esp,10h
  10008329: 53                 push        ebx
  1000832A: 8B 5C 24 1C        mov         ebx,dword ptr [esp+1Ch]
  1000832E: 8B C3              mov         eax,ebx
  10008330: 56                 push        esi
  10008331: 8B 74 24 1C        mov         esi,dword ptr [esp+1Ch]
  10008335: 57                 push        edi
  10008336: 89 08              mov         dword ptr [eax],ecx
  10008338: 8B 15 7C F7 00 10  mov         edx,dword ptr ds:[1000F77Ch]
  1000833E: 33 FF              xor         edi,edi
  10008340: 89 50 04           mov         dword ptr [eax+4],edx
  10008343: 8B 0D 80 F7 00 10  mov         ecx,dword ptr ds:[1000F780h]
  10008349: 89 48 08           mov         dword ptr [eax+8],ecx
  1000834C: 8B 15 84 F7 00 10  mov         edx,dword ptr ds:[1000F784h]
  10008352: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  10008355: 66 8B 06           mov         ax,word ptr [esi]
  10008358: 66 3D FE FF        cmp         ax,0FFFEh
  1000835C: 75 1E              jne         1000837C
  1000835E: 8D 46 18           lea         eax,[esi+18h]
  10008361: 8D 4B 10           lea         ecx,[ebx+10h]
  10008364: 8B 10              mov         edx,dword ptr [eax]
  10008366: 89 11              mov         dword ptr [ecx],edx
  10008368: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000836B: 89 51 04           mov         dword ptr [ecx+4],edx
  1000836E: 8B 50 08           mov         edx,dword ptr [eax+8]
  10008371: 89 51 08           mov         dword ptr [ecx+8],edx
  10008374: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10008377: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  1000837A: EB 30              jmp         100083AC
  1000837C: 55                 push        ebp
  1000837D: 8D 6B 10           lea         ebp,[ebx+10h]
  10008380: 25 FF FF 00 00     and         eax,0FFFFh
  10008385: 66 89 7C 24 14     mov         word ptr [esp+14h],di
  1000838A: 66 C7 44 24 16 10  mov         word ptr [esp+16h],10h
            00
  10008391: 89 45 00           mov         dword ptr [ebp],eax
  10008394: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10008398: B9 80 00 00 AA     mov         ecx,0AA000080h
  1000839D: 89 45 04           mov         dword ptr [ebp+4],eax
  100083A0: BA 00 38 9B 71     mov         edx,719B3800h
  100083A5: 89 4D 08           mov         dword ptr [ebp+8],ecx
  100083A8: 89 55 0C           mov         dword ptr [ebp+0Ch],edx
  100083AB: 5D                 pop         ebp
  100083AC: 8B 15 28 EC 00 10  mov         edx,dword ptr ds:[1000EC28h]
  100083B2: 8D 4B 2C           lea         ecx,[ebx+2Ch]
  100083B5: 89 53 2C           mov         dword ptr [ebx+2Ch],edx
  100083B8: A1 2C EC 00 10     mov         eax,dword ptr ds:[1000EC2Ch]
  100083BD: 89 41 04           mov         dword ptr [ecx+4],eax
  100083C0: 8B 15 30 EC 00 10  mov         edx,dword ptr ds:[1000EC30h]
  100083C6: 89 51 08           mov         dword ptr [ecx+8],edx
  100083C9: A1 34 EC 00 10     mov         eax,dword ptr ds:[1000EC34h]
  100083CE: C7 43 20 01 00 00  mov         dword ptr [ebx+20h],1
            00
  100083D5: 89 7B 24           mov         dword ptr [ebx+24h],edi
  100083D8: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  100083DB: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  100083DF: 33 C9              xor         ecx,ecx
  100083E1: 3B C7              cmp         eax,edi
  100083E3: 66 8B 4E 0C        mov         cx,word ptr [esi+0Ch]
  100083E7: 89 7B 3C           mov         dword ptr [ebx+3Ch],edi
  100083EA: 89 4B 28           mov         dword ptr [ebx+28h],ecx
  100083ED: 74 7B              je          1000846A
  100083EF: 66 83 3E 01        cmp         word ptr [esi],1
  100083F3: 75 09              jne         100083FE
  100083F5: C7 43 40 12 00 00  mov         dword ptr [ebx+40h],12h
            00
  100083FC: EB 0C              jmp         1000840A
  100083FE: 33 D2              xor         edx,edx
  10008400: 66 8B 56 10        mov         dx,word ptr [esi+10h]
  10008404: 83 C2 12           add         edx,12h
  10008407: 89 53 40           mov         dword ptr [ebx+40h],edx
  1000840A: 8B 43 40           mov         eax,dword ptr [ebx+40h]
  1000840D: 50                 push        eax
  1000840E: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  10008414: 3B C7              cmp         eax,edi
  10008416: 89 43 44           mov         dword ptr [ebx+44h],eax
  10008419: 75 0E              jne         10008429
  1000841B: 5F                 pop         edi
  1000841C: 5E                 pop         esi
  1000841D: B8 0E 00 07 80     mov         eax,8007000Eh
  10008422: 5B                 pop         ebx
  10008423: 83 C4 10           add         esp,10h
  10008426: C2 0C 00           ret         0Ch
  10008429: 66 83 3E 01        cmp         word ptr [esi],1
  1000842D: 75 28              jne         10008457
  1000842F: 8B 0E              mov         ecx,dword ptr [esi]
  10008431: 89 08              mov         dword ptr [eax],ecx
  10008433: 8B 56 04           mov         edx,dword ptr [esi+4]
  10008436: 89 50 04           mov         dword ptr [eax+4],edx
  10008439: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000843C: 89 48 08           mov         dword ptr [eax+8],ecx
  1000843F: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  10008442: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  10008445: 8B 43 44           mov         eax,dword ptr [ebx+44h]
  10008448: 66 89 78 10        mov         word ptr [eax+10h],di
  1000844C: 5F                 pop         edi
  1000844D: 5E                 pop         esi
  1000844E: 33 C0              xor         eax,eax
  10008450: 5B                 pop         ebx
  10008451: 83 C4 10           add         esp,10h
  10008454: C2 0C 00           ret         0Ch
  10008457: 8B 4B 40           mov         ecx,dword ptr [ebx+40h]
  1000845A: 8B F8              mov         edi,eax
  1000845C: 8B D1              mov         edx,ecx
  1000845E: C1 E9 02           shr         ecx,2
  10008461: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10008463: 8B CA              mov         ecx,edx
  10008465: 83 E1 03           and         ecx,3
  10008468: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1000846A: 5F                 pop         edi
  1000846B: 5E                 pop         esi
  1000846C: 33 C0              xor         eax,eax
  1000846E: 5B                 pop         ebx
  1000846F: 83 C4 10           add         esp,10h
  10008472: C2 0C 00           ret         0Ch
  10008475: 90                 nop
  10008476: 90                 nop
  10008477: 90                 nop
  10008478: 90                 nop
  10008479: 90                 nop
  1000847A: 90                 nop
  1000847B: 90                 nop
  1000847C: 90                 nop
  1000847D: 90                 nop
  1000847E: 90                 nop
  1000847F: 90                 nop
  10008480: 81 EC 14 01 00 00  sub         esp,114h
  10008486: 53                 push        ebx
  10008487: 8B 9C 24 20 01 00  mov         ebx,dword ptr [esp+00000120h]
            00
  1000848E: 53                 push        ebx
  1000848F: FF 15 80 C0 00 10  call        dword ptr ds:[1000C080h]    ; KERNEL32.dll!lstrlenA
  10008495: 85 C0              test        eax,eax
  10008497: 75 0F              jne         100084A8
  10008499: B8 05 40 00 80     mov         eax,80004005h
  1000849E: 5B                 pop         ebx
  1000849F: 81 C4 14 01 00 00  add         esp,114h
  100084A5: C2 08 00           ret         8
  100084A8: 8D 44 24 04        lea         eax,[esp+4]
  100084AC: 55                 push        ebp
  100084AD: 8B AC 24 20 01 00  mov         ebp,dword ptr [esp+00000120h]
            00
  100084B4: 50                 push        eax
  100084B5: 68 00 00 00 02     push        2000000h
  100084BA: 6A 00              push        0
  100084BC: 53                 push        ebx
  100084BD: 55                 push        ebp
  100084BE: FF 15 0C C0 00 10  call        dword ptr ds:[1000C00Ch]    ; ADVAPI32.dll!RegOpenKeyExA
  100084C4: 85 C0              test        eax,eax
  100084C6: 75 7B              jne         10008543
  100084C8: 8D 4C 24 10        lea         ecx,[esp+10h]
  100084CC: 56                 push        esi
  100084CD: 51                 push        ecx
  100084CE: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100084D2: 8B 35 10 C0 00 10  mov         esi,dword ptr ds:[1000C010h]    ; ADVAPI32.dll!RegEnumKeyExA
  100084D8: 50                 push        eax
  100084D9: 50                 push        eax
  100084DA: 50                 push        eax
  100084DB: 8D 54 24 20        lea         edx,[esp+20h]
  100084DF: 8D 44 24 2C        lea         eax,[esp+2Ch]
  100084E3: 52                 push        edx
  100084E4: 50                 push        eax
  100084E5: 6A 00              push        0
  100084E7: 51                 push        ecx
  100084E8: C7 44 24 30 04 01  mov         dword ptr [esp+30h],104h
            00 00
  100084F0: FF D6              call        esi
  100084F2: 85 C0              test        eax,eax
  100084F4: 75 39              jne         1000852F
  100084F6: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100084FA: 8D 54 24 1C        lea         edx,[esp+1Ch]
  100084FE: 52                 push        edx
  100084FF: 50                 push        eax
  10008500: E8 7B FF FF FF     call        10008480
  10008505: 8D 4C 24 14        lea         ecx,[esp+14h]
  10008509: 8D 54 24 10        lea         edx,[esp+10h]
  1000850D: 51                 push        ecx
  1000850E: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10008512: 6A 00              push        0
  10008514: 6A 00              push        0
  10008516: 6A 00              push        0
  10008518: 8D 44 24 2C        lea         eax,[esp+2Ch]
  1000851C: 52                 push        edx
  1000851D: 50                 push        eax
  1000851E: 6A 00              push        0
  10008520: 51                 push        ecx
  10008521: C7 44 24 30 04 01  mov         dword ptr [esp+30h],104h
            00 00
  10008529: FF D6              call        esi
  1000852B: 85 C0              test        eax,eax
  1000852D: 74 C7              je          100084F6
  1000852F: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10008533: 52                 push        edx
  10008534: FF 15 00 C0 00 10  call        dword ptr ds:[1000C000h]    ; ADVAPI32.dll!RegCloseKey
  1000853A: 53                 push        ebx
  1000853B: 55                 push        ebp
  1000853C: FF 15 14 C0 00 10  call        dword ptr ds:[1000C014h]    ; ADVAPI32.dll!RegDeleteKeyA
  10008542: 5E                 pop         esi
  10008543: 5D                 pop         ebp
  10008544: 33 C0              xor         eax,eax
  10008546: 5B                 pop         ebx
  10008547: 81 C4 14 01 00 00  add         esp,114h
  1000854D: C2 08 00           ret         8
  10008550: 81 EC 5C 01 00 00  sub         esp,15Ch
  10008556: 8D 84 24 0C 01 00  lea         eax,[esp+0000010Ch]
            00
  1000855D: 8D 8C 24 60 01 00  lea         ecx,[esp+00000160h]
            00
  10008564: 53                 push        ebx
  10008565: 55                 push        ebp
  10008566: 56                 push        esi
  10008567: 57                 push        edi
  10008568: 6A 27              push        27h
  1000856A: 50                 push        eax
  1000856B: 51                 push        ecx
  1000856C: FF 15 5C C1 00 10  call        dword ptr ds:[1000C15Ch]    ; ole32.dll!StringFromGUID2
  10008572: 8B 35 EC C0 00 10  mov         esi,dword ptr ds:[1000C0ECh]    ; USER32.dll!wsprintfA
  10008578: 8D 94 24 1C 01 00  lea         edx,[esp+0000011Ch]
            00
  1000857F: 52                 push        edx
  10008580: 8D 44 24 1C        lea         eax,[esp+1Ch]
  10008584: 68 78 30 01 10     push        10013078h    ; "CLSID\%ls"
  10008589: 50                 push        eax
  1000858A: FF D6              call        esi
  1000858C: 8B 1D 18 C0 00 10  mov         ebx,dword ptr ds:[1000C018h]    ; ADVAPI32.dll!RegCreateKeyA
  10008592: 83 C4 0C           add         esp,0Ch
  10008595: 8D 4C 24 10        lea         ecx,[esp+10h]
  10008599: 8D 54 24 18        lea         edx,[esp+18h]
  1000859D: 51                 push        ecx
  1000859E: 52                 push        edx
  1000859F: 68 00 00 00 80     push        80000000h
  100085A4: FF D3              call        ebx
  100085A6: 85 C0              test        eax,eax
  100085A8: 75 73              jne         1000861D
  100085AA: 8B 84 24 80 01 00  mov         eax,dword ptr [esp+00000180h]
            00
  100085B1: 8D 4C 24 18        lea         ecx,[esp+18h]
  100085B5: 50                 push        eax
  100085B6: 68 74 30 01 10     push        10013074h    ; "%ls"
  100085BB: 51                 push        ecx
  100085BC: FF D6              call        esi
  100085BE: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  100085C2: 8B 2D 04 C0 00 10  mov         ebp,dword ptr ds:[1000C004h]    ; ADVAPI32.dll!RegSetValueA
  100085C8: 83 C4 0C           add         esp,0Ch
  100085CB: 8D 54 24 18        lea         edx,[esp+18h]
  100085CF: 68 04 01 00 00     push        104h
  100085D4: 52                 push        edx
  100085D5: 6A 01              push        1
  100085D7: 6A 00              push        0
  100085D9: 50                 push        eax
  100085DA: FF D5              call        ebp
  100085DC: 8B F8              mov         edi,eax
  100085DE: 85 FF              test        edi,edi
  100085E0: 75 2E              jne         10008610
  100085E2: 8B 94 24 8C 01 00  mov         edx,dword ptr [esp+0000018Ch]
            00
  100085E9: 8D 44 24 18        lea         eax,[esp+18h]
  100085ED: 52                 push        edx
  100085EE: 68 74 30 01 10     push        10013074h    ; "%ls"
  100085F3: 50                 push        eax
  100085F4: FF D6              call        esi
  100085F6: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  100085FA: 83 C4 0C           add         esp,0Ch
  100085FD: 8D 4C 24 14        lea         ecx,[esp+14h]
  10008601: 8D 54 24 18        lea         edx,[esp+18h]
  10008605: 51                 push        ecx
  10008606: 52                 push        edx
  10008607: 50                 push        eax
  10008608: FF D3              call        ebx
  1000860A: 8B F8              mov         edi,eax
  1000860C: 85 FF              test        edi,edi
  1000860E: 74 1F              je          1000862F
  10008610: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10008614: 51                 push        ecx
  10008615: FF 15 00 C0 00 10  call        dword ptr ds:[1000C000h]    ; ADVAPI32.dll!RegCloseKey
  1000861B: 8B C7              mov         eax,edi
  1000861D: 5F                 pop         edi
  1000861E: 5E                 pop         esi
  1000861F: 5D                 pop         ebp
  10008620: 0D 00 00 07 80     or          eax,80070000h
  10008625: 5B                 pop         ebx
  10008626: 81 C4 5C 01 00 00  add         esp,15Ch
  1000862C: C2 20 00           ret         20h
  1000862F: 8B 94 24 84 01 00  mov         edx,dword ptr [esp+00000184h]
            00
  10008636: 8D 44 24 18        lea         eax,[esp+18h]
  1000863A: 52                 push        edx
  1000863B: 68 74 30 01 10     push        10013074h    ; "%ls"
  10008640: 50                 push        eax
  10008641: FF D6              call        esi
  10008643: 8B 1D 80 C0 00 10  mov         ebx,dword ptr ds:[1000C080h]    ; KERNEL32.dll!lstrlenA
  10008649: 83 C4 0C           add         esp,0Ch
  1000864C: 8D 4C 24 18        lea         ecx,[esp+18h]
  10008650: 51                 push        ecx
  10008651: FF D3              call        ebx
  10008653: 40                 inc         eax
  10008654: 8D 54 24 18        lea         edx,[esp+18h]
  10008658: 50                 push        eax
  10008659: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000865D: 52                 push        edx
  1000865E: 6A 01              push        1
  10008660: 6A 00              push        0
  10008662: 50                 push        eax
  10008663: FF D5              call        ebp
  10008665: 8B F8              mov         edi,eax
  10008667: 85 FF              test        edi,edi
  10008669: 74 28              je          10008693
  1000866B: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000866F: 8B 35 00 C0 00 10  mov         esi,dword ptr ds:[1000C000h]    ; ADVAPI32.dll!RegCloseKey
  10008675: 51                 push        ecx
  10008676: FF D6              call        esi
  10008678: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000867C: 52                 push        edx
  1000867D: FF D6              call        esi
  1000867F: 8B C7              mov         eax,edi
  10008681: 5F                 pop         edi
  10008682: 5E                 pop         esi
  10008683: 5D                 pop         ebp
  10008684: 0D 00 00 07 80     or          eax,80070000h
  10008689: 5B                 pop         ebx
  1000868A: 81 C4 5C 01 00 00  add         esp,15Ch
  10008690: C2 20 00           ret         20h
  10008693: 8B 84 24 88 01 00  mov         eax,dword ptr [esp+00000188h]
            00
  1000869A: 8D 4C 24 18        lea         ecx,[esp+18h]
  1000869E: 50                 push        eax
  1000869F: 68 74 30 01 10     push        10013074h    ; "%ls"
  100086A4: 51                 push        ecx
  100086A5: FF D6              call        esi
  100086A7: 83 C4 0C           add         esp,0Ch
  100086AA: 8D 54 24 18        lea         edx,[esp+18h]
  100086AE: 52                 push        edx
  100086AF: FF D3              call        ebx
  100086B1: 40                 inc         eax
  100086B2: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  100086B6: 50                 push        eax
  100086B7: 8D 44 24 1C        lea         eax,[esp+1Ch]
  100086BB: 50                 push        eax
  100086BC: 6A 01              push        1
  100086BE: 6A 00              push        0
  100086C0: 68 64 30 01 10     push        10013064h    ; "ThreadingModel"
  100086C5: 51                 push        ecx
  100086C6: FF 15 08 C0 00 10  call        dword ptr ds:[1000C008h]    ; ADVAPI32.dll!RegSetValueExA
  100086CC: 8B 3D 00 C0 00 10  mov         edi,dword ptr ds:[1000C000h]    ; ADVAPI32.dll!RegCloseKey
  100086D2: 8B F0              mov         esi,eax
  100086D4: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  100086D8: 52                 push        edx
  100086D9: FF D7              call        edi
  100086DB: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100086DF: 50                 push        eax
  100086E0: FF D7              call        edi
  100086E2: 85 F6              test        esi,esi
  100086E4: 7E 0C              jle         100086F2
  100086E6: 81 E6 FF FF 00 00  and         esi,0FFFFh
  100086EC: 81 CE 00 00 07 80  or          esi,80070000h
  100086F2: 8B C6              mov         eax,esi
  100086F4: 5F                 pop         edi
  100086F5: 5E                 pop         esi
  100086F6: 5D                 pop         ebp
  100086F7: 5B                 pop         ebx
  100086F8: 81 C4 5C 01 00 00  add         esp,15Ch
  100086FE: C2 20 00           ret         20h
  10008701: 90                 nop
  10008702: 90                 nop
  10008703: 90                 nop
  10008704: 90                 nop
  10008705: 90                 nop
  10008706: 90                 nop
  10008707: 90                 nop
  10008708: 90                 nop
  10008709: 90                 nop
  1000870A: 90                 nop
  1000870B: 90                 nop
  1000870C: 90                 nop
  1000870D: 90                 nop
  1000870E: 90                 nop
  1000870F: 90                 nop
  10008710: 81 EC 54 01 00 00  sub         esp,154h
  10008716: 8D 44 24 00        lea         eax,[esp]
  1000871A: 8D 8C 24 58 01 00  lea         ecx,[esp+00000158h]
            00
  10008721: 6A 27              push        27h
  10008723: 50                 push        eax
  10008724: 51                 push        ecx
  10008725: FF 15 5C C1 00 10  call        dword ptr ds:[1000C15Ch]    ; ole32.dll!StringFromGUID2
  1000872B: 8D 54 24 00        lea         edx,[esp]
  1000872F: 8D 44 24 50        lea         eax,[esp+50h]
  10008733: 52                 push        edx
  10008734: 68 78 30 01 10     push        10013078h    ; "CLSID\%ls"
  10008739: 50                 push        eax
  1000873A: FF 15 EC C0 00 10  call        dword ptr ds:[1000C0ECh]    ; USER32.dll!wsprintfA
  10008740: 83 C4 0C           add         esp,0Ch
  10008743: 8D 4C 24 50        lea         ecx,[esp+50h]
  10008747: 51                 push        ecx
  10008748: 68 00 00 00 80     push        80000000h
  1000874D: E8 2E FD FF FF     call        10008480
  10008752: 33 C0              xor         eax,eax
  10008754: 81 C4 54 01 00 00  add         esp,154h
  1000875A: C2 10 00           ret         10h
  1000875D: 90                 nop
  1000875E: 90                 nop
  1000875F: 90                 nop
  10008760: 83 EC 10           sub         esp,10h
  10008763: 56                 push        esi
  10008764: 8B 74 24 18        mov         esi,dword ptr [esp+18h]
  10008768: 85 F6              test        esi,esi
  1000876A: 75 0C              jne         10008778
  1000876C: B8 01 00 00 00     mov         eax,1
  10008771: 5E                 pop         esi
  10008772: 83 C4 10           add         esp,10h
  10008775: C2 0C 00           ret         0Ch
  10008778: 8B 0E              mov         ecx,dword ptr [esi]
  1000877A: 57                 push        edi
  1000877B: 8B 7C 24 20        mov         edi,dword ptr [esp+20h]
  1000877F: 51                 push        ecx
  10008780: 6A 00              push        0
  10008782: 6A 00              push        0
  10008784: 8B 07              mov         eax,dword ptr [edi]
  10008786: 57                 push        edi
  10008787: FF 50 10           call        dword ptr [eax+10h]
  1000878A: 8B C8              mov         ecx,eax
  1000878C: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  10008790: 85 C0              test        eax,eax
  10008792: 74 37              je          100087CB
  10008794: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  10008797: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1000879A: 8B 56 08           mov         edx,dword ptr [esi+8]
  1000879D: 89 44 24 10        mov         dword ptr [esp+10h],eax
  100087A1: 8D 44 24 08        lea         eax,[esp+8]
  100087A5: 89 4C 24 14        mov         dword ptr [esp+14h],ecx
  100087A9: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100087AC: 50                 push        eax
  100087AD: 8B 06              mov         eax,dword ptr [esi]
  100087AF: 6A 00              push        0
  100087B1: 6A 00              push        0
  100087B3: 6A 00              push        0
  100087B5: 89 54 24 1C        mov         dword ptr [esp+1Ch],edx
  100087B9: 8B 17              mov         edx,dword ptr [edi]
  100087BB: 51                 push        ecx
  100087BC: 50                 push        eax
  100087BD: 57                 push        edi
  100087BE: C7 44 24 24 01 00  mov         dword ptr [esp+24h],1
            00 00
  100087C6: FF 52 14           call        dword ptr [edx+14h]
  100087C9: 8B C8              mov         ecx,eax
  100087CB: 8B C1              mov         eax,ecx
  100087CD: 5F                 pop         edi
  100087CE: 2D 02 00 07 80     sub         eax,80070002h
  100087D3: 5E                 pop         esi
  100087D4: F7 D8              neg         eax
  100087D6: 1B C0              sbb         eax,eax
  100087D8: 23 C1              and         eax,ecx
  100087DA: 83 C4 10           add         esp,10h
  100087DD: C2 0C 00           ret         0Ch
  100087E0: 8B 0D 28 30 01 10  mov         ecx,dword ptr ds:[10013028h]
  100087E6: 53                 push        ebx
  100087E7: 55                 push        ebp
  100087E8: 56                 push        esi
  100087E9: 57                 push        edi
  100087EA: 33 C0              xor         eax,eax
  100087EC: 33 FF              xor         edi,edi
  100087EE: 85 C9              test        ecx,ecx
  100087F0: 7E 78              jle         1000886A
  100087F2: 8B 6C 24 18        mov         ebp,dword ptr [esp+18h]
  100087F6: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  100087FA: BE 04 30 01 10     mov         esi,10013004h
  100087FF: 85 ED              test        ebp,ebp
  10008801: 74 33              je          10008836
  10008803: 8B 46 FC           mov         eax,dword ptr [esi-4]
  10008806: 8B 0E              mov         ecx,dword ptr [esi]
  10008808: 68 90 30 01 10     push        10013090h    ; L"InprocServer32"
  1000880D: 68 84 30 01 10     push        10013084h    ; L"Both"
  10008812: 53                 push        ebx
  10008813: 50                 push        eax
  10008814: 8B 01              mov         eax,dword ptr [ecx]
  10008816: 83 EC 10           sub         esp,10h
  10008819: 8B D4              mov         edx,esp
  1000881B: 89 02              mov         dword ptr [edx],eax
  1000881D: 8B 41 04           mov         eax,dword ptr [ecx+4]
  10008820: 89 42 04           mov         dword ptr [edx+4],eax
  10008823: 8B 41 08           mov         eax,dword ptr [ecx+8]
  10008826: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  10008829: 89 42 08           mov         dword ptr [edx+8],eax
  1000882C: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  1000882F: E8 1C FD FF FF     call        10008550
  10008834: EB 22              jmp         10008858
  10008836: 8B 16              mov         edx,dword ptr [esi]
  10008838: 83 EC 10           sub         esp,10h
  1000883B: 8B C4              mov         eax,esp
  1000883D: 8B 0A              mov         ecx,dword ptr [edx]
  1000883F: 89 08              mov         dword ptr [eax],ecx
  10008841: 8B 4A 04           mov         ecx,dword ptr [edx+4]
  10008844: 89 48 04           mov         dword ptr [eax+4],ecx
  10008847: 8B 4A 08           mov         ecx,dword ptr [edx+8]
  1000884A: 89 48 08           mov         dword ptr [eax+8],ecx
  1000884D: 8B 52 0C           mov         edx,dword ptr [edx+0Ch]
  10008850: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  10008853: E8 B8 FE FF FF     call        10008710
  10008858: 85 C0              test        eax,eax
  1000885A: 7C 0E              jl          1000886A
  1000885C: 8B 0D 28 30 01 10  mov         ecx,dword ptr ds:[10013028h]
  10008862: 47                 inc         edi
  10008863: 83 C6 14           add         esi,14h
  10008866: 3B F9              cmp         edi,ecx
  10008868: 7C 95              jl          100087FF
  1000886A: 5F                 pop         edi
  1000886B: 5E                 pop         esi
  1000886C: 5D                 pop         ebp
  1000886D: 5B                 pop         ebx
  1000886E: C2 08 00           ret         8
  10008871: 90                 nop
  10008872: 90                 nop
  10008873: 90                 nop
  10008874: 90                 nop
  10008875: 90                 nop
  10008876: 90                 nop
  10008877: 90                 nop
  10008878: 90                 nop
  10008879: 90                 nop
  1000887A: 90                 nop
  1000887B: 90                 nop
  1000887C: 90                 nop
  1000887D: 90                 nop
  1000887E: 90                 nop
  1000887F: 90                 nop
  10008880: 8B 0D 30 31 01 10  mov         ecx,dword ptr ds:[10013130h]
  10008886: 81 EC 14 03 00 00  sub         esp,314h
  1000888C: 8D 44 24 08        lea         eax,[esp+8]
  10008890: 68 04 01 00 00     push        104h
  10008895: 50                 push        eax
  10008896: 51                 push        ecx
  10008897: FF 15 8C C0 00 10  call        dword ptr ds:[1000C08Ch]    ; KERNEL32.dll!GetModuleFileNameA
  1000889D: 85 C0              test        eax,eax
  1000889F: 75 14              jne         100088B5
  100088A1: FF 15 88 C0 00 10  call        dword ptr ds:[1000C088h]    ; KERNEL32.dll!GetLastError
  100088A7: 0D 00 00 07 80     or          eax,80070000h
  100088AC: 81 C4 14 03 00 00  add         esp,314h
  100088B2: C2 04 00           ret         4
  100088B5: 55                 push        ebp
  100088B6: 56                 push        esi
  100088B7: 8D 94 24 14 01 00  lea         edx,[esp+00000114h]
            00
  100088BE: 68 08 02 00 00     push        208h
  100088C3: 8D 44 24 14        lea         eax,[esp+14h]
  100088C7: 52                 push        edx
  100088C8: 50                 push        eax
  100088C9: FF 15 80 C0 00 10  call        dword ptr ds:[1000C080h]    ; KERNEL32.dll!lstrlenA
  100088CF: 40                 inc         eax
  100088D0: 8D 4C 24 18        lea         ecx,[esp+18h]
  100088D4: 50                 push        eax
  100088D5: 51                 push        ecx
  100088D6: 6A 00              push        0
  100088D8: 6A 00              push        0
  100088DA: FF 15 84 C0 00 10  call        dword ptr ds:[1000C084h]    ; KERNEL32.dll!MultiByteToWideChar
  100088E0: 8B AC 24 20 03 00  mov         ebp,dword ptr [esp+00000320h]
            00
  100088E7: 85 ED              test        ebp,ebp
  100088E9: 74 19              je          10008904
  100088EB: 8D 94 24 14 01 00  lea         edx,[esp+00000114h]
            00
  100088F2: 6A 01              push        1
  100088F4: 52                 push        edx
  100088F5: E8 E6 FE FF FF     call        100087E0
  100088FA: 8B F0              mov         esi,eax
  100088FC: 85 F6              test        esi,esi
  100088FE: 0F 8C DC 00 00 00  jl          100089E0
  10008904: 57                 push        edi
  10008905: 6A 00              push        0
  10008907: FF 15 54 C1 00 10  call        dword ptr ds:[1000C154h]    ; ole32.dll!CoInitialize
  1000890D: 8B 3D 64 C1 00 10  mov         edi,dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10008913: 8D 44 24 10        lea         eax,[esp+10h]
  10008917: 50                 push        eax
  10008918: 68 C8 DB 00 10     push        1000DBC8h
  1000891D: 6A 01              push        1
  1000891F: 6A 00              push        0
  10008921: 68 C8 EC 00 10     push        1000ECC8h
  10008926: C7 44 24 24 00 00  mov         dword ptr [esp+24h],0
            00 00
  1000892E: C7 44 24 20 00 00  mov         dword ptr [esp+20h],0
            00 00
  10008936: FF D7              call        edi
  10008938: 8B F0              mov         esi,eax
  1000893A: 85 F6              test        esi,esi
  1000893C: 7D 1B              jge         10008959
  1000893E: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10008942: 51                 push        ecx
  10008943: 68 D8 DB 00 10     push        1000DBD8h
  10008948: 6A 01              push        1
  1000894A: 6A 00              push        0
  1000894C: 68 98 F1 00 10     push        1000F198h
  10008951: FF D7              call        edi
  10008953: 8B F0              mov         esi,eax
  10008955: 85 F6              test        esi,esi
  10008957: 7C 62              jl          100089BB
  10008959: A1 28 30 01 10     mov         eax,dword ptr ds:[10013028h]
  1000895E: 33 FF              xor         edi,edi
  10008960: 85 C0              test        eax,eax
  10008962: 7E 3D              jle         100089A1
  10008964: 53                 push        ebx
  10008965: BB 10 30 01 10     mov         ebx,10013010h
  1000896A: 8B 03              mov         eax,dword ptr [ebx]
  1000896C: 85 C0              test        eax,eax
  1000896E: 74 1F              je          1000898F
  10008970: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10008974: 55                 push        ebp
  10008975: 85 C9              test        ecx,ecx
  10008977: 74 09              je          10008982
  10008979: 51                 push        ecx
  1000897A: 50                 push        eax
  1000897B: E8 E0 FD FF FF     call        10008760
  10008980: EB 0B              jmp         1000898D
  10008982: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10008986: 52                 push        edx
  10008987: 50                 push        eax
  10008988: E8 B3 DF FF FF     call        10006940
  1000898D: 8B F0              mov         esi,eax
  1000898F: 85 F6              test        esi,esi
  10008991: 7C 0D              jl          100089A0
  10008993: A1 28 30 01 10     mov         eax,dword ptr ds:[10013028h]
  10008998: 47                 inc         edi
  10008999: 83 C3 14           add         ebx,14h
  1000899C: 3B F8              cmp         edi,eax
  1000899E: 7C CA              jl          1000896A
  100089A0: 5B                 pop         ebx
  100089A1: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  100089A5: 85 C0              test        eax,eax
  100089A7: 74 08              je          100089B1
  100089A9: 8B 08              mov         ecx,dword ptr [eax]
  100089AB: 50                 push        eax
  100089AC: FF 51 08           call        dword ptr [ecx+8]
  100089AF: EB 0A              jmp         100089BB
  100089B1: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100089B5: 50                 push        eax
  100089B6: 8B 10              mov         edx,dword ptr [eax]
  100089B8: FF 52 08           call        dword ptr [edx+8]
  100089BB: FF 15 6C C1 00 10  call        dword ptr ds:[1000C16Ch]    ; ole32.dll!CoFreeUnusedLibraries
  100089C1: FF 15 60 C1 00 10  call        dword ptr ds:[1000C160h]    ; ole32.dll!CoUninitialize
  100089C7: 85 F6              test        esi,esi
  100089C9: 5F                 pop         edi
  100089CA: 7C 14              jl          100089E0
  100089CC: 85 ED              test        ebp,ebp
  100089CE: 75 10              jne         100089E0
  100089D0: 8D 84 24 14 01 00  lea         eax,[esp+00000114h]
            00
  100089D7: 55                 push        ebp
  100089D8: 50                 push        eax
  100089D9: E8 02 FE FF FF     call        100087E0
  100089DE: 8B F0              mov         esi,eax
  100089E0: 8B C6              mov         eax,esi
  100089E2: 5E                 pop         esi
  100089E3: 5D                 pop         ebp
  100089E4: 81 C4 14 03 00 00  add         esp,314h
  100089EA: C2 04 00           ret         4
  100089ED: 90                 nop
  100089EE: 90                 nop
  100089EF: 90                 nop
  100089F0: 8B 0D 30 31 01 10  mov         ecx,dword ptr ds:[10013130h]
  100089F6: 81 EC 10 03 00 00  sub         esp,310h
  100089FC: 8D 44 24 04        lea         eax,[esp+4]
  10008A00: 53                 push        ebx
  10008A01: 55                 push        ebp
  10008A02: 56                 push        esi
  10008A03: 57                 push        edi
  10008A04: 68 04 01 00 00     push        104h
  10008A09: 50                 push        eax
  10008A0A: 51                 push        ecx
  10008A0B: 33 F6              xor         esi,esi
  10008A0D: FF 15 8C C0 00 10  call        dword ptr ds:[1000C08Ch]    ; KERNEL32.dll!GetModuleFileNameA
  10008A13: 85 C0              test        eax,eax
  10008A15: 75 16              jne         10008A2D
  10008A17: FF 15 88 C0 00 10  call        dword ptr ds:[1000C088h]    ; KERNEL32.dll!GetLastError
  10008A1D: 0D 00 00 07 80     or          eax,80070000h
  10008A22: 5F                 pop         edi
  10008A23: 5E                 pop         esi
  10008A24: 5D                 pop         ebp
  10008A25: 5B                 pop         ebx
  10008A26: 81 C4 10 03 00 00  add         esp,310h
  10008A2C: C3                 ret
  10008A2D: 8D 94 24 18 01 00  lea         edx,[esp+00000118h]
            00
  10008A34: 68 08 02 00 00     push        208h
  10008A39: 8D 44 24 18        lea         eax,[esp+18h]
  10008A3D: 52                 push        edx
  10008A3E: 50                 push        eax
  10008A3F: FF 15 80 C0 00 10  call        dword ptr ds:[1000C080h]    ; KERNEL32.dll!lstrlenA
  10008A45: 40                 inc         eax
  10008A46: 8D 4C 24 1C        lea         ecx,[esp+1Ch]
  10008A4A: 50                 push        eax
  10008A4B: 51                 push        ecx
  10008A4C: 6A 00              push        0
  10008A4E: 6A 00              push        0
  10008A50: FF 15 84 C0 00 10  call        dword ptr ds:[1000C084h]    ; KERNEL32.dll!MultiByteToWideChar
  10008A56: A1 28 30 01 10     mov         eax,dword ptr ds:[10013028h]
  10008A5B: 33 ED              xor         ebp,ebp
  10008A5D: 85 C0              test        eax,eax
  10008A5F: 0F 8E A4 00 00 00  jle         10008B09
  10008A65: 8B 1D 64 C1 00 10  mov         ebx,dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10008A6B: BF 04 30 01 10     mov         edi,10013004h
  10008A70: 8B 47 FC           mov         eax,dword ptr [edi-4]
  10008A73: 8B 0F              mov         ecx,dword ptr [edi]
  10008A75: 68 90 30 01 10     push        10013090h    ; L"InprocServer32"
  10008A7A: 8D 94 24 1C 01 00  lea         edx,[esp+0000011Ch]
            00
  10008A81: 68 84 30 01 10     push        10013084h    ; L"Both"
  10008A86: 52                 push        edx
  10008A87: 50                 push        eax
  10008A88: 8B 01              mov         eax,dword ptr [ecx]
  10008A8A: 83 EC 10           sub         esp,10h
  10008A8D: 8B D4              mov         edx,esp
  10008A8F: 89 02              mov         dword ptr [edx],eax
  10008A91: 8B 41 04           mov         eax,dword ptr [ecx+4]
  10008A94: 89 42 04           mov         dword ptr [edx+4],eax
  10008A97: 8B 41 08           mov         eax,dword ptr [ecx+8]
  10008A9A: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  10008A9D: 89 42 08           mov         dword ptr [edx+8],eax
  10008AA0: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  10008AA3: E8 A8 FA FF FF     call        10008550
  10008AA8: 8B F0              mov         esi,eax
  10008AAA: 85 F6              test        esi,esi
  10008AAC: 7C 5B              jl          10008B09
  10008AAE: 8B 47 04           mov         eax,dword ptr [edi+4]
  10008AB1: 85 C0              test        eax,eax
  10008AB3: 74 3F              je          10008AF4
  10008AB5: 8B 07              mov         eax,dword ptr [edi]
  10008AB7: 8D 54 24 10        lea         edx,[esp+10h]
  10008ABB: 52                 push        edx
  10008ABC: 68 08 DC 00 10     push        1000DC08h
  10008AC1: 6A 01              push        1
  10008AC3: 6A 00              push        0
  10008AC5: 50                 push        eax
  10008AC6: FF D3              call        ebx
  10008AC8: 8B F0              mov         esi,eax
  10008ACA: 85 F6              test        esi,esi
  10008ACC: 7C 48              jl          10008B16
  10008ACE: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10008AD2: 50                 push        eax
  10008AD3: 8B 08              mov         ecx,dword ptr [eax]
  10008AD5: FF 51 10           call        dword ptr [ecx+10h]
  10008AD8: 8B F0              mov         esi,eax
  10008ADA: 85 F6              test        esi,esi
  10008ADC: 7C 0C              jl          10008AEA
  10008ADE: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10008AE2: 50                 push        eax
  10008AE3: 8B 10              mov         edx,dword ptr [eax]
  10008AE5: FF 52 0C           call        dword ptr [edx+0Ch]
  10008AE8: 8B F0              mov         esi,eax
  10008AEA: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10008AEE: 50                 push        eax
  10008AEF: 8B 08              mov         ecx,dword ptr [eax]
  10008AF1: FF 51 08           call        dword ptr [ecx+8]
  10008AF4: 85 F6              test        esi,esi
  10008AF6: 7C 11              jl          10008B09
  10008AF8: A1 28 30 01 10     mov         eax,dword ptr ds:[10013028h]
  10008AFD: 45                 inc         ebp
  10008AFE: 83 C7 14           add         edi,14h
  10008B01: 3B E8              cmp         ebp,eax
  10008B03: 0F 8C 67 FF FF FF  jl          10008A70
  10008B09: 8B C6              mov         eax,esi
  10008B0B: 5F                 pop         edi
  10008B0C: 5E                 pop         esi
  10008B0D: 5D                 pop         ebp
  10008B0E: 5B                 pop         ebx
  10008B0F: 81 C4 10 03 00 00  add         esp,310h
  10008B15: C3                 ret
  10008B16: 81 FE 02 40 00 80  cmp         esi,80004002h
  10008B1C: 74 08              je          10008B26
  10008B1E: 81 FE 02 02 04 80  cmp         esi,80040202h
  10008B24: 75 CE              jne         10008AF4
  10008B26: 33 F6              xor         esi,esi
  10008B28: EB CE              jmp         10008AF8
  10008B2A: 90                 nop
  10008B2B: 90                 nop
  10008B2C: 90                 nop
  10008B2D: 90                 nop
  10008B2E: 90                 nop
  10008B2F: 90                 nop
  10008B30: 51                 push        ecx
  10008B31: 53                 push        ebx
  10008B32: 8B 1D 28 30 01 10  mov         ebx,dword ptr ds:[10013028h]
  10008B38: 55                 push        ebp
  10008B39: 56                 push        esi
  10008B3A: 33 F6              xor         esi,esi
  10008B3C: 8B C3              mov         eax,ebx
  10008B3E: 4B                 dec         ebx
  10008B3F: 57                 push        edi
  10008B40: 85 C0              test        eax,eax
  10008B42: 0F 84 8E 00 00 00  je          10008BD6
  10008B48: 8B 2D 64 C1 00 10  mov         ebp,dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  10008B4E: 8D 0C 9B           lea         ecx,[ebx+ebx*4]
  10008B51: 8D 3C 8D 04 30 01  lea         edi,[ecx*4+10013004h]
            10
  10008B58: 8B 47 04           mov         eax,dword ptr [edi+4]
  10008B5B: 85 C0              test        eax,eax
  10008B5D: 74 41              je          10008BA0
  10008B5F: 8B 07              mov         eax,dword ptr [edi]
  10008B61: 8D 54 24 10        lea         edx,[esp+10h]
  10008B65: 52                 push        edx
  10008B66: 68 08 DC 00 10     push        1000DC08h
  10008B6B: 6A 01              push        1
  10008B6D: 6A 00              push        0
  10008B6F: 50                 push        eax
  10008B70: FF D5              call        ebp
  10008B72: 8B F0              mov         esi,eax
  10008B74: 85 F6              test        esi,esi
  10008B76: 7C 18              jl          10008B90
  10008B78: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10008B7C: 50                 push        eax
  10008B7D: 8B 08              mov         ecx,dword ptr [eax]
  10008B7F: FF 51 10           call        dword ptr [ecx+10h]
  10008B82: 8B F0              mov         esi,eax
  10008B84: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10008B88: 50                 push        eax
  10008B89: 8B 10              mov         edx,dword ptr [eax]
  10008B8B: FF 52 08           call        dword ptr [edx+8]
  10008B8E: EB 10              jmp         10008BA0
  10008B90: 81 FE 02 40 00 80  cmp         esi,80004002h
  10008B96: 74 0C              je          10008BA4
  10008B98: 81 FE 02 02 04 80  cmp         esi,80040202h
  10008B9E: 74 04              je          10008BA4
  10008BA0: 85 F6              test        esi,esi
  10008BA2: 7C 32              jl          10008BD6
  10008BA4: 8B 07              mov         eax,dword ptr [edi]
  10008BA6: 83 EC 10           sub         esp,10h
  10008BA9: 8B CC              mov         ecx,esp
  10008BAB: 8B 10              mov         edx,dword ptr [eax]
  10008BAD: 89 11              mov         dword ptr [ecx],edx
  10008BAF: 8B 50 04           mov         edx,dword ptr [eax+4]
  10008BB2: 89 51 04           mov         dword ptr [ecx+4],edx
  10008BB5: 8B 50 08           mov         edx,dword ptr [eax+8]
  10008BB8: 89 51 08           mov         dword ptr [ecx+8],edx
  10008BBB: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  10008BBE: 89 41 0C           mov         dword ptr [ecx+0Ch],eax
  10008BC1: E8 4A FB FF FF     call        10008710
  10008BC6: 8B F0              mov         esi,eax
  10008BC8: 85 F6              test        esi,esi
  10008BCA: 7C 0A              jl          10008BD6
  10008BCC: 8B CB              mov         ecx,ebx
  10008BCE: 4B                 dec         ebx
  10008BCF: 83 EF 14           sub         edi,14h
  10008BD2: 85 C9              test        ecx,ecx
  10008BD4: 75 82              jne         10008B58
  10008BD6: 8B C6              mov         eax,esi
  10008BD8: 5F                 pop         edi
  10008BD9: 5E                 pop         esi
  10008BDA: 5D                 pop         ebp
  10008BDB: 5B                 pop         ebx
  10008BDC: 59                 pop         ecx
  10008BDD: C3                 ret
  10008BDE: 90                 nop
  10008BDF: 90                 nop
  10008BE0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008BE4: 56                 push        esi
  10008BE5: 8B F1              mov         esi,ecx
  10008BE7: 50                 push        eax
  10008BE8: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  10008BEC: 51                 push        ecx
  10008BED: 8D 4E 04           lea         ecx,[esi+4]
  10008BF0: E8 AB EF FF FF     call        10007BA0
  10008BF5: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  10008BF9: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  10008BFD: 33 C0              xor         eax,eax
  10008BFF: 89 56 20           mov         dword ptr [esi+20h],edx
  10008C02: 89 46 10           mov         dword ptr [esi+10h],eax
  10008C05: 89 46 14           mov         dword ptr [esi+14h],eax
  10008C08: 89 46 18           mov         dword ptr [esi+18h],eax
  10008C0B: 89 46 1C           mov         dword ptr [esi+1Ch],eax
  10008C0E: 89 46 28           mov         dword ptr [esi+28h],eax
  10008C11: 89 4E 24           mov         dword ptr [esi+24h],ecx
  10008C14: 8B C6              mov         eax,esi
  10008C16: 5E                 pop         esi
  10008C17: C2 10 00           ret         10h
  10008C1A: 90                 nop
  10008C1B: 90                 nop
  10008C1C: 90                 nop
  10008C1D: 90                 nop
  10008C1E: 90                 nop
  10008C1F: 90                 nop
  10008C20: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10008C24: 56                 push        esi
  10008C25: 8D 70 08           lea         esi,[eax+8]
  10008C28: 56                 push        esi
  10008C29: FF 15 30 C0 00 10  call        dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  10008C2F: 8B 06              mov         eax,dword ptr [esi]
  10008C31: 83 F8 01           cmp         eax,1
  10008C34: 76 06              jbe         10008C3C
  10008C36: 8B 06              mov         eax,dword ptr [esi]
  10008C38: 5E                 pop         esi
  10008C39: C2 04 00           ret         4
  10008C3C: B8 01 00 00 00     mov         eax,1
  10008C41: 5E                 pop         esi
  10008C42: C2 04 00           ret         4
  10008C45: 90                 nop
  10008C46: 90                 nop
  10008C47: 90                 nop
  10008C48: 90                 nop
  10008C49: 90                 nop
  10008C4A: 90                 nop
  10008C4B: 90                 nop
  10008C4C: 90                 nop
  10008C4D: 90                 nop
  10008C4E: 90                 nop
  10008C4F: 90                 nop
  10008C50: 56                 push        esi
  10008C51: 57                 push        edi
  10008C52: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  10008C56: 8D 77 08           lea         esi,[edi+8]
  10008C59: 56                 push        esi
  10008C5A: FF 15 34 C0 00 10  call        dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  10008C60: 85 C0              test        eax,eax
  10008C62: 8B 06              mov         eax,dword ptr [esi]
  10008C64: 75 2F              jne         10008C95
  10008C66: 40                 inc         eax
  10008C67: 89 06              mov         dword ptr [esi],eax
  10008C69: 8B 4F FC           mov         ecx,dword ptr [edi-4]
  10008C6C: 8D 77 FC           lea         esi,[edi-4]
  10008C6F: 6A 00              push        0
  10008C71: 56                 push        esi
  10008C72: FF 51 0C           call        dword ptr [ecx+0Ch]
  10008C75: 8B 16              mov         edx,dword ptr [esi]
  10008C77: 6A 00              push        0
  10008C79: 6A 00              push        0
  10008C7B: 56                 push        esi
  10008C7C: FF 52 1C           call        dword ptr [edx+1Ch]
  10008C7F: 85 F6              test        esi,esi
  10008C81: 74 0B              je          10008C8E
  10008C83: 8B 46 04           mov         eax,dword ptr [esi+4]
  10008C86: 8D 4E 04           lea         ecx,[esi+4]
  10008C89: 6A 01              push        1
  10008C8B: FF 50 0C           call        dword ptr [eax+0Ch]
  10008C8E: 5F                 pop         edi
  10008C8F: 33 C0              xor         eax,eax
  10008C91: 5E                 pop         esi
  10008C92: C2 04 00           ret         4
  10008C95: 83 F8 01           cmp         eax,1
  10008C98: 76 07              jbe         10008CA1
  10008C9A: 8B 06              mov         eax,dword ptr [esi]
  10008C9C: 5F                 pop         edi
  10008C9D: 5E                 pop         esi
  10008C9E: C2 04 00           ret         4
  10008CA1: 5F                 pop         edi
  10008CA2: B8 01 00 00 00     mov         eax,1
  10008CA7: 5E                 pop         esi
  10008CA8: C2 04 00           ret         4
  10008CAB: 90                 nop
  10008CAC: 90                 nop
  10008CAD: 90                 nop
  10008CAE: 90                 nop
  10008CAF: 90                 nop
  10008CB0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008CB4: 56                 push        esi
  10008CB5: 57                 push        edi
  10008CB6: B9 04 00 00 00     mov         ecx,4
  10008CBB: BF 2C 08 01 10     mov         edi,1001082Ch
  10008CC0: 8B F0              mov         esi,eax
  10008CC2: 33 D2              xor         edx,edx
  10008CC4: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  10008CC6: 5F                 pop         edi
  10008CC7: 5E                 pop         esi
  10008CC8: 75 15              jne         10008CDF
  10008CCA: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10008CCE: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10008CD2: 83 C1 FC           add         ecx,0FFFFFFFCh
  10008CD5: 50                 push        eax
  10008CD6: 51                 push        ecx
  10008CD7: E8 D4 EF FF FF     call        10007CB0
  10008CDC: C2 0C 00           ret         0Ch
  10008CDF: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  10008CE3: 52                 push        edx
  10008CE4: 50                 push        eax
  10008CE5: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10008CE9: 50                 push        eax
  10008CEA: E8 11 EF FF FF     call        10007C00
  10008CEF: C2 0C 00           ret         0Ch
  10008CF2: 90                 nop
  10008CF3: 90                 nop
  10008CF4: 90                 nop
  10008CF5: 90                 nop
  10008CF6: 90                 nop
  10008CF7: 90                 nop
  10008CF8: 90                 nop
  10008CF9: 90                 nop
  10008CFA: 90                 nop
  10008CFB: 90                 nop
  10008CFC: 90                 nop
  10008CFD: 90                 nop
  10008CFE: 90                 nop
  10008CFF: 90                 nop
  10008D00: 81 EC 04 02 00 00  sub         esp,204h
  10008D06: 56                 push        esi
  10008D07: 8B B4 24 10 02 00  mov         esi,dword ptr [esp+00000210h]
            00
  10008D0E: 85 F6              test        esi,esi
  10008D10: 57                 push        edi
  10008D11: 75 10              jne         10008D23
  10008D13: 5F                 pop         edi
  10008D14: B8 03 40 00 80     mov         eax,80004003h
  10008D19: 5E                 pop         esi
  10008D1A: 81 C4 04 02 00 00  add         esp,204h
  10008D20: C2 08 00           ret         8
  10008D23: 8B BC 24 10 02 00  mov         edi,dword ptr [esp+00000210h]
            00
  10008D2A: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10008D2E: 8B 47 20           mov         eax,dword ptr [edi+20h]
  10008D31: 50                 push        eax
  10008D32: 51                 push        ecx
  10008D33: E8 98 1B 00 00     call        1000A8D0
  10008D38: 8D 54 24 08        lea         edx,[esp+8]
  10008D3C: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10008D40: 52                 push        edx
  10008D41: 50                 push        eax
  10008D42: E8 19 11 00 00     call        10009E60
  10008D47: 85 C0              test        eax,eax
  10008D49: 7C 45              jl          10008D90
  10008D4B: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10008D4F: 8D 46 08           lea         eax,[esi+8]
  10008D52: C7 06 1C 00 00 00  mov         dword ptr [esi],1Ch
  10008D58: 89 4E 04           mov         dword ptr [esi+4],ecx
  10008D5B: C7 46 10 00 00 00  mov         dword ptr [esi+10h],0
            00
  10008D62: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  10008D69: C7 46 18 00 00 00  mov         dword ptr [esi+18h],0
            00
  10008D70: C7 00 54 01 00 00  mov         dword ptr [eax],154h
  10008D76: C7 46 0C 96 00 00  mov         dword ptr [esi+0Ch],96h
            00
  10008D7D: 8B 57 24           mov         edx,dword ptr [edi+24h]
  10008D80: 50                 push        eax
  10008D81: 6A 00              push        0
  10008D83: 68 A0 8D 00 10     push        10008DA0h
  10008D88: 52                 push        edx
  10008D89: E8 D2 1B 00 00     call        1000A960
  10008D8E: 33 C0              xor         eax,eax
  10008D90: 5F                 pop         edi
  10008D91: 5E                 pop         esi
  10008D92: 81 C4 04 02 00 00  add         esp,204h
  10008D98: C2 08 00           ret         8
  10008D9B: 90                 nop
  10008D9C: 90                 nop
  10008D9D: 90                 nop
  10008D9E: 90                 nop
  10008D9F: 90                 nop
  10008DA0: 53                 push        ebx
  10008DA1: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10008DA5: 56                 push        esi
  10008DA6: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10008DAA: 57                 push        edi
  10008DAB: 8B 7C 24 1C        mov         edi,dword ptr [esp+1Ch]
  10008DAF: 81 FB 10 01 00 00  cmp         ebx,110h
  10008DB5: 75 1C              jne         10008DD3
  10008DB7: 57                 push        edi
  10008DB8: 6A 08              push        8
  10008DBA: 56                 push        esi
  10008DBB: FF 15 F4 C0 00 10  call        dword ptr ds:[1000C0F4h]    ; USER32.dll!SetWindowLongA
  10008DC1: 85 FF              test        edi,edi
  10008DC3: 75 0B              jne         10008DD0
  10008DC5: 5F                 pop         edi
  10008DC6: 5E                 pop         esi
  10008DC7: B8 01 00 00 00     mov         eax,1
  10008DCC: 5B                 pop         ebx
  10008DCD: C2 10 00           ret         10h
  10008DD0: 89 77 18           mov         dword ptr [edi+18h],esi
  10008DD3: 6A 08              push        8
  10008DD5: 56                 push        esi
  10008DD6: FF 15 F0 C0 00 10  call        dword ptr ds:[1000C0F0h]    ; USER32.dll!GetWindowLongA
  10008DDC: 85 C0              test        eax,eax
  10008DDE: 75 0B              jne         10008DEB
  10008DE0: 5F                 pop         edi
  10008DE1: 5E                 pop         esi
  10008DE2: B8 01 00 00 00     mov         eax,1
  10008DE7: 5B                 pop         ebx
  10008DE8: C2 10 00           ret         10h
  10008DEB: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10008DEF: 8B 10              mov         edx,dword ptr [eax]
  10008DF1: 57                 push        edi
  10008DF2: 51                 push        ecx
  10008DF3: 53                 push        ebx
  10008DF4: 56                 push        esi
  10008DF5: 8B C8              mov         ecx,eax
  10008DF7: FF 52 4C           call        dword ptr [edx+4Ch]
  10008DFA: 5F                 pop         edi
  10008DFB: 5E                 pop         esi
  10008DFC: 5B                 pop         ebx
  10008DFD: C2 10 00           ret         10h
  10008E00: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008E04: 83 F8 01           cmp         eax,1
  10008E07: 75 2B              jne         10008E34
  10008E09: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10008E0D: 85 C0              test        eax,eax
  10008E0F: 74 1B              je          10008E2C
  10008E11: 83 38 00           cmp         dword ptr [eax],0
  10008E14: 74 16              je          10008E2C
  10008E16: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10008E1A: 8B 11              mov         edx,dword ptr [ecx]
  10008E1C: C7 41 28 01 00 00  mov         dword ptr [ecx+28h],1
            00
  10008E23: 8B 00              mov         eax,dword ptr [eax]
  10008E25: 50                 push        eax
  10008E26: FF 52 38           call        dword ptr [edx+38h]
  10008E29: C2 0C 00           ret         0Ch
  10008E2C: B8 03 40 00 80     mov         eax,80004003h
  10008E31: C2 0C 00           ret         0Ch
  10008E34: 85 C0              test        eax,eax
  10008E36: 75 0F              jne         10008E47
  10008E38: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10008E3C: 8B 11              mov         edx,dword ptr [ecx]
  10008E3E: 89 41 28           mov         dword ptr [ecx+28h],eax
  10008E41: FF 52 3C           call        dword ptr [edx+3Ch]
  10008E44: C2 0C 00           ret         0Ch
  10008E47: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008E4C: C2 0C 00           ret         0Ch
  10008E4F: 90                 nop
  10008E50: 56                 push        esi
  10008E51: 57                 push        edi
  10008E52: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  10008E56: 85 FF              test        edi,edi
  10008E58: 75 0A              jne         10008E64
  10008E5A: 5F                 pop         edi
  10008E5B: B8 03 40 00 80     mov         eax,80004003h
  10008E60: 5E                 pop         esi
  10008E61: C2 10 00           ret         10h
  10008E64: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  10008E68: 8B 46 28           mov         eax,dword ptr [esi+28h]
  10008E6B: 85 C0              test        eax,eax
  10008E6D: 75 0A              jne         10008E79
  10008E6F: 5F                 pop         edi
  10008E70: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008E75: 5E                 pop         esi
  10008E76: C2 10 00           ret         10h
  10008E79: 8B 46 14           mov         eax,dword ptr [esi+14h]
  10008E7C: 85 C0              test        eax,eax
  10008E7E: 74 0A              je          10008E8A
  10008E80: 5F                 pop         edi
  10008E81: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008E86: 5E                 pop         esi
  10008E87: C2 10 00           ret         10h
  10008E8A: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10008E8E: 8B 15 30 31 01 10  mov         edx,dword ptr ds:[10013130h]
  10008E94: 33 C9              xor         ecx,ecx
  10008E96: 56                 push        esi
  10008E97: 66 8B 4E 24        mov         cx,word ptr [esi+24h]
  10008E9B: 68 A0 8D 00 10     push        10008DA0h
  10008EA0: 50                 push        eax
  10008EA1: 51                 push        ecx
  10008EA2: 52                 push        edx
  10008EA3: FF 15 F8 C0 00 10  call        dword ptr ds:[1000C0F8h]    ; USER32.dll!CreateDialogParamA
  10008EA9: 85 C0              test        eax,eax
  10008EAB: 89 46 14           mov         dword ptr [esi+14h],eax
  10008EAE: 75 0A              jne         10008EBA
  10008EB0: 5F                 pop         edi
  10008EB1: B8 0E 00 07 80     mov         eax,8007000Eh
  10008EB6: 5E                 pop         esi
  10008EB7: C2 10 00           ret         10h
  10008EBA: 8B 06              mov         eax,dword ptr [esi]
  10008EBC: 8B CE              mov         ecx,esi
  10008EBE: FF 50 40           call        dword ptr [eax+40h]
  10008EC1: 8B 0E              mov         ecx,dword ptr [esi]
  10008EC3: 57                 push        edi
  10008EC4: 56                 push        esi
  10008EC5: FF 51 24           call        dword ptr [ecx+24h]
  10008EC8: 8B 16              mov         edx,dword ptr [esi]
  10008ECA: 6A 01              push        1
  10008ECC: 56                 push        esi
  10008ECD: FF 52 20           call        dword ptr [edx+20h]
  10008ED0: 5F                 pop         edi
  10008ED1: 5E                 pop         esi
  10008ED2: C2 10 00           ret         10h
  10008ED5: 90                 nop
  10008ED6: 90                 nop
  10008ED7: 90                 nop
  10008ED8: 90                 nop
  10008ED9: 90                 nop
  10008EDA: 90                 nop
  10008EDB: 90                 nop
  10008EDC: 90                 nop
  10008EDD: 90                 nop
  10008EDE: 90                 nop
  10008EDF: 90                 nop
  10008EE0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008EE4: 56                 push        esi
  10008EE5: 85 C0              test        eax,eax
  10008EE7: 75 09              jne         10008EF2
  10008EE9: B8 03 40 00 80     mov         eax,80004003h
  10008EEE: 5E                 pop         esi
  10008EEF: C2 08 00           ret         8
  10008EF2: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10008EF6: 8B 71 14           mov         esi,dword ptr [ecx+14h]
  10008EF9: 85 F6              test        esi,esi
  10008EFB: 75 09              jne         10008F06
  10008EFD: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008F02: 5E                 pop         esi
  10008F03: C2 08 00           ret         8
  10008F06: 8B 48 04           mov         ecx,dword ptr [eax+4]
  10008F09: 8B 10              mov         edx,dword ptr [eax]
  10008F0B: 57                 push        edi
  10008F0C: 8B 78 0C           mov         edi,dword ptr [eax+0Ch]
  10008F0F: 8B 40 08           mov         eax,dword ptr [eax+8]
  10008F12: 2B F9              sub         edi,ecx
  10008F14: 6A 01              push        1
  10008F16: 2B C2              sub         eax,edx
  10008F18: 57                 push        edi
  10008F19: 50                 push        eax
  10008F1A: 51                 push        ecx
  10008F1B: 52                 push        edx
  10008F1C: 56                 push        esi
  10008F1D: FF 15 FC C0 00 10  call        dword ptr ds:[1000C0FCh]    ; USER32.dll!MoveWindow
  10008F23: 5F                 pop         edi
  10008F24: 33 C0              xor         eax,eax
  10008F26: 5E                 pop         esi
  10008F27: C2 08 00           ret         8
  10008F2A: 90                 nop
  10008F2B: 90                 nop
  10008F2C: 90                 nop
  10008F2D: 90                 nop
  10008F2E: 90                 nop
  10008F2F: 90                 nop
  10008F30: 56                 push        esi
  10008F31: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10008F35: 8B 4E 14           mov         ecx,dword ptr [esi+14h]
  10008F38: 85 C9              test        ecx,ecx
  10008F3A: 75 09              jne         10008F45
  10008F3C: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008F41: 5E                 pop         esi
  10008F42: C2 08 00           ret         8
  10008F45: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  10008F49: 83 F8 05           cmp         eax,5
  10008F4C: 74 12              je          10008F60
  10008F4E: 83 F8 01           cmp         eax,1
  10008F51: 74 0D              je          10008F60
  10008F53: 85 C0              test        eax,eax
  10008F55: 74 09              je          10008F60
  10008F57: B8 57 00 07 80     mov         eax,80070057h
  10008F5C: 5E                 pop         esi
  10008F5D: C2 08 00           ret         8
  10008F60: 50                 push        eax
  10008F61: 51                 push        ecx
  10008F62: FF 15 04 C1 00 10  call        dword ptr ds:[1000C104h]    ; USER32.dll!ShowWindow
  10008F68: 8B 46 14           mov         eax,dword ptr [esi+14h]
  10008F6B: 6A 01              push        1
  10008F6D: 6A 00              push        0
  10008F6F: 50                 push        eax
  10008F70: FF 15 00 C1 00 10  call        dword ptr ds:[1000C100h]    ; USER32.dll!InvalidateRect
  10008F76: 33 C0              xor         eax,eax
  10008F78: 5E                 pop         esi
  10008F79: C2 08 00           ret         8
  10008F7C: 90                 nop
  10008F7D: 90                 nop
  10008F7E: 90                 nop
  10008F7F: 90                 nop
  10008F80: 56                 push        esi
  10008F81: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10008F85: 8B 46 14           mov         eax,dword ptr [esi+14h]
  10008F88: 85 C0              test        eax,eax
  10008F8A: 75 09              jne         10008F95
  10008F8C: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008F91: 5E                 pop         esi
  10008F92: C2 04 00           ret         4
  10008F95: 57                 push        edi
  10008F96: 6A EC              push        0FFFFFFECh
  10008F98: 50                 push        eax
  10008F99: FF 15 F0 C0 00 10  call        dword ptr ds:[1000C0F0h]    ; USER32.dll!GetWindowLongA
  10008F9F: 8B 7E 14           mov         edi,dword ptr [esi+14h]
  10008FA2: 25 FF FF FE FF     and         eax,0FFFEFFFFh
  10008FA7: 50                 push        eax
  10008FA8: 6A EC              push        0FFFFFFECh
  10008FAA: 57                 push        edi
  10008FAB: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  10008FB2: FF 15 F4 C0 00 10  call        dword ptr ds:[1000C0F4h]    ; USER32.dll!SetWindowLongA
  10008FB8: 8B 06              mov         eax,dword ptr [esi]
  10008FBA: 8B CE              mov         ecx,esi
  10008FBC: 89 7E 14           mov         dword ptr [esi+14h],edi
  10008FBF: FF 50 44           call        dword ptr [eax+44h]
  10008FC2: 8B 4E 14           mov         ecx,dword ptr [esi+14h]
  10008FC5: 51                 push        ecx
  10008FC6: FF 15 08 C1 00 10  call        dword ptr ds:[1000C108h]    ; USER32.dll!DestroyWindow
  10008FCC: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  10008FD3: 5F                 pop         edi
  10008FD4: 33 C0              xor         eax,eax
  10008FD6: 5E                 pop         esi
  10008FD7: C2 04 00           ret         4
  10008FDA: 90                 nop
  10008FDB: 90                 nop
  10008FDC: 90                 nop
  10008FDD: 90                 nop
  10008FDE: 90                 nop
  10008FDF: 90                 nop
  10008FE0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10008FE4: 56                 push        esi
  10008FE5: 85 C0              test        eax,eax
  10008FE7: 74 23              je          1000900C
  10008FE9: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10008FED: 8B 51 10           mov         edx,dword ptr [ecx+10h]
  10008FF0: 85 D2              test        edx,edx
  10008FF2: 74 09              je          10008FFD
  10008FF4: B8 FF FF 00 80     mov         eax,8000FFFFh
  10008FF9: 5E                 pop         esi
  10008FFA: C2 08 00           ret         8
  10008FFD: 89 41 10           mov         dword ptr [ecx+10h],eax
  10009000: 8B 08              mov         ecx,dword ptr [eax]
  10009002: 50                 push        eax
  10009003: FF 51 04           call        dword ptr [ecx+4]
  10009006: 33 C0              xor         eax,eax
  10009008: 5E                 pop         esi
  10009009: C2 08 00           ret         8
  1000900C: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10009010: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10009013: 85 C0              test        eax,eax
  10009015: 75 09              jne         10009020
  10009017: B8 FF FF 00 80     mov         eax,8000FFFFh
  1000901C: 5E                 pop         esi
  1000901D: C2 08 00           ret         8
  10009020: 8B 10              mov         edx,dword ptr [eax]
  10009022: 50                 push        eax
  10009023: FF 52 08           call        dword ptr [edx+8]
  10009026: C7 46 10 00 00 00  mov         dword ptr [esi+10h],0
            00
  1000902D: 33 C0              xor         eax,eax
  1000902F: 5E                 pop         esi
  10009030: C2 08 00           ret         8
  10009033: 90                 nop
  10009034: 90                 nop
  10009035: 90                 nop
  10009036: 90                 nop
  10009037: 90                 nop
  10009038: 90                 nop
  10009039: 90                 nop
  1000903A: 90                 nop
  1000903B: 90                 nop
  1000903C: 90                 nop
  1000903D: 90                 nop
  1000903E: 90                 nop
  1000903F: 90                 nop
  10009040: 56                 push        esi
  10009041: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10009045: 8B 46 28           mov         eax,dword ptr [esi+28h]
  10009048: 85 C0              test        eax,eax
  1000904A: 75 09              jne         10009055
  1000904C: B8 FF FF 00 80     mov         eax,8000FFFFh
  10009051: 5E                 pop         esi
  10009052: C2 04 00           ret         4
  10009055: 8B 46 10           mov         eax,dword ptr [esi+10h]
  10009058: 85 C0              test        eax,eax
  1000905A: 75 09              jne         10009065
  1000905C: B8 FF FF 00 80     mov         eax,8000FFFFh
  10009061: 5E                 pop         esi
  10009062: C2 04 00           ret         4
  10009065: 8B 46 1C           mov         eax,dword ptr [esi+1Ch]
  10009068: 85 C0              test        eax,eax
  1000906A: 75 06              jne         10009072
  1000906C: 33 C0              xor         eax,eax
  1000906E: 5E                 pop         esi
  1000906F: C2 04 00           ret         4
  10009072: 8B 06              mov         eax,dword ptr [esi]
  10009074: 8B CE              mov         ecx,esi
  10009076: FF 50 48           call        dword ptr [eax+48h]
  10009079: 85 C0              test        eax,eax
  1000907B: 7C 07              jl          10009084
  1000907D: C7 46 1C 00 00 00  mov         dword ptr [esi+1Ch],0
            00
  10009084: 5E                 pop         esi
  10009085: C2 04 00           ret         4
  10009088: 90                 nop
  10009089: 90                 nop
  1000908A: 90                 nop
  1000908B: 90                 nop
  1000908C: 90                 nop
  1000908D: 90                 nop
  1000908E: 90                 nop
  1000908F: 90                 nop
  10009090: 56                 push        esi
  10009091: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10009095: 6A 08              push        8
  10009097: 56                 push        esi
  10009098: FF 15 F0 C0 00 10  call        dword ptr ds:[1000C0F0h]    ; USER32.dll!GetWindowLongA
  1000909E: 8B 48 14           mov         ecx,dword ptr [eax+14h]
  100090A1: 85 C9              test        ecx,ecx
  100090A3: 75 06              jne         100090AB
  100090A5: 33 C0              xor         eax,eax
  100090A7: 5E                 pop         esi
  100090A8: C2 10 00           ret         10h
  100090AB: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100090AF: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  100090B3: 83 F8 7C           cmp         eax,7Ch
  100090B6: 75 1B              jne         100090D3
  100090B8: 83 F9 EC           cmp         ecx,0FFFFFFECh
  100090BB: 75 16              jne         100090D3
  100090BD: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  100090C1: 5E                 pop         esi
  100090C2: 8B 48 04           mov         ecx,dword ptr [eax+4]
  100090C5: 81 C9 00 00 01 00  or          ecx,10000h
  100090CB: 89 48 04           mov         dword ptr [eax+4],ecx
  100090CE: 33 C0              xor         eax,eax
  100090D0: C2 10 00           ret         10h
  100090D3: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  100090D7: 52                 push        edx
  100090D8: 51                 push        ecx
  100090D9: 50                 push        eax
  100090DA: 56                 push        esi
  100090DB: FF 15 0C C1 00 10  call        dword ptr ds:[1000C10Ch]    ; USER32.dll!DefWindowProcA
  100090E1: 5E                 pop         esi
  100090E2: C2 10 00           ret         10h
  100090E5: 90                 nop
  100090E6: 90                 nop
  100090E7: 90                 nop
  100090E8: 90                 nop
  100090E9: 90                 nop
  100090EA: 90                 nop
  100090EB: 90                 nop
  100090EC: 90                 nop
  100090ED: 90                 nop
  100090EE: 90                 nop
  100090EF: 90                 nop
  100090F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100090F4: 56                 push        esi
  100090F5: 6A 00              push        0
  100090F7: 6A 00              push        0
  100090F9: 50                 push        eax
  100090FA: 8B F1              mov         esi,ecx
  100090FC: 6A 00              push        0
  100090FE: FF 15 44 C0 00 10  call        dword ptr ds:[1000C044h]    ; KERNEL32.dll!CreateEventA
  10009104: 89 06              mov         dword ptr [esi],eax
  10009106: 8B C6              mov         eax,esi
  10009108: 5E                 pop         esi
  10009109: C2 04 00           ret         4
  1000910C: 90                 nop
  1000910D: 90                 nop
  1000910E: 90                 nop
  1000910F: 90                 nop
  10009110: 8B 01              mov         eax,dword ptr [ecx]
  10009112: 85 C0              test        eax,eax
  10009114: 74 07              je          1000911D
  10009116: 50                 push        eax
  10009117: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  1000911D: C3                 ret
  1000911E: 90                 nop
  1000911F: 90                 nop
  10009120: 83 EC 20           sub         esp,20h
  10009123: 53                 push        ebx
  10009124: 55                 push        ebp
  10009125: 56                 push        esi
  10009126: 57                 push        edi
  10009127: 8B 7C 24 34        mov         edi,dword ptr [esp+34h]
  1000912B: 8B D9              mov         ebx,ecx
  1000912D: 83 FF FF           cmp         edi,0FFFFFFFFh
  10009130: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  10009138: 8B F7              mov         esi,edi
  1000913A: 74 0A              je          10009146
  1000913C: FF 15 4C C1 00 10  call        dword ptr ds:[1000C14Ch]    ; WINMM.dll!timeGetTime
  10009142: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10009146: 8B 2D 14 C1 00 10  mov         ebp,dword ptr ds:[1000C114h]    ; USER32.dll!MsgWaitForMultipleObjects
  1000914C: 6A 40              push        40h
  1000914E: 56                 push        esi
  1000914F: 6A 00              push        0
  10009151: 53                 push        ebx
  10009152: 6A 01              push        1
  10009154: FF D5              call        ebp
  10009156: 83 F8 01           cmp         eax,1
  10009159: 75 30              jne         1000918B
  1000915B: 6A 00              push        0
  1000915D: 6A 00              push        0
  1000915F: 6A 00              push        0
  10009161: 8D 44 24 20        lea         eax,[esp+20h]
  10009165: 6A 00              push        0
  10009167: 50                 push        eax
  10009168: FF 15 3C C1 00 10  call        dword ptr ds:[1000C13Ch]    ; USER32.dll!PeekMessageA
  1000916E: 83 FE FF           cmp         esi,0FFFFFFFFh
  10009171: 74 D9              je          1000914C
  10009173: FF 15 4C C1 00 10  call        dword ptr ds:[1000C14Ch]    ; WINMM.dll!timeGetTime
  10009179: 2B 44 24 10        sub         eax,dword ptr [esp+10h]
  1000917D: 3B C7              cmp         eax,edi
  1000917F: 72 04              jb          10009185
  10009181: 33 F6              xor         esi,esi
  10009183: EB C7              jmp         1000914C
  10009185: 8B F7              mov         esi,edi
  10009187: 2B F0              sub         esi,eax
  10009189: EB C1              jmp         1000914C
  1000918B: 33 C9              xor         ecx,ecx
  1000918D: 5F                 pop         edi
  1000918E: 85 C0              test        eax,eax
  10009190: 0F 94 C1           sete        cl
  10009193: 5E                 pop         esi
  10009194: 5D                 pop         ebp
  10009195: 8B C1              mov         eax,ecx
  10009197: 5B                 pop         ebx
  10009198: 83 C4 20           add         esp,20h
  1000919B: C2 04 00           ret         4
  1000919E: 90                 nop
  1000919F: 90                 nop
  100091A0: 56                 push        esi
  100091A1: 8B F1              mov         esi,ecx
  100091A3: 57                 push        edi
  100091A4: 6A 01              push        1
  100091A6: 8D 4E 04           lea         ecx,[esi+4]
  100091A9: E8 42 FF FF FF     call        100090F0
  100091AE: 6A 00              push        0
  100091B0: 8D 4E 08           lea         ecx,[esi+8]
  100091B3: E8 38 FF FF FF     call        100090F0
  100091B8: 8B 3D 38 C0 00 10  mov         edi,dword ptr ds:[1000C038h]    ; KERNEL32.dll!InitializeCriticalSection
  100091BE: 8D 46 18           lea         eax,[esi+18h]
  100091C1: 50                 push        eax
  100091C2: FF D7              call        edi
  100091C4: 8D 4E 30           lea         ecx,[esi+30h]
  100091C7: 51                 push        ecx
  100091C8: FF D7              call        edi
  100091CA: C7 46 14 00 00 00  mov         dword ptr [esi+14h],0
            00
  100091D1: 8B C6              mov         eax,esi
  100091D3: 5F                 pop         edi
  100091D4: 5E                 pop         esi
  100091D5: C3                 ret
  100091D6: 90                 nop
  100091D7: 90                 nop
  100091D8: 90                 nop
  100091D9: 90                 nop
  100091DA: 90                 nop
  100091DB: 90                 nop
  100091DC: 90                 nop
  100091DD: 90                 nop
  100091DE: 90                 nop
  100091DF: 90                 nop
  100091E0: 56                 push        esi
  100091E1: 8B F1              mov         esi,ecx
  100091E3: 57                 push        edi
  100091E4: 6A 00              push        0
  100091E6: 8D 46 14           lea         eax,[esi+14h]
  100091E9: 50                 push        eax
  100091EA: FF 15 90 C0 00 10  call        dword ptr ds:[1000C090h]    ; KERNEL32.dll!InterlockedExchange
  100091F0: 8B F8              mov         edi,eax
  100091F2: 85 FF              test        edi,edi
  100091F4: 74 10              je          10009206
  100091F6: 6A FF              push        0FFFFFFFFh
  100091F8: 57                 push        edi
  100091F9: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  100091FF: 57                 push        edi
  10009200: FF 15 40 C0 00 10  call        dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  10009206: 8B 3D 3C C0 00 10  mov         edi,dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  1000920C: 8D 4E 30           lea         ecx,[esi+30h]
  1000920F: 51                 push        ecx
  10009210: FF D7              call        edi
  10009212: 8D 56 18           lea         edx,[esi+18h]
  10009215: 52                 push        edx
  10009216: FF D7              call        edi
  10009218: 8D 4E 08           lea         ecx,[esi+8]
  1000921B: E8 F0 FE FF FF     call        10009110
  10009220: 8D 4E 04           lea         ecx,[esi+4]
  10009223: E8 E8 FE FF FF     call        10009110
  10009228: 5F                 pop         edi
  10009229: 5E                 pop         esi
  1000922A: C3                 ret
  1000922B: 90                 nop
  1000922C: 90                 nop
  1000922D: 90                 nop
  1000922E: 90                 nop
  1000922F: 90                 nop
  10009230: 56                 push        esi
  10009231: 57                 push        edi
  10009232: E8 69 01 00 00     call        100093A0
  10009237: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000923B: 8B F0              mov         esi,eax
  1000923D: 8B 01              mov         eax,dword ptr [ecx]
  1000923F: FF 10              call        dword ptr [eax]
  10009241: 85 F6              test        esi,esi
  10009243: 8B F8              mov         edi,eax
  10009245: 7C 06              jl          1000924D
  10009247: FF 15 60 C1 00 10  call        dword ptr ds:[1000C160h]    ; ole32.dll!CoUninitialize
  1000924D: 8B C7              mov         eax,edi
  1000924F: 5F                 pop         edi
  10009250: 5E                 pop         esi
  10009251: C2 04 00           ret         4
  10009254: 90                 nop
  10009255: 90                 nop
  10009256: 90                 nop
  10009257: 90                 nop
  10009258: 90                 nop
  10009259: 90                 nop
  1000925A: 90                 nop
  1000925B: 90                 nop
  1000925C: 90                 nop
  1000925D: 90                 nop
  1000925E: 90                 nop
  1000925F: 90                 nop
  10009260: 51                 push        ecx
  10009261: 56                 push        esi
  10009262: 8B F1              mov         esi,ecx
  10009264: 57                 push        edi
  10009265: 8D 7E 18           lea         edi,[esi+18h]
  10009268: 57                 push        edi
  10009269: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000926F: 8B 46 14           mov         eax,dword ptr [esi+14h]
  10009272: 85 C0              test        eax,eax
  10009274: 74 0D              je          10009283
  10009276: 57                 push        edi
  10009277: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000927D: 5F                 pop         edi
  1000927E: 33 C0              xor         eax,eax
  10009280: 5E                 pop         esi
  10009281: 59                 pop         ecx
  10009282: C3                 ret
  10009283: 8D 44 24 08        lea         eax,[esp+8]
  10009287: 50                 push        eax
  10009288: 6A 00              push        0
  1000928A: 56                 push        esi
  1000928B: 68 30 92 00 10     push        10009230h
  10009290: 6A 00              push        0
  10009292: 6A 00              push        0
  10009294: FF 15 94 C0 00 10  call        dword ptr ds:[1000C094h]    ; KERNEL32.dll!CreateThread
  1000929A: 85 C0              test        eax,eax
  1000929C: 89 46 14           mov         dword ptr [esi+14h],eax
  1000929F: 57                 push        edi
  100092A0: 75 0C              jne         100092AE
  100092A2: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100092A8: 5F                 pop         edi
  100092A9: 33 C0              xor         eax,eax
  100092AB: 5E                 pop         esi
  100092AC: 59                 pop         ecx
  100092AD: C3                 ret
  100092AE: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100092B4: 5F                 pop         edi
  100092B5: B8 01 00 00 00     mov         eax,1
  100092BA: 5E                 pop         esi
  100092BB: 59                 pop         ecx
  100092BC: C3                 ret
  100092BD: 90                 nop
  100092BE: 90                 nop
  100092BF: 90                 nop
  100092C0: 56                 push        esi
  100092C1: 8B F1              mov         esi,ecx
  100092C3: 57                 push        edi
  100092C4: 8D 7E 18           lea         edi,[esi+18h]
  100092C7: 57                 push        edi
  100092C8: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  100092CE: 8B 46 14           mov         eax,dword ptr [esi+14h]
  100092D1: 85 C0              test        eax,eax
  100092D3: 75 11              jne         100092E6
  100092D5: 57                 push        edi
  100092D6: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  100092DC: 5F                 pop         edi
  100092DD: B8 05 40 00 80     mov         eax,80004005h
  100092E2: 5E                 pop         esi
  100092E3: C2 04 00           ret         4
  100092E6: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  100092E9: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  100092ED: 51                 push        ecx
  100092EE: 89 46 0C           mov         dword ptr [esi+0Ch],eax
  100092F1: FF 15 58 C0 00 10  call        dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  100092F7: 8B 56 08           mov         edx,dword ptr [esi+8]
  100092FA: 6A FF              push        0FFFFFFFFh
  100092FC: 52                 push        edx
  100092FD: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  10009303: 8B 76 10           mov         esi,dword ptr [esi+10h]
  10009306: 57                 push        edi
  10009307: FF 15 28 C0 00 10  call        dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000930D: 8B C6              mov         eax,esi
  1000930F: 5F                 pop         edi
  10009310: 5E                 pop         esi
  10009311: C2 04 00           ret         4
  10009314: 90                 nop
  10009315: 90                 nop
  10009316: 90                 nop
  10009317: 90                 nop
  10009318: 90                 nop
  10009319: 90                 nop
  1000931A: 90                 nop
  1000931B: 90                 nop
  1000931C: 90                 nop
  1000931D: 90                 nop
  1000931E: 90                 nop
  1000931F: 90                 nop
  10009320: 56                 push        esi
  10009321: 8B F1              mov         esi,ecx
  10009323: 6A FF              push        0FFFFFFFFh
  10009325: 8B 46 04           mov         eax,dword ptr [esi+4]
  10009328: 50                 push        eax
  10009329: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  1000932F: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  10009332: 5E                 pop         esi
  10009333: C3                 ret
  10009334: 90                 nop
  10009335: 90                 nop
  10009336: 90                 nop
  10009337: 90                 nop
  10009338: 90                 nop
  10009339: 90                 nop
  1000933A: 90                 nop
  1000933B: 90                 nop
  1000933C: 90                 nop
  1000933D: 90                 nop
  1000933E: 90                 nop
  1000933F: 90                 nop
  10009340: 56                 push        esi
  10009341: 8B F1              mov         esi,ecx
  10009343: 6A 00              push        0
  10009345: 8B 46 04           mov         eax,dword ptr [esi+4]
  10009348: 50                 push        eax
  10009349: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  1000934F: 85 C0              test        eax,eax
  10009351: 74 06              je          10009359
  10009353: 33 C0              xor         eax,eax
  10009355: 5E                 pop         esi
  10009356: C2 04 00           ret         4
  10009359: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000935D: 85 C0              test        eax,eax
  1000935F: 74 05              je          10009366
  10009361: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  10009364: 89 08              mov         dword ptr [eax],ecx
  10009366: B8 01 00 00 00     mov         eax,1
  1000936B: 5E                 pop         esi
  1000936C: C2 04 00           ret         4
  1000936F: 90                 nop
  10009370: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10009374: 56                 push        esi
  10009375: 8B F1              mov         esi,ecx
  10009377: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000937A: 89 46 10           mov         dword ptr [esi+10h],eax
  1000937D: 51                 push        ecx
  1000937E: FF 15 70 C0 00 10  call        dword ptr ds:[1000C070h]    ; KERNEL32.dll!ResetEvent
  10009384: 8B 56 08           mov         edx,dword ptr [esi+8]
  10009387: 52                 push        edx
  10009388: FF 15 58 C0 00 10  call        dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  1000938E: 5E                 pop         esi
  1000938F: C2 04 00           ret         4
  10009392: 90                 nop
  10009393: 90                 nop
  10009394: 90                 nop
  10009395: 90                 nop
  10009396: 90                 nop
  10009397: 90                 nop
  10009398: 90                 nop
  10009399: 90                 nop
  1000939A: 90                 nop
  1000939B: 90                 nop
  1000939C: 90                 nop
  1000939D: 90                 nop
  1000939E: 90                 nop
  1000939F: 90                 nop
  100093A0: 56                 push        esi
  100093A1: 68 C0 30 01 10     push        100130C0h    ; "ole32.dll"
  100093A6: BE 05 40 00 80     mov         esi,80004005h
  100093AB: FF 15 9C C0 00 10  call        dword ptr ds:[1000C09Ch]    ; KERNEL32.dll!GetModuleHandleA
  100093B1: 85 C0              test        eax,eax
  100093B3: 74 18              je          100093CD
  100093B5: 68 B0 30 01 10     push        100130B0h    ; "CoInitializeEx"
  100093BA: 50                 push        eax
  100093BB: FF 15 98 C0 00 10  call        dword ptr ds:[1000C098h]    ; KERNEL32.dll!GetProcAddress
  100093C1: 85 C0              test        eax,eax
  100093C3: 74 08              je          100093CD
  100093C5: 6A 04              push        4
  100093C7: 6A 00              push        0
  100093C9: FF D0              call        eax
  100093CB: 5E                 pop         esi
  100093CC: C3                 ret
  100093CD: 8B C6              mov         eax,esi
  100093CF: 5E                 pop         esi
  100093D0: C3                 ret
  100093D1: 90                 nop
  100093D2: 90                 nop
  100093D3: 90                 nop
  100093D4: 90                 nop
  100093D5: 90                 nop
  100093D6: 90                 nop
  100093D7: 90                 nop
  100093D8: 90                 nop
  100093D9: 90                 nop
  100093DA: 90                 nop
  100093DB: 90                 nop
  100093DC: 90                 nop
  100093DD: 90                 nop
  100093DE: 90                 nop
  100093DF: 90                 nop
  100093E0: 6A FF              push        0FFFFFFFFh
  100093E2: 68 46 BE 00 10     push        1000BE46h
  100093E7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  100093ED: 50                 push        eax
  100093EE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  100093F5: 83 EC 08           sub         esp,8
  100093F8: 53                 push        ebx
  100093F9: 56                 push        esi
  100093FA: 8B F1              mov         esi,ecx
  100093FC: 57                 push        edi
  100093FD: 89 74 24 10        mov         dword ptr [esp+10h],esi
  10009401: 8B 46 08           mov         eax,dword ptr [esi+8]
  10009404: 8B 1D 40 C0 00 10  mov         ebx,dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  1000940A: 85 C0              test        eax,eax
  1000940C: C7 44 24 1C 01 00  mov         dword ptr [esp+1Ch],1
            00 00
  10009414: 74 0F              je          10009425
  10009416: 6A FF              push        0FFFFFFFFh
  10009418: 50                 push        eax
  10009419: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  1000941F: 8B 46 08           mov         eax,dword ptr [esi+8]
  10009422: 50                 push        eax
  10009423: FF D3              call        ebx
  10009425: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  10009428: 8D 7E 0C           lea         edi,[esi+0Ch]
  1000942B: 85 C0              test        eax,eax
  1000942D: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  10009431: 74 1D              je          10009450
  10009433: 8D 4C 24 0C        lea         ecx,[esp+0Ch]
  10009437: 51                 push        ecx
  10009438: 8B CF              mov         ecx,edi
  1000943A: E8 91 0E 00 00     call        1000A2D0
  1000943F: 50                 push        eax
  10009440: E8 AB 1F 00 00     call        1000B3F0
  10009445: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  10009449: 83 C4 04           add         esp,4
  1000944C: 85 C0              test        eax,eax
  1000944E: 75 E3              jne         10009433
  10009450: 8B CF              mov         ecx,edi
  10009452: E8 09 0E 00 00     call        1000A260
  10009457: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  1000945A: 85 C0              test        eax,eax
  1000945C: 74 03              je          10009461
  1000945E: 50                 push        eax
  1000945F: FF D3              call        ebx
  10009461: 83 C6 24           add         esi,24h
  10009464: 56                 push        esi
  10009465: FF 15 3C C0 00 10  call        dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  1000946B: 8B CF              mov         ecx,edi
  1000946D: C7 44 24 1C FF FF  mov         dword ptr [esp+1Ch],0FFFFFFFFh
            FF FF
  10009475: E8 86 0D 00 00     call        1000A200
  1000947A: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000947E: 5F                 pop         edi
  1000947F: 5E                 pop         esi
  10009480: 5B                 pop         ebx
  10009481: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  10009488: 83 C4 14           add         esp,14h
  1000948B: C3                 ret
  1000948C: 90                 nop
  1000948D: 90                 nop
  1000948E: 90                 nop
  1000948F: 90                 nop
  10009490: 56                 push        esi
  10009491: 6A 00              push        0
  10009493: 68 FF FF FF 7F     push        7FFFFFFFh
  10009498: 6A 00              push        0
  1000949A: 8B F1              mov         esi,ecx
  1000949C: 6A 00              push        0
  1000949E: FF 15 64 C0 00 10  call        dword ptr ds:[1000C064h]    ; KERNEL32.dll!CreateSemaphoreA
  100094A4: 85 C0              test        eax,eax
  100094A6: 89 46 3C           mov         dword ptr [esi+3Ch],eax
  100094A9: 75 02              jne         100094AD
  100094AB: 5E                 pop         esi
  100094AC: C3                 ret
  100094AD: 8D 46 04           lea         eax,[esi+4]
  100094B0: 50                 push        eax
  100094B1: 6A 00              push        0
  100094B3: 56                 push        esi
  100094B4: 68 E0 94 00 10     push        100094E0h
  100094B9: 6A 00              push        0
  100094BB: 6A 00              push        0
  100094BD: FF 15 94 C0 00 10  call        dword ptr ds:[1000C094h]    ; KERNEL32.dll!CreateThread
  100094C3: 33 C9              xor         ecx,ecx
  100094C5: 89 46 08           mov         dword ptr [esi+8],eax
  100094C8: 85 C0              test        eax,eax
  100094CA: 0F 95 C1           setne       cl
  100094CD: 8B C1              mov         eax,ecx
  100094CF: 5E                 pop         esi
  100094D0: C3                 ret
  100094D1: 90                 nop
  100094D2: 90                 nop
  100094D3: 90                 nop
  100094D4: 90                 nop
  100094D5: 90                 nop
  100094D6: 90                 nop
  100094D7: 90                 nop
  100094D8: 90                 nop
  100094D9: 90                 nop
  100094DA: 90                 nop
  100094DB: 90                 nop
  100094DC: 90                 nop
  100094DD: 90                 nop
  100094DE: 90                 nop
  100094DF: 90                 nop
  100094E0: 83 EC 10           sub         esp,10h
  100094E3: 53                 push        ebx
  100094E4: 56                 push        esi
  100094E5: 33 DB              xor         ebx,ebx
  100094E7: 57                 push        edi
  100094E8: 53                 push        ebx
  100094E9: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  100094ED: 89 5C 24 14        mov         dword ptr [esp+14h],ebx
  100094F1: 89 5C 24 18        mov         dword ptr [esp+18h],ebx
  100094F5: 89 5C 24 1C        mov         dword ptr [esp+1Ch],ebx
  100094F9: FF 15 54 C1 00 10  call        dword ptr ds:[1000C154h]    ; ole32.dll!CoInitialize
  100094FF: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  10009503: 8B CE              mov         ecx,esi
  10009505: 8B 06              mov         eax,dword ptr [esi]
  10009507: FF 50 04           call        dword ptr [eax+4]
  1000950A: 8B 16              mov         edx,dword ptr [esi]
  1000950C: 8D 44 24 0C        lea         eax,[esp+0Ch]
  10009510: 50                 push        eax
  10009511: 8B CE              mov         ecx,esi
  10009513: FF 12              call        dword ptr [edx]
  10009515: 8B 16              mov         edx,dword ptr [esi]
  10009517: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000951B: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000951F: 50                 push        eax
  10009520: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  10009524: 51                 push        ecx
  10009525: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10009529: 50                 push        eax
  1000952A: 51                 push        ecx
  1000952B: 8B CE              mov         ecx,esi
  1000952D: FF 52 08           call        dword ptr [edx+8]
  10009530: 8B F8              mov         edi,eax
  10009532: 3B FB              cmp         edi,ebx
  10009534: 74 D4              je          1000950A
  10009536: FF 15 60 C1 00 10  call        dword ptr ds:[1000C160h]    ; ole32.dll!CoUninitialize
  1000953C: 8B C7              mov         eax,edi
  1000953E: 5F                 pop         edi
  1000953F: 5E                 pop         esi
  10009540: 5B                 pop         ebx
  10009541: 83 C4 10           add         esp,10h
  10009544: C2 04 00           ret         4
  10009547: 90                 nop
  10009548: 90                 nop
  10009549: 90                 nop
  1000954A: 90                 nop
  1000954B: 90                 nop
  1000954C: 90                 nop
  1000954D: 90                 nop
  1000954E: 90                 nop
  1000954F: 90                 nop
  10009550: 6A FF              push        0FFFFFFFFh
  10009552: 68 58 BE 00 10     push        1000BE58h
  10009557: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000955D: 50                 push        eax
  1000955E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  10009565: 51                 push        ecx
  10009566: 53                 push        ebx
  10009567: 55                 push        ebp
  10009568: 8B 2D 28 C0 00 10  mov         ebp,dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000956E: 56                 push        esi
  1000956F: 8B F1              mov         esi,ecx
  10009571: 57                 push        edi
  10009572: 8D 5E 24           lea         ebx,[esi+24h]
  10009575: 89 5C 24 10        mov         dword ptr [esp+10h],ebx
  10009579: 53                 push        ebx
  1000957A: FF 15 2C C0 00 10  call        dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  10009580: 8D 4E 0C           lea         ecx,[esi+0Ch]
  10009583: C7 44 24 1C 00 00  mov         dword ptr [esp+1Ch],0
            00 00
  1000958B: E8 C0 0D 00 00     call        1000A350
  10009590: 8B F8              mov         edi,eax
  10009592: 85 FF              test        edi,edi
  10009594: 75 18              jne         100095AE
  10009596: 8B 46 40           mov         eax,dword ptr [esi+40h]
  10009599: 53                 push        ebx
  1000959A: 40                 inc         eax
  1000959B: 89 46 40           mov         dword ptr [esi+40h],eax
  1000959E: FF D5              call        ebp
  100095A0: 8B 46 3C           mov         eax,dword ptr [esi+3Ch]
  100095A3: 6A FF              push        0FFFFFFFFh
  100095A5: 50                 push        eax
  100095A6: FF 15 60 C0 00 10  call        dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  100095AC: EB CB              jmp         10009579
  100095AE: 53                 push        ebx
  100095AF: C7 44 24 20 FF FF  mov         dword ptr [esp+20h],0FFFFFFFFh
            FF FF
  100095B7: FF D5              call        ebp
  100095B9: 8B 54 24 24        mov         edx,dword ptr [esp+24h]
  100095BD: 8B CF              mov         ecx,edi
  100095BF: 57                 push        edi
  100095C0: 8B 01              mov         eax,dword ptr [ecx]
  100095C2: 89 02              mov         dword ptr [edx],eax
  100095C4: 8B 41 04           mov         eax,dword ptr [ecx+4]
  100095C7: 89 42 04           mov         dword ptr [edx+4],eax
  100095CA: 8B 41 08           mov         eax,dword ptr [ecx+8]
  100095CD: 89 42 08           mov         dword ptr [edx+8],eax
  100095D0: 8B 49 0C           mov         ecx,dword ptr [ecx+0Ch]
  100095D3: 89 4A 0C           mov         dword ptr [edx+0Ch],ecx
  100095D6: E8 15 1E 00 00     call        1000B3F0
  100095DB: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  100095DF: 83 C4 04           add         esp,4
  100095E2: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  100095E9: 5F                 pop         edi
  100095EA: 5E                 pop         esi
  100095EB: 5D                 pop         ebp
  100095EC: 5B                 pop         ebx
  100095ED: 83 C4 10           add         esp,10h
  100095F0: C2 04 00           ret         4
  100095F3: 90                 nop
  100095F4: 90                 nop
  100095F5: 90                 nop
  100095F6: 90                 nop
  100095F7: 90                 nop
  100095F8: 90                 nop
  100095F9: 90                 nop
  100095FA: 90                 nop
  100095FB: 90                 nop
  100095FC: 90                 nop
  100095FD: 90                 nop
  100095FE: 90                 nop
  100095FF: 90                 nop
  10009600: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10009604: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10009608: 56                 push        esi
  10009609: 8B C1              mov         eax,ecx
  1000960B: 66 8B 32           mov         si,word ptr [edx]
  1000960E: 83 C2 02           add         edx,2
  10009611: 66 89 31           mov         word ptr [ecx],si
  10009614: 83 C1 02           add         ecx,2
  10009617: 66 85 F6           test        si,si
  1000961A: 74 11              je          1000962D
  1000961C: 66 8B 32           mov         si,word ptr [edx]
  1000961F: 83 C2 02           add         edx,2
  10009622: 66 89 31           mov         word ptr [ecx],si
  10009625: 83 C1 02           add         ecx,2
  10009628: 66 85 F6           test        si,si
  1000962B: 75 EF              jne         1000961C
  1000962D: 5E                 pop         esi
  1000962E: C2 08 00           ret         8
  10009631: 90                 nop
  10009632: 90                 nop
  10009633: 90                 nop
  10009634: 90                 nop
  10009635: 90                 nop
  10009636: 90                 nop
  10009637: 90                 nop
  10009638: 90                 nop
  10009639: 90                 nop
  1000963A: 90                 nop
  1000963B: 90                 nop
  1000963C: 90                 nop
  1000963D: 90                 nop
  1000963E: 90                 nop
  1000963F: 90                 nop
  10009640: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  10009644: 56                 push        esi
  10009645: 57                 push        edi
  10009646: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1000964A: 85 FF              test        edi,edi
  1000964C: 8B C2              mov         eax,edx
  1000964E: 74 2E              je          1000967E
  10009650: 4F                 dec         edi
  10009651: 74 26              je          10009679
  10009653: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10009657: 66 8B 0E           mov         cx,word ptr [esi]
  1000965A: 83 C6 02           add         esi,2
  1000965D: 66 89 0A           mov         word ptr [edx],cx
  10009660: 83 C2 02           add         edx,2
  10009663: 66 85 C9           test        cx,cx
  10009666: 74 0D              je          10009675
  10009668: 4F                 dec         edi
  10009669: 75 EC              jne         10009657
  1000966B: 5F                 pop         edi
  1000966C: 66 C7 02 00 00     mov         word ptr [edx],0
  10009671: 5E                 pop         esi
  10009672: C2 0C 00           ret         0Ch
  10009675: 85 FF              test        edi,edi
  10009677: 75 05              jne         1000967E
  10009679: 66 C7 02 00 00     mov         word ptr [edx],0
  1000967E: 5F                 pop         edi
  1000967F: 5E                 pop         esi
  10009680: C2 0C 00           ret         0Ch
  10009683: 90                 nop
  10009684: 90                 nop
  10009685: 90                 nop
  10009686: 90                 nop
  10009687: 90                 nop
  10009688: 90                 nop
  10009689: 90                 nop
  1000968A: 90                 nop
  1000968B: 90                 nop
  1000968C: 90                 nop
  1000968D: 90                 nop
  1000968E: 90                 nop
  1000968F: 90                 nop
  10009690: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  10009694: 56                 push        esi
  10009695: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  10009699: 66 8B 0A           mov         cx,word ptr [edx]
  1000969C: 66 8B 06           mov         ax,word ptr [esi]
  1000969F: 66 3B C1           cmp         ax,cx
  100096A2: 75 1B              jne         100096BF
  100096A4: 83 C6 02           add         esi,2
  100096A7: 66 85 C0           test        ax,ax
  100096AA: 74 24              je          100096D0
  100096AC: 83 C2 02           add         edx,2
  100096AF: 66 85 C9           test        cx,cx
  100096B2: 74 1C              je          100096D0
  100096B4: 66 8B 06           mov         ax,word ptr [esi]
  100096B7: 66 8B 0A           mov         cx,word ptr [edx]
  100096BA: 66 3B C1           cmp         ax,cx
  100096BD: 74 E5              je          100096A4
  100096BF: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  100096C5: 25 FF FF 00 00     and         eax,0FFFFh
  100096CA: 2B C1              sub         eax,ecx
  100096CC: 5E                 pop         esi
  100096CD: C2 08 00           ret         8
  100096D0: 33 C0              xor         eax,eax
  100096D2: 5E                 pop         esi
  100096D3: C2 08 00           ret         8
  100096D6: 90                 nop
  100096D7: 90                 nop
  100096D8: 90                 nop
  100096D9: 90                 nop
  100096DA: 90                 nop
  100096DB: 90                 nop
  100096DC: 90                 nop
  100096DD: 90                 nop
  100096DE: 90                 nop
  100096DF: 90                 nop
  100096E0: 53                 push        ebx
  100096E1: 8B 5C 24 08        mov         ebx,dword ptr [esp+8]
  100096E5: 56                 push        esi
  100096E6: 57                 push        edi
  100096E7: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  100096EB: 66 8B 13           mov         dx,word ptr [ebx]
  100096EE: 66 8B 37           mov         si,word ptr [edi]
  100096F1: 8B C2              mov         eax,edx
  100096F3: 8B CE              mov         ecx,esi
  100096F5: 66 3D 41 00        cmp         ax,41h
  100096F9: 72 09              jb          10009704
  100096FB: 66 3D 5A 00        cmp         ax,5Ah
  100096FF: 77 03              ja          10009704
  10009701: 83 C0 20           add         eax,20h
  10009704: 66 83 F9 41        cmp         cx,41h
  10009708: 72 09              jb          10009713
  1000970A: 66 83 F9 5A        cmp         cx,5Ah
  1000970E: 77 03              ja          10009713
  10009710: 83 C1 20           add         ecx,20h
  10009713: 66 3B C1           cmp         ax,cx
  10009716: 75 12              jne         1000972A
  10009718: 83 C3 02           add         ebx,2
  1000971B: 66 85 D2           test        dx,dx
  1000971E: 74 1D              je          1000973D
  10009720: 83 C7 02           add         edi,2
  10009723: 66 85 F6           test        si,si
  10009726: 74 15              je          1000973D
  10009728: EB C1              jmp         100096EB
  1000972A: 81 E1 FF FF 00 00  and         ecx,0FFFFh
  10009730: 25 FF FF 00 00     and         eax,0FFFFh
  10009735: 5F                 pop         edi
  10009736: 5E                 pop         esi
  10009737: 2B C1              sub         eax,ecx
  10009739: 5B                 pop         ebx
  1000973A: C2 08 00           ret         8
  1000973D: 5F                 pop         edi
  1000973E: 5E                 pop         esi
  1000973F: 33 C0              xor         eax,eax
  10009741: 5B                 pop         ebx
  10009742: C2 08 00           ret         8
  10009745: 90                 nop
  10009746: 90                 nop
  10009747: 90                 nop
  10009748: 90                 nop
  10009749: 90                 nop
  1000974A: 90                 nop
  1000974B: 90                 nop
  1000974C: 90                 nop
  1000974D: 90                 nop
  1000974E: 90                 nop
  1000974F: 90                 nop
  10009750: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10009754: 33 C0              xor         eax,eax
  10009756: 66 39 01           cmp         word ptr [ecx],ax
  10009759: 74 0A              je          10009765
  1000975B: 83 C1 02           add         ecx,2
  1000975E: 40                 inc         eax
  1000975F: 66 83 39 00        cmp         word ptr [ecx],0
  10009763: 75 F6              jne         1000975B
  10009765: C2 04 00           ret         4
  10009768: 90                 nop
  10009769: 90                 nop
  1000976A: 90                 nop
  1000976B: 90                 nop
  1000976C: 90                 nop
  1000976D: 90                 nop
  1000976E: 90                 nop
  1000976F: 90                 nop
  10009770: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  10009774: 81 EC 00 02 00 00  sub         esp,200h
  1000977A: 8D 44 24 00        lea         eax,[esp]
  1000977E: 56                 push        esi
  1000977F: 6A 00              push        0
  10009781: 6A 00              push        0
  10009783: 68 00 01 00 00     push        100h
  10009788: 50                 push        eax
  10009789: 6A FF              push        0FFFFFFFFh
  1000978B: 51                 push        ecx
  1000978C: 6A 00              push        0
  1000978E: FF 15 A4 C0 00 10  call        dword ptr ds:[1000C0A4h]    ; KERNEL32.dll!GetACP
  10009794: 50                 push        eax
  10009795: FF 15 A0 C0 00 10  call        dword ptr ds:[1000C0A0h]    ; KERNEL32.dll!WideCharToMultiByte
  1000979B: 8D 94 24 10 02 00  lea         edx,[esp+00000210h]
            00
  100097A2: 8D 44 24 04        lea         eax,[esp+4]
  100097A6: 52                 push        edx
  100097A7: 8D 8C 24 08 01 00  lea         ecx,[esp+00000108h]
            00
  100097AE: 50                 push        eax
  100097AF: 51                 push        ecx
  100097B0: FF 15 18 C1 00 10  call        dword ptr ds:[1000C118h]    ; USER32.dll!wvsprintfA
  100097B6: 8B F0              mov         esi,eax
  100097B8: 8B 84 24 08 02 00  mov         eax,dword ptr [esp+00000208h]
            00
  100097BF: 8D 8C 24 04 01 00  lea         ecx,[esp+00000104h]
            00
  100097C6: 8D 56 01           lea         edx,[esi+1]
  100097C9: 52                 push        edx
  100097CA: 50                 push        eax
  100097CB: 6A FF              push        0FFFFFFFFh
  100097CD: 51                 push        ecx
  100097CE: 6A 00              push        0
  100097D0: 6A 00              push        0
  100097D2: FF 15 84 C0 00 10  call        dword ptr ds:[1000C084h]    ; KERNEL32.dll!MultiByteToWideChar
  100097D8: 8B C6              mov         eax,esi
  100097DA: 5E                 pop         esi
  100097DB: 81 C4 00 02 00 00  add         esp,200h
  100097E1: C3                 ret
  100097E2: 90                 nop
  100097E3: 90                 nop
  100097E4: 90                 nop
  100097E5: 90                 nop
  100097E6: 90                 nop
  100097E7: 90                 nop
  100097E8: 90                 nop
  100097E9: 90                 nop
  100097EA: 90                 nop
  100097EB: 90                 nop
  100097EC: 90                 nop
  100097ED: 90                 nop
  100097EE: 90                 nop
  100097EF: 90                 nop
  100097F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  100097F4: 83 EC 20           sub         esp,20h
  100097F7: 8D 4C 24 00        lea         ecx,[esp]
  100097FB: 50                 push        eax
  100097FC: 68 CC 30 01 10     push        100130CCh    ; "%d"
  10009801: 51                 push        ecx
  10009802: FF 15 EC C0 00 10  call        dword ptr ds:[1000C0ECh]    ; USER32.dll!wsprintfA
  10009808: 8B 54 24 34        mov         edx,dword ptr [esp+34h]
  1000980C: 83 C4 0C           add         esp,0Ch
  1000980F: 8D 44 24 00        lea         eax,[esp]
  10009813: 6A 20              push        20h
  10009815: 52                 push        edx
  10009816: 6A FF              push        0FFFFFFFFh
  10009818: 50                 push        eax
  10009819: 6A 00              push        0
  1000981B: 6A 00              push        0
  1000981D: FF 15 84 C0 00 10  call        dword ptr ds:[1000C084h]    ; KERNEL32.dll!MultiByteToWideChar
  10009823: 83 C4 20           add         esp,20h
  10009826: C2 08 00           ret         8
  10009829: 90                 nop
  1000982A: 90                 nop
  1000982B: 90                 nop
  1000982C: 90                 nop
  1000982D: 90                 nop
  1000982E: 90                 nop
  1000982F: 90                 nop
  10009830: 55                 push        ebp
  10009831: 8B EC              mov         ebp,esp
  10009833: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10009836: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  10009839: 56                 push        esi
  1000983A: 3B C1              cmp         eax,ecx
  1000983C: 57                 push        edi
  1000983D: 76 22              jbe         10009861
  1000983F: 8B 55 10           mov         edx,dword ptr [ebp+10h]
  10009842: 03 CA              add         ecx,edx
  10009844: 3B C1              cmp         eax,ecx
  10009846: 73 19              jae         10009861
  10009848: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  1000984B: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  1000984E: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10009851: FD                 std
  10009852: 03 F1              add         esi,ecx
  10009854: 03 F9              add         edi,ecx
  10009856: 4E                 dec         esi
  10009857: 4F                 dec         edi
  10009858: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1000985A: FC                 cld
  1000985B: 5F                 pop         edi
  1000985C: 5E                 pop         esi
  1000985D: 5D                 pop         ebp
  1000985E: C2 0C 00           ret         0Ch
  10009861: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  10009864: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  10009867: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  1000986A: FC                 cld
  1000986B: 8B D1              mov         edx,ecx
  1000986D: 83 E2 03           and         edx,3
  10009870: C1 E9 02           shr         ecx,2
  10009873: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10009875: 0B CA              or          ecx,edx
  10009877: 74 02              je          1000987B
  10009879: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  1000987B: 5F                 pop         edi
  1000987C: 5E                 pop         esi
  1000987D: 5D                 pop         ebp
  1000987E: C2 0C 00           ret         0Ch
  10009881: 90                 nop
  10009882: 90                 nop
  10009883: 90                 nop
  10009884: 90                 nop
  10009885: 90                 nop
  10009886: 90                 nop
  10009887: 90                 nop
  10009888: 90                 nop
  10009889: 90                 nop
  1000988A: 90                 nop
  1000988B: 90                 nop
  1000988C: 90                 nop
  1000988D: 90                 nop
  1000988E: 90                 nop
  1000988F: 90                 nop
  10009890: 83 EC 30           sub         esp,30h
  10009893: 53                 push        ebx
  10009894: 8B 5C 24 38        mov         ebx,dword ptr [esp+38h]
  10009898: 55                 push        ebp
  10009899: 56                 push        esi
  1000989A: 57                 push        edi
  1000989B: 8B 7C 24 48        mov         edi,dword ptr [esp+48h]
  1000989F: 85 FF              test        edi,edi
  100098A1: 7C 0E              jl          100098B1
  100098A3: 7F 04              jg          100098A9
  100098A5: 85 DB              test        ebx,ebx
  100098A7: 72 08              jb          100098B1
  100098A9: 8B EB              mov         ebp,ebx
  100098AB: 89 7C 24 1C        mov         dword ptr [esp+1Ch],edi
  100098AF: EB 0F              jmp         100098C0
  100098B1: 8B EB              mov         ebp,ebx
  100098B3: 8B C7              mov         eax,edi
  100098B5: F7 DD              neg         ebp
  100098B7: 83 D0 00           adc         eax,0
  100098BA: F7 D8              neg         eax
  100098BC: 89 44 24 1C        mov         dword ptr [esp+1Ch],eax
  100098C0: 8B 54 24 50        mov         edx,dword ptr [esp+50h]
  100098C4: 8B 74 24 4C        mov         esi,dword ptr [esp+4Ch]
  100098C8: 85 D2              test        edx,edx
  100098CA: 7C 10              jl          100098DC
  100098CC: 7F 04              jg          100098D2
  100098CE: 85 F6              test        esi,esi
  100098D0: 72 0A              jb          100098DC
  100098D2: 89 74 24 10        mov         dword ptr [esp+10h],esi
  100098D6: 89 54 24 14        mov         dword ptr [esp+14h],edx
  100098DA: EB 13              jmp         100098EF
  100098DC: 8B C6              mov         eax,esi
  100098DE: F7 D8              neg         eax
  100098E0: 89 44 24 10        mov         dword ptr [esp+10h],eax
  100098E4: 8B C2              mov         eax,edx
  100098E6: 83 D0 00           adc         eax,0
  100098E9: F7 D8              neg         eax
  100098EB: 89 44 24 14        mov         dword ptr [esp+14h],eax
  100098EF: 8B 44 24 58        mov         eax,dword ptr [esp+58h]
  100098F3: 85 C0              test        eax,eax
  100098F5: 7C 14              jl          1000990B
  100098F7: 7F 08              jg          10009901
  100098F9: 8B 4C 24 54        mov         ecx,dword ptr [esp+54h]
  100098FD: 85 C9              test        ecx,ecx
  100098FF: 72 0A              jb          1000990B
  10009901: 8B 4C 24 54        mov         ecx,dword ptr [esp+54h]
  10009905: 89 4C 24 4C        mov         dword ptr [esp+4Ch],ecx
  10009909: EB 0F              jmp         1000991A
  1000990B: 8B 4C 24 54        mov         ecx,dword ptr [esp+54h]
  1000990F: F7 D9              neg         ecx
  10009911: 83 D0 00           adc         eax,0
  10009914: 89 4C 24 4C        mov         dword ptr [esp+4Ch],ecx
  10009918: F7 D8              neg         eax
  1000991A: 85 FF              test        edi,edi
  1000991C: 89 44 24 50        mov         dword ptr [esp+50h],eax
  10009920: 7F 0D              jg          1000992F
  10009922: 7C 04              jl          10009928
  10009924: 85 DB              test        ebx,ebx
  10009926: 73 07              jae         1000992F
  10009928: B9 01 00 00 00     mov         ecx,1
  1000992D: EB 02              jmp         10009931
  1000992F: 33 C9              xor         ecx,ecx
  10009931: 85 D2              test        edx,edx
  10009933: 7F 0D              jg          10009942
  10009935: 7C 04              jl          1000993B
  10009937: 85 F6              test        esi,esi
  10009939: 73 07              jae         10009942
  1000993B: B8 01 00 00 00     mov         eax,1
  10009940: EB 02              jmp         10009944
  10009942: 33 C0              xor         eax,eax
  10009944: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  10009948: 33 F6              xor         esi,esi
  1000994A: 33 DB              xor         ebx,ebx
  1000994C: 56                 push        esi
  1000994D: 52                 push        edx
  1000994E: 33 C1              xor         eax,ecx
  10009950: 53                 push        ebx
  10009951: 55                 push        ebp
  10009952: 89 44 24 54        mov         dword ptr [esp+54h],eax
  10009956: E8 D5 1B 00 00     call        1000B530
  1000995B: 53                 push        ebx
  1000995C: 55                 push        ebp
  1000995D: 89 44 24 38        mov         dword ptr [esp+38h],eax
  10009961: 33 C0              xor         eax,eax
  10009963: 89 44 24 2C        mov         dword ptr [esp+2Ch],eax
  10009967: 50                 push        eax
  10009968: 8B 44 24 20        mov         eax,dword ptr [esp+20h]
  1000996C: 89 54 24 40        mov         dword ptr [esp+40h],edx
  10009970: 50                 push        eax
  10009971: 33 FF              xor         edi,edi
  10009973: E8 B8 1B 00 00     call        1000B530
  10009978: 56                 push        esi
  10009979: 8B 74 24 20        mov         esi,dword ptr [esp+20h]
  1000997D: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  10009981: 8B D8              mov         ebx,eax
  10009983: 51                 push        ecx
  10009984: 57                 push        edi
  10009985: 56                 push        esi
  10009986: 8B EA              mov         ebp,edx
  10009988: E8 A3 1B 00 00     call        1000B530
  1000998D: 03 D8              add         ebx,eax
  1000998F: 57                 push        edi
  10009990: 8B 44 24 38        mov         eax,dword ptr [esp+38h]
  10009994: 8B 4C 24 18        mov         ecx,dword ptr [esp+18h]
  10009998: 13 EA              adc         ebp,edx
  1000999A: 33 D2              xor         edx,edx
  1000999C: 03 D8              add         ebx,eax
  1000999E: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  100099A2: 56                 push        esi
  100099A3: 50                 push        eax
  100099A4: 51                 push        ecx
  100099A5: 13 EA              adc         ebp,edx
  100099A7: E8 84 1B 00 00     call        1000B530
  100099AC: 8B F8              mov         edi,eax
  100099AE: 8B F2              mov         esi,edx
  100099B0: 8B 4C 24 60        mov         ecx,dword ptr [esp+60h]
  100099B4: 33 D2              xor         edx,edx
  100099B6: 03 FD              add         edi,ebp
  100099B8: 13 F2              adc         esi,edx
  100099BA: 8B 54 24 5C        mov         edx,dword ptr [esp+5Ch]
  100099BE: 8B C2              mov         eax,edx
  100099C0: 0B C1              or          eax,ecx
  100099C2: 0F 84 C5 00 00 00  je          10009A8D
  100099C8: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  100099CC: 33 ED              xor         ebp,ebp
  100099CE: 3B C5              cmp         eax,ebp
  100099D0: 74 25              je          100099F7
  100099D2: 8B C2              mov         eax,edx
  100099D4: F7 D8              neg         eax
  100099D6: 89 44 24 20        mov         dword ptr [esp+20h],eax
  100099DA: 8B C1              mov         eax,ecx
  100099DC: 13 C5              adc         eax,ebp
  100099DE: F7 D8              neg         eax
  100099E0: 3B CD              cmp         ecx,ebp
  100099E2: 7C 30              jl          10009A14
  100099E4: 7F 21              jg          10009A07
  100099E6: 3B D5              cmp         edx,ebp
  100099E8: 76 2A              jbe         10009A14
  100099EA: 83 C9 FF           or          ecx,0FFFFFFFFh
  100099ED: 89 4C 24 28        mov         dword ptr [esp+28h],ecx
  100099F1: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  100099F5: EB 25              jmp         10009A1C
  100099F7: 3B CD              cmp         ecx,ebp
  100099F9: 89 54 24 20        mov         dword ptr [esp+20h],edx
  100099FD: 8B C1              mov         eax,ecx
  100099FF: 7F 13              jg          10009A14
  10009A01: 7C 04              jl          10009A07
  10009A03: 3B D5              cmp         edx,ebp
  10009A05: 73 0D              jae         10009A14
  10009A07: 83 C9 FF           or          ecx,0FFFFFFFFh
  10009A0A: 89 4C 24 28        mov         dword ptr [esp+28h],ecx
  10009A0E: 89 4C 24 2C        mov         dword ptr [esp+2Ch],ecx
  10009A12: EB 08              jmp         10009A1C
  10009A14: 89 6C 24 28        mov         dword ptr [esp+28h],ebp
  10009A18: 89 6C 24 2C        mov         dword ptr [esp+2Ch],ebp
  10009A1C: 8B 4C 24 30        mov         ecx,dword ptr [esp+30h]
  10009A20: 33 D2              xor         edx,edx
  10009A22: 33 ED              xor         ebp,ebp
  10009A24: 03 4C 24 20        add         ecx,dword ptr [esp+20h]
  10009A28: 89 6C 24 60        mov         dword ptr [esp+60h],ebp
  10009A2C: 13 D5              adc         edx,ebp
  10009A2E: 89 4C 24 30        mov         dword ptr [esp+30h],ecx
  10009A32: 33 C9              xor         ecx,ecx
  10009A34: 03 C3              add         eax,ebx
  10009A36: 13 CD              adc         ecx,ebp
  10009A38: 03 D0              add         edx,eax
  10009A3A: 8B C5              mov         eax,ebp
  10009A3C: 8B 6C 24 28        mov         ebp,dword ptr [esp+28h]
  10009A40: 13 C1              adc         eax,ecx
  10009A42: 8B DA              mov         ebx,edx
  10009A44: 8B 54 24 2C        mov         edx,dword ptr [esp+2Ch]
  10009A48: 33 C9              xor         ecx,ecx
  10009A4A: 03 C5              add         eax,ebp
  10009A4C: 13 CA              adc         ecx,edx
  10009A4E: 03 F8              add         edi,eax
  10009A50: 13 F1              adc         esi,ecx
  10009A52: 85 F6              test        esi,esi
  10009A54: 7D 37              jge         10009A8D
  10009A56: 8B 6C 24 44        mov         ebp,dword ptr [esp+44h]
  10009A5A: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10009A5E: 33 D2              xor         edx,edx
  10009A60: 85 ED              test        ebp,ebp
  10009A62: F7 D0              not         eax
  10009A64: 0F 94 C2           sete        dl
  10009A67: F7 D3              not         ebx
  10009A69: 83 C0 01           add         eax,1
  10009A6C: 89 54 24 44        mov         dword ptr [esp+44h],edx
  10009A70: 83 D3 00           adc         ebx,0
  10009A73: 89 44 24 30        mov         dword ptr [esp+30h],eax
  10009A77: 0B C3              or          eax,ebx
  10009A79: F7 D7              not         edi
  10009A7B: F7 D6              not         esi
  10009A7D: 75 07              jne         10009A86
  10009A7F: B8 01 00 00 00     mov         eax,1
  10009A84: EB 02              jmp         10009A88
  10009A86: 33 C0              xor         eax,eax
  10009A88: 99                 cdq
  10009A89: 03 F8              add         edi,eax
  10009A8B: 13 F2              adc         esi,edx
  10009A8D: 8B 44 24 58        mov         eax,dword ptr [esp+58h]
  10009A91: 85 C0              test        eax,eax
  10009A93: 7F 19              jg          10009AAE
  10009A95: 7C 08              jl          10009A9F
  10009A97: 8B 44 24 54        mov         eax,dword ptr [esp+54h]
  10009A9B: 85 C0              test        eax,eax
  10009A9D: 73 0F              jae         10009AAE
  10009A9F: 8B 4C 24 44        mov         ecx,dword ptr [esp+44h]
  10009AA3: 33 C0              xor         eax,eax
  10009AA5: 85 C9              test        ecx,ecx
  10009AA7: 0F 94 C0           sete        al
  10009AAA: 89 44 24 44        mov         dword ptr [esp+44h],eax
  10009AAE: 8B 44 24 50        mov         eax,dword ptr [esp+50h]
  10009AB2: 3B C6              cmp         eax,esi
  10009AB4: 77 33              ja          10009AE9
  10009AB6: 72 06              jb          10009ABE
  10009AB8: 39 7C 24 4C        cmp         dword ptr [esp+4Ch],edi
  10009ABC: 77 2B              ja          10009AE9
  10009ABE: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  10009AC2: 85 C0              test        eax,eax
  10009AC4: 74 11              je          10009AD7
  10009AC6: 5F                 pop         edi
  10009AC7: 5E                 pop         esi
  10009AC8: 5D                 pop         ebp
  10009AC9: 33 C0              xor         eax,eax
  10009ACB: BA 00 00 00 80     mov         edx,80000000h
  10009AD0: 5B                 pop         ebx
  10009AD1: 83 C4 30           add         esp,30h
  10009AD4: C2 20 00           ret         20h
  10009AD7: 5F                 pop         edi
  10009AD8: 5E                 pop         esi
  10009AD9: 5D                 pop         ebp
  10009ADA: 83 C8 FF           or          eax,0FFFFFFFFh
  10009ADD: BA FF FF FF 7F     mov         edx,7FFFFFFFh
  10009AE2: 5B                 pop         ebx
  10009AE3: 83 C4 30           add         esp,30h
  10009AE6: C2 20 00           ret         20h
  10009AE9: 8B CF              mov         ecx,edi
  10009AEB: 0B CE              or          ecx,esi
  10009AED: 75 2E              jne         10009B1D
  10009AEF: 8B 54 24 4C        mov         edx,dword ptr [esp+4Ch]
  10009AF3: 50                 push        eax
  10009AF4: 8B 44 24 34        mov         eax,dword ptr [esp+34h]
  10009AF8: 52                 push        edx
  10009AF9: 53                 push        ebx
  10009AFA: 50                 push        eax
  10009AFB: E8 C0 19 00 00     call        1000B4C0
  10009B00: 8B 4C 24 44        mov         ecx,dword ptr [esp+44h]
  10009B04: 85 C9              test        ecx,ecx
  10009B06: 0F 84 01 01 00 00  je          10009C0D
  10009B0C: F7 D8              neg         eax
  10009B0E: 5F                 pop         edi
  10009B0F: 5E                 pop         esi
  10009B10: 83 D2 00           adc         edx,0
  10009B13: 5D                 pop         ebp
  10009B14: F7 DA              neg         edx
  10009B16: 5B                 pop         ebx
  10009B17: 83 C4 30           add         esp,30h
  10009B1A: C2 20 00           ret         20h
  10009B1D: 85 C0              test        eax,eax
  10009B1F: 75 51              jne         10009B72
  10009B21: 8B 4C 24 4C        mov         ecx,dword ptr [esp+4Ch]
  10009B25: 33 ED              xor         ebp,ebp
  10009B27: 55                 push        ebp
  10009B28: 51                 push        ecx
  10009B29: 57                 push        edi
  10009B2A: 53                 push        ebx
  10009B2B: E8 90 19 00 00     call        1000B4C0
  10009B30: 55                 push        ebp
  10009B31: 8B F0              mov         esi,eax
  10009B33: 8B 54 24 50        mov         edx,dword ptr [esp+50h]
  10009B37: 52                 push        edx
  10009B38: 57                 push        edi
  10009B39: 53                 push        ebx
  10009B3A: E8 01 19 00 00     call        1000B440
  10009B3F: 55                 push        ebp
  10009B40: 33 FF              xor         edi,edi
  10009B42: 8B 4C 24 50        mov         ecx,dword ptr [esp+50h]
  10009B46: 8B 54 24 34        mov         edx,dword ptr [esp+34h]
  10009B4A: 51                 push        ecx
  10009B4B: 50                 push        eax
  10009B4C: 52                 push        edx
  10009B4D: E8 6E 19 00 00     call        1000B4C0
  10009B52: 03 F8              add         edi,eax
  10009B54: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  10009B58: 13 F2              adc         esi,edx
  10009B5A: 85 C0              test        eax,eax
  10009B5C: 74 06              je          10009B64
  10009B5E: F7 DF              neg         edi
  10009B60: 13 F5              adc         esi,ebp
  10009B62: F7 DE              neg         esi
  10009B64: 8B C7              mov         eax,edi
  10009B66: 8B D6              mov         edx,esi
  10009B68: 5F                 pop         edi
  10009B69: 5E                 pop         esi
  10009B6A: 5D                 pop         ebp
  10009B6B: 5B                 pop         ebx
  10009B6C: 83 C4 30           add         esp,30h
  10009B6F: C2 20 00           ret         20h
  10009B72: 33 C0              xor         eax,eax
  10009B74: 33 ED              xor         ebp,ebp
  10009B76: C7 44 24 54 40 00  mov         dword ptr [esp+54h],40h
            00 00
  10009B7E: EB 04              jmp         10009B84
  10009B80: 8B 44 24 5C        mov         eax,dword ptr [esp+5Ch]
  10009B84: B9 01 00 00 00     mov         ecx,1
  10009B89: 8B D5              mov         edx,ebp
  10009B8B: E8 90 18 00 00     call        1000B420
  10009B90: 89 44 24 5C        mov         dword ptr [esp+5Ch],eax
  10009B94: 8B EA              mov         ebp,edx
  10009B96: B9 01 00 00 00     mov         ecx,1
  10009B9B: 8B C7              mov         eax,edi
  10009B9D: 8B D6              mov         edx,esi
  10009B9F: E8 7C 18 00 00     call        1000B420
  10009BA4: F7 C3 00 00 00 80  test        ebx,80000000h
  10009BAA: 8B F8              mov         edi,eax
  10009BAC: 8B F2              mov         esi,edx
  10009BAE: 74 01              je          10009BB1
  10009BB0: 47                 inc         edi
  10009BB1: 8B 44 24 30        mov         eax,dword ptr [esp+30h]
  10009BB5: B9 01 00 00 00     mov         ecx,1
  10009BBA: 8B D3              mov         edx,ebx
  10009BBC: E8 5F 18 00 00     call        1000B420
  10009BC1: 89 44 24 30        mov         dword ptr [esp+30h],eax
  10009BC5: 8B 44 24 50        mov         eax,dword ptr [esp+50h]
  10009BC9: 3B C6              cmp         eax,esi
  10009BCB: 8B DA              mov         ebx,edx
  10009BCD: 77 1E              ja          10009BED
  10009BCF: 72 06              jb          10009BD7
  10009BD1: 39 7C 24 4C        cmp         dword ptr [esp+4Ch],edi
  10009BD5: 77 16              ja          10009BED
  10009BD7: 8B 4C 24 4C        mov         ecx,dword ptr [esp+4Ch]
  10009BDB: 2B F9              sub         edi,ecx
  10009BDD: 8B 4C 24 5C        mov         ecx,dword ptr [esp+5Ch]
  10009BE1: 1B F0              sbb         esi,eax
  10009BE3: 83 C1 01           add         ecx,1
  10009BE6: 89 4C 24 5C        mov         dword ptr [esp+5Ch],ecx
  10009BEA: 83 D5 00           adc         ebp,0
  10009BED: 8B 44 24 54        mov         eax,dword ptr [esp+54h]
  10009BF1: 48                 dec         eax
  10009BF2: 89 44 24 54        mov         dword ptr [esp+54h],eax
  10009BF6: 75 88              jne         10009B80
  10009BF8: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  10009BFC: 85 C0              test        eax,eax
  10009BFE: 8B 44 24 5C        mov         eax,dword ptr [esp+5Ch]
  10009C02: 74 07              je          10009C0B
  10009C04: F7 D8              neg         eax
  10009C06: 83 D5 00           adc         ebp,0
  10009C09: F7 DD              neg         ebp
  10009C0B: 8B D5              mov         edx,ebp
  10009C0D: 5F                 pop         edi
  10009C0E: 5E                 pop         esi
  10009C0F: 5D                 pop         ebp
  10009C10: 5B                 pop         ebx
  10009C11: 83 C4 30           add         esp,30h
  10009C14: C2 20 00           ret         20h
  10009C17: 90                 nop
  10009C18: 90                 nop
  10009C19: 90                 nop
  10009C1A: 90                 nop
  10009C1B: 90                 nop
  10009C1C: 90                 nop
  10009C1D: 90                 nop
  10009C1E: 90                 nop
  10009C1F: 90                 nop
  10009C20: 55                 push        ebp
  10009C21: 8B EC              mov         ebp,esp
  10009C23: 83 EC 10           sub         esp,10h
  10009C26: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  10009C29: 53                 push        ebx
  10009C2A: 56                 push        esi
  10009C2B: 8B 75 08           mov         esi,dword ptr [ebp+8]
  10009C2E: 85 D2              test        edx,edx
  10009C30: 57                 push        edi
  10009C31: 7C 0C              jl          10009C3F
  10009C33: 7F 04              jg          10009C39
  10009C35: 85 F6              test        esi,esi
  10009C37: 72 06              jb          10009C3F
  10009C39: 8B C6              mov         eax,esi
  10009C3B: 8B DA              mov         ebx,edx
  10009C3D: EB 0B              jmp         10009C4A
  10009C3F: 8B C6              mov         eax,esi
  10009C41: 8B DA              mov         ebx,edx
  10009C43: F7 D8              neg         eax
  10009C45: 83 D3 00           adc         ebx,0
  10009C48: F7 DB              neg         ebx
  10009C4A: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  10009C4D: 85 FF              test        edi,edi
  10009C4F: 7C 05              jl          10009C56
  10009C51: 89 7D 0C           mov         dword ptr [ebp+0Ch],edi
  10009C54: EB 07              jmp         10009C5D
  10009C56: 8B CF              mov         ecx,edi
  10009C58: F7 D9              neg         ecx
  10009C5A: 89 4D 0C           mov         dword ptr [ebp+0Ch],ecx
  10009C5D: 8B 4D 14           mov         ecx,dword ptr [ebp+14h]
  10009C60: 85 C9              test        ecx,ecx
  10009C62: 7D 02              jge         10009C66
  10009C64: F7 D9              neg         ecx
  10009C66: 85 D2              test        edx,edx
  10009C68: 89 4D FC           mov         dword ptr [ebp-4],ecx
  10009C6B: 7F 0D              jg          10009C7A
  10009C6D: 7C 04              jl          10009C73
  10009C6F: 85 F6              test        esi,esi
  10009C71: 73 07              jae         10009C7A
  10009C73: BE 01 00 00 00     mov         esi,1
  10009C78: EB 02              jmp         10009C7C
  10009C7A: 33 F6              xor         esi,esi
  10009C7C: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  10009C7F: 33 C9              xor         ecx,ecx
  10009C81: 85 FF              test        edi,edi
  10009C83: 0F 9C C1           setl        cl
  10009C86: 33 FF              xor         edi,edi
  10009C88: 33 CE              xor         ecx,esi
  10009C8A: 57                 push        edi
  10009C8B: 52                 push        edx
  10009C8C: 57                 push        edi
  10009C8D: 50                 push        eax
  10009C8E: 89 4D 10           mov         dword ptr [ebp+10h],ecx
  10009C91: E8 9A 18 00 00     call        1000B530
  10009C96: 8B F2              mov         esi,edx
  10009C98: 89 45 F0           mov         dword ptr [ebp-10h],eax
  10009C9B: 85 DB              test        ebx,ebx
  10009C9D: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  10009CA0: 74 1B              je          10009CBD
  10009CA2: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  10009CA5: 57                 push        edi
  10009CA6: 50                 push        eax
  10009CA7: 57                 push        edi
  10009CA8: 53                 push        ebx
  10009CA9: E8 82 18 00 00     call        1000B530
  10009CAE: 33 C9              xor         ecx,ecx
  10009CB0: 03 C6              add         eax,esi
  10009CB2: 13 D1              adc         edx,ecx
  10009CB4: 8B F0              mov         esi,eax
  10009CB6: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  10009CB9: 8B DA              mov         ebx,edx
  10009CBB: EB 02              jmp         10009CBF
  10009CBD: 33 DB              xor         ebx,ebx
  10009CBF: 8B 7D 18           mov         edi,dword ptr [ebp+18h]
  10009CC2: 85 FF              test        edi,edi
  10009CC4: 0F 84 8A 00 00 00  je          10009D54
  10009CCA: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10009CCD: 85 C0              test        eax,eax
  10009CCF: 8B C7              mov         eax,edi
  10009CD1: 99                 cdq
  10009CD2: 74 17              je          10009CEB
  10009CD4: F7 D8              neg         eax
  10009CD6: 83 D2 00           adc         edx,0
  10009CD9: 89 45 08           mov         dword ptr [ebp+8],eax
  10009CDC: F7 DA              neg         edx
  10009CDE: 33 C0              xor         eax,eax
  10009CE0: 85 FF              test        edi,edi
  10009CE2: 0F 9E C0           setle       al
  10009CE5: 48                 dec         eax
  10009CE6: 89 45 18           mov         dword ptr [ebp+18h],eax
  10009CE9: EB 0E              jmp         10009CF9
  10009CEB: 33 C9              xor         ecx,ecx
  10009CED: 89 45 08           mov         dword ptr [ebp+8],eax
  10009CF0: 85 FF              test        edi,edi
  10009CF2: 0F 9D C1           setge       cl
  10009CF5: 49                 dec         ecx
  10009CF6: 89 4D 18           mov         dword ptr [ebp+18h],ecx
  10009CF9: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  10009CFC: 33 FF              xor         edi,edi
  10009CFE: 33 C0              xor         eax,eax
  10009D00: 03 4D 08           add         ecx,dword ptr [ebp+8]
  10009D03: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  10009D06: 13 F8              adc         edi,eax
  10009D08: 89 4D F0           mov         dword ptr [ebp-10h],ecx
  10009D0B: 33 C9              xor         ecx,ecx
  10009D0D: 03 D6              add         edx,esi
  10009D0F: 13 C8              adc         ecx,eax
  10009D11: 03 FA              add         edi,edx
  10009D13: 13 C1              adc         eax,ecx
  10009D15: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  10009D18: 03 C1              add         eax,ecx
  10009D1A: 8B F7              mov         esi,edi
  10009D1C: 03 D8              add         ebx,eax
  10009D1E: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  10009D21: 79 31              jns         10009D54
  10009D23: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10009D26: 33 D2              xor         edx,edx
  10009D28: 85 C0              test        eax,eax
  10009D2A: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  10009D2D: F7 D0              not         eax
  10009D2F: 0F 94 C2           sete        dl
  10009D32: F7 D6              not         esi
  10009D34: 83 C0 01           add         eax,1
  10009D37: 89 55 10           mov         dword ptr [ebp+10h],edx
  10009D3A: 83 D6 00           adc         esi,0
  10009D3D: 89 45 F0           mov         dword ptr [ebp-10h],eax
  10009D40: 0B C6              or          eax,esi
  10009D42: 89 75 F4           mov         dword ptr [ebp-0Ch],esi
  10009D45: F7 D3              not         ebx
  10009D47: 75 07              jne         10009D50
  10009D49: B8 01 00 00 00     mov         eax,1
  10009D4E: EB 02              jmp         10009D52
  10009D50: 33 C0              xor         eax,eax
  10009D52: 03 D8              add         ebx,eax
  10009D54: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  10009D57: 85 C0              test        eax,eax
  10009D59: 7D 0D              jge         10009D68
  10009D5B: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10009D5E: 33 C0              xor         eax,eax
  10009D60: 85 C9              test        ecx,ecx
  10009D62: 0F 94 C0           sete        al
  10009D65: 89 45 10           mov         dword ptr [ebp+10h],eax
  10009D68: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  10009D6B: 3B CB              cmp         ecx,ebx
  10009D6D: 77 28              ja          10009D97
  10009D6F: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  10009D72: 85 C0              test        eax,eax
  10009D74: 74 10              je          10009D86
  10009D76: 5F                 pop         edi
  10009D77: 5E                 pop         esi
  10009D78: 33 C0              xor         eax,eax
  10009D7A: BA 00 00 00 80     mov         edx,80000000h
  10009D7F: 5B                 pop         ebx
  10009D80: 8B E5              mov         esp,ebp
  10009D82: 5D                 pop         ebp
  10009D83: C2 14 00           ret         14h
  10009D86: 5F                 pop         edi
  10009D87: 5E                 pop         esi
  10009D88: 83 C8 FF           or          eax,0FFFFFFFFh
  10009D8B: BA FF FF FF 7F     mov         edx,7FFFFFFFh
  10009D90: 5B                 pop         ebx
  10009D91: 8B E5              mov         esp,ebp
  10009D93: 5D                 pop         ebp
  10009D94: C2 14 00           ret         14h
  10009D97: 33 C0              xor         eax,eax
  10009D99: 89 4D 14           mov         dword ptr [ebp+14h],ecx
  10009D9C: 3B D8              cmp         ebx,eax
  10009D9E: 89 5D FC           mov         dword ptr [ebp-4],ebx
  10009DA1: 89 75 F8           mov         dword ptr [ebp-8],esi
  10009DA4: 72 29              jb          10009DCF
  10009DA6: 77 04              ja          10009DAC
  10009DA8: 3B F1              cmp         esi,ecx
  10009DAA: 72 23              jb          10009DCF
  10009DAC: 8D 4D F4           lea         ecx,[ebp-0Ch]
  10009DAF: 89 4D 18           mov         dword ptr [ebp+18h],ecx
  10009DB2: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  10009DB5: 8B 55 FC           mov         edx,dword ptr [ebp-4]
  10009DB8: 8B 4D 18           mov         ecx,dword ptr [ebp+18h]
  10009DBB: F7 75 14           div         eax,dword ptr [ebp+14h]
  10009DBE: 0B C9              or          ecx,ecx
  10009DC0: 74 02              je          10009DC4
  10009DC2: 89 11              mov         dword ptr [ecx],edx
  10009DC4: 89 45 0C           mov         dword ptr [ebp+0Ch],eax
  10009DC7: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  10009DCA: 8B 75 F4           mov         esi,dword ptr [ebp-0Ch]
  10009DCD: EB 02              jmp         10009DD1
  10009DCF: 33 FF              xor         edi,edi
  10009DD1: 8B 55 F0           mov         edx,dword ptr [ebp-10h]
  10009DD4: 89 75 0C           mov         dword ptr [ebp+0Ch],esi
  10009DD7: 89 55 08           mov         dword ptr [ebp+8],edx
  10009DDA: 8B 45 08           mov         eax,dword ptr [ebp+8]
  10009DDD: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  10009DE0: B9 00 00 00 00     mov         ecx,0
  10009DE5: F7 75 14           div         eax,dword ptr [ebp+14h]
  10009DE8: 0B C9              or          ecx,ecx
  10009DEA: 74 02              je          10009DEE
  10009DEC: 89 11              mov         dword ptr [ecx],edx
  10009DEE: 89 45 18           mov         dword ptr [ebp+18h],eax
  10009DF1: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  10009DF4: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  10009DF7: 85 C9              test        ecx,ecx
  10009DF9: 74 07              je          10009E02
  10009DFB: F7 D8              neg         eax
  10009DFD: 83 D7 00           adc         edi,0
  10009E00: F7 DF              neg         edi
  10009E02: 8B D7              mov         edx,edi
  10009E04: 5F                 pop         edi
  10009E05: 5E                 pop         esi
  10009E06: 5B                 pop         ebx
  10009E07: 8B E5              mov         esp,ebp
  10009E09: 5D                 pop         ebp
  10009E0A: C2 14 00           ret         14h
  10009E0D: 90                 nop
  10009E0E: 90                 nop
  10009E0F: 90                 nop
  10009E10: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  10009E14: 50                 push        eax
  10009E15: FF 15 E0 C0 00 10  call        dword ptr ds:[1000C0E0h]    ; OLEAUT32.dll!ord#2
  10009E1B: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  10009E1F: 89 01              mov         dword ptr [ecx],eax
  10009E21: F7 D8              neg         eax
  10009E23: 1B C0              sbb         eax,eax
  10009E25: 25 F2 FF F8 7F     and         eax,7FF8FFF2h
  10009E2A: 05 0E 00 07 80     add         eax,8007000Eh
  10009E2F: C2 08 00           ret         8
  10009E32: 90                 nop
  10009E33: 90                 nop
  10009E34: 90                 nop
  10009E35: 90                 nop
  10009E36: 90                 nop
  10009E37: 90                 nop
  10009E38: 90                 nop
  10009E39: 90                 nop
  10009E3A: 90                 nop
  10009E3B: 90                 nop
  10009E3C: 90                 nop
  10009E3D: 90                 nop
  10009E3E: 90                 nop
  10009E3F: 90                 nop
  10009E40: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  10009E44: 8B 00              mov         eax,dword ptr [eax]
  10009E46: 85 C0              test        eax,eax
  10009E48: 75 08              jne         10009E52
  10009E4A: B8 01 00 00 00     mov         eax,1
  10009E4F: C2 04 00           ret         4
  10009E52: 50                 push        eax
  10009E53: FF 15 E4 C0 00 10  call        dword ptr ds:[1000C0E4h]    ; OLEAUT32.dll!ord#6
  10009E59: 33 C0              xor         eax,eax
  10009E5B: C2 04 00           ret         4
  10009E5E: 90                 nop
  10009E5F: 90                 nop
  10009E60: 53                 push        ebx
  10009E61: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  10009E65: 56                 push        esi
  10009E66: 57                 push        edi
  10009E67: 85 DB              test        ebx,ebx
  10009E69: 75 0B              jne         10009E76
  10009E6B: 5F                 pop         edi
  10009E6C: 5E                 pop         esi
  10009E6D: B8 03 40 00 80     mov         eax,80004003h
  10009E72: 5B                 pop         ebx
  10009E73: C2 08 00           ret         8
  10009E76: 8B 74 24 10        mov         esi,dword ptr [esp+10h]
  10009E7A: 56                 push        esi
  10009E7B: E8 D0 F8 FF FF     call        10009750
  10009E80: 8D 7C 00 02        lea         edi,[eax+eax+2]
  10009E84: 57                 push        edi
  10009E85: FF 15 68 C1 00 10  call        dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  10009E8B: 85 C0              test        eax,eax
  10009E8D: 89 03              mov         dword ptr [ebx],eax
  10009E8F: 75 0B              jne         10009E9C
  10009E91: 5F                 pop         edi
  10009E92: 5E                 pop         esi
  10009E93: B8 0E 00 07 80     mov         eax,8007000Eh
  10009E98: 5B                 pop         ebx
  10009E99: C2 08 00           ret         8
  10009E9C: 8B CF              mov         ecx,edi
  10009E9E: 8B F8              mov         edi,eax
  10009EA0: 8B C1              mov         eax,ecx
  10009EA2: C1 E9 02           shr         ecx,2
  10009EA5: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  10009EA7: 8B C8              mov         ecx,eax
  10009EA9: 33 C0              xor         eax,eax
  10009EAB: 83 E1 03           and         ecx,3
  10009EAE: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  10009EB0: 5F                 pop         edi
  10009EB1: 5E                 pop         esi
  10009EB2: 5B                 pop         ebx
  10009EB3: C2 08 00           ret         8
  10009EB6: 90                 nop
  10009EB7: 90                 nop
  10009EB8: 90                 nop
  10009EB9: 90                 nop
  10009EBA: 90                 nop
  10009EBB: 90                 nop
  10009EBC: 90                 nop
  10009EBD: 90                 nop
  10009EBE: 90                 nop
  10009EBF: 90                 nop
  10009EC0: 83 EC 30           sub         esp,30h
  10009EC3: 8B 44 24 34        mov         eax,dword ptr [esp+34h]
  10009EC7: 53                 push        ebx
  10009EC8: 8B 5C 24 3C        mov         ebx,dword ptr [esp+3Ch]
  10009ECC: 56                 push        esi
  10009ECD: 8B 74 24 4C        mov         esi,dword ptr [esp+4Ch]
  10009ED1: 57                 push        edi
  10009ED2: 33 FF              xor         edi,edi
  10009ED4: 83 FB FF           cmp         ebx,0FFFFFFFFh
  10009ED7: 89 7C 24 10        mov         dword ptr [esp+10h],edi
  10009EDB: 89 7C 24 0C        mov         dword ptr [esp+0Ch],edi
  10009EDF: 89 7C 24 14        mov         dword ptr [esp+14h],edi
  10009EE3: 89 44 24 18        mov         dword ptr [esp+18h],eax
  10009EE7: 89 74 24 1C        mov         dword ptr [esp+1Ch],esi
  10009EEB: 74 0E              je          10009EFB
  10009EED: 3B DF              cmp         ebx,edi
  10009EEF: 74 0A              je          10009EFB
  10009EF1: FF 15 B4 C0 00 10  call        dword ptr ds:[1000C0B4h]    ; KERNEL32.dll!GetTickCount
  10009EF7: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  10009EFB: 33 C9              xor         ecx,ecx
  10009EFD: 3B F7              cmp         esi,edi
  10009EFF: 0F 95 C1           setne       cl
  10009F02: 41                 inc         ecx
  10009F03: 57                 push        edi
  10009F04: 8D 54 24 1C        lea         edx,[esp+1Ch]
  10009F08: 8B F1              mov         esi,ecx
  10009F0A: 57                 push        edi
  10009F0B: 52                 push        edx
  10009F0C: 56                 push        esi
  10009F0D: 89 74 24 60        mov         dword ptr [esp+60h],esi
  10009F11: FF 15 5C C0 00 10  call        dword ptr ds:[1000C05Ch]    ; KERNEL32.dll!WaitForMultipleObjects
  10009F17: 3B C6              cmp         eax,esi
  10009F19: 0F 82 C0 01 00 00  jb          1000A0DF
  10009F1F: 8B 44 24 48        mov         eax,dword ptr [esp+48h]
  10009F23: 55                 push        ebp
  10009F24: F7 D8              neg         eax
  10009F26: 8B 6C 24 50        mov         ebp,dword ptr [esp+50h]
  10009F2A: 1B C0              sbb         eax,eax
  10009F2C: 83 E0 08           and         eax,8
  10009F2F: 83 C0 40           add         eax,40h
  10009F32: 89 44 24 44        mov         dword ptr [esp+44h],eax
  10009F36: EB 08              jmp         10009F40
  10009F38: 8B 5C 24 48        mov         ebx,dword ptr [esp+48h]
  10009F3C: 8B 44 24 44        mov         eax,dword ptr [esp+44h]
  10009F40: 83 FB 0A           cmp         ebx,0Ah
  10009F43: 76 05              jbe         10009F4A
  10009F45: BB 0A 00 00 00     mov         ebx,0Ah
  10009F4A: 50                 push        eax
  10009F4B: 53                 push        ebx
  10009F4C: 8D 44 24 24        lea         eax,[esp+24h]
  10009F50: 6A 00              push        0
  10009F52: 50                 push        eax
  10009F53: 56                 push        esi
  10009F54: FF 15 14 C1 00 10  call        dword ptr ds:[1000C114h]    ; USER32.dll!MsgWaitForMultipleObjects
  10009F5A: 8B F8              mov         edi,eax
  10009F5C: 3B FE              cmp         edi,esi
  10009F5E: 74 1A              je          10009F7A
  10009F60: 81 FF 02 01 00 00  cmp         edi,102h
  10009F66: 0F 85 E2 00 00 00  jne         1000A04E
  10009F6C: 8B 74 24 48        mov         esi,dword ptr [esp+48h]
  10009F70: 3B DE              cmp         ebx,esi
  10009F72: 0F 84 D6 00 00 00  je          1000A04E
  10009F78: EB 04              jmp         10009F7E
  10009F7A: 8B 74 24 48        mov         esi,dword ptr [esp+48h]
  10009F7E: 8B 5C 24 4C        mov         ebx,dword ptr [esp+4Ch]
  10009F82: 85 DB              test        ebx,ebx
  10009F84: 74 33              je          10009FB9
  10009F86: 8B 3D 3C C1 00 10  mov         edi,dword ptr ds:[1000C13Ch]    ; USER32.dll!PeekMessageA
  10009F8C: 6A 01              push        1
  10009F8E: 55                 push        ebp
  10009F8F: 55                 push        ebp
  10009F90: 8D 4C 24 30        lea         ecx,[esp+30h]
  10009F94: 53                 push        ebx
  10009F95: 51                 push        ecx
  10009F96: FF D7              call        edi
  10009F98: 85 C0              test        eax,eax
  10009F9A: 74 23              je          10009FBF
  10009F9C: 8D 54 24 24        lea         edx,[esp+24h]
  10009FA0: 52                 push        edx
  10009FA1: FF 15 28 C1 00 10  call        dword ptr ds:[1000C128h]    ; USER32.dll!DispatchMessageA
  10009FA7: 6A 01              push        1
  10009FA9: 55                 push        ebp
  10009FAA: 55                 push        ebp
  10009FAB: 8D 44 24 30        lea         eax,[esp+30h]
  10009FAF: 53                 push        ebx
  10009FB0: 50                 push        eax
  10009FB1: FF D7              call        edi
  10009FB3: 85 C0              test        eax,eax
  10009FB5: 75 E5              jne         10009F9C
  10009FB7: EB 06              jmp         10009FBF
  10009FB9: 8B 3D 3C C1 00 10  mov         edi,dword ptr ds:[1000C13Ch]    ; USER32.dll!PeekMessageA
  10009FBF: 6A 00              push        0
  10009FC1: 6A 00              push        0
  10009FC3: 6A 00              push        0
  10009FC5: 8D 4C 24 30        lea         ecx,[esp+30h]
  10009FC9: 6A 00              push        0
  10009FCB: 51                 push        ecx
  10009FCC: FF D7              call        edi
  10009FCE: 83 FE FF           cmp         esi,0FFFFFFFFh
  10009FD1: 74 2A              je          10009FFD
  10009FD3: 85 F6              test        esi,esi
  10009FD5: 74 26              je          10009FFD
  10009FD7: FF 15 B4 C0 00 10  call        dword ptr ds:[1000C0B4h]    ; KERNEL32.dll!GetTickCount
  10009FDD: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  10009FE1: 8B C8              mov         ecx,eax
  10009FE3: 2B CF              sub         ecx,edi
  10009FE5: 3B CE              cmp         ecx,esi
  10009FE7: 76 0A              jbe         10009FF3
  10009FE9: C7 44 24 48 00 00  mov         dword ptr [esp+48h],0
            00 00
  10009FF1: EB 06              jmp         10009FF9
  10009FF3: 2B F1              sub         esi,ecx
  10009FF5: 89 74 24 48        mov         dword ptr [esp+48h],esi
  10009FF9: 89 44 24 10        mov         dword ptr [esp+10h],eax
  10009FFD: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000A001: 85 C0              test        eax,eax
  1000A003: 75 2B              jne         1000A030
  1000A005: 8B 3D B0 C0 00 10  mov         edi,dword ptr ds:[1000C0B0h]    ; KERNEL32.dll!GetCurrentThread
  1000A00B: FF D7              call        edi
  1000A00D: 50                 push        eax
  1000A00E: FF 15 AC C0 00 10  call        dword ptr ds:[1000C0ACh]    ; KERNEL32.dll!GetThreadPriority
  1000A014: 83 F8 02           cmp         eax,2
  1000A017: 89 44 24 18        mov         dword ptr [esp+18h],eax
  1000A01B: 73 0B              jae         1000A028
  1000A01D: 6A 02              push        2
  1000A01F: FF D7              call        edi
  1000A021: 50                 push        eax
  1000A022: FF 15 A8 C0 00 10  call        dword ptr ds:[1000C0A8h]    ; KERNEL32.dll!SetThreadPriority
  1000A028: C7 44 24 14 01 00  mov         dword ptr [esp+14h],1
            00 00
  1000A030: 8B 74 24 54        mov         esi,dword ptr [esp+54h]
  1000A034: 6A 00              push        0
  1000A036: 8D 54 24 20        lea         edx,[esp+20h]
  1000A03A: 6A 00              push        0
  1000A03C: 52                 push        edx
  1000A03D: 56                 push        esi
  1000A03E: FF 15 5C C0 00 10  call        dword ptr ds:[1000C05Ch]    ; KERNEL32.dll!WaitForMultipleObjects
  1000A044: 8B F8              mov         edi,eax
  1000A046: 3B FE              cmp         edi,esi
  1000A048: 0F 83 EA FE FF FF  jae         10009F38
  1000A04E: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000A052: 5D                 pop         ebp
  1000A053: 85 C0              test        eax,eax
  1000A055: 0F 84 82 00 00 00  je          1000A0DD
  1000A05B: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000A05F: 50                 push        eax
  1000A060: FF 15 B0 C0 00 10  call        dword ptr ds:[1000C0B0h]    ; KERNEL32.dll!GetCurrentThread
  1000A066: 50                 push        eax
  1000A067: FF 15 A8 C0 00 10  call        dword ptr ds:[1000C0A8h]    ; KERNEL32.dll!SetThreadPriority
  1000A06D: 6A 08              push        8
  1000A06F: FF 15 24 C1 00 10  call        dword ptr ds:[1000C124h]    ; USER32.dll!GetQueueStatus
  1000A075: C1 E8 10           shr         eax,10h
  1000A078: A8 08              test        al,8
  1000A07A: 74 61              je          1000A0DD
  1000A07C: A1 D8 31 01 10     mov         eax,dword ptr ds:[100131D8h]
  1000A081: 85 C0              test        eax,eax
  1000A083: 75 14              jne         1000A099
  1000A085: 68 D0 30 01 10     push        100130D0h    ; "AMUnblock"
  1000A08A: FF 15 20 C1 00 10  call        dword ptr ds:[1000C120h]    ; USER32.dll!RegisterWindowMessageA
  1000A090: 85 C0              test        eax,eax
  1000A092: A3 D8 31 01 10     mov         dword ptr ds:[100131D8h],eax
  1000A097: 74 32              je          1000A0CB
  1000A099: 8B 35 3C C1 00 10  mov         esi,dword ptr ds:[1000C13Ch]    ; USER32.dll!PeekMessageA
  1000A09F: 6A 01              push        1
  1000A0A1: 50                 push        eax
  1000A0A2: 50                 push        eax
  1000A0A3: 8D 4C 24 2C        lea         ecx,[esp+2Ch]
  1000A0A7: 6A FF              push        0FFFFFFFFh
  1000A0A9: 51                 push        ecx
  1000A0AA: FF D6              call        esi
  1000A0AC: 85 C0              test        eax,eax
  1000A0AE: 74 16              je          1000A0C6
  1000A0B0: A1 D8 31 01 10     mov         eax,dword ptr ds:[100131D8h]
  1000A0B5: 6A 01              push        1
  1000A0B7: 50                 push        eax
  1000A0B8: 50                 push        eax
  1000A0B9: 8D 54 24 2C        lea         edx,[esp+2Ch]
  1000A0BD: 6A FF              push        0FFFFFFFFh
  1000A0BF: 52                 push        edx
  1000A0C0: FF D6              call        esi
  1000A0C2: 85 C0              test        eax,eax
  1000A0C4: 75 EA              jne         1000A0B0
  1000A0C6: A1 D8 31 01 10     mov         eax,dword ptr ds:[100131D8h]
  1000A0CB: 6A 00              push        0
  1000A0CD: 6A 00              push        0
  1000A0CF: 50                 push        eax
  1000A0D0: FF 15 54 C0 00 10  call        dword ptr ds:[1000C054h]    ; KERNEL32.dll!GetCurrentThreadId
  1000A0D6: 50                 push        eax
  1000A0D7: FF 15 1C C1 00 10  call        dword ptr ds:[1000C11Ch]    ; USER32.dll!PostThreadMessageA
  1000A0DD: 8B C7              mov         eax,edi
  1000A0DF: 5F                 pop         edi
  1000A0E0: 5E                 pop         esi
  1000A0E1: 5B                 pop         ebx
  1000A0E2: 83 C4 30           add         esp,30h
  1000A0E5: C2 14 00           ret         14h
  1000A0E8: 90                 nop
  1000A0E9: 90                 nop
  1000A0EA: 90                 nop
  1000A0EB: 90                 nop
  1000A0EC: 90                 nop
  1000A0ED: 90                 nop
  1000A0EE: 90                 nop
  1000A0EF: 90                 nop
  1000A0F0: E9 0B 01 00 00     jmp         1000A200
  1000A0F5: 90                 nop
  1000A0F6: 90                 nop
  1000A0F7: 90                 nop
  1000A0F8: 90                 nop
  1000A0F9: 90                 nop
  1000A0FA: 90                 nop
  1000A0FB: 90                 nop
  1000A0FC: 90                 nop
  1000A0FD: 90                 nop
  1000A0FE: 90                 nop
  1000A0FF: 90                 nop
  1000A100: FF 15 88 C0 00 10  call        dword ptr ds:[1000C088h]    ; KERNEL32.dll!GetLastError
  1000A106: 85 C0              test        eax,eax
  1000A108: 74 0D              je          1000A117
  1000A10A: 7E 10              jle         1000A11C
  1000A10C: 25 FF FF 00 00     and         eax,0FFFFh
  1000A111: 0D 00 00 07 80     or          eax,80070000h
  1000A116: C3                 ret
  1000A117: B8 05 40 00 80     mov         eax,80004005h
  1000A11C: C3                 ret
  1000A11D: 90                 nop
  1000A11E: 90                 nop
  1000A11F: 90                 nop
  1000A120: 56                 push        esi
  1000A121: 8B 74 24 0C        mov         esi,dword ptr [esp+0Ch]
  1000A125: 85 F6              test        esi,esi
  1000A127: 57                 push        edi
  1000A128: 74 06              je          1000A130
  1000A12A: 8B 06              mov         eax,dword ptr [esi]
  1000A12C: 56                 push        esi
  1000A12D: FF 50 04           call        dword ptr [eax+4]
  1000A130: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1000A134: 8B 07              mov         eax,dword ptr [edi]
  1000A136: 85 C0              test        eax,eax
  1000A138: 74 06              je          1000A140
  1000A13A: 8B 08              mov         ecx,dword ptr [eax]
  1000A13C: 50                 push        eax
  1000A13D: FF 51 08           call        dword ptr [ecx+8]
  1000A140: 89 37              mov         dword ptr [edi],esi
  1000A142: 8B C6              mov         eax,esi
  1000A144: 5F                 pop         edi
  1000A145: 5E                 pop         esi
  1000A146: C3                 ret
  1000A147: 90                 nop
  1000A148: 90                 nop
  1000A149: 90                 nop
  1000A14A: 90                 nop
  1000A14B: 90                 nop
  1000A14C: 90                 nop
  1000A14D: 90                 nop
  1000A14E: 90                 nop
  1000A14F: 90                 nop
  1000A150: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000A154: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000A158: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000A15C: 50                 push        eax
  1000A15D: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000A161: 51                 push        ecx
  1000A162: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000A166: 52                 push        edx
  1000A167: 50                 push        eax
  1000A168: 51                 push        ecx
  1000A169: FF 15 48 C1 00 10  call        dword ptr ds:[1000C148h]    ; WINMM.dll!timeSetEvent
  1000A16F: C3                 ret
  1000A170: 81 EC 94 00 00 00  sub         esp,94h
  1000A176: 8D 44 24 00        lea         eax,[esp]
  1000A17A: C7 44 24 00 94 00  mov         dword ptr [esp],94h
            00 00
  1000A182: 50                 push        eax
  1000A183: FF 15 C0 C0 00 10  call        dword ptr ds:[1000C0C0h]    ; KERNEL32.dll!GetVersionExA
  1000A189: 85 C0              test        eax,eax
  1000A18B: 74 1B              je          1000A1A8
  1000A18D: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A191: 83 F8 05           cmp         eax,5
  1000A194: 77 09              ja          1000A19F
  1000A196: 75 10              jne         1000A1A8
  1000A198: 83 7C 24 08 01     cmp         dword ptr [esp+8],1
  1000A19D: 72 09              jb          1000A1A8
  1000A19F: B0 01              mov         al,1
  1000A1A1: 81 C4 94 00 00 00  add         esp,94h
  1000A1A7: C3                 ret
  1000A1A8: 32 C0              xor         al,al
  1000A1AA: 81 C4 94 00 00 00  add         esp,94h
  1000A1B0: C3                 ret
  1000A1B1: 90                 nop
  1000A1B2: 90                 nop
  1000A1B3: 90                 nop
  1000A1B4: 90                 nop
  1000A1B5: 90                 nop
  1000A1B6: 90                 nop
  1000A1B7: 90                 nop
  1000A1B8: 90                 nop
  1000A1B9: 90                 nop
  1000A1BA: 90                 nop
  1000A1BB: 90                 nop
  1000A1BC: 90                 nop
  1000A1BD: 90                 nop
  1000A1BE: 90                 nop
  1000A1BF: 90                 nop
  1000A1C0: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000A1C4: 8B C1              mov         eax,ecx
  1000A1C6: 33 C9              xor         ecx,ecx
  1000A1C8: 89 08              mov         dword ptr [eax],ecx
  1000A1CA: 89 48 04           mov         dword ptr [eax+4],ecx
  1000A1CD: 89 48 08           mov         dword ptr [eax+8],ecx
  1000A1D0: 89 50 0C           mov         dword ptr [eax+0Ch],edx
  1000A1D3: 89 48 10           mov         dword ptr [eax+10h],ecx
  1000A1D6: 89 48 14           mov         dword ptr [eax+14h],ecx
  1000A1D9: C2 08 00           ret         8
  1000A1DC: 90                 nop
  1000A1DD: 90                 nop
  1000A1DE: 90                 nop
  1000A1DF: 90                 nop
  1000A1E0: 8B C1              mov         eax,ecx
  1000A1E2: 33 C9              xor         ecx,ecx
  1000A1E4: 89 08              mov         dword ptr [eax],ecx
  1000A1E6: 89 48 04           mov         dword ptr [eax+4],ecx
  1000A1E9: 89 48 08           mov         dword ptr [eax+8],ecx
  1000A1EC: C7 40 0C 0A 00 00  mov         dword ptr [eax+0Ch],0Ah
            00
  1000A1F3: 89 48 10           mov         dword ptr [eax+10h],ecx
  1000A1F6: 89 48 14           mov         dword ptr [eax+14h],ecx
  1000A1F9: C2 04 00           ret         4
  1000A1FC: 90                 nop
  1000A1FD: 90                 nop
  1000A1FE: 90                 nop
  1000A1FF: 90                 nop
  1000A200: 6A FF              push        0FFFFFFFFh
  1000A202: 68 7B BE 00 10     push        1000BE7Bh
  1000A207: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  1000A20D: 50                 push        eax
  1000A20E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  1000A215: 51                 push        ecx
  1000A216: 56                 push        esi
  1000A217: 8B F1              mov         esi,ecx
  1000A219: 89 74 24 04        mov         dword ptr [esp+4],esi
  1000A21D: C7 44 24 10 00 00  mov         dword ptr [esp+10h],0
            00 00
  1000A225: E8 36 00 00 00     call        1000A260
  1000A22A: 8B 76 14           mov         esi,dword ptr [esi+14h]
  1000A22D: C7 44 24 10 FF FF  mov         dword ptr [esp+10h],0FFFFFFFFh
            FF FF
  1000A235: 85 F6              test        esi,esi
  1000A237: 74 12              je          1000A24B
  1000A239: 8B C6              mov         eax,esi
  1000A23B: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000A23E: 50                 push        eax
  1000A23F: E8 AC 11 00 00     call        1000B3F0
  1000A244: 83 C4 04           add         esp,4
  1000A247: 85 F6              test        esi,esi
  1000A249: 75 EE              jne         1000A239
  1000A24B: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000A24F: 5E                 pop         esi
  1000A250: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  1000A257: 83 C4 10           add         esp,10h
  1000A25A: C3                 ret
  1000A25B: 90                 nop
  1000A25C: 90                 nop
  1000A25D: 90                 nop
  1000A25E: 90                 nop
  1000A25F: 90                 nop
  1000A260: 56                 push        esi
  1000A261: 57                 push        edi
  1000A262: 8B F9              mov         edi,ecx
  1000A264: 8B 37              mov         esi,dword ptr [edi]
  1000A266: 85 F6              test        esi,esi
  1000A268: 74 12              je          1000A27C
  1000A26A: 8B C6              mov         eax,esi
  1000A26C: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000A26F: 50                 push        eax
  1000A270: E8 7B 11 00 00     call        1000B3F0
  1000A275: 83 C4 04           add         esp,4
  1000A278: 85 F6              test        esi,esi
  1000A27A: 75 EE              jne         1000A26A
  1000A27C: C7 47 08 00 00 00  mov         dword ptr [edi+8],0
            00
  1000A283: C7 47 04 00 00 00  mov         dword ptr [edi+4],0
            00
  1000A28A: C7 07 00 00 00 00  mov         dword ptr [edi],0
  1000A290: 5F                 pop         edi
  1000A291: 5E                 pop         esi
  1000A292: C3                 ret
  1000A293: 90                 nop
  1000A294: 90                 nop
  1000A295: 90                 nop
  1000A296: 90                 nop
  1000A297: 90                 nop
  1000A298: 90                 nop
  1000A299: 90                 nop
  1000A29A: 90                 nop
  1000A29B: 90                 nop
  1000A29C: 90                 nop
  1000A29D: 90                 nop
  1000A29E: 90                 nop
  1000A29F: 90                 nop
  1000A2A0: 8B 01              mov         eax,dword ptr [ecx]
  1000A2A2: C3                 ret
  1000A2A3: 90                 nop
  1000A2A4: 90                 nop
  1000A2A5: 90                 nop
  1000A2A6: 90                 nop
  1000A2A7: 90                 nop
  1000A2A8: 90                 nop
  1000A2A9: 90                 nop
  1000A2AA: 90                 nop
  1000A2AB: 90                 nop
  1000A2AC: 90                 nop
  1000A2AD: 90                 nop
  1000A2AE: 90                 nop
  1000A2AF: 90                 nop
  1000A2B0: 8B 41 04           mov         eax,dword ptr [ecx+4]
  1000A2B3: C3                 ret
  1000A2B4: 90                 nop
  1000A2B5: 90                 nop
  1000A2B6: 90                 nop
  1000A2B7: 90                 nop
  1000A2B8: 90                 nop
  1000A2B9: 90                 nop
  1000A2BA: 90                 nop
  1000A2BB: 90                 nop
  1000A2BC: 90                 nop
  1000A2BD: 90                 nop
  1000A2BE: 90                 nop
  1000A2BF: 90                 nop
  1000A2C0: 8B 41 08           mov         eax,dword ptr [ecx+8]
  1000A2C3: C3                 ret
  1000A2C4: 90                 nop
  1000A2C5: 90                 nop
  1000A2C6: 90                 nop
  1000A2C7: 90                 nop
  1000A2C8: 90                 nop
  1000A2C9: 90                 nop
  1000A2CA: 90                 nop
  1000A2CB: 90                 nop
  1000A2CC: 90                 nop
  1000A2CD: 90                 nop
  1000A2CE: 90                 nop
  1000A2CF: 90                 nop
  1000A2D0: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000A2D4: 8B 01              mov         eax,dword ptr [ecx]
  1000A2D6: 85 C0              test        eax,eax
  1000A2D8: 75 03              jne         1000A2DD
  1000A2DA: C2 04 00           ret         4
  1000A2DD: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A2E0: 89 11              mov         dword ptr [ecx],edx
  1000A2E2: 8B 40 08           mov         eax,dword ptr [eax+8]
  1000A2E5: C2 04 00           ret         4
  1000A2E8: 90                 nop
  1000A2E9: 90                 nop
  1000A2EA: 90                 nop
  1000A2EB: 90                 nop
  1000A2EC: 90                 nop
  1000A2ED: 90                 nop
  1000A2EE: 90                 nop
  1000A2EF: 90                 nop
  1000A2F0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A2F4: 85 C0              test        eax,eax
  1000A2F6: 75 03              jne         1000A2FB
  1000A2F8: C2 04 00           ret         4
  1000A2FB: 8B 40 08           mov         eax,dword ptr [eax+8]
  1000A2FE: C2 04 00           ret         4
  1000A301: 90                 nop
  1000A302: 90                 nop
  1000A303: 90                 nop
  1000A304: 90                 nop
  1000A305: 90                 nop
  1000A306: 90                 nop
  1000A307: 90                 nop
  1000A308: 90                 nop
  1000A309: 90                 nop
  1000A30A: 90                 nop
  1000A30B: 90                 nop
  1000A30C: 90                 nop
  1000A30D: 90                 nop
  1000A30E: 90                 nop
  1000A30F: 90                 nop
  1000A310: 53                 push        ebx
  1000A311: 56                 push        esi
  1000A312: 57                 push        edi
  1000A313: 8B F9              mov         edi,ecx
  1000A315: E8 86 FF FF FF     call        1000A2A0
  1000A31A: 8B F0              mov         esi,eax
  1000A31C: 85 F6              test        esi,esi
  1000A31E: 74 1F              je          1000A33F
  1000A320: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1000A324: 56                 push        esi
  1000A325: 8B CF              mov         ecx,edi
  1000A327: E8 C4 FF FF FF     call        1000A2F0
  1000A32C: 3B C3              cmp         eax,ebx
  1000A32E: 74 17              je          1000A347
  1000A330: 85 F6              test        esi,esi
  1000A332: 75 04              jne         1000A338
  1000A334: 8B 37              mov         esi,dword ptr [edi]
  1000A336: EB 03              jmp         1000A33B
  1000A338: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000A33B: 85 F6              test        esi,esi
  1000A33D: 75 E5              jne         1000A324
  1000A33F: 5F                 pop         edi
  1000A340: 5E                 pop         esi
  1000A341: 33 C0              xor         eax,eax
  1000A343: 5B                 pop         ebx
  1000A344: C2 04 00           ret         4
  1000A347: 8B C6              mov         eax,esi
  1000A349: 5F                 pop         edi
  1000A34A: 5E                 pop         esi
  1000A34B: 5B                 pop         ebx
  1000A34C: C2 04 00           ret         4
  1000A34F: 90                 nop
  1000A350: 8B 01              mov         eax,dword ptr [ecx]
  1000A352: 50                 push        eax
  1000A353: E8 18 00 00 00     call        1000A370
  1000A358: C3                 ret
  1000A359: 90                 nop
  1000A35A: 90                 nop
  1000A35B: 90                 nop
  1000A35C: 90                 nop
  1000A35D: 90                 nop
  1000A35E: 90                 nop
  1000A35F: 90                 nop
  1000A360: 8B 41 04           mov         eax,dword ptr [ecx+4]
  1000A363: 50                 push        eax
  1000A364: E8 07 00 00 00     call        1000A370
  1000A369: C3                 ret
  1000A36A: 90                 nop
  1000A36B: 90                 nop
  1000A36C: 90                 nop
  1000A36D: 90                 nop
  1000A36E: 90                 nop
  1000A36F: 90                 nop
  1000A370: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000A374: 56                 push        esi
  1000A375: 85 C0              test        eax,eax
  1000A377: 8B F1              mov         esi,ecx
  1000A379: 75 04              jne         1000A37F
  1000A37B: 5E                 pop         esi
  1000A37C: C2 04 00           ret         4
  1000A37F: 8B 08              mov         ecx,dword ptr [eax]
  1000A381: 85 C9              test        ecx,ecx
  1000A383: 75 07              jne         1000A38C
  1000A385: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1000A388: 89 0E              mov         dword ptr [esi],ecx
  1000A38A: EB 06              jmp         1000A392
  1000A38C: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A38F: 89 51 04           mov         dword ptr [ecx+4],edx
  1000A392: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1000A395: 85 C9              test        ecx,ecx
  1000A397: 75 07              jne         1000A3A0
  1000A399: 8B 08              mov         ecx,dword ptr [eax]
  1000A39B: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000A39E: EB 04              jmp         1000A3A4
  1000A3A0: 8B 10              mov         edx,dword ptr [eax]
  1000A3A2: 89 11              mov         dword ptr [ecx],edx
  1000A3A4: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1000A3A7: 8B 56 0C           mov         edx,dword ptr [esi+0Ch]
  1000A3AA: 57                 push        edi
  1000A3AB: 8B 78 08           mov         edi,dword ptr [eax+8]
  1000A3AE: 3B CA              cmp         ecx,edx
  1000A3B0: 7D 1E              jge         1000A3D0
  1000A3B2: 8B 56 14           mov         edx,dword ptr [esi+14h]
  1000A3B5: 89 50 04           mov         dword ptr [eax+4],edx
  1000A3B8: 89 46 14           mov         dword ptr [esi+14h],eax
  1000A3BB: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1000A3BE: 40                 inc         eax
  1000A3BF: 89 46 10           mov         dword ptr [esi+10h],eax
  1000A3C2: 8B 46 08           mov         eax,dword ptr [esi+8]
  1000A3C5: 48                 dec         eax
  1000A3C6: 89 46 08           mov         dword ptr [esi+8],eax
  1000A3C9: 8B C7              mov         eax,edi
  1000A3CB: 5F                 pop         edi
  1000A3CC: 5E                 pop         esi
  1000A3CD: C2 04 00           ret         4
  1000A3D0: 50                 push        eax
  1000A3D1: E8 1A 10 00 00     call        1000B3F0
  1000A3D6: 8B 46 08           mov         eax,dword ptr [esi+8]
  1000A3D9: 83 C4 04           add         esp,4
  1000A3DC: 48                 dec         eax
  1000A3DD: 89 46 08           mov         dword ptr [esi+8],eax
  1000A3E0: 8B C7              mov         eax,edi
  1000A3E2: 5F                 pop         edi
  1000A3E3: 5E                 pop         esi
  1000A3E4: C2 04 00           ret         4
  1000A3E7: 90                 nop
  1000A3E8: 90                 nop
  1000A3E9: 90                 nop
  1000A3EA: 90                 nop
  1000A3EB: 90                 nop
  1000A3EC: 90                 nop
  1000A3ED: 90                 nop
  1000A3EE: 90                 nop
  1000A3EF: 90                 nop
  1000A3F0: 56                 push        esi
  1000A3F1: 8B F1              mov         esi,ecx
  1000A3F3: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1000A3F6: 85 C0              test        eax,eax
  1000A3F8: 74 11              je          1000A40B
  1000A3FA: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1000A3FD: 89 4E 14           mov         dword ptr [esi+14h],ecx
  1000A400: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1000A403: 49                 dec         ecx
  1000A404: 85 C0              test        eax,eax
  1000A406: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1000A409: 75 12              jne         1000A41D
  1000A40B: 6A 0C              push        0Ch
  1000A40D: E8 E4 0F 00 00     call        1000B3F6
  1000A412: 83 C4 04           add         esp,4
  1000A415: 85 C0              test        eax,eax
  1000A417: 75 04              jne         1000A41D
  1000A419: 5E                 pop         esi
  1000A41A: C2 04 00           ret         4
  1000A41D: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000A421: 89 50 08           mov         dword ptr [eax+8],edx
  1000A424: C7 40 04 00 00 00  mov         dword ptr [eax+4],0
            00
  1000A42B: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000A42E: 89 08              mov         dword ptr [eax],ecx
  1000A430: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000A433: 85 C9              test        ecx,ecx
  1000A435: 75 10              jne         1000A447
  1000A437: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000A43A: 89 06              mov         dword ptr [esi],eax
  1000A43C: 41                 inc         ecx
  1000A43D: 89 46 04           mov         dword ptr [esi+4],eax
  1000A440: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000A443: 5E                 pop         esi
  1000A444: C2 04 00           ret         4
  1000A447: 89 41 04           mov         dword ptr [ecx+4],eax
  1000A44A: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000A44D: 41                 inc         ecx
  1000A44E: 89 46 04           mov         dword ptr [esi+4],eax
  1000A451: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000A454: 5E                 pop         esi
  1000A455: C2 04 00           ret         4
  1000A458: 90                 nop
  1000A459: 90                 nop
  1000A45A: 90                 nop
  1000A45B: 90                 nop
  1000A45C: 90                 nop
  1000A45D: 90                 nop
  1000A45E: 90                 nop
  1000A45F: 90                 nop
  1000A460: 56                 push        esi
  1000A461: 8B F1              mov         esi,ecx
  1000A463: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1000A466: 85 C0              test        eax,eax
  1000A468: 74 11              je          1000A47B
  1000A46A: 8B 48 04           mov         ecx,dword ptr [eax+4]
  1000A46D: 89 4E 14           mov         dword ptr [esi+14h],ecx
  1000A470: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1000A473: 49                 dec         ecx
  1000A474: 85 C0              test        eax,eax
  1000A476: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1000A479: 75 12              jne         1000A48D
  1000A47B: 6A 0C              push        0Ch
  1000A47D: E8 74 0F 00 00     call        1000B3F6
  1000A482: 83 C4 04           add         esp,4
  1000A485: 85 C0              test        eax,eax
  1000A487: 75 04              jne         1000A48D
  1000A489: 5E                 pop         esi
  1000A48A: C2 04 00           ret         4
  1000A48D: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000A491: 89 50 08           mov         dword ptr [eax+8],edx
  1000A494: C7 00 00 00 00 00  mov         dword ptr [eax],0
  1000A49A: 8B 0E              mov         ecx,dword ptr [esi]
  1000A49C: 89 48 04           mov         dword ptr [eax+4],ecx
  1000A49F: 8B 0E              mov         ecx,dword ptr [esi]
  1000A4A1: 85 C9              test        ecx,ecx
  1000A4A3: 75 10              jne         1000A4B5
  1000A4A5: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000A4A8: 89 46 04           mov         dword ptr [esi+4],eax
  1000A4AB: 41                 inc         ecx
  1000A4AC: 89 06              mov         dword ptr [esi],eax
  1000A4AE: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000A4B1: 5E                 pop         esi
  1000A4B2: C2 04 00           ret         4
  1000A4B5: 89 01              mov         dword ptr [ecx],eax
  1000A4B7: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000A4BA: 41                 inc         ecx
  1000A4BB: 89 06              mov         dword ptr [esi],eax
  1000A4BD: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000A4C0: 5E                 pop         esi
  1000A4C1: C2 04 00           ret         4
  1000A4C4: 90                 nop
  1000A4C5: 90                 nop
  1000A4C6: 90                 nop
  1000A4C7: 90                 nop
  1000A4C8: 90                 nop
  1000A4C9: 90                 nop
  1000A4CA: 90                 nop
  1000A4CB: 90                 nop
  1000A4CC: 90                 nop
  1000A4CD: 90                 nop
  1000A4CE: 90                 nop
  1000A4CF: 90                 nop
  1000A4D0: 56                 push        esi
  1000A4D1: 57                 push        edi
  1000A4D2: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1000A4D6: 8B F1              mov         esi,ecx
  1000A4D8: 8B CF              mov         ecx,edi
  1000A4DA: E8 C1 FD FF FF     call        1000A2A0
  1000A4DF: 85 C0              test        eax,eax
  1000A4E1: 89 44 24 0C        mov         dword ptr [esp+0Ch],eax
  1000A4E5: 74 20              je          1000A507
  1000A4E7: 8D 44 24 0C        lea         eax,[esp+0Ch]
  1000A4EB: 8B CF              mov         ecx,edi
  1000A4ED: 50                 push        eax
  1000A4EE: E8 DD FD FF FF     call        1000A2D0
  1000A4F3: 50                 push        eax
  1000A4F4: 8B CE              mov         ecx,esi
  1000A4F6: E8 F5 FE FF FF     call        1000A3F0
  1000A4FB: 85 C0              test        eax,eax
  1000A4FD: 74 12              je          1000A511
  1000A4FF: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000A503: 85 C0              test        eax,eax
  1000A505: 75 E0              jne         1000A4E7
  1000A507: 5F                 pop         edi
  1000A508: B8 01 00 00 00     mov         eax,1
  1000A50D: 5E                 pop         esi
  1000A50E: C2 04 00           ret         4
  1000A511: 5F                 pop         edi
  1000A512: 33 C0              xor         eax,eax
  1000A514: 5E                 pop         esi
  1000A515: C2 04 00           ret         4
  1000A518: 90                 nop
  1000A519: 90                 nop
  1000A51A: 90                 nop
  1000A51B: 90                 nop
  1000A51C: 90                 nop
  1000A51D: 90                 nop
  1000A51E: 90                 nop
  1000A51F: 90                 nop
  1000A520: 53                 push        ebx
  1000A521: 56                 push        esi
  1000A522: 57                 push        edi
  1000A523: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1000A527: 8B D9              mov         ebx,ecx
  1000A529: 8B CF              mov         ecx,edi
  1000A52B: E8 80 FD FF FF     call        1000A2B0
  1000A530: 8B F0              mov         esi,eax
  1000A532: 85 F6              test        esi,esi
  1000A534: 74 23              je          1000A559
  1000A536: 56                 push        esi
  1000A537: 8B CF              mov         ecx,edi
  1000A539: E8 B2 FD FF FF     call        1000A2F0
  1000A53E: 50                 push        eax
  1000A53F: 8B CB              mov         ecx,ebx
  1000A541: E8 1A FF FF FF     call        1000A460
  1000A546: 85 C0              test        eax,eax
  1000A548: 74 1A              je          1000A564
  1000A54A: 85 F6              test        esi,esi
  1000A54C: 75 05              jne         1000A553
  1000A54E: 8B 77 04           mov         esi,dword ptr [edi+4]
  1000A551: EB 02              jmp         1000A555
  1000A553: 8B 36              mov         esi,dword ptr [esi]
  1000A555: 85 F6              test        esi,esi
  1000A557: 75 DD              jne         1000A536
  1000A559: 5F                 pop         edi
  1000A55A: 5E                 pop         esi
  1000A55B: B8 01 00 00 00     mov         eax,1
  1000A560: 5B                 pop         ebx
  1000A561: C2 04 00           ret         4
  1000A564: 5F                 pop         edi
  1000A565: 5E                 pop         esi
  1000A566: 33 C0              xor         eax,eax
  1000A568: 5B                 pop         ebx
  1000A569: C2 04 00           ret         4
  1000A56C: 90                 nop
  1000A56D: 90                 nop
  1000A56E: 90                 nop
  1000A56F: 90                 nop
  1000A570: 56                 push        esi
  1000A571: 57                 push        edi
  1000A572: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1000A576: 8B F1              mov         esi,ecx
  1000A578: 85 FF              test        edi,edi
  1000A57A: 75 0F              jne         1000A58B
  1000A57C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000A580: 50                 push        eax
  1000A581: E8 DA FE FF FF     call        1000A460
  1000A586: 5F                 pop         edi
  1000A587: 5E                 pop         esi
  1000A588: C2 08 00           ret         8
  1000A58B: 3B 7E 04           cmp         edi,dword ptr [esi+4]
  1000A58E: 75 11              jne         1000A5A1
  1000A590: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000A594: 51                 push        ecx
  1000A595: 8B CE              mov         ecx,esi
  1000A597: E8 54 FE FF FF     call        1000A3F0
  1000A59C: 5F                 pop         edi
  1000A59D: 5E                 pop         esi
  1000A59E: C2 08 00           ret         8
  1000A5A1: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1000A5A4: 85 C0              test        eax,eax
  1000A5A6: 74 11              je          1000A5B9
  1000A5A8: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1000A5AB: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A5AE: 49                 dec         ecx
  1000A5AF: 89 56 14           mov         dword ptr [esi+14h],edx
  1000A5B2: 85 C0              test        eax,eax
  1000A5B4: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1000A5B7: 75 13              jne         1000A5CC
  1000A5B9: 6A 0C              push        0Ch
  1000A5BB: E8 36 0E 00 00     call        1000B3F6
  1000A5C0: 83 C4 04           add         esp,4
  1000A5C3: 85 C0              test        eax,eax
  1000A5C5: 75 05              jne         1000A5CC
  1000A5C7: 5F                 pop         edi
  1000A5C8: 5E                 pop         esi
  1000A5C9: C2 08 00           ret         8
  1000A5CC: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000A5D0: 89 48 08           mov         dword ptr [eax+8],ecx
  1000A5D3: 8B 4F 04           mov         ecx,dword ptr [edi+4]
  1000A5D6: 89 38              mov         dword ptr [eax],edi
  1000A5D8: 89 48 04           mov         dword ptr [eax+4],ecx
  1000A5DB: 89 01              mov         dword ptr [ecx],eax
  1000A5DD: 89 47 04           mov         dword ptr [edi+4],eax
  1000A5E0: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000A5E3: 5F                 pop         edi
  1000A5E4: 41                 inc         ecx
  1000A5E5: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000A5E8: 5E                 pop         esi
  1000A5E9: C2 08 00           ret         8
  1000A5EC: 90                 nop
  1000A5ED: 90                 nop
  1000A5EE: 90                 nop
  1000A5EF: 90                 nop
  1000A5F0: 53                 push        ebx
  1000A5F1: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  1000A5F5: 55                 push        ebp
  1000A5F6: 8B E9              mov         ebp,ecx
  1000A5F8: 56                 push        esi
  1000A5F9: 57                 push        edi
  1000A5FA: 8B CB              mov         ecx,ebx
  1000A5FC: E8 9F FC FF FF     call        1000A2A0
  1000A601: 8B F0              mov         esi,eax
  1000A603: 85 F6              test        esi,esi
  1000A605: 74 2A              je          1000A631
  1000A607: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1000A60B: 56                 push        esi
  1000A60C: 8B CB              mov         ecx,ebx
  1000A60E: E8 DD FC FF FF     call        1000A2F0
  1000A613: 50                 push        eax
  1000A614: 57                 push        edi
  1000A615: 8B CD              mov         ecx,ebp
  1000A617: E8 54 FF FF FF     call        1000A570
  1000A61C: 8B F8              mov         edi,eax
  1000A61E: 85 FF              test        edi,edi
  1000A620: 74 1B              je          1000A63D
  1000A622: 85 F6              test        esi,esi
  1000A624: 75 04              jne         1000A62A
  1000A626: 8B 33              mov         esi,dword ptr [ebx]
  1000A628: EB 03              jmp         1000A62D
  1000A62A: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000A62D: 85 F6              test        esi,esi
  1000A62F: 75 DA              jne         1000A60B
  1000A631: 5F                 pop         edi
  1000A632: 5E                 pop         esi
  1000A633: 5D                 pop         ebp
  1000A634: B8 01 00 00 00     mov         eax,1
  1000A639: 5B                 pop         ebx
  1000A63A: C2 08 00           ret         8
  1000A63D: 5F                 pop         edi
  1000A63E: 5E                 pop         esi
  1000A63F: 5D                 pop         ebp
  1000A640: 33 C0              xor         eax,eax
  1000A642: 5B                 pop         ebx
  1000A643: C2 08 00           ret         8
  1000A646: 90                 nop
  1000A647: 90                 nop
  1000A648: 90                 nop
  1000A649: 90                 nop
  1000A64A: 90                 nop
  1000A64B: 90                 nop
  1000A64C: 90                 nop
  1000A64D: 90                 nop
  1000A64E: 90                 nop
  1000A64F: 90                 nop
  1000A650: 56                 push        esi
  1000A651: 57                 push        edi
  1000A652: 8B 7C 24 0C        mov         edi,dword ptr [esp+0Ch]
  1000A656: 8B F1              mov         esi,ecx
  1000A658: 85 FF              test        edi,edi
  1000A65A: 75 0F              jne         1000A66B
  1000A65C: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000A660: 50                 push        eax
  1000A661: E8 8A FD FF FF     call        1000A3F0
  1000A666: 5F                 pop         edi
  1000A667: 5E                 pop         esi
  1000A668: C2 08 00           ret         8
  1000A66B: 3B 3E              cmp         edi,dword ptr [esi]
  1000A66D: 75 11              jne         1000A680
  1000A66F: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000A673: 51                 push        ecx
  1000A674: 8B CE              mov         ecx,esi
  1000A676: E8 E5 FD FF FF     call        1000A460
  1000A67B: 5F                 pop         edi
  1000A67C: 5E                 pop         esi
  1000A67D: C2 08 00           ret         8
  1000A680: 8B 46 14           mov         eax,dword ptr [esi+14h]
  1000A683: 85 C0              test        eax,eax
  1000A685: 74 11              je          1000A698
  1000A687: 8B 4E 10           mov         ecx,dword ptr [esi+10h]
  1000A68A: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A68D: 49                 dec         ecx
  1000A68E: 89 56 14           mov         dword ptr [esi+14h],edx
  1000A691: 85 C0              test        eax,eax
  1000A693: 89 4E 10           mov         dword ptr [esi+10h],ecx
  1000A696: 75 13              jne         1000A6AB
  1000A698: 6A 0C              push        0Ch
  1000A69A: E8 57 0D 00 00     call        1000B3F6
  1000A69F: 83 C4 04           add         esp,4
  1000A6A2: 85 C0              test        eax,eax
  1000A6A4: 75 05              jne         1000A6AB
  1000A6A6: 5F                 pop         edi
  1000A6A7: 5E                 pop         esi
  1000A6A8: C2 08 00           ret         8
  1000A6AB: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000A6AF: 89 48 08           mov         dword ptr [eax+8],ecx
  1000A6B2: 8B 0F              mov         ecx,dword ptr [edi]
  1000A6B4: 89 08              mov         dword ptr [eax],ecx
  1000A6B6: 89 78 04           mov         dword ptr [eax+4],edi
  1000A6B9: 89 07              mov         dword ptr [edi],eax
  1000A6BB: 89 41 04           mov         dword ptr [ecx+4],eax
  1000A6BE: 8B 4E 08           mov         ecx,dword ptr [esi+8]
  1000A6C1: 5F                 pop         edi
  1000A6C2: 41                 inc         ecx
  1000A6C3: 89 4E 08           mov         dword ptr [esi+8],ecx
  1000A6C6: 5E                 pop         esi
  1000A6C7: C2 08 00           ret         8
  1000A6CA: 90                 nop
  1000A6CB: 90                 nop
  1000A6CC: 90                 nop
  1000A6CD: 90                 nop
  1000A6CE: 90                 nop
  1000A6CF: 90                 nop
  1000A6D0: 53                 push        ebx
  1000A6D1: 8B 5C 24 0C        mov         ebx,dword ptr [esp+0Ch]
  1000A6D5: 55                 push        ebp
  1000A6D6: 8B E9              mov         ebp,ecx
  1000A6D8: 56                 push        esi
  1000A6D9: 57                 push        edi
  1000A6DA: 8B CB              mov         ecx,ebx
  1000A6DC: E8 CF FB FF FF     call        1000A2B0
  1000A6E1: 8B F0              mov         esi,eax
  1000A6E3: 85 F6              test        esi,esi
  1000A6E5: 74 2A              je          1000A711
  1000A6E7: 8B 7C 24 14        mov         edi,dword ptr [esp+14h]
  1000A6EB: 56                 push        esi
  1000A6EC: 8B CB              mov         ecx,ebx
  1000A6EE: E8 FD FB FF FF     call        1000A2F0
  1000A6F3: 50                 push        eax
  1000A6F4: 57                 push        edi
  1000A6F5: 8B CD              mov         ecx,ebp
  1000A6F7: E8 54 FF FF FF     call        1000A650
  1000A6FC: 8B F8              mov         edi,eax
  1000A6FE: 85 FF              test        edi,edi
  1000A700: 74 1B              je          1000A71D
  1000A702: 85 F6              test        esi,esi
  1000A704: 75 05              jne         1000A70B
  1000A706: 8B 73 04           mov         esi,dword ptr [ebx+4]
  1000A709: EB 02              jmp         1000A70D
  1000A70B: 8B 36              mov         esi,dword ptr [esi]
  1000A70D: 85 F6              test        esi,esi
  1000A70F: 75 DA              jne         1000A6EB
  1000A711: 5F                 pop         edi
  1000A712: 5E                 pop         esi
  1000A713: 5D                 pop         ebp
  1000A714: B8 01 00 00 00     mov         eax,1
  1000A719: 5B                 pop         ebx
  1000A71A: C2 08 00           ret         8
  1000A71D: 5F                 pop         edi
  1000A71E: 5E                 pop         esi
  1000A71F: 5D                 pop         ebp
  1000A720: 33 C0              xor         eax,eax
  1000A722: 5B                 pop         ebx
  1000A723: C2 08 00           ret         8
  1000A726: 90                 nop
  1000A727: 90                 nop
  1000A728: 90                 nop
  1000A729: 90                 nop
  1000A72A: 90                 nop
  1000A72B: 90                 nop
  1000A72C: 90                 nop
  1000A72D: 90                 nop
  1000A72E: 90                 nop
  1000A72F: 90                 nop
  1000A730: 56                 push        esi
  1000A731: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000A735: 85 F6              test        esi,esi
  1000A737: 75 09              jne         1000A742
  1000A739: B8 01 00 00 00     mov         eax,1
  1000A73E: 5E                 pop         esi
  1000A73F: C2 08 00           ret         8
  1000A742: 57                 push        edi
  1000A743: 8B C6              mov         eax,esi
  1000A745: 33 FF              xor         edi,edi
  1000A747: 8B 00              mov         eax,dword ptr [eax]
  1000A749: 47                 inc         edi
  1000A74A: 85 C0              test        eax,eax
  1000A74C: 75 F9              jne         1000A747
  1000A74E: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000A752: 55                 push        ebp
  1000A753: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A756: 85 D2              test        edx,edx
  1000A758: 74 05              je          1000A75F
  1000A75A: 8B 29              mov         ebp,dword ptr [ecx]
  1000A75C: 89 6A 04           mov         dword ptr [edx+4],ebp
  1000A75F: 8B 11              mov         edx,dword ptr [ecx]
  1000A761: 85 D2              test        edx,edx
  1000A763: 74 05              je          1000A76A
  1000A765: 8B 68 04           mov         ebp,dword ptr [eax+4]
  1000A768: 89 2A              mov         dword ptr [edx],ebp
  1000A76A: 8B 10              mov         edx,dword ptr [eax]
  1000A76C: 5D                 pop         ebp
  1000A76D: 85 D2              test        edx,edx
  1000A76F: 75 04              jne         1000A775
  1000A771: 8B 11              mov         edx,dword ptr [ecx]
  1000A773: 89 10              mov         dword ptr [eax],edx
  1000A775: 8B 56 04           mov         edx,dword ptr [esi+4]
  1000A778: 85 D2              test        edx,edx
  1000A77A: 89 11              mov         dword ptr [ecx],edx
  1000A77C: 75 03              jne         1000A781
  1000A77E: 89 51 04           mov         dword ptr [ecx+4],edx
  1000A781: 89 70 04           mov         dword ptr [eax+4],esi
  1000A784: 8B 11              mov         edx,dword ptr [ecx]
  1000A786: 85 D2              test        edx,edx
  1000A788: 74 06              je          1000A790
  1000A78A: C7 02 00 00 00 00  mov         dword ptr [edx],0
  1000A790: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1000A797: 8B 51 08           mov         edx,dword ptr [ecx+8]
  1000A79A: 2B D7              sub         edx,edi
  1000A79C: 89 51 08           mov         dword ptr [ecx+8],edx
  1000A79F: 8B 48 08           mov         ecx,dword ptr [eax+8]
  1000A7A2: 03 CF              add         ecx,edi
  1000A7A4: 5F                 pop         edi
  1000A7A5: 89 48 08           mov         dword ptr [eax+8],ecx
  1000A7A8: B8 01 00 00 00     mov         eax,1
  1000A7AD: 5E                 pop         esi
  1000A7AE: C2 08 00           ret         8
  1000A7B1: 90                 nop
  1000A7B2: 90                 nop
  1000A7B3: 90                 nop
  1000A7B4: 90                 nop
  1000A7B5: 90                 nop
  1000A7B6: 90                 nop
  1000A7B7: 90                 nop
  1000A7B8: 90                 nop
  1000A7B9: 90                 nop
  1000A7BA: 90                 nop
  1000A7BB: 90                 nop
  1000A7BC: 90                 nop
  1000A7BD: 90                 nop
  1000A7BE: 90                 nop
  1000A7BF: 90                 nop
  1000A7C0: 56                 push        esi
  1000A7C1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000A7C5: 85 F6              test        esi,esi
  1000A7C7: 75 09              jne         1000A7D2
  1000A7C9: B8 01 00 00 00     mov         eax,1
  1000A7CE: 5E                 pop         esi
  1000A7CF: C2 08 00           ret         8
  1000A7D2: 57                 push        edi
  1000A7D3: 8B C6              mov         eax,esi
  1000A7D5: 33 FF              xor         edi,edi
  1000A7D7: 8B 40 04           mov         eax,dword ptr [eax+4]
  1000A7DA: 47                 inc         edi
  1000A7DB: 85 C0              test        eax,eax
  1000A7DD: 75 F8              jne         1000A7D7
  1000A7DF: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000A7E3: 53                 push        ebx
  1000A7E4: 8B 10              mov         edx,dword ptr [eax]
  1000A7E6: 85 D2              test        edx,edx
  1000A7E8: 74 05              je          1000A7EF
  1000A7EA: 8B 59 04           mov         ebx,dword ptr [ecx+4]
  1000A7ED: 89 1A              mov         dword ptr [edx],ebx
  1000A7EF: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1000A7F2: 85 D2              test        edx,edx
  1000A7F4: 74 05              je          1000A7FB
  1000A7F6: 8B 18              mov         ebx,dword ptr [eax]
  1000A7F8: 89 5A 04           mov         dword ptr [edx+4],ebx
  1000A7FB: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A7FE: 5B                 pop         ebx
  1000A7FF: 85 D2              test        edx,edx
  1000A801: 75 06              jne         1000A809
  1000A803: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1000A806: 89 50 04           mov         dword ptr [eax+4],edx
  1000A809: 8B 16              mov         edx,dword ptr [esi]
  1000A80B: 85 D2              test        edx,edx
  1000A80D: 89 51 04           mov         dword ptr [ecx+4],edx
  1000A810: 75 02              jne         1000A814
  1000A812: 89 11              mov         dword ptr [ecx],edx
  1000A814: 89 30              mov         dword ptr [eax],esi
  1000A816: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1000A819: 85 D2              test        edx,edx
  1000A81B: 74 07              je          1000A824
  1000A81D: C7 42 04 00 00 00  mov         dword ptr [edx+4],0
            00
  1000A824: C7 06 00 00 00 00  mov         dword ptr [esi],0
  1000A82A: 8B 51 08           mov         edx,dword ptr [ecx+8]
  1000A82D: 2B D7              sub         edx,edi
  1000A82F: 89 51 08           mov         dword ptr [ecx+8],edx
  1000A832: 8B 48 08           mov         ecx,dword ptr [eax+8]
  1000A835: 03 CF              add         ecx,edi
  1000A837: 5F                 pop         edi
  1000A838: 89 48 08           mov         dword ptr [eax+8],ecx
  1000A83B: B8 01 00 00 00     mov         eax,1
  1000A840: 5E                 pop         esi
  1000A841: C2 08 00           ret         8
  1000A844: 90                 nop
  1000A845: 90                 nop
  1000A846: 90                 nop
  1000A847: 90                 nop
  1000A848: 90                 nop
  1000A849: 90                 nop
  1000A84A: 90                 nop
  1000A84B: 90                 nop
  1000A84C: 90                 nop
  1000A84D: 90                 nop
  1000A84E: 90                 nop
  1000A84F: 90                 nop
  1000A850: 8B 01              mov         eax,dword ptr [ecx]
  1000A852: 85 C0              test        eax,eax
  1000A854: 74 12              je          1000A868
  1000A856: 56                 push        esi
  1000A857: 8B 30              mov         esi,dword ptr [eax]
  1000A859: 8B 50 04           mov         edx,dword ptr [eax+4]
  1000A85C: 89 70 04           mov         dword ptr [eax+4],esi
  1000A85F: 89 10              mov         dword ptr [eax],edx
  1000A861: 85 D2              test        edx,edx
  1000A863: 8B C2              mov         eax,edx
  1000A865: 75 F0              jne         1000A857
  1000A867: 5E                 pop         esi
  1000A868: 8B 01              mov         eax,dword ptr [ecx]
  1000A86A: 8B 51 04           mov         edx,dword ptr [ecx+4]
  1000A86D: 89 11              mov         dword ptr [ecx],edx
  1000A86F: 89 41 04           mov         dword ptr [ecx+4],eax
  1000A872: C3                 ret
  1000A873: 90                 nop
  1000A874: 90                 nop
  1000A875: 90                 nop
  1000A876: 90                 nop
  1000A877: 90                 nop
  1000A878: 90                 nop
  1000A879: 90                 nop
  1000A87A: 90                 nop
  1000A87B: 90                 nop
  1000A87C: 90                 nop
  1000A87D: 90                 nop
  1000A87E: 90                 nop
  1000A87F: 90                 nop
  1000A880: 56                 push        esi
  1000A881: 8B 71 08           mov         esi,dword ptr [ecx+8]
  1000A884: 85 F6              test        esi,esi
  1000A886: 74 12              je          1000A89A
  1000A888: 8B C6              mov         eax,esi
  1000A88A: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000A88D: 50                 push        eax
  1000A88E: E8 5D 0B 00 00     call        1000B3F0
  1000A893: 83 C4 04           add         esp,4
  1000A896: 85 F6              test        esi,esi
  1000A898: 75 EE              jne         1000A888
  1000A89A: 5E                 pop         esi
  1000A89B: C3                 ret
  1000A89C: 90                 nop
  1000A89D: 90                 nop
  1000A89E: 90                 nop
  1000A89F: 90                 nop
  1000A8A0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000A8A4: 8B 0D 30 31 01 10  mov         ecx,dword ptr ds:[10013130h]
  1000A8AA: 56                 push        esi
  1000A8AB: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000A8AF: 68 00 01 00 00     push        100h
  1000A8B4: 56                 push        esi
  1000A8B5: 50                 push        eax
  1000A8B6: 51                 push        ecx
  1000A8B7: FF 15 2C C1 00 10  call        dword ptr ds:[1000C12Ch]    ; USER32.dll!LoadStringA
  1000A8BD: 85 C0              test        eax,eax
  1000A8BF: B8 DC 31 01 10     mov         eax,100131DCh
  1000A8C4: 74 02              je          1000A8C8
  1000A8C6: 8B C6              mov         eax,esi
  1000A8C8: 5E                 pop         esi
  1000A8C9: C2 08 00           ret         8
  1000A8CC: 90                 nop
  1000A8CD: 90                 nop
  1000A8CE: 90                 nop
  1000A8CF: 90                 nop
  1000A8D0: 81 EC 00 01 00 00  sub         esp,100h
  1000A8D6: 56                 push        esi
  1000A8D7: 8B B4 24 08 01 00  mov         esi,dword ptr [esp+00000108h]
            00
  1000A8DE: 68 00 01 00 00     push        100h
  1000A8E3: 66 C7 06 00 00     mov         word ptr [esi],0
  1000A8E8: A1 34 31 01 10     mov         eax,dword ptr ds:[10013134h]
  1000A8ED: 83 F8 02           cmp         eax,2
  1000A8F0: 75 22              jne         1000A914
  1000A8F2: 8B 84 24 10 01 00  mov         eax,dword ptr [esp+00000110h]
            00
  1000A8F9: 8B 0D 30 31 01 10  mov         ecx,dword ptr ds:[10013130h]
  1000A8FF: 56                 push        esi
  1000A900: 50                 push        eax
  1000A901: 51                 push        ecx
  1000A902: FF 15 30 C1 00 10  call        dword ptr ds:[1000C130h]    ; USER32.dll!LoadStringW
  1000A908: 8B C6              mov         eax,esi
  1000A90A: 5E                 pop         esi
  1000A90B: 81 C4 00 01 00 00  add         esp,100h
  1000A911: C2 08 00           ret         8
  1000A914: 8B 84 24 10 01 00  mov         eax,dword ptr [esp+00000110h]
            00
  1000A91B: 8B 0D 30 31 01 10  mov         ecx,dword ptr ds:[10013130h]
  1000A921: 8D 54 24 08        lea         edx,[esp+8]
  1000A925: 52                 push        edx
  1000A926: 50                 push        eax
  1000A927: 51                 push        ecx
  1000A928: FF 15 2C C1 00 10  call        dword ptr ds:[1000C12Ch]    ; USER32.dll!LoadStringA
  1000A92E: 85 C0              test        eax,eax
  1000A930: 74 17              je          1000A949
  1000A932: 68 00 01 00 00     push        100h
  1000A937: 40                 inc         eax
  1000A938: 56                 push        esi
  1000A939: 8D 54 24 0C        lea         edx,[esp+0Ch]
  1000A93D: 50                 push        eax
  1000A93E: 52                 push        edx
  1000A93F: 6A 00              push        0
  1000A941: 6A 00              push        0
  1000A943: FF 15 84 C0 00 10  call        dword ptr ds:[1000C084h]    ; KERNEL32.dll!MultiByteToWideChar
  1000A949: 8B C6              mov         eax,esi
  1000A94B: 5E                 pop         esi
  1000A94C: 81 C4 00 01 00 00  add         esp,100h
  1000A952: C2 08 00           ret         8
  1000A955: 90                 nop
  1000A956: 90                 nop
  1000A957: 90                 nop
  1000A958: 90                 nop
  1000A959: 90                 nop
  1000A95A: 90                 nop
  1000A95B: 90                 nop
  1000A95C: 90                 nop
  1000A95D: 90                 nop
  1000A95E: 90                 nop
  1000A95F: 90                 nop
  1000A960: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000A964: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  1000A968: 83 EC 10           sub         esp,10h
  1000A96B: 56                 push        esi
  1000A96C: 50                 push        eax
  1000A96D: 51                 push        ecx
  1000A96E: FF 15 40 C1 00 10  call        dword ptr ds:[1000C140h]    ; USER32.dll!GetDesktopWindow
  1000A974: 8B 54 24 20        mov         edx,dword ptr [esp+20h]
  1000A978: 50                 push        eax
  1000A979: A1 30 31 01 10     mov         eax,dword ptr ds:[10013130h]
  1000A97E: 81 E2 FF FF 00 00  and         edx,0FFFFh
  1000A984: 52                 push        edx
  1000A985: 50                 push        eax
  1000A986: FF 15 F8 C0 00 10  call        dword ptr ds:[1000C0F8h]    ; USER32.dll!CreateDialogParamA
  1000A98C: 8B F0              mov         esi,eax
  1000A98E: 85 F6              test        esi,esi
  1000A990: 75 07              jne         1000A999
  1000A992: 5E                 pop         esi
  1000A993: 83 C4 10           add         esp,10h
  1000A996: C2 10 00           ret         10h
  1000A999: 8D 4C 24 04        lea         ecx,[esp+4]
  1000A99D: 51                 push        ecx
  1000A99E: 56                 push        esi
  1000A99F: FF 15 34 C1 00 10  call        dword ptr ds:[1000C134h]    ; USER32.dll!GetWindowRect
  1000A9A5: 56                 push        esi
  1000A9A6: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000A9AA: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000A9AE: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000A9B2: 2B D0              sub         edx,eax
  1000A9B4: 8B 44 24 28        mov         eax,dword ptr [esp+28h]
  1000A9B8: 89 10              mov         dword ptr [eax],edx
  1000A9BA: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000A9BE: 2B CA              sub         ecx,edx
  1000A9C0: 89 48 04           mov         dword ptr [eax+4],ecx
  1000A9C3: FF 15 08 C1 00 10  call        dword ptr ds:[1000C108h]    ; USER32.dll!DestroyWindow
  1000A9C9: B8 01 00 00 00     mov         eax,1
  1000A9CE: 5E                 pop         esi
  1000A9CF: 83 C4 10           add         esp,10h
  1000A9D2: C2 10 00           ret         10h
  1000A9D5: 90                 nop
  1000A9D6: 90                 nop
  1000A9D7: 90                 nop
  1000A9D8: 90                 nop
  1000A9D9: 90                 nop
  1000A9DA: 90                 nop
  1000A9DB: 90                 nop
  1000A9DC: 90                 nop
  1000A9DD: 90                 nop
  1000A9DE: 90                 nop
  1000A9DF: 90                 nop
  1000A9E0: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000A9E4: 56                 push        esi
  1000A9E5: 57                 push        edi
  1000A9E6: B9 04 00 00 00     mov         ecx,4
  1000A9EB: BF A8 EA 00 10     mov         edi,1000EAA8h
  1000A9F0: 8B F0              mov         esi,eax
  1000A9F2: 33 D2              xor         edx,edx
  1000A9F4: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000A9F6: 5F                 pop         edi
  1000A9F7: 5E                 pop         esi
  1000A9F8: 75 15              jne         1000AA0F
  1000A9FA: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000A9FE: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000AA02: 83 C1 FC           add         ecx,0FFFFFFFCh
  1000AA05: 50                 push        eax
  1000AA06: 51                 push        ecx
  1000AA07: E8 A4 D2 FF FF     call        10007CB0
  1000AA0C: C2 0C 00           ret         0Ch
  1000AA0F: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AA13: 52                 push        edx
  1000AA14: 50                 push        eax
  1000AA15: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000AA19: 50                 push        eax
  1000AA1A: E8 E1 D1 FF FF     call        10007C00
  1000AA1F: C2 0C 00           ret         0Ch
  1000AA22: 90                 nop
  1000AA23: 90                 nop
  1000AA24: 90                 nop
  1000AA25: 90                 nop
  1000AA26: 90                 nop
  1000AA27: 90                 nop
  1000AA28: 90                 nop
  1000AA29: 90                 nop
  1000AA2A: 90                 nop
  1000AA2B: 90                 nop
  1000AA2C: 90                 nop
  1000AA2D: 90                 nop
  1000AA2E: 90                 nop
  1000AA2F: 90                 nop
  1000AA30: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AA34: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AA37: 50                 push        eax
  1000AA38: 8B 08              mov         ecx,dword ptr [eax]
  1000AA3A: FF 51 0C           call        dword ptr [ecx+0Ch]
  1000AA3D: C2 04 00           ret         4
  1000AA40: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AA44: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AA48: 52                 push        edx
  1000AA49: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AA4D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AA50: 52                 push        edx
  1000AA51: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AA55: 8B 08              mov         ecx,dword ptr [eax]
  1000AA57: 52                 push        edx
  1000AA58: 50                 push        eax
  1000AA59: FF 51 10           call        dword ptr [ecx+10h]
  1000AA5C: C2 10 00           ret         10h
  1000AA5F: 90                 nop
  1000AA60: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AA64: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AA68: 52                 push        edx
  1000AA69: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AA6D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AA70: 52                 push        edx
  1000AA71: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AA75: 8B 08              mov         ecx,dword ptr [eax]
  1000AA77: 52                 push        edx
  1000AA78: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AA7C: 52                 push        edx
  1000AA7D: 50                 push        eax
  1000AA7E: FF 51 14           call        dword ptr [ecx+14h]
  1000AA81: C2 14 00           ret         14h
  1000AA84: 90                 nop
  1000AA85: 90                 nop
  1000AA86: 90                 nop
  1000AA87: 90                 nop
  1000AA88: 90                 nop
  1000AA89: 90                 nop
  1000AA8A: 90                 nop
  1000AA8B: 90                 nop
  1000AA8C: 90                 nop
  1000AA8D: 90                 nop
  1000AA8E: 90                 nop
  1000AA8F: 90                 nop
  1000AA90: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AA94: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AA98: 52                 push        edx
  1000AA99: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AA9D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AAA0: 52                 push        edx
  1000AAA1: 50                 push        eax
  1000AAA2: 8B 08              mov         ecx,dword ptr [eax]
  1000AAA4: FF 51 1C           call        dword ptr [ecx+1Ch]
  1000AAA7: C2 0C 00           ret         0Ch
  1000AAAA: 90                 nop
  1000AAAB: 90                 nop
  1000AAAC: 90                 nop
  1000AAAD: 90                 nop
  1000AAAE: 90                 nop
  1000AAAF: 90                 nop
  1000AAB0: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AAB4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AAB8: 52                 push        edx
  1000AAB9: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AABD: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AAC0: 52                 push        edx
  1000AAC1: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AAC5: 8B 08              mov         ecx,dword ptr [eax]
  1000AAC7: 52                 push        edx
  1000AAC8: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AACC: 52                 push        edx
  1000AACD: 50                 push        eax
  1000AACE: FF 51 20           call        dword ptr [ecx+20h]
  1000AAD1: C2 14 00           ret         14h
  1000AAD4: 90                 nop
  1000AAD5: 90                 nop
  1000AAD6: 90                 nop
  1000AAD7: 90                 nop
  1000AAD8: 90                 nop
  1000AAD9: 90                 nop
  1000AADA: 90                 nop
  1000AADB: 90                 nop
  1000AADC: 90                 nop
  1000AADD: 90                 nop
  1000AADE: 90                 nop
  1000AADF: 90                 nop
  1000AAE0: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AAE4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AAE8: 52                 push        edx
  1000AAE9: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AAED: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AAF0: 52                 push        edx
  1000AAF1: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AAF5: 8B 08              mov         ecx,dword ptr [eax]
  1000AAF7: 52                 push        edx
  1000AAF8: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AAFC: 52                 push        edx
  1000AAFD: 50                 push        eax
  1000AAFE: FF 51 24           call        dword ptr [ecx+24h]
  1000AB01: C2 14 00           ret         14h
  1000AB04: 90                 nop
  1000AB05: 90                 nop
  1000AB06: 90                 nop
  1000AB07: 90                 nop
  1000AB08: 90                 nop
  1000AB09: 90                 nop
  1000AB0A: 90                 nop
  1000AB0B: 90                 nop
  1000AB0C: 90                 nop
  1000AB0D: 90                 nop
  1000AB0E: 90                 nop
  1000AB0F: 90                 nop
  1000AB10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AB14: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AB17: 50                 push        eax
  1000AB18: 8B 08              mov         ecx,dword ptr [eax]
  1000AB1A: FF 51 28           call        dword ptr [ecx+28h]
  1000AB1D: C2 04 00           ret         4
  1000AB20: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AB24: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AB28: 52                 push        edx
  1000AB29: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AB2C: 50                 push        eax
  1000AB2D: 8B 08              mov         ecx,dword ptr [eax]
  1000AB2F: FF 51 30           call        dword ptr [ecx+30h]
  1000AB32: C2 08 00           ret         8
  1000AB35: 90                 nop
  1000AB36: 90                 nop
  1000AB37: 90                 nop
  1000AB38: 90                 nop
  1000AB39: 90                 nop
  1000AB3A: 90                 nop
  1000AB3B: 90                 nop
  1000AB3C: 90                 nop
  1000AB3D: 90                 nop
  1000AB3E: 90                 nop
  1000AB3F: 90                 nop
  1000AB40: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AB44: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AB48: 52                 push        edx
  1000AB49: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AB4D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AB50: 52                 push        edx
  1000AB51: 50                 push        eax
  1000AB52: 8B 08              mov         ecx,dword ptr [eax]
  1000AB54: FF 51 34           call        dword ptr [ecx+34h]
  1000AB57: C2 0C 00           ret         0Ch
  1000AB5A: 90                 nop
  1000AB5B: 90                 nop
  1000AB5C: 90                 nop
  1000AB5D: 90                 nop
  1000AB5E: 90                 nop
  1000AB5F: 90                 nop
  1000AB60: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AB64: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AB68: 52                 push        edx
  1000AB69: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AB6C: 50                 push        eax
  1000AB6D: 8B 08              mov         ecx,dword ptr [eax]
  1000AB6F: FF 51 38           call        dword ptr [ecx+38h]
  1000AB72: C2 08 00           ret         8
  1000AB75: 90                 nop
  1000AB76: 90                 nop
  1000AB77: 90                 nop
  1000AB78: 90                 nop
  1000AB79: 90                 nop
  1000AB7A: 90                 nop
  1000AB7B: 90                 nop
  1000AB7C: 90                 nop
  1000AB7D: 90                 nop
  1000AB7E: 90                 nop
  1000AB7F: 90                 nop
  1000AB80: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AB84: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AB88: 52                 push        edx
  1000AB89: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AB8C: 50                 push        eax
  1000AB8D: 8B 08              mov         ecx,dword ptr [eax]
  1000AB8F: FF 51 3C           call        dword ptr [ecx+3Ch]
  1000AB92: C2 08 00           ret         8
  1000AB95: 90                 nop
  1000AB96: 90                 nop
  1000AB97: 90                 nop
  1000AB98: 90                 nop
  1000AB99: 90                 nop
  1000AB9A: 90                 nop
  1000AB9B: 90                 nop
  1000AB9C: 90                 nop
  1000AB9D: 90                 nop
  1000AB9E: 90                 nop
  1000AB9F: 90                 nop
  1000ABA0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ABA4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000ABA8: 52                 push        edx
  1000ABA9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ABAC: 50                 push        eax
  1000ABAD: 8B 08              mov         ecx,dword ptr [eax]
  1000ABAF: FF 51 40           call        dword ptr [ecx+40h]
  1000ABB2: C2 08 00           ret         8
  1000ABB5: 90                 nop
  1000ABB6: 90                 nop
  1000ABB7: 90                 nop
  1000ABB8: 90                 nop
  1000ABB9: 90                 nop
  1000ABBA: 90                 nop
  1000ABBB: 90                 nop
  1000ABBC: 90                 nop
  1000ABBD: 90                 nop
  1000ABBE: 90                 nop
  1000ABBF: 90                 nop
  1000ABC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ABC4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000ABC8: 52                 push        edx
  1000ABC9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ABCC: 50                 push        eax
  1000ABCD: 8B 08              mov         ecx,dword ptr [eax]
  1000ABCF: FF 51 44           call        dword ptr [ecx+44h]
  1000ABD2: C2 08 00           ret         8
  1000ABD5: 90                 nop
  1000ABD6: 90                 nop
  1000ABD7: 90                 nop
  1000ABD8: 90                 nop
  1000ABD9: 90                 nop
  1000ABDA: 90                 nop
  1000ABDB: 90                 nop
  1000ABDC: 90                 nop
  1000ABDD: 90                 nop
  1000ABDE: 90                 nop
  1000ABDF: 90                 nop
  1000ABE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ABE4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000ABE8: 52                 push        edx
  1000ABE9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ABEC: 50                 push        eax
  1000ABED: 8B 08              mov         ecx,dword ptr [eax]
  1000ABEF: FF 51 48           call        dword ptr [ecx+48h]
  1000ABF2: C2 08 00           ret         8
  1000ABF5: 90                 nop
  1000ABF6: 90                 nop
  1000ABF7: 90                 nop
  1000ABF8: 90                 nop
  1000ABF9: 90                 nop
  1000ABFA: 90                 nop
  1000ABFB: 90                 nop
  1000ABFC: 90                 nop
  1000ABFD: 90                 nop
  1000ABFE: 90                 nop
  1000ABFF: 90                 nop
  1000AC00: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AC04: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AC07: 50                 push        eax
  1000AC08: 8B 08              mov         ecx,dword ptr [eax]
  1000AC0A: FF 51 4C           call        dword ptr [ecx+4Ch]
  1000AC0D: C2 04 00           ret         4
  1000AC10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AC14: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AC18: 52                 push        edx
  1000AC19: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AC1D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AC20: 52                 push        edx
  1000AC21: 50                 push        eax
  1000AC22: 8B 08              mov         ecx,dword ptr [eax]
  1000AC24: FF 51 50           call        dword ptr [ecx+50h]
  1000AC27: C2 0C 00           ret         0Ch
  1000AC2A: 90                 nop
  1000AC2B: 90                 nop
  1000AC2C: 90                 nop
  1000AC2D: 90                 nop
  1000AC2E: 90                 nop
  1000AC2F: 90                 nop
  1000AC30: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AC34: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AC38: 52                 push        edx
  1000AC39: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AC3D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AC40: 52                 push        edx
  1000AC41: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AC45: 8B 08              mov         ecx,dword ptr [eax]
  1000AC47: 52                 push        edx
  1000AC48: 50                 push        eax
  1000AC49: FF 51 54           call        dword ptr [ecx+54h]
  1000AC4C: C2 10 00           ret         10h
  1000AC4F: 90                 nop
  1000AC50: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AC54: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AC58: 52                 push        edx
  1000AC59: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AC5D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AC60: 52                 push        edx
  1000AC61: 50                 push        eax
  1000AC62: 8B 08              mov         ecx,dword ptr [eax]
  1000AC64: FF 51 58           call        dword ptr [ecx+58h]
  1000AC67: C2 0C 00           ret         0Ch
  1000AC6A: 90                 nop
  1000AC6B: 90                 nop
  1000AC6C: 90                 nop
  1000AC6D: 90                 nop
  1000AC6E: 90                 nop
  1000AC6F: 90                 nop
  1000AC70: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000AC74: 56                 push        esi
  1000AC75: 57                 push        edi
  1000AC76: B9 04 00 00 00     mov         ecx,4
  1000AC7B: BF 88 EA 00 10     mov         edi,1000EA88h
  1000AC80: 8B F0              mov         esi,eax
  1000AC82: 33 D2              xor         edx,edx
  1000AC84: F3 A7              repe cmps   dword ptr [esi],dword ptr es:[edi]
  1000AC86: 5F                 pop         edi
  1000AC87: 5E                 pop         esi
  1000AC88: 75 15              jne         1000AC9F
  1000AC8A: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  1000AC8E: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000AC92: 83 C1 FC           add         ecx,0FFFFFFFCh
  1000AC95: 50                 push        eax
  1000AC96: 51                 push        ecx
  1000AC97: E8 14 D0 FF FF     call        10007CB0
  1000AC9C: C2 0C 00           ret         0Ch
  1000AC9F: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000ACA3: 52                 push        edx
  1000ACA4: 50                 push        eax
  1000ACA5: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000ACA9: 50                 push        eax
  1000ACAA: E8 51 CF FF FF     call        10007C00
  1000ACAF: C2 0C 00           ret         0Ch
  1000ACB2: 90                 nop
  1000ACB3: 90                 nop
  1000ACB4: 90                 nop
  1000ACB5: 90                 nop
  1000ACB6: 90                 nop
  1000ACB7: 90                 nop
  1000ACB8: 90                 nop
  1000ACB9: 90                 nop
  1000ACBA: 90                 nop
  1000ACBB: 90                 nop
  1000ACBC: 90                 nop
  1000ACBD: 90                 nop
  1000ACBE: 90                 nop
  1000ACBF: 90                 nop
  1000ACC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ACC4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000ACC8: 52                 push        edx
  1000ACC9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ACCC: 50                 push        eax
  1000ACCD: 8B 08              mov         ecx,dword ptr [eax]
  1000ACCF: FF 51 0C           call        dword ptr [ecx+0Ch]
  1000ACD2: C2 08 00           ret         8
  1000ACD5: 90                 nop
  1000ACD6: 90                 nop
  1000ACD7: 90                 nop
  1000ACD8: 90                 nop
  1000ACD9: 90                 nop
  1000ACDA: 90                 nop
  1000ACDB: 90                 nop
  1000ACDC: 90                 nop
  1000ACDD: 90                 nop
  1000ACDE: 90                 nop
  1000ACDF: 90                 nop
  1000ACE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ACE4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000ACE8: 52                 push        edx
  1000ACE9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ACEC: 50                 push        eax
  1000ACED: 8B 08              mov         ecx,dword ptr [eax]
  1000ACEF: FF 51 10           call        dword ptr [ecx+10h]
  1000ACF2: C2 08 00           ret         8
  1000ACF5: 90                 nop
  1000ACF6: 90                 nop
  1000ACF7: 90                 nop
  1000ACF8: 90                 nop
  1000ACF9: 90                 nop
  1000ACFA: 90                 nop
  1000ACFB: 90                 nop
  1000ACFC: 90                 nop
  1000ACFD: 90                 nop
  1000ACFE: 90                 nop
  1000ACFF: 90                 nop
  1000AD00: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD04: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AD08: 52                 push        edx
  1000AD09: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD0D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AD10: 52                 push        edx
  1000AD11: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD15: 8B 08              mov         ecx,dword ptr [eax]
  1000AD17: 52                 push        edx
  1000AD18: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD1C: 52                 push        edx
  1000AD1D: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD21: 52                 push        edx
  1000AD22: 50                 push        eax
  1000AD23: FF 51 14           call        dword ptr [ecx+14h]
  1000AD26: C2 18 00           ret         18h
  1000AD29: 90                 nop
  1000AD2A: 90                 nop
  1000AD2B: 90                 nop
  1000AD2C: 90                 nop
  1000AD2D: 90                 nop
  1000AD2E: 90                 nop
  1000AD2F: 90                 nop
  1000AD30: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AD34: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AD38: 52                 push        edx
  1000AD39: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AD3D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AD40: 52                 push        edx
  1000AD41: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000AD45: 8B 08              mov         ecx,dword ptr [eax]
  1000AD47: 52                 push        edx
  1000AD48: 50                 push        eax
  1000AD49: FF 51 18           call        dword ptr [ecx+18h]
  1000AD4C: C2 10 00           ret         10h
  1000AD4F: 90                 nop
  1000AD50: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD54: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AD58: 52                 push        edx
  1000AD59: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD5D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AD60: 52                 push        edx
  1000AD61: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD65: 8B 08              mov         ecx,dword ptr [eax]
  1000AD67: 52                 push        edx
  1000AD68: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD6C: 52                 push        edx
  1000AD6D: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000AD71: 52                 push        edx
  1000AD72: 50                 push        eax
  1000AD73: FF 51 1C           call        dword ptr [ecx+1Ch]
  1000AD76: C2 18 00           ret         18h
  1000AD79: 90                 nop
  1000AD7A: 90                 nop
  1000AD7B: 90                 nop
  1000AD7C: 90                 nop
  1000AD7D: 90                 nop
  1000AD7E: 90                 nop
  1000AD7F: 90                 nop
  1000AD80: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AD84: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AD88: 52                 push        edx
  1000AD89: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AD8D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AD90: 52                 push        edx
  1000AD91: 50                 push        eax
  1000AD92: 8B 08              mov         ecx,dword ptr [eax]
  1000AD94: FF 51 20           call        dword ptr [ecx+20h]
  1000AD97: C2 0C 00           ret         0Ch
  1000AD9A: 90                 nop
  1000AD9B: 90                 nop
  1000AD9C: 90                 nop
  1000AD9D: 90                 nop
  1000AD9E: 90                 nop
  1000AD9F: 90                 nop
  1000ADA0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ADA4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000ADA8: 52                 push        edx
  1000ADA9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000ADAD: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ADB0: 52                 push        edx
  1000ADB1: 50                 push        eax
  1000ADB2: 8B 08              mov         ecx,dword ptr [eax]
  1000ADB4: FF 51 24           call        dword ptr [ecx+24h]
  1000ADB7: C2 0C 00           ret         0Ch
  1000ADBA: 90                 nop
  1000ADBB: 90                 nop
  1000ADBC: 90                 nop
  1000ADBD: 90                 nop
  1000ADBE: 90                 nop
  1000ADBF: 90                 nop
  1000ADC0: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000ADC4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ADC8: 52                 push        edx
  1000ADC9: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000ADCD: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ADD0: 52                 push        edx
  1000ADD1: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000ADD5: 8B 08              mov         ecx,dword ptr [eax]
  1000ADD7: 52                 push        edx
  1000ADD8: 50                 push        eax
  1000ADD9: FF 51 28           call        dword ptr [ecx+28h]
  1000ADDC: C2 10 00           ret         10h
  1000ADDF: 90                 nop
  1000ADE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000ADE4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000ADE8: 52                 push        edx
  1000ADE9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000ADED: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000ADF0: 52                 push        edx
  1000ADF1: 50                 push        eax
  1000ADF2: 8B 08              mov         ecx,dword ptr [eax]
  1000ADF4: FF 51 2C           call        dword ptr [ecx+2Ch]
  1000ADF7: C2 0C 00           ret         0Ch
  1000ADFA: 90                 nop
  1000ADFB: 90                 nop
  1000ADFC: 90                 nop
  1000ADFD: 90                 nop
  1000ADFE: 90                 nop
  1000ADFF: 90                 nop
  1000AE00: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AE04: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AE08: 52                 push        edx
  1000AE09: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AE0D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AE10: 52                 push        edx
  1000AE11: 50                 push        eax
  1000AE12: 8B 08              mov         ecx,dword ptr [eax]
  1000AE14: FF 51 30           call        dword ptr [ecx+30h]
  1000AE17: C2 0C 00           ret         0Ch
  1000AE1A: 90                 nop
  1000AE1B: 90                 nop
  1000AE1C: 90                 nop
  1000AE1D: 90                 nop
  1000AE1E: 90                 nop
  1000AE1F: 90                 nop
  1000AE20: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AE24: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AE28: 52                 push        edx
  1000AE29: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AE2C: 50                 push        eax
  1000AE2D: 8B 08              mov         ecx,dword ptr [eax]
  1000AE2F: FF 51 34           call        dword ptr [ecx+34h]
  1000AE32: C2 08 00           ret         8
  1000AE35: 90                 nop
  1000AE36: 90                 nop
  1000AE37: 90                 nop
  1000AE38: 90                 nop
  1000AE39: 90                 nop
  1000AE3A: 90                 nop
  1000AE3B: 90                 nop
  1000AE3C: 90                 nop
  1000AE3D: 90                 nop
  1000AE3E: 90                 nop
  1000AE3F: 90                 nop
  1000AE40: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AE44: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AE48: 52                 push        edx
  1000AE49: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AE4D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AE50: 52                 push        edx
  1000AE51: 50                 push        eax
  1000AE52: 8B 08              mov         ecx,dword ptr [eax]
  1000AE54: FF 51 40           call        dword ptr [ecx+40h]
  1000AE57: C2 0C 00           ret         0Ch
  1000AE5A: 90                 nop
  1000AE5B: 90                 nop
  1000AE5C: 90                 nop
  1000AE5D: 90                 nop
  1000AE5E: 90                 nop
  1000AE5F: 90                 nop
  1000AE60: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AE64: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AE68: 52                 push        edx
  1000AE69: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AE6D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AE70: 52                 push        edx
  1000AE71: 50                 push        eax
  1000AE72: 8B 08              mov         ecx,dword ptr [eax]
  1000AE74: FF 51 4C           call        dword ptr [ecx+4Ch]
  1000AE77: C2 0C 00           ret         0Ch
  1000AE7A: 90                 nop
  1000AE7B: 90                 nop
  1000AE7C: 90                 nop
  1000AE7D: 90                 nop
  1000AE7E: 90                 nop
  1000AE7F: 90                 nop
  1000AE80: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AE84: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AE88: 52                 push        edx
  1000AE89: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AE8C: 50                 push        eax
  1000AE8D: 8B 08              mov         ecx,dword ptr [eax]
  1000AE8F: FF 51 50           call        dword ptr [ecx+50h]
  1000AE92: C2 08 00           ret         8
  1000AE95: 90                 nop
  1000AE96: 90                 nop
  1000AE97: 90                 nop
  1000AE98: 90                 nop
  1000AE99: 90                 nop
  1000AE9A: 90                 nop
  1000AE9B: 90                 nop
  1000AE9C: 90                 nop
  1000AE9D: 90                 nop
  1000AE9E: 90                 nop
  1000AE9F: 90                 nop
  1000AEA0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AEA4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AEA8: 52                 push        edx
  1000AEA9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AEAC: 50                 push        eax
  1000AEAD: 8B 08              mov         ecx,dword ptr [eax]
  1000AEAF: FF 51 54           call        dword ptr [ecx+54h]
  1000AEB2: C2 08 00           ret         8
  1000AEB5: 90                 nop
  1000AEB6: 90                 nop
  1000AEB7: 90                 nop
  1000AEB8: 90                 nop
  1000AEB9: 90                 nop
  1000AEBA: 90                 nop
  1000AEBB: 90                 nop
  1000AEBC: 90                 nop
  1000AEBD: 90                 nop
  1000AEBE: 90                 nop
  1000AEBF: 90                 nop
  1000AEC0: 56                 push        esi
  1000AEC1: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  1000AEC5: 57                 push        edi
  1000AEC6: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  1000AECA: 8B 46 10           mov         eax,dword ptr [esi+10h]
  1000AECD: 57                 push        edi
  1000AECE: 50                 push        eax
  1000AECF: 8B 08              mov         ecx,dword ptr [eax]
  1000AED1: FF 51 58           call        dword ptr [ecx+58h]
  1000AED4: 85 C0              test        eax,eax
  1000AED6: 7C 06              jl          1000AEDE
  1000AED8: 8B 56 10           mov         edx,dword ptr [esi+10h]
  1000AEDB: 89 57 24           mov         dword ptr [edi+24h],edx
  1000AEDE: 5F                 pop         edi
  1000AEDF: 5E                 pop         esi
  1000AEE0: C2 08 00           ret         8
  1000AEE3: 90                 nop
  1000AEE4: 90                 nop
  1000AEE5: 90                 nop
  1000AEE6: 90                 nop
  1000AEE7: 90                 nop
  1000AEE8: 90                 nop
  1000AEE9: 90                 nop
  1000AEEA: 90                 nop
  1000AEEB: 90                 nop
  1000AEEC: 90                 nop
  1000AEED: 90                 nop
  1000AEEE: 90                 nop
  1000AEEF: 90                 nop
  1000AEF0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AEF4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AEF8: 52                 push        edx
  1000AEF9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AEFD: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AF00: 52                 push        edx
  1000AF01: 50                 push        eax
  1000AF02: 8B 08              mov         ecx,dword ptr [eax]
  1000AF04: FF 51 5C           call        dword ptr [ecx+5Ch]
  1000AF07: C2 0C 00           ret         0Ch
  1000AF0A: 90                 nop
  1000AF0B: 90                 nop
  1000AF0C: 90                 nop
  1000AF0D: 90                 nop
  1000AF0E: 90                 nop
  1000AF0F: 90                 nop
  1000AF10: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AF14: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AF17: 50                 push        eax
  1000AF18: 8B 08              mov         ecx,dword ptr [eax]
  1000AF1A: FF 51 60           call        dword ptr [ecx+60h]
  1000AF1D: C2 04 00           ret         4
  1000AF20: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AF24: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AF28: 52                 push        edx
  1000AF29: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AF2D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AF30: 52                 push        edx
  1000AF31: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AF35: 8B 08              mov         ecx,dword ptr [eax]
  1000AF37: 52                 push        edx
  1000AF38: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000AF3C: 52                 push        edx
  1000AF3D: 50                 push        eax
  1000AF3E: FF 51 64           call        dword ptr [ecx+64h]
  1000AF41: C2 14 00           ret         14h
  1000AF44: 90                 nop
  1000AF45: 90                 nop
  1000AF46: 90                 nop
  1000AF47: 90                 nop
  1000AF48: 90                 nop
  1000AF49: 90                 nop
  1000AF4A: 90                 nop
  1000AF4B: 90                 nop
  1000AF4C: 90                 nop
  1000AF4D: 90                 nop
  1000AF4E: 90                 nop
  1000AF4F: 90                 nop
  1000AF50: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AF54: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AF58: 52                 push        edx
  1000AF59: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AF5C: 50                 push        eax
  1000AF5D: 8B 08              mov         ecx,dword ptr [eax]
  1000AF5F: FF 51 68           call        dword ptr [ecx+68h]
  1000AF62: C2 08 00           ret         8
  1000AF65: 90                 nop
  1000AF66: 90                 nop
  1000AF67: 90                 nop
  1000AF68: 90                 nop
  1000AF69: 90                 nop
  1000AF6A: 90                 nop
  1000AF6B: 90                 nop
  1000AF6C: 90                 nop
  1000AF6D: 90                 nop
  1000AF6E: 90                 nop
  1000AF6F: 90                 nop
  1000AF70: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AF74: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AF77: 50                 push        eax
  1000AF78: 8B 08              mov         ecx,dword ptr [eax]
  1000AF7A: FF 51 6C           call        dword ptr [ecx+6Ch]
  1000AF7D: C2 04 00           ret         4
  1000AF80: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AF84: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AF88: 52                 push        edx
  1000AF89: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AF8C: 50                 push        eax
  1000AF8D: 8B 08              mov         ecx,dword ptr [eax]
  1000AF8F: FF 51 70           call        dword ptr [ecx+70h]
  1000AF92: C2 08 00           ret         8
  1000AF95: 90                 nop
  1000AF96: 90                 nop
  1000AF97: 90                 nop
  1000AF98: 90                 nop
  1000AF99: 90                 nop
  1000AF9A: 90                 nop
  1000AF9B: 90                 nop
  1000AF9C: 90                 nop
  1000AF9D: 90                 nop
  1000AF9E: 90                 nop
  1000AF9F: 90                 nop
  1000AFA0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AFA4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AFA8: 52                 push        edx
  1000AFA9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AFAD: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AFB0: 52                 push        edx
  1000AFB1: 50                 push        eax
  1000AFB2: 8B 08              mov         ecx,dword ptr [eax]
  1000AFB4: FF 51 74           call        dword ptr [ecx+74h]
  1000AFB7: C2 0C 00           ret         0Ch
  1000AFBA: 90                 nop
  1000AFBB: 90                 nop
  1000AFBC: 90                 nop
  1000AFBD: 90                 nop
  1000AFBE: 90                 nop
  1000AFBF: 90                 nop
  1000AFC0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AFC4: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AFC8: 52                 push        edx
  1000AFC9: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000AFCD: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AFD0: 52                 push        edx
  1000AFD1: 50                 push        eax
  1000AFD2: 8B 08              mov         ecx,dword ptr [eax]
  1000AFD4: FF 51 78           call        dword ptr [ecx+78h]
  1000AFD7: C2 0C 00           ret         0Ch
  1000AFDA: 90                 nop
  1000AFDB: 90                 nop
  1000AFDC: 90                 nop
  1000AFDD: 90                 nop
  1000AFDE: 90                 nop
  1000AFDF: 90                 nop
  1000AFE0: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000AFE4: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000AFE8: 52                 push        edx
  1000AFE9: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000AFEC: 50                 push        eax
  1000AFED: 8B 08              mov         ecx,dword ptr [eax]
  1000AFEF: FF 51 7C           call        dword ptr [ecx+7Ch]
  1000AFF2: C2 08 00           ret         8
  1000AFF5: 90                 nop
  1000AFF6: 90                 nop
  1000AFF7: 90                 nop
  1000AFF8: 90                 nop
  1000AFF9: 90                 nop
  1000AFFA: 90                 nop
  1000AFFB: 90                 nop
  1000AFFC: 90                 nop
  1000AFFD: 90                 nop
  1000AFFE: 90                 nop
  1000AFFF: 90                 nop
  1000B000: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B004: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000B008: 52                 push        edx
  1000B009: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000B00C: 50                 push        eax
  1000B00D: 8B 08              mov         ecx,dword ptr [eax]
  1000B00F: FF 91 80 00 00 00  call        dword ptr [ecx+00000080h]
  1000B015: C2 08 00           ret         8
  1000B018: 90                 nop
  1000B019: 90                 nop
  1000B01A: 90                 nop
  1000B01B: 90                 nop
  1000B01C: 90                 nop
  1000B01D: 90                 nop
  1000B01E: 90                 nop
  1000B01F: 90                 nop
  1000B020: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000B024: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B028: 52                 push        edx
  1000B029: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000B02D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000B030: 52                 push        edx
  1000B031: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000B035: 8B 08              mov         ecx,dword ptr [eax]
  1000B037: 52                 push        edx
  1000B038: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000B03C: 52                 push        edx
  1000B03D: 8B 54 24 18        mov         edx,dword ptr [esp+18h]
  1000B041: 52                 push        edx
  1000B042: 50                 push        eax
  1000B043: FF 91 84 00 00 00  call        dword ptr [ecx+00000084h]
  1000B049: C2 18 00           ret         18h
  1000B04C: 90                 nop
  1000B04D: 90                 nop
  1000B04E: 90                 nop
  1000B04F: 90                 nop
  1000B050: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B054: 8B 54 24 08        mov         edx,dword ptr [esp+8]
  1000B058: 52                 push        edx
  1000B059: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000B05C: 50                 push        eax
  1000B05D: 8B 08              mov         ecx,dword ptr [eax]
  1000B05F: FF 91 88 00 00 00  call        dword ptr [ecx+00000088h]
  1000B065: C2 08 00           ret         8
  1000B068: 90                 nop
  1000B069: 90                 nop
  1000B06A: 90                 nop
  1000B06B: 90                 nop
  1000B06C: 90                 nop
  1000B06D: 90                 nop
  1000B06E: 90                 nop
  1000B06F: 90                 nop
  1000B070: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B074: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000B078: 52                 push        edx
  1000B079: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000B07D: 8B 40 10           mov         eax,dword ptr [eax+10h]
  1000B080: 52                 push        edx
  1000B081: 50                 push        eax
  1000B082: 8B 08              mov         ecx,dword ptr [eax]
  1000B084: FF 91 8C 00 00 00  call        dword ptr [ecx+0000008Ch]
  1000B08A: C2 0C 00           ret         0Ch
  1000B08D: 90                 nop
  1000B08E: 90                 nop
  1000B08F: 90                 nop
  1000B090: 8B C1              mov         eax,ecx
  1000B092: C7 00 00 00 00 00  mov         dword ptr [eax],0
  1000B098: C7 40 04 00 00 00  mov         dword ptr [eax+4],0
            00
  1000B09F: C3                 ret
  1000B0A0: 56                 push        esi
  1000B0A1: 8B F1              mov         esi,ecx
  1000B0A3: E8 D8 00 00 00     call        1000B180
  1000B0A8: 8B 76 04           mov         esi,dword ptr [esi+4]
  1000B0AB: 85 F6              test        esi,esi
  1000B0AD: 74 07              je          1000B0B6
  1000B0AF: 56                 push        esi
  1000B0B0: FF 15 78 C0 00 10  call        dword ptr ds:[1000C078h]    ; KERNEL32.dll!FreeLibrary
  1000B0B6: 5E                 pop         esi
  1000B0B7: C3                 ret
  1000B0B8: 90                 nop
  1000B0B9: 90                 nop
  1000B0BA: 90                 nop
  1000B0BB: 90                 nop
  1000B0BC: 90                 nop
  1000B0BD: 90                 nop
  1000B0BE: 90                 nop
  1000B0BF: 90                 nop
  1000B0C0: 53                 push        ebx
  1000B0C1: 55                 push        ebp
  1000B0C2: 56                 push        esi
  1000B0C3: 8B F1              mov         esi,ecx
  1000B0C5: 57                 push        edi
  1000B0C6: 83 3E 00           cmp         dword ptr [esi],0
  1000B0C9: 74 09              je          1000B0D4
  1000B0CB: 5F                 pop         edi
  1000B0CC: 5E                 pop         esi
  1000B0CD: 5D                 pop         ebp
  1000B0CE: 33 C0              xor         eax,eax
  1000B0D0: 5B                 pop         ebx
  1000B0D1: C2 04 00           ret         4
  1000B0D4: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000B0D7: 85 C0              test        eax,eax
  1000B0D9: 75 27              jne         1000B102
  1000B0DB: 8B 3D B8 C0 00 10  mov         edi,dword ptr ds:[1000C0B8h]    ; KERNEL32.dll!SetErrorMode
  1000B0E1: 68 00 80 00 00     push        8000h
  1000B0E6: FF D7              call        edi
  1000B0E8: 68 20 31 01 10     push        10013120h    ; "DDRAW.DLL"
  1000B0ED: 8B D8              mov         ebx,eax
  1000B0EF: FF 15 7C C0 00 10  call        dword ptr ds:[1000C07Ch]    ; KERNEL32.dll!LoadLibraryA
  1000B0F5: 53                 push        ebx
  1000B0F6: 89 46 04           mov         dword ptr [esi+4],eax
  1000B0F9: FF D7              call        edi
  1000B0FB: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000B0FE: 85 C0              test        eax,eax
  1000B100: 74 67              je          1000B169
  1000B102: 8B 3D 98 C0 00 10  mov         edi,dword ptr ds:[1000C098h]    ; KERNEL32.dll!GetProcAddress
  1000B108: 68 0C 31 01 10     push        1001310Ch    ; "DirectDrawCreate"
  1000B10D: 50                 push        eax
  1000B10E: FF D7              call        edi
  1000B110: 8B D8              mov         ebx,eax
  1000B112: 8B 46 04           mov         eax,dword ptr [esi+4]
  1000B115: 68 F4 30 01 10     push        100130F4h    ; "DirectDrawEnumerateA"
  1000B11A: 50                 push        eax
  1000B11B: FF D7              call        edi
  1000B11D: 8B 4E 04           mov         ecx,dword ptr [esi+4]
  1000B120: 68 DC 30 01 10     push        100130DCh    ; "DirectDrawEnumerateExA"
  1000B125: 51                 push        ecx
  1000B126: 8B E8              mov         ebp,eax
  1000B128: FF D7              call        edi
  1000B12A: 85 DB              test        ebx,ebx
  1000B12C: 74 34              je          1000B162
  1000B12E: 85 ED              test        ebp,ebp
  1000B130: 74 30              je          1000B162
  1000B132: 85 C0              test        eax,eax
  1000B134: 74 0E              je          1000B144
  1000B136: 8B 54 24 14        mov         edx,dword ptr [esp+14h]
  1000B13A: 50                 push        eax
  1000B13B: 53                 push        ebx
  1000B13C: 52                 push        edx
  1000B13D: E8 2E 02 00 00     call        1000B370
  1000B142: EB 0C              jmp         1000B150
  1000B144: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000B148: 55                 push        ebp
  1000B149: 53                 push        ebx
  1000B14A: 50                 push        eax
  1000B14B: E8 A0 01 00 00     call        1000B2F0
  1000B150: 83 C4 0C           add         esp,0Ch
  1000B153: 89 06              mov         dword ptr [esi],eax
  1000B155: 85 C0              test        eax,eax
  1000B157: 74 09              je          1000B162
  1000B159: 5F                 pop         edi
  1000B15A: 5E                 pop         esi
  1000B15B: 5D                 pop         ebp
  1000B15C: 33 C0              xor         eax,eax
  1000B15E: 5B                 pop         ebx
  1000B15F: C2 04 00           ret         4
  1000B162: 8B CE              mov         ecx,esi
  1000B164: E8 17 00 00 00     call        1000B180
  1000B169: 5F                 pop         edi
  1000B16A: 5E                 pop         esi
  1000B16B: 5D                 pop         ebp
  1000B16C: B8 02 40 00 80     mov         eax,80004002h
  1000B171: 5B                 pop         ebx
  1000B172: C2 04 00           ret         4
  1000B175: 90                 nop
  1000B176: 90                 nop
  1000B177: 90                 nop
  1000B178: 90                 nop
  1000B179: 90                 nop
  1000B17A: 90                 nop
  1000B17B: 90                 nop
  1000B17C: 90                 nop
  1000B17D: 90                 nop
  1000B17E: 90                 nop
  1000B17F: 90                 nop
  1000B180: 56                 push        esi
  1000B181: 8B F1              mov         esi,ecx
  1000B183: 8B 06              mov         eax,dword ptr [esi]
  1000B185: 85 C0              test        eax,eax
  1000B187: 74 0C              je          1000B195
  1000B189: 8B 08              mov         ecx,dword ptr [eax]
  1000B18B: 50                 push        eax
  1000B18C: FF 51 08           call        dword ptr [ecx+8]
  1000B18F: C7 06 00 00 00 00  mov         dword ptr [esi],0
  1000B195: 5E                 pop         esi
  1000B196: C3                 ret
  1000B197: 90                 nop
  1000B198: 90                 nop
  1000B199: 90                 nop
  1000B19A: 90                 nop
  1000B19B: 90                 nop
  1000B19C: 90                 nop
  1000B19D: 90                 nop
  1000B19E: 90                 nop
  1000B19F: 90                 nop
  1000B1A0: 8B 11              mov         edx,dword ptr [ecx]
  1000B1A2: 33 C0              xor         eax,eax
  1000B1A4: 85 D2              test        edx,edx
  1000B1A6: 0F 94 C0           sete        al
  1000B1A9: C3                 ret
  1000B1AA: 90                 nop
  1000B1AB: 90                 nop
  1000B1AC: 90                 nop
  1000B1AD: 90                 nop
  1000B1AE: 90                 nop
  1000B1AF: 90                 nop
  1000B1B0: 56                 push        esi
  1000B1B1: 8B F1              mov         esi,ecx
  1000B1B3: 8B 06              mov         eax,dword ptr [esi]
  1000B1B5: 85 C0              test        eax,eax
  1000B1B7: 75 02              jne         1000B1BB
  1000B1B9: 5E                 pop         esi
  1000B1BA: C3                 ret
  1000B1BB: 8B 08              mov         ecx,dword ptr [eax]
  1000B1BD: 50                 push        eax
  1000B1BE: FF 51 04           call        dword ptr [ecx+4]
  1000B1C1: 8B 06              mov         eax,dword ptr [esi]
  1000B1C3: 5E                 pop         esi
  1000B1C4: C3                 ret
  1000B1C5: 90                 nop
  1000B1C6: 90                 nop
  1000B1C7: 90                 nop
  1000B1C8: 90                 nop
  1000B1C9: 90                 nop
  1000B1CA: 90                 nop
  1000B1CB: 90                 nop
  1000B1CC: 90                 nop
  1000B1CD: 90                 nop
  1000B1CE: 90                 nop
  1000B1CF: 90                 nop
  1000B1D0: 51                 push        ecx
  1000B1D1: 8B 01              mov         eax,dword ptr [ecx]
  1000B1D3: 85 C0              test        eax,eax
  1000B1D5: 75 02              jne         1000B1D9
  1000B1D7: 59                 pop         ecx
  1000B1D8: C3                 ret
  1000B1D9: 8D 54 24 00        lea         edx,[esp]
  1000B1DD: 56                 push        esi
  1000B1DE: C7 44 24 04 00 00  mov         dword ptr [esp+4],0
            00 00
  1000B1E6: 8B 08              mov         ecx,dword ptr [eax]
  1000B1E8: 52                 push        edx
  1000B1E9: 68 98 EA 00 10     push        1000EA98h
  1000B1EE: 50                 push        eax
  1000B1EF: FF 11              call        dword ptr [ecx]
  1000B1F1: 8B F0              mov         esi,eax
  1000B1F3: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B1F7: 85 C0              test        eax,eax
  1000B1F9: 74 06              je          1000B201
  1000B1FB: 8B 08              mov         ecx,dword ptr [eax]
  1000B1FD: 50                 push        eax
  1000B1FE: FF 51 08           call        dword ptr [ecx+8]
  1000B201: 33 C0              xor         eax,eax
  1000B203: 85 F6              test        esi,esi
  1000B205: 0F 95 C0           setne       al
  1000B208: 5E                 pop         esi
  1000B209: 59                 pop         ecx
  1000B20A: C3                 ret
  1000B20B: 90                 nop
  1000B20C: 90                 nop
  1000B20D: 90                 nop
  1000B20E: 90                 nop
  1000B20F: 90                 nop
  1000B210: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B214: 56                 push        esi
  1000B215: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  1000B219: 50                 push        eax
  1000B21A: 8B 0E              mov         ecx,dword ptr [esi]
  1000B21C: 51                 push        ecx
  1000B21D: FF 15 BC C0 00 10  call        dword ptr ds:[1000C0BCh]    ; KERNEL32.dll!lstrcmpiA
  1000B223: 85 C0              test        eax,eax
  1000B225: 75 49              jne         1000B270
  1000B227: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B22B: 85 C0              test        eax,eax
  1000B22D: 74 2D              je          1000B25C
  1000B22F: 8D 4E 08           lea         ecx,[esi+8]
  1000B232: 57                 push        edi
  1000B233: 8B 38              mov         edi,dword ptr [eax]
  1000B235: 8B D1              mov         edx,ecx
  1000B237: 89 3A              mov         dword ptr [edx],edi
  1000B239: 8B 78 04           mov         edi,dword ptr [eax+4]
  1000B23C: 89 7A 04           mov         dword ptr [edx+4],edi
  1000B23F: 8B 78 08           mov         edi,dword ptr [eax+8]
  1000B242: 89 7A 08           mov         dword ptr [edx+8],edi
  1000B245: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  1000B248: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000B24B: 5F                 pop         edi
  1000B24C: 89 42 0C           mov         dword ptr [edx+0Ch],eax
  1000B24F: C7 46 18 01 00 00  mov         dword ptr [esi+18h],1
            00
  1000B256: 33 C0              xor         eax,eax
  1000B258: 5E                 pop         esi
  1000B259: C2 10 00           ret         10h
  1000B25C: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1000B263: C7 46 18 01 00 00  mov         dword ptr [esi+18h],1
            00
  1000B26A: 33 C0              xor         eax,eax
  1000B26C: 5E                 pop         esi
  1000B26D: C2 10 00           ret         10h
  1000B270: B8 01 00 00 00     mov         eax,1
  1000B275: 5E                 pop         esi
  1000B276: C2 10 00           ret         10h
  1000B279: 90                 nop
  1000B27A: 90                 nop
  1000B27B: 90                 nop
  1000B27C: 90                 nop
  1000B27D: 90                 nop
  1000B27E: 90                 nop
  1000B27F: 90                 nop
  1000B280: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B284: 56                 push        esi
  1000B285: 8B 74 24 14        mov         esi,dword ptr [esp+14h]
  1000B289: 50                 push        eax
  1000B28A: 8B 0E              mov         ecx,dword ptr [esi]
  1000B28C: 51                 push        ecx
  1000B28D: FF 15 BC C0 00 10  call        dword ptr ds:[1000C0BCh]    ; KERNEL32.dll!lstrcmpiA
  1000B293: 85 C0              test        eax,eax
  1000B295: 75 49              jne         1000B2E0
  1000B297: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B29B: 85 C0              test        eax,eax
  1000B29D: 74 2D              je          1000B2CC
  1000B29F: 8D 4E 08           lea         ecx,[esi+8]
  1000B2A2: 57                 push        edi
  1000B2A3: 8B 38              mov         edi,dword ptr [eax]
  1000B2A5: 8B D1              mov         edx,ecx
  1000B2A7: 89 3A              mov         dword ptr [edx],edi
  1000B2A9: 8B 78 04           mov         edi,dword ptr [eax+4]
  1000B2AC: 89 7A 04           mov         dword ptr [edx+4],edi
  1000B2AF: 8B 78 08           mov         edi,dword ptr [eax+8]
  1000B2B2: 89 7A 08           mov         dword ptr [edx+8],edi
  1000B2B5: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  1000B2B8: 89 4E 04           mov         dword ptr [esi+4],ecx
  1000B2BB: 5F                 pop         edi
  1000B2BC: 89 42 0C           mov         dword ptr [edx+0Ch],eax
  1000B2BF: C7 46 18 01 00 00  mov         dword ptr [esi+18h],1
            00
  1000B2C6: 33 C0              xor         eax,eax
  1000B2C8: 5E                 pop         esi
  1000B2C9: C2 14 00           ret         14h
  1000B2CC: C7 46 04 00 00 00  mov         dword ptr [esi+4],0
            00
  1000B2D3: C7 46 18 01 00 00  mov         dword ptr [esi+18h],1
            00
  1000B2DA: 33 C0              xor         eax,eax
  1000B2DC: 5E                 pop         esi
  1000B2DD: C2 14 00           ret         14h
  1000B2E0: B8 01 00 00 00     mov         eax,1
  1000B2E5: 5E                 pop         esi
  1000B2E6: C2 14 00           ret         14h
  1000B2E9: 90                 nop
  1000B2EA: 90                 nop
  1000B2EB: 90                 nop
  1000B2EC: 90                 nop
  1000B2ED: 90                 nop
  1000B2EE: 90                 nop
  1000B2EF: 90                 nop
  1000B2F0: 83 EC 20           sub         esp,20h
  1000B2F3: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1000B2F7: C7 44 24 00 00 00  mov         dword ptr [esp],0
            00 00
  1000B2FF: 85 C0              test        eax,eax
  1000B301: 75 17              jne         1000B31A
  1000B303: 50                 push        eax
  1000B304: 8D 44 24 04        lea         eax,[esp+4]
  1000B308: 50                 push        eax
  1000B309: 6A 00              push        0
  1000B30B: FF 54 24 34        call        dword ptr [esp+34h]
  1000B30F: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B313: 83 C4 0C           add         esp,0Ch
  1000B316: 83 C4 20           add         esp,20h
  1000B319: C3                 ret
  1000B31A: 8D 4C 24 04        lea         ecx,[esp+4]
  1000B31E: 89 44 24 04        mov         dword ptr [esp+4],eax
  1000B322: 51                 push        ecx
  1000B323: 68 10 B2 00 10     push        1000B210h
  1000B328: C7 44 24 24 00 00  mov         dword ptr [esp+24h],0
            00 00
  1000B330: FF 54 24 34        call        dword ptr [esp+34h]
  1000B334: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1000B338: 83 C4 08           add         esp,8
  1000B33B: 85 C0              test        eax,eax
  1000B33D: 74 26              je          1000B365
  1000B33F: 56                 push        esi
  1000B340: 8B 35 B8 C0 00 10  mov         esi,dword ptr ds:[1000C0B8h]    ; KERNEL32.dll!SetErrorMode
  1000B346: 57                 push        edi
  1000B347: 6A 01              push        1
  1000B349: FF D6              call        esi
  1000B34B: 8B F8              mov         edi,eax
  1000B34D: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000B351: 8D 54 24 08        lea         edx,[esp+8]
  1000B355: 6A 00              push        0
  1000B357: 52                 push        edx
  1000B358: 50                 push        eax
  1000B359: FF 54 24 3C        call        dword ptr [esp+3Ch]
  1000B35D: 83 C4 0C           add         esp,0Ch
  1000B360: 57                 push        edi
  1000B361: FF D6              call        esi
  1000B363: 5F                 pop         edi
  1000B364: 5E                 pop         esi
  1000B365: 8B 44 24 00        mov         eax,dword ptr [esp]
  1000B369: 83 C4 20           add         esp,20h
  1000B36C: C3                 ret
  1000B36D: 90                 nop
  1000B36E: 90                 nop
  1000B36F: 90                 nop
  1000B370: 83 EC 20           sub         esp,20h
  1000B373: 8B 44 24 24        mov         eax,dword ptr [esp+24h]
  1000B377: C7 44 24 00 00 00  mov         dword ptr [esp],0
            00 00
  1000B37F: 85 C0              test        eax,eax
  1000B381: 75 17              jne         1000B39A
  1000B383: 50                 push        eax
  1000B384: 8D 44 24 04        lea         eax,[esp+4]
  1000B388: 50                 push        eax
  1000B389: 6A 00              push        0
  1000B38B: FF 54 24 34        call        dword ptr [esp+34h]
  1000B38F: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B393: 83 C4 0C           add         esp,0Ch
  1000B396: 83 C4 20           add         esp,20h
  1000B399: C3                 ret
  1000B39A: 8D 4C 24 04        lea         ecx,[esp+4]
  1000B39E: 6A 01              push        1
  1000B3A0: 51                 push        ecx
  1000B3A1: 68 80 B2 00 10     push        1000B280h
  1000B3A6: 89 44 24 10        mov         dword ptr [esp+10h],eax
  1000B3AA: C7 44 24 28 00 00  mov         dword ptr [esp+28h],0
            00 00
  1000B3B2: FF 54 24 38        call        dword ptr [esp+38h]
  1000B3B6: 8B 44 24 1C        mov         eax,dword ptr [esp+1Ch]
  1000B3BA: 85 C0              test        eax,eax
  1000B3BC: 74 26              je          1000B3E4
  1000B3BE: 56                 push        esi
  1000B3BF: 8B 35 B8 C0 00 10  mov         esi,dword ptr ds:[1000C0B8h]    ; KERNEL32.dll!SetErrorMode
  1000B3C5: 57                 push        edi
  1000B3C6: 6A 01              push        1
  1000B3C8: FF D6              call        esi
  1000B3CA: 8B F8              mov         edi,eax
  1000B3CC: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000B3D0: 8D 54 24 08        lea         edx,[esp+8]
  1000B3D4: 6A 00              push        0
  1000B3D6: 52                 push        edx
  1000B3D7: 50                 push        eax
  1000B3D8: FF 54 24 3C        call        dword ptr [esp+3Ch]
  1000B3DC: 83 C4 0C           add         esp,0Ch
  1000B3DF: 57                 push        edi
  1000B3E0: FF D6              call        esi
  1000B3E2: 5F                 pop         edi
  1000B3E3: 5E                 pop         esi
  1000B3E4: 8B 44 24 00        mov         eax,dword ptr [esp]
  1000B3E8: 83 C4 20           add         esp,20h
  1000B3EB: C3                 ret
  1000B3EC: 90                 nop
  1000B3ED: 90                 nop
  1000B3EE: 90                 nop
  1000B3EF: 90                 nop
  1000B3F0: FF 25 D8 C0 00 10  jmp         dword ptr ds:[1000C0D8h]    ; MSVCRT.dll!??3@YAXPAX@Z
  1000B3F6: FF 25 D4 C0 00 10  jmp         dword ptr ds:[1000C0D4h]    ; MSVCRT.dll!??2@YAPAXI@Z
  1000B3FC: FF 25 D0 C0 00 10  jmp         dword ptr ds:[1000C0D0h]    ; MSVCRT.dll!__CxxFrameHandler
  1000B402: CC                 int         3
  1000B403: CC                 int         3
  1000B404: CC                 int         3
  1000B405: CC                 int         3
  1000B406: CC                 int         3
  1000B407: CC                 int         3
  1000B408: CC                 int         3
  1000B409: CC                 int         3
  1000B40A: CC                 int         3
  1000B40B: CC                 int         3
  1000B40C: CC                 int         3
  1000B40D: CC                 int         3
  1000B40E: CC                 int         3
  1000B40F: CC                 int         3
  1000B410: FF 25 CC C0 00 10  jmp         dword ptr ds:[1000C0CCh]    ; MSVCRT.dll!_purecall
  1000B416: CC                 int         3
  1000B417: CC                 int         3
  1000B418: CC                 int         3
  1000B419: CC                 int         3
  1000B41A: CC                 int         3
  1000B41B: CC                 int         3
  1000B41C: CC                 int         3
  1000B41D: CC                 int         3
  1000B41E: CC                 int         3
  1000B41F: CC                 int         3
  1000B420: 80 F9 40           cmp         cl,40h
  1000B423: 73 15              jae         1000B43A
  1000B425: 80 F9 20           cmp         cl,20h
  1000B428: 73 06              jae         1000B430
  1000B42A: 0F A5 C2           shld        edx,eax,cl
  1000B42D: D3 E0              shl         eax,cl
  1000B42F: C3                 ret
  1000B430: 8B D0              mov         edx,eax
  1000B432: 33 C0              xor         eax,eax
  1000B434: 80 E1 1F           and         cl,1Fh
  1000B437: D3 E2              shl         edx,cl
  1000B439: C3                 ret
  1000B43A: 33 C0              xor         eax,eax
  1000B43C: 33 D2              xor         edx,edx
  1000B43E: C3                 ret
  1000B43F: CC                 int         3
  1000B440: 53                 push        ebx
  1000B441: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000B445: 0B C0              or          eax,eax
  1000B447: 75 18              jne         1000B461
  1000B449: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000B44D: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B451: 33 D2              xor         edx,edx
  1000B453: F7 F1              div         eax,ecx
  1000B455: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B459: F7 F1              div         eax,ecx
  1000B45B: 8B C2              mov         eax,edx
  1000B45D: 33 D2              xor         edx,edx
  1000B45F: EB 50              jmp         1000B4B1
  1000B461: 8B C8              mov         ecx,eax
  1000B463: 8B 5C 24 10        mov         ebx,dword ptr [esp+10h]
  1000B467: 8B 54 24 0C        mov         edx,dword ptr [esp+0Ch]
  1000B46B: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B46F: D1 E9              shr         ecx,1
  1000B471: D1 DB              rcr         ebx,1
  1000B473: D1 EA              shr         edx,1
  1000B475: D1 D8              rcr         eax,1
  1000B477: 0B C9              or          ecx,ecx
  1000B479: 75 F4              jne         1000B46F
  1000B47B: F7 F3              div         eax,ebx
  1000B47D: 8B C8              mov         ecx,eax
  1000B47F: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  1000B483: 91                 xchg        eax,ecx
  1000B484: F7 64 24 10        mul         eax,dword ptr [esp+10h]
  1000B488: 03 D1              add         edx,ecx
  1000B48A: 72 0E              jb          1000B49A
  1000B48C: 3B 54 24 0C        cmp         edx,dword ptr [esp+0Ch]
  1000B490: 77 08              ja          1000B49A
  1000B492: 72 0E              jb          1000B4A2
  1000B494: 3B 44 24 08        cmp         eax,dword ptr [esp+8]
  1000B498: 76 08              jbe         1000B4A2
  1000B49A: 2B 44 24 10        sub         eax,dword ptr [esp+10h]
  1000B49E: 1B 54 24 14        sbb         edx,dword ptr [esp+14h]
  1000B4A2: 2B 44 24 08        sub         eax,dword ptr [esp+8]
  1000B4A6: 1B 54 24 0C        sbb         edx,dword ptr [esp+0Ch]
  1000B4AA: F7 DA              neg         edx
  1000B4AC: F7 D8              neg         eax
  1000B4AE: 83 DA 00           sbb         edx,0
  1000B4B1: 5B                 pop         ebx
  1000B4B2: C2 10 00           ret         10h
  1000B4B5: CC                 int         3
  1000B4B6: CC                 int         3
  1000B4B7: CC                 int         3
  1000B4B8: CC                 int         3
  1000B4B9: CC                 int         3
  1000B4BA: CC                 int         3
  1000B4BB: CC                 int         3
  1000B4BC: CC                 int         3
  1000B4BD: CC                 int         3
  1000B4BE: CC                 int         3
  1000B4BF: CC                 int         3
  1000B4C0: 53                 push        ebx
  1000B4C1: 56                 push        esi
  1000B4C2: 8B 44 24 18        mov         eax,dword ptr [esp+18h]
  1000B4C6: 0B C0              or          eax,eax
  1000B4C8: 75 18              jne         1000B4E2
  1000B4CA: 8B 4C 24 14        mov         ecx,dword ptr [esp+14h]
  1000B4CE: 8B 44 24 10        mov         eax,dword ptr [esp+10h]
  1000B4D2: 33 D2              xor         edx,edx
  1000B4D4: F7 F1              div         eax,ecx
  1000B4D6: 8B D8              mov         ebx,eax
  1000B4D8: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B4DC: F7 F1              div         eax,ecx
  1000B4DE: 8B D3              mov         edx,ebx
  1000B4E0: EB 41              jmp         1000B523
  1000B4E2: 8B C8              mov         ecx,eax
  1000B4E4: 8B 5C 24 14        mov         ebx,dword ptr [esp+14h]
  1000B4E8: 8B 54 24 10        mov         edx,dword ptr [esp+10h]
  1000B4EC: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  1000B4F0: D1 E9              shr         ecx,1
  1000B4F2: D1 DB              rcr         ebx,1
  1000B4F4: D1 EA              shr         edx,1
  1000B4F6: D1 D8              rcr         eax,1
  1000B4F8: 0B C9              or          ecx,ecx
  1000B4FA: 75 F4              jne         1000B4F0
  1000B4FC: F7 F3              div         eax,ebx
  1000B4FE: 8B F0              mov         esi,eax
  1000B500: F7 64 24 18        mul         eax,dword ptr [esp+18h]
  1000B504: 8B C8              mov         ecx,eax
  1000B506: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  1000B50A: F7 E6              mul         eax,esi
  1000B50C: 03 D1              add         edx,ecx
  1000B50E: 72 0E              jb          1000B51E
  1000B510: 3B 54 24 10        cmp         edx,dword ptr [esp+10h]
  1000B514: 77 08              ja          1000B51E
  1000B516: 72 07              jb          1000B51F
  1000B518: 3B 44 24 0C        cmp         eax,dword ptr [esp+0Ch]
  1000B51C: 76 01              jbe         1000B51F
  1000B51E: 4E                 dec         esi
  1000B51F: 33 D2              xor         edx,edx
  1000B521: 8B C6              mov         eax,esi
  1000B523: 5E                 pop         esi
  1000B524: 5B                 pop         ebx
  1000B525: C2 10 00           ret         10h
  1000B528: CC                 int         3
  1000B529: CC                 int         3
  1000B52A: CC                 int         3
  1000B52B: CC                 int         3
  1000B52C: CC                 int         3
  1000B52D: CC                 int         3
  1000B52E: CC                 int         3
  1000B52F: CC                 int         3
  1000B530: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B534: 8B 4C 24 10        mov         ecx,dword ptr [esp+10h]
  1000B538: 0B C8              or          ecx,eax
  1000B53A: 8B 4C 24 0C        mov         ecx,dword ptr [esp+0Ch]
  1000B53E: 75 09              jne         1000B549
  1000B540: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  1000B544: F7 E1              mul         eax,ecx
  1000B546: C2 10 00           ret         10h
  1000B549: 53                 push        ebx
  1000B54A: F7 E1              mul         eax,ecx
  1000B54C: 8B D8              mov         ebx,eax
  1000B54E: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B552: F7 64 24 14        mul         eax,dword ptr [esp+14h]
  1000B556: 03 D8              add         ebx,eax
  1000B558: 8B 44 24 08        mov         eax,dword ptr [esp+8]
  1000B55C: F7 E1              mul         eax,ecx
  1000B55E: 03 D3              add         edx,ebx
  1000B560: 5B                 pop         ebx
  1000B561: C2 10 00           ret         10h
  1000B564: FF 25 4C C1 00 10  jmp         dword ptr ds:[1000C14Ch]    ; WINMM.dll!timeGetTime
  1000B56A: FF 25 48 C1 00 10  jmp         dword ptr ds:[1000C148h]    ; WINMM.dll!timeSetEvent
  1000B570: FF 25 C0 C0 00 10  jmp         dword ptr ds:[1000C0C0h]    ; KERNEL32.dll!GetVersionExA
  1000B576: FF 25 48 C0 00 10  jmp         dword ptr ds:[1000C048h]    ; KERNEL32.dll!DisableThreadLibraryCalls
  1000B57C: FF 25 28 C0 00 10  jmp         dword ptr ds:[1000C028h]    ; KERNEL32.dll!LeaveCriticalSection
  1000B582: FF 25 2C C0 00 10  jmp         dword ptr ds:[1000C02Ch]    ; KERNEL32.dll!EnterCriticalSection
  1000B588: FF 25 30 C0 00 10  jmp         dword ptr ds:[1000C030h]    ; KERNEL32.dll!InterlockedIncrement
  1000B58E: FF 25 34 C0 00 10  jmp         dword ptr ds:[1000C034h]    ; KERNEL32.dll!InterlockedDecrement
  1000B594: FF 25 38 C0 00 10  jmp         dword ptr ds:[1000C038h]    ; KERNEL32.dll!InitializeCriticalSection
  1000B59A: FF 25 3C C0 00 10  jmp         dword ptr ds:[1000C03Ch]    ; KERNEL32.dll!DeleteCriticalSection
  1000B5A0: FF 25 40 C0 00 10  jmp         dword ptr ds:[1000C040h]    ; KERNEL32.dll!CloseHandle
  1000B5A6: FF 25 44 C0 00 10  jmp         dword ptr ds:[1000C044h]    ; KERNEL32.dll!CreateEventA
  1000B5AC: FF 25 70 C0 00 10  jmp         dword ptr ds:[1000C070h]    ; KERNEL32.dll!ResetEvent
  1000B5B2: FF 25 4C C0 00 10  jmp         dword ptr ds:[1000C04Ch]    ; KERNEL32.dll!DuplicateHandle
  1000B5B8: FF 25 50 C0 00 10  jmp         dword ptr ds:[1000C050h]    ; KERNEL32.dll!GetCurrentProcess
  1000B5BE: FF 25 54 C0 00 10  jmp         dword ptr ds:[1000C054h]    ; KERNEL32.dll!GetCurrentThreadId
  1000B5C4: FF 25 58 C0 00 10  jmp         dword ptr ds:[1000C058h]    ; KERNEL32.dll!SetEvent
  1000B5CA: FF 25 5C C0 00 10  jmp         dword ptr ds:[1000C05Ch]    ; KERNEL32.dll!WaitForMultipleObjects
  1000B5D0: FF 25 60 C0 00 10  jmp         dword ptr ds:[1000C060h]    ; KERNEL32.dll!WaitForSingleObject
  1000B5D6: FF 25 64 C0 00 10  jmp         dword ptr ds:[1000C064h]    ; KERNEL32.dll!CreateSemaphoreA
  1000B5DC: FF 25 68 C0 00 10  jmp         dword ptr ds:[1000C068h]    ; KERNEL32.dll!ReleaseSemaphore
  1000B5E2: FF 25 6C C0 00 10  jmp         dword ptr ds:[1000C06Ch]    ; KERNEL32.dll!GetSystemInfo
  1000B5E8: FF 25 C4 C0 00 10  jmp         dword ptr ds:[1000C0C4h]    ; KERNEL32.dll!VirtualAlloc
  1000B5EE: FF 25 74 C0 00 10  jmp         dword ptr ds:[1000C074h]    ; KERNEL32.dll!VirtualFree
  1000B5F4: FF 25 78 C0 00 10  jmp         dword ptr ds:[1000C078h]    ; KERNEL32.dll!FreeLibrary
  1000B5FA: FF 25 7C C0 00 10  jmp         dword ptr ds:[1000C07Ch]    ; KERNEL32.dll!LoadLibraryA
  1000B600: FF 25 80 C0 00 10  jmp         dword ptr ds:[1000C080h]    ; KERNEL32.dll!lstrlenA
  1000B606: FF 25 84 C0 00 10  jmp         dword ptr ds:[1000C084h]    ; KERNEL32.dll!MultiByteToWideChar
  1000B60C: FF 25 88 C0 00 10  jmp         dword ptr ds:[1000C088h]    ; KERNEL32.dll!GetLastError
  1000B612: FF 25 8C C0 00 10  jmp         dword ptr ds:[1000C08Ch]    ; KERNEL32.dll!GetModuleFileNameA
  1000B618: FF 25 90 C0 00 10  jmp         dword ptr ds:[1000C090h]    ; KERNEL32.dll!InterlockedExchange
  1000B61E: FF 25 94 C0 00 10  jmp         dword ptr ds:[1000C094h]    ; KERNEL32.dll!CreateThread
  1000B624: FF 25 98 C0 00 10  jmp         dword ptr ds:[1000C098h]    ; KERNEL32.dll!GetProcAddress
  1000B62A: FF 25 9C C0 00 10  jmp         dword ptr ds:[1000C09Ch]    ; KERNEL32.dll!GetModuleHandleA
  1000B630: FF 25 A0 C0 00 10  jmp         dword ptr ds:[1000C0A0h]    ; KERNEL32.dll!WideCharToMultiByte
  1000B636: FF 25 A4 C0 00 10  jmp         dword ptr ds:[1000C0A4h]    ; KERNEL32.dll!GetACP
  1000B63C: FF 25 A8 C0 00 10  jmp         dword ptr ds:[1000C0A8h]    ; KERNEL32.dll!SetThreadPriority
  1000B642: FF 25 AC C0 00 10  jmp         dword ptr ds:[1000C0ACh]    ; KERNEL32.dll!GetThreadPriority
  1000B648: FF 25 B0 C0 00 10  jmp         dword ptr ds:[1000C0B0h]    ; KERNEL32.dll!GetCurrentThread
  1000B64E: FF 25 B4 C0 00 10  jmp         dword ptr ds:[1000C0B4h]    ; KERNEL32.dll!GetTickCount
  1000B654: FF 25 B8 C0 00 10  jmp         dword ptr ds:[1000C0B8h]    ; KERNEL32.dll!SetErrorMode
  1000B65A: FF 25 BC C0 00 10  jmp         dword ptr ds:[1000C0BCh]    ; KERNEL32.dll!lstrcmpiA
  1000B660: FF 25 14 C0 00 10  jmp         dword ptr ds:[1000C014h]    ; ADVAPI32.dll!RegDeleteKeyA
  1000B666: FF 25 00 C0 00 10  jmp         dword ptr ds:[1000C000h]    ; ADVAPI32.dll!RegCloseKey
  1000B66C: FF 25 10 C0 00 10  jmp         dword ptr ds:[1000C010h]    ; ADVAPI32.dll!RegEnumKeyExA
  1000B672: FF 25 0C C0 00 10  jmp         dword ptr ds:[1000C00Ch]    ; ADVAPI32.dll!RegOpenKeyExA
  1000B678: FF 25 08 C0 00 10  jmp         dword ptr ds:[1000C008h]    ; ADVAPI32.dll!RegSetValueExA
  1000B67E: FF 25 04 C0 00 10  jmp         dword ptr ds:[1000C004h]    ; ADVAPI32.dll!RegSetValueA
  1000B684: FF 25 18 C0 00 10  jmp         dword ptr ds:[1000C018h]    ; ADVAPI32.dll!RegCreateKeyA
  1000B68A: FF 25 38 C1 00 10  jmp         dword ptr ds:[1000C138h]    ; USER32.dll!GetDlgItem
  1000B690: FF 25 10 C1 00 10  jmp         dword ptr ds:[1000C110h]    ; USER32.dll!SendMessageA
  1000B696: FF 25 EC C0 00 10  jmp         dword ptr ds:[1000C0ECh]    ; USER32.dll!wsprintfA
  1000B69C: FF 25 F0 C0 00 10  jmp         dword ptr ds:[1000C0F0h]    ; USER32.dll!GetWindowLongA
  1000B6A2: FF 25 F4 C0 00 10  jmp         dword ptr ds:[1000C0F4h]    ; USER32.dll!SetWindowLongA
  1000B6A8: FF 25 F8 C0 00 10  jmp         dword ptr ds:[1000C0F8h]    ; USER32.dll!CreateDialogParamA
  1000B6AE: FF 25 FC C0 00 10  jmp         dword ptr ds:[1000C0FCh]    ; USER32.dll!MoveWindow
  1000B6B4: FF 25 00 C1 00 10  jmp         dword ptr ds:[1000C100h]    ; USER32.dll!InvalidateRect
  1000B6BA: FF 25 04 C1 00 10  jmp         dword ptr ds:[1000C104h]    ; USER32.dll!ShowWindow
  1000B6C0: FF 25 08 C1 00 10  jmp         dword ptr ds:[1000C108h]    ; USER32.dll!DestroyWindow
  1000B6C6: FF 25 0C C1 00 10  jmp         dword ptr ds:[1000C10Ch]    ; USER32.dll!DefWindowProcA
  1000B6CC: FF 25 3C C1 00 10  jmp         dword ptr ds:[1000C13Ch]    ; USER32.dll!PeekMessageA
  1000B6D2: FF 25 14 C1 00 10  jmp         dword ptr ds:[1000C114h]    ; USER32.dll!MsgWaitForMultipleObjects
  1000B6D8: FF 25 18 C1 00 10  jmp         dword ptr ds:[1000C118h]    ; USER32.dll!wvsprintfA
  1000B6DE: FF 25 1C C1 00 10  jmp         dword ptr ds:[1000C11Ch]    ; USER32.dll!PostThreadMessageA
  1000B6E4: FF 25 20 C1 00 10  jmp         dword ptr ds:[1000C120h]    ; USER32.dll!RegisterWindowMessageA
  1000B6EA: FF 25 24 C1 00 10  jmp         dword ptr ds:[1000C124h]    ; USER32.dll!GetQueueStatus
  1000B6F0: FF 25 28 C1 00 10  jmp         dword ptr ds:[1000C128h]    ; USER32.dll!DispatchMessageA
  1000B6F6: FF 25 2C C1 00 10  jmp         dword ptr ds:[1000C12Ch]    ; USER32.dll!LoadStringA
  1000B6FC: FF 25 30 C1 00 10  jmp         dword ptr ds:[1000C130h]    ; USER32.dll!LoadStringW
  1000B702: FF 25 34 C1 00 10  jmp         dword ptr ds:[1000C134h]    ; USER32.dll!GetWindowRect
  1000B708: FF 25 40 C1 00 10  jmp         dword ptr ds:[1000C140h]    ; USER32.dll!GetDesktopWindow
  1000B70E: FF 25 20 C0 00 10  jmp         dword ptr ds:[1000C020h]    ; COMCTL32.dll!ord#17
  1000B714: FF 25 68 C1 00 10  jmp         dword ptr ds:[1000C168h]    ; ole32.dll!CoTaskMemAlloc
  1000B71A: FF 25 64 C1 00 10  jmp         dword ptr ds:[1000C164h]    ; ole32.dll!CoCreateInstance
  1000B720: FF 25 60 C1 00 10  jmp         dword ptr ds:[1000C160h]    ; ole32.dll!CoUninitialize
  1000B726: FF 25 6C C1 00 10  jmp         dword ptr ds:[1000C16Ch]    ; ole32.dll!CoFreeUnusedLibraries
  1000B72C: FF 25 54 C1 00 10  jmp         dword ptr ds:[1000C154h]    ; ole32.dll!CoInitialize
  1000B732: FF 25 58 C1 00 10  jmp         dword ptr ds:[1000C158h]    ; ole32.dll!CoTaskMemFree
  1000B738: FF 25 5C C1 00 10  jmp         dword ptr ds:[1000C15Ch]    ; ole32.dll!StringFromGUID2
  1000B73E: FF 25 E0 C0 00 10  jmp         dword ptr ds:[1000C0E0h]    ; OLEAUT32.dll!ord#2
  1000B744: FF 25 E4 C0 00 10  jmp         dword ptr ds:[1000C0E4h]    ; OLEAUT32.dll!ord#6
  1000B74A: FF 25 74 C1 00 10  jmp         dword ptr ds:[1000C174h]    ; px_ac3dec.dll!AC3_DeleteHandle
  1000B750: FF 25 78 C1 00 10  jmp         dword ptr ds:[1000C178h]    ; px_ac3dec.dll!AC3_ReleaseConfigure
  1000B756: FF 25 7C C1 00 10  jmp         dword ptr ds:[1000C17Ch]    ; px_ac3dec.dll!AC3_GetConfigure
  1000B75C: FF 25 80 C1 00 10  jmp         dword ptr ds:[1000C180h]    ; px_ac3dec.dll!AC3_Decode
  1000B762: FF 25 84 C1 00 10  jmp         dword ptr ds:[1000C184h]    ; px_ac3dec.dll!AC3_DetectConfigure
  1000B768: FF 25 88 C1 00 10  jmp         dword ptr ds:[1000C188h]    ; px_ac3dec.dll!AC3_SetConfigure
  1000B76E: FF 25 8C C1 00 10  jmp         dword ptr ds:[1000C18Ch]    ; px_ac3dec.dll!AC3_CreateHandle
  1000B774: CC                 int         3
  1000B775: CC                 int         3
  1000B776: CC                 int         3
  1000B777: CC                 int         3
  1000B778: CC                 int         3
  1000B779: CC                 int         3
  1000B77A: CC                 int         3
  1000B77B: CC                 int         3
  1000B77C: CC                 int         3
  1000B77D: CC                 int         3
  1000B77E: CC                 int         3
  1000B77F: CC                 int         3
  1000B780: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B783: E9 88 70 FF FF     jmp         10002810
  1000B788: B8 50 0E 01 10     mov         eax,10010E50h
  1000B78D: E9 6A FC FF FF     jmp         1000B3FC
  1000B792: CC                 int         3
  1000B793: CC                 int         3
  1000B794: CC                 int         3
  1000B795: CC                 int         3
  1000B796: CC                 int         3
  1000B797: CC                 int         3
  1000B798: CC                 int         3
  1000B799: CC                 int         3
  1000B79A: CC                 int         3
  1000B79B: CC                 int         3
  1000B79C: CC                 int         3
  1000B79D: CC                 int         3
  1000B79E: CC                 int         3
  1000B79F: CC                 int         3
  1000B7A0: 8D 4D 04           lea         ecx,[ebp+4]
  1000B7A3: E9 F8 6D FF FF     jmp         100025A0
  1000B7A8: B8 78 0E 01 10     mov         eax,10010E78h
  1000B7AD: E9 4A FC FF FF     jmp         1000B3FC
  1000B7B2: CC                 int         3
  1000B7B3: CC                 int         3
  1000B7B4: CC                 int         3
  1000B7B5: CC                 int         3
  1000B7B6: CC                 int         3
  1000B7B7: CC                 int         3
  1000B7B8: CC                 int         3
  1000B7B9: CC                 int         3
  1000B7BA: CC                 int         3
  1000B7BB: CC                 int         3
  1000B7BC: CC                 int         3
  1000B7BD: CC                 int         3
  1000B7BE: CC                 int         3
  1000B7BF: CC                 int         3
  1000B7C0: 8D 4D 08           lea         ecx,[ebp+8]
  1000B7C3: E9 D8 6D FF FF     jmp         100025A0
  1000B7C8: B8 A0 0E 01 10     mov         eax,10010EA0h
  1000B7CD: E9 2A FC FF FF     jmp         1000B3FC
  1000B7D2: CC                 int         3
  1000B7D3: CC                 int         3
  1000B7D4: CC                 int         3
  1000B7D5: CC                 int         3
  1000B7D6: CC                 int         3
  1000B7D7: CC                 int         3
  1000B7D8: CC                 int         3
  1000B7D9: CC                 int         3
  1000B7DA: CC                 int         3
  1000B7DB: CC                 int         3
  1000B7DC: CC                 int         3
  1000B7DD: CC                 int         3
  1000B7DE: CC                 int         3
  1000B7DF: CC                 int         3
  1000B7E0: 8D 4D 04           lea         ecx,[ebp+4]
  1000B7E3: E9 B8 6D FF FF     jmp         100025A0
  1000B7E8: B8 C8 0E 01 10     mov         eax,10010EC8h
  1000B7ED: E9 0A FC FF FF     jmp         1000B3FC
  1000B7F2: CC                 int         3
  1000B7F3: CC                 int         3
  1000B7F4: CC                 int         3
  1000B7F5: CC                 int         3
  1000B7F6: CC                 int         3
  1000B7F7: CC                 int         3
  1000B7F8: CC                 int         3
  1000B7F9: CC                 int         3
  1000B7FA: CC                 int         3
  1000B7FB: CC                 int         3
  1000B7FC: CC                 int         3
  1000B7FD: CC                 int         3
  1000B7FE: CC                 int         3
  1000B7FF: CC                 int         3
  1000B800: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B803: E9 08 70 FF FF     jmp         10002810
  1000B808: B8 F0 0E 01 10     mov         eax,10010EF0h
  1000B80D: E9 EA FB FF FF     jmp         1000B3FC
  1000B812: CC                 int         3
  1000B813: CC                 int         3
  1000B814: CC                 int         3
  1000B815: CC                 int         3
  1000B816: CC                 int         3
  1000B817: CC                 int         3
  1000B818: CC                 int         3
  1000B819: CC                 int         3
  1000B81A: CC                 int         3
  1000B81B: CC                 int         3
  1000B81C: CC                 int         3
  1000B81D: CC                 int         3
  1000B81E: CC                 int         3
  1000B81F: CC                 int         3
  1000B820: 8D 4D 04           lea         ecx,[ebp+4]
  1000B823: E9 78 6D FF FF     jmp         100025A0
  1000B828: B8 18 0F 01 10     mov         eax,10010F18h
  1000B82D: E9 CA FB FF FF     jmp         1000B3FC
  1000B832: CC                 int         3
  1000B833: CC                 int         3
  1000B834: CC                 int         3
  1000B835: CC                 int         3
  1000B836: CC                 int         3
  1000B837: CC                 int         3
  1000B838: CC                 int         3
  1000B839: CC                 int         3
  1000B83A: CC                 int         3
  1000B83B: CC                 int         3
  1000B83C: CC                 int         3
  1000B83D: CC                 int         3
  1000B83E: CC                 int         3
  1000B83F: CC                 int         3
  1000B840: 8D 4D 08           lea         ecx,[ebp+8]
  1000B843: E9 58 6D FF FF     jmp         100025A0
  1000B848: B8 40 0F 01 10     mov         eax,10010F40h
  1000B84D: E9 AA FB FF FF     jmp         1000B3FC
  1000B852: CC                 int         3
  1000B853: CC                 int         3
  1000B854: CC                 int         3
  1000B855: CC                 int         3
  1000B856: CC                 int         3
  1000B857: CC                 int         3
  1000B858: CC                 int         3
  1000B859: CC                 int         3
  1000B85A: CC                 int         3
  1000B85B: CC                 int         3
  1000B85C: CC                 int         3
  1000B85D: CC                 int         3
  1000B85E: CC                 int         3
  1000B85F: CC                 int         3
  1000B860: 8D 4D F0           lea         ecx,[ebp-10h]
  1000B863: E9 38 6D FF FF     jmp         100025A0
  1000B868: B8 68 0F 01 10     mov         eax,10010F68h
  1000B86D: E9 8A FB FF FF     jmp         1000B3FC
  1000B872: CC                 int         3
  1000B873: CC                 int         3
  1000B874: CC                 int         3
  1000B875: CC                 int         3
  1000B876: CC                 int         3
  1000B877: CC                 int         3
  1000B878: CC                 int         3
  1000B879: CC                 int         3
  1000B87A: CC                 int         3
  1000B87B: CC                 int         3
  1000B87C: CC                 int         3
  1000B87D: CC                 int         3
  1000B87E: CC                 int         3
  1000B87F: CC                 int         3
  1000B880: 8D 4D F0           lea         ecx,[ebp-10h]
  1000B883: E9 18 6D FF FF     jmp         100025A0
  1000B888: B8 90 0F 01 10     mov         eax,10010F90h
  1000B88D: E9 6A FB FF FF     jmp         1000B3FC
  1000B892: CC                 int         3
  1000B893: CC                 int         3
  1000B894: CC                 int         3
  1000B895: CC                 int         3
  1000B896: CC                 int         3
  1000B897: CC                 int         3
  1000B898: CC                 int         3
  1000B899: CC                 int         3
  1000B89A: CC                 int         3
  1000B89B: CC                 int         3
  1000B89C: CC                 int         3
  1000B89D: CC                 int         3
  1000B89E: CC                 int         3
  1000B89F: CC                 int         3
  1000B8A0: 8D 4D F0           lea         ecx,[ebp-10h]
  1000B8A3: E9 F8 6C FF FF     jmp         100025A0
  1000B8A8: B8 B8 0F 01 10     mov         eax,10010FB8h
  1000B8AD: E9 4A FB FF FF     jmp         1000B3FC
  1000B8B2: CC                 int         3
  1000B8B3: CC                 int         3
  1000B8B4: CC                 int         3
  1000B8B5: CC                 int         3
  1000B8B6: CC                 int         3
  1000B8B7: CC                 int         3
  1000B8B8: CC                 int         3
  1000B8B9: CC                 int         3
  1000B8BA: CC                 int         3
  1000B8BB: CC                 int         3
  1000B8BC: CC                 int         3
  1000B8BD: CC                 int         3
  1000B8BE: CC                 int         3
  1000B8BF: CC                 int         3
  1000B8C0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000B8C3: 50                 push        eax
  1000B8C4: E8 27 FB FF FF     call        1000B3F0
  1000B8C9: 59                 pop         ecx
  1000B8CA: C3                 ret
  1000B8CB: B8 E0 0F 01 10     mov         eax,10010FE0h
  1000B8D0: E9 27 FB FF FF     jmp         1000B3FC
  1000B8D5: CC                 int         3
  1000B8D6: CC                 int         3
  1000B8D7: CC                 int         3
  1000B8D8: CC                 int         3
  1000B8D9: CC                 int         3
  1000B8DA: CC                 int         3
  1000B8DB: CC                 int         3
  1000B8DC: CC                 int         3
  1000B8DD: CC                 int         3
  1000B8DE: CC                 int         3
  1000B8DF: CC                 int         3
  1000B8E0: 8D 4D F0           lea         ecx,[ebp-10h]
  1000B8E3: E9 B8 6C FF FF     jmp         100025A0
  1000B8E8: B8 08 10 01 10     mov         eax,10011008h
  1000B8ED: E9 0A FB FF FF     jmp         1000B3FC
  1000B8F2: CC                 int         3
  1000B8F3: CC                 int         3
  1000B8F4: CC                 int         3
  1000B8F5: CC                 int         3
  1000B8F6: CC                 int         3
  1000B8F7: CC                 int         3
  1000B8F8: CC                 int         3
  1000B8F9: CC                 int         3
  1000B8FA: CC                 int         3
  1000B8FB: CC                 int         3
  1000B8FC: CC                 int         3
  1000B8FD: CC                 int         3
  1000B8FE: CC                 int         3
  1000B8FF: CC                 int         3
  1000B900: 8D 4D F0           lea         ecx,[ebp-10h]
  1000B903: E9 98 6C FF FF     jmp         100025A0
  1000B908: B8 30 10 01 10     mov         eax,10011030h
  1000B90D: E9 EA FA FF FF     jmp         1000B3FC
  1000B912: CC                 int         3
  1000B913: CC                 int         3
  1000B914: CC                 int         3
  1000B915: CC                 int         3
  1000B916: CC                 int         3
  1000B917: CC                 int         3
  1000B918: CC                 int         3
  1000B919: CC                 int         3
  1000B91A: CC                 int         3
  1000B91B: CC                 int         3
  1000B91C: CC                 int         3
  1000B91D: CC                 int         3
  1000B91E: CC                 int         3
  1000B91F: CC                 int         3
  1000B920: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B923: 83 C1 18           add         ecx,18h
  1000B926: E9 C5 E7 FF FF     jmp         1000A0F0
  1000B92B: B8 58 10 01 10     mov         eax,10011058h
  1000B930: E9 C7 FA FF FF     jmp         1000B3FC
  1000B935: CC                 int         3
  1000B936: CC                 int         3
  1000B937: CC                 int         3
  1000B938: CC                 int         3
  1000B939: CC                 int         3
  1000B93A: CC                 int         3
  1000B93B: CC                 int         3
  1000B93C: CC                 int         3
  1000B93D: CC                 int         3
  1000B93E: CC                 int         3
  1000B93F: CC                 int         3
  1000B940: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B943: 83 C1 18           add         ecx,18h
  1000B946: E9 A5 E7 FF FF     jmp         1000A0F0
  1000B94B: B8 80 10 01 10     mov         eax,10011080h
  1000B950: E9 A7 FA FF FF     jmp         1000B3FC
  1000B955: CC                 int         3
  1000B956: CC                 int         3
  1000B957: CC                 int         3
  1000B958: CC                 int         3
  1000B959: CC                 int         3
  1000B95A: CC                 int         3
  1000B95B: CC                 int         3
  1000B95C: CC                 int         3
  1000B95D: CC                 int         3
  1000B95E: CC                 int         3
  1000B95F: CC                 int         3
  1000B960: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000B963: 50                 push        eax
  1000B964: E8 87 FA FF FF     call        1000B3F0
  1000B969: 59                 pop         ecx
  1000B96A: C3                 ret
  1000B96B: B8 A8 10 01 10     mov         eax,100110A8h
  1000B970: E9 87 FA FF FF     jmp         1000B3FC
  1000B975: CC                 int         3
  1000B976: CC                 int         3
  1000B977: CC                 int         3
  1000B978: CC                 int         3
  1000B979: CC                 int         3
  1000B97A: CC                 int         3
  1000B97B: CC                 int         3
  1000B97C: CC                 int         3
  1000B97D: CC                 int         3
  1000B97E: CC                 int         3
  1000B97F: CC                 int         3
  1000B980: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000B983: 50                 push        eax
  1000B984: E8 67 FA FF FF     call        1000B3F0
  1000B989: 59                 pop         ecx
  1000B98A: C3                 ret
  1000B98B: B8 D0 10 01 10     mov         eax,100110D0h
  1000B990: E9 67 FA FF FF     jmp         1000B3FC
  1000B995: CC                 int         3
  1000B996: CC                 int         3
  1000B997: CC                 int         3
  1000B998: CC                 int         3
  1000B999: CC                 int         3
  1000B99A: CC                 int         3
  1000B99B: CC                 int         3
  1000B99C: CC                 int         3
  1000B99D: CC                 int         3
  1000B99E: CC                 int         3
  1000B99F: CC                 int         3
  1000B9A0: 8D 8D 64 FF FF FF  lea         ecx,[ebp+FFFFFF64h]
  1000B9A6: E9 95 C3 FF FF     jmp         10007D40
  1000B9AB: B8 F8 10 01 10     mov         eax,100110F8h
  1000B9B0: E9 47 FA FF FF     jmp         1000B3FC
  1000B9B5: CC                 int         3
  1000B9B6: CC                 int         3
  1000B9B7: CC                 int         3
  1000B9B8: CC                 int         3
  1000B9B9: CC                 int         3
  1000B9BA: CC                 int         3
  1000B9BB: CC                 int         3
  1000B9BC: CC                 int         3
  1000B9BD: CC                 int         3
  1000B9BE: CC                 int         3
  1000B9BF: CC                 int         3
  1000B9C0: 8D 4D AC           lea         ecx,[ebp-54h]
  1000B9C3: E9 78 C3 FF FF     jmp         10007D40
  1000B9C8: B8 20 11 01 10     mov         eax,10011120h
  1000B9CD: E9 2A FA FF FF     jmp         1000B3FC
  1000B9D2: CC                 int         3
  1000B9D3: CC                 int         3
  1000B9D4: CC                 int         3
  1000B9D5: CC                 int         3
  1000B9D6: CC                 int         3
  1000B9D7: CC                 int         3
  1000B9D8: CC                 int         3
  1000B9D9: CC                 int         3
  1000B9DA: CC                 int         3
  1000B9DB: CC                 int         3
  1000B9DC: CC                 int         3
  1000B9DD: CC                 int         3
  1000B9DE: CC                 int         3
  1000B9DF: CC                 int         3
  1000B9E0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B9E3: E9 28 6E FF FF     jmp         10002810
  1000B9E8: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000B9EB: 83 C1 34           add         ecx,34h
  1000B9EE: E9 4D C3 FF FF     jmp         10007D40
  1000B9F3: B8 48 11 01 10     mov         eax,10011148h
  1000B9F8: E9 FF F9 FF FF     jmp         1000B3FC
  1000B9FD: CC                 int         3
  1000B9FE: CC                 int         3
  1000B9FF: CC                 int         3
  1000BA00: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BA03: E9 08 6E FF FF     jmp         10002810
  1000BA08: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BA0B: 83 C1 34           add         ecx,34h
  1000BA0E: E9 2D C3 FF FF     jmp         10007D40
  1000BA13: B8 78 11 01 10     mov         eax,10011178h
  1000BA18: E9 DF F9 FF FF     jmp         1000B3FC
  1000BA1D: CC                 int         3
  1000BA1E: CC                 int         3
  1000BA1F: CC                 int         3
  1000BA20: 8D 4D 08           lea         ecx,[ebp+8]
  1000BA23: E9 78 6B FF FF     jmp         100025A0
  1000BA28: B8 A8 11 01 10     mov         eax,100111A8h
  1000BA2D: E9 CA F9 FF FF     jmp         1000B3FC
  1000BA32: CC                 int         3
  1000BA33: CC                 int         3
  1000BA34: CC                 int         3
  1000BA35: CC                 int         3
  1000BA36: CC                 int         3
  1000BA37: CC                 int         3
  1000BA38: CC                 int         3
  1000BA39: CC                 int         3
  1000BA3A: CC                 int         3
  1000BA3B: CC                 int         3
  1000BA3C: CC                 int         3
  1000BA3D: CC                 int         3
  1000BA3E: CC                 int         3
  1000BA3F: CC                 int         3
  1000BA40: 8D 4D 04           lea         ecx,[ebp+4]
  1000BA43: E9 58 6B FF FF     jmp         100025A0
  1000BA48: B8 D0 11 01 10     mov         eax,100111D0h
  1000BA4D: E9 AA F9 FF FF     jmp         1000B3FC
  1000BA52: CC                 int         3
  1000BA53: CC                 int         3
  1000BA54: CC                 int         3
  1000BA55: CC                 int         3
  1000BA56: CC                 int         3
  1000BA57: CC                 int         3
  1000BA58: CC                 int         3
  1000BA59: CC                 int         3
  1000BA5A: CC                 int         3
  1000BA5B: CC                 int         3
  1000BA5C: CC                 int         3
  1000BA5D: CC                 int         3
  1000BA5E: CC                 int         3
  1000BA5F: CC                 int         3
  1000BA60: 8D 4D 04           lea         ecx,[ebp+4]
  1000BA63: E9 38 6B FF FF     jmp         100025A0
  1000BA68: B8 F8 11 01 10     mov         eax,100111F8h
  1000BA6D: E9 8A F9 FF FF     jmp         1000B3FC
  1000BA72: CC                 int         3
  1000BA73: CC                 int         3
  1000BA74: CC                 int         3
  1000BA75: CC                 int         3
  1000BA76: CC                 int         3
  1000BA77: CC                 int         3
  1000BA78: CC                 int         3
  1000BA79: CC                 int         3
  1000BA7A: CC                 int         3
  1000BA7B: CC                 int         3
  1000BA7C: CC                 int         3
  1000BA7D: CC                 int         3
  1000BA7E: CC                 int         3
  1000BA7F: CC                 int         3
  1000BA80: 8D 4D 08           lea         ecx,[ebp+8]
  1000BA83: E9 18 6B FF FF     jmp         100025A0
  1000BA88: B8 20 12 01 10     mov         eax,10011220h
  1000BA8D: E9 6A F9 FF FF     jmp         1000B3FC
  1000BA92: CC                 int         3
  1000BA93: CC                 int         3
  1000BA94: CC                 int         3
  1000BA95: CC                 int         3
  1000BA96: CC                 int         3
  1000BA97: CC                 int         3
  1000BA98: CC                 int         3
  1000BA99: CC                 int         3
  1000BA9A: CC                 int         3
  1000BA9B: CC                 int         3
  1000BA9C: CC                 int         3
  1000BA9D: CC                 int         3
  1000BA9E: CC                 int         3
  1000BA9F: CC                 int         3
  1000BAA0: 8B 45 08           mov         eax,dword ptr [ebp+8]
  1000BAA3: 50                 push        eax
  1000BAA4: E8 47 F9 FF FF     call        1000B3F0
  1000BAA9: 59                 pop         ecx
  1000BAAA: C3                 ret
  1000BAAB: B8 48 12 01 10     mov         eax,10011248h
  1000BAB0: E9 47 F9 FF FF     jmp         1000B3FC
  1000BAB5: CC                 int         3
  1000BAB6: CC                 int         3
  1000BAB7: CC                 int         3
  1000BAB8: CC                 int         3
  1000BAB9: CC                 int         3
  1000BABA: CC                 int         3
  1000BABB: CC                 int         3
  1000BABC: CC                 int         3
  1000BABD: CC                 int         3
  1000BABE: CC                 int         3
  1000BABF: CC                 int         3
  1000BAC0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BAC3: E9 B8 7C FF FF     jmp         10003780
  1000BAC8: B8 70 12 01 10     mov         eax,10011270h
  1000BACD: E9 2A F9 FF FF     jmp         1000B3FC
  1000BAD2: CC                 int         3
  1000BAD3: CC                 int         3
  1000BAD4: CC                 int         3
  1000BAD5: CC                 int         3
  1000BAD6: CC                 int         3
  1000BAD7: CC                 int         3
  1000BAD8: CC                 int         3
  1000BAD9: CC                 int         3
  1000BADA: CC                 int         3
  1000BADB: CC                 int         3
  1000BADC: CC                 int         3
  1000BADD: CC                 int         3
  1000BADE: CC                 int         3
  1000BADF: CC                 int         3
  1000BAE0: 8D 4D 08           lea         ecx,[ebp+8]
  1000BAE3: E9 B8 6A FF FF     jmp         100025A0
  1000BAE8: B8 98 12 01 10     mov         eax,10011298h
  1000BAED: E9 0A F9 FF FF     jmp         1000B3FC
  1000BAF2: CC                 int         3
  1000BAF3: CC                 int         3
  1000BAF4: CC                 int         3
  1000BAF5: CC                 int         3
  1000BAF6: CC                 int         3
  1000BAF7: CC                 int         3
  1000BAF8: CC                 int         3
  1000BAF9: CC                 int         3
  1000BAFA: CC                 int         3
  1000BAFB: CC                 int         3
  1000BAFC: CC                 int         3
  1000BAFD: CC                 int         3
  1000BAFE: CC                 int         3
  1000BAFF: CC                 int         3
  1000BB00: 8D 4D 08           lea         ecx,[ebp+8]
  1000BB03: E9 98 6A FF FF     jmp         100025A0
  1000BB08: B8 C0 12 01 10     mov         eax,100112C0h
  1000BB0D: E9 EA F8 FF FF     jmp         1000B3FC
  1000BB12: CC                 int         3
  1000BB13: CC                 int         3
  1000BB14: CC                 int         3
  1000BB15: CC                 int         3
  1000BB16: CC                 int         3
  1000BB17: CC                 int         3
  1000BB18: CC                 int         3
  1000BB19: CC                 int         3
  1000BB1A: CC                 int         3
  1000BB1B: CC                 int         3
  1000BB1C: CC                 int         3
  1000BB1D: CC                 int         3
  1000BB1E: CC                 int         3
  1000BB1F: CC                 int         3
  1000BB20: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BB23: E9 D8 98 FF FF     jmp         10005400
  1000BB28: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BB2B: 81 C1 A4 00 00 00  add         ecx,0A4h
  1000BB31: E9 9A 98 FF FF     jmp         100053D0
  1000BB36: B8 E8 12 01 10     mov         eax,100112E8h
  1000BB3B: E9 BC F8 FF FF     jmp         1000B3FC
  1000BB40: 8D 4D 04           lea         ecx,[ebp+4]
  1000BB43: E9 58 6A FF FF     jmp         100025A0
  1000BB48: B8 18 13 01 10     mov         eax,10011318h
  1000BB4D: E9 AA F8 FF FF     jmp         1000B3FC
  1000BB52: CC                 int         3
  1000BB53: CC                 int         3
  1000BB54: CC                 int         3
  1000BB55: CC                 int         3
  1000BB56: CC                 int         3
  1000BB57: CC                 int         3
  1000BB58: CC                 int         3
  1000BB59: CC                 int         3
  1000BB5A: CC                 int         3
  1000BB5B: CC                 int         3
  1000BB5C: CC                 int         3
  1000BB5D: CC                 int         3
  1000BB5E: CC                 int         3
  1000BB5F: CC                 int         3
  1000BB60: 8D 4D F0           lea         ecx,[ebp-10h]
  1000BB63: E9 38 6A FF FF     jmp         100025A0
  1000BB68: B8 40 13 01 10     mov         eax,10011340h
  1000BB6D: E9 8A F8 FF FF     jmp         1000B3FC
  1000BB72: CC                 int         3
  1000BB73: CC                 int         3
  1000BB74: CC                 int         3
  1000BB75: CC                 int         3
  1000BB76: CC                 int         3
  1000BB77: CC                 int         3
  1000BB78: CC                 int         3
  1000BB79: CC                 int         3
  1000BB7A: CC                 int         3
  1000BB7B: CC                 int         3
  1000BB7C: CC                 int         3
  1000BB7D: CC                 int         3
  1000BB7E: CC                 int         3
  1000BB7F: CC                 int         3
  1000BB80: 8D 4D E8           lea         ecx,[ebp-18h]
  1000BB83: E9 18 6A FF FF     jmp         100025A0
  1000BB88: B8 68 13 01 10     mov         eax,10011368h
  1000BB8D: E9 6A F8 FF FF     jmp         1000B3FC
  1000BB92: CC                 int         3
  1000BB93: CC                 int         3
  1000BB94: CC                 int         3
  1000BB95: CC                 int         3
  1000BB96: CC                 int         3
  1000BB97: CC                 int         3
  1000BB98: CC                 int         3
  1000BB99: CC                 int         3
  1000BB9A: CC                 int         3
  1000BB9B: CC                 int         3
  1000BB9C: CC                 int         3
  1000BB9D: CC                 int         3
  1000BB9E: CC                 int         3
  1000BB9F: CC                 int         3
  1000BBA0: 8D 4D AC           lea         ecx,[ebp-54h]
  1000BBA3: E9 98 C1 FF FF     jmp         10007D40
  1000BBA8: B8 90 13 01 10     mov         eax,10011390h
  1000BBAD: E9 4A F8 FF FF     jmp         1000B3FC
  1000BBB2: CC                 int         3
  1000BBB3: CC                 int         3
  1000BBB4: CC                 int         3
  1000BBB5: CC                 int         3
  1000BBB6: CC                 int         3
  1000BBB7: CC                 int         3
  1000BBB8: CC                 int         3
  1000BBB9: CC                 int         3
  1000BBBA: CC                 int         3
  1000BBBB: CC                 int         3
  1000BBBC: CC                 int         3
  1000BBBD: CC                 int         3
  1000BBBE: CC                 int         3
  1000BBBF: CC                 int         3
  1000BBC0: 8D 4D F0           lea         ecx,[ebp-10h]
  1000BBC3: E9 58 AF FF FF     jmp         10006B20
  1000BBC8: B8 B8 13 01 10     mov         eax,100113B8h
  1000BBCD: E9 2A F8 FF FF     jmp         1000B3FC
  1000BBD2: CC                 int         3
  1000BBD3: CC                 int         3
  1000BBD4: CC                 int         3
  1000BBD5: CC                 int         3
  1000BBD6: CC                 int         3
  1000BBD7: CC                 int         3
  1000BBD8: CC                 int         3
  1000BBD9: CC                 int         3
  1000BBDA: CC                 int         3
  1000BBDB: CC                 int         3
  1000BBDC: CC                 int         3
  1000BBDD: CC                 int         3
  1000BBDE: CC                 int         3
  1000BBDF: CC                 int         3
  1000BBE0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BBE3: E9 28 6C FF FF     jmp         10002810
  1000BBE8: 83 7D F0 00        cmp         dword ptr [ebp-10h],0
  1000BBEC: 0F 84 0E 00 00 00  je          1000BC00
  1000BBF2: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1000BBF5: 83 C0 10           add         eax,10h
  1000BBF8: 89 45 FC           mov         dword ptr [ebp-4],eax
  1000BBFB: E9 07 00 00 00     jmp         1000BC07
  1000BC00: C7 45 FC 00 00 00  mov         dword ptr [ebp-4],0
            00
  1000BC07: 8B 4D FC           mov         ecx,dword ptr [ebp-4]
  1000BC0A: E9 C1 97 FF FF     jmp         100053D0
  1000BC0F: B8 E0 13 01 10     mov         eax,100113E0h
  1000BC14: E9 E3 F7 FF FF     jmp         1000B3FC
  1000BC19: CC                 int         3
  1000BC1A: CC                 int         3
  1000BC1B: CC                 int         3
  1000BC1C: CC                 int         3
  1000BC1D: CC                 int         3
  1000BC1E: CC                 int         3
  1000BC1F: CC                 int         3
  1000BC20: 8D 4D 04           lea         ecx,[ebp+4]
  1000BC23: E9 78 69 FF FF     jmp         100025A0
  1000BC28: B8 10 14 01 10     mov         eax,10011410h
  1000BC2D: E9 CA F7 FF FF     jmp         1000B3FC
  1000BC32: CC                 int         3
  1000BC33: CC                 int         3
  1000BC34: CC                 int         3
  1000BC35: CC                 int         3
  1000BC36: CC                 int         3
  1000BC37: CC                 int         3
  1000BC38: CC                 int         3
  1000BC39: CC                 int         3
  1000BC3A: CC                 int         3
  1000BC3B: CC                 int         3
  1000BC3C: CC                 int         3
  1000BC3D: CC                 int         3
  1000BC3E: CC                 int         3
  1000BC3F: CC                 int         3
  1000BC40: 8D 4D 04           lea         ecx,[ebp+4]
  1000BC43: E9 58 69 FF FF     jmp         100025A0
  1000BC48: B8 38 14 01 10     mov         eax,10011438h
  1000BC4D: E9 AA F7 FF FF     jmp         1000B3FC
  1000BC52: CC                 int         3
  1000BC53: CC                 int         3
  1000BC54: CC                 int         3
  1000BC55: CC                 int         3
  1000BC56: CC                 int         3
  1000BC57: CC                 int         3
  1000BC58: CC                 int         3
  1000BC59: CC                 int         3
  1000BC5A: CC                 int         3
  1000BC5B: CC                 int         3
  1000BC5C: CC                 int         3
  1000BC5D: CC                 int         3
  1000BC5E: CC                 int         3
  1000BC5F: CC                 int         3
  1000BC60: 8D 4D 04           lea         ecx,[ebp+4]
  1000BC63: E9 38 69 FF FF     jmp         100025A0
  1000BC68: B8 60 14 01 10     mov         eax,10011460h
  1000BC6D: E9 8A F7 FF FF     jmp         1000B3FC
  1000BC72: CC                 int         3
  1000BC73: CC                 int         3
  1000BC74: CC                 int         3
  1000BC75: CC                 int         3
  1000BC76: CC                 int         3
  1000BC77: CC                 int         3
  1000BC78: CC                 int         3
  1000BC79: CC                 int         3
  1000BC7A: CC                 int         3
  1000BC7B: CC                 int         3
  1000BC7C: CC                 int         3
  1000BC7D: CC                 int         3
  1000BC7E: CC                 int         3
  1000BC7F: CC                 int         3
  1000BC80: 8D 4D 04           lea         ecx,[ebp+4]
  1000BC83: E9 18 69 FF FF     jmp         100025A0
  1000BC88: B8 88 14 01 10     mov         eax,10011488h
  1000BC8D: E9 6A F7 FF FF     jmp         1000B3FC
  1000BC92: CC                 int         3
  1000BC93: CC                 int         3
  1000BC94: CC                 int         3
  1000BC95: CC                 int         3
  1000BC96: CC                 int         3
  1000BC97: CC                 int         3
  1000BC98: CC                 int         3
  1000BC99: CC                 int         3
  1000BC9A: CC                 int         3
  1000BC9B: CC                 int         3
  1000BC9C: CC                 int         3
  1000BC9D: CC                 int         3
  1000BC9E: CC                 int         3
  1000BC9F: CC                 int         3
  1000BCA0: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1000BCA3: 50                 push        eax
  1000BCA4: E8 47 F7 FF FF     call        1000B3F0
  1000BCA9: 59                 pop         ecx
  1000BCAA: C3                 ret
  1000BCAB: B8 B0 14 01 10     mov         eax,100114B0h
  1000BCB0: E9 47 F7 FF FF     jmp         1000B3FC
  1000BCB5: CC                 int         3
  1000BCB6: CC                 int         3
  1000BCB7: CC                 int         3
  1000BCB8: CC                 int         3
  1000BCB9: CC                 int         3
  1000BCBA: CC                 int         3
  1000BCBB: CC                 int         3
  1000BCBC: CC                 int         3
  1000BCBD: CC                 int         3
  1000BCBE: CC                 int         3
  1000BCBF: CC                 int         3
  1000BCC0: 8D 4D F0           lea         ecx,[ebp-10h]
  1000BCC3: E9 D8 68 FF FF     jmp         100025A0
  1000BCC8: B8 D8 14 01 10     mov         eax,100114D8h
  1000BCCD: E9 2A F7 FF FF     jmp         1000B3FC
  1000BCD2: CC                 int         3
  1000BCD3: CC                 int         3
  1000BCD4: CC                 int         3
  1000BCD5: CC                 int         3
  1000BCD6: CC                 int         3
  1000BCD7: CC                 int         3
  1000BCD8: CC                 int         3
  1000BCD9: CC                 int         3
  1000BCDA: CC                 int         3
  1000BCDB: CC                 int         3
  1000BCDC: CC                 int         3
  1000BCDD: CC                 int         3
  1000BCDE: CC                 int         3
  1000BCDF: CC                 int         3
  1000BCE0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BCE3: E9 98 A1 FF FF     jmp         10005E80
  1000BCE8: B8 00 15 01 10     mov         eax,10011500h
  1000BCED: E9 0A F7 FF FF     jmp         1000B3FC
  1000BCF2: CC                 int         3
  1000BCF3: CC                 int         3
  1000BCF4: CC                 int         3
  1000BCF5: CC                 int         3
  1000BCF6: CC                 int         3
  1000BCF7: CC                 int         3
  1000BCF8: CC                 int         3
  1000BCF9: CC                 int         3
  1000BCFA: CC                 int         3
  1000BCFB: CC                 int         3
  1000BCFC: CC                 int         3
  1000BCFD: CC                 int         3
  1000BCFE: CC                 int         3
  1000BCFF: CC                 int         3
  1000BD00: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BD03: E9 C8 67 FF FF     jmp         100024D0
  1000BD08: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BD0B: 83 C1 5C           add         ecx,5Ch
  1000BD0E: E9 BD 96 FF FF     jmp         100053D0
  1000BD13: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BD16: 83 C1 74           add         ecx,74h
  1000BD19: E9 B2 96 FF FF     jmp         100053D0
  1000BD1E: B8 28 15 01 10     mov         eax,10011528h
  1000BD23: E9 D4 F6 FF FF     jmp         1000B3FC
  1000BD28: CC                 int         3
  1000BD29: CC                 int         3
  1000BD2A: CC                 int         3
  1000BD2B: CC                 int         3
  1000BD2C: CC                 int         3
  1000BD2D: CC                 int         3
  1000BD2E: CC                 int         3
  1000BD2F: CC                 int         3
  1000BD30: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1000BD33: 50                 push        eax
  1000BD34: E8 B7 F6 FF FF     call        1000B3F0
  1000BD39: 59                 pop         ecx
  1000BD3A: C3                 ret
  1000BD3B: 8B 45 F0           mov         eax,dword ptr [ebp-10h]
  1000BD3E: 50                 push        eax
  1000BD3F: E8 AC F6 FF FF     call        1000B3F0
  1000BD44: 59                 pop         ecx
  1000BD45: C3                 ret
  1000BD46: B8 60 15 01 10     mov         eax,10011560h
  1000BD4B: E9 AC F6 FF FF     jmp         1000B3FC
  1000BD50: 8D 4D 04           lea         ecx,[ebp+4]
  1000BD53: E9 48 68 FF FF     jmp         100025A0
  1000BD58: 8D 4D F0           lea         ecx,[ebp-10h]
  1000BD5B: E9 40 68 FF FF     jmp         100025A0
  1000BD60: B8 90 15 01 10     mov         eax,10011590h
  1000BD65: E9 92 F6 FF FF     jmp         1000B3FC
  1000BD6A: CC                 int         3
  1000BD6B: CC                 int         3
  1000BD6C: CC                 int         3
  1000BD6D: CC                 int         3
  1000BD6E: CC                 int         3
  1000BD6F: CC                 int         3
  1000BD70: 8D 4D 04           lea         ecx,[ebp+4]
  1000BD73: E9 28 68 FF FF     jmp         100025A0
  1000BD78: 8D 4D F0           lea         ecx,[ebp-10h]
  1000BD7B: E9 20 68 FF FF     jmp         100025A0
  1000BD80: B8 C0 15 01 10     mov         eax,100115C0h
  1000BD85: E9 72 F6 FF FF     jmp         1000B3FC
  1000BD8A: CC                 int         3
  1000BD8B: CC                 int         3
  1000BD8C: CC                 int         3
  1000BD8D: CC                 int         3
  1000BD8E: CC                 int         3
  1000BD8F: CC                 int         3
  1000BD90: 8D 4D 04           lea         ecx,[ebp+4]
  1000BD93: E9 08 68 FF FF     jmp         100025A0
  1000BD98: B8 F0 15 01 10     mov         eax,100115F0h
  1000BD9D: E9 5A F6 FF FF     jmp         1000B3FC
  1000BDA2: CC                 int         3
  1000BDA3: CC                 int         3
  1000BDA4: CC                 int         3
  1000BDA5: CC                 int         3
  1000BDA6: CC                 int         3
  1000BDA7: CC                 int         3
  1000BDA8: CC                 int         3
  1000BDA9: CC                 int         3
  1000BDAA: CC                 int         3
  1000BDAB: CC                 int         3
  1000BDAC: CC                 int         3
  1000BDAD: CC                 int         3
  1000BDAE: CC                 int         3
  1000BDAF: CC                 int         3
  1000BDB0: 8D 4D 04           lea         ecx,[ebp+4]
  1000BDB3: E9 E8 67 FF FF     jmp         100025A0
  1000BDB8: B8 18 16 01 10     mov         eax,10011618h
  1000BDBD: E9 3A F6 FF FF     jmp         1000B3FC
  1000BDC2: CC                 int         3
  1000BDC3: CC                 int         3
  1000BDC4: CC                 int         3
  1000BDC5: CC                 int         3
  1000BDC6: CC                 int         3
  1000BDC7: CC                 int         3
  1000BDC8: CC                 int         3
  1000BDC9: CC                 int         3
  1000BDCA: CC                 int         3
  1000BDCB: CC                 int         3
  1000BDCC: CC                 int         3
  1000BDCD: CC                 int         3
  1000BDCE: CC                 int         3
  1000BDCF: CC                 int         3
  1000BDD0: 8D 4D 04           lea         ecx,[ebp+4]
  1000BDD3: E9 C8 67 FF FF     jmp         100025A0
  1000BDD8: B8 40 16 01 10     mov         eax,10011640h
  1000BDDD: E9 1A F6 FF FF     jmp         1000B3FC
  1000BDE2: CC                 int         3
  1000BDE3: CC                 int         3
  1000BDE4: CC                 int         3
  1000BDE5: CC                 int         3
  1000BDE6: CC                 int         3
  1000BDE7: CC                 int         3
  1000BDE8: CC                 int         3
  1000BDE9: CC                 int         3
  1000BDEA: CC                 int         3
  1000BDEB: CC                 int         3
  1000BDEC: CC                 int         3
  1000BDED: CC                 int         3
  1000BDEE: CC                 int         3
  1000BDEF: CC                 int         3
  1000BDF0: 8D 4D 04           lea         ecx,[ebp+4]
  1000BDF3: E9 A8 67 FF FF     jmp         100025A0
  1000BDF8: B8 68 16 01 10     mov         eax,10011668h
  1000BDFD: E9 FA F5 FF FF     jmp         1000B3FC
  1000BE02: CC                 int         3
  1000BE03: CC                 int         3
  1000BE04: CC                 int         3
  1000BE05: CC                 int         3
  1000BE06: CC                 int         3
  1000BE07: CC                 int         3
  1000BE08: CC                 int         3
  1000BE09: CC                 int         3
  1000BE0A: CC                 int         3
  1000BE0B: CC                 int         3
  1000BE0C: CC                 int         3
  1000BE0D: CC                 int         3
  1000BE0E: CC                 int         3
  1000BE0F: CC                 int         3
  1000BE10: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BE13: E9 E8 95 FF FF     jmp         10005400
  1000BE18: B8 90 16 01 10     mov         eax,10011690h
  1000BE1D: E9 DA F5 FF FF     jmp         1000B3FC
  1000BE22: CC                 int         3
  1000BE23: CC                 int         3
  1000BE24: CC                 int         3
  1000BE25: CC                 int         3
  1000BE26: CC                 int         3
  1000BE27: CC                 int         3
  1000BE28: CC                 int         3
  1000BE29: CC                 int         3
  1000BE2A: CC                 int         3
  1000BE2B: CC                 int         3
  1000BE2C: CC                 int         3
  1000BE2D: CC                 int         3
  1000BE2E: CC                 int         3
  1000BE2F: CC                 int         3
  1000BE30: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BE33: 83 C1 0C           add         ecx,0Ch
  1000BE36: E9 B5 E2 FF FF     jmp         1000A0F0
  1000BE3B: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BE3E: 83 C1 24           add         ecx,24h
  1000BE41: E9 8A 95 FF FF     jmp         100053D0
  1000BE46: B8 B8 16 01 10     mov         eax,100116B8h
  1000BE4B: E9 AC F5 FF FF     jmp         1000B3FC
  1000BE50: 8D 4D F0           lea         ecx,[ebp-10h]
  1000BE53: E9 48 67 FF FF     jmp         100025A0
  1000BE58: B8 E8 16 01 10     mov         eax,100116E8h
  1000BE5D: E9 9A F5 FF FF     jmp         1000B3FC
  1000BE62: CC                 int         3
  1000BE63: CC                 int         3
  1000BE64: CC                 int         3
  1000BE65: CC                 int         3
  1000BE66: CC                 int         3
  1000BE67: CC                 int         3
  1000BE68: CC                 int         3
  1000BE69: CC                 int         3
  1000BE6A: CC                 int         3
  1000BE6B: CC                 int         3
  1000BE6C: CC                 int         3
  1000BE6D: CC                 int         3
  1000BE6E: CC                 int         3
  1000BE6F: CC                 int         3
  1000BE70: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  1000BE73: 83 C1 0C           add         ecx,0Ch
  1000BE76: E9 05 EA FF FF     jmp         1000A880
  1000BE7B: B8 10 17 01 10     mov         eax,10011710h
  1000BE80: E9 77 F5 FF FF     jmp         1000B3FC

SECTION HEADER #2
  .rdata name
    6105 virtual size
    C000 virtual address (1000C000 to 10012104)
    7000 size of raw data
    C000 file pointer to raw data (0000C000 to 00012FFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

  Section contains the following exports for px_ac3dec.ax

    00000000 characteristics
    3E9D0ADA time date stamp Wed Apr 16 01:48:42 2003
        0.00 version
           1 ordinal base
           4 number of functions
           4 number of names

    ordinal hint RVA      name

          1    0 00001E20 DllCanUnloadNow
          2    1 00001D30 DllGetClassObject
          3    2 0000182D DllRegisterServer
          4    3 00001835 DllUnregisterServer

  Section contains the following imports:

    MSVCRT.dll
              1000C0CC Import Address Table
              100118CC Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  192 _purecall
                   49 __CxxFrameHandler
                    F ??2@YAPAXI@Z
                   10 ??3@YAXPAX@Z

    WINMM.dll
              1000C148 Import Address Table
              10011948 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   A5 timeSetEvent
                   A3 timeGetTime

    KERNEL32.dll
              1000C028 Import Address Table
              10011828 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  23D LeaveCriticalSection
                   8B EnterCriticalSection
                  218 InterlockedIncrement
                  214 InterlockedDecrement
                  20F InitializeCriticalSection
                   76 DeleteCriticalSection
                   2B CloseHandle
                   46 CreateEventA
                   80 DisableThreadLibraryCalls
                   88 DuplicateHandle
                  135 GetCurrentProcess
                  139 GetCurrentThreadId
                  2FC SetEvent
                  373 WaitForMultipleObjects
                  375 WaitForSingleObject
                   61 CreateSemaphoreA
                  2AC ReleaseSemaphore
                  1B4 GetSystemInfo
                  2B7 ResetEvent
                  368 VirtualFree
                   EB FreeLibrary
                  23E LoadLibraryA
                  3AE lstrlenA
                  261 MultiByteToWideChar
                  164 GetLastError
                  170 GetModuleFileNameA
                  215 InterlockedExchange
                   65 CreateThread
                  193 GetProcAddress
                  172 GetModuleHandleA
                  379 WideCharToMultiByte
                   F1 GetACP
                  328 SetThreadPriority
                  1C7 GetThreadPriority
                  138 GetCurrentThread
                  1CB GetTickCount
                  2FB SetErrorMode
                  3A5 lstrcmpiA
                  1D5 GetVersionExA
                  365 VirtualAlloc

    ADVAPI32.dll
              1000C000 Import Address Table
              10011800 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  1C9 RegCloseKey
                  1F8 RegSetValueA
                  1F9 RegSetValueExA
                  1E2 RegOpenKeyExA
                  1D6 RegEnumKeyExA
                  1D0 RegDeleteKeyA
                  1CC RegCreateKeyA

    USER32.dll
              1000C0EC Import Address Table
              100118EC Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  2D6 wsprintfA
                  16E GetWindowLongA
                  280 SetWindowLongA
                   55 CreateDialogParamA
                  1EB MoveWindow
                  193 InvalidateRect
                  292 ShowWindow
                   99 DestroyWindow
                   8E DefWindowProcA
                  23B SendMessageA
                  1EC MsgWaitForMultipleObjects
                  2D8 wvsprintfA
                  204 PostThreadMessageA
                  227 RegisterWindowMessageA
                  14C GetQueueStatus
                   A1 DispatchMessageA
                  1CA LoadStringA
                  1CB LoadStringW
                  174 GetWindowRect
                  111 GetDlgItem
                  1FF PeekMessageA
                  10E GetDesktopWindow

    COMCTL32.dll
              1000C020 Import Address Table
              10011820 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                      Ordinal    17

    ole32.dll
              1000C154 Import Address Table
              10011954 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   3A CoInitialize
                   64 CoTaskMemFree
                  134 StringFromGUID2
                   68 CoUninitialize
                   10 CoCreateInstance
                   63 CoTaskMemAlloc
                   1C CoFreeUnusedLibraries

    OLEAUT32.dll
              1000C0E0 Import Address Table
              100118E0 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                      Ordinal     2
                      Ordinal     6

    px_ac3dec.dll
              1000C174 Import Address Table
              10011974 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                    2 AC3_DeleteHandle
                    5 AC3_ReleaseConfigure
                    4 AC3_GetConfigure
                    1 AC3_Decode
                    3 AC3_DetectConfigure
                    6 AC3_SetConfigure
                    0 AC3_CreateHandle

SECTION HEADER #3
   .data name
     1DD virtual size
   13000 virtual address (10013000 to 100131DC)
    1000 size of raw data
   13000 file pointer to raw data (00013000 to 00013FFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
C0000040 flags
         Initialized Data
         Read Write

SECTION HEADER #4
   .rsrc name
     618 virtual size
   14000 virtual address (10014000 to 10014617)
    1000 size of raw data
   14000 file pointer to raw data (00014000 to 00014FFF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
40000040 flags
         Initialized Data
         Read Only

SECTION HEADER #5
  .reloc name
     B70 virtual size
   15000 virtual address (10015000 to 10015B6F)
    1000 size of raw data
   15000 file pointer to raw data (00015000 to 00015FFF)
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
        7000 .rdata
        1000 .reloc
        1000 .rsrc
        B000 .text
