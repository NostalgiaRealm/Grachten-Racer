/* GENERATED: output of Ghidra 12.1.4's decompiler for softdrv2.dll, not hand-written source and not compilable as is.
   Function names come from scripts/names/ (ours, see functions.tsv); variable names and types are the decompiler's.
   Check a detail against disassembly.asm before relying on it. */

// 0x10001000 Cpu_HasMMX

/* WARNING: Removing unreachable block (ram,0x10001029) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

longlong __fastcall Cpu_HasMMX(undefined4 param_1,uint param_2)

{
  int iVar1;
  byte in_AF;
  byte in_TF;
  byte in_IF;
  byte in_NT;
  byte in_AC;
  byte in_VIF;
  byte in_VIP;
  byte in_ID;
  uint uVar2;
  
  DAT_10021030 = 0;
  _DAT_10021034 = 0;
  uVar2 = (uint)(in_NT & 1) * 0x4000 | (uint)(in_IF & 1) * 0x200 | (uint)(in_TF & 1) * 0x100 | 0x40
          | (uint)(in_AF & 1) * 0x10 | 4 | (uint)(in_ID & 1) * 0x200000 |
          (uint)(in_VIP & 1) * 0x100000 | (uint)(in_VIF & 1) * 0x80000 | (uint)(in_AC & 1) * 0x40000
  ;
  if ((uVar2 ^ 0x200000) != uVar2) {
    DAT_10021030 = 1;
    iVar1 = cpuid_Version_info(1);
    if ((*(uint *)(iVar1 + 8) & 0x10) != 0) {
      _DAT_10021034 = 1;
    }
  }
  return (ulonglong)param_2 << 0x20;
}



// 0x10001050 Cpu_Has3DNow

undefined8 __fastcall Cpu_Has3DNow(undefined4 param_1,uint param_2)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  uint extraout_EDX;
  ulonglong uVar2;
  char local_10 [16];
  
  Cpu_IdAll(param_1,param_2,0,(undefined4 *)local_10);
  iVar1 = _strncmp(local_10,s_AuthenticAMD_10021038,0xc);
  uVar2 = CONCAT44(extraout_EDX,iVar1);
  if (iVar1 == 0) {
    uVar2 = Cpu_IdEax(extraout_ECX,extraout_EDX,-0x80000000);
    if ((int)uVar2 != 0) {
      uVar2 = Cpu_IdEdx(extraout_ECX_00,(uint)(uVar2 >> 0x20),-0x7fffffff);
      if ((uVar2 & 0x800000) != 0) {
        return CONCAT44((int)(uVar2 >> 0x20),1);
      }
    }
  }
  return uVar2 & 0xffffffff00000000;
}



// 0x100010b0 Cpu_IdEax

ulonglong __fastcall Cpu_IdEax(undefined4 param_1,uint param_2,int param_3)

{
  undefined4 *puVar1;
  ulonglong uVar2;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_10020130;
  puStack_10 = &LAB_10018920;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  uVar2 = Cpu_HasMMX(param_1,param_2);
  if (DAT_10021030 != 0) {
    if (param_3 == 0) {
      puVar1 = (undefined4 *)cpuid_basic_info(0);
    }
    else if (param_3 == 1) {
      puVar1 = (undefined4 *)cpuid_Version_info(1);
    }
    else if (param_3 == 2) {
      puVar1 = (undefined4 *)cpuid_cache_tlb_info(2);
    }
    else if (param_3 == 3) {
      puVar1 = (undefined4 *)cpuid_serial_info(3);
    }
    else if (param_3 == 4) {
      puVar1 = (undefined4 *)cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_3 == 5) {
      puVar1 = (undefined4 *)cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_3 == 6) {
      puVar1 = (undefined4 *)cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_3 == 7) {
      puVar1 = (undefined4 *)cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_3 == 9) {
      puVar1 = (undefined4 *)cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_3 == 10) {
      puVar1 = (undefined4 *)cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_3 == 0xb) {
      puVar1 = (undefined4 *)cpuid_Extended_Topology_info(0xb);
    }
    else if (param_3 == 0xd) {
      puVar1 = (undefined4 *)cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_3 == 0xf) {
      puVar1 = (undefined4 *)cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_3 == -0x7ffffffe) {
      puVar1 = (undefined4 *)cpuid_brand_part1_info(0x80000002);
    }
    else if (param_3 == -0x7ffffffd) {
      puVar1 = (undefined4 *)cpuid_brand_part2_info(0x80000003);
    }
    else if (param_3 == -0x7ffffffc) {
      puVar1 = (undefined4 *)cpuid_brand_part3_info(0x80000004);
    }
    else {
      puVar1 = (undefined4 *)cpuid(param_3);
    }
    ExceptionList = local_14;
    return CONCAT44(puVar1[2],*puVar1);
  }
  ExceptionList = local_14;
  return uVar2 & 0xffffffff00000000;
}



// 0x10001130 Cpu_IdEdx

ulonglong __fastcall Cpu_IdEdx(undefined4 param_1,uint param_2,int param_3)

{
  int iVar1;
  ulonglong uVar2;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_10020140;
  puStack_10 = &LAB_10018920;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  uVar2 = Cpu_HasMMX(param_1,param_2);
  if (DAT_10021030 != 0) {
    if (param_3 == 0) {
      iVar1 = cpuid_basic_info(0);
    }
    else if (param_3 == 1) {
      iVar1 = cpuid_Version_info(1);
    }
    else if (param_3 == 2) {
      iVar1 = cpuid_cache_tlb_info(2);
    }
    else if (param_3 == 3) {
      iVar1 = cpuid_serial_info(3);
    }
    else if (param_3 == 4) {
      iVar1 = cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_3 == 5) {
      iVar1 = cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_3 == 6) {
      iVar1 = cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_3 == 7) {
      iVar1 = cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_3 == 9) {
      iVar1 = cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_3 == 10) {
      iVar1 = cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_3 == 0xb) {
      iVar1 = cpuid_Extended_Topology_info(0xb);
    }
    else if (param_3 == 0xd) {
      iVar1 = cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_3 == 0xf) {
      iVar1 = cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_3 == -0x7ffffffe) {
      iVar1 = cpuid_brand_part1_info(0x80000002);
    }
    else if (param_3 == -0x7ffffffd) {
      iVar1 = cpuid_brand_part2_info(0x80000003);
    }
    else if (param_3 == -0x7ffffffc) {
      iVar1 = cpuid_brand_part3_info(0x80000004);
    }
    else {
      iVar1 = cpuid(param_3);
    }
    ExceptionList = local_14;
    return CONCAT44(*(undefined4 *)(iVar1 + 8),*(undefined4 *)(iVar1 + 8));
  }
  ExceptionList = local_14;
  return uVar2 & 0xffffffff00000000;
}



// 0x100011b0 Cpu_IdAll

ulonglong __fastcall Cpu_IdAll(undefined4 param_1,uint param_2,int param_3,undefined4 *param_4)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  ulonglong uVar5;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_10020150;
  puStack_10 = &LAB_10018920;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  uVar5 = Cpu_HasMMX(param_1,param_2);
  if (DAT_10021030 != 0) {
    if (param_3 == 0) {
      puVar1 = (undefined4 *)cpuid_basic_info(0);
    }
    else if (param_3 == 1) {
      puVar1 = (undefined4 *)cpuid_Version_info(1);
    }
    else if (param_3 == 2) {
      puVar1 = (undefined4 *)cpuid_cache_tlb_info(2);
    }
    else if (param_3 == 3) {
      puVar1 = (undefined4 *)cpuid_serial_info(3);
    }
    else if (param_3 == 4) {
      puVar1 = (undefined4 *)cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_3 == 5) {
      puVar1 = (undefined4 *)cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_3 == 6) {
      puVar1 = (undefined4 *)cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_3 == 7) {
      puVar1 = (undefined4 *)cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_3 == 9) {
      puVar1 = (undefined4 *)cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_3 == 10) {
      puVar1 = (undefined4 *)cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_3 == 0xb) {
      puVar1 = (undefined4 *)cpuid_Extended_Topology_info(0xb);
    }
    else if (param_3 == 0xd) {
      puVar1 = (undefined4 *)cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_3 == 0xf) {
      puVar1 = (undefined4 *)cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_3 == -0x7ffffffe) {
      puVar1 = (undefined4 *)cpuid_brand_part1_info(0x80000002);
    }
    else if (param_3 == -0x7ffffffd) {
      puVar1 = (undefined4 *)cpuid_brand_part2_info(0x80000003);
    }
    else if (param_3 == -0x7ffffffc) {
      puVar1 = (undefined4 *)cpuid_brand_part3_info(0x80000004);
    }
    else {
      puVar1 = (undefined4 *)cpuid(param_3);
    }
    uVar2 = *puVar1;
    uVar4 = puVar1[2];
    uVar3 = puVar1[3];
    *param_4 = puVar1[1];
    param_4[1] = uVar4;
    param_4[2] = uVar3;
    ExceptionList = local_14;
    return CONCAT44(uVar4,uVar2);
  }
  ExceptionList = local_14;
  return uVar5 & 0xffffffff00000000;
}



// 0x10001240 Cpu_DetectMMX

undefined8 __fastcall Cpu_DetectMMX(undefined4 param_1,uint param_2)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 uVar2;
  uint extraout_EDX;
  uint uVar3;
  uint extraout_EDX_00;
  ulonglong uVar4;
  char local_10 [16];
  
  Cpu_IdAll(param_1,param_2,0,(undefined4 *)local_10);
  iVar1 = _strncmp(local_10,s_AuthenticAMD_10021038,0xc);
  if (iVar1 == 0) {
    uVar4 = Cpu_IdEax(extraout_ECX,extraout_EDX,-0x80000000);
    uVar3 = (uint)(uVar4 >> 0x20);
    if ((int)uVar4 == 0) goto LAB_100012b1;
    iVar1 = -0x7fffffff;
    uVar2 = extraout_ECX_00;
  }
  else {
    iVar1 = _strncmp(local_10,s_GenuineIntel_10021048,0xc);
    uVar4 = CONCAT44(extraout_EDX_00,iVar1);
    if (iVar1 != 0) goto LAB_100012b1;
    iVar1 = 1;
    uVar2 = extraout_ECX_01;
    uVar3 = extraout_EDX_00;
  }
  uVar4 = Cpu_IdEdx(uVar2,uVar3,iVar1);
  if ((uVar4 & 0x800000) != 0) {
    return CONCAT44((int)(uVar4 >> 0x20),1);
  }
LAB_100012b1:
  return uVar4 & 0xffffffff00000000;
}



// 0x100012c0 DDrawDisplay_GetInfo

void __cdecl
DDrawDisplay_GetInfo(int param_1,undefined4 *param_2,undefined4 *param_3,undefined4 *param_4,
            undefined4 *param_5)

{
  *param_2 = *(undefined4 *)(param_1 + 0x14);
  *param_3 = *(undefined4 *)(param_1 + 0x18);
  *param_4 = *(undefined4 *)(param_1 + 0x1c);
  *param_5 = *(undefined4 *)(param_1 + 0x20);
  return;
}



// 0x100012f0 DDrawDisplay_Destroy

void __cdecl DDrawDisplay_Destroy(undefined4 *param_1)

{
  int *piVar1;
  int *piVar2;
  
  piVar1 = (int *)*param_1;
  if (piVar1[10] == 1) {
    DDrawDisplay_Unlock(piVar1);
  }
  if ((*(byte *)(piVar1 + 8) & 0x40) == 0) {
    piVar2 = (int *)piVar1[3];
    if (piVar2 == (int *)0x0) goto LAB_10001321;
    (**(code **)(*piVar2 + 8))(piVar2);
  }
  piVar1[3] = 0;
LAB_10001321:
  piVar2 = (int *)piVar1[2];
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 8))(piVar2);
    piVar1[2] = 0;
  }
  DDrawDisplay_ReleaseDirectDraw(piVar1);
  sub_100189f8((undefined *)piVar1);
  *param_1 = 0;
  return;
}



// 0x10001350 DDrawDisplay_ReleaseDirectDraw

void __cdecl DDrawDisplay_ReleaseDirectDraw(int *param_1)

{
  int *piVar1;
  
  piVar1 = (int *)*param_1;
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 8))(piVar1);
    *param_1 = 0;
  }
  if ((HMODULE)param_1[1] != (HMODULE)0x0) {
    FreeLibrary((HMODULE)param_1[1]);
    param_1[1] = 0;
  }
  return;
}



// 0x10001380 DDrawDisplay_Lock

undefined4 __cdecl DDrawDisplay_Lock(undefined4 *param_1)

{
  bool bVar1;
  int iVar2;
  undefined3 extraout_var;
  undefined4 *unaff_retaddr;
  undefined4 *puStack_94;
  undefined1 auStack_84 [8];
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  undefined4 local_70;
  undefined4 uStack_60;
  
  if (param_1[4] == 0) {
    return 1;
  }
  if (param_1[10] == 0) {
    puStack_94 = &local_7c;
    local_7c = 0x7c;
    local_78 = 6;
    local_74 = 0;
    local_70 = 0;
    (**(code **)(*(int *)param_1[3] + 0x58))((int *)param_1[3]);
    puStack_94 = (undefined4 *)0x0;
    do {
      while( true ) {
        iVar2 = (**(code **)(*(int *)param_1[3] + 100))
                          ((int *)param_1[3],&puStack_94,auStack_84,0,0);
        if (iVar2 == 0) {
          *unaff_retaddr = uStack_60;
          *param_1 = local_74;
          param_1[10] = 1;
          param_1[0xb] = *unaff_retaddr;
          param_1[0xc] = *param_1;
          return 1;
        }
        if (iVar2 != -0x7789fe3e) break;
        bVar1 = DDrawDisplay_RestoreMode(param_1);
        if (CONCAT31(extraout_var,bVar1) == 0) {
          return 0;
        }
      }
    } while (iVar2 == -0x7789fde4);
  }
  return 0;
}



// 0x10001480 DDrawDisplay_RestoreMode

bool __cdecl DDrawDisplay_RestoreMode(undefined4 *param_1)

{
  int iVar1;
  
  iVar1 = (**(code **)(*(int *)*param_1 + 0x50))((int *)*param_1,param_1[9],0x11);
  if (iVar1 != 0) {
    return false;
  }
  iVar1 = (**(code **)(*(int *)*param_1 + 0x54))
                    ((int *)*param_1,param_1[5],param_1[6],param_1[7],0,0);
  if (iVar1 != 0) {
    return false;
  }
  iVar1 = (**(code **)(*(int *)*param_1 + 100))((int *)*param_1);
  return (bool)('\x01' - (iVar1 != 0));
}



// 0x100014d0 DDrawDisplay_Unlock

undefined4 __cdecl DDrawDisplay_Unlock(undefined4 *param_1)

{
  bool bVar1;
  int iVar2;
  undefined3 extraout_var;
  
  if (param_1[4] == 0) {
    return 1;
  }
  if (param_1[10] == 1) {
    param_1[10] = 0;
    do {
      while( true ) {
        iVar2 = (**(code **)(*(int *)param_1[3] + 0x80))((int *)param_1[3],0);
        if (iVar2 == 0) {
          param_1[10] = 0;
          return 1;
        }
        if (iVar2 != -0x7789fe3e) break;
        bVar1 = DDrawDisplay_RestoreMode(param_1);
        if (CONCAT31(extraout_var,bVar1) == 0) {
          return 0;
        }
      }
    } while (iVar2 == -0x7789fde4);
  }
  return 0;
}



// 0x10001530 DDrawDisplay_BlitOrFlip

undefined4 __cdecl DDrawDisplay_BlitOrFlip(undefined4 *param_1)

{
  uint uVar1;
  bool bVar2;
  int iVar3;
  undefined3 extraout_var;
  undefined3 extraout_var_00;
  undefined3 extraout_var_01;
  undefined1 *puStack_84;
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  undefined4 local_70;
  
  puStack_84 = (undefined1 *)&local_7c;
  if (param_1[4] == 0) {
    return 1;
  }
  local_7c = 0x7c;
  local_78 = 6;
  local_74 = 0;
  local_70 = 0;
  (**(code **)(*(int *)param_1[3] + 0x58))((int *)param_1[3]);
  puStack_84 = (undefined1 *)0x7c;
  local_7c = 0;
  local_78 = 0;
  (**(code **)(*(int *)param_1[2] + 0x58))((int *)param_1[2],&puStack_84);
  uVar1 = param_1[8];
  if (((uVar1 & 2) == 0) || ((uVar1 & 0x10) == 0)) {
    if ((uVar1 & 0x40) == 0) {
      do {
        while( true ) {
          iVar3 = (**(code **)(*(int *)param_1[2] + 0x14))
                            ((int *)param_1[2],0,param_1[3],0,0x1000000,0);
          if (iVar3 == 0) {
            return 1;
          }
          if (iVar3 != -0x7789fe3e) break;
          bVar2 = DDrawDisplay_RestoreMode(param_1);
          if (CONCAT31(extraout_var_01,bVar2) == 0) {
            return 0;
          }
        }
      } while (iVar3 == -0x7789fde4);
    }
    else {
      do {
        while( true ) {
          iVar3 = (**(code **)(*(int *)param_1[2] + 0x2c))((int *)param_1[2],param_1[3],8);
          if (iVar3 == 0) {
            return 1;
          }
          if (iVar3 != -0x7789fe3e) break;
          bVar2 = DDrawDisplay_RestoreMode(param_1);
          if (CONCAT31(extraout_var_00,bVar2) == 0) {
            return 0;
          }
        }
      } while (iVar3 == -0x7789fde4);
    }
  }
  else {
    do {
      while( true ) {
        iVar3 = (**(code **)(*(int *)param_1[2] + 0x1c))((int *)param_1[2],0,0,param_1[3],0,0);
        if (iVar3 == 0) {
          return 1;
        }
        if (iVar3 != -0x7789fe3e) break;
        bVar2 = DDrawDisplay_RestoreMode(param_1);
        if (CONCAT31(extraout_var,bVar2) == 0) {
          return 0;
        }
      }
    } while (iVar3 == -0x7789fde4);
  }
  return 0;
}



// 0x10001670 DDrawDisplay_Create

int * __cdecl DDrawDisplay_Create(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  
  piVar1 = _malloc(0x34);
  if (piVar1 == (int *)0x0) {
    return (int *)0x0;
  }
  piVar3 = piVar1;
  for (iVar2 = 0xd; iVar2 != 0; iVar2 = iVar2 + -1) {
    *piVar3 = 0;
    piVar3 = piVar3 + 1;
  }
  iVar2 = DDrawDisplay_LoadDirectDraw(piVar1);
  if (iVar2 != 0) {
    piVar1[9] = param_1;
    piVar1[4] = 0;
    iVar2 = (**(code **)(*(int *)*piVar1 + 0x50))((int *)*piVar1,param_1,0x11);
    if (iVar2 == 0) {
      iVar2 = DDrawDisplay_CreateSurfaces(piVar1,param_2,param_3,param_4);
      if (iVar2 != 0) {
        return piVar1;
      }
    }
  }
  DDrawDisplay_ReleaseDirectDraw(piVar1);
  sub_100189f8((undefined *)piVar1);
  return (int *)0x0;
}



// 0x10001700 DDrawDisplay_LoadDirectDraw

undefined4 __cdecl DDrawDisplay_LoadDirectDraw(int *param_1)

{
  HMODULE hModule;
  FARPROC pFVar1;
  int iVar2;
  int *local_4;
  
  local_4 = (int *)0x0;
  param_1[1] = 0;
  *param_1 = 0;
  hModule = LoadLibraryA(s_ddraw_dll_1002106c);
  param_1[1] = (int)hModule;
  if (hModule != (HMODULE)0x0) {
    pFVar1 = GetProcAddress(hModule,s_DirectDrawCreate_10021058);
    if (pFVar1 != (FARPROC)0x0) {
      iVar2 = (*pFVar1)(0,&local_4,0);
      if (iVar2 == 0) {
        if (local_4 == (int *)0x0) goto LAB_1000178b;
        iVar2 = (**(code **)*local_4)(local_4,&DAT_100201b0,param_1);
        if (iVar2 == 0) {
          (**(code **)(*local_4 + 8))(local_4);
          return 1;
        }
      }
    }
  }
  if (local_4 != (int *)0x0) {
    (**(code **)(*local_4 + 8))(local_4);
    local_4 = (int *)0x0;
  }
LAB_1000178b:
  DDrawDisplay_ReleaseDirectDraw(param_1);
  return 0;
}



// 0x100017a0 DDrawDisplay_CreateSurfaces

undefined4 __cdecl
DDrawDisplay_CreateSurfaces(undefined4 *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int *piVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  int *piStack_b8;
  undefined4 uStack_b4;
  undefined4 uStack_b0;
  undefined4 uStack_ac;
  uint auStack_a8 [2];
  uint uStack_4;
  
  piStack_b8 = (int *)*param_1;
  auStack_a8[1] = 0;
  auStack_a8[0] = 0;
  uStack_ac = param_4;
  param_1[8] = 0;
  uStack_b0 = param_3;
  uStack_b4 = param_2;
  (**(code **)(*piStack_b8 + 0x54))();
  param_1[6] = param_3;
  param_1[5] = param_2;
  param_1[7] = param_4;
  if ((uStack_4 & 0x400) != 0) goto LAB_100019b1;
  puVar4 = (undefined4 *)&stack0xffffff6c;
  for (iVar3 = 0x1f; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  iVar3 = (**(code **)(*(int *)*param_1 + 0x18))((int *)*param_1,&stack0xffffff6c,param_1 + 2,0);
  if (iVar3 == 0) {
    puVar4 = (undefined4 *)&stack0xffffff6c;
    for (iVar3 = 0x1f; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    iVar3 = (**(code **)(*(int *)*param_1 + 0x18))((int *)*param_1,&stack0xffffff6c,param_1 + 3,0);
    if (iVar3 != 0) goto LAB_100019b1;
    auStack_a8[0] = 0;
    auStack_a8[1] = 0;
    (**(code **)(*(int *)param_1[2] + 0x38))((int *)param_1[2],auStack_a8);
    if ((auStack_a8[0] & 0x4000) == 0) goto LAB_100019b1;
    piVar1 = (int *)param_1[3];
    auStack_a8[0] = 0;
    auStack_a8[1] = 0;
    (**(code **)(*piVar1 + 0x38))(piVar1,auStack_a8);
    if ((auStack_a8[0] & 0x4000) == 0) goto LAB_100019b1;
    uVar2 = param_1[8];
    param_1[8] = uVar2 | 2;
    if ((uStack_4 & 0x200) != 0) goto LAB_100019b1;
    uVar2 = uVar2 | 0x12;
  }
  else {
    if (((param_1[8] & 2) != 0) || ((param_1[8] & 0x200) != 0)) goto LAB_100019b1;
    piVar1 = (int *)param_1[3];
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
    }
    piVar1 = (int *)param_1[2];
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
    }
    puVar4 = (undefined4 *)&stack0xffffff6c;
    for (iVar3 = 0x1f; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    iVar3 = (**(code **)(*(int *)*param_1 + 0x18))((int *)*param_1,&stack0xffffff6c,param_1 + 2,0);
    if (iVar3 != 0) goto LAB_100019b1;
    puVar4 = (undefined4 *)&stack0xffffff6c;
    for (iVar3 = 0x1f; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    iVar3 = (**(code **)(*(int *)*param_1 + 0x18))((int *)*param_1,&stack0xffffff6c,param_1 + 3,0);
    if (iVar3 != 0) goto LAB_100019b1;
    uVar2 = param_1[8] | 0x21;
  }
  param_1[8] = uVar2;
LAB_100019b1:
  if (((uStack_4 & 0x400) != 0) || (param_1[3] == 0)) {
    piVar1 = (int *)param_1[3];
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
    }
    piVar1 = (int *)param_1[2];
    if (piVar1 != (int *)0x0) {
      (**(code **)(*piVar1 + 8))(piVar1);
    }
    puVar4 = (undefined4 *)&stack0xffffff6c;
    for (iVar3 = 0x1f; iVar3 != 0; iVar3 = iVar3 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    iVar3 = (**(code **)(*(int *)*param_1 + 0x18))((int *)*param_1,&stack0xffffff6c,param_1 + 2,0);
    if (iVar3 == 0) {
      piVar1 = (int *)param_1[2];
      uStack_b4 = 0;
      piStack_b8 = (int *)0x4;
      uStack_b0 = 0;
      uStack_ac = 0;
      iVar3 = (**(code **)(*piVar1 + 0x30))(piVar1,&piStack_b8,param_1 + 3);
      if (iVar3 != 0) {
        return 0;
      }
      param_1[8] = param_1[8] | 0x41;
    }
  }
  return 1;
}



// 0x10001a80 DDrawDisplay_GetPixelFormat

/* WARNING: Removing unreachable block (ram,0x10001aa4) */

undefined4 __cdecl
DDrawDisplay_GetPixelFormat(int *param_1,uint *param_2,int *param_3,int *param_4,uint *param_5,int *param_6,
            int *param_7,uint *param_8,int *param_9)

{
  int iVar1;
  uint uVar2;
  uint *unaff_retaddr;
  uint uStack_1c;
  uint uStack_18;
  uint uStack_14;
  uint uStack_10;
  
  (**(code **)(*(int *)param_1[2] + 0x54))((int *)param_1[2]);
  *unaff_retaddr = uStack_1c >> 3;
  *param_2 = uStack_18;
  *param_5 = uStack_14;
  *param_8 = uStack_10;
  iVar1 = 0;
  for (uVar2 = uStack_18; (uVar2 & 1) == 0; uVar2 = uVar2 >> 1) {
    iVar1 = iVar1 + 1;
  }
  *param_1 = iVar1;
  iVar1 = 0;
  for (uVar2 = uStack_14; (uVar2 & 1) == 0; uVar2 = uVar2 >> 1) {
    iVar1 = iVar1 + 1;
  }
  *param_4 = iVar1;
  iVar1 = 0;
  for (uVar2 = uStack_10; (uVar2 & 1) == 0; uVar2 = uVar2 >> 1) {
    iVar1 = iVar1 + 1;
  }
  *param_7 = iVar1;
  uVar2 = uStack_18 >> ((byte)*param_1 & 0x1f);
  *param_3 = 0;
  for (; uVar2 != 0; uVar2 = uVar2 >> 1) {
    *param_3 = *param_3 + 1;
  }
  uVar2 = uStack_14 >> ((byte)*param_4 & 0x1f);
  *param_6 = 0;
  for (; uVar2 != 0; uVar2 = uVar2 >> 1) {
    *param_6 = *param_6 + 1;
  }
  uVar2 = uStack_10 >> ((byte)*param_7 & 0x1f);
  *param_9 = 0;
  for (; uVar2 != 0; uVar2 = uVar2 >> 1) {
    *param_9 = *param_9 + 1;
  }
  return 1;
}



// 0x10001b90 DDrawDisplay_Clear

undefined4 __cdecl DDrawDisplay_Clear(int param_1)

{
  uint uVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined1 unaff_retaddr;
  int local_7c [31];
  
  if (*(int *)(param_1 + 0x10) == 0) {
    return 0;
  }
  if (*(int *)(param_1 + 0x28) == 0) {
    return 0;
  }
  local_7c[2] = 0;
  local_7c[0] = 0x7c;
  local_7c[3] = 0;
  local_7c[1] = 6;
  (**(code **)(**(int **)(param_1 + 0xc) + 0x58))(*(int **)(param_1 + 0xc),local_7c);
  uVar1 = *(int *)(param_1 + 0x30) * local_7c[0];
  puVar3 = *(undefined4 **)(param_1 + 0x2c);
  for (uVar2 = uVar1 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar3 = CONCAT22(CONCAT11(unaff_retaddr,unaff_retaddr),CONCAT11(unaff_retaddr,unaff_retaddr));
    puVar3 = puVar3 + 1;
  }
  for (uVar1 = uVar1 & 3; uVar1 != 0; uVar1 = uVar1 - 1) {
    *(undefined1 *)puVar3 = unaff_retaddr;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
  return 1;
}



// 0x10001c30 DDrawDisplay_SetActive

undefined4 __cdecl DDrawDisplay_SetActive(undefined4 *param_1,int param_2)

{
  bool bVar1;
  int iVar2;
  undefined3 extraout_var;
  
  param_1[4] = param_2;
  if (param_2 != 0) {
    iVar2 = (**(code **)(*(int *)param_1[2] + 0x60))((int *)param_1[2]);
    if (iVar2 == -0x7789fe3e) {
      bVar1 = DDrawDisplay_RestoreMode(param_1);
      if (CONCAT31(extraout_var,bVar1) == 0) {
        return 0;
      }
      ShowWindow((HWND)param_1[9],1);
    }
  }
  return 1;
}



// 0x10001c80 DDrawDisplay_EnumModes

undefined4 DDrawDisplay_EnumModes(void)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  int *piVar5;
  int aiStack_450 [2];
  undefined1 *puStack_448;
  int *piStack_43c;
  int *local_430;
  undefined4 local_42c;
  int local_428 [125];
  char acStack_234 [556];
  char *pcStack_8;
  uint uStack_4;
  
  local_430 = (int *)0x0;
  local_42c = 0;
  piStack_43c = (int *)0x10001ca1;
  iVar2 = DDrawDisplay_LoadDirectDraw((int *)&local_430);
  if (iVar2 == 0) {
    return 0;
  }
  piStack_43c = local_428;
  piVar5 = local_428;
  for (iVar2 = 0x10a; iVar2 != 0; iVar2 = iVar2 + -1) {
    *piVar5 = 0;
    piVar5 = piVar5 + 1;
  }
  iVar2 = (**(code **)(*local_430 + 0x6c))();
  if (iVar2 == 0) {
    uVar3 = 0xffffffff;
    pcVar4 = acStack_234;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      cVar1 = *pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (cVar1 != '\0');
    if (~uVar3 + 0x17 < uStack_4) {
      pcVar4 = s_Software__Full_Screen__10021078;
      for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
        *(undefined4 *)pcStack_8 = *(undefined4 *)pcVar4;
        pcVar4 = pcVar4 + 4;
        pcStack_8 = pcStack_8 + 4;
      }
      puStack_448 = &LAB_10001d50;
      *pcStack_8 = *pcVar4;
      aiStack_450[0] = 0;
      (**(code **)(*piStack_43c + 0x20))(piStack_43c,0);
      DDrawDisplay_ReleaseDirectDraw(aiStack_450);
      return 1;
    }
  }
  puStack_448 = (undefined1 *)0x10001cf8;
  DDrawDisplay_ReleaseDirectDraw((int *)&piStack_43c);
  return 0;
}



// 0x10001d80 DIBDisplay_GetInfo

void __cdecl
DIBDisplay_GetInfo(int param_1,undefined4 *param_2,undefined4 *param_3,undefined4 *param_4,
            undefined4 *param_5)

{
  *param_2 = *(undefined4 *)(param_1 + 0x10);
  *param_3 = *(undefined4 *)(param_1 + 0x14);
  *param_4 = *(undefined4 *)(param_1 + 8);
  *param_5 = *(undefined4 *)(param_1 + 0x18);
  return;
}



// 0x10001db0 DIBDisplay_EnumModes

bool __cdecl DIBDisplay_EnumModes(undefined4 *param_1,uint param_2,int param_3)

{
  int iVar1;
  
  if (param_2 < 0x12) {
    return false;
  }
  *param_1 = s_Software__Window__10021094._0_4_;
  param_1[1] = s_Software__Window__10021094._4_4_;
  param_1[2] = s_Software__Window__10021094._8_4_;
  param_1[3] = s_Software__Window__10021094._12_4_;
  *(undefined2 *)(param_1 + 4) = s_Software__Window__10021094._16_2_;
  iVar1 = ModeList_Add(param_3,0xffffffff,0xffffffff,0x10,0);
  return iVar1 != 0;
}



// 0x10001e10 DIBDisplay_Blit

undefined4 __cdecl DIBDisplay_Blit(undefined4 *param_1)

{
  HDC hdc;
  int iVar1;
  
  hdc = GetDC((HWND)*param_1);
  if (hdc == (HDC)0x0) {
    return 0;
  }
  iVar1 = SetStretchBltMode(hdc,3);
  if (iVar1 == 0) {
    return 0;
  }
  StretchDIBits(hdc,0,0,param_1[4],param_1[5],0,0,param_1[4],param_1[5],(void *)param_1[0xc],
                (BITMAPINFO *)param_1[10],0,0xcc0020);
  ReleaseDC((HWND)*param_1,hdc);
  return 1;
}



// 0x10001e80 DIBDisplay_Clear

undefined4 __cdecl DIBDisplay_Clear(int param_1,int param_2)

{
  undefined2 uVar1;
  uint uVar2;
  uint uVar3;
  undefined4 *puVar4;
  
  if (*(int *)(param_1 + 4) == 0) {
    return 0;
  }
  if (param_2 == 0) {
    uVar2 = *(int *)(param_1 + 0x14) * *(int *)(param_1 + 0xc);
    puVar4 = *(undefined4 **)(param_1 + 0x30);
    for (uVar3 = uVar2 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
      *(undefined1 *)puVar4 = 0;
      puVar4 = (undefined4 *)((int)puVar4 + 1);
    }
    return 1;
  }
  uVar3 = *(int *)(param_1 + 0x14) * *(int *)(param_1 + 0x10);
  if (0 < (int)uVar3) {
    uVar1 = (undefined2)param_2;
    puVar4 = *(undefined4 **)(param_1 + 0x30);
    for (uVar2 = uVar3 >> 1; uVar2 != 0; uVar2 = uVar2 - 1) {
      *puVar4 = CONCAT22(uVar1,uVar1);
      puVar4 = puVar4 + 1;
    }
    for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
      *(undefined2 *)puVar4 = uVar1;
      puVar4 = (undefined4 *)((int)puVar4 + 2);
    }
  }
  return 1;
}



// 0x10001ee0 DIBDisplay_Create

undefined4 * __cdecl DIBDisplay_Create(HWND param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  bool bVar1;
  BOOL BVar2;
  undefined3 extraout_var;
  undefined4 *local_14;
  tagRECT local_10;
  
  local_14 = _malloc(0x34);
  if (local_14 == (undefined4 *)0x0) {
    return (undefined4 *)0x0;
  }
  BVar2 = GetClientRect(param_1,&local_10);
  if (BVar2 == 0) {
    return (undefined4 *)0x0;
  }
  local_14[4] = (local_10.right - local_10.left) + 3U & 0xfffffffc;
  local_14[5] = local_10.bottom - local_10.top;
  if ((int)local_14[4] < 1) {
    return (undefined4 *)0x0;
  }
  if ((int)local_14[5] < 1) {
    return (undefined4 *)0x0;
  }
  local_14[1] = 0;
  local_14[2] = param_4;
  local_14[3] = ((int)(local_14[2] + ((int)local_14[2] >> 0x1f & 7U)) >> 3) * local_14[4];
  *local_14 = param_1;
  local_14[10] = 0;
  local_14[0xb] = 0;
  local_14[0xc] = 0;
  bVar1 = DIBDisplay_CreateSection(local_14[4],local_14[5],param_4,param_1,(RGBQUAD)(local_14 + 7));
  if (CONCAT31(extraout_var,bVar1) == 0) {
    DIBDisplay_Destroy(&local_14);
    return (undefined4 *)0x0;
  }
  return local_14;
}



// 0x10001fe0 DIBDisplay_CreateSection

bool __cdecl DIBDisplay_CreateSection(undefined4 param_1,int param_2,int param_3,HWND param_4,RGBQUAD param_5)

{
  RGBQUAD RVar1;
  undefined4 *puVar2;
  HDC hdc;
  int iVar3;
  HBITMAP pHVar4;
  int iVar5;
  uint local_8;
  uint local_4;
  
  RVar1 = param_5;
  *(undefined4 *)((int)param_5 + 0x10) = 0;
  *(undefined4 *)((int)param_5 + 0x14) = 0;
  puVar2 = _malloc(0x428);
  *(undefined4 **)((int)RVar1 + 0xc) = puVar2;
  if (puVar2 == (undefined4 *)0x0) {
    return false;
  }
  for (iVar5 = 0x10a; iVar5 != 0; iVar5 = iVar5 + -1) {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
  }
  puVar2 = *(undefined4 **)((int)RVar1 + 0xc);
  puVar2[1] = param_1;
  *puVar2 = 0x28;
  puVar2[2] = -param_2;
  *(undefined2 *)(puVar2 + 3) = 1;
  *(undefined2 *)((int)puVar2 + 0xe) = (undefined2)param_3;
  puVar2[5] = 0;
  puVar2[6] = 0;
  puVar2[7] = 0;
  puVar2[8] = 0;
  puVar2[9] = 0;
  hdc = GetDC(param_4);
  if (hdc == (HDC)0x0) {
    return false;
  }
  iVar5 = GetDeviceCaps(hdc,0xe);
  iVar3 = GetDeviceCaps(hdc,0xc);
  iVar5 = iVar5 * iVar3;
  DIBDisplay_DebugPrint((byte *)s_DIBDisplay__Desktop__d_BPP_100210a8);
  iVar3 = DIBDisplay_GetDesktopFormat(hdc,iVar5,&param_5,&local_8,&local_4);
  if (iVar3 == 0) {
    param_5.rgbBlue = '\0';
    param_5.rgbGreen = 0xf8;
    param_5.rgbRed = '\0';
    param_5.rgbReserved = '\0';
    local_8 = 0x7e0;
    local_4 = 0x1f;
  }
  if (param_3 == 0x10) {
    puVar2[4] = 3;
    if ((iVar5 == 0xf) || (iVar5 == 0x10)) {
      *(RGBQUAD *)RVar1 = param_5;
      *(uint *)((int)RVar1 + 4) = local_8;
      *(uint *)((int)RVar1 + 8) = local_4;
    }
    else {
      *(undefined4 *)RVar1 = 0xf800;
      *(undefined4 *)((int)RVar1 + 4) = 0x7e0;
      *(undefined4 *)((int)RVar1 + 8) = 0x1f;
    }
  }
  else if (param_3 == 0x18) {
    puVar2[4] = 3;
    *(undefined4 *)RVar1 = 0xff0000;
    *(undefined4 *)((int)RVar1 + 4) = 0xff00;
    *(undefined4 *)((int)RVar1 + 8) = 0xff;
  }
  *(undefined4 *)(*(int *)((int)RVar1 + 0xc) + 0x28) = *(undefined4 *)RVar1;
  *(undefined4 *)(*(int *)((int)RVar1 + 0xc) + 0x2c) = *(undefined4 *)((int)RVar1 + 4);
  *(undefined4 *)(*(int *)((int)RVar1 + 0xc) + 0x30) = *(undefined4 *)((int)RVar1 + 8);
  pHVar4 = CreateDIBSection(hdc,*(BITMAPINFO **)((int)RVar1 + 0xc),0,(void **)((int)RVar1 + 0x14),
                            (HANDLE)0x0,0);
  *(HBITMAP *)((int)RVar1 + 0x10) = pHVar4;
  ReleaseDC(param_4,hdc);
  return *(int *)((int)RVar1 + 0x10) != 0;
}



// 0x10002180 DIBDisplay_DebugPrint

void __cdecl DIBDisplay_DebugPrint(byte *param_1)

{
  byte bVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  byte *pbVar5;
  undefined4 *puVar6;
  
  if (param_1 != (byte *)0x0) {
    uVar2 = 0xffffffff;
    pbVar5 = param_1;
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      bVar1 = *pbVar5;
      pbVar5 = pbVar5 + 1;
    } while (bVar1 != 0);
    if (~uVar2 - 1 < 0x1001) {
      sub_10018c1b((undefined1 *)&DAT_10024898,param_1,(undefined4 *)&stack0x00000008);
      OutputDebugStringA((LPCSTR)&DAT_10024898);
      return;
    }
  }
  pcVar4 = s__String_missing_or_too_large__100210c4;
  puVar6 = &DAT_10024898;
  for (iVar3 = 7; iVar3 != 0; iVar3 = iVar3 + -1) {
    *puVar6 = *(undefined4 *)pcVar4;
    pcVar4 = pcVar4 + 4;
    puVar6 = puVar6 + 1;
  }
  *(undefined2 *)puVar6 = *(undefined2 *)pcVar4;
  OutputDebugStringA((LPCSTR)&DAT_10024898);
  return;
}



// 0x100021e0 DIBDisplay_GetDesktopFormat

undefined4 __cdecl
DIBDisplay_GetDesktopFormat(HDC param_1,int param_2,RGBQUAD *param_3,uint *param_4,uint *param_5)

{
  BYTE BVar1;
  BYTE BVar2;
  BYTE BVar3;
  HBITMAP hbm;
  LPBITMAPINFO lpbmi;
  HDC hdc;
  COLORREF color;
  COLORREF CVar4;
  int iVar5;
  uint uVar6;
  _OSVERSIONINFOA *p_Var7;
  LPBITMAPINFO ptVar8;
  _OSVERSIONINFOA local_94;
  
  if (8 < param_2) {
    p_Var7 = &local_94;
    for (iVar5 = 0x25; iVar5 != 0; iVar5 = iVar5 + -1) {
      p_Var7->dwOSVersionInfoSize = 0;
      p_Var7 = (_OSVERSIONINFOA *)&p_Var7->dwMajorVersion;
    }
    local_94.dwOSVersionInfoSize = 0x94;
    GetVersionExA(&local_94);
    if (local_94.dwPlatformId == 2) {
      hbm = CreateCompatibleBitmap(param_1,8,8);
      if (hbm == (HBITMAP)0x0) {
        return 0;
      }
      lpbmi = _malloc(0x34);
      if (lpbmi == (LPBITMAPINFO)0x0) {
        DeleteObject(hbm);
        return 0;
      }
      ptVar8 = lpbmi;
      for (iVar5 = 0xd; iVar5 != 0; iVar5 = iVar5 + -1) {
        (ptVar8->bmiHeader).biSize = 0;
        ptVar8 = (LPBITMAPINFO)&(ptVar8->bmiHeader).biWidth;
      }
      (lpbmi->bmiHeader).biSize = 0x2c;
      (lpbmi->bmiHeader).biBitCount = (WORD)param_2;
      (lpbmi->bmiHeader).biCompression = 3;
      iVar5 = GetDIBits(param_1,hbm,0,0,(LPVOID)0x0,lpbmi,0);
      if (iVar5 == 0) {
        sub_100189f8((undefined *)lpbmi);
        DeleteObject(hbm);
        return 0;
      }
      BVar1 = lpbmi->bmiColors[0].rgbGreen;
      BVar2 = lpbmi->bmiColors[0].rgbRed;
      BVar3 = lpbmi->bmiColors[0].rgbReserved;
      param_3->rgbBlue = lpbmi->bmiColors[0].rgbBlue;
      param_3->rgbGreen = BVar1;
      param_3->rgbRed = BVar2;
      param_3->rgbReserved = BVar3;
      *param_4 = lpbmi[1].bmiHeader.biSize;
      *param_5 = lpbmi[1].bmiHeader.biWidth;
      DIBDisplay_DebugPrint((byte *)s___x__x__x__10021158);
      sub_100189f8((undefined *)lpbmi);
      DeleteObject(hbm);
      if ((((uint)*param_3 | *param_4 | *param_5) & 0x7fff) != 0x7fff) {
        SetLastError(0);
        return 0;
      }
    }
    else {
      hdc = CreateDCA(s_Display_10021150,(LPCSTR)0x0,(LPCSTR)0x0,(DEVMODEA *)0x0);
      if (hdc == (HDC)0x0) {
        return 0;
      }
      color = GetPixel(hdc,0,0);
      if (color == 0xffffffff) {
        DeleteDC(hdc);
        return 0;
      }
      CVar4 = SetPixel(hdc,0,0,0x80808);
      if (CVar4 == 0xffffffff) {
        DeleteDC(hdc);
        return 0;
      }
      CVar4 = GetPixel(hdc,0,0);
      uVar6 = CVar4 & 0xffffff;
      if (uVar6 == 0xffffffff) {
        DeleteDC(hdc);
        return 0;
      }
      SetPixel(param_1,0,0,color);
      DeleteDC(hdc);
      DIBDisplay_DebugPrint((byte *)s_DIBDisplay__Desktop_pixel_format_10021124);
      if (uVar6 == 0) {
        DIBDisplay_DebugPrint((byte *)s__5_5_5__100210e4);
        param_3->rgbBlue = '\0';
        param_3->rgbGreen = '|';
        param_3->rgbRed = '\0';
        param_3->rgbReserved = '\0';
        *param_4 = 0x3e0;
      }
      else {
        if (uVar6 == 0x800) {
          DIBDisplay_DebugPrint((byte *)s__5_6_5__100210f0);
        }
        else {
          if (uVar6 == 0x80808) {
            DIBDisplay_DebugPrint((byte *)s__8_8_8__100210fc);
            param_3->rgbBlue = '\0';
            param_3->rgbGreen = '\0';
            param_3->rgbRed = 0xff;
            param_3->rgbReserved = '\0';
            *param_4 = 0xff00;
            *param_5 = 0xff;
            return 1;
          }
          DIBDisplay_DebugPrint((byte *)s__Unsupported__using_5_6_5__10021108);
          if ((param_2 != 0xf) && (param_2 != 0x10)) {
            return 0;
          }
        }
        param_3->rgbBlue = '\0';
        param_3->rgbGreen = 0xf8;
        param_3->rgbRed = '\0';
        param_3->rgbReserved = '\0';
        *param_4 = 0x7e0;
      }
      *param_5 = 0x1f;
    }
  }
  return 1;
}



// 0x100024f0 DIBDisplay_Destroy

void __cdecl DIBDisplay_Destroy(undefined4 *param_1)

{
  undefined *puVar1;
  
  puVar1 = (undefined *)*param_1;
  sub_10002520((int)(puVar1 + 0x1c));
  sub_100189f8(puVar1);
  *param_1 = 0;
  return;
}



// 0x10002520 sub_10002520

void __cdecl sub_10002520(int param_1)

{
  if (*(undefined **)(param_1 + 0xc) != (undefined *)0x0) {
    sub_100189f8(*(undefined **)(param_1 + 0xc));
    *(undefined4 *)(param_1 + 0xc) = 0;
  }
  if (*(HGDIOBJ *)(param_1 + 0x10) != (HGDIOBJ)0x0) {
    DeleteObject(*(HGDIOBJ *)(param_1 + 0x10));
    *(undefined4 *)(param_1 + 0x10) = 0;
  }
  return;
}



// 0x10002560 DIBDisplay_Lock

undefined4 __cdecl DIBDisplay_Lock(int param_1,undefined4 *param_2,undefined4 *param_3)

{
  *param_2 = *(undefined4 *)(param_1 + 0x30);
  *param_3 = *(undefined4 *)(param_1 + 0xc);
  *(undefined4 *)(param_1 + 4) = 1;
  return 1;
}



// 0x10002590 DIBDisplay_Unlock

undefined4 __cdecl DIBDisplay_Unlock(int param_1)

{
  *(undefined4 *)(param_1 + 4) = 0;
  return 1;
}



// 0x100025b0 DIBDisplay_GetPixelFormat

undefined4 __cdecl
DIBDisplay_GetPixelFormat(int param_1,int *param_2,int *param_3,uint *param_4,int *param_5,int *param_6,
            uint *param_7,int *param_8,int *param_9,uint *param_10,int *param_11)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined4 local_c;
  undefined4 local_8;
  undefined4 local_4;
  
  iVar7 = 0;
  iVar6 = 0;
  iVar8 = 0;
  *param_2 = (int)(*(int *)(param_1 + 8) + (*(int *)(param_1 + 8) >> 0x1f & 7U)) >> 3;
  uVar1 = *(uint *)(param_1 + 0x1c);
  uVar2 = *(uint *)(param_1 + 0x20);
  uVar3 = *(uint *)(param_1 + 0x24);
  local_c = 0;
  local_8 = 0;
  local_4 = 0;
  iVar5 = 0x1f;
  do {
    uVar4 = 1 << ((byte)iVar5 & 0x1f);
    if ((uVar1 & uVar4) != 0) {
      local_c = iVar5;
    }
    if ((uVar2 & uVar4) != 0) {
      local_8 = iVar5;
    }
    if ((uVar3 & uVar4) != 0) {
      local_4 = iVar5;
    }
    iVar5 = iVar5 + -1;
  } while (-1 < iVar5);
  iVar5 = 0;
  do {
    uVar4 = 1 << ((byte)iVar5 & 0x1f);
    if ((uVar1 & uVar4) != 0) {
      iVar6 = (iVar5 - local_c) + 1;
    }
    if ((uVar2 & uVar4) != 0) {
      iVar8 = (iVar5 - local_8) + 1;
    }
    if ((uVar3 & uVar4) != 0) {
      iVar7 = (iVar5 - local_4) + 1;
    }
    iVar5 = iVar5 + 1;
  } while (iVar5 < 0x20);
  *param_3 = local_c;
  *param_6 = local_8;
  *param_9 = local_4;
  *param_4 = uVar1;
  *param_7 = uVar2;
  *param_10 = uVar3;
  *param_5 = iVar6;
  *param_8 = iVar8;
  *param_11 = iVar7;
  return 1;
}



// 0x100026b0 sub_100026b0

void __cdecl
sub_100026b0(int *param_1,int *param_2,undefined4 *param_3,undefined4 *param_4,undefined4 *param_5,
            undefined4 *param_6)

{
  *param_2 = *param_1;
  if (*param_1 == 0) {
    DIBDisplay_GetInfo(param_1[1],param_3,param_4,param_5,param_6);
    return;
  }
  DDrawDisplay_GetInfo(param_1[2],param_3,param_4,param_5,param_6);
  return;
}



// 0x100026f0 sub_100026f0

void __cdecl
sub_100026f0(int *param_1,uint *param_2,int *param_3,uint *param_4,uint *param_5,int *param_6,
            uint *param_7,uint *param_8,int *param_9,uint *param_10,int *param_11)

{
  if (*param_1 == 0) {
    DIBDisplay_GetPixelFormat(param_1[1],(int *)param_2,param_3,param_4,(int *)param_5,param_6,param_7,
                 (int *)param_8,param_9,param_10,param_11);
    return;
  }
  DDrawDisplay_GetPixelFormat((int *)param_1[2],param_2,param_3,(int *)param_4,param_5,param_6,(int *)param_7,
               param_8,param_9);
  return;
}



// 0x10002750 sub_10002750

void __cdecl sub_10002750(int *param_1)

{
  if (*param_1 == 0) {
    DIBDisplay_Blit((undefined4 *)param_1[1]);
    return;
  }
  DDrawDisplay_BlitOrFlip((undefined4 *)param_1[2]);
  return;
}



// 0x10002780 sub_10002780

void __cdecl sub_10002780(int *param_1,int param_2)

{
  if (*param_1 == 0) {
    DIBDisplay_Clear(param_1[1],param_2);
    return;
  }
  DDrawDisplay_Clear(param_1[2]);
  return;
}



// 0x100027b0 sub_100027b0

void __cdecl sub_100027b0(int *param_1,undefined4 *param_2,undefined4 *param_3)

{
  if (*param_1 == 0) {
    DIBDisplay_Lock(param_1[1],param_2,param_3);
    return;
  }
  DDrawDisplay_Lock((undefined4 *)param_1[2]);
  return;
}



// 0x100027e0 sub_100027e0

void __cdecl sub_100027e0(int *param_1)

{
  if (*param_1 == 0) {
    DIBDisplay_Unlock(param_1[1]);
    return;
  }
  DDrawDisplay_Unlock((undefined4 *)param_1[2]);
  return;
}



// 0x10002810 sub_10002810

undefined4 __cdecl sub_10002810(int *param_1,int param_2)

{
  undefined4 uVar1;
  
  if (*param_1 == 0) {
    return 1;
  }
  uVar1 = DDrawDisplay_SetActive((undefined4 *)param_1[2],param_2);
  return uVar1;
}



// 0x10002840 sub_10002840

void __cdecl sub_10002840(undefined4 *param_1)

{
  int *piVar1;
  int *piVar2;
  
  piVar1 = (int *)*param_1;
  if (*piVar1 == 0) {
    piVar2 = piVar1 + 1;
    DIBDisplay_Destroy(piVar2);
  }
  else {
    piVar2 = piVar1 + 2;
    DDrawDisplay_Destroy(piVar2);
  }
  *piVar2 = 0;
  sub_100189f8((undefined *)piVar1);
  *param_1 = 0;
  return;
}



// 0x10002880 sub_10002880

int * __cdecl
sub_10002880(HWND param_1,int param_2,undefined4 param_3,undefined4 param_4,int param_5)

{
  int *piVar1;
  int *piVar2;
  
  piVar1 = _malloc(0xc);
  if (piVar1 != (int *)0x0) {
    piVar1[1] = 0;
    *piVar1 = param_2;
    piVar1[2] = 0;
    if (param_2 == 0) {
      piVar2 = DIBDisplay_Create(param_1,param_3,param_4,param_5);
      piVar1[1] = (int)piVar2;
    }
    else {
      piVar2 = DDrawDisplay_Create((int)param_1,param_3,param_4,param_5);
      piVar1[2] = (int)piVar2;
    }
    if (piVar2 != (int *)0x0) {
      return piVar1;
    }
    sub_100189f8((undefined *)piVar1);
  }
  return (int *)0x0;
}



// 0x10002910 sub_10002910

void __cdecl sub_10002910(int param_1,undefined4 *param_2,uint param_3,int param_4)

{
  if (param_1 == 1) {
    DDrawDisplay_EnumModes();
    return;
  }
  DIBDisplay_EnumModes(param_2,param_3,param_4);
  return;
}



// 0x10002940 ModeList_Create

void ModeList_Create(void)

{
  void *pvVar1;
  
  pvVar1 = _malloc(0x104);
  if (pvVar1 == (void *)0x0) {
    return;
  }
  *(undefined4 *)((int)pvVar1 + 0x100) = 0;
  return;
}



// 0x10002960 ModeList_Destroy

void __cdecl ModeList_Destroy(undefined4 *param_1)

{
  sub_100189f8((undefined *)*param_1);
  *param_1 = 0;
  return;
}



// 0x10002980 ModeList_Count

undefined4 __cdecl ModeList_Count(int param_1)

{
  return *(undefined4 *)(param_1 + 0x100);
}



// 0x10002990 ModeList_Add

undefined4 __cdecl
ModeList_Add(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
            )

{
  if (*(int *)(param_1 + 0x100) < 0x10) {
    *(undefined4 *)(*(int *)(param_1 + 0x100) * 0x10 + param_1) = param_2;
    *(undefined4 *)(*(int *)(param_1 + 0x100) * 0x10 + 4 + param_1) = param_3;
    *(undefined4 *)(*(int *)(param_1 + 0x100) * 0x10 + 8 + param_1) = param_4;
    *(undefined4 *)(*(int *)(param_1 + 0x100) * 0x10 + 0xc + param_1) = param_5;
    *(int *)(param_1 + 0x100) = *(int *)(param_1 + 0x100) + 1;
    return 1;
  }
  return 0;
}



// 0x10002a00 ModeList_Get

undefined4 __cdecl
ModeList_Get(int param_1,int param_2,undefined4 *param_3,undefined4 *param_4,undefined4 *param_5,
            undefined4 *param_6)

{
  undefined4 *puVar1;
  
  if ((-1 < param_2) && (param_2 <= *(int *)(param_1 + 0x100))) {
    puVar1 = (undefined4 *)(param_2 * 0x10 + param_1);
    *param_3 = *puVar1;
    *param_4 = puVar1[1];
    *param_5 = puVar1[2];
    *param_6 = puVar1[3];
    return 1;
  }
  return 0;
}



// 0x10002a50 DRV_DrawDecal

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall DRV_DrawDecal(int param_1,int *param_2,int param_3,int param_4)

{
  short sVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  if (DAT_10025bfc != 0) {
    DAT_100258b0 = *(int *)(param_1 + 4);
    _DAT_100258a4 = *(undefined4 *)(param_1 + 8);
    iVar4 = *(int *)(param_1 + 4);
    iVar2 = *(int *)(param_1 + 8);
    DAT_100258b8 = *(int *)(param_1 + 0x18);
    if (param_2 != (int *)0x0) {
      DAT_100258b8 = DAT_100258b8 + (param_2[1] * iVar4 + *param_2) * 2;
      iVar2 = param_2[3] - param_2[1];
      iVar4 = param_2[2] - *param_2;
    }
    DAT_10025898 = iVar4;
    if (param_3 < 0) {
      DAT_10025898 = iVar4 + param_3;
      if (DAT_10025898 < 1) {
        DAT_10025898 = iVar4;
        DAT_100258bc = iVar2;
        return 1;
      }
      DAT_100258b8 = DAT_100258b8 + param_3 * -2;
      param_3 = 0;
    }
    DAT_100258bc = iVar2;
    if (param_4 < 0) {
      DAT_100258bc = iVar2 + param_4;
      if (DAT_100258bc < 1) {
        DAT_100258bc = iVar2;
        return 1;
      }
      iVar4 = DAT_100258b0 * param_4;
      param_4 = 0;
      DAT_100258b8 = DAT_100258b8 + iVar4 * -2;
    }
    if ((param_3 < DAT_10025bc0) && (param_4 < DAT_10025bc4)) {
      if (DAT_10025bc0 + -1 <= DAT_10025898 + param_3) {
        DAT_10025898 = (DAT_10025bc0 - param_3) + -1;
      }
      if (DAT_10025bc4 + -1 <= DAT_100258bc + param_4) {
        DAT_100258bc = (DAT_10025bc4 - param_4) + -1;
      }
      if ((0 < DAT_10025898) && (0 < DAT_100258bc)) {
        iVar4 = DAT_10025bbc + ((DAT_10025bc8 >> 1) * param_4 + param_3) * 2;
        _DAT_100258a8 = DAT_10025bc8 + DAT_10025898 * -2;
        _DAT_100258ac = DAT_100258b0 * 2 + DAT_10025898 * -2;
        iVar2 = DAT_100258bc;
        iVar5 = DAT_100258b8;
        DAT_100258a0 = iVar4;
        do {
          iVar4 = iVar4 + DAT_10025898 * 2;
          iVar5 = iVar5 + DAT_10025898 * 2;
          iVar3 = DAT_10025898 * -2;
          do {
            sVar1 = *(short *)(iVar5 + iVar3);
            if (sVar1 != 1) {
              *(short *)(iVar4 + iVar3) = sVar1;
            }
            iVar3 = iVar3 + 2;
          } while (iVar3 != 0);
          iVar4 = iVar4 + _DAT_100258a8;
          iVar5 = iVar5 + _DAT_100258ac;
          iVar2 = iVar2 + -1;
        } while (iVar2 != 0);
      }
    }
  }
  return 1;
}



// 0x10002c10 Ram_Allocate

void * __cdecl Ram_Allocate(size_t param_1)

{
  void *pvVar1;
  int iVar2;
  
  do {
    pvVar1 = _malloc(param_1);
    if (pvVar1 != (void *)0x0) {
      return pvVar1;
    }
    iVar2 = sub_10002c40();
  } while (iVar2 != 0);
  return (void *)0x0;
}



// 0x10002c40 sub_10002c40

undefined4 sub_10002c40(void)

{
  undefined4 uVar1;
  
  if ((DAT_100258c4 != 0) && (DAT_100258c8 != (code *)0x0)) {
                    /* WARNING: Could not recover jumptable at 0x10002c52. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*DAT_100258c8)();
    return uVar1;
  }
  return 0;
}



// 0x10002c60 Ram_Free

void __cdecl Ram_Free(undefined *param_1)

{
  sub_100189f8(param_1);
  return;
}



// 0x10002c80 ZBuffer_Clear

void __cdecl ZBuffer_Clear(int param_1)

{
  uint uVar1;
  uint uVar2;
  undefined4 *puVar3;
  
  uVar1 = *(int *)(param_1 + 0xc) * *(int *)(param_1 + 8);
  puVar3 = DAT_10025958;
  for (uVar2 = (uVar1 & 0x7fffffff) >> 1; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar3 = 0xffffffff;
    puVar3 = puVar3 + 1;
  }
  for (uVar1 = uVar1 * 2 & 3; uVar1 != 0; uVar1 = uVar1 - 1) {
    *(undefined1 *)puVar3 = 0xff;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
  return;
}



// 0x10002cb0 DRV_SetActive

undefined4 __fastcall DRV_SetActive(int param_1)

{
  DAT_10025bfc = param_1;
  sub_10002810(DAT_10025bf4,param_1);
  return 1;
}



// 0x10002cd0 DRV_Init

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall DRV_Init(int param_1)

{
  int iVar1;
  void *lpAddress;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  uint extraout_EDX;
  undefined8 uVar2;
  undefined4 local_1c;
  int local_18;
  undefined4 local_14;
  DWORD local_10;
  undefined4 local_c;
  undefined4 local_8;
  int local_4;
  
  iVar1 = SubDrivers_Init((int *)&DAT_100258d0);
  if (iVar1 == 0) {
    return 0;
  }
  if ((-1 < *(int *)(param_1 + 0x200)) && (*(int *)(param_1 + 0x200) < DAT_100258d4)) {
    uVar2 = Cpu_Has3DNow(extraout_ECX,extraout_EDX);
    DAT_10194814 = (undefined4)uVar2;
    uVar2 = Cpu_DetectMMX(extraout_ECX_00,(uint)((ulonglong)uVar2 >> 0x20));
    _DAT_10194818 = (undefined4)uVar2;
    iVar1 = ModeList_Get(*(int *)(&DAT_10025aa8 + *(int *)(param_1 + 0x200) * 0x108),
                         *(int *)(param_1 + 0x404),&local_10,&local_14,&local_18,&local_1c);
    if ((iVar1 != 0) &&
       (DAT_10025bf4 = sub_10002880(*(HWND *)(param_1 + 0x610),
                                    *(int *)(&DAT_10025aa4 + *(int *)(param_1 + 0x200) * 0x108),
                                    local_10,local_14,local_18), DAT_10025bf4 != (int *)0x0)) {
      sub_100026b0(DAT_10025bf4,&local_4,&DAT_10025bc0,&DAT_10025bc4,&local_8,&local_c);
      iVar1 = SpanBuffer_Allocate(DAT_10025bc0,DAT_10025bc4,DAT_10025bc4 * 0x16);
      if (iVar1 == 0) {
        sub_10002840(&DAT_10025bf4);
        SubDrivers_Release((int *)&DAT_100258d0);
        return 0;
      }
      iVar1 = sub_100026f0(DAT_10025bf4,(uint *)&DAT_10025bcc,(int *)&DAT_10025bd0,
                           (uint *)&DAT_10025bdc,(uint *)&DAT_10025be8,(int *)&DAT_10025bd4,
                           &DAT_10025be0,(uint *)&DAT_10025bec,(int *)&DAT_10025bd8,
                           (uint *)&DAT_10025be4,&DAT_10025bf0);
      if (iVar1 == 0) {
        sub_10002840(&DAT_10025bf4);
        SubDrivers_Release((int *)&DAT_100258d0);
        return 0;
      }
      iVar1 = DAT_10025bec + DAT_10025be8 + DAT_10025bf0;
      if (iVar1 == 0xf) {
        iVar1 = 0;
      }
      else {
        if (iVar1 != 0x10) goto LAB_10002f97;
        iVar1 = 1;
      }
      iVar1 = Rop_SelectTable(iVar1,0);
      if (iVar1 != 0) {
        local_10 = 0;
        lpAddress = Ram_Allocate(DAT_10025bc0 * DAT_10025bc4 * 2);
        if (lpAddress != (void *)0x0) {
          VirtualProtect(lpAddress,DAT_10025bc0 * DAT_10025bc4 * 2,0x204,&local_10);
          DRV_SetActive(1);
          _DAT_100258e4 = DAT_10025bc4;
          _DAT_10025948 = DAT_10025bc4;
          _DAT_100258dc = 1;
          _DAT_100258e0 = DAT_10025bc0;
          _DAT_100258e8 = 1;
          _DAT_100258f4 = 0;
          _DAT_10025934 = 0;
          _DAT_10025938 = 0;
          _DAT_1002593c = 0;
          _DAT_10025940 = 1;
          _DAT_10025944 = DAT_10025bc0;
          _DAT_1002594c = 1;
          _DAT_10025998 = 0;
          _DAT_1002599c = 0;
          _DAT_100259a0 = 0;
          DAT_10025958 = lpAddress;
          Triangle_SetRasterizer(0x20,&DAT_100258dc,&DAT_10025940,&DAT_10002c70);
          return 1;
        }
        sub_10002840(&DAT_10025bf4);
        SubDrivers_Release((int *)&DAT_100258d0);
        return 0;
      }
    }
  }
LAB_10002f97:
  SubDrivers_Release((int *)&DAT_100258d0);
  return 0;
}



// 0x10002fb0 SubDrivers_Release

void __cdecl SubDrivers_Release(int *param_1)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = *param_1;
  *param_1 = iVar1 + -1;
  if (iVar1 + -1 < 1) {
    iVar1 = 0;
    if (0 < param_1[1]) {
      piVar2 = param_1 + 0x76;
      do {
        if (*piVar2 != 0) {
          ModeList_Destroy(piVar2);
          *piVar2 = 0;
        }
        iVar1 = iVar1 + 1;
        piVar2 = piVar2 + 0x42;
      } while (iVar1 < param_1[1]);
    }
    param_1[1] = 0;
  }
  return;
}



// 0x10003000 SubDrivers_Init

undefined4 __cdecl SubDrivers_Init(int *param_1)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int *piVar7;
  char *pcVar8;
  undefined4 *puVar9;
  int *piVar10;
  int *piVar11;
  char *pcVar12;
  undefined4 local_100;
  undefined4 local_fc;
  undefined4 local_f8 [62];
  
  local_100 = DAT_10021340;
  local_fc = DAT_10021344;
  puVar9 = local_f8;
  for (iVar4 = 0x3e; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar9 = 0;
    puVar9 = puVar9 + 1;
  }
  iVar4 = 0;
  if (0 < *param_1) {
    *param_1 = *param_1 + 1;
    return 1;
  }
  *param_1 = 1;
  param_1[1] = 0;
  piVar7 = param_1 + 0x76;
  do {
    iVar3 = ModeList_Create();
    *piVar7 = iVar3;
    if (iVar3 == 0) {
      SubDrivers_Release(param_1);
      return 0;
    }
    uVar5 = 0xffffffff;
    pcVar8 = (char *)&local_100;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      cVar1 = *pcVar8;
      pcVar8 = pcVar8 + 1;
    } while (cVar1 != '\0');
    iVar3 = sub_10002910(iVar4,piVar7 + -0x41,0x100 - (~uVar5 - 1),iVar3);
    if (iVar3 == 0) {
      ModeList_Destroy(piVar7);
      *piVar7 = 0;
    }
    else {
      uVar5 = 0xffffffff;
      pcVar8 = (char *)&local_100;
      do {
        pcVar12 = pcVar8;
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar12 = pcVar8 + 1;
        cVar1 = *pcVar8;
        pcVar8 = pcVar12;
      } while (cVar1 != '\0');
      uVar5 = ~uVar5;
      iVar3 = -1;
      piVar10 = piVar7 + -0x41;
      do {
        piVar11 = piVar10;
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        piVar11 = (int *)((int)piVar10 + 1);
        iVar2 = *piVar10;
        piVar10 = piVar11;
      } while ((char)iVar2 != '\0');
      pcVar8 = pcVar12 + -uVar5;
      pcVar12 = (char *)((int)piVar11 + -1);
      for (uVar6 = uVar5 >> 2; uVar6 != 0; uVar6 = uVar6 - 1) {
        *(undefined4 *)pcVar12 = *(undefined4 *)pcVar8;
        pcVar8 = pcVar8 + 4;
        pcVar12 = pcVar12 + 4;
      }
      for (uVar5 = uVar5 & 3; uVar5 != 0; uVar5 = uVar5 - 1) {
        *pcVar12 = *pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar12 = pcVar12 + 1;
      }
      piVar7[-1] = iVar4;
      param_1[1] = param_1[1] + 1;
    }
    iVar4 = iVar4 + 1;
    piVar7 = piVar7 + 0x42;
    if (1 < iVar4) {
      return 1;
    }
  } while( true );
}



// 0x10003120 DRV_Shutdown

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 DRV_Shutdown(void)

{
  SubDrivers_Release((int *)&DAT_100258d0);
  if (DAT_10025bf4 != 0) {
    sub_10002840(&DAT_10025bf4);
  }
  DAT_10025bf4 = 0;
  if (DAT_10025958 != (undefined *)0x0) {
    Ram_Free(DAT_10025958);
    _DAT_1019481c = 0;
  }
  DAT_10025958 = (undefined *)0x0;
  SpanBuffer_Free();
  return 1;
}



// 0x10003180 DRV_SetGamma

undefined4 DRV_SetGamma(void)

{
  return 1;
}



// 0x10003190 DRV_GetGamma

undefined4 __fastcall DRV_GetGamma(undefined4 *param_1)

{
  *param_1 = 0x3f800000;
  return 1;
}



// 0x100031a0 DRV_UpdateWindow

undefined4 DRV_UpdateWindow(void)

{
  return 1;
}



// 0x100031b0 DRV_BeginScene

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall DRV_BeginScene(int param_1,int param_2)

{
  int iVar1;
  
  if (DAT_10025bb4 != 0) {
    return 0;
  }
  _DAT_10194800 = 0;
  _DAT_10194804 = 0;
  _DAT_10194808 = 0;
  _DAT_1019480c = 0;
  _DAT_10194810 = 0;
  if (param_2 != 0) {
    ZBuffer_Clear(0x10025bb8);
  }
  iVar1 = sub_100027b0(DAT_10025bf4,&DAT_10025bbc,&DAT_10025bc8);
  if (iVar1 == 0) {
    return 0;
  }
  if (param_1 != 0) {
    iVar1 = sub_10002780(DAT_10025bf4,0);
    if (iVar1 == 0) {
      return 0;
    }
  }
  _DAT_100258f4 = DAT_10025bbc;
  return 1;
}



// 0x10003240 DRV_EndScene

bool DRV_EndScene(void)

{
  int iVar1;
  
  iVar1 = sub_100027e0(DAT_10025bf4);
  if (iVar1 == 0) {
    return false;
  }
  iVar1 = sub_10002750(DAT_10025bf4);
  return iVar1 != 0;
}



// 0x10003270 DriverHook

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl DriverHook(undefined4 *param_1)

{
                    /* 0x3270  1  DriverHook */
  *param_1 = &PTR_s_Software_driver__v100_3__Copyrig_10021238;
  _DAT_10021248 = &DAT_10194720;
  return 1;
}



// 0x10003290 DRV_EnumSubDrivers

undefined4 __fastcall DRV_EnumSubDrivers(undefined *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined *puVar3;
  
  iVar1 = SubDrivers_Init((int *)&DAT_100258d0);
  if (iVar1 == 0) {
    return 0;
  }
  iVar1 = 0;
  if (0 < DAT_100258d4) {
    puVar3 = &DAT_100259a4;
    do {
      iVar2 = (*(code *)param_1)(iVar1,puVar3,param_2);
      if (iVar2 == 0) break;
      iVar1 = iVar1 + 1;
      puVar3 = puVar3 + 0x108;
    } while (iVar1 < DAT_100258d4);
  }
  SubDrivers_Release((int *)&DAT_100258d0);
  return 1;
}



// 0x10003300 DRV_EnumModes

undefined4 __thiscall DRV_EnumModes(void *this,undefined *param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  char *pcVar9;
  int local_114;
  int local_110;
  undefined4 local_10c;
  int local_108;
  uint local_104;
  char local_100 [256];
  
  iVar2 = SubDrivers_Init((int *)&DAT_100258d0);
  if (iVar2 != 0) {
    if ((-1 < (int)this) && ((int)this < DAT_100258d4)) {
      iVar2 = ModeList_Count(*(int *)(&DAT_10025aa8 + (int)this * 0x108));
      iVar6 = 0;
      local_108 = iVar2;
      if (0 < iVar2) {
        do {
          iVar3 = ModeList_Get(*(int *)(&DAT_10025aa8 + (int)this * 0x108),iVar6,&local_110,
                               &local_114,&local_10c,&local_104);
          if (iVar3 != 0) {
            if ((local_110 < 0) && (local_114 < 0)) {
              sub_10018cbc(local_100,(byte *)s_Window_Mode_10021364);
            }
            else {
              sub_10018cbc(local_100,(byte *)s__dx_dx_d_10021358);
            }
            if ((local_104 & 0x400) != 0) {
              uVar4 = 0xffffffff;
              pcVar7 = s_ModeX_10021350;
              do {
                pcVar9 = pcVar7;
                if (uVar4 == 0) break;
                uVar4 = uVar4 - 1;
                pcVar9 = pcVar7 + 1;
                cVar1 = *pcVar7;
                pcVar7 = pcVar9;
              } while (cVar1 != '\0');
              uVar4 = ~uVar4;
              iVar2 = -1;
              pcVar7 = local_100;
              do {
                pcVar8 = pcVar7;
                if (iVar2 == 0) break;
                iVar2 = iVar2 + -1;
                pcVar8 = pcVar7 + 1;
                cVar1 = *pcVar7;
                pcVar7 = pcVar8;
              } while (cVar1 != '\0');
              pcVar7 = pcVar9 + -uVar4;
              pcVar9 = pcVar8 + -1;
              for (uVar5 = uVar4 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
                *(undefined4 *)pcVar9 = *(undefined4 *)pcVar7;
                pcVar7 = pcVar7 + 4;
                pcVar9 = pcVar9 + 4;
              }
              for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
                *pcVar9 = *pcVar7;
                pcVar7 = pcVar7 + 1;
                pcVar9 = pcVar9 + 1;
              }
            }
            if (DAT_10194814 != 0) {
              uVar4 = 0xffffffff;
              pcVar7 = &DAT_10021348;
              do {
                pcVar9 = pcVar7;
                if (uVar4 == 0) break;
                uVar4 = uVar4 - 1;
                pcVar9 = pcVar7 + 1;
                cVar1 = *pcVar7;
                pcVar7 = pcVar9;
              } while (cVar1 != '\0');
              uVar4 = ~uVar4;
              iVar2 = -1;
              pcVar7 = local_100;
              do {
                pcVar8 = pcVar7;
                if (iVar2 == 0) break;
                iVar2 = iVar2 + -1;
                pcVar8 = pcVar7 + 1;
                cVar1 = *pcVar7;
                pcVar7 = pcVar8;
              } while (cVar1 != '\0');
              pcVar7 = pcVar9 + -uVar4;
              pcVar9 = pcVar8 + -1;
              for (uVar5 = uVar4 >> 2; uVar5 != 0; uVar5 = uVar5 - 1) {
                *(undefined4 *)pcVar9 = *(undefined4 *)pcVar7;
                pcVar7 = pcVar7 + 4;
                pcVar9 = pcVar9 + 4;
              }
              for (uVar4 = uVar4 & 3; uVar4 != 0; uVar4 = uVar4 - 1) {
                *pcVar9 = *pcVar7;
                pcVar7 = pcVar7 + 1;
                pcVar9 = pcVar9 + 1;
              }
            }
            (*(code *)param_1)(iVar6,local_100,local_110,local_114,param_2);
            iVar2 = local_108;
          }
          iVar6 = iVar6 + 1;
        } while (iVar6 < iVar2);
      }
      SubDrivers_Release((int *)&DAT_100258d0);
      return 1;
    }
    SubDrivers_Release((int *)&DAT_100258d0);
  }
  return 0;
}



// 0x100034a0 DRV_RenderGouraudPoly

undefined4 __fastcall DRV_RenderGouraudPoly(float *param_1,int param_2,uint param_3)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  float *pfVar5;
  int local_74;
  float local_6c [9];
  float local_48 [9];
  float local_24 [9];
  
  iVar1 = *(int *)(&DAT_10021178 + (param_3 & 0xf) * 4);
  local_74 = param_2 + -2;
  if (0 < local_74) {
    pfVar3 = param_1 + 0x12;
    do {
      pfVar4 = param_1;
      pfVar5 = local_6c;
      for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pfVar5 = *pfVar4;
        pfVar4 = pfVar4 + 1;
        pfVar5 = pfVar5 + 1;
      }
      pfVar4 = pfVar3 + -9;
      pfVar5 = local_48;
      for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pfVar5 = *pfVar4;
        pfVar4 = pfVar4 + 1;
        pfVar5 = pfVar5 + 1;
      }
      pfVar4 = pfVar3;
      pfVar5 = local_24;
      for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
        *pfVar5 = *pfVar4;
        pfVar4 = pfVar4 + 1;
        pfVar5 = pfVar5 + 1;
      }
      Triangle_Draw(iVar1,0,0,local_6c);
      pfVar3 = pfVar3 + 9;
      local_74 = local_74 + -1;
    } while (local_74 != 0);
    return 1;
  }
  return 1;
}



// 0x10003530 DRV_RenderMiscTexturePoly

undefined4 __fastcall DRV_RenderMiscTexturePoly(float *param_1,int param_2,int param_3,uint param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  float *pfVar6;
  int local_7c;
  float local_6c [9];
  float local_48 [9];
  float local_24 [9];
  
  iVar1 = *(int *)(&DAT_100211b8 + ((uint)(*(int *)(param_3 + 0x10) == 7) + (param_4 & 0xf) * 2) * 4
                  );
  local_7c = param_2 + -2;
  if (local_7c < 1) {
    return 1;
  }
  pfVar4 = param_1 + 0x12;
  do {
    iVar2 = *(int *)(param_3 + 0xc);
    pfVar5 = param_1;
    pfVar6 = local_6c;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar6 = *pfVar5;
      pfVar5 = pfVar5 + 1;
      pfVar6 = pfVar6 + 1;
    }
    pfVar5 = pfVar4 + -9;
    pfVar6 = local_48;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar6 = *pfVar5;
      pfVar5 = pfVar5 + 1;
      pfVar6 = pfVar6 + 1;
    }
    pfVar5 = pfVar4;
    pfVar6 = local_24;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar6 = *pfVar5;
      pfVar5 = pfVar5 + 1;
      pfVar6 = pfVar6 + 1;
    }
    if (iVar2 < 2) {
      iVar2 = 0;
    }
    else {
      iVar2 = Triangle_ChooseMipLevel((int)param_1,param_2,(float)*(int *)(param_3 + 4),
                           (float)*(int *)(param_3 + 8),iVar2);
    }
    Triangle_Draw(iVar1,param_3,iVar2,local_6c);
    pfVar4 = pfVar4 + 9;
    local_7c = local_7c + -1;
  } while (local_7c != 0);
  return 1;
}



// 0x10003620 Triangle_ChooseMipLevel

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __cdecl Triangle_ChooseMipLevel(int param_1,int param_2,float param_3,float param_4,int param_5)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float *pfVar4;
  int iVar5;
  float local_4;
  
  iVar5 = 0;
  local_4 = 1e+10;
  if (0 < param_2) {
    pfVar4 = (float *)(param_1 + 0x10);
    do {
      iVar5 = iVar5 + 1;
      pfVar1 = (float *)(param_1 + (iVar5 % param_2) * 0x24);
      fVar2 = (*(float *)(param_1 + 0xc + (iVar5 % param_2) * 0x24) - pfVar4[-1]) * param_3;
      fVar3 = (pfVar1[4] - *pfVar4) * param_4;
      fVar2 = (fVar2 * fVar2 + fVar3 * fVar3) /
              ((*pfVar1 - pfVar4[-4]) * (*pfVar1 - pfVar4[-4]) +
              (pfVar1[1] - pfVar4[-3]) * (pfVar1[1] - pfVar4[-3]));
      if (fVar2 < local_4) {
        local_4 = fVar2;
      }
      pfVar4 = pfVar4 + 9;
    } while (iVar5 < param_2);
    if (local_4 <= _DAT_10020164) {
      return 0;
    }
    if (local_4 <= _DAT_10020160) {
      if (1 < param_5) {
        return 1;
      }
      return param_5 + -1;
    }
    if (local_4 <= _DAT_1002015c) {
      if (2 < param_5) {
        return 2;
      }
      return param_5 + -1;
    }
  }
  if (3 < param_5) {
    return 3;
  }
  return param_5 + -1;
}



// 0x10003730 thunk_FUN_100161e0

undefined4 thunk_FUN_100161e0(void)

{
  undefined4 uVar1;
  
  uVar1 = THandle_ReleaseAll();
  return uVar1;
}



// 0x10003740 Rop00_555

void Rop00_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  ushort *puVar4;
  int iVar5;
  
  iVar3 = DAT_101943b8;
  iVar2 = DAT_101943b4;
  iVar1 = DAT_101943b0;
  if (((DAT_10194388 != 0) || (0 < DAT_101944b0)) &&
     (puVar4 = DAT_1019449c, iVar5 = DAT_101944b0, 0 < DAT_101944b0)) {
    do {
      *puVar4 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd)) &
                0xffe0 | (ushort)(DAT_10194308 >> 0x12);
      DAT_10194310 = DAT_10194310 + iVar1;
      DAT_1019430c = DAT_1019430c + iVar2;
      DAT_10194308 = DAT_10194308 + iVar3;
      iVar5 = iVar5 + -1;
      puVar4 = puVar4 + 1;
    } while (iVar5 != 0);
  }
  return;
}



// 0x100037e0 Rop00_565

void Rop00_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  ushort *puVar4;
  int iVar5;
  
  iVar3 = DAT_101943b8;
  iVar2 = DAT_101943b4;
  iVar1 = DAT_101943b0;
  if (((DAT_10194388 != 0) || (0 < DAT_101944b0)) &&
     (puVar4 = DAT_1019449c, iVar5 = DAT_101944b0, 0 < DAT_101944b0)) {
    do {
      *puVar4 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) & 0xffe0 |
                (ushort)(DAT_10194308 >> 0x12);
      DAT_10194310 = DAT_10194310 + iVar1;
      DAT_1019430c = DAT_1019430c + iVar2;
      DAT_10194308 = DAT_10194308 + iVar3;
      iVar5 = iVar5 + -1;
      puVar4 = puVar4 + 1;
    } while (iVar5 != 0);
  }
  return;
}



// 0x10003880 Rop01_555

void Rop01_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  int iVar9;
  ushort *puVar10;
  ushort *puVar11;
  uint uVar12;
  undefined2 *puVar13;
  undefined2 *puVar14;
  int local_20;
  int local_10;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_20 = DAT_101944b0;
  iVar6 = DAT_101943a4;
  local_10 = DAT_101944b0;
  puVar11 = DAT_1019449c;
  uVar12 = DAT_10194708;
  puVar14 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar12 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    if (DAT_10194380 < DAT_101944b0) {
      bVar8 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar8 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar6;
        local_20 = local_20 - iVar1;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                iVar5 - uVar12;
        iVar9 = iVar1;
        puVar10 = puVar11;
        puVar13 = puVar14;
        if (0 < iVar1) {
          do {
            puVar14 = puVar13 + 1;
            *puVar13 = (short)(uVar12 >> 0x10);
            puVar11 = puVar10 + 1;
            uVar12 = uVar12 + (iVar7 >> (bVar8 & 0x1f));
            *puVar10 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd))
                       & 0xffe0 | (ushort)(DAT_10194308 >> 0x12);
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            iVar9 = iVar9 + -1;
            puVar10 = puVar11;
            puVar13 = puVar14;
          } while (iVar9 != 0);
        }
      } while (iVar1 < local_20);
    }
    if (local_20 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_20;
    iVar6 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar12) >> 0xc) * *(int *)(&DAT_101944f4 + local_20 * 4) >> 4;
    local_10 = local_20;
  }
  if (0 < local_10) {
    do {
      *puVar14 = (short)(uVar12 >> 0x10);
      uVar12 = uVar12 + iVar6;
      *puVar11 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd)) &
                 0xffe0 | (ushort)(DAT_10194308 >> 0x12);
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_10 = local_10 + -1;
      puVar11 = puVar11 + 1;
      puVar14 = puVar14 + 1;
    } while (local_10 != 0);
  }
  return;
}



// 0x10003ae0 Rop01_565

void Rop01_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  int iVar9;
  ushort *puVar10;
  ushort *puVar11;
  uint uVar12;
  undefined2 *puVar13;
  undefined2 *puVar14;
  int local_20;
  int local_10;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_20 = DAT_101944b0;
  iVar6 = DAT_101943a4;
  local_10 = DAT_101944b0;
  puVar11 = DAT_1019449c;
  uVar12 = DAT_10194708;
  puVar14 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar12 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    if (DAT_10194380 < DAT_101944b0) {
      bVar8 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar8 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar6;
        local_20 = local_20 - iVar1;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                iVar5 - uVar12;
        iVar9 = iVar1;
        puVar10 = puVar11;
        puVar13 = puVar14;
        if (0 < iVar1) {
          do {
            puVar14 = puVar13 + 1;
            *puVar13 = (short)(uVar12 >> 0x10);
            puVar11 = puVar10 + 1;
            uVar12 = uVar12 + (iVar7 >> (bVar8 & 0x1f));
            *puVar10 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) &
                       0xffe0 | (ushort)(DAT_10194308 >> 0x12);
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            iVar9 = iVar9 + -1;
            puVar10 = puVar11;
            puVar13 = puVar14;
          } while (iVar9 != 0);
        }
      } while (iVar1 < local_20);
    }
    if (local_20 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_20;
    iVar6 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar12) >> 0xc) * *(int *)(&DAT_101944f4 + local_20 * 4) >> 4;
    local_10 = local_20;
  }
  if (0 < local_10) {
    do {
      *puVar14 = (short)(uVar12 >> 0x10);
      uVar12 = uVar12 + iVar6;
      *puVar11 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) & 0xffe0 |
                 (ushort)(DAT_10194308 >> 0x12);
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_10 = local_10 + -1;
      puVar11 = puVar11 + 1;
      puVar14 = puVar14 + 1;
    } while (local_10 != 0);
  }
  return;
}



// 0x10003d40 Rop02_555

void Rop02_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  uint uVar9;
  uint uVar10;
  ushort *puVar11;
  ushort *local_28;
  int local_1c;
  int local_14;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_28 = DAT_101944e4;
  iVar6 = DAT_101943a4;
  local_14 = DAT_101944b0;
  uVar10 = DAT_10194708;
  puVar11 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    uVar9 = DAT_10194708;
    if (DAT_10194380 < DAT_101944b0) {
      bVar8 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar8 & 0x1f);
      do {
        uVar9 = uVar9 + iVar6;
        local_14 = local_14 - iVar1;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar9 | 0x100) >> 8)) >> 6) * iVar5 -
                uVar10;
        DAT_10194708 = uVar9;
        if (0 < iVar1) {
          local_1c = iVar1;
          do {
            if ((int)uVar10 >> 0x10 < (int)(uint)*local_28) {
              *puVar11 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd)
                         ) & 0xffe0 | (ushort)(DAT_10194308 >> 0x12);
              uVar9 = DAT_10194708;
            }
            local_28 = local_28 + 1;
            puVar11 = puVar11 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            uVar10 = uVar10 + (iVar7 >> (bVar8 & 0x1f));
            DAT_10194308 = DAT_10194308 + iVar4;
            local_1c = local_1c + -1;
          } while (local_1c != 0);
        }
      } while (iVar1 < local_14);
    }
    if (local_14 < 1) {
      return;
    }
    DAT_10194708 = uVar9 + DAT_101943a4 * local_14;
    iVar6 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar10) >> 0xc) * *(int *)(&DAT_101944f4 + local_14 * 4) >> 4;
  }
  if (0 < local_14) {
    do {
      if ((int)uVar10 >> 0x10 < (int)(uint)*local_28) {
        *puVar11 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd)) &
                   0xffe0 | (ushort)(DAT_10194308 >> 0x12);
      }
      local_28 = local_28 + 1;
      DAT_10194310 = DAT_10194310 + iVar2;
      puVar11 = puVar11 + 1;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      uVar10 = uVar10 + iVar6;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}



// 0x10003fd0 Rop02_565

void Rop02_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  uint uVar9;
  uint uVar10;
  ushort *puVar11;
  ushort *local_28;
  int local_1c;
  int local_14;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_28 = DAT_101944e4;
  iVar6 = DAT_101943a4;
  local_14 = DAT_101944b0;
  uVar10 = DAT_10194708;
  puVar11 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    uVar9 = DAT_10194708;
    if (DAT_10194380 < DAT_101944b0) {
      bVar8 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar8 & 0x1f);
      do {
        uVar9 = uVar9 + iVar6;
        local_14 = local_14 - iVar1;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar9 | 0x100) >> 8)) >> 6) * iVar5 -
                uVar10;
        DAT_10194708 = uVar9;
        if (0 < iVar1) {
          local_1c = iVar1;
          do {
            if ((int)uVar10 >> 0x10 < (int)(uint)*local_28) {
              *puVar11 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) &
                         0xffe0 | (ushort)(DAT_10194308 >> 0x12);
              uVar9 = DAT_10194708;
            }
            local_28 = local_28 + 1;
            puVar11 = puVar11 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            uVar10 = uVar10 + (iVar7 >> (bVar8 & 0x1f));
            DAT_10194308 = DAT_10194308 + iVar4;
            local_1c = local_1c + -1;
          } while (local_1c != 0);
        }
      } while (iVar1 < local_14);
    }
    if (local_14 < 1) {
      return;
    }
    DAT_10194708 = uVar9 + DAT_101943a4 * local_14;
    iVar6 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar10) >> 0xc) * *(int *)(&DAT_101944f4 + local_14 * 4) >> 4;
  }
  if (0 < local_14) {
    do {
      if ((int)uVar10 >> 0x10 < (int)(uint)*local_28) {
        *puVar11 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) & 0xffe0 |
                   (ushort)(DAT_10194308 >> 0x12);
      }
      local_28 = local_28 + 1;
      DAT_10194310 = DAT_10194310 + iVar2;
      puVar11 = puVar11 + 1;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      uVar10 = uVar10 + iVar6;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}



// 0x10004260 Rop03_555

void Rop03_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  uint uVar9;
  uint uVar10;
  ushort *puVar11;
  ushort *puVar12;
  int local_24;
  int local_14;
  int local_10;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_24 = DAT_101944b0;
  iVar6 = DAT_101943a4;
  local_10 = DAT_101944b0;
  uVar9 = DAT_10194708;
  puVar11 = DAT_101944e4;
  puVar12 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar9 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
            DAT_101943c0;
    uVar10 = DAT_10194708;
    if (DAT_10194380 < DAT_101944b0) {
      bVar8 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar8 & 0x1f);
      do {
        uVar10 = uVar10 + iVar6;
        local_24 = local_24 - iVar1;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar10 | 0x100) >> 8)) >> 6) * iVar5 -
                uVar9;
        DAT_10194708 = uVar10;
        if (0 < iVar1) {
          local_14 = iVar1;
          do {
            if ((int)uVar9 >> 0x10 < (int)(uint)*puVar11) {
              *puVar11 = (ushort)(uVar9 >> 0x10);
              *puVar12 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd)
                         ) & 0xffe0 | (ushort)(DAT_10194308 >> 0x12);
              uVar10 = DAT_10194708;
            }
            puVar12 = puVar12 + 1;
            puVar11 = puVar11 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            uVar9 = uVar9 + (iVar7 >> (bVar8 & 0x1f));
            local_14 = local_14 + -1;
          } while (local_14 != 0);
        }
      } while (iVar1 < local_24);
    }
    if (local_24 < 1) {
      return;
    }
    DAT_10194708 = uVar10 + DAT_101943a4 * local_24;
    iVar6 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar9) >> 0xc) * *(int *)(&DAT_101944f4 + local_24 * 4) >> 4;
    local_10 = local_24;
  }
  if (0 < local_10) {
    do {
      if ((int)uVar9 >> 0x10 < (int)(uint)*puVar11) {
        *puVar11 = (ushort)(uVar9 >> 0x10);
        *puVar12 = ((ushort)((uint)DAT_10194310 >> 8) & 0xfc1f | (ushort)(DAT_1019430c >> 0xd)) &
                   0xffe0 | (ushort)(DAT_10194308 >> 0x12);
      }
      puVar11 = puVar11 + 1;
      DAT_10194310 = DAT_10194310 + iVar2;
      puVar12 = puVar12 + 1;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      uVar9 = uVar9 + iVar6;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}



// 0x100044f0 Rop03_565

void Rop03_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  byte bVar8;
  uint uVar9;
  uint uVar10;
  ushort *puVar11;
  ushort *puVar12;
  int local_24;
  int local_14;
  int local_10;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_24 = DAT_101944b0;
  iVar6 = DAT_101943a4;
  local_10 = DAT_101944b0;
  uVar9 = DAT_10194708;
  puVar11 = DAT_101944e4;
  puVar12 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar9 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
            DAT_101943c0;
    uVar10 = DAT_10194708;
    if (DAT_10194380 < DAT_101944b0) {
      bVar8 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar8 & 0x1f);
      do {
        uVar10 = uVar10 + iVar6;
        local_24 = local_24 - iVar1;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar10 | 0x100) >> 8)) >> 6) * iVar5 -
                uVar9;
        DAT_10194708 = uVar10;
        if (0 < iVar1) {
          local_14 = iVar1;
          do {
            if ((int)uVar9 >> 0x10 < (int)(uint)*puVar11) {
              *puVar11 = (ushort)(uVar9 >> 0x10);
              *puVar12 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) &
                         0xffe0 | (ushort)(DAT_10194308 >> 0x12);
              uVar10 = DAT_10194708;
            }
            puVar12 = puVar12 + 1;
            puVar11 = puVar11 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            uVar9 = uVar9 + (iVar7 >> (bVar8 & 0x1f));
            local_14 = local_14 + -1;
          } while (local_14 != 0);
        }
      } while (iVar1 < local_24);
    }
    if (local_24 < 1) {
      return;
    }
    DAT_10194708 = uVar10 + DAT_101943a4 * local_24;
    iVar6 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar9) >> 0xc) * *(int *)(&DAT_101944f4 + local_24 * 4) >> 4;
    local_10 = local_24;
  }
  if (0 < local_10) {
    do {
      if ((int)uVar9 >> 0x10 < (int)(uint)*puVar11) {
        *puVar11 = (ushort)(uVar9 >> 0x10);
        *puVar12 = ((ushort)(DAT_10194310 >> 7) & 0xf81f | (ushort)(DAT_1019430c >> 0xc)) & 0xffe0 |
                   (ushort)(DAT_10194308 >> 0x12);
      }
      puVar11 = puVar11 + 1;
      DAT_10194310 = DAT_10194310 + iVar2;
      puVar12 = puVar12 + 1;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      uVar9 = uVar9 + iVar6;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}



// 0x10004780 Rop04_555

void Rop04_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  ushort *puVar5;
  int local_10;
  
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  if (((DAT_10194388 != 0) || (0 < DAT_101944b0)) && (0 < DAT_101944b0)) {
    local_10 = DAT_101944b0;
    puVar5 = DAT_1019449c;
    do {
      uVar1 = *puVar5;
      *puVar5 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                           (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                              (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                              (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      puVar5 = puVar5 + 1;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}



// 0x100048a0 Rop04_565

void Rop04_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  ushort *puVar5;
  int local_10;
  
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  if (((DAT_10194388 != 0) || (0 < DAT_101944b0)) && (0 < DAT_101944b0)) {
    local_10 = DAT_101944b0;
    puVar5 = DAT_1019449c;
    do {
      uVar1 = *puVar5;
      *puVar5 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                           (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                              (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                              (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      puVar5 = puVar5 + 1;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}



// 0x100049c0 Rop05_555

void Rop05_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  ushort *puVar10;
  ushort *puVar11;
  uint uVar12;
  int local_2c;
  undefined2 *local_28;
  int local_24;
  int local_18;
  
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_28 = DAT_101944e4;
  local_2c = DAT_101944b0;
  puVar11 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar12 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    if (DAT_10194380 < DAT_101944b0) {
      bVar9 = (byte)DAT_10194384;
      iVar7 = DAT_101943a4 << (bVar9 & 0x1f);
      puVar10 = DAT_1019449c;
      do {
        DAT_10194708 = DAT_10194708 + iVar7;
        local_2c = local_2c - iVar2;
        iVar8 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                iVar6 - uVar12;
        puVar11 = puVar10;
        local_18 = iVar2;
        if (0 < iVar2) {
          do {
            *local_28 = (short)(uVar12 >> 0x10);
            uVar1 = *puVar10;
            local_28 = local_28 + 1;
            puVar11 = puVar10 + 1;
            *puVar10 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                                  (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                       (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                                     (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                       (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                     (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar12 = uVar12 + (iVar8 >> (bVar9 & 0x1f));
            local_18 = local_18 + -1;
            puVar10 = puVar11;
          } while (local_18 != 0);
        }
        puVar10 = puVar11;
      } while (iVar2 < local_2c);
    }
    if (local_2c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_2c;
    local_24 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6
                      ) * iVar6 - uVar12) >> 0xc) * *(int *)(&DAT_101944f4 + local_2c * 4) >> 4;
  }
  else {
    local_24 = DAT_101943a4;
    uVar12 = DAT_10194708;
  }
  local_18 = local_2c;
  if (0 < local_2c) {
    do {
      *local_28 = (short)(uVar12 >> 0x10);
      uVar1 = *puVar11;
      local_28 = local_28 + 1;
      *puVar11 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                            (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                 (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                               (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                 (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                               (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      uVar12 = uVar12 + local_24;
      local_18 = local_18 + -1;
      puVar11 = puVar11 + 1;
    } while (local_18 != 0);
  }
  return;
}



// 0x10004cf0 Rop05_565

void Rop05_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  ushort *puVar10;
  ushort *puVar11;
  uint uVar12;
  int local_2c;
  undefined2 *local_28;
  int local_24;
  int local_18;
  
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_28 = DAT_101944e4;
  local_2c = DAT_101944b0;
  puVar11 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar12 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    if (DAT_10194380 < DAT_101944b0) {
      bVar9 = (byte)DAT_10194384;
      iVar7 = DAT_101943a4 << (bVar9 & 0x1f);
      puVar10 = DAT_1019449c;
      do {
        DAT_10194708 = DAT_10194708 + iVar7;
        local_2c = local_2c - iVar2;
        iVar8 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                iVar6 - uVar12;
        puVar11 = puVar10;
        local_18 = iVar2;
        if (0 < iVar2) {
          do {
            *local_28 = (short)(uVar12 >> 0x10);
            uVar1 = *puVar10;
            local_28 = local_28 + 1;
            puVar11 = puVar10 + 1;
            *puVar10 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                                  (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                       (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                                     (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                       (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                     (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar12 = uVar12 + (iVar8 >> (bVar9 & 0x1f));
            local_18 = local_18 + -1;
            puVar10 = puVar11;
          } while (local_18 != 0);
        }
        puVar10 = puVar11;
      } while (iVar2 < local_2c);
    }
    if (local_2c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_2c;
    local_24 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6
                      ) * iVar6 - uVar12) >> 0xc) * *(int *)(&DAT_101944f4 + local_2c * 4) >> 4;
  }
  else {
    local_24 = DAT_101943a4;
    uVar12 = DAT_10194708;
  }
  local_18 = local_2c;
  if (0 < local_2c) {
    do {
      *local_28 = (short)(uVar12 >> 0x10);
      uVar1 = *puVar11;
      local_28 = local_28 + 1;
      *puVar11 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                            (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                 (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                               (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                 (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                               (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      uVar12 = uVar12 + local_24;
      local_18 = local_18 + -1;
      puVar11 = puVar11 + 1;
    } while (local_18 != 0);
  }
  return;
}



// 0x10005020 Rop06_555

void Rop06_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  uint uVar10;
  uint uVar11;
  ushort *puVar12;
  ushort *puVar13;
  int local_2c;
  uint local_1c;
  int local_18;
  
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_2c = DAT_101944b0;
  iVar7 = DAT_101943a4;
  local_1c = DAT_101944b0;
  uVar10 = DAT_10194708;
  puVar12 = DAT_1019449c;
  puVar13 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar10 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    uVar11 = DAT_10194708;
    if (DAT_10194380 < DAT_101944b0) {
      bVar9 = (byte)DAT_10194384;
      iVar7 = DAT_101943a4 << (bVar9 & 0x1f);
      local_1c = uVar10;
      do {
        uVar11 = uVar11 + iVar7;
        local_2c = local_2c - iVar2;
        iVar8 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar11 | 0x100) >> 8)) >> 6) * iVar6 -
                uVar10;
        DAT_10194708 = uVar11;
        if (0 < iVar2) {
          local_18 = iVar2;
          do {
            if ((int)uVar10 >> 0x10 < (int)(uint)*puVar13) {
              uVar1 = *puVar12;
              *puVar12 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                                    (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                         (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                                       (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                         (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                       (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
              uVar10 = local_1c;
              uVar11 = DAT_10194708;
            }
            puVar13 = puVar13 + 1;
            puVar12 = puVar12 + 1;
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar10 = uVar10 + (iVar8 >> (bVar9 & 0x1f));
            local_18 = local_18 + -1;
            local_1c = uVar10;
          } while (local_18 != 0);
        }
      } while (iVar2 < local_2c);
    }
    if (local_2c < 1) {
      return;
    }
    DAT_10194708 = uVar11 + DAT_101943a4 * local_2c;
    iVar7 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar6 - uVar10) >> 0xc) * *(int *)(&DAT_101944f4 + local_2c * 4) >> 4;
    local_1c = local_2c;
  }
  if (0 < (int)local_1c) {
    do {
      if ((int)uVar10 >> 0x10 < (int)(uint)*puVar13) {
        uVar1 = *puVar12;
        *puVar12 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                              (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                   (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                                 (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                   (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                 (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
      }
      puVar13 = puVar13 + 1;
      puVar12 = puVar12 + 1;
      DAT_10194310 = DAT_10194310 + iVar3;
      uVar10 = uVar10 + iVar7;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_1c = local_1c + -1;
    } while (local_1c != 0);
  }
  return;
}



// 0x10005380 Rop06_565

void Rop06_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  uint uVar10;
  uint uVar11;
  ushort *puVar12;
  ushort *puVar13;
  int local_2c;
  uint local_1c;
  int local_18;
  
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_2c = DAT_101944b0;
  iVar7 = DAT_101943a4;
  local_1c = DAT_101944b0;
  uVar10 = DAT_10194708;
  puVar12 = DAT_1019449c;
  puVar13 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar10 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    uVar11 = DAT_10194708;
    if (DAT_10194380 < DAT_101944b0) {
      bVar9 = (byte)DAT_10194384;
      iVar7 = DAT_101943a4 << (bVar9 & 0x1f);
      local_1c = uVar10;
      do {
        uVar11 = uVar11 + iVar7;
        local_2c = local_2c - iVar2;
        iVar8 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar11 | 0x100) >> 8)) >> 6) * iVar6 -
                uVar10;
        DAT_10194708 = uVar11;
        if (0 < iVar2) {
          local_18 = iVar2;
          do {
            if ((int)uVar10 >> 0x10 < (int)(uint)*puVar13) {
              uVar1 = *puVar12;
              *puVar12 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                                    (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                         (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                                       (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                         (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                       (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
              uVar10 = local_1c;
              uVar11 = DAT_10194708;
            }
            puVar13 = puVar13 + 1;
            puVar12 = puVar12 + 1;
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar10 = uVar10 + (iVar8 >> (bVar9 & 0x1f));
            local_18 = local_18 + -1;
            local_1c = uVar10;
          } while (local_18 != 0);
        }
      } while (iVar2 < local_2c);
    }
    if (local_2c < 1) {
      return;
    }
    DAT_10194708 = uVar11 + DAT_101943a4 * local_2c;
    iVar7 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar6 - uVar10) >> 0xc) * *(int *)(&DAT_101944f4 + local_2c * 4) >> 4;
    local_1c = local_2c;
  }
  if (0 < (int)local_1c) {
    do {
      if ((int)uVar10 >> 0x10 < (int)(uint)*puVar13) {
        uVar1 = *puVar12;
        *puVar12 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                              (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                   (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                                 (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                   (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                 (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
      }
      puVar13 = puVar13 + 1;
      puVar12 = puVar12 + 1;
      DAT_10194310 = DAT_10194310 + iVar3;
      uVar10 = uVar10 + iVar7;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_1c = local_1c + -1;
    } while (local_1c != 0);
  }
  return;
}



// 0x100056e0 Rop07_555

void Rop07_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  ushort *puVar10;
  uint uVar11;
  ushort *puVar12;
  uint uVar13;
  int local_2c;
  uint local_28;
  int local_14;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar8 = DAT_10194380;
  local_2c = DAT_101944b0;
  puVar10 = DAT_101944e4;
  puVar12 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar13 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    uVar11 = DAT_10194708;
    local_28 = uVar13;
    if (DAT_10194380 < DAT_101944b0) {
      bVar9 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar9 & 0x1f);
      do {
        uVar11 = uVar11 + iVar6;
        local_2c = local_2c - iVar8;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar11 | 0x100) >> 8)) >> 6) * iVar5 -
                uVar13;
        DAT_10194708 = uVar11;
        if (0 < iVar8) {
          local_14 = iVar8;
          do {
            if ((int)uVar13 >> 0x10 < (int)(uint)*puVar10) {
              *puVar10 = (ushort)(uVar13 >> 0x10);
              uVar1 = *puVar12;
              *puVar12 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                                    (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                         (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                                       (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                         (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                       (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
              uVar11 = DAT_10194708;
              uVar13 = local_28;
            }
            puVar12 = puVar12 + 1;
            puVar10 = puVar10 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            uVar13 = uVar13 + (iVar7 >> (bVar9 & 0x1f));
            local_14 = local_14 + -1;
            local_28 = uVar13;
          } while (local_14 != 0);
        }
      } while (iVar8 < local_2c);
    }
    if (local_2c < 1) {
      return;
    }
    DAT_10194708 = uVar11 + DAT_101943a4 * local_2c;
    iVar8 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar13) >> 0xc) * *(int *)(&DAT_101944f4 + local_2c * 4) >> 4;
  }
  else {
    local_28 = DAT_10194708;
    iVar8 = DAT_101943a4;
    uVar13 = DAT_10194708;
  }
  local_14 = local_2c;
  if (0 < local_2c) {
    do {
      if ((int)uVar13 >> 0x10 < (int)(uint)*puVar10) {
        *puVar10 = (ushort)(uVar13 >> 0x10);
        uVar1 = *puVar12;
        *puVar12 = ((ushort)((((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c +
                              (DAT_10194310 >> 0xf) * DAT_10194304 & 0x1f83) << 3) |
                   (ushort)((int)(((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c +
                                 (DAT_1019430c >> 0xf) * DAT_10194304) >> 2)) & 0xffe0 |
                   (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                 (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
        uVar13 = local_28;
      }
      puVar12 = puVar12 + 1;
      puVar10 = puVar10 + 1;
      DAT_10194310 = DAT_10194310 + iVar2;
      uVar13 = uVar13 + iVar8;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_14 = local_14 + -1;
      local_28 = uVar13;
    } while (local_14 != 0);
  }
  return;
}



// 0x10005a50 Rop07_565

void Rop07_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  ushort *puVar10;
  uint uVar11;
  ushort *puVar12;
  uint uVar13;
  int local_2c;
  uint local_28;
  int local_14;
  
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar8 = DAT_10194380;
  local_2c = DAT_101944b0;
  puVar10 = DAT_101944e4;
  puVar12 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar13 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
             DAT_101943c0;
    uVar11 = DAT_10194708;
    local_28 = uVar13;
    if (DAT_10194380 < DAT_101944b0) {
      bVar9 = (byte)DAT_10194384;
      iVar6 = DAT_101943a4 << (bVar9 & 0x1f);
      do {
        uVar11 = uVar11 + iVar6;
        local_2c = local_2c - iVar8;
        iVar7 = ((uint)(0xffffffff / (ulonglong)(uint)((int)(uVar11 | 0x100) >> 8)) >> 6) * iVar5 -
                uVar13;
        DAT_10194708 = uVar11;
        if (0 < iVar8) {
          local_14 = iVar8;
          do {
            if ((int)uVar13 >> 0x10 < (int)(uint)*puVar10) {
              *puVar10 = (ushort)(uVar13 >> 0x10);
              uVar1 = *puVar12;
              *puVar12 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                                    (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                         (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                                       (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                         (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                       (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
              uVar11 = DAT_10194708;
              uVar13 = local_28;
            }
            puVar12 = puVar12 + 1;
            puVar10 = puVar10 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            uVar13 = uVar13 + (iVar7 >> (bVar9 & 0x1f));
            local_14 = local_14 + -1;
            local_28 = uVar13;
          } while (local_14 != 0);
        }
      } while (iVar8 < local_2c);
    }
    if (local_2c < 1) {
      return;
    }
    DAT_10194708 = uVar11 + DAT_101943a4 * local_2c;
    iVar8 = ((int)(((uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 6) *
                   iVar5 - uVar13) >> 0xc) * *(int *)(&DAT_101944f4 + local_2c * 4) >> 4;
  }
  else {
    local_28 = DAT_10194708;
    iVar8 = DAT_101943a4;
    uVar13 = DAT_10194708;
  }
  local_14 = local_2c;
  if (0 < local_2c) {
    do {
      if ((int)uVar13 >> 0x10 < (int)(uint)*puVar10) {
        *puVar10 = (ushort)(uVar13 >> 0x10);
        uVar1 = *puVar12;
        *puVar12 = ((ushort)((((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c +
                              (DAT_10194310 >> 0xf) * DAT_10194304 & 0xf81) << 4) |
                   (ushort)((int)(((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c +
                                 (DAT_1019430c >> 0xf) * DAT_10194304) >> 1)) & 0xffe0 |
                   (ushort)((int)((uVar1 & 0x1f) * 8 * DAT_1019431c +
                                 (DAT_10194308 >> 0xf) * DAT_10194304) >> 7);
        uVar13 = local_28;
      }
      puVar12 = puVar12 + 1;
      puVar10 = puVar10 + 1;
      DAT_10194310 = DAT_10194310 + iVar2;
      uVar13 = uVar13 + iVar8;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_14 = local_14 + -1;
      local_28 = uVar13;
    } while (local_14 != 0);
  }
  return;
}



// 0x10005dc0 Rop08_555

void Rop08_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  byte bVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  ushort *puVar17;
  ushort *puVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int local_44;
  int local_38;
  int local_30;
  
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar5 = DAT_101944a4;
  iVar4 = DAT_101944a0;
  iVar3 = DAT_101943b8;
  iVar2 = DAT_101943b4;
  iVar1 = DAT_101943b0;
  iVar16 = DAT_10194380;
  local_44 = DAT_101944b0;
  bVar11 = (byte)DAT_101944ac;
  puVar18 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar19 = (DAT_10194710 >> 0x10) * uVar8;
    iVar21 = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = iVar19;
    DAT_1019470c = iVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar12 = (byte)DAT_10194384;
      iVar9 = DAT_101943a8 << (bVar12 & 0x1f);
      iVar13 = DAT_101943a4 << (bVar12 & 0x1f);
      iVar10 = DAT_101943ac << (bVar12 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar13;
        local_44 = local_44 - iVar16;
        DAT_10194710 = DAT_10194710 + iVar9;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar14 = DAT_10194704 - iVar19;
        DAT_10194714 = DAT_10194714 + iVar10;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar15 = DAT_1019470c - iVar21;
        if (0 < iVar16) {
          local_30 = iVar16;
          puVar17 = puVar18;
          iVar20 = iVar19;
          do {
            puVar18 = puVar17 + 1;
            iVar19 = iVar20 + (iVar14 >> (bVar12 & 0x1f));
            uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar20 >> 0x10 & uVar6) +
                                                     iVar4 + ((iVar21 >> 0x10 & uVar7) <<
                                                             (bVar11 & 0x1f))) * 4);
            iVar21 = iVar21 + (iVar15 >> (bVar12 & 0x1f));
            *puVar17 = (ushort)((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                       (ushort)((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                       (ushort)((uVar8 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
            DAT_10194310 = DAT_10194310 + iVar1;
            DAT_1019430c = DAT_1019430c + iVar2;
            DAT_10194308 = DAT_10194308 + iVar3;
            local_30 = local_30 + -1;
            puVar17 = puVar18;
            iVar20 = iVar19;
          } while (local_30 != 0);
        }
      } while (iVar16 < local_44);
    }
    if (local_44 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_44;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_44;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_44;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    iVar16 = (DAT_10194704 - iVar19 >> 0xc) * *(int *)(&DAT_101944f4 + local_44 * 4) >> 4;
    local_38 = (DAT_1019470c - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_44 * 4) >> 4;
  }
  else {
    local_38 = DAT_101943ac;
    iVar16 = DAT_101943a8;
    iVar19 = DAT_10194710;
    iVar21 = DAT_10194714;
  }
  if (0 < local_44) {
    local_30 = local_44;
    do {
      uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar19 >> 0x10 & uVar6) +
                                               iVar4 + ((iVar21 >> 0x10 & uVar7) << (bVar11 & 0x1f))
                                               ) * 4);
      iVar21 = iVar21 + local_38;
      *puVar18 = (ushort)((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                 (ushort)((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                 (ushort)((uVar8 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
      DAT_10194310 = DAT_10194310 + iVar1;
      DAT_1019430c = DAT_1019430c + iVar2;
      DAT_10194308 = DAT_10194308 + iVar3;
      local_30 = local_30 + -1;
      puVar18 = puVar18 + 1;
      iVar19 = iVar19 + iVar16;
    } while (local_30 != 0);
  }
  return;
}



// 0x100061d0 Rop08_565

void Rop08_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  byte bVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  ushort *puVar17;
  ushort *puVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int local_44;
  int local_38;
  int local_30;
  
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar5 = DAT_101944a4;
  iVar4 = DAT_101944a0;
  iVar3 = DAT_101943b8;
  iVar2 = DAT_101943b4;
  iVar1 = DAT_101943b0;
  iVar16 = DAT_10194380;
  local_44 = DAT_101944b0;
  bVar11 = (byte)DAT_101944ac;
  puVar18 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar19 = (DAT_10194710 >> 0x10) * uVar8;
    iVar21 = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = iVar19;
    DAT_1019470c = iVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar12 = (byte)DAT_10194384;
      iVar9 = DAT_101943a8 << (bVar12 & 0x1f);
      iVar13 = DAT_101943a4 << (bVar12 & 0x1f);
      iVar10 = DAT_101943ac << (bVar12 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar13;
        local_44 = local_44 - iVar16;
        DAT_10194710 = DAT_10194710 + iVar9;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar14 = DAT_10194704 - iVar19;
        DAT_10194714 = DAT_10194714 + iVar10;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar15 = DAT_1019470c - iVar21;
        if (0 < iVar16) {
          local_30 = iVar16;
          puVar17 = puVar18;
          iVar20 = iVar19;
          do {
            puVar18 = puVar17 + 1;
            iVar19 = iVar20 + (iVar14 >> (bVar12 & 0x1f));
            uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar20 >> 0x10 & uVar6) +
                                                     iVar4 + ((iVar21 >> 0x10 & uVar7) <<
                                                             (bVar11 & 0x1f))) * 4);
            iVar21 = iVar21 + (iVar15 >> (bVar12 & 0x1f));
            *puVar17 = (ushort)((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                       (ushort)((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                       (ushort)((uVar8 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
            DAT_10194310 = DAT_10194310 + iVar1;
            DAT_1019430c = DAT_1019430c + iVar2;
            DAT_10194308 = DAT_10194308 + iVar3;
            local_30 = local_30 + -1;
            puVar17 = puVar18;
            iVar20 = iVar19;
          } while (local_30 != 0);
        }
      } while (iVar16 < local_44);
    }
    if (local_44 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_44;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_44;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_44;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    iVar16 = (DAT_10194704 - iVar19 >> 0xc) * *(int *)(&DAT_101944f4 + local_44 * 4) >> 4;
    local_38 = (DAT_1019470c - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_44 * 4) >> 4;
  }
  else {
    local_38 = DAT_101943ac;
    iVar16 = DAT_101943a8;
    iVar19 = DAT_10194710;
    iVar21 = DAT_10194714;
  }
  if (0 < local_44) {
    local_30 = local_44;
    do {
      uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar19 >> 0x10 & uVar6) +
                                               iVar4 + ((iVar21 >> 0x10 & uVar7) << (bVar11 & 0x1f))
                                               ) * 4);
      iVar21 = iVar21 + local_38;
      *puVar18 = (ushort)((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                 (ushort)((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                 (ushort)((uVar8 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
      DAT_10194310 = DAT_10194310 + iVar1;
      DAT_1019430c = DAT_1019430c + iVar2;
      DAT_10194308 = DAT_10194308 + iVar3;
      local_30 = local_30 + -1;
      puVar18 = puVar18 + 1;
      iVar19 = iVar19 + iVar16;
    } while (local_30 != 0);
  }
  return;
}



// 0x100065e0 Rop09_555

void Rop09_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  uint uVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  undefined2 *puVar19;
  undefined2 *puVar20;
  uint uVar21;
  int iVar22;
  int iVar23;
  int local_54;
  ushort *local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_34;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_48 = DAT_1019449c;
  local_54 = DAT_101944b0;
  bVar14 = (byte)DAT_101944ac;
  puVar20 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar21 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar21;
    iVar23 = (DAT_10194714 >> 0x10) * uVar21;
    uVar21 = ((int)uVar21 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar23;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar11 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_54 = local_54 - iVar1;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
        iVar17 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
        iVar13 = ((int)uVar12 >> 4) * iVar5 - uVar21;
        iVar18 = DAT_1019470c - iVar23;
        if (0 < iVar1) {
          local_34 = iVar1;
          puVar19 = puVar20;
          do {
            puVar20 = puVar19 + 1;
            *puVar19 = (short)(uVar21 >> 0x10);
            uVar12 = *(uint *)(iVar7 + (uint)*(byte *)((iVar22 >> 0x10 & uVar8) +
                                                      iVar6 + ((iVar23 >> 0x10 & uVar9) <<
                                                              (bVar14 & 0x1f))) * 4);
            *local_48 = (ushort)((uVar12 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                        (ushort)((uVar12 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                        (ushort)((uVar12 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
            local_48 = local_48 + 1;
            iVar23 = iVar23 + (iVar18 >> (bVar15 & 0x1f));
            iVar22 = iVar22 + (iVar17 >> (bVar15 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            uVar21 = uVar21 + (iVar13 >> (bVar15 & 0x1f));
            local_34 = local_34 + -1;
            puVar19 = puVar20;
          } while (local_34 != 0);
        }
      } while (iVar1 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
    local_44 = (DAT_10194704 - iVar22 >> 0xc) * *(int *)(&DAT_101944f4 + local_54 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
    local_40 = (DAT_1019470c - iVar23 >> 0xc) * *(int *)(&DAT_101944f4 + local_54 * 4) >> 4;
    local_3c = ((int)(((int)uVar12 >> 4) * iVar5 - uVar21) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_54 * 4) >> 4;
    local_30 = local_54;
  }
  else {
    local_44 = DAT_101943a8;
    local_40 = DAT_101943ac;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    uVar21 = DAT_10194708;
    iVar22 = DAT_10194710;
    iVar23 = DAT_10194714;
  }
  if (0 < local_30) {
    do {
      *puVar20 = (short)(uVar21 >> 0x10);
      uVar12 = *(uint *)(iVar7 + (uint)*(byte *)((iVar22 >> 0x10 & uVar8) +
                                                iVar6 + ((iVar23 >> 0x10 & uVar9) << (bVar14 & 0x1f)
                                                        )) * 4);
      *local_48 = (ushort)((uVar12 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                  (ushort)((uVar12 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                  (ushort)((uVar12 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
      local_48 = local_48 + 1;
      iVar23 = iVar23 + local_40;
      iVar22 = iVar22 + local_44;
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      uVar21 = uVar21 + local_3c;
      local_30 = local_30 + -1;
      puVar20 = puVar20 + 1;
    } while (local_30 != 0);
  }
  return;
}



// 0x10006a80 Rop09_565

void Rop09_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  uint uVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  undefined2 *puVar19;
  undefined2 *puVar20;
  uint uVar21;
  int iVar22;
  int iVar23;
  int local_54;
  ushort *local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_34;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_48 = DAT_1019449c;
  local_54 = DAT_101944b0;
  bVar14 = (byte)DAT_101944ac;
  puVar20 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar21 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar21;
    iVar23 = (DAT_10194714 >> 0x10) * uVar21;
    uVar21 = ((int)uVar21 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar23;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar11 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_54 = local_54 - iVar1;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
        iVar17 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
        iVar13 = ((int)uVar12 >> 4) * iVar5 - uVar21;
        iVar18 = DAT_1019470c - iVar23;
        if (0 < iVar1) {
          local_34 = iVar1;
          puVar19 = puVar20;
          do {
            puVar20 = puVar19 + 1;
            *puVar19 = (short)(uVar21 >> 0x10);
            uVar12 = *(uint *)(iVar7 + (uint)*(byte *)((iVar22 >> 0x10 & uVar8) +
                                                      iVar6 + ((iVar23 >> 0x10 & uVar9) <<
                                                              (bVar14 & 0x1f))) * 4);
            *local_48 = (ushort)((uVar12 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                        (ushort)((uVar12 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                        (ushort)((uVar12 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
            local_48 = local_48 + 1;
            iVar23 = iVar23 + (iVar18 >> (bVar15 & 0x1f));
            iVar22 = iVar22 + (iVar17 >> (bVar15 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            uVar21 = uVar21 + (iVar13 >> (bVar15 & 0x1f));
            local_34 = local_34 + -1;
            puVar19 = puVar20;
          } while (local_34 != 0);
        }
      } while (iVar1 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
    local_44 = (DAT_10194704 - iVar22 >> 0xc) * *(int *)(&DAT_101944f4 + local_54 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
    local_40 = (DAT_1019470c - iVar23 >> 0xc) * *(int *)(&DAT_101944f4 + local_54 * 4) >> 4;
    local_3c = ((int)(((int)uVar12 >> 4) * iVar5 - uVar21) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_54 * 4) >> 4;
    local_30 = local_54;
  }
  else {
    local_44 = DAT_101943a8;
    local_40 = DAT_101943ac;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    uVar21 = DAT_10194708;
    iVar22 = DAT_10194710;
    iVar23 = DAT_10194714;
  }
  if (0 < local_30) {
    do {
      *puVar20 = (short)(uVar21 >> 0x10);
      uVar12 = *(uint *)(iVar7 + (uint)*(byte *)((iVar22 >> 0x10 & uVar8) +
                                                iVar6 + ((iVar23 >> 0x10 & uVar9) << (bVar14 & 0x1f)
                                                        )) * 4);
      *local_48 = (ushort)((uVar12 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                  (ushort)((uVar12 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                  (ushort)((uVar12 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
      local_48 = local_48 + 1;
      iVar23 = iVar23 + local_40;
      iVar22 = iVar22 + local_44;
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      uVar21 = uVar21 + local_3c;
      local_30 = local_30 + -1;
      puVar20 = puVar20 + 1;
    } while (local_30 != 0);
  }
  return;
}



// 0x10006f20 Rop10_555

void Rop10_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  int iVar16;
  int iVar17;
  ushort *puVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int local_58;
  ushort *local_54;
  uint local_50;
  int local_44;
  int local_40;
  int local_3c;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_58 = DAT_101944b0;
  local_54 = DAT_101944e4;
  bVar14 = (byte)DAT_101944ac;
  puVar18 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar19 = (DAT_10194714 >> 0x10) * uVar10;
    local_50 = ((int)uVar10 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar19;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar12 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_58 = local_58 - iVar1;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar17 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar13 = ((int)uVar10 >> 4) * iVar5 - local_50;
        iVar20 = DAT_1019470c - iVar19;
        if (0 < iVar1) {
          local_30 = iVar1;
          do {
            if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
              uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                        iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                                (bVar14 & 0x1f))) * 4);
              *puVar18 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                         (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                         (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
            }
            local_54 = local_54 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            iVar21 = iVar21 + (iVar17 >> (bVar15 & 0x1f));
            iVar19 = iVar19 + (iVar20 >> (bVar15 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            puVar18 = puVar18 + 1;
            local_50 = local_50 + (iVar13 >> (bVar15 & 0x1f));
            local_30 = local_30 + -1;
          } while (local_30 != 0);
        }
      } while (iVar1 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    iVar1 = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_44 = (DAT_10194704 - iVar21 >> 0xc) * iVar1 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    local_40 = (DAT_1019470c - iVar19 >> 0xc) * iVar1 >> 4;
    local_3c = ((int)(((int)uVar10 >> 4) * iVar5 - local_50) >> 0xc) * iVar1 >> 4;
  }
  else {
    local_40 = DAT_101943ac;
    local_44 = DAT_101943a8;
    local_3c = DAT_101943a4;
    local_50 = DAT_10194708;
    iVar19 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_58) {
    local_30 = local_58;
    do {
      if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
        uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                  iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                          (bVar14 & 0x1f))) * 4);
        *puVar18 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                   (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                   (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
      }
      local_54 = local_54 + 1;
      puVar18 = puVar18 + 1;
      iVar21 = iVar21 + local_44;
      iVar19 = iVar19 + local_40;
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_50 = local_50 + local_3c;
      local_30 = local_30 + -1;
    } while (local_30 != 0);
  }
  return;
}



// 0x10007400 Rop10_565

void Rop10_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  int iVar16;
  int iVar17;
  ushort *puVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int local_58;
  ushort *local_54;
  uint local_50;
  int local_44;
  int local_40;
  int local_3c;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_58 = DAT_101944b0;
  local_54 = DAT_101944e4;
  bVar14 = (byte)DAT_101944ac;
  puVar18 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar19 = (DAT_10194714 >> 0x10) * uVar10;
    local_50 = ((int)uVar10 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar19;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar12 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_58 = local_58 - iVar1;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar17 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar13 = ((int)uVar10 >> 4) * iVar5 - local_50;
        iVar20 = DAT_1019470c - iVar19;
        if (0 < iVar1) {
          local_30 = iVar1;
          do {
            if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
              uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                        iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                                (bVar14 & 0x1f))) * 4);
              *puVar18 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                         (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                         (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
            }
            local_54 = local_54 + 1;
            DAT_10194310 = DAT_10194310 + iVar2;
            iVar21 = iVar21 + (iVar17 >> (bVar15 & 0x1f));
            iVar19 = iVar19 + (iVar20 >> (bVar15 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            puVar18 = puVar18 + 1;
            local_50 = local_50 + (iVar13 >> (bVar15 & 0x1f));
            local_30 = local_30 + -1;
          } while (local_30 != 0);
        }
      } while (iVar1 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    iVar1 = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_44 = (DAT_10194704 - iVar21 >> 0xc) * iVar1 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    local_40 = (DAT_1019470c - iVar19 >> 0xc) * iVar1 >> 4;
    local_3c = ((int)(((int)uVar10 >> 4) * iVar5 - local_50) >> 0xc) * iVar1 >> 4;
  }
  else {
    local_40 = DAT_101943ac;
    local_44 = DAT_101943a8;
    local_3c = DAT_101943a4;
    local_50 = DAT_10194708;
    iVar19 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_58) {
    local_30 = local_58;
    do {
      if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
        uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                  iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                          (bVar14 & 0x1f))) * 4);
        *puVar18 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                   (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                   (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
      }
      local_54 = local_54 + 1;
      puVar18 = puVar18 + 1;
      iVar21 = iVar21 + local_44;
      iVar19 = iVar19 + local_40;
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_50 = local_50 + local_3c;
      local_30 = local_30 + -1;
    } while (local_30 != 0);
  }
  return;
}



// 0x100078e0 Rop11_555

void Rop11_555(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  int iVar16;
  int iVar17;
  ushort *puVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int local_54;
  ushort *local_50;
  uint local_4c;
  int local_40;
  int local_3c;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_50 = DAT_1019449c;
  local_54 = DAT_101944b0;
  bVar14 = (byte)DAT_101944ac;
  puVar18 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar19 = (DAT_10194714 >> 0x10) * uVar10;
    local_4c = ((int)uVar10 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar19;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar12 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_54 = local_54 - iVar1;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar17 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar13 = ((int)uVar10 >> 4) * iVar5 - local_4c;
        iVar20 = DAT_1019470c - iVar19;
        if (0 < iVar1) {
          local_30 = iVar1;
          do {
            if ((int)local_4c >> 0x10 < (int)(uint)*puVar18) {
              *puVar18 = (ushort)(local_4c >> 0x10);
              uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                        iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                                (bVar14 & 0x1f))) * 4);
              *local_50 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                          (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                          (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
            }
            puVar18 = puVar18 + 1;
            local_50 = local_50 + 1;
            iVar21 = iVar21 + (iVar17 >> (bVar15 & 0x1f));
            iVar19 = iVar19 + (iVar20 >> (bVar15 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            local_4c = local_4c + (iVar13 >> (bVar15 & 0x1f));
            local_30 = local_30 + -1;
          } while (local_30 != 0);
        }
      } while (iVar1 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    iVar1 = *(int *)(&DAT_101944f4 + local_54 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_40 = (DAT_10194704 - iVar21 >> 0xc) * iVar1 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    iVar11 = (DAT_1019470c - iVar19 >> 0xc) * iVar1 >> 4;
    local_3c = ((int)(((int)uVar10 >> 4) * iVar5 - local_4c) >> 0xc) * iVar1 >> 4;
  }
  else {
    local_40 = DAT_101943a8;
    local_4c = DAT_10194708;
    local_3c = DAT_101943a4;
    iVar19 = DAT_10194714;
    iVar11 = DAT_101943ac;
    iVar21 = DAT_10194710;
  }
  if (0 < local_54) {
    local_30 = local_54;
    do {
      if ((int)local_4c >> 0x10 < (int)(uint)*puVar18) {
        *puVar18 = (ushort)(local_4c >> 0x10);
        uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                  iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                          (bVar14 & 0x1f))) * 4);
        *local_50 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                    (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                    (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
      }
      puVar18 = puVar18 + 1;
      local_50 = local_50 + 1;
      iVar21 = iVar21 + local_40;
      iVar19 = iVar19 + iVar11;
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_4c = local_4c + local_3c;
      local_30 = local_30 + -1;
    } while (local_30 != 0);
  }
  return;
}



// 0x10007db0 Rop11_565

void Rop11_565(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  int iVar16;
  int iVar17;
  ushort *puVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int local_54;
  ushort *local_50;
  uint local_4c;
  int local_40;
  int local_3c;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943c0;
  iVar4 = DAT_101943b8;
  iVar3 = DAT_101943b4;
  iVar2 = DAT_101943b0;
  iVar1 = DAT_10194380;
  local_50 = DAT_1019449c;
  local_54 = DAT_101944b0;
  bVar14 = (byte)DAT_101944ac;
  puVar18 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar19 = (DAT_10194714 >> 0x10) * uVar10;
    local_4c = ((int)uVar10 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar19;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar12 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_54 = local_54 - iVar1;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar17 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar13 = ((int)uVar10 >> 4) * iVar5 - local_4c;
        iVar20 = DAT_1019470c - iVar19;
        if (0 < iVar1) {
          local_30 = iVar1;
          do {
            if ((int)local_4c >> 0x10 < (int)(uint)*puVar18) {
              *puVar18 = (ushort)(local_4c >> 0x10);
              uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                        iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                                (bVar14 & 0x1f))) * 4);
              *local_50 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                          (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                          (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
            }
            puVar18 = puVar18 + 1;
            local_50 = local_50 + 1;
            iVar21 = iVar21 + (iVar17 >> (bVar15 & 0x1f));
            iVar19 = iVar19 + (iVar20 >> (bVar15 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar2;
            DAT_1019430c = DAT_1019430c + iVar3;
            DAT_10194308 = DAT_10194308 + iVar4;
            local_4c = local_4c + (iVar13 >> (bVar15 & 0x1f));
            local_30 = local_30 + -1;
          } while (local_30 != 0);
        }
      } while (iVar1 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    iVar1 = *(int *)(&DAT_101944f4 + local_54 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_40 = (DAT_10194704 - iVar21 >> 0xc) * iVar1 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    iVar11 = (DAT_1019470c - iVar19 >> 0xc) * iVar1 >> 4;
    local_3c = ((int)(((int)uVar10 >> 4) * iVar5 - local_4c) >> 0xc) * iVar1 >> 4;
  }
  else {
    local_40 = DAT_101943a8;
    local_4c = DAT_10194708;
    local_3c = DAT_101943a4;
    iVar19 = DAT_10194714;
    iVar11 = DAT_101943ac;
    iVar21 = DAT_10194710;
  }
  if (0 < local_54) {
    local_30 = local_54;
    do {
      if ((int)local_4c >> 0x10 < (int)(uint)*puVar18) {
        *puVar18 = (ushort)(local_4c >> 0x10);
        uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                  iVar6 + ((iVar19 >> 0x10 & uVar9) <<
                                                          (bVar14 & 0x1f))) * 4);
        *local_50 = (ushort)((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                    (ushort)((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                    (ushort)((uVar10 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
      }
      puVar18 = puVar18 + 1;
      local_50 = local_50 + 1;
      iVar21 = iVar21 + local_40;
      iVar19 = iVar19 + iVar11;
      DAT_10194310 = DAT_10194310 + iVar2;
      DAT_1019430c = DAT_1019430c + iVar3;
      DAT_10194308 = DAT_10194308 + iVar4;
      local_4c = local_4c + local_3c;
      local_30 = local_30 + -1;
    } while (local_30 != 0);
  }
  return;
}



// 0x10008280 Rop12_555

void Rop12_555(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  byte bVar12;
  byte bVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  uint uVar20;
  int iVar21;
  int iVar22;
  int local_54;
  int local_50;
  int local_4c;
  undefined2 *local_44;
  ushort *local_40;
  int local_3c;
  int local_28;
  
  iVar22 = DAT_10194714;
  iVar21 = DAT_10194710;
  uVar20 = DAT_10194708;
  uVar5 = DAT_101944b8;
  uVar4 = DAT_101944b4;
  iVar14 = DAT_101944b0;
  iVar3 = DAT_101944a4;
  iVar2 = DAT_101944a0;
  iVar18 = DAT_101943c0;
  iVar11 = DAT_101943ac;
  iVar10 = DAT_101943a8;
  uVar1 = DAT_10194384;
  iVar19 = DAT_10194380;
  local_40 = DAT_1019449c;
  local_44 = DAT_101944e4;
  local_54 = DAT_101944b0;
  bVar12 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar20 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar20;
    iVar22 = (DAT_10194714 >> 0x10) * uVar20;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar22;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    uVar20 = ((int)uVar20 >> 4) * iVar18;
    if (iVar19 < iVar14) {
      bVar13 = (byte)uVar1;
      iVar11 = DAT_101943a8 << (bVar13 & 0x1f);
      iVar10 = DAT_101943a4 << (bVar13 & 0x1f);
      iVar14 = DAT_101943ac << (bVar13 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar10;
        local_54 = local_54 - iVar19;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
        iVar15 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar14;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
        iVar16 = DAT_1019470c - iVar22;
        iVar7 = ((int)uVar6 >> 4) * iVar18 - uVar20;
        Rop_SetupConstants();
        iVar17 = DAT_10194318 - DAT_10194310;
        iVar8 = DAT_10194320 - DAT_1019430c;
        iVar9 = DAT_10194314 - DAT_10194308;
        if (0 < iVar19) {
          local_28 = iVar19;
          do {
            *local_44 = (short)(uVar20 >> 0x10);
            local_44 = local_44 + 1;
            uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar21 >> 0x10 & uVar4) +
                                                     iVar2 + ((iVar22 >> 0x10 & uVar5) <<
                                                             (bVar12 & 0x1f))) * 4);
            *local_40 = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                        (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                        (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
            local_40 = local_40 + 1;
            iVar21 = iVar21 + (iVar15 >> (bVar13 & 0x1f));
            iVar22 = iVar22 + (iVar16 >> (bVar13 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar17 >> (bVar13 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar8 >> (bVar13 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar9 >> (bVar13 & 0x1f));
            uVar20 = uVar20 + (iVar7 >> (bVar13 & 0x1f));
            local_28 = local_28 + -1;
          } while (local_28 != 0);
        }
      } while (iVar19 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    iVar19 = *(int *)(&DAT_101944f4 + local_54 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
    local_50 = (DAT_10194704 - iVar21 >> 0xc) * iVar19 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
    local_4c = (DAT_1019470c - iVar22 >> 0xc) * iVar19 >> 4;
    local_3c = ((int)(((int)uVar6 >> 4) * iVar18 - uVar20) >> 0xc) * iVar19 >> 4;
  }
  else {
    local_50 = DAT_101943a8;
    local_4c = DAT_101943ac;
    local_3c = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    iVar19 = *(int *)(&DAT_101944f4 + iVar14 * 4);
    DAT_10194704 = iVar10 * iVar14 + iVar21;
    DAT_1019470c = iVar11 * iVar14 + iVar22;
  }
  Rop_SetupConstants();
  iVar18 = DAT_10194318 - DAT_10194310;
  iVar10 = DAT_10194320 - DAT_1019430c;
  iVar11 = DAT_10194314 - DAT_10194308;
  if (0 < local_54) {
    local_28 = local_54;
    do {
      *local_44 = (short)(uVar20 >> 0x10);
      local_44 = local_44 + 1;
      uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar21 >> 0x10 & uVar4) +
                                               iVar2 + ((iVar22 >> 0x10 & uVar5) << (bVar12 & 0x1f))
                                               ) * 4);
      *local_40 = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                  (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                  (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
      local_40 = local_40 + 1;
      iVar21 = iVar21 + local_50;
      iVar22 = iVar22 + local_4c;
      DAT_10194310 = DAT_10194310 + ((iVar18 >> 0xc) * iVar19 >> 4);
      DAT_1019430c = DAT_1019430c + ((iVar10 >> 0xc) * iVar19 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar11 >> 0xc) * iVar19 >> 4);
      uVar20 = uVar20 + local_3c;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  return;
}



// 0x10008820 Rop12_565

void Rop12_565(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  byte bVar12;
  byte bVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  uint uVar20;
  int iVar21;
  int iVar22;
  int local_54;
  int local_50;
  int local_4c;
  undefined2 *local_44;
  ushort *local_40;
  int local_3c;
  int local_28;
  
  iVar22 = DAT_10194714;
  iVar21 = DAT_10194710;
  uVar20 = DAT_10194708;
  uVar5 = DAT_101944b8;
  uVar4 = DAT_101944b4;
  iVar14 = DAT_101944b0;
  iVar3 = DAT_101944a4;
  iVar2 = DAT_101944a0;
  iVar18 = DAT_101943c0;
  iVar11 = DAT_101943ac;
  iVar10 = DAT_101943a8;
  uVar1 = DAT_10194384;
  iVar19 = DAT_10194380;
  local_40 = DAT_1019449c;
  local_44 = DAT_101944e4;
  local_54 = DAT_101944b0;
  bVar12 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar20 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar20;
    iVar22 = (DAT_10194714 >> 0x10) * uVar20;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar22;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    uVar20 = ((int)uVar20 >> 4) * iVar18;
    if (iVar19 < iVar14) {
      bVar13 = (byte)uVar1;
      iVar11 = DAT_101943a8 << (bVar13 & 0x1f);
      iVar10 = DAT_101943a4 << (bVar13 & 0x1f);
      iVar14 = DAT_101943ac << (bVar13 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar10;
        local_54 = local_54 - iVar19;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
        iVar15 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar14;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
        iVar16 = DAT_1019470c - iVar22;
        iVar7 = ((int)uVar6 >> 4) * iVar18 - uVar20;
        Rop_SetupConstants();
        iVar17 = DAT_10194318 - DAT_10194310;
        iVar8 = DAT_10194320 - DAT_1019430c;
        iVar9 = DAT_10194314 - DAT_10194308;
        if (0 < iVar19) {
          local_28 = iVar19;
          do {
            *local_44 = (short)(uVar20 >> 0x10);
            local_44 = local_44 + 1;
            uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar21 >> 0x10 & uVar4) +
                                                     iVar2 + ((iVar22 >> 0x10 & uVar5) <<
                                                             (bVar12 & 0x1f))) * 4);
            *local_40 = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                        (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                        (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
            local_40 = local_40 + 1;
            iVar21 = iVar21 + (iVar15 >> (bVar13 & 0x1f));
            iVar22 = iVar22 + (iVar16 >> (bVar13 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar17 >> (bVar13 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar8 >> (bVar13 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar9 >> (bVar13 & 0x1f));
            uVar20 = uVar20 + (iVar7 >> (bVar13 & 0x1f));
            local_28 = local_28 + -1;
          } while (local_28 != 0);
        }
      } while (iVar19 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    iVar19 = *(int *)(&DAT_101944f4 + local_54 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
    local_50 = (DAT_10194704 - iVar21 >> 0xc) * iVar19 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
    local_4c = (DAT_1019470c - iVar22 >> 0xc) * iVar19 >> 4;
    local_3c = ((int)(((int)uVar6 >> 4) * iVar18 - uVar20) >> 0xc) * iVar19 >> 4;
  }
  else {
    local_50 = DAT_101943a8;
    local_4c = DAT_101943ac;
    local_3c = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    iVar19 = *(int *)(&DAT_101944f4 + iVar14 * 4);
    DAT_10194704 = iVar10 * iVar14 + iVar21;
    DAT_1019470c = iVar11 * iVar14 + iVar22;
  }
  Rop_SetupConstants();
  iVar18 = DAT_10194318 - DAT_10194310;
  iVar10 = DAT_10194320 - DAT_1019430c;
  iVar11 = DAT_10194314 - DAT_10194308;
  if (0 < local_54) {
    local_28 = local_54;
    do {
      *local_44 = (short)(uVar20 >> 0x10);
      local_44 = local_44 + 1;
      uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar21 >> 0x10 & uVar4) +
                                               iVar2 + ((iVar22 >> 0x10 & uVar5) << (bVar12 & 0x1f))
                                               ) * 4);
      *local_40 = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                  (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                  (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
      local_40 = local_40 + 1;
      iVar21 = iVar21 + local_50;
      iVar22 = iVar22 + local_4c;
      DAT_10194310 = DAT_10194310 + ((iVar18 >> 0xc) * iVar19 >> 4);
      DAT_1019430c = DAT_1019430c + ((iVar10 >> 0xc) * iVar19 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar11 >> 0xc) * iVar19 >> 4);
      uVar20 = uVar20 + local_3c;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  return;
}



// 0x10008dc0 Rop14_555

void Rop14_555(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  byte bVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  int local_54;
  uint local_50;
  ushort *local_4c;
  int local_48;
  int local_44;
  int local_3c;
  int local_28;
  
  iVar20 = DAT_10194714;
  iVar22 = DAT_10194710;
  puVar19 = DAT_101944e4;
  uVar5 = DAT_101944b8;
  uVar4 = DAT_101944b4;
  iVar15 = DAT_101944b0;
  iVar3 = DAT_101944a4;
  iVar2 = DAT_101944a0;
  iVar14 = DAT_101943c0;
  iVar13 = DAT_101943ac;
  iVar10 = DAT_101943a8;
  uVar1 = DAT_10194384;
  iVar21 = DAT_10194380;
  local_4c = DAT_1019449c;
  local_54 = DAT_101944b0;
  bVar11 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar6;
    iVar20 = (DAT_10194714 >> 0x10) * uVar6;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar20;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_50 = ((int)uVar6 >> 4) * iVar14;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    if (iVar21 < iVar15) {
      bVar12 = (byte)uVar1;
      iVar13 = DAT_101943a8 << (bVar12 & 0x1f);
      iVar10 = DAT_101943a4 << (bVar12 & 0x1f);
      iVar15 = DAT_101943ac << (bVar12 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar10;
        local_54 = local_54 - iVar21;
        DAT_10194710 = DAT_10194710 + iVar13;
        uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
        iVar16 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar15;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
        iVar17 = DAT_1019470c - iVar20;
        iVar7 = ((int)uVar6 >> 4) * iVar14 - local_50;
        Rop_SetupConstants();
        iVar18 = DAT_10194318 - DAT_10194310;
        iVar8 = DAT_10194320 - DAT_1019430c;
        iVar9 = DAT_10194314 - DAT_10194308;
        if (0 < iVar21) {
          local_28 = iVar21;
          do {
            if ((int)local_50 >> 0x10 < (int)(uint)*puVar19) {
              *puVar19 = (ushort)(local_50 >> 0x10);
              uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar22 >> 0x10 & uVar4) +
                                                       iVar2 + ((iVar20 >> 0x10 & uVar5) <<
                                                               (bVar11 & 0x1f))) * 4);
              *local_4c = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                          (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                          (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
            }
            local_4c = local_4c + 1;
            puVar19 = puVar19 + 1;
            iVar22 = iVar22 + (iVar16 >> (bVar12 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar18 >> (bVar12 & 0x1f));
            iVar20 = iVar20 + (iVar17 >> (bVar12 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar8 >> (bVar12 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar9 >> (bVar12 & 0x1f));
            local_50 = local_50 + (iVar7 >> (bVar12 & 0x1f));
            local_28 = local_28 + -1;
          } while (local_28 != 0);
        }
      } while (iVar21 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    iVar21 = *(int *)(&DAT_101944f4 + local_54 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
    local_48 = (DAT_10194704 - iVar22 >> 0xc) * iVar21 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
    local_44 = (DAT_1019470c - iVar20 >> 0xc) * iVar21 >> 4;
    local_3c = ((int)(((int)uVar6 >> 4) * iVar14 - local_50) >> 0xc) * iVar21 >> 4;
  }
  else {
    local_48 = DAT_101943a8;
    local_44 = DAT_101943ac;
    local_50 = DAT_10194708;
    local_3c = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    iVar21 = *(int *)(&DAT_101944f4 + iVar15 * 4);
    DAT_10194704 = iVar10 * iVar15 + iVar22;
    DAT_1019470c = iVar13 * iVar15 + iVar20;
  }
  Rop_SetupConstants();
  iVar10 = DAT_10194318 - DAT_10194310;
  iVar13 = DAT_10194320 - DAT_1019430c;
  iVar14 = DAT_10194314 - DAT_10194308;
  if (0 < local_54) {
    local_28 = local_54;
    do {
      if ((int)local_50 >> 0x10 < (int)(uint)*puVar19) {
        *puVar19 = (ushort)(local_50 >> 0x10);
        uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar22 >> 0x10 & uVar4) +
                                                 iVar2 + ((iVar20 >> 0x10 & uVar5) <<
                                                         (bVar11 & 0x1f))) * 4);
        *local_4c = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x15) & 0x3e0 |
                    (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                    (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0x10) & 0x7c00;
      }
      local_4c = local_4c + 1;
      puVar19 = puVar19 + 1;
      iVar22 = iVar22 + local_48;
      DAT_10194310 = DAT_10194310 + ((iVar10 >> 0xc) * iVar21 >> 4);
      iVar20 = iVar20 + local_44;
      DAT_1019430c = DAT_1019430c + ((iVar13 >> 0xc) * iVar21 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar14 >> 0xc) * iVar21 >> 4);
      local_50 = local_50 + local_3c;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  return;
}



// 0x100093b0 Rop14_565

void Rop14_565(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  byte bVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  int local_54;
  uint local_50;
  ushort *local_4c;
  int local_48;
  int local_44;
  int local_3c;
  int local_28;
  
  iVar20 = DAT_10194714;
  iVar22 = DAT_10194710;
  puVar19 = DAT_101944e4;
  uVar5 = DAT_101944b8;
  uVar4 = DAT_101944b4;
  iVar15 = DAT_101944b0;
  iVar3 = DAT_101944a4;
  iVar2 = DAT_101944a0;
  iVar14 = DAT_101943c0;
  iVar13 = DAT_101943ac;
  iVar10 = DAT_101943a8;
  uVar1 = DAT_10194384;
  iVar21 = DAT_10194380;
  local_4c = DAT_1019449c;
  local_54 = DAT_101944b0;
  bVar11 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar6;
    iVar20 = (DAT_10194714 >> 0x10) * uVar6;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar20;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_50 = ((int)uVar6 >> 4) * iVar14;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    if (iVar21 < iVar15) {
      bVar12 = (byte)uVar1;
      iVar13 = DAT_101943a8 << (bVar12 & 0x1f);
      iVar10 = DAT_101943a4 << (bVar12 & 0x1f);
      iVar15 = DAT_101943ac << (bVar12 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar10;
        local_54 = local_54 - iVar21;
        DAT_10194710 = DAT_10194710 + iVar13;
        uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
        iVar16 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar15;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
        iVar17 = DAT_1019470c - iVar20;
        iVar7 = ((int)uVar6 >> 4) * iVar14 - local_50;
        Rop_SetupConstants();
        iVar18 = DAT_10194318 - DAT_10194310;
        iVar8 = DAT_10194320 - DAT_1019430c;
        iVar9 = DAT_10194314 - DAT_10194308;
        if (0 < iVar21) {
          local_28 = iVar21;
          do {
            if ((int)local_50 >> 0x10 < (int)(uint)*puVar19) {
              *puVar19 = (ushort)(local_50 >> 0x10);
              uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar22 >> 0x10 & uVar4) +
                                                       iVar2 + ((iVar20 >> 0x10 & uVar5) <<
                                                               (bVar11 & 0x1f))) * 4);
              *local_4c = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                          (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                          (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
            }
            local_4c = local_4c + 1;
            puVar19 = puVar19 + 1;
            iVar22 = iVar22 + (iVar16 >> (bVar12 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar18 >> (bVar12 & 0x1f));
            iVar20 = iVar20 + (iVar17 >> (bVar12 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar8 >> (bVar12 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar9 >> (bVar12 & 0x1f));
            local_50 = local_50 + (iVar7 >> (bVar12 & 0x1f));
            local_28 = local_28 + -1;
          } while (local_28 != 0);
        }
      } while (iVar21 < local_54);
    }
    if (local_54 < 1) {
      return;
    }
    iVar21 = *(int *)(&DAT_101944f4 + local_54 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_54;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_54;
    uVar6 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar6;
    local_48 = (DAT_10194704 - iVar22 >> 0xc) * iVar21 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_54;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar6;
    local_44 = (DAT_1019470c - iVar20 >> 0xc) * iVar21 >> 4;
    local_3c = ((int)(((int)uVar6 >> 4) * iVar14 - local_50) >> 0xc) * iVar21 >> 4;
  }
  else {
    local_48 = DAT_101943a8;
    local_44 = DAT_101943ac;
    local_50 = DAT_10194708;
    local_3c = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    iVar21 = *(int *)(&DAT_101944f4 + iVar15 * 4);
    DAT_10194704 = iVar10 * iVar15 + iVar22;
    DAT_1019470c = iVar13 * iVar15 + iVar20;
  }
  Rop_SetupConstants();
  iVar10 = DAT_10194318 - DAT_10194310;
  iVar13 = DAT_10194320 - DAT_1019430c;
  iVar14 = DAT_10194314 - DAT_10194308;
  if (0 < local_54) {
    local_28 = local_54;
    do {
      if ((int)local_50 >> 0x10 < (int)(uint)*puVar19) {
        *puVar19 = (ushort)(local_50 >> 0x10);
        uVar6 = *(uint *)(iVar3 + (uint)*(byte *)((iVar22 >> 0x10 & uVar4) +
                                                 iVar2 + ((iVar20 >> 0x10 & uVar5) <<
                                                         (bVar11 & 0x1f))) * 4);
        *local_4c = (ushort)((uVar6 >> 8 & 0xff) * DAT_1019430c >> 0x14) & 0x7e0 |
                    (ushort)((uVar6 >> 0x10 & 0xff) * DAT_10194308 >> 0x1a) |
                    (ushort)((uVar6 & 0xff) * DAT_10194310 >> 0xf) & 0xf800;
      }
      local_4c = local_4c + 1;
      puVar19 = puVar19 + 1;
      iVar22 = iVar22 + local_48;
      DAT_10194310 = DAT_10194310 + ((iVar10 >> 0xc) * iVar21 >> 4);
      iVar20 = iVar20 + local_44;
      DAT_1019430c = DAT_1019430c + ((iVar13 >> 0xc) * iVar21 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar14 >> 0xc) * iVar21 >> 4);
      local_50 = local_50 + local_3c;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  return;
}



// 0x100099a0 Rop15_555

void Rop15_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  ushort *puVar20;
  int iVar21;
  int local_4c;
  int local_48;
  int local_3c;
  int local_38;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_4c = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar20 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar18 = (DAT_10194714 >> 0x10) * uVar10;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar18;
    local_48 = iVar18;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar15 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar12 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar15;
        local_4c = local_4c - iVar2;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar16 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar17 = DAT_1019470c - iVar18;
        if (0 < iVar2) {
          local_30 = iVar2;
          puVar19 = puVar20;
          do {
            uVar1 = *puVar19;
            puVar20 = puVar19 + 1;
            uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                      iVar6 + ((iVar18 >> 0x10 & uVar9) <<
                                                              (bVar13 & 0x1f))) * 4);
            iVar21 = iVar21 + (iVar16 >> (bVar14 & 0x1f));
            *puVar19 = ((ushort)((int)(((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304
                                      + ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                       (ushort)((((uVar10 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                       0xffe0 | (ushort)((int)(((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                               DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >>
                                        7);
            iVar18 = local_48 + (iVar17 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_30 = local_30 + -1;
            puVar19 = puVar20;
            local_48 = iVar18;
          } while (local_30 != 0);
        }
      } while (iVar2 < local_4c);
    }
    if (local_4c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_4c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_4c;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_3c = (DAT_10194704 - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_4c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    local_38 = (DAT_1019470c - iVar18 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    local_30 = local_4c;
  }
  else {
    local_48 = DAT_10194714;
    local_3c = DAT_101943a8;
    local_38 = DAT_101943ac;
    local_30 = DAT_101944b0;
    iVar18 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      uVar1 = *puVar20;
      uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                iVar6 + ((iVar18 >> 0x10 & uVar9) << (bVar13 & 0x1f)
                                                        )) * 4);
      iVar21 = iVar21 + local_3c;
      *puVar20 = ((ushort)((int)(((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                 (ushort)((((uVar10 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                           ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) & 0xffe0
                 | (ushort)((int)(((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      iVar18 = local_48 + local_38;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_30 = local_30 + -1;
      puVar20 = puVar20 + 1;
      local_48 = iVar18;
    } while (local_30 != 0);
  }
  return;
}



// 0x10009e60 Rop15_565

void Rop15_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  ushort *puVar20;
  int iVar21;
  int local_4c;
  int local_48;
  int local_3c;
  int local_38;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_4c = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar20 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar18 = (DAT_10194714 >> 0x10) * uVar10;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar18;
    local_48 = iVar18;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar15 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar12 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar15;
        local_4c = local_4c - iVar2;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar16 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar17 = DAT_1019470c - iVar18;
        if (0 < iVar2) {
          local_30 = iVar2;
          puVar19 = puVar20;
          do {
            uVar1 = *puVar19;
            puVar20 = puVar19 + 1;
            uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                      iVar6 + ((iVar18 >> 0x10 & uVar9) <<
                                                              (bVar13 & 0x1f))) * 4);
            iVar21 = iVar21 + (iVar16 >> (bVar14 & 0x1f));
            *puVar19 = ((ushort)((int)(((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304
                                      + ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                       (ushort)((((uVar10 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) &
                       0xffe0 | (ushort)((int)(((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                               DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >>
                                        7);
            iVar18 = local_48 + (iVar17 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_30 = local_30 + -1;
            puVar19 = puVar20;
            local_48 = iVar18;
          } while (local_30 != 0);
        }
      } while (iVar2 < local_4c);
    }
    if (local_4c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_4c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_4c;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_3c = (DAT_10194704 - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_4c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    local_38 = (DAT_1019470c - iVar18 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    local_30 = local_4c;
  }
  else {
    local_48 = DAT_10194714;
    local_3c = DAT_101943a8;
    local_38 = DAT_101943ac;
    local_30 = DAT_101944b0;
    iVar18 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      uVar1 = *puVar20;
      uVar10 = *(uint *)(iVar7 + (uint)*(byte *)((iVar21 >> 0x10 & uVar8) +
                                                iVar6 + ((iVar18 >> 0x10 & uVar9) << (bVar13 & 0x1f)
                                                        )) * 4);
      iVar21 = iVar21 + local_3c;
      *puVar20 = ((ushort)((int)(((uVar10 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                 (ushort)((((uVar10 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                           ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) & 0xffe0 |
                 (ushort)((int)(((uVar10 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304 +
                               (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      iVar18 = local_48 + local_38;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_30 = local_30 + -1;
      puVar20 = puVar20 + 1;
      local_48 = iVar18;
    } while (local_30 != 0);
  }
  return;
}



// 0x1000a320 Rop16_555

void Rop16_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  uint uVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  uint uVar21;
  ushort *puVar22;
  ushort *puVar23;
  int iVar24;
  int local_5c;
  int local_54;
  uint local_50;
  undefined2 *local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_34;
  int local_30;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_48 = DAT_101944e4;
  local_5c = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar21 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar21;
    iVar20 = (DAT_10194714 >> 0x10) * uVar21;
    uVar21 = ((int)uVar21 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar20;
    local_54 = iVar20;
    local_50 = uVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar12 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_5c = local_5c - iVar2;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
        iVar18 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
        iVar14 = ((int)uVar13 >> 4) * iVar6 - uVar21;
        iVar19 = DAT_1019470c - iVar20;
        if (0 < iVar2) {
          local_34 = iVar2;
          puVar22 = puVar23;
          do {
            *local_48 = (short)(uVar21 >> 0x10);
            local_48 = local_48 + 1;
            uVar1 = *puVar22;
            puVar23 = puVar22 + 1;
            uVar21 = *(uint *)(iVar8 + (uint)*(byte *)((iVar24 >> 0x10 & uVar9) +
                                                      iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                              (bVar15 & 0x1f))) * 4);
            iVar24 = iVar24 + (iVar18 >> (bVar16 & 0x1f));
            *puVar22 = ((ushort)((int)(((uVar21 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304
                                      + ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                       (ushort)((((uVar21 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                       0xffe0 | (ushort)((int)(((uVar21 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                               DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >>
                                        7);
            iVar20 = local_54 + (iVar19 >> (bVar16 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar21 = local_50 + (iVar14 >> (bVar16 & 0x1f));
            local_34 = local_34 + -1;
            puVar22 = puVar23;
            local_54 = iVar20;
            local_50 = uVar21;
          } while (local_34 != 0);
        }
      } while (iVar2 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    iVar2 = *(int *)(&DAT_101944f4 + local_5c * 4);
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
    local_44 = (DAT_10194704 - iVar24 >> 0xc) * iVar2 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
    local_40 = (DAT_1019470c - iVar20 >> 0xc) * iVar2 >> 4;
    local_3c = ((int)(((int)uVar13 >> 4) * iVar6 - uVar21) >> 0xc) * iVar2 >> 4;
    local_30 = local_5c;
  }
  else {
    local_44 = DAT_101943a8;
    local_54 = DAT_10194714;
    local_40 = DAT_101943ac;
    local_50 = DAT_10194708;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar20 = DAT_10194714;
    uVar21 = DAT_10194708;
    iVar24 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      *local_48 = (short)(uVar21 >> 0x10);
      local_48 = local_48 + 1;
      uVar1 = *puVar23;
      uVar21 = *(uint *)(iVar8 + (uint)*(byte *)((iVar24 >> 0x10 & uVar9) +
                                                iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                        (bVar15 & 0x1f))) * 4);
      iVar24 = iVar24 + local_44;
      *puVar23 = ((ushort)((int)(((uVar21 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                 (ushort)((((uVar21 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                           ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) & 0xffe0
                 | (ushort)((int)(((uVar21 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      iVar20 = local_54 + local_40;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_10194308 = DAT_10194308 + iVar5;
      uVar21 = local_50 + local_3c;
      local_30 = local_30 + -1;
      puVar23 = puVar23 + 1;
      local_54 = iVar20;
      local_50 = uVar21;
    } while (local_30 != 0);
  }
  return;
}



// 0x1000a890 Rop16_565

void Rop16_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  uint uVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  uint uVar21;
  ushort *puVar22;
  ushort *puVar23;
  int iVar24;
  int local_5c;
  int local_54;
  uint local_50;
  undefined2 *local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_34;
  int local_30;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_48 = DAT_101944e4;
  local_5c = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar21 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar21;
    iVar20 = (DAT_10194714 >> 0x10) * uVar21;
    uVar21 = ((int)uVar21 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar20;
    local_54 = iVar20;
    local_50 = uVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar12 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_5c = local_5c - iVar2;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
        iVar18 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
        iVar14 = ((int)uVar13 >> 4) * iVar6 - uVar21;
        iVar19 = DAT_1019470c - iVar20;
        if (0 < iVar2) {
          local_34 = iVar2;
          puVar22 = puVar23;
          do {
            *local_48 = (short)(uVar21 >> 0x10);
            local_48 = local_48 + 1;
            uVar1 = *puVar22;
            puVar23 = puVar22 + 1;
            uVar21 = *(uint *)(iVar8 + (uint)*(byte *)((iVar24 >> 0x10 & uVar9) +
                                                      iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                              (bVar15 & 0x1f))) * 4);
            iVar24 = iVar24 + (iVar18 >> (bVar16 & 0x1f));
            *puVar22 = ((ushort)((int)(((uVar21 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304
                                      + ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                       (ushort)((((uVar21 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) &
                       0xffe0 | (ushort)((int)(((uVar21 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                               DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >>
                                        7);
            iVar20 = local_54 + (iVar19 >> (bVar16 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar21 = local_50 + (iVar14 >> (bVar16 & 0x1f));
            local_34 = local_34 + -1;
            puVar22 = puVar23;
            local_54 = iVar20;
            local_50 = uVar21;
          } while (local_34 != 0);
        }
      } while (iVar2 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    iVar2 = *(int *)(&DAT_101944f4 + local_5c * 4);
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
    local_44 = (DAT_10194704 - iVar24 >> 0xc) * iVar2 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
    local_40 = (DAT_1019470c - iVar20 >> 0xc) * iVar2 >> 4;
    local_3c = ((int)(((int)uVar13 >> 4) * iVar6 - uVar21) >> 0xc) * iVar2 >> 4;
    local_30 = local_5c;
  }
  else {
    local_44 = DAT_101943a8;
    local_54 = DAT_10194714;
    local_40 = DAT_101943ac;
    local_50 = DAT_10194708;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar20 = DAT_10194714;
    uVar21 = DAT_10194708;
    iVar24 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      *local_48 = (short)(uVar21 >> 0x10);
      local_48 = local_48 + 1;
      uVar1 = *puVar23;
      uVar21 = *(uint *)(iVar8 + (uint)*(byte *)((iVar24 >> 0x10 & uVar9) +
                                                iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                        (bVar15 & 0x1f))) * 4);
      iVar24 = iVar24 + local_44;
      *puVar23 = ((ushort)((int)(((uVar21 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                 (ushort)((((uVar21 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                           ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) & 0xffe0 |
                 (ushort)((int)(((uVar21 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304 +
                               (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      iVar20 = local_54 + local_40;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_10194308 = DAT_10194308 + iVar5;
      uVar21 = local_50 + local_3c;
      local_30 = local_30 + -1;
      puVar23 = puVar23 + 1;
      local_54 = iVar20;
      local_50 = uVar21;
    } while (local_30 != 0);
  }
  return;
}



// 0x1000ae00 Rop17_555

void Rop17_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  ushort *puVar22;
  int iVar23;
  int local_60;
  uint local_5c;
  int local_54;
  int local_4c;
  int local_48;
  int local_44;
  int local_34;
  int local_30;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_60 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar21 = DAT_101944e4;
  puVar22 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar23 = (DAT_10194710 >> 0x10) * uVar11;
    iVar20 = (DAT_10194714 >> 0x10) * uVar11;
    local_5c = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar23;
    DAT_1019470c = iVar20;
    local_54 = iVar20;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      local_34 = iVar23;
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_60 = local_60 - iVar2;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar23;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar20;
        iVar14 = ((int)uVar11 >> 4) * iVar6 - local_5c;
        if (0 < iVar2) {
          local_30 = iVar2;
          do {
            if ((int)local_5c >> 0x10 < (int)(uint)*puVar21) {
              uVar1 = *puVar22;
              uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar23 >> 0x10 & uVar9) +
                                                        iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                                (bVar15 & 0x1f))) * 4);
              *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) *
                                         DAT_10194304 +
                                        ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                         (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                   ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                         0xffe0 | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_54;
              iVar23 = local_34;
            }
            puVar21 = puVar21 + 1;
            puVar22 = puVar22 + 1;
            iVar23 = iVar23 + (iVar18 >> (bVar16 & 0x1f));
            iVar20 = iVar20 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_5c = local_5c + (iVar14 >> (bVar16 & 0x1f));
            local_30 = local_30 + -1;
            local_54 = iVar20;
            local_34 = iVar23;
          } while (local_30 != 0);
        }
      } while (iVar2 < local_60);
    }
    if (local_60 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_60;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_60;
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_4c = (DAT_10194704 - iVar23 >> 0xc) * *(int *)(&DAT_101944f4 + local_60 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_60;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_48 = (DAT_1019470c - iVar20 >> 0xc) * *(int *)(&DAT_101944f4 + local_60 * 4) >> 4;
    local_44 = ((int)(((int)uVar11 >> 4) * iVar6 - local_5c) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_60 * 4) >> 4;
    local_30 = local_60;
  }
  else {
    local_4c = DAT_101943a8;
    local_48 = DAT_101943ac;
    local_54 = DAT_10194714;
    local_5c = DAT_10194708;
    local_44 = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar20 = DAT_10194714;
    iVar23 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      if ((int)local_5c >> 0x10 < (int)(uint)*puVar21) {
        uVar1 = *puVar22;
        uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar23 >> 0x10 & uVar9) +
                                                  iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                          (bVar15 & 0x1f))) * 4);
        *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                   (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                             ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                   0xffe0 | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                           DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_54;
      }
      puVar21 = puVar21 + 1;
      puVar22 = puVar22 + 1;
      iVar23 = iVar23 + local_4c;
      iVar20 = iVar20 + local_48;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_5c = local_5c + local_44;
      local_30 = local_30 + -1;
      local_54 = iVar20;
    } while (local_30 != 0);
  }
  return;
}



// 0x1000b3a0 Rop17_565

void Rop17_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  ushort *puVar22;
  int iVar23;
  int local_60;
  uint local_5c;
  int local_54;
  int local_4c;
  int local_48;
  int local_44;
  int local_34;
  int local_30;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_60 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar21 = DAT_101944e4;
  puVar22 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar23 = (DAT_10194710 >> 0x10) * uVar11;
    iVar20 = (DAT_10194714 >> 0x10) * uVar11;
    local_5c = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar23;
    DAT_1019470c = iVar20;
    local_54 = iVar20;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      local_34 = iVar23;
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_60 = local_60 - iVar2;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar23;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar20;
        iVar14 = ((int)uVar11 >> 4) * iVar6 - local_5c;
        if (0 < iVar2) {
          local_30 = iVar2;
          do {
            if ((int)local_5c >> 0x10 < (int)(uint)*puVar21) {
              uVar1 = *puVar22;
              uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar23 >> 0x10 & uVar9) +
                                                        iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                                (bVar15 & 0x1f))) * 4);
              *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) *
                                         DAT_10194304 +
                                        ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                         (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                   ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) &
                         0xffe0 | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_54;
              iVar23 = local_34;
            }
            puVar21 = puVar21 + 1;
            puVar22 = puVar22 + 1;
            iVar23 = iVar23 + (iVar18 >> (bVar16 & 0x1f));
            iVar20 = iVar20 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_5c = local_5c + (iVar14 >> (bVar16 & 0x1f));
            local_30 = local_30 + -1;
            local_54 = iVar20;
            local_34 = iVar23;
          } while (local_30 != 0);
        }
      } while (iVar2 < local_60);
    }
    if (local_60 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_60;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_60;
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_4c = (DAT_10194704 - iVar23 >> 0xc) * *(int *)(&DAT_101944f4 + local_60 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_60;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_48 = (DAT_1019470c - iVar20 >> 0xc) * *(int *)(&DAT_101944f4 + local_60 * 4) >> 4;
    local_44 = ((int)(((int)uVar11 >> 4) * iVar6 - local_5c) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_60 * 4) >> 4;
    local_30 = local_60;
  }
  else {
    local_4c = DAT_101943a8;
    local_48 = DAT_101943ac;
    local_54 = DAT_10194714;
    local_5c = DAT_10194708;
    local_44 = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar20 = DAT_10194714;
    iVar23 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      if ((int)local_5c >> 0x10 < (int)(uint)*puVar21) {
        uVar1 = *puVar22;
        uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar23 >> 0x10 & uVar9) +
                                                  iVar7 + ((iVar20 >> 0x10 & uVar10) <<
                                                          (bVar15 & 0x1f))) * 4);
        *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                   (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                             ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) & 0xffe0
                   | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304
                                   + (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_54;
      }
      puVar21 = puVar21 + 1;
      puVar22 = puVar22 + 1;
      iVar23 = iVar23 + local_4c;
      iVar20 = iVar20 + local_48;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_5c = local_5c + local_44;
      local_30 = local_30 + -1;
      local_54 = iVar20;
    } while (local_30 != 0);
  }
  return;
}



// 0x1000b940 Rop18_555

void Rop18_555(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  ushort *puVar22;
  ushort *puVar23;
  int local_60;
  uint local_5c;
  int local_54;
  int local_50;
  int local_48;
  int local_44;
  int local_40;
  int local_34;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_60 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar22 = DAT_1019449c;
  puVar23 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar20 = (DAT_10194710 >> 0x10) * uVar11;
    iVar21 = (DAT_10194714 >> 0x10) * uVar11;
    local_5c = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar20;
    DAT_1019470c = iVar21;
    local_54 = iVar20;
    local_50 = iVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_60 = local_60 - iVar2;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar20;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar21;
        iVar14 = ((int)uVar11 >> 4) * iVar6 - local_5c;
        if (0 < iVar2) {
          local_34 = iVar2;
          do {
            if ((int)local_5c >> 0x10 < (int)(uint)*puVar23) {
              *puVar23 = (ushort)(local_5c >> 0x10);
              uVar1 = *puVar22;
              uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar20 >> 0x10 & uVar9) +
                                                        iVar7 + ((iVar21 >> 0x10 & uVar10) <<
                                                                (bVar15 & 0x1f))) * 4);
              *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) *
                                         DAT_10194304 +
                                        ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                         (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                   ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                         0xffe0 | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_54;
              iVar21 = local_50;
            }
            puVar23 = puVar23 + 1;
            puVar22 = puVar22 + 1;
            iVar20 = iVar20 + (iVar18 >> (bVar16 & 0x1f));
            iVar21 = iVar21 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_5c = local_5c + (iVar14 >> (bVar16 & 0x1f));
            local_34 = local_34 + -1;
            local_54 = iVar20;
            local_50 = iVar21;
          } while (local_34 != 0);
        }
      } while (iVar2 < local_60);
    }
    if (local_60 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_60;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_60;
    iVar2 = *(int *)(&DAT_101944f4 + local_60 * 4);
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_48 = (DAT_10194704 - iVar20 >> 0xc) * iVar2 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_60;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_44 = (DAT_1019470c - iVar21 >> 0xc) * iVar2 >> 4;
    local_40 = ((int)(((int)uVar11 >> 4) * iVar6 - local_5c) >> 0xc) * iVar2 >> 4;
    local_34 = local_60;
  }
  else {
    local_48 = DAT_101943a8;
    local_44 = DAT_101943ac;
    local_54 = DAT_10194710;
    local_50 = DAT_10194714;
    local_5c = DAT_10194708;
    local_40 = DAT_101943a4;
    local_34 = DAT_101944b0;
    iVar20 = DAT_10194710;
    iVar21 = DAT_10194714;
  }
  if (0 < local_34) {
    do {
      if ((int)local_5c >> 0x10 < (int)(uint)*puVar23) {
        *puVar23 = (ushort)(local_5c >> 0x10);
        uVar1 = *puVar22;
        uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar20 >> 0x10 & uVar9) +
                                                  iVar7 + ((iVar21 >> 0x10 & uVar10) <<
                                                          (bVar15 & 0x1f))) * 4);
        *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                   (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                             ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                   0xffe0 | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                           DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_54;
        iVar21 = local_50;
      }
      puVar23 = puVar23 + 1;
      puVar22 = puVar22 + 1;
      iVar20 = iVar20 + local_48;
      iVar21 = iVar21 + local_44;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_5c = local_5c + local_40;
      local_34 = local_34 + -1;
      local_54 = iVar20;
      local_50 = iVar21;
    } while (local_34 != 0);
  }
  return;
}



// 0x1000bee0 Rop18_565

void Rop18_565(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  ushort *puVar22;
  ushort *puVar23;
  int local_60;
  uint local_5c;
  int local_54;
  int local_50;
  int local_48;
  int local_44;
  int local_40;
  int local_34;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar2 = DAT_10194380;
  local_60 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar22 = DAT_1019449c;
  puVar23 = DAT_101944e4;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar20 = (DAT_10194710 >> 0x10) * uVar11;
    iVar21 = (DAT_10194714 >> 0x10) * uVar11;
    local_5c = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar20;
    DAT_1019470c = iVar21;
    local_54 = iVar20;
    local_50 = iVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_60 = local_60 - iVar2;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar20;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar21;
        iVar14 = ((int)uVar11 >> 4) * iVar6 - local_5c;
        if (0 < iVar2) {
          local_34 = iVar2;
          do {
            if ((int)local_5c >> 0x10 < (int)(uint)*puVar23) {
              *puVar23 = (ushort)(local_5c >> 0x10);
              uVar1 = *puVar22;
              uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar20 >> 0x10 & uVar9) +
                                                        iVar7 + ((iVar21 >> 0x10 & uVar10) <<
                                                                (bVar15 & 0x1f))) * 4);
              *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) *
                                         DAT_10194304 +
                                        ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                         (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                   ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) &
                         0xffe0 | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_54;
              iVar21 = local_50;
            }
            puVar23 = puVar23 + 1;
            puVar22 = puVar22 + 1;
            iVar20 = iVar20 + (iVar18 >> (bVar16 & 0x1f));
            iVar21 = iVar21 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_5c = local_5c + (iVar14 >> (bVar16 & 0x1f));
            local_34 = local_34 + -1;
            local_54 = iVar20;
            local_50 = iVar21;
          } while (local_34 != 0);
        }
      } while (iVar2 < local_60);
    }
    if (local_60 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_60;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_60;
    iVar2 = *(int *)(&DAT_101944f4 + local_60 * 4);
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_48 = (DAT_10194704 - iVar20 >> 0xc) * iVar2 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_60;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_44 = (DAT_1019470c - iVar21 >> 0xc) * iVar2 >> 4;
    local_40 = ((int)(((int)uVar11 >> 4) * iVar6 - local_5c) >> 0xc) * iVar2 >> 4;
    local_34 = local_60;
  }
  else {
    local_48 = DAT_101943a8;
    local_44 = DAT_101943ac;
    local_54 = DAT_10194710;
    local_50 = DAT_10194714;
    local_5c = DAT_10194708;
    local_40 = DAT_101943a4;
    local_34 = DAT_101944b0;
    iVar20 = DAT_10194710;
    iVar21 = DAT_10194714;
  }
  if (0 < local_34) {
    do {
      if ((int)local_5c >> 0x10 < (int)(uint)*puVar23) {
        *puVar23 = (ushort)(local_5c >> 0x10);
        uVar1 = *puVar22;
        uVar11 = *(uint *)(iVar8 + (uint)*(byte *)((iVar20 >> 0x10 & uVar9) +
                                                  iVar7 + ((iVar21 >> 0x10 & uVar10) <<
                                                          (bVar15 & 0x1f))) * 4);
        *puVar22 = ((ushort)((int)(((uVar11 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                   (ushort)((((uVar11 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                             ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) & 0xffe0
                   | (ushort)((int)(((uVar11 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304
                                   + (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_54;
        iVar21 = local_50;
      }
      puVar23 = puVar23 + 1;
      puVar22 = puVar22 + 1;
      iVar20 = iVar20 + local_48;
      iVar21 = iVar21 + local_44;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_5c = local_5c + local_40;
      local_34 = local_34 + -1;
      local_54 = iVar20;
      local_50 = iVar21;
    } while (local_34 != 0);
  }
  return;
}



// 0x1000c480 Rop19_555

void Rop19_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  ushort *puVar20;
  int iVar21;
  int local_48;
  int local_44;
  int local_40;
  int local_34;
  int local_30;
  int local_2c;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_48 = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar20 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar18 = (DAT_10194714 >> 0x10) * uVar10;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar18;
    local_44 = iVar21;
    local_40 = iVar18;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar15 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar12 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar15;
        local_48 = local_48 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar16 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar17 = DAT_1019470c - iVar18;
        if (0 < iVar3) {
          local_2c = iVar3;
          puVar19 = puVar20;
          do {
            uVar1 = *puVar19;
            uVar2 = *(ushort *)
                     (iVar7 + (((iVar18 >> 0x10 & uVar9) << (bVar13 & 0x1f)) +
                              (iVar21 >> 0x10 & uVar8)) * 2);
            puVar20 = puVar19 + 1;
            DAT_10194304 = (uint)(uVar2 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar21 = local_44 + (iVar16 >> (bVar14 & 0x1f));
            *puVar19 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0
                       | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + iVar4;
            iVar18 = local_40 + (iVar17 >> (bVar14 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            local_2c = local_2c + -1;
            puVar19 = puVar20;
            local_44 = iVar21;
            local_40 = iVar18;
          } while (local_2c != 0);
        }
      } while (iVar3 < local_48);
    }
    if (local_48 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_48;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_48;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_34 = (DAT_10194704 - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_48 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_48;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    local_30 = (DAT_1019470c - iVar18 >> 0xc) * *(int *)(&DAT_101944f4 + local_48 * 4) >> 4;
    local_2c = local_48;
  }
  else {
    local_44 = DAT_10194710;
    local_40 = DAT_10194714;
    local_34 = DAT_101943a8;
    local_30 = DAT_101943ac;
    local_2c = DAT_101944b0;
    iVar18 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_2c) {
    do {
      uVar1 = *puVar20;
      uVar2 = *(ushort *)
               (iVar7 + (((iVar18 >> 0x10 & uVar9) << (bVar13 & 0x1f)) + (iVar21 >> 0x10 & uVar8)) *
                        2);
      DAT_10194304 = (uint)(uVar2 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar21 = local_44 + local_34;
      *puVar20 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + iVar4;
      iVar18 = local_40 + local_30;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      local_2c = local_2c + -1;
      puVar20 = puVar20 + 1;
      local_44 = iVar21;
      local_40 = iVar18;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000c960 Rop19_565

void Rop19_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  ushort *puVar19;
  ushort *puVar20;
  int iVar21;
  int local_48;
  int local_44;
  int local_40;
  int local_34;
  int local_30;
  int local_2c;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_48 = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar20 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar10;
    iVar18 = (DAT_10194714 >> 0x10) * uVar10;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar18;
    local_44 = iVar21;
    local_40 = iVar18;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar15 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar12 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar15;
        local_48 = local_48 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
        iVar16 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
        iVar17 = DAT_1019470c - iVar18;
        if (0 < iVar3) {
          local_2c = iVar3;
          puVar19 = puVar20;
          do {
            uVar1 = *puVar19;
            uVar2 = *(ushort *)
                     (iVar7 + (((iVar18 >> 0x10 & uVar9) << (bVar13 & 0x1f)) +
                              (iVar21 >> 0x10 & uVar8)) * 2);
            puVar20 = puVar19 + 1;
            DAT_10194304 = (uint)(uVar2 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar21 = local_44 + (iVar16 >> (bVar14 & 0x1f));
            *puVar19 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0
                       | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + iVar4;
            iVar18 = local_40 + (iVar17 >> (bVar14 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            local_2c = local_2c + -1;
            puVar19 = puVar20;
            local_44 = iVar21;
            local_40 = iVar18;
          } while (local_2c != 0);
        }
      } while (iVar3 < local_48);
    }
    if (local_48 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_48;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_48;
    uVar10 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar10;
    local_34 = (DAT_10194704 - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_48 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_48;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar10;
    local_30 = (DAT_1019470c - iVar18 >> 0xc) * *(int *)(&DAT_101944f4 + local_48 * 4) >> 4;
    local_2c = local_48;
  }
  else {
    local_44 = DAT_10194710;
    local_40 = DAT_10194714;
    local_34 = DAT_101943a8;
    local_30 = DAT_101943ac;
    local_2c = DAT_101944b0;
    iVar18 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_2c) {
    do {
      uVar1 = *puVar20;
      uVar2 = *(ushort *)
               (iVar7 + (((iVar18 >> 0x10 & uVar9) << (bVar13 & 0x1f)) + (iVar21 >> 0x10 & uVar8)) *
                        2);
      DAT_10194304 = (uint)(uVar2 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar21 = local_44 + local_34;
      *puVar20 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + iVar4;
      iVar18 = local_40 + local_30;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      local_2c = local_2c + -1;
      puVar20 = puVar20 + 1;
      local_44 = iVar21;
      local_40 = iVar18;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000ce40 Rop20_555

void Rop20_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  uint uVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  uint uVar21;
  ushort *puVar22;
  int iVar23;
  int local_58;
  int local_50;
  int local_4c;
  uint local_48;
  undefined2 *local_40;
  int local_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a0;
  iVar7 = DAT_101943c0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_40 = DAT_101944e4;
  local_58 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar22 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar21 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar23 = (DAT_10194710 >> 0x10) * uVar21;
    iVar20 = (DAT_10194714 >> 0x10) * uVar21;
    uVar21 = ((int)uVar21 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar23;
    DAT_1019470c = iVar20;
    local_50 = iVar23;
    local_4c = iVar20;
    local_48 = uVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar12 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_58 = local_58 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
        iVar18 = DAT_10194704 - iVar23;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
        iVar14 = ((int)uVar13 >> 4) * iVar7 - uVar21;
        iVar19 = DAT_1019470c - iVar20;
        if (0 < iVar3) {
          local_30 = iVar3;
          do {
            *local_40 = (short)(uVar21 >> 0x10);
            local_40 = local_40 + 1;
            uVar1 = *(ushort *)
                     (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) +
                              (iVar23 >> 0x10 & uVar9)) * 2);
            uVar2 = *puVar22;
            DAT_10194304 = (uint)(uVar1 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar23 = local_50 + (iVar18 >> (bVar16 & 0x1f));
            *puVar22 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar2 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                       (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar2 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0
                       | (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + iVar4;
            puVar22 = puVar22 + 1;
            iVar20 = local_4c + (iVar19 >> (bVar16 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            uVar21 = local_48 + (iVar14 >> (bVar16 & 0x1f));
            local_30 = local_30 + -1;
            local_50 = iVar23;
            local_4c = iVar20;
            local_48 = uVar21;
          } while (local_30 != 0);
        }
      } while (iVar3 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    iVar3 = *(int *)(&DAT_101944f4 + local_58 * 4);
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
    local_3c = (DAT_10194704 - iVar23 >> 0xc) * iVar3 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
    local_38 = (DAT_1019470c - iVar20 >> 0xc) * iVar3 >> 4;
    local_34 = ((int)(((int)uVar13 >> 4) * iVar7 - uVar21) >> 0xc) * iVar3 >> 4;
    local_2c = local_58;
  }
  else {
    local_3c = DAT_101943a8;
    local_50 = DAT_10194710;
    local_4c = DAT_10194714;
    local_38 = DAT_101943ac;
    local_48 = DAT_10194708;
    local_34 = DAT_101943a4;
    local_2c = DAT_101944b0;
    iVar20 = DAT_10194714;
    uVar21 = DAT_10194708;
    iVar23 = DAT_10194710;
  }
  if (0 < local_2c) {
    do {
      *local_40 = (short)(uVar21 >> 0x10);
      local_40 = local_40 + 1;
      uVar1 = *(ushort *)
               (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) + (iVar23 >> 0x10 & uVar9))
                        * 2);
      uVar2 = *puVar22;
      DAT_10194304 = (uint)(uVar1 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar23 = local_50 + local_3c;
      *puVar22 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar2 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                 (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar2 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                 (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + iVar4;
      puVar22 = puVar22 + 1;
      iVar20 = local_4c + local_38;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      uVar21 = local_48 + local_34;
      local_2c = local_2c + -1;
      local_50 = iVar23;
      local_4c = iVar20;
      local_48 = uVar21;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000d3c0 Rop20_565

void Rop20_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  uint uVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  uint uVar21;
  ushort *puVar22;
  int iVar23;
  int local_58;
  int local_50;
  int local_4c;
  uint local_48;
  undefined2 *local_40;
  int local_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a0;
  iVar7 = DAT_101943c0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_40 = DAT_101944e4;
  local_58 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar22 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar21 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar23 = (DAT_10194710 >> 0x10) * uVar21;
    iVar20 = (DAT_10194714 >> 0x10) * uVar21;
    uVar21 = ((int)uVar21 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar23;
    DAT_1019470c = iVar20;
    local_50 = iVar23;
    local_4c = iVar20;
    local_48 = uVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar11 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar12 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_58 = local_58 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar11;
        uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
        iVar18 = DAT_10194704 - iVar23;
        DAT_10194714 = DAT_10194714 + iVar12;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
        iVar14 = ((int)uVar13 >> 4) * iVar7 - uVar21;
        iVar19 = DAT_1019470c - iVar20;
        if (0 < iVar3) {
          local_30 = iVar3;
          do {
            *local_40 = (short)(uVar21 >> 0x10);
            local_40 = local_40 + 1;
            uVar1 = *(ushort *)
                     (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) +
                              (iVar23 >> 0x10 & uVar9)) * 2);
            uVar2 = *puVar22;
            DAT_10194304 = (uint)(uVar1 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar23 = local_50 + (iVar18 >> (bVar16 & 0x1f));
            *puVar22 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar2 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                       (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar2 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0
                       | (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + iVar4;
            puVar22 = puVar22 + 1;
            iVar20 = local_4c + (iVar19 >> (bVar16 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            uVar21 = local_48 + (iVar14 >> (bVar16 & 0x1f));
            local_30 = local_30 + -1;
            local_50 = iVar23;
            local_4c = iVar20;
            local_48 = uVar21;
          } while (local_30 != 0);
        }
      } while (iVar3 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    iVar3 = *(int *)(&DAT_101944f4 + local_58 * 4);
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
    local_3c = (DAT_10194704 - iVar23 >> 0xc) * iVar3 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
    local_38 = (DAT_1019470c - iVar20 >> 0xc) * iVar3 >> 4;
    local_34 = ((int)(((int)uVar13 >> 4) * iVar7 - uVar21) >> 0xc) * iVar3 >> 4;
    local_2c = local_58;
  }
  else {
    local_3c = DAT_101943a8;
    local_50 = DAT_10194710;
    local_4c = DAT_10194714;
    local_38 = DAT_101943ac;
    local_48 = DAT_10194708;
    local_34 = DAT_101943a4;
    local_2c = DAT_101944b0;
    iVar20 = DAT_10194714;
    uVar21 = DAT_10194708;
    iVar23 = DAT_10194710;
  }
  if (0 < local_2c) {
    do {
      *local_40 = (short)(uVar21 >> 0x10);
      local_40 = local_40 + 1;
      uVar1 = *(ushort *)
               (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) + (iVar23 >> 0x10 & uVar9))
                        * 2);
      uVar2 = *puVar22;
      DAT_10194304 = (uint)(uVar1 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar23 = local_50 + local_3c;
      *puVar22 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar2 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                 (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar2 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                 (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + iVar4;
      puVar22 = puVar22 + 1;
      iVar20 = local_4c + local_38;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      uVar21 = local_48 + local_34;
      local_2c = local_2c + -1;
      local_50 = iVar23;
      local_4c = iVar20;
      local_48 = uVar21;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000d940 Rop21_555

void Rop21_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  int iVar22;
  ushort *puVar23;
  int local_58;
  uint local_54;
  int local_4c;
  int local_48;
  int local_40;
  int local_3c;
  int local_38;
  int local_2c;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a0;
  iVar7 = DAT_101943c0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_58 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar21 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar11;
    iVar20 = (DAT_10194714 >> 0x10) * uVar11;
    local_54 = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar20;
    local_4c = iVar22;
    local_48 = iVar20;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_58 = local_58 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar20;
        iVar14 = ((int)uVar11 >> 4) * iVar7 - local_54;
        if (0 < iVar3) {
          local_2c = iVar3;
          do {
            if ((int)local_54 >> 0x10 < (int)(uint)*puVar21) {
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) +
                                (iVar22 >> 0x10 & uVar9)) * 2);
              DAT_10194304 = (uint)(uVar2 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) &
                         0xffe0 | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_48;
              iVar22 = local_4c;
            }
            puVar21 = puVar21 + 1;
            puVar23 = puVar23 + 1;
            iVar22 = iVar22 + (iVar18 >> (bVar16 & 0x1f));
            iVar20 = iVar20 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar4;
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            local_54 = local_54 + (iVar14 >> (bVar16 & 0x1f));
            local_2c = local_2c + -1;
            local_4c = iVar22;
            local_48 = iVar20;
          } while (local_2c != 0);
        }
      } while (iVar3 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_40 = (DAT_10194704 - iVar22 >> 0xc) * *(int *)(&DAT_101944f4 + local_58 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_3c = (DAT_1019470c - iVar20 >> 0xc) * *(int *)(&DAT_101944f4 + local_58 * 4) >> 4;
    local_38 = ((int)(((int)uVar11 >> 4) * iVar7 - local_54) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_58 * 4) >> 4;
    local_2c = local_58;
  }
  else {
    local_40 = DAT_101943a8;
    local_3c = DAT_101943ac;
    local_4c = DAT_10194710;
    local_48 = DAT_10194714;
    local_54 = DAT_10194708;
    local_38 = DAT_101943a4;
    local_2c = DAT_101944b0;
    iVar20 = DAT_10194714;
    iVar22 = DAT_10194710;
  }
  if (0 < local_2c) {
    do {
      if ((int)local_54 >> 0x10 < (int)(uint)*puVar21) {
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) + (iVar22 >> 0x10 & uVar9)
                          ) * 2);
        DAT_10194304 = (uint)(uVar2 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_48;
        iVar22 = local_4c;
      }
      puVar21 = puVar21 + 1;
      puVar23 = puVar23 + 1;
      iVar22 = iVar22 + local_40;
      iVar20 = iVar20 + local_3c;
      DAT_10194310 = DAT_10194310 + iVar4;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      local_54 = local_54 + local_38;
      local_2c = local_2c + -1;
      local_4c = iVar22;
      local_48 = iVar20;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000def0 Rop21_565

void Rop21_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  int iVar22;
  ushort *puVar23;
  int local_58;
  uint local_54;
  int local_4c;
  int local_48;
  int local_40;
  int local_3c;
  int local_38;
  int local_2c;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a0;
  iVar7 = DAT_101943c0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_58 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar21 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar11;
    iVar20 = (DAT_10194714 >> 0x10) * uVar11;
    local_54 = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar20;
    local_4c = iVar22;
    local_48 = iVar20;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_58 = local_58 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar20;
        iVar14 = ((int)uVar11 >> 4) * iVar7 - local_54;
        if (0 < iVar3) {
          local_2c = iVar3;
          do {
            if ((int)local_54 >> 0x10 < (int)(uint)*puVar21) {
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) +
                                (iVar22 >> 0x10 & uVar9)) * 2);
              DAT_10194304 = (uint)(uVar2 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) &
                         0xffe0 | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_48;
              iVar22 = local_4c;
            }
            puVar21 = puVar21 + 1;
            puVar23 = puVar23 + 1;
            iVar22 = iVar22 + (iVar18 >> (bVar16 & 0x1f));
            iVar20 = iVar20 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar4;
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            local_54 = local_54 + (iVar14 >> (bVar16 & 0x1f));
            local_2c = local_2c + -1;
            local_4c = iVar22;
            local_48 = iVar20;
          } while (local_2c != 0);
        }
      } while (iVar3 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_40 = (DAT_10194704 - iVar22 >> 0xc) * *(int *)(&DAT_101944f4 + local_58 * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_3c = (DAT_1019470c - iVar20 >> 0xc) * *(int *)(&DAT_101944f4 + local_58 * 4) >> 4;
    local_38 = ((int)(((int)uVar11 >> 4) * iVar7 - local_54) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_58 * 4) >> 4;
    local_2c = local_58;
  }
  else {
    local_40 = DAT_101943a8;
    local_3c = DAT_101943ac;
    local_4c = DAT_10194710;
    local_48 = DAT_10194714;
    local_54 = DAT_10194708;
    local_38 = DAT_101943a4;
    local_2c = DAT_101944b0;
    iVar20 = DAT_10194714;
    iVar22 = DAT_10194710;
  }
  if (0 < local_2c) {
    do {
      if ((int)local_54 >> 0x10 < (int)(uint)*puVar21) {
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar8 + (((iVar20 >> 0x10 & uVar10) << (bVar15 & 0x1f)) + (iVar22 >> 0x10 & uVar9)
                          ) * 2);
        DAT_10194304 = (uint)(uVar2 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_48;
        iVar22 = local_4c;
      }
      puVar21 = puVar21 + 1;
      puVar23 = puVar23 + 1;
      iVar22 = iVar22 + local_40;
      iVar20 = iVar20 + local_3c;
      DAT_10194310 = DAT_10194310 + iVar4;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      local_54 = local_54 + local_38;
      local_2c = local_2c + -1;
      local_4c = iVar22;
      local_48 = iVar20;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000e4a0 Rop22_555

void Rop22_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  ushort *puVar22;
  ushort *puVar23;
  int local_58;
  uint local_54;
  int local_4c;
  int local_48;
  int local_40;
  int local_3c;
  int local_38;
  int local_2c;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a0;
  iVar7 = DAT_101943c0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_58 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar22 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar20 = (DAT_10194710 >> 0x10) * uVar11;
    iVar21 = (DAT_10194714 >> 0x10) * uVar11;
    local_54 = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar20;
    DAT_1019470c = iVar21;
    local_4c = iVar20;
    local_48 = iVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_58 = local_58 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar20;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar21;
        iVar14 = ((int)uVar11 >> 4) * iVar7 - local_54;
        if (0 < iVar3) {
          local_2c = iVar3;
          do {
            if ((int)local_54 >> 0x10 < (int)(uint)*puVar22) {
              *puVar22 = (ushort)(local_54 >> 0x10);
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar8 + (((iVar21 >> 0x10 & uVar10) << (bVar15 & 0x1f)) +
                                (iVar20 >> 0x10 & uVar9)) * 2);
              DAT_10194304 = (uint)(uVar2 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) &
                         0xffe0 | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_4c;
              iVar21 = local_48;
            }
            puVar22 = puVar22 + 1;
            puVar23 = puVar23 + 1;
            iVar20 = iVar20 + (iVar18 >> (bVar16 & 0x1f));
            iVar21 = iVar21 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar4;
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            local_54 = local_54 + (iVar14 >> (bVar16 & 0x1f));
            local_2c = local_2c + -1;
            local_4c = iVar20;
            local_48 = iVar21;
          } while (local_2c != 0);
        }
      } while (iVar3 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    iVar3 = *(int *)(&DAT_101944f4 + local_58 * 4);
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_40 = (DAT_10194704 - iVar20 >> 0xc) * iVar3 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_3c = (DAT_1019470c - iVar21 >> 0xc) * iVar3 >> 4;
    local_38 = ((int)(((int)uVar11 >> 4) * iVar7 - local_54) >> 0xc) * iVar3 >> 4;
    local_2c = local_58;
  }
  else {
    local_40 = DAT_101943a8;
    local_3c = DAT_101943ac;
    local_4c = DAT_10194710;
    local_48 = DAT_10194714;
    local_54 = DAT_10194708;
    local_38 = DAT_101943a4;
    local_2c = DAT_101944b0;
    iVar20 = DAT_10194710;
    iVar21 = DAT_10194714;
  }
  if (0 < local_2c) {
    do {
      if ((int)local_54 >> 0x10 < (int)(uint)*puVar22) {
        *puVar22 = (ushort)(local_54 >> 0x10);
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar8 + (((iVar21 >> 0x10 & uVar10) << (bVar15 & 0x1f)) + (iVar20 >> 0x10 & uVar9)
                          ) * 2);
        DAT_10194304 = (uint)(uVar2 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_4c;
        iVar21 = local_48;
      }
      puVar22 = puVar22 + 1;
      puVar23 = puVar23 + 1;
      iVar20 = iVar20 + local_40;
      iVar21 = iVar21 + local_3c;
      DAT_10194310 = DAT_10194310 + iVar4;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      local_54 = local_54 + local_38;
      local_2c = local_2c + -1;
      local_4c = iVar20;
      local_48 = iVar21;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000ea50 Rop22_565

void Rop22_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  ushort *puVar22;
  ushort *puVar23;
  int local_58;
  uint local_54;
  int local_4c;
  int local_48;
  int local_40;
  int local_3c;
  int local_38;
  int local_2c;
  
  uVar10 = DAT_101944b8;
  uVar9 = DAT_101944b4;
  iVar8 = DAT_101944a0;
  iVar7 = DAT_101943c0;
  iVar6 = DAT_101943b8;
  iVar5 = DAT_101943b4;
  iVar4 = DAT_101943b0;
  iVar3 = DAT_10194380;
  local_58 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  puVar22 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar20 = (DAT_10194710 >> 0x10) * uVar11;
    iVar21 = (DAT_10194714 >> 0x10) * uVar11;
    local_54 = ((int)uVar11 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar20;
    DAT_1019470c = iVar21;
    local_4c = iVar20;
    local_48 = iVar21;
    if (DAT_10194380 < DAT_101944b0) {
      bVar16 = (byte)DAT_10194384;
      iVar12 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar13 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_58 = local_58 - iVar3;
        DAT_10194710 = DAT_10194710 + iVar12;
        uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
        iVar18 = DAT_10194704 - iVar20;
        DAT_10194714 = DAT_10194714 + iVar13;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
        iVar19 = DAT_1019470c - iVar21;
        iVar14 = ((int)uVar11 >> 4) * iVar7 - local_54;
        if (0 < iVar3) {
          local_2c = iVar3;
          do {
            if ((int)local_54 >> 0x10 < (int)(uint)*puVar22) {
              *puVar22 = (ushort)(local_54 >> 0x10);
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar8 + (((iVar21 >> 0x10 & uVar10) << (bVar15 & 0x1f)) +
                                (iVar20 >> 0x10 & uVar9)) * 2);
              DAT_10194304 = (uint)(uVar2 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) &
                         0xffe0 | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_4c;
              iVar21 = local_48;
            }
            puVar22 = puVar22 + 1;
            puVar23 = puVar23 + 1;
            iVar20 = iVar20 + (iVar18 >> (bVar16 & 0x1f));
            iVar21 = iVar21 + (iVar19 >> (bVar16 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar4;
            DAT_1019430c = DAT_1019430c + iVar5;
            DAT_10194308 = DAT_10194308 + iVar6;
            local_54 = local_54 + (iVar14 >> (bVar16 & 0x1f));
            local_2c = local_2c + -1;
            local_4c = iVar20;
            local_48 = iVar21;
          } while (local_2c != 0);
        }
      } while (iVar3 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    iVar3 = *(int *)(&DAT_101944f4 + local_58 * 4);
    uVar11 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar11;
    local_40 = (DAT_10194704 - iVar20 >> 0xc) * iVar3 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar11;
    local_3c = (DAT_1019470c - iVar21 >> 0xc) * iVar3 >> 4;
    local_38 = ((int)(((int)uVar11 >> 4) * iVar7 - local_54) >> 0xc) * iVar3 >> 4;
    local_2c = local_58;
  }
  else {
    local_40 = DAT_101943a8;
    local_3c = DAT_101943ac;
    local_4c = DAT_10194710;
    local_48 = DAT_10194714;
    local_54 = DAT_10194708;
    local_38 = DAT_101943a4;
    local_2c = DAT_101944b0;
    iVar20 = DAT_10194710;
    iVar21 = DAT_10194714;
  }
  if (0 < local_2c) {
    do {
      if ((int)local_54 >> 0x10 < (int)(uint)*puVar22) {
        *puVar22 = (ushort)(local_54 >> 0x10);
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar8 + (((iVar21 >> 0x10 & uVar10) << (bVar15 & 0x1f)) + (iVar20 >> 0x10 & uVar9)
                          ) * 2);
        DAT_10194304 = (uint)(uVar2 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_4c;
        iVar21 = local_48;
      }
      puVar22 = puVar22 + 1;
      puVar23 = puVar23 + 1;
      iVar20 = iVar20 + local_40;
      iVar21 = iVar21 + local_3c;
      DAT_10194310 = DAT_10194310 + iVar4;
      DAT_1019430c = DAT_1019430c + iVar5;
      DAT_10194308 = DAT_10194308 + iVar6;
      local_54 = local_54 + local_38;
      local_2c = local_2c + -1;
      local_4c = iVar20;
      local_48 = iVar21;
    } while (local_2c != 0);
  }
  return;
}



// 0x1000f000 Rop23_555

void Rop23_555(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  ushort *puVar20;
  ushort *puVar21;
  int iVar22;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_24;
  
  iVar18 = DAT_10194714;
  iVar22 = DAT_10194710;
  uVar6 = DAT_101944b8;
  uVar5 = DAT_101944b4;
  iVar14 = DAT_101944b0;
  iVar4 = DAT_101944a0;
  puVar21 = DAT_1019449c;
  iVar13 = DAT_101943ac;
  iVar12 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar19 = DAT_10194380;
  local_48 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar7;
    iVar18 = (DAT_10194714 >> 0x10) * uVar7;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar18;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_40 = iVar22;
    local_38 = iVar18;
    if (iVar19 < iVar14) {
      bVar16 = (byte)uVar3;
      iVar13 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar12 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar14 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar12;
        local_48 = local_48 - iVar19;
        DAT_10194710 = DAT_10194710 + iVar13;
        uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
        iVar17 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar14;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
        iVar8 = DAT_1019470c - iVar18;
        Rop_SetupConstants();
        iVar9 = DAT_10194318 - DAT_10194310;
        iVar10 = DAT_10194320 - DAT_1019430c;
        iVar11 = DAT_10194314 - DAT_10194308;
        if (0 < iVar19) {
          local_24 = iVar19;
          puVar20 = puVar21;
          do {
            uVar1 = *puVar20;
            uVar2 = *(ushort *)
                     (iVar4 + (((iVar18 >> 0x10 & uVar6) << (bVar15 & 0x1f)) +
                              (iVar22 >> 0x10 & uVar5)) * 2);
            puVar21 = puVar20 + 1;
            DAT_10194304 = (uint)(uVar2 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar22 = local_40 + (iVar17 >> (bVar16 & 0x1f));
            *puVar20 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0
                       | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + (iVar9 >> (bVar16 & 0x1f));
            iVar18 = local_38 + (iVar8 >> (bVar16 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar10 >> (bVar16 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar11 >> (bVar16 & 0x1f));
            local_24 = local_24 + -1;
            puVar20 = puVar21;
            local_40 = iVar22;
            local_38 = iVar18;
          } while (local_24 != 0);
        }
      } while (iVar19 < local_48);
    }
    if (local_48 < 1) {
      return;
    }
    iVar19 = *(int *)(&DAT_101944f4 + local_48 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_48;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_48;
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
    local_44 = (DAT_10194704 - iVar22 >> 0xc) * iVar19 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_48;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
    local_3c = (DAT_1019470c - iVar18 >> 0xc) * iVar19 >> 4;
  }
  else {
    local_40 = DAT_10194710;
    local_38 = DAT_10194714;
    local_44 = DAT_101943a8;
    local_3c = DAT_101943ac;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    iVar19 = *(int *)(&DAT_101944f4 + iVar14 * 4);
    DAT_10194704 = iVar12 * iVar14 + iVar22;
    DAT_1019470c = iVar13 * iVar14 + iVar18;
  }
  Rop_SetupConstants();
  iVar12 = DAT_10194318 - DAT_10194310;
  iVar13 = DAT_10194320 - DAT_1019430c;
  iVar14 = DAT_10194314 - DAT_10194308;
  if (0 < local_48) {
    local_24 = local_48;
    do {
      uVar1 = *puVar21;
      uVar2 = *(ushort *)
               (iVar4 + (((iVar18 >> 0x10 & uVar6) << (bVar15 & 0x1f)) + (iVar22 >> 0x10 & uVar5)) *
                        2);
      DAT_10194304 = (uint)(uVar2 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar22 = local_40 + local_44;
      *puVar21 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + ((iVar12 >> 0xc) * iVar19 >> 4);
      iVar18 = local_38 + local_3c;
      DAT_1019430c = DAT_1019430c + ((iVar13 >> 0xc) * iVar19 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar14 >> 0xc) * iVar19 >> 4);
      local_24 = local_24 + -1;
      puVar21 = puVar21 + 1;
      local_40 = iVar22;
      local_38 = iVar18;
    } while (local_24 != 0);
  }
  return;
}



// 0x1000f5e0 Rop23_565

void Rop23_565(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  byte bVar15;
  byte bVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  ushort *puVar20;
  ushort *puVar21;
  int iVar22;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_24;
  
  iVar18 = DAT_10194714;
  iVar22 = DAT_10194710;
  uVar6 = DAT_101944b8;
  uVar5 = DAT_101944b4;
  iVar14 = DAT_101944b0;
  iVar4 = DAT_101944a0;
  puVar21 = DAT_1019449c;
  iVar13 = DAT_101943ac;
  iVar12 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar19 = DAT_10194380;
  local_48 = DAT_101944b0;
  bVar15 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar7;
    iVar18 = (DAT_10194714 >> 0x10) * uVar7;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar18;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_40 = iVar22;
    local_38 = iVar18;
    if (iVar19 < iVar14) {
      bVar16 = (byte)uVar3;
      iVar13 = DAT_101943a8 << (bVar16 & 0x1f);
      iVar12 = DAT_101943a4 << (bVar16 & 0x1f);
      iVar14 = DAT_101943ac << (bVar16 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar12;
        local_48 = local_48 - iVar19;
        DAT_10194710 = DAT_10194710 + iVar13;
        uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
        iVar17 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar14;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
        iVar8 = DAT_1019470c - iVar18;
        Rop_SetupConstants();
        iVar9 = DAT_10194318 - DAT_10194310;
        iVar10 = DAT_10194320 - DAT_1019430c;
        iVar11 = DAT_10194314 - DAT_10194308;
        if (0 < iVar19) {
          local_24 = iVar19;
          puVar20 = puVar21;
          do {
            uVar1 = *puVar20;
            uVar2 = *(ushort *)
                     (iVar4 + (((iVar18 >> 0x10 & uVar6) << (bVar15 & 0x1f)) +
                              (iVar22 >> 0x10 & uVar5)) * 2);
            puVar21 = puVar20 + 1;
            DAT_10194304 = (uint)(uVar2 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar22 = local_40 + (iVar17 >> (bVar16 & 0x1f));
            *puVar20 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0
                       | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + (iVar9 >> (bVar16 & 0x1f));
            iVar18 = local_38 + (iVar8 >> (bVar16 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar10 >> (bVar16 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar11 >> (bVar16 & 0x1f));
            local_24 = local_24 + -1;
            puVar20 = puVar21;
            local_40 = iVar22;
            local_38 = iVar18;
          } while (local_24 != 0);
        }
      } while (iVar19 < local_48);
    }
    if (local_48 < 1) {
      return;
    }
    iVar19 = *(int *)(&DAT_101944f4 + local_48 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_48;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_48;
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
    local_44 = (DAT_10194704 - iVar22 >> 0xc) * iVar19 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_48;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
    local_3c = (DAT_1019470c - iVar18 >> 0xc) * iVar19 >> 4;
  }
  else {
    local_40 = DAT_10194710;
    local_38 = DAT_10194714;
    local_44 = DAT_101943a8;
    local_3c = DAT_101943ac;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    iVar19 = *(int *)(&DAT_101944f4 + iVar14 * 4);
    DAT_10194704 = iVar12 * iVar14 + iVar22;
    DAT_1019470c = iVar13 * iVar14 + iVar18;
  }
  Rop_SetupConstants();
  iVar12 = DAT_10194318 - DAT_10194310;
  iVar13 = DAT_10194320 - DAT_1019430c;
  iVar14 = DAT_10194314 - DAT_10194308;
  if (0 < local_48) {
    local_24 = local_48;
    do {
      uVar1 = *puVar21;
      uVar2 = *(ushort *)
               (iVar4 + (((iVar18 >> 0x10 & uVar6) << (bVar15 & 0x1f)) + (iVar22 >> 0x10 & uVar5)) *
                        2);
      DAT_10194304 = (uint)(uVar2 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar22 = local_40 + local_44;
      *puVar21 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + ((iVar12 >> 0xc) * iVar19 >> 4);
      iVar18 = local_38 + local_3c;
      DAT_1019430c = DAT_1019430c + ((iVar13 >> 0xc) * iVar19 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar14 >> 0xc) * iVar19 >> 4);
      local_24 = local_24 + -1;
      puVar21 = puVar21 + 1;
      local_40 = iVar22;
      local_38 = iVar18;
    } while (local_24 != 0);
  }
  return;
}



// 0x1000fbc0 Rop24_555

void Rop24_555(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  byte bVar16;
  byte bVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  uint uVar22;
  ushort *puVar23;
  int iVar24;
  int local_58;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  uint local_40;
  int local_3c;
  undefined2 *local_38;
  int local_34;
  int local_20;
  
  iVar21 = DAT_10194714;
  iVar24 = DAT_10194710;
  uVar22 = DAT_10194708;
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar18 = DAT_101944b0;
  iVar5 = DAT_101944a0;
  puVar23 = DAT_1019449c;
  iVar4 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar14 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar13 = DAT_10194380;
  local_58 = DAT_101944b0;
  local_38 = DAT_101944e4;
  bVar16 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar22 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar22;
    iVar21 = (DAT_10194714 >> 0x10) * uVar22;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar21;
    Rop_SetupConstants();
    uVar22 = ((int)uVar22 >> 4) * iVar4;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_4c = iVar24;
    local_44 = iVar21;
    local_40 = uVar22;
    if (iVar13 < iVar18) {
      bVar17 = (byte)uVar3;
      iVar15 = DAT_101943a8 << (bVar17 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar17 & 0x1f);
      iVar18 = DAT_101943ac << (bVar17 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_58 = local_58 - iVar13;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar19 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar18;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar20 = DAT_1019470c - iVar21;
        iVar9 = ((int)uVar8 >> 4) * iVar4 - uVar22;
        Rop_SetupConstants();
        iVar10 = DAT_10194318 - DAT_10194310;
        iVar11 = DAT_10194320 - DAT_1019430c;
        iVar12 = DAT_10194314 - DAT_10194308;
        if (0 < iVar13) {
          local_20 = iVar13;
          do {
            *local_38 = (short)(uVar22 >> 0x10);
            local_38 = local_38 + 1;
            uVar1 = *(ushort *)
                     (iVar5 + (((iVar21 >> 0x10 & uVar7) << (bVar16 & 0x1f)) +
                              (iVar24 >> 0x10 & uVar6)) * 2);
            uVar2 = *puVar23;
            DAT_10194304 = (uint)(uVar1 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar24 = local_4c + (iVar19 >> (bVar17 & 0x1f));
            *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar2 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                       (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar2 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0
                       | (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + (iVar10 >> (bVar17 & 0x1f));
            puVar23 = puVar23 + 1;
            iVar21 = local_44 + (iVar20 >> (bVar17 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar11 >> (bVar17 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar12 >> (bVar17 & 0x1f));
            uVar22 = local_40 + (iVar9 >> (bVar17 & 0x1f));
            local_20 = local_20 + -1;
            local_4c = iVar24;
            local_44 = iVar21;
            local_40 = uVar22;
          } while (local_20 != 0);
        }
      } while (iVar13 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    local_3c = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    local_50 = (DAT_10194704 - iVar24 >> 0xc) * local_3c >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    local_48 = (DAT_1019470c - iVar21 >> 0xc) * local_3c >> 4;
    local_34 = ((int)(((int)uVar8 >> 4) * iVar4 - uVar22) >> 0xc) * local_3c >> 4;
  }
  else {
    local_4c = DAT_10194710;
    local_44 = DAT_10194714;
    local_50 = DAT_101943a8;
    local_48 = DAT_101943ac;
    local_40 = DAT_10194708;
    local_34 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    DAT_10194310 = DAT_10194318;
    DAT_10194308 = DAT_10194314;
    local_3c = *(int *)(&DAT_101944f4 + iVar18 * 4);
    DAT_10194704 = iVar14 * iVar18 + iVar24;
    DAT_1019470c = iVar15 * iVar18 + iVar21;
  }
  Rop_SetupConstants();
  iVar13 = DAT_10194318 - DAT_10194310;
  iVar14 = DAT_10194320 - DAT_1019430c;
  iVar15 = DAT_10194314 - DAT_10194308;
  if (0 < local_58) {
    local_20 = local_58;
    do {
      *local_38 = (short)(uVar22 >> 0x10);
      local_38 = local_38 + 1;
      uVar1 = *(ushort *)
               (iVar5 + (((iVar21 >> 0x10 & uVar7) << (bVar16 & 0x1f)) + (iVar24 >> 0x10 & uVar6)) *
                        2);
      uVar2 = *puVar23;
      DAT_10194304 = (uint)(uVar1 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar24 = local_4c + local_50;
      *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar2 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                 (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar2 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                 (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + ((iVar13 >> 0xc) * local_3c >> 4);
      puVar23 = puVar23 + 1;
      iVar21 = local_44 + local_48;
      DAT_1019430c = DAT_1019430c + ((iVar14 >> 0xc) * local_3c >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar15 >> 0xc) * local_3c >> 4);
      uVar22 = local_40 + local_34;
      local_20 = local_20 + -1;
      local_4c = iVar24;
      local_44 = iVar21;
      local_40 = uVar22;
    } while (local_20 != 0);
  }
  return;
}



// 0x10010250 Rop24_565

void Rop24_565(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  byte bVar16;
  byte bVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  uint uVar22;
  ushort *puVar23;
  int iVar24;
  int local_58;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  uint local_40;
  int local_3c;
  undefined2 *local_38;
  int local_34;
  int local_20;
  
  iVar21 = DAT_10194714;
  iVar24 = DAT_10194710;
  uVar22 = DAT_10194708;
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar18 = DAT_101944b0;
  iVar5 = DAT_101944a0;
  puVar23 = DAT_1019449c;
  iVar4 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar14 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar13 = DAT_10194380;
  local_58 = DAT_101944b0;
  local_38 = DAT_101944e4;
  bVar16 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar22 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar22;
    iVar21 = (DAT_10194714 >> 0x10) * uVar22;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar21;
    Rop_SetupConstants();
    uVar22 = ((int)uVar22 >> 4) * iVar4;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_4c = iVar24;
    local_44 = iVar21;
    local_40 = uVar22;
    if (iVar13 < iVar18) {
      bVar17 = (byte)uVar3;
      iVar15 = DAT_101943a8 << (bVar17 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar17 & 0x1f);
      iVar18 = DAT_101943ac << (bVar17 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_58 = local_58 - iVar13;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar19 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar18;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar20 = DAT_1019470c - iVar21;
        iVar9 = ((int)uVar8 >> 4) * iVar4 - uVar22;
        Rop_SetupConstants();
        iVar10 = DAT_10194318 - DAT_10194310;
        iVar11 = DAT_10194320 - DAT_1019430c;
        iVar12 = DAT_10194314 - DAT_10194308;
        if (0 < iVar13) {
          local_20 = iVar13;
          do {
            *local_38 = (short)(uVar22 >> 0x10);
            local_38 = local_38 + 1;
            uVar1 = *(ushort *)
                     (iVar5 + (((iVar21 >> 0x10 & uVar7) << (bVar16 & 0x1f)) +
                              (iVar24 >> 0x10 & uVar6)) * 2);
            uVar2 = *puVar23;
            DAT_10194304 = (uint)(uVar1 >> 0xc);
            DAT_1019431c = 0x10 - DAT_10194304;
            iVar24 = local_4c + (iVar19 >> (bVar17 & 0x1f));
            *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                  ((int)(uint)uVar2 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                       (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                     ((int)(uint)uVar2 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0
                       | (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                       (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
            DAT_10194310 = DAT_10194310 + (iVar10 >> (bVar17 & 0x1f));
            puVar23 = puVar23 + 1;
            iVar21 = local_44 + (iVar20 >> (bVar17 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar11 >> (bVar17 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar12 >> (bVar17 & 0x1f));
            uVar22 = local_40 + (iVar9 >> (bVar17 & 0x1f));
            local_20 = local_20 + -1;
            local_4c = iVar24;
            local_44 = iVar21;
            local_40 = uVar22;
          } while (local_20 != 0);
        }
      } while (iVar13 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    local_3c = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    local_50 = (DAT_10194704 - iVar24 >> 0xc) * local_3c >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    local_48 = (DAT_1019470c - iVar21 >> 0xc) * local_3c >> 4;
    local_34 = ((int)(((int)uVar8 >> 4) * iVar4 - uVar22) >> 0xc) * local_3c >> 4;
  }
  else {
    local_4c = DAT_10194710;
    local_44 = DAT_10194714;
    local_50 = DAT_101943a8;
    local_48 = DAT_101943ac;
    local_40 = DAT_10194708;
    local_34 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    DAT_10194310 = DAT_10194318;
    DAT_10194308 = DAT_10194314;
    local_3c = *(int *)(&DAT_101944f4 + iVar18 * 4);
    DAT_10194704 = iVar14 * iVar18 + iVar24;
    DAT_1019470c = iVar15 * iVar18 + iVar21;
  }
  Rop_SetupConstants();
  iVar13 = DAT_10194318 - DAT_10194310;
  iVar14 = DAT_10194320 - DAT_1019430c;
  iVar15 = DAT_10194314 - DAT_10194308;
  if (0 < local_58) {
    local_20 = local_58;
    do {
      *local_38 = (short)(uVar22 >> 0x10);
      local_38 = local_38 + 1;
      uVar1 = *(ushort *)
               (iVar5 + (((iVar21 >> 0x10 & uVar7) << (bVar16 & 0x1f)) + (iVar24 >> 0x10 & uVar6)) *
                        2);
      uVar2 = *puVar23;
      DAT_10194304 = (uint)(uVar1 >> 0xc);
      DAT_1019431c = 0x10 - DAT_10194304;
      iVar24 = local_4c + local_50;
      *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                            ((int)(uint)uVar2 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                 (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                               ((int)(uint)uVar2 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                 (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                               (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
      DAT_10194310 = DAT_10194310 + ((iVar13 >> 0xc) * local_3c >> 4);
      puVar23 = puVar23 + 1;
      iVar21 = local_44 + local_48;
      DAT_1019430c = DAT_1019430c + ((iVar14 >> 0xc) * local_3c >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar15 >> 0xc) * local_3c >> 4);
      uVar22 = local_40 + local_34;
      local_20 = local_20 + -1;
      local_4c = iVar24;
      local_44 = iVar21;
      local_40 = uVar22;
    } while (local_20 != 0);
  }
  return;
}



// 0x100108e0 Rop25_555

void Rop25_555(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  ushort *puVar23;
  int local_58;
  ushort *local_54;
  uint local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_38;
  int local_24;
  
  iVar20 = DAT_10194714;
  iVar22 = DAT_10194710;
  uVar6 = DAT_101944b8;
  uVar5 = DAT_101944b4;
  iVar17 = DAT_101944b0;
  iVar4 = DAT_101944a0;
  puVar23 = DAT_1019449c;
  iVar16 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar12 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar21 = DAT_10194380;
  local_54 = DAT_101944e4;
  local_58 = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar7;
    iVar20 = (DAT_10194714 >> 0x10) * uVar7;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar20;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_50 = ((int)uVar7 >> 4) * iVar16;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_48 = iVar22;
    local_40 = iVar20;
    if (iVar21 < iVar17) {
      bVar14 = (byte)uVar3;
      iVar15 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar12 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar17 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar12;
        local_58 = local_58 - iVar21;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
        iVar18 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar17;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
        iVar19 = DAT_1019470c - iVar20;
        iVar8 = ((int)uVar7 >> 4) * iVar16 - local_50;
        Rop_SetupConstants();
        iVar9 = DAT_10194318 - DAT_10194310;
        iVar10 = DAT_10194320 - DAT_1019430c;
        iVar11 = DAT_10194314 - DAT_10194308;
        if (0 < iVar21) {
          local_24 = iVar21;
          do {
            if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
              uVar1 = *(ushort *)
                       (iVar4 + (((iVar20 >> 0x10 & uVar6) << (bVar13 & 0x1f)) +
                                (iVar22 >> 0x10 & uVar5)) * 2);
              uVar2 = *puVar23;
              DAT_10194304 = (uint)(uVar1 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar2 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                         (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar2 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) &
                         0xffe0 | (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar2 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_40;
              iVar22 = local_48;
            }
            local_54 = local_54 + 1;
            puVar23 = puVar23 + 1;
            iVar22 = iVar22 + (iVar18 >> (bVar14 & 0x1f));
            iVar20 = iVar20 + (iVar19 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar9 >> (bVar14 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar10 >> (bVar14 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar11 >> (bVar14 & 0x1f));
            local_50 = local_50 + (iVar8 >> (bVar14 & 0x1f));
            local_24 = local_24 + -1;
            local_48 = iVar22;
            local_40 = iVar20;
          } while (local_24 != 0);
        }
      } while (iVar21 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    iVar21 = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
    local_4c = (DAT_10194704 - iVar22 >> 0xc) * iVar21 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
    local_44 = (DAT_1019470c - iVar20 >> 0xc) * iVar21 >> 4;
    local_38 = ((int)(((int)uVar7 >> 4) * iVar16 - local_50) >> 0xc) * iVar21 >> 4;
  }
  else {
    local_4c = DAT_101943a8;
    local_48 = DAT_10194710;
    local_40 = DAT_10194714;
    local_44 = DAT_101943ac;
    local_50 = DAT_10194708;
    local_38 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_10194308 = DAT_10194314;
    DAT_1019430c = DAT_10194320;
    iVar21 = *(int *)(&DAT_101944f4 + iVar17 * 4);
    DAT_10194704 = iVar12 * iVar17 + iVar22;
    DAT_1019470c = iVar15 * iVar17 + iVar20;
  }
  Rop_SetupConstants();
  iVar12 = DAT_10194318 - DAT_10194310;
  iVar15 = DAT_10194320 - DAT_1019430c;
  iVar16 = DAT_10194314 - DAT_10194308;
  if (0 < local_58) {
    local_24 = local_58;
    do {
      if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
        uVar1 = *(ushort *)
                 (iVar4 + (((iVar20 >> 0x10 & uVar6) << (bVar13 & 0x1f)) + (iVar22 >> 0x10 & uVar5))
                          * 2);
        uVar2 = *puVar23;
        DAT_10194304 = (uint)(uVar1 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar2 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                   (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar2 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                   (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_40;
        iVar22 = local_48;
      }
      local_54 = local_54 + 1;
      puVar23 = puVar23 + 1;
      iVar22 = iVar22 + local_4c;
      iVar20 = iVar20 + local_44;
      DAT_10194310 = DAT_10194310 + ((iVar12 >> 0xc) * iVar21 >> 4);
      DAT_1019430c = DAT_1019430c + ((iVar15 >> 0xc) * iVar21 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar16 >> 0xc) * iVar21 >> 4);
      local_50 = local_50 + local_38;
      local_24 = local_24 + -1;
      local_48 = iVar22;
      local_40 = iVar20;
    } while (local_24 != 0);
  }
  return;
}



// 0x10010fb0 Rop25_565

void Rop25_565(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  ushort *puVar23;
  int local_58;
  ushort *local_54;
  uint local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_38;
  int local_24;
  
  iVar20 = DAT_10194714;
  iVar22 = DAT_10194710;
  uVar6 = DAT_101944b8;
  uVar5 = DAT_101944b4;
  iVar17 = DAT_101944b0;
  iVar4 = DAT_101944a0;
  puVar23 = DAT_1019449c;
  iVar16 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar12 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar21 = DAT_10194380;
  local_54 = DAT_101944e4;
  local_58 = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar7;
    iVar20 = (DAT_10194714 >> 0x10) * uVar7;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar20;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_50 = ((int)uVar7 >> 4) * iVar16;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_48 = iVar22;
    local_40 = iVar20;
    if (iVar21 < iVar17) {
      bVar14 = (byte)uVar3;
      iVar15 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar12 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar17 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar12;
        local_58 = local_58 - iVar21;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
        iVar18 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar17;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
        iVar19 = DAT_1019470c - iVar20;
        iVar8 = ((int)uVar7 >> 4) * iVar16 - local_50;
        Rop_SetupConstants();
        iVar9 = DAT_10194318 - DAT_10194310;
        iVar10 = DAT_10194320 - DAT_1019430c;
        iVar11 = DAT_10194314 - DAT_10194308;
        if (0 < iVar21) {
          local_24 = iVar21;
          do {
            if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
              uVar1 = *(ushort *)
                       (iVar4 + (((iVar20 >> 0x10 & uVar6) << (bVar13 & 0x1f)) +
                                (iVar22 >> 0x10 & uVar5)) * 2);
              uVar2 = *puVar23;
              DAT_10194304 = (uint)(uVar1 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar2 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                         (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar2 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) &
                         0xffe0 | (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar2 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar20 = local_40;
              iVar22 = local_48;
            }
            local_54 = local_54 + 1;
            puVar23 = puVar23 + 1;
            iVar22 = iVar22 + (iVar18 >> (bVar14 & 0x1f));
            iVar20 = iVar20 + (iVar19 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar9 >> (bVar14 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar10 >> (bVar14 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar11 >> (bVar14 & 0x1f));
            local_50 = local_50 + (iVar8 >> (bVar14 & 0x1f));
            local_24 = local_24 + -1;
            local_48 = iVar22;
            local_40 = iVar20;
          } while (local_24 != 0);
        }
      } while (iVar21 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    iVar21 = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar7 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar7;
    local_4c = (DAT_10194704 - iVar22 >> 0xc) * iVar21 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar7;
    local_44 = (DAT_1019470c - iVar20 >> 0xc) * iVar21 >> 4;
    local_38 = ((int)(((int)uVar7 >> 4) * iVar16 - local_50) >> 0xc) * iVar21 >> 4;
  }
  else {
    local_4c = DAT_101943a8;
    local_48 = DAT_10194710;
    local_40 = DAT_10194714;
    local_44 = DAT_101943ac;
    local_50 = DAT_10194708;
    local_38 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_10194308 = DAT_10194314;
    DAT_1019430c = DAT_10194320;
    iVar21 = *(int *)(&DAT_101944f4 + iVar17 * 4);
    DAT_10194704 = iVar12 * iVar17 + iVar22;
    DAT_1019470c = iVar15 * iVar17 + iVar20;
  }
  Rop_SetupConstants();
  iVar12 = DAT_10194318 - DAT_10194310;
  iVar15 = DAT_10194320 - DAT_1019430c;
  iVar16 = DAT_10194314 - DAT_10194308;
  if (0 < local_58) {
    local_24 = local_58;
    do {
      if ((int)local_50 >> 0x10 < (int)(uint)*local_54) {
        uVar1 = *(ushort *)
                 (iVar4 + (((iVar20 >> 0x10 & uVar6) << (bVar13 & 0x1f)) + (iVar22 >> 0x10 & uVar5))
                          * 2);
        uVar2 = *puVar23;
        DAT_10194304 = (uint)(uVar1 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar23 = ((ushort)((((uVar1 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar2 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                   (ushort)((int)(((uVar1 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar2 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                   (ushort)((int)(((uVar1 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar2 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar20 = local_40;
        iVar22 = local_48;
      }
      local_54 = local_54 + 1;
      puVar23 = puVar23 + 1;
      iVar22 = iVar22 + local_4c;
      iVar20 = iVar20 + local_44;
      DAT_10194310 = DAT_10194310 + ((iVar12 >> 0xc) * iVar21 >> 4);
      DAT_1019430c = DAT_1019430c + ((iVar15 >> 0xc) * iVar21 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar16 >> 0xc) * iVar21 >> 4);
      local_50 = local_50 + local_38;
      local_24 = local_24 + -1;
      local_48 = iVar22;
      local_40 = iVar20;
    } while (local_24 != 0);
  }
  return;
}



// 0x10011680 Rop26_555

void Rop26_555(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  byte bVar12;
  byte bVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  ushort *puVar23;
  ushort *puVar24;
  int local_58;
  uint local_54;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_20;
  
  iVar22 = DAT_10194714;
  iVar21 = DAT_10194710;
  puVar23 = DAT_101944e4;
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar16 = DAT_101944b0;
  iVar5 = DAT_101944a0;
  puVar24 = DAT_1019449c;
  iVar4 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar14 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar11 = DAT_10194380;
  local_58 = DAT_101944b0;
  bVar12 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar8;
    iVar22 = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar22;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_54 = ((int)uVar8 >> 4) * iVar4;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_48 = iVar21;
    local_40 = iVar22;
    if (iVar11 < iVar16) {
      bVar13 = (byte)uVar3;
      iVar15 = DAT_101943a8 << (bVar13 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar13 & 0x1f);
      iVar16 = DAT_101943ac << (bVar13 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_58 = local_58 - iVar11;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar17 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar16;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar18 = DAT_1019470c - iVar22;
        iVar9 = ((int)uVar8 >> 4) * iVar4 - local_54;
        Rop_SetupConstants();
        iVar10 = DAT_10194318 - DAT_10194310;
        iVar19 = DAT_10194320 - DAT_1019430c;
        iVar20 = DAT_10194314 - DAT_10194308;
        if (0 < iVar11) {
          local_20 = iVar11;
          do {
            if ((int)local_54 >> 0x10 < (int)(uint)*puVar23) {
              *puVar23 = (ushort)(local_54 >> 0x10);
              uVar1 = *puVar24;
              uVar2 = *(ushort *)
                       (iVar5 + (((iVar22 >> 0x10 & uVar7) << (bVar12 & 0x1f)) +
                                (iVar21 >> 0x10 & uVar6)) * 2);
              DAT_10194304 = (uint)(uVar2 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar24 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) &
                         0xffe0 | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar21 = local_48;
              iVar22 = local_40;
            }
            puVar23 = puVar23 + 1;
            puVar24 = puVar24 + 1;
            iVar21 = iVar21 + (iVar17 >> (bVar13 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar10 >> (bVar13 & 0x1f));
            iVar22 = iVar22 + (iVar18 >> (bVar13 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar19 >> (bVar13 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar20 >> (bVar13 & 0x1f));
            local_54 = local_54 + (iVar9 >> (bVar13 & 0x1f));
            local_20 = local_20 + -1;
            local_48 = iVar21;
            local_40 = iVar22;
          } while (local_20 != 0);
        }
      } while (iVar11 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    local_3c = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    local_4c = (DAT_10194704 - iVar21 >> 0xc) * local_3c >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    local_44 = (DAT_1019470c - iVar22 >> 0xc) * local_3c >> 4;
    local_38 = ((int)(((int)uVar8 >> 4) * iVar4 - local_54) >> 0xc) * local_3c >> 4;
  }
  else {
    local_4c = DAT_101943a8;
    local_48 = DAT_10194710;
    local_40 = DAT_10194714;
    local_44 = DAT_101943ac;
    local_54 = DAT_10194708;
    local_38 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    local_3c = *(int *)(&DAT_101944f4 + iVar16 * 4);
    DAT_10194704 = iVar14 * iVar16 + iVar21;
    DAT_1019470c = iVar15 * iVar16 + iVar22;
  }
  Rop_SetupConstants();
  iVar11 = DAT_10194318 - DAT_10194310;
  iVar14 = DAT_10194320 - DAT_1019430c;
  iVar15 = DAT_10194314 - DAT_10194308;
  if (0 < local_58) {
    local_20 = local_58;
    do {
      if ((int)local_54 >> 0x10 < (int)(uint)*puVar23) {
        *puVar23 = (ushort)(local_54 >> 0x10);
        uVar1 = *puVar24;
        uVar2 = *(ushort *)
                 (iVar5 + (((iVar22 >> 0x10 & uVar7) << (bVar12 & 0x1f)) + (iVar21 >> 0x10 & uVar6))
                          * 2);
        DAT_10194304 = (uint)(uVar2 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar24 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar21 = local_48;
        iVar22 = local_40;
      }
      puVar23 = puVar23 + 1;
      puVar24 = puVar24 + 1;
      iVar21 = iVar21 + local_4c;
      DAT_10194310 = DAT_10194310 + ((iVar11 >> 0xc) * local_3c >> 4);
      iVar22 = iVar22 + local_44;
      DAT_1019430c = DAT_1019430c + ((iVar14 >> 0xc) * local_3c >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar15 >> 0xc) * local_3c >> 4);
      local_54 = local_54 + local_38;
      local_20 = local_20 + -1;
      local_48 = iVar21;
      local_40 = iVar22;
    } while (local_20 != 0);
  }
  return;
}



// 0x10011d50 Rop26_565

void Rop26_565(void)

{
  ushort uVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  byte bVar12;
  byte bVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  ushort *puVar23;
  ushort *puVar24;
  int local_58;
  uint local_54;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_20;
  
  iVar22 = DAT_10194714;
  iVar21 = DAT_10194710;
  puVar23 = DAT_101944e4;
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar16 = DAT_101944b0;
  iVar5 = DAT_101944a0;
  puVar24 = DAT_1019449c;
  iVar4 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar14 = DAT_101943a8;
  uVar3 = DAT_10194384;
  iVar11 = DAT_10194380;
  local_58 = DAT_101944b0;
  bVar12 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar8;
    iVar22 = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar22;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_54 = ((int)uVar8 >> 4) * iVar4;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_48 = iVar21;
    local_40 = iVar22;
    if (iVar11 < iVar16) {
      bVar13 = (byte)uVar3;
      iVar15 = DAT_101943a8 << (bVar13 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar13 & 0x1f);
      iVar16 = DAT_101943ac << (bVar13 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_58 = local_58 - iVar11;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar17 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar16;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar18 = DAT_1019470c - iVar22;
        iVar9 = ((int)uVar8 >> 4) * iVar4 - local_54;
        Rop_SetupConstants();
        iVar10 = DAT_10194318 - DAT_10194310;
        iVar19 = DAT_10194320 - DAT_1019430c;
        iVar20 = DAT_10194314 - DAT_10194308;
        if (0 < iVar11) {
          local_20 = iVar11;
          do {
            if ((int)local_54 >> 0x10 < (int)(uint)*puVar23) {
              *puVar23 = (ushort)(local_54 >> 0x10);
              uVar1 = *puVar24;
              uVar2 = *(ushort *)
                       (iVar5 + (((iVar22 >> 0x10 & uVar7) << (bVar12 & 0x1f)) +
                                (iVar21 >> 0x10 & uVar6)) * 2);
              DAT_10194304 = (uint)(uVar2 >> 0xc);
              DAT_1019431c = 0x10 - DAT_10194304;
              *puVar24 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                                    ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                       ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) &
                         0xffe0 | (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar21 = local_48;
              iVar22 = local_40;
            }
            puVar23 = puVar23 + 1;
            puVar24 = puVar24 + 1;
            iVar21 = iVar21 + (iVar17 >> (bVar13 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar10 >> (bVar13 & 0x1f));
            iVar22 = iVar22 + (iVar18 >> (bVar13 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar19 >> (bVar13 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar20 >> (bVar13 & 0x1f));
            local_54 = local_54 + (iVar9 >> (bVar13 & 0x1f));
            local_20 = local_20 + -1;
            local_48 = iVar21;
            local_40 = iVar22;
          } while (local_20 != 0);
        }
      } while (iVar11 < local_58);
    }
    if (local_58 < 1) {
      return;
    }
    local_3c = *(int *)(&DAT_101944f4 + local_58 * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_58;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_58;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    local_4c = (DAT_10194704 - iVar21 >> 0xc) * local_3c >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_58;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    local_44 = (DAT_1019470c - iVar22 >> 0xc) * local_3c >> 4;
    local_38 = ((int)(((int)uVar8 >> 4) * iVar4 - local_54) >> 0xc) * local_3c >> 4;
  }
  else {
    local_4c = DAT_101943a8;
    local_48 = DAT_10194710;
    local_40 = DAT_10194714;
    local_44 = DAT_101943ac;
    local_54 = DAT_10194708;
    local_38 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    local_3c = *(int *)(&DAT_101944f4 + iVar16 * 4);
    DAT_10194704 = iVar14 * iVar16 + iVar21;
    DAT_1019470c = iVar15 * iVar16 + iVar22;
  }
  Rop_SetupConstants();
  iVar11 = DAT_10194318 - DAT_10194310;
  iVar14 = DAT_10194320 - DAT_1019430c;
  iVar15 = DAT_10194314 - DAT_10194308;
  if (0 < local_58) {
    local_20 = local_58;
    do {
      if ((int)local_54 >> 0x10 < (int)(uint)*puVar23) {
        *puVar23 = (ushort)(local_54 >> 0x10);
        uVar1 = *puVar24;
        uVar2 = *(ushort *)
                 (iVar5 + (((iVar22 >> 0x10 & uVar7) << (bVar12 & 0x1f)) + (iVar21 >> 0x10 & uVar6))
                          * 2);
        DAT_10194304 = (uint)(uVar2 >> 0xc);
        DAT_1019431c = 0x10 - DAT_10194304;
        *puVar24 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * DAT_10194304 +
                              ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * DAT_10194304 +
                                 ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * DAT_10194304 +
                                 (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar21 = local_48;
        iVar22 = local_40;
      }
      puVar23 = puVar23 + 1;
      puVar24 = puVar24 + 1;
      iVar21 = iVar21 + local_4c;
      DAT_10194310 = DAT_10194310 + ((iVar11 >> 0xc) * local_3c >> 4);
      iVar22 = iVar22 + local_44;
      DAT_1019430c = DAT_1019430c + ((iVar14 >> 0xc) * local_3c >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar15 >> 0xc) * local_3c >> 4);
      local_54 = local_54 + local_38;
      local_20 = local_20 + -1;
      local_48 = iVar21;
      local_40 = iVar22;
    } while (local_20 != 0);
  }
  return;
}



// 0x10012420 Rop27_555

void Rop27_555(void)

{
  ushort uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  byte bVar12;
  byte bVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  ushort *puVar22;
  ushort *puVar23;
  int iVar24;
  int local_5c;
  uint local_58;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_24;
  
  iVar21 = DAT_10194714;
  iVar24 = DAT_10194710;
  puVar22 = DAT_101944e4;
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar16 = DAT_101944b0;
  iVar5 = DAT_101944a4;
  iVar4 = DAT_101944a0;
  puVar23 = DAT_1019449c;
  iVar3 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar14 = DAT_101943a8;
  uVar2 = DAT_10194384;
  iVar11 = DAT_10194380;
  local_5c = DAT_101944b0;
  bVar12 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar8;
    iVar21 = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar21;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_58 = ((int)uVar8 >> 4) * iVar3;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_48 = iVar21;
    if (iVar11 < iVar16) {
      bVar13 = (byte)uVar2;
      iVar15 = DAT_101943a8 << (bVar13 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar13 & 0x1f);
      iVar16 = DAT_101943ac << (bVar13 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_5c = local_5c - iVar11;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar17 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar16;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar18 = DAT_1019470c - iVar21;
        iVar9 = ((int)uVar8 >> 4) * iVar3 - local_58;
        Rop_SetupConstants();
        iVar10 = DAT_10194318 - DAT_10194310;
        iVar19 = DAT_10194320 - DAT_1019430c;
        iVar20 = DAT_10194314 - DAT_10194308;
        if (0 < iVar11) {
          local_24 = iVar11;
          do {
            if ((int)local_58 >> 0x10 < (int)(uint)*puVar22) {
              *puVar22 = (ushort)(local_58 >> 0x10);
              uVar1 = *puVar23;
              uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar24 >> 0x10 & uVar6) +
                                                       iVar4 + ((iVar21 >> 0x10 & uVar7) <<
                                                               (bVar12 & 0x1f))) * 4);
              *puVar23 = ((ushort)((int)(((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304
                                        + ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                         (ushort)((((uVar8 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                   ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                         0xffe0 | (ushort)((int)(((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar21 = local_48;
            }
            puVar22 = puVar22 + 1;
            puVar23 = puVar23 + 1;
            iVar24 = iVar24 + (iVar17 >> (bVar13 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar10 >> (bVar13 & 0x1f));
            iVar21 = iVar21 + (iVar18 >> (bVar13 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar19 >> (bVar13 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar20 >> (bVar13 & 0x1f));
            local_58 = local_58 + (iVar9 >> (bVar13 & 0x1f));
            local_24 = local_24 + -1;
            local_48 = iVar21;
          } while (local_24 != 0);
        }
      } while (iVar11 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    local_44 = *(int *)(&DAT_101944f4 + local_5c * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    local_50 = (DAT_10194704 - iVar24 >> 0xc) * local_44 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    local_4c = (DAT_1019470c - iVar21 >> 0xc) * local_44 >> 4;
    local_40 = ((int)(((int)uVar8 >> 4) * iVar3 - local_58) >> 0xc) * local_44 >> 4;
  }
  else {
    local_50 = DAT_101943a8;
    local_48 = DAT_10194714;
    local_4c = DAT_101943ac;
    local_58 = DAT_10194708;
    local_40 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    local_44 = *(int *)(&DAT_101944f4 + iVar16 * 4);
    DAT_10194704 = iVar14 * iVar16 + iVar24;
    DAT_1019470c = iVar15 * iVar16 + iVar21;
  }
  Rop_SetupConstants();
  iVar11 = DAT_10194318 - DAT_10194310;
  iVar14 = DAT_10194320 - DAT_1019430c;
  iVar15 = DAT_10194314 - DAT_10194308;
  if (0 < local_5c) {
    local_24 = local_5c;
    do {
      if ((int)local_58 >> 0x10 < (int)(uint)*puVar22) {
        *puVar22 = (ushort)(local_58 >> 0x10);
        uVar1 = *puVar23;
        uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar24 >> 0x10 & uVar6) +
                                                 iVar4 + ((iVar21 >> 0x10 & uVar7) <<
                                                         (bVar12 & 0x1f))) * 4);
        *puVar23 = ((ushort)((int)(((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 2 & 0xf8U) * DAT_1019431c) >> 2) |
                   (ushort)((((uVar8 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                             ((int)(uint)uVar1 >> 7 & 0xf8U) * DAT_1019431c & 0x1f83) << 3)) &
                   0xffe0 | (ushort)((int)(((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                           DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar21 = local_48;
      }
      puVar22 = puVar22 + 1;
      puVar23 = puVar23 + 1;
      iVar24 = iVar24 + local_50;
      DAT_10194310 = DAT_10194310 + ((iVar11 >> 0xc) * local_44 >> 4);
      iVar21 = iVar21 + local_4c;
      DAT_1019430c = DAT_1019430c + ((iVar14 >> 0xc) * local_44 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar15 >> 0xc) * local_44 >> 4);
      local_58 = local_58 + local_40;
      local_24 = local_24 + -1;
      local_48 = iVar21;
    } while (local_24 != 0);
  }
  return;
}



// 0x10012ae0 Rop27_565

void Rop27_565(void)

{
  ushort uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  byte bVar12;
  byte bVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  ushort *puVar22;
  ushort *puVar23;
  int iVar24;
  int local_5c;
  uint local_58;
  int local_50;
  int local_4c;
  int local_48;
  int local_44;
  int local_40;
  int local_24;
  
  iVar21 = DAT_10194714;
  iVar24 = DAT_10194710;
  puVar22 = DAT_101944e4;
  uVar7 = DAT_101944b8;
  uVar6 = DAT_101944b4;
  iVar16 = DAT_101944b0;
  iVar5 = DAT_101944a4;
  iVar4 = DAT_101944a0;
  puVar23 = DAT_1019449c;
  iVar3 = DAT_101943c0;
  iVar15 = DAT_101943ac;
  iVar14 = DAT_101943a8;
  uVar2 = DAT_10194384;
  iVar11 = DAT_10194380;
  local_5c = DAT_101944b0;
  bVar12 = (byte)DAT_101944ac;
  if (DAT_10194388 == 0) {
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar8;
    iVar21 = (DAT_10194714 >> 0x10) * uVar8;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar21;
    Rop_SetupConstants();
    DAT_1019430c = DAT_10194320;
    local_58 = ((int)uVar8 >> 4) * iVar3;
    DAT_10194308 = DAT_10194314;
    DAT_10194310 = DAT_10194318;
    local_48 = iVar21;
    if (iVar11 < iVar16) {
      bVar13 = (byte)uVar2;
      iVar15 = DAT_101943a8 << (bVar13 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar13 & 0x1f);
      iVar16 = DAT_101943ac << (bVar13 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_5c = local_5c - iVar11;
        DAT_10194710 = DAT_10194710 + iVar15;
        uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
        iVar17 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar16;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
        iVar18 = DAT_1019470c - iVar21;
        iVar9 = ((int)uVar8 >> 4) * iVar3 - local_58;
        Rop_SetupConstants();
        iVar10 = DAT_10194318 - DAT_10194310;
        iVar19 = DAT_10194320 - DAT_1019430c;
        iVar20 = DAT_10194314 - DAT_10194308;
        if (0 < iVar11) {
          local_24 = iVar11;
          do {
            if ((int)local_58 >> 0x10 < (int)(uint)*puVar22) {
              *puVar22 = (ushort)(local_58 >> 0x10);
              uVar1 = *puVar23;
              uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar24 >> 0x10 & uVar6) +
                                                       iVar4 + ((iVar21 >> 0x10 & uVar7) <<
                                                               (bVar12 & 0x1f))) * 4);
              *puVar23 = ((ushort)((int)(((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304
                                        + ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                         (ushort)((((uVar8 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                                   ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) &
                         0xffe0 | (ushort)((int)(((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) *
                                                 DAT_10194304 + (uVar1 & 0x1f) * 8 * DAT_1019431c)
                                          >> 7);
              iVar21 = local_48;
            }
            puVar22 = puVar22 + 1;
            puVar23 = puVar23 + 1;
            iVar24 = iVar24 + (iVar17 >> (bVar13 & 0x1f));
            DAT_10194310 = DAT_10194310 + (iVar10 >> (bVar13 & 0x1f));
            iVar21 = iVar21 + (iVar18 >> (bVar13 & 0x1f));
            DAT_1019430c = DAT_1019430c + (iVar19 >> (bVar13 & 0x1f));
            DAT_10194308 = DAT_10194308 + (iVar20 >> (bVar13 & 0x1f));
            local_58 = local_58 + (iVar9 >> (bVar13 & 0x1f));
            local_24 = local_24 + -1;
            local_48 = iVar21;
          } while (local_24 != 0);
        }
      } while (iVar11 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    local_44 = *(int *)(&DAT_101944f4 + local_5c * 4);
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    uVar8 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar8;
    local_50 = (DAT_10194704 - iVar24 >> 0xc) * local_44 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar8;
    local_4c = (DAT_1019470c - iVar21 >> 0xc) * local_44 >> 4;
    local_40 = ((int)(((int)uVar8 >> 4) * iVar3 - local_58) >> 0xc) * local_44 >> 4;
  }
  else {
    local_50 = DAT_101943a8;
    local_48 = DAT_10194714;
    local_4c = DAT_101943ac;
    local_58 = DAT_10194708;
    local_40 = DAT_101943a4;
    DAT_10194704 = DAT_10194710;
    DAT_1019470c = DAT_10194714;
    Rop_SetupConstants();
    DAT_10194310 = DAT_10194318;
    DAT_1019430c = DAT_10194320;
    DAT_10194308 = DAT_10194314;
    local_44 = *(int *)(&DAT_101944f4 + iVar16 * 4);
    DAT_10194704 = iVar14 * iVar16 + iVar24;
    DAT_1019470c = iVar15 * iVar16 + iVar21;
  }
  Rop_SetupConstants();
  iVar11 = DAT_10194318 - DAT_10194310;
  iVar14 = DAT_10194320 - DAT_1019430c;
  iVar15 = DAT_10194314 - DAT_10194308;
  if (0 < local_5c) {
    local_24 = local_5c;
    do {
      if ((int)local_58 >> 0x10 < (int)(uint)*puVar22) {
        *puVar22 = (ushort)(local_58 >> 0x10);
        uVar1 = *puVar23;
        uVar8 = *(uint *)(iVar5 + (uint)*(byte *)((iVar24 >> 0x10 & uVar6) +
                                                 iVar4 + ((iVar21 >> 0x10 & uVar7) <<
                                                         (bVar12 & 0x1f))) * 4);
        *puVar23 = ((ushort)((int)(((uVar8 >> 8 & 0xff) * DAT_1019430c >> 0x17) * DAT_10194304 +
                                  ((int)(uint)uVar1 >> 3 & 0xfcU) * DAT_1019431c) >> 1) |
                   (ushort)((((uVar8 & 0xff) * DAT_10194310 >> 0x17) * DAT_10194304 +
                             ((int)(uint)uVar1 >> 8 & 0xf8U) * DAT_1019431c & 0xf81) << 4)) & 0xffe0
                   | (ushort)((int)(((uVar8 >> 0x10 & 0xff) * DAT_10194308 >> 0x17) * DAT_10194304 +
                                   (uVar1 & 0x1f) * 8 * DAT_1019431c) >> 7);
        iVar21 = local_48;
      }
      puVar22 = puVar22 + 1;
      puVar23 = puVar23 + 1;
      iVar24 = iVar24 + local_50;
      DAT_10194310 = DAT_10194310 + ((iVar11 >> 0xc) * local_44 >> 4);
      iVar21 = iVar21 + local_4c;
      DAT_1019430c = DAT_1019430c + ((iVar14 >> 0xc) * local_44 >> 4);
      DAT_10194308 = DAT_10194308 + ((iVar15 >> 0xc) * local_44 >> 4);
      local_58 = local_58 + local_40;
      local_24 = local_24 + -1;
      local_48 = iVar21;
    } while (local_24 != 0);
  }
  return;
}



// 0x100131a0 Rop28_555

void Rop28_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  byte bVar12;
  uint uVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  ushort *puVar18;
  ushort *puVar19;
  int iVar20;
  int iVar21;
  int local_4c;
  int local_48;
  int local_44;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  
  uVar8 = DAT_101944b8;
  uVar7 = DAT_101944b4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar20 = DAT_10194380;
  local_4c = DAT_101944b0;
  bVar11 = (byte)DAT_101944ac;
  puVar19 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar13;
    iVar17 = (DAT_10194714 >> 0x10) * uVar13;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar17;
    local_48 = iVar21;
    local_44 = iVar17;
    if (DAT_10194380 < DAT_101944b0) {
      bVar12 = (byte)DAT_10194384;
      iVar9 = DAT_101943a8 << (bVar12 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar12 & 0x1f);
      iVar10 = DAT_101943ac << (bVar12 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_4c = local_4c - iVar20;
        DAT_10194710 = DAT_10194710 + iVar9;
        uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
        iVar15 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar10;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
        iVar16 = DAT_1019470c - iVar17;
        if (0 < iVar20) {
          local_2c = iVar20;
          puVar18 = puVar19;
          do {
            uVar1 = *puVar18;
            uVar2 = *(ushort *)
                     (iVar6 + (((iVar17 >> 0x10 & uVar8) << (bVar11 & 0x1f)) +
                              (iVar21 >> 0x10 & uVar7)) * 2);
            puVar19 = puVar18 + 1;
            uVar13 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
            iVar17 = 0x10 - uVar13;
            iVar21 = local_48 + (iVar15 >> (bVar12 & 0x1f));
            *puVar18 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar13 +
                                  ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar17 & 0x1f83) << 3) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar13 +
                                     ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar17) >> 2)) & 0xffe0 |
                       (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar13 +
                                     (uVar1 & 0x1f) * 8 * iVar17) >> 7);
            DAT_10194310 = DAT_10194310 + iVar3;
            iVar17 = local_44 + (iVar16 >> (bVar12 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_2c = local_2c + -1;
            puVar18 = puVar19;
            local_48 = iVar21;
            local_44 = iVar17;
          } while (local_2c != 0);
        }
      } while (iVar20 < local_4c);
    }
    if (local_4c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_4c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_4c;
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
    local_38 = (DAT_10194704 - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_4c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
    local_34 = (DAT_1019470c - iVar17 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    local_30 = local_4c;
  }
  else {
    local_48 = DAT_10194710;
    local_44 = DAT_10194714;
    local_38 = DAT_101943a8;
    local_34 = DAT_101943ac;
    local_30 = DAT_101944b0;
    iVar17 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      uVar1 = *puVar19;
      uVar2 = *(ushort *)
               (iVar6 + (((iVar17 >> 0x10 & uVar8) << (bVar11 & 0x1f)) + (iVar21 >> 0x10 & uVar7)) *
                        2);
      uVar13 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
      iVar20 = 0x10 - uVar13;
      iVar21 = local_48 + local_38;
      *puVar19 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar13 +
                            ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar20 & 0x1f83) << 3) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar13 +
                               ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar20) >> 2)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar13 +
                               (uVar1 & 0x1f) * 8 * iVar20) >> 7);
      DAT_10194310 = DAT_10194310 + iVar3;
      iVar17 = local_44 + local_34;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_30 = local_30 + -1;
      puVar19 = puVar19 + 1;
      local_48 = iVar21;
      local_44 = iVar17;
    } while (local_30 != 0);
  }
  return;
}



// 0x10013680 Rop28_565

void Rop28_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  byte bVar12;
  uint uVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  ushort *puVar18;
  ushort *puVar19;
  int iVar20;
  int iVar21;
  int local_4c;
  int local_48;
  int local_44;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  
  uVar8 = DAT_101944b8;
  uVar7 = DAT_101944b4;
  iVar6 = DAT_101944a0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar20 = DAT_10194380;
  local_4c = DAT_101944b0;
  bVar11 = (byte)DAT_101944ac;
  puVar19 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar21 = (DAT_10194710 >> 0x10) * uVar13;
    iVar17 = (DAT_10194714 >> 0x10) * uVar13;
    DAT_10194704 = iVar21;
    DAT_1019470c = iVar17;
    local_48 = iVar21;
    local_44 = iVar17;
    if (DAT_10194380 < DAT_101944b0) {
      bVar12 = (byte)DAT_10194384;
      iVar9 = DAT_101943a8 << (bVar12 & 0x1f);
      iVar14 = DAT_101943a4 << (bVar12 & 0x1f);
      iVar10 = DAT_101943ac << (bVar12 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar14;
        local_4c = local_4c - iVar20;
        DAT_10194710 = DAT_10194710 + iVar9;
        uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
        iVar15 = DAT_10194704 - iVar21;
        DAT_10194714 = DAT_10194714 + iVar10;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
        iVar16 = DAT_1019470c - iVar17;
        if (0 < iVar20) {
          local_2c = iVar20;
          puVar18 = puVar19;
          do {
            uVar1 = *puVar18;
            uVar2 = *(ushort *)
                     (iVar6 + (((iVar17 >> 0x10 & uVar8) << (bVar11 & 0x1f)) +
                              (iVar21 >> 0x10 & uVar7)) * 2);
            puVar19 = puVar18 + 1;
            uVar13 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
            iVar17 = 0x10 - uVar13;
            iVar21 = local_48 + (iVar15 >> (bVar12 & 0x1f));
            *puVar18 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar13 +
                                  ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar17 & 0xf81) << 4) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar13 +
                                     ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar17) >> 1)) & 0xffe0 |
                       (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar13 +
                                     (uVar1 & 0x1f) * 8 * iVar17) >> 7);
            DAT_10194310 = DAT_10194310 + iVar3;
            iVar17 = local_44 + (iVar16 >> (bVar12 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_2c = local_2c + -1;
            puVar18 = puVar19;
            local_48 = iVar21;
            local_44 = iVar17;
          } while (local_2c != 0);
        }
      } while (iVar20 < local_4c);
    }
    if (local_4c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_4c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_4c;
    uVar13 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar13;
    local_38 = (DAT_10194704 - iVar21 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_4c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar13;
    local_34 = (DAT_1019470c - iVar17 >> 0xc) * *(int *)(&DAT_101944f4 + local_4c * 4) >> 4;
    local_30 = local_4c;
  }
  else {
    local_48 = DAT_10194710;
    local_44 = DAT_10194714;
    local_38 = DAT_101943a8;
    local_34 = DAT_101943ac;
    local_30 = DAT_101944b0;
    iVar17 = DAT_10194714;
    iVar21 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      uVar1 = *puVar19;
      uVar2 = *(ushort *)
               (iVar6 + (((iVar17 >> 0x10 & uVar8) << (bVar11 & 0x1f)) + (iVar21 >> 0x10 & uVar7)) *
                        2);
      uVar13 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
      iVar20 = 0x10 - uVar13;
      iVar21 = local_48 + local_38;
      *puVar19 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar13 +
                            ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar20 & 0xf81) << 4) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar13 +
                               ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar20) >> 1)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar13 +
                               (uVar1 & 0x1f) * 8 * iVar20) >> 7);
      DAT_10194310 = DAT_10194310 + iVar3;
      iVar17 = local_44 + local_34;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_30 = local_30 + -1;
      puVar19 = puVar19 + 1;
      local_48 = iVar21;
      local_44 = iVar17;
    } while (local_30 != 0);
  }
  return;
}



// 0x10013b60 Rop29_555

void Rop29_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  uint uVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  uint uVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  ushort *puVar22;
  int iVar23;
  int iVar24;
  int local_5c;
  int local_54;
  int local_50;
  uint local_4c;
  undefined2 *local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar23 = DAT_10194380;
  local_44 = DAT_101944e4;
  local_5c = DAT_101944b0;
  bVar14 = (byte)DAT_101944ac;
  puVar22 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar16 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar16;
    iVar20 = (DAT_10194714 >> 0x10) * uVar16;
    uVar16 = ((int)uVar16 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar20;
    local_54 = iVar24;
    local_50 = iVar20;
    local_4c = uVar16;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar11 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_5c = local_5c - iVar23;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
        iVar18 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
        iVar13 = ((int)uVar12 >> 4) * iVar6 - uVar16;
        iVar19 = DAT_1019470c - iVar20;
        if (0 < iVar23) {
          local_30 = iVar23;
          puVar21 = puVar22;
          do {
            *local_44 = (short)(uVar16 >> 0x10);
            local_44 = local_44 + 1;
            uVar1 = *puVar21;
            uVar2 = *(ushort *)
                     (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar14 & 0x1f)) +
                              (iVar24 >> 0x10 & uVar8)) * 2);
            puVar22 = puVar21 + 1;
            uVar16 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
            iVar20 = 0x10 - uVar16;
            iVar24 = local_54 + (iVar18 >> (bVar15 & 0x1f));
            *puVar21 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar16 +
                                  ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar20 & 0x1f83) << 3) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar16 +
                                     ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar20) >> 2)) & 0xffe0 |
                       (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar16 +
                                     (uVar1 & 0x1f) * 8 * iVar20) >> 7);
            DAT_10194310 = DAT_10194310 + iVar3;
            iVar20 = local_50 + (iVar19 >> (bVar15 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar16 = local_4c + (iVar13 >> (bVar15 & 0x1f));
            local_30 = local_30 + -1;
            puVar21 = puVar22;
            local_54 = iVar24;
            local_50 = iVar20;
            local_4c = uVar16;
          } while (local_30 != 0);
        }
      } while (iVar23 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    iVar23 = *(int *)(&DAT_101944f4 + local_5c * 4);
    uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
    local_40 = (DAT_10194704 - iVar24 >> 0xc) * iVar23 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
    local_3c = (DAT_1019470c - iVar20 >> 0xc) * iVar23 >> 4;
    local_38 = ((int)(((int)uVar12 >> 4) * iVar6 - uVar16) >> 0xc) * iVar23 >> 4;
    local_30 = local_5c;
  }
  else {
    local_40 = DAT_101943a8;
    local_54 = DAT_10194710;
    local_50 = DAT_10194714;
    local_3c = DAT_101943ac;
    local_4c = DAT_10194708;
    local_38 = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar20 = DAT_10194714;
    uVar16 = DAT_10194708;
    iVar24 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      *local_44 = (short)(uVar16 >> 0x10);
      local_44 = local_44 + 1;
      uVar1 = *puVar22;
      uVar2 = *(ushort *)
               (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar14 & 0x1f)) + (iVar24 >> 0x10 & uVar8)) *
                        2);
      uVar16 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
      iVar23 = 0x10 - uVar16;
      iVar24 = local_54 + local_40;
      *puVar22 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar16 +
                            ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar23 & 0x1f83) << 3) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar16 +
                               ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar23) >> 2)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar16 +
                               (uVar1 & 0x1f) * 8 * iVar23) >> 7);
      DAT_10194310 = DAT_10194310 + iVar3;
      iVar20 = local_50 + local_3c;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      uVar16 = local_4c + local_38;
      local_30 = local_30 + -1;
      puVar22 = puVar22 + 1;
      local_54 = iVar24;
      local_50 = iVar20;
      local_4c = uVar16;
    } while (local_30 != 0);
  }
  return;
}



// 0x100140e0 Rop29_565

void Rop29_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  uint uVar12;
  int iVar13;
  byte bVar14;
  byte bVar15;
  uint uVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  ushort *puVar22;
  int iVar23;
  int iVar24;
  int local_5c;
  int local_54;
  int local_50;
  uint local_4c;
  undefined2 *local_44;
  int local_40;
  int local_3c;
  int local_38;
  int local_30;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar23 = DAT_10194380;
  local_44 = DAT_101944e4;
  local_5c = DAT_101944b0;
  bVar14 = (byte)DAT_101944ac;
  puVar22 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar16 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar24 = (DAT_10194710 >> 0x10) * uVar16;
    iVar20 = (DAT_10194714 >> 0x10) * uVar16;
    uVar16 = ((int)uVar16 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar24;
    DAT_1019470c = iVar20;
    local_54 = iVar24;
    local_50 = iVar20;
    local_4c = uVar16;
    if (DAT_10194380 < DAT_101944b0) {
      bVar15 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar15 & 0x1f);
      iVar17 = DAT_101943a4 << (bVar15 & 0x1f);
      iVar11 = DAT_101943ac << (bVar15 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar17;
        local_5c = local_5c - iVar23;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
        iVar18 = DAT_10194704 - iVar24;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
        iVar13 = ((int)uVar12 >> 4) * iVar6 - uVar16;
        iVar19 = DAT_1019470c - iVar20;
        if (0 < iVar23) {
          local_30 = iVar23;
          puVar21 = puVar22;
          do {
            *local_44 = (short)(uVar16 >> 0x10);
            local_44 = local_44 + 1;
            uVar1 = *puVar21;
            uVar2 = *(ushort *)
                     (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar14 & 0x1f)) +
                              (iVar24 >> 0x10 & uVar8)) * 2);
            puVar22 = puVar21 + 1;
            uVar16 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
            iVar20 = 0x10 - uVar16;
            iVar24 = local_54 + (iVar18 >> (bVar15 & 0x1f));
            *puVar21 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar16 +
                                  ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar20 & 0xf81) << 4) |
                       (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar16 +
                                     ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar20) >> 1)) & 0xffe0 |
                       (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar16 +
                                     (uVar1 & 0x1f) * 8 * iVar20) >> 7);
            DAT_10194310 = DAT_10194310 + iVar3;
            iVar20 = local_50 + (iVar19 >> (bVar15 & 0x1f));
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            uVar16 = local_4c + (iVar13 >> (bVar15 & 0x1f));
            local_30 = local_30 + -1;
            puVar21 = puVar22;
            local_54 = iVar24;
            local_50 = iVar20;
            local_4c = uVar16;
          } while (local_30 != 0);
        }
      } while (iVar23 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    iVar23 = *(int *)(&DAT_101944f4 + local_5c * 4);
    uVar12 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar12;
    local_40 = (DAT_10194704 - iVar24 >> 0xc) * iVar23 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar12;
    local_3c = (DAT_1019470c - iVar20 >> 0xc) * iVar23 >> 4;
    local_38 = ((int)(((int)uVar12 >> 4) * iVar6 - uVar16) >> 0xc) * iVar23 >> 4;
    local_30 = local_5c;
  }
  else {
    local_40 = DAT_101943a8;
    local_54 = DAT_10194710;
    local_50 = DAT_10194714;
    local_3c = DAT_101943ac;
    local_4c = DAT_10194708;
    local_38 = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar20 = DAT_10194714;
    uVar16 = DAT_10194708;
    iVar24 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      *local_44 = (short)(uVar16 >> 0x10);
      local_44 = local_44 + 1;
      uVar1 = *puVar22;
      uVar2 = *(ushort *)
               (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar14 & 0x1f)) + (iVar24 >> 0x10 & uVar8)) *
                        2);
      uVar16 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
      iVar23 = 0x10 - uVar16;
      iVar24 = local_54 + local_40;
      *puVar22 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar16 +
                            ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar23 & 0xf81) << 4) |
                 (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar16 +
                               ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar23) >> 1)) & 0xffe0 |
                 (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar16 +
                               (uVar1 & 0x1f) * 8 * iVar23) >> 7);
      DAT_10194310 = DAT_10194310 + iVar3;
      iVar20 = local_50 + local_3c;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      uVar16 = local_4c + local_38;
      local_30 = local_30 + -1;
      puVar22 = puVar22 + 1;
      local_54 = iVar24;
      local_50 = iVar20;
      local_4c = uVar16;
    } while (local_30 != 0);
  }
  return;
}



// 0x10014660 Rop30_555

void Rop30_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  uint uVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  ushort *puVar20;
  int iVar21;
  int iVar22;
  ushort *puVar23;
  int local_5c;
  uint local_58;
  int local_50;
  int local_4c;
  int local_44;
  int local_40;
  int local_3c;
  int local_30;
  int local_2c;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar21 = DAT_10194380;
  local_5c = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar20 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar15;
    iVar19 = (DAT_10194714 >> 0x10) * uVar15;
    local_58 = ((int)uVar15 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar19;
    local_50 = iVar22;
    local_4c = iVar19;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar11 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_5c = local_5c - iVar21;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
        iVar17 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
        iVar18 = DAT_1019470c - iVar19;
        iVar12 = ((int)uVar15 >> 4) * iVar6 - local_58;
        if (0 < iVar21) {
          local_2c = iVar21;
          do {
            if ((int)local_58 >> 0x10 < (int)(uint)*puVar20) {
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar7 + (((iVar19 >> 0x10 & uVar9) << (bVar13 & 0x1f)) +
                                (iVar22 >> 0x10 & uVar8)) * 2);
              uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
              iVar19 = 0x10 - uVar15;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                                    ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar19 & 0x1f83) << 3) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                       ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar19) >> 2)) & 0xffe0 |
                         (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                       (uVar1 & 0x1f) * 8 * iVar19) >> 7);
              iVar19 = local_4c;
              iVar22 = local_50;
            }
            puVar20 = puVar20 + 1;
            puVar23 = puVar23 + 1;
            iVar22 = iVar22 + (iVar17 >> (bVar14 & 0x1f));
            iVar19 = iVar19 + (iVar18 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_58 = local_58 + (iVar12 >> (bVar14 & 0x1f));
            local_2c = local_2c + -1;
            local_50 = iVar22;
            local_4c = iVar19;
          } while (local_2c != 0);
        }
      } while (iVar21 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
    local_44 = (DAT_10194704 - iVar22 >> 0xc) * *(int *)(&DAT_101944f4 + local_5c * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
    local_40 = (DAT_1019470c - iVar19 >> 0xc) * *(int *)(&DAT_101944f4 + local_5c * 4) >> 4;
    local_3c = ((int)(((int)uVar15 >> 4) * iVar6 - local_58) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_5c * 4) >> 4;
    local_30 = local_5c;
  }
  else {
    local_44 = DAT_101943a8;
    local_40 = DAT_101943ac;
    local_50 = DAT_10194710;
    local_4c = DAT_10194714;
    local_58 = DAT_10194708;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar19 = DAT_10194714;
    iVar22 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      if ((int)local_58 >> 0x10 < (int)(uint)*puVar20) {
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar7 + (((iVar19 >> 0x10 & uVar9) << (bVar13 & 0x1f)) + (iVar22 >> 0x10 & uVar8))
                          * 2);
        uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
        iVar21 = 0x10 - uVar15;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                              ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar21 & 0x1f83) << 3) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                 ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar21) >> 2)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                 (uVar1 & 0x1f) * 8 * iVar21) >> 7);
        iVar19 = local_4c;
        iVar22 = local_50;
      }
      puVar20 = puVar20 + 1;
      puVar23 = puVar23 + 1;
      iVar22 = iVar22 + local_44;
      iVar19 = iVar19 + local_40;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_58 = local_58 + local_3c;
      local_30 = local_30 + -1;
      local_50 = iVar22;
      local_4c = iVar19;
    } while (local_30 != 0);
  }
  return;
}



// 0x10014c10 Rop30_565

void Rop30_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  uint uVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  ushort *puVar20;
  int iVar21;
  int iVar22;
  ushort *puVar23;
  int local_5c;
  uint local_58;
  int local_50;
  int local_4c;
  int local_44;
  int local_40;
  int local_3c;
  int local_30;
  int local_2c;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar21 = DAT_10194380;
  local_5c = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar20 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar22 = (DAT_10194710 >> 0x10) * uVar15;
    iVar19 = (DAT_10194714 >> 0x10) * uVar15;
    local_58 = ((int)uVar15 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar22;
    DAT_1019470c = iVar19;
    local_50 = iVar22;
    local_4c = iVar19;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar11 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_5c = local_5c - iVar21;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
        iVar17 = DAT_10194704 - iVar22;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
        iVar18 = DAT_1019470c - iVar19;
        iVar12 = ((int)uVar15 >> 4) * iVar6 - local_58;
        if (0 < iVar21) {
          local_2c = iVar21;
          do {
            if ((int)local_58 >> 0x10 < (int)(uint)*puVar20) {
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar7 + (((iVar19 >> 0x10 & uVar9) << (bVar13 & 0x1f)) +
                                (iVar22 >> 0x10 & uVar8)) * 2);
              uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
              iVar19 = 0x10 - uVar15;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                                    ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar19 & 0xf81) << 4) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                       ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar19) >> 1)) & 0xffe0 |
                         (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                       (uVar1 & 0x1f) * 8 * iVar19) >> 7);
              iVar19 = local_4c;
              iVar22 = local_50;
            }
            puVar20 = puVar20 + 1;
            puVar23 = puVar23 + 1;
            iVar22 = iVar22 + (iVar17 >> (bVar14 & 0x1f));
            iVar19 = iVar19 + (iVar18 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_58 = local_58 + (iVar12 >> (bVar14 & 0x1f));
            local_2c = local_2c + -1;
            local_50 = iVar22;
            local_4c = iVar19;
          } while (local_2c != 0);
        }
      } while (iVar21 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
    local_44 = (DAT_10194704 - iVar22 >> 0xc) * *(int *)(&DAT_101944f4 + local_5c * 4) >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
    local_40 = (DAT_1019470c - iVar19 >> 0xc) * *(int *)(&DAT_101944f4 + local_5c * 4) >> 4;
    local_3c = ((int)(((int)uVar15 >> 4) * iVar6 - local_58) >> 0xc) *
               *(int *)(&DAT_101944f4 + local_5c * 4) >> 4;
    local_30 = local_5c;
  }
  else {
    local_44 = DAT_101943a8;
    local_40 = DAT_101943ac;
    local_50 = DAT_10194710;
    local_4c = DAT_10194714;
    local_58 = DAT_10194708;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar19 = DAT_10194714;
    iVar22 = DAT_10194710;
  }
  if (0 < local_30) {
    do {
      if ((int)local_58 >> 0x10 < (int)(uint)*puVar20) {
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar7 + (((iVar19 >> 0x10 & uVar9) << (bVar13 & 0x1f)) + (iVar22 >> 0x10 & uVar8))
                          * 2);
        uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
        iVar21 = 0x10 - uVar15;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                              ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar21 & 0xf81) << 4) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                 ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar21) >> 1)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                 (uVar1 & 0x1f) * 8 * iVar21) >> 7);
        iVar19 = local_4c;
        iVar22 = local_50;
      }
      puVar20 = puVar20 + 1;
      puVar23 = puVar23 + 1;
      iVar22 = iVar22 + local_44;
      iVar19 = iVar19 + local_40;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_58 = local_58 + local_3c;
      local_30 = local_30 + -1;
      local_50 = iVar22;
      local_4c = iVar19;
    } while (local_30 != 0);
  }
  return;
}



// 0x100151c0 Rop31_555

void Rop31_555(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  uint uVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  int iVar22;
  ushort *puVar23;
  int local_5c;
  uint local_58;
  int local_50;
  int local_4c;
  int local_44;
  int local_40;
  int local_3c;
  int local_30;
  int local_2c;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar22 = DAT_10194380;
  local_5c = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar21 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar19 = (DAT_10194710 >> 0x10) * uVar15;
    iVar20 = (DAT_10194714 >> 0x10) * uVar15;
    local_58 = ((int)uVar15 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar19;
    DAT_1019470c = iVar20;
    local_50 = iVar19;
    local_4c = iVar20;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar11 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_5c = local_5c - iVar22;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
        iVar17 = DAT_10194704 - iVar19;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
        iVar18 = DAT_1019470c - iVar20;
        iVar12 = ((int)uVar15 >> 4) * iVar6 - local_58;
        if (0 < iVar22) {
          local_2c = iVar22;
          do {
            if ((int)local_58 >> 0x10 < (int)(uint)*puVar21) {
              *puVar21 = (ushort)(local_58 >> 0x10);
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar13 & 0x1f)) +
                                (iVar19 >> 0x10 & uVar8)) * 2);
              uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
              iVar19 = 0x10 - uVar15;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                                    ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar19 & 0x1f83) << 3) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                       ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar19) >> 2)) & 0xffe0 |
                         (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                       (uVar1 & 0x1f) * 8 * iVar19) >> 7);
              iVar19 = local_50;
              iVar20 = local_4c;
            }
            puVar21 = puVar21 + 1;
            puVar23 = puVar23 + 1;
            iVar19 = iVar19 + (iVar17 >> (bVar14 & 0x1f));
            iVar20 = iVar20 + (iVar18 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_58 = local_58 + (iVar12 >> (bVar14 & 0x1f));
            local_2c = local_2c + -1;
            local_50 = iVar19;
            local_4c = iVar20;
          } while (local_2c != 0);
        }
      } while (iVar22 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    iVar22 = *(int *)(&DAT_101944f4 + local_5c * 4);
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
    local_44 = (DAT_10194704 - iVar19 >> 0xc) * iVar22 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
    local_40 = (DAT_1019470c - iVar20 >> 0xc) * iVar22 >> 4;
    local_3c = ((int)(((int)uVar15 >> 4) * iVar6 - local_58) >> 0xc) * iVar22 >> 4;
    local_30 = local_5c;
  }
  else {
    local_44 = DAT_101943a8;
    local_40 = DAT_101943ac;
    local_50 = DAT_10194710;
    local_4c = DAT_10194714;
    local_58 = DAT_10194708;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar19 = DAT_10194710;
    iVar20 = DAT_10194714;
  }
  if (0 < local_30) {
    do {
      if ((int)local_58 >> 0x10 < (int)(uint)*puVar21) {
        *puVar21 = (ushort)(local_58 >> 0x10);
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar13 & 0x1f)) + (iVar19 >> 0x10 & uVar8))
                          * 2);
        uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
        iVar22 = 0x10 - uVar15;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                              ((int)(uint)uVar1 >> 7 & 0xf8U) * iVar22 & 0x1f83) << 3) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                 ((int)(uint)uVar1 >> 2 & 0xf8U) * iVar22) >> 2)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                 (uVar1 & 0x1f) * 8 * iVar22) >> 7);
        iVar19 = local_50;
        iVar20 = local_4c;
      }
      puVar21 = puVar21 + 1;
      puVar23 = puVar23 + 1;
      iVar19 = iVar19 + local_44;
      iVar20 = iVar20 + local_40;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_58 = local_58 + local_3c;
      local_30 = local_30 + -1;
      local_50 = iVar19;
      local_4c = iVar20;
    } while (local_30 != 0);
  }
  return;
}



// 0x10015770 Rop31_565

void Rop31_565(void)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  byte bVar14;
  uint uVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  ushort *puVar21;
  int iVar22;
  ushort *puVar23;
  int local_5c;
  uint local_58;
  int local_50;
  int local_4c;
  int local_44;
  int local_40;
  int local_3c;
  int local_30;
  int local_2c;
  
  uVar9 = DAT_101944b8;
  uVar8 = DAT_101944b4;
  iVar7 = DAT_101944a0;
  iVar6 = DAT_101943c0;
  iVar5 = DAT_101943b8;
  iVar4 = DAT_101943b4;
  iVar3 = DAT_101943b0;
  iVar22 = DAT_10194380;
  local_5c = DAT_101944b0;
  bVar13 = (byte)DAT_101944ac;
  puVar21 = DAT_101944e4;
  puVar23 = DAT_1019449c;
  if (DAT_10194388 == 0) {
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    iVar19 = (DAT_10194710 >> 0x10) * uVar15;
    iVar20 = (DAT_10194714 >> 0x10) * uVar15;
    local_58 = ((int)uVar15 >> 4) * DAT_101943c0;
    DAT_10194704 = iVar19;
    DAT_1019470c = iVar20;
    local_50 = iVar19;
    local_4c = iVar20;
    if (DAT_10194380 < DAT_101944b0) {
      bVar14 = (byte)DAT_10194384;
      iVar10 = DAT_101943a8 << (bVar14 & 0x1f);
      iVar16 = DAT_101943a4 << (bVar14 & 0x1f);
      iVar11 = DAT_101943ac << (bVar14 & 0x1f);
      do {
        DAT_10194708 = DAT_10194708 + iVar16;
        local_5c = local_5c - iVar22;
        DAT_10194710 = DAT_10194710 + iVar10;
        uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
        DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
        iVar17 = DAT_10194704 - iVar19;
        DAT_10194714 = DAT_10194714 + iVar11;
        DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
        iVar18 = DAT_1019470c - iVar20;
        iVar12 = ((int)uVar15 >> 4) * iVar6 - local_58;
        if (0 < iVar22) {
          local_2c = iVar22;
          do {
            if ((int)local_58 >> 0x10 < (int)(uint)*puVar21) {
              *puVar21 = (ushort)(local_58 >> 0x10);
              uVar1 = *puVar23;
              uVar2 = *(ushort *)
                       (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar13 & 0x1f)) +
                                (iVar19 >> 0x10 & uVar8)) * 2);
              uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
              iVar19 = 0x10 - uVar15;
              *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                                    ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar19 & 0xf81) << 4) |
                         (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                       ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar19) >> 1)) & 0xffe0 |
                         (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                       (uVar1 & 0x1f) * 8 * iVar19) >> 7);
              iVar19 = local_50;
              iVar20 = local_4c;
            }
            puVar21 = puVar21 + 1;
            puVar23 = puVar23 + 1;
            iVar19 = iVar19 + (iVar17 >> (bVar14 & 0x1f));
            iVar20 = iVar20 + (iVar18 >> (bVar14 & 0x1f));
            DAT_10194310 = DAT_10194310 + iVar3;
            DAT_1019430c = DAT_1019430c + iVar4;
            DAT_10194308 = DAT_10194308 + iVar5;
            local_58 = local_58 + (iVar12 >> (bVar14 & 0x1f));
            local_2c = local_2c + -1;
            local_50 = iVar19;
            local_4c = iVar20;
          } while (local_2c != 0);
        }
      } while (iVar22 < local_5c);
    }
    if (local_5c < 1) {
      return;
    }
    DAT_10194708 = DAT_10194708 + DAT_101943a4 * local_5c;
    DAT_10194710 = DAT_10194710 + DAT_101943a8 * local_5c;
    iVar22 = *(int *)(&DAT_101944f4 + local_5c * 4);
    uVar15 = (uint)(0xffffffff / (ulonglong)(uint)((int)(DAT_10194708 | 0x100) >> 8)) >> 2;
    DAT_10194704 = (DAT_10194710 >> 0x10) * uVar15;
    local_44 = (DAT_10194704 - iVar19 >> 0xc) * iVar22 >> 4;
    DAT_10194714 = DAT_10194714 + DAT_101943ac * local_5c;
    DAT_1019470c = (DAT_10194714 >> 0x10) * uVar15;
    local_40 = (DAT_1019470c - iVar20 >> 0xc) * iVar22 >> 4;
    local_3c = ((int)(((int)uVar15 >> 4) * iVar6 - local_58) >> 0xc) * iVar22 >> 4;
    local_30 = local_5c;
  }
  else {
    local_44 = DAT_101943a8;
    local_40 = DAT_101943ac;
    local_50 = DAT_10194710;
    local_4c = DAT_10194714;
    local_58 = DAT_10194708;
    local_3c = DAT_101943a4;
    local_30 = DAT_101944b0;
    iVar19 = DAT_10194710;
    iVar20 = DAT_10194714;
  }
  if (0 < local_30) {
    do {
      if ((int)local_58 >> 0x10 < (int)(uint)*puVar21) {
        *puVar21 = (ushort)(local_58 >> 0x10);
        uVar1 = *puVar23;
        uVar2 = *(ushort *)
                 (iVar7 + (((iVar20 >> 0x10 & uVar9) << (bVar13 & 0x1f)) + (iVar19 >> 0x10 & uVar8))
                          * 2);
        uVar15 = (uint)(uVar2 >> 0xc) * DAT_10194304 >> 4;
        iVar22 = 0x10 - uVar15;
        *puVar23 = ((ushort)((((uVar2 >> 8 & 0xf) * DAT_10194310 >> 0x13) * uVar15 +
                              ((int)(uint)uVar1 >> 8 & 0xf8U) * iVar22 & 0xf81) << 4) |
                   (ushort)((int)(((uVar2 >> 4 & 0xf) * DAT_1019430c >> 0x13) * uVar15 +
                                 ((int)(uint)uVar1 >> 3 & 0xfcU) * iVar22) >> 1)) & 0xffe0 |
                   (ushort)((int)(((uVar2 & 0xf) * DAT_10194308 >> 0x13) * uVar15 +
                                 (uVar1 & 0x1f) * 8 * iVar22) >> 7);
        iVar19 = local_50;
        iVar20 = local_4c;
      }
      puVar21 = puVar21 + 1;
      puVar23 = puVar23 + 1;
      iVar19 = iVar19 + local_44;
      iVar20 = iVar20 + local_40;
      DAT_10194310 = DAT_10194310 + iVar3;
      DAT_1019430c = DAT_1019430c + iVar4;
      DAT_10194308 = DAT_10194308 + iVar5;
      local_58 = local_58 + local_3c;
      local_30 = local_30 + -1;
      local_50 = iVar19;
      local_4c = iVar20;
    } while (local_30 != 0);
  }
  return;
}



// 0x10015d20 Rop_SelectTable

undefined4 __fastcall Rop_SelectTable(int param_1,int param_2)

{
  int *piVar1;
  undefined **ppuVar2;
  undefined **ppuVar3;
  
  ppuVar3 = &PTR_FUN_10021378 + param_1;
  piVar1 = &DAT_10021374;
  ppuVar2 = &PTR_FUN_10021378 + param_1 + param_2 * 2;
  do {
    *piVar1 = (int)*ppuVar3;
    if (*ppuVar2 != (undefined *)0x0) {
      *piVar1 = (int)*ppuVar2;
    }
    piVar1 = piVar1 + 8;
    ppuVar3 = ppuVar3 + 8;
    ppuVar2 = ppuVar2 + 8;
  } while ((int)piVar1 < 0x10021774);
  return 1;
}



// 0x10015d60 Rop_Get

undefined4 __fastcall Rop_Get(int param_1)

{
  return (&DAT_10021374)[param_1 * 8];
}



// 0x10015d70 Rop_SetupConstants

void Rop_SetupConstants(void)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  byte *pbVar4;
  byte *pbVar5;
  byte *pbVar6;
  byte *pbVar7;
  
  uVar3 = (DAT_10194704 - DAT_101944d4 >> 8) * DAT_101944d8;
  if ((int)uVar3 < 0) {
    uVar3 = 0;
  }
  if ((int)DAT_101944cc < (int)uVar3) {
    uVar3 = DAT_101944cc;
  }
  uVar1 = (DAT_1019470c - DAT_101944dc >> 8) * DAT_101944e0;
  if ((int)uVar1 < 0) {
    uVar1 = 0;
  }
  if ((int)DAT_101944d0 < (int)uVar1) {
    uVar1 = DAT_101944d0;
  }
  pbVar6 = (byte *)(((int)uVar3 >> 0x10) * 3 + DAT_101944bc + ((int)uVar1 >> 0x10) * DAT_101944c4);
  pbVar7 = pbVar6;
  if ((int)uVar1 >> 0x10 < DAT_101944c8 + -1) {
    pbVar7 = pbVar6 + DAT_101944c4;
  }
  pbVar4 = pbVar7;
  pbVar5 = pbVar6;
  if ((int)uVar3 >> 0x10 < DAT_101944c0 + -1) {
    pbVar4 = pbVar7 + 3;
    pbVar5 = pbVar6 + 3;
  }
  uVar1 = uVar1 & 0xffff;
  uVar3 = uVar3 & 0xffff;
  iVar2 = ((int)(((uint)*pbVar5 - (uint)*pbVar6) * uVar3) >> 0x10) + (uint)*pbVar6;
  DAT_10194318 = ((int)(((((int)(((uint)*pbVar4 - (uint)*pbVar7) * uVar3) >> 0x10) - iVar2) +
                        (uint)*pbVar7) * uVar1) >> 1 & 0xffff8000U) + iVar2 * 0x8000;
  iVar2 = ((int)(((uint)pbVar5[1] - (uint)pbVar6[1]) * uVar3) >> 0x10) + (uint)pbVar6[1];
  DAT_10194320 = ((int)(((((int)(((uint)pbVar4[1] - (uint)pbVar7[1]) * uVar3) >> 0x10) - iVar2) +
                        (uint)pbVar7[1]) * uVar1) >> 1 & 0xffff8000U) + iVar2 * 0x8000;
  iVar2 = ((int)(((uint)pbVar5[2] - (uint)pbVar6[2]) * uVar3) >> 0x10) + (uint)pbVar6[2];
  DAT_10194314 = ((int)(((((int)(((uint)pbVar4[2] - (uint)pbVar7[2]) * uVar3) >> 0x10) - iVar2) +
                        (uint)pbVar7[2]) * uVar1) >> 1 & 0xffff8000U) + iVar2 * 0x8000;
  return;
}



// 0x10015f20 SpanBuffer_Free

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void SpanBuffer_Free(void)

{
  if (DAT_10025c00 != (undefined *)0x0) {
    Ram_Free(DAT_10025c00);
    _DAT_1019481c = 0;
  }
  DAT_10025c00 = (undefined *)0x0;
  if (DAT_10025c0c != (undefined *)0x0) {
    Ram_Free(DAT_10025c0c);
    _DAT_1019481c = 0;
  }
  DAT_10025c0c = (undefined *)0x0;
  if (DAT_10194300 != (undefined *)0x0) {
    Ram_Free(DAT_10194300);
    _DAT_1019481c = 0;
  }
  DAT_10194300 = (undefined *)0x0;
  return;
}



// 0x10015f80 SpanBuffer_Reset

void SpanBuffer_Reset(void)

{
  int iVar1;
  
  iVar1 = 0;
  if (0 < DAT_10025c04) {
    do {
      iVar1 = iVar1 + 1;
      *(undefined4 *)(DAT_10025c00 + -4 + iVar1 * 4) = 0;
    } while (iVar1 < DAT_10025c04);
  }
  DAT_10025c08 = 0;
  return;
}



// 0x10015fb0 SpanBuffer_Allocate

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __cdecl SpanBuffer_Allocate(int param_1,int param_2,int param_3)

{
  SpanBuffer_Free();
  DAT_10025c04 = param_2;
  DAT_10025c10 = param_3;
  DAT_10025c00 = Ram_Allocate(param_2 << 2);
  if (DAT_10025c00 == (undefined *)0x0) {
    return 0;
  }
  DAT_10025c0c = Ram_Allocate(param_3 * 0xc);
  if (DAT_10025c00 == (undefined *)0x0) {
    Ram_Free((undefined *)0x0);
    _DAT_1019481c = 0;
    DAT_10025c00 = (undefined *)0x0;
    return 0;
  }
  DAT_10194300 = Ram_Allocate(param_1 / 2 << 3);
  if (DAT_10194300 == (void *)0x0) {
    Ram_Free(DAT_10025c00);
    _DAT_1019481c = 0;
    DAT_10025c00 = (undefined *)0x0;
    Ram_Free(DAT_10025c0c);
    _DAT_1019481c = 0;
    DAT_10025c0c = (undefined *)0x0;
    return 0;
  }
  SpanBuffer_Reset();
  return 1;
}



// 0x10016080 sub_10016080

int __cdecl sub_10016080(int param_1,int param_2,int param_3)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  int iVar5;
  int *piVar6;
  int iVar7;
  int *piVar8;
  
  iVar7 = param_2;
  iVar2 = param_3 + -1 + param_2;
  param_2 = 0;
  if (DAT_10025c04 <= param_1) {
    return 0;
  }
  piVar4 = *(int **)(DAT_10025c00 + param_1 * 4);
  piVar1 = (int *)0x0;
  iVar5 = iVar7;
  piVar3 = DAT_10194300;
  while (piVar4 != (int *)0x0) {
    piVar6 = piVar4;
    piVar8 = piVar3;
    if (iVar5 < *piVar4) {
      if (iVar2 < *piVar4) break;
      piVar8 = piVar3 + 2;
      *piVar3 = iVar5 - iVar7;
      piVar3[1] = *piVar4 - iVar5;
      param_2 = param_2 + 1;
      *piVar4 = iVar5;
      if ((piVar1 != (int *)0x0) && (piVar1[1] + 1 == iVar5)) {
        piVar1[1] = piVar4[1];
        piVar1[2] = piVar4[2];
        piVar6 = piVar1;
      }
    }
    if ((iVar5 <= piVar6[1]) && (iVar5 = piVar6[1] + 1, iVar2 < iVar5)) {
      return param_2;
    }
    piVar1 = piVar6;
    piVar3 = piVar8;
    piVar4 = (int *)piVar6[2];
  }
  *piVar3 = iVar5 - iVar7;
  iVar7 = param_2 + 1;
  piVar3[1] = (iVar2 - iVar5) + 1;
  if (piVar1 == (int *)0x0) {
    if (DAT_10025c08 < DAT_10025c10) {
      piVar1 = (int *)(DAT_10025c0c + DAT_10025c08 * 0xc);
      DAT_10025c08 = DAT_10025c08 + 1;
      *piVar1 = iVar5;
      piVar1[1] = iVar2;
      piVar1[2] = (int)piVar4;
      *(int **)(DAT_10025c00 + param_1 * 4) = piVar1;
    }
  }
  else {
    if (piVar1[1] + 1 == iVar5) {
      piVar1[1] = iVar2;
      return iVar7;
    }
    if (DAT_10025c08 < DAT_10025c10) {
      piVar3 = (int *)(DAT_10025c0c + DAT_10025c08 * 0xc);
      DAT_10025c08 = DAT_10025c08 + 1;
      *piVar3 = iVar5;
      piVar3[1] = iVar2;
      piVar3[2] = (int)piVar4;
      piVar1[2] = (int)piVar3;
      return iVar7;
    }
  }
  return iVar7;
}



// 0x100161e0 THandle_ReleaseAll

undefined4 THandle_ReleaseAll(void)

{
  int *piVar1;
  int iVar2;
  
  piVar1 = &DAT_10025fa0;
  iVar2 = 15000;
  do {
    if (*piVar1 != 0) {
      THandle_Release(piVar1);
    }
    piVar1 = piVar1 + 0x19;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  return 1;
}



// 0x10016210 THandle_Release

undefined4 __cdecl THandle_Release(int *param_1)

{
  int iVar1;
  int *piVar2;
  
  if (*param_1 != 0) {
    if ((int *)param_1[0x16] != (int *)0x0) {
      THandle_Release((int *)param_1[0x16]);
    }
    if ((int *)param_1[0x17] != (int *)0x0) {
      THandle_Release((int *)param_1[0x17]);
    }
    iVar1 = 0;
    if (0 < param_1[3]) {
      piVar2 = param_1 + 6;
      do {
        if ((undefined *)*piVar2 != (undefined *)0x0) {
          sub_100189f8((undefined *)*piVar2);
        }
        *piVar2 = 0;
        iVar1 = iVar1 + 1;
        piVar2 = piVar2 + 1;
      } while (iVar1 < param_1[3]);
    }
    for (iVar1 = 0x19; iVar1 != 0; iVar1 = iVar1 + -1) {
      *param_1 = 0;
      param_1 = param_1 + 1;
    }
    return 1;
  }
  return 0;
}



// 0x10016280 DRV_THandle_Create

int * __fastcall DRV_THandle_Create(int param_1,int param_2,int param_3,int *param_4)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  void *pvVar4;
  size_t _Size;
  int *piVar5;
  int local_4;
  
  piVar1 = sub_100164b0();
  if (piVar1 != (int *)0x0) {
    if ((*(byte *)(param_4 + 1) & 2) == 0) {
LAB_100162df:
      piVar1[1] = param_1;
      piVar1[3] = param_3;
      piVar1[2] = param_2;
      local_4 = 0;
      piVar1[4] = *param_4;
      piVar1[5] = param_4[1];
      if (0 < param_3) {
        piVar5 = piVar1 + 6;
        do {
          iVar2 = *param_4;
          if ((*(byte *)(param_4 + 1) & 8) == 0) {
            switch(iVar2) {
            case 1:
              _Size = param_1 * param_2;
              break;
            default:
              goto switchD_10016348_caseD_2;
            case 3:
              _Size = param_1 * param_2 * 2;
              break;
            case 5:
              _Size = param_1 * param_2 * 2;
              break;
            case 7:
              _Size = param_1 * param_2 * 2;
              break;
            case 9:
              _Size = param_1 * param_2 * 3;
            }
            pvVar4 = _malloc(_Size);
            *piVar5 = (int)pvVar4;
            if ((param_4[1] & 0x20000U) != 0) {
              piVar1[0x18] = piVar1[0x18] | 4;
            }
          }
          else {
            if ((iVar2 != 0xd) && (iVar2 != 0xf)) {
              return (int *)0x0;
            }
            pvVar4 = _malloc(param_1 * param_2 * 4);
            *piVar5 = (int)pvVar4;
          }
          param_1 = param_1 / 2;
          if (param_1 < 1) {
            param_1 = 1;
          }
          param_2 = param_2 / 2;
          if (param_2 < 1) {
            param_2 = 1;
          }
          local_4 = local_4 + 1;
          piVar5 = piVar5 + 1;
        } while (local_4 < param_3);
      }
      return piVar1;
    }
    if ((param_1 < 0x101) && (param_2 < 0x101)) {
      iVar2 = THandle_FindFree(param_1);
      iVar3 = THandle_FindFree(param_2);
      if ((param_1 == iVar2) && (param_2 == iVar3)) goto LAB_100162df;
    }
  }
switchD_10016348_caseD_2:
  return (int *)0x0;
}



// 0x10016420 THandle_FindFree

int __cdecl THandle_FindFree(int param_1)

{
  if (param_1 < 2) {
    if (2 < param_1) goto LAB_10016439;
    if (4 < param_1) goto LAB_10016449;
    if (8 < param_1) goto LAB_10016459;
    if (0x10 < param_1) goto LAB_10016469;
    if (0x20 < param_1) goto LAB_10016479;
    if (param_1 < 0x41) {
      if (param_1 < 0x81) {
        return param_1;
      }
      goto LAB_1001649d;
    }
  }
  else {
    if (param_1 < 3) {
      return 2;
    }
LAB_10016439:
    if (param_1 < 5) {
      return 4;
    }
LAB_10016449:
    if (param_1 < 9) {
      return 8;
    }
LAB_10016459:
    if (param_1 < 0x11) {
      return 0x10;
    }
LAB_10016469:
    if (param_1 < 0x21) {
      return 0x20;
    }
LAB_10016479:
    if (param_1 < 0x41) {
      return 0x40;
    }
  }
  if (param_1 < 0x81) {
    return 0x80;
  }
LAB_1001649d:
  if (param_1 < 0x101) {
    param_1 = 0x100;
  }
  return param_1;
}



// 0x100164b0 sub_100164b0

int * sub_100164b0(void)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  
  piVar2 = &DAT_10025fa0;
  iVar1 = 0;
  do {
    if (*piVar2 == 0) {
      piVar3 = piVar2;
      for (iVar1 = 0x19; iVar1 != 0; iVar1 = iVar1 + -1) {
        *piVar3 = 0;
        piVar3 = piVar3 + 1;
      }
      *piVar2 = 1;
      return piVar2;
    }
    iVar1 = iVar1 + 1;
    piVar2 = piVar2 + 0x19;
  } while (iVar1 < 15000);
  return (int *)0x0;
}



// 0x100164e0 DRV_THandle_Slot54

undefined4 __fastcall DRV_THandle_Slot54(int *param_1,byte param_2,int *param_3)

{
  int iVar1;
  
  if (*param_1 == 0) {
    return 0;
  }
  *param_3 = param_1[1] >> (param_2 & 0x1f);
  param_3[1] = param_1[2] >> (param_2 & 0x1f);
  iVar1 = param_1[1];
  param_3[4] = 0;
  param_3[2] = iVar1 >> (param_2 & 0x1f);
  param_3[3] = 1;
  param_3[5] = param_1[4];
  param_3[6] = param_1[5];
  if ((*(byte *)(param_1 + 0x18) & 4) != 0) {
    param_3[4] = 1;
  }
  return 1;
}



// 0x10016540 DRV_THandle_SetPalette

undefined4 __fastcall DRV_THandle_SetPalette(int param_1,undefined4 param_2)

{
  *(undefined4 *)(param_1 + 0x58) = param_2;
  return 1;
}



// 0x10016550 DRV_THandle_GetPalette

int __fastcall DRV_THandle_GetPalette(int *param_1)

{
  if (*param_1 == 0) {
    return 0;
  }
  return param_1[0x16];
}



// 0x10016560 DRV_THandle_Slot4c

undefined4 __fastcall DRV_THandle_Slot4c(int *param_1,int param_2)

{
  if (((*param_1 != 0) && ((param_1[5] & 0x10000U) != 0)) &&
     ((*(byte *)(param_2 + 0x14) & 0x10) != 0)) {
    param_1[0x17] = param_2;
    return 1;
  }
  return 0;
}



// 0x10016580 DRV_THandle_Slot50

int __fastcall DRV_THandle_Slot50(int *param_1)

{
  if (*param_1 == 0) {
    return 0;
  }
  return param_1[0x17];
}



// 0x10016590 DRV_THandle_Destroy

void __fastcall DRV_THandle_Destroy(int *param_1)

{
  THandle_Release(param_1);
  return;
}



// 0x100165a0 DRV_THandle_Lock

undefined4 __fastcall DRV_THandle_Lock(int *param_1,int param_2,int *param_3)

{
  if (*param_1 == 0) {
    return 0;
  }
  if (param_1[param_2 + 6] == 0) {
    return 0;
  }
  param_1[0x18] = param_1[0x18] | 8 << ((byte)param_2 & 0x1f);
  *param_3 = param_1[param_2 + 6];
  return 1;
}



// 0x100165e0 DRV_THandle_UnLock

undefined4 __fastcall DRV_THandle_UnLock(int param_1,byte param_2)

{
  uint uVar1;
  
  uVar1 = 8 << (param_2 & 0x1f);
  if ((uVar1 & *(uint *)(param_1 + 0x60)) == 0) {
    return 0;
  }
  *(uint *)(param_1 + 0x60) = ~uVar1 & *(uint *)(param_1 + 0x60) | 1;
  return 1;
}



// 0x10016610 DRV_EnumPixelFormats

undefined4 __fastcall DRV_EnumPixelFormats(undefined *param_1,undefined4 param_2)

{
  int iVar1;
  undefined4 local_8;
  undefined4 local_4;
  
  if (DAT_10025bf4 == 0) {
    return 0;
  }
  local_8 = 1;
  local_4 = 2;
  iVar1 = (*(code *)param_1)(&local_8,param_2);
  if (iVar1 == 0) {
    return 1;
  }
  local_8 = 1;
  local_4 = 0x40002;
  iVar1 = (*(code *)param_1)(&local_8,param_2);
  if (iVar1 == 0) {
    return 1;
  }
  local_8 = 7;
  local_4 = 2;
  iVar1 = (*(code *)param_1)(&local_8,param_2);
  if (iVar1 != 0) {
    local_8 = 7;
    local_4 = 0x40002;
    iVar1 = (*(code *)param_1)(&local_8,param_2);
    if (iVar1 != 0) {
      local_8 = 0xf;
      local_4 = 8;
      iVar1 = (*(code *)param_1)(&local_8,param_2);
      if (iVar1 != 0) {
        if (DAT_10025be0 == 0x3e0) {
          local_8 = 3;
          local_4 = 1;
          iVar1 = (*(code *)param_1)(&local_8,param_2);
          if (iVar1 == 0) {
            return 1;
          }
          local_8 = 3;
          local_4 = 0x20001;
          iVar1 = (*(code *)param_1)(&local_8,param_2);
          if (iVar1 == 0) {
            return 1;
          }
        }
        else {
          local_8 = 5;
          local_4 = 1;
          iVar1 = (*(code *)param_1)(&local_8,param_2);
          if (iVar1 == 0) {
            return 1;
          }
          local_8 = 5;
          local_4 = 0x20001;
          iVar1 = (*(code *)param_1)(&local_8,param_2);
          if (iVar1 == 0) {
            return 1;
          }
        }
        local_8 = 9;
        local_4 = 4;
        (*(code *)param_1)(&local_8,param_2);
      }
    }
  }
  return 1;
}



// 0x100167a0 SpanSetup_rop00

void __fastcall SpanSetup_rop00(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar2 = DAT_10194444;
  iVar1 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if (0 < DAT_101944b0) {
      if (DAT_101943f8 < 0) {
        DAT_10194310 = 0;
      }
      else {
        DAT_10194310 = DAT_101943f8;
        if (0x7f8000 < DAT_101943f8) {
          DAT_10194310 = 0x7f8000;
        }
      }
      if (DAT_10194400 < 0) {
        DAT_1019430c = 0;
      }
      else {
        DAT_1019430c = DAT_10194400;
        if (0x7f8000 < DAT_10194400) {
          DAT_1019430c = 0x7f8000;
        }
      }
      if (DAT_10194408 < 0) {
        DAT_10194308 = 0;
      }
      else {
        DAT_10194308 = DAT_10194408;
        if (0x7f8000 < DAT_10194408) {
          DAT_10194308 = 0x7f8000;
        }
      }
      DAT_1019449c = DAT_101943cc;
      (*DAT_10025f88)();
      iVar1 = DAT_101943d8;
      iVar2 = DAT_10194444;
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943f8 = DAT_101943f8 + DAT_101943fc;
    DAT_10194400 = DAT_10194400 + DAT_10194404;
    DAT_10194408 = DAT_10194408 + DAT_1019440c;
    if (iVar1 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar1;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943f8 = DAT_101943f8 + DAT_1019441c;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_10194400 = DAT_10194400 + DAT_10194420;
      DAT_10194408 = DAT_10194408 + DAT_10194424;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (iVar2 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - iVar2;
    }
  }
  return;
}



// 0x100169a0 SpanSetup_rop01

void __fastcall SpanSetup_rop01(int param_1)

{
  int iVar1;
  
  iVar1 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if (0 < DAT_101944b0) {
      DAT_101944e4 = DAT_101944f0 + DAT_101943cc;
      if (DAT_101943f8 < 0) {
        DAT_10194310 = 0;
      }
      else {
        DAT_10194310 = DAT_101943f8;
        if (0x7f8000 < DAT_101943f8) {
          DAT_10194310 = 0x7f8000;
        }
      }
      if (DAT_10194400 < 0) {
        DAT_1019430c = 0;
      }
      else {
        DAT_1019430c = DAT_10194400;
        if (0x7f8000 < DAT_10194400) {
          DAT_1019430c = 0x7f8000;
        }
      }
      if (DAT_10194408 < 0) {
        DAT_10194308 = 0;
      }
      else {
        DAT_10194308 = DAT_10194408;
        if (0x7f8000 < DAT_10194408) {
          DAT_10194308 = 0x7f8000;
        }
      }
      DAT_1019449c = DAT_101943cc;
      DAT_10194708 = DAT_101943e0;
      (*DAT_10025f88)();
      iVar1 = DAT_101943d8;
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    DAT_101943f8 = DAT_101943f8 + DAT_101943fc;
    DAT_10194400 = DAT_10194400 + DAT_10194404;
    DAT_10194408 = DAT_10194408 + DAT_1019440c;
    if (iVar1 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar1;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
      DAT_101943f8 = DAT_101943f8 + DAT_1019441c;
      DAT_10194400 = DAT_10194400 + DAT_10194420;
      DAT_10194408 = DAT_10194408 + DAT_10194424;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (DAT_10194444 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - DAT_10194444;
    }
  }
  return;
}



// 0x10016bd0 SpanSetup_rop08

void __fastcall SpanSetup_rop08(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar2 = DAT_10194444;
  iVar1 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if (0 < DAT_101944b0) {
      if (DAT_101943f8 < 0) {
        DAT_10194310 = 0;
      }
      else {
        DAT_10194310 = DAT_101943f8;
        if (0x7f8000 < DAT_101943f8) {
          DAT_10194310 = 0x7f8000;
        }
      }
      if (DAT_10194400 < 0) {
        DAT_1019430c = 0;
      }
      else {
        DAT_1019430c = DAT_10194400;
        if (0x7f8000 < DAT_10194400) {
          DAT_1019430c = 0x7f8000;
        }
      }
      if (DAT_10194408 < 0) {
        DAT_10194308 = 0;
      }
      else {
        DAT_10194308 = DAT_10194408;
        if (0x7f8000 < DAT_10194408) {
          DAT_10194308 = 0x7f8000;
        }
      }
      DAT_1019449c = DAT_101943cc;
      DAT_10194708 = DAT_101943e0;
      DAT_10194710 = DAT_101943e8;
      DAT_10194714 = DAT_101943f0;
      (*DAT_10025f88)();
      iVar1 = DAT_101943d8;
      iVar2 = DAT_10194444;
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943e8 = DAT_101943e8 + DAT_101943ec;
    DAT_101943f0 = DAT_101943f0 + DAT_101943f4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    DAT_101943f8 = DAT_101943f8 + DAT_101943fc;
    DAT_10194400 = DAT_10194400 + DAT_10194404;
    DAT_10194408 = DAT_10194408 + DAT_1019440c;
    if (iVar1 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar1;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943e8 = DAT_101943e8 + DAT_10194414;
      DAT_101943f0 = DAT_101943f0 + DAT_10194418;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
      DAT_101943f8 = DAT_101943f8 + DAT_1019441c;
      DAT_10194400 = DAT_10194400 + DAT_10194420;
      DAT_10194408 = DAT_10194408 + DAT_10194424;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (iVar2 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - iVar2;
    }
  }
  return;
}



// 0x10016e50 SpanSetup_rop09

void __fastcall SpanSetup_rop09(int param_1)

{
  int iVar1;
  
  iVar1 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if (0 < DAT_101944b0) {
      DAT_101944e4 = DAT_101944f0 + DAT_101943cc;
      if (DAT_101943f8 < 0) {
        DAT_10194310 = 0;
      }
      else {
        DAT_10194310 = DAT_101943f8;
        if (0x7f8000 < DAT_101943f8) {
          DAT_10194310 = 0x7f8000;
        }
      }
      if (DAT_10194400 < 0) {
        DAT_1019430c = 0;
      }
      else {
        DAT_1019430c = DAT_10194400;
        if (0x7f8000 < DAT_10194400) {
          DAT_1019430c = 0x7f8000;
        }
      }
      if (DAT_10194408 < 0) {
        DAT_10194308 = 0;
      }
      else {
        DAT_10194308 = DAT_10194408;
        if (0x7f8000 < DAT_10194408) {
          DAT_10194308 = 0x7f8000;
        }
      }
      DAT_1019449c = DAT_101943cc;
      DAT_10194708 = DAT_101943e0;
      DAT_10194710 = DAT_101943e8;
      DAT_10194714 = DAT_101943f0;
      (*DAT_10025f88)();
      iVar1 = DAT_101943d8;
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943e8 = DAT_101943e8 + DAT_101943ec;
    DAT_101943f0 = DAT_101943f0 + DAT_101943f4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    DAT_101943f8 = DAT_101943f8 + DAT_101943fc;
    DAT_10194400 = DAT_10194400 + DAT_10194404;
    DAT_10194408 = DAT_10194408 + DAT_1019440c;
    if (iVar1 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar1;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943e8 = DAT_101943e8 + DAT_10194414;
      DAT_101943f0 = DAT_101943f0 + DAT_10194418;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
      DAT_101943f8 = DAT_101943f8 + DAT_1019441c;
      DAT_10194400 = DAT_10194400 + DAT_10194420;
      DAT_10194408 = DAT_10194408 + DAT_10194424;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (DAT_10194444 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - DAT_10194444;
    }
  }
  return;
}



// 0x100170e0 SpanSetup_rop12

void __fastcall SpanSetup_rop12(int param_1)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  
  iVar4 = DAT_10194444;
  iVar2 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if ((0 < DAT_101944b0) &&
       (iVar1 = sub_10016080(DAT_10194428,DAT_101943c4,DAT_101944b0), iVar2 = DAT_101943d8,
       piVar3 = DAT_10194300, iVar4 = DAT_10194444, 0 < iVar1)) {
      do {
        DAT_1019449c = DAT_101943cc + *piVar3 * 2;
        DAT_101944e4 = DAT_101944f0 + *piVar3 * 2 + DAT_101943cc;
        DAT_10194708 = *piVar3 * DAT_101943a4 + DAT_101943e0;
        DAT_10194710 = *piVar3 * DAT_101943a8 + DAT_101943e8;
        DAT_10194714 = *piVar3 * DAT_101943ac + DAT_101943f0;
        DAT_101944b0 = piVar3[1];
        if (DAT_101946fc == 0) {
          sub_10017950();
        }
        (*DAT_10025f88)();
        iVar1 = iVar1 + -1;
        iVar2 = DAT_101943d8;
        piVar3 = piVar3 + 2;
        iVar4 = DAT_10194444;
      } while (iVar1 != 0);
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943e8 = DAT_101943e8 + DAT_101943ec;
    DAT_101943f0 = DAT_101943f0 + DAT_101943f4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    DAT_10194428 = DAT_10194428 + 1;
    if (iVar2 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar2;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943e8 = DAT_101943e8 + DAT_10194414;
      DAT_101943f0 = DAT_101943f0 + DAT_10194418;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (iVar4 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - iVar4;
    }
  }
  return;
}



// 0x10017300 SpanSetup_rop13

void __fastcall SpanSetup_rop13(int param_1)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  
  iVar4 = DAT_10194444;
  iVar2 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if ((0 < DAT_101944b0) &&
       (iVar1 = sub_10016080(DAT_10194428,DAT_101943c4,DAT_101944b0), iVar2 = DAT_101943d8,
       piVar3 = DAT_10194300, iVar4 = DAT_10194444, 0 < iVar1)) {
      do {
        DAT_1019449c = DAT_101943cc + *piVar3 * 2;
        DAT_101944e4 = DAT_101944f0 + *piVar3 * 2 + DAT_101943cc;
        DAT_10194708 = *piVar3 * DAT_101943a4 + DAT_101943e0;
        DAT_10194710 = *piVar3 * DAT_101943a8 + DAT_101943e8;
        DAT_10194714 = *piVar3 * DAT_101943ac + DAT_101943f0;
        DAT_10194310 = *piVar3 * DAT_101943b0 + DAT_101943f8;
        if (DAT_10194310 < 0) {
          DAT_10194310 = 0;
        }
        else if (0x7f8000 < DAT_10194310) {
          DAT_10194310 = 0x7f8000;
        }
        DAT_1019430c = *piVar3 * DAT_101943b4 + DAT_10194400;
        if (DAT_1019430c < 0) {
          DAT_1019430c = 0;
        }
        else if (0x7f8000 < DAT_1019430c) {
          DAT_1019430c = 0x7f8000;
        }
        DAT_10194308 = *piVar3 * DAT_101943b8 + DAT_10194408;
        if (DAT_10194308 < 0) {
          DAT_10194308 = 0;
        }
        else if (0x7f8000 < DAT_10194308) {
          DAT_10194308 = 0x7f8000;
        }
        DAT_101944b0 = piVar3[1];
        (*DAT_10025f88)();
        iVar1 = iVar1 + -1;
        iVar2 = DAT_101943d8;
        piVar3 = piVar3 + 2;
        iVar4 = DAT_10194444;
      } while (iVar1 != 0);
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943e8 = DAT_101943e8 + DAT_101943ec;
    DAT_101943f0 = DAT_101943f0 + DAT_101943f4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    DAT_101943f8 = DAT_101943f8 + DAT_101943fc;
    DAT_10194400 = DAT_10194400 + DAT_10194404;
    DAT_10194408 = DAT_10194408 + DAT_1019440c;
    DAT_10194428 = DAT_10194428 + 1;
    if (iVar2 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar2;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943e8 = DAT_101943e8 + DAT_10194414;
      DAT_101943f0 = DAT_101943f0 + DAT_10194418;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
      DAT_101943f8 = DAT_101943f8 + DAT_1019441c;
      DAT_10194400 = DAT_10194400 + DAT_10194420;
      DAT_10194408 = DAT_10194408 + DAT_10194424;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (iVar4 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - iVar4;
    }
  }
  return;
}



// 0x10017600 SpanSetup_rop23

void __fastcall SpanSetup_rop23(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar2 = DAT_10194444;
  iVar1 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if (0 < DAT_101944b0) {
      DAT_1019449c = DAT_101943cc;
      DAT_10194708 = DAT_101943e0;
      DAT_10194710 = DAT_101943e8;
      DAT_10194714 = DAT_101943f0;
      if (DAT_101946fc == 0) {
        sub_10017950();
      }
      (*DAT_10025f88)();
      iVar1 = DAT_101943d8;
      iVar2 = DAT_10194444;
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943e8 = DAT_101943e8 + DAT_101943ec;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943f0 = DAT_101943f0 + DAT_101943f4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    if (iVar1 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar1;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943e8 = DAT_101943e8 + DAT_10194414;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943f0 = DAT_101943f0 + DAT_10194418;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (iVar2 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - iVar2;
    }
  }
  return;
}



// 0x100177a0 SpanSetup_rop14

void __fastcall SpanSetup_rop14(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar2 = DAT_10194444;
  iVar1 = DAT_101943d8;
  for (; param_1 != 0; param_1 = param_1 + -1) {
    DAT_101944b0 = DAT_10194430 - DAT_101943c4;
    if (0 < DAT_101944b0) {
      DAT_101944e4 = DAT_101944f0 + DAT_101943cc;
      DAT_1019449c = DAT_101943cc;
      DAT_10194708 = DAT_101943e0;
      DAT_10194710 = DAT_101943e8;
      DAT_10194714 = DAT_101943f0;
      if (DAT_101946fc == 0) {
        sub_10017950();
      }
      (*DAT_10025f88)();
      iVar1 = DAT_101943d8;
      iVar2 = DAT_10194444;
    }
    DAT_101943c4 = DAT_101943c4 + DAT_101943c8;
    DAT_101943cc = DAT_101943cc + DAT_101943d0;
    DAT_1019442c = DAT_1019442c + -1;
    DAT_101943dc = DAT_101943dc + DAT_101943d4;
    DAT_101943e8 = DAT_101943e8 + DAT_101943ec;
    DAT_101943f0 = DAT_101943f0 + DAT_101943f4;
    DAT_101943e0 = DAT_101943e0 + DAT_101943e4;
    if (iVar1 <= DAT_101943dc) {
      DAT_101943dc = DAT_101943dc - iVar1;
      DAT_101943c4 = DAT_101943c4 + 1;
      DAT_101943e8 = DAT_101943e8 + DAT_10194414;
      DAT_101943f0 = DAT_101943f0 + DAT_10194418;
      DAT_101943cc = DAT_101943cc + 2;
      DAT_101943e0 = DAT_101943e0 + DAT_10194410;
    }
    DAT_10194430 = DAT_10194430 + DAT_10194434;
    DAT_10194448 = DAT_10194448 + DAT_10194440;
    if (iVar2 <= DAT_10194448) {
      DAT_10194430 = DAT_10194430 + 1;
      DAT_10194448 = DAT_10194448 - iVar2;
    }
  }
  return;
}



// 0x10017950 sub_10017950

void sub_10017950(void)

{
  longlong lVar1;
  undefined4 local_20;
  int iStack_1c;
  int iStack_18;
  undefined4 local_4;
  
  DAT_101946fc = 1;
  local_4 = DAT_101944a8;
  (*DAT_10194700)(&local_20);
  DAT_101944bc = local_20;
  DAT_101944c0 = iStack_18;
  DAT_101944c8 = iStack_1c;
  lVar1 = __ftol();
  DAT_101944d4 = (undefined4)lVar1;
  lVar1 = __ftol();
  DAT_101944d8 = (undefined4)lVar1;
  lVar1 = __ftol();
  DAT_101944dc = (undefined4)lVar1;
  lVar1 = __ftol();
  DAT_101944e0 = (int)lVar1;
  DAT_101944d0 = iStack_1c * 0x10000 + -0x10000;
  DAT_101944cc = iStack_18 * 0x10000 + -0x10000;
  DAT_101944c4 = iStack_18 * 3;
  return;
}



// 0x10017a10 Triangle_SetRasterizer

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __fastcall Triangle_SetRasterizer(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  longlong lVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  
  _DAT_101946f8 = (float)param_1;
  iVar4 = 1;
  puVar2 = &DAT_101944f8;
  do {
    puVar3 = puVar2 + 1;
    lVar1 = (longlong)iVar4;
    iVar4 = iVar4 + 1;
    *puVar2 = (int)(0x10000 / lVar1);
    puVar2 = puVar3;
  } while ((int)puVar3 < 0x101946f8);
  DAT_101944ec = param_2;
  DAT_101944e8 = param_3;
  DAT_10194700 = param_4;
  return;
}



// 0x10017a70 Triangle_Draw

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __fastcall Triangle_Draw(int param_1,int param_2,int param_3,float *param_4)

{
  float fVar1;
  float fVar2;
  float fVar3;
  bool bVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int *piVar9;
  int *piVar10;
  longlong lVar11;
  int local_144 [25];
  int iStack_e0;
  int local_d8 [27];
  int local_6c [27];
  
  fVar1 = param_4[1];
  fVar2 = param_4[10];
  iVar5 = param_1 * 0xc;
  _DAT_10194340 = *(uint *)(&DAT_10021774 + iVar5);
  fVar3 = param_4[0x13];
  if ((_DAT_10194340 & 1) == 0) {
    lVar11 = Triangle_ComputeGradients((float *)&DAT_10194344,param_4,1.0,1.0);
    if ((int)lVar11 == 0) {
      return;
    }
  }
  else {
    iVar6 = *(int *)(param_2 + 8) >> ((byte)param_3 & 0x1f);
    iVar8 = *(int *)(param_2 + 4) >> ((byte)param_3 & 0x1f);
    lVar11 = Triangle_ComputeGradients((float *)&DAT_10194344,param_4,(float)iVar8,(float)iVar6);
    if ((int)lVar11 == 0) {
      return;
    }
    iVar7 = 1;
    DAT_101944ac = 1;
    if (2 < iVar8) {
      do {
        iVar7 = iVar7 + 1;
        DAT_101944ac = iVar7;
      } while (1 << ((byte)iVar7 & 0x1f) < iVar8);
    }
    if ((_DAT_10194340 & 8) != 0) {
      DAT_101946fc = 0;
    }
    DAT_101944b4 = iVar8 + -1;
    DAT_101944b8 = iVar6 + -1;
    DAT_101944a8 = param_3;
    DAT_101944a0 = *(undefined4 *)(param_2 + 0x18 + param_3 * 4);
    if (*(int *)(param_2 + 0x58) != 0) {
      DAT_101944a4 = *(undefined4 *)(*(int *)(param_2 + 0x58) + 0x18);
    }
  }
  if ((_DAT_10194340 & 0x100) != 0) {
    DAT_101944f0 = *(int *)(DAT_101944e8 + 0x18) - *(int *)(DAT_101944ec + 0x18);
  }
  DAT_10025f88 = Rop_Get(param_1);
  lVar11 = __ftol();
  DAT_10194304 = (int)lVar11;
  DAT_1019431c = 0x10 - DAT_10194304;
  if (fVar2 <= fVar1) {
    if (fVar3 < fVar2) {
      bVar4 = false;
      goto LAB_10017c78;
    }
    if (fVar1 < fVar3) {
      bVar4 = false;
      goto LAB_10017c78;
    }
  }
  else if ((fVar1 <= fVar3) && (fVar3 <= fVar2)) {
    bVar4 = false;
    goto LAB_10017c78;
  }
  bVar4 = true;
LAB_10017c78:
  Edge_Setup(local_6c,0x10194344);
  Edge_Setup(local_d8,0x10194344);
  Edge_Setup(local_144,0x10194344);
  iVar6 = 0x1b;
  if (bVar4) {
    piVar9 = local_6c;
    piVar10 = &DAT_101943c4;
    for (; iVar6 != 0; iVar6 = iVar6 + -1) {
      *piVar10 = *piVar9;
      piVar9 = piVar9 + 1;
      piVar10 = piVar10 + 1;
    }
    piVar9 = local_d8;
  }
  else {
    piVar9 = local_d8;
    piVar10 = &DAT_101943c4;
    for (; iVar6 != 0; iVar6 = iVar6 + -1) {
      *piVar10 = *piVar9;
      piVar9 = piVar9 + 1;
      piVar10 = piVar10 + 1;
    }
    piVar9 = local_6c;
  }
  piVar10 = &DAT_10194430;
  for (iVar6 = 0x1b; iVar6 != 0; iVar6 = iVar6 + -1) {
    *piVar10 = *piVar9;
    piVar9 = piVar9 + 1;
    piVar10 = piVar10 + 1;
  }
  iVar6 = *(int *)(DAT_101944ec + 4);
  iVar8 = *(int *)(DAT_101944ec + 0x18);
  DAT_101943cc = iVar8 + (DAT_10194428 * iVar6 + DAT_101943c4) * 2;
  DAT_101943d0 = (DAT_101943c8 + iVar6) * 2;
  (**(code **)(&DAT_10021778 + iVar5))();
  iVar7 = 0x1b;
  if (bVar4) {
    piVar9 = local_144;
    piVar10 = &DAT_10194430;
    for (; iVar7 != 0; iVar7 = iVar7 + -1) {
      *piVar10 = *piVar9;
      piVar9 = piVar9 + 1;
      piVar10 = piVar10 + 1;
    }
  }
  else {
    piVar9 = local_144;
    piVar10 = &DAT_101943c4;
    for (; iVar7 != 0; iVar7 = iVar7 + -1) {
      *piVar10 = *piVar9;
      piVar9 = piVar9 + 1;
      piVar10 = piVar10 + 1;
    }
    DAT_101943cc = iVar8 + (iStack_e0 * iVar6 + local_144[0]) * 2;
    DAT_101943d0 = (DAT_101943c8 + iVar6) * 2;
  }
  (**(code **)(&DAT_10021778 + iVar5))();
  return;
}



// 0x10017dd0 Triangle_ComputeGradients

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

longlong __fastcall Triangle_ComputeGradients(float *param_1,float *param_2,float param_3,float param_4)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float *pfVar10;
  float10 fVar11;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  longlong lVar12;
  float local_8;
  float local_4;
  
  fVar5 = *param_2 - param_2[0x12];
  fVar6 = param_2[1] - param_2[0x13];
  fVar7 = param_2[9] - param_2[0x12];
  fVar8 = param_2[10] - param_2[0x13];
  fVar9 = fVar7 * fVar6 - fVar8 * fVar5;
  if (fVar9 == _DAT_100201a0) {
    return ZEXT48(param_2) << 0x20;
  }
  fVar9 = _DAT_1002019c / fVar9;
  fVar11 = -(float10)fVar9;
  if (param_2[9] <= param_2[0x12]) {
    fVar1 = param_2[0x12];
  }
  else {
    fVar1 = param_2[9];
  }
  if (*param_2 <= fVar1) {
    if (param_2[9] <= param_2[0x12]) {
      local_8 = param_2[0x12];
    }
    else {
      local_8 = param_2[9];
    }
  }
  else {
    local_8 = *param_2;
  }
  if (param_2[0x12] <= param_2[9]) {
    fVar1 = param_2[0x12];
  }
  else {
    fVar1 = param_2[9];
  }
  if (fVar1 <= *param_2) {
    if (param_2[0x12] <= param_2[9]) {
      local_4 = param_2[0x12];
    }
    else {
      local_4 = param_2[9];
    }
  }
  else {
    local_4 = *param_2;
  }
  if (param_2[0x13] <= param_2[10]) {
    fVar1 = param_2[0x13];
  }
  else {
    fVar1 = param_2[10];
  }
  if (fVar1 <= param_2[1]) {
    if (param_2[0x13] <= param_2[10]) {
      fVar1 = param_2[0x13];
    }
    else {
      fVar1 = param_2[10];
    }
  }
  else {
    fVar1 = param_2[1];
  }
  if (param_2[10] <= param_2[0x13]) {
    fVar2 = param_2[0x13];
  }
  else {
    fVar2 = param_2[10];
  }
  if (param_2[1] <= fVar2) {
    if (param_2[10] <= param_2[0x13]) {
      fVar2 = param_2[0x13];
    }
    else {
      fVar2 = param_2[10];
    }
  }
  else {
    fVar2 = param_2[1];
  }
  fVar3 = fVar2 - fVar1;
  if (fVar2 - fVar1 < local_8 - local_4) {
    fVar3 = local_8 - local_4;
  }
  if (_DAT_101946f8 <= fVar3) {
    param_1[0x11] = 0.0;
  }
  else {
    param_1[0x11] = 1.4013e-45;
  }
  pfVar10 = param_2;
  if ((_DAT_10194340 & 0x101) != 0) {
    if (param_2[0xb] <= param_2[0x14]) {
      fVar1 = param_2[0x14];
    }
    else {
      fVar1 = param_2[0xb];
    }
    if (param_2[2] <= fVar1) {
      if (param_2[0xb] <= param_2[0x14]) {
        local_8 = param_2[0x14];
      }
      else {
        local_8 = param_2[0xb];
      }
    }
    else {
      local_8 = param_2[2];
    }
    if (param_2[0x14] <= param_2[0xb]) {
      fVar1 = param_2[0x14];
    }
    else {
      fVar1 = param_2[0xb];
    }
    if (fVar1 <= param_2[2]) {
      if (param_2[0x14] <= param_2[0xb]) {
        fVar1 = param_2[0x14];
      }
      else {
        fVar1 = param_2[0xb];
      }
    }
    else {
      fVar1 = param_2[2];
    }
    if (local_8 - fVar1 <= _DAT_10020198) {
      if (_DAT_10020194 <= fVar1) {
        if (_DAT_10020190 < local_8) {
          local_8 = 500.0;
        }
        param_1[0x1e] = local_8;
      }
      else {
        param_1[0x1e] = fVar1;
      }
    }
    else {
      param_1[0x1e] = fVar1;
    }
    if (param_1[0x11] == 0.0) {
      *param_1 = param_1[0x1e] / param_2[2];
      param_1[1] = param_1[0x1e] / param_2[0xb];
      fVar1 = param_1[0x1e] / param_2[0x14];
    }
    else {
      fVar1 = _DAT_1002019c / param_1[0x1e];
      *param_1 = fVar1 * param_2[2];
      param_1[1] = fVar1 * param_2[0xb];
      fVar1 = fVar1 * param_2[0x14];
    }
    param_1[2] = fVar1;
    param_1[9] = (float)((((float10)param_1[1] - (float10)param_1[2]) * (float10)fVar6 -
                         ((float10)*param_1 - (float10)param_1[2]) * (float10)fVar8) *
                        (float10)fVar9);
    param_1[10] = (float)((((float10)param_1[1] - (float10)param_1[2]) * (float10)fVar5 -
                          ((float10)*param_1 - (float10)param_1[2]) * (float10)fVar7) * fVar11);
    lVar12 = __ftol();
    param_1[0x18] = (float)lVar12;
    lVar12 = __ftol();
    pfVar10 = (float *)((ulonglong)lVar12 >> 0x20);
    param_1[0x1f] = (float)lVar12;
    fVar11 = extraout_ST0;
  }
  if ((_DAT_10194340 & 1) != 0) {
    param_1[3] = param_3 * param_2[3] + _DAT_10020188;
    param_1[6] = param_4 * param_2[4] + _DAT_10020188;
    param_1[4] = param_3 * param_2[0xc] + _DAT_10020188;
    param_1[7] = param_4 * param_2[0xd] + _DAT_10020188;
    param_1[5] = param_3 * param_2[0x15] + _DAT_10020188;
    param_1[8] = param_4 * param_2[0x16] + _DAT_10020188;
    if (param_1[0x11] == 0.0) {
      param_1[3] = *param_1 * param_1[3];
      param_1[6] = param_1[6] * *param_1;
      param_1[4] = param_1[4] * param_1[1];
      param_1[7] = param_1[1] * param_1[7];
      param_1[5] = param_1[5] * param_1[2];
      param_1[8] = param_1[8] * param_1[2];
    }
    param_1[0xb] = (float)((((float10)param_1[4] - (float10)param_1[5]) * (float10)fVar6 -
                           ((float10)param_1[3] - (float10)param_1[5]) * (float10)fVar8) *
                          (float10)fVar9);
    param_1[0xc] = (float)((((float10)param_1[4] - (float10)param_1[5]) * (float10)fVar5 -
                           ((float10)param_1[3] - (float10)param_1[5]) * (float10)fVar7) * fVar11);
    param_1[0xd] = (float)((((float10)param_1[7] - (float10)param_1[8]) * (float10)fVar6 -
                           ((float10)param_1[6] - (float10)param_1[8]) * (float10)fVar8) *
                          (float10)fVar9);
    param_1[0xe] = (float)((((float10)param_1[7] - (float10)param_1[8]) * (float10)fVar5 -
                           ((float10)param_1[6] - (float10)param_1[8]) * (float10)fVar7) * fVar11);
    lVar12 = __ftol();
    param_1[0x19] = (float)lVar12;
    lVar12 = __ftol();
    pfVar10 = (float *)((ulonglong)lVar12 >> 0x20);
    param_1[0x1a] = (float)lVar12;
    fVar11 = extraout_ST0_00;
  }
  if ((_DAT_10194340 & 2) != 0) {
    fVar1 = param_2[5];
    fVar2 = param_2[0x17];
    fVar3 = param_2[0xe];
    fVar4 = param_2[0x17];
    param_1[0x12] =
         (float)((((float10)fVar3 - (float10)fVar4) * (float10)fVar6 -
                 ((float10)fVar1 - (float10)fVar2) * (float10)fVar8) * (float10)fVar9);
    param_1[0x13] =
         (float)((((float10)fVar3 - (float10)fVar4) * (float10)fVar5 -
                 ((float10)fVar1 - (float10)fVar2) * (float10)fVar7) * fVar11);
    fVar1 = param_2[6];
    fVar2 = param_2[0x18];
    fVar3 = param_2[0xf];
    fVar4 = param_2[0x18];
    param_1[0x14] =
         (float)((((float10)fVar3 - (float10)fVar4) * (float10)fVar6 -
                 ((float10)fVar1 - (float10)fVar2) * (float10)fVar8) * (float10)fVar9);
    param_1[0x15] =
         (float)((((float10)fVar3 - (float10)fVar4) * (float10)fVar5 -
                 ((float10)fVar1 - (float10)fVar2) * (float10)fVar7) * fVar11);
    fVar1 = param_2[7];
    fVar2 = param_2[0x19];
    fVar3 = param_2[0x10];
    fVar4 = param_2[0x19];
    param_1[0x16] =
         (float)((((float10)fVar3 - (float10)fVar4) * (float10)fVar6 -
                 ((float10)fVar1 - (float10)fVar2) * (float10)fVar8) * (float10)fVar9);
    param_1[0x17] =
         (float)((((float10)fVar3 - (float10)fVar4) * (float10)fVar5 -
                 ((float10)fVar1 - (float10)fVar2) * (float10)fVar7) * fVar11);
    lVar12 = __ftol();
    param_1[0x1b] = (float)lVar12;
    lVar12 = __ftol();
    param_1[0x1c] = (float)lVar12;
    lVar12 = __ftol();
    pfVar10 = (float *)((ulonglong)lVar12 >> 0x20);
    param_1[0x1d] = (float)lVar12;
  }
  if (param_1[0x11] != 0.0) {
    param_1[0x18] = (float)(((int)param_1[0x1f] >> 8) * ((int)param_1[0x18] >> 10));
    param_1[0x19] = (float)((int)param_1[0x19] >> 4);
    param_1[0x1a] = (float)((int)param_1[0x1a] >> 4);
    return CONCAT44(pfVar10,1);
  }
  fVar5 = ABS(param_1[9]) + ABS(param_1[10]);
  if ((_DAT_10194340 & 8) == 0) {
    if (fVar5 < _DAT_1002017c) {
      param_1[0xf] = 1.79366e-43;
      param_1[0x10] = 9.80909e-45;
      return CONCAT44(pfVar10,1);
    }
    if (fVar5 < _DAT_10020178) {
      param_1[0xf] = 8.96831e-44;
      param_1[0x10] = 8.40779e-45;
      return CONCAT44(pfVar10,1);
    }
    if (fVar5 < _DAT_10020174) {
      param_1[0xf] = 4.48416e-44;
      param_1[0x10] = 7.00649e-45;
      return CONCAT44(pfVar10,1);
    }
  }
  param_1[0xf] = 2.24208e-44;
  param_1[0x10] = 5.60519e-45;
  return CONCAT44(pfVar10,1);
}



// 0x10018410 Edge_Step

void __fastcall Edge_Step(int param_1,int param_2,int *param_3,int *param_4)

{
  if (-1 < param_1) {
    *param_3 = param_1 / param_2;
    *param_4 = param_1 % param_2;
    return;
  }
  *param_3 = param_1 / param_2;
  *param_4 = -param_1 % param_2;
  if (-param_1 % param_2 != 0) {
    *param_3 = *param_3 + -1;
    *param_4 = param_2 - *param_4;
  }
  return;
}



// 0x10018460 Edge_Setup

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __fastcall Edge_Setup(int *param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  longlong lVar6;
  longlong lVar7;
  int in_stack_00000010;
  
  lVar6 = __ftol();
  iVar1 = (int)lVar6;
  lVar6 = __ftol();
  iVar2 = Edge_Helper(iVar1);
  param_1[0x19] = iVar2;
  iVar3 = Edge_Helper((int)lVar6);
  iVar2 = param_1[0x19];
  iVar3 = iVar3 - iVar2;
  param_1[0x1a] = iVar3;
  if (iVar3 != 0) {
    iVar3 = (int)lVar6 - iVar1;
    if (iVar3 < 1) {
      param_1[1] = 0;
      lVar6 = __ftol();
      *param_1 = (int)lVar6;
    }
    else {
      lVar6 = __ftol();
      lVar7 = __ftol();
      iVar4 = -(int)lVar7 - (int)lVar6;
      iVar5 = iVar3 * 0x10;
      Edge_Step((iVar2 * 0x10 - iVar1) * iVar4 + -1 + ((int)lVar6 + 0x10) * iVar3,iVar5,param_1,
                   param_1 + 6);
      Edge_Step(iVar4 * 0x10,iVar5,param_1 + 1,param_1 + 4);
      param_1[5] = iVar5;
    }
    if (in_stack_00000010 != 0) {
      if ((_DAT_10194340 & 0x101) != 0) {
        lVar6 = __ftol();
        param_1[7] = (int)lVar6;
        lVar6 = __ftol();
        param_1[8] = (int)lVar6;
        param_1[0x13] = *(int *)(param_2 + 0x60);
      }
      if ((_DAT_10194340 & 1) != 0) {
        lVar6 = __ftol();
        param_1[9] = (int)lVar6;
        lVar6 = __ftol();
        param_1[10] = (int)lVar6;
        param_1[0x14] = *(int *)(param_2 + 100);
        lVar6 = __ftol();
        param_1[0xb] = (int)lVar6;
        lVar6 = __ftol();
        param_1[0xc] = (int)lVar6;
        param_1[0x15] = *(int *)(param_2 + 0x68);
      }
      if ((_DAT_10194340 & 2) != 0) {
        lVar6 = __ftol();
        param_1[0xd] = (int)lVar6;
        lVar6 = __ftol();
        param_1[0xe] = (int)lVar6;
        param_1[0x16] = *(int *)(param_2 + 0x6c);
        lVar6 = __ftol();
        param_1[0xf] = (int)lVar6;
        lVar6 = __ftol();
        param_1[0x10] = (int)lVar6;
        param_1[0x17] = *(int *)(param_2 + 0x70);
        lVar6 = __ftol();
        param_1[0x11] = (int)lVar6;
        lVar6 = __ftol();
        param_1[0x12] = (int)lVar6;
        param_1[0x18] = *(int *)(param_2 + 0x74);
      }
      if (*(int *)(param_2 + 0x44) != 0) {
        if ((_DAT_10194340 & 0x101) != 0) {
          param_1[7] = (param_1[7] >> 10) * (*(int *)(param_2 + 0x7c) >> 8);
          param_1[8] = (param_1[8] >> 10) * (*(int *)(param_2 + 0x7c) >> 8);
        }
        if ((_DAT_10194340 & 1) != 0) {
          param_1[9] = param_1[9] >> 4;
          param_1[10] = param_1[10] >> 4;
          param_1[0xb] = param_1[0xb] >> 4;
          param_1[0xc] = param_1[0xc] >> 4;
        }
      }
    }
  }
  return;
}



// 0x100187b0 Edge_Helper

int __fastcall Edge_Helper(int param_1)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = param_1 + 0xf;
  if (-1 < iVar1) {
    return (int)(iVar1 + (iVar1 >> 0x1f & 0xfU)) >> 4;
  }
  uVar2 = -iVar1 & 0x8000000f;
  if ((int)uVar2 < 0) {
    uVar2 = (uVar2 - 1 | 0xfffffff0) + 1;
  }
  return ((int)(iVar1 + (iVar1 >> 0x1f & 0xfU)) >> 4) - (uint)(uVar2 != 0);
}


