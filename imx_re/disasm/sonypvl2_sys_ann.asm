Microsoft (R) COFF/PE Dumper Version 14.42.34435.0
Copyright (C) Microsoft Corporation.  All rights reserved.


Dump of file C:\Users\speak\.gemini\antigravity\scratch\xp_extract\WINDOWS\system32\drivers\sonypvl2.sys

PE signature found

File Type: EXECUTABLE IMAGE

FILE HEADER VALUES
             14C machine (x86)
               6 number of sections
        3F20C7FF time date stamp Fri Jul 25 00:02:39 2003
               0 file pointer to symbol table
               0 number of symbols
              E0 size of optional header
             10E characteristics
                   Executable
                   Line numbers stripped
                   Symbols stripped
                   32 bit word machine

OPTIONAL HEADER VALUES
             10B magic # (PE32)
            5.12 linker version
            34C0 size of code
             F20 size of initialized data
               0 size of uninitialized data
             3C0 entry point (000103C0)
             2C0 base of code
            32C0 base of data
           10000 image base (00010000 to 0001469F)
              20 section alignment
              20 file alignment
            5.00 operating system version
            5.00 image version
            5.00 subsystem version
               0 Win32 version
            46A0 size of image
             2C0 size of headers
            9CE8 checksum
               1 subsystem (Native)
               0 DLL characteristics
           40000 size of stack reserve
            1000 size of stack commit
          100000 size of heap reserve
            1000 size of heap commit
               0 loader flags
              10 number of directories
               0 [       0] RVA [size] of Export Directory
            39E0 [      3C] RVA [size] of Import Directory
            3EA0 [     350] RVA [size] of Resource Directory
               0 [       0] RVA [size] of Exception Directory
               0 [       0] RVA [size] of Certificates Directory
            4200 [     2EC] RVA [size] of Base Relocation Directory
            3370 [      54] RVA [size] of Debug Directory
               0 [       0] RVA [size] of Architecture Directory
               0 [       0] RVA [size] of Global Pointer Directory
               0 [       0] RVA [size] of Thread Storage Directory
               0 [       0] RVA [size] of Load Configuration Directory
               0 [       0] RVA [size] of Bound Import Directory
            32C0 [      B0] RVA [size] of Import Address Table Directory
               0 [       0] RVA [size] of Delay Import Directory
               0 [       0] RVA [size] of COM Descriptor Directory
               0 [       0] RVA [size] of Reserved Directory


SECTION HEADER #1
   .text name
    2FE8 virtual size
     2C0 virtual address (000102C0 to 000132A7)
    3000 size of raw data
     2C0 file pointer to raw data (000002C0 to 000032BF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
68000020 flags
         Code
         Not Paged
         Execute Read

  000102C0: 8B 4C 24 08        mov         ecx,dword ptr [esp+8]
  000102C4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  000102C8: 83 61 04 00        and         dword ptr [ecx+4],0
  000102CC: 8B 50 04           mov         edx,dword ptr [eax+4]
  000102CF: 89 11              mov         dword ptr [ecx],edx
  000102D1: 8B 50 04           mov         edx,dword ptr [eax+4]
  000102D4: 85 D2              test        edx,edx
  000102D6: 74 03              je          000102DB
  000102D8: 89 4A 04           mov         dword ptr [edx+4],ecx
  000102DB: 83 38 00           cmp         dword ptr [eax],0
  000102DE: 89 48 04           mov         dword ptr [eax+4],ecx
  000102E1: 75 06              jne         000102E9
  000102E3: 83 60 08 00        and         dword ptr [eax+8],0
  000102E7: 89 08              mov         dword ptr [eax],ecx
  000102E9: FF 40 08           inc         dword ptr [eax+8]
  000102EC: C2 08 00           ret         8
  000102EF: CC                 int         3
  000102F0: 5C                 pop         esp
  000102F1: 00 44 00 65        add         byte ptr [eax+eax+65h],al
  000102F5: 00 76 00           add         byte ptr [esi],dh
  000102F8: 69 00 63 00 65 00  imul        eax,dword ptr [eax],650063h
  000102FE: 5C                 pop         esp
  000102FF: 00 73 00           add         byte ptr [ebx],dh
  00010302: 6F                 outs        dx,dword ptr [esi]
  00010303: 00 6E 00           add         byte ptr [esi],ch
  00010306: 79 00              jns         00010308
  00010308: 70 00              jo          0001030A
  0001030A: 76 00              jbe         0001030C
  0001030C: 6C                 ins         byte ptr es:[edi],dx
  0001030D: 00 32              add         byte ptr [edx],dh
  0001030F: 00 00              add         byte ptr [eax],al
  00010311: 00 00              add         byte ptr [eax],al
  00010313: 00 5C 00 44        add         byte ptr [eax+eax+44h],bl
  00010317: 00 6F 00           add         byte ptr [edi],ch
  0001031A: 73 00              jae         0001031C
  0001031C: 44                 inc         esp
  0001031D: 00 65 00           add         byte ptr [ebp],ah
  00010320: 76 00              jbe         00010322
  00010322: 69 00 63 00 65 00  imul        eax,dword ptr [eax],650063h
  00010328: 73 00              jae         0001032A
  0001032A: 5C                 pop         esp
  0001032B: 00 73 00           add         byte ptr [ebx],dh
  0001032E: 6F                 outs        dx,dword ptr [esi]
  0001032F: 00 6E 00           add         byte ptr [esi],ch
  00010332: 79 00              jns         00010334
  00010334: 70 00              jo          00010336
  00010336: 76 00              jbe         00010338
  00010338: 6C                 ins         byte ptr es:[edi],dx
  00010339: 00 32              add         byte ptr [edx],dh
  0001033B: 00 00              add         byte ptr [eax],al
  0001033D: 00 00              add         byte ptr [eax],al
  0001033F: 00 5C 00 44        add         byte ptr [eax+eax+44h],bl
  00010343: 00 65 00           add         byte ptr [ebp],ah
  00010346: 76 00              jbe         00010348
  00010348: 69 00 63 00 65 00  imul        eax,dword ptr [eax],650063h
  0001034E: 5C                 pop         esp
  0001034F: 00 73 00           add         byte ptr [ebx],dh
  00010352: 6F                 outs        dx,dword ptr [esi]
  00010353: 00 6E 00           add         byte ptr [esi],ch
  00010356: 79 00              jns         00010358
  00010358: 70 00              jo          0001035A
  0001035A: 76 00              jbe         0001035C
  0001035C: 6C                 ins         byte ptr es:[edi],dx
  0001035D: 00 32              add         byte ptr [edx],dh
  0001035F: 00 5C 00 55        add         byte ptr [eax+eax+55h],bl
  00010363: 00 64 00 66        add         byte ptr [eax+eax+66h],ah
  00010367: 00 46 00           add         byte ptr [esi],al
  0001036A: 69 00 6C 00 74 00  imul        eax,dword ptr [eax],74006Ch
  00010370: 65 00 72 00        add         byte ptr gs:[edx],dh
  00010374: 44                 inc         esp
  00010375: 00 72 00           add         byte ptr [edx],dh
  00010378: 76 00              jbe         0001037A
  0001037A: 00 00              add         byte ptr [eax],al
  0001037C: 5C                 pop         esp
  0001037D: 00 44 00 6F        add         byte ptr [eax+eax+6Fh],al
  00010381: 00 73 00           add         byte ptr [ebx],dh
  00010384: 44                 inc         esp
  00010385: 00 65 00           add         byte ptr [ebp],ah
  00010388: 76 00              jbe         0001038A
  0001038A: 69 00 63 00 65 00  imul        eax,dword ptr [eax],650063h
  00010390: 73 00              jae         00010392
  00010392: 5C                 pop         esp
  00010393: 00 73 00           add         byte ptr [ebx],dh
  00010396: 6F                 outs        dx,dword ptr [esi]
  00010397: 00 6E 00           add         byte ptr [esi],ch
  0001039A: 79 00              jns         0001039C
  0001039C: 70 00              jo          0001039E
  0001039E: 76 00              jbe         000103A0
  000103A0: 6C                 ins         byte ptr es:[edi],dx
  000103A1: 00 32              add         byte ptr [edx],dh
  000103A3: 00 5C 00 55        add         byte ptr [eax+eax+55h],bl
  000103A7: 00 64 00 66        add         byte ptr [eax+eax+66h],ah
  000103AB: 00 46 00           add         byte ptr [esi],al
  000103AE: 69 00 6C 00 74 00  imul        eax,dword ptr [eax],74006Ch
  000103B4: 65 00 72 00        add         byte ptr gs:[edx],dh
  000103B8: 44                 inc         esp
  000103B9: 00 72 00           add         byte ptr [edx],dh
  000103BC: 76 00              jbe         000103BE
  000103BE: 00 00              add         byte ptr [eax],al
  000103C0: 55                 push        ebp
  000103C1: 8B EC              mov         ebp,esp
  000103C3: 6A FF              push        0FFFFFFFFh
  000103C5: 68 C8 33 01 00     push        133C8h
  000103CA: 68 96 32 01 00     push        13296h
  000103CF: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000103D5: 50                 push        eax
  000103D6: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000103DD: 83 EC 28           sub         esp,28h
  000103E0: 53                 push        ebx
  000103E1: 56                 push        esi
  000103E2: 57                 push        edi
  000103E3: 89 65 E8           mov         dword ptr [ebp-18h],esp
  000103E6: 33 DB              xor         ebx,ebx
  000103E8: 89 5D E4           mov         dword ptr [ebp-1Ch],ebx
  000103EB: 89 5D D4           mov         dword ptr [ebp-2Ch],ebx
  000103EE: 89 5D FC           mov         dword ptr [ebp-4],ebx
  000103F1: 6A 01              push        1
  000103F3: 5E                 pop         esi
  000103F4: 89 75 FC           mov         dword ptr [ebp-4],esi
  000103F7: E8 36 03 00 00     call        00010732
  000103FC: 6A 33              push        33h
  000103FE: 59                 pop         ecx
  000103FF: 33 C0              xor         eax,eax
  00010401: BF 00 39 01 00     mov         edi,13900h
  00010406: F3 AB              rep stos    dword ptr es:[edi]
  00010408: C7 05 00 39 01 00  mov         dword ptr ds:[00013900h],0FDECBA10h
            10 BA EC FD
  00010412: C7 05 04 39 01 00  mov         dword ptr ds:[00013904h],0CCh
            CC 00 00 00
  0001041C: 68 08 39 01 00     push        13908h
  00010421: FF 15 E4 32 01 00  call        dword ptr ds:[000132E4h]    ; ntoskrnl.exe!ExInitializeResourceLite
  00010427: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  0001042A: 09 35 C0 39 01 00  or          dword ptr ds:[000139C0h],esi
  00010430: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  00010433: 89 3D 40 39 01 00  mov         dword ptr ds:[00013940h],edi
  00010439: B8 48 39 01 00     mov         eax,13948h
  0001043E: A3 4C 39 01 00     mov         dword ptr ds:[0001394Ch],eax
  00010443: A3 48 39 01 00     mov         dword ptr ds:[00013948h],eax
  00010448: 57                 push        edi
  00010449: E8 90 01 00 00     call        000105DE
  0001044E: 56                 push        esi
  0001044F: 68 C4 39 01 00     push        139C4h
  00010454: 68 F0 02 01 00     push        102F0h
  00010459: E8 54 1A 00 00     call        00011EB2
  0001045E: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00010461: 3B C3              cmp         eax,ebx
  00010463: 0F 8C B4 00 00 00  jl          0001051D
  00010469: 56                 push        esi
  0001046A: 68 C8 39 01 00     push        139C8h
  0001046F: 68 14 03 01 00     push        10314h
  00010474: E8 39 1A 00 00     call        00011EB2
  00010479: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  0001047C: 3B C3              cmp         eax,ebx
  0001047E: 0F 8C 99 00 00 00  jl          0001051D
  00010484: 68 40 03 01 00     push        10340h
  00010489: 8D 45 CC           lea         eax,[ebp-34h]
  0001048C: 50                 push        eax
  0001048D: 8B 35 E0 32 01 00  mov         esi,dword ptr ds:[000132E0h]    ; ntoskrnl.exe!RtlInitUnicodeString
  00010493: FF D6              call        esi
  00010495: 68 44 39 01 00     push        13944h
  0001049A: 53                 push        ebx
  0001049B: 53                 push        ebx
  0001049C: 6A 09              push        9
  0001049E: 8D 45 CC           lea         eax,[ebp-34h]
  000104A1: 50                 push        eax
  000104A2: 68 80 00 00 00     push        80h
  000104A7: 57                 push        edi
  000104A8: FF 15 DC 32 01 00  call        dword ptr ds:[000132DCh]    ; ntoskrnl.exe!IoCreateDevice
  000104AE: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000104B1: 3B C3              cmp         eax,ebx
  000104B3: 7C 68              jl          0001051D
  000104B5: A1 44 39 01 00     mov         eax,dword ptr ds:[00013944h]
  000104BA: 8B 48 28           mov         ecx,dword ptr [eax+28h]
  000104BD: 89 4D D4           mov         dword ptr [ebp-2Ch],ecx
  000104C0: 68 11 BA EC FD     push        0FDECBA11h
  000104C5: 50                 push        eax
  000104C6: 51                 push        ecx
  000104C7: E8 6A 18 00 00     call        00011D36
  000104CC: 68 7C 03 01 00     push        1037Ch
  000104D1: 8D 45 DC           lea         eax,[ebp-24h]
  000104D4: 50                 push        eax
  000104D5: FF D6              call        esi
  000104D7: 8D 45 CC           lea         eax,[ebp-34h]
  000104DA: 50                 push        eax
  000104DB: 8D 45 DC           lea         eax,[ebp-24h]
  000104DE: 50                 push        eax
  000104DF: FF 15 D8 32 01 00  call        dword ptr ds:[000132D8h]    ; ntoskrnl.exe!IoCreateSymbolicLink
  000104E5: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000104E8: 3B C3              cmp         eax,ebx
  000104EA: 7C 31              jl          0001051D
  000104EC: 83 0D C0 39 01 00  or          dword ptr ds:[000139C0h],2
            02
  000104F3: 68 4C 1F 01 00     push        11F4Ch
  000104F8: 57                 push        edi
  000104F9: FF 15 D4 32 01 00  call        dword ptr ds:[000132D4h]    ; ntoskrnl.exe!IoRegisterFsRegistrationChange
  000104FF: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00010502: EB 19              jmp         0001051D
  00010504: 8B 45 EC           mov         eax,dword ptr [ebp-14h]
  00010507: 8B 00              mov         eax,dword ptr [eax]
  00010509: 8B 00              mov         eax,dword ptr [eax]
  0001050B: 89 45 C8           mov         dword ptr [ebp-38h],eax
  0001050E: 6A 01              push        1
  00010510: 58                 pop         eax
  00010511: C3                 ret
  00010512: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  00010515: 8B 45 C8           mov         eax,dword ptr [ebp-38h]
  00010518: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  0001051B: 33 DB              xor         ebx,ebx
  0001051D: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010520: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010524: E8 16 00 00 00     call        0001053F
  00010529: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  0001052C: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  0001052F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010536: 5F                 pop         edi
  00010537: 5E                 pop         esi
  00010538: 5B                 pop         ebx
  00010539: C9                 leave
  0001053A: C2 08 00           ret         8
  0001053D: 33 DB              xor         ebx,ebx
  0001053F: 39 5D E4           cmp         dword ptr [ebp-1Ch],ebx
  00010542: 0F 8D 83 00 00 00  jge         000105CB
  00010548: F6 05 C0 39 01 00  test        byte ptr ds:[000139C0h],2
            02
  0001054F: 74 0A              je          0001055B
  00010551: 8D 45 DC           lea         eax,[ebp-24h]
  00010554: 50                 push        eax
  00010555: FF 15 D0 32 01 00  call        dword ptr ds:[000132D0h]    ; ntoskrnl.exe!IoDeleteSymbolicLink
  0001055B: 39 1D 44 39 01 00  cmp         dword ptr ds:[00013944h],ebx
  00010561: 74 20              je          00010583
  00010563: 39 5D D4           cmp         dword ptr [ebp-2Ch],ebx
  00010566: 74 09              je          00010571
  00010568: 53                 push        ebx
  00010569: FF 75 D4           push        dword ptr [ebp-2Ch]
  0001056C: E8 89 18 00 00     call        00011DFA
  00010571: FF 35 44 39 01 00  push        dword ptr ds:[00013944h]
  00010577: FF 15 0C 33 01 00  call        dword ptr ds:[0001330Ch]    ; ntoskrnl.exe!IoDeleteDevice
  0001057D: 89 1D 44 39 01 00  mov         dword ptr ds:[00013944h],ebx
  00010583: A1 C4 39 01 00     mov         eax,dword ptr ds:[000139C4h]
  00010588: 3B C3              cmp         eax,ebx
  0001058A: 74 0D              je          00010599
  0001058C: 50                 push        eax
  0001058D: FF 15 CC 32 01 00  call        dword ptr ds:[000132CCh]    ; ntoskrnl.exe!ZwClose
  00010593: 89 1D C4 39 01 00  mov         dword ptr ds:[000139C4h],ebx
  00010599: A1 C8 39 01 00     mov         eax,dword ptr ds:[000139C8h]
  0001059E: 3B C3              cmp         eax,ebx
  000105A0: 74 0D              je          000105AF
  000105A2: 50                 push        eax
  000105A3: FF 15 CC 32 01 00  call        dword ptr ds:[000132CCh]    ; ntoskrnl.exe!ZwClose
  000105A9: 89 1D C8 39 01 00  mov         dword ptr ds:[000139C8h],ebx
  000105AF: F6 05 C0 39 01 00  test        byte ptr ds:[000139C0h],1
            01
  000105B6: 74 24              je          000105DC
  000105B8: 68 08 39 01 00     push        13908h
  000105BD: FF 15 08 33 01 00  call        dword ptr ds:[00013308h]    ; ntoskrnl.exe!ExDeleteResourceLite
  000105C3: 83 25 C0 39 01 00  and         dword ptr ds:[000139C0h],0FFFFFFFEh
            FE
  000105CA: C3                 ret
  000105CB: FF 75 0C           push        dword ptr [ebp+0Ch]
  000105CE: 68 48 1F 01 00     push        11F48h
  000105D3: FF 75 08           push        dword ptr [ebp+8]
  000105D6: FF 15 68 33 01 00  call        dword ptr ds:[00013368h]    ; ntoskrnl.exe!IoRegisterDriverReinitialization
  000105DC: C3                 ret
  000105DD: CC                 int         3
  000105DE: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  000105E2: 56                 push        esi
  000105E3: 57                 push        edi
  000105E4: 6A 1C              push        1Ch
  000105E6: 8D 72 38           lea         esi,[edx+38h]
  000105E9: 59                 pop         ecx
  000105EA: B8 C0 22 01 00     mov         eax,122C0h
  000105EF: 8B FE              mov         edi,esi
  000105F1: F3 AB              rep stos    dword ptr es:[edi]
  000105F3: B8 B6 31 01 00     mov         eax,131B6h
  000105F8: C7 06 AA 24 01 00  mov         dword ptr [esi],124AAh
  000105FE: 89 42 40           mov         dword ptr [edx+40h],eax
  00010601: 89 82 80 00 00 00  mov         dword ptr [edx+00000080h],eax
  00010607: C7 42 6C 8C 25 01  mov         dword ptr [edx+6Ch],1258Ch
            00
  0001060E: C7 42 28 50 39 01  mov         dword ptr [edx+28h],13950h
            00
  00010615: 5F                 pop         edi
  00010616: C7 05 50 39 01 00  mov         dword ptr ds:[00013950h],70h
            70 00 00 00
  00010620: C7 05 54 39 01 00  mov         dword ptr ds:[00013954h],10A6Ch
            6C 0A 01 00
  0001062A: C7 05 58 39 01 00  mov         dword ptr ds:[00013958h],10B28h
            28 0B 01 00
  00010634: C7 05 5C 39 01 00  mov         dword ptr ds:[0001395Ch],10BE6h
            E6 0B 01 00
  0001063E: C7 05 60 39 01 00  mov         dword ptr ds:[00013960h],10CA4h
            A4 0C 01 00
  00010648: C7 05 64 39 01 00  mov         dword ptr ds:[00013964h],10D5Ah
            5A 0D 01 00
  00010652: C7 05 68 39 01 00  mov         dword ptr ds:[00013968h],10E10h
            10 0E 01 00
  0001065C: C7 05 6C 39 01 00  mov         dword ptr ds:[0001396Ch],10ED2h
            D2 0E 01 00
  00010666: C7 05 70 39 01 00  mov         dword ptr ds:[00013970h],10F8Eh
            8E 0F 01 00
  00010670: C7 05 74 39 01 00  mov         dword ptr ds:[00013974h],11040h
            40 10 01 00
  0001067A: C7 05 78 39 01 00  mov         dword ptr ds:[00013978h],110F6h
            F6 10 01 00
  00010684: C7 05 7C 39 01 00  mov         dword ptr ds:[0001397Ch],111B8h
            B8 11 01 00
  0001068E: C7 05 80 39 01 00  mov         dword ptr ds:[00013980h],1124Eh
            4E 12 01 00
  00010698: C7 05 84 39 01 00  mov         dword ptr ds:[00013984h],112E4h
            E4 12 01 00
  000106A2: C7 05 88 39 01 00  mov         dword ptr ds:[00013988h],112F8h
            F8 12 01 00
  000106AC: C7 05 90 39 01 00  mov         dword ptr ds:[00013990h],113B4h
            B4 13 01 00
  000106B6: C7 05 94 39 01 00  mov         dword ptr ds:[00013994h],11476h
            76 14 01 00
  000106C0: C7 05 98 39 01 00  mov         dword ptr ds:[00013998h],1152Ch
            2C 15 01 00
  000106CA: C7 05 9C 39 01 00  mov         dword ptr ds:[0001399Ch],115EEh
            EE 15 01 00
  000106D4: C7 05 A0 39 01 00  mov         dword ptr ds:[000139A0h],116A8h
            A8 16 01 00
  000106DE: C7 05 A4 39 01 00  mov         dword ptr ds:[000139A4h],1176Ch
            6C 17 01 00
  000106E8: C7 05 A8 39 01 00  mov         dword ptr ds:[000139A8h],11830h
            30 18 01 00
  000106F2: C7 05 AC 39 01 00  mov         dword ptr ds:[000139ACh],118E6h
            E6 18 01 00
  000106FC: C7 05 B0 39 01 00  mov         dword ptr ds:[000139B0h],11C72h
            72 1C 01 00
  00010706: C7 05 8C 39 01 00  mov         dword ptr ds:[0001398Ch],119A0h
            A0 19 01 00
  00010710: C7 05 B4 39 01 00  mov         dword ptr ds:[000139B4h],11A58h
            58 1A 01 00
  0001071A: C7 05 B8 39 01 00  mov         dword ptr ds:[000139B8h],11B0Eh
            0E 1B 01 00
  00010724: C7 05 BC 39 01 00  mov         dword ptr ds:[000139BCh],11BC0h
            C0 1B 01 00
  0001072E: 5E                 pop         esi
  0001072F: C2 04 00           ret         4
  00010732: 55                 push        ebp
  00010733: 8B EC              mov         ebp,esp
  00010735: 83 EC 10           sub         esp,10h
  00010738: 53                 push        ebx
  00010739: 56                 push        esi
  0001073A: BE D0 39 01 00     mov         esi,139D0h
  0001073F: 57                 push        edi
  00010740: 33 C0              xor         eax,eax
  00010742: 8B FE              mov         edi,esi
  00010744: AB                 stos        dword ptr es:[edi]
  00010745: AB                 stos        dword ptr es:[edi]
  00010746: 68 44 64 6B 20     push        206B6444h
  0001074B: 68 00 04 00 00     push        400h
  00010750: 6A 01              push        1
  00010752: AB                 stos        dword ptr es:[edi]
  00010753: FF 15 1C 33 01 00  call        dword ptr ds:[0001331Ch]    ; ntoskrnl.exe!ExAllocatePoolWithTag
  00010759: 8B D8              mov         ebx,eax
  0001075B: 85 DB              test        ebx,ebx
  0001075D: 74 5C              je          000107BB
  0001075F: B9 00 01 00 00     mov         ecx,100h
  00010764: 33 C0              xor         eax,eax
  00010766: 8B FB              mov         edi,ebx
  00010768: F3 AB              rep stos    dword ptr es:[edi]
  0001076A: 66 21 45 F8        and         word ptr [ebp-8],ax
  0001076E: 8D 45 F8           lea         eax,[ebp-8]
  00010771: 50                 push        eax
  00010772: 66 C7 45 FA 00 04  mov         word ptr [ebp-6],400h
  00010778: 89 5D FC           mov         dword ptr [ebp-4],ebx
  0001077B: E8 80 00 00 00     call        00010800
  00010780: 85 C0              test        eax,eax
  00010782: 74 04              je          00010788
  00010784: 33 F6              xor         esi,esi
  00010786: EB 2A              jmp         000107B2
  00010788: 8D 45 F0           lea         eax,[ebp-10h]
  0001078B: 50                 push        eax
  0001078C: 8D 45 F8           lea         eax,[ebp-8]
  0001078F: 50                 push        eax
  00010790: E8 DF 00 00 00     call        00010874
  00010795: 85 C0              test        eax,eax
  00010797: 74 16              je          000107AF
  00010799: 8D 45 F0           lea         eax,[ebp-10h]
  0001079C: 50                 push        eax
  0001079D: E8 D6 01 00 00     call        00010978
  000107A2: 85 C0              test        eax,eax
  000107A4: 74 DE              je          00010784
  000107A6: 50                 push        eax
  000107A7: 56                 push        esi
  000107A8: E8 13 FB FF FF     call        000102C0
  000107AD: EB D9              jmp         00010788
  000107AF: 6A 01              push        1
  000107B1: 5E                 pop         esi
  000107B2: 53                 push        ebx
  000107B3: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  000107B9: 8B C6              mov         eax,esi
  000107BB: 5F                 pop         edi
  000107BC: 5E                 pop         esi
  000107BD: 5B                 pop         ebx
  000107BE: C9                 leave
  000107BF: C3                 ret
  000107C0: 46                 inc         esi
  000107C1: 00 69 00           add         byte ptr [ecx],ch
  000107C4: 6C                 ins         byte ptr es:[edi],dx
  000107C5: 00 74 00 65        add         byte ptr [eax+eax+65h],dh
  000107C9: 00 72 00           add         byte ptr [edx],dh
  000107CC: 54                 push        esp
  000107CD: 00 79 00           add         byte ptr [ecx],bh
  000107D0: 70 00              jo          000107D2
  000107D2: 65 00 00           add         byte ptr gs:[eax],al
  000107D5: 00 00              add         byte ptr [eax],al
  000107D7: 00 73 00           add         byte ptr [ebx],dh
  000107DA: 6F                 outs        dx,dword ptr [esi]
  000107DB: 00 6E 00           add         byte ptr [esi],ch
  000107DE: 79 00              jns         000107E0
  000107E0: 70 00              jo          000107E2
  000107E2: 76 00              jbe         000107E4
  000107E4: 6C                 ins         byte ptr es:[edi],dx
  000107E5: 00 32              add         byte ptr [edx],dh
  000107E7: 00 5C 00 50        add         byte ptr [eax+eax+50h],bl
  000107EB: 00 61 00           add         byte ptr [ecx],ah
  000107EE: 72 00              jb          000107F0
  000107F0: 61                 popad
  000107F1: 00 6D 00           add         byte ptr [ebp],ch
  000107F4: 65 00 74 00 65     add         byte ptr gs:[eax+eax+65h],dh
  000107F9: 00 72 00           add         byte ptr [edx],dh
  000107FC: 73 00              jae         000107FE
  000107FE: 00 00              add         byte ptr [eax],al
  00010800: FF 74 24 04        push        dword ptr [esp+4]
  00010804: 6A 01              push        1
  00010806: 68 C0 07 01 00     push        107C0h
  0001080B: 68 D8 07 01 00     push        107D8h
  00010810: E8 03 00 00 00     call        00010818
  00010815: C2 04 00           ret         4
  00010818: 55                 push        ebp
  00010819: 8B EC              mov         ebp,esp
  0001081B: 83 EC 38           sub         esp,38h
  0001081E: 57                 push        edi
  0001081F: 6A 0E              push        0Eh
  00010821: 59                 pop         ecx
  00010822: 33 C0              xor         eax,eax
  00010824: 8D 7D C8           lea         edi,[ebp-38h]
  00010827: F3 AB              rep stos    dword ptr es:[edi]
  00010829: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  0001082C: 8B 4D 10           mov         ecx,dword ptr [ebp+10h]
  0001082F: 89 45 D0           mov         dword ptr [ebp-30h],eax
  00010832: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  00010835: 89 4D D8           mov         dword ptr [ebp-28h],ecx
  00010838: 49                 dec         ecx
  00010839: C7 45 CC 20 00 00  mov         dword ptr [ebp-34h],20h
            00
  00010840: 89 45 D4           mov         dword ptr [ebp-2Ch],eax
  00010843: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010846: 5F                 pop         edi
  00010847: 74 09              je          00010852
  00010849: C7 45 E0 04 00 00  mov         dword ptr [ebp-20h],4
            00
  00010850: EB 07              jmp         00010859
  00010852: 0F B7 40 02        movzx       eax,word ptr [eax+2]
  00010856: 89 45 E0           mov         dword ptr [ebp-20h],eax
  00010859: 6A 00              push        0
  0001085B: 8D 45 C8           lea         eax,[ebp-38h]
  0001085E: 6A 00              push        0
  00010860: 50                 push        eax
  00010861: FF 75 08           push        dword ptr [ebp+8]
  00010864: 68 01 00 00 80     push        80000001h
  00010869: FF 15 EC 32 01 00  call        dword ptr ds:[000132ECh]    ; ntoskrnl.exe!RtlQueryRegistryValues
  0001086F: C9                 leave
  00010870: C2 10 00           ret         10h
  00010873: CC                 int         3
  00010874: 55                 push        ebp
  00010875: 8B EC              mov         ebp,esp
  00010877: 51                 push        ecx
  00010878: 53                 push        ebx
  00010879: 8B 5D 08           mov         ebx,dword ptr [ebp+8]
  0001087C: 85 DB              test        ebx,ebx
  0001087E: 0F 84 ED 00 00 00  je          00010971
  00010884: 83 7B 04 00        cmp         dword ptr [ebx+4],0
  00010888: 0F 84 E3 00 00 00  je          00010971
  0001088E: 66 83 3B 00        cmp         word ptr [ebx],0
  00010892: 0F 86 D9 00 00 00  jbe         00010971
  00010898: 56                 push        esi
  00010899: 57                 push        edi
  0001089A: 68 44 64 6B 20     push        206B6444h
  0001089F: 68 00 04 00 00     push        400h
  000108A4: 6A 01              push        1
  000108A6: FF 15 1C 33 01 00  call        dword ptr ds:[0001331Ch]    ; ntoskrnl.exe!ExAllocatePoolWithTag
  000108AC: 8B 53 04           mov         edx,dword ptr [ebx+4]
  000108AF: 8B F0              mov         esi,eax
  000108B1: B9 00 01 00 00     mov         ecx,100h
  000108B6: 33 C0              xor         eax,eax
  000108B8: 8B FE              mov         edi,esi
  000108BA: 89 75 08           mov         dword ptr [ebp+8],esi
  000108BD: F3 AB              rep stos    dword ptr es:[edi]
  000108BF: 33 C9              xor         ecx,ecx
  000108C1: 66 39 0B           cmp         word ptr [ebx],cx
  000108C4: 76 2E              jbe         000108F4
  000108C6: 66 8B 02           mov         ax,word ptr [edx]
  000108C9: 83 C2 04           add         edx,4
  000108CC: 66 6B C0 0A        imul        ax,ax,0Ah
  000108D0: 66 03 42 FE        add         ax,word ptr [edx-2]
  000108D4: 89 55 FC           mov         dword ptr [ebp-4],edx
  000108D7: 2D 10 02 00 00     sub         eax,210h
  000108DC: 66 3D 20 00        cmp         ax,20h
  000108E0: 7C 21              jl          00010903
  000108E2: 0F BF F9           movsx       edi,cx
  000108E5: 41                 inc         ecx
  000108E6: 66 89 04 7E        mov         word ptr [esi+edi*2],ax
  000108EA: 0F B7 03           movzx       eax,word ptr [ebx]
  000108ED: 0F BF F9           movsx       edi,cx
  000108F0: 3B F8              cmp         edi,eax
  000108F2: 7C D2              jl          000108C6
  000108F4: 33 FF              xor         edi,edi
  000108F6: 56                 push        esi
  000108F7: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  000108FD: 8B C7              mov         eax,edi
  000108FF: 5F                 pop         edi
  00010900: 5E                 pop         esi
  00010901: EB 70              jmp         00010973
  00010903: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  00010906: 8B 43 04           mov         eax,dword ptr [ebx+4]
  00010909: 56                 push        esi
  0001090A: 89 47 04           mov         dword ptr [edi+4],eax
  0001090D: FF 15 20 33 01 00  call        dword ptr ds:[00013320h]    ; ntoskrnl.exe!wcslen
  00010913: 8B 7F 04           mov         edi,dword ptr [edi+4]
  00010916: 8D 0C 85 04 00 00  lea         ecx,[eax*4+00000004h]
            00
  0001091D: 8B C1              mov         eax,ecx
  0001091F: FF 75 08           push        dword ptr [ebp+8]
  00010922: C1 E9 02           shr         ecx,2
  00010925: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  00010927: 8B C8              mov         ecx,eax
  00010929: 83 E1 03           and         ecx,3
  0001092C: F3 A4              rep movs    byte ptr es:[edi],byte ptr [esi]
  0001092E: 8B 35 20 33 01 00  mov         esi,dword ptr ds:[00013320h]    ; ntoskrnl.exe!wcslen
  00010934: FF D6              call        esi
  00010936: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  00010939: FF 75 08           push        dword ptr [ebp+8]
  0001093C: D1 E0              shl         eax,1
  0001093E: 66 89 07           mov         word ptr [edi],ax
  00010941: FF D6              call        esi
  00010943: 8D 44 00 02        lea         eax,[eax+eax+2]
  00010947: 66 89 47 02        mov         word ptr [edi+2],ax
  0001094B: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  0001094E: 50                 push        eax
  0001094F: 89 43 04           mov         dword ptr [ebx+4],eax
  00010952: FF D6              call        esi
  00010954: FF 73 04           push        dword ptr [ebx+4]
  00010957: D1 E0              shl         eax,1
  00010959: 66 89 03           mov         word ptr [ebx],ax
  0001095C: FF D6              call        esi
  0001095E: 8B 75 08           mov         esi,dword ptr [ebp+8]
  00010961: 83 C4 14           add         esp,14h
  00010964: 8D 44 00 02        lea         eax,[eax+eax+2]
  00010968: 6A 01              push        1
  0001096A: 66 89 43 02        mov         word ptr [ebx+2],ax
  0001096E: 5F                 pop         edi
  0001096F: EB 85              jmp         000108F6
  00010971: 33 C0              xor         eax,eax
  00010973: 5B                 pop         ebx
  00010974: C9                 leave
  00010975: C2 08 00           ret         8
  00010978: 56                 push        esi
  00010979: 68 44 64 6B 20     push        206B6444h
  0001097E: 6A 10              push        10h
  00010980: 6A 01              push        1
  00010982: FF 15 1C 33 01 00  call        dword ptr ds:[0001331Ch]    ; ntoskrnl.exe!ExAllocatePoolWithTag
  00010988: 8B F0              mov         esi,eax
  0001098A: 85 F6              test        esi,esi
  0001098C: 74 22              je          000109B0
  0001098E: 57                 push        edi
  0001098F: 33 C0              xor         eax,eax
  00010991: 8B FE              mov         edi,esi
  00010993: AB                 stos        dword ptr es:[edi]
  00010994: AB                 stos        dword ptr es:[edi]
  00010995: AB                 stos        dword ptr es:[edi]
  00010996: AB                 stos        dword ptr es:[edi]
  00010997: 8D 46 08           lea         eax,[esi+8]
  0001099A: 50                 push        eax
  0001099B: FF 74 24 10        push        dword ptr [esp+10h]
  0001099F: E8 34 00 00 00     call        000109D8
  000109A4: 85 C0              test        eax,eax
  000109A6: 5F                 pop         edi
  000109A7: 75 0B              jne         000109B4
  000109A9: 56                 push        esi
  000109AA: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  000109B0: 33 C0              xor         eax,eax
  000109B2: EB 02              jmp         000109B6
  000109B4: 8B C6              mov         eax,esi
  000109B6: 5E                 pop         esi
  000109B7: C2 04 00           ret         4
  000109BA: 5C                 pop         esp
  000109BB: 00 46 00           add         byte ptr [esi],al
  000109BE: 49                 dec         ecx
  000109BF: 00 4C 00 45        add         byte ptr [eax+eax+45h],cl
  000109C3: 00 53 00           add         byte ptr [ebx],dl
  000109C6: 59                 pop         ecx
  000109C7: 00 53 00           add         byte ptr [ebx],dl
  000109CA: 54                 push        esp
  000109CB: 00 45 00           add         byte ptr [ebp],al
  000109CE: 4D                 dec         ebp
  000109CF: 00 5C 00 25        add         byte ptr [eax+eax+25h],bl
  000109D3: 00 73 00           add         byte ptr [ebx],dh
  000109D6: 00 00              add         byte ptr [eax],al
  000109D8: 53                 push        ebx
  000109D9: 55                 push        ebp
  000109DA: BD 44 64 6B 20     mov         ebp,206B6444h
  000109DF: 56                 push        esi
  000109E0: 8B 35 1C 33 01 00  mov         esi,dword ptr ds:[0001331Ch]    ; ntoskrnl.exe!ExAllocatePoolWithTag
  000109E6: 55                 push        ebp
  000109E7: 68 00 04 00 00     push        400h
  000109EC: 6A 01              push        1
  000109EE: FF D6              call        esi
  000109F0: 8B D8              mov         ebx,eax
  000109F2: 85 DB              test        ebx,ebx
  000109F4: 74 6F              je          00010A65
  000109F6: 57                 push        edi
  000109F7: B9 00 01 00 00     mov         ecx,100h
  000109FC: 33 C0              xor         eax,eax
  000109FE: 8B FB              mov         edi,ebx
  00010A00: F3 AB              rep stos    dword ptr es:[edi]
  00010A02: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  00010A06: FF 70 04           push        dword ptr [eax+4]
  00010A09: 68 BA 09 01 00     push        109BAh
  00010A0E: 53                 push        ebx
  00010A0F: FF 15 28 33 01 00  call        dword ptr ds:[00013328h]    ; ntoskrnl.exe!swprintf
  00010A15: 8B 3D 20 33 01 00  mov         edi,dword ptr ds:[00013320h]    ; ntoskrnl.exe!wcslen
  00010A1B: 83 C4 0C           add         esp,0Ch
  00010A1E: 55                 push        ebp
  00010A1F: 53                 push        ebx
  00010A20: FF D7              call        edi
  00010A22: 59                 pop         ecx
  00010A23: 8D 44 00 02        lea         eax,[eax+eax+2]
  00010A27: 50                 push        eax
  00010A28: 6A 01              push        1
  00010A2A: FF D6              call        esi
  00010A2C: 8B F0              mov         esi,eax
  00010A2E: 85 F6              test        esi,esi
  00010A30: 74 29              je          00010A5B
  00010A32: 53                 push        ebx
  00010A33: 56                 push        esi
  00010A34: FF 15 24 33 01 00  call        dword ptr ds:[00013324h]    ; ntoskrnl.exe!wcscpy
  00010A3A: 8B 6C 24 20        mov         ebp,dword ptr [esp+20h]
  00010A3E: 56                 push        esi
  00010A3F: 89 75 04           mov         dword ptr [ebp+4],esi
  00010A42: FF D7              call        edi
  00010A44: D1 E0              shl         eax,1
  00010A46: 56                 push        esi
  00010A47: 66 89 45 00        mov         word ptr [ebp],ax
  00010A4B: FF D7              call        edi
  00010A4D: 83 C4 10           add         esp,10h
  00010A50: 8D 44 00 02        lea         eax,[eax+eax+2]
  00010A54: 66 89 45 02        mov         word ptr [ebp+2],ax
  00010A58: 6A 01              push        1
  00010A5A: 5E                 pop         esi
  00010A5B: 53                 push        ebx
  00010A5C: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  00010A62: 8B C6              mov         eax,esi
  00010A64: 5F                 pop         edi
  00010A65: 5E                 pop         esi
  00010A66: 5D                 pop         ebp
  00010A67: 5B                 pop         ebx
  00010A68: C2 08 00           ret         8
  00010A6B: CC                 int         3
  00010A6C: 55                 push        ebp
  00010A6D: 8B EC              mov         ebp,esp
  00010A6F: 6A FF              push        0FFFFFFFFh
  00010A71: 68 E0 33 01 00     push        133E0h
  00010A76: 68 96 32 01 00     push        13296h
  00010A7B: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010A81: 50                 push        eax
  00010A82: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010A89: 83 EC 14           sub         esp,14h
  00010A8C: 53                 push        ebx
  00010A8D: 56                 push        esi
  00010A8E: 57                 push        edi
  00010A8F: 33 DB              xor         ebx,ebx
  00010A91: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010A94: 8B 45 24           mov         eax,dword ptr [ebp+24h]
  00010A97: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010A9A: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010A9D: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010AA3: 75 55              jne         00010AFA
  00010AA5: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010AA8: 6A 01              push        1
  00010AAA: 5F                 pop         edi
  00010AAB: 57                 push        edi
  00010AAC: 8D 46 08           lea         eax,[esi+8]
  00010AAF: 50                 push        eax
  00010AB0: E8 B5 14 00 00     call        00011F6A
  00010AB5: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010AB8: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010ABC: 74 09              je          00010AC7
  00010ABE: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010AC1: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010AC4: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010AC7: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010ACA: E8 39 00 00 00     call        00010B08
  00010ACF: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010AD2: 85 C0              test        eax,eax
  00010AD4: 74 24              je          00010AFA
  00010AD6: 8B 40 04           mov         eax,dword ptr [eax+4]
  00010AD9: 85 C0              test        eax,eax
  00010ADB: 74 1D              je          00010AFA
  00010ADD: FF 76 50           push        dword ptr [esi+50h]
  00010AE0: FF 75 20           push        dword ptr [ebp+20h]
  00010AE3: FF 75 1C           push        dword ptr [ebp+1Ch]
  00010AE6: FF 75 18           push        dword ptr [ebp+18h]
  00010AE9: FF 75 14           push        dword ptr [ebp+14h]
  00010AEC: FF 75 10           push        dword ptr [ebp+10h]
  00010AEF: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010AF2: FF 75 08           push        dword ptr [ebp+8]
  00010AF5: FF D0              call        eax
  00010AF7: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010AFA: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010AFE: E8 0F 00 00 00     call        00010B12
  00010B03: EB 0E              jmp         00010B13
  00010B05: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010B08: 8D 46 08           lea         eax,[esi+8]
  00010B0B: 50                 push        eax
  00010B0C: E8 71 14 00 00     call        00011F82
  00010B11: C3                 ret
  00010B12: C3                 ret
  00010B13: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010B16: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010B19: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010B20: 5F                 pop         edi
  00010B21: 5E                 pop         esi
  00010B22: 5B                 pop         ebx
  00010B23: C9                 leave
  00010B24: C2 20 00           ret         20h
  00010B27: CC                 int         3
  00010B28: 55                 push        ebp
  00010B29: 8B EC              mov         ebp,esp
  00010B2B: 6A FF              push        0FFFFFFFFh
  00010B2D: 68 F8 33 01 00     push        133F8h
  00010B32: 68 96 32 01 00     push        13296h
  00010B37: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010B3D: 50                 push        eax
  00010B3E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010B45: 83 EC 14           sub         esp,14h
  00010B48: 53                 push        ebx
  00010B49: 56                 push        esi
  00010B4A: 57                 push        edi
  00010B4B: 33 DB              xor         ebx,ebx
  00010B4D: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010B50: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010B53: 8B 45 24           mov         eax,dword ptr [ebp+24h]
  00010B56: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010B59: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010B5C: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010B62: 75 55              jne         00010BB9
  00010B64: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010B67: 6A 01              push        1
  00010B69: 5F                 pop         edi
  00010B6A: 57                 push        edi
  00010B6B: 8D 46 08           lea         eax,[esi+8]
  00010B6E: 50                 push        eax
  00010B6F: E8 F6 13 00 00     call        00011F6A
  00010B74: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010B77: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010B7B: 74 09              je          00010B86
  00010B7D: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010B80: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010B83: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010B86: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010B89: E8 39 00 00 00     call        00010BC7
  00010B8E: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010B91: 85 C0              test        eax,eax
  00010B93: 74 24              je          00010BB9
  00010B95: 8B 40 08           mov         eax,dword ptr [eax+8]
  00010B98: 85 C0              test        eax,eax
  00010B9A: 74 1D              je          00010BB9
  00010B9C: FF 76 50           push        dword ptr [esi+50h]
  00010B9F: FF 75 20           push        dword ptr [ebp+20h]
  00010BA2: FF 75 1C           push        dword ptr [ebp+1Ch]
  00010BA5: FF 75 18           push        dword ptr [ebp+18h]
  00010BA8: FF 75 14           push        dword ptr [ebp+14h]
  00010BAB: FF 75 10           push        dword ptr [ebp+10h]
  00010BAE: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010BB1: FF 75 08           push        dword ptr [ebp+8]
  00010BB4: FF D0              call        eax
  00010BB6: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010BB9: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010BBD: E8 0F 00 00 00     call        00010BD1
  00010BC2: EB 0E              jmp         00010BD2
  00010BC4: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010BC7: 8D 46 08           lea         eax,[esi+8]
  00010BCA: 50                 push        eax
  00010BCB: E8 B2 13 00 00     call        00011F82
  00010BD0: C3                 ret
  00010BD1: C3                 ret
  00010BD2: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010BD5: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010BD8: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010BDF: 5F                 pop         edi
  00010BE0: 5E                 pop         esi
  00010BE1: 5B                 pop         ebx
  00010BE2: C9                 leave
  00010BE3: C2 20 00           ret         20h
  00010BE6: 55                 push        ebp
  00010BE7: 8B EC              mov         ebp,esp
  00010BE9: 6A FF              push        0FFFFFFFFh
  00010BEB: 68 10 34 01 00     push        13410h
  00010BF0: 68 96 32 01 00     push        13296h
  00010BF5: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010BFB: 50                 push        eax
  00010BFC: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010C03: 83 EC 14           sub         esp,14h
  00010C06: 53                 push        ebx
  00010C07: 56                 push        esi
  00010C08: 57                 push        edi
  00010C09: 33 DB              xor         ebx,ebx
  00010C0B: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010C0E: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010C11: 8B 45 24           mov         eax,dword ptr [ebp+24h]
  00010C14: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010C17: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010C1A: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010C20: 75 55              jne         00010C77
  00010C22: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010C25: 6A 01              push        1
  00010C27: 5F                 pop         edi
  00010C28: 57                 push        edi
  00010C29: 8D 46 08           lea         eax,[esi+8]
  00010C2C: 50                 push        eax
  00010C2D: E8 38 13 00 00     call        00011F6A
  00010C32: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010C35: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010C39: 74 09              je          00010C44
  00010C3B: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010C3E: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010C41: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010C44: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010C47: E8 39 00 00 00     call        00010C85
  00010C4C: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010C4F: 85 C0              test        eax,eax
  00010C51: 74 24              je          00010C77
  00010C53: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  00010C56: 85 C0              test        eax,eax
  00010C58: 74 1D              je          00010C77
  00010C5A: FF 76 50           push        dword ptr [esi+50h]
  00010C5D: FF 75 20           push        dword ptr [ebp+20h]
  00010C60: FF 75 1C           push        dword ptr [ebp+1Ch]
  00010C63: FF 75 18           push        dword ptr [ebp+18h]
  00010C66: FF 75 14           push        dword ptr [ebp+14h]
  00010C69: FF 75 10           push        dword ptr [ebp+10h]
  00010C6C: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010C6F: FF 75 08           push        dword ptr [ebp+8]
  00010C72: FF D0              call        eax
  00010C74: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010C77: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010C7B: E8 0F 00 00 00     call        00010C8F
  00010C80: EB 0E              jmp         00010C90
  00010C82: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010C85: 8D 46 08           lea         eax,[esi+8]
  00010C88: 50                 push        eax
  00010C89: E8 F4 12 00 00     call        00011F82
  00010C8E: C3                 ret
  00010C8F: C3                 ret
  00010C90: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010C93: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010C96: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010C9D: 5F                 pop         edi
  00010C9E: 5E                 pop         esi
  00010C9F: 5B                 pop         ebx
  00010CA0: C9                 leave
  00010CA1: C2 20 00           ret         20h
  00010CA4: 55                 push        ebp
  00010CA5: 8B EC              mov         ebp,esp
  00010CA7: 6A FF              push        0FFFFFFFFh
  00010CA9: 68 28 34 01 00     push        13428h
  00010CAE: 68 96 32 01 00     push        13296h
  00010CB3: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010CB9: 50                 push        eax
  00010CBA: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010CC1: 83 EC 14           sub         esp,14h
  00010CC4: 53                 push        ebx
  00010CC5: 56                 push        esi
  00010CC6: 57                 push        edi
  00010CC7: 33 DB              xor         ebx,ebx
  00010CC9: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010CCC: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010CCF: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  00010CD2: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010CD5: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010CD8: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010CDE: 75 4C              jne         00010D2C
  00010CE0: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010CE3: 6A 01              push        1
  00010CE5: 5F                 pop         edi
  00010CE6: 57                 push        edi
  00010CE7: 8D 46 08           lea         eax,[esi+8]
  00010CEA: 50                 push        eax
  00010CEB: E8 7A 12 00 00     call        00011F6A
  00010CF0: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010CF3: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010CF7: 74 09              je          00010D02
  00010CF9: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010CFC: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010CFF: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010D02: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010D05: E8 30 00 00 00     call        00010D3A
  00010D0A: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010D0D: 85 C0              test        eax,eax
  00010D0F: 74 1B              je          00010D2C
  00010D11: 8B 40 10           mov         eax,dword ptr [eax+10h]
  00010D14: 85 C0              test        eax,eax
  00010D16: 74 14              je          00010D2C
  00010D18: FF 76 50           push        dword ptr [esi+50h]
  00010D1B: FF 75 14           push        dword ptr [ebp+14h]
  00010D1E: FF 75 10           push        dword ptr [ebp+10h]
  00010D21: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010D24: FF 75 08           push        dword ptr [ebp+8]
  00010D27: FF D0              call        eax
  00010D29: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010D2C: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010D30: E8 0F 00 00 00     call        00010D44
  00010D35: EB 0E              jmp         00010D45
  00010D37: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010D3A: 8D 46 08           lea         eax,[esi+8]
  00010D3D: 50                 push        eax
  00010D3E: E8 3F 12 00 00     call        00011F82
  00010D43: C3                 ret
  00010D44: C3                 ret
  00010D45: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010D48: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010D4B: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010D52: 5F                 pop         edi
  00010D53: 5E                 pop         esi
  00010D54: 5B                 pop         ebx
  00010D55: C9                 leave
  00010D56: C2 14 00           ret         14h
  00010D59: CC                 int         3
  00010D5A: 55                 push        ebp
  00010D5B: 8B EC              mov         ebp,esp
  00010D5D: 6A FF              push        0FFFFFFFFh
  00010D5F: 68 40 34 01 00     push        13440h
  00010D64: 68 96 32 01 00     push        13296h
  00010D69: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010D6F: 50                 push        eax
  00010D70: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010D77: 83 EC 14           sub         esp,14h
  00010D7A: 53                 push        ebx
  00010D7B: 56                 push        esi
  00010D7C: 57                 push        edi
  00010D7D: 33 DB              xor         ebx,ebx
  00010D7F: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010D82: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010D85: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  00010D88: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010D8B: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010D8E: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010D94: 75 4C              jne         00010DE2
  00010D96: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010D99: 6A 01              push        1
  00010D9B: 5F                 pop         edi
  00010D9C: 57                 push        edi
  00010D9D: 8D 46 08           lea         eax,[esi+8]
  00010DA0: 50                 push        eax
  00010DA1: E8 C4 11 00 00     call        00011F6A
  00010DA6: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010DA9: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010DAD: 74 09              je          00010DB8
  00010DAF: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010DB2: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010DB5: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010DB8: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010DBB: E8 30 00 00 00     call        00010DF0
  00010DC0: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010DC3: 85 C0              test        eax,eax
  00010DC5: 74 1B              je          00010DE2
  00010DC7: 8B 40 14           mov         eax,dword ptr [eax+14h]
  00010DCA: 85 C0              test        eax,eax
  00010DCC: 74 14              je          00010DE2
  00010DCE: FF 76 50           push        dword ptr [esi+50h]
  00010DD1: FF 75 14           push        dword ptr [ebp+14h]
  00010DD4: FF 75 10           push        dword ptr [ebp+10h]
  00010DD7: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010DDA: FF 75 08           push        dword ptr [ebp+8]
  00010DDD: FF D0              call        eax
  00010DDF: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010DE2: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010DE6: E8 0F 00 00 00     call        00010DFA
  00010DEB: EB 0E              jmp         00010DFB
  00010DED: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010DF0: 8D 46 08           lea         eax,[esi+8]
  00010DF3: 50                 push        eax
  00010DF4: E8 89 11 00 00     call        00011F82
  00010DF9: C3                 ret
  00010DFA: C3                 ret
  00010DFB: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010DFE: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010E01: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010E08: 5F                 pop         edi
  00010E09: 5E                 pop         esi
  00010E0A: 5B                 pop         ebx
  00010E0B: C9                 leave
  00010E0C: C2 14 00           ret         14h
  00010E0F: CC                 int         3
  00010E10: 55                 push        ebp
  00010E11: 8B EC              mov         ebp,esp
  00010E13: 6A FF              push        0FFFFFFFFh
  00010E15: 68 58 34 01 00     push        13458h
  00010E1A: 68 96 32 01 00     push        13296h
  00010E1F: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010E25: 50                 push        eax
  00010E26: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010E2D: 83 EC 14           sub         esp,14h
  00010E30: 53                 push        ebx
  00010E31: 56                 push        esi
  00010E32: 57                 push        edi
  00010E33: 33 DB              xor         ebx,ebx
  00010E35: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010E38: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010E3B: 8B 45 28           mov         eax,dword ptr [ebp+28h]
  00010E3E: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010E41: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010E44: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010E4A: 75 58              jne         00010EA4
  00010E4C: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010E4F: 6A 01              push        1
  00010E51: 5F                 pop         edi
  00010E52: 57                 push        edi
  00010E53: 8D 46 08           lea         eax,[esi+8]
  00010E56: 50                 push        eax
  00010E57: E8 0E 11 00 00     call        00011F6A
  00010E5C: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010E5F: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010E63: 74 09              je          00010E6E
  00010E65: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010E68: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010E6B: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010E6E: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010E71: E8 3C 00 00 00     call        00010EB2
  00010E76: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010E79: 85 C0              test        eax,eax
  00010E7B: 74 27              je          00010EA4
  00010E7D: 8B 40 18           mov         eax,dword ptr [eax+18h]
  00010E80: 85 C0              test        eax,eax
  00010E82: 74 20              je          00010EA4
  00010E84: FF 76 50           push        dword ptr [esi+50h]
  00010E87: FF 75 24           push        dword ptr [ebp+24h]
  00010E8A: FF 75 20           push        dword ptr [ebp+20h]
  00010E8D: FF 75 1C           push        dword ptr [ebp+1Ch]
  00010E90: FF 75 18           push        dword ptr [ebp+18h]
  00010E93: FF 75 14           push        dword ptr [ebp+14h]
  00010E96: FF 75 10           push        dword ptr [ebp+10h]
  00010E99: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010E9C: FF 75 08           push        dword ptr [ebp+8]
  00010E9F: FF D0              call        eax
  00010EA1: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010EA4: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010EA8: E8 0F 00 00 00     call        00010EBC
  00010EAD: EB 0E              jmp         00010EBD
  00010EAF: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010EB2: 8D 46 08           lea         eax,[esi+8]
  00010EB5: 50                 push        eax
  00010EB6: E8 C7 10 00 00     call        00011F82
  00010EBB: C3                 ret
  00010EBC: C3                 ret
  00010EBD: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010EC0: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010EC3: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010ECA: 5F                 pop         edi
  00010ECB: 5E                 pop         esi
  00010ECC: 5B                 pop         ebx
  00010ECD: C9                 leave
  00010ECE: C2 24 00           ret         24h
  00010ED1: CC                 int         3
  00010ED2: 55                 push        ebp
  00010ED3: 8B EC              mov         ebp,esp
  00010ED5: 6A FF              push        0FFFFFFFFh
  00010ED7: 68 70 34 01 00     push        13470h
  00010EDC: 68 96 32 01 00     push        13296h
  00010EE1: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010EE7: 50                 push        eax
  00010EE8: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010EEF: 83 EC 14           sub         esp,14h
  00010EF2: 53                 push        ebx
  00010EF3: 56                 push        esi
  00010EF4: 57                 push        edi
  00010EF5: 33 DB              xor         ebx,ebx
  00010EF7: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010EFA: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010EFD: 8B 45 20           mov         eax,dword ptr [ebp+20h]
  00010F00: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010F03: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010F06: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010F0C: 75 52              jne         00010F60
  00010F0E: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010F11: 6A 01              push        1
  00010F13: 5F                 pop         edi
  00010F14: 57                 push        edi
  00010F15: 8D 46 08           lea         eax,[esi+8]
  00010F18: 50                 push        eax
  00010F19: E8 4C 10 00 00     call        00011F6A
  00010F1E: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010F21: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010F25: 74 09              je          00010F30
  00010F27: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010F2A: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010F2D: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010F30: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010F33: E8 36 00 00 00     call        00010F6E
  00010F38: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010F3B: 85 C0              test        eax,eax
  00010F3D: 74 21              je          00010F60
  00010F3F: 8B 40 1C           mov         eax,dword ptr [eax+1Ch]
  00010F42: 85 C0              test        eax,eax
  00010F44: 74 1A              je          00010F60
  00010F46: FF 76 50           push        dword ptr [esi+50h]
  00010F49: FF 75 1C           push        dword ptr [ebp+1Ch]
  00010F4C: FF 75 18           push        dword ptr [ebp+18h]
  00010F4F: FF 75 14           push        dword ptr [ebp+14h]
  00010F52: FF 75 10           push        dword ptr [ebp+10h]
  00010F55: FF 75 0C           push        dword ptr [ebp+0Ch]
  00010F58: FF 75 08           push        dword ptr [ebp+8]
  00010F5B: FF D0              call        eax
  00010F5D: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00010F60: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00010F64: E8 0F 00 00 00     call        00010F78
  00010F69: EB 0E              jmp         00010F79
  00010F6B: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00010F6E: 8D 46 08           lea         eax,[esi+8]
  00010F71: 50                 push        eax
  00010F72: E8 0B 10 00 00     call        00011F82
  00010F77: C3                 ret
  00010F78: C3                 ret
  00010F79: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00010F7C: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00010F7F: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00010F86: 5F                 pop         edi
  00010F87: 5E                 pop         esi
  00010F88: 5B                 pop         ebx
  00010F89: C9                 leave
  00010F8A: C2 1C 00           ret         1Ch
  00010F8D: CC                 int         3
  00010F8E: 55                 push        ebp
  00010F8F: 8B EC              mov         ebp,esp
  00010F91: 6A FF              push        0FFFFFFFFh
  00010F93: 68 88 34 01 00     push        13488h
  00010F98: 68 96 32 01 00     push        13296h
  00010F9D: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00010FA3: 50                 push        eax
  00010FA4: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00010FAB: 83 EC 14           sub         esp,14h
  00010FAE: 53                 push        ebx
  00010FAF: 56                 push        esi
  00010FB0: 57                 push        edi
  00010FB1: 33 DB              xor         ebx,ebx
  00010FB3: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00010FB6: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010FB9: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  00010FBC: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00010FBF: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00010FC2: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00010FC8: 75 49              jne         00011013
  00010FCA: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00010FCD: 6A 01              push        1
  00010FCF: 5F                 pop         edi
  00010FD0: 57                 push        edi
  00010FD1: 8D 46 08           lea         eax,[esi+8]
  00010FD4: 50                 push        eax
  00010FD5: E8 90 0F 00 00     call        00011F6A
  00010FDA: 89 7D FC           mov         dword ptr [ebp-4],edi
  00010FDD: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00010FE1: 74 09              je          00010FEC
  00010FE3: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00010FE6: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00010FE9: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00010FEC: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00010FEF: E8 2D 00 00 00     call        00011021
  00010FF4: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00010FF7: 85 C0              test        eax,eax
  00010FF9: 74 18              je          00011013
  00010FFB: 8B 40 20           mov         eax,dword ptr [eax+20h]
  00010FFE: 85 C0              test        eax,eax
  00011000: 74 11              je          00011013
  00011002: FF 76 50           push        dword ptr [esi+50h]
  00011005: FF 75 10           push        dword ptr [ebp+10h]
  00011008: FF 75 0C           push        dword ptr [ebp+0Ch]
  0001100B: FF 75 08           push        dword ptr [ebp+8]
  0001100E: FF D0              call        eax
  00011010: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00011013: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011017: E8 0F 00 00 00     call        0001102B
  0001101C: EB 0E              jmp         0001102C
  0001101E: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011021: 8D 46 08           lea         eax,[esi+8]
  00011024: 50                 push        eax
  00011025: E8 58 0F 00 00     call        00011F82
  0001102A: C3                 ret
  0001102B: C3                 ret
  0001102C: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  0001102F: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011032: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011039: 5F                 pop         edi
  0001103A: 5E                 pop         esi
  0001103B: 5B                 pop         ebx
  0001103C: C9                 leave
  0001103D: C2 10 00           ret         10h
  00011040: 55                 push        ebp
  00011041: 8B EC              mov         ebp,esp
  00011043: 6A FF              push        0FFFFFFFFh
  00011045: 68 A0 34 01 00     push        134A0h
  0001104A: 68 96 32 01 00     push        13296h
  0001104F: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011055: 50                 push        eax
  00011056: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  0001105D: 83 EC 14           sub         esp,14h
  00011060: 53                 push        ebx
  00011061: 56                 push        esi
  00011062: 57                 push        edi
  00011063: 33 DB              xor         ebx,ebx
  00011065: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00011068: 89 5D FC           mov         dword ptr [ebp-4],ebx
  0001106B: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  0001106E: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011071: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011074: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  0001107A: 75 4C              jne         000110C8
  0001107C: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  0001107F: 6A 01              push        1
  00011081: 5F                 pop         edi
  00011082: 57                 push        edi
  00011083: 8D 46 08           lea         eax,[esi+8]
  00011086: 50                 push        eax
  00011087: E8 DE 0E 00 00     call        00011F6A
  0001108C: 89 7D FC           mov         dword ptr [ebp-4],edi
  0001108F: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011093: 74 09              je          0001109E
  00011095: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011098: 8B 40 28           mov         eax,dword ptr [eax+28h]
  0001109B: 89 45 DC           mov         dword ptr [ebp-24h],eax
  0001109E: 89 5D FC           mov         dword ptr [ebp-4],ebx
  000110A1: E8 30 00 00 00     call        000110D6
  000110A6: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  000110A9: 85 C0              test        eax,eax
  000110AB: 74 1B              je          000110C8
  000110AD: 8B 40 24           mov         eax,dword ptr [eax+24h]
  000110B0: 85 C0              test        eax,eax
  000110B2: 74 14              je          000110C8
  000110B4: FF 76 50           push        dword ptr [esi+50h]
  000110B7: FF 75 14           push        dword ptr [ebp+14h]
  000110BA: FF 75 10           push        dword ptr [ebp+10h]
  000110BD: FF 75 0C           push        dword ptr [ebp+0Ch]
  000110C0: FF 75 08           push        dword ptr [ebp+8]
  000110C3: FF D0              call        eax
  000110C5: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  000110C8: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  000110CC: E8 0F 00 00 00     call        000110E0
  000110D1: EB 0E              jmp         000110E1
  000110D3: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  000110D6: 8D 46 08           lea         eax,[esi+8]
  000110D9: 50                 push        eax
  000110DA: E8 A3 0E 00 00     call        00011F82
  000110DF: C3                 ret
  000110E0: C3                 ret
  000110E1: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  000110E4: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000110E7: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000110EE: 5F                 pop         edi
  000110EF: 5E                 pop         esi
  000110F0: 5B                 pop         ebx
  000110F1: C9                 leave
  000110F2: C2 14 00           ret         14h
  000110F5: CC                 int         3
  000110F6: 55                 push        ebp
  000110F7: 8B EC              mov         ebp,esp
  000110F9: 6A FF              push        0FFFFFFFFh
  000110FB: 68 B8 34 01 00     push        134B8h
  00011100: 68 96 32 01 00     push        13296h
  00011105: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  0001110B: 50                 push        eax
  0001110C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011113: 83 EC 14           sub         esp,14h
  00011116: 53                 push        ebx
  00011117: 56                 push        esi
  00011118: 57                 push        edi
  00011119: 33 DB              xor         ebx,ebx
  0001111B: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  0001111E: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011121: 8B 45 28           mov         eax,dword ptr [ebp+28h]
  00011124: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011127: 89 75 E0           mov         dword ptr [ebp-20h],esi
  0001112A: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011130: 75 58              jne         0001118A
  00011132: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  00011135: 6A 01              push        1
  00011137: 5F                 pop         edi
  00011138: 57                 push        edi
  00011139: 8D 46 08           lea         eax,[esi+8]
  0001113C: 50                 push        eax
  0001113D: E8 28 0E 00 00     call        00011F6A
  00011142: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011145: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011149: 74 09              je          00011154
  0001114B: 8B 46 54           mov         eax,dword ptr [esi+54h]
  0001114E: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00011151: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00011154: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011157: E8 3C 00 00 00     call        00011198
  0001115C: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  0001115F: 85 C0              test        eax,eax
  00011161: 74 27              je          0001118A
  00011163: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00011166: 85 C0              test        eax,eax
  00011168: 74 20              je          0001118A
  0001116A: FF 76 50           push        dword ptr [esi+50h]
  0001116D: FF 75 24           push        dword ptr [ebp+24h]
  00011170: FF 75 20           push        dword ptr [ebp+20h]
  00011173: FF 75 1C           push        dword ptr [ebp+1Ch]
  00011176: FF 75 18           push        dword ptr [ebp+18h]
  00011179: FF 75 14           push        dword ptr [ebp+14h]
  0001117C: FF 75 10           push        dword ptr [ebp+10h]
  0001117F: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011182: FF 75 08           push        dword ptr [ebp+8]
  00011185: FF D0              call        eax
  00011187: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  0001118A: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  0001118E: E8 0F 00 00 00     call        000111A2
  00011193: EB 0E              jmp         000111A3
  00011195: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011198: 8D 46 08           lea         eax,[esi+8]
  0001119B: 50                 push        eax
  0001119C: E8 E1 0D 00 00     call        00011F82
  000111A1: C3                 ret
  000111A2: C3                 ret
  000111A3: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  000111A6: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000111A9: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000111B0: 5F                 pop         edi
  000111B1: 5E                 pop         esi
  000111B2: 5B                 pop         ebx
  000111B3: C9                 leave
  000111B4: C2 24 00           ret         24h
  000111B7: CC                 int         3
  000111B8: 55                 push        ebp
  000111B9: 8B EC              mov         ebp,esp
  000111BB: 6A FF              push        0FFFFFFFFh
  000111BD: 68 D0 34 01 00     push        134D0h
  000111C2: 68 96 32 01 00     push        13296h
  000111C7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000111CD: 50                 push        eax
  000111CE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000111D5: 83 EC 14           sub         esp,14h
  000111D8: 53                 push        ebx
  000111D9: 56                 push        esi
  000111DA: 57                 push        edi
  000111DB: FF 75 08           push        dword ptr [ebp+8]
  000111DE: FF 15 2C 33 01 00  call        dword ptr ds:[0001332Ch]    ; ntoskrnl.exe!IoGetRelatedDeviceObject
  000111E4: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000111E7: 89 75 E0           mov         dword ptr [ebp-20h],esi
  000111EA: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  000111F0: 75 3E              jne         00011230
  000111F2: 83 65 DC 00        and         dword ptr [ebp-24h],0
  000111F6: 6A 01              push        1
  000111F8: 8D 46 08           lea         eax,[esi+8]
  000111FB: 50                 push        eax
  000111FC: E8 69 0D 00 00     call        00011F6A
  00011201: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011205: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011209: 74 09              je          00011214
  0001120B: 8B 46 54           mov         eax,dword ptr [esi+54h]
  0001120E: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00011211: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00011214: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011218: E8 27 00 00 00     call        00011244
  0001121D: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00011220: 85 C0              test        eax,eax
  00011222: 74 0C              je          00011230
  00011224: 8B 40 2C           mov         eax,dword ptr [eax+2Ch]
  00011227: 85 C0              test        eax,eax
  00011229: 74 05              je          00011230
  0001122B: FF 75 08           push        dword ptr [ebp+8]
  0001122E: FF D0              call        eax
  00011230: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011233: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  0001123A: 5F                 pop         edi
  0001123B: 5E                 pop         esi
  0001123C: 5B                 pop         ebx
  0001123D: C9                 leave
  0001123E: C2 04 00           ret         4
  00011241: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011244: 83 C6 08           add         esi,8
  00011247: 56                 push        esi
  00011248: E8 35 0D 00 00     call        00011F82
  0001124D: C3                 ret
  0001124E: 55                 push        ebp
  0001124F: 8B EC              mov         ebp,esp
  00011251: 6A FF              push        0FFFFFFFFh
  00011253: 68 E0 34 01 00     push        134E0h
  00011258: 68 96 32 01 00     push        13296h
  0001125D: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011263: 50                 push        eax
  00011264: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  0001126B: 83 EC 14           sub         esp,14h
  0001126E: 53                 push        ebx
  0001126F: 56                 push        esi
  00011270: 57                 push        edi
  00011271: FF 75 08           push        dword ptr [ebp+8]
  00011274: FF 15 2C 33 01 00  call        dword ptr ds:[0001332Ch]    ; ntoskrnl.exe!IoGetRelatedDeviceObject
  0001127A: 8B 70 28           mov         esi,dword ptr [eax+28h]
  0001127D: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011280: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011286: 75 3E              jne         000112C6
  00011288: 83 65 DC 00        and         dword ptr [ebp-24h],0
  0001128C: 6A 01              push        1
  0001128E: 8D 46 08           lea         eax,[esi+8]
  00011291: 50                 push        eax
  00011292: E8 D3 0C 00 00     call        00011F6A
  00011297: 83 65 FC 00        and         dword ptr [ebp-4],0
  0001129B: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  0001129F: 74 09              je          000112AA
  000112A1: 8B 46 54           mov         eax,dword ptr [esi+54h]
  000112A4: 8B 40 28           mov         eax,dword ptr [eax+28h]
  000112A7: 89 45 DC           mov         dword ptr [ebp-24h],eax
  000112AA: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  000112AE: E8 27 00 00 00     call        000112DA
  000112B3: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  000112B6: 85 C0              test        eax,eax
  000112B8: 74 0C              je          000112C6
  000112BA: 8B 40 30           mov         eax,dword ptr [eax+30h]
  000112BD: 85 C0              test        eax,eax
  000112BF: 74 05              je          000112C6
  000112C1: FF 75 08           push        dword ptr [ebp+8]
  000112C4: FF D0              call        eax
  000112C6: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000112C9: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000112D0: 5F                 pop         edi
  000112D1: 5E                 pop         esi
  000112D2: 5B                 pop         ebx
  000112D3: C9                 leave
  000112D4: C2 04 00           ret         4
  000112D7: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  000112DA: 83 C6 08           add         esi,8
  000112DD: 56                 push        esi
  000112DE: E8 9F 0C 00 00     call        00011F82
  000112E3: C3                 ret
  000112E4: 8B 44 24 04        mov         eax,dword ptr [esp+4]
  000112E8: FF 70 28           push        dword ptr [eax+28h]
  000112EB: FF 74 24 0C        push        dword ptr [esp+0Ch]
  000112EF: 50                 push        eax
  000112F0: E8 93 0E 00 00     call        00012188
  000112F5: C2 08 00           ret         8
  000112F8: 55                 push        ebp
  000112F9: 8B EC              mov         ebp,esp
  000112FB: 6A FF              push        0FFFFFFFFh
  000112FD: 68 F0 34 01 00     push        134F0h
  00011302: 68 96 32 01 00     push        13296h
  00011307: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  0001130D: 50                 push        eax
  0001130E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011315: 83 EC 14           sub         esp,14h
  00011318: 53                 push        ebx
  00011319: 56                 push        esi
  0001131A: 57                 push        edi
  0001131B: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  0001131F: 33 FF              xor         edi,edi
  00011321: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011324: 8B 45 18           mov         eax,dword ptr [ebp+18h]
  00011327: 8B 70 28           mov         esi,dword ptr [eax+28h]
  0001132A: 89 75 E0           mov         dword ptr [ebp-20h],esi
  0001132D: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011333: 75 4F              jne         00011384
  00011335: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011338: 6A 01              push        1
  0001133A: 5B                 pop         ebx
  0001133B: 53                 push        ebx
  0001133C: 8D 46 08           lea         eax,[esi+8]
  0001133F: 50                 push        eax
  00011340: E8 25 0C 00 00     call        00011F6A
  00011345: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011348: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  0001134C: 74 09              je          00011357
  0001134E: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011351: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011354: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011357: 83 65 FC 00        and         dword ptr [ebp-4],0
  0001135B: E8 35 00 00 00     call        00011395
  00011360: 85 FF              test        edi,edi
  00011362: 74 20              je          00011384
  00011364: 83 3F 70           cmp         dword ptr [edi],70h
  00011367: 72 1B              jb          00011384
  00011369: 8B 7F 38           mov         edi,dword ptr [edi+38h]
  0001136C: 85 FF              test        edi,edi
  0001136E: 74 14              je          00011384
  00011370: FF 76 50           push        dword ptr [esi+50h]
  00011373: FF 75 14           push        dword ptr [ebp+14h]
  00011376: FF 75 10           push        dword ptr [ebp+10h]
  00011379: FF 75 0C           push        dword ptr [ebp+0Ch]
  0001137C: FF 75 08           push        dword ptr [ebp+8]
  0001137F: FF D7              call        edi
  00011381: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00011384: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011388: E8 12 00 00 00     call        0001139F
  0001138D: EB 11              jmp         000113A0
  0001138F: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011392: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011395: 8D 46 08           lea         eax,[esi+8]
  00011398: 50                 push        eax
  00011399: E8 E4 0B 00 00     call        00011F82
  0001139E: C3                 ret
  0001139F: C3                 ret
  000113A0: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  000113A3: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000113A6: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000113AD: 5F                 pop         edi
  000113AE: 5E                 pop         esi
  000113AF: 5B                 pop         ebx
  000113B0: C9                 leave
  000113B1: C2 14 00           ret         14h
  000113B4: 55                 push        ebp
  000113B5: 8B EC              mov         ebp,esp
  000113B7: 6A FF              push        0FFFFFFFFh
  000113B9: 68 08 35 01 00     push        13508h
  000113BE: 68 96 32 01 00     push        13296h
  000113C3: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000113C9: 50                 push        eax
  000113CA: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000113D1: 83 EC 14           sub         esp,14h
  000113D4: 53                 push        ebx
  000113D5: 56                 push        esi
  000113D6: 57                 push        edi
  000113D7: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  000113DB: 33 FF              xor         edi,edi
  000113DD: 89 7D FC           mov         dword ptr [ebp-4],edi
  000113E0: 8B 45 20           mov         eax,dword ptr [ebp+20h]
  000113E3: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000113E6: 89 75 E0           mov         dword ptr [ebp-20h],esi
  000113E9: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  000113EF: 75 55              jne         00011446
  000113F1: 89 7D DC           mov         dword ptr [ebp-24h],edi
  000113F4: 6A 01              push        1
  000113F6: 5B                 pop         ebx
  000113F7: 53                 push        ebx
  000113F8: 8D 46 08           lea         eax,[esi+8]
  000113FB: 50                 push        eax
  000113FC: E8 69 0B 00 00     call        00011F6A
  00011401: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011404: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011408: 74 09              je          00011413
  0001140A: 8B 46 54           mov         eax,dword ptr [esi+54h]
  0001140D: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011410: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011413: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011417: E8 3B 00 00 00     call        00011457
  0001141C: 85 FF              test        edi,edi
  0001141E: 74 26              je          00011446
  00011420: 83 3F 70           cmp         dword ptr [edi],70h
  00011423: 72 21              jb          00011446
  00011425: 8B 7F 40           mov         edi,dword ptr [edi+40h]
  00011428: 85 FF              test        edi,edi
  0001142A: 74 1A              je          00011446
  0001142C: FF 76 50           push        dword ptr [esi+50h]
  0001142F: FF 75 1C           push        dword ptr [ebp+1Ch]
  00011432: FF 75 18           push        dword ptr [ebp+18h]
  00011435: FF 75 14           push        dword ptr [ebp+14h]
  00011438: FF 75 10           push        dword ptr [ebp+10h]
  0001143B: FF 75 0C           push        dword ptr [ebp+0Ch]
  0001143E: FF 75 08           push        dword ptr [ebp+8]
  00011441: FF D7              call        edi
  00011443: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00011446: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  0001144A: E8 12 00 00 00     call        00011461
  0001144F: EB 11              jmp         00011462
  00011451: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011454: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011457: 8D 46 08           lea         eax,[esi+8]
  0001145A: 50                 push        eax
  0001145B: E8 22 0B 00 00     call        00011F82
  00011460: C3                 ret
  00011461: C3                 ret
  00011462: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00011465: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011468: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  0001146F: 5F                 pop         edi
  00011470: 5E                 pop         esi
  00011471: 5B                 pop         ebx
  00011472: C9                 leave
  00011473: C2 1C 00           ret         1Ch
  00011476: 55                 push        ebp
  00011477: 8B EC              mov         ebp,esp
  00011479: 6A FF              push        0FFFFFFFFh
  0001147B: 68 20 35 01 00     push        13520h
  00011480: 68 96 32 01 00     push        13296h
  00011485: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  0001148B: 50                 push        eax
  0001148C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011493: 83 EC 14           sub         esp,14h
  00011496: 53                 push        ebx
  00011497: 56                 push        esi
  00011498: 57                 push        edi
  00011499: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  0001149D: 33 FF              xor         edi,edi
  0001149F: 89 7D FC           mov         dword ptr [ebp-4],edi
  000114A2: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  000114A5: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000114A8: 89 75 E0           mov         dword ptr [ebp-20h],esi
  000114AB: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  000114B1: 75 49              jne         000114FC
  000114B3: 89 7D DC           mov         dword ptr [ebp-24h],edi
  000114B6: 6A 01              push        1
  000114B8: 5B                 pop         ebx
  000114B9: 53                 push        ebx
  000114BA: 8D 46 08           lea         eax,[esi+8]
  000114BD: 50                 push        eax
  000114BE: E8 A7 0A 00 00     call        00011F6A
  000114C3: 89 5D FC           mov         dword ptr [ebp-4],ebx
  000114C6: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  000114CA: 74 09              je          000114D5
  000114CC: 8B 46 54           mov         eax,dword ptr [esi+54h]
  000114CF: 8B 78 28           mov         edi,dword ptr [eax+28h]
  000114D2: 89 7D DC           mov         dword ptr [ebp-24h],edi
  000114D5: 83 65 FC 00        and         dword ptr [ebp-4],0
  000114D9: E8 2F 00 00 00     call        0001150D
  000114DE: 85 FF              test        edi,edi
  000114E0: 74 1A              je          000114FC
  000114E2: 83 3F 70           cmp         dword ptr [edi],70h
  000114E5: 72 15              jb          000114FC
  000114E7: 8B 7F 44           mov         edi,dword ptr [edi+44h]
  000114EA: 85 FF              test        edi,edi
  000114EC: 74 0E              je          000114FC
  000114EE: FF 76 50           push        dword ptr [esi+50h]
  000114F1: FF 75 0C           push        dword ptr [ebp+0Ch]
  000114F4: FF 75 08           push        dword ptr [ebp+8]
  000114F7: FF D7              call        edi
  000114F9: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  000114FC: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011500: E8 12 00 00 00     call        00011517
  00011505: EB 11              jmp         00011518
  00011507: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  0001150A: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  0001150D: 8D 46 08           lea         eax,[esi+8]
  00011510: 50                 push        eax
  00011511: E8 6C 0A 00 00     call        00011F82
  00011516: C3                 ret
  00011517: C3                 ret
  00011518: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  0001151B: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  0001151E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011525: 5F                 pop         edi
  00011526: 5E                 pop         esi
  00011527: 5B                 pop         ebx
  00011528: C9                 leave
  00011529: C2 0C 00           ret         0Ch
  0001152C: 55                 push        ebp
  0001152D: 8B EC              mov         ebp,esp
  0001152F: 6A FF              push        0FFFFFFFFh
  00011531: 68 38 35 01 00     push        13538h
  00011536: 68 96 32 01 00     push        13296h
  0001153B: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011541: 50                 push        eax
  00011542: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011549: 83 EC 14           sub         esp,14h
  0001154C: 53                 push        ebx
  0001154D: 56                 push        esi
  0001154E: 57                 push        edi
  0001154F: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  00011553: 33 FF              xor         edi,edi
  00011555: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011558: 8B 45 20           mov         eax,dword ptr [ebp+20h]
  0001155B: 8B 70 28           mov         esi,dword ptr [eax+28h]
  0001155E: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011561: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011567: 75 55              jne         000115BE
  00011569: 89 7D DC           mov         dword ptr [ebp-24h],edi
  0001156C: 6A 01              push        1
  0001156E: 5B                 pop         ebx
  0001156F: 53                 push        ebx
  00011570: 8D 46 08           lea         eax,[esi+8]
  00011573: 50                 push        eax
  00011574: E8 F1 09 00 00     call        00011F6A
  00011579: 89 5D FC           mov         dword ptr [ebp-4],ebx
  0001157C: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011580: 74 09              je          0001158B
  00011582: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011585: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011588: 89 7D DC           mov         dword ptr [ebp-24h],edi
  0001158B: 83 65 FC 00        and         dword ptr [ebp-4],0
  0001158F: E8 3B 00 00 00     call        000115CF
  00011594: 85 FF              test        edi,edi
  00011596: 74 26              je          000115BE
  00011598: 83 3F 70           cmp         dword ptr [edi],70h
  0001159B: 72 21              jb          000115BE
  0001159D: 8B 7F 48           mov         edi,dword ptr [edi+48h]
  000115A0: 85 FF              test        edi,edi
  000115A2: 74 1A              je          000115BE
  000115A4: FF 76 50           push        dword ptr [esi+50h]
  000115A7: FF 75 1C           push        dword ptr [ebp+1Ch]
  000115AA: FF 75 18           push        dword ptr [ebp+18h]
  000115AD: FF 75 14           push        dword ptr [ebp+14h]
  000115B0: FF 75 10           push        dword ptr [ebp+10h]
  000115B3: FF 75 0C           push        dword ptr [ebp+0Ch]
  000115B6: FF 75 08           push        dword ptr [ebp+8]
  000115B9: FF D7              call        edi
  000115BB: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  000115BE: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  000115C2: E8 12 00 00 00     call        000115D9
  000115C7: EB 11              jmp         000115DA
  000115C9: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  000115CC: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  000115CF: 8D 46 08           lea         eax,[esi+8]
  000115D2: 50                 push        eax
  000115D3: E8 AA 09 00 00     call        00011F82
  000115D8: C3                 ret
  000115D9: C3                 ret
  000115DA: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  000115DD: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000115E0: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000115E7: 5F                 pop         edi
  000115E8: 5E                 pop         esi
  000115E9: 5B                 pop         ebx
  000115EA: C9                 leave
  000115EB: C2 1C 00           ret         1Ch
  000115EE: 55                 push        ebp
  000115EF: 8B EC              mov         ebp,esp
  000115F1: 6A FF              push        0FFFFFFFFh
  000115F3: 68 50 35 01 00     push        13550h
  000115F8: 68 96 32 01 00     push        13296h
  000115FD: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011603: 50                 push        eax
  00011604: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  0001160B: 83 EC 14           sub         esp,14h
  0001160E: 53                 push        ebx
  0001160F: 56                 push        esi
  00011610: 57                 push        edi
  00011611: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  00011615: 33 FF              xor         edi,edi
  00011617: 89 7D FC           mov         dword ptr [ebp-4],edi
  0001161A: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  0001161D: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011620: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011623: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011629: 75 4C              jne         00011677
  0001162B: 89 7D DC           mov         dword ptr [ebp-24h],edi
  0001162E: 6A 01              push        1
  00011630: 5B                 pop         ebx
  00011631: 53                 push        ebx
  00011632: 8D 46 08           lea         eax,[esi+8]
  00011635: 50                 push        eax
  00011636: E8 2F 09 00 00     call        00011F6A
  0001163B: 89 5D FC           mov         dword ptr [ebp-4],ebx
  0001163E: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011642: 74 09              je          0001164D
  00011644: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011647: 8B 78 28           mov         edi,dword ptr [eax+28h]
  0001164A: 89 7D DC           mov         dword ptr [ebp-24h],edi
  0001164D: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011651: E8 32 00 00 00     call        00011688
  00011656: 85 FF              test        edi,edi
  00011658: 74 1D              je          00011677
  0001165A: 83 3F 70           cmp         dword ptr [edi],70h
  0001165D: 72 18              jb          00011677
  0001165F: 8B 7F 4C           mov         edi,dword ptr [edi+4Ch]
  00011662: 85 FF              test        edi,edi
  00011664: 74 11              je          00011677
  00011666: FF 76 50           push        dword ptr [esi+50h]
  00011669: FF 75 10           push        dword ptr [ebp+10h]
  0001166C: FF 75 0C           push        dword ptr [ebp+0Ch]
  0001166F: FF 75 08           push        dword ptr [ebp+8]
  00011672: FF D7              call        edi
  00011674: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00011677: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  0001167B: E8 12 00 00 00     call        00011692
  00011680: EB 11              jmp         00011693
  00011682: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011685: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011688: 8D 46 08           lea         eax,[esi+8]
  0001168B: 50                 push        eax
  0001168C: E8 F1 08 00 00     call        00011F82
  00011691: C3                 ret
  00011692: C3                 ret
  00011693: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00011696: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011699: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000116A0: 5F                 pop         edi
  000116A1: 5E                 pop         esi
  000116A2: 5B                 pop         ebx
  000116A3: C9                 leave
  000116A4: C2 10 00           ret         10h
  000116A7: CC                 int         3
  000116A8: 55                 push        ebp
  000116A9: 8B EC              mov         ebp,esp
  000116AB: 6A FF              push        0FFFFFFFFh
  000116AD: 68 68 35 01 00     push        13568h
  000116B2: 68 96 32 01 00     push        13296h
  000116B7: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000116BD: 50                 push        eax
  000116BE: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000116C5: 83 EC 14           sub         esp,14h
  000116C8: 53                 push        ebx
  000116C9: 56                 push        esi
  000116CA: 57                 push        edi
  000116CB: 33 DB              xor         ebx,ebx
  000116CD: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  000116D0: 89 5D FC           mov         dword ptr [ebp-4],ebx
  000116D3: 8B 45 2C           mov         eax,dword ptr [ebp+2Ch]
  000116D6: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000116D9: 89 75 E0           mov         dword ptr [ebp-20h],esi
  000116DC: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  000116E2: 75 5B              jne         0001173F
  000116E4: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  000116E7: 6A 01              push        1
  000116E9: 5F                 pop         edi
  000116EA: 57                 push        edi
  000116EB: 8D 46 08           lea         eax,[esi+8]
  000116EE: 50                 push        eax
  000116EF: E8 76 08 00 00     call        00011F6A
  000116F4: 89 7D FC           mov         dword ptr [ebp-4],edi
  000116F7: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  000116FB: 74 09              je          00011706
  000116FD: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011700: 8B 40 28           mov         eax,dword ptr [eax+28h]
  00011703: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00011706: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011709: E8 3F 00 00 00     call        0001174D
  0001170E: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00011711: 85 C0              test        eax,eax
  00011713: 74 2A              je          0001173F
  00011715: 8B 40 50           mov         eax,dword ptr [eax+50h]
  00011718: 85 C0              test        eax,eax
  0001171A: 74 23              je          0001173F
  0001171C: FF 76 50           push        dword ptr [esi+50h]
  0001171F: FF 75 28           push        dword ptr [ebp+28h]
  00011722: FF 75 24           push        dword ptr [ebp+24h]
  00011725: FF 75 20           push        dword ptr [ebp+20h]
  00011728: FF 75 1C           push        dword ptr [ebp+1Ch]
  0001172B: FF 75 18           push        dword ptr [ebp+18h]
  0001172E: FF 75 14           push        dword ptr [ebp+14h]
  00011731: FF 75 10           push        dword ptr [ebp+10h]
  00011734: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011737: FF 75 08           push        dword ptr [ebp+8]
  0001173A: FF D0              call        eax
  0001173C: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  0001173F: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011743: E8 0F 00 00 00     call        00011757
  00011748: EB 0E              jmp         00011758
  0001174A: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  0001174D: 8D 46 08           lea         eax,[esi+8]
  00011750: 50                 push        eax
  00011751: E8 2C 08 00 00     call        00011F82
  00011756: C3                 ret
  00011757: C3                 ret
  00011758: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  0001175B: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  0001175E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011765: 5F                 pop         edi
  00011766: 5E                 pop         esi
  00011767: 5B                 pop         ebx
  00011768: C9                 leave
  00011769: C2 28 00           ret         28h
  0001176C: 55                 push        ebp
  0001176D: 8B EC              mov         ebp,esp
  0001176F: 6A FF              push        0FFFFFFFFh
  00011771: 68 80 35 01 00     push        13580h
  00011776: 68 96 32 01 00     push        13296h
  0001177B: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011781: 50                 push        eax
  00011782: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011789: 83 EC 14           sub         esp,14h
  0001178C: 53                 push        ebx
  0001178D: 56                 push        esi
  0001178E: 57                 push        edi
  0001178F: 33 DB              xor         ebx,ebx
  00011791: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  00011794: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011797: 8B 45 2C           mov         eax,dword ptr [ebp+2Ch]
  0001179A: 8B 70 28           mov         esi,dword ptr [eax+28h]
  0001179D: 89 75 E0           mov         dword ptr [ebp-20h],esi
  000117A0: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  000117A6: 75 5B              jne         00011803
  000117A8: 89 5D DC           mov         dword ptr [ebp-24h],ebx
  000117AB: 6A 01              push        1
  000117AD: 5F                 pop         edi
  000117AE: 57                 push        edi
  000117AF: 8D 46 08           lea         eax,[esi+8]
  000117B2: 50                 push        eax
  000117B3: E8 B2 07 00 00     call        00011F6A
  000117B8: 89 7D FC           mov         dword ptr [ebp-4],edi
  000117BB: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  000117BF: 74 09              je          000117CA
  000117C1: 8B 46 54           mov         eax,dword ptr [esi+54h]
  000117C4: 8B 40 28           mov         eax,dword ptr [eax+28h]
  000117C7: 89 45 DC           mov         dword ptr [ebp-24h],eax
  000117CA: 89 5D FC           mov         dword ptr [ebp-4],ebx
  000117CD: E8 3F 00 00 00     call        00011811
  000117D2: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  000117D5: 85 C0              test        eax,eax
  000117D7: 74 2A              je          00011803
  000117D9: 8B 40 54           mov         eax,dword ptr [eax+54h]
  000117DC: 85 C0              test        eax,eax
  000117DE: 74 23              je          00011803
  000117E0: FF 76 50           push        dword ptr [esi+50h]
  000117E3: FF 75 28           push        dword ptr [ebp+28h]
  000117E6: FF 75 24           push        dword ptr [ebp+24h]
  000117E9: FF 75 20           push        dword ptr [ebp+20h]
  000117EC: FF 75 1C           push        dword ptr [ebp+1Ch]
  000117EF: FF 75 18           push        dword ptr [ebp+18h]
  000117F2: FF 75 14           push        dword ptr [ebp+14h]
  000117F5: FF 75 10           push        dword ptr [ebp+10h]
  000117F8: FF 75 0C           push        dword ptr [ebp+0Ch]
  000117FB: FF 75 08           push        dword ptr [ebp+8]
  000117FE: FF D0              call        eax
  00011800: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00011803: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011807: E8 0F 00 00 00     call        0001181B
  0001180C: EB 0E              jmp         0001181C
  0001180E: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011811: 8D 46 08           lea         eax,[esi+8]
  00011814: 50                 push        eax
  00011815: E8 68 07 00 00     call        00011F82
  0001181A: C3                 ret
  0001181B: C3                 ret
  0001181C: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  0001181F: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011822: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011829: 5F                 pop         edi
  0001182A: 5E                 pop         esi
  0001182B: 5B                 pop         ebx
  0001182C: C9                 leave
  0001182D: C2 28 00           ret         28h
  00011830: 55                 push        ebp
  00011831: 8B EC              mov         ebp,esp
  00011833: 6A FF              push        0FFFFFFFFh
  00011835: 68 98 35 01 00     push        13598h
  0001183A: 68 96 32 01 00     push        13296h
  0001183F: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011845: 50                 push        eax
  00011846: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  0001184D: 83 EC 14           sub         esp,14h
  00011850: 53                 push        ebx
  00011851: 56                 push        esi
  00011852: 57                 push        edi
  00011853: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  00011857: 33 FF              xor         edi,edi
  00011859: 89 7D FC           mov         dword ptr [ebp-4],edi
  0001185C: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  0001185F: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011862: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011865: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  0001186B: 75 49              jne         000118B6
  0001186D: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011870: 6A 01              push        1
  00011872: 5B                 pop         ebx
  00011873: 53                 push        ebx
  00011874: 8D 46 08           lea         eax,[esi+8]
  00011877: 50                 push        eax
  00011878: E8 ED 06 00 00     call        00011F6A
  0001187D: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011880: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011884: 74 09              je          0001188F
  00011886: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011889: 8B 78 28           mov         edi,dword ptr [eax+28h]
  0001188C: 89 7D DC           mov         dword ptr [ebp-24h],edi
  0001188F: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011893: E8 2F 00 00 00     call        000118C7
  00011898: 85 FF              test        edi,edi
  0001189A: 74 1A              je          000118B6
  0001189C: 83 3F 70           cmp         dword ptr [edi],70h
  0001189F: 72 15              jb          000118B6
  000118A1: 8B 7F 58           mov         edi,dword ptr [edi+58h]
  000118A4: 85 FF              test        edi,edi
  000118A6: 74 0E              je          000118B6
  000118A8: FF 76 50           push        dword ptr [esi+50h]
  000118AB: FF 75 0C           push        dword ptr [ebp+0Ch]
  000118AE: FF 75 08           push        dword ptr [ebp+8]
  000118B1: FF D7              call        edi
  000118B3: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  000118B6: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  000118BA: E8 12 00 00 00     call        000118D1
  000118BF: EB 11              jmp         000118D2
  000118C1: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  000118C4: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  000118C7: 8D 46 08           lea         eax,[esi+8]
  000118CA: 50                 push        eax
  000118CB: E8 B2 06 00 00     call        00011F82
  000118D0: C3                 ret
  000118D1: C3                 ret
  000118D2: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  000118D5: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000118D8: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000118DF: 5F                 pop         edi
  000118E0: 5E                 pop         esi
  000118E1: 5B                 pop         ebx
  000118E2: C9                 leave
  000118E3: C2 0C 00           ret         0Ch
  000118E6: 55                 push        ebp
  000118E7: 8B EC              mov         ebp,esp
  000118E9: 6A FF              push        0FFFFFFFFh
  000118EB: 68 B0 35 01 00     push        135B0h
  000118F0: 68 96 32 01 00     push        13296h
  000118F5: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000118FB: 50                 push        eax
  000118FC: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011903: 83 EC 14           sub         esp,14h
  00011906: 53                 push        ebx
  00011907: 56                 push        esi
  00011908: 57                 push        edi
  00011909: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  0001190D: 33 FF              xor         edi,edi
  0001190F: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011912: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  00011915: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011918: 89 75 E0           mov         dword ptr [ebp-20h],esi
  0001191B: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011921: 75 4C              jne         0001196F
  00011923: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011926: 6A 01              push        1
  00011928: 5B                 pop         ebx
  00011929: 53                 push        ebx
  0001192A: 8D 46 08           lea         eax,[esi+8]
  0001192D: 50                 push        eax
  0001192E: E8 37 06 00 00     call        00011F6A
  00011933: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011936: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  0001193A: 74 09              je          00011945
  0001193C: 8B 46 54           mov         eax,dword ptr [esi+54h]
  0001193F: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011942: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011945: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011949: E8 32 00 00 00     call        00011980
  0001194E: 85 FF              test        edi,edi
  00011950: 74 1D              je          0001196F
  00011952: 83 3F 70           cmp         dword ptr [edi],70h
  00011955: 72 18              jb          0001196F
  00011957: 8B 7F 5C           mov         edi,dword ptr [edi+5Ch]
  0001195A: 85 FF              test        edi,edi
  0001195C: 74 11              je          0001196F
  0001195E: FF 76 50           push        dword ptr [esi+50h]
  00011961: FF 75 10           push        dword ptr [ebp+10h]
  00011964: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011967: FF 75 08           push        dword ptr [ebp+8]
  0001196A: FF D7              call        edi
  0001196C: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  0001196F: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011973: E8 12 00 00 00     call        0001198A
  00011978: EB 11              jmp         0001198B
  0001197A: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  0001197D: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011980: 8D 46 08           lea         eax,[esi+8]
  00011983: 50                 push        eax
  00011984: E8 F9 05 00 00     call        00011F82
  00011989: C3                 ret
  0001198A: C3                 ret
  0001198B: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  0001198E: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011991: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011998: 5F                 pop         edi
  00011999: 5E                 pop         esi
  0001199A: 5B                 pop         ebx
  0001199B: C9                 leave
  0001199C: C2 10 00           ret         10h
  0001199F: CC                 int         3
  000119A0: 55                 push        ebp
  000119A1: 8B EC              mov         ebp,esp
  000119A3: 6A FF              push        0FFFFFFFFh
  000119A5: 68 C8 35 01 00     push        135C8h
  000119AA: 68 96 32 01 00     push        13296h
  000119AF: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000119B5: 50                 push        eax
  000119B6: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000119BD: 83 EC 14           sub         esp,14h
  000119C0: 53                 push        ebx
  000119C1: 56                 push        esi
  000119C2: 57                 push        edi
  000119C3: 33 FF              xor         edi,edi
  000119C5: 89 7D E4           mov         dword ptr [ebp-1Ch],edi
  000119C8: 89 7D FC           mov         dword ptr [ebp-4],edi
  000119CB: 8B 45 14           mov         eax,dword ptr [ebp+14h]
  000119CE: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000119D1: 89 75 E0           mov         dword ptr [ebp-20h],esi
  000119D4: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  000119DA: 75 4C              jne         00011A28
  000119DC: 89 7D DC           mov         dword ptr [ebp-24h],edi
  000119DF: 6A 01              push        1
  000119E1: 5B                 pop         ebx
  000119E2: 53                 push        ebx
  000119E3: 8D 46 08           lea         eax,[esi+8]
  000119E6: 50                 push        eax
  000119E7: E8 7E 05 00 00     call        00011F6A
  000119EC: 89 5D FC           mov         dword ptr [ebp-4],ebx
  000119EF: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  000119F3: 74 09              je          000119FE
  000119F5: 8B 46 54           mov         eax,dword ptr [esi+54h]
  000119F8: 8B 78 28           mov         edi,dword ptr [eax+28h]
  000119FB: 89 7D DC           mov         dword ptr [ebp-24h],edi
  000119FE: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011A02: E8 32 00 00 00     call        00011A39
  00011A07: 85 FF              test        edi,edi
  00011A09: 74 1D              je          00011A28
  00011A0B: 83 3F 70           cmp         dword ptr [edi],70h
  00011A0E: 72 18              jb          00011A28
  00011A10: 8B 7F 3C           mov         edi,dword ptr [edi+3Ch]
  00011A13: 85 FF              test        edi,edi
  00011A15: 74 11              je          00011A28
  00011A17: FF 76 50           push        dword ptr [esi+50h]
  00011A1A: FF 75 10           push        dword ptr [ebp+10h]
  00011A1D: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011A20: FF 75 08           push        dword ptr [ebp+8]
  00011A23: FF D7              call        edi
  00011A25: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00011A28: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011A2C: E8 12 00 00 00     call        00011A43
  00011A31: EB 11              jmp         00011A44
  00011A33: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011A36: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011A39: 8D 46 08           lea         eax,[esi+8]
  00011A3C: 50                 push        eax
  00011A3D: E8 40 05 00 00     call        00011F82
  00011A42: C3                 ret
  00011A43: C3                 ret
  00011A44: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00011A47: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011A4A: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011A51: 5F                 pop         edi
  00011A52: 5E                 pop         esi
  00011A53: 5B                 pop         ebx
  00011A54: C9                 leave
  00011A55: C2 10 00           ret         10h
  00011A58: 55                 push        ebp
  00011A59: 8B EC              mov         ebp,esp
  00011A5B: 6A FF              push        0FFFFFFFFh
  00011A5D: 68 E0 35 01 00     push        135E0h
  00011A62: 68 96 32 01 00     push        13296h
  00011A67: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011A6D: 50                 push        eax
  00011A6E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011A75: 83 EC 14           sub         esp,14h
  00011A78: 53                 push        ebx
  00011A79: 56                 push        esi
  00011A7A: 57                 push        edi
  00011A7B: 33 FF              xor         edi,edi
  00011A7D: 89 7D E4           mov         dword ptr [ebp-1Ch],edi
  00011A80: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011A83: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  00011A86: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011A89: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011A8C: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011A92: 75 49              jne         00011ADD
  00011A94: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011A97: 6A 01              push        1
  00011A99: 5B                 pop         ebx
  00011A9A: 53                 push        ebx
  00011A9B: 8D 46 08           lea         eax,[esi+8]
  00011A9E: 50                 push        eax
  00011A9F: E8 C6 04 00 00     call        00011F6A
  00011AA4: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011AA7: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011AAB: 74 09              je          00011AB6
  00011AAD: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011AB0: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011AB3: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011AB6: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011ABA: E8 2F 00 00 00     call        00011AEE
  00011ABF: 85 FF              test        edi,edi
  00011AC1: 74 1A              je          00011ADD
  00011AC3: 83 3F 70           cmp         dword ptr [edi],70h
  00011AC6: 72 15              jb          00011ADD
  00011AC8: 8B 7F 64           mov         edi,dword ptr [edi+64h]
  00011ACB: 85 FF              test        edi,edi
  00011ACD: 74 0E              je          00011ADD
  00011ACF: FF 76 50           push        dword ptr [esi+50h]
  00011AD2: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011AD5: FF 75 08           push        dword ptr [ebp+8]
  00011AD8: FF D7              call        edi
  00011ADA: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00011ADD: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011AE1: E8 12 00 00 00     call        00011AF8
  00011AE6: EB 11              jmp         00011AF9
  00011AE8: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011AEB: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011AEE: 8D 46 08           lea         eax,[esi+8]
  00011AF1: 50                 push        eax
  00011AF2: E8 8B 04 00 00     call        00011F82
  00011AF7: C3                 ret
  00011AF8: C3                 ret
  00011AF9: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00011AFC: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011AFF: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011B06: 5F                 pop         edi
  00011B07: 5E                 pop         esi
  00011B08: 5B                 pop         ebx
  00011B09: C9                 leave
  00011B0A: C2 0C 00           ret         0Ch
  00011B0D: CC                 int         3
  00011B0E: 55                 push        ebp
  00011B0F: 8B EC              mov         ebp,esp
  00011B11: 6A FF              push        0FFFFFFFFh
  00011B13: 68 F8 35 01 00     push        135F8h
  00011B18: 68 96 32 01 00     push        13296h
  00011B1D: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011B23: 50                 push        eax
  00011B24: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011B2B: 83 EC 14           sub         esp,14h
  00011B2E: 53                 push        ebx
  00011B2F: 56                 push        esi
  00011B30: 57                 push        edi
  00011B31: 33 FF              xor         edi,edi
  00011B33: 89 7D E4           mov         dword ptr [ebp-1Ch],edi
  00011B36: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011B39: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00011B3C: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011B3F: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011B42: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011B48: 75 46              jne         00011B90
  00011B4A: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011B4D: 6A 01              push        1
  00011B4F: 5B                 pop         ebx
  00011B50: 53                 push        ebx
  00011B51: 8D 46 08           lea         eax,[esi+8]
  00011B54: 50                 push        eax
  00011B55: E8 10 04 00 00     call        00011F6A
  00011B5A: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011B5D: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011B61: 74 09              je          00011B6C
  00011B63: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011B66: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011B69: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011B6C: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011B70: E8 2C 00 00 00     call        00011BA1
  00011B75: 85 FF              test        edi,edi
  00011B77: 74 17              je          00011B90
  00011B79: 83 3F 70           cmp         dword ptr [edi],70h
  00011B7C: 72 12              jb          00011B90
  00011B7E: 8B 7F 68           mov         edi,dword ptr [edi+68h]
  00011B81: 85 FF              test        edi,edi
  00011B83: 74 0B              je          00011B90
  00011B85: FF 76 50           push        dword ptr [esi+50h]
  00011B88: FF 75 08           push        dword ptr [ebp+8]
  00011B8B: FF D7              call        edi
  00011B8D: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00011B90: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011B94: E8 12 00 00 00     call        00011BAB
  00011B99: EB 11              jmp         00011BAC
  00011B9B: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011B9E: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011BA1: 8D 46 08           lea         eax,[esi+8]
  00011BA4: 50                 push        eax
  00011BA5: E8 D8 03 00 00     call        00011F82
  00011BAA: C3                 ret
  00011BAB: C3                 ret
  00011BAC: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00011BAF: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011BB2: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011BB9: 5F                 pop         edi
  00011BBA: 5E                 pop         esi
  00011BBB: 5B                 pop         ebx
  00011BBC: C9                 leave
  00011BBD: C2 08 00           ret         8
  00011BC0: 55                 push        ebp
  00011BC1: 8B EC              mov         ebp,esp
  00011BC3: 6A FF              push        0FFFFFFFFh
  00011BC5: 68 10 36 01 00     push        13610h
  00011BCA: 68 96 32 01 00     push        13296h
  00011BCF: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011BD5: 50                 push        eax
  00011BD6: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011BDD: 83 EC 14           sub         esp,14h
  00011BE0: 53                 push        ebx
  00011BE1: 56                 push        esi
  00011BE2: 57                 push        edi
  00011BE3: 33 FF              xor         edi,edi
  00011BE5: 89 7D E4           mov         dword ptr [ebp-1Ch],edi
  00011BE8: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011BEB: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00011BEE: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011BF1: 89 75 E0           mov         dword ptr [ebp-20h],esi
  00011BF4: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011BFA: 75 46              jne         00011C42
  00011BFC: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011BFF: 6A 01              push        1
  00011C01: 5B                 pop         ebx
  00011C02: 53                 push        ebx
  00011C03: 8D 46 08           lea         eax,[esi+8]
  00011C06: 50                 push        eax
  00011C07: E8 5E 03 00 00     call        00011F6A
  00011C0C: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011C0F: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011C13: 74 09              je          00011C1E
  00011C15: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011C18: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011C1B: 89 7D DC           mov         dword ptr [ebp-24h],edi
  00011C1E: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011C22: E8 2C 00 00 00     call        00011C53
  00011C27: 85 FF              test        edi,edi
  00011C29: 74 17              je          00011C42
  00011C2B: 83 3F 70           cmp         dword ptr [edi],70h
  00011C2E: 72 12              jb          00011C42
  00011C30: 8B 7F 6C           mov         edi,dword ptr [edi+6Ch]
  00011C33: 85 FF              test        edi,edi
  00011C35: 74 0B              je          00011C42
  00011C37: FF 76 50           push        dword ptr [esi+50h]
  00011C3A: FF 75 08           push        dword ptr [ebp+8]
  00011C3D: FF D7              call        edi
  00011C3F: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00011C42: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011C46: E8 12 00 00 00     call        00011C5D
  00011C4B: EB 11              jmp         00011C5E
  00011C4D: 8B 75 E0           mov         esi,dword ptr [ebp-20h]
  00011C50: 8B 7D DC           mov         edi,dword ptr [ebp-24h]
  00011C53: 8D 46 08           lea         eax,[esi+8]
  00011C56: 50                 push        eax
  00011C57: E8 26 03 00 00     call        00011F82
  00011C5C: C3                 ret
  00011C5D: C3                 ret
  00011C5E: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00011C61: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011C64: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011C6B: 5F                 pop         edi
  00011C6C: 5E                 pop         esi
  00011C6D: 5B                 pop         ebx
  00011C6E: C9                 leave
  00011C6F: C2 08 00           ret         8
  00011C72: 55                 push        ebp
  00011C73: 8B EC              mov         ebp,esp
  00011C75: 6A FF              push        0FFFFFFFFh
  00011C77: 68 28 36 01 00     push        13628h
  00011C7C: 68 96 32 01 00     push        13296h
  00011C81: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011C87: 50                 push        eax
  00011C88: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011C8F: 83 EC 1C           sub         esp,1Ch
  00011C92: 53                 push        ebx
  00011C93: 56                 push        esi
  00011C94: 57                 push        edi
  00011C95: 80 65 E4 00        and         byte ptr [ebp-1Ch],0
  00011C99: 33 FF              xor         edi,edi
  00011C9B: 89 7D FC           mov         dword ptr [ebp-4],edi
  00011C9E: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  00011CA1: 8B 70 28           mov         esi,dword ptr [eax+28h]
  00011CA4: 89 75 D8           mov         dword ptr [ebp-28h],esi
  00011CA7: 81 3E 12 BA EC FD  cmp         dword ptr [esi],0FDECBA12h
  00011CAD: 75 56              jne         00011D05
  00011CAF: 89 7D D4           mov         dword ptr [ebp-2Ch],edi
  00011CB2: 6A 01              push        1
  00011CB4: 5B                 pop         ebx
  00011CB5: 53                 push        ebx
  00011CB6: 8D 46 08           lea         eax,[esi+8]
  00011CB9: 50                 push        eax
  00011CBA: E8 AB 02 00 00     call        00011F6A
  00011CBF: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011CC2: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00011CC6: 74 09              je          00011CD1
  00011CC8: 8B 46 54           mov         eax,dword ptr [esi+54h]
  00011CCB: 8B 78 28           mov         edi,dword ptr [eax+28h]
  00011CCE: 89 7D D4           mov         dword ptr [ebp-2Ch],edi
  00011CD1: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011CD5: E8 3C 00 00 00     call        00011D16
  00011CDA: 85 FF              test        edi,edi
  00011CDC: 74 27              je          00011D05
  00011CDE: 83 3F 70           cmp         dword ptr [edi],70h
  00011CE1: 72 22              jb          00011D05
  00011CE3: 83 7F 60 00        cmp         dword ptr [edi+60h],0
  00011CE7: 74 1C              je          00011D05
  00011CE9: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  00011CEC: 8B 41 60           mov         eax,dword ptr [ecx+60h]
  00011CEF: 89 45 DC           mov         dword ptr [ebp-24h],eax
  00011CF2: 8B 56 50           mov         edx,dword ptr [esi+50h]
  00011CF5: 89 50 14           mov         dword ptr [eax+14h],edx
  00011CF8: FF 76 50           push        dword ptr [esi+50h]
  00011CFB: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011CFE: 51                 push        ecx
  00011CFF: FF 57 60           call        dword ptr [edi+60h]
  00011D02: 88 45 E4           mov         byte ptr [ebp-1Ch],al
  00011D05: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011D09: E8 12 00 00 00     call        00011D20
  00011D0E: EB 11              jmp         00011D21
  00011D10: 8B 75 D8           mov         esi,dword ptr [ebp-28h]
  00011D13: 8B 7D D4           mov         edi,dword ptr [ebp-2Ch]
  00011D16: 8D 46 08           lea         eax,[esi+8]
  00011D19: 50                 push        eax
  00011D1A: E8 63 02 00 00     call        00011F82
  00011D1F: C3                 ret
  00011D20: C3                 ret
  00011D21: 8A 45 E4           mov         al,byte ptr [ebp-1Ch]
  00011D24: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011D27: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011D2E: 5F                 pop         edi
  00011D2F: 5E                 pop         esi
  00011D30: 5B                 pop         ebx
  00011D31: C9                 leave
  00011D32: C2 0C 00           ret         0Ch
  00011D35: CC                 int         3
  00011D36: 55                 push        ebp
  00011D37: 8B EC              mov         ebp,esp
  00011D39: 6A FF              push        0FFFFFFFFh
  00011D3B: 68 40 36 01 00     push        13640h
  00011D40: 68 96 32 01 00     push        13296h
  00011D45: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011D4B: 50                 push        eax
  00011D4C: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011D53: 83 EC 10           sub         esp,10h
  00011D56: 53                 push        ebx
  00011D57: 56                 push        esi
  00011D58: 57                 push        edi
  00011D59: 6A 20              push        20h
  00011D5B: 59                 pop         ecx
  00011D5C: 33 C0              xor         eax,eax
  00011D5E: 8B 75 08           mov         esi,dword ptr [ebp+8]
  00011D61: 8B FE              mov         edi,esi
  00011D63: F3 AB              rep stos    dword ptr es:[edi]
  00011D65: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  00011D68: 89 06              mov         dword ptr [esi],eax
  00011D6A: C7 46 04 80 00 00  mov         dword ptr [esi+4],80h
            00
  00011D71: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00011D74: 89 46 40           mov         dword ptr [esi+40h],eax
  00011D77: 8D 46 08           lea         eax,[esi+8]
  00011D7A: 50                 push        eax
  00011D7B: FF 15 E4 32 01 00  call        dword ptr ds:[000132E4h]    ; ntoskrnl.exe!ExInitializeResourceLite
  00011D81: 83 4E 4C 01        or          dword ptr [esi+4Ch],1
  00011D85: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011D89: 6A 01              push        1
  00011D8B: 68 08 39 01 00     push        13908h
  00011D90: E8 D5 01 00 00     call        00011F6A
  00011D95: BA 48 39 01 00     mov         edx,13948h
  00011D9A: 89 55 E0           mov         dword ptr [ebp-20h],edx
  00011D9D: 8B 0D 4C 39 01 00  mov         ecx,dword ptr ds:[0001394Ch]
  00011DA3: 89 4D E4           mov         dword ptr [ebp-1Ch],ecx
  00011DA6: 8D 46 44           lea         eax,[esi+44h]
  00011DA9: 89 10              mov         dword ptr [eax],edx
  00011DAB: 89 4E 48           mov         dword ptr [esi+48h],ecx
  00011DAE: 89 01              mov         dword ptr [ecx],eax
  00011DB0: A3 4C 39 01 00     mov         dword ptr ds:[0001394Ch],eax
  00011DB5: 83 4E 4C 02        or          dword ptr [esi+4Ch],2
  00011DB9: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011DBD: E8 2C 00 00 00     call        00011DEE
  00011DC2: 8D 46 68           lea         eax,[esi+68h]
  00011DC5: 50                 push        eax
  00011DC6: FF 15 30 33 01 00  call        dword ptr ds:[00013330h]    ; ntoskrnl.exe!KeInitializeSpinLock
  00011DCC: 6A 00              push        0
  00011DCE: 6A 00              push        0
  00011DD0: 83 C6 6C           add         esi,6Ch
  00011DD3: 56                 push        esi
  00011DD4: FF 15 00 33 01 00  call        dword ptr ds:[00013300h]    ; ntoskrnl.exe!KeInitializeEvent
  00011DDA: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011DDD: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011DE4: 5F                 pop         edi
  00011DE5: 5E                 pop         esi
  00011DE6: 5B                 pop         ebx
  00011DE7: C9                 leave
  00011DE8: C2 0C 00           ret         0Ch
  00011DEB: 8B 75 08           mov         esi,dword ptr [ebp+8]
  00011DEE: 68 08 39 01 00     push        13908h
  00011DF3: E8 8A 01 00 00     call        00011F82
  00011DF8: C3                 ret
  00011DF9: CC                 int         3
  00011DFA: 55                 push        ebp
  00011DFB: 8B EC              mov         ebp,esp
  00011DFD: 6A FF              push        0FFFFFFFFh
  00011DFF: 68 50 36 01 00     push        13650h
  00011E04: 68 96 32 01 00     push        13296h
  00011E09: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011E0F: 50                 push        eax
  00011E10: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011E17: 83 EC 10           sub         esp,10h
  00011E1A: 53                 push        ebx
  00011E1B: 56                 push        esi
  00011E1C: 57                 push        edi
  00011E1D: 33 DB              xor         ebx,ebx
  00011E1F: 38 5D 0C           cmp         byte ptr [ebp+0Ch],bl
  00011E22: 8B 75 08           mov         esi,dword ptr [ebp+8]
  00011E25: 75 15              jne         00011E3C
  00011E27: F6 46 4C 01        test        byte ptr [esi+4Ch],1
  00011E2B: 74 0F              je          00011E3C
  00011E2D: 6A 01              push        1
  00011E2F: 8D 46 08           lea         eax,[esi+8]
  00011E32: 50                 push        eax
  00011E33: E8 32 01 00 00     call        00011F6A
  00011E38: C6 45 0C 01        mov         byte ptr [ebp+0Ch],1
  00011E3C: 89 5D FC           mov         dword ptr [ebp-4],ebx
  00011E3F: 6A 01              push        1
  00011E41: 68 08 39 01 00     push        13908h
  00011E46: E8 1F 01 00 00     call        00011F6A
  00011E4B: F6 46 4C 02        test        byte ptr [esi+4Ch],2
  00011E4F: 74 15              je          00011E66
  00011E51: 8B 46 44           mov         eax,dword ptr [esi+44h]
  00011E54: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00011E57: 8B 4E 48           mov         ecx,dword ptr [esi+48h]
  00011E5A: 89 4D E0           mov         dword ptr [ebp-20h],ecx
  00011E5D: 89 01              mov         dword ptr [ecx],eax
  00011E5F: 89 48 04           mov         dword ptr [eax+4],ecx
  00011E62: 83 66 4C FD        and         dword ptr [esi+4Ch],0FFFFFFFDh
  00011E66: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011E6A: E8 37 00 00 00     call        00011EA6
  00011E6F: 38 5D 0C           cmp         byte ptr [ebp+0Ch],bl
  00011E72: 74 09              je          00011E7D
  00011E74: 8D 46 08           lea         eax,[esi+8]
  00011E77: 50                 push        eax
  00011E78: E8 05 01 00 00     call        00011F82
  00011E7D: 89 1E              mov         dword ptr [esi],ebx
  00011E7F: 89 5E 04           mov         dword ptr [esi+4],ebx
  00011E82: 8D 46 08           lea         eax,[esi+8]
  00011E85: 50                 push        eax
  00011E86: FF 15 08 33 01 00  call        dword ptr ds:[00013308h]    ; ntoskrnl.exe!ExDeleteResourceLite
  00011E8C: 83 66 4C FE        and         dword ptr [esi+4Ch],0FFFFFFFEh
  00011E90: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011E93: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011E9A: 5F                 pop         edi
  00011E9B: 5E                 pop         esi
  00011E9C: 5B                 pop         ebx
  00011E9D: C9                 leave
  00011E9E: C2 08 00           ret         8
  00011EA1: 33 DB              xor         ebx,ebx
  00011EA3: 8B 75 08           mov         esi,dword ptr [ebp+8]
  00011EA6: 68 08 39 01 00     push        13908h
  00011EAB: E8 D2 00 00 00     call        00011F82
  00011EB0: C3                 ret
  00011EB1: CC                 int         3
  00011EB2: 55                 push        ebp
  00011EB3: 8B EC              mov         ebp,esp
  00011EB5: 6A FF              push        0FFFFFFFFh
  00011EB7: 68 60 36 01 00     push        13660h
  00011EBC: 68 96 32 01 00     push        13296h
  00011EC1: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011EC7: 50                 push        eax
  00011EC8: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011ECF: 83 EC 2C           sub         esp,2Ch
  00011ED2: 53                 push        ebx
  00011ED3: 56                 push        esi
  00011ED4: 57                 push        edi
  00011ED5: 33 F6              xor         esi,esi
  00011ED7: 89 75 E4           mov         dword ptr [ebp-1Ch],esi
  00011EDA: 89 75 FC           mov         dword ptr [ebp-4],esi
  00011EDD: FF 75 08           push        dword ptr [ebp+8]
  00011EE0: 8D 45 DC           lea         eax,[ebp-24h]
  00011EE3: 50                 push        eax
  00011EE4: FF 15 E0 32 01 00  call        dword ptr ds:[000132E0h]    ; ntoskrnl.exe!RtlInitUnicodeString
  00011EEA: C7 45 C4 18 00 00  mov         dword ptr [ebp-3Ch],18h
            00
  00011EF1: 89 75 C8           mov         dword ptr [ebp-38h],esi
  00011EF4: C7 45 D0 10 00 00  mov         dword ptr [ebp-30h],10h
            00
  00011EFB: 8D 45 DC           lea         eax,[ebp-24h]
  00011EFE: 89 45 CC           mov         dword ptr [ebp-34h],eax
  00011F01: 89 75 D4           mov         dword ptr [ebp-2Ch],esi
  00011F04: 89 75 D8           mov         dword ptr [ebp-28h],esi
  00011F07: 8D 45 C4           lea         eax,[ebp-3Ch]
  00011F0A: 50                 push        eax
  00011F0B: 68 0F 00 0F 00     push        0F000Fh
  00011F10: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011F13: FF 15 38 33 01 00  call        dword ptr ds:[00013338h]    ; ntoskrnl.exe!ZwCreateDirectoryObject
  00011F19: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00011F1C: 3B C6              cmp         eax,esi
  00011F1E: 7C 09              jl          00011F29
  00011F20: FF 75 0C           push        dword ptr [ebp+0Ch]
  00011F23: FF 15 34 33 01 00  call        dword ptr ds:[00013334h]    ; ntoskrnl.exe!ZwMakeTemporaryObject
  00011F29: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00011F2D: E8 14 00 00 00     call        00011F46
  00011F32: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00011F35: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00011F38: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00011F3F: 5F                 pop         edi
  00011F40: 5E                 pop         esi
  00011F41: 5B                 pop         ebx
  00011F42: C9                 leave
  00011F43: C2 0C 00           ret         0Ch
  00011F46: C3                 ret
  00011F47: CC                 int         3
  00011F48: C2 0C 00           ret         0Ch
  00011F4B: CC                 int         3
  00011F4C: 55                 push        ebp
  00011F4D: 8B EC              mov         ebp,esp
  00011F4F: 51                 push        ecx
  00011F50: 83 65 FC 00        and         dword ptr [ebp-4],0
  00011F54: 80 7D 0C 00        cmp         byte ptr [ebp+0Ch],0
  00011F58: 74 0C              je          00011F66
  00011F5A: 8D 45 FC           lea         eax,[ebp-4]
  00011F5D: 50                 push        eax
  00011F5E: FF 75 08           push        dword ptr [ebp+8]
  00011F61: E8 54 00 00 00     call        00011FBA
  00011F66: C9                 leave
  00011F67: C2 08 00           ret         8
  00011F6A: FF 15 14 33 01 00  call        dword ptr ds:[00013314h]    ; ntoskrnl.exe!KeEnterCriticalRegion
  00011F70: FF 74 24 08        push        dword ptr [esp+8]
  00011F74: FF 74 24 08        push        dword ptr [esp+8]
  00011F78: FF 15 10 33 01 00  call        dword ptr ds:[00013310h]    ; ntoskrnl.exe!ExAcquireResourceExclusiveLite
  00011F7E: C2 08 00           ret         8
  00011F81: CC                 int         3
  00011F82: E8 15 13 00 00     call        0001329C
  00011F87: 50                 push        eax
  00011F88: FF 74 24 08        push        dword ptr [esp+8]
  00011F8C: FF 15 3C 33 01 00  call        dword ptr ds:[0001333Ch]    ; ntoskrnl.exe!ExReleaseResourceForThreadLite
  00011F92: FF 15 04 33 01 00  call        dword ptr ds:[00013304h]    ; ntoskrnl.exe!KeLeaveCriticalRegion
  00011F98: C2 04 00           ret         4
  00011F9B: CC                 int         3
  00011F9C: 5C                 pop         esp
  00011F9D: 00 44 00 52        add         byte ptr [eax+eax+52h],al
  00011FA1: 00 49 00           add         byte ptr [ecx],cl
  00011FA4: 56                 push        esi
  00011FA5: 00 45 00           add         byte ptr [ebp],al
  00011FA8: 52                 push        edx
  00011FA9: 00 5C 00 55        add         byte ptr [eax+eax+55h],bl
  00011FAD: 00 44 00 46        add         byte ptr [eax+eax+46h],al
  00011FB1: 00 46 00           add         byte ptr [esi],al
  00011FB4: 49                 dec         ecx
  00011FB5: 00 4C 00 00        add         byte ptr [eax+eax],cl
  00011FB9: 00 55 8B           add         byte ptr [ebp-75h],dl
  00011FBC: EC                 in          al,dx
  00011FBD: 6A FF              push        0FFFFFFFFh
  00011FBF: 68 70 36 01 00     push        13670h
  00011FC4: 68 96 32 01 00     push        13296h
  00011FC9: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  00011FCF: 50                 push        eax
  00011FD0: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  00011FD7: 81 EC A0 00 00 00  sub         esp,0A0h
  00011FDD: 53                 push        ebx
  00011FDE: 56                 push        esi
  00011FDF: 57                 push        edi
  00011FE0: 33 F6              xor         esi,esi
  00011FE2: 89 75 E4           mov         dword ptr [ebp-1Ch],esi
  00011FE5: 89 75 DC           mov         dword ptr [ebp-24h],esi
  00011FE8: 89 75 D4           mov         dword ptr [ebp-2Ch],esi
  00011FEB: 80 65 E0 00        and         byte ptr [ebp-20h],0
  00011FEF: 80 65 D8 00        and         byte ptr [ebp-28h],0
  00011FF3: 89 75 FC           mov         dword ptr [ebp-4],esi
  00011FF6: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  00011FF9: 8B 47 08           mov         eax,dword ptr [edi+8]
  00011FFC: 89 85 6C FF FF FF  mov         dword ptr [ebp+FFFFFF6Ch],eax
  00012002: 0F B7 48 1C        movzx       ecx,word ptr [eax+1Ch]
  00012006: D1 E9              shr         ecx,1
  00012008: 66 89 B4 4D 70 FF  mov         word ptr [ebp+ecx*2+FFFFFF70h],si
            FF FF
  00012010: 50                 push        eax
  00012011: E8 72 02 00 00     call        00012288
  00012016: 85 C0              test        eax,eax
  00012018: 74 7B              je          00012095
  0001201A: 39 77 10           cmp         dword ptr [edi+10h],esi
  0001201D: 0F 84 89 00 00 00  je          000120AC
  00012023: 68 9C 1F 01 00     push        11F9Ch
  00012028: 8D 85 54 FF FF FF  lea         eax,[ebp+FFFFFF54h]
  0001202E: 50                 push        eax
  0001202F: FF 15 E0 32 01 00  call        dword ptr ds:[000132E0h]    ; ntoskrnl.exe!RtlInitUnicodeString
  00012035: 8B 5F 10           mov         ebx,dword ptr [edi+10h]
  00012038: 89 9D 50 FF FF FF  mov         dword ptr [ebp+FFFFFF50h],ebx
  0001203E: 85 DB              test        ebx,ebx
  00012040: 74 6A              je          000120AC
  00012042: 8B 43 08           mov         eax,dword ptr [ebx+8]
  00012045: 89 85 5C FF FF FF  mov         dword ptr [ebp+FFFFFF5Ch],eax
  0001204B: 83 C0 1C           add         eax,1Ch
  0001204E: 0F B7 08           movzx       ecx,word ptr [eax]
  00012051: D1 E9              shr         ecx,1
  00012053: 66 83 A4 4D 70 FF  and         word ptr [ebp+ecx*2+FFFFFF70h],0
            FF FF 00
  0001205C: 6A 01              push        1
  0001205E: 50                 push        eax
  0001205F: 8D 45 C0           lea         eax,[ebp-40h]
  00012062: 50                 push        eax
  00012063: FF 15 4C 33 01 00  call        dword ptr ds:[0001334Ch]    ; ntoskrnl.exe!RtlUpcaseUnicodeString
  00012069: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  0001206C: 85 C0              test        eax,eax
  0001206E: 0F 85 BB 00 00 00  jne         0001212F
  00012074: 6A 01              push        1
  00012076: 8D 45 C0           lea         eax,[ebp-40h]
  00012079: 50                 push        eax
  0001207A: 8D 85 54 FF FF FF  lea         eax,[ebp+FFFFFF54h]
  00012080: 50                 push        eax
  00012081: FF 15 48 33 01 00  call        dword ptr ds:[00013348h]    ; ntoskrnl.exe!RtlEqualUnicodeString
  00012087: 3C 01              cmp         al,1
  00012089: 8D 45 C0           lea         eax,[ebp-40h]
  0001208C: 50                 push        eax
  0001208D: 75 12              jne         000120A1
  0001208F: FF 15 F0 32 01 00  call        dword ptr ds:[000132F0h]    ; ntoskrnl.exe!RtlFreeUnicodeString
  00012095: C7 45 E4 0E 00 00  mov         dword ptr [ebp-1Ch],0C000000Eh
            C0
  0001209C: E9 8E 00 00 00     jmp         0001212F
  000120A1: FF 15 F0 32 01 00  call        dword ptr ds:[000132F0h]    ; ntoskrnl.exe!RtlFreeUnicodeString
  000120A7: 8B 5B 10           mov         ebx,dword ptr [ebx+10h]
  000120AA: EB 8C              jmp         00012038
  000120AC: 8D 45 DC           lea         eax,[ebp-24h]
  000120AF: 50                 push        eax
  000120B0: 6A 00              push        0
  000120B2: FF 77 20           push        dword ptr [edi+20h]
  000120B5: FF 77 2C           push        dword ptr [edi+2Ch]
  000120B8: 6A 00              push        0
  000120BA: 68 80 00 00 00     push        80h
  000120BF: FF 35 40 39 01 00  push        dword ptr ds:[00013940h]
  000120C5: FF 15 DC 32 01 00  call        dword ptr ds:[000132DCh]    ; ntoskrnl.exe!IoCreateDevice
  000120CB: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000120CE: 85 C0              test        eax,eax
  000120D0: 7C 5D              jl          0001212F
  000120D2: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  000120D5: 80 60 1C 7F        and         byte ptr [eax+1Ch],7Fh
  000120D9: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  000120DC: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000120DF: 89 75 D4           mov         dword ptr [ebp-2Ch],esi
  000120E2: 68 12 BA EC FD     push        0FDECBA12h
  000120E7: 50                 push        eax
  000120E8: 56                 push        esi
  000120E9: E8 48 FC FF FF     call        00011D36
  000120EE: C6 45 E0 01        mov         byte ptr [ebp-20h],1
  000120F2: 6A 01              push        1
  000120F4: 8D 46 08           lea         eax,[esi+8]
  000120F7: 50                 push        eax
  000120F8: E8 6D FE FF FF     call        00011F6A
  000120FD: C6 45 D8 01        mov         byte ptr [ebp-28h],1
  00012101: 57                 push        edi
  00012102: FF 75 DC           push        dword ptr [ebp-24h]
  00012105: FF 15 44 33 01 00  call        dword ptr ds:[00013344h]    ; ntoskrnl.exe!IoAttachDeviceByPointer
  0001210B: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  0001210E: 8B 45 DC           mov         eax,dword ptr [ebp-24h]
  00012111: 8B 4F 1C           mov         ecx,dword ptr [edi+1Ch]
  00012114: 83 E1 14           and         ecx,14h
  00012117: 09 48 1C           or          dword ptr [eax+1Ch],ecx
  0001211A: 89 7E 50           mov         dword ptr [esi+50h],edi
  0001211D: 8B 47 08           mov         eax,dword ptr [edi+8]
  00012120: 89 46 54           mov         dword ptr [esi+54h],eax
  00012123: 83 4E 4C 04        or          dword ptr [esi+4Ch],4
  00012127: 8B 46 4C           mov         eax,dword ptr [esi+4Ch]
  0001212A: 0C 08              or          al,8
  0001212C: 89 46 4C           mov         dword ptr [esi+4Ch],eax
  0001212F: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00012133: E8 1A 00 00 00     call        00012152
  00012138: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  0001213B: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  0001213E: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00012145: 5F                 pop         edi
  00012146: 5E                 pop         esi
  00012147: 5B                 pop         ebx
  00012148: C9                 leave
  00012149: C2 08 00           ret         8
  0001214C: 8B 7D 08           mov         edi,dword ptr [ebp+8]
  0001214F: 8B 75 D4           mov         esi,dword ptr [ebp-2Ch]
  00012152: 80 7D D8 00        cmp         byte ptr [ebp-28h],0
  00012156: 74 09              je          00012161
  00012158: 8D 46 08           lea         eax,[esi+8]
  0001215B: 50                 push        eax
  0001215C: E8 21 FE FF FF     call        00011F82
  00012161: 83 7D E4 00        cmp         dword ptr [ebp-1Ch],0
  00012165: 7D 17              jge         0001217E
  00012167: 83 7D DC 00        cmp         dword ptr [ebp-24h],0
  0001216B: 74 11              je          0001217E
  0001216D: 80 7D E0 00        cmp         byte ptr [ebp-20h],0
  00012171: 74 13              je          00012186
  00012173: 56                 push        esi
  00012174: 57                 push        edi
  00012175: FF 75 DC           push        dword ptr [ebp-24h]
  00012178: E8 0B 00 00 00     call        00012188
  0001217D: C3                 ret
  0001217E: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00012181: 8B 4D DC           mov         ecx,dword ptr [ebp-24h]
  00012184: 89 08              mov         dword ptr [eax],ecx
  00012186: C3                 ret
  00012187: CC                 int         3
  00012188: 55                 push        ebp
  00012189: 8B EC              mov         ebp,esp
  0001218B: 6A FF              push        0FFFFFFFFh
  0001218D: 68 80 36 01 00     push        13680h
  00012192: 68 96 32 01 00     push        13296h
  00012197: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  0001219D: 50                 push        eax
  0001219E: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000121A5: 83 EC 14           sub         esp,14h
  000121A8: 53                 push        ebx
  000121A9: 56                 push        esi
  000121AA: 57                 push        edi
  000121AB: 89 65 E8           mov         dword ptr [ebp-18h],esp
  000121AE: 80 65 E0 00        and         byte ptr [ebp-20h],0
  000121B2: 83 65 FC 00        and         dword ptr [ebp-4],0
  000121B6: C7 45 FC 01 00 00  mov         dword ptr [ebp-4],1
            00
  000121BD: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  000121C0: 8D 46 08           lea         eax,[esi+8]
  000121C3: 6A 01              push        1
  000121C5: 50                 push        eax
  000121C6: E8 9F FD FF FF     call        00011F6A
  000121CB: C6 45 E0 01        mov         byte ptr [ebp-20h],1
  000121CF: 8D 7E 68           lea         edi,[esi+68h]
  000121D2: 8B CF              mov         ecx,edi
  000121D4: FF 15 C0 32 01 00  call        dword ptr ds:[000132C0h]    ; HAL.dll!KfAcquireSpinLock
  000121DA: 88 45 DC           mov         byte ptr [ebp-24h],al
  000121DD: 8B 5E 64           mov         ebx,dword ptr [esi+64h]
  000121E0: 0B 5E 60           or          ebx,dword ptr [esi+60h]
  000121E3: F7 DB              neg         ebx
  000121E5: 1B DB              sbb         ebx,ebx
  000121E7: 43                 inc         ebx
  000121E8: 88 5D E4           mov         byte ptr [ebp-1Ch],bl
  000121EB: 8A D0              mov         dl,al
  000121ED: 8B CF              mov         ecx,edi
  000121EF: FF 15 C4 32 01 00  call        dword ptr ds:[000132C4h]    ; HAL.dll!KfReleaseSpinLock
  000121F5: 84 DB              test        bl,bl
  000121F7: 75 1E              jne         00012217
  000121F9: 8D 46 08           lea         eax,[esi+8]
  000121FC: 50                 push        eax
  000121FD: E8 80 FD FF FF     call        00011F82
  00012202: 20 5D E0           and         byte ptr [ebp-20h],bl
  00012205: 33 C0              xor         eax,eax
  00012207: 50                 push        eax
  00012208: 50                 push        eax
  00012209: 50                 push        eax
  0001220A: 50                 push        eax
  0001220B: 8D 46 6C           lea         eax,[esi+6Ch]
  0001220E: 50                 push        eax
  0001220F: FF 15 F4 32 01 00  call        dword ptr ds:[000132F4h]    ; ntoskrnl.exe!KeWaitForSingleObject
  00012215: EB A9              jmp         000121C0
  00012217: 8D 5E 4C           lea         ebx,[esi+4Ch]
  0001221A: F6 03 04           test        byte ptr [ebx],4
  0001221D: 74 12              je          00012231
  0001221F: FF 76 50           push        dword ptr [esi+50h]
  00012222: FF 15 50 33 01 00  call        dword ptr ds:[00013350h]    ; ntoskrnl.exe!IoDetachDevice
  00012228: 83 23 FB           and         dword ptr [ebx],0FFFFFFFBh
  0001222B: 8B 03              mov         eax,dword ptr [ebx]
  0001222D: 24 F7              and         al,0F7h
  0001222F: 89 03              mov         dword ptr [ebx],eax
  00012231: 6A 01              push        1
  00012233: 56                 push        esi
  00012234: E8 C1 FB FF FF     call        00011DFA
  00012239: 80 65 E0 00        and         byte ptr [ebp-20h],0
  0001223D: FF 75 08           push        dword ptr [ebp+8]
  00012240: FF 15 0C 33 01 00  call        dword ptr ds:[0001330Ch]    ; ntoskrnl.exe!IoDeleteDevice
  00012246: 83 65 FC 00        and         dword ptr [ebp-4],0
  0001224A: EB 0E              jmp         0001225A
  0001224C: 6A 01              push        1
  0001224E: 58                 pop         eax
  0001224F: C3                 ret
  00012250: 8B 65 E8           mov         esp,dword ptr [ebp-18h]
  00012253: 83 65 FC 00        and         dword ptr [ebp-4],0
  00012257: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  0001225A: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  0001225E: E8 14 00 00 00     call        00012277
  00012263: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00012266: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  0001226D: 5F                 pop         edi
  0001226E: 5E                 pop         esi
  0001226F: 5B                 pop         ebx
  00012270: C9                 leave
  00012271: C2 0C 00           ret         0Ch
  00012274: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  00012277: 80 7D E0 00        cmp         byte ptr [ebp-20h],0
  0001227B: 74 09              je          00012286
  0001227D: 83 C6 08           add         esi,8
  00012280: 56                 push        esi
  00012281: E8 FC FC FF FF     call        00011F82
  00012286: C3                 ret
  00012287: CC                 int         3
  00012288: 56                 push        esi
  00012289: 8B 35 D0 39 01 00  mov         esi,dword ptr ds:[000139D0h]
  0001228F: 85 F6              test        esi,esi
  00012291: 57                 push        edi
  00012292: 74 1F              je          000122B3
  00012294: 8B 44 24 0C        mov         eax,dword ptr [esp+0Ch]
  00012298: 8D 78 1C           lea         edi,[eax+1Ch]
  0001229B: 8D 46 08           lea         eax,[esi+8]
  0001229E: 6A 01              push        1
  000122A0: 50                 push        eax
  000122A1: 57                 push        edi
  000122A2: FF 15 48 33 01 00  call        dword ptr ds:[00013348h]    ; ntoskrnl.exe!RtlEqualUnicodeString
  000122A8: 3C 01              cmp         al,1
  000122AA: 74 0E              je          000122BA
  000122AC: 8B 76 04           mov         esi,dword ptr [esi+4]
  000122AF: 85 F6              test        esi,esi
  000122B1: 75 E8              jne         0001229B
  000122B3: 33 C0              xor         eax,eax
  000122B5: 5F                 pop         edi
  000122B6: 5E                 pop         esi
  000122B7: C2 04 00           ret         4
  000122BA: 6A 01              push        1
  000122BC: 58                 pop         eax
  000122BD: EB F6              jmp         000122B5
  000122BF: CC                 int         3
  000122C0: 55                 push        ebp
  000122C1: 8B EC              mov         ebp,esp
  000122C3: 6A FF              push        0FFFFFFFFh
  000122C5: 68 98 36 01 00     push        13698h
  000122CA: 68 96 32 01 00     push        13296h
  000122CF: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000122D5: 50                 push        eax
  000122D6: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000122DD: 83 EC 44           sub         esp,44h
  000122E0: 53                 push        ebx
  000122E1: 56                 push        esi
  000122E2: 57                 push        edi
  000122E3: 33 C0              xor         eax,eax
  000122E5: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000122E8: 89 45 D0           mov         dword ptr [ebp-30h],eax
  000122EB: 20 45 D4           and         byte ptr [ebp-2Ch],al
  000122EE: 20 45 DC           and         byte ptr [ebp-24h],al
  000122F1: 89 45 D8           mov         dword ptr [ebp-28h],eax
  000122F4: 89 45 FC           mov         dword ptr [ebp-4],eax
  000122F7: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  000122FA: 8B 77 60           mov         esi,dword ptr [edi+60h]
  000122FD: 89 75 CC           mov         dword ptr [ebp-34h],esi
  00012300: 8B 45 08           mov         eax,dword ptr [ebp+8]
  00012303: 8B 58 28           mov         ebx,dword ptr [eax+28h]
  00012306: 89 5D D0           mov         dword ptr [ebp-30h],ebx
  00012309: 8D 43 08           lea         eax,[ebx+8]
  0001230C: 6A 01              push        1
  0001230E: 50                 push        eax
  0001230F: E8 56 FC FF FF     call        00011F6A
  00012314: C6 45 D4 01        mov         byte ptr [ebp-2Ch],1
  00012318: 81 3B 12 BA EC FD  cmp         dword ptr [ebx],0FDECBA12h
  0001231E: 0F 85 AF 00 00 00  jne         000123D3
  00012324: F6 43 4C 04        test        byte ptr [ebx+4Ch],4
  00012328: 0F 84 A5 00 00 00  je          000123D3
  0001232E: 80 7F 23 01        cmp         byte ptr [edi+23h],1
  00012332: 0F 84 9B 00 00 00  je          000123D3
  00012338: 8B 7F 60           mov         edi,dword ptr [edi+60h]
  0001233B: 83 EF 24           sub         edi,24h
  0001233E: 89 7D E0           mov         dword ptr [ebp-20h],edi
  00012341: 6A 09              push        9
  00012343: 59                 pop         ecx
  00012344: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  00012346: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  00012349: 8B 47 60           mov         eax,dword ptr [edi+60h]
  0001234C: 83 E8 24           sub         eax,24h
  0001234F: 89 45 C4           mov         dword ptr [ebp-3Ch],eax
  00012352: C7 40 1C 2E 24 01  mov         dword ptr [eax+1Ch],1242Eh
            00
  00012359: 89 58 20           mov         dword ptr [eax+20h],ebx
  0001235C: 83 C0 03           add         eax,3
  0001235F: 80 20 00           and         byte ptr [eax],0
  00012362: C6 00 40           mov         byte ptr [eax],40h
  00012365: C6 00 C0           mov         byte ptr [eax],0C0h
  00012368: C6 00 E0           mov         byte ptr [eax],0E0h
  0001236B: 8B 43 50           mov         eax,dword ptr [ebx+50h]
  0001236E: 89 45 C8           mov         dword ptr [ebp-38h],eax
  00012371: 8D 73 68           lea         esi,[ebx+68h]
  00012374: 8B CE              mov         ecx,esi
  00012376: FF 15 C0 32 01 00  call        dword ptr ds:[000132C0h]    ; HAL.dll!KfAcquireSpinLock
  0001237C: 88 45 C0           mov         byte ptr [ebp-40h],al
  0001237F: C7 45 BC 01 00 00  mov         dword ptr [ebp-44h],1
            00
  00012386: 2B D2              sub         edx,edx
  00012388: 8B 45 BC           mov         eax,dword ptr [ebp-44h]
  0001238B: 89 55 B8           mov         dword ptr [ebp-48h],edx
  0001238E: 89 45 B4           mov         dword ptr [ebp-4Ch],eax
  00012391: 8B 4B 60           mov         ecx,dword ptr [ebx+60h]
  00012394: 03 C8              add         ecx,eax
  00012396: 8B 43 64           mov         eax,dword ptr [ebx+64h]
  00012399: 13 C2              adc         eax,edx
  0001239B: 89 4D AC           mov         dword ptr [ebp-54h],ecx
  0001239E: 89 45 B0           mov         dword ptr [ebp-50h],eax
  000123A1: 8A 55 C0           mov         dl,byte ptr [ebp-40h]
  000123A4: 8B CE              mov         ecx,esi
  000123A6: FF 15 C4 32 01 00  call        dword ptr ds:[000132C4h]    ; HAL.dll!KfReleaseSpinLock
  000123AC: 8D 43 6C           lea         eax,[ebx+6Ch]
  000123AF: 50                 push        eax
  000123B0: FF 15 58 33 01 00  call        dword ptr ds:[00013358h]    ; ntoskrnl.exe!KeClearEvent
  000123B6: 8D 43 08           lea         eax,[ebx+8]
  000123B9: 50                 push        eax
  000123BA: E8 C3 FB FF FF     call        00011F82
  000123BF: 80 65 D4 00        and         byte ptr [ebp-2Ch],0
  000123C3: 8B D7              mov         edx,edi
  000123C5: 8B 4D C8           mov         ecx,dword ptr [ebp-38h]
  000123C8: FF 15 F8 32 01 00  call        dword ptr ds:[000132F8h]    ; ntoskrnl.exe!IofCallDriver
  000123CE: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000123D1: EB 0B              jmp         000123DE
  000123D3: C6 45 DC 01        mov         byte ptr [ebp-24h],1
  000123D7: C7 45 E4 10 00 00  mov         dword ptr [ebp-1Ch],0C0000010h
            C0
  000123DE: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  000123E2: E8 1A 00 00 00     call        00012401
  000123E7: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  000123EA: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  000123ED: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  000123F4: 5F                 pop         edi
  000123F5: 5E                 pop         esi
  000123F6: 5B                 pop         ebx
  000123F7: C9                 leave
  000123F8: C2 08 00           ret         8
  000123FB: 8B 5D D0           mov         ebx,dword ptr [ebp-30h]
  000123FE: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  00012401: 80 7D D4 00        cmp         byte ptr [ebp-2Ch],0
  00012405: 74 09              je          00012410
  00012407: 83 C3 08           add         ebx,8
  0001240A: 53                 push        ebx
  0001240B: E8 72 FB FF FF     call        00011F82
  00012410: 80 7D DC 00        cmp         byte ptr [ebp-24h],0
  00012414: 74 16              je          0001242C
  00012416: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00012419: 89 47 18           mov         dword ptr [edi+18h],eax
  0001241C: 8B 45 D8           mov         eax,dword ptr [ebp-28h]
  0001241F: 89 47 1C           mov         dword ptr [edi+1Ch],eax
  00012422: 32 D2              xor         dl,dl
  00012424: 8B CF              mov         ecx,edi
  00012426: FF 15 54 33 01 00  call        dword ptr ds:[00013354h]    ; ntoskrnl.exe!IofCompleteRequest
  0001242C: C3                 ret
  0001242D: CC                 int         3
  0001242E: 55                 push        ebp
  0001242F: 8B EC              mov         ebp,esp
  00012431: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00012434: 80 78 21 00        cmp         byte ptr [eax+21h],0
  00012438: 74 07              je          00012441
  0001243A: 8B 40 60           mov         eax,dword ptr [eax+60h]
  0001243D: 80 48 03 01        or          byte ptr [eax+3],1
  00012441: 56                 push        esi
  00012442: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  00012445: 8B 46 40           mov         eax,dword ptr [esi+40h]
  00012448: 3B 45 08           cmp         eax,dword ptr [ebp+8]
  0001244B: 75 55              jne         000124A2
  0001244D: 53                 push        ebx
  0001244E: 8B 1D C0 32 01 00  mov         ebx,dword ptr ds:[000132C0h]    ; HAL.dll!KfAcquireSpinLock
  00012454: 57                 push        edi
  00012455: 8D 7E 68           lea         edi,[esi+68h]
  00012458: 8B CF              mov         ecx,edi
  0001245A: FF D3              call        ebx
  0001245C: 8A C8              mov         cl,al
  0001245E: C7 45 0C 01 00 00  mov         dword ptr [ebp+0Ch],1
            00
  00012465: 2B D2              sub         edx,edx
  00012467: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  0001246A: 8A D1              mov         dl,cl
  0001246C: 8B CF              mov         ecx,edi
  0001246E: 8B 3D C4 32 01 00  mov         edi,dword ptr ds:[000132C4h]    ; HAL.dll!KfReleaseSpinLock
  00012474: FF D7              call        edi
  00012476: 8D 4E 68           lea         ecx,[esi+68h]
  00012479: FF D3              call        ebx
  0001247B: 8B 5E 64           mov         ebx,dword ptr [esi+64h]
  0001247E: 8A D0              mov         dl,al
  00012480: 0B 5E 60           or          ebx,dword ptr [esi+60h]
  00012483: 8D 4E 68           lea         ecx,[esi+68h]
  00012486: F7 DB              neg         ebx
  00012488: 1A DB              sbb         bl,bl
  0001248A: FE C3              inc         bl
  0001248C: FF D7              call        edi
  0001248E: 5F                 pop         edi
  0001248F: 84 DB              test        bl,bl
  00012491: 5B                 pop         ebx
  00012492: 74 0E              je          000124A2
  00012494: 6A 00              push        0
  00012496: 83 C6 6C           add         esi,6Ch
  00012499: 6A 00              push        0
  0001249B: 56                 push        esi
  0001249C: FF 15 5C 33 01 00  call        dword ptr ds:[0001335Ch]    ; ntoskrnl.exe!KeSetEvent
  000124A2: 33 C0              xor         eax,eax
  000124A4: 5E                 pop         esi
  000124A5: 5D                 pop         ebp
  000124A6: C2 0C 00           ret         0Ch
  000124A9: CC                 int         3
  000124AA: 55                 push        ebp
  000124AB: 8B EC              mov         ebp,esp
  000124AD: 6A FF              push        0FFFFFFFFh
  000124AF: 68 A8 36 01 00     push        136A8h
  000124B4: 68 96 32 01 00     push        13296h
  000124B9: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000124BF: 50                 push        eax
  000124C0: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000124C7: 83 EC 28           sub         esp,28h
  000124CA: 53                 push        ebx
  000124CB: 56                 push        esi
  000124CC: 57                 push        edi
  000124CD: 33 C9              xor         ecx,ecx
  000124CF: 89 4D E4           mov         dword ptr [ebp-1Ch],ecx
  000124D2: 89 4D D0           mov         dword ptr [ebp-30h],ecx
  000124D5: 20 4D D4           and         byte ptr [ebp-2Ch],cl
  000124D8: 20 4D DC           and         byte ptr [ebp-24h],cl
  000124DB: 6A 01              push        1
  000124DD: 58                 pop         eax
  000124DE: 89 45 D8           mov         dword ptr [ebp-28h],eax
  000124E1: 89 4D FC           mov         dword ptr [ebp-4],ecx
  000124E4: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  000124E7: 8B 4F 60           mov         ecx,dword ptr [edi+60h]
  000124EA: 89 4D CC           mov         dword ptr [ebp-34h],ecx
  000124ED: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  000124F0: 8B 71 28           mov         esi,dword ptr [ecx+28h]
  000124F3: 89 75 D0           mov         dword ptr [ebp-30h],esi
  000124F6: 8D 5E 08           lea         ebx,[esi+8]
  000124F9: 50                 push        eax
  000124FA: 53                 push        ebx
  000124FB: E8 6A FA FF FF     call        00011F6A
  00012500: C6 45 D4 01        mov         byte ptr [ebp-2Ch],1
  00012504: 8B 06              mov         eax,dword ptr [esi]
  00012506: 3D 12 BA EC FD     cmp         eax,0FDECBA12h
  0001250B: 75 1E              jne         0001252B
  0001250D: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  00012511: 74 18              je          0001252B
  00012513: 53                 push        ebx
  00012514: E8 69 FA FF FF     call        00011F82
  00012519: 80 65 D4 00        and         byte ptr [ebp-2Ch],0
  0001251D: 57                 push        edi
  0001251E: FF 75 08           push        dword ptr [ebp+8]
  00012521: E8 9A FD FF FF     call        000122C0
  00012526: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00012529: EB 12              jmp         0001253D
  0001252B: 3D 11 BA EC FD     cmp         eax,0FDECBA11h
  00012530: C6 45 DC 01        mov         byte ptr [ebp-24h],1
  00012534: 74 07              je          0001253D
  00012536: C7 45 E4 10 00 00  mov         dword ptr [ebp-1Ch],0C0000010h
            C0
  0001253D: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  00012541: E8 1A 00 00 00     call        00012560
  00012546: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00012549: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  0001254C: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00012553: 5F                 pop         edi
  00012554: 5E                 pop         esi
  00012555: 5B                 pop         ebx
  00012556: C9                 leave
  00012557: C2 08 00           ret         8
  0001255A: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  0001255D: 8B 75 D0           mov         esi,dword ptr [ebp-30h]
  00012560: 80 7D D4 00        cmp         byte ptr [ebp-2Ch],0
  00012564: 74 09              je          0001256F
  00012566: 83 C6 08           add         esi,8
  00012569: 56                 push        esi
  0001256A: E8 13 FA FF FF     call        00011F82
  0001256F: 80 7D DC 00        cmp         byte ptr [ebp-24h],0
  00012573: 74 16              je          0001258B
  00012575: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00012578: 89 47 18           mov         dword ptr [edi+18h],eax
  0001257B: 8B 45 D8           mov         eax,dword ptr [ebp-28h]
  0001257E: 89 47 1C           mov         dword ptr [edi+1Ch],eax
  00012581: 32 D2              xor         dl,dl
  00012583: 8B CF              mov         ecx,edi
  00012585: FF 15 54 33 01 00  call        dword ptr ds:[00013354h]    ; ntoskrnl.exe!IofCompleteRequest
  0001258B: C3                 ret
  0001258C: 55                 push        ebp
  0001258D: 8B EC              mov         ebp,esp
  0001258F: 6A FF              push        0FFFFFFFFh
  00012591: 68 B8 36 01 00     push        136B8h
  00012596: 68 96 32 01 00     push        13296h
  0001259B: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000125A1: 50                 push        eax
  000125A2: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000125A9: 83 EC 60           sub         esp,60h
  000125AC: 53                 push        ebx
  000125AD: 56                 push        esi
  000125AE: 57                 push        edi
  000125AF: 33 C0              xor         eax,eax
  000125B1: 89 45 E0           mov         dword ptr [ebp-20h],eax
  000125B4: 89 45 B4           mov         dword ptr [ebp-4Ch],eax
  000125B7: 20 45 C4           and         byte ptr [ebp-3Ch],al
  000125BA: 20 45 D8           and         byte ptr [ebp-28h],al
  000125BD: 89 45 CC           mov         dword ptr [ebp-34h],eax
  000125C0: 89 45 C8           mov         dword ptr [ebp-38h],eax
  000125C3: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000125C6: 89 45 FC           mov         dword ptr [ebp-4],eax
  000125C9: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  000125CC: 8B 40 60           mov         eax,dword ptr [eax+60h]
  000125CF: 89 45 B0           mov         dword ptr [ebp-50h],eax
  000125D2: 8B 75 08           mov         esi,dword ptr [ebp+8]
  000125D5: 8B 5E 28           mov         ebx,dword ptr [esi+28h]
  000125D8: 89 5D B4           mov         dword ptr [ebp-4Ch],ebx
  000125DB: 8D 7B 08           lea         edi,[ebx+8]
  000125DE: 6A 01              push        1
  000125E0: 57                 push        edi
  000125E1: E8 84 F9 FF FF     call        00011F6A
  000125E6: C6 45 C4 01        mov         byte ptr [ebp-3Ch],1
  000125EA: 8B 03              mov         eax,dword ptr [ebx]
  000125EC: 3D 12 BA EC FD     cmp         eax,0FDECBA12h
  000125F1: 0F 85 38 02 00 00  jne         0001282F
  000125F7: F6 43 4C 04        test        byte ptr [ebx+4Ch],4
  000125FB: 0F 84 2E 02 00 00  je          0001282F
  00012601: 8B 45 B0           mov         eax,dword ptr [ebp-50h]
  00012604: 80 78 01 01        cmp         byte ptr [eax+1],1
  00012608: 74 15              je          0001261F
  0001260A: 57                 push        edi
  0001260B: E8 72 F9 FF FF     call        00011F82
  00012610: 80 65 C4 00        and         byte ptr [ebp-3Ch],0
  00012614: FF 75 0C           push        dword ptr [ebp+0Ch]
  00012617: 56                 push        esi
  00012618: E8 A3 FC FF FF     call        000122C0
  0001261D: EB 70              jmp         0001268F
  0001261F: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  00012622: 80 7F 23 01        cmp         byte ptr [edi+23h],1
  00012626: 0F 84 03 02 00 00  je          0001282F
  0001262C: 8B 45 B0           mov         eax,dword ptr [ebp-50h]
  0001262F: 8B 40 04           mov         eax,dword ptr [eax+4]
  00012632: 8B 70 0C           mov         esi,dword ptr [eax+0Ch]
  00012635: 89 75 B8           mov         dword ptr [ebp-48h],esi
  00012638: 56                 push        esi
  00012639: E8 50 05 00 00     call        00012B8E
  0001263E: 89 45 C0           mov         dword ptr [ebp-40h],eax
  00012641: 85 C0              test        eax,eax
  00012643: 75 46              jne         0001268B
  00012645: 8D 45 BC           lea         eax,[ebp-44h]
  00012648: 50                 push        eax
  00012649: 56                 push        esi
  0001264A: E8 81 03 00 00     call        000129D0
  0001264F: 89 45 C0           mov         dword ptr [ebp-40h],eax
  00012652: 85 C0              test        eax,eax
  00012654: 0F 85 B8 00 00 00  jne         00012712
  0001265A: 66 8B 45 BC        mov         ax,word ptr [ebp-44h]
  0001265E: 66 3D 11 00        cmp         ax,11h
  00012662: 74 16              je          0001267A
  00012664: 66 3D 13 00        cmp         ax,13h
  00012668: 74 10              je          0001267A
  0001266A: 66 3D 14 00        cmp         ax,14h
  0001266E: 74 0A              je          0001267A
  00012670: 66 3D 10 00        cmp         ax,10h
  00012674: 0F 85 98 00 00 00  jne         00012712
  0001267A: 8D 45 E4           lea         eax,[ebp-1Ch]
  0001267D: 50                 push        eax
  0001267E: 56                 push        esi
  0001267F: E8 26 04 00 00     call        00012AAA
  00012684: 89 45 C0           mov         dword ptr [ebp-40h],eax
  00012687: 85 C0              test        eax,eax
  00012689: 74 0C              je          00012697
  0001268B: C6 45 D8 01        mov         byte ptr [ebp-28h],1
  0001268F: 89 45 E0           mov         dword ptr [ebp-20h],eax
  00012692: E9 A3 01 00 00     jmp         0001283A
  00012697: 66 83 7D E4 00     cmp         word ptr [ebp-1Ch],0
  0001269C: 74 64              je          00012702
  0001269E: 68 44 64 6B 20     push        206B6444h
  000126A3: 68 00 08 00 00     push        800h
  000126A8: 6A 00              push        0
  000126AA: FF 15 1C 33 01 00  call        dword ptr ds:[0001331Ch]    ; ntoskrnl.exe!ExAllocatePoolWithTag
  000126B0: 89 45 C8           mov         dword ptr [ebp-38h],eax
  000126B3: 85 C0              test        eax,eax
  000126B5: 0F 84 71 FF FF FF  je          0001262C
  000126BB: 50                 push        eax
  000126BC: 56                 push        esi
  000126BD: E8 94 05 00 00     call        00012C56
  000126C2: 89 45 C0           mov         dword ptr [ebp-40h],eax
  000126C5: 83 F8 01           cmp         eax,1
  000126C8: 75 48              jne         00012712
  000126CA: 8D 45 D4           lea         eax,[ebp-2Ch]
  000126CD: 50                 push        eax
  000126CE: FF 75 C8           push        dword ptr [ebp-38h]
  000126D1: 56                 push        esi
  000126D2: E8 CD 07 00 00     call        00012EA4
  000126D7: 89 45 C0           mov         dword ptr [ebp-40h],eax
  000126DA: 85 C0              test        eax,eax
  000126DC: 75 34              jne         00012712
  000126DE: 83 7D D4 03        cmp         dword ptr [ebp-2Ch],3
  000126E2: 74 15              je          000126F9
  000126E4: 83 7D D4 04        cmp         dword ptr [ebp-2Ch],4
  000126E8: 75 28              jne         00012712
  000126EA: FF 73 54           push        dword ptr [ebx+54h]
  000126ED: E8 A2 08 00 00     call        00012F94
  000126F2: 89 45 C0           mov         dword ptr [ebp-40h],eax
  000126F5: 85 C0              test        eax,eax
  000126F7: 75 19              jne         00012712
  000126F9: FF 75 C8           push        dword ptr [ebp-38h]
  000126FC: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  00012702: C6 45 D8 01        mov         byte ptr [ebp-28h],1
  00012706: C7 45 E0 4F 01 00  mov         dword ptr [ebp-20h],0C000014Fh
            C0
  0001270D: E9 28 01 00 00     jmp         0001283A
  00012712: 83 7D C8 00        cmp         dword ptr [ebp-38h],0
  00012716: 74 09              je          00012721
  00012718: FF 75 C8           push        dword ptr [ebp-38h]
  0001271B: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  00012721: 8B 7F 60           mov         edi,dword ptr [edi+60h]
  00012724: 83 EF 24           sub         edi,24h
  00012727: 89 7D DC           mov         dword ptr [ebp-24h],edi
  0001272A: 6A 09              push        9
  0001272C: 59                 pop         ecx
  0001272D: 8B 75 B0           mov         esi,dword ptr [ebp-50h]
  00012730: F3 A5              rep movs    dword ptr es:[edi],dword ptr [esi]
  00012732: 68 44 64 6B 20     push        206B6444h
  00012737: 6A 28              push        28h
  00012739: 5E                 pop         esi
  0001273A: 56                 push        esi
  0001273B: 6A 00              push        0
  0001273D: FF 15 1C 33 01 00  call        dword ptr ds:[0001331Ch]    ; ntoskrnl.exe!ExAllocatePoolWithTag
  00012743: 8B D0              mov         edx,eax
  00012745: 89 55 D0           mov         dword ptr [ebp-30h],edx
  00012748: 85 D2              test        edx,edx
  0001274A: 75 10              jne         0001275C
  0001274C: C6 45 D8 01        mov         byte ptr [ebp-28h],1
  00012750: C7 45 E0 9A 00 00  mov         dword ptr [ebp-20h],0C000009Ah
            C0
  00012757: E9 DE 00 00 00     jmp         0001283A
  0001275C: 6A 0A              push        0Ah
  0001275E: 59                 pop         ecx
  0001275F: 33 C0              xor         eax,eax
  00012761: 8B FA              mov         edi,edx
  00012763: F3 AB              rep stos    dword ptr es:[edi]
  00012765: C7 02 13 BA EC FD  mov         dword ptr [edx],0FDECBA13h
  0001276B: 89 72 04           mov         dword ptr [edx+4],esi
  0001276E: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  00012771: 89 72 0C           mov         dword ptr [edx+0Ch],esi
  00012774: 8B 45 B0           mov         eax,dword ptr [ebp-50h]
  00012777: 8B 40 04           mov         eax,dword ptr [eax+4]
  0001277A: 8B 40 0C           mov         eax,dword ptr [eax+0Ch]
  0001277D: 89 42 08           mov         dword ptr [edx+8],eax
  00012780: 89 5A 14           mov         dword ptr [edx+14h],ebx
  00012783: C7 42 20 32 29 01  mov         dword ptr [edx+20h],12932h
            00
  0001278A: 89 52 24           mov         dword ptr [edx+24h],edx
  0001278D: 83 62 18 00        and         dword ptr [edx+18h],0
  00012791: 8B 46 60           mov         eax,dword ptr [esi+60h]
  00012794: 83 E8 24           sub         eax,24h
  00012797: 89 45 A8           mov         dword ptr [ebp-58h],eax
  0001279A: C7 40 1C 88 28 01  mov         dword ptr [eax+1Ch],12888h
            00
  000127A1: 89 50 20           mov         dword ptr [eax+20h],edx
  000127A4: 83 C0 03           add         eax,3
  000127A7: 80 20 00           and         byte ptr [eax],0
  000127AA: C6 00 40           mov         byte ptr [eax],40h
  000127AD: C6 00 C0           mov         byte ptr [eax],0C0h
  000127B0: C6 00 E0           mov         byte ptr [eax],0E0h
  000127B3: 8B 43 50           mov         eax,dword ptr [ebx+50h]
  000127B6: 89 45 AC           mov         dword ptr [ebp-54h],eax
  000127B9: 8D 7B 68           lea         edi,[ebx+68h]
  000127BC: 8B CF              mov         ecx,edi
  000127BE: FF 15 C0 32 01 00  call        dword ptr ds:[000132C0h]    ; HAL.dll!KfAcquireSpinLock
  000127C4: 88 45 A4           mov         byte ptr [ebp-5Ch],al
  000127C7: C7 45 A0 01 00 00  mov         dword ptr [ebp-60h],1
            00
  000127CE: 2B D2              sub         edx,edx
  000127D0: 8B 45 A0           mov         eax,dword ptr [ebp-60h]
  000127D3: 89 55 9C           mov         dword ptr [ebp-64h],edx
  000127D6: 89 45 98           mov         dword ptr [ebp-68h],eax
  000127D9: 8B 4B 60           mov         ecx,dword ptr [ebx+60h]
  000127DC: 03 C8              add         ecx,eax
  000127DE: 8B 43 64           mov         eax,dword ptr [ebx+64h]
  000127E1: 13 C2              adc         eax,edx
  000127E3: 89 4D 90           mov         dword ptr [ebp-70h],ecx
  000127E6: 89 45 94           mov         dword ptr [ebp-6Ch],eax
  000127E9: 8A 55 A4           mov         dl,byte ptr [ebp-5Ch]
  000127EC: 8B CF              mov         ecx,edi
  000127EE: FF 15 C4 32 01 00  call        dword ptr ds:[000132C4h]    ; HAL.dll!KfReleaseSpinLock
  000127F4: 8D 43 6C           lea         eax,[ebx+6Ch]
  000127F7: 50                 push        eax
  000127F8: FF 15 58 33 01 00  call        dword ptr ds:[00013358h]    ; ntoskrnl.exe!KeClearEvent
  000127FE: 80 7D C4 00        cmp         byte ptr [ebp-3Ch],0
  00012802: 74 0D              je          00012811
  00012804: 8D 43 08           lea         eax,[ebx+8]
  00012807: 50                 push        eax
  00012808: E8 75 F7 FF FF     call        00011F82
  0001280D: 80 65 C4 00        and         byte ptr [ebp-3Ch],0
  00012811: 8B 46 60           mov         eax,dword ptr [esi+60h]
  00012814: 80 48 03 01        or          byte ptr [eax+3],1
  00012818: 8B D6              mov         edx,esi
  0001281A: 8B 4D AC           mov         ecx,dword ptr [ebp-54h]
  0001281D: FF 15 F8 32 01 00  call        dword ptr ds:[000132F8h]    ; ntoskrnl.exe!IofCallDriver
  00012823: 89 45 E0           mov         dword ptr [ebp-20h],eax
  00012826: C7 45 E0 03 01 00  mov         dword ptr [ebp-20h],103h
            00
  0001282D: EB 0B              jmp         0001283A
  0001282F: C6 45 D8 01        mov         byte ptr [ebp-28h],1
  00012833: C7 45 E0 10 00 00  mov         dword ptr [ebp-20h],0C0000010h
            C0
  0001283A: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  0001283E: E8 17 00 00 00     call        0001285A
  00012843: 8B 45 E0           mov         eax,dword ptr [ebp-20h]
  00012846: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00012849: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  00012850: 5F                 pop         edi
  00012851: 5E                 pop         esi
  00012852: 5B                 pop         ebx
  00012853: C9                 leave
  00012854: C2 08 00           ret         8
  00012857: 8B 5D B4           mov         ebx,dword ptr [ebp-4Ch]
  0001285A: 80 7D C4 00        cmp         byte ptr [ebp-3Ch],0
  0001285E: 74 09              je          00012869
  00012860: 83 C3 08           add         ebx,8
  00012863: 53                 push        ebx
  00012864: E8 19 F7 FF FF     call        00011F82
  00012869: 80 7D D8 00        cmp         byte ptr [ebp-28h],0
  0001286D: 74 17              je          00012886
  0001286F: 8B 4D 0C           mov         ecx,dword ptr [ebp+0Ch]
  00012872: 8B 45 E0           mov         eax,dword ptr [ebp-20h]
  00012875: 89 41 18           mov         dword ptr [ecx+18h],eax
  00012878: 8B 45 CC           mov         eax,dword ptr [ebp-34h]
  0001287B: 89 41 1C           mov         dword ptr [ecx+1Ch],eax
  0001287E: 32 D2              xor         dl,dl
  00012880: FF 15 54 33 01 00  call        dword ptr ds:[00013354h]    ; ntoskrnl.exe!IofCompleteRequest
  00012886: C3                 ret
  00012887: CC                 int         3
  00012888: 55                 push        ebp
  00012889: 8B EC              mov         ebp,esp
  0001288B: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  0001288E: 8B 55 10           mov         edx,dword ptr [ebp+10h]
  00012891: 56                 push        esi
  00012892: 80 78 21 00        cmp         byte ptr [eax+21h],0
  00012896: 8B 72 14           mov         esi,dword ptr [edx+14h]
  00012899: 74 07              je          000128A2
  0001289B: 8B 48 60           mov         ecx,dword ptr [eax+60h]
  0001289E: 80 49 03 01        or          byte ptr [ecx+3],1
  000128A2: 8B 4A 08           mov         ecx,dword ptr [edx+8]
  000128A5: 8B 49 24           mov         ecx,dword ptr [ecx+24h]
  000128A8: 89 4A 10           mov         dword ptr [edx+10h],ecx
  000128AB: 8B 4E 40           mov         ecx,dword ptr [esi+40h]
  000128AE: 3B 4D 08           cmp         ecx,dword ptr [ebp+8]
  000128B1: 75 77              jne         0001292A
  000128B3: 83 78 18 00        cmp         dword ptr [eax+18h],0
  000128B7: 7C 13              jl          000128CC
  000128B9: 83 C2 18           add         edx,18h
  000128BC: 6A 00              push        0
  000128BE: 52                 push        edx
  000128BF: FF 15 60 33 01 00  call        dword ptr ds:[00013360h]    ; ntoskrnl.exe!ExQueueWorkItem
  000128C5: B8 16 00 00 C0     mov         eax,0C0000016h
  000128CA: EB 60              jmp         0001292C
  000128CC: 53                 push        ebx
  000128CD: 8B 1D C0 32 01 00  mov         ebx,dword ptr ds:[000132C0h]    ; HAL.dll!KfAcquireSpinLock
  000128D3: 57                 push        edi
  000128D4: 8D 7E 68           lea         edi,[esi+68h]
  000128D7: 8B CF              mov         ecx,edi
  000128D9: FF D3              call        ebx
  000128DB: 8A C8              mov         cl,al
  000128DD: C7 45 0C 01 00 00  mov         dword ptr [ebp+0Ch],1
            00
  000128E4: 2B D2              sub         edx,edx
  000128E6: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  000128E9: 8A D1              mov         dl,cl
  000128EB: 8B CF              mov         ecx,edi
  000128ED: 8B 3D C4 32 01 00  mov         edi,dword ptr ds:[000132C4h]    ; HAL.dll!KfReleaseSpinLock
  000128F3: FF D7              call        edi
  000128F5: 8D 4E 68           lea         ecx,[esi+68h]
  000128F8: FF D3              call        ebx
  000128FA: 8B 5E 64           mov         ebx,dword ptr [esi+64h]
  000128FD: 8A D0              mov         dl,al
  000128FF: 0B 5E 60           or          ebx,dword ptr [esi+60h]
  00012902: 8D 4E 68           lea         ecx,[esi+68h]
  00012905: F7 DB              neg         ebx
  00012907: 1A DB              sbb         bl,bl
  00012909: FE C3              inc         bl
  0001290B: FF D7              call        edi
  0001290D: 5F                 pop         edi
  0001290E: 84 DB              test        bl,bl
  00012910: 5B                 pop         ebx
  00012911: 74 0E              je          00012921
  00012913: 6A 00              push        0
  00012915: 83 C6 6C           add         esi,6Ch
  00012918: 6A 00              push        0
  0001291A: 56                 push        esi
  0001291B: FF 15 5C 33 01 00  call        dword ptr ds:[0001335Ch]    ; ntoskrnl.exe!KeSetEvent
  00012921: FF 75 10           push        dword ptr [ebp+10h]
  00012924: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  0001292A: 33 C0              xor         eax,eax
  0001292C: 5E                 pop         esi
  0001292D: 5D                 pop         ebp
  0001292E: C2 0C 00           ret         0Ch
  00012931: CC                 int         3
  00012932: 55                 push        ebp
  00012933: 8B EC              mov         ebp,esp
  00012935: 51                 push        ecx
  00012936: 51                 push        ecx
  00012937: 8B 45 08           mov         eax,dword ptr [ebp+8]
  0001293A: 83 65 FC 00        and         dword ptr [ebp-4],0
  0001293E: 56                 push        esi
  0001293F: 8B 48 10           mov         ecx,dword ptr [eax+10h]
  00012942: 8B 70 14           mov         esi,dword ptr [eax+14h]
  00012945: 8D 45 FC           lea         eax,[ebp-4]
  00012948: 8B 49 08           mov         ecx,dword ptr [ecx+8]
  0001294B: 50                 push        eax
  0001294C: 51                 push        ecx
  0001294D: E8 68 F6 FF FF     call        00011FBA
  00012952: 85 C0              test        eax,eax
  00012954: 7C 0A              jl          00012960
  00012956: 8B 45 FC           mov         eax,dword ptr [ebp-4]
  00012959: 8B 40 28           mov         eax,dword ptr [eax+28h]
  0001295C: 83 60 4C F7        and         dword ptr [eax+4Ch],0FFFFFFF7h
  00012960: 53                 push        ebx
  00012961: 8B 1D C0 32 01 00  mov         ebx,dword ptr ds:[000132C0h]    ; HAL.dll!KfAcquireSpinLock
  00012967: 57                 push        edi
  00012968: 8D 7E 68           lea         edi,[esi+68h]
  0001296B: 8B CF              mov         ecx,edi
  0001296D: FF D3              call        ebx
  0001296F: 8A C8              mov         cl,al
  00012971: C7 45 F8 01 00 00  mov         dword ptr [ebp-8],1
            00
  00012978: 2B D2              sub         edx,edx
  0001297A: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  0001297D: 8A D1              mov         dl,cl
  0001297F: 8B CF              mov         ecx,edi
  00012981: 8B 3D C4 32 01 00  mov         edi,dword ptr ds:[000132C4h]    ; HAL.dll!KfReleaseSpinLock
  00012987: FF D7              call        edi
  00012989: 8D 4E 68           lea         ecx,[esi+68h]
  0001298C: FF D3              call        ebx
  0001298E: 8B 5E 64           mov         ebx,dword ptr [esi+64h]
  00012991: 8A D0              mov         dl,al
  00012993: 0B 5E 60           or          ebx,dword ptr [esi+60h]
  00012996: 8D 4E 68           lea         ecx,[esi+68h]
  00012999: F7 DB              neg         ebx
  0001299B: 1A DB              sbb         bl,bl
  0001299D: FE C3              inc         bl
  0001299F: FF D7              call        edi
  000129A1: 5F                 pop         edi
  000129A2: 84 DB              test        bl,bl
  000129A4: 5B                 pop         ebx
  000129A5: 74 0E              je          000129B5
  000129A7: 6A 00              push        0
  000129A9: 83 C6 6C           add         esi,6Ch
  000129AC: 6A 00              push        0
  000129AE: 56                 push        esi
  000129AF: FF 15 5C 33 01 00  call        dword ptr ds:[0001335Ch]    ; ntoskrnl.exe!KeSetEvent
  000129B5: 8B 75 08           mov         esi,dword ptr [ebp+8]
  000129B8: 32 D2              xor         dl,dl
  000129BA: 8B 4E 0C           mov         ecx,dword ptr [esi+0Ch]
  000129BD: FF 15 54 33 01 00  call        dword ptr ds:[00013354h]    ; ntoskrnl.exe!IofCompleteRequest
  000129C3: 56                 push        esi
  000129C4: FF 15 18 33 01 00  call        dword ptr ds:[00013318h]    ; ntoskrnl.exe!ExFreePool
  000129CA: 5E                 pop         esi
  000129CB: C9                 leave
  000129CC: C2 04 00           ret         4
  000129CF: CC                 int         3
  000129D0: 55                 push        ebp
  000129D1: 8B EC              mov         ebp,esp
  000129D3: 83 EC 74           sub         esp,74h
  000129D6: 53                 push        ebx
  000129D7: 57                 push        edi
  000129D8: 6A 14              push        14h
  000129DA: 33 C0              xor         eax,eax
  000129DC: 59                 pop         ecx
  000129DD: 8D 7D 8C           lea         edi,[ebp-74h]
  000129E0: F3 AB              rep stos    dword ptr es:[edi]
  000129E2: 8D 7D EC           lea         edi,[ebp-14h]
  000129E5: 33 DB              xor         ebx,ebx
  000129E7: AB                 stos        dword ptr es:[edi]
  000129E8: AB                 stos        dword ptr es:[edi]
  000129E9: AB                 stos        dword ptr es:[edi]
  000129EA: 8D 45 EC           lea         eax,[ebp-14h]
  000129ED: 53                 push        ebx
  000129EE: 89 45 A0           mov         dword ptr [ebp-60h],eax
  000129F1: 8D 45 DC           lea         eax,[ebp-24h]
  000129F4: 53                 push        ebx
  000129F5: 50                 push        eax
  000129F6: 66 C7 45 8C 2C 00  mov         word ptr [ebp-74h],2Ch
  000129FC: 88 5D 8F           mov         byte ptr [ebp-71h],bl
  000129FF: C6 45 90 01        mov         byte ptr [ebp-70h],1
  00012A03: 88 5D 91           mov         byte ptr [ebp-6Fh],bl
  00012A06: C6 45 92 0A        mov         byte ptr [ebp-6Eh],0Ah
  00012A0A: C6 45 93 18        mov         byte ptr [ebp-6Dh],18h
  00012A0E: C6 45 94 01        mov         byte ptr [ebp-6Ch],1
  00012A12: C7 45 98 0C 00 00  mov         dword ptr [ebp-68h],0Ch
            00
  00012A19: C7 45 9C 02 00 00  mov         dword ptr [ebp-64h],2
            00
  00012A20: C7 45 A4 30 00 00  mov         dword ptr [ebp-5Ch],30h
            00
  00012A27: C6 45 A8 46        mov         byte ptr [ebp-58h],46h
  00012A2B: C6 45 A9 02        mov         byte ptr [ebp-57h],2
  00012A2F: C6 45 B0 0C        mov         byte ptr [ebp-50h],0Ch
  00012A33: FF 15 00 33 01 00  call        dword ptr ds:[00013300h]    ; ntoskrnl.exe!KeInitializeEvent
  00012A39: 8D 45 F8           lea         eax,[ebp-8]
  00012A3C: 50                 push        eax
  00012A3D: 8D 45 DC           lea         eax,[ebp-24h]
  00012A40: 50                 push        eax
  00012A41: 53                 push        ebx
  00012A42: 8D 45 8C           lea         eax,[ebp-74h]
  00012A45: 6A 50              push        50h
  00012A47: 50                 push        eax
  00012A48: 8D 45 8C           lea         eax,[ebp-74h]
  00012A4B: 6A 2C              push        2Ch
  00012A4D: 50                 push        eax
  00012A4E: FF 75 08           push        dword ptr [ebp+8]
  00012A51: 68 14 D0 04 00     push        4D014h
  00012A56: FF 15 FC 32 01 00  call        dword ptr ds:[000132FCh]    ; ntoskrnl.exe!IoBuildDeviceIoControlRequest
  00012A5C: 3B C3              cmp         eax,ebx
  00012A5E: 75 07              jne         00012A67
  00012A60: B8 9A 00 00 C0     mov         eax,0C000009Ah
  00012A65: EB 3D              jmp         00012AA4
  00012A67: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  00012A6A: 8B D0              mov         edx,eax
  00012A6C: FF 15 F8 32 01 00  call        dword ptr ds:[000132F8h]    ; ntoskrnl.exe!IofCallDriver
  00012A72: 3D 03 01 00 00     cmp         eax,103h
  00012A77: 75 12              jne         00012A8B
  00012A79: 53                 push        ebx
  00012A7A: 53                 push        ebx
  00012A7B: 53                 push        ebx
  00012A7C: 8D 45 DC           lea         eax,[ebp-24h]
  00012A7F: 6A 05              push        5
  00012A81: 50                 push        eax
  00012A82: FF 15 F4 32 01 00  call        dword ptr ds:[000132F4h]    ; ntoskrnl.exe!KeWaitForSingleObject
  00012A88: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  00012A8B: 3B C3              cmp         eax,ebx
  00012A8D: 75 15              jne         00012AA4
  00012A8F: 66 0F B6 4D F2     movzx       cx,byte ptr [ebp-0Eh]
  00012A94: 66 0F B6 55 F3     movzx       dx,byte ptr [ebp-0Dh]
  00012A99: C1 E1 08           shl         ecx,8
  00012A9C: 03 CA              add         ecx,edx
  00012A9E: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  00012AA1: 66 89 0A           mov         word ptr [edx],cx
  00012AA4: 5F                 pop         edi
  00012AA5: 5B                 pop         ebx
  00012AA6: C9                 leave
  00012AA7: C2 08 00           ret         8
  00012AAA: 55                 push        ebp
  00012AAB: 8B EC              mov         ebp,esp
  00012AAD: 81 EC 8C 00 00 00  sub         esp,8Ch
  00012AB3: 53                 push        ebx
  00012AB4: 57                 push        edi
  00012AB5: 6A 14              push        14h
  00012AB7: 33 C0              xor         eax,eax
  00012AB9: 59                 pop         ecx
  00012ABA: 8D 7D A8           lea         edi,[ebp-58h]
  00012ABD: F3 AB              rep stos    dword ptr es:[edi]
  00012ABF: 6A 08              push        8
  00012AC1: 8D BD 74 FF FF FF  lea         edi,[ebp+FFFFFF74h]
  00012AC7: 59                 pop         ecx
  00012AC8: 33 DB              xor         ebx,ebx
  00012ACA: F3 AB              rep stos    dword ptr es:[edi]
  00012ACC: 66 AB              stos        word ptr es:[edi]
  00012ACE: 8D 85 74 FF FF FF  lea         eax,[ebp+FFFFFF74h]
  00012AD4: 53                 push        ebx
  00012AD5: 89 45 BC           mov         dword ptr [ebp-44h],eax
  00012AD8: 8D 45 98           lea         eax,[ebp-68h]
  00012ADB: 53                 push        ebx
  00012ADC: 50                 push        eax
  00012ADD: 66 C7 45 A8 2C 00  mov         word ptr [ebp-58h],2Ch
  00012AE3: 88 5D AB           mov         byte ptr [ebp-55h],bl
  00012AE6: 88 5D AC           mov         byte ptr [ebp-54h],bl
  00012AE9: 88 5D AD           mov         byte ptr [ebp-53h],bl
  00012AEC: C6 45 AE 0C        mov         byte ptr [ebp-52h],0Ch
  00012AF0: C6 45 AF 18        mov         byte ptr [ebp-51h],18h
  00012AF4: C6 45 B0 01        mov         byte ptr [ebp-50h],1
  00012AF8: C7 45 B4 22 00 00  mov         dword ptr [ebp-4Ch],22h
            00
  00012AFF: C7 45 B8 84 03 00  mov         dword ptr [ebp-48h],384h
            00
  00012B06: C7 45 C0 30 00 00  mov         dword ptr [ebp-40h],30h
            00
  00012B0D: C6 45 C4 51        mov         byte ptr [ebp-3Ch],51h
  00012B11: 88 5D CB           mov         byte ptr [ebp-35h],bl
  00012B14: C6 45 CC 22        mov         byte ptr [ebp-34h],22h
  00012B18: FF 15 00 33 01 00  call        dword ptr ds:[00013300h]    ; ntoskrnl.exe!KeInitializeEvent
  00012B1E: 8D 45 F8           lea         eax,[ebp-8]
  00012B21: 50                 push        eax
  00012B22: 8D 45 98           lea         eax,[ebp-68h]
  00012B25: 50                 push        eax
  00012B26: 53                 push        ebx
  00012B27: 8D 45 A8           lea         eax,[ebp-58h]
  00012B2A: 6A 50              push        50h
  00012B2C: 50                 push        eax
  00012B2D: 8D 45 A8           lea         eax,[ebp-58h]
  00012B30: 6A 2C              push        2Ch
  00012B32: 50                 push        eax
  00012B33: FF 75 08           push        dword ptr [ebp+8]
  00012B36: 68 14 D0 04 00     push        4D014h
  00012B3B: FF 15 FC 32 01 00  call        dword ptr ds:[000132FCh]    ; ntoskrnl.exe!IoBuildDeviceIoControlRequest
  00012B41: 3B C3              cmp         eax,ebx
  00012B43: 75 07              jne         00012B4C
  00012B45: B8 9A 00 00 C0     mov         eax,0C000009Ah
  00012B4A: EB 3B              jmp         00012B87
  00012B4C: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  00012B4F: 8B D0              mov         edx,eax
  00012B51: FF 15 F8 32 01 00  call        dword ptr ds:[000132F8h]    ; ntoskrnl.exe!IofCallDriver
  00012B57: 3D 03 01 00 00     cmp         eax,103h
  00012B5C: 75 12              jne         00012B70
  00012B5E: 53                 push        ebx
  00012B5F: 53                 push        ebx
  00012B60: 53                 push        ebx
  00012B61: 8D 45 98           lea         eax,[ebp-68h]
  00012B64: 6A 05              push        5
  00012B66: 50                 push        eax
  00012B67: FF 15 F4 32 01 00  call        dword ptr ds:[000132F4h]    ; ntoskrnl.exe!KeWaitForSingleObject
  00012B6D: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  00012B70: 3B C3              cmp         eax,ebx
  00012B72: 75 13              jne         00012B87
  00012B74: 8A 8D 76 FF FF FF  mov         cl,byte ptr [ebp+FFFFFF76h]
  00012B7A: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  00012B7D: 80 E1 03           and         cl,3
  00012B80: 66 0F B6 C9        movzx       cx,cl
  00012B84: 66 89 0A           mov         word ptr [edx],cx
  00012B87: 5F                 pop         edi
  00012B88: 5B                 pop         ebx
  00012B89: C9                 leave
  00012B8A: C2 08 00           ret         8
  00012B8D: CC                 int         3
  00012B8E: 55                 push        ebp
  00012B8F: 8B EC              mov         ebp,esp
  00012B91: 83 EC 30           sub         esp,30h
  00012B94: 53                 push        ebx
  00012B95: 56                 push        esi
  00012B96: 8B 75 08           mov         esi,dword ptr [ebp+8]
  00012B99: 33 C0              xor         eax,eax
  00012B9B: 57                 push        edi
  00012B9C: 83 7E 2C 02        cmp         dword ptr [esi+2Ch],2
  00012BA0: 0F 95 C0           setne       al
  00012BA3: 48                 dec         eax
  00012BA4: 33 DB              xor         ebx,ebx
  00012BA6: 25 4C 40 FB FF     and         eax,0FFFB404Ch
  00012BAB: 53                 push        ebx
  00012BAC: 05 00 00 07 00     add         eax,70000h
  00012BB1: 53                 push        ebx
  00012BB2: 8B F8              mov         edi,eax
  00012BB4: 8D 45 E8           lea         eax,[ebp-18h]
  00012BB7: 50                 push        eax
  00012BB8: FF 15 00 33 01 00  call        dword ptr ds:[00013300h]    ; ntoskrnl.exe!KeInitializeEvent
  00012BBE: 8D 45 F8           lea         eax,[ebp-8]
  00012BC1: 50                 push        eax
  00012BC2: 8D 45 E8           lea         eax,[ebp-18h]
  00012BC5: 50                 push        eax
  00012BC6: 53                 push        ebx
  00012BC7: 8D 45 D0           lea         eax,[ebp-30h]
  00012BCA: 6A 18              push        18h
  00012BCC: 50                 push        eax
  00012BCD: 53                 push        ebx
  00012BCE: 53                 push        ebx
  00012BCF: 56                 push        esi
  00012BD0: 57                 push        edi
  00012BD1: FF 15 FC 32 01 00  call        dword ptr ds:[000132FCh]    ; ntoskrnl.exe!IoBuildDeviceIoControlRequest
  00012BD7: 8B F8              mov         edi,eax
  00012BD9: 3B FB              cmp         edi,ebx
  00012BDB: 75 07              jne         00012BE4
  00012BDD: B8 9A 00 00 C0     mov         eax,0C000009Ah
  00012BE2: EB 2D              jmp         00012C11
  00012BE4: 38 5F 23           cmp         byte ptr [edi+23h],bl
  00012BE7: 75 05              jne         00012BEE
  00012BE9: E8 B4 06 00 00     call        000132A2
  00012BEE: 8B D7              mov         edx,edi
  00012BF0: 8B CE              mov         ecx,esi
  00012BF2: FF 15 F8 32 01 00  call        dword ptr ds:[000132F8h]    ; ntoskrnl.exe!IofCallDriver
  00012BF8: 3D 03 01 00 00     cmp         eax,103h
  00012BFD: 75 12              jne         00012C11
  00012BFF: 53                 push        ebx
  00012C00: 53                 push        ebx
  00012C01: 53                 push        ebx
  00012C02: 8D 45 E8           lea         eax,[ebp-18h]
  00012C05: 6A 05              push        5
  00012C07: 50                 push        eax
  00012C08: FF 15 F4 32 01 00  call        dword ptr ds:[000132F4h]    ; ntoskrnl.exe!KeWaitForSingleObject
  00012C0E: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  00012C11: 5F                 pop         edi
  00012C12: 5E                 pop         esi
  00012C13: 5B                 pop         ebx
  00012C14: C9                 leave
  00012C15: C2 04 00           ret         4
  00012C18: 42                 inc         edx
  00012C19: 45                 inc         ebp
  00012C1A: 41                 inc         ecx
  00012C1B: 30 31              xor         byte ptr [ecx],dh
  00012C1D: 00 00              add         byte ptr [eax],al
  00012C1F: 00 43 44           add         byte ptr [ebx+44h],al
  00012C22: 30 30              xor         byte ptr [eax],dh
  00012C24: 31 00              xor         dword ptr [eax],eax
  00012C26: 00 00              add         byte ptr [eax],al
  00012C28: 42                 inc         edx
  00012C29: 45                 inc         ebp
  00012C2A: 41                 inc         ecx
  00012C2B: 30 31              xor         byte ptr [ecx],dh
  00012C2D: 00 00              add         byte ptr [eax],al
  00012C2F: 00 54 45 41        add         byte ptr [ebp+eax*2+41h],dl
  00012C33: 30 31              xor         byte ptr [ecx],dh
  00012C35: 00 00              add         byte ptr [eax],al
  00012C37: 00 42 4F           add         byte ptr [edx+4Fh],al
  00012C3A: 4F                 dec         edi
  00012C3B: 54                 push        esp
  00012C3C: 32 00              xor         al,byte ptr [eax]
  00012C3E: 00 00              add         byte ptr [eax],al
  00012C40: 43                 inc         ebx
  00012C41: 44                 inc         esp
  00012C42: 57                 push        edi
  00012C43: 30 32              xor         byte ptr [edx],dh
  00012C45: 00 00              add         byte ptr [eax],al
  00012C47: 00 4E 53           add         byte ptr [esi+53h],cl
  00012C4A: 52                 push        edx
  00012C4B: 30 32              xor         byte ptr [edx],dh
  00012C4D: 00 00              add         byte ptr [eax],al
  00012C4F: 00 4E 53           add         byte ptr [esi+53h],cl
  00012C52: 52                 push        edx
  00012C53: 30 33              xor         byte ptr [ebx],dh
  00012C55: 00 55 8B           add         byte ptr [ebp-75h],dl
  00012C58: EC                 in          al,dx
  00012C59: 83 EC 14           sub         esp,14h
  00012C5C: 53                 push        ebx
  00012C5D: 56                 push        esi
  00012C5E: 57                 push        edi
  00012C5F: 6A 10              push        10h
  00012C61: 59                 pop         ecx
  00012C62: 33 C0              xor         eax,eax
  00012C64: FF 75 0C           push        dword ptr [ebp+0Ch]
  00012C67: 89 4D FC           mov         dword ptr [ebp-4],ecx
  00012C6A: 89 45 F0           mov         dword ptr [ebp-10h],eax
  00012C6D: 89 45 EC           mov         dword ptr [ebp-14h],eax
  00012C70: 6A 01              push        1
  00012C72: 89 45 F4           mov         dword ptr [ebp-0Ch],eax
  00012C75: 5B                 pop         ebx
  00012C76: 89 45 F8           mov         dword ptr [ebp-8],eax
  00012C79: 53                 push        ebx
  00012C7A: 51                 push        ecx
  00012C7B: FF 75 08           push        dword ptr [ebp+8]
  00012C7E: E8 09 01 00 00     call        00012D8C
  00012C83: 85 C0              test        eax,eax
  00012C85: 0F 85 F8 00 00 00  jne         00012D83
  00012C8B: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00012C8E: 6A 05              push        5
  00012C90: 40                 inc         eax
  00012C91: 59                 pop         ecx
  00012C92: BF 18 2C 01 00     mov         edi,12C18h
  00012C97: 8B F0              mov         esi,eax
  00012C99: 33 D2              xor         edx,edx
  00012C9B: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012C9D: 74 20              je          00012CBF
  00012C9F: 6A 05              push        5
  00012CA1: 8B F0              mov         esi,eax
  00012CA3: 59                 pop         ecx
  00012CA4: BF 20 2C 01 00     mov         edi,12C20h
  00012CA9: 33 C0              xor         eax,eax
  00012CAB: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012CAD: 0F 85 D0 00 00 00  jne         00012D83
  00012CB3: FF 75 0C           push        dword ptr [ebp+0Ch]
  00012CB6: FF 45 FC           inc         dword ptr [ebp-4]
  00012CB9: 53                 push        ebx
  00012CBA: FF 75 FC           push        dword ptr [ebp-4]
  00012CBD: EB BC              jmp         00012C7B
  00012CBF: FF 75 0C           push        dword ptr [ebp+0Ch]
  00012CC2: FF 45 FC           inc         dword ptr [ebp-4]
  00012CC5: 53                 push        ebx
  00012CC6: FF 75 FC           push        dword ptr [ebp-4]
  00012CC9: FF 75 08           push        dword ptr [ebp+8]
  00012CCC: E8 BB 00 00 00     call        00012D8C
  00012CD1: 85 C0              test        eax,eax
  00012CD3: 0F 85 AA 00 00 00  jne         00012D83
  00012CD9: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00012CDC: 6A 05              push        5
  00012CDE: 40                 inc         eax
  00012CDF: 59                 pop         ecx
  00012CE0: BF 28 2C 01 00     mov         edi,12C28h
  00012CE5: 8B F0              mov         esi,eax
  00012CE7: 33 D2              xor         edx,edx
  00012CE9: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012CEB: 75 19              jne         00012D06
  00012CED: 39 5D F0           cmp         dword ptr [ebp-10h],ebx
  00012CF0: 0F 84 8D 00 00 00  je          00012D83
  00012CF6: 39 5D EC           cmp         dword ptr [ebp-14h],ebx
  00012CF9: 0F 84 84 00 00 00  je          00012D83
  00012CFF: 39 5D F4           cmp         dword ptr [ebp-0Ch],ebx
  00012D02: 74 7F              je          00012D83
  00012D04: EB B9              jmp         00012CBF
  00012D06: 6A 05              push        5
  00012D08: BF 30 2C 01 00     mov         edi,12C30h
  00012D0D: 59                 pop         ecx
  00012D0E: 8B F0              mov         esi,eax
  00012D10: 33 D2              xor         edx,edx
  00012D12: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012D14: 74 63              je          00012D79
  00012D16: 6A 05              push        5
  00012D18: BF 38 2C 01 00     mov         edi,12C38h
  00012D1D: 59                 pop         ecx
  00012D1E: 8B F0              mov         esi,eax
  00012D20: 33 D2              xor         edx,edx
  00012D22: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012D24: 75 05              jne         00012D2B
  00012D26: 89 5D F0           mov         dword ptr [ebp-10h],ebx
  00012D29: EB 94              jmp         00012CBF
  00012D2B: 6A 05              push        5
  00012D2D: BF 40 2C 01 00     mov         edi,12C40h
  00012D32: 59                 pop         ecx
  00012D33: 8B F0              mov         esi,eax
  00012D35: 33 D2              xor         edx,edx
  00012D37: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012D39: 75 08              jne         00012D43
  00012D3B: 89 5D EC           mov         dword ptr [ebp-14h],ebx
  00012D3E: E9 7C FF FF FF     jmp         00012CBF
  00012D43: 6A 05              push        5
  00012D45: BF 48 2C 01 00     mov         edi,12C48h
  00012D4A: 59                 pop         ecx
  00012D4B: 8B F0              mov         esi,eax
  00012D4D: 33 D2              xor         edx,edx
  00012D4F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012D51: 74 1E              je          00012D71
  00012D53: 6A 05              push        5
  00012D55: 8B F0              mov         esi,eax
  00012D57: 59                 pop         ecx
  00012D58: BF 50 2C 01 00     mov         edi,12C50h
  00012D5D: 33 C0              xor         eax,eax
  00012D5F: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012D61: 74 0E              je          00012D71
  00012D63: FF 45 F8           inc         dword ptr [ebp-8]
  00012D66: 83 7D F8 0A        cmp         dword ptr [ebp-8],0Ah
  00012D6A: 7F 17              jg          00012D83
  00012D6C: E9 4E FF FF FF     jmp         00012CBF
  00012D71: 89 5D F4           mov         dword ptr [ebp-0Ch],ebx
  00012D74: E9 46 FF FF FF     jmp         00012CBF
  00012D79: 33 C0              xor         eax,eax
  00012D7B: 39 5D F4           cmp         dword ptr [ebp-0Ch],ebx
  00012D7E: 0F 94 C0           sete        al
  00012D81: EB 02              jmp         00012D85
  00012D83: 33 C0              xor         eax,eax
  00012D85: 5F                 pop         edi
  00012D86: 5E                 pop         esi
  00012D87: 5B                 pop         ebx
  00012D88: C9                 leave
  00012D89: C2 08 00           ret         8
  00012D8C: 55                 push        ebp
  00012D8D: 8B EC              mov         ebp,esp
  00012D8F: 83 EC 68           sub         esp,68h
  00012D92: 8B 55 0C           mov         edx,dword ptr [ebp+0Ch]
  00012D95: 53                 push        ebx
  00012D96: 8B CA              mov         ecx,edx
  00012D98: 56                 push        esi
  00012D99: 0F AF 4D 10        imul        ecx,dword ptr [ebp+10h]
  00012D9D: 8B 75 14           mov         esi,dword ptr [ebp+14h]
  00012DA0: 8B D9              mov         ebx,ecx
  00012DA2: 57                 push        edi
  00012DA3: 33 C0              xor         eax,eax
  00012DA5: 8B FE              mov         edi,esi
  00012DA7: 6A 14              push        14h
  00012DA9: C1 E9 02           shr         ecx,2
  00012DAC: F3 AB              rep stos    dword ptr es:[edi]
  00012DAE: 8B CB              mov         ecx,ebx
  00012DB0: 33 DB              xor         ebx,ebx
  00012DB2: 83 E1 03           and         ecx,3
  00012DB5: F3 AA              rep stos    byte ptr es:[edi]
  00012DB7: 59                 pop         ecx
  00012DB8: 33 C0              xor         eax,eax
  00012DBA: 8D 7D 98           lea         edi,[ebp-68h]
  00012DBD: 53                 push        ebx
  00012DBE: F3 AB              rep stos    dword ptr es:[edi]
  00012DC0: 8B C2              mov         eax,edx
  00012DC2: 53                 push        ebx
  00012DC3: C1 F8 18           sar         eax,18h
  00012DC6: 88 45 B6           mov         byte ptr [ebp-4Ah],al
  00012DC9: 8B C2              mov         eax,edx
  00012DCB: C1 F8 10           sar         eax,10h
  00012DCE: 88 45 B7           mov         byte ptr [ebp-49h],al
  00012DD1: 8B C2              mov         eax,edx
  00012DD3: C1 F8 08           sar         eax,8
  00012DD6: 88 45 B8           mov         byte ptr [ebp-48h],al
  00012DD9: 8A 45 10           mov         al,byte ptr [ebp+10h]
  00012DDC: 88 45 BC           mov         byte ptr [ebp-44h],al
  00012DDF: 8D 45 E8           lea         eax,[ebp-18h]
  00012DE2: 50                 push        eax
  00012DE3: 66 C7 45 98 2C 00  mov         word ptr [ebp-68h],2Ch
  00012DE9: 88 5D 9B           mov         byte ptr [ebp-65h],bl
  00012DEC: C6 45 9C 01        mov         byte ptr [ebp-64h],1
  00012DF0: 88 5D 9D           mov         byte ptr [ebp-63h],bl
  00012DF3: C6 45 9E 0A        mov         byte ptr [ebp-62h],0Ah
  00012DF7: C6 45 A0 01        mov         byte ptr [ebp-60h],1
  00012DFB: C6 45 9F 18        mov         byte ptr [ebp-61h],18h
  00012DFF: C7 45 A4 00 08 00  mov         dword ptr [ebp-5Ch],800h
            00
  00012E06: C7 45 A8 14 00 00  mov         dword ptr [ebp-58h],14h
            00
  00012E0D: 89 75 AC           mov         dword ptr [ebp-54h],esi
  00012E10: C7 45 B0 30 00 00  mov         dword ptr [ebp-50h],30h
            00
  00012E17: C6 45 B4 28        mov         byte ptr [ebp-4Ch],28h
  00012E1B: 88 5D B5           mov         byte ptr [ebp-4Bh],bl
  00012E1E: 88 55 B9           mov         byte ptr [ebp-47h],dl
  00012E21: FF 15 00 33 01 00  call        dword ptr ds:[00013300h]    ; ntoskrnl.exe!KeInitializeEvent
  00012E27: 8D 45 F8           lea         eax,[ebp-8]
  00012E2A: 50                 push        eax
  00012E2B: 8D 45 E8           lea         eax,[ebp-18h]
  00012E2E: 50                 push        eax
  00012E2F: 53                 push        ebx
  00012E30: 8D 45 98           lea         eax,[ebp-68h]
  00012E33: 6A 50              push        50h
  00012E35: 50                 push        eax
  00012E36: 8D 45 98           lea         eax,[ebp-68h]
  00012E39: 6A 2C              push        2Ch
  00012E3B: 50                 push        eax
  00012E3C: FF 75 08           push        dword ptr [ebp+8]
  00012E3F: 68 14 D0 04 00     push        4D014h
  00012E44: FF 15 FC 32 01 00  call        dword ptr ds:[000132FCh]    ; ntoskrnl.exe!IoBuildDeviceIoControlRequest
  00012E4A: 3B C3              cmp         eax,ebx
  00012E4C: 75 07              jne         00012E55
  00012E4E: B8 9A 00 00 C0     mov         eax,0C000009Ah
  00012E53: EB 24              jmp         00012E79
  00012E55: 8B 4D 08           mov         ecx,dword ptr [ebp+8]
  00012E58: 8B D0              mov         edx,eax
  00012E5A: FF 15 F8 32 01 00  call        dword ptr ds:[000132F8h]    ; ntoskrnl.exe!IofCallDriver
  00012E60: 3D 03 01 00 00     cmp         eax,103h
  00012E65: 75 12              jne         00012E79
  00012E67: 53                 push        ebx
  00012E68: 53                 push        ebx
  00012E69: 53                 push        ebx
  00012E6A: 8D 45 E8           lea         eax,[ebp-18h]
  00012E6D: 6A 05              push        5
  00012E6F: 50                 push        eax
  00012E70: FF 15 F4 32 01 00  call        dword ptr ds:[000132F4h]    ; ntoskrnl.exe!KeWaitForSingleObject
  00012E76: 8B 45 F8           mov         eax,dword ptr [ebp-8]
  00012E79: 5F                 pop         edi
  00012E7A: 5E                 pop         esi
  00012E7B: 5B                 pop         ebx
  00012E7C: C9                 leave
  00012E7D: C2 10 00           ret         10h
  00012E80: 53                 push        ebx
  00012E81: 4F                 dec         edi
  00012E82: 4E                 dec         esi
  00012E83: 59                 pop         ecx
  00012E84: 5F                 pop         edi
  00012E85: 4D                 dec         ebp
  00012E86: 4F                 dec         edi
  00012E87: 42                 inc         edx
  00012E88: 49                 dec         ecx
  00012E89: 4C                 dec         esp
  00012E8A: 45                 inc         ebp
  00012E8B: 00 2A              add         byte ptr [edx],ch
  00012E8D: 55                 push        ebp
  00012E8E: 44                 inc         esp
  00012E8F: 46                 inc         esi
  00012E90: 20 53 70           and         byte ptr [ebx+70h],dl
  00012E93: 61                 popad
  00012E94: 72 61              jb          00012EF7
  00012E96: 62 6C 65 20        bound       ebp,qword ptr [ebp+20h]
  00012E9A: 50                 push        eax
  00012E9B: 61                 popad
  00012E9C: 72 74              jb          00012F12
  00012E9E: 69 74 69 6F 6E 00  imul        esi,dword ptr [ecx+ebp*2+6Fh],8B55006Eh
            55 8B
  00012EA6: EC                 in          al,dx
  00012EA7: 51                 push        ecx
  00012EA8: 51                 push        ecx
  00012EA9: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  00012EAC: 53                 push        ebx
  00012EAD: 8B 5D 0C           mov         ebx,dword ptr [ebp+0Ch]
  00012EB0: 56                 push        esi
  00012EB1: 83 20 00           and         dword ptr [eax],0
  00012EB4: 8D 45 F8           lea         eax,[ebp-8]
  00012EB7: 57                 push        edi
  00012EB8: 50                 push        eax
  00012EB9: 53                 push        ebx
  00012EBA: FF 75 08           push        dword ptr [ebp+8]
  00012EBD: E8 00 01 00 00     call        00012FC2
  00012EC2: 85 C0              test        eax,eax
  00012EC4: 0F 85 A0 00 00 00  jne         00012F6A
  00012ECA: 8D 45 F8           lea         eax,[ebp-8]
  00012ECD: 53                 push        ebx
  00012ECE: 50                 push        eax
  00012ECF: FF 75 08           push        dword ptr [ebp+8]
  00012ED2: E8 A1 01 00 00     call        00013078
  00012ED7: 85 C0              test        eax,eax
  00012ED9: 0F 85 8B 00 00 00  jne         00012F6A
  00012EDF: 6A 0B              push        0Bh
  00012EE1: 8D 7B 19           lea         edi,[ebx+19h]
  00012EE4: 59                 pop         ecx
  00012EE5: BE 80 2E 01 00     mov         esi,12E80h
  00012EEA: 33 C0              xor         eax,eax
  00012EEC: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012EEE: 74 0B              je          00012EFB
  00012EF0: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  00012EF3: C7 00 02 00 00 00  mov         dword ptr [eax],2
  00012EF9: EB 6D              jmp         00012F68
  00012EFB: 8B 75 10           mov         esi,dword ptr [ebp+10h]
  00012EFE: 8D 45 F8           lea         eax,[ebp-8]
  00012F01: 53                 push        ebx
  00012F02: 50                 push        eax
  00012F03: FF 75 08           push        dword ptr [ebp+8]
  00012F06: C7 06 01 00 00 00  mov         dword ptr [esi],1
  00012F0C: E8 F9 00 00 00     call        0001300A
  00012F11: 85 C0              test        eax,eax
  00012F13: 75 55              jne         00012F6A
  00012F15: 8A 83 B8 01 00 00  mov         al,byte ptr [ebx+000001B8h]
  00012F1B: 3C 01              cmp         al,1
  00012F1D: 75 13              jne         00012F32
  00012F1F: 66 81 BB F0 00 00  cmp         word ptr [ebx+000000F0h],102h
            00 02 01
  00012F28: 75 3E              jne         00012F68
  00012F2A: C7 06 04 00 00 00  mov         dword ptr [esi],4
  00012F30: EB 36              jmp         00012F68
  00012F32: 3C 02              cmp         al,2
  00012F34: 75 32              jne         00012F68
  00012F36: 6A 17              push        17h
  00012F38: 8D BB BD 01 00 00  lea         edi,[ebx+000001BDh]
  00012F3E: 59                 pop         ecx
  00012F3F: BE 8C 2E 01 00     mov         esi,12E8Ch
  00012F44: 33 C0              xor         eax,eax
  00012F46: F3 A6              repe cmps   byte ptr [esi],byte ptr es:[edi]
  00012F48: 75 1E              jne         00012F68
  00012F4A: 66 8B 9B D4 01 00  mov         bx,word ptr [ebx+000001D4h]
            00
  00012F51: 66 81 FB 00 02     cmp         bx,200h
  00012F56: 74 07              je          00012F5F
  00012F58: 66 81 FB 01 02     cmp         bx,201h
  00012F5D: 75 09              jne         00012F68
  00012F5F: 8B 45 10           mov         eax,dword ptr [ebp+10h]
  00012F62: C7 00 03 00 00 00  mov         dword ptr [eax],3
  00012F68: 33 C0              xor         eax,eax
  00012F6A: 5F                 pop         edi
  00012F6B: 5E                 pop         esi
  00012F6C: 5B                 pop         ebx
  00012F6D: C9                 leave
  00012F6E: C2 0C 00           ret         0Ch
  00012F71: CC                 int         3
  00012F72: 5C                 pop         esp
  00012F73: 00 46 00           add         byte ptr [esi],al
  00012F76: 49                 dec         ecx
  00012F77: 00 4C 00 45        add         byte ptr [eax+eax+45h],cl
  00012F7B: 00 53 00           add         byte ptr [ebx],dl
  00012F7E: 59                 pop         ecx
  00012F7F: 00 53 00           add         byte ptr [ebx],dl
  00012F82: 54                 push        esp
  00012F83: 00 45 00           add         byte ptr [ebp],al
  00012F86: 4D                 dec         ebp
  00012F87: 00 5C 00 55        add         byte ptr [eax+eax+55h],bl
  00012F8B: 00 44 00 46        add         byte ptr [eax+eax+46h],al
  00012F8F: 00 53 00           add         byte ptr [ebx],dl
  00012F92: 00 00              add         byte ptr [eax],al
  00012F94: 55                 push        ebp
  00012F95: 8B EC              mov         ebp,esp
  00012F97: 51                 push        ecx
  00012F98: 51                 push        ecx
  00012F99: 8D 45 F8           lea         eax,[ebp-8]
  00012F9C: 68 72 2F 01 00     push        12F72h
  00012FA1: 50                 push        eax
  00012FA2: FF 15 E0 32 01 00  call        dword ptr ds:[000132E0h]    ; ntoskrnl.exe!RtlInitUnicodeString
  00012FA8: 8B 45 08           mov         eax,dword ptr [ebp+8]
  00012FAB: 6A 01              push        1
  00012FAD: 83 C0 1C           add         eax,1Ch
  00012FB0: 50                 push        eax
  00012FB1: 8D 45 F8           lea         eax,[ebp-8]
  00012FB4: 50                 push        eax
  00012FB5: FF 15 48 33 01 00  call        dword ptr ds:[00013348h]    ; ntoskrnl.exe!RtlEqualUnicodeString
  00012FBB: 0F B6 C0           movzx       eax,al
  00012FBE: C9                 leave
  00012FBF: C2 04 00           ret         4
  00012FC2: 56                 push        esi
  00012FC3: 57                 push        edi
  00012FC4: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  00012FC8: BE 00 01 00 00     mov         esi,100h
  00012FCD: 57                 push        edi
  00012FCE: 6A 01              push        1
  00012FD0: 56                 push        esi
  00012FD1: FF 74 24 18        push        dword ptr [esp+18h]
  00012FD5: E8 B2 FD FF FF     call        00012D8C
  00012FDA: 85 C0              test        eax,eax
  00012FDC: 75 21              jne         00012FFF
  00012FDE: 56                 push        esi
  00012FDF: 6A 02              push        2
  00012FE1: 57                 push        edi
  00012FE2: E8 FF 00 00 00     call        000130E6
  00012FE7: 83 F8 01           cmp         eax,1
  00012FEA: 75 13              jne         00012FFF
  00012FEC: 8B 44 24 14        mov         eax,dword ptr [esp+14h]
  00012FF0: 8B 4F 10           mov         ecx,dword ptr [edi+10h]
  00012FF3: 89 08              mov         dword ptr [eax],ecx
  00012FF5: 8B 4F 14           mov         ecx,dword ptr [edi+14h]
  00012FF8: 89 48 04           mov         dword ptr [eax+4],ecx
  00012FFB: 33 C0              xor         eax,eax
  00012FFD: EB 05              jmp         00013004
  00012FFF: B8 01 00 00 C0     mov         eax,0C0000001h
  00013004: 5F                 pop         edi
  00013005: 5E                 pop         esi
  00013006: C2 0C 00           ret         0Ch
  00013009: CC                 int         3
  0001300A: 55                 push        ebp
  0001300B: 8B EC              mov         ebp,esp
  0001300D: 53                 push        ebx
  0001300E: 56                 push        esi
  0001300F: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  00013012: 83 65 0C 00        and         dword ptr [ebp+0Ch],0
  00013016: 57                 push        edi
  00013017: 83 3E 00           cmp         dword ptr [esi],0
  0001301A: 8B 5E 04           mov         ebx,dword ptr [esi+4]
  0001301D: 76 49              jbe         00013068
  0001301F: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  00013022: 57                 push        edi
  00013023: 6A 01              push        1
  00013025: 53                 push        ebx
  00013026: FF 75 08           push        dword ptr [ebp+8]
  00013029: E8 5E FD FF FF     call        00012D8C
  0001302E: 85 C0              test        eax,eax
  00013030: 75 36              jne         00013068
  00013032: 66 8B 07           mov         ax,word ptr [edi]
  00013035: 53                 push        ebx
  00013036: 50                 push        eax
  00013037: 57                 push        edi
  00013038: E8 A9 00 00 00     call        000130E6
  0001303D: 83 F8 01           cmp         eax,1
  00013040: 75 26              jne         00013068
  00013042: 0F B7 07           movzx       eax,word ptr [edi]
  00013045: 48                 dec         eax
  00013046: 74 0E              je          00013056
  00013048: 83 E8 03           sub         eax,3
  0001304B: 74 09              je          00013056
  0001304D: 48                 dec         eax
  0001304E: 74 06              je          00013056
  00013050: 48                 dec         eax
  00013051: 74 21              je          00013074
  00013053: 48                 dec         eax
  00013054: 75 11              jne         00013067
  00013056: 81 45 0C 00 08 00  add         dword ptr [ebp+0Ch],800h
            00
  0001305D: 43                 inc         ebx
  0001305E: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  00013061: 3B 06              cmp         eax,dword ptr [esi]
  00013063: 73 03              jae         00013068
  00013065: EB BB              jmp         00013022
  00013067: 48                 dec         eax
  00013068: B8 01 00 00 C0     mov         eax,0C0000001h
  0001306D: 5F                 pop         edi
  0001306E: 5E                 pop         esi
  0001306F: 5B                 pop         ebx
  00013070: 5D                 pop         ebp
  00013071: C2 0C 00           ret         0Ch
  00013074: 33 C0              xor         eax,eax
  00013076: EB F5              jmp         0001306D
  00013078: 55                 push        ebp
  00013079: 8B EC              mov         ebp,esp
  0001307B: 53                 push        ebx
  0001307C: 56                 push        esi
  0001307D: 8B 75 0C           mov         esi,dword ptr [ebp+0Ch]
  00013080: 83 65 0C 00        and         dword ptr [ebp+0Ch],0
  00013084: 57                 push        edi
  00013085: 83 3E 00           cmp         dword ptr [esi],0
  00013088: 8B 5E 04           mov         ebx,dword ptr [esi+4]
  0001308B: 76 49              jbe         000130D6
  0001308D: 8B 7D 10           mov         edi,dword ptr [ebp+10h]
  00013090: 57                 push        edi
  00013091: 6A 01              push        1
  00013093: 53                 push        ebx
  00013094: FF 75 08           push        dword ptr [ebp+8]
  00013097: E8 F0 FC FF FF     call        00012D8C
  0001309C: 85 C0              test        eax,eax
  0001309E: 75 36              jne         000130D6
  000130A0: 66 8B 07           mov         ax,word ptr [edi]
  000130A3: 53                 push        ebx
  000130A4: 50                 push        eax
  000130A5: 57                 push        edi
  000130A6: E8 3B 00 00 00     call        000130E6
  000130AB: 83 F8 01           cmp         eax,1
  000130AE: 75 26              jne         000130D6
  000130B0: 0F B7 07           movzx       eax,word ptr [edi]
  000130B3: 48                 dec         eax
  000130B4: 74 2C              je          000130E2
  000130B6: 83 E8 03           sub         eax,3
  000130B9: 74 09              je          000130C4
  000130BB: 48                 dec         eax
  000130BC: 74 06              je          000130C4
  000130BE: 48                 dec         eax
  000130BF: 74 03              je          000130C4
  000130C1: 48                 dec         eax
  000130C2: 75 11              jne         000130D5
  000130C4: 81 45 0C 00 08 00  add         dword ptr [ebp+0Ch],800h
            00
  000130CB: 43                 inc         ebx
  000130CC: 8B 45 0C           mov         eax,dword ptr [ebp+0Ch]
  000130CF: 3B 06              cmp         eax,dword ptr [esi]
  000130D1: 73 03              jae         000130D6
  000130D3: EB BB              jmp         00013090
  000130D5: 48                 dec         eax
  000130D6: B8 01 00 00 C0     mov         eax,0C0000001h
  000130DB: 5F                 pop         edi
  000130DC: 5E                 pop         esi
  000130DD: 5B                 pop         ebx
  000130DE: 5D                 pop         ebp
  000130DF: C2 0C 00           ret         0Ch
  000130E2: 33 C0              xor         eax,eax
  000130E4: EB F5              jmp         000130DB
  000130E6: 56                 push        esi
  000130E7: 8B 74 24 08        mov         esi,dword ptr [esp+8]
  000130EB: 57                 push        edi
  000130EC: 8B 7C 24 10        mov         edi,dword ptr [esp+10h]
  000130F0: 66 81 FF 0A 01     cmp         di,10Ah
  000130F5: 75 0C              jne         00013103
  000130F7: 66 81 3E 05 01     cmp         word ptr [esi],105h
  000130FC: 75 05              jne         00013103
  000130FE: BF 05 01 00 00     mov         edi,105h
  00013103: 66 39 3E           cmp         word ptr [esi],di
  00013106: 75 4A              jne         00013152
  00013108: 8B 46 0C           mov         eax,dword ptr [esi+0Ch]
  0001310B: 3B 44 24 14        cmp         eax,dword ptr [esp+14h]
  0001310F: 75 41              jne         00013152
  00013111: 56                 push        esi
  00013112: E8 47 00 00 00     call        0001315E
  00013117: 38 46 04           cmp         byte ptr [esi+4],al
  0001311A: 74 0E              je          0001312A
  0001311C: 66 81 FF 0A 01     cmp         di,10Ah
  00013121: 75 2F              jne         00013152
  00013123: 66 81 3E 05 01     cmp         word ptr [esi],105h
  00013128: 75 28              jne         00013152
  0001312A: 66 81 3E 08 01     cmp         word ptr [esi],108h
  0001312F: 75 08              jne         00013139
  00013131: 66 81 7E 0A F0 07  cmp         word ptr [esi+0Ah],7F0h
  00013137: 77 1D              ja          00013156
  00013139: 66 8B 46 0A        mov         ax,word ptr [esi+0Ah]
  0001313D: 66 85 C0           test        ax,ax
  00013140: 76 14              jbe         00013156
  00013142: 50                 push        eax
  00013143: 8D 46 10           lea         eax,[esi+10h]
  00013146: 50                 push        eax
  00013147: E8 30 00 00 00     call        0001317C
  0001314C: 66 39 46 08        cmp         word ptr [esi+8],ax
  00013150: 74 04              je          00013156
  00013152: 33 C0              xor         eax,eax
  00013154: EB 03              jmp         00013159
  00013156: 6A 01              push        1
  00013158: 58                 pop         eax
  00013159: 5F                 pop         edi
  0001315A: 5E                 pop         esi
  0001315B: C2 0C 00           ret         0Ch
  0001315E: 32 C0              xor         al,al
  00013160: 33 C9              xor         ecx,ecx
  00013162: 83 F9 04           cmp         ecx,4
  00013165: 74 0C              je          00013173
  00013167: 83 F9 05           cmp         ecx,5
  0001316A: 74 07              je          00013173
  0001316C: 8B 54 24 04        mov         edx,dword ptr [esp+4]
  00013170: 02 04 11           add         al,byte ptr [ecx+edx]
  00013173: 41                 inc         ecx
  00013174: 83 F9 10           cmp         ecx,10h
  00013177: 72 E9              jb          00013162
  00013179: C2 04 00           ret         4
  0001317C: 8B 4C 24 04        mov         ecx,dword ptr [esp+4]
  00013180: 33 C0              xor         eax,eax
  00013182: 66 39 44 24 08     cmp         word ptr [esp+8],ax
  00013187: 76 29              jbe         000131B2
  00013189: 53                 push        ebx
  0001318A: 56                 push        esi
  0001318B: 0F B7 74 24 10     movzx       esi,word ptr [esp+10h]
  00013190: 57                 push        edi
  00013191: 0F B6 39           movzx       edi,byte ptr [ecx]
  00013194: 0F B7 D0           movzx       edx,ax
  00013197: C1 EA 08           shr         edx,8
  0001319A: 33 D7              xor         edx,edi
  0001319C: 33 DB              xor         ebx,ebx
  0001319E: 8A F8              mov         bh,al
  000131A0: 66 8B 04 55 E4 36  mov         ax,word ptr [edx*2+000136E4h]
            01 00
  000131A8: 66 33 C3           xor         ax,bx
  000131AB: 41                 inc         ecx
  000131AC: 4E                 dec         esi
  000131AD: 75 E2              jne         00013191
  000131AF: 5F                 pop         edi
  000131B0: 5E                 pop         esi
  000131B1: 5B                 pop         ebx
  000131B2: C2 08 00           ret         8
  000131B5: CC                 int         3
  000131B6: 55                 push        ebp
  000131B7: 8B EC              mov         ebp,esp
  000131B9: 6A FF              push        0FFFFFFFFh
  000131BB: 68 C8 36 01 00     push        136C8h
  000131C0: 68 96 32 01 00     push        13296h
  000131C5: 64 A1 00 00 00 00  mov         eax,dword ptr fs:[00000000h]
  000131CB: 50                 push        eax
  000131CC: 64 89 25 00 00 00  mov         dword ptr fs:[00000000h],esp
            00
  000131D3: 83 EC 28           sub         esp,28h
  000131D6: 53                 push        ebx
  000131D7: 56                 push        esi
  000131D8: 57                 push        edi
  000131D9: 33 C0              xor         eax,eax
  000131DB: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  000131DE: 89 45 D0           mov         dword ptr [ebp-30h],eax
  000131E1: 20 45 D4           and         byte ptr [ebp-2Ch],al
  000131E4: 20 45 DC           and         byte ptr [ebp-24h],al
  000131E7: 89 45 D8           mov         dword ptr [ebp-28h],eax
  000131EA: 89 45 FC           mov         dword ptr [ebp-4],eax
  000131ED: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  000131F0: 8B 47 60           mov         eax,dword ptr [edi+60h]
  000131F3: 89 45 CC           mov         dword ptr [ebp-34h],eax
  000131F6: 8B 45 08           mov         eax,dword ptr [ebp+8]
  000131F9: 8B 70 28           mov         esi,dword ptr [eax+28h]
  000131FC: 89 75 D0           mov         dword ptr [ebp-30h],esi
  000131FF: 8D 5E 08           lea         ebx,[esi+8]
  00013202: 6A 01              push        1
  00013204: 53                 push        ebx
  00013205: E8 60 ED FF FF     call        00011F6A
  0001320A: C6 45 D4 01        mov         byte ptr [ebp-2Ch],1
  0001320E: 8B 06              mov         eax,dword ptr [esi]
  00013210: 3D 12 BA EC FD     cmp         eax,0FDECBA12h
  00013215: 75 1E              jne         00013235
  00013217: F6 46 4C 04        test        byte ptr [esi+4Ch],4
  0001321B: 74 18              je          00013235
  0001321D: 53                 push        ebx
  0001321E: E8 5F ED FF FF     call        00011F82
  00013223: 80 65 D4 00        and         byte ptr [ebp-2Ch],0
  00013227: 57                 push        edi
  00013228: FF 75 08           push        dword ptr [ebp+8]
  0001322B: E8 90 F0 FF FF     call        000122C0
  00013230: 89 45 E4           mov         dword ptr [ebp-1Ch],eax
  00013233: EB 12              jmp         00013247
  00013235: 3D 11 BA EC FD     cmp         eax,0FDECBA11h
  0001323A: C6 45 DC 01        mov         byte ptr [ebp-24h],1
  0001323E: 74 07              je          00013247
  00013240: C7 45 E4 10 00 00  mov         dword ptr [ebp-1Ch],0C0000010h
            C0
  00013247: 83 4D FC FF        or          dword ptr [ebp-4],0FFFFFFFFh
  0001324B: E8 1A 00 00 00     call        0001326A
  00013250: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00013253: 8B 4D F0           mov         ecx,dword ptr [ebp-10h]
  00013256: 64 89 0D 00 00 00  mov         dword ptr fs:[00000000h],ecx
            00
  0001325D: 5F                 pop         edi
  0001325E: 5E                 pop         esi
  0001325F: 5B                 pop         ebx
  00013260: C9                 leave
  00013261: C2 08 00           ret         8
  00013264: 8B 7D 0C           mov         edi,dword ptr [ebp+0Ch]
  00013267: 8B 75 D0           mov         esi,dword ptr [ebp-30h]
  0001326A: 80 7D D4 00        cmp         byte ptr [ebp-2Ch],0
  0001326E: 74 09              je          00013279
  00013270: 83 C6 08           add         esi,8
  00013273: 56                 push        esi
  00013274: E8 09 ED FF FF     call        00011F82
  00013279: 80 7D DC 00        cmp         byte ptr [ebp-24h],0
  0001327D: 74 16              je          00013295
  0001327F: 8B 45 E4           mov         eax,dword ptr [ebp-1Ch]
  00013282: 89 47 18           mov         dword ptr [edi+18h],eax
  00013285: 8B 45 D8           mov         eax,dword ptr [ebp-28h]
  00013288: 89 47 1C           mov         dword ptr [edi+1Ch],eax
  0001328B: 32 D2              xor         dl,dl
  0001328D: 8B CF              mov         ecx,edi
  0001328F: FF 15 54 33 01 00  call        dword ptr ds:[00013354h]    ; ntoskrnl.exe!IofCompleteRequest
  00013295: C3                 ret
  00013296: FF 25 E8 32 01 00  jmp         dword ptr ds:[000132E8h]    ; ntoskrnl.exe!_except_handler3
  0001329C: FF 25 40 33 01 00  jmp         dword ptr ds:[00013340h]    ; ntoskrnl.exe!KeGetCurrentThread
  000132A2: FF 25 64 33 01 00  jmp         dword ptr ds:[00013364h]    ; ntoskrnl.exe!DbgBreakPoint

SECTION HEADER #2
  .rdata name
     414 virtual size
    32C0 virtual address (000132C0 to 000136D3)
     420 size of raw data
    32C0 file pointer to raw data (000032C0 to 000036DF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
48000040 flags
         Initialized Data
         Not Paged
         Read Only

  Debug Directories

        Time Type        Size      RVA  Pointer
    -------- ------- -------- -------- --------
    3F20C7FF misc         110 00000000     46A0    Image Name: .\obj\i386\sonypvl2.sys
    3F20C7FF fpo          420 00000000     47B0
    3F20C7FF cv            46 00000000     4BD0    Format: NB10, 3F20C7FF, 1, E:\DVD\SONY\Programs\C\UDF-FI~2\obj\i386\sonypvl2.pdb

SECTION HEADER #3
   .data name
     2FC virtual size
    36E0 virtual address (000136E0 to 000139DB)
     300 size of raw data
    36E0 file pointer to raw data (000036E0 to 000039DF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
C8000040 flags
         Initialized Data
         Not Paged
         Read Write

SECTION HEADER #4
    INIT name
     4A6 virtual size
    39E0 virtual address (000139E0 to 00013E85)
     4C0 size of raw data
    39E0 file pointer to raw data (000039E0 to 00003E9F)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
E2000020 flags
         Code
         Discardable
         Execute Read Write

  000139E0: 28 3A              sub         byte ptr [edx],bh
  000139E2: 00 00              add         byte ptr [eax],al
  000139E4: 00 00              add         byte ptr [eax],al
  000139E6: 00 00              add         byte ptr [eax],al
  000139E8: 00 00              add         byte ptr [eax],al
  000139EA: 00 00              add         byte ptr [eax],al
  000139EC: 48                 dec         eax
  000139ED: 3E 00 00           add         byte ptr ds:[eax],al
  000139F0: CC                 int         3
  000139F1: 32 00              xor         al,byte ptr [eax]
  000139F3: 00 1C 3A           add         byte ptr [edx+edi],bl
  000139F6: 00 00              add         byte ptr [eax],al
  000139F8: 00 00              add         byte ptr [eax],al
  000139FA: 00 00              add         byte ptr [eax],al
  000139FC: 00 00              add         byte ptr [eax],al
  000139FE: 00 00              add         byte ptr [eax],al
  00013A00: 7E 3E              jle         00013A40
  00013A02: 00 00              add         byte ptr [eax],al
  00013A04: C0 32 00           sal         byte ptr [edx],0
  00013A07: 00 00              add         byte ptr [eax],al
  00013A09: 00 00              add         byte ptr [eax],al
  00013A0B: 00 00              add         byte ptr [eax],al
  00013A0D: 00 00              add         byte ptr [eax],al
  00013A0F: 00 00              add         byte ptr [eax],al
  00013A11: 00 00              add         byte ptr [eax],al
  00013A13: 00 00              add         byte ptr [eax],al
  00013A15: 00 00              add         byte ptr [eax],al
  00013A17: 00 00              add         byte ptr [eax],al
  00013A19: 00 00              add         byte ptr [eax],al
  00013A1B: 00 6A 3E           add         byte ptr [edx+3Eh],ch
  00013A1E: 00 00              add         byte ptr [eax],al
  00013A20: 56                 push        esi
  00013A21: 3E 00 00           add         byte ptr ds:[eax],al
  00013A24: 00 00              add         byte ptr [eax],al
  00013A26: 00 00              add         byte ptr [eax],al
  00013A28: 08 3B              or          byte ptr [ebx],bh
  00013A2A: 00 00              add         byte ptr [eax],al
  00013A2C: 24 3B              and         al,3Bh
  00013A2E: 00 00              add         byte ptr [eax],al
  00013A30: 3C 3B              cmp         al,3Bh
  00013A32: 00 00              add         byte ptr [eax],al
  00013A34: 5E                 pop         esi
  00013A35: 3B 00              cmp         eax,dword ptr [eax]
  00013A37: 00 76 3B           add         byte ptr [esi+3Bh],dh
  00013A3A: 00 00              add         byte ptr [eax],al
  00013A3C: 88 3B              mov         byte ptr [ebx],bh
  00013A3E: 00 00              add         byte ptr [eax],al
  00013A40: A0 3B 00 00 BC     mov         al,byte ptr ds:[BC00003Bh]
  00013A45: 3B 00              cmp         eax,dword ptr [eax]
  00013A47: 00 D0              add         al,dl
  00013A49: 3B 00              cmp         eax,dword ptr [eax]
  00013A4B: 00 EA              add         dl,ch
  00013A4D: 3B 00              cmp         eax,dword ptr [eax]
  00013A4F: 00 02              add         byte ptr [edx],al
  00013A51: 3C 00              cmp         al,0
  00013A53: 00 1A              add         byte ptr [edx],bl
  00013A55: 3C 00              cmp         al,0
  00013A57: 00 2A              add         byte ptr [edx],ch
  00013A59: 3C 00              cmp         al,0
  00013A5B: 00 4A 3C           add         byte ptr [edx+3Ch],cl
  00013A5E: 00 00              add         byte ptr [eax],al
  00013A60: 5E                 pop         esi
  00013A61: 3C 00              cmp         al,0
  00013A63: 00 F0              add         al,dh
  00013A65: 3A 00              cmp         al,byte ptr [eax]
  00013A67: 00 12              add         byte ptr [edx],dl
  00013A69: 3B 00              cmp         eax,dword ptr [eax]
  00013A6B: 00 76 3C           add         byte ptr [esi+3Ch],dh
  00013A6E: 00 00              add         byte ptr [eax],al
  00013A70: 98                 cwde
  00013A71: 3C 00              cmp         al,0
  00013A73: 00 B0 3C 00 00 BE  add         byte ptr [eax+BE00003Ch],dh
  00013A79: 3C 00              cmp         al,0
  00013A7B: 00 D6              add         dh,dl
  00013A7D: 3C 00              cmp         al,0
  00013A7F: 00 E0              add         al,ah
  00013A81: 3C 00              cmp         al,0
  00013A83: 00 EA              add         dl,ch
  00013A85: 3C 00              cmp         al,0
  00013A87: 00 F6              add         dh,dh
  00013A89: 3C 00              cmp         al,0
  00013A8B: 00 12              add         byte ptr [edx],dl
  00013A8D: 3D 00 00 2A 3D     cmp         eax,3D2A0000h
  00013A92: 00 00              add         byte ptr [eax],al
  00013A94: 42                 inc         edx
  00013A95: 3D 00 00 5C 3D     cmp         eax,3D5C0000h
  00013A9A: 00 00              add         byte ptr [eax],al
  00013A9C: 7E 3D              jle         00013ADB
  00013A9E: 00 00              add         byte ptr [eax],al
  00013AA0: 94                 xchg        eax,esp
  00013AA1: 3D 00 00 AE 3D     cmp         eax,3DAE0000h
  00013AA6: 00 00              add         byte ptr [eax],al
  00013AA8: C6 3D 00 00 E0 3D  xabort      0
            00
  00013AAF: 00 F2              add         dl,dh
  00013AB1: 3D 00 00 08 3E     cmp         eax,3E080000h
  00013AB6: 00 00              add         byte ptr [eax],al
  00013AB8: 18 3E              sbb         byte ptr [esi],bh
  00013ABA: 00 00              add         byte ptr [eax],al
  00013ABC: 26
  00013ABD: 3E 00 00           add         byte ptr ds:[eax],al
  00013AC0: 38 3E              cmp         byte ptr [esi],bh
  00013AC2: 00 00              add         byte ptr [eax],al
  00013AC4: CC                 int         3
  00013AC5: 3A 00              cmp         al,byte ptr [eax]
  00013AC7: 00 00              add         byte ptr [eax],al
  00013AC9: 00 00              add         byte ptr [eax],al
  00013ACB: 00 63 01           add         byte ptr [ebx+1],ah
  00013ACE: 49                 dec         ecx
  00013ACF: 6F                 outs        dx,dword ptr [esi]
  00013AD0: 52                 push        edx
  00013AD1: 65 67 69 73 74 65  imul        esi,dword ptr gs:[bp+di+74h],72447265h
            72 44 72
  00013ADA: 69 76 65 72 52 65  imul        esi,dword ptr [esi+65h],69655272h
            69
  00013AE1: 6E                 outs        dx,byte ptr [esi]
  00013AE2: 69 74 69 61 6C 69  imul        esi,dword ptr [ecx+ebp*2+61h],617A696Ch
            7A 61
  00013AEA: 74 69              je          00013B55
  00013AEC: 6F                 outs        dx,dword ptr [esi]
  00013AED: 6E                 outs        dx,byte ptr [esi]
  00013AEE: 00 00              add         byte ptr [eax],al
  00013AF0: 41                 inc         ecx
  00013AF1: 00 45 78           add         byte ptr [ebp+78h],al
  00013AF4: 44                 inc         esp
  00013AF5: 65 6C              ins         byte ptr es:[edi],dx
  00013AF7: 65 74 65           je          00013B5F
  00013AFA: 52                 push        edx
  00013AFB: 65 73 6F           jae         00013B6D
  00013AFE: 75 72              jne         00013B72
  00013B00: 63 65 4C           arpl        word ptr [ebp+4Ch],sp
  00013B03: 69 74 65 00 00 18  imul        esi,dword ptr [ebp],5A041800h
            04 5A
  00013B0B: 77 43              ja          00013B50
  00013B0D: 6C                 ins         byte ptr es:[edi],dx
  00013B0E: 6F                 outs        dx,dword ptr [esi]
  00013B0F: 73 65              jae         00013B76
  00013B11: 00 25 01 49 6F 44  add         byte ptr ds:[446F4901h],ah
  00013B17: 65 6C              ins         byte ptr es:[edi],dx
  00013B19: 65 74 65           je          00013B81
  00013B1C: 44                 inc         esp
  00013B1D: 65 76 69           jbe         00013B89
  00013B20: 63 65 00           arpl        word ptr [ebp],sp
  00013B23: 00 27              add         byte ptr [edi],ah
  00013B25: 01 49 6F           add         dword ptr [ecx+6Fh],ecx
  00013B28: 44                 inc         esp
  00013B29: 65 6C              ins         byte ptr es:[edi],dx
  00013B2B: 65 74 65           je          00013B93
  00013B2E: 53                 push        ebx
  00013B2F: 79 6D              jns         00013B9E
  00013B31: 62 6F 6C           bound       ebp,qword ptr [edi+6Ch]
  00013B34: 69 63 4C 69 6E 6B  imul        esp,dword ptr [ebx+4Ch],6B6E69h
            00
  00013B3B: 00 65 01           add         byte ptr [ebp+1],ah
  00013B3E: 49                 dec         ecx
  00013B3F: 6F                 outs        dx,dword ptr [esi]
  00013B40: 52                 push        edx
  00013B41: 65 67 69 73 74 65  imul        esi,dword ptr gs:[bp+di+74h],73467265h
            72 46 73
  00013B4A: 52                 push        edx
  00013B4B: 65 67 69 73 74 72  imul        esi,dword ptr gs:[bp+di+74h],69746172h
            61 74 69
  00013B54: 6F                 outs        dx,dword ptr [esi]
  00013B55: 6E                 outs        dx,byte ptr [esi]
  00013B56: 43                 inc         ebx
  00013B57: 68 61 6E 67 65     push        65676E61h
  00013B5C: 00 00              add         byte ptr [eax],al
  00013B5E: 21 01              and         dword ptr [ecx],eax
  00013B60: 49                 dec         ecx
  00013B61: 6F                 outs        dx,dword ptr [esi]
  00013B62: 43                 inc         ebx
  00013B63: 72 65              jb          00013BCA
  00013B65: 61                 popad
  00013B66: 74 65              je          00013BCD
  00013B68: 53                 push        ebx
  00013B69: 79 6D              jns         00013BD8
  00013B6B: 62 6F 6C           bound       ebp,qword ptr [edi+6Ch]
  00013B6E: 69 63 4C 69 6E 6B  imul        esp,dword ptr [ebx+4Ch],6B6E69h
            00
  00013B75: 00 1B              add         byte ptr [ebx],bl
  00013B77: 01 49 6F           add         dword ptr [ecx+6Fh],ecx
  00013B7A: 43                 inc         ebx
  00013B7B: 72 65              jb          00013BE2
  00013B7D: 61                 popad
  00013B7E: 74 65              je          00013BE5
  00013B80: 44                 inc         esp
  00013B81: 65 76 69           jbe         00013BED
  00013B84: 63 65 00           arpl        word ptr [ebp],sp
  00013B87: 00 64 03 52        add         byte ptr [ebx+eax+52h],ah
  00013B8B: 74 6C              je          00013BF9
  00013B8D: 49                 dec         ecx
  00013B8E: 6E                 outs        dx,byte ptr [esi]
  00013B8F: 69 74 55 6E 69 63  imul        esi,dword ptr [ebp+edx*2+6Eh],646F6369h
            6F 64
  00013B97: 65 53              push        ebx
  00013B99: 74 72              je          00013C0D
  00013B9B: 69 6E 67 00 00 50  imul        ebp,dword ptr [esi+67h],500000h
            00
  00013BA2: 45                 inc         ebp
  00013BA3: 78 49              js          00013BEE
  00013BA5: 6E                 outs        dx,byte ptr [esi]
  00013BA6: 69 74 69 61 6C 69  imul        esi,dword ptr [ecx+ebp*2+61h],657A696Ch
            7A 65
  00013BAE: 52                 push        edx
  00013BAF: 65 73 6F           jae         00013C21
  00013BB2: 75 72              jne         00013C26
  00013BB4: 63 65 4C           arpl        word ptr [ebp+4Ch],sp
  00013BB7: 69 74 65 00 00 7A  imul        esi,dword ptr [ebp],5F047A00h
            04 5F
  00013BBF: 65 78 63           js          00013C25
  00013BC2: 65 70 74           jo          00013C39
  00013BC5: 5F                 pop         edi
  00013BC6: 68 61 6E 64 6C     push        6C646E61h
  00013BCB: 65 72 33           jb          00013C01
  00013BCE: 00 00              add         byte ptr [eax],al
  00013BD0: 94                 xchg        eax,esp
  00013BD1: 03 52 74           add         edx,dword ptr [edx+74h]
  00013BD4: 6C                 ins         byte ptr es:[edi],dx
  00013BD5: 51                 push        ecx
  00013BD6: 75 65              jne         00013C3D
  00013BD8: 72 79              jb          00013C53
  00013BDA: 52                 push        edx
  00013BDB: 65 67 69 73 74 72  imul        esi,dword ptr gs:[bp+di+74h],61567972h
            79 56 61
  00013BE4: 6C                 ins         byte ptr es:[edi],dx
  00013BE5: 75 65              jne         00013C4C
  00013BE7: 73 00              jae         00013BE9
  00013BE9: 00 50 03           add         byte ptr [eax+3],dl
  00013BEC: 52                 push        edx
  00013BED: 74 6C              je          00013C5B
  00013BEF: 46                 inc         esi
  00013BF0: 72 65              jb          00013C57
  00013BF2: 65 55              push        ebp
  00013BF4: 6E                 outs        dx,byte ptr [esi]
  00013BF5: 69 63 6F 64 65 53  imul        esp,dword ptr [ebx+6Fh],74536564h
            74
  00013BFC: 72 69              jb          00013C67
  00013BFE: 6E                 outs        dx,byte ptr [esi]
  00013BFF: 67 00 00           add         byte ptr [bx+si],al
  00013C02: 12 02              adc         al,byte ptr [edx]
  00013C04: 4B                 dec         ebx
  00013C05: 65 57              push        edi
  00013C07: 61                 popad
  00013C08: 69 74 46 6F 72 53  imul        esi,dword ptr [esi+eax*2+6Fh],6E695372h
            69 6E
  00013C10: 67 6C              ins         byte ptr es:[di],dx
  00013C12: 65 4F              dec         edi
  00013C14: 62 6A 65           bound       ebp,qword ptr [edx+65h]
  00013C17: 63 74 00 94        arpl        word ptr [eax+eax-6Ch],si
  00013C1B: 01 49 6F           add         dword ptr [ecx+6Fh],ecx
  00013C1E: 66 43              inc         bx
  00013C20: 61                 popad
  00013C21: 6C                 ins         byte ptr es:[edi],dx
  00013C22: 6C                 ins         byte ptr es:[edi],dx
  00013C23: 44                 inc         esp
  00013C24: 72 69              jb          00013C8F
  00013C26: 76 65              jbe         00013C8D
  00013C28: 72 00              jb          00013C2A
  00013C2A: 0B 01              or          eax,dword ptr [ecx]
  00013C2C: 49                 dec         ecx
  00013C2D: 6F                 outs        dx,dword ptr [esi]
  00013C2E: 42                 inc         edx
  00013C2F: 75 69              jne         00013C9A
  00013C31: 6C                 ins         byte ptr es:[edi],dx
  00013C32: 64 44              inc         esp
  00013C34: 65 76 69           jbe         00013CA0
  00013C37: 63 65 49           arpl        word ptr [ebp+49h],sp
  00013C3A: 6F                 outs        dx,dword ptr [esi]
  00013C3B: 43                 inc         ebx
  00013C3C: 6F                 outs        dx,dword ptr [esi]
  00013C3D: 6E                 outs        dx,byte ptr [esi]
  00013C3E: 74 72              je          00013CB2
  00013C40: 6F                 outs        dx,dword ptr [esi]
  00013C41: 6C                 ins         byte ptr es:[edi],dx
  00013C42: 52                 push        edx
  00013C43: 65 71 75           jno         00013CBB
  00013C46: 65 73 74           jae         00013CBD
  00013C49: 00 C2              add         dl,al
  00013C4B: 01 4B 65           add         dword ptr [ebx+65h],ecx
  00013C4E: 49                 dec         ecx
  00013C4F: 6E                 outs        dx,byte ptr [esi]
  00013C50: 69 74 69 61 6C 69  imul        esi,dword ptr [ecx+ebp*2+61h],657A696Ch
            7A 65
  00013C58: 45                 inc         ebp
  00013C59: 76 65              jbe         00013CC0
  00013C5B: 6E                 outs        dx,byte ptr [esi]
  00013C5C: 74 00              je          00013C5E
  00013C5E: D2 01              rol         byte ptr [ecx],cl
  00013C60: 4B                 dec         ebx
  00013C61: 65 4C              dec         esp
  00013C63: 65 61              popad
  00013C65: 76 65              jbe         00013CCC
  00013C67: 43                 inc         ebx
  00013C68: 72 69              jb          00013CD3
  00013C6A: 74 69              je          00013CD5
  00013C6C: 63 61 6C           arpl        word ptr [ecx+6Ch],sp
  00013C6F: 52                 push        edx
  00013C70: 65 67 69 6F 6E 00  imul        ebp,dword ptr gs:[bx+6Eh],45003200h
            32 00 45
  00013C79: 78 41              js          00013CBC
  00013C7B: 63 71 75           arpl        word ptr [ecx+75h],si
  00013C7E: 69 72 65 52 65 73  imul        esi,dword ptr [edx+65h],6F736552h
            6F
  00013C85: 75 72              jne         00013CF9
  00013C87: 63 65 45           arpl        word ptr [ebp+45h],sp
  00013C8A: 78 63              js          00013CEF
  00013C8C: 6C                 ins         byte ptr es:[edi],dx
  00013C8D: 75 73              jne         00013D02
  00013C8F: 69 76 65 4C 69 74  imul        esi,dword ptr [esi+65h],6574694Ch
            65
  00013C96: 00 00              add         byte ptr [eax],al
  00013C98: AD                 lods        dword ptr [esi]
  00013C99: 01 4B 65           add         dword ptr [ebx+65h],ecx
  00013C9C: 45                 inc         ebp
  00013C9D: 6E                 outs        dx,byte ptr [esi]
  00013C9E: 74 65              je          00013D05
  00013CA0: 72 43              jb          00013CE5
  00013CA2: 72 69              jb          00013D0D
  00013CA4: 74 69              je          00013D0F
  00013CA6: 63 61 6C           arpl        word ptr [ecx+6Ch],sp
  00013CA9: 52                 push        edx
  00013CAA: 65 67 69 6F 6E 00  imul        ebp,dword ptr gs:[bx+6Eh],45004700h
            47 00 45
  00013CB3: 78 46              js          00013CFB
  00013CB5: 72 65              jb          00013D1C
  00013CB7: 65 50              push        eax
  00013CB9: 6F                 outs        dx,dword ptr [esi]
  00013CBA: 6F                 outs        dx,dword ptr [esi]
  00013CBB: 6C                 ins         byte ptr es:[edi],dx
  00013CBC: 00 00              add         byte ptr [eax],al
  00013CBE: 3A 00              cmp         al,byte ptr [eax]
  00013CC0: 45                 inc         ebp
  00013CC1: 78 41              js          00013D04
  00013CC3: 6C                 ins         byte ptr es:[edi],dx
  00013CC4: 6C                 ins         byte ptr es:[edi],dx
  00013CC5: 6F                 outs        dx,dword ptr [esi]
  00013CC6: 63 61 74           arpl        word ptr [ecx+74h],sp
  00013CC9: 65 50              push        eax
  00013CCB: 6F                 outs        dx,dword ptr [esi]
  00013CCC: 6F                 outs        dx,dword ptr [esi]
  00013CCD: 6C                 ins         byte ptr es:[edi],dx
  00013CCE: 57                 push        edi
  00013CCF: 69 74 68 54 61 67  imul        esi,dword ptr [eax+ebp*2+54h],0B8006761h
            00 B8
  00013CD7: 04 77              add         al,77h
  00013CD9: 63 73 6C           arpl        word ptr [ebx+6Ch],si
  00013CDC: 65 6E              outs        dx,byte ptr gs:[esi]
  00013CDE: 00 00              add         byte ptr [eax],al
  00013CE0: B6 04              mov         dh,4
  00013CE2: 77 63              ja          00013D47
  00013CE4: 73 63              jae         00013D49
  00013CE6: 70 79              jo          00013D61
  00013CE8: 00 00              add         byte ptr [eax],al
  00013CEA: AD                 lods        dword ptr [esi]
  00013CEB: 04 73              add         al,73h
  00013CED: 77 70              ja          00013D5F
  00013CEF: 72 69              jb          00013D5A
  00013CF1: 6E                 outs        dx,byte ptr [esi]
  00013CF2: 74 66              je          00013D5A
  00013CF4: 00 00              add         byte ptr [eax],al
  00013CF6: 44                 inc         esp
  00013CF7: 01 49 6F           add         dword ptr [ecx+6Fh],ecx
  00013CFA: 47                 inc         edi
  00013CFB: 65 74 52           je          00013D50
  00013CFE: 65 6C              ins         byte ptr es:[edi],dx
  00013D00: 61                 popad
  00013D01: 74 65              je          00013D68
  00013D03: 64 44              inc         esp
  00013D05: 65 76 69           jbe         00013D71
  00013D08: 63 65 4F           arpl        word ptr [ebp+4Fh],sp
  00013D0B: 62 6A 65           bound       ebp,qword ptr [edx+65h]
  00013D0E: 63 74 00 00        arpl        word ptr [eax+eax],si
  00013D12: C8 01 4B 65        enter       4B01h,65h
  00013D16: 49                 dec         ecx
  00013D17: 6E                 outs        dx,byte ptr [esi]
  00013D18: 69 74 69 61 6C 69  imul        esi,dword ptr [ecx+ebp*2+61h],657A696Ch
            7A 65
  00013D20: 53                 push        ebx
  00013D21: 70 69              jo          00013D8C
  00013D23: 6E                 outs        dx,byte ptr [esi]
  00013D24: 4C                 dec         esp
  00013D25: 6F                 outs        dx,dword ptr [esi]
  00013D26: 63 6B 00           arpl        word ptr [ebx],bp
  00013D29: 00 33              add         byte ptr [ebx],dh
  00013D2B: 04 5A              add         al,5Ah
  00013D2D: 77 4D              ja          00013D7C
  00013D2F: 61                 popad
  00013D30: 6B 65 54 65        imul        esp,dword ptr [ebp+54h],65h
  00013D34: 6D                 ins         dword ptr es:[edi],dx
  00013D35: 70 6F              jo          00013DA6
  00013D37: 72 61              jb          00013D9A
  00013D39: 72 79              jb          00013DB4
  00013D3B: 4F                 dec         edi
  00013D3C: 62 6A 65           bound       ebp,qword ptr [edx+65h]
  00013D3F: 63 74 00 1B        arpl        word ptr [eax+eax+1Bh],si
  00013D43: 04 5A              add         al,5Ah
  00013D45: 77 43              ja          00013D8A
  00013D47: 72 65              jb          00013DAE
  00013D49: 61                 popad
  00013D4A: 74 65              je          00013DB1
  00013D4C: 44                 inc         esp
  00013D4D: 69 72 65 63 74 6F  imul        esi,dword ptr [edx+65h],726F7463h
            72
  00013D54: 79 4F              jns         00013DA5
  00013D56: 62 6A 65           bound       ebp,qword ptr [edx+65h]
  00013D59: 63 74 00 72        arpl        word ptr [eax+eax+72h],si
  00013D5D: 00 45 78           add         byte ptr [ebp+78h],al
  00013D60: 52                 push        edx
  00013D61: 65 6C              ins         byte ptr es:[edi],dx
  00013D63: 65 61              popad
  00013D65: 73 65              jae         00013DCC
  00013D67: 52                 push        edx
  00013D68: 65 73 6F           jae         00013DDA
  00013D6B: 75 72              jne         00013DDF
  00013D6D: 63 65 46           arpl        word ptr [ebp+46h],sp
  00013D70: 6F                 outs        dx,dword ptr [esi]
  00013D71: 72 54              jb          00013DC7
  00013D73: 68 72 65 61 64     push        64616572h
  00013D78: 4C                 dec         esp
  00013D79: 69 74 65 00 00 B2  imul        esi,dword ptr [ebp],4B01B200h
            01 4B
  00013D81: 65 47              inc         edi
  00013D83: 65 74 43           je          00013DC9
  00013D86: 75 72              jne         00013DFA
  00013D88: 72 65              jb          00013DEF
  00013D8A: 6E                 outs        dx,byte ptr [esi]
  00013D8B: 74 54              je          00013DE1
  00013D8D: 68 72 65 61 64     push        64616572h
  00013D92: 00 00              add         byte ptr [eax],al
  00013D94: 08 01              or          byte ptr [ecx],al
  00013D96: 49                 dec         ecx
  00013D97: 6F                 outs        dx,dword ptr [esi]
  00013D98: 41                 inc         ecx
  00013D99: 74 74              je          00013E0F
  00013D9B: 61                 popad
  00013D9C: 63 68 44           arpl        word ptr [eax+44h],bp
  00013D9F: 65 76 69           jbe         00013E0B
  00013DA2: 63 65 42           arpl        word ptr [ebp+42h],sp
  00013DA5: 79 50              jns         00013DF7
  00013DA7: 6F                 outs        dx,dword ptr [esi]
  00013DA8: 69 6E 74 65 72 00  imul        ebp,dword ptr [esi+74h],37007265h
            37
  00013DAF: 03 52 74           add         edx,dword ptr [edx+74h]
  00013DB2: 6C                 ins         byte ptr es:[edi],dx
  00013DB3: 45                 inc         ebp
  00013DB4: 71 75              jno         00013E2B
  00013DB6: 61                 popad
  00013DB7: 6C                 ins         byte ptr es:[edi],dx
  00013DB8: 55                 push        ebp
  00013DB9: 6E                 outs        dx,byte ptr [esi]
  00013DBA: 69 63 6F 64 65 53  imul        esp,dword ptr [ebx+6Fh],74536564h
            74
  00013DC1: 72 69              jb          00013E2C
  00013DC3: 6E                 outs        dx,byte ptr [esi]
  00013DC4: 67 00 C8           add         al,cl
  00013DC7: 03 52 74           add         edx,dword ptr [edx+74h]
  00013DCA: 6C                 ins         byte ptr es:[edi],dx
  00013DCB: 55                 push        ebp
  00013DCC: 70 63              jo          00013E31
  00013DCE: 61                 popad
  00013DCF: 73 65              jae         00013E36
  00013DD1: 55                 push        ebp
  00013DD2: 6E                 outs        dx,byte ptr [esi]
  00013DD3: 69 63 6F 64 65 53  imul        esp,dword ptr [ebx+6Fh],74536564h
            74
  00013DDA: 72 69              jb          00013E45
  00013DDC: 6E                 outs        dx,byte ptr [esi]
  00013DDD: 67 00 00           add         byte ptr [bx+si],al
  00013DE0: 28 01              sub         byte ptr [ecx],al
  00013DE2: 49                 dec         ecx
  00013DE3: 6F                 outs        dx,dword ptr [esi]
  00013DE4: 44                 inc         esp
  00013DE5: 65 74 61           je          00013E49
  00013DE8: 63 68 44           arpl        word ptr [eax+44h],bp
  00013DEB: 65 76 69           jbe         00013E57
  00013DEE: 63 65 00           arpl        word ptr [ebp],sp
  00013DF1: 00 95 01 49 6F 66  add         byte ptr [ebp+666F4901h],dl
  00013DF7: 43                 inc         ebx
  00013DF8: 6F                 outs        dx,dword ptr [esi]
  00013DF9: 6D                 ins         dword ptr es:[edi],dx
  00013DFA: 70 6C              jo          00013E68
  00013DFC: 65 74 65           je          00013E64
  00013DFF: 52                 push        edx
  00013E00: 65 71 75           jno         00013E78
  00013E03: 65 73 74           jae         00013E7A
  00013E06: 00 00              add         byte ptr [eax],al
  00013E08: A6                 cmps        byte ptr [esi],byte ptr es:[edi]
  00013E09: 01 4B 65           add         dword ptr [ebx+65h],ecx
  00013E0C: 43                 inc         ebx
  00013E0D: 6C                 ins         byte ptr es:[edi],dx
  00013E0E: 65 61              popad
  00013E10: 72 45              jb          00013E57
  00013E12: 76 65              jbe         00013E79
  00013E14: 6E                 outs        dx,byte ptr [esi]
  00013E15: 74 00              je          00013E17
  00013E17: 00 F9              add         cl,bh
  00013E19: 01 4B 65           add         dword ptr [ebx+65h],ecx
  00013E1C: 53                 push        ebx
  00013E1D: 65 74 45           je          00013E65
  00013E20: 76 65              jbe         00013E87
  00013E22: 6E                 outs        dx,byte ptr [esi]
  00013E23: 74 00              je          00013E25
  00013E25: 00 68 00           add         byte ptr [eax],ch
  00013E28: 45                 inc         ebp
  00013E29: 78 51              js          00013E7C
  00013E2B: 75 65              jne         00013E92
  00013E2D: 75 65              jne         00013E94
  00013E2F: 57                 push        edi
  00013E30: 6F                 outs        dx,dword ptr [esi]
  00013E31: 72 6B              jb          00013E9E
  00013E33: 49                 dec         ecx
  00013E34: 74 65              je          00013E9B
  00013E36: 6D                 ins         dword ptr es:[edi],dx
  00013E37: 00 2A              add         byte ptr [edx],ch
  00013E39: 00 44 62 67        add         byte ptr [edx+67h],al
  00013E3D: 42                 inc         edx
  00013E3E: 72 65              jb          00013EA5
  00013E40: 61                 popad
  00013E41: 6B 50 6F 69        imul        edx,dword ptr [eax+6Fh],69h
  00013E45: 6E                 outs        dx,byte ptr [esi]
  00013E46: 74 00              je          00013E48
  00013E48: 6E                 outs        dx,byte ptr [esi]
  00013E49: 74 6F              je          00013EBA
  00013E4B: 73 6B              jae         00013EB8
  00013E4D: 72 6E              jb          00013EBD
  00013E4F: 6C                 ins         byte ptr es:[edi],dx
  00013E50: 2E
  00013E51: 65 78 65           js          00013EB9
  00013E54: 00 00              add         byte ptr [eax],al
  00013E56: 52                 push        edx
  00013E57: 00 4B 66           add         byte ptr [ebx+66h],cl
  00013E5A: 52                 push        edx
  00013E5B: 65 6C              ins         byte ptr es:[edi],dx
  00013E5D: 65 61              popad
  00013E5F: 73 65              jae         00013EC6
  00013E61: 53                 push        ebx
  00013E62: 70 69              jo          00013ECD
  00013E64: 6E                 outs        dx,byte ptr [esi]
  00013E65: 4C                 dec         esp
  00013E66: 6F                 outs        dx,dword ptr [esi]
  00013E67: 63 6B 00           arpl        word ptr [ebx],bp
  00013E6A: 4F                 dec         edi
  00013E6B: 00 4B 66           add         byte ptr [ebx+66h],cl
  00013E6E: 41                 inc         ecx
  00013E6F: 63 71 75           arpl        word ptr [ecx+75h],si
  00013E72: 69 72 65 53 70 69  imul        esi,dword ptr [edx+65h],6E697053h
            6E
  00013E79: 4C                 dec         esp
  00013E7A: 6F                 outs        dx,dword ptr [esi]
  00013E7B: 63 6B 00           arpl        word ptr [ebx],bp
  00013E7E: 48                 dec         eax
  00013E7F: 41                 inc         ecx
  00013E80: 4C                 dec         esp
  00013E81: 2E
  00013E82: 64 6C              ins         byte ptr es:[edi],dx
  00013E84: 6C                 ins         byte ptr es:[edi],dx
  00013E85: 00

  Section contains the following imports:

    ntoskrnl.exe
                 132CC Import Address Table
                 13A28 Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                  418 ZwClose
                  127 IoDeleteSymbolicLink
                  165 IoRegisterFsRegistrationChange
                  121 IoCreateSymbolicLink
                  11B IoCreateDevice
                  364 RtlInitUnicodeString
                   50 ExInitializeResourceLite
                  47A _except_handler3
                  394 RtlQueryRegistryValues
                  350 RtlFreeUnicodeString
                  212 KeWaitForSingleObject
                  194 IofCallDriver
                  10B IoBuildDeviceIoControlRequest
                  1C2 KeInitializeEvent
                  1D2 KeLeaveCriticalRegion
                   41 ExDeleteResourceLite
                  125 IoDeleteDevice
                   32 ExAcquireResourceExclusiveLite
                  1AD KeEnterCriticalRegion
                   47 ExFreePool
                   3A ExAllocatePoolWithTag
                  4B8 wcslen
                  4B6 wcscpy
                  4AD swprintf
                  144 IoGetRelatedDeviceObject
                  1C8 KeInitializeSpinLock
                  433 ZwMakeTemporaryObject
                  41B ZwCreateDirectoryObject
                   72 ExReleaseResourceForThreadLite
                  1B2 KeGetCurrentThread
                  108 IoAttachDeviceByPointer
                  337 RtlEqualUnicodeString
                  3C8 RtlUpcaseUnicodeString
                  128 IoDetachDevice
                  195 IofCompleteRequest
                  1A6 KeClearEvent
                  1F9 KeSetEvent
                   68 ExQueueWorkItem
                   2A DbgBreakPoint
                  163 IoRegisterDriverReinitialization

    HAL.dll
                 132C0 Import Address Table
                 13A1C Import Name Table
                     0 time date stamp
                     0 Index of first forwarder reference

                   4F KfAcquireSpinLock
                   52 KfReleaseSpinLock

SECTION HEADER #5
   .rsrc name
     350 virtual size
    3EA0 virtual address (00013EA0 to 000141EF)
     360 size of raw data
    3EA0 file pointer to raw data (00003EA0 to 000041FF)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
42000040 flags
         Initialized Data
         Discardable
         Read Only

SECTION HEADER #6
  .reloc name
     482 virtual size
    4200 virtual address (00014200 to 00014681)
     4A0 size of raw data
    4200 file pointer to raw data (00004200 to 0000469F)
       0 file pointer to relocation table
       0 file pointer to line numbers
       0 number of relocations
       0 number of line numbers
42000040 flags
         Initialized Data
         Discardable
         Read Only

  Summary

         300 .data
         420 .rdata
         4A0 .reloc
         360 .rsrc
        3000 .text
         4C0 INIT
